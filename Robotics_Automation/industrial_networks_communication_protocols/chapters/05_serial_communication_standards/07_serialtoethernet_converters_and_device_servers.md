## Serial-to-Ethernet Converters and Device Servers


### Overview

A **serial-to-Ethernet converter** (also called a **serial device server**, **terminal server**, or **serial gateway**) is a network appliance that connects one or more serial ports (RS-232, RS-422, RS-485) to a TCP/IP network. It lets legacy serial equipment such as PLCs, meters, barcode readers, CNC controllers, sensors, and instruments be reached over Ethernet, Wi-Fi, or cellular backhaul without replacing the device.

The device server hosts a small embedded TCP/IP stack and a UART for each serial port. It moves bytes between a network socket and the serial port, and applies the serial parameters (baud rate, data bits, parity, stop bits, flow control) configured for that port.

**Key Points**

- The device server is a byte pipe (or a protocol translator) between a UART and a network socket.
- Serial framing and flow control still apply on the serial side. The network side adds TCP/UDP, IP addressing, and security concerns.
- Two families exist: **transparent** (raw byte tunneling) and **protocol-aware** (for example, Modbus RTU to Modbus TCP gateways).
- Latency, packetization, and timing behavior differ from a true serial line. Timing-sensitive protocols need careful configuration.

---

### Part 1: Architecture

#### Functional Blocks

| Block | Function |
| --- | --- |
| Serial interface | UART plus RS-232/422/485 transceiver, often with isolation and surge protection |
| Serial buffer/FIFO | Absorbs speed differences between serial and network sides |
| Packetizer | Decides when accumulated serial bytes are sent as a network packet |
| TCP/IP stack | Sockets, ARP, ICMP, DHCP, DNS, sometimes TLS/SSH |
| Configuration service | Web UI, CLI (Telnet/SSH), SNMP, vendor utility, or REST API |
| Protocol engine (optional) | Modbus gateway, MQTT, OPC UA, or other translation |

```mermaid
flowchart LR
    A[Serial Device<br/>RS-232/422/485] <-->|UART bytes| B[Device Server]
    B <-->|TCP/UDP sockets| C[Ethernet Switch]
    C <--> D[Host / SCADA / Application]
    B --- E[Config: Web / CLI / SNMP]
```

#### Data Path

```mermaid
sequenceDiagram
    participant Dev as Serial Device
    participant DS as Device Server
    participant Host as Host Application
    Host->>DS: TCP segment (request bytes)
    DS->>Dev: Bytes shifted out via UART
    Dev->>DS: Response bytes via UART
    Note over DS: Packetizer waits for<br/>size / timeout / delimiter
    DS->>Host: TCP segment (response bytes)
```

---

### Part 2: Operating Modes

#### Transparent (Raw) Socket Modes

| Mode | Description | Typical use |
| --- | --- | --- |
| **TCP Server** | Device server listens on a port; the host connects to it | SCADA polling of remote devices |
| **TCP Client** | Device server initiates the connection to a host | Device pushes data to a central collector, or host is behind a firewall |
| **UDP** | Datagram exchange, optionally multicast or multi-destination | Broadcast telemetry, low-overhead links |
| **Paired (tunnel) mode** | Two device servers connect serial-to-serial across the network | Replacing a long serial cable |

#### Virtual COM Port (Redirector) Mode

A driver on the host creates a **virtual COM port** (for example `COM7`, or `/dev/ttyNN`) that maps to the device server's TCP socket. Legacy software that only knows how to open a COM port keeps working unchanged.

Considerations:

- The virtual COM driver must also convey serial settings (baud, parity) to the device server. Many vendors use an extension of RFC 2217.
- [Inference] Driver support varies by operating system version, and some vendors' drivers lag behind new OS releases.
- A network outage appears to the application as a serial port that stops responding, not as a clean disconnect, so applications need timeouts.

#### RFC 2217 (Telnet COM Port Control)

