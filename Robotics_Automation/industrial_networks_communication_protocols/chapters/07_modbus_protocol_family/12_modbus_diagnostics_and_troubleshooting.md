## Modbus Diagnostics and Troubleshooting

<syllabot_broad_topic/>

### Introduction

Modbus diagnostics is the practice of determining, layer by layer, why a Modbus exchange fails or returns wrong data. Because the protocol is minimal (no sessions, no event reporting, no built-in health model), most diagnosis relies on three sources of evidence: **what appears on the wire** (captured frames, timing), **what the device reports about itself** (exception codes, serial diagnostic counters, device identification, vendor status registers), and **what the client observes** (timeouts, CRC errors, mismatched responses, implausible values).

Failures fall into distinct layers, and effective troubleshooting isolates the layer before changing anything:

1. **Physical layer:** cabling, termination, biasing, grounding, power, RS-485 polarity, Ethernet link.
2. **Data link / transport:** serial character format, framing, CRC/LRC, TCP connectivity, MBAP framing.
3. **Protocol / application:** Unit ID or server address, function code support, exception responses.
4. **Data interpretation:** address base, table selection, scaling, signedness, word order.
5. **System behavior:** polling load, timeouts, gateway queuing, multi-client contention, device logic overriding writes.

**Key Points**

- A timeout, a CRC/LRC error, and an exception response are three different failure classes. An exception proves that the physical link, framing, and addressing work.
- A server never answers a corrupted frame, a non-matching address, or a broadcast, so silence is ambiguous and must be resolved with captures and settings checks.
- Serial Modbus troubleshooting is dominated by physical-layer and configuration faults (polarity, termination, baud/parity, duplicate addresses).
- Modbus TCP troubleshooting is dominated by network reachability, Unit ID handling, connection limits, and gateway behavior.
- "Data returned but wrong" is almost always an addressing base, table, scaling, or word-order issue.
- Change one variable at a time and record the result.
- Serial diagnostic functions (FC 07, 08, 11, 12, 17) are generally unavailable over Modbus TCP.

### Diagnostic Information Sources

| Source | Available On | What It Reveals |
| --- | --- | --- |
| Client error status | All | Timeout, CRC/LRC error, exception code, connection failure |
| Exception response | All | Server understood the frame but refused or failed the request |
| FC 08 Diagnostics counters | Serial | Bus message, CRC error, exception, no-response, busy counts |
| FC 07 Read Exception Status | Serial | Vendor-defined 8-bit status |
| FC 11 / FC 12 Comm Event Counter / Log | Serial | Success count and recent event history |
| FC 17 Report Server ID | Serial | Server identity and run state |
| FC 43/14 Read Device Identification | All (if supported) | Vendor, product code, revision |
| Vendor status registers | All | Alarms, communication statistics, uptime, error counters |
| Protocol analyzer / packet capture | All | Actual bytes, timing, retries, sequencing |
| Oscilloscope | Serial (RS-485) | Signal amplitude, edges, reflections, noise, idle bias |
| Network tools (ping, arp, traceroute, port scan) | TCP | Reachability, address conflicts, path |
| Switch/firewall logs | TCP | Dropped packets, port state, rate limiting |
| Device web page / syslog | Vendor specific | Connection table, error logs, firmware version |

### A Structured Troubleshooting Method

```mermaid
flowchart TD
    A["Symptom reported"] --> B{"Any response at all?"}
    B -- "No response / timeout" --> C{"Serial or TCP?"}
    C -- "Serial" --> D["Check power, wiring, A/B polarity, termination, baud/parity/stop bits, address"]
    C -- "TCP" --> E["Check link, ping, IP/subnet, port 502/802, firewall, connection limit, Unit ID"]
    B -- "Frames received but invalid" --> F["CRC/LRC errors: noise, termination, framing mismatch, USB adapter timing"]
    B -- "Exception response" --> G["Decode exception: 01 function, 02 address, 03 value, 04 failure, 06 busy, 0A/0B gateway"]
    B -- "Normal response, wrong data" --> H{"Values shifted, scaled, or garbled?"}
    H -- "Shifted by one" --> I["Address base 0 vs 1"]
    H -- "Wrong magnitude / sign" --> J["Scaling, signedness, units"]
    H -- "32-bit or float wrong" --> K["Word/byte order: ABCD, CDAB, BADC, DCBA"]
    H -- "Zero or stale" --> L["Wrong table (FC 03 vs 04), device not updating, cached gateway data"]
```

