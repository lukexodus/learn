## CC-Link Classic Fieldbus


### Overview and Historical Context

CC-Link (Control & Communication Link) is an open fieldbus developed by Mitsubishi Electric and introduced in 1996. It was designed to carry both control data (cyclic I/O and register data) and information data (acyclic messages) on a single RS-485-based network. It became widely used in Japan, then across Asia, and later in Europe and North America through the CC-Link Partner Association (CLPA), founded in 2000 to manage the specification, conformance testing, and certification.

The technology is standardized in several forms:

- **IEC 61158 / IEC 61784:** CC-Link is defined as Communication Profile Family 8 (CPF 8) in the IEC 61784 series.
- **SEMI E54.12:** a semiconductor equipment standard for CC-Link.
- **China GB/T 19760** and **Korean KS** adoptions.

"Classic" in this reference means the original RS-485 bus generation, which comprises **CC-Link Version 1.00, Version 1.10, Version 2.00**, and the related **CC-Link/LT** (a compact low-cost sub-variant) and **CC-Link Safety**. It is distinct from **CC-Link IE** (Industrial Ethernet-based: IE Control, IE Field, IE Field Basic, IE TSN), which is a different set of protocols over Ethernet physical layers. Product availability and lifecycle status vary by catalog number, so check vendor notices before specifying spares.

**Key Points**

- CC-Link is a **master/station polling** network with broadcast polling and cyclic data exchange.
- The physical layer is **RS-485** over shielded 3-core twisted-pair cable (CC-Link dedicated cable), with data rates from **156 kbit/s to 10 Mbit/s**.
- The topology is a **bus (multi-drop)** with terminating resistors at both ends.
- Up to **64 stations** (Version 1) and up to **64 stations with extended cyclic settings** (Version 2), with up to **1 master and 64 slave stations** in the typical configuration.
- Cyclic data is exchanged in **bit devices (RX/RY)** and **word devices (RWr/RWw)**.
- Communication is **deterministic**: the link scan time is calculable from the number of stations, data volume, and baud rate.
- CC-Link has no built-in authentication or encryption.

### Layered Architecture

CC-Link implements a reduced OSI model: Layer 1 (physical), Layer 2 (data link), and Layer 7 (application), following the fieldbus convention.

```mermaid
flowchart TD
    A["Layer 7 Application: cyclic remote I/O and remote register, transient messaging, profiles"]
    B["Layer 2 Data link: master polling, broadcast and response frames, HDLC-based framing, CRC"]
    C["Layer 1 Physical: RS-485, shielded twisted pair, 156 kbit/s to 10 Mbit/s"]
    A --> B --> C
```

| Layer | Function in CC-Link |
| --- | --- |
| Application | Cyclic data mapping (remote input/output and remote registers), transient transmission for message-style access, station profiles and parameters |
| Data link | Polling cycle, frame types, HDLC-derived frame format with NRZI coding and bit stuffing, CRC-16, retransmission handling |
| Physical | RS-485 differential signaling on a shielded twisted-pair with a dedicated impedance, 5 selectable baud rates |

[Inference: details such as NRZI coding and the HDLC lineage reflect the commonly described protocol structure. Verify against the CLPA specification before implementing a custom stack.]

### Network Topology and Station Types

#### Bus Topology

CC-Link Version 1 and Version 2 networks are multi-drop buses. The master connects to the trunk, and each station taps the trunk through its two terminals (DA and DB for data, DG for signal ground, SLD for the shield, and FG for frame ground). Stations are daisy-chained from terminal block to terminal block.

```mermaid
flowchart LR
    T1["Terminating resistor"] --- M["Master station (station 0)"]
    M --- S1["Remote I/O station 1"]
    S1 --- S2["Remote device station 2"]
    S2 --- S3["Intelligent device station 3"]
    S3 --- S4["Local station 4"]
    S4 --- T2["Terminating resistor"]
```

The same signal carries both the master's poll and the stations' replies, so the network operates half-duplex on a shared bus.

#### Station Types

