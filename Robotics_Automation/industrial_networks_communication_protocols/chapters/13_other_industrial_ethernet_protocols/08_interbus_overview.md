## Interbus Overview


### Introduction

Interbus (also written INTERBUS) is a serial fieldbus for sensor/actuator and I/O communication in discrete manufacturing and machine automation. It was developed by Phoenix Contact in the mid-1980s and later standardized as DIN 19258, then EN 50254 (part of the high-efficiency communication subsystems for small data packages) and IEC 61158 / IEC 61784 (Type 8, Communication Profile Family 6, CPF 6). The technology is maintained by the Interbus Club (later merged into the PROFIBUS & PROFINET International ecosystem context), and it is now regarded as a mature, largely legacy technology in the installed base, with PROFINET the typical migration target.

Its defining characteristics are:

- A **active ring topology** in which every device has an incoming and an outgoing data line.
- A **summation frame** protocol: all devices are shift-register stages of one logical, distributed shift register.
- **Deterministic, cyclic** data exchange with very low protocol overhead.
- A **master/slave** access method with a single bus master (controller board or gateway).
- Physical separation into a **remote bus**, **installation remote bus**, and **local bus**.

**Key Points**

- Interbus behaves like one large shift register spanning all devices. The master shifts out all output data and simultaneously shifts in all input data in one cycle.
- Cycle time grows linearly with the total amount of process data, but per-cycle overhead is small.
- Data integrity is protected by a 16-bit CRC on the summation frame, with automatic error detection and diagnostics that localize faults to a device or cable segment.
- Devices are addressed by **physical position** in the ring. There are no device address switches for process data.
- Behavior, limits, and speeds below can vary by vendor, generation (Interbus vs. Interbus Loop vs. Interbus Safety), and product family. Verify against manufacturer documentation.

---

### Architecture and Topology

#### Ring Structure

Unlike a linear bus, Interbus uses a physical ring composed of a forward path and a return path. In practice the return path runs inside the same cable as the forward path, so the installation looks like a tree or line even though logically it is a ring.

```mermaid
flowchart LR
    M["Master (Controller Board)"] -->|Forward: DO| D1["Device 1"]
    D1 -->|DO| D2["Device 2"]
    D2 -->|DO| D3["Device 3"]
    D3 -->|DO| DN["Device N (last)"]
    DN -->|DI return| D3
    D3 -->|DI| D2
    D2 -->|DI| D1
    D1 -->|DI return| M
```

Key consequences of the ring structure:

- The master transmits on **DO** (data out) and receives on **DI** (data in). Each device forwards data onward on its own outgoing line.
- The last device closes the ring by connecting return data back. Devices detect the end of the network automatically (the "loop closure" is performed inside the last device when no further cable is attached).
- A cable break or a missing device is detected by the master, and the ring can be switched off at a defined position for diagnosis.

#### Bus Segments

| Segment | Description | Typical Characteristics |
| --- | --- | --- |
| Remote bus | Main backbone between master and bus terminal modules or remote devices | Up to about 400 m between devices, RS-485 based, galvanically isolated per device (vendor-dependent) |
| Installation remote bus | Combines data and 24 V supply in one hybrid cable for installation-level devices | Typically lower voltage drop budget, vendor-defined limits |
| Local bus | Short branch from a bus coupler (bus terminal module) to I/O modules | Short distances (a few meters per stage), TTL-level signaling inside the module block, powered from the coupler |
| Interbus Loop | Two-wire ring for simple sensors and actuators | Data and power on the same two wires, reduced payload per device |

The system-wide length limit depends on device count and transmission speed. Total network extent of over 12 km is quoted in vendor literature for the full remote bus with all segments [Unverified; consult product documentation for exact figures].

#### Device Classes

- **Bus master / controller board**: the single master. It can be a PLC interface card, a PC card, or a gateway that translates between Interbus and another network.
- **Bus terminal module (bus coupler)**: connects a remote bus segment to a local bus and supplies the local bus.
- **Remote bus devices**: I/O blocks, drives, valve terminals, and operator panels with an integrated Interbus interface.
- **Local bus devices**: compact I/O modules that share the coupler's interface.
- **Loop devices**: simple sensors and actuators on the Interbus Loop.