**Procedure**

1. **Define the symptom precisely:** which device, function, address range, how often, since when, what changed.
2. **Establish a known-good baseline:** read a register that must exist (device address, firmware version) with a simple client at low speed and conservative timeouts.
3. **Isolate the layer:** confirm physical connectivity before examining protocol content.
4. **Capture traffic:** compare the actual bytes with expectations.
5. **Simplify:** disconnect other devices, reduce the request to one register, use a single client.
6. **Change one thing at a time:** address base, baud rate, Unit ID, cable, or word order.
7. **Verify and document:** record the working configuration and root cause.

### Tools

#### Protocol Analyzers and Capture

| Tool Type | Examples | Notes |
| --- | --- | --- |
| Ethernet capture | Wireshark, tcpdump, switch port mirroring (SPAN), network TAP | Wireshark decodes Modbus on TCP 502 (`mbtcp`, `modbus` filters); other ports need "Decode As" |
| Serial capture | Hardware RS-485 line analyzers, USB-RS485 adapters in listen-only wiring, logic analyzers with serial decoders | Timestamps with microsecond resolution are needed to observe inter-frame gaps |
| Software serial monitors | Serial port sniffers | May distort timing; less reliable at high baud rates |
| Master/slave simulators | Modbus Poll and Modbus Slave, diagslave, pymodbus, mbpoll, QModMaster | Emulate a client to test a device, or a server to test a client |
| Register browsers | Vendor configuration software | Often show human-readable names |
| Oscilloscope | Any with differential probing | Reveals amplitude, ringing, noise, bias |
| Cable tester / TDR | Continuity, length, impedance | Identifies breaks and mismatched termination |

**Useful Wireshark Filters**

```plaintext
mbtcp                          # all Modbus TCP frames
modbus                         # decoded PDU fields
modbus.func_code == 3          # Read Holding Registers
modbus.exception_code          # exception responses
mbtcp.trans_id == 42           # one transaction
tcp.analysis.retransmission    # TCP retransmissions
tcp.flags.reset == 1           # connection resets
```

**Command-Line Examples**

```plaintext
# Read 4 holding registers (address 100, unit 1) over TCP with mbpoll
mbpoll -m tcp -a 1 -r 101 -c 4 -t 4 192.168.1.20

# Read over RTU: 9600 baud, even parity, 1 stop bit
mbpoll -m rtu -a 5 -b 9600 -P even -s 1 -r 1 -c 2 -t 4 /dev/ttyUSB0
```

The `-r` option in `mbpoll` is one-based by default, so `-r 101` reads PDU address 100. Different tools use different address bases, and the tool's documentation should be checked.

### Physical Layer Diagnostics: Serial (RS-485)

#### Checklist

| Item | Requirement | How to Verify |
| --- | --- | --- |
| Polarity (A/B, D+/D−) | Consistent on all devices; naming varies between vendors | Swap A/B on a non-communicating device; scope shows inverted idle |
| Termination | 120 Ω at both ends of the trunk only | Measure ~60 Ω between A and B with power off and both terminators present |
| Biasing | One bias network providing a defined idle state (mark) | Idle differential voltage ≥ 200 mV, typically 0.2–1 V on the idle bus |
| Topology | Daisy-chain, short stubs (well under 1 m at higher baud rates) | Visual inspection; avoid stars |
| Shield and ground | Shield continuous, grounded at one point; common reference | Continuity test; check ground potential difference |
| Cable | Twisted pair, low capacitance, correct impedance (about 120 Ω) | Datasheet; check length |
| Loading | Unit loads within transceiver rating (32 for classic parts) | Count devices; use repeaters if needed |
| Power | Stable supply at each device | Measure supply voltage under load |
| Cable length vs baud | Shorter for higher baud (about 1200 m at low speeds) | Reduce baud to test |

#### Measuring the Bus

- **Idle bus voltage** (no traffic): a properly biased bus shows a steady differential of a few hundred millivolts. A near-zero idle differential (floating) can cause spurious characters and framing errors.
- **Terminator check:** with power off and the bus disconnected from drivers, resistance across A and B should read about 60 Ω when exactly two 120 Ω terminators are present. A reading near 120 Ω means one terminator is missing; near 40 Ω means three are installed; open circuit indicates a break.
- **Signal quality:** on an oscilloscope, edges should be clean with limited ringing; heavy overshoot indicates missing termination or excessive stubs, while slow, rounded edges indicate excessive capacitance or too high a baud rate.

