## Modbus Simulators and Troubleshooting


### Overview

Modbus is a simple request/response protocol, but the systems built on it are full of unknowns: unclear register maps, vendor quirks, wiring faults, gateways, and unreliable timing. **Simulators** and a **systematic troubleshooting method** make these unknowns manageable.

- A **server simulator** (historically *slave simulator*) imitates a device, so a client, SCADA driver, gateway, or script can be developed and tested without hardware.
- A **client tester** (historically *master tester*) imitates a poller, so a real device or a simulated one can be exercised and its register map explored.
- A **protocol analyzer** passively captures traffic (Wireshark for Modbus TCP, a serial sniffer or RS-485 tap for Modbus RTU) so what is actually on the wire can be examined.
- A **fault injector** deliberately creates bad conditions (delays, drops, exceptions, malformed frames) to see how software behaves.

A Modbus TCP frame consists of an MBAP header (transaction ID 2 bytes, protocol ID 2 bytes fixed at 0, length 2 bytes, unit ID 1 byte) followed by the PDU (function code plus data). A Modbus RTU frame consists of address (1 byte), PDU, and a CRC-16 (2 bytes, low byte first), delimited by silent intervals of at least 3.5 character times. Both formats are used throughout this material.

**Key Points**

- Simulators remove hardware dependency, but they are **idealized**. They respond instantly, have clean register maps, and lack real-device quirks, so final validation must use real devices.
- A good simulator is **scriptable**. It changes values over time, injects faults, and mimics the byte and word order and sentinel values of the target device.
- Troubleshooting works best **layer by layer**: physical, link/transport, Modbus protocol, then application meaning. Start at the bottom and prove each layer before moving up.
- **Observe, don't guess.** A capture of the real bytes resolves most disputes about address base, unit ID, byte order, and timing.
- Most field problems fall into a few families: wiring and termination, serial settings mismatch, wrong unit ID, address off-by-one, byte/word order, timeouts and connection limits, and gateway behavior.
- Behavior of specific tools, command-line options, and library APIs changes between versions. Check the installed version's documentation.

---

### Simulator and Tester Categories

| Category | Purpose | Examples (availability, licensing, and features change, so verify) |
| --- | --- | --- |
| GUI server (slave) simulators | Quickly present a register map to a client, edit values live | Modbus Slave (Witte Software), ModbusPal |
| GUI client (master) testers | Read and write registers interactively, view raw frames | Modbus Poll (Witte Software), QModMaster |
| Command-line client tools | Scripted reads and writes, quick checks over SSH | `mbpoll`, `modpoll` |
| Command-line server tools | Headless simulators for labs and CI | `diagslave` |
| Library-based simulators | Fully scriptable simulators and test harnesses | `pymodbus` (server, simulator, REPL client), `libmodbus` (C library with test programs), custom asyncio servers |
| Soft PLCs | Simulate a device with real control logic and a Modbus interface | OpenPLC and vendor soft-PLC runtimes |
| Flow-based tools | Prototype pollers and dashboards | Node-RED with Modbus nodes |
| Analyzers | Capture and decode traffic | Wireshark (TCP), serial protocol analyzers, RS-485 tap adapters |
| Virtual serial pairs | RTU testing without hardware | `socat` (Linux), `com0com` (Windows) |

#### Choosing a Tool

- **Quick exploration of one device:** a GUI tester or `mbpoll`.
- **Developing a driver or template:** a scriptable simulator that models the device's real map, byte order, scaling, holes, and sentinels.
- **Regression tests and CI:** headless simulators (library-based or `diagslave`) started by the test suite.
- **Load and scale tests:** many simulated servers on distinct ports or IP aliases, to check polling engines and gateways at realistic device counts.
- **Fault tolerance tests:** a simulator with fault injection plus network impairment tools.
- **Control logic tests:** a soft PLC that actually runs the control program the real device would run.

---

### Test Bench Architecture

