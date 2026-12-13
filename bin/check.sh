# shellcheck shell=bash
# Sourced by the shell suites that are a list of checks rather than a table of verdicts, and by
# bin/test.sh, which judges what they printed rather than reading their exit status alone.
fails=0
# What a passing run executed, which is the number doctrine/testing.md is about: a verdict reporting
# only failures says the same thing about a suite that ran 40 checks and one that ran none.
passes=0
# name condition: the condition is eval'd, so each check reads as what it asserts.
#
# EVALUATED WITH pipefail OFF, AND THE SUITE'S OWN SETTING PUT BACK. A condition is an ASSERTION, so
# its verdict is the CONSUMER's: `producer | grep -q X` is asking whether X is there. `grep -q` exits
# as soon as it matches, the producer then takes SIGPIPE, and under `set -o pipefail` the pipeline
# reports 141 -- which fails a check whose assertion MATCHED, and passes a negated one that should
# have failed. The second direction is the dangerous one: a `! producer | grep -q X` that finds X is
# the check doing its job, and 141 inverted is a pass.
#
# Exposure scales with how much the producer still has to write when the consumer leaves -- but
# NOT against a fixed 64 KiB, and a producer smaller than that is not safe. A pipe is 16 pages by
# default, and `fs.pipe-user-pages-soft` (16384 pages) caps every NEW pipe to a single page once one
# unprivileged user's pipes together pass it. A run of 136 suites passes it, so the pipe a late
# pipeline gets is a fraction of the one an early pipeline got, and nothing in the condition says so.
#
# Measured 2026-12-13 on a 20,561-byte producer -- 0.31x a default pipe, which is why it was first
# read as unable to block at all:
#
#   pipe 65536 B   0/30 fail        pipe 8192 B   30/30 fail  (sed killed by SIGPIPE)
#   pipe 16384 B   7/30 fail        pipe 4096 B   30/30 fail
#
# The 16 KiB row is the shape this reaches a reviewer in: intermittent, on an assertion that matched,
# with the same bytes passing on a re-run. That is exactly what it did -- a suite reporting
# `130 passed, 1 failed` on one GitHub-hosted runner and all-green on a re-run of the identical head
# commit on another, where the two were taken for an unexplained flake until the pipe was measured
# rather than assumed. The producer's size is therefore evidence about nothing on its own: the
# question is its size against the pipe it actually got, and a suite cannot know that.
#
# WHY HERE AND NOT AT THE CALL SITES. `grep -q X <(producer)` and `[ "$(producer | grep -c X)" -gt 0 ]`
# both work (0/60 each). So does `producer | grep -c X >/dev/null` under GNU grep 3.12 (0/60), which
# is the repair 129 conditions across 18 suites in that tenant already carry -- though NOT under
# ugrep 7.8.4, which treats a /dev/null stdout as `-q` and still exits early (60/60), so the call-site
# repair is correct only for the grep it was measured against. Capturing the producer into a variable
# first does not work at all: the early exit moves onto the `printf` that replays it (60/60). Every
# form that does work rewrites the assertion into something that reads less like what it asserts, at
# every site, for ever -- while this is one place every suite already passes through.
#
check() { # name condition
  # The condition is eval'd IN THIS FUNCTION'S SCOPE, with $? still the preceding command's. Both of
  # those are load-bearing and were undocumented until a fix broke 72 checks across 17 suites:
  #   - 49 conditions are `[ $? -ne 0 ]` or `[ "$?" = 2 ]` over a command run on the line above, so
  #     any statement evaluated ahead of the condition answers for that command instead.
  #   - 42 read a suite variable named `rc`, and 2 one named `prev`, so a local of either name here
  #     resolves to the harness's value rather than the suite's.
  # Hence `_check_`-prefixed locals and _check_rc: every name this function introduces has to be one
  # no suite would write, and $? has to be captured first and then put back.
  local _check_prev=$? _check_pf=0 _check_st=0
  if [ -o pipefail ]; then _check_pf=1; fi
  set +o pipefail
  _check_rc "$_check_prev"; eval "$2" || _check_st=$?
  if [ "$_check_pf" = 1 ]; then set -o pipefail; fi
  if [ "$_check_st" = 0 ]; then printf "  ok    %s\n" "$1"; passes=$((passes+1))
  else printf "  FAIL  %s\n" "$1"; fails=$((fails+1))
  fi
}
# Puts $? back to what it was when check() was entered, without the fork `( exit n )` would cost on
# every check in every suite. It is a name this file owns, so bin/test.test.sh's OWNED list carries
# it and no suite may define one of its own.
_check_rc() { return "$1"; }
# verdict_line name passes fails: the one line a suite ends with. It is a function rather than two
# printfs inside `finish` because bin/test.sh rebuilds this line from the `ok` and `FAIL` lines a
# suite printed and refuses the suite unless its last line is that line byte for byte — so the shape
# has one home, and the two counts either side of that comparison are what stay independent. A
# shared formatter cannot make two different counts agree.
#
# Named `verdict_line` rather than `verdict` because three suites in this repository define
# `verdict()` of their own after sourcing this file, and a dozen more could: a name this file calls
# is a name this file owns, and taking `verdict` would have had `finish` print `deny` or `ask` as a
# suite's verdict with nothing announcing the substitution. bin/test.test.sh asserts that no suite
# shadows a name owned here.
#
# Zero checks has its own wording rather than `all passed (0 checks)`, which is the sentence this
# whole mechanism exists to stop being printable.
verdict_line() { # name passes fails
  local total=$(( $2 + $3 ))
  if [ "$total" -eq 0 ]; then printf '%s: no checks ran\n' "$1"
  elif [ "$3" -eq 0 ]; then printf '%s: all passed (%d checks)\n' "$1" "$total"
  else printf '%s: %d failed (%d checks)\n' "$1" "$3" "$total"
  fi
}
# The last line, and the exit status test.sh reads as the verdict.
#
# The failing arm exits; the passing one returns, and that asymmetry is deliberate twice over.
# bin/test.sh refuses any suite whose last line is not the verdict its own output implies, and it
# names the line it saw — so a suite that prints after `finish` is reported, by name, with both
# lines shown. Exiting here would make that output impossible to emit rather than refused, which
# hides the defect instead of catching it: the weaker instrument, silently preferred.
#
# It also cost something measured. A function that exits on every path makes the end of every
# script sourcing this file unreachable, and shellcheck then reports every helper a suite invokes
# only through `check`'s eval as never invoked — SC2329 in 0.11.0, SC2317 once per command inside
# the helper in 0.9.0. That took three files in two repositories red on a sweep nothing in this
# repository runs, and it was a consumer's own sweep that found it, after the deploy. `exit` still
# runs EXIT traps on the failing arm, so the suites that install `trap 'rm -rf "$t"' EXIT` clean up.
#
# Zero checks is a failure. A suite that ran none is the case a green run cannot distinguish from a
# suite that passed, and it is the shape a truncated file, a stray `exit 0` and a sourcing error all
# arrive in.
finish() {
  local name=${0##*/}
  name=${name%.test.sh}
  verdict_line "$name" "$passes" "$fails"
  if [ "$fails" -ne 0 ] || [ "$((passes + fails))" -eq 0 ]; then exit 1; fi
}
# scratch_repo dir path...: a fresh repository at dir whose index holds just these paths.
scratch_repo() {
  local repo=$1 path
  shift
  rm -rf "$repo" && git init -q "$repo"
  for path in "$@"; do mkdir -p "$repo/$(dirname "$path")" && echo x >"$repo/$path"; done
  git -C "$repo" add -A
}
