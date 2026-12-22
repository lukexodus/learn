## CAN Analyzers and Troubleshooting


### Overview

Troubleshooting a Controller Area Network (CAN) requires looking at the system on three levels: the **physical layer** (wiring, termination, voltage levels, signal quality), the **data link layer** (frame timing, arbitration, error frames, error counters, bus load), and the **application layer** (message content, signal scaling, higher-layer protocol behavior such as CANopen, DeviceNet, or SAE J1939). A failure at a lower level usually shows up as symptoms at a higher level, so a disciplined bottom-up method is the most efficient way to isolate faults.

A CAN network is a differential, multi-master, broadcast bus. It uses two wires, CAN_H and CAN_L, terminated at each end with 120 Ω resistors. A *dominant* bit (logical 0) is driven actively, and a *recessive* bit (logical 1) is the idle state. Every node sees every frame, and the protocol provides built-in error detection: bit monitoring, bit-stuffing checks, CRC, frame-format checks, and acknowledgment checks. Analyzers exploit these mechanisms, and the protocol's error counters, to locate problems.

**Key Points**

- Fault classes: wiring/termination faults, signal-integrity faults (noise, reflections, ringing), timing/bit-rate mismatches, node faults (bus-off, error-passive), and logical/application faults (wrong IDs, wrong scaling, missing messages).
- Tool classes: multimeter, oscilloscope with CAN decode, protocol (bus) analyzer/logger, CAN-to-USB interface with software, and network-level monitoring tools.
- A multimeter with the bus powered down and then powered up gives fast first-pass checks: about 60 Ω across CAN_H/CAN_L, and roughly 2.5 V on each line at idle (nominal ISO 11898-2 high-speed CAN).
- An oscilloscope reveals what a protocol analyzer cannot: signal amplitude, rise/fall times, ringing, reflections, and sample-point behavior.
- A protocol analyzer reveals what a scope cannot easily show: message content, rates, error frames, bus load, and per-node behavior over long periods.
- Typical values and limits below apply to ISO 11898-2 high-speed CAN; verify against the standard, the transceiver datasheet, and any higher-layer specification (DeviceNet, J1939, CANopen) used on the network.

### Reference: Healthy CAN Signal Levels (ISO 11898-2)

| Condition | CAN_H | CAN_L | Differential (CAN_H − CAN_L) |
| --- | --- | --- | --- |
| Recessive (idle) | ≈ 2.5 V | ≈ 2.5 V | ≈ 0 V (within about ±0.5 V) |
| Dominant | ≈ 3.5 V | ≈ 1.5 V | ≈ 2.0 V (nominal; ≥ 1.5 V and typically up to about 3 V acceptable at the receiver) |

Receivers interpret a differential voltage above about 0.9 V as dominant and below about 0.5 V as recessive; the region between is a hysteresis zone. Exact thresholds are transceiver-dependent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Healthy CAN Differential Waveform (svg_diagram)</text>
<line x1="60" y1="60" x2="60" y2="220" stroke="currentColor" stroke-width="1" />
<line x1="60" y1="220" x2="720" y2="220" stroke="currentColor" stroke-width="1" />
<text x="52" y="100" text-anchor="end" fill="currentColor">3.5 V</text>
<text x="52" y="140" text-anchor="end" fill="currentColor">2.5 V</text>
<text x="52" y="180" text-anchor="end" fill="currentColor">1.5 V</text>
<line x1="60" y1="100" x2="720" y2="100" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<line x1="60" y1="140" x2="720" y2="140" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<line x1="60" y1="180" x2="720" y2="180" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<polyline points="60,140 160,140 165,100 300,100 305,140 420,140 425,100 500,100 505,140 640,140 645,100 700,100" fill="none" stroke="currentColor" stroke-width="2.5" />
<polyline points="60,140 160,140 165,180 300,180 305,140 420,140 425,180 500,180 505,140 640,140 645,180 700,180" fill="none" stroke="currentColor" stroke-width="2.5" stroke-dasharray="8 4" />
<text x="230" y="90" text-anchor="middle" fill="currentColor">CAN_H (solid)</text>
<text x="230" y="200" text-anchor="middle" fill="currentColor">CAN_L (dashed)</text>
<text x="110" y="130" text-anchor="middle" fill="currentColor">recessive</text>
<text x="360" y="130" text-anchor="middle" fill="currentColor">recessive</text>
<text x="232" y="150" text-anchor="middle" fill="currentColor">dominant</text>
<text x="380" y="250" text-anchor="middle" fill="currentColor" font-size="11">Dominant: CAN_H rises, CAN_L falls, about 2 V differential</text>
</svg>