| Station type | Description | Cyclic data capability |
| --- | --- | --- |
| **Master station** | One per network. Controls the link scan, holds the parameters, and polls all stations. Usually a PLC module (for example, a Mitsubishi MELSEC QJ61BT11N or an iQ-R/FX module) or a PC board | Source of the link scan |
| **Local station** | A PLC with a CC-Link module that has its own CPU and exchanges data with the master and other local stations. Allows PLC-to-PLC data sharing | RX/RY and RWr/RWw, both sending and receiving |
| **Standby master station** | A backup master that takes over if the master fails | Same as a local station until it takes control |
| **Remote I/O station** | Simple input/output unit with no registers (bit data only) | RX and RY only |
| **Remote device station** | An intelligent device such as an analog module, drive, or sensor head with bit and word data | RX/RY plus RWr/RWw |
| **Intelligent device station** | A device that can also send and receive transient (acyclic) messages, such as a vision sensor or a PC board | RX/RY, RWr/RWw, and transient messaging |

#### Network Size Limits

| Parameter | Version 1 | Version 2 |
| --- | --- | --- |
| Maximum stations on one network | 64 | 64 |
| Maximum I/O points (bits) per network | 2048 | 8192 |
| Maximum word registers (RWr/RWw) | 512 words each direction (4 words per station on 64 stations is typical) | Up to 8192 bits and 2048 words, depending on the extension setting |
| Maximum cable length at 10 Mbit/s | 100 m | 100 m |
| Maximum cable length at 156 kbit/s | 1200 m | 1200 m |
| Station-to-station distance | Not limited by a fixed minimum for Version 1; Version 2 recommends 20 cm or more at 10 Mbit/s and higher in some cases | Same as Version 1 for most speeds |

[Unverified: exact limits depend on the master module model, cable type, and configuration. Check the module manual before design.]

### Physical Layer

#### Baud Rates and Cable Length

| Baud rate | Maximum total length (dedicated CC-Link cable) | Notes |
| --- | --- | --- |
| 156 kbit/s | 1200 m | Longest reach, lowest speed |
| 625 kbit/s | 900 m |  |
| 2.5 Mbit/s | 400 m |  |
| 5 Mbit/s | 160 m |  |
| 10 Mbit/s | 100 m | Shortest reach, highest speed |

Version 1.10 introduced a revised cable specification with relaxed station spacing rules. A network that mixes Version 1.00 and Version 1.10 devices has stricter requirements than a pure Version 1.10 network. If a Version 1.00 cable is used, the older minimum station spacing applies (the common design rule is a minimum of 30 cm between stations on Version 1.00 cabling).

#### Cable Specification

- **Cable type:** CC-Link dedicated cable, shielded twisted pair with 3 conductors (DA, DB, DG) plus a shield, with a characteristic impedance of about 110 ohms.
- **Terminating resistors:** 110 ohm (for the dedicated cable) at both ends of the trunk, mounted on the first and last station. High-performance cable uses 130 ohm terminators [Inference: confirm the resistor value against the cable and module manuals].
- **Signals:** DA (positive), DB (negative), DG (reference ground), SLD (shield). The shield is normally connected to FG at each station according to the vendor's grounding procedure.

#### Wiring Rules

- Route communication cables away from power cables and inverters.
- Do not branch the trunk with T-junctions longer than the vendor's permitted stub length [Unverified: stub allowances are product-specific].
- Use the correct terminator at both ends of the trunk only, never at intermediate stations.
- Maintain consistent shield grounding to avoid ground loops.

### Cyclic Data: Remote Input, Remote Output, and Remote Registers

CC-Link maps data into four device types in the master's memory. The master module exposes these areas to the PLC program as buffer memory or as link devices.

| Device | Direction | Type | Typical size per station |
| --- | --- | --- | --- |
| **RX** (remote input) | Slave to master | Bit | 32 points per occupied station (some bits reserved by the system) |
| **RY** (remote output) | Master to slave | Bit | 32 points per occupied station |
| **RWr** (remote register read) | Slave to master | Word (16-bit) | 4 words per occupied station |
| **RWw** (remote register write) | Master to slave | Word (16-bit) | 4 words per occupied station |

Within the 32 bits of an RX/RY block, the last two bits are reserved for system use (for example, the "ready" signal and error flags) on remote device stations, leaving 30 bits for user data on some devices. Treat reserved bits according to the device's profile.

#### Occupied Stations

A device can occupy 1 to 4 consecutive station numbers, which scales the data capacity. For Version 1:

