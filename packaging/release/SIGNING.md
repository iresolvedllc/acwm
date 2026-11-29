# Release signing keys

`provision-signing-key.sh` creates the acwm package signing key. A human runs it on a clean machine. The script stores the master key in 1Password and uploads only the signing subkey and its passphrase as GitHub Actions secrets.

The release workflow does not sign artifacts yet. This script does not edit `.github/workflows/release.yml`.

## Decisions

- GitHub secrets are repository secrets on `iresolvedllc/acwm`, not organization secrets. Names: `ACWM_GPG_SIGNING_SUBKEY` and `ACWM_GPG_SIGNING_PASSPHRASE`, for the Actions app.
- The master key is certify-only RSA 4096 and expires in 2 years. The signing subkey is sign-only RSA 4096 and expires in 1 year. Ed25519 is not used.
- The key is for RPM signatures, and later for debs and Arch packages if we publish those. Void XBPS uses its own repo key. Gentoo, Guix, and Nix do not consume this OpenPGP key today.
- The 1Password vault is a required argument. Use `iResolved, LLC Info`. The script does not change who can read the vault. Give a second person access to that item before relying on it.
- The real-run identity is a required argument, for example `ACWM Release Signing <releases@example>` with a real project address. Dry-run ignores it and uses `DRY RUN DO NOT TRUST <dry-run@invalid>`.

## Before you run it

Run this on a clean, trusted machine. Do not run it on a shared box or a machine with an agent session attached. The agent that wrote the script does not run it.

Sign in first:

```sh
op signin
gh auth status
```

`op whoami` must succeed without using a cached session. The script calls `op --cache=false`.

Create a private scratch repository for the dry-run. The script refuses `--dry-run` against `iresolvedllc/acwm`. It deletes the test 1Password item and the two test secrets at the end. It does not delete the scratch repository.

## Dry-run

```sh
packaging/release/provision-signing-key.sh \
  --dry-run \
  --repo OWNER/scratch \
  --vault 'iResolved, LLC Info' \
  --identity 'ACWM Release Signing <releases@example>'
```

A successful dry-run prints the fingerprint, key ids, expiry dates, the secret names, and confirmation that the test item and both test secrets were deleted. The throwaway public key stays on tmpfs and is removed on exit.

If 1Password rejects the armored key, stop. Do not switch the script to write secrets to a file. The error text is withheld when it contains key material.

## Real run

```sh
packaging/release/provision-signing-key.sh \
  --confirm-real-run \
  --repo iresolvedllc/acwm \
  --vault 'iResolved, LLC Info' \
  --identity 'ACWM Release Signing <releases@example>'
```

The public key is written to `./signing-public-key.asc` unless you pass `--public-key`. That file is public. The master secret, the passphrase, and the revocation certificate are not written to a persistent path.

Printed output is the fingerprint, key ids, dates, vault, item title, secret names, and the public-key path.

## After the real run

1. Open the 1Password item `ACWM release signing key` and confirm the fingerprint matches the script output.
2. Confirm `ACWM_GPG_SIGNING_SUBKEY` and `ACWM_GPG_SIGNING_PASSPHRASE` exist on `iresolvedllc/acwm`. Values are not viewable.
3. Give a second person access to the vault item.
4. Add calendar reminders for the subkey expiry (1 year) and the master expiry (2 years).
5. Publish `signing-public-key.asc` and the fingerprint in more than one place so users can cross-check them.
6. A later change can add a workflow that imports the subkey, signs a dummy artifact, and verifies it with only the public key.

## Rotation and revocation

Routine rotation keeps the same master key. On a clean machine, take the master key from 1Password, add a new sign-only subkey, replace `ACWM_GPG_SIGNING_SUBKEY`, and publish the updated public key.

On compromise, publish the revocation certificate stored in the 1Password item, replace the GitHub secrets, and re-sign recent releases. Importing that certificate revokes the whole key.

## Agent verification

Checked against GnuPG 2.4.9 (`gpg --dump-options` and the installed man page), `gh` 2.103.0, and `op` 2.41.0. The agent ran `bash -n` and `--self-test` only. It did not run `--dry-run` or the real run, and it did not see key material. The human dry-run is what proves the 1Password and GitHub calls.

- Secrets move through shell variables, pipes, and fd 3. `gpg_with_pass` (line 168) writes the passphrase with a shell builtin onto a pipe attached to the same `gpg` command. `process_sub_is_pipe` (line 438) refuses to continue unless that pipe is a fifo. The public key is the only persistent file. tmpfs files are shredded by `cleanup` (line 390).
- `trap cleanup EXIT` (line 689) runs on success and on failure. INT and TERM call `exit`, which runs the same trap. Dry-run deletes the test item and test secrets from this trap if the script dies after creating them.
- No command receives key material in argv. `gh secret set` reads stdin (lines 864 and 872). `op item create` reads a JSON template on stdin (line 839). There is no `--body`, no `--passphrase-file`, and no `--reveal`. `scrub_show` (line 124) withholds tool output that contains the passphrase or a PGP header.
- The script uses `set -euo pipefail`. Expansions that carry key material are quoted. The signing subkey id is `"${sub_fpr}!"` so the `!` is not globbed.
- Key generation uses `--quick-generate-key` with usage `cert` and `--quick-add-key` with usage `sign` (lines 763 and 774), which is the GnuPG 2.4 form. `--batch`, `--pinentry-mode loopback`, and `--passphrase-fd` match the installed man page: together they set the new passphrase without a prompt. `--export-secret-subkeys` with a trailing `!` (line 807) is checked with `gpg --list-packets` so the primary secret is a gnu-dummy stub before upload.
- Dry-run and the real run share `run_main`. They differ in the user id (line 662), the public-key path (line 816), and the delete at the end (line 884).

`--self-test` checks the fifo, JSON escaping, the scrubber, trailing-newline capture, the packet classifier, the forbidden-flag scan, and that a dummy passphrase is absent from `/proc/self/environ` and from child command lines.