### Tool Classes

#### Multimeter

A digital multimeter (DMM) is the first tool for physical-layer checks. It cannot see fast signals, but it can verify power, continuity, resistance, and average DC levels on the lines.

**Power-off checks**

| Measurement | Expected | Interpretation |
| --- | --- | --- |
| Resistance CAN_H to CAN_L | ≈ 60 Ω | Two 120 Ω terminators in parallel |
| Resistance ≈ 120 Ω | One terminator missing, or a broken trunk | Check termination and continuity |
| Resistance < 50 Ω | Extra terminator(s), or a leakage/short | Look for a third termination or a damaged cable |
| Resistance near 0 Ω | CAN_H shorted to CAN_L | Isolate branches |
| Resistance very high / open | Both terminators missing, or open conductor | Check terminators and connectors |
| CAN_H or CAN_L to shield or ground | Open circuit (very high) | A low reading indicates insulation damage or an unintended ground |

Note that some nodes have internal termination, or split termination (two 60 Ω resistors with a capacitor to ground), which changes what a resistance measurement shows. Disconnect nodes one at a time where required to identify an internal terminator.

**Power-on DC checks (idle bus, no traffic)**

| Measurement | Expected | Interpretation |
| --- | --- | --- |
| CAN_H to ground | ≈ 2.5 V | Normal recessive level |
| CAN_L to ground | ≈ 2.5 V | Normal recessive level |
| CAN_H to ground ≈ 0 V or ≈ 5 V | Shorted to ground or supply | Wiring or transceiver fault |
| CAN_L to ground ≈ 0 V or ≈ 5 V or supply | Shorted to ground or supply | Wiring or transceiver fault |

With active traffic, a DMM averages the signal, so the readings typically drift to about 2.6 V on CAN_H and 2.4 V on CAN_L. [Inference] The exact averages depend on bus load and the meter's response time.

#### Oscilloscope

An oscilloscope is the primary tool for **signal-integrity** diagnosis. Use a scope with at least two channels (or a differential probe), and a bandwidth of at least 10 times the bit rate; 100 MHz is generally ample for CAN up to 1 Mbit/s and for the CAN FD data phase.

Typical setup:

- Probe CAN_H on channel 1 and CAN_L on channel 2, with both referenced to the same ground; use a math channel (CH1 − CH2) to display the differential voltage, or use a differential probe directly.
- Set vertical scale to about 1 V/div with 2.5 V centered.
- Set the time base so that a single bit spans several divisions (for example, 2 µs/div at 500 kbit/s, which has a 2 µs bit time).
- Trigger on the falling edge of CAN_L, or use the scope's CAN serial-bus trigger (frame start, specific ID, error frame, ACK error) if the scope supports it.
- Use persistence or infinite-persistence display to build an **eye diagram** that reveals noise and jitter over many frames.
- Enable the scope's protocol decode, if available, to correlate waveform anomalies with specific frames.

What to look for:

- **Amplitude** of dominant and recessive levels.
- **Rise and fall times** and symmetry between CAN_H and CAN_L.
- **Ringing and overshoot** following transitions (reflection from mismatched termination or long stubs).
- **Noise** or glitches on the recessive level, which can be mistaken for dominant bits.
- **ACK slot** voltage: a dominant ACK slot should show a higher dominant level because several receivers drive it simultaneously. Absence of a dominant ACK slot means no node acknowledged.
- **Bit time and sample point**, measured on the waveform and compared with the configured timing.

#### Protocol Analyzer / Logger

A CAN protocol analyzer (hardware interface plus software) records frames with timestamps, decodes identifiers and data, and presents statistics. Common functions:

- **Trace/monitor window** showing every frame (ID, DLC, data, timestamp, direction).
- **Filtering** by ID, ID range, or message type.
- **Bus statistics**: bus load, frames per second, error-frame counts, per-ID rates and cycle times.
- **Error-frame logging** with error type and, in some devices, the bit position and the node transmitting or receiving at fault.
- **Signal decoding** using a database file (DBC, ARXML, or an EDS file for CANopen and DeviceNet), with scaling to physical values.
- **Transmit** capability to send test frames, replay captured logs, or simulate missing nodes.
- **Triggers and logging** to disk, with pre/post-trigger capture for intermittent events.
- **Listen-only mode** (silent mode) to observe without acknowledging frames or influencing the bus; this is the safest way to monitor a live system.

