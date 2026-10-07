## CAN Analysis Tools and Troubleshooting


### Overview

Controller Area Network (CAN) is a multi-master, message-oriented serial bus standardized in ISO 11898. Frames are identified by an arbitration ID rather than a node address, and bus access is resolved through non-destructive bitwise arbitration on a differential pair (CAN_H and CAN_L). Because the medium is shared, a single faulty node, cable, termination, or bit-timing mismatch can degrade the entire network. Effective troubleshooting therefore combines three layers of analysis:

1. **Physical layer analysis**: voltage levels, termination, signal integrity, topology.
2. **Data link layer analysis**: frame formats, error frames, error counters, bus load, bit timing.
3. **Application/higher-layer analysis**: CANopen, J1939, DeviceNet, or proprietary payload decoding and timing behavior.

This reference covers the tool classes used at each layer, systematic fault-finding methods, common failure signatures, and practical command-line and scripting examples.

### CAN Fundamentals Required for Diagnostics

#### Frame Types

| Frame | Purpose |
| --- | --- |
| Data frame | Carries 0–8 data bytes (classical CAN) or up to 64 bytes (CAN FD) |
| Remote frame (RTR) | Requests a data frame with the same ID (not supported in CAN FD) |
| Error frame | Signaled by any node that detects an error; consists of an error flag (6 bits) and error delimiter (8 recessive bits) |
| Overload frame | Requests additional delay between frames |

#### Classical CAN Data Frame Fields

```plaintext
SOF | Arbitration (ID + RTR) | Control (IDE, r0, DLC) | Data (0-8 B) | CRC (15b + delim) | ACK (slot + delim) | EOF (7b) | IFS (3b)
```

#### Error Detection Mechanisms

CAN defines five error types, each of which appears in analyzer traces:

- **Bit error**: transmitted bit differs from monitored bus level (outside arbitration and ACK slot).
- **Stuff error**: six consecutive bits of the same polarity in the stuffed region.
- **CRC error**: computed CRC differs from the received CRC sequence.
- **Form error**: a fixed-form field (CRC delimiter, ACK delimiter, EOF) contains an illegal bit.
- **ACK error**: transmitter sees a recessive bit in the ACK slot (no receiver acknowledged).

#### Fault Confinement

Each node maintains a Transmit Error Counter (TEC) and Receive Error Counter (REC). Node states:

| State | Condition | Behavior |
| --- | --- | --- |
| Error Active | TEC < 128 and REC < 128 | Sends active (dominant) error flags |
| Error Passive | TEC ≥ 128 or REC ≥ 128 | Sends passive (recessive) error flags; waits an extra suspend-transmission time |
| Bus-Off | TEC > 255 | Node stops participating; recovery requires 128 occurrences of 11 consecutive recessive bits (or a software restart, depending on the controller) |

Typical counter updates: a transmitter detecting an error increments TEC by 8; a receiver detecting an error increments REC by 1; each successful transmission decrements TEC by 1. Exact rules have exceptions defined in the specification.

#### Bit Timing

A bit is divided into time quanta (tq):

$$t_{bit} = t_{SyncSeg} + t_{PropSeg} + t_{PhaseSeg1} + t_{PhaseSeg2}$$

The sample point is expressed as:

$$SP = \frac{t_{SyncSeg} + t_{PropSeg} + t_{PhaseSeg1}}{t_{bit}} \times 100\%$$

Common recommended sample points: about 87.5% for CANopen and about 80–87.5% for automotive networks (CiA 301 / CiA 601 guidance; verify against the applicable specification).

The nominal bit rate follows:

$$f_{bit} = \frac{f_{clk}}{BRP \times (1 + TSEG1 + TSEG2)}$$

where $BRP$ is the baud rate prescaler and $TSEG1$, $TSEG2$ are the segment lengths in time quanta.

### Categories of CAN Analysis Tools

```mermaid
flowchart TD
    A[CAN Network Problem] --> B{Layer?}
    B --> C[Physical Layer]
    B --> D[Data Link Layer]
    B --> E[Application Layer]
    C --> C1[Multimeter]
    C --> C2[Oscilloscope]
    C --> C3[TDR / Cable Tester]
    C --> C4[Physical Layer Analyzer]
    D --> D1[CAN Interface + Sniffer]
    D --> D2[Bus Load Monitor]
    D --> D3[Error Frame Logger]
    D --> D4[Protocol Analyzer with Trigger]
    E --> E1[CANopen Analyzer]
    E --> E2[J1939 Decoder]
    E --> E3[DBC / EDS Signal Decoding]
```

#### 1. Multimeter

A digital multimeter is the first-line tool for static checks with the bus powered down and then powered up.

**Power-off resistance test** (between CAN_H and CAN_L):

| Measured Resistance | Interpretation |
| --- | --- |
| ~60 Ω | Two 120 Ω terminators in parallel; correct |
| ~120 Ω | Only one terminator present (or one open) |
| ~40 Ω | Three terminators (extra termination) |
| Open circuit (very high) | No termination or broken wiring |
| Near 0 Ω | Short between CAN_H and CAN_L |

**Power-on voltage test** (referenced to CAN_GND, idle recessive bus, ISO 11898-2 high-speed CAN):

| Line | Typical Idle Voltage |
| --- | --- |
| CAN_H | ~2.5 V |
| CAN_L | ~2.5 V |
| Differential | ~0 V |