| Occupied stations | RX/RY bits | RWr/RWw words |
| --- | --- | --- |
| 1 | 32 | 4 |
| 2 | 64 | 8 |
| 3 | 96 | 12 |
| 4 | 128 | 16 |

Station numbers are consumed by the occupied count: a 2-station device at station 5 uses station numbers 5 and 6, and the next device begins at station 7.

#### Version 2 Extended Cyclic Settings

Version 2 adds **extended cyclic transmission**, which lets a station expand the data capacity by a multiplier of **x1, x2, x4, or x8**, applied to the number of occupied stations. The capacity is also extended in terms of occupied stations.

| Extended setting | Occupied stations 1 | Occupied stations 4 |
| --- | --- | --- |
| Single (x1) | 32 bits and 4 words | 128 bits and 16 words |
| Double (x2) | 32 bits and 8 words | 128 bits and 32 words |
| Quadruple (x4) | 64 bits and 16 words | 256 bits and 64 words |
| Octuple (x8) | 128 bits and 32 words | 512 bits and 128 words |

[Unverified: the table follows the commonly published extension table, but the exact bit and word counts per setting should be checked against the CLPA Version 2 specification.]

Each station is assigned a **version identifier** and an **extended cyclic setting** in the master's network parameters. Version 1 and Version 2 stations can coexist on one network, but a Version 1 master cannot drive Version 2 extended stations.

#### Example Memory Map

**Example**

A master with the following network configuration:

| Station | Device | Occupied stations | RX/RY start | RWr/RWw start |
| --- | --- | --- | --- | --- |
| 1 | 32-point remote I/O | 1 | RX0 to RX1F, RY0 to RY1F | None |
| 2 to 3 | Analog remote device (two stations) | 2 | RX20 to RX5F, RY20 to RY5F | RWr0 to RWr7, RWw0 to RWw7 |
| 4 | Servo drive (remote device) | 1 | RX60 to RX7F, RY60 to RY7F | RWr8 to RWrB, RWw8 to RWwB |

The address ranges are hexadecimal and are assigned sequentially from the station number. The PLC program reads RX bits for inputs, writes RY bits for outputs, and uses RWw/RWr for setpoints and analog values.

**Output**

For the servo drive at station 4, the PLC writes its speed setpoint into RWw8 and reads actual speed from RWr8. It sets the run command in RY60 and reads the ready flag in RX60. The addresses are derived solely from the station number and the number of occupied stations of all earlier stations, so inserting a new station changes the later mappings.

### Data Link Layer: Polling Cycle

CC-Link uses a **broadcast polling** method. The master sends one polling frame that contains the output data for all stations (RY and RWw). Each station then answers in turn with its input data (RX and RWr) in station-number order.

```mermaid
sequenceDiagram
    participant M as Master (station 0)
    participant S1 as Station 1
    participant S2 as Station 2
    participant S3 as Station 3
    M->>S1: Broadcast poll: RY and RWw data for all stations
    M->>S2: (same frame received by all stations)
    M->>S3: (same frame received by all stations)
    S1-->>M: Response: RX and RWr from station 1
    S2-->>M: Response: RX and RWr from station 2
    S3-->>M: Response: RX and RWr from station 3
    Note over M,S3: One link scan complete, the master repeats continuously
```

Key behaviors:

- **Single outgoing frame:** because the master's outputs for all stations are sent in one broadcast frame, output updates are synchronized across stations.
- **Sequential responses:** stations respond in numerical order, so the input data of the stations is gathered during the same scan.
- **Local-station broadcast:** local stations also send their data in their reply frame, and other local stations can receive it. This is how PLC-to-PLC data sharing works without a separate request.
- **Transient transmission:** acyclic messages (for example, reading a device parameter) are carried in a slot after the cyclic data within the link scan or in dedicated time. They are bounded so that they do not stretch the cyclic scan indefinitely [Inference: the timing details depend on the master implementation].

#### Frame Format

The frame structure is derived from HDLC. A conceptual layout:

| Field | Purpose |
| --- | --- |
| Flag (start) | Frame delimiter |
| Address and control | Station number, frame type (poll, response, or transient) |
| Data | RY/RWw for the poll frame, RX/RWr for response frames, transient data when used |
| FCS | CRC-16 frame check sequence |
| Flag (end) | Frame delimiter |