Common product families include Vector (CANalyzer, CANoe, CANape), Kvaser, PEAK-System (PCAN), Intrepid (neoVI), National Instruments, plus open tools such as SocketCAN with `can-utils`, SavvyCAN, and Wireshark with SocketCAN capture. Feature sets vary by vendor and version.

#### Dedicated Physical-Layer and Network Testers

Specialized CAN physical-layer testers and cable testers can measure bus voltage levels, termination resistance, signal quality metrics, and (for some models) report a quality score per node or locate a fault by distance. Some DeviceNet and CANopen vendors provide handheld diagnostic tools with the corresponding connectors. Specific measurement capability depends on the product.

### Tool Selection Guide

| Symptom or Need | First Tool | Why |
| --- | --- | --- |
| Bus does not work at all after installation | DMM | Verify termination, shorts, and power |
| Intermittent errors, error counters rising | Oscilloscope, then analyzer | See signal quality and correlate with frames |
| Specific message missing or wrong value | Protocol analyzer | Inspect ID, rate, data, and decoding |
| Bus load or latency concerns | Protocol analyzer | Statistics and timestamps |
| Distinguishing a node's bad transceiver from wiring | Oscilloscope | Compare waveforms at different points |
| Long-term field problem | Data logger | Capture with triggers over time |
| Unknown bit rate on an existing network | Analyzer with automatic bit rate detection, or scope | Measure the shortest bit time |

### CAN Error Handling: What Analyzers Report

#### Error Types

| Error Type | Detected By | Typical Cause |
| --- | --- | --- |
| Bit error | Transmitter, which monitors the bus and compares the bit it sent with the bit it reads | Noise, shorted line, transceiver fault, or another node transmitting at the same time with a different ID (not during arbitration or ACK) |
| Stuff error | Receivers, after six consecutive identical bits | Noise, bit-rate mismatch, sample-point error |
| CRC error | Receivers | Corrupted data (noise, reflections, timing) |
| Form error | Receivers, when a fixed-format bit (CRC delimiter, ACK delimiter, EOF) has the wrong value | Noise, wrong bit rate, a malfunctioning node |
| ACK error | Transmitter, when no dominant bit is seen in the ACK slot | No other node is online, bit-rate mismatch, wiring fault, or all receivers in a listen-only mode |

A node that detects an error transmits an **error flag**: six dominant bits (active error flag) or six recessive bits (passive error flag), followed by an error delimiter. Because six consecutive dominant bits violate bit stuffing, all other nodes also detect an error and the frame is destroyed and retransmitted.

#### Error Counters and Node States

Each CAN controller maintains a **Transmit Error Counter (TEC)** and a **Receive Error Counter (REC)**:

- On most transmit errors, TEC increases by 8; on each successful transmission, it decreases by 1.
- On most receive errors, REC increases by 1 (or by 8 in specific cases); on each successful reception, it decreases by 1.

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC > 127 or REC > 127
    ErrorPassive --> ErrorActive: TEC <= 127 and REC <= 127
    ErrorPassive --> BusOff: TEC > 255
    BusOff --> ErrorActive: Recovery (128 occurrences of 11 recessive bits)