---

### Physical Layer

- **Transmission rate**: 500 kbit/s is the classical rate. A 2 Mbit/s variant was introduced for high-performance networks, and both are commonly supported by the same master by configuration.
- **Signalling**: full-duplex RS-485 differential pairs on the remote bus (separate forward and return pairs, plus a common ground or shield reference).
- **Encoding**: NRZ-style data with a separate clocking scheme during the frame cycle in the classic implementation. The master provides synchronization, so devices do not need to recover a clock independently [Inference based on the shift-register protocol design; details vary by ASIC generation].
- **Galvanic isolation**: remote bus devices are normally isolated with optocouplers or transformers, which limits ground loop problems.
- **Media**: shielded twisted-pair copper is standard. Fiber-optic (glass, polymer, and PCF) is used for electromagnetic immunity, potential separation, or long distances, and fiber links act as segment repeaters.
- **Connectors**: 9-pin D-sub connectors were common on the remote bus, with M12 variants for field-mounted installation and screw or push-in terminals on modules.

**Device count limit**: an Interbus network supports up to 512 devices in the classic specification. The limit depends on the total process data length and the master's capabilities [Unverified; master-specific].

---

### Protocol Fundamentals

#### The Summation Frame Principle

Each device contains a **shift register** whose length equals the device's process data width (the "ID length"). In the data transfer phase, all shift registers are connected in series through the ring.

Data flow per cycle:

