# NyaTerm patch series

Base: marchaesen/vcxsrv master d0a1eaf7ee15fcdf4f683388a88fec49078e6408.

## Loopback-only X11 listeners

The NyaTerm component is a local SSH display endpoint. Bind INET server
listeners to 127.0.0.1 and ::1 instead of wildcard addresses. The component
helper also disables IPv6 listeners and supplies a private Xauthority file.
No client connection logic or upstream access-control checks are changed.

Build with the upstream Windows/WSL buildall.sh 1 <jobs> R procedure.
The independently released nyaterm-plugins X11 component pins this commit.

Validation: inspected SocketINETCreateListener and confirmed both server
address families bind loopback. Linux source assertions pass. Windows build,
listener inspection, authenticated/rejected X11 handshakes and desktop smoke
validation are required before signing or publishing the component.

## Configurable parser build tools

The mhmake lexer/parser generation scripts resolve win_flex and win_bison from
PATH and Python from PYTHON3 (default python.exe). Propagate generation errors
instead of reporting success with missing sources. This removes the developer
machine's C:\winflexbison and C:\Python39 assumptions.

Validation: Windows CI built freetype, OpenSSL and pthreads successfully, then
identified the missing hard-coded tool paths. Script inspection confirms that
both generator and Python failures propagate. The updated full Windows build
and actual runtime smoke tests remain required before publication.

The XKB and XWin parser generation scripts use the same PATH-based tool
resolution and error propagation. Validated by reviewing all remaining
winflexbison references; native compilation is covered by the component CI.

## Native POSIX generation without a WSL distribution

Route the atom and keyboard-data generators through POSIX_SHELL (default wsl,
retaining upstream behavior). Native Windows CI supplies Git Bash explicitly.
Normalize the XKB install prefix with cygpath when available, fail immediately
on generator errors, and omit optional gettext translations of keyboard-layout
metadata. The runtime keyboard definitions and compatibility rules are retained.

Validation: the atom generator runs successfully under Bash on Linux. Windows CI
identified the original WSL dependency after compiling the parser tools, native
dependencies and X server sources. Native Windows generation and runtime tests
remain part of the component validation workflow.

## Portable Mesa parser generation

Resolve the remaining Mesa GLSL and assembly parser generators from PATH,
matching the other parser scripts. Windows CI run 45979098913 successfully
linked VcXsrv and generated Mesa sources before exposing these remaining
C:/winflexbison paths. Both Mesa makefile.srcs files now retain the original
generator arguments while resolving the pinned winflexbison installation.

Validation: git diff --check and a repository-wide tracked-file search confirm
that no active parser command still uses the fixed winflexbison directory.
The full Windows build and runtime smoke tests are rerun by component CI.