```

| State | Condition | Behavior |
| --- | --- | --- |
| Error-Active | TEC and REC ≤ 127 | Normal; sends active error flags (dominant) |
| Error-Passive | TEC or REC > 127 | Sends passive error flags (recessive); waits an extra 8 bit times (suspend transmission) after its own transmission |
| Bus-Off | TEC > 255 | Node stops transmitting and receiving until recovery |

Analyzers and microcontroller diagnostics expose these states. A node that repeatedly goes bus-off points to a node-local fault (bad transceiver, bit-rate or sample-point mismatch, wiring fault close to the node), because the transmitter's counter rises fastest. Many controllers can be configured for automatic or manual bus-off recovery.

#### Fault Confinement Implications for Troubleshooting

- A **single** node with a wrong bit rate tends to cause error frames while it is online, and it often drives itself to bus-off while healthy nodes stay in error-active, because the bad node's frames are the ones that fail.
- A **lone node** with no other active node will see ACK errors on every frame it sends. An error-active transmitter in this situation keeps retrying and increments TEC, but error-passive state is not exceeded by ACK errors alone: the standard exempts an error-passive transmitter that sees an ACK error from further TEC increments, so such a node typically stalls in error-passive rather than going bus-off.
- A **wiring fault** (open, short, wrong termination) typically affects many or all nodes, producing error frames across the board with a broad mix of error types.

### Troubleshooting Methodology

```mermaid
flowchart TD
    A[Symptom reported] --> B{Bus powered and nodes powered?}
    B -- No --> B1[Fix power, grounds, fuses] --> A
    B -- Yes --> C[Power off: measure CAN_H to CAN_L resistance]
    C --> D{About 60 ohm?}
    D -- No --> D1[Fix termination, shorts, opens, extra terminators] --> A
    D -- Yes --> E[Power on idle: measure CAN_H and CAN_L to ground]
    E --> F{About 2.5 V each?}
    F -- No --> F1[Find short to ground or supply, faulty transceiver] --> A
    F -- Yes --> G[Scope: check dominant levels, edges, ringing, noise]
    G --> H{Waveform healthy?}
    H -- No --> H1[Fix cable, stubs, grounding, shielding, node transceivers] --> A
    H -- Yes --> I[Analyzer: check bit rate, error frames, bus load]
    I --> J{Errors or missing frames?}
    J -- Yes --> J1[Isolate nodes, check timing and bit rate settings] --> A
    J -- No --> K[Inspect application: IDs, rates, scaling, higher-layer state]