During active traffic, a meter shows averaged values: CAN_H typically rises slightly above 2.5 V and CAN_L falls slightly below 2.5 V. A CAN_H or CAN_L stuck near 0 V, near supply, or a differential that does not fluctuate indicates a wiring or transceiver fault.

**Limitations**: a multimeter cannot resolve individual bits, reflections, or ringing.

#### 2. Oscilloscope

An oscilloscope (preferably with at least 2 channels, or 4 for differential probing with a math channel) is the primary physical layer tool.

**Recommended setup**:

- Probe CAN_H and CAN_L separately with the ground reference tied to CAN_GND (use a differential probe if the node is not ground-referenced to the scope).
- Bandwidth: at least 10× the bit rate for waveform fidelity (for 1 Mbit/s, at least 10 MHz; higher is better for edge analysis). [Inference: a rule of thumb rather than a standardized requirement]
- Trigger on falling edge of CAN_H, or use the scope's built-in CAN serial decode trigger (trigger on frame start, ID, error frame, ACK error).
- Use the math function $V_{diff} = V_{CAN\_H} - V_{CAN\_L}$.

**Nominal ISO 11898-2 levels**:

| State | CAN_H | CAN_L | Vdiff |
| --- | --- | --- | --- |
| Recessive (logic 1) | ~2.5 V | ~2.5 V | ~0 V (below 0.5 V threshold) |
| Dominant (logic 0) | ~3.5 V | ~1.5 V | ~2 V (at least 0.9 V threshold at receiver) |

**What to inspect**:

- Amplitude and symmetry of CAN_H/CAN_L about 2.5 V.
- Rise and fall times; ringing and overshoot.
- Reflections at the end of stubs (indicates termination or topology issues).
- Dominant voltage sag during arbitration (indicates weak transceiver, excessive load, or too many terminators).
- Noise coupled onto the bus (motor drives, switching supplies).
- Sample point location relative to the bit edges (using the decode overlay).
- Eye diagram (persistence/infinite persistence) to reveal jitter and marginal bits across many frames.

**Key Points**

- Always measure at multiple locations along the bus, particularly at the far ends and at suspect nodes.
- Compare waveforms recorded when different nodes transmit; a node with a weak driver or a different ground offset shows a distinct dominant level.
- A dominant level that differs by transmitter is a strong signature of ground offset, a damaged transceiver, or a wiring resistance problem.

#### 3. Time Domain Reflectometer (TDR) and Cable Testers

A TDR sends a fast edge along the cable and measures reflections to locate opens, shorts, impedance discontinuities, and stub locations.

| TDR Trace | Meaning |
| --- | --- |
| Upward reflection | Impedance increase (open, connector, break) |
| Downward reflection | Impedance decrease (short, stub, extra load) |
| Reflection distance | $d = \frac{v_p \cdot c \cdot t}{2}$, where $v_p$ is the velocity factor |

Typical CAN cable characteristic impedance is 120 Ω.

#### 4. CAN Interfaces (Hardware Adapters)

A CAN interface connects a PC or embedded computer to the bus for monitoring, logging, transmission, and diagnostics. Representative categories (product families vary; check vendor documentation):

| Category | Examples | Notes |
| --- | --- | --- |
| USB-to-CAN, low cost | CANable (SLCAN / gs_usb firmware), PEAK PCAN-USB, Kvaser Leaf, Vector VN1600 series | Suitable for logging and bench testing |
| Industrial multi-channel | Vector VN series, Kvaser Hybrid/Memorator, PEAK PCAN-USB Pro FD | Hardware timestamping, CAN FD, LIN |
| Embedded (SocketCAN) | Native controllers on SoCs (e.g., MCP2515 over SPI, on-chip FDCAN/FlexCAN) | Used on Linux gateways and Raspberry Pi-class devices |
| Standalone loggers | Kvaser Memorator, Vector GL series, CSS Electronics CANedge | Stand-alone data logging to SD card |

**Selection criteria**: hardware timestamp accuracy, CAN FD support, listen-only mode, error frame reporting, driver and software ecosystem, galvanic isolation, and number of channels.

**Listen-only (silent) mode** is critical for troubleshooting: the controller receives frames but does not transmit ACK bits or error frames, so the analyzer does not influence the bus. Note that in listen-only mode the analyzer does not ACK, so it cannot substitute for a missing receiver (if only one node is on the bus, the transmitter still sees ACK errors).

#### 5. Protocol Analyzers and Software Tools

| Tool | Type | Typical Capabilities |
| --- | --- | --- |
| Vector CANalyzer / CANoe | Commercial | Trace, graphics, statistics, scripting (CAPL), simulation, DBC/ARXML/EDS decoding |
| PEAK PCAN-View / PCAN-Explorer | Commercial (PCAN-View free with hardware) | Trace, transmit list, error frame display |
| Kvaser CanKing | Free with hardware | Trace, transmit, bus statistics |
| Wireshark | Open source | Decodes captured SocketCAN traffic (via `can` link type), useful for offline analysis |
| SavvyCAN | Open source | Capture, DBC loading, graphing, reverse engineering |
| can-utils (Linux) | Open source | `candump`, `cansend`, `cangen`, `canbusload`, `cansniffer`, `canplayer`, `isotpdump`, etc. |
| python-can | Open source library | Scripted capture, logging, and transmission across many interfaces |
| cantools | Open source library | DBC/KCD/SYM parsing, signal encode/decode |
| CANopen-specific: CANopen Magic, PEAK tools, `canopennode`/`canopen` Python library | Mixed | NMT, SDO, PDO, heartbeat, EMCY analysis |
| J1939-specific: J1939 tools in CANalyzer, `python-can-j1939`, `can-j1939` kernel stack | Mixed | PGN/SPN decoding, address claim, transport protocol analysis |