$$V_{diff} = V_A - V_B, \qquad |V_{diff}| \ge 200\ \text{mV}\ \text{for a valid logic level (receiver threshold)}$$

#### Common Serial Physical Faults

| Symptom | Likely Cause |
| --- | --- |
| Nothing works on a new install | A/B reversed, wrong serial settings, no common reference |
| Works with few devices, fails with more | Overloaded bus, missing bias, excessive stub length |
| Errors only at higher baud | Long cable, poor termination, adapter timing |
| Errors when a motor or drive starts | EMI coupling, missing shield, poor grounding |
| A single device corrupts the whole bus | Failed transceiver holding the line, duplicate address, a stuck driver enable |
| Errors only after a device reset | Device driver enable state at power-up, bias changes |

### Serial Configuration Diagnostics

Serial mismatches are the most frequent cause of "no response" after wiring is verified.

| Setting | Notes |
| --- | --- |
| Baud rate | Must match on every device on the segment |
| Data bits | RTU: 8. ASCII: 7 (some devices allow 8) |
| Parity | Default even; odd and none are optional |
| Stop bits | 1 with parity; 2 when parity is none (specification) |
| Mode | RTU vs ASCII must match |
| Server address | Unique, 1–247 |

**Symptom Patterns**

| Observed | Likely Mismatch |
| --- | --- |
| Client receives garbage or framing errors | Baud rate or data bits wrong |
| Server receives frames but never replies | Parity error on the server side (frames silently dropped), or CRC mismatch |
| Random one-in-N replies | Timing (inter-frame gap) or noise |
| ASCII device silent to RTU client | Mode mismatch |
| Every device responds simultaneously | Duplicate addresses or broadcast-only sent |

A parity setting of "none with 1 stop bit" (8N1) is common in practice although the specification calls for 11-bit characters; both ends must simply agree.

**Auto-Detection Approach**

When settings are unknown, cycle through combinations while reading a known register. A minimal search order:

1. Baud: 9600, 19200, 38400, 57600, 115200, 4800, 2400.
2. Parity: even, none, odd.
3. Stop bits: 1 or 2.
4. Address: 1 upward, or check the device label or display.

Sweeping all combinations against all 247 addresses generates a lot of traffic on a live bus and should only be done on an isolated segment.

### RTU Timing and Framing Diagnostics

| Problem | Effect | Diagnosis |
| --- | --- | --- |
| Inter-character gap greater than 1.5 character times | Frame discarded as incomplete | Capture with timestamps; check USB adapters and OS buffering |
| Inter-frame gap less than 3.5 character times | Two frames merge into one, causing CRC errors | Client sending too fast; increase inter-frame delay |
| RS-485 driver disabled too early | Truncated CRC | Check the transmit-complete handling or automatic direction control |
| RS-485 driver disabled too late | Client's next frame or the server's reply is blocked | Measure driver-enable timing |
| Response timeout too short | False failures, late replies collide with the next request | Increase the timeout |
| Repeater or converter delay not accounted for | Timeouts on otherwise valid replies | Add the delay to the timeout budget |

Character time for 11-bit characters is:

$$t_{char} = \frac{11}{\text{baud}}, \qquad t_{3.5} = 3.5\, t_{char}\ (\text{fixed } 1.75\ \text{ms above } 19200\ \text{baud})$$

**Example**

At 9600 baud, $t_{char} \approx 1.146$ ms and $t_{3.5} \approx 4.01$ ms. A client that sends the next request 2 ms after the previous reply may be ignored by strict servers.

### CRC and LRC Diagnostics

**CRC-16 (RTU)**

- A valid frame produces a CRC of 0x0000 when computed across the entire frame including the two CRC bytes.
- The CRC is transmitted **low byte first**. Swapping the byte order is a classic client bug that causes every server to discard the request.
- Common causes of genuine CRC errors: noise, reflections, missing termination or bias, floating idle line, framing or baud mismatch, and inter-frame timing errors.

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