```

**Step-by-step approach**

1. **Gather information.** What changed (new node, new cable, firmware update, modification)? Is the fault constant or intermittent? Does it correlate with an event (motor start, relay, temperature, vibration)? Which nodes are affected?
2. **Check power and grounding.** Verify supply voltage at each node, common reference between nodes, and for networks that distribute power on the cable (for example, DeviceNet), voltage at the farthest node.
3. **Check termination and continuity with power off.** Expect about 60 Ω; if not, isolate segments to locate the issue.
4. **Check idle DC levels with power on.** Expect about 2.5 V per line.
5. **Inspect the waveform with a scope.** Examine amplitude, edges, ringing, noise, and ACK slot level.
6. **Capture traffic with a protocol analyzer.** Confirm the bit rate, review error frames and error counters, check per-ID cycle times and bus load.
7. **Isolate by elimination.** Disconnect nodes or segments one at a time (the network must retain two terminators and at least two active nodes if you want ACK to succeed). Add nodes back until the fault reappears.
8. **Verify the fix.** Re-run the scope and analyzer checks, and observe under the conditions that originally triggered the fault.

### Common Physical-Layer Faults and Signatures

| Fault | DMM Signature (Power Off) | Scope / Analyzer Signature |
| --- | --- | --- |
| Missing terminator (one) | ≈ 120 Ω | Ringing and reflections on edges; sporadic errors, worse at higher bit rates and longer cables |
| Missing terminators (both) | Very high / open | Severe ringing; communication usually fails |
| Extra terminator | < 60 Ω (for example, 40 Ω with a third 120 Ω) | Reduced differential amplitude; marginal operation |
| CAN_H open | Open or 120 Ω depending on location | Nodes beyond the break lose communication; asymmetric waveform |
| CAN_L open | Same as above | Same as above |
| CAN_H shorted to CAN_L | ≈ 0 Ω | No dominant differential voltage; all nodes in error or bus-off |
| CAN_H shorted to ground | Low resistance to ground | CAN_H stuck near 0 V; reduced differential; communication fails or is degraded |
| CAN_L shorted to supply | Low resistance to supply | CAN_L stuck high; communication fails |
| CAN_H/CAN_L swapped at one node | Normal | That node's waveform is inverted; it cannot communicate and may corrupt frames |
| Stub too long | Normal | Reflections that distort edges at the sample point |
| Poor connector or intermittent contact | Normal or fluctuating | Intermittent errors correlated with vibration or movement |
| Missing or poor ground reference between nodes | Normal | Common-mode offset; level shift; errors that vary with load |
| Poor shielding or grounding, nearby noise source | Normal | Spikes on recessive level, errors correlated with a drive or relay |

Some transceivers and controllers have **fault-tolerant** behavior (for example, ISO 11898-3 low-speed fault-tolerant CAN) and can operate with a single wire open or shorted; the bus-level signatures differ from high-speed CAN, so use the matching specification.

#### Cable and Topology Limits to Check

| Item | Typical Guideline (High-Speed CAN) |
| --- | --- |
| Topology | Linear bus with a terminator at each end |
| Stub length | As short as possible; a common guideline at 1 Mbit/s is under about 0.3 m, and longer at lower bit rates |
| Cable | Twisted pair, nominal 120 Ω characteristic impedance |
| Maximum bus length vs. bit rate | Approximately 1 Mbit/s: 25 to 40 m; 500 kbit/s: 100 m; 250 kbit/s: 250 m; 125 kbit/s: 500 m; 50 kbit/s: 1000 m |

Values are widely used rules of thumb; the governing specification of the specific protocol (for example, DeviceNet, CANopen, J1939) sets the binding limits.

### Timing Problems: Bit Rate and Sample Point

A CAN bit is divided into time quanta ($t_q$) across four segments: Sync, Propagation, Phase Segment 1, and Phase Segment 2. The **sample point** is at the end of Phase Segment 1.

$$t_{bit} = (1 + N_{Prop} + N_{PS1} + N_{PS2}) \cdot t_q$$



$$\text{Sample point} = \frac{1 + N_{Prop} + N_{PS1}}{1 + N_{Prop} + N_{PS1} + N_{PS2}} \times 100\%$$

**Example.** At 500 kbit/s with 16 time quanta per bit ($t_q = 125$ ns): 1 Sync + 8 (Prop + PS1) + 7 ... for an 87.5% sample point, the quanta are 1 + 13 = 14 before the sample point and 2 after, so $14/16 = 87.5\%$.

Recommended sample points commonly cited by CAN specifications and application notes: about 87.5% for CANopen and similar higher-layer protocols; other protocols specify different values (for example, DeviceNet and J1939 specify their own ranges). Verify with the governing specification.

**Symptoms of timing faults**

- Stuff errors and CRC errors increasing with cable length or node count.
- Errors that appear only on certain node pairs.
- Errors that increase with temperature (oscillator drift).
- A node that works alone but fails on a long bus (propagation delay exceeds the propagation segment).

**Oscillator tolerance.** Controllers need clock accuracy within the resynchronization limits. Ceramic resonators are often adequate at lower rates, but crystal oscillators are recommended for demanding applications. [Inference] Required tolerance depends on the configured segments and Synchronization Jump Width (SJW); check the controller documentation.

**Determining an unknown bit rate**

1. Capture a dominant pulse on the scope and measure the shortest dominant duration; this is typically one bit time.
2. Compute $f = 1 / t_{bit}$ and compare with standard rates (10, 20, 50, 125, 250, 500, 800 kbit/s, 1 Mbit/s).
3. Alternatively, use an analyzer's automatic bit-rate detection, which tries standard rates in listen-only mode and picks the one with valid frames.

### Bus Load Analysis

Bus load is the fraction of bit time that the bus is occupied.

$$\text{Bus load} = \frac{\sum_i N_{bits,i} \cdot f_i}{\text{bit rate}} \times 100\%$$

For a standard (11-bit) data frame with $n$ data bytes, the frame length before stuffing, including the interframe space, is approximately:

$$N_{bits} \approx 47 + 8n$$

and up to about $N_{bits} \approx 55 + 10n$ in the worst case with stuffing. For an 8-byte standard frame, this is 111 bits nominal and about 135 bits worst case; for an extended (29-bit) frame, it is about 131 bits nominal and about 160 bits worst case.

**Example.** At 500 kbit/s, 40 distinct messages, each 8 bytes, sent every 10 ms (100 Hz):

$$\text{Load} = \frac{40 \times 111 \times 100}{500000} \times 100\% = 88.8\%$$

That is far above the usual design targets. A commonly used guideline is to keep periodic bus load under about 30 to 50% for event-driven systems with real-time constraints, and a maximum near 70% for deterministic systems. [Inference] These are engineering heuristics rather than limits set by the CAN standard.

```python
def frame_bits(data_len: int, extended: bool = False, worst_case: bool = False) -> int:
    """Approximate CAN frame length in bits including interframe space."""
    if worst_case:
        base = 67 if extended else 55   # 55 + 10n (std) / ~67 + 10n (ext), conservative
        return base + 10 * data_len
    base = 67 if extended else 47       # 47 + 8n (std) / 67 + 8n (ext)
    return base + 8 * data_len

def bus_load(messages, bitrate: int, extended=False, worst_case=False) -> float:
    """messages: list of (data_len, rate_hz). Returns percent load."""
    bits_per_s = sum(frame_bits(n, extended, worst_case) * hz for n, hz in messages)
    return 100.0 * bits_per_s / bitrate