#### 6. Dedicated Physical Layer / Protocol Analyzers

Instruments such as bench-top CAN bus physical layer analyzers and scope-integrated decoders can display eye diagrams, bit-level timing measurements, sample point positioning, and per-node signal quality metrics. Some analyzers measure the sample point and the physical layer parameters of each node by analyzing arbitration and ACK behavior. Capabilities vary by product.

### Linux SocketCAN Toolchain

SocketCAN exposes CAN controllers as network interfaces in Linux. The following commands are standard (`can-utils` package required).

#### Interface Configuration

```bash
# Classical CAN at 500 kbit/s with 87.5% sample point
sudo ip link set can0 type can bitrate 500000 sample-point 0.875

# Listen-only mode with error reporting enabled
sudo ip link set can0 type can bitrate 500000 listen-only on berr-reporting on

# CAN FD: 500 kbit/s nominal, 2 Mbit/s data phase
sudo ip link set can0 type can bitrate 500000 dbitrate 2000000 fd on

# Automatic bus-off recovery after 100 ms
sudo ip link set can0 type can bitrate 500000 restart-ms 100

sudo ip link set up can0

# Show details, including bit timing and controller state
ip -details -statistics link show can0
```

Example of relevant fields in `ip -details -statistics link show can0` output (format may vary by kernel version):

```plaintext
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 16 qdisc pfifo_fast state UP
    can state ERROR-ACTIVE restart-ms 0
    bitrate 500000 sample-point 0.875
    tq 125 prop-seg 6 phase-seg1 7 phase-seg2 2 sjw 1
    clock 8000000
    re-started bus-errors arbit-lost error-warn error-pass bus-off
    0          0          0          0          0          0
```

The state field reports `ERROR-ACTIVE`, `ERROR-WARNING`, `ERROR-PASSIVE`, or `BUS-OFF`. Incrementing `bus-errors`, `error-pass`, and `bus-off` counters point directly to physical or bit-timing issues.

#### Capturing Traffic

```bash
# Basic capture with absolute timestamps
candump -ta can0

# Capture with error frames included
candump -e can0,0:0,#FFFFFFFF

# Log to file in the compact candump log format
candump -l can0

# Display with ASCII column and delta timestamps
candump -td -a can0

# Filter by ID (0x123 exact match) and mask
candump can0,123:7FF

# Filter to exclude an ID (negative filter uses ~)
candump can0,700~7FF
```

#### Interpreting candump Output

```plaintext
(1700000000.123456)  can0  123   [8]  11 22 33 44 55 66 77 88
(1700000000.124001)  can0  20000088   [8]  00 00 00 00 00 00 00 00   # error frame (CAN_ERR_FLAG set)
```

Error frames appear with the `CAN_ERR_FLAG` (bit 29 in the raw `can_id`). Use `candump -e` and the `can_err.h` definitions (or `candump -x` for extra info) to decode class bits such as `CAN_ERR_TX_TIMEOUT`, `CAN_ERR_LOSTARB`, `CAN_ERR_CRTL`, `CAN_ERR_PROT`, `CAN_ERR_TRX`, `CAN_ERR_ACK`, `CAN_ERR_BUSOFF`, `CAN_ERR_BUSERROR`, and `CAN_ERR_RESTARTED`.

#### Transmitting Test Frames

```bash
# Standard frame, ID 0x123, 4 bytes
cansend can0 123#DEADBEEF

# Extended frame (29-bit ID)
cansend can0 1F334455#11223344

# Remote frame
cansend can0 123#R

# CAN FD frame with BRS flag (flags nibble '1' = BRS)
cansend can0 123##1AABBCCDDEEFF

# Generate random traffic at a fixed gap of 10 ms
cangen can0 -g 10 -I 100 -L 8 -D r
```

#### Bus Load Measurement

```bash
# Requires the configured bitrate as an argument
canbusload can0@500000
```

Sample output (format may vary):

```plaintext
canbusload 2024-01-01 12:00:00 (worst case bitstuffing)
 can0@500000   2850   285000   131000   57%
```

Columns are frames, bits, bits including worst-case stuffing, and percentage load. As a rule of thumb, many system designers keep sustained load below 50–70% to preserve headroom for retransmissions and low-priority messages [Inference: design guideline, not part of the ISO 11898 standard].

Bus load can be estimated by hand:

$$Load = \frac{\sum_i n_{bits,i} \cdot f_i}{f_{bit}} \times 100\%$$

where $n_{bits,i}$ is the on-wire frame length of message $i$ (including stuffing, interframe space, and overhead), and $f_i$ is its transmission rate.

Approximate classical CAN frame lengths (excluding stuff bits):

$$n_{bits} = 44 + 8 \cdot DLC + 3 \quad \text{(standard ID, including IFS)}$$



$$n_{bits} = 64 + 8 \cdot DLC + 3 \quad \text{(extended ID, including IFS)}$$

Worst-case stuffing adds up to $\lfloor (34 + 8 \cdot DLC - 1)/4 \rfloor$ bits for standard frames.

#### Interactive Sniffing