RFC 2217 extends Telnet with a COM Port Control Option that lets a client set baud rate, data size, parity, stop size, and control lines on the remote serial port over the same TCP connection. It is an open alternative to proprietary redirector protocols.

**Example: opening an RFC 2217 port with pyserial**

```python
import serial

ser = serial.serial_for_url(
    "rfc2217://192.168.1.50:4001",
    baudrate=9600,
    bytesize=8,
    parity=serial.PARITY_NONE,
    stopbits=1,
    timeout=2,
)
ser.write(b"*IDN?\r\n")
print(ser.readline())
ser.close()
```

The address and port are placeholders. Whether a given device server supports RFC 2217 depends on the model and firmware.

#### Protocol Gateway Modes

**Modbus RTU/ASCII to Modbus TCP gateway.** The gateway accepts Modbus TCP requests (with the 7-byte MBAP header) and re-emits them as Modbus RTU frames on the serial side, computing the CRC and enforcing RTU inter-frame timing.



```
Modbus TCP ADU:  | Transaction ID (2) | Protocol ID (2) = 0 | Length (2) | Unit ID (1) | PDU (N) |
Modbus RTU ADU:  | Slave Address (1) | PDU (N) | CRC-16 (2) |
```

Translation rule: the TCP **Unit ID** maps to the RTU **slave address**, the PDU is copied unchanged, the MBAP header is dropped, and a CRC is appended. The reverse happens for the response. Modbus TCP does not use a CRC because TCP and Ethernet provide their own error detection.

Other common gateway translations include serial-to-MQTT, serial-to-OPC UA, serial-to-REST/JSON, and vendor-specific fieldbus conversions.

#### Real COM/TTY and Terminal Server Modes

- **Real COM / Real TTY**: driver-based mapping described above.
- **Reverse Telnet / SSH**: users Telnet or SSH to a specific TCP port on the server and land on the attached device's console. This is widely used for out-of-band network equipment console access.
- **Console management**: many device servers log serial output, present a menu of ports, and integrate authentication.

---

### Part 3: Serial-Side Configuration

Each serial port on the device server must match the attached device.

| Parameter | Options | Notes |
| --- | --- | --- |
| Interface | RS-232, RS-422, RS-485 2-wire, RS-485 4-wire | Often selected by DIP switch or software |
| Baud rate | 300 to 921600 or higher | Model dependent |
| Data bits / Parity / Stop bits | 5-8 / N,E,O,M,S / 1,2 | Must match device (for example 8N1, 8E1) |
| Flow control | None, RTS/CTS, XON/XOFF, DTR/DSR | Select one, matched to the device |
| FIFO | Enabled/disabled | Affects latency versus overrun risk |
| RS-485 termination and biasing | 120 Ω terminator, pull-up/pull-down resistors | Frequently a switch on the unit |

For RS-485, the device server manages driver-enable direction automatically (auto-direction hardware or a firmware-controlled DE). Turnaround behavior is covered under Timing below.

**Typical RS-232 DB-9 wiring for a device server acting as DTE versus DCE**

| Device server pinout | Cable to connected device |
| --- | --- |
| DTE-style pinout (like a PC) | Use a null-modem cable when the attached device is also DTE |
| DCE-style pinout (like a modem) | Use a straight-through cable when the attached device is DTE |

Consult the device server's manual for its actual pinout, because vendors differ.

---

### Part 4: Network-Side Configuration

#### IP Addressing

- **Static IP** is preferred for fixed installations so SCADA configurations remain valid.
- **DHCP** is convenient but the address may change. Use a DHCP reservation if DHCP is required.
- Set the subnet mask, default gateway, and DNS server if the device initiates connections by hostname.
- Many servers ship with a default address or answer to a vendor discovery utility over broadcast.

#### Port Numbering

Each serial port typically maps to a distinct TCP port, often in a vendor-specific range (commonly a base such as 4001 for port 1, 4002 for port 2, and so on). The exact defaults depend on the vendor and model.

#### Connection Management

