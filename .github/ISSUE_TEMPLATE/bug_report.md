---
name: Bug report
about: Something in acwm isn't working correctly
title: ""
labels: "A: bug"
assignees: ""
---

## Checklist

- [ ] I have tested this on the latest acwm version (master branch) and the required wlroots.

## Info

acwm version (`acwm -v`):
wlroots version:

## Steps to reproduce

1.
2.
3.

## Crash backtrace

Build a debug binary for a usable stack trace:

```bash
zig build -Doptimize=Debug -Dversion=debug --prefix=/tmp/acwm-debug
/tmp/acwm-debug/bin/acwm -d
```

Paste the log/stack here:

```
```

## Log output

Compositor log (`acwm -d`, or `~/.cache/acwm/log` if enabled):

```
```