NRZI coding with bit stuffing keeps the clock recoverable and ensures flag patterns do not appear inside the data [Inference: the exact bit-level layout is defined in the CLPA specification and is not given here].

#### Link Scan Time

The link scan time is the time for the master to complete one polling cycle, and it determines the I/O update rate. A commonly used approximate formula from Mitsubishi manuals has the form:

$$LS = BT \times \left(27 + (31 \times K_1) + (4.6 \times \tfrac{N_{in}}{16}\ldots)\right) + \text{constant terms}$$

Because the exact coefficients differ by version, number of stations, and extended settings, it is more practical to use a simplified model for design reasoning:

$$T_{scan} \approx \frac{N_{poll} + \sum_{i=1}^{S} N_{resp,i}}{f_{bit}} + S \cdot T_{turnaround} + T_{trans}$$

where $N_{poll}$ is the number of bits in the poll frame, $N_{resp,i}$ is the number of bits in station $i$'s response frame, $S$ is the number of stations, $f_{bit}$ is the baud rate, $T_{turnaround}$ is the per-station response delay, and $T_{trans}$ is any time reserved for transient messages.

**Example**

A network at 10 Mbit/s with 32 stations, each occupying one station (32 bits and 4 words). Assume 128 bits of overhead and an assumed turnaround of 5 microseconds per station [Inference: assumption for illustration only].

Per station data in the response: $32 + 64 = 96$ bits, plus 128 bits of overhead is 224 bits, giving a response time of

$$\frac{224}{10 \times 10^{6}} = 22.4\ \mu s$$

Total response time for all 32 stations: $32 \times (22.4 + 5) = 876.8\ \mu s$. The poll frame carries all outputs, so with 32 stations at 96 bits each plus overhead, $N_{poll} = 32 \times 96 + 128 = 3200$ bits, which takes $320\ \mu s$.

$$T_{scan} \approx 320 + 876.8 \approx 1.2\ \text{ms}$$

**Output**

The estimated link scan time is about 1.2 ms before transient time. Actual values for Mitsubishi masters are documented in the module manuals and should be used for design. Reducing the baud rate to 156 kbit/s multiplies the data-dependent portion by about 64, so the scan time becomes tens of milliseconds.

#### Determinism and Jitter

- The link scan repeats continuously and asynchronously to the PLC program scan by default, so the PLC may see inputs that are up to one link scan old plus a PLC scan old.
- Many master modules support a **synchronous mode** in which the link refresh is aligned with the PLC scan, which reduces jitter.
- With the master configured for a fixed scan, the cycle is repeatable. Adding stations increases the scan time in a predictable way.

### Fault Handling and Reliability

#### Data Link Error Control

- **CRC check:** every frame is verified with a CRC-16, and frames that fail are discarded.
- **Automatic retry:** if a station does not respond, the master retries the polling of that station. The retry count is a network parameter (for example, 3 retries).
- **Station disconnect:** a station that fails to respond after the retry count is marked as faulty and is **separated from the link**, so the cycle time does not stretch continuously. The master then polls the faulty station less often to see if it returns.
- **Automatic return:** when a separated station responds again, the master reintegrates it into the cyclic exchange. This is called **automatic return** or auto-reconnect, and can be enabled or disabled in parameters.

#### Standby Master

A **standby master** can take control if the primary master fails:

- The standby master stays idle, listening to the link, and monitors the master's polling.
- On master failure, it takes over the master function and continues the link scan with the same parameters, which it holds in its own memory.
- When the original master recovers, it typically rejoins as a standby (or a local station) rather than reclaiming the master role automatically [Inference: behavior depends on configuration].

#### Output Behavior on Error

Master parameters decide the **data link error station setting** for the cyclic data of a failed station:

| Setting | Behavior |
| --- | --- |
| Clear | The input data from the failed station is cleared to zero in the master's receive area |
| Hold | The input data keeps its last value |

For outputs, each remote device has its own fail-safe setting (hold last output or reset outputs to zero) when it detects that the master stopped communicating, usually after a communication timeout. Always verify this behavior against the device manual, since a wrong setting can leave actuators running.

### Version Differences Summary

