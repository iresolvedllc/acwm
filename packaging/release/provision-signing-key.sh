#!/usr/bin/env bash
# Provision the acwm release signing key.
#
# A human runs this on a clean machine. It creates a certify-only RSA-4096
# master key and a sign-only RSA-4096 subkey, stores the master material in
# 1Password, and uploads only the signing subkey plus its passphrase as
# GitHub Actions secrets. The public key is the only file written to a
# persistent path.
#
# Flags checked against GnuPG 2.4.9, gh 2.103.0, and op 2.41.0.
# Passphrases go to gpg on fd 3 from a shell builtin. They are never
# exported, never passed as arguments, and never written to a parameter file.

if [[ $- == *x* ]] || [[ ${SHELLOPTS:-} == *xtrace* ]]; then
  builtin printf '%s\n' 'refusing to run under set -x' >&2
  exit 1
fi

set +x
set +H
set -euo pipefail
set +o history
unset HISTFILE
umask 077
export LC_ALL=C
export OP_CACHE=false
export GH_PROMPT_DISABLED=1
unset OP_DEBUG GH_DEBUG || true

PROD_REPO='iresolvedllc/acwm'
SECRET_SUBKEY='ACWM_GPG_SIGNING_SUBKEY'
SECRET_PASS='ACWM_GPG_SIGNING_PASSPHRASE'
REAL_ITEM_TITLE='ACWM release signing key'
DRY_ITEM_TITLE='ACWM DRY RUN signing key DO NOT TRUST'

work=
GNUPGHOME=
passphrase=
master_armor=
sub_armor=
revoke_armor=
pub_armor=
item_json=
item_id=
target_repo=
target_vault=
dry_run_mode=0
dry_run_item_id=
dry_run_set_subkey=0
dry_run_set_pass=0
pkt_primary_seen=0
pkt_primary_dummy=0
pkt_sub_seen=0
pkt_sub_dummy=0

die() {
  builtin printf '%s\n' "$*" >&2
  exit 1
}

usage() {
  builtin printf '%s\n' \
    'Usage: provision-signing-key.sh --repo OWNER/REPO --vault VAULT --identity "Name <email>" [--confirm-real-run | --dry-run]' \
    '' \
    '  --repo OWNER/REPO       GitHub repository that receives the Actions secrets' \
    '  --vault NAME            1Password vault for the master key' \
    '  --identity "Name <email>"  Real-run user id. Ignored under --dry-run' \
    '  --master-expiry SPEC    Master expiry (default 2y)' \
    '  --subkey-expiry SPEC    Signing subkey expiry (default 1y)' \
    '  --public-key PATH       Where to write the public key (default ./signing-public-key.asc)' \
    '  --confirm-real-run      Required for a real run' \
    '  --dry-run               Throwaway key, then delete the test item and secrets' \
    '  --self-test             Check local safety helpers. No keys, no network' \
    '' \
    'Dry-run refuses the production repository. Real runs refuse an identity' \
    'that contains DRY RUN. Run the dry-run on a clean machine before the real run.'
}

json_escape() {
  local s=$1 i c out= hex
  local -i i ord
  for ((i = 0; i < ${#s}; i++)); do
    c=${s:i:1}
    case $c in
      '"') out+='\"' ;;
      \\) out+='\\' ;;
      $'\n') out+='\n' ;;
      $'\r') out+='\r' ;;
      $'\t') out+='\t' ;;
      *)
        printf -v ord '%d' "'$c"
        if ((ord < 32 || ord == 127)); then
          printf -v hex '\\u%04x' "$ord"
          out+=$hex
        else
          out+=$c
        fi
        ;;
    esac
  done
  builtin printf '%s' "$out"
}

