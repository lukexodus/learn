## Virtual Serial Ports and COM Port Redirection


### Overview

A **virtual serial port** is a software-created endpoint that applications open and use exactly as they would a physical UART-backed port (`COM3` on Windows, `/dev/ttyS0` or `/dev/ttyUSB0` on Linux). No physical UART sits behind it. The data is instead supplied by another program, a network connection, a USB device, a hypervisor, or a paired virtual port.

**COM port redirection** is the broader practice of making a serial port that physically lives somewhere else appear as a local port. The remote port might be on a serial device server, in another virtual machine, or on the client side of a remote desktop session.

Industrial automation depends heavily on both techniques for three reasons:

- A large installed base of SCADA, HMI, configuration, and historian software only knows how to talk to `COMn`.
- Field devices (PLCs, RTUs, drives, meters, analyzers) often expose only RS-232/RS-485 with protocols such as Modbus RTU, DF1, or vendor ASCII.
- Plant architectures increasingly place compute (servers, VMs, containers) far from the field wiring, so the serial link must be extended over Ethernet.

**Key Points**

- A virtual serial port preserves the *application-facing* API but not necessarily the *electrical or timing* behavior of a real UART.
- COM port redirection is a transparent byte tunnel. It does not interpret protocol content, unlike a protocol gateway.
- Timing-sensitive protocols (notably Modbus RTU) can break when serial frames traverse a packet network unless the redirector is tuned.
- Serial-over-IP traffic is typically unauthenticated and unencrypted unless explicitly secured.

### Why Industrial Systems Need Them

| Driver | Typical scenario |
| --- | --- |
| Legacy software | A vendor configuration tool only accepts `COM1`–`COM9` and cannot open a TCP socket |
| Distance and consolidation | A PLC in a remote pump station is reached from a control room over Ethernet instead of a long RS-232 run |
| Virtualization | A SCADA server runs in a VM and needs access to serial devices attached to the hypervisor host or a device server |
| Port multiplication | One server needs 16–32 serial links without installing multi-port PCIe cards |
| Testing and simulation | A developer connects an HMI to a simulated PLC with no hardware, using a virtual null-modem pair |
| Protocol analysis | A virtual port sits between application and device to log traffic |
| Hardware replacement | A failed on-board serial port is replaced by a USB adapter or device server while preserving the port name the software expects |

### Taxonomy of Techniques

| Category | Example technologies | Data source/sink |
| --- | --- | --- |
| Virtual null-modem pair | com0com, tty0tty, `socat` PTY pairs, commercial virtual serial port drivers | The other end of the pair |
| Serial-over-IP redirection (driver-based) | Vendor "Real COM"/redirector drivers (e.g., Moxa NPort, Digi RealPort, Lantronix CPR) | Remote device server serial port |
| Serial-over-IP (standards-based) | RFC 2217 (Telnet COM Port Control Option), raw TCP tunnels | Remote server or device server |
| USB-to-serial virtual COM | USB CDC-ACM, FTDI VCP, CP210x, CH340 | USB device with a UART bridge |
| Hypervisor passthrough/mapping | VMware, Hyper-V, QEMU, VirtualBox virtual serial ports | Host physical port, named pipe, or TCP socket |
| Remote session redirection | RDP/Citrix COM port mapping | Client machine's local serial port |
| Container device mapping | Docker `--device`, Kubernetes device plugins | Host `/dev/tty*` node |
| Wireless serial | Bluetooth SPP (RFCOMM) | Remote Bluetooth device |

### How the Operating System Models a Serial Port

#### Windows

Applications reach a serial port through the Win32 communications API:

- `CreateFile("\\\\.\\COM12", ...)` opens the port. The `\\.\` prefix is required for port numbers above 9.
- `GetCommState`/`SetCommState` with the `DCB` structure configure baud rate, parity, data bits, stop bits, and flow control.
- `SetCommTimeouts` with `COMMTIMEOUTS` controls read/write timeout behavior.
- `ReadFile`/`WriteFile`, `WaitCommEvent`, `EscapeCommFunction`, and `GetCommModemStatus` perform I/O and control-line handling.

Underneath, a kernel driver stack services `IOCTL_SERIAL_*` requests. A virtual serial driver implements the same IOCTL interface, which is why unmodified applications cannot tell it from hardware. Key system facts:

- Active serial ports are enumerated under the registry key `HKLM\HARDWARE\DEVICEMAP\SERIALCOMM`.
- The assigned COM numbers are tracked in the COM Name Arbiter database (`HKLM\SYSTEM\CurrentControlSet\Control\COM Name Arbiter`), which is why stale "phantom" ports can block reuse of a number.
- Kernel-mode virtual serial drivers must satisfy Windows driver signing requirements. Unsigned drivers can fail to load on systems enforcing signature checks. Behavior varies by Windows version and policy.

PowerShell inspection:

```powershell
# List serial ports known to the system
Get-CimInstance Win32_SerialPort | Select-Object DeviceID, Name, Description

