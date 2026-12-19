# Security policy

## Reporting a vulnerability

Please do not report security problems in public issues.

Use GitHub's private vulnerability reporting instead:
open the repository's **Security** tab and choose **Report a vulnerability**
(direct link: <https://github.com/carlomontec/CalculiX-GraphiX-GLFW/security/advisories/new>).
Only the maintainer can see the report.

Useful information to include:

- the CGX version or commit (`cgx_glfw -v`, release tag or commit hash) and the operating system;
- the input that triggers the problem (for example a small `.frd`, `.inp`, `.fbd`/`.fbl` or `.stl` file) and the command line used;
- what happens (crash, memory error, unexpected file access or command execution) and, if known, the affected source file.

This project is maintained by one person in their spare time, so there is no fixed response time.
Reports are usually acknowledged within a few days. Fixes are published as a new release, and
the advisory is made public after the fix is available.

## Supported versions

Fixes are made on `main` and published in the next release. Older releases are not updated.

## Scope

CGX reads model and result files and runs batch scripts. The `sys` command in `.fbd`/`.fbl`
scripts runs a system command by design. It is locked by default: CGX asks before running it unless
`ALLOW_SYS` is set in the user's `~/.cgx` file. Once unlocked, running a script from an untrusted
source is equivalent to running a shell script from that source, so that behaviour is out of scope.
Crashes, memory errors or a way around the `sys` lock caused by malformed input files are in scope.

Problems that also exist in the original CalculiX GraphiX 2.23 are welcome here too; where
relevant they will be passed on to the upstream author.
Problems in the CalculiX solver (CCX) or in bundled third-party libraries should also be reported
to their respective projects (see [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md)).