1. The master writes the outputs for all devices into a single serial stream, ordered by position (the last device's output data is shifted out first).
2. As the master shifts data out, every device shifts its **input data** toward the master. The bits arriving at the master are the inputs of all devices, in position order.
3. After exactly as many clock pulses as the total register length, each device's register contains its own output data (applied to its outputs) and the master has received all input data.

The total shift length is:

$$L_{total} = \sum_{i=1}^{N} L_i$$

where $L_i$ is the register length in bits of device $i$.

#### Two Protocol Phases

Interbus separates network operation into two alternating phases:

| Phase | Purpose |
| --- | --- |
| **Identification cycle** | Runs at power-up, on demand, or after a fault. The master reads each device's ID code and length code to learn the network configuration, including position and data width |
| **Data cycle** | Regular cyclic process data exchange using the summation frame |

In addition, the protocol distinguishes between a **process data channel** (cyclic, deterministic) and a **parameter channel** (PCP, Peripherals Communication Protocol) for acyclic access.

#### Frame Composition

Within one data cycle, the master sends a **loopback word** (a fixed synchronization pattern), then the shifted data, then a **frame check sequence**:

```text
| Loopback Word | Summation data (all devices, L_total bits) | FCS (CRC-16) | Status |
```

- The **loopback word** allows the master to verify that the ring is closed and that the shift alignment is correct.
- The **CRC-16** (with a generator polynomial defined in the specification) covers the data. Each device evaluates the CRC of received data on the forward path. A bad CRC causes the device to set an error indication, and the master can then locate the faulty segment.

#### Cycle Time Calculation

Ignoring overhead beyond framing, a practical estimate of the data cycle time is:

$$T_{cycle} \approx \frac{L_{total} + L_{overhead}}{f_{baud}} + T_{proc}$$

where $L_{overhead}$ covers the loopback word, CRC, and control bits, $f_{baud}$ is the bit rate, and $T_{proc}$ is the master's software processing time.

**Example**

Consider a network with 32 devices, each contributing 16 input bits and 16 output bits. In the shift register model, both directions are transported concurrently, so the shift length uses the larger of the two directions per device. Assume $L_i=16$ bits, an overhead of about 48 bits, and a rate of 500 kbit/s:

$$L_{total} = 32 \times 16 = 512\,bits$$



$$T_{wire} = \frac{512 + 48}{500\,000} = 1.12\,ms$$

```python
def interbus_cycle_ms(device_bits, baud=500_000, overhead_bits=48, t_proc_ms=0.5):
    """Estimate Interbus data cycle time. Overhead and processing time vary by master."""
    total_bits = sum(device_bits)
    t_wire_ms = (total_bits + overhead_bits) / baud * 1000
    return total_bits, t_wire_ms, t_wire_ms + t_proc_ms

bits, t_wire, t_total = interbus_cycle_ms([16] * 32)
print(f"L_total = {bits} bits")
print(f"wire time = {t_wire:.2f} ms")
print(f"cycle time (with 0.5 ms processing) = {t_total:.2f} ms")
```

**Output**

```text
L_total = 512 bits
wire time = 1.12 ms
cycle time (with 0.5 ms processing) = 1.62 ms
```

The processing-time term is an assumption for illustration. Real masters have implementation-specific overhead [Inference].

#### Determinism

Because every device is polled implicitly in every data cycle and the frame length is fixed for a given configuration, the cycle time is constant and predictable. Jitter arises mainly from the master's processing and its host interface (for example the PLC scan cycle), not from the bus arbitration itself.

---

### Addressing and Configuration

- **Physical position addressing**: a device's process data location in the summation frame is determined by where it sits in the ring, not by an address setting. This is a major difference from address-based buses such as PROFIBUS DP.
- **Configuration frame**: at start-up, the master's identification cycle collects each device's ID code and length code. These are compared against the stored configuration frame created by engineering software.
- **ID code**: an 8-bit code describing the device class and data direction, for example digital input, digital output, analog, or complex device. Manufacturer-specific extensions exist.
- **Length code**: describes process data width in words or bits.
- **Change detection**: if the observed configuration differs from the stored one (a device added, removed, or replaced with a different type), the master signals a configuration error or can run in a tolerant mode depending on settings.

**Segment/branch handling**: a bus coupler can have a **branch switch-off** feature so a faulty remote bus branch can be isolated while the rest of the ring keeps running, if the master and application are configured for it [vendor-dependent].

---

### Data Channels

#### Process Data Channel

Cyclic, fixed-length, position-mapped data exchanged every cycle via the summation frame. This channel carries digital I/O, analog values, and drive command/status words.

#### Parameter Channel (PCP)

The **Peripherals Communication Protocol (PCP)** provides acyclic, message-oriented communication for parameter access, configuration, and diagnostics of complex devices.

| Feature | Description |
| --- | --- |
| Transport | Uses a small number of words reserved in each device's process data (the "PCP channel", commonly 1, 2, or 4 words) |
| Communication model | Client/server. Services resemble those of the Fieldbus Message Specification (FMS) family |
| Services | Initiate, Abort, Read, Write, Identify, Status, Get OD (object dictionary access), Information Report, and similar |
| Addressing | Communication references (CR) and object dictionary indices |
| Throughput | Low. Transfer occurs a few words per cycle and is spread over many cycles |

Because PCP data shares the summation frame, a larger PCP channel increases $L_{total}$ and therefore the cycle time.

---

### Diagnostics

Interbus offers built-in diagnostics that follow from its ring and shift-register structure.

- **Fault localization**: when a CRC error or loss of loopback occurs, the master can switch off segments progressively to determine the last device that still answers correctly. This isolates the faulty cable or device position.
- **Device status indicators**: LEDs on modules typically show power, bus activity (RC, remote check), bus fault (BA/BF), and cable/connection status. Exact LED naming varies by vendor.
- **Diagnostic registers**: masters provide diagnostic status words (error location, error type, segment number) accessible from the host controller.
- **Error types** commonly distinguished:

| Error Class | Typical Cause |
| --- | --- |
| CRC / transmission error | EMC disturbance, damaged cable, poor shield or connector |
| Loopback / ring interruption | Cable break, connector unplugged, device power loss |
| Configuration mismatch | Device replaced with wrong type, device added or removed |
| Peripheral fault | Module-level short circuit, sensor supply overload, output fault |

The **ring-closing intelligence** matters for maintenance: unplugging a connector opens the ring only at that point, and the master reports the position of the open, so troubleshooting can be fast compared with search-by-address approaches.

---

### Variants and Extensions

| Variant | Purpose |
| --- | --- |
| **Interbus Loop** | Two-wire, 200 kbit/s ring for simple sensors and actuators, combining data and power on one pair, with reduced payload per device |
| **Interbus Inline / compact I/O** | Modular I/O systems that connect to a bus coupler through the local bus |
| **Interbus Safety** | Safety-related communication extension using a black-channel-like approach with dedicated safety protocol layers, certified for functional safety use up to specific SIL/PL ratings, as defined by the product's certification [Unverified; verify SIL/PL against the product certificate] |
| **Interbus over fiber** | Fiber-optic links for isolation and distance, acting as segment repeaters |
| **Interbus/Ethernet gateways** | Bridges to Ethernet-based networks for migration and supervision |
| **Generation 4 (G4) masters** | Higher-performance master ASICs supporting faster cycle times and expanded diagnostics [Unverified; vendor-specific] |

---

### Comparison with Other Fieldbuses

| Aspect | Interbus | PROFIBUS DP | CANopen | PROFINET IO |
| --- | --- | --- | --- | --- |
| Topology | Active ring (physically tree/line via combined cable) | Line/bus with repeaters | Line/bus | Star/line/ring (Ethernet) |
| Access method | Master with summation frame | Master/slave polling with token between masters | CAN arbitration (CSMA/CR) | Switched Ethernet, cyclic RT/IRT |
| Addressing | Physical position | Configured station address | Node ID | MAC / IP / device name |
| Typical speed | 500 kbit/s, 2 Mbit/s | 9.6 kbit/s to 12 Mbit/s | 10 kbit/s to 1 Mbit/s | 100 Mbit/s and above |
| Determinism | High, fixed cycle | High with a single master | Priority-based, bounded | High (RT), very high (IRT) |
| Diagnostics | Position-based fault localization | Station diagnostics | Emergency messages | Rich alarm and diagnostic model |
| Status | Legacy, mature installed base | Widely installed | Widely used | Current growth technology |

---

### Design and Engineering Guidelines

1. **Plan the topology**: decide which devices belong on the remote bus, which behind bus couplers (local bus), and which on an Interbus Loop.
2. **Check length and voltage budgets**: verify remote bus distances between devices and the power supply budget of installation remote bus and local bus segments.
3. **Select the data rate**: use 500 kbit/s for maximum distance and tolerance, or 2 Mbit/s when the cycle time requires it and cable quality and lengths allow it.
4. **Estimate the cycle time**: sum process data widths (including PCP channels) and add overhead, as shown in the calculation above.
5. **Shielding and grounding**: use shielded twisted pair, connect shields per manufacturer guidance, and separate bus cables from power cabling.
6. **Create the configuration**: use the vendor engineering tool to build the configuration frame and I/O mapping, then verify it against the identification cycle result.
7. **Enable diagnostics**: map the master's diagnostic registers to the controller so faults are reported with device positions.
8. **Document positions**: because addressing is positional, keep an accurate as-built list, since inserting a device shifts the mapping of all devices after it.

---

### Migration Considerations

Because Interbus is a legacy technology, many facilities plan or operate migrations to Ethernet-based systems.

- **Gateway approach**: an Interbus master gateway exposes the existing ring as a subordinate device to a PROFINET, EtherNet/IP, or Modbus/TCP controller. This keeps field devices unchanged while replacing the controller layer.
- **Remote I/O replacement**: swap Interbus I/O blocks for equivalent PROFINET or EtherNet/IP I/O. Wiring often changes because the topology and cable type differ.
- **Address remapping**: positional process image mapping must be reproduced in the new controller's I/O tables.
- **Spare parts risk**: product availability for original Interbus components varies by vendor, so lifecycle status should be checked with suppliers [Unverified].

---

**Conclusion**

Interbus is a deterministic, ring-based fieldbus that exchanges all process data in a single summation frame, using positional addressing, a CRC-protected data cycle, and a separate parameter channel (PCP) for acyclic access. Its diagnostic precision, low overhead, and predictable cycle time made it common in discrete manufacturing and automotive lines. Today it is principally encountered in the installed base, where understanding its ring topology, frame structure, and configuration model is essential for maintenance and migration to Ethernet-based protocols.

**Related Topics**

- Interbus Loop and Inline I/O systems
- Peripherals Communication Protocol (PCP)
- Interbus Safety and functional safety concepts
- PROFIBUS DP and PA
- PROFINET IO (RT and IRT)
- CC-Link and CC-Link IE
- SERCOS III and motion-oriented fieldbuses
- Migration strategies from legacy fieldbuses to Industrial Ethernet