| Feature | Version 1.00 | Version 1.10 | Version 2.00 |
| --- | --- | --- | --- |
| Station spacing | Minimum 30 cm required | No minimum spacing required with the dedicated cable (Ver. 1.10 cable) | Same as 1.10 |
| Cable | Original CC-Link cable | Improved CC-Link Ver. 1.10 cable | Same as 1.10 |
| Extended cyclic | No | No | x1, x2, x4, x8 |
| Max RX/RY bits | 2048 | 2048 | 8192 |
| Max RWr/RWw words | 512 | 512 | 2048 |
| Compatibility |  | Compatible with 1.00 on the same network under cable restrictions | Compatible with 1.10 and 1.00 stations on the same network, extended settings only for 2.00 stations |

[Unverified: capacity values and spacing rules should be confirmed from the CLPA specification for the exact generation.]

### Related Classic Variants

#### CC-Link/LT

CC-Link/LT is a low-cost, compact-wire variant designed for simple I/O at the machine level, especially in tight spaces.

- **Cable:** a 4-core flat cable carrying signal and power, with a dedicated connector system, often using IDC (insulation displacement) taps.
- **Speed:** 2.5 Mbit/s, 625 kbit/s, and 156 kbit/s selectable.
- **Distance:** shorter than CC-Link standard, typically up to 100 m at 2.5 Mbit/s and up to 500 m at 156 kbit/s [Unverified: check product manuals].
- **Topology:** multi-drop with a built-in power line for sensors and actuators.
- **Capacity:** up to 64 stations in the standard configuration with a high number of I/O points per master.
- **Role:** handles bit-oriented sensors and small actuators in an installation, bridging to the main CC-Link through a master module for the LT network.

#### CC-Link Safety

CC-Link Safety adds a **black channel** safety layer on top of the standard CC-Link, allowing safety devices such as light curtains, safety relays, and emergency-stop modules to share the same cable and master infrastructure as standard I/O.

- **Certification:** designed for compliance with IEC 61508 up to SIL 3 and ISO 13849-1 up to Category 4 / PL e [Unverified: the achieved level depends on the certified product and application].
- **Safety measures:** data integrity techniques such as safety CRC, sequence numbers, time expectation (watchdog), connection authentication, and redundancy of the safety data at the protocol level.
- **Architecture:** a safety remote master (a safety CPU and CC-Link Safety master module) communicates with safety remote I/O stations, while standard stations continue to run on the same network.

### Configuration and Commissioning Workflow

A typical workflow with a Mitsubishi MELSEC system:

1. **Plan the network:** list the stations, occupied stations, versions, extended cyclic settings, baud rate, and total cable length. Verify that the length and baud rate pair is allowed.
2. **Set the station numbers and baud rate:** on remote devices, use rotary switches or DIP switches. Station numbers must be unique, and they must be set with power off (in most products they are read at power-up).
3. **Wire the bus:** connect DA, DB, DG, and SLD in parallel at every station, install terminating resistors at both ends, and ground the shield and FG correctly.
4. **Configure the master parameters** in the engineering software (for example, GX Works2 or GX Works3 for MELSEC): number of connected modules, station information (type, version, occupied stations, extended cyclic setting), retry count, data link error station setting, and the link refresh assignment (which PLC devices the RX/RY/RWr/RWw areas map to).
5. **Write the parameters** to the PLC and power-cycle or reset it.
6. **Check the LEDs and the link status** (see below). Confirm that all stations are in data link.
7. **Write and test the program**, using the link special relays or flags (such as the data link status of each station) to qualify the inputs before using them.
8. **Verify fail-safe behavior** by disconnecting a station and observing outputs.

#### Example Ladder Interlock Concept

**Example**

A common pattern is to qualify station data with the station's data link status before using it:

```plaintext
// Pseudocode of a ladder interlock
IF  Link_Status_Station4 = ON      // data link normal for station 4
AND RX60 = ON                      // servo drive ready
THEN
    RWw8   := speed_setpoint       // speed command
    RY61   := start_command        // run command
ELSE
    RY61   := OFF                  // inhibit run when the station is absent
```

**Output**

If station 4 loses communication, the interlock removes the run command from the program side. The drive's own timeout setting then decides how the drive behaves if the master can no longer reach it.

### Diagnostics and Troubleshooting

#### Typical Status LEDs

CC-Link master and station modules have LEDs whose names are similar across most products. Verify the exact meaning in each module's manual.