| Setting | Purpose |
| --- | --- |
| Inactivity timeout | Closes idle TCP connections so stale sessions do not block new ones |
| TCP keepalive | Detects dead peers after network failures |
| Max simultaneous connections | Allows multiple hosts to share one serial port (multi-master arbitration is then a concern) |
| Reconnect interval (client mode) | How quickly the device retries after a drop |
| Connection-on-data / connection-on-DTR | Establish the socket only when serial traffic or a control line triggers it |

**Multi-host access caution.** Serial buses (Modbus RTU, for example) assume a single master. If several network hosts each open a connection to one serial port, their requests may interleave. Use a gateway that serializes requests, or restrict to one connection.

---

### Part 5: Packetization and Timing

This is the most common source of field problems. A UART delivers bytes continuously, while TCP/IP moves discrete packets, so the device server must decide when to send accumulated bytes.

#### Packetization Triggers

| Trigger | Behavior |
| --- | --- |
| **Packet length** | Send when N bytes have accumulated (for example 1024) |
| **Idle/inter-character timeout (force transmit)** | Send after a set silent period on the serial line |
| **Delimiter character** | Send when a specified byte (for example CR or LF) arrives |
| **Frame-aware** | Gateway understands the protocol (Modbus RTU) and forwards whole frames |

#### Latency Model

For a request/response exchange, the total round-trip time is approximately:

$$T_{rtt} = T_{net,out} + T_{ser,tx} + T_{dev} + T_{ser,rx} + T_{pack} + T_{net,in}$$

where $T_{ser,tx}$ and $T_{ser,rx}$ are the serial transmission times of the request and response, $T_{dev}$ is the attached device's processing time, and $T_{pack}$ is the packetization delay (the force-transmit timeout).

The serial transmission time of $n$ bytes is:

$$T_{ser} = \frac{n \cdot N_{bits/char}}{f_{baud}}$$

For 8N1, $N_{bits/char} = 10$. A 25-byte response at 9600 baud takes $25 \times 10 / 9600 \approx 26\ \text{ms}$.

#### Timing Pitfalls

- **Modbus RTU 3.5-character gap**: message boundaries are defined by silence. If the device server splits a frame across two TCP packets, or delivers packets with jitter, the serial side may insert gaps longer than 1.5 character times mid-frame and the slave discards the frame. Use a Modbus-aware gateway rather than a raw tunnel where possible.
- **Force-transmit timeout too long**: adds latency to every response.
- **Force-transmit timeout too short**: splits one logical message into several packets, which the host may misinterpret if it assumes one read equals one message.
- **Nagle's algorithm and delayed ACK** on TCP can add tens to hundreds of milliseconds to small-packet exchanges. Many device servers and hosts allow disabling Nagle (`TCP_NODELAY`). [Inference] The impact depends on the specific TCP stack implementations on both ends.
- **Serial protocols with tight timeouts** (a few milliseconds between request and reply) may fail over a network with variable latency. Increase the master's response timeout to account for network delay plus jitter.

**Example: disabling Nagle on a client socket in Python**

```python
import socket

s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
s.settimeout(3.0)
s.connect(("192.168.1.50", 4001))
s.sendall(bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A, 0xC5, 0xCD]))
resp = s.recv(256)
print(resp.hex())
s.close()
```

The address and port are placeholders.

---

### Part 6: Flow Control Across the Network

Flow control now spans two hops: serial-to-device-server and device-server-to-host.

- On the **serial side**, RTS/CTS or XON/XOFF governs the UART link as usual.
- On the **network side**, TCP provides its own window-based flow control.
- The device server's buffers bridge the two. If the network stalls, the server should assert flow control (deassert RTS or send XOFF) toward the serial device, or else it will overflow its buffer and drop data.
- Some device servers do not propagate TCP back-pressure to the serial port. Confirm the behavior, or size the serial-side rate so the network path always keeps up.

**Buffer sizing**

$$B_{min} \geq R_{char} \cdot T_{stall}$$