```bash
# Highlights changing bytes; useful for reverse engineering
cansniffer -c can0

# Replay a previously captured log at original timing
canplayer -I candump-2024-01-01_120000.log

# Compare two logs (e.g., before/after) using standard text tools
candump -L can0 > run_a.log
diff <(cut -d' ' -f3 run_a.log | sort -u) <(cut -d' ' -f3 run_b.log | sort -u)
```

#### ISO-TP and Higher Layer Tools

```bash
# ISO-TP (ISO 15765-2) monitor and test
isotpsniffer -s 7E0 -d 7E8 can0
isotpsend -s 7E0 -d 7E8 can0
isotprecv -s 7E8 -d 7E0 can0
```

### Scripting with python-can and cantools

#### Passive Monitor with Statistics

```python
import time
from collections import Counter, defaultdict
import can

bus = can.Bus(interface="socketcan", channel="can0", receive_own_messages=False)

id_count = Counter()
last_seen = {}
periods = defaultdict(list)
error_frames = 0
start = time.time()

try:
    while time.time() - start < 30:
        msg = bus.recv(timeout=1.0)
        if msg is None:
            continue
        if msg.is_error_frame:
            error_frames += 1
            continue
        id_count[msg.arbitration_id] += 1
        if msg.arbitration_id in last_seen:
            periods[msg.arbitration_id].append(msg.timestamp - last_seen[msg.arbitration_id])
        last_seen[msg.arbitration_id] = msg.timestamp
finally:
    bus.shutdown()

print(f"Error frames: {error_frames}")
for arb_id, count in id_count.most_common():
    p = periods[arb_id]
    avg = sum(p) / len(p) * 1000 if p else 0
    jitter = (max(p) - min(p)) * 1000 if p else 0
    print(f"0x{arb_id:X}: {count} frames, avg period {avg:.2f} ms, jitter {jitter:.2f} ms")
```

#### Decoding with a DBC File

```python
import can
import cantools

db = cantools.database.load_file("vehicle.dbc")
bus = can.Bus(interface="socketcan", channel="can0")

for msg in bus:
    try:
        decoded = db.decode_message(msg.arbitration_id, msg.data)
        print(f"{msg.timestamp:.6f} {db.get_message_by_frame_id(msg.arbitration_id).name}: {decoded}")
    except (KeyError, ValueError):
        pass  # unknown ID or malformed payload
```

#### Detecting Missing Cyclic Messages (Timeout Monitor)

```python
import time
import can

EXPECTED = {0x100: 0.010, 0x200: 0.100}   # ID -> period in seconds
TOLERANCE = 2.5                            # timeout factor
last = {i: time.time() for i in EXPECTED}

bus = can.Bus(interface="socketcan", channel="can0")
while True:
    msg = bus.recv(timeout=0.005)
    now = time.time()
    if msg and msg.arbitration_id in EXPECTED:
        last[msg.arbitration_id] = now
    for arb_id, period in EXPECTED.items():
        if now - last[arb_id] > period * TOLERANCE:
            print(f"TIMEOUT: 0x{arb_id:X} silent for {(now - last[arb_id])*1000:.1f} ms")
            last[arb_id] = now  # avoid flooding
```

### Systematic Troubleshooting Methodology

```mermaid
flowchart TD
    S[Symptom observed] --> P{Bus powered and
nodes powered?}
    P -- No --> P1[Fix power / grounding / fuses]
    P -- Yes --> R[Measure termination
power-off: expect ~60 ohm]
    R -- Wrong --> R1[Fix terminators / open or short]
    R -- OK --> V[Measure idle voltages
CAN_H/CAN_L ~2.5 V]
    V -- Wrong --> V1[Isolate nodes one by one
check transceivers and wiring]
    V -- OK --> O[Scope: check dominant levels,
edges, reflections, noise]
    O -- Signal bad --> O1[Topology, stubs, cable,
shield, EMC, ground offset]
    O -- Signal good --> B[Check bit timing:
bitrate, sample point, SJW on all nodes]
    B -- Mismatch --> B1[Reconfigure nodes]
    B -- OK --> E[Log error frames and
error counters]
    E --> L[Check bus load and
message timing]
    L --> A[Application-level decoding:
DBC / EDS / J1939 / CANopen]
```

#### Step 1: Define the Symptom Precisely

Record the symptom category before touching hardware:

| Symptom | Likely Direction |
| --- | --- |
| No traffic at all | Power, termination, bit rate, wiring, transceiver enable/standby pin |
| Intermittent errors | Connectors, EMC, marginal bit timing, temperature |
| One node missing | Node power, node bit rate, node in bus-off, wiring stub |
| Bus-off events | Bit timing mismatch, short, transceiver fault, excessive noise |
| Missing/late messages | Bus overload, arbitration starvation, node software/scheduling |
| Data incorrect but frames valid | Signal scaling, endianness, DBC mismatch, software bug |
| Fails only when a specific node is connected | That node's transceiver, ground offset, termination, or firmware |

#### Step 2: Check Physical Layer (Power Off)

1. Inspect connectors for corrosion, bent pins, and loose wires.
2. Measure CAN_H to CAN_L resistance (expect ~60 Ω on a correctly terminated linear bus).
3. Measure CAN_H and CAN_L to ground and to shield (expect very high resistance; low values indicate insulation damage).
4. Verify continuity of each conductor end to end.
5. Verify that only the two physical ends of the trunk are terminated and that stub lengths are within limits.

#### Step 3: Check Physical Layer (Power On)