msgs = [(8, 100)] * 40          # forty 8-byte messages at 100 Hz
print(f"{bus_load(msgs, 500_000):.1f} %")
print(f"{bus_load(msgs, 500_000, worst_case=True):.1f} %")
```

**Output**

```text
88.8 %
108.0 %
```

The worst-case result above 100% shows that, under heavy bit stuffing, the schedule would not be sustainable. Reduce rates, split the network, or raise the bit rate.

### Using Analyzer Data: Diagnosing Common Logical Problems

| Symptom | What to Check in the Analyzer | Typical Root Causes |
| --- | --- | --- |
| Message never appears | Filters, listen-only mode, bit rate, ID, sender node state | Node offline or bus-off, wrong ID or mode, transmit disabled, wrong bit rate |
| Message rate too slow or jittery | Per-ID cycle time and its variation, bus load | High-priority traffic starving a low-priority ID, TX buffer or scheduling in the node, retransmissions from errors |
| Message appears with wrong data | Decoded signals, byte order, DLC, database version | Wrong DBC or EDS, endianness, scaling, firmware mismatch |
| Intermittent missing frames | Error frames near the missing frame; timestamps | Noise, bus-off recovery, transceiver wake/sleep behavior |
| Two nodes with the same ID | Same ID from different nodes; occasional bit or form errors | Duplicate identifiers (a design error); for J1939, duplicate source address or address claim conflict; for DeviceNet, duplicate MAC ID |
| Burst of error frames at start-up | Bit rate or node start order | Nodes with different bit rates, nodes joining while others are not ready |
| Constant error frames, no valid frames | All nodes' bit rates, termination, shorts | Wrong rate on all nodes, shorted bus |
| One node causing all errors | Error frames immediately following that node's frames | That node's timing or transceiver problem |
| Bus-off events | Node's identity and the preceding errors | Wiring near the node, local power problems, sample-point errors |
| Frames with incorrect DLC | DLC vs. database | Application mismatch, firmware version differences |

#### Locating the Faulty Node

1. Use **listen-only mode** to avoid adding errors.
2. Look at which node's frames **are in progress when error frames occur**; the transmitter of the frame hit by the error is often (though not always) the faulty node or closest to the fault.
3. **Disconnect one node at a time** and watch whether the error count drops.
4. Use the oscilloscope at different physical points and compare: signal degradation and reflections often get worse as you approach the fault, and the dominant-level amplitude from a defective transmitter is usually distinctively low or asymmetrical.
5. Check the analyzer's ACK behavior: an ACK slot with a dominant level when a node is added, but not otherwise, identifies which node provides the acknowledgment.

### Protocol-Specific Notes

#### DeviceNet

- Verify bus power (V+ and V−, nominal 24 V) at each node; at least about 11 V is needed at the device connector, and the V− voltage drop along the cable should be checked.
- Check unique MAC IDs, consistent data rate (125, 250, or 500 kbit/s), and exactly two 121 Ω terminators.
- A duplicate MAC ID check failure typically keeps the node offline; network and module status LEDs give first-line indications (patterns vary by vendor).
- Use a DeviceNet-aware analyzer to decode the connection set, explicit and I/O messages.

#### SAE J1939

- Verify 250 kbit/s (or 500 kbit/s for J1939-14 systems), a 29-bit identifier, and correct decoding of the PGN and source address.
- Use DM1 to monitor active DTCs, and request DM2 for previously active faults.
- Check address claiming: conflicting source addresses, or a node sending "Cannot Claim Address" from source address 254.
- Long messages use the Transport Protocol; analyzers should be configured to reassemble TP.CM/TP.DT.

#### CANopen

- Check the NMT state (Initialization, Pre-Operational, Operational, Stopped) and heartbeat or node-guarding messages.
- Verify unique node IDs (1–127), and check the SDO traffic (COB-ID 0x600 + node ID for requests and 0x580 + node ID for responses) for configuration errors.
- Emergency (EMCY) messages (COB-ID 0x080 + node ID) report device faults; decode the error code and register.
- Use the EDS file for object dictionary decoding.

#### CAN FD

- Bit-rate switching means the data phase runs faster than the arbitration phase. Scopes and analyzers must support CAN FD and both phases; classic-CAN-only tools show error frames or lose sync.
- The **transmitter delay compensation** and the secondary sample point matter for data-phase bit rates above about 2 Mbit/s; wrong configuration produces errors only in the data phase.
- ISO CAN FD and non-ISO CAN FD (the original Bosch version) differ in the CRC and stuff-count field, and are not interoperable; mixing them results in CRC errors.
- Signal-quality requirements are stricter (for example, SIC transceivers per CiA 601-4 and ISO 11898-2 improve ringing behavior); verify on a scope with sufficient bandwidth.

### Software and Command-Line Tools (Linux SocketCAN)

SocketCAN is the Linux kernel CAN subsystem, and `can-utils` offers lightweight command-line analysis tools.

```bash
# Bring up the interface (classic CAN, 500 kbit/s) with error reporting
sudo ip link set can0 type can bitrate 500000 restart-ms 100
sudo ip link set can0 up