A typical bench places the **system under test** in front of a simulator, optionally with a fault-injecting layer and a passive analyzer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="100%" role="img" aria-label="Modbus simulation test bench (svg_diagram)" font-family="sans-serif">
<title>Modbus Simulation Test Bench (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Modbus Simulation Test Bench (svg_diagram)</text>
<rect x="20" y="80" width="190" height="80" rx="8" fill="#3b82f6" fill-opacity="0.25" stroke="currentColor" />
<text x="115" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">System under test</text>
<text x="115" y="128" text-anchor="middle" font-size="11" fill="currentColor">SCADA driver, gateway,</text>
<text x="115" y="144" text-anchor="middle" font-size="11" fill="currentColor">script, or test client</text>
<rect x="295" y="80" width="190" height="80" rx="8" fill="#f59e0b" fill-opacity="0.3" stroke="currentColor" stroke-dasharray="4 3" />
<text x="390" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Fault layer (optional)</text>
<text x="390" y="128" text-anchor="middle" font-size="11" fill="currentColor">delay, loss, corruption,</text>
<text x="390" y="144" text-anchor="middle" font-size="11" fill="currentColor">connection drops</text>
<rect x="570" y="80" width="190" height="80" rx="8" fill="#22c55e" fill-opacity="0.25" stroke="currentColor" />
<text x="665" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Simulated device(s)</text>
<text x="665" y="128" text-anchor="middle" font-size="11" fill="currentColor">register map, scripted values,</text>
<text x="665" y="144" text-anchor="middle" font-size="11" fill="currentColor">exceptions, quirks</text>
<line x1="210" y1="120" x2="295" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="485" y1="120" x2="570" y2="120" stroke="currentColor" stroke-width="2" />
<rect x="295" y="210" width="190" height="60" rx="8" fill="#9ca3af" fill-opacity="0.3" stroke="currentColor" />
<text x="390" y="236" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Analyzer</text>
<text x="390" y="254" text-anchor="middle" font-size="11" fill="currentColor">Wireshark or serial sniffer</text>
<line x1="252" y1="120" x2="252" y2="240" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="252" y1="240" x2="295" y2="240" stroke="currentColor" stroke-dasharray="3 3" />
<text x="650" y="230" text-anchor="middle" font-size="11" fill="currentColor">Passive tap observes the link,</text>
<text x="650" y="246" text-anchor="middle" font-size="11" fill="currentColor">never transmits</text>
</svg>

---

### Building a Scriptable Modbus TCP Simulator

Library-based simulators offer the most control, but library APIs change between releases (for example, `pymodbus` has renamed classes and parameters across major versions). To stay version-independent and to show exactly what a simulator does, the following is a small asyncio Modbus TCP server written directly against the protocol. It supports FC 03, 04, 06, and 16, models an unmapped register range, produces standard exception responses, varies values over time, and includes switchable fault injection.

**Example**

```python
import asyncio
import math
import random
import struct
import time

HOLES = [(200, 210)]      # [start, end) addresses that return exception 0x02


class Faults:
    delay_s = 0.0          # fixed extra latency before replying
    drop_rate = 0.0        # probability of sending no reply (client sees a timeout)
    busy_rate = 0.0        # probability of exception 0x06 (server busy)
    wrong_tid_rate = 0.0   # probability of echoing a wrong transaction ID
    truncate_rate = 0.0    # probability of sending only half of the reply
    close_rate = 0.0       # probability of closing the socket instead of replying


class Registers:
    def __init__(self):
        self.holding = [0] * 65536
        self.input = [0] * 65536
        self.holding[0:2] = [1, 2]
        hi, lo = struct.unpack(">HH", struct.pack(">f", 123.456))
        # 123.456 as float32 is 0x42F6E979: ABCD order at 100, CDAB order at 102
        self.holding[100:104] = [hi, lo, lo, hi]


def in_hole(start, qty):
    end = start + qty
    return any(start < h1 and end > h0 for h0, h1 in HOLES)


def process(pdu, regs):
    fc = pdu[0]
    try:
        if fc in (0x03, 0x04):
            start, qty = struct.unpack(">HH", pdu[1:5])
            if not 1 <= qty <= 125:
                return bytes([fc | 0x80, 0x03])
            if start + qty > 65536 or in_hole(start, qty):
                return bytes([fc | 0x80, 0x02])
            table = regs.holding if fc == 0x03 else regs.input
            return bytes([fc, qty * 2]) + struct.pack(f">{qty}H", *table[start:start + qty])
        if fc == 0x06:
            addr, val = struct.unpack(">HH", pdu[1:5])
            if in_hole(addr, 1):
                return bytes([fc | 0x80, 0x02])
            regs.holding[addr] = val
            return pdu[:5]                                  # echo of the request
        if fc == 0x10:
            start, qty, nbytes = struct.unpack(">HHB", pdu[1:6])
            if not 1 <= qty <= 123 or nbytes != qty * 2 or len(pdu) != 6 + nbytes:
                return bytes([fc | 0x80, 0x03])
            if start + qty > 65536 or in_hole(start, qty):
                return bytes([fc | 0x80, 0x02])
            regs.holding[start:start + qty] = struct.unpack(f">{qty}H", pdu[6:6 + nbytes])
            return struct.pack(">BHH", fc, start, qty)
        return bytes([fc | 0x80, 0x01])                     # illegal function
    except struct.error:
        return bytes([fc | 0x80, 0x03])


async def handle(reader, writer, regs, faults):
    try:
        while True:
            hdr = await reader.readexactly(7)
            tid, pid, length, uid = struct.unpack(">HHHB", hdr)
            if pid != 0 or not 2 <= length <= 254:
                break                                        # malformed: drop the connection
            pdu = await reader.readexactly(length - 1)
            if random.random() < faults.drop_rate:
                continue
            if random.random() < faults.close_rate:
                break
            await asyncio.sleep(faults.delay_s)
            if random.random() < faults.busy_rate:
                resp = bytes([pdu[0] | 0x80, 0x06])
            else:
                resp = process(pdu, regs)
            if random.random() < faults.wrong_tid_rate:
                tid = (tid + 1) & 0xFFFF
            frame = struct.pack(">HHHB", tid, 0, len(resp) + 1, uid) + resp
            if random.random() < faults.truncate_rate:
                frame = frame[: len(frame) // 2]
            writer.write(frame)
            await writer.drain()
    except (asyncio.IncompleteReadError, ConnectionError):
        pass
    finally:
        writer.close()


async def simulate_process(regs):
    """Vary input registers over time: temperature in 0.1 C units plus a heartbeat counter."""
    t0, n = time.monotonic(), 0
    while True:
        t = time.monotonic() - t0
        regs.input[0] = int(2000 + 500 * math.sin(t / 5)) & 0xFFFF   # 15.0 to 25.0 C
        regs.input[1] = n & 0xFFFF
        n += 1
        await asyncio.sleep(1.0)


async def main(port=1502):
    regs, faults = Registers(), Faults()
    server = await asyncio.start_server(
        lambda r, w: handle(r, w, regs, faults), "127.0.0.1", port)
    background = asyncio.create_task(simulate_process(regs))   # keep a reference
    async with server:
        await server.serve_forever()


if __name__ == "__main__":
    asyncio.run(main())
```

Port 1502 avoids the privileged port 502, which on Linux requires elevated rights. To test a client that cannot change its port, map 502 to 1502 with a firewall redirect, or run the simulator on a lab host with the standard port.

#### Probing the Simulator with Raw Frames

A raw-socket probe shows exactly what is transmitted and received, which is the most direct way to learn the protocol and to verify a simulator.

```python
import socket
import struct


def request(host, port, unit, pdu, tid):
    adu = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu
    with socket.create_connection((host, port), timeout=1.0) as s:
        s.sendall(adu)
        data = s.recv(260)
    return adu, data


tests = [
    ("Read 2 holding registers at address 0",  struct.pack(">BHH", 0x03, 0, 2),   1),
    ("Read 1 register inside the hole (200)",  struct.pack(">BHH", 0x03, 200, 1), 2),
    ("Read float32 at address 100 (ABCD)",     struct.pack(">BHH", 0x03, 100, 2), 3),
    ("Unsupported function code 0x2A",         bytes([0x2A]),                      4),
]
for label, pdu, tid in tests:
    tx, rx = request("127.0.0.1", 1502, 1, pdu, tid)
    print(label)
    print("  TX:", tx.hex(" ").upper())
    print("  RX:", rx.hex(" ").upper())
```

**Output**

```text
Read 2 holding registers at address 0
  TX: 00 01 00 00 00 06 01 03 00 00 00 02
  RX: 00 01 00 00 00 07 01 03 04 00 01 00 02
Read 1 register inside the hole (200)
  TX: 00 02 00 00 00 06 01 03 00 C8 00 01
  RX: 00 02 00 00 00 03 01 83 02
Read float32 at address 100 (ABCD)
  TX: 00 03 00 00 00 06 01 03 00 64 00 02
  RX: 00 03 00 00 00 07 01 03 04 42 F6 E9 79
Unsupported function code 0x2A
  TX: 00 04 00 00 00 02 01 2A
  RX: 00 04 00 00 00 03 01 AA 01
```

Reading the frames:

- In the first reply, the length field `00 07` counts unit ID (1) + function (1) + byte count (1) + 4 data bytes. The data bytes `00 01 00 02` are registers 0 and 1.
- In the second reply, function code `83` is `03` with the high bit set, which marks an exception. The exception code `02` is Illegal Data Address.
- In the third reply, the data `42 F6 E9 79` is the float 123.456 in ABCD order. A client expecting CDAB order would decode these registers as a different value, which is exactly the byte-order test case.

#### Fault Injection Catalog

| Fault | How to produce it | What it tests in the client |
| --- | --- | --- |
| No response | `drop_rate` | Timeout, retry, and backoff logic |
| Slow response | `delay_s` | Timeout sizing, cycle-time overruns |
| Server busy (0x06) | `busy_rate` | Retry-after-delay behavior |
| Illegal address (0x02) | Read inside `HOLES` | Block splitting, hole discovery |
| Illegal function (0x01) | Unsupported function code | Fallback from FC04 to FC03, template errors |
| Wrong transaction ID | `wrong_tid_rate` | Response-matching, rejection of stale or mismatched frames |
| Truncated frame | `truncate_rate` | Partial-read handling, resynchronization |
| Connection closed mid-transaction | `close_rate` | Reconnect logic, jittered backoff |
| Value anomalies | Write sentinels (`0x7FFF`, `0x8000`, NaN), counter rollover | Quality handling, rollover detection |
| Byte-order variants | Serve the same value in ABCD, CDAB, BADC, and DCBA | Template configuration and validation |
| Connection-limit behavior | Cap accepted sockets, or refuse the Nth connection | Multi-client handling and slot budgeting |

To impair the **network** itself rather than the application, use a lab-only Linux host with `tc netem` (requires root, affects all traffic on that interface, and the interface name is an example):

```text
tc qdisc add dev eth0 root netem delay 100ms 20ms loss 1%
tc qdisc del dev eth0 root
```

The first command adds about 100 ms of delay with 20 ms jitter and 1 percent random loss. The second removes the impairment.

#### Simulator Fidelity Limits

- Real devices have **turnaround time**, internal update rates, and processing queues that simple simulators do not model. Add configurable delays and update periods to approximate them.
- Real register maps contain vendor quirks: partial writes, read-only registers that echo writes, values that change only when the device is in a certain mode, and unmapped regions with inconsistent exception behavior.
- Electrical effects (noise, reflections, biasing, ground offsets) and RTU timing at the UART level are absent in TCP simulators and in virtual serial pairs.
- Gateway behavior (serial queueing, downstream timeouts, unit ID routing) needs a gateway-aware simulator or the real gateway.
- A passing simulator test shows the software handles the *modeled* conditions. It does not prove compatibility with real hardware.

---

### Simulating Modbus RTU Without Hardware

On Linux, `socat` creates a linked pair of pseudo-terminals so that a simulator on one end and a client on the other behave like two ends of a serial cable:

```text
socat -d -d pty,raw,echo=0 pty,raw,echo=0
```

It prints the two device names (for example `/dev/pts/3` and `/dev/pts/4`). Point the simulator at one and the client at the other. On Windows, `com0com` offers a similar virtual pair. Virtual pairs carry the bytes but have no real baud timing, parity errors, or 3.5-character silences, so they validate framing and logic rather than electrical behavior.

#### RTU CRC Reference Implementation

The Modbus RTU CRC is CRC-16 with polynomial 0xA001 (reflected 0x8005), initial value 0xFFFF, and the result appended **low byte first**. Implementing it is useful for building test frames and for checking captures.

**Example**

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


def check_rtu_frame(frame: bytes) -> str:
    if len(frame) < 4:
        return "too short"
    body, rx_crc = frame[:-2], int.from_bytes(frame[-2:], "little")
    calc = crc16_modbus(body)
    status = "CRC OK" if calc == rx_crc else f"CRC BAD (expected {calc:04X}, got {rx_crc:04X})"
    fc = body[1]
    kind = f"EXCEPTION 0x{body[2]:02X} for FC 0x{fc & 0x7F:02X}" if fc & 0x80 else f"FC 0x{fc:02X}"
    return f"unit {body[0]}, {kind}, {status}"


req = bytes.fromhex("010300000002")
crc = crc16_modbus(req)
print(f"CRC value: {crc:04X}")
print("Frame:", (req + crc.to_bytes(2, "little")).hex(" ").upper())
print(check_rtu_frame(bytes.fromhex("01 03 00 00 00 02 C4 0B")))
print(check_rtu_frame(bytes.fromhex("01 03 00 00 00 02 C4 0C")))
print(check_rtu_frame(bytes.fromhex("01 83 02 C0 F1")))
```

**Output**

```text
CRC value: 0BC4
Frame: 01 03 00 00 00 02 C4 0B
unit 1, FC 0x03, CRC OK
unit 1, FC 0x03, CRC BAD (expected 0BC4, got 0CC4)
unit 1, EXCEPTION 0x02 for FC 0x03, CRC BAD (expected F0C1, got F1C0)
```

The CRC integer `0BC4` is transmitted as bytes `C4 0B` (low byte first). The third frame was deliberately constructed with the CRC bytes in the wrong order, which is a common mistake in hand-built frames, so the checker reports a mismatch. Sending `01 83 02 C1 F0` would be the correct form.

---

### Troubleshooting Method

#### Layered Approach

Work upward and prove each layer before moving on:

1. **Physical:** power, cabling, connectors, termination, biasing, grounding, link LEDs, adapter status.
2. **Link and transport:** serial settings (baud, data bits, parity, stop bits) or IP reachability, port 502 access, firewalls, connection limits.
3. **Modbus protocol:** unit ID, function code support, request validity, exception codes, framing and CRC, transaction ID matching.
4. **Application meaning:** address base, data types, byte/word order, scaling, units, sentinels, device mode and interlocks.

```mermaid
flowchart TD
    A["No response or wrong data"] --> B{"Any bytes visible on the wire?"}
    B -- "Nothing" --> C["Check power, wiring, port, IP, firewall, cable"]
    B -- "Request only, no reply" --> D["Check unit ID, serial settings, polarity, termination, device mode, gateway"]
    B -- "Request and reply" --> E{"Reply type?"}
    E -- "Exception response" --> F["Decode the code: address, function, value, or device state"]
    E -- "CRC or framing error" --> G["Check noise, timing, adapter latency, parity, baud rate"]
    E -- "Valid normal reply" --> H["Check address base, byte order, scaling, units, data types"]
```

#### Principles

- **Change one thing at a time** and re-test.
- **Capture first, theorize second.** A packet capture or serial sniffer log settles whether the problem is the master, the wire, or the device.
- **Reduce the system.** Connect one device, one client, the shortest cable, and a known-good tool before debugging the full installation.
- **Compare with a known-good reference.** Reading the same register with a second tool (a GUI tester or `mbpoll`) distinguishes a device problem from a client application bug.
- **Use the simplest request first.** Read a single documented register (such as an identification or fixed-value register) with FC03 or FC04 to prove the communication path.
- **Record everything** (settings, firmware versions, test results) so findings are reproducible.

---

### Command-Line Client Checks

Command-line testers quickly separate application problems from device and network problems. Option names differ between tools and versions, so confirm with `--help`. These `mbpoll` examples are illustrative:

```text
# Modbus TCP: read 4 holding registers from unit 1, starting at reference 1, once
mbpoll -m tcp -a 1 -t 4 -r 1 -c 4 -1 192.168.1.20

# Same, using protocol (0-based) addressing
mbpoll -m tcp -a 1 -t 4 -0 -r 0 -c 4 -1 192.168.1.20

# Modbus RTU: 9600 baud, even parity, read 2 input registers as 32-bit float
mbpoll -m rtu -a 1 -b 9600 -P even -t 3:float -r 1 -c 1 -1 /dev/ttyUSB0
```

The `-t` option selects the table (`4` holding, `3` input, `1` discrete input, `0` coil) and optionally a data type (`:int`, `:float`, `:hex`). `-r` is the start reference and `-0` switches to 0-based addresses (confirm in your version's help).

Basic reachability checks for TCP:

```text
ping 192.168.1.20
nc -vz 192.168.1.20 502
```

If the TCP port opens but no Modbus reply arrives, suspect the unit ID, a gateway routing problem, a connection-limit condition, or a device that accepts connections but is not serving them.

---

### Protocol Analysis

#### Modbus TCP with Wireshark and tcpdump

Capture on the client, server, a mirror/SPAN port, or a network tap. Useful Wireshark display filters:

| Filter | Purpose |
| --- | --- |
| `tcp.port == 502` | All Modbus TCP traffic on the standard port |
| `mbtcp` | Modbus/TCP (MBAP) frames |
| `modbus` | Modbus PDU decoding |
| `modbus.func_code == 3` | Read Holding Registers only |
| `modbus.exception_code` | Exception responses |
| `mbtcp.trans_id == 17` | Follow a particular transaction |
| `tcp.flags.reset == 1` | TCP resets (refused or evicted connections) |
| `tcp.analysis.retransmission` | Retransmissions (loss or congestion) |
| `tcp.analysis.zero_window` | Receiver cannot accept data |

If Wireshark does not decode port 502 traffic as Modbus (for example on a non-standard port), use *Decode As* to associate the port with the Modbus/TCP dissector.

For a headless capture on a Linux host, then open the file in Wireshark:

```text
tcpdump -i eth0 -nn -s 0 -w modbus.pcap port 502
```

What to look for:

- **Request with no reply:** wrong unit ID, device busy, device not serving this connection, or a gateway failing downstream.
- **Reply with a different transaction ID:** stale response after a timeout, or a proxy mishandling IDs.
- **Reset right after the handshake:** connection limit reached, an access control list rejecting the client, or a service that is not Modbus.
- **Long gap between request and reply:** device processing time, a busy gateway, or network latency. Measure the time delta from request to reply.
- **Retransmissions:** network loss or congestion rather than a Modbus problem.

#### Modbus RTU Observation

Passive capture on RS-485 needs a receive-only adapter or a protocol analyzer wired in parallel with the bus (a high-impedance tap that does not transmit). Serial capture tools display time-stamped hexadecimal frames. Check these in each capture:

- **Frame boundaries:** gaps of at least 3.5 character times between frames. A frame split in the middle by a gap longer than 1.5 character times may be treated as invalid by the receiver (above 19200 baud the specification fixes the intervals at 1.75 ms and 750 µs).
- **CRC validity** of requests and replies (see the CRC checker above).
- **Echoes:** on two-wire RS-485 with an adapter that does not disable its receiver while transmitting, the master may see its own request echoed. Some software tolerates this and some does not.
- **Collisions or garbage:** bytes from two transmitters at once indicate duplicate addresses or a second master.
- **Response time:** the delay from end of request to start of reply, measured per device model.

The character time at a given baud rate with 11-bit characters is:

$$T_{char}=\frac{11}{baud}$$

and the minimum frame gap is $3.5\,T_{char}$ (about 4.01 ms at 9600 baud).

#### Built-in Diagnostic Counters (Serial Line)

Devices that implement **Function 08 (Diagnostics)** on serial line expose counters useful for field troubleshooting. Support is optional and varies by device:

| Sub-function | Name | What it indicates |
| --- | --- | --- |
| 0x0000 | Return Query Data | Loopback echo test of the request data |
| 0x000A | Clear Counters and Diagnostic Register | Reset before a test run |
| 0x000B | Return Bus Message Count | Valid messages the device detected on the bus |
| 0x000C | Return Bus Communication Error Count | CRC and framing errors detected |
| 0x000D | Return Bus Exception Error Count | Exceptions the device returned |
| 0x000E | Return Server Message Count | Messages addressed to this device |
| 0x000F | Return Server No Response Count | Messages the device processed without replying |

A rising communication error count points at noise, wiring, or serial-setting problems on that device's receive path. Comparing the bus message count against the server message count tells you how much traffic belongs to other devices.

---

### Exception Response Troubleshooting

A device that receives a valid request it cannot satisfy returns the function code with its high bit set plus an exception code.

| Code | Name | Typical causes | What to do |
| --- | --- | --- | --- |
| 0x01 | Illegal Function | Function not implemented, wrong register table (FC04 vs FC03), wrong device class | Try the alternate function code, check the function support table |
| 0x02 | Illegal Data Address | Address base off by one, unmapped register inside the range, range too large for the device | Test neighboring addresses, split the block, re-check the map revision |
| 0x03 | Illegal Data Value | Invalid quantity, value out of range, write rejected in the current mode | Reduce block size, check value limits and device mode |
| 0x04 | Server Device Failure | Internal device error while performing the action | Check device diagnostics, retry, power-cycle if documented |
| 0x05 | Acknowledge | Long operation accepted and in progress | Poll for completion rather than resending |
| 0x06 | Server Device Busy | Device processing a long command or internal task | Retry after a short delay |
| 0x08 | Memory Parity Error | Parity error reading extended memory (file records) | Retry, check the device |
| 0x0A | Gateway Path Unavailable | Gateway cannot route to the target (misconfigured port or path) | Check gateway configuration and downstream port |
| 0x0B | Gateway Target Device Failed to Respond | Gateway reached its downstream port but the device did not answer | Check downstream device power, address, wiring, and settings |

An exception is a *good* sign of life. The physical layer, framing, and CRC are working, and the device understood the request. Troubleshooting then moves to address, function, value, and device state.

---

### Common Symptoms and Likely Causes

#### Serial (RS-485 / RS-232)

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No response at all | Wrong COM port or adapter, A/B (D+/D-) polarity reversed, wrong baud rate or parity, wrong unit ID, device not powered, device in a non-Modbus mode | Verify adapter driver and port, swap the A/B pair (labels are not consistent across vendors), match baud/parity/stop bits to the device display or manual |
| Works with one device, fails with many | Duplicate addresses, missing termination, missing biasing, excessive stubs, too many unit loads | Confirm unique addresses, add 120 Ω termination at both ends of the trunk, check topology |
| Intermittent CRC errors or timeouts | Electrical noise, poor shielding, ground potential differences, no termination, baud rate too high for the cable | Use shielded twisted pair, terminate both ends, ground shield at one point per good practice, lower the baud rate as a test |
| Replies appear only at low baud rate | Reflections or noise margin | Check cable length, termination, and quality |
| Garbled or partial frames | Parity/stop-bit mismatch, inter-character timing problems, USB-serial buffering | Match frame format, check adapter latency settings |
| Master receives its own request | Echo on two-wire adapter | Disable echo in the adapter or use auto-direction hardware |
| Slow polling | Large turnaround times, USB-serial latency timers, long timeouts | Measure response times, reduce adapter latency timer, tune timeouts |
| Device stops answering after some time | Bus contention, watchdog or sleep in the device, overheated adapter | Capture traffic around the failure, check device power and logs |

RS-485 wiring reminders:

- Use a **daisy-chain (bus) topology** with short stubs. Star wiring causes reflections.
- Terminate with about 120 Ω at the **two physical ends** of the trunk only.
- Provide **fail-safe biasing** (pull-up and pull-down resistors) at one point on the bus so the idle state is a defined differential level above the receiver threshold (nominally about 200 mV for standard RS-485 receivers). Many master adapters include biasing, and doubling it up on multiple devices overloads the line.
- Connect a **signal reference (common) conductor** between nodes where the device manuals call for it, because isolated and non-isolated nodes differ.
- A standard RS-485 transceiver counts as 1 unit load, with up to 32 unit loads on a segment. Reduced-load transceivers allow more nodes.
- A bad frame from a single failed transceiver, such as one that keeps its driver enabled, can block the entire bus. Disconnect nodes one at a time to isolate it.

Random corruption of a frame with $n$ bits and a bit error probability $p$ gives a frame error probability of:

$$P_{frame}=1-(1-p)^{n}$$

The 16-bit CRC catches all single bursts up to 16 bits and, for random corruption, misses roughly 1 in $2^{16}$ [Inference: assumes random errors]. A rising CRC error *count* is therefore a reliable indicator of a real link problem.

#### Modbus TCP

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Connection refused | Server not listening, wrong port, device not Modbus TCP, connection limit reached | `nc -vz host 502`, check the device's Modbus TCP enable setting and port |
| Connection times out | Firewall drop, wrong IP or subnet, VLAN or routing issue, device offline | `ping`, ARP table, firewall rules, switch port status |
| Connects, then no reply | Wrong unit ID (especially through gateways), device ignoring requests, gateway downstream failure | Try the documented unit ID (often 1, or 0xFF for direct devices), capture traffic |
| Works from a laptop, not from the application | Different IP/subnet, firewall rules, wrong unit ID, library defaults (address base, timeouts) | Compare captures from both |
| Works for a while, then stops | Half-open connection leaked a slot, device ran out of connections, idle timeout | Check connection count, enable keepalive, reconnect cleanly |
| Frequent resets | Another client evicting connections, device connection limit | Reduce clients, use a polling service with cache |
| High latency or timeouts only with several clients | Device or gateway queueing requests | Measure latency per client, reduce aggregate load |
| Late replies mismatched to requests | Timeout shorter than device response time; stale response read as the answer to the next request | Close and reopen the connection after a timeout, verify transaction ID matching |

#### Application-Level (Data Looks Wrong)

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Values shifted by one register | Off-by-one address base (0-based protocol address vs 1-based reference number) | Read a documented known value at address $n$ and $n\pm1$ |
| Registers 40001 vs 400001 confusion | 5-digit vs 6-digit reference notation | The leading digit selects the table, and the rest is the 1-based reference |
| Plausible digits but wrong magnitude | Wrong word order (CDAB vs ABCD), wrong data type (INT32 vs FLOAT32) | Try all four byte/word orders against a known reading |
| Negative numbers appear huge | Signed value read as unsigned | Use signed INT16 or INT32 decoding |
| Off by 10x, 100x, or 1000x | Scale factor, decimal-place setting, unit selection, CT/VT ratio applied twice | Compare against the device display and its unit setting |
| Value never changes | Device updates slower than polling, input frozen in a mode, wrong register, simulator or cached value | Compare with the front panel, change the process, check device update rate |
| Writes succeed but nothing happens | Device in local mode, control source not set to Modbus, state-machine step missing, hardware enable input off | Check mode and status registers; a write acknowledgment confirms acceptance, not action |
| Setting reverts after power cycle | Write went to volatile memory, or a save command is required | Check the device's persistence documentation |
| Counter jumps backward | Rollover or reset | Check register width and any reset-count register |

---

### Automated Testing with a Simulator

Embedding the simulator in tests gives reproducible regression checks for polling code, templates, and error handling. The following test pattern starts the earlier simulator, makes a request, and verifies exact bytes and exception behavior. It uses the standard library only and assumes the simulator code is saved as `sim_server.py`.

**Example**

```python
import asyncio
import struct

import sim_server   # the simulator module shown earlier


async def raw_request(port, unit, pdu, tid=1):
    reader, writer = await asyncio.open_connection("127.0.0.1", port)
    writer.write(struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu)
    await writer.drain()
    hdr = await asyncio.wait_for(reader.readexactly(7), 1.0)
    _tid, _pid, length, _uid = struct.unpack(">HHHB", hdr)
    body = await asyncio.wait_for(reader.readexactly(length - 1), 1.0)
    writer.close()
    return hdr, body


async def run_tests():
    regs, faults = sim_server.Registers(), sim_server.Faults()
    server = await asyncio.start_server(
        lambda r, w: sim_server.handle(r, w, regs, faults), "127.0.0.1", 0)
    port = server.sockets[0].getsockname()[1]          # ephemeral port avoids clashes

    _, body = await raw_request(port, 1, struct.pack(">BHH", 3, 0, 2))
    assert body == bytes([3, 4, 0, 1, 0, 2]), body

    _, body = await raw_request(port, 1, struct.pack(">BHH", 3, 200, 1))
    assert body == bytes([0x83, 0x02]), body            # hole -> Illegal Data Address

    faults.busy_rate = 1.0
    _, body = await raw_request(port, 1, struct.pack(">BHH", 3, 0, 1))
    assert body == bytes([0x83, 0x06]), body            # server busy

    server.close()
    await server.wait_closed()
    print("all simulator checks passed")


asyncio.run(run_tests())
```

**Output**

```text
all simulator checks passed
```

Design guidance for simulator-based tests:

- Use **ephemeral ports** and local addresses so tests can run in parallel.
- Keep **fault injection deterministic** where possible (seeded random numbers, or rates of exactly 0 or 1) so failures are reproducible.
- Test the **client's recovery**, not just the first error. After injecting a fault, remove it and assert that the client returns to normal operation.
- Keep a library of **recorded real-device captures** and replay them against the client as regression fixtures.
- Include timing assertions (maximum cycle time, maximum retries, backoff growth) alongside value assertions.

---

### Troubleshooting Procedures

#### Procedure: Cannot Communicate over RS-485

1. Confirm device power and that the device is set to Modbus RTU (not another protocol) with a known address.
2. Verify the PC port exists and no other program holds it open.
3. Match serial settings exactly: baud, data bits, parity, stop bits. Note that the common default frame is 8E1 and many devices use 8N1 or 8N2.
4. Try a single device on a short cable with the master adapter.
5. Read one documented register with FC03 or FC04 using a GUI tester at a low baud rate.
6. If there is no response, swap the A and B (D+ and D-) wires, because labeling differs by manufacturer.
7. Add termination and verify biasing if the cable is long or errors appear.
8. With an analyzer, check whether the request is visible, whether the device transmits, and whether the reply CRC is valid.
9. Add devices one at a time, checking for duplicate addresses.

#### Procedure: Cannot Communicate over Modbus TCP

1. Check IP, subnet, gateway, and VLAN. Confirm with `ping` where ICMP is allowed.
2. Test the port with `nc -vz host 502` or an equivalent tool.
3. Read a documented register with a command-line tool using the documented unit ID.
4. If the TCP connection opens but nothing is returned, try alternate unit IDs (1, 0, 0xFF). Through a gateway the unit ID selects the downstream device.
5. Capture traffic and verify request, reply, and exception behavior.
6. If it works from one host only, compare firewall and access-list rules, and count active connections on the device.

#### Procedure: Data Looks Wrong

1. Identify a value with an independent reference (front-panel display, calibrator, or known constant).
2. Determine the address base: read `n` and `n±1`.
3. Determine the data type and byte/word order by decoding the same registers in all four orderings.
4. Check scale factors, decimal settings, units, and primary/secondary conventions.
5. Verify sign handling and sentinel values.
6. Verify using several points across the range, not one.
7. Record the validated settings in the device template.

#### Procedure: Intermittent Failures

1. Determine the failure pattern (periodic, correlated with load, correlated with other equipment).
2. Log per-transaction timestamps, response times, and error types.
3. Compute error rates per device and per function code.
4. For serial links, check device diagnostic counters (Function 08), noise sources, and grounding. Lower the baud rate as an experiment.
5. For TCP, check retransmissions, resets, connection counts, and latency percentiles.
6. Check whether failures align with the polling of one specific block (an unmapped address, an oversized block, or a slow internal register).
7. Reduce request rate and block size to see whether the failure rate changes.

---

### Timeout and Retry Tuning During Troubleshooting

An unnecessarily long timeout hides faults and makes dead devices expensive. A short one creates false failures. Choose the timeout from measurements:

$$T_{timeout}\approx k\cdot T_{resp,P99}, \qquad k\approx 2\text{ to }3$$

where $T_{resp,P99}$ is the 99th percentile of observed device response time. A device that never replies costs:

$$T_{fail}=(R+1)\,T_{timeout}$$

with $R$ retries. **Example:** a 1000 ms timeout and $R=3$ costs about 4 seconds per attempt, so one dead device on a serial bus can slow every other device's polling. Use few retries, per-device backoff, and a cheap health-probe request for offline devices.

---

### Tool Selection Checklist

1. Identify the question: *Is it the wire, the device, the client, or the data meaning?*
2. Use the **simplest independent tool** (GUI tester or command-line client) to read one known register.
3. Use an **analyzer** whenever two components disagree about what was sent.
4. Use a **simulator** when the real device is unavailable, unsafe to disturb, or cannot produce the fault you need to test.
5. Use **fault injection** to prove error handling before commissioning.
6. Validate final behavior on **real hardware** under realistic load and wiring.

### Common Pitfalls

- Assuming a simulator's clean behavior represents the real device.
- Debugging application logic before proving the physical and protocol layers.
- Changing several settings at once, so the working fix cannot be identified.
- Trusting a register map without testing the address base and byte order.
- Using a very long default timeout while debugging, which masks intermittent faults.
- Testing with a single device and assuming the bus is healthy for the whole population.
- Reversing A/B polarity repeatedly without checking baud, parity, and unit ID.
- Ignoring Function 08 diagnostic counters and TCP resets as clues.
- Running a simulator on the standard port with several clients and not realizing a stale instance still holds the socket.
- Leaving fault injection or network impairment enabled after a test.
- Testing writes on live equipment without a safe isolation plan.

---

**Conclusion**

Simulators let engineers develop, test, and rehearse Modbus systems without waiting for hardware, and fault injection proves how software behaves in conditions that are hard to create on real equipment. Troubleshooting is most efficient when it follows the layers: establish the physical link, then the transport, then the Modbus transaction, then the meaning of the data. Raw captures, exception codes, CRC checks, and device diagnostic counters turn guesses into evidence. Because device quirks, timing, connection limits, and tool behavior vary by vendor and version, treat simulator results as a strong first step and always confirm critical behavior on the real devices, wiring, and network in operation.

**Related Topics**

- Modbus RTU framing, timing, and CRC details
- Modbus TCP MBAP header, transaction IDs, and connection management
- RS-485 wiring, termination, biasing, and grounding
- Modbus gateways and TCP-to-RTU conversion behavior
- Polling strategies, timeouts, and retry design
- Multi-client considerations and connection slot management
- Device profiles, register maps, and template validation
- Wireshark dissectors and capture techniques for industrial protocols
- Soft PLCs and hardware-in-the-loop test environments
- Commissioning, factory acceptance, and site acceptance test procedures