where $R_{char}$ is the serial character rate and $T_{stall}$ is the longest network interruption the link must ride out without data loss. For 115200 baud 8N1, $R_{char} = 11520$ chars/s, so a 500 ms stall needs about 5.6 KB of buffering.

---

### Part 7: Example Configurations

#### Example A: Modbus RTU RS-485 Meters to SCADA via Modbus TCP

**Goal**: poll 10 RS-485 energy meters (slave addresses 1 to 10) from a SCADA host on Ethernet.

Device server settings:



```
Serial port 1
  Interface:       RS-485 2-wire
  Baud/Format:     19200, 8E1
  Termination:     120 ohm ON (last device end of the bus)
  Biasing:         ON at one location only
  Mode:            Modbus TCP gateway (Modbus master on network, RTU on serial)
  Response timeout: 1000 ms
  Inter-frame delay: per gateway default

Network
  IP:              192.168.10.20/24
  Gateway:         192.168.10.1
  Modbus TCP port: 502
  Max connections: 4 (gateway serializes requests)
```

SCADA configuration: one Modbus TCP device at `192.168.10.20:502`, with Unit IDs 1 to 10 mapped to the meters.

**Example: reading a holding register through the gateway with pymodbus**

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.10.20", port=502, timeout=3)
client.connect()
rr = client.read_holding_registers(address=0, count=10, slave=1)
if not rr.isError():
    print(rr.registers)
client.close()
```

The keyword for the unit identifier (`slave=` versus `device_id=`) differs across pymodbus versions, so check the installed version's documentation.

#### Example B: Remote Console Access to Network Gear



```
Serial port 3
  Interface:   RS-232
  Format:      9600, 8N1, flow control none
  Mode:        TCP Server (raw), local port 4003
  Auth:        SSH/Telnet menu with per-port user permissions
  Logging:     Buffer last 64 KB of serial output
```

An engineer connects with `ssh admin@<device-server> -p <port-assigned-to-that-serial-port>` and reaches the attached equipment's console. The SSH port number is model specific.

#### Example C: Two Device Servers Replacing a Serial Cable



```
Site A server:  TCP Server, port 4001, serial 9600 8N1
Site B server:  TCP Client, destination = Site A IP : 4001, serial 9600 8N1,
                reconnect interval 5 s, TCP keepalive ON