# Optional: listen-only mode (does not acknowledge frames or transmit)
sudo ip link set can0 down
sudo ip link set can0 type can bitrate 500000 listen-only on
sudo ip link set can0 up

# Show state, error counters, bit timing, and statistics
ip -details -statistics link show can0

# Live trace with timestamps
candump -tA can0

# Include error frames in the dump
candump -e can0

# Per-ID statistics display (cycle times, counts)
cansniffer can0

# Bus load estimate
canbusload can0@500000

# Send a test frame: ID 0x123, 8 data bytes
cansend can0 123#11223344AABBCCDD

# Replay a log file
candump -l can0
canplayer -I candump-2026-01-01_000000.log
```

Example excerpt from `ip -details link show can0`:

```text
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 16 qdisc pfifo_fast state UP
    can state ERROR-ACTIVE restart-ms 100
          bitrate 500000 sample-point 0.875
          tq 125 prop-seg 6 phase-seg1 7 phase-seg2 2 sjw 1
          clock 8000000
          re-started bus-errors arbit-lost error-warn error-pass bus-off
          0          0          0          0          0          0
```

The interface state (`ERROR-ACTIVE`, `ERROR-WARNING`, `ERROR-PASSIVE`, `BUS-OFF`) and the counters of error transitions give an immediate view of node health. Exact output format, and the options supported, depend on the kernel, driver, and controller.

**Example: programmatic monitoring with python-can.**

```python
import can
from collections import defaultdict
import time

bus = can.Bus(interface="socketcan", channel="can0", receive_own_messages=False)

counts = defaultdict(int)
last_ts = {}
periods = defaultdict(list)
errors = 0
start = time.time()

while time.time() - start < 10:               # monitor for 10 seconds
    msg = bus.recv(timeout=1.0)
    if msg is None:
        continue
    if msg.is_error_frame:
        errors += 1
        continue
    counts[msg.arbitration_id] += 1
    if msg.arbitration_id in last_ts:
        periods[msg.arbitration_id].append(msg.timestamp - last_ts[msg.arbitration_id])
    last_ts[msg.arbitration_id] = msg.timestamp

print(f"Error frames: {errors}")
for can_id, n in sorted(counts.items()):
    p = periods[can_id]
    avg_ms = 1000 * sum(p) / len(p) if p else float("nan")
    print(f"ID 0x{can_id:X}: {n} frames, mean period {avg_ms:.1f} ms")