secret_in_text() {
  local text=$1
  if [[ $text == *'BEGIN PGP'* || $text == *'PRIVATE KEY'* ]]; then
    return 0
  fi
  if [[ -n ${passphrase:-} && ${#passphrase} -ge 16 && $text == *"$passphrase"* ]]; then
    return 0
  fi
  if [[ -n ${master_armor:-} && ${#master_armor} -ge 40 && $text == *"${master_armor:0:40}"* ]]; then
    return 0
  fi
  if [[ -n ${sub_armor:-} && ${#sub_armor} -ge 40 && $text == *"${sub_armor:0:40}"* ]]; then
    return 0
  fi
  if [[ -n ${revoke_armor:-} && ${#revoke_armor} -ge 40 && $text == *"${revoke_armor:0:40}"* ]]; then
    return 0
  fi
  return 1
}

scrub_show() {
  local file=$1 text
  text=$(cat -- "$file" && builtin printf x) || true
  text=${text%x}
  if secret_in_text "$text"; then
    builtin printf '%s\n' 'command failed; output withheld because it contained secret material' >&2
  elif [[ -n $text ]]; then
    builtin printf '%s\n' "$text" >&2
  fi
  unset text
}

shred_files() {
  local f
  for f in "$@"; do
    if [[ -f $f ]]; then
      shred -u -- "$f" >/dev/null 2>&1 || rm -f -- "$f"
    fi
  done
}

capture() {
  local __dest=$1 __data __err
  shift
  __err=$(mktemp "$work/cap.err.XXXXXXXX")
  __data=$("$@" 2>"$__err" && builtin printf x) || {
    scrub_show "$__err"
    shred_files "$__err"
    die "command failed: $1"
  }
  shred_files "$__err"
  printf -v "$__dest" '%s' "${__data%x}"
  unset __data
}

read_exact() {
  local __dest=$1 __file=$2 __data
  __data=$(cat -- "$__file" && builtin printf x) || die "could not read $__file"
  printf -v "$__dest" '%s' "${__data%x}"
  unset __data
}

# Passphrase is written by the shell builtin to fd 3. The process substitution
# is a pipe, checked in --self-test, so the passphrase is not a temp file.
gpg_with_pass() {
  if [[ -z ${passphrase:-} ]]; then
    die 'internal: passphrase is empty'
  fi
  gpg --batch --yes --no-tty --pinentry-mode loopback --passphrase-fd 3 "$@" \
    3< <(builtin printf '%s\n' "$passphrase")
}

for_each_line() {
  local __text=$1 __fn=$2 __line
  while IFS= read -r __line || [[ -n $__line ]]; do
    "$__fn" "$__line"
  done < <(builtin printf '%s\n' "$__text")
}

parse_key_line() {
  local line=$1
  local -a f=()
  IFS=: read -r -a f <<< "$line"
  case ${f[0]:-} in
    pub)
      seen_sub=0
      master_keyid=${f[4]:-}
      master_created=${f[5]:-}
      master_expires=${f[6]:-}
      master_len=${f[2]:-}
      master_algo=${f[3]:-}
      master_caps=${f[11]:-}
      ;;
    sub)
      seen_sub=1
      sub_count=$((sub_count + 1))
      sub_keyid=${f[4]:-}
      sub_created=${f[5]:-}
      sub_expires=${f[6]:-}
      sub_len=${f[2]:-}
      sub_algo=${f[3]:-}
      sub_caps=${f[11]:-}
      ;;
    fpr)
      if ((seen_sub)); then
        sub_fpr=${f[9]:-}
      else
        master_fpr=${f[9]:-}
      fi
      ;;
  esac
}

parse_keys() {
  local text=$1
  master_fpr= sub_fpr= master_keyid= sub_keyid=
  master_created= master_expires= sub_created= sub_expires=
  master_len= master_algo= master_caps=
  sub_len= sub_algo= sub_caps=
  seen_sub=0
  sub_count=0
  for_each_line "$text" parse_key_line
}

lower_caps() {
  local caps=$1
  builtin printf '%s' "${caps//[A-Z]/}"
}

require_key_shape() {
  local master_use sub_use
  [[ $master_fpr =~ ^[A-Fa-f0-9]{40}$ ]] || die 'master fingerprint missing'
  [[ $sub_fpr =~ ^[A-Fa-f0-9]{40}$ ]] || die 'signing subkey fingerprint missing'
  [[ $master_keyid =~ ^[A-Fa-f0-9]{16}$ ]] || die 'master key id missing'
  [[ $sub_keyid =~ ^[A-Fa-f0-9]{16}$ ]] || die 'signing subkey id missing'
  [[ $master_len == 4096 && $master_algo == 1 ]] || die 'master key is not RSA 4096'
  [[ $sub_len == 4096 && $sub_algo == 1 ]] || die 'signing subkey is not RSA 4096'
  ((sub_count == 1)) || die "expected one signing subkey, found ${sub_count}"
  master_use=$(lower_caps "$master_caps")
  sub_use=$(lower_caps "$sub_caps")
  [[ $master_use == *c* ]] || die 'master key cannot certify'
  [[ $master_use != *s* && $master_use != *e* && $master_use != *a* ]] || die 'master key is not certify-only'
  [[ $sub_use == *s* ]] || die 'subkey cannot sign'
  [[ $sub_use != *e* && $sub_use != *c* && $sub_use != *a* ]] || die 'subkey is not sign-only'
}

classify_line() {
  local line=$1
  case $line in
    *':secret key packet:'*) pkt_section=primary; pkt_primary_seen=1 ;;
    *':secret sub key packet:'*) pkt_section=sub; pkt_sub_seen=1 ;;
    *':public key packet:'*|*':public sub key packet:'*|*':user ID packet:'*|*':signature packet:'*|*':trust packet:'*)
      pkt_section=other
      ;;
  esac
  if [[ $line == *gnu-dummy* ]]; then
    case ${pkt_section:-} in
      primary) pkt_primary_dummy=1 ;;
      sub) pkt_sub_dummy=1 ;;
    esac
  fi
}

classify_packets() {
  pkt_primary_seen=0
  pkt_primary_dummy=0
  pkt_sub_seen=0
  pkt_sub_dummy=0
  pkt_section=other
  for_each_line "$1" classify_line
}

master_packet_ok() {
  ((pkt_primary_seen == 1 && pkt_primary_dummy == 0 && pkt_sub_seen == 1 && pkt_sub_dummy == 0))
}

subkey_packet_ok() {
  ((pkt_primary_seen == 1 && pkt_primary_dummy == 1 && pkt_sub_seen == 1 && pkt_sub_dummy == 0))
}

assert_master_packets() {
  master_packet_ok || die 'master export does not contain the primary secret'
}

assert_subkey_packets() {
  subkey_packet_ok || die 'signing subkey export still contains the primary secret or is missing the signing secret'
}

packets_of() {
  local armor=$1 err data
  err=$(mktemp "$work/pkt.err.XXXXXXXX")
  data=$(builtin printf '%s' "$armor" | gpg --batch --no-tty --list-packets 2>"$err" && builtin printf x) || {
    scrub_show "$err"
    shred_files "$err"
    die 'gpg --list-packets failed'
  }
  data=${data%x}
  shred_files "$err"
  builtin printf '%s' "$data"
  unset data
}

normalize_armor() {
  local __name=$1 __value=${!1}
  while [[ $__value == *$'\n' ]]; do
    __value=${__value%$'\n'}
  done
  __value+=$'\n'
  printf -v "$__name" '%s' "$__value"
  unset __value
}

fmt_date() {
  if [[ -z ${1:-} || $1 == 0 ]]; then
    builtin printf '%s' 'none'
  else
    date -u -d "@$1" +%Y-%m-%dT%H:%M:%SZ
  fi
}

field_json() {
  local label=$1 type=$2 value=$3 extra=${4:-}
  builtin printf '{"label":"%s","type":"%s"%s,"value":"%s"}' \
    "$(json_escape "$label")" \
    "$type" \
    "$extra" \
    "$(json_escape "$value")"
}

build_item_json() {
  local title=$1 note=$2
  local notes pass master revoke fp
  notes=$(builtin printf '%s' '{"id":"notesPlain","type":"STRING","purpose":"NOTES","label":"notesPlain","value":"'"$(json_escape "$note")"'"}')
  pass=$(field_json 'passphrase' 'CONCEALED' "$passphrase" ',"purpose":"PASSWORD","id":"password"')
  master=$(field_json 'master secret key' 'CONCEALED' "$master_armor")
  revoke=$(field_json 'revocation certificate' 'CONCEALED' "$revoke_armor")
  fp=$(field_json 'fingerprint' 'STRING' "$master_fpr")
  item_json='{"title":"'"$(json_escape "$title")"'","category":"SECURE_NOTE","fields":['
  item_json+="$notes,$pass,$master,$revoke,$fp"
  item_json+=,$(field_json 'master key id' 'STRING' "$master_keyid")
  item_json+=,$(field_json 'signing subkey fingerprint' 'STRING' "$sub_fpr")
  item_json+=,$(field_json 'signing subkey id' 'STRING' "$sub_keyid")
  item_json+=,$(field_json 'algorithm' 'STRING' 'rsa4096')
  item_json+=,$(field_json 'identity' 'STRING' "$uid")
  item_json+=,$(field_json 'master created' 'STRING' "$(fmt_date "$master_created")")
  item_json+=,$(field_json 'master expires' 'STRING' "$(fmt_date "$master_expires")")
  item_json+=,$(field_json 'subkey created' 'STRING' "$(fmt_date "$sub_created")")
  item_json+=,$(field_json 'subkey expires' 'STRING' "$(fmt_date "$sub_expires")")
  item_json+=']}'
  unset notes pass master revoke fp
}

delete_dry_run_remote() {
  local err
  if [[ -n $dry_run_item_id ]]; then
    err=$(mktemp "$work/opdel.err.XXXXXXXX")
    if op --cache=false item delete "$dry_run_item_id" --vault "$target_vault" >"$work/opdel.out" 2>"$err"; then
      dry_run_item_deleted=1
    else
      scrub_show "$err"
      dry_run_item_deleted=0
    fi
    shred_files "$err" "$work/opdel.out"
  fi
  if ((dry_run_set_subkey)); then
    err=$(mktemp "$work/ghdel.err.XXXXXXXX")
    if gh secret delete "$SECRET_SUBKEY" --repo "$target_repo" --app actions >"$work/ghdel.out" 2>"$err"; then
      dry_run_subkey_deleted=1
    else
      scrub_show "$err"
      dry_run_subkey_deleted=0
    fi
    shred_files "$err" "$work/ghdel.out"
  fi
  if ((dry_run_set_pass)); then
    err=$(mktemp "$work/ghdel2.err.XXXXXXXX")
    if gh secret delete "$SECRET_PASS" --repo "$target_repo" --app actions >"$work/ghdel2.out" 2>"$err"; then
      dry_run_pass_deleted=1
    else
      scrub_show "$err"
      dry_run_pass_deleted=0
    fi
    shred_files "$err" "$work/ghdel2.out"
  fi
}

cleanup() {
  local status=$?
  trap - EXIT INT TERM
  set +e
  set +x
  if [[ -n ${GNUPGHOME:-} && -d ${GNUPGHOME} ]]; then
    gpgconf --homedir "$GNUPGHOME" --kill all >/dev/null 2>&1 || true
  fi
  if [[ ${dry_run_mode:-0} -eq 1 && -n ${work:-} && -d ${work} ]]; then
    delete_dry_run_remote || true
  fi
  unset passphrase master_armor sub_armor revoke_armor pub_armor item_json raw response
  if [[ -n ${work:-} && -d ${work} ]]; then
    local f
    while IFS= read -r -d '' f; do
      shred -u -- "$f" >/dev/null 2>&1 || rm -f -- "$f"
    done < <(find "$work" -type f -print0 2>/dev/null)
    rm -rf -- "$work"
  fi
  if [[ -n ${work:-} && -e ${work} ]]; then
    builtin printf '%s\n' "CLEANUP FAILED: ${work} still exists" >&2
    if [[ $status -eq 0 ]]; then
      status=1
    fi
  fi
  exit "$status"
}

need() {
  command -v "$1" >/dev/null 2>&1 || die "required tool not found: $1"
}

valid_expiry() {
  local e=$1
  [[ $e =~ ^[0-9]+[dwmy]$ || $e =~ ^seconds=[0-9]+$ || $e =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ || $e == never || $e == none || $e == 0 ]]
}

valid_repo() {
  [[ $1 =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]]
}

single_line() {
  [[ $1 != *$'\n'* && $1 != *$'\r'* ]]
}

# The check has to share a command with the substitution. Bash reaps a
# process substitution when the command that created it finishes, so a
# later test sees a dead path. stat -L follows the /dev/fd symlink.
process_sub_is_pipe() {
  local kind
  kind=$(stat -L -c '%F' <(builtin printf x)) || return 1
  [[ $kind == fifo ]] || return 1
  kind=$(stat -L -c '%F' /dev/fd/3 3< <(builtin printf x)) || return 1
  [[ $kind == fifo ]]
}

# BEGIN SELF-TEST
self_test() {
  local st_work got shown sentinel pid ppid cmd cenv pid_path sleep_pid line in_self
  st_work=$(mktemp -d /dev/shm/acwm-gpg-self.XXXXXXXX)
  # shellcheck disable=SC2064
  trap "rm -rf -- $(builtin printf '%q' "$st_work")" EXIT

  process_sub_is_pipe || die 'process substitution is not a pipe; refusing'
  got=$(cat -- <(builtin printf x))
  [[ $got == x ]] || die 'process substitution could not be read'

  got=$(json_escape $'say "hi"\\')
  [[ $got == 'say \"hi\"\\' ]] || die 'json_escape failed on quotes and backslashes'
  got=$(json_escape $'a\nb\tc')
  [[ $got == 'a\nb\tc' ]] || die 'json_escape failed on whitespace'
  got=$(json_escape $'\x01')
  [[ $got == '\u0001' ]] || die 'json_escape failed on a control character'

  work=$st_work
  passphrase='SENTINEL-PASSPHRASE-0123456789ABCDEF'
  builtin printf '%s\n' "leak ${passphrase} BEGIN PGP PRIVATE KEY BLOCK" >"$st_work/bad.txt"
  shown=$(scrub_show "$st_work/bad.txt" 2>&1)
  [[ $shown == *withheld* ]] || die 'scrubber did not withhold secret output'
  [[ $shown != *SENTINEL-PASSPHRASE* && $shown != *'BEGIN PGP'* && $shown != *'PRIVATE KEY'* ]] || die 'scrubber leaked secret text'
  unset passphrase
  builtin printf '%s\n' 'ordinary failure' >"$st_work/ok.txt"
  shown=$(scrub_show "$st_work/ok.txt" 2>&1)
  [[ $shown == 'ordinary failure' ]] || die 'scrubber hid a non-secret error'

  capture sample builtin printf '%s' $'hello\n\n'
  [[ $sample == $'hello\n\n' ]] || die 'capture stripped trailing newlines'

  local fake_sub fake_master
  fake_sub=$':secret key packet:\n\tgnu-dummy S2K, algo: 0\n:secret sub key packet:\n\titer+salt S2K, algo: 7, SHA1 protection\n'
  fake_master=$':secret key packet:\n\titer+salt S2K, algo: 7, SHA1 protection\n:secret sub key packet:\n\titer+salt S2K, algo: 7, SHA1 protection\n'
  classify_packets "$fake_sub"
  subkey_packet_ok || die 'subkey packet check rejected a stub primary'
  classify_packets "$fake_master"
  master_packet_ok || die 'master packet check rejected a real primary'
  classify_packets "$fake_sub"
  if master_packet_ok; then
    die 'master check accepted a stub primary'
  fi

  in_self=0
  while IFS= read -r line; do
    if [[ $line == '# BEGIN SELF-TEST' ]]; then
      in_self=1
      continue
    fi
    if [[ $line == '# END SELF-TEST' ]]; then
      in_self=0
      continue
    fi
    ((in_self)) && continue
    [[ $line =~ ^[[:space:]]*# ]] && continue
    if [[ $line == *'--body'* || $line == *'--passphrase-file'* || $line == *'--reveal'* || $line == *'~/.gnupg'* ]]; then
      die 'forbidden pattern in script'
    fi
    if [[ $line == *'--passphrase'* && $line != *'--passphrase-fd'* ]]; then
      die 'forbidden passphrase flag in script'
    fi
    if [[ $line =~ (^|[[:space:];|&])echo([[:space:]]|$) ]]; then
      die 'echo is forbidden in the script'
    fi
  done <"$0"

  sentinel='SENTINEL-PASSPHRASE-0123456789ABCDEF'
  passphrase=$sentinel
  if [[ $(declare -p passphrase) == 'declare -x '* || $(declare -p passphrase) == 'export '* ]]; then
    die 'passphrase variable is exported'
  fi
  cenv=$(tr '\0' '\n' </proc/self/environ && builtin printf x) || true
  cenv=${cenv%x}
  [[ $cenv != *"$sentinel"* ]] || die 'passphrase leaked into the environment'
  unset cenv

  sleep 3 3< <(builtin printf '%s\n' "$passphrase"; sleep 3) &
  sleep_pid=$!
  sleep 0.2
  shopt -s nullglob
  for pid_path in /proc/[0-9]*; do
    pid=${pid_path#/proc/}
    [[ -r $pid_path/status ]] || continue
    ppid=$(awk '/^PPid:/ {print $2}' "$pid_path/status" 2>/dev/null || true)
    if [[ $pid != "$$" && $pid != "$sleep_pid" && $ppid != "$$" && $ppid != "$sleep_pid" ]]; then
      continue
    fi
    if [[ -r $pid_path/cmdline ]]; then
      cmd=$(tr '\0' ' ' <"$pid_path/cmdline" && builtin printf x) || true
      cmd=${cmd%x}
      [[ $cmd != *"$sentinel"* ]] || die "sentinel leaked into argv of pid ${pid}"
    fi
    if [[ -r $pid_path/environ ]]; then
      cenv=$(tr '\0' '\n' <"$pid_path/environ" && builtin printf x) || true
      cenv=${cenv%x}
      [[ $cenv != *"$sentinel"* ]] || die "sentinel leaked into environ of pid ${pid}"
    fi
  done
  shopt -u nullglob
  kill "$sleep_pid" 2>/dev/null || true
  wait "$sleep_pid" 2>/dev/null || true
  unset passphrase sentinel cmd cenv

  trap - EXIT
  rm -rf -- "$st_work"
  builtin printf '%s\n' 'self-test ok'
}
# END SELF-TEST

run_main() {
  local repo= vault= identity= master_expiry=2y subkey_expiry=1y
  local public_key=./signing-public-key.asc confirm_real=0 dry_run=0 do_self_test=0
  local uid pub_path title note fstype colon errtext rev first
  local -a revs=()
  local -a tools=(gpg gpgconf gh op openssl shred findmnt date stat)

  while [[ $# -gt 0 ]]; do
    case $1 in
      --repo)
        [[ $# -ge 2 ]] || die '--repo needs a value'
        repo=$2
        shift 2
        ;;
      --repo=*)
        repo=${1#--repo=}
        shift
        ;;
      --vault)
        [[ $# -ge 2 ]] || die '--vault needs a value'
        vault=$2
        shift 2
        ;;
      --vault=*)
        vault=${1#--vault=}
        shift
        ;;
      --identity)
        [[ $# -ge 2 ]] || die '--identity needs a value'
        identity=$2
        shift 2
        ;;
      --identity=*)
        identity=${1#--identity=}
        shift
        ;;
      --master-expiry)
        [[ $# -ge 2 ]] || die '--master-expiry needs a value'
        master_expiry=$2
        shift 2
        ;;
      --master-expiry=*)
        master_expiry=${1#--master-expiry=}
        shift
        ;;
      --subkey-expiry)
        [[ $# -ge 2 ]] || die '--subkey-expiry needs a value'
        subkey_expiry=$2
        shift 2
        ;;
      --subkey-expiry=*)
        subkey_expiry=${1#--subkey-expiry=}
        shift
        ;;
      --public-key)
        [[ $# -ge 2 ]] || die '--public-key needs a value'
        public_key=$2
        shift 2
        ;;
      --public-key=*)
        public_key=${1#--public-key=}
        shift
        ;;
      --confirm-real-run)
        confirm_real=1
        shift
        ;;
      --dry-run)
        dry_run=1
        shift
        ;;
      --self-test)
        do_self_test=1
        shift
        ;;
      --help | -h)
        usage
        exit 0
        ;;
      *)
        die "unknown argument: $1"
        ;;
    esac
  done

  if ((do_self_test)); then
    if [[ -n $repo || -n $vault || -n $identity || $confirm_real -eq 1 || $dry_run -eq 1 || $master_expiry != 2y || $subkey_expiry != 1y || $public_key != ./signing-public-key.asc ]]; then
      die '--self-test takes no other arguments'
    fi
    self_test
    exit 0
  fi

  [[ -n $repo && -n $vault && -n $identity ]] || {
    usage >&2
    die 'missing --repo, --vault, or --identity'
  }
  single_line "$repo" && single_line "$vault" && single_line "$identity" && single_line "$public_key" || die 'arguments must be single-line'
  valid_repo "$repo" || die "repository must look like OWNER/REPO: ${repo}"
  valid_expiry "$master_expiry" || die "bad master expiry: ${master_expiry}"
  valid_expiry "$subkey_expiry" || die "bad subkey expiry: ${subkey_expiry}"
  if ((dry_run && confirm_real)); then
    die '--dry-run and --confirm-real-run together are refused'
  fi
  if ((dry_run)); then
    [[ $repo != "$PROD_REPO" ]] || die "refusing --dry-run against ${PROD_REPO}; pass a scratch repository"
    uid='DRY RUN DO NOT TRUST <dry-run@invalid>'
    title=$DRY_ITEM_TITLE
  else
    ((confirm_real)) || die 'real run requires --confirm-real-run'
    [[ $identity != *'DRY RUN'* ]] || die 'refusing a real run whose identity contains DRY RUN'
    [[ $identity =~ ^.+\ \<[^[:space:]\>]+\>$ ]] || die 'identity must look like Name <email>'
    uid=$identity
    title=$REAL_ITEM_TITLE
  fi
  target_repo=$repo
  target_vault=$vault
  dry_run_mode=$dry_run

  local tool
  for tool in "${tools[@]}"; do
    need "$tool"
  done
  fstype=$(findmnt -n -o FSTYPE /dev/shm) || die 'could not tell the filesystem type of /dev/shm'
  [[ $fstype == tmpfs ]] || die "/dev/shm is ${fstype:-missing}, not tmpfs"
  process_sub_is_pipe || die 'process substitution is not a pipe; refusing to continue'

  work=$(mktemp -d /dev/shm/acwm-gpg.XXXXXXXX)
  chmod 700 "$work"
  GNUPGHOME=$work/gnupg
  mkdir -m 700 "$GNUPGHOME" "$work/tmp"
  export GNUPGHOME
  export TMPDIR=$work/tmp
  trap cleanup EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM

  builtin printf '%s\n' 'allow-loopback-pinentry' >"$GNUPGHOME/gpg-agent.conf"
  builtin printf '%s\n' 'pinentry-mode loopback' 'no-tty' >"$GNUPGHOME/gpg.conf"
  chmod 600 "$GNUPGHOME/gpg-agent.conf" "$GNUPGHOME/gpg.conf"

  if ! gh auth status >"$work/ghauth.out" 2>"$work/ghauth.err"; then
    scrub_show "$work/ghauth.err"
    shred_files "$work/ghauth.out" "$work/ghauth.err"
    die 'gh is not authenticated'
  fi
  shred_files "$work/ghauth.out" "$work/ghauth.err"
  if ! gh repo view "$repo" --json nameWithOwner >"$work/repo.out" 2>"$work/repo.err"; then
    scrub_show "$work/repo.err"
    shred_files "$work/repo.out" "$work/repo.err"
    die "repository is not visible: ${repo}"
  fi
  shred_files "$work/repo.out" "$work/repo.err"

  if ! op --cache=false whoami >"$work/whoami.out" 2>"$work/whoami.err"; then
    scrub_show "$work/whoami.err"
    shred_files "$work/whoami.out" "$work/whoami.err"
    die 'op is not signed in. Run op signin on this machine, then retry.'
  fi
  shred_files "$work/whoami.out" "$work/whoami.err"
  if ! op --cache=false vault get "$vault" >"$work/vault.out" 2>"$work/vault.err"; then
    scrub_show "$work/vault.err"
    shred_files "$work/vault.out" "$work/vault.err"
    die "1Password vault is not readable: ${vault}"
  fi
  shred_files "$work/vault.out" "$work/vault.err"

  if op --cache=false item get "$title" --vault "$vault" --fields label=title >"$work/itemget.out" 2>"$work/itemget.err"; then
    shred_files "$work/itemget.out" "$work/itemget.err"
    die "1Password item already exists in ${vault}: ${title}"
  fi
  errtext=$(cat -- "$work/itemget.err" && builtin printf x) || true
  errtext=${errtext%x}
  shred_files "$work/itemget.out" "$work/itemget.err"
  if [[ $errtext != *"isn't an item"* && $errtext != *'not found'* && $errtext != *'Could not find'* && $errtext != *'could not be found'* ]]; then
    if secret_in_text "$errtext"; then
      die 'could not check for an existing 1Password item'
    fi
    builtin printf '%s\n' "$errtext" >&2
    die 'could not check for an existing 1Password item'
  fi
  unset errtext

  if ! gh secret list --repo "$repo" --app actions --json name >"$work/secrets.out" 2>"$work/secrets.err"; then
    scrub_show "$work/secrets.err"
    shred_files "$work/secrets.out" "$work/secrets.err"
    die 'could not list GitHub Actions secrets'
  fi
  errtext=$(cat -- "$work/secrets.out" && builtin printf x) || true
  errtext=${errtext%x}
  shred_files "$work/secrets.out" "$work/secrets.err"
  if [[ $errtext =~ \"name\"[[:space:]]*:[[:space:]]*\"${SECRET_SUBKEY}\" ]]; then
    die "GitHub secret already exists: ${SECRET_SUBKEY}"
  fi
  if [[ $errtext =~ \"name\"[[:space:]]*:[[:space:]]*\"${SECRET_PASS}\" ]]; then
    die "GitHub secret already exists: ${SECRET_PASS}"
  fi
  unset errtext

  local raw
  raw=$(openssl rand -base64 48) || die 'openssl rand failed'
  raw=${raw//$'\n'/}
  raw=${raw//$'\r'/}
  ((${#raw} >= 32)) || die 'openssl rand returned a short passphrase'
  passphrase=$raw
  unset raw

  gpg_with_pass --quick-generate-key "$uid" rsa4096 cert "$master_expiry" >"$work/gen.out" 2>"$work/gen.err" || {
    scrub_show "$work/gen.err"
    die 'master key generation failed'
  }
  shred_files "$work/gen.out" "$work/gen.err"

  capture colon gpg --batch --no-tty --with-colons --with-subkey-fingerprints --list-keys
  parse_keys "$colon"
  unset colon
  [[ -n $master_fpr ]] || die 'master key generation produced no fingerprint'

  gpg_with_pass --quick-add-key "$master_fpr" rsa4096 sign "$subkey_expiry" >"$work/add.out" 2>"$work/add.err" || {
    scrub_show "$work/add.err"
    die 'signing subkey generation failed'
  }
  shred_files "$work/add.out" "$work/add.err"

  capture colon gpg --batch --no-tty --with-colons --with-subkey-fingerprints --list-keys
  parse_keys "$colon"
  unset colon
  require_key_shape

  shopt -s nullglob
  revs=("$GNUPGHOME"/openpgp-revocs.d/*.rev)
  shopt -u nullglob
  if ((${#revs[@]} > 0)); then
    IFS= read -r first <"${revs[0]}" || true
    if [[ $first == '-----BEGIN PGP'* ]]; then
      read_exact revoke_armor "${revs[0]}"
    fi
    shred_files "${revs[@]}"
  fi
  if [[ ! ( ${revoke_armor:-} == '-----BEGIN PGP'* ) ]]; then
    capture revoke_armor gpg_with_pass --gen-revoke "$master_fpr"
  fi
  [[ $revoke_armor == '-----BEGIN PGP'* ]] || die 'revocation certificate is missing'
  normalize_armor revoke_armor

  capture master_armor gpg_with_pass --armor --export-secret-keys "$master_fpr"
  [[ $master_armor == *'PRIVATE KEY BLOCK'* ]] || die 'master secret export is missing'
  normalize_armor master_armor
  classify_packets "$(packets_of "$master_armor")"
  assert_master_packets

  capture sub_armor gpg_with_pass --armor --export-secret-subkeys "${sub_fpr}!"
  [[ $sub_armor == *'PRIVATE KEY BLOCK'* ]] || die 'signing subkey export is missing'
  normalize_armor sub_armor
  classify_packets "$(packets_of "$sub_armor")"
  assert_subkey_packets

  capture pub_armor gpg --batch --no-tty --armor --export "$master_fpr"
  [[ $pub_armor == *'PUBLIC KEY BLOCK'* ]] || die 'public key export is missing'
  normalize_armor pub_armor
  if ((dry_run)); then
    pub_path=$work/signing-public-key.asc
  else
    case $public_key in
      "$work" | "$work"/*)
        die 'public key path is inside the temporary directory'
        ;;
    esac
    [[ -d $(dirname -- "$public_key") ]] || die "public key directory does not exist: $(dirname -- "$public_key")"
    pub_path=$public_key
  fi
  (
    umask 022
    builtin printf '%s' "$pub_armor" >"$pub_path"
  )

  if ((dry_run)); then
    note='DRY RUN DO NOT TRUST. Throwaway key created to prove the provisioning path. Not for package signing.'
  else
    note='acwm release signing master key. Certify-only. Not for CI. GitHub Actions secrets ACWM_GPG_SIGNING_SUBKEY and ACWM_GPG_SIGNING_PASSPHRASE hold only the signing subkey and its passphrase.'
  fi
  build_item_json "$title" "$note"

  if ! builtin printf '%s' "$item_json" | op --cache=false --format=json item create --vault "$vault" --category 'Secure Note' --title "$title" - >"$work/op.out" 2>"$work/op.err"; then
    scrub_show "$work/op.err"
    shred_files "$work/op.out" "$work/op.err"
    unset item_json
    die 'op item create failed'
  fi
  unset item_json
  item_id=
  local response
  response=$(cat -- "$work/op.out" && builtin printf x) || true
  response=${response%x}
  shred_files "$work/op.out" "$work/op.err"
  if [[ $response != *"\"${title}\""* ]]; then
    unset response
    die 'op item create response did not contain the item title'
  fi
  if [[ $response =~ \"id\"[[:space:]]*:[[:space:]]*\"([A-Za-z0-9]{26})\" ]]; then
    item_id=${BASH_REMATCH[1]}
  fi
  unset response
  [[ -n $item_id ]] || die 'op item create did not return an item id'
  if ((dry_run)); then
    dry_run_item_id=$item_id
  fi

  if ! builtin printf '%s' "$sub_armor" | gh secret set "$SECRET_SUBKEY" --repo "$repo" --app actions >"$work/gh1.out" 2>"$work/gh1.err"; then
    scrub_show "$work/gh1.err"
    shred_files "$work/gh1.out" "$work/gh1.err"
    die "gh secret set failed for ${SECRET_SUBKEY}"
  fi
  shred_files "$work/gh1.out" "$work/gh1.err"
  dry_run_set_subkey=$dry_run

  if ! builtin printf '%s' "$passphrase" | gh secret set "$SECRET_PASS" --repo "$repo" --app actions >"$work/gh2.out" 2>"$work/gh2.err"; then
    scrub_show "$work/gh2.err"
    shred_files "$work/gh2.out" "$work/gh2.err"
    die "gh secret set failed for ${SECRET_PASS}"
  fi
  shred_files "$work/gh2.out" "$work/gh2.err"
  dry_run_set_pass=$dry_run

  dry_run_item_deleted=0
  dry_run_subkey_deleted=0
  dry_run_pass_deleted=0
  if ((dry_run)); then
    delete_dry_run_remote
    [[ ${dry_run_item_deleted:-0} -eq 1 ]] || die "dry-run could not delete the 1Password item ${dry_run_item_id}"
    [[ ${dry_run_subkey_deleted:-0} -eq 1 ]] || die "dry-run could not delete ${SECRET_SUBKEY}"
    [[ ${dry_run_pass_deleted:-0} -eq 1 ]] || die "dry-run could not delete ${SECRET_PASS}"
    dry_run_item_id=
    dry_run_set_subkey=0
    dry_run_set_pass=0
  fi

  builtin printf '%s\n' \
    "fingerprint: ${master_fpr}" \
    "master key id: ${master_keyid}" \
    "master created: $(fmt_date "$master_created")" \
    "master expires: $(fmt_date "$master_expires")" \
    "signing subkey fingerprint: ${sub_fpr}" \
    "signing subkey id: ${sub_keyid}" \
    "signing subkey created: $(fmt_date "$sub_created")" \
    "signing subkey expires: $(fmt_date "$sub_expires")" \
    "1password vault: ${vault}" \
    "1password item: ${title}" \
    "github secret: ${SECRET_SUBKEY}" \
    "github secret: ${SECRET_PASS}" \
    "public key: ${pub_path}"
  if ((dry_run)); then
    builtin printf '%s\n' \
      'dry-run: test 1Password item deleted' \
      'dry-run: test GitHub secrets deleted' \
      'dry-run: public key was kept only on tmpfs and will be removed'
  fi
}

run_main "$@"