1. Measure supply voltages at each node.
2. Measure idle bus voltages (~2.5 V each).
3. Use an oscilloscope to examine dominant levels and edge quality.
4. Compare ground potential between nodes; large offsets (beyond the transceiver common-mode range, typically about -2 V to +7 V for standard high-speed transceivers, per ISO 11898-2 and datasheet-dependent) cause communication errors.

#### Step 4: Verify Bit Timing

All nodes must share the same nominal bit rate, and their sample points should be compatible. A frequent mistake is matching bit rate while using inconsistent segment configurations, which can shift sample points enough to produce sporadic errors.

Oscillator tolerance constraints (from CAN bit timing rules) require that the combined tolerance of communicating nodes satisfy:

$$\Delta f < \frac{SJW}{20 \times t_{bit}/t_q}$$

and

$$\Delta f < \frac{\min(PhaseSeg1, PhaseSeg2)}{2 \times (13 \times t_{bit}/t_q - PhaseSeg2)}$$

(The classical CAN oscillator tolerance analysis; verify against the controller's application notes.) In practice, ceramic resonators can be marginal at high bit rates and over temperature, whereas crystals are recommended.

**Auto-baud detection** approach (try candidate rates in listen-only mode and look for valid frames without error frames):

```bash
for br in 1000000 800000 500000 250000 125000 100000 50000 20000 10000; do
  sudo ip link set can0 down
  sudo ip link set can0 type can bitrate $br listen-only on
  sudo ip link set can0 up
  echo "Testing $br"
  timeout 3 candump can0 | head -n 5
done
```

Frames received cleanly at exactly one bit rate identify the network speed; garbage, error frames, or silence at other rates is expected.

#### Step 5: Analyze Error Frames and Counters

- Count error frames per second and correlate with events (motor start, relay switching, specific node transmissions).
- Identify which node transmits the error flag by looking at the arbitration state preceding the error frame (with a hardware analyzer that reports the transmitter) or by isolating nodes.
- Distinguish error types from controller error reporting fields (SocketCAN `data[2]` and `data[3]` for protocol violations and location).

| Repeated Error | Common Root Causes |
| --- | --- |
| ACK error | Only one node on bus, other nodes at different bit rate, listen-only nodes only, broken bus segment, missing terminator on a short bus |
| Bit error in dominant/recessive | Wiring short, transceiver damage, extra load |
| Stuff error | Bit rate mismatch, noise, sample point issues |
| CRC error | EMI, signal integrity issues, marginal timing, reflections |
| Form error | Noise, timing, or a node with defective controller |

#### Step 6: Analyze Bus Load and Timing

- Measure sustained and peak load with `canbusload`, CANalyzer statistics, or scripted calculations.
- Look for message ID starvation: low-priority (high ID) frames disappearing under heavy load.
- Verify cyclic message periods and jitter against specification.
- Check for babbling idiots (a node transmitting continuously or at a high rate at a low ID that dominates arbitration).

#### Step 7: Isolate by Elimination

1. Disconnect nodes one at a time (or use a split-half approach) while monitoring error counters.
2. Reconnect a known-good minimal set (e.g., analyzer plus two nodes with terminators) and add nodes back incrementally.
3. Swap suspect nodes, transceivers, or cables with known-good units.

#### Step 8: Decode the Application Layer

Once the link layer is stable, verify payload semantics using the relevant description file:

| Protocol | Description File | Common Checks |
| --- | --- | --- |
| Generic / automotive | DBC, ARXML, KCD | Signal start bit, length, endianness (Intel vs Motorola), scaling, offset, multiplexing |
| CANopen | EDS / DCF | NMT state, heartbeat, PDO mapping, SDO abort codes, EMCY codes |
| J1939 | J1939 DA / DBC | PGN, source address, address claim conflicts, transport protocol sessions |
| DeviceNet | EDS | MAC ID conflicts, explicit vs I/O messaging |

### Common Faults and Their Signatures

#### Termination Faults

| Fault | Measured/Observed Signature |
| --- | --- |
| Missing terminator | ~120 Ω (or higher) at power off; ringing/reflections on scope; errors at high bit rates |
| Extra terminator (stub node terminated) | ~40 Ω or lower; reduced dominant amplitude; possible transceiver overload |
| Terminator inside a node with removable resistor | Confirm by checking node documentation; node position matters |

#### Wiring Faults

| Fault | Signature |
| --- | --- |
| CAN_H/CAN_L swapped at one node | That node cannot communicate; other nodes may report errors when it transmits; scope shows inverted differential polarity |
| CAN_H shorted to CAN_L | ~0 Ω between lines; no valid traffic |
| CAN_H or CAN_L shorted to ground or supply | Line stuck; asymmetric idle voltage; some transceivers support single-wire operation (fault-tolerant low-speed CAN per ISO 11898-3) |
| Open conductor | Partial network works; nodes on the far side isolated; resistance measurements differ by side |
| Excessive stub length | Reflections and reduced maximum bit rate; errors at 1 Mbit/s but not at lower rates |
| Star topology without proper design | Multiple reflection points; erratic errors |
| Poor shield grounding | Susceptibility to EMI; ground loops if the shield is grounded at multiple points with high potential difference (practice varies by standard) |

#### Bit Rate and Timing Faults

| Fault | Signature |
| --- | --- |
| One node at wrong bit rate | Error frames whenever it transmits; it may become error-passive/bus-off and appear intermittently |
| Sample point mismatch | Sporadic CRC or stuff errors, increasing with cable length and temperature |
| Oscillator drift | Errors correlated with temperature or long frames |

#### Electrical Faults

| Fault | Signature |
| --- | --- |
| Ground offset | Dominant levels appear shifted; errors when specific nodes transmit |
| Weak transceiver | Reduced dominant amplitude; slow edges |
| Supply noise | Errors correlated with load switching; visible noise on CAN lines |
| Transceiver in standby/silent | Node appears dead; check STB/EN pins and mode control from the microcontroller |

#### Behavioral / Software Faults

| Fault | Signature |
| --- | --- |
| Babbling node | High bus load, dominant traffic from a single ID, other IDs missing |
| Duplicate CAN IDs from multiple nodes | Unexpected content variations for one ID; possible bit errors during data phase (same ID and different data means arbitration cannot separate the nodes) |
| Bus-off recovery storms | Periodic bursts of error frames as a node restarts repeatedly |
| Node ID/address conflict (CANopen node-ID, J1939 address) | Address claim failures, unexpected NMT resets, multiple heartbeats from same ID |
| Incorrect DLC | Mismatched payload lengths; receivers may discard frames |

### Oscilloscope Waveform Interpretation Examples

```plaintext
Healthy dominant bit (ideal ISO 11898-2):
CAN_H: 2.5 V -> ~3.5 V -> 2.5 V
CAN_L: 2.5 V -> ~1.5 V -> 2.5 V
Vdiff:  0 V  -> ~2.0 V ->  0 V   (clean edges, minimal ringing)

Missing termination:
CAN_H/CAN_L edges show ringing and overshoot, amplitude may exceed nominal;
Vdiff shows damped oscillation after each transition.

Excessive termination or heavy load:
Dominant amplitude reduced (e.g., Vdiff dominant of 1.2 V instead of 2 V);
edges appear clean but amplitude marginal against 0.9 V receiver threshold.

Ground offset between nodes:
Common-mode shift visible when node A transmits versus node B transmits;
CAN_H and CAN_L both shifted up/down relative to scope ground.

ACK slot observation:
During ACK slot, receiver(s) pull dominant; amplitude may be slightly different
from transmitted bits because multiple drivers act in parallel.
```

#### Illustration of a Correct Physical Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" font-family="sans-serif" font-size="12">
<title>CAN Linear Bus Topology (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">CAN Linear Bus Topology (svg_diagram)</text>
<line x1="60" y1="80" x2="580" y2="80" stroke="#c0392b" stroke-width="3" />
<line x1="60" y1="110" x2="580" y2="110" stroke="#2980b9" stroke-width="3" />
<text x="590" y="84" fill="#c0392b">CAN_H</text>
<text x="590" y="114" fill="#2980b9">CAN_L</text>
<rect x="20" y="75" width="30" height="40" fill="#f1c40f" stroke="#333" />
<text x="35" y="99" text-anchor="middle">120Ω</text>
<rect x="600" y="125" width="0" height="0" />
<rect x="580" y="75" width="0" height="0" />
<rect x="585" y="130" width="40" height="30" fill="#f1c40f" stroke="#333" />
<text x="605" y="149" text-anchor="middle">120Ω</text>
<line x1="580" y1="80" x2="605" y2="130" stroke="#c0392b" stroke-width="1.5" />
<line x1="580" y1="110" x2="590" y2="130" stroke="#2980b9" stroke-width="1.5" />
<line x1="150" y1="80" x2="150" y2="140" stroke="#555" />
<line x1="160" y1="110" x2="160" y2="140" stroke="#555" />
<rect x="120" y="140" width="70" height="35" fill="#ecf0f1" stroke="#333" />
<text x="155" y="162" text-anchor="middle">Node A</text>
<line x1="300" y1="80" x2="300" y2="140" stroke="#555" />
<line x1="310" y1="110" x2="310" y2="140" stroke="#555" />
<rect x="270" y="140" width="70" height="35" fill="#ecf0f1" stroke="#333" />
<text x="305" y="162" text-anchor="middle">Node B</text>
<line x1="450" y1="80" x2="450" y2="140" stroke="#555" />
<line x1="460" y1="110" x2="460" y2="140" stroke="#555" />
<rect x="420" y="140" width="70" height="35" fill="#ecf0f1" stroke="#333" />
<text x="455" y="162" text-anchor="middle">Node C</text>
<text x="320" y="205" text-anchor="middle">Short stubs; terminators only at the two trunk ends</text>
</svg>

### Topology and Cabling Guidelines Relevant to Diagnostics

| Parameter | Typical Guidance (verify against the governing standard/profile) |
| --- | --- |
| Characteristic impedance | 120 Ω twisted pair |
| Termination | 120 Ω at each end of the trunk only |
| Maximum trunk length (classical CAN) | About 40 m at 1 Mbit/s, about 100 m at 500 kbit/s, about 500 m at 125 kbit/s, up to about 1 km at low rates (approximate rules of thumb) |
| Maximum stub length | Short: commonly under about 0.3 m at 1 Mbit/s; longer allowed at lower rates (profile dependent) |
| CAN FD data phase | Signal integrity margins are tighter; stub and topology constraints are stricter, and a transceiver rated for CAN FD (e.g., SIC/ISO 11898-2:2016) is recommended [Inference: requirements depend on data-phase bit rate and network design] |
| Split termination | Two 60 Ω resistors with a capacitor (about 4.7 nF) to ground at each end improves common-mode noise behavior; verify measurements accordingly |

Propagation delay constraint for bit timing (arbitration requires the signal to propagate to the farthest node and back within the propagation segment):

$$t_{PropSeg} \ge 2 \cdot (t_{bus} + t_{transceiver} + t_{controller})$$

with cable delay of about 5 ns/m as a typical figure for twisted pair (varies by cable).

### CAN FD Specific Troubleshooting

CAN FD introduces two bit rates in a frame: the arbitration (nominal) phase and a faster data phase enabled by the BRS (Bit Rate Switch) bit.

**Common CAN FD issues**:

| Issue | Description |
| --- | --- |
| Mismatched data phase bit rate | Nodes agree on the nominal rate but not the data rate; errors appear only on frames with BRS set |
| Transceiver Delay Compensation (TDC) misconfiguration | At data bit rates above about 1 Mbit/s (controller-dependent), TDC is required to correctly sample the bit at the transmitter; a wrong secondary sample point (SSP) causes bit errors in the data phase |
| Sample point too different between phases | Set data-phase sample point appropriately (often 70–80%) |
| Non-FD-capable node on an FD network | Classical controllers signal errors on FD frames unless protocol exception handling is supported |
| DLC/length code confusion | DLC values 9–15 map to 12, 16, 20, 24, 32, 48, 64 bytes |
| Ringing tolerated in classical CAN but not FD | Higher data rates make reflections more damaging |

SocketCAN configuration with TDC (kernel and driver support required; verify with `ip -details link show can0`):

```bash
sudo ip link set can0 type can \
    bitrate 500000 sample-point 0.8 \
    dbitrate 4000000 dsample-point 0.7 \
    fd on tdco 12 tdcv 0
```

`tdco` sets the transmitter delay compensation offset; `tdcv` set to 0 lets the controller measure the delay automatically on supporting hardware.

### Higher-Layer Diagnostics

#### CANopen

Key traffic to inspect:

| Object | COB-ID (default) | Diagnostic Use |
| --- | --- | --- |
| NMT command | 0x000 | Node state changes (Start, Stop, Pre-operational, Reset) |
| SYNC | 0x080 | Verify cyclic timing/jitter |
| EMCY | 0x080 + Node-ID | Emergency error codes from nodes |
| TPDO/RPDO | 0x180/0x200/0x280/0x300/0x380/0x400/0x480/0x500 + Node-ID | Process data verification |
| SDO Tx/Rx | 0x580 / 0x600 + Node-ID | Object dictionary access and abort codes |
| Heartbeat / Node Guard | 0x700 + Node-ID | Node presence and state |

Example: read the device type (object 0x1000, subindex 0) from node 5 using SDO expedited upload via `cansend`:

```bash
# Request: command byte 0x40 (upload), index 0x1000 little-endian (00 10), subindex 00
cansend can0 605#4000100000000000
# Expected response on 585: 4x 00 10 00 <4 data bytes> (x encodes size/expedited flags)
candump can0,585:7FF
```

Common SDO abort codes seen in traces: `0x05030000` (toggle bit not alternated), `0x05040000` (SDO protocol timed out), `0x06020000` (object does not exist), `0x06010002` (attempt to write a read-only object), `0x06090011` (sub-index does not exist).

Heartbeat monitoring commands (Python `canopen` library):

```python
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=500000)
node = network.add_node(5, "device.eds")

print("NMT state:", node.nmt.state)
print("Device type:", node.sdo[0x1000].raw)
network.disconnect()
```

#### SAE J1939

J1939 uses 29-bit identifiers structured as:

```plaintext
Priority (3b) | Reserved (1b) | Data Page (1b) | PDU Format (8b) | PDU Specific (8b) | Source Address (8b)
```

Diagnostics checklist:

- Confirm bit rate (250 kbit/s typical; 500 kbit/s in newer implementations such as J1939-14).
- Verify address claim (PGN 0xEE00) with no conflicts.
- Monitor DM1 (active diagnostic trouble codes, PGN 65226) and DM2 (previously active DTCs, PGN 65227).
- Watch for transport protocol sessions (TP.CM PGN 60416, TP.DT PGN 60160) and check for aborted sessions (connection abort).
- Check that cyclic PGNs occur at their specified rates (for example, EEC1 PGN 61444 at 20 ms in many engine applications; verify with J1939-71).

Kernel-supported J1939 tools:

```bash
sudo ip link set can0 type can bitrate 250000
sudo ip link set up can0
sudo modprobe can-j1939
# Dump J1939 traffic
j1939acd -r 128,247 -a 0x0123456789ABCDEF 0xF9 can0 &   # address claiming daemon (from can-utils)
testj1939 -r can0:0x80 :0x1FFFF   # receive PGN 0x1FFFF frames on can0 source address 0x80
```

(Command syntax varies with the can-utils version and kernel; consult `man` pages before use.)

### Trace Analysis Techniques

#### Trigger and Filter Strategies

| Technique | Purpose |
| --- | --- |
| Error-frame trigger | Capture the window preceding an error to see the offending message |
| ID trigger | Capture behavior around a specific message |
| Data pattern trigger | Detect specific signal states (for example, a particular fault code) |
| Time-based cyclic trigger | Detect period violations |
| Pre-trigger buffering | Keep data prior to the event; essential for intermittent faults |

#### Time Correlation

- Use hardware timestamps when available; software timestamps from USB adapters may have millisecond-level jitter [Inference: depends on driver and OS scheduling].
- When correlating with a scope capture, use the scope's serial decode and a marker on a specific frame to align both time bases.
- For multi-channel or multi-bus systems, use a single interface with synchronized channels, or a shared time source, to compare events across buses.

#### Reverse Engineering Unknown Traffic (Bench Analysis)

1. Log a baseline (idle state) trace.
2. Trigger a single physical action (for example, press a button) and log again.
3. Diff the two traces by ID and payload byte to identify changing bits.
4. Use `cansniffer` or SavvyCAN's graphing to visualize monotonic signals.
5. Confirm hypotheses by replaying frames (`canplayer`) on an isolated test bench, never on a live safety-critical system.

**Caution**: transmitting on a live network can trigger actuators or interfere with safety functions. Use listen-only mode for observation and restrict transmit tests to isolated benches.

### Preventive Practices and Best Practices

**Key Points**

- Always begin with passive observation (listen-only mode) to avoid perturbing the system.
- Verify termination and voltages before moving to software analysis; a majority of persistent field issues originate in the physical layer [Inference: commonly reported in practice, not quantified here].
- Document bit timing parameters (bit rate, sample point, SJW, prescaler, clock) for every node in the network.
- Keep a baseline healthy capture (traces, bus load, scope screenshots) for comparison during future incidents.
- Use isolated CAN interfaces or differential probes when ground potential differences are possible to protect both the analyzer and the bus.
- Choose transceivers and cabling appropriate for the maximum bit rate and EMC environment.
- Implement bus-off recovery policies in firmware with back-off delays instead of immediate restart loops.
- Monitor error counters and expose them through diagnostics (for example, CANopen EMCY, J1939 DM messages, or vendor-specific channels).

#### Recommended Toolkit Checklist

| Tool | Role |
| --- | --- |
| Digital multimeter | Termination and voltage checks |
| Oscilloscope with CAN decode | Physical layer and timing verification |
| CAN interface with listen-only, error reporting, hardware timestamps | Traffic capture |
| Software: candump/can-utils, python-can, CANalyzer/PCAN-View/CanKing, SavvyCAN | Analysis and scripting |
| DBC/EDS/J1939 database files | Signal-level decoding |
| Spare terminators (120 Ω), breakout cables, known-good nodes | Isolation testing |
| TDR or cable tester (optional) | Cable fault location |

### Worked Example: Diagnosing Intermittent Bus-Off on a 500 kbit/s Network

**Scenario**: A machine controller intermittently loses communication with a drive node. The drive periodically goes bus-off.

**Step 1: Measure termination (power off).** Reading is ~60 Ω. Termination is plausible.

**Step 2: Observe error state.**

```bash
sudo ip link set can0 down
sudo ip link set can0 type can bitrate 500000 listen-only on berr-reporting on
sudo ip link set can0 up
candump -e can0,0:0,#FFFFFFFF
ip -details -statistics link show can0
```

The trace shows bursts of error frames appearing shortly after messages from the drive (ID 0x181). The `bus-errors` counter increases only when 0x181 transmits.

**Step 3: Scope the bus while 0x181 transmits.** The dominant level of the drive's frames is about 2.0 V differential, while other nodes reach about 2.0 V; however, both CAN_H and CAN_L shift upward by about 1.5 V during the drive's transmissions.

**Interpretation**: A common-mode shift attributable to the drive indicates a ground potential difference between the drive and the rest of the network, likely caused by the drive's power stage noise or a missing common reference conductor. [Inference: root cause not confirmed by this measurement alone.]

**Step 4: Verify.** Measure DC voltage between the drive's CAN ground and the controller's CAN ground under load. A reading of several volts confirms a ground offset approaching the transceiver common-mode limits.

**Step 5: Corrective actions.**

1. Add or repair the CAN_GND reference conductor (or equipotential bonding).
2. Use an isolated CAN transceiver on the drive node.
3. Route CAN cable away from motor cables and terminate the shield according to the machine's EMC concept.
4. Retest and verify that `bus-errors` and `bus-off` counters no longer increment.

**Output** (post-fix):

```plaintext
    re-started bus-errors arbit-lost error-warn error-pass bus-off
    0          0          12         0          0          0
```

(`arbit-lost` increments are normal on multi-master CAN and are not errors.)

### Conclusion

CAN troubleshooting is most efficient when it proceeds from the physical layer upward: verify termination and voltages, inspect signal quality with an oscilloscope, confirm consistent bit timing, then analyze error frames, bus load, and finally application-level semantics with DBC, EDS, or J1939 descriptions. Passive tools (listen-only interfaces, scopes with serial decode) should precede active intervention. A disciplined baseline capture and a documented network configuration turn many hours of ad hoc debugging into a short comparison exercise.

**Related Topics**

- CAN bit timing calculation and oscillator tolerance analysis
- CAN FD transceiver delay compensation and signal improvement capability (SIC)
- CANopen network management, SDO abort codes, and EMCY diagnostics
- SAE J1939 diagnostic messages (DM1, DM2, DM11) and transport protocol
- UDS over CAN (ISO 14229, ISO 15765-2 ISO-TP) diagnostics
- CAN bus EMC design: split termination, common mode chokes, shielding
- Automated CAN test benches and hardware-in-the-loop with python-can and CAPL
- CAN XL (ISO 11898-1:2024) and 10BASE-T1S migration considerations