# .NET view of currently available port names
[System.IO.Ports.SerialPort]::GetPortNames()

# Registry view of active ports
Get-ItemProperty "HKLM:\HARDWARE\DEVICEMAP\SERIALCOMM"
```

A minimal native open-and-configure sequence:

```c
#include <windows.h>

HANDLE open_port(void) {
    HANDLE h = CreateFileW(L"\\\\.\\COM12", GENERIC_READ | GENERIC_WRITE,
                           0, NULL, OPEN_EXISTING, 0, NULL);
    if (h == INVALID_HANDLE_VALUE) return h;

    DCB dcb = { 0 };
    dcb.DCBlength = sizeof(DCB);
    GetCommState(h, &dcb);
    dcb.BaudRate = CBR_9600;
    dcb.ByteSize = 8;
    dcb.Parity   = EVENPARITY;
    dcb.StopBits = ONESTOPBIT;
    SetCommState(h, &dcb);

    COMMTIMEOUTS to = { 0 };
    to.ReadIntervalTimeout        = 20;   /* max gap between bytes (ms) */
    to.ReadTotalTimeoutConstant   = 500;  /* overall read timeout (ms)  */
    to.ReadTotalTimeoutMultiplier = 0;
    to.WriteTotalTimeoutConstant  = 500;
    SetCommTimeouts(h, &to);
    return h;
}
```

`ReadIntervalTimeout` acts as an inter-character timeout. When bytes arrive via a network redirector, gaps between bytes can be larger than on a real UART, so values tuned for local hardware may truncate reads.

#### Linux

Serial devices are TTY character devices:

| Node | Origin |
| --- | --- |
| `/dev/ttyS*` | On-board or PCI 16550-compatible UARTs |
| `/dev/ttyUSB*` | USB-serial adapters (FTDI, CP210x, CH341, PL2303) |
| `/dev/ttyACM*` | USB CDC-ACM devices |
| `/dev/pts/*` | Pseudo-terminal slave (PTY) devices, the basis of most software virtual ports |
| `/dev/serial/by-id/*`, `/dev/serial/by-path/*` | Stable udev-created symlinks |

A PTY is a master/slave pair. A program holds the master end while the application opens the slave end as if it were a serial port. Tools such as `socat` use this mechanism to create virtual ports. Configuration is through `termios` (`stty`, `tcsetattr`), and user access usually requires membership in the `dialout` (or `uucp`) group.

#### macOS

USB serial devices appear as paired nodes: `/dev/cu.*` (call-out, for initiating connections) and `/dev/tty.*` (call-in). `cu.*` is generally preferred for applications that open ports directly.

### Virtual Null-Modem Pairs

A virtual null-modem pair creates two ports, A and B. Bytes written to A are readable on B, and vice versa. Control lines are cross-wired as in a physical null-modem cable:

| Signal on port A | Appears on port B as |
| --- | --- |
| TXD | RXD |
| RTS | CTS |
| DTR | DSR (and typically DCD) |

Common uses:

- Connect a SCADA driver (on `COM10`) to a PLC simulator (on `COM11`).
- Insert a logging or filtering "man-in-the-middle" program between an application and a device.
- Regression-test serial drivers in CI without hardware.

**Windows (com0com family)** uses a kernel driver and a `setupc` command-line tool. Commands are version-dependent, so verify against the installed release:

```text
setupc.exe list
setupc.exe install PortName=COM10 PortName=COM11
setupc.exe change CNCA0 EmuBR=yes
setupc.exe remove 0
```

The `EmuBR` (baud-rate emulation) parameter makes the driver pace data at the configured baud rate instead of delivering it instantly. Without it, a virtual pair transfers data far faster than any real serial link and hides timing bugs.

**Linux (`socat`)**:

```bash
socat -d -d pty,raw,echo=0,link=/tmp/vcom0 pty,raw,echo=0,link=/tmp/vcom1
```

This produces two PTYs symlinked to `/tmp/vcom0` and `/tmp/vcom1`. Applications open those paths like ordinary serial devices. Note that PTYs generally accept termios settings (baud, parity) without enforcing them, so mismatched baud rates do not cause errors as they would on a real wire.

**Limitations of virtual pairs**

- No electrical layer: no framing/parity errors, noise, or line-driver behavior unless the driver emulates them.
- Timing is idealized unless baud emulation is enabled.
- Modem-control semantics and break handling differ between implementations.

### Serial-over-IP: COM Port Redirection

A **serial device server** (also called a terminal server or serial-to-Ethernet gateway) has one or more physical serial ports (RS-232/422/485) and an Ethernet interface. The redirection path is:

1. The application opens a virtual `COMn` on the host.
2. A redirector driver on the host captures the port's I/O and configuration changes.
3. The driver exchanges data and settings with the device server over TCP/IP.
4. The device server drives its physical UART with those settings.

(svg_diagram) Data path overview:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" role="img">
<title>COM Port Redirection Data Path (svg_diagram)</title>
<rect width="800" height="320" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">COM Port Redirection Data Path (svg_diagram)</text>
<rect x="20" y="50" width="280" height="240" rx="8" fill="#eef3fb" stroke="#35557f" stroke-width="2" />
<text x="160" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SCADA / HMI Host (Windows)</text>
<rect x="40" y="86" width="240" height="40" rx="4" fill="#ffffff" stroke="#35557f" />
<text x="160" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Application opens COM12</text>
<rect x="40" y="146" width="240" height="40" rx="4" fill="#ffffff" stroke="#35557f" />
<text x="160" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Win32 serial API (ReadFile/WriteFile)</text>
<rect x="40" y="206" width="240" height="60" rx="4" fill="#fff4d6" stroke="#9a7000" />
<text x="160" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Virtual COM driver</text>
<text x="160" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(Real COM / RFC 2217 client)</text>
<line x1="160" y1="126" x2="160" y2="146" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="160" y1="186" x2="160" y2="206" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="280" y1="236" x2="390" y2="236" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="335" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TCP/IP</text>
<text x="335" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet</text>
<rect x="390" y="170" width="150" height="110" rx="8" fill="#e8f5e9" stroke="#2e6b34" stroke-width="2" />
<text x="465" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Serial Device</text>
<text x="465" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Server</text>
<text x="465" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TCP to UART / RS-485</text>
<line x1="540" y1="225" x2="590" y2="225" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="565" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">RS-485</text>
<line x1="590" y1="110" x2="590" y2="270" stroke="#333333" stroke-width="3" />
<line x1="590" y1="110" x2="620" y2="110" stroke="#333333" stroke-width="2" />
<line x1="590" y1="190" x2="620" y2="190" stroke="#333333" stroke-width="2" />
<line x1="590" y1="270" x2="620" y2="270" stroke="#333333" stroke-width="2" />
<rect x="620" y="90" width="160" height="40" rx="4" fill="#fdecea" stroke="#a33a2f" />
<text x="700" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RTU (slave 1)</text>
<rect x="620" y="170" width="160" height="40" rx="4" fill="#fdecea" stroke="#a33a2f" />
<text x="700" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC (slave 2)</text>
<rect x="620" y="250" width="160" height="40" rx="4" fill="#fdecea" stroke="#a33a2f" />
<text x="700" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power meter (slave 3)</text>
</svg>

Sequence of a single request/response through the redirector:

```mermaid
sequenceDiagram
    participant App as SCADA Application
    participant Drv as Virtual COM Driver
    participant DS as Device Server
    participant Dev as Modbus RTU Slave
    App->>Drv: WriteFile on COM12 (request frame)
    Drv->>DS: TCP segment carrying frame bytes
    DS->>Dev: UART bytes at 9600 8E1
    Dev-->>DS: Response bytes at 9600 8E1
    Note over DS: Packing rule decides when to forward
    DS-->>Drv: TCP segment(s) with response bytes
    Drv-->>App: ReadFile completes with response
```

#### Operating Modes of Device Servers

Mode names vary by vendor. The generic behaviors are:

| Mode | Description | Use when |
| --- | --- | --- |
| Real COM / driver mode | A vendor driver creates a virtual COM port on the host and also relays control-line and configuration changes | Legacy software needs full COM semantics |
| TCP server (listen) | The device server waits for a host to connect to a TCP port | Host-initiated polling, custom socket software |
| TCP client (connect) | The device server initiates a connection to a host or server | Device-initiated data push, firewalls that block inbound connections |
| UDP | Datagrams carry serial data | Multicast or multi-destination scenarios, tolerant of loss |
| Pair connection (serial tunnel) | Two device servers bridge two serial segments over IP | Replace a long serial cable between two serial-only devices |
| RFC 2217 | Standards-based remote configuration and control of port parameters over Telnet | Multi-vendor or open-source clients |
| Reverse Telnet/terminal | Console access to serial consoles | Network equipment management |

Vendor default TCP ports differ. For example, many Moxa NPort units use 4001 for the first port's data channel, Lantronix units often use 10001, and Digi RealPort commonly uses TCP 771. These are model- and firmware-dependent, so confirm against the specific product documentation.

#### RFC 2217 (Telnet COM Port Control Option)

RFC 2217 extends Telnet with option code 44 (`COM-PORT-OPTION`). It lets a client set and query serial parameters on a remote port, so a virtual COM port driver on the client can mirror `SetCommState` calls to the remote UART. Selected sub-options:

| Code | Sub-option | Purpose |
| --- | --- | --- |
| 1 | SET-BAUDRATE | Set baud rate |
| 2 | SET-DATASIZE | Data bits |
| 3 | SET-PARITY | Parity |
| 4 | SET-STOPSIZE | Stop bits |
| 5 | SET-CONTROL | Flow control, DTR/RTS, break |
| 6 | NOTIFY-LINESTATE | Line errors |
| 7 | NOTIFY-MODEMSTATE | CTS/DSR/RI/DCD changes |
| 8/9 | FLOWCONTROL-SUSPEND/RESUME | Remote flow-control signaling |
| 10/11 | SET-LINESTATE-MASK / SET-MODEMSTATE-MASK | Select notifications |
| 12 | PURGE-DATA | Flush buffers |

Server-to-client replies add 100 to the sub-option code. Because RFC 2217 is an open standard, it works with Linux `ser2net`, Python's `pyserial`, and many device servers. It is commonly paired with a Windows client that exposes the tunnel as a local `COMn`.

### Timing Considerations

A UART transmits each character as a sequence of bits. The time to send one character is:

$$T_{char} = \frac{N_{start} + N_{data} + N_{parity} + N_{stop}}{f_{baud}}$$

For 9600 baud, 8 data bits, even parity, 1 stop bit (8E1): $N = 1 + 8 + 1 + 1 = 11$ bits, so $T_{char} = 11/9600 \approx 1.146\ \text{ms}$.

**Modbus RTU refresher.** Modbus RTU is a binary master/slave serial protocol in which the *end of a frame is detected by silence on the line* rather than a delimiter. A silent interval of at least $T_{3.5} = 3.5\,T_{char}$ separates frames, and a gap longer than $T_{1.5} = 1.5\,T_{char}$ inside a frame marks it invalid. For baud rates above 19200, the specification fixes $T_{3.5} \approx 1.75\ \text{ms}$ and $T_{1.5} \approx 0.75\ \text{ms}$. At 9600 8E1: $T_{3.5} \approx 4.01\ \text{ms}$ and $T_{1.5} \approx 1.72\ \text{ms}$.

Packet networks do not preserve inter-character gaps. A redirector may deliver a frame in several TCP segments or merge multiple frames. Slaves behind a device server still see a continuous byte stream at the UART, but the device server controls *when* bytes are sent to the serial line. If it releases a frame in two bursts separated by more than $T_{1.5}$, the slave can discard it.

**Approximate transaction time** for one request/response over redirection:

$$T_{txn} \approx \frac{N_{req}\,N_{bits}}{f_{baud}} + T_{slave} + \frac{N_{resp}\,N_{bits}}{f_{baud}} + T_{net} + T_{pack}$$

where $T_{slave}$ is the slave's processing time, $T_{net}$ the network round trip, and $T_{pack}$ any delay added by the device server's packing/forwarding rule.

**Example** (illustrative values): reading 2 holding registers gives an 8-byte request and a 9-byte response. At 9600 8E1, wire time is $17 \times 11 / 9600 \approx 19.5\ \text{ms}$. With $T_{slave} = 5\ \text{ms}$, $T_{net} = 2\ \text{ms}$, and $T_{pack} = 10\ \text{ms}$, $T_{txn} \approx 36.5\ \text{ms}$, so the maximum polling rate is about $1/0.0365 \approx 27$ transactions per second per serial line, regardless of Ethernet speed. The serial line is the bottleneck.

**Device server packing controls** (names vary by vendor) are the primary tuning mechanism:

- **Packing length / buffer size:** forward after N bytes accumulate.
- **Delimiter characters:** forward when a specific byte (e.g., carriage return) is seen. This suits ASCII protocols but rarely suits binary Modbus RTU.
- **Force-transmit / inter-character timeout:** forward when the line has been idle for a set time. For Modbus RTU, set it to roughly $T_{3.5}$ (or the fixed 1.75 ms floor at high baud rates, subject to the device's timer resolution).
- **TCP Nagle algorithm and delayed ACK:** can add tens of milliseconds. Disabling Nagle (`TCP_NODELAY`) on socket-based clients typically reduces latency.

**Host-side effects**

- A Windows `ReadIntervalTimeout` smaller than the redirector's delivery jitter will cause premature read completion.
- USB-serial adapters introduce their own buffering. FTDI devices have a *latency timer* (commonly 16 ms by default) that holds partial data before sending it to the host. On Linux it is adjustable via `/sys/bus/usb-serial/devices/ttyUSB0/latency_timer`, and on Windows through the driver's advanced port settings. Lowering it to 1–2 ms often improves polling rates.

### Flow Control and Modem Control Lines

Serial links use three flow-control styles:

| Style | Mechanism | Redirection consideration |
| --- | --- | --- |
| None | No throttling | Safe only when the receiver can always keep up |
| Software (XON/XOFF) | In-band control bytes 0x11/0x13 | Binary protocols can contain these values, so avoid with binary data |
| Hardware (RTS/CTS, DTR/DSR) | Dedicated wires | The redirector must propagate line-state changes. Real COM drivers and RFC 2217 do so; raw TCP tunnels generally do not |

With raw TCP tunnels, RTS/CTS handshakes on the physical device are *not* seen by the remote application. Devices that depend on hardware handshaking, or on DTR/RTS as power or mode signals (some programming cables and radio modems), need Real COM or RFC 2217 behavior.

**RS-485 direction control.** RS-485 is half-duplex, so the transmitter must be enabled only while sending. Device servers usually handle this internally (automatic direction control). USB adapters use either hardware auto-direction or toggle RTS from software. Software toggling adds latency and is a frequent cause of clipped frames. Behavior depends on the adapter and driver.

### USB-to-Serial Virtual COM Ports

A USB-serial adapter creates a virtual COM port because the operating system's driver presents the USB device through the standard serial API:

- **CDC-ACM** (USB Communications Device Class, Abstract Control Model): a class standard. Windows 10 and later include an inbox driver (`usbser.sys`), and Linux uses `cdc_acm`, producing `/dev/ttyACM*`.
- **Vendor bridge chips** (FTDI, Silicon Labs CP210x, WCH CH340/CH341, Prolific PL2303) use vendor VCP drivers or in-kernel Linux drivers, producing `COMn` or `/dev/ttyUSB*`.
- **Identity:** many cheap adapters report no serial number. Windows then ties the COM number to the *USB port* the adapter is plugged into, so moving the adapter creates a new COM number.

Industrial recommendations: use adapters with unique serial numbers and galvanic isolation, and avoid unpowered hubs. Counterfeit bridge chips have historically triggered driver compatibility problems, so verify the adapter source.

### Virtualization and Remote Sessions

| Platform | Mechanism | Example |
| --- | --- | --- |
| VMware | Virtual serial port backed by a physical port, file, named pipe, or network | Network backing, e.g., `telnet://:12345`, lets a client connect to the VM's serial port |
| Hyper-V | COM port backed by a named pipe | `Set-VMComPort -VMName "SCADA01" -Number 1 -Path \\.\pipe\scada01com1` |
| QEMU/KVM | `-serial`/`-chardev` options | `-serial tcp:0.0.0.0:4555,server,nowait` or `-serial /dev/ttyUSB0` |
| VirtualBox | UART with host pipe, raw file, host device, or TCP mode | Configured with `VBoxManage modifyvm` (option spelling is version-dependent) |
| RDP | Client's local COM ports redirected into the session (Local Resources → More → Ports) | Appear as redirected COM ports inside the session |
| Citrix and similar | COM port mapping policies | Policy-controlled mapping |

Practical caveats:

- Hypervisor passthrough of a *physical* port ties the VM to one host, which complicates live migration. A device server reached over the network is usually more portable.
- RDP serial redirection exists only for the lifetime of the session, so it is not suited to unattended services such as a data collector running as a Windows service. Group Policy can also disable COM port redirection ("Do not allow COM port redirection" under Remote Desktop Session Host device and resource redirection).
- Named-pipe backends require a host-side program to bridge the pipe to a real device or network connection.

#### Containers

Containers share the host kernel, so serial access is a matter of exposing the device node and permissions:

```bash
docker run --rm -it \
  --device=/dev/ttyUSB0:/dev/ttyUSB0 \
  --group-add dialout \
  my-modbus-poller:latest
```

For orchestrated environments, a device plugin or a privileged DaemonSet is typically used. Prefer stable `/dev/serial/by-id/...` paths over `ttyUSBn`, which can renumber after reboot or re-plug. Network-attached serial (device server plus TCP) is often simpler in containerized deployments because no device mapping is needed.

### Persistent and Predictable Port Naming

Applications and project files frequently store the port name, so port renumbering is a common operational failure.

**Windows**

- Device Manager → Ports → *Properties* → Port Settings → Advanced → COM Port Number lets you assign a number.
- Ports shown as "in use" may belong to hidden or disconnected devices. Enable *View → Show hidden devices* in Device Manager to find and remove stale entries.
- Redirector software normally lets you choose the COM number per mapped device-server port.

**Linux**: use udev rules keyed to stable attributes:

```text
# /etc/udev/rules.d/99-serial.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", ATTRS{serial}=="A50285BI", SYMLINK+="ttyPLC1", GROUP="dialout", MODE="0660"
```

Inspect candidate attributes with `udevadm info -a -n /dev/ttyUSB0`, then reload rules with `udevadm control --reload-rules && udevadm trigger`.

### Implementation Examples

#### Linux: Exposing a Serial Port over TCP and Remapping It Elsewhere

Server side, bridging a physical port to TCP port 4001:

```bash
socat -d -d TCP-LISTEN:4001,reuseaddr \
      /dev/ttyUSB0,raw,echo=0,b9600,parenb=1,parodd=0,cs8
```

Client side, creating a local virtual port that connects to that server:

```bash
socat -d -d pty,raw,echo=0,link=/dev/ttyNET0,mode=660 \
      TCP:192.168.10.50:4001
```

Add `-x -v` to dump traffic in hexadecimal for diagnostics.

#### Linux: `ser2net` with RFC 2217

Configuration for the newer YAML format (ser2net 4.x; syntax is version-dependent):

```yaml
%YAML 1.1
---
connection: &plc1
  accepter: telnet(rfc2217),tcp,2217
  enable: on
  options:
    kickolduser: true
  connector: serialdev,
             /dev/ttyUSB0,
             9600e81,local
```

Older ser2net 2.x configuration uses single-line entries such as:

```text
4001:raw:0:/dev/ttyUSB0:9600 EVEN 8DATABITS 1STOPBIT
```

#### Python: Opening Remote and Virtual Ports with pyserial

`pyserial` accepts URL-style port names, so the same code works against real, remote, and simulated ports:

```python
import serial

# Local physical or virtual port
ser = serial.Serial("/dev/ttyUSB0", 9600, parity="E", timeout=1)

# RFC 2217 remote port (baud/parity changes are sent to the remote UART)
ser = serial.serial_for_url("rfc2217://192.168.10.50:2217",
                            baudrate=9600, parity=serial.PARITY_EVEN, timeout=1)

# Raw TCP socket (serial settings are ignored because no remote configuration channel exists)
ser = serial.serial_for_url("socket://192.168.10.50:4001", timeout=1)

# In-memory loopback for unit tests
ser = serial.serial_for_url("loop://", timeout=1)

# Traffic logging wrapper
ser = serial.serial_for_url("spy://dev/ttyUSB0?file=trace.log", baudrate=9600)
```

#### Python: Modbus RTU Master and Slave Simulator over a Virtual Pair

Assume a virtual pair exists at `/tmp/vcom0` and `/tmp/vcom1` (see the `socat` pair command above).

```python
import struct
import sys
import serial

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def with_crc(frame: bytes) -> bytes:
    return frame + struct.pack("<H", crc16_modbus(frame))

def run_slave(port: str) -> None:
    regs = {0: 0x00FA, 1: 0x0141}  # holding registers 0 and 1
    with serial.Serial(port, 9600, bytesize=8, parity="E", stopbits=1, timeout=0.5) as ser:
        while True:
            req = ser.read(8)                 # fixed length for function 0x03
            if len(req) < 8 or crc16_modbus(req) != 0:
                continue                      # CRC over a valid frame including CRC is 0
            addr, fc, start, qty = struct.unpack(">BBHH", req[:6])
            if addr != 1 or fc != 3:
                continue
            payload = b"".join(struct.pack(">H", regs.get(start + i, 0)) for i in range(qty))
            ser.write(with_crc(bytes([addr, fc, len(payload)]) + payload))

def run_master(port: str) -> None:
    with serial.Serial(port, 9600, bytesize=8, parity="E", stopbits=1, timeout=0.5) as ser:
        req = with_crc(struct.pack(">BBHH", 1, 3, 0, 2))
        print("Request :", req.hex(" "))
        ser.write(req)
        resp = ser.read(9)                    # addr + fc + count + 4 data + 2 CRC
        if len(resp) == 9 and crc16_modbus(resp) == 0:
            regs = struct.unpack(">HH", resp[3:7])
            print("Registers:", list(regs))
        else:
            print("Bad or missing response:", resp.hex(" "))

if __name__ == "__main__":
    role, port = sys.argv[1], sys.argv[2]
    run_slave(port) if role == "slave" else run_master(port)
```

Run `python modbus_demo.py slave /tmp/vcom0` in one terminal and `python modbus_demo.py master /tmp/vcom1` in another.

**Output**

```text
Request : 01 03 00 00 00 02 c4 0b
Registers: [250, 321]
```

Replacing `/tmp/vcom1` with an `rfc2217://` or `socket://` URL (and the slave with a real device) runs the same master logic across a device server, subject to the timing tuning described earlier.

### Security Considerations

Serial links are inherently local and unauthenticated. Extending them over IP exposes them to network attackers:

- Most serial-over-IP protocols (raw TCP, UDP, RFC 2217, many vendor Real COM channels) transmit data in cleartext without authentication. An attacker with network access can read process data or inject commands to the field device, because Modbus RTU and similar protocols have no built-in security.
- Device servers exposed to the internet are routinely discoverable by public scanning services. Management interfaces on these devices have historically had vulnerabilities, so firmware currency matters.
- Kernel-mode virtual serial drivers run with high privilege. Install them only from trusted, signed sources.

Mitigations:

1. Place device servers and hosts in a dedicated VLAN or industrial zone, and permit only the required host-to-port TCP flows (zone-and-conduit segmentation as described in IEC 62443).
2. Use the device server's secure mode where available (TLS/DTLS-wrapped tunnels, SSH management), or wrap the tunnel externally with a VPN or `stunnel`.
3. Disable unused services (Telnet management, HTTP, SNMP default communities) and change default credentials.
4. Restrict which client IPs may connect (ACLs/allow-lists on the device server).
5. Monitor for unexpected connections to serial data ports.

### Reliability and Failure Behavior

| Failure | Typical effect | Mitigation |
| --- | --- | --- |
| Network link loss | Real COM driver may block, return errors, or buffer, depending on vendor and settings | Enable TCP keep-alive or the vendor's connection-alive check, set sane application timeouts |
| Device server reboot | Existing TCP session drops, the virtual COM may remain present but non-functional | Application-level retry, driver auto-reconnect option |
| Single-connection limits | Second client is refused, or the first is dropped | Understand the device's multi-host policy and avoid unintended concurrent polling |
| Host reboot or driver update | Port numbers may change | Persist port-number mappings, test after updates |
| Buffer overrun | Lost bytes at the UART when the network side outpaces serial | Use flow control, rate-limit the application |
| Duplicate polling | Two masters on one RS-485 bus corrupt frames | Enforce a single master, or use a gateway that serializes requests |

[Inference] For high availability, redundant device servers wired to the same RS-485 bus are generally avoided because transmitter contention can occur. Failover is usually implemented by redundant *serial segments* or by moving to a protocol gateway with a single arbitration point.

### Redirection Versus Protocol Gateway

COM port redirection transports raw bytes. A **protocol gateway** (for example Modbus RTU to Modbus TCP) terminates the serial protocol and re-originates it as a different protocol.

| Aspect | Transparent redirection | Protocol gateway |
| --- | --- | --- |
| Protocol awareness | None | Understands framing and addressing |
| Timing sensitivity | High, tuned through packing rules | Low, because the gateway generates and times the serial frames |
| Multiple clients | Typically one at a time | Often several, requests queued by the gateway |
| Legacy software compatibility | High (appears as COM) | Requires TCP-capable software |
| Security features | Depends on transport wrapper | Often richer (filtering, allow-listed function codes) |
| Typical use | Vendor tools, firmware updates, proprietary ASCII protocols | Modbus polling at scale |

### Testing and Diagnostics

- **Loopback test:** short TXD to RXD on the device-server port (or use `loop://`) and confirm echoed bytes to separate host-side from field-side problems.
- **Serial monitors:** Windows tools that attach a filter driver to a COM port can log IOCTLs and data. On Linux, `socat -x -v`, `strace -e read,write`, or `interceptty` provide visibility.
- **Packet capture:** Wireshark on the host interface shows how frames are split into TCP segments, exposing packing and Nagle effects.
- **Terminal programs:** `picocom`, `minicom`, `screen`, PuTTY, and Tera Term are useful for manual testing. Verify parameters on Linux with `stty -F /dev/ttyUSB0 -a`.
- **Line analyzers:** a hardware RS-485 analyzer or oscilloscope is the authoritative way to measure true inter-frame gaps on the wire.

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Port cannot be opened (`Access denied` or `Permission denied`) | Port already open, missing group membership, redirector service stopped | Close other applications, add the user to `dialout`, restart the redirector service |
| Port number missing or changed | Stale phantom devices, USB re-enumeration | Show hidden devices, use udev symlinks, reassign number |
| Intermittent CRC errors on Modbus RTU | Frames split by device server, mismatched parity/baud, RS-485 termination or bias problems | Tune force-transmit timeout, confirm serial settings on both sides, inspect with analyzer |
| All reads time out | Wrong slave ID, wrong RS-485 polarity (A/B swapped), device server in the wrong mode | Verify wiring, mode (RS-232/422/485), and TCP connectivity |
| Works with a hardware port, fails through redirection | Latency, packing, Nagle, interval timeouts | Compare transaction timing, adjust `ReadIntervalTimeout`, enable `TCP_NODELAY` |
| Works at low baud only | USB latency timer, software RTS toggling | Lower the latency timer, use hardware auto-direction |
| Sporadic disconnects | Idle timeouts on device server or firewall, network faults | Enable keep-alive, extend idle timers, check switch logs |
| Settings in the application have no effect | Raw TCP mode ignores serial parameters, virtual pair ignores baud | Use RFC 2217 or Real COM, or set parameters locally on the device server |

### Selection Guide

```mermaid
flowchart TD
    A["Need serial access from software"] --> B{"Does the device exist physically?"}
    B -- "No, simulation or testing" --> C["Virtual null-modem pair"]
    B -- "Yes" --> D{"Is the device attached to the same machine?"}
    D -- "Yes" --> E{"Interface type"}
    E -- "Native UART" --> F["Use local port directly"]
    E -- "USB adapter" --> G["USB virtual COM: CDC-ACM or vendor VCP"]
    D -- "No, remote" --> H{"Is the application able to use TCP sockets?"}
    H -- "Yes" --> I["Raw TCP or RFC 2217 to device server"]
    H -- "No, requires COM port" --> J["Real COM driver or RFC 2217 redirector"]
    I --> K{"Many clients or Modbus polling at scale?"}
    J --> K
    K -- "Yes" --> L["Protocol gateway such as Modbus RTU to TCP"]
    K -- "No" --> M["Transparent redirection with tuned packing"]
```

### Best Practices

1. Prefer a protocol gateway over transparent redirection for Modbus polling, and reserve transparent redirection for vendor tools and proprietary protocols.
2. Match serial parameters (baud, data bits, parity, stop bits, interface type) on the application, the redirector, and the device server. For raw TCP modes, configure them on the device server itself.
3. Measure transaction latency end to end and set application timeouts to at least several times the measured worst case.
4. Tune packing/force-transmit timers for the protocol, and test with captured traffic.
5. Enable baud-rate emulation on virtual pairs when validating timing-dependent logic.
6. Pin COM numbers and use stable Linux device paths so configuration survives re-enumeration.
7. Secure the tunnel: segment the network, restrict client addresses, use TLS or a VPN where possible, and keep device-server firmware current.
8. Document each mapping (host, COM/tty name, device server IP, TCP port, serial settings, connected device) as part of the plant's asset inventory.
9. Behavior may vary by operating system version, driver release, and device firmware, so re-validate after updates.

**Conclusion**

Virtual serial ports and COM port redirection bridge serial-only equipment with modern, network-centric architectures. They allow legacy software to keep its familiar `COMn` interface while the physical device lives elsewhere. The cost is that timing, flow control, naming stability, and security, which are implicit on a local cable, become configuration responsibilities. Correctly choosing between transparent redirection and protocol gateways, and tuning packing and timeout parameters, determines whether the arrangement is reliable in production.

**Related Topics**

- RS-232, RS-422, and RS-485 electrical characteristics, termination, and biasing
- Modbus RTU framing, timing, and CRC-16 details
- Modbus RTU/ASCII to Modbus TCP gateway configuration
- Serial device server configuration (Moxa NPort, Digi, Lantronix) and firmware management
- RFC 2217 client and server implementation with pyserial and `ser2net`
- USB CDC-ACM descriptors and FTDI latency timer tuning
- `udev` rules and persistent device naming on Linux
- Hypervisor serial port configuration in VMware, Hyper-V, and KVM
- Securing industrial serial-over-IP with TLS, VPN, and IEC 62443 zones and conduits
- Wireshark analysis of serial-over-TCP traffic
- OPC UA and MQTT bridging for legacy serial devices