frame = bytes.fromhex("01 03 00 00 00 0A C5 CD")
print(hex(crc16_modbus(frame)))          # 0x0 means the frame is valid
```

**Output**

```plaintext
0x0
```

**LRC (ASCII)**

- LRC is the two's complement of the 8-bit sum of the binary bytes (excluding the colon, LRC, and CR LF).
- A common bug is summing the ASCII character codes instead of the converted binary bytes.

### Serial Diagnostic Functions (FC 08 and Related)

FC 08 uses a 2-byte sub-function and 2 bytes of data. It is defined for serial line devices, and support is optional.

| Sub-function | Name | Diagnostic Use |
| --- | --- | --- |
| 0x0000 | Return Query Data | Loopback echo test of the link |
| 0x0001 | Restart Communications Option | Re-initialize the port; exits listen-only mode |
| 0x0002 | Return Diagnostic Register | Device status bits |
| 0x0004 | Force Listen Only Mode | Silences the server (use carefully) |
| 0x000A | Clear Counters and Diagnostic Register | Reset before a test run |
| 0x000B | Return Bus Message Count | All messages detected on the bus |
| 0x000C | Return Bus Communication Error Count | CRC/framing errors seen |
| 0x000D | Return Bus Exception Error Count | Exceptions returned |
| 0x000E | Return Server Message Count | Messages addressed to this server |
| 0x000F | Return Server No Response Count | Messages processed with no reply sent |
| 0x0010 | Return Server NAK Count | NAK exceptions |
| 0x0011 | Return Server Busy Count | Busy exceptions |
| 0x0012 | Return Bus Character Overrun Count | UART overruns |

**Loopback Test**

```plaintext
Request PDU:  08 00 00 A5 37
Response PDU: 08 00 00 A5 37     (data must be echoed)
```

A correct echo confirms the physical layer, serial settings, addressing, and basic server processing in one exchange.

**Counter-Based Diagnosis**

1. Clear counters (sub-function 0x000A).
2. Run normal traffic for a defined period.
3. Read the counters from each server.

| Observation | Interpretation |
| --- | --- |
| Bus Communication Error Count rising | Physical-layer or timing problem (CRC, parity, framing) |
| Bus Message Count much greater than Server Message Count | Normal on multidrop (messages for other servers); use for load estimation |
| Bus Exception Error Count rising | Configuration or client logic problem (bad addresses, unsupported functions) |
| Server No Response Count rising | Broadcasts, listen-only mode, or discarded frames |
| Character Overrun Count rising | Server UART/firmware cannot keep up; lower baud or request rate |

Comparing the counts at both ends distinguishes noise (errors at the server) from a client fault (the server sees no messages at all).

**Other Serial-Only Functions**

- **FC 11 (Get Comm Event Counter):** count of completed messages; a stalled counter while the client is polling indicates the server is not seeing or accepting requests.
- **FC 12 (Get Comm Event Log):** up to 64 event bytes, newest first; useful for seeing recent receive/send events and errors.
- **FC 07 (Read Exception Status):** device-defined bits, meaning per manual.
- **FC 17 (Report Server ID):** identity and run indicator.

### Modbus TCP Diagnostics

#### Connectivity Ladder

Work upward from the network layer.

| Step | Test | Failure Indicates |
| --- | --- | --- |
| 1 | Link LED, switch port status, cable | Physical Ethernet fault |
| 2 | IP configuration: address, mask, gateway, VLAN | Wrong subnet or VLAN |
| 3 | `ping` the device | Routing, firewall (ICMP may be blocked), address conflict |
| 4 | `arp -a`, check for duplicate MAC/IP | IP address conflict |
| 5 | TCP connect to port 502 (`nc -vz host 502`) | Service disabled, firewall block, connection limit reached |
| 6 | Send a simple read | Unit ID, function, or address problem |
| 7 | Examine the response | Exception, wrong data, or normal |

**TCP-Level Symptoms**

| Symptom | Likely Cause |
| --- | --- |
| Connection refused | No service on the port, service disabled, connection limit reached |
| Connection times out | Firewall drop, wrong IP or VLAN, device offline |
| Connect succeeds, then no response | Wrong Unit ID (strict device or gateway), server overloaded, firewall drops payload |
| Connection reset after request | Malformed MBAP (nonzero Protocol ID, bad Length), RTU-over-TCP framing sent to a TCP server |
| Works then stops after minutes | Idle-timeout closing the connection; NAT/firewall state expiry |
| Works with one client, second client refused | Connection limit on the server |
| Slow, variable response | Network congestion, gateway queuing, server processing time |
| Late responses paired with wrong request | Transaction ID matching bug after a timeout |
| Only some devices behind a gateway respond | Unit ID mapping or serial-side problems |

**MBAP Header Validation Checklist**

1. Transaction ID: unique per outstanding request and echoed in the response.
2. Protocol ID: `0x0000`.
3. Length: equal to 1 + PDU length.
4. Unit ID: value the device or gateway expects (`0xFF`, `0x00`, `0x01`, or the serial address behind a gateway).
5. Single request per TCP segment or properly length-framed; never assume `recv()` returns one frame.

#### Modbus RTU-over-TCP Confusion

A frequent error is sending Modbus TCP (MBAP) frames to a serial-server port configured for RTU-over-TCP, or vice versa.

| Frame Begins With | Format |
| --- | --- |
| Transaction ID followed by `00 00` | Modbus TCP (MBAP) |
| Server address then function code, CRC at the end | RTU-over-TCP (unofficial) |

Reading device documentation for "Modbus TCP" versus "Modbus RTU over TCP" or "raw TCP transparent mode" resolves this.

#### Gateway-Specific Diagnostics

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Exception 0B | Serial target did not reply within the gateway timeout | Check serial wiring, address, baud rate, and gateway timeout/retries |
| Exception 0A | Gateway misconfigured or overloaded | Check routing table, queue depth, request rate |
| Client times out before gateway reports 0B | Client timeout shorter than gateway timeout × retries | Lengthen client timeout |
| One slow serial device slows every TCP client | Serialization of requests onto the serial line | Reduce polling, move devices to separate ports |
| Values look cached or stale | Gateway serving cached or mapped data | Check gateway polling interval and mapping mode |
| Duplicate writes | Gateway retries after serial timeouts | Ensure idempotent writes; disable gateway retries for writes |

### Exception Response Diagnosis

| Exception | Meaning | Common Root Causes | Action |
| --- | --- | --- | --- |
| 01 Illegal Function | Function unsupported or disallowed | Wrong FC for device, serial-only function on TCP, device mode | Check supported functions; try FC 03 vs FC 04 |
| 02 Illegal Data Address | Address or range invalid | Off-by-one, wrong table, range crosses a gap or map end | Check base; bisect the range |
| 03 Illegal Data Value | Quantity or value invalid | Quantity above limit, byte-count mismatch, bad coil encoding, out-of-range write | Validate against limits |
| 04 Server Device Failure | Execution failed | Write to protected register, device state, internal fault | Check lock, mode, and device diagnostics |
| 05 Acknowledge | Long operation accepted | Long-running command | Poll for completion; do not resend |
| 06 Server Device Busy | Busy | Background task, flash write | Retry with back-off |
| 0A Gateway Path Unavailable | Gateway cannot route | Misconfiguration, overload | Check the gateway |
| 0B Gateway Target Failed to Respond | No reply from target behind a gateway | Serial fault or wrong address | Check the serial side |

Permanent exceptions (01, 02, 03) should not be retried. Log the function code, address range, and exception code together.

**Bisecting a Failing Range (Python)**

```python
def find_readable(read_fn, start, count):
    """Return list of (start, count) blocks that can be read."""
    if count <= 0:
        return []
    try:
        read_fn(start, count)
        return [(start, count)]
    except Exception as e:                 # expects Modbus exception 02
        if count == 1:
            return []
        half = count // 2
        return (find_readable(read_fn, start, half)
                + find_readable(read_fn, start + half, count - half))