| LED | State | Typical meaning |
| --- | --- | --- |
| RUN | On | Module is operating normally |
| L RUN | On | Data link is being executed normally |
| L ERR | On | Communication error, CRC error at this station, or an address or baud rate error |
| L ERR | Flashing | Switch settings changed after power on, or a configuration inconsistency |
| SD | Flashing | Data is being sent |
| RD | Flashing | Data is being received |
| ERR | On | Module or station error |

#### Fault Table

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No station is in data link | Wrong baud rate, missing terminating resistor, swapped DA/DB, master parameters not written | Check the baud rate and parameters, measure the resistance between DA and DB (approximately 55 ohm with two 110 ohm terminators in parallel), and verify polarity |
| One station is not in data link | Duplicate station number, wrong station number or occupied-station setting, wiring fault at that station | Compare the station number in the parameters and the switch setting, check the wiring at that station |
| Intermittent data link errors | Electrical noise, poor shield grounding, cable too long for the baud rate, stations placed too closely (Version 1.00 cable) | Reduce the baud rate, check the shield and ground, relocate cable away from power wires |
| Communication slow | Low baud rate, large station count, transient traffic | Raise the baud rate if the cable length allows, reduce occupied stations, review the link scan time |
| Station shows an error after reset | Station number or baud rate switch changed after power-up | Cycle power on that station |
| Outputs freeze or drop | Fail-safe setting differs from the expectation, master stopped or in STOP mode | Review the output hold or clear setting, and check the CPU mode |
| Version mismatch error | Version 2 extended setting used with a Version 1 master, or a wrong version assigned in the parameters | Check the master's supported version and the station information parameters |

#### Tools

- **Engineering software:** the CC-Link diagnostic function in GX Works shows each station's status, error counters, and the link scan time.
- **Link special registers:** the master keeps registers indicating the status of each station, the cumulative number of CRC errors, and the actual scan time.
- **Protocol analyzers:** CC-Link analyzers decode frames and can show the timing of polls and responses [Unverified: availability of third-party tools].
- **Physical checks:** terminator resistance, continuity of DA/DB/DG, shield continuity, and measurement of noise on the DG line.

### Performance Design Guidelines

- Choose the **slowest baud rate** that meets the timing requirement. Lower speeds allow longer cables and improve noise tolerance.
- Minimize **occupied stations** by using only the data points needed. Extended cyclic settings increase the scan time.
- Put **time-critical stations at lower station numbers** if the application has a polling-order sensitivity, although all stations are updated in the same scan [Inference: the benefit is small].
- Use **local stations** for PLC-to-PLC data sharing instead of building custom message routines.
- Plan **spare station numbers** for expansion to avoid renumbering and remapping addresses in the PLC program.
- Keep **transient traffic** (parameter reads and writes) modest during production operation.

### Comparison with Other Fieldbus Systems

| Attribute | CC-Link (classic) | PROFIBUS DP | DeviceNet | Modbus RTU |
| --- | --- | --- | --- | --- |
| Physical layer | RS-485 | RS-485 | CAN | RS-485 or RS-232 |
| Data rate | 156 kbit/s to 10 Mbit/s | 9.6 kbit/s to 12 Mbit/s | 125 to 500 kbit/s | 1.2 to 115.2 kbit/s typically |
| Max stations | 64 | 126 addresses (32 per segment) | 64 | 247 |
| Access method | Master broadcast polling | Master/slave with token among masters | CAN arbitration, multiple message modes | Master/slave request-response |
| Cyclic data | RX/RY bits and RWr/RWw words | Process data in cyclic telegrams | Polled, strobed, change of state, cyclic | Register reads and writes |
| PLC-to-PLC | Native through local stations | Through multi-master DP | Peer messaging | Application-defined |
| Standard | IEC 61158 / 61784 CPF 8 | IEC 61158 CPF 3 | IEC 62026-3 / CIP | Modbus organization, no IEC fieldbus profile |
| Governing body | CLPA | PI | ODVA | Modbus Organization |

### Security Considerations

