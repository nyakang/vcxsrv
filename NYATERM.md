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