```

Use this only in commissioning and discovery, not in the steady-state polling loop.

### Data Interpretation Faults

When a valid response contains implausible data, the fault is in interpretation.

| Symptom | Likely Cause | Test |
| --- | --- | --- |
| Value belongs to the neighboring register | Address base off by one | Read address ±1 and compare with a known value |
| Exception 02 on the first or last register | Boundary crossed by an off-by-one | Adjust the base |
| Value zero or constant | Wrong table (holding vs input), unpopulated register | Try FC 03 and FC 04 at the same address |
| Very large positive instead of negative | Signed value read as unsigned | Apply two's complement |
| Values ×10, ×100, or ÷10 off | Scaling factor not applied | Check the register map's scale |
| Nonsense float (very large, tiny, NaN) | Word or byte order mismatch | Try ABCD, CDAB, BADC, DCBA |
| Strings with swapped character pairs | Byte order within registers | Swap bytes per register |
| Value jumps unpredictably across reads | Torn multi-register read, device updating between reads | Read as one request; use a snapshot/latch register |
| Written value reverts | Device logic overrides, or the parameter is volatile/controlled by another master | Check control mode and ownership |
| Write accepted but no effect | Device applies on a separate command, or write goes to a mirror register | Read the manual for apply/commit procedures |

**Word-Order Discovery Example**

Read 25.0 °C as two registers `0x41C8`, `0x0000` (ABCD). The four interpretations of a raw pair:

| Registers Received | Order | Decoded |
| --- | --- | --- |
| 0x41C8, 0x0000 | ABCD | 25.0 |
| 0x0000, 0x41C8 | CDAB | 25.0 |
| 0xC841, 0x0000 | BADC | 25.0 |
| 0x0000, 0xC841 | DCBA | 25.0 |

Reading the same pair with the wrong order yields, for example, about $9.2 \times 10^{-41}$ for `0x0000, 0x41C8` decoded as ABCD, which is an obvious sign of a word-swap problem.

**Address-Base Calibration**

1. Choose a register with a known value (device address, baud rate, firmware version, serial number).
2. Read it at the documented address, then at address−1 and address+1.
3. Adopt the base that returns the known value.
4. Confirm with a second known register.

### Performance and Load Diagnostics

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Scan time grows with device count (serial) | One transaction at a time | Increase baud, group registers, use tiered polling |
| One dead device slows every scan | Full timeout waited each cycle | Back off polling of failed devices |
| Timeouts under heavy polling | Server processing limit, gateway queue full | Lower request rate, add gateways or serial ports |
| Intermittent slowness on TCP | Multiple clients contending | Reduce polling; consolidate clients through a data concentrator |
| Frequent reconnects | Idle timeout, connection limits | Keep alive with periodic reads; reuse connections |
| Late replies collide with next request (serial) | Timeout too short | Lengthen the timeout |

**Serial Transaction Time**

$$T_{transaction} \approx \frac{(N_{req} + N_{resp}) \cdot 11}{\text{baud}} + 2\,t_{3.5} + t_{server}$$

**Example**

Reading 10 holding registers at 19200 baud (request 8 bytes, response 25 bytes):

$$T \approx \frac{33 \times 11}{19200} + 2(2.0\ \text{ms}) \approx 22.9\ \text{ms} + t_{server}$$

Thirty such devices polled sequentially need about 0.69 s per scan plus server time. If measured scan time far exceeds the computed value, look for retries, timeouts, or slow servers.

**Useful Client-Side Metrics**

| Metric | Meaning |
| --- | --- |
| Success rate per device | Overall health |
| Timeout count per device | Physical or addressing issue |
| CRC/LRC error count | Noise or framing |
| Exception count per code | Configuration or logic issue |
| Response time distribution (min/mean/95th/max) | Device and link performance |
| Consecutive failures | Trigger for back-off or alarm |
| Reconnect count (TCP) | Network or server stability |

**Health Tracking Example (Python)**

```python
from collections import defaultdict