```

Whether error frames are delivered to user space depends on the interface configuration (for example, enabling the error mask on the socket); verify for the specific driver.

### Worked Troubleshooting Scenarios

#### Scenario 1: New Network, No Communication

- **Observation:** Two nodes at 500 kbit/s, both sit in error-passive, and the analyzer shows only error frames.
- **Check:** With power off, a DMM reads about 120 Ω between CAN_H and CAN_L.
- **Diagnosis:** One terminator is missing or a trunk conductor is open.
- **Fix:** Add the missing terminator at the correct end, or repair the break; recheck for 60 Ω and observe the ACK slot on the scope.

#### Scenario 2: Intermittent Errors Correlated With a Motor Drive

- **Observation:** Error frames appear in bursts whenever a variable-frequency drive starts.
- **Check:** The scope shows spikes on the recessive level (about 300 to 500 mV) exactly when the drive switches; cable routing runs alongside the motor cable.
- **Diagnosis:** Capacitive and inductive coupling into the CAN cable, possibly with a poor shield termination or ground loop.
- **Fix:** Separate the cables, cross at right angles, ground the shield correctly (usually at one point, according to the protocol's guidance), and check common-mode behavior. A common-mode choke or isolated transceivers can help where the environment cannot be changed.

#### Scenario 3: One Node Goes Bus-Off After Firmware Change

- **Observation:** After a firmware update, node 5 repeatedly enters bus-off; other nodes remain error-active.
- **Check:** The analyzer reports the node's frames preceded by stuff errors; `ip -details` (or the node's diagnostic registers) shows a changed sample point and bit-timing values.
- **Diagnosis:** The new firmware configured different bit timing (for example, a 75% sample point against the network's 87.5%), or the clock divider changed.
- **Fix:** Restore the network's bit-timing parameters; confirm with the scope that the node's edges align with the rest of the bus.

#### Scenario 4: Missing Periodic Message

- **Observation:** A 100 ms message is missing at the receiver, but no error frames are present.
- **Check:** The analyzer sees no frame with that ID at all; other messages from the same node are present.
- **Diagnosis:** [Inference] Application-level issue in the sender (disabled transmission due to an internal state, such as a sensor fault or mode), rather than a bus fault, since the bus is clean.
- **Fix:** Check the sender's operating state and enable conditions, and review diagnostic messages from that node.

#### Scenario 5: Rising Error Count With Longer Cable

- **Observation:** Errors increase after a trunk extension; the scope shows ringing after each edge, close to the sample point.
- **Check:** A new drop of about 2 m was added at 1 Mbit/s.
- **Diagnosis:** The stub is too long for the bit rate, creating reflections.
- **Fix:** Shorten the stub, convert the stub into a through-connection on the trunk, or lower the bit rate if the specification permits.

### Preventive Practices

- Document the network: topology diagram, bit rate, sample point, node IDs, message database, and expected bus load.
- Commission with a baseline capture, and save a scope screenshot (waveform and eye diagram) and an analyzer log of healthy operation for later comparison.
- Use listen-only mode on monitoring tools in live systems, and avoid injecting traffic unless a test plan allows it.
- Add diagnostic access points (a connector for a scope and analyzer) at accessible locations.
- Use connectors rated for the environment, with strain relief, and inspect them in vibration-prone installations.
- Monitor error counters and bus-off events from within the application, and log them with timestamps for field analysis.
- Verify cable, termination, and shield grounding against the governing physical-layer specification during every maintenance change.

### Common Pitfalls

- Measuring ≈ 60 Ω and assuming the network is fine without checking dynamic signal quality.
- Forgetting that nodes with built-in termination or split termination change the resistance reading.
- Using a classic-CAN analyzer on a CAN FD network, and misreading the resulting errors.
- Probing with a single-ended scope probe and a long ground lead, which adds ringing and noise to the measurement.
- Connecting an analyzer in active (acknowledging) mode to a live network, where its ACK or transmissions can change system behavior.
- Disconnecting nodes until only one is left, which then reports ACK errors and misleads the diagnosis.
- Mixing bit-rate settings between nodes (for example, 250 kbit/s against 500 kbit/s) and looking for a wiring fault.
- Ignoring the ground reference between nodes in systems that distribute power on the cable.
- Using a message database version that does not match the firmware, and then concluding that the data is wrong.
- Treating a bus-load figure from a short capture as representative, when event-driven bursts occur rarely.

**Conclusion**

Effective CAN troubleshooting follows a layered method: confirm power, grounding, and termination with a multimeter; inspect signal integrity with an oscilloscope; and use a protocol analyzer to study bit rate, error frames, error counters, bus load, and message content. The CAN protocol's built-in fault confinement (error-active, error-passive, bus-off) and the signatures of common faults (missing terminators, shorts, reflections, timing mismatches, noise) allow most problems to be narrowed to a specific node, segment, or configuration. Combining physical measurements with logged traffic, and using protocol-specific knowledge (DeviceNet, J1939, CANopen, CAN FD) where relevant, leads to faster diagnosis and more reliable networks.

**Related Topics**

- CAN physical layer (ISO 11898-2, -3) and transceiver characteristics
- CAN bit timing, synchronization, and sample point calculation
- CAN FD, bit-rate switching, and CAN XL signal quality requirements
- Signal-improvement-capable (SIC) transceivers and common-mode chokes
- Higher-layer diagnostics: UDS (ISO 14229), ISO-TP (ISO 15765-2), CANopen EMCY, J1939 DM messages
- Message databases: DBC, ARXML, EDS, and symbolic decoding
- EMC, shielding, and grounding practices for industrial networks
- Automated bus testing: conformance testing (ISO 16845), fault injection, and simulation tools
- Data logging and remote diagnostics for fielded CAN systems