- CC-Link classic has **no authentication or encryption**. Any device physically attached to the bus can listen to the traffic, and a device configured as a master or with a duplicate station number can disrupt the network.
- The risk is mainly **physical access**. Protect terminal blocks and cable runs, and lock cabinets.
- Gateways and masters connected to Ethernet (for example, a CC-Link to Ethernet gateway or a PLC with both CC-Link and Ethernet modules) are the real attack path. Apply network segmentation, firewalls, and access control to those devices, and protect the engineering software and project files.
- Use PLC-level protection (passwords, write protection, and security keys where the product supports them), and log and review changes to the network parameters.
- CC-Link Safety's authentication mechanisms protect against misconnection and systematic faults, but they are safety measures, not cybersecurity controls.

### Migration and Interoperability

- **CC-Link to CC-Link IE Field or IE Field Basic:** Mitsubishi and partners provide Ethernet-based replacements with higher bandwidth. CC-Link IE Field is gigabit Ethernet with a dedicated protocol. CC-Link IE Field Basic runs on standard 100 Mbit/s Ethernet for smaller systems. CC-Link IE TSN adds time-sensitive networking features.
- **Gateways:** CC-Link to CC-Link IE converters, and CC-Link to PROFINET, EtherNet/IP, or Modbus TCP gateways keep installed field devices in service during staged conversion.
- **Station mapping:** during migration, preserve the mapping of device data to PLC addresses to minimize program changes. Document the RX/RY/RWr/RWw layout before changing masters.
- **Spares and obsolescence:** some legacy master and remote modules are in lifecycle phase-out. Archive the parameter projects, the station list, and the engineering software version [Unverified: availability varies by product].
- **Reuse of cabling:** CC-Link IE uses Ethernet cabling, so the RS-485 trunk cannot be reused for it directly.

### Common Pitfalls

- Setting a duplicate station number, or forgetting that a multi-station device occupies several consecutive numbers.
- Choosing a baud rate that does not match the cable length.
- Installing the terminating resistors on the wrong stations or with the wrong value (110 ohm for the standard dedicated cable, 130 ohm for high-performance cable).
- Mixing Version 1.00 cable with Version 1.10 devices without respecting the station spacing rules.
- Changing the station number or baud rate switches while the station is powered, then expecting the change to take effect immediately.
- Using data from a station without checking its data link status.
- Ignoring the data link error station setting, which determines whether the PLC sees cleared or held inputs after a station failure.
- Forgetting to power-cycle or reset the PLC after writing network parameters.
- Using an extended cyclic setting beyond the master's supported version.

### Review Questions

1. Describe the master's polling cycle. Why are the outputs for all stations sent in a single frame?
2. A device occupies 2 stations at station number 7 in a Version 1 network. Which station number does the next device use, and how many RX/RY bits and RWr/RWw words does the device have?
3. What are the maximum cable lengths at 156 kbit/s and at 10 Mbit/s, and why does the length decrease as the baud rate increases?
4. Calculate an approximate link scan time for a network of 16 stations at 10 Mbit/s, each with 32 bits of RX/RY and 4 words of RWr/RWw per direction, assuming 128 bits of overhead per frame and 5 microseconds of turnaround per station.
5. Explain the purpose of the standby master and the automatic return function.
6. Compare CC-Link Version 1 and Version 2 in terms of data capacity and extended cyclic settings.

**Conclusion**

CC-Link classic is a deterministic, master-polled RS-485 fieldbus whose defining features are a single broadcast poll carrying all outputs, ordered station responses, a compact RX/RY/RWr/RWw data model, and a trade-off between baud rate and cable length. Local stations enable PLC-to-PLC data sharing, version 2 extends cyclic capacity, and the CC-Link/LT and CC-Link Safety variants cover compact sensor wiring and functional safety. Engineers supporting installed systems need to understand station numbering and occupancy, cable and termination rules, the link scan behavior, and fail-safe settings, and should plan staged migration to CC-Link IE or other Ethernet-based networks. Limits, defaults, and indicator behavior vary by module and firmware, so verify them against the vendor documentation before modifying a live network.

**Related Topics**

- CC-Link IE Control, IE Field, IE Field Basic, and IE TSN architecture
- CC-Link Safety architecture and safety design
- CC-Link/LT installation and device selection
- MELSEC master module configuration with GX Works
- CLPA conformance testing and device profiles
- IEC 61158 and IEC 61784 communication profile families
- PROFIBUS DP architecture for comparison with master/slave cyclic exchange
- RS-485 wiring, termination, and grounding practices
- Gateways and protocol converters for legacy fieldbus integration
- Migration planning from classic fieldbuses to industrial Ethernet