class Health:
    def __init__(self):
        self.ok = defaultdict(int)
        self.timeout = defaultdict(int)
        self.crc = defaultdict(int)
        self.exc = defaultdict(lambda: defaultdict(int))
        self.consec_fail = defaultdict(int)

    def record(self, dev, outcome, code=None):
        if outcome == "ok":
            self.ok[dev] += 1
            self.consec_fail[dev] = 0
        else:
            self.consec_fail[dev] += 1
            if outcome == "timeout":
                self.timeout[dev] += 1
            elif outcome == "crc":
                self.crc[dev] += 1
            elif outcome == "exception":
                self.exc[dev][code] += 1

    def success_rate(self, dev):
        total = self.ok[dev] + self.timeout[dev] + self.crc[dev] + \
                sum(self.exc[dev].values())
        return self.ok[dev] / total if total else None
```

### Reading a Capture: Worked Examples

#### Example 1: Timeout with a Correct Request

```plaintext
Client → 01 03 00 00 00 0A C5 CD
Server → (silence)
```

Analysis: the request bytes and CRC are correct. Possible causes are wrong baud/parity on the server, wrong address, A/B reversed, or the server in listen-only mode. Action: confirm settings on both ends, swap A/B, send FC 08 sub-function `0x0001` to exit listen-only mode, and try the loopback test.

#### Example 2: Exception 02

```plaintext
Client → 01 03 00 64 00 0A  (CRC)      (holding registers 100–109)
Server → 01 83 02           (CRC)
```

Analysis: the link, address, and framing are fine; addresses 100–109 are not all valid. Action: verify the address base, check the register map for the table's upper bound, and bisect the range.

#### Example 3: CRC Bytes Swapped by the Client

```plaintext
Client → 01 03 00 00 00 0A CD C5     (CRC high byte first, wrong)
Server → (silence)
```

Analysis: the correct CRC is C5 CD (low byte first); the server silently discards the frame. Action: fix the byte order in the client.

#### Example 4: Modbus TCP Wrong Length

```plaintext
Client → 00 01 00 00 00 05 01 03 00 00 00 0A
Server → (connection closed)
```

Analysis: the Length field is 5 but the Unit ID + 5-byte PDU total 6 bytes. The server cannot locate the frame boundary and drops the connection. Action: set Length to 6.

#### Example 5: Late Reply Mismatch

```plaintext
t=0.0 s  Client → TID=10 Read A
t=1.0 s  Client timeout, sends TID=11 Read B
t=1.1 s  Server → TID=10 response for Read A
t=1.2 s  Server → TID=11 response for Read B
```

Analysis: the client must discard TID=10 rather than treat it as the answer to Read B. Action: enforce Transaction ID matching and lengthen the timeout.

### Scripted Health Check for a TCP Device

```python
import socket, struct, time