```

Both serial ports must use identical formats. If hardware flow control is used, confirm the vendor's tunnel mode propagates RTS/CTS state across the link, because many pairs of devices carry only data.

---

### Part 8: Security Considerations

Serial devices generally have no authentication or encryption, and putting them on an IP network exposes them.

| Risk | Mitigation |
| --- | --- |
| Unauthenticated access to raw serial ports | Place device servers in a dedicated VLAN behind a firewall; permit only required source IPs and ports |
| Plaintext data (Telnet, raw TCP, Modbus TCP) | Use TLS or SSH tunnels where the device server supports them, or a VPN between sites |
| Default credentials on web/CLI management | Change all default passwords on first setup |
| Unused services (Telnet, HTTP, SNMPv1/v2c) | Disable them; prefer HTTPS, SSH, SNMPv3 |
| Outdated firmware | Track vendor advisories and update firmware on a maintenance schedule |
| Exposure to the Internet | Avoid port-forwarding device server ports directly. Use a VPN or a secure gateway |
| Command injection to control equipment | Restrict who can open sockets to control ports; log connections |

Industrial guidance such as IEC 62443 recommends zone-and-conduit segmentation, which fits device servers naturally: the serial device sits in a control zone, and the device server is the conduit that should be protected and monitored.

---

### Part 9: Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Port count | 1, 2, 4, 8, 16, or more ports? |
| Serial interfaces | RS-232 only, or software-selectable 232/422/485? |
| Isolation | Is galvanic isolation needed for ground-loop or surge protection? |
| Speed | Maximum baud rate required |
| Network | Ethernet speed, Wi-Fi, cellular, PoE, dual Ethernet ports for redundancy or daisy-chain |
| Modes | Raw TCP/UDP, virtual COM, RFC 2217, Modbus gateway, MQTT, others |
| Security | TLS/SSH support, firewall, access control lists, certificate handling |
| Environmental | Temperature range, DIN rail mounting, power input (for example 9 to 48 VDC), certifications |
| Management | Web UI, CLI, SNMP, bulk provisioning tools, cloud management |

---

### Part 10: Deployment and Commissioning Checklist

1. Record the attached device's serial parameters (baud, data bits, parity, stop bits, flow control, RS-232/485 mode).
2. Assign a static IP (or a DHCP reservation) and document it.
3. Configure the serial port to match, and select the operating mode (TCP server, TCP client, virtual COM, protocol gateway).
4. For RS-485, verify termination at both physical ends of the bus and biasing at one point.
5. Set packetization (idle timeout, delimiter, or length) suited to the protocol.
6. Configure connection management: inactivity timeout, keepalive, maximum connections.
7. Harden the device: change default credentials, disable unused services, restrict source IPs.
8. Test end to end with a simple tool (a terminal emulator or a script) before connecting production software.
9. Measure round-trip latency and adjust the master's response timeout with margin.
10. Save the configuration backup and record the firmware version.

---

### Part 11: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No response from device | Wrong serial parameters, wrong cable (straight vs null-modem), RS-485 A/B swapped | Verify settings, swap A/B, test with a loopback |
| Garbled data | Baud or frame mismatch, noise | Match settings, check grounding and shielding |
| Works locally but not over the network | IP, subnet, firewall, or VLAN issue | Ping, check port reachability (for example with `nc -vz host port`) |
| Intermittent Modbus CRC or timeout errors | Packet splitting causing gaps, network jitter | Use a Modbus gateway mode, raise timeouts, disable Nagle |
| Connection refused or "port busy" | Another session holds the single allowed connection | Reduce inactivity timeout, enable keepalive, allow more connections |
| Data loss at high speed | Missing flow control, buffer overrun, network stalls | Enable RTS/CTS, ensure back-pressure propagates, reduce baud |
| RS-485 works then fails after a while | Missing termination or biasing, floating bus | Check terminators and bias, add a common reference |
| Virtual COM port disappears or hangs | Driver or OS compatibility, network drop | Reinstall or update the driver, add application-level timeouts |
| Delayed responses of roughly 40 to 200 ms | Nagle plus delayed ACK interaction | Enable TCP_NODELAY on the host, tune device server packetization |

**Example: quick connectivity tests from a Linux host**

```bash
# Is the TCP port open?
nc -vz 192.168.1.50 4001

# Interactive raw session (type characters, see device responses)
nc 192.168.1.50 4001

# Bridge the remote serial port to a local pty for legacy tools
socat pty,link=/tmp/ttyremote,raw tcp:192.168.1.50:4001
```

The `socat` approach creates a local virtual serial device linked to the remote raw TCP port. It does not transfer serial settings, so those must be configured on the device server itself.

---

### Conclusion

Serial-to-Ethernet converters extend the life of serial equipment by carrying UART traffic over TCP/IP. Success depends on matching serial parameters exactly, choosing the right operating mode (raw socket, virtual COM, RFC 2217, or a protocol gateway), tuning packetization and timeouts for the protocol's timing rules, ensuring flow control works across both hops, and securing the device as a network endpoint. Protocol-aware gateways, especially Modbus RTU to Modbus TCP, generally give the most robust behavior for timing-sensitive protocols.

**Related Topics**

- Modbus RTU, Modbus ASCII, and Modbus TCP protocol details
- RS-485 bus topology, termination, and biasing
- RFC 2217 and virtual COM port drivers
- TCP behavior on industrial networks: Nagle, delayed ACK, keepalive
- Industrial firewalls, VLAN segmentation, and IEC 62443 zones and conduits
- Serial-to-MQTT and serial-to-OPC UA gateways
- Cellular and wireless serial gateways
- Network time and latency measurement for polling systems
- Redundant Ethernet topologies for device servers (dual NIC, ring, PRP/HSR concepts)