def probe(host, port=502, unit=1, addr=0, qty=1, timeout=1.0):
    result = {"tcp_connect": False, "response": False, "exception": None,
              "latency_ms": None}
    try:
        s = socket.create_connection((host, port), timeout=timeout)
    except OSError as e:
        result["error"] = f"connect: {e}"
        return result
    result["tcp_connect"] = True
    pdu = struct.pack(">BHH", 0x03, addr, qty)
    adu = struct.pack(">HHHB", 1, 0, len(pdu) + 1, unit) + pdu
    t0 = time.monotonic()
    try:
        s.sendall(adu)
        s.settimeout(timeout)
        data = s.recv(260)
        result["latency_ms"] = (time.monotonic() - t0) * 1000
        if len(data) >= 9:
            result["response"] = True
            if data[7] & 0x80:
                result["exception"] = data[8]
    except socket.timeout:
        result["error"] = "timeout after connect"
    finally:
        s.close()
    return result

print(probe("192.168.1.20", unit=1, addr=0, qty=1))
```

**Output (illustrative)**

```plaintext
{'tcp_connect': True, 'response': True, 'exception': None, 'latency_ms': 6.4}
```

The listing uses a single `recv()` for brevity; a production tool should perform length-based reads.

### Symptom-to-Cause Reference

| Symptom | Layer | Most Likely Causes | First Action |
| --- | --- | --- | --- |
| No response on new serial install | Physical / config | A/B swapped, wrong baud/parity, wrong address, no bias | Verify settings; swap A/B; loopback test |
| Intermittent CRC errors | Physical | Noise, missing termination, floating bus, bad shield | Check terminators, bias, scope the bus |
| Errors only at high baud | Physical / timing | Long cable, USB adapter latency | Lower baud; use a native UART |
| Two devices answer at once | Config | Duplicate addresses | Assign unique addresses |
| Garbled replies after broadcast | Timing | No turnaround delay | Add 100–200 ms |
| Exception 01 | Application | Unsupported function | Check supported list |
| Exception 02 | Addressing | Base, table, range | Calibrate base; bisect |
| Exception 03 | Application | Quantity/value invalid | Reduce quantity; correct encoding |
| Exception 04 | Device | Protected register, device state | Check mode/lock |
| Exception 06 | Device | Busy | Back off and retry |
| Exception 0A / 0B | Gateway | Routing, serial side failure | Check gateway and serial side |
| TCP refused | Network / device | Service disabled, connection limit | Check port and connections |
| TCP connect, no reply | Application | Wrong Unit ID, firewall drop | Try 0xFF/0x00/0x01; capture |
| Connection reset | Protocol | Malformed MBAP, RTU-over-TCP mismatch | Validate header; confirm framing variant |
| Wrong values, shifted | Interpretation | Address base | Calibrate against a known register |
| Wrong 32-bit values | Interpretation | Word order | Test four orders |
| Value reverts after write | Device logic | Control mode, other master | Check ownership |
| Stale data | Gateway / device | Cached data, not updating | Check gateway polling and device scan |
| Write executed twice | Retry | Non-idempotent command retried | Use idempotent writes; read back |

### Preventive Practices and Commissioning Checks

**Before Go-Live**

1. Document every device: address or IP, Unit ID, serial settings, register map, address base, word order, supported functions, connection limits.
2. Verify the physical layer: termination measurement, bias, polarity, shield continuity, cable length.
3. Read a known register from every device before enabling writes.
4. Run a loopback test (FC 08 sub-function `0x0000`) on serial devices that support it.
5. Measure baseline response times and error counters over an extended period (for example 24 hours).
6. Test failure modes: unplug a device, power-cycle a gateway, disconnect a cable, expire a TCP connection.
7. Confirm timeouts and retry counts against the measured worst-case response.

**In Operation**

1. Log per-device success rate, timeouts, exceptions, and response times.
2. Alarm on rising CRC errors, consecutive failures, or response-time drift.
3. Back off polling of offline devices, with periodic probes.
4. Keep spare devices and known-good cables, a portable analyzer, and a documented test client.
5. Track configuration changes (firmware, baud rate, addresses, register maps).
6. Review network security events: unexpected clients, unusual function codes, or write bursts.

### Security-Related Diagnostics

- Unexpected exception bursts (01, 02) from an unfamiliar source often indicate scanning or reconnaissance.
- Unrecognized Unit IDs or function code sweeps, especially FC 43/14 and FC 17, suggest fingerprinting.
- Frequent connection attempts or connection-limit exhaustion can indicate a denial-of-service condition or a misbehaving client.
- Unauthorized writes are indistinguishable from legitimate ones at the protocol level; correlate them with source addresses and change logs.
- Encrypted Modbus/TCP Security traffic on port 802 cannot be decoded without TLS keys; diagnose with endpoint logs, `openssl s_client`, or a test client with key logging.

### Best Practices

1. Diagnose bottom-up: physical, then transport, then protocol, then data interpretation.
2. Treat exceptions as proof of a working link and timeouts as ambiguous.
3. Capture actual traffic before guessing; compare bytes against the specification.
4. Use a known-value register to calibrate address base and word order.
5. Change one variable at a time, and record results.
6. Keep response timeouts based on computed transaction times plus measured server processing.
7. Avoid retrying permanent exceptions; retry writes only when idempotent.
8. Measure and record baseline counters and response times at commissioning.
9. Standardize on documented register maps that state base, scale, type, and word order.
10. Limit polling load and separate fast from slow data.
11. Verify vendor-specific behavior (Unit ID handling, gap handling, connection limits) in device documentation, since it varies by manufacturer and firmware.

**Conclusion**

Modbus diagnostics rewards a disciplined, layered approach. Because the protocol offers little self-reporting, the practitioner combines wire-level captures, exception codes, serial diagnostic counters, and measured timing with knowledge of the physical layer and the device's register map. Silence, CRC errors, exceptions, and wrong-but-valid data each point to a different layer, and most field problems trace to a small set of causes: A/B polarity, termination and biasing, serial parameter mismatches, duplicate addresses, Unit ID handling, address base and table selection, word order, and timeouts that are too short. Sound commissioning records, per-device health metrics, and conservative retry policies prevent many failures and shorten diagnosis of the rest. Behavior for diagnostic function support, exception usage, gap handling, and connection limits differs among vendors, so device documentation and measurements on the actual installation should always take precedence.

**Related Topics**

- Modbus RTU Frame Structure and Timing
- Modbus ASCII Frame Structure
- Modbus TCP Frame Structure and MBAP Header
- Modbus Function Codes
- Modbus Exception Responses
- Modbus Addressing and Register Mapping Conventions
- Modbus Master and Slave (Client and Server) Behavior
- Modbus Security (Modbus/TCP Security)
- RS-485 Physical Layer, Termination, and Biasing
- Wireshark Analysis of Industrial Protocols
- Polling Strategies and Scan-Time Optimization
- Modbus Gateways and Serial-to-Ethernet Conversion