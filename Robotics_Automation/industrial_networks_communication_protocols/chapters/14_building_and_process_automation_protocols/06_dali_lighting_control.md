## DALI Lighting Control


### Overview

DALI (Digital Addressable Lighting Interface) is a two-wire digital protocol for controlling lighting equipment such as LED drivers, fluorescent ballasts, dimmers, relays, and sensors. It originated in the late 1990s as a digital successor to 1-10 V analog dimming and is standardized in the **IEC 62386** series. The **DALI Alliance** (which took over from the earlier DALI AG) owns the DALI and DALI-2 certification and the DiiA (Digital Illumination Interface Alliance) contributes to extensions such as D4i.

**Key Points**

- DALI is a master/slave (control gear and control device) protocol on a simple two-wire bus that carries data and can tolerate free topology wiring.
- Up to **64 control gear** (short addresses 0 to 63) and **16 groups** (0 to 15) and **16 scenes** (0 to 15) can be controlled per DALI line (bus).
- **DALI-2** (IEC 62386 second edition parts 101, 102, 103 and the 300-series for control devices) improved interoperability, added multi-master operation for application controllers and input devices, and introduced mandatory certification.
- DALI does not define building-level networking; larger systems connect many DALI lines through gateways to BACnet, KNX, Modbus, or IP-based systems.
- Specific limits and features vary with product and standard edition; verify against manufacturer documentation and the DALI Alliance specifications.

### Standards and Organization

| Item | Description |
| --- | --- |
| Base standard | IEC 62386-101 (system), 102 (control gear), 103 (control devices) |
| Device-type parts | IEC 62386-2xx (control gear types, for example 207 for LED modules, 209 for colour control) |
| Control device parts | IEC 62386-3xx (for example 301 push buttons, 302 absolute input devices, 303 occupancy sensors, 304 light sensors) |
| Certification | DALI-2 logo (product certification by the DALI Alliance); D4i for luminaire-integrated drivers |
| Predecessor | DALI version 1 (IEC 60929 Annex E, later IEC 62386 first edition) |
| Related | DALI-2 Part 104 (wireless and battery-free), DALI-2 Part 105 (firmware transfer), DALI-2 Part 250 (memory bank), and DALI-2 Part 251 (asset management) (part numbers per current specification; verify) |

### Architecture

#### Roles

| Role | Description | Examples |
| --- | --- | --- |
| **Control gear** | Device that drives a light source and responds to commands | LED driver, ballast, relay, dimmer module |
| **Control device** | Device that sends commands or events | Push button coupler, occupancy sensor, light sensor, application controller |
| **Application controller** | Control device that manages lighting logic and configures the bus | Scene controller, gateway, central controller |
| **Input device** | Control device that reports events (button, sensor) | Sensors, switches |
| **Bus power supply** | Provides bus voltage and limits current | 250 mA typical DALI PSU (up to 250 mA per DALI specification) |

In DALI-2, multiple application controllers and input devices can coexist on one bus with defined collision handling, which the original DALI did not support cleanly.

#### Topology and Wiring

| Parameter | Value |
| --- | --- |
| Wiring | Two wires, polarity independent, typically bundled with mains cable in the same multicore cable if insulation is rated for mains |
| Topology | Line, star, tree, or mixed; loops are not allowed |
| Bus voltage | 9.5 to 22.5 V DC (nominal 16 V) |
| Current | Up to 250 mA supplied by the bus power supply; each device consumes a small quiescent current (up to 2 mA per gear input) |
| Data rate | 1200 bit/s (Manchester encoded) |
| Cable length | Up to 300 m at 1.5 mm² conductor size; voltage drop must stay within 2 V between supply and any device |
| Termination | None required |

The voltage drop limit determines maximum length: thinner conductors shorten it (for example about 100 m at 0.5 mm², about 150 m at 0.75 mm², about 238 m at 1.0 mm²; values are typical guidance and should be checked with the specification).

```mermaid
flowchart TD
    MAINS[Mains Supply] --> DRV1[LED Driver 1 - Short Address 0]
    MAINS --> DRV2[LED Driver 2 - Short Address 1]
    MAINS --> DRV3[LED Driver 3 - Short Address 2]
    PSU[DALI Bus Power Supply 250 mA] --- BUS{{DALI Bus - 2 wire}}
    BUS --- DRV1
    BUS --- DRV2
    BUS --- DRV3
    BUS --- CTRL[Application Controller]
    BUS --- SENS[Occupancy Sensor - Input Device]
    BUS --- BTN[Push Button Coupler]
    CTRL --- GW[Gateway to BACnet / KNX / IP]
```

#### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, sans-serif" font-size="12">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">DALI Line Architecture (svg_diagram)</text>
<rect x="40" y="50" width="200" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="140" y="77" text-anchor="middle">Gateway / Application Controller</text>
<rect x="280" y="50" width="200" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="380" y="77" text-anchor="middle">DALI Bus Power Supply</text>
<rect x="520" y="50" width="200" height="44" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="620" y="77" text-anchor="middle">Input Devices (Sensors, Buttons)</text>
<line x1="140" y1="94" x2="140" y2="140" stroke="#000" stroke-width="2" />
<line x1="380" y1="94" x2="380" y2="140" stroke="#000" stroke-width="2" />
<line x1="620" y1="94" x2="620" y2="140" stroke="#000" stroke-width="2" />
<rect x="40" y="140" width="680" height="30" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="160" text-anchor="middle">DALI Bus (2-wire, 1200 bit/s, 16 V nominal)</text>
<line x1="120" y1="170" x2="120" y2="220" stroke="#000" stroke-width="2" />
<line x1="300" y1="170" x2="300" y2="220" stroke="#000" stroke-width="2" />
<line x1="480" y1="170" x2="480" y2="220" stroke="#000" stroke-width="2" />
<line x1="650" y1="170" x2="650" y2="220" stroke="#000" stroke-width="2" />
<rect x="50" y="220" width="140" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="120" y="247" text-anchor="middle">LED Driver (A0)</text>
<rect x="230" y="220" width="140" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="300" y="247" text-anchor="middle">LED Driver (A1)</text>
<rect x="410" y="220" width="140" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="480" y="247" text-anchor="middle">LED Driver (A2)</text>
<rect x="580" y="220" width="140" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="650" y="247" text-anchor="middle">Relay / Dimmer (A3)</text>
</svg>

### Physical and Data Link Layer

#### Signaling

| Aspect | Description |
| --- | --- |
| Encoding | Manchester (bi-phase) encoding |
| Bit rate | 1200 bit/s (bit time about 833 µs, half-bit about 417 µs) |
| Logic levels | High: 9.5 to 22.5 V; Low: -6.5 to +6.5 V (bus shorted or pulled low by transmitter) |
| Idle state | High (bus at supply voltage) |
| Transmission | Transmitters short the bus to pull it low; gear returns data by drawing current |
| Collision handling | DALI-2 defines collision detection and retransmission rules for multi-master operation |

#### Frame Formats

| Frame | Length | Direction | Structure |
| --- | --- | --- | --- |
| **Forward frame (24-bit, DALI-2 control device)** | 24 bits | Control device to gear or other devices | Start bit, 8 bits address, 8 bits instance/opcode, 8 bits data, stop bits |
| **Forward frame (16-bit, control gear)** | 16 bits | Master to gear | Start bit, 8-bit address byte, 8-bit command or level byte, 2 stop bits |
| **Backward frame** | 8 bits | Gear to master | Start bit, 8 data bits, 2 stop bits |
| **Extended (25 and 32-bit) frames** | 25 to 32 bits | Newer control devices and some extended commands | Used for input device event messages and firmware transfer features (details vary by part) |

Timing: a standard 16-bit forward frame lasts roughly 19.2 ms including stop bits, and the gear must reply within a window of about 2.9 to 9.17 ms after the forward frame ends (settling time), with backward frame about 9.2 ms.

$$T_{frame} = \frac{N_{bits}}{1200} \; \text{s}$$

For a 16-bit forward frame, the data portion is $\frac{16 + 3}{1200} \approx 15.8$ ms plus 2 stop bit times, so the practical total is close to 19 ms. A rough command throughput is on the order of 20 to 50 commands per second per bus. [Inference: actual rates depend on frame types, inter-frame timing, and query traffic.]

### Addressing

| Address Type | Range | Description |
| --- | --- | --- |
| **Short address** | 0 to 63 | Unique per gear on one bus; assigned during commissioning |
| **Group address** | 0 to 15 | Gear can belong to multiple groups |
| **Broadcast** | All | Addresses every gear on the bus |
| **Broadcast unaddressed** | Gear without a short address | Used during addressing |
| **Random address** | 24 bits | Randomly generated identifier used during the commissioning process |
| **Long address** | 24 bits (search address) | Used to select a specific device during the search algorithm |

#### Address Byte Encoding (Control Gear, 16-bit Frame)

| Bits | Meaning |
| --- | --- |
| `0AAAAAAS` | Short address A (0 to 63); S selects command (1) or direct arc power level (0) |
| `100AAAAS` | Group address A (0 to 15) |
| `1111111S` | Broadcast |
| `1111110S` | Broadcast unaddressed |

Special commands (for example `INITIALISE`, `RANDOMISE`, `COMPARE`, `WITHDRAW`, `PROGRAM SHORT ADDRESS`) use the address byte range `101xxxx1` and `110xxxx1` and are used during commissioning.

### Control Gear Commands

#### Levels and Arc Power

DALI light output uses an 8-bit level (0 to 254, where 255 is "mask" or no change) mapped to a logarithmic dimming curve so perceived brightness changes evenly.

$$P(\%) = 10^{\left(\frac{n - 1}{253} \times 3 - 1\right)}$$

where $n$ is the level from 1 to 254, giving a range of 0.1 percent (n = 1) to 100 percent (n = 254). Level 0 means off.

| Level (n) | Approximate Output |
| --- | --- |
| 0 | Off |
| 1 | 0.1 percent |
| 85 | About 1 percent |
| 170 | About 10 percent |
| 254 | 100 percent |

#### Standard Command Groups

| Group | Example Commands |
| --- | --- |
| Arc power | `DAPC` (direct arc power control), `OFF`, `UP`, `DOWN`, `STEP UP`, `STEP DOWN`, `RECALL MAX LEVEL`, `RECALL MIN LEVEL`, `STEP DOWN AND OFF`, `ON AND STEP UP` |
| Scenes | `GO TO SCENE 0..15`, `SET SCENE`, `REMOVE FROM SCENE` |
| Groups | `ADD TO GROUP`, `REMOVE FROM GROUP` |
| Configuration | `SET MAX LEVEL`, `SET MIN LEVEL`, `SET SYSTEM FAILURE LEVEL`, `SET POWER ON LEVEL`, `SET FADE TIME`, `SET FADE RATE` |
| Queries | `QUERY STATUS`, `QUERY ACTUAL LEVEL`, `QUERY LAMP FAILURE`, `QUERY LAMP POWER ON`, `QUERY GROUPS`, `QUERY SCENE LEVEL`, `QUERY DEVICE TYPE`, `QUERY VERSION NUMBER` |
| Commissioning | `INITIALISE`, `RANDOMISE`, `COMPARE`, `WITHDRAW`, `SEARCHADDRH/M/L`, `PROGRAM SHORT ADDRESS`, `VERIFY SHORT ADDRESS`, `QUERY SHORT ADDRESS`, `TERMINATE` |
| Extended (device types) | Colour control (DT8), emergency lighting (DT1), LED modules (DT6), and others |

Fade time and fade rate are configurable, with fade time steps roughly following a power-of-$\sqrt{2}$ scale from about 0.7 s to 90.5 s. Values vary with device implementation.

### Device Types (Control Gear)

| Device Type | Part | Function |
| --- | --- | --- |
| DT0 | 201 | Fluorescent lamps |
| DT1 | 202 | Emergency lighting (self-contained) |
| DT2 | 203 | Discharge lamps |
| DT3 | 204 | Low-voltage halogen |
| DT4 | 205 | Incandescent (supply voltage control) |
| DT5 | 206 | Conversion to DC voltage |
| DT6 | 207 | LED modules |
| DT7 | 208 | Switching function |
| DT8 | 209 | Colour control (Tc, XY, RGBWAF, primary N) |
| DT9 | 210 | Sequencer |
| DT15 | 216 / 217 | Load referencing / thermal |
| DT17-DT51 | 2xx | Further extended features (dimming curve, luminaire data, and others) [Unverified: exact numbering of later parts should be checked against the current standard] |

### Control Devices and Events

DALI-2 introduced **instances** within control devices so one physical device can expose multiple logical functions.

| Instance Type | Example |
| --- | --- |
| 0 | Push button |
| 1 | Absolute input device (for example slider) |
| 2 | Occupancy sensor |
| 3 | Light sensor |
| 4 | Colour sensor (later) |

Event messages carry the source address plus instance information, and they are sent to a controller (or broadcast) that decides what to do. This event-driven model reduces polling and supports multiple application controllers cooperating on a single bus. Behavior differs between application controller designs, so verify interoperability through DALI-2 certification and vendor documentation.

### Commissioning and Addressing Procedure

New gear from the factory has no short address and usually a random long address. The application controller performs the following algorithm:

```mermaid
flowchart TD
    A[INITIALISE - All or Unaddressed Only] --> B[RANDOMISE - Devices Generate 24-bit Random Address]
    B --> C[Binary Search: Send SEARCHADDR H/M/L]
    C --> D{COMPARE Response?}
    D -- Yes: Search address >= random address --> E[Refine Search Address]
    E --> C
    D -- Exact match found --> F[PROGRAM SHORT ADDRESS - Assign 0..63]
    F --> G[VERIFY SHORT ADDRESS]
    G --> H[WITHDRAW - Exclude Device from Further Search]
    H --> I{More Unaddressed Devices?}
    I -- Yes --> C
    I -- No --> J[TERMINATE]
```

The binary search over the 24-bit space uses at most 24 `COMPARE` steps per device. After addressing, the commissioner assigns devices to groups and scenes, and can map physical fixtures to short addresses using a "blink" or identify function (for example `DAPC` to a level, or the DALI-2 identify command).

**Example**

Pseudo-code for a commissioning loop (conceptual, not tied to a specific controller):

```python
def commission(bus):
    bus.send_special("INITIALISE", mode="unaddressed")
    bus.send_special("RANDOMISE")
    time.sleep(0.1)

    next_addr = 0
    while next_addr < 64:
        low, high = 0x000000, 0xFFFFFF
        while low < high:
            mid = (low + high) // 2
            bus.set_search_address(mid)
            if bus.compare():          # any device with random <= mid responds
                high = mid
            else:
                low = mid + 1
        bus.set_search_address(low)
        if not bus.compare():
            break                      # no more devices
        bus.program_short_address(next_addr)
        if bus.verify_short_address(next_addr):
            bus.withdraw()
            next_addr += 1
    bus.send_special("TERMINATE")
```

### DALI-2 Enhancements Over DALI-1

| Feature | DALI (v1) | DALI-2 |
| --- | --- | --- |
| Certification | Voluntary, limited | Mandatory testing through DALI Alliance |
| Multi-master | Not defined cleanly | Supported with collision handling |
| Control devices | Not standardized | IEC 62386-3xx parts for buttons and sensors |
| Interoperability | Vendor-specific behaviors | Tighter test specifications |
| Frame formats | 16-bit forward only | 24-bit and extended frames for control devices |
| Diagnostics and maintenance | Limited | Memory banks with luminaire data, energy, diagnostics (parts 250 and 251 as applicable) |
| Backward compatibility | n/a | DALI-2 gear generally works with DALI-1 controllers for basic functions |

### D4i and Data-Rich Lighting

D4i is a DALI Alliance and DiiA specification for luminaire-integrated drivers. It defines:

- A standard set of DALI-2 parts required in the driver.
- An integrated bus power supply (the driver provides power for sensors and connected nodes on the luminaire's internal DALI bus, commonly around 52 mA in D4i drivers, verify with the spec).
- Standardized memory bank data (Memory Bank 1 luminaire identity, 201 energy reporting, 202 diagnostics, 205 and 206 and 207 for further data as defined).
- Support for energy reporting and predictive maintenance metrics.

Typical use cases: asset management, energy monitoring per luminaire, and sensor-enabled luminaires with standardized interoperability.

### Emergency Lighting (DT1)

| Feature | Description |
| --- | --- |
| Self-contained emergency luminaires | Drivers with battery backup respond to DALI commands for tests |
| Test types | Function test (short) and duration test (full) per local regulations |
| Reporting | Query status for battery, lamp failure, and test results |
| Automatic testing | Gear can self-initiate tests in some implementations; the controller collects results |
| Compliance | Regional standards apply (for example EN 1838, EN 50172, and local codes) |

DT1 emergency operation is defined by IEC 62386-202 with test schedules and logs handled by the application controller or central battery system logic. Regulations vary by region.

### System Design

#### Capacity and Bus Loading

| Parameter | Guidance |
| --- | --- |
| Devices per bus | Up to 64 control gear, plus control devices, within the current budget |
| Bus current | 250 mA PSU supports about 125 gear at 2 mA, but the 64-address limit and the control device count apply first; count control devices, which often draw more (for example 5 to 15 mA for sensors) |
| Voltage drop | Keep below 2 V between supply and farthest device |
| Groups | Design group and scene plan before commissioning |
| Multiple lines | Use several DALI lines behind a gateway or multi-line controller for larger buildings |

Current budget check:

$$I_{total} = \sum I_{gear} + \sum I_{control\ devices} \le I_{PSU}$$

**Example**

A bus with 40 drivers at 2 mA each, 4 sensors at 10 mA each, and 2 button couplers at 8 mA each draws $80 + 40 + 16 = 136$ mA, which fits within a 250 mA supply.

#### Wiring Practices

- Route DALI wires with mains if insulated to mains rating, since DALI wiring is basic insulation (not SELV) in many regions, but verify local regulations.
- Avoid loops, and use star or tree wiring where required.
- Do not connect DALI to earth or to other low-voltage signal lines.
- Use gateways with galvanic separation to isolate the bus from other networks.
- Label each luminaire with its DALI address after commissioning.

#### Control Strategy Patterns

| Pattern | Description |
| --- | --- |
| Broadcast | Simple whole-bus dimming with no addressing |
| Group control | Zones such as row or area lighting via groups 0 to 15 |
| Scene control | Predefined levels per gear stored in gear memory (16 scenes) |
| Central control | Application controller sends `DAPC` values per gear using its own scene engine (scales beyond 16 scenes) |
| Sensor-driven | Occupancy and daylight harvesting via DALI-2 input devices and controller logic |
| Human-centric lighting | Colour temperature and level changes through DT8 |

### Colour Control (DT8)

Device type 8 supports colour temperature (Tc), chromaticity coordinates (xy), RGBWAF primaries, and primary N control.

| Mode | Description |
| --- | --- |
| **Tc** | Colour temperature in Kelvin, commonly 1000 to 10000 K range depending on hardware; encoded as mirek (micro reciprocal degrees) |
| **XY** | CIE 1931 chromaticity coordinates |
| **RGBWAF** | Individual channel levels |
| **Primary N** | Direct control of up to 6 primaries |

Colour temperature in mirek is:

$$M = \frac{1{,}000{,}000}{T_K}$$

so 4000 K equals 250 mirek. Colour changes are prepared with data transfer registers (DTR) and activated with an `ACTIVATE` command, allowing several colour parameters to be applied together. Specific command sequences vary by implementation; consult the DT8 specification.

### Wireless and Extended Options

| Option | Description |
| --- | --- |
| **DALI-2 Part 104 (wireless and battery-free)** | Defines wireless or energy-harvesting devices such as battery-free switches using Bluetooth Low Energy or similar links [Unverified: check part scope in the current standard] |
| **DALI+ (DALI over other transports)** | Vendor-specific approaches using wireless links for higher speeds; interoperability varies |
| **Zhaga-D4i** | Standardized socket for sensors and connectivity in luminaires |
| **DALI over IP** | Not part of the base standard; gateways bridge DALI to IP networks |

### Integration with Building Systems

| Target | Method |
| --- | --- |
| **KNX** | KNX/DALI gateway mapping group addresses to DALI short addresses, groups, or scenes; supports broadcast, group, and individual control |
| **BACnet** | DALI-to-BACnet gateways expose lighting outputs as Analog Output, Binary Output, or Multi-state Value objects |
| **Modbus** | Gateway exposes DALI channels as registers |
| **MQTT / IP** | Application controllers or gateways with REST or MQTT interfaces |
| **Lighting management platforms** | Vendor cloud or on-premises platforms polling DALI gateways |

Gateway types:

| Type | Description |
| --- | --- |
| Broadcast gateway | Simple on/off/dim for the entire bus |
| Group gateway | Maps building group addresses to DALI groups |
| Individual gateway | Full 64-address control with feedback and status |
| Scene gateway | Recalls scene numbers and manages scene configuration |

Mapping considerations: convert between percentage and DALI arc power levels using the logarithmic curve, document short-address to fixture mapping, and report lamp failure and emergency test results as alarms.

### Example: Sending DALI Commands

The following conceptual Python example uses a hypothetical DALI gateway client (real libraries and APIs vary by vendor):

```python
from dali_gateway import DaliBus  # hypothetical library

bus = DaliBus("192.168.1.60")

# Set short address 5 to 50 percent (arc level 170 approximates 10 percent, use conversion)
def percent_to_level(p):
    import math
    if p <= 0:
        return 0
    p = min(max(p, 0.1), 100.0)
    return round((math.log10(p) + 1) * 253 / 3 + 1)

level = percent_to_level(50)
bus.send_dapc(address=5, level=level)

# Recall scene 3 for group 2
bus.send_command(group=2, command="GO_TO_SCENE", value=3)

# Query lamp failure on short address 5
status = bus.query(address=5, command="QUERY_LAMP_FAILURE")
print("Lamp failure:", status)
```

**Output** (illustrative)

```text
Lamp failure: False
```

**Example**

Scene design table (stored per gear):

```yaml
scenes:
  scene_0_all_off:
    group_0: 0
    group_1: 0
  scene_1_presentation:
    group_0: 100   # arc level per gear (illustrative)
    group_1: 60
  scene_2_cleaning:
    group_0: 254
    group_1: 254
```

### Security Considerations

- Native DALI has no authentication or encryption; anyone with physical bus access can send commands.
- Gateways are the security boundary: apply network segmentation, authentication, and firewalling on IP side.
- Secure or restrict commissioning access, because address changes and configuration writes can disrupt operation.
- Wireless extensions (BLE-based) require their own pairing and key management; assess vendor implementations.
- Protect bus wiring physically, particularly in public spaces.
- Keep gateway firmware updated and disable unused interfaces.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| No response from any device | Bus power supply off, shorted bus, wrong polarity irrelevant, gateway fault | Measure bus voltage (should be around 16 V idle), check for short circuits |
| Some devices do not respond | Missing address, broken cable, voltage drop, duplicate addresses | Query short addresses, verify wiring and voltage at end of line |
| Random flickering or unwanted commands | Multiple controllers colliding, noise on bus, faulty input device | Check multi-master configuration, inspect wiring, isolate devices |
| Addressing fails | Duplicate random addresses, incompatible gear, bus overload | Repeat `RANDOMISE`, disconnect suspect gear, check current draw |
| Groups or scenes not working | Stored in gear memory but not written, incorrect group assignments | Query groups and scene levels, rewrite configuration |
| Dimming feels uneven | Wrong dimming curve or level conversion | Verify logarithmic curve mapping and driver curve setting (linear vs logarithmic) |
| Emergency tests not reported | Controller not polling results, DT1 not enabled | Query emergency status and review test configuration |
| Bus current too high | Too many devices or a faulty device | Add second bus supply if allowed, split into lines, or replace the device |

Tools: DALI bus analyzers, DALI commissioning software from manufacturers, oscilloscope for waveform checks, and multimeter for voltage and current.

### Comparison with Other Lighting Control Options

| Attribute | DALI | 0-10 V / 1-10 V | DMX512 | KNX (direct) |
| --- | --- | --- | --- | --- |
| Signal | Digital, bidirectional | Analog voltage | Digital, unidirectional | Digital, bidirectional |
| Addressing | Individual, group, broadcast | Per analog channel (wired) | Channel-based | Group addressing |
| Feedback | Yes (status, failure) | No | No (RDM optional) | Yes |
| Wiring | Two-wire, free topology | Pair per zone | 5-pin or 3-pin daisy chain | Twisted pair bus |
| Typical use | Architectural and commercial lighting | Simple dimming | Entertainment and effects | Building automation |
| Scale per line | 64 gear | Depends on driver count | 512 channels | Up to 64 devices per segment |
| Interoperability | DALI-2 certification | Loose | Widely used | ETS |

### Common Pitfalls

- Exceeding 64 addresses or the bus current limit, or ignoring control device current.
- Mixing DALI-1 and DALI-2 devices without verifying multi-master behavior.
- Neglecting voltage drop on long or thin cables.
- Failing to document short address to fixture mapping after commissioning.
- Using broadcast commands where group or scene control is needed, causing over-lit or over-dimmed spaces.
- Ignoring the logarithmic dimming curve in gateway conversions.
- Running two application controllers without defined roles, leading to collisions.
- Skipping re-commissioning after replacing gear, leaving duplicate or missing addresses.
- Assuming DALI provides network-level security.
- Confusing DALI wiring (mains-rated insulation in many regions) with SELV signal wiring.

**Conclusion**

DALI provides addressable, bidirectional digital lighting control on a simple two-wire bus, with standardized commands, groups, scenes, and status feedback. DALI-2 and D4i extend it with certified interoperability, multi-master operation, event-driven control devices, and rich luminaire data. Effective designs respect the 64-address and current limits, plan groups and scenes in advance, use gateways to integrate with KNX, BACnet, or IP systems, and protect the bus and gateways from unauthorized access. Exact limits, command sets, and features vary by product and by standard edition, so verify against manufacturer documentation and current DALI Alliance specifications.

**Related Topics**

- DALI-2 control device instances and event messages
- D4i luminaire data and memory banks
- DT8 colour control command sequences
- DALI commissioning algorithms and tooling
- DALI emergency lighting testing (DT1)
- KNX-to-DALI and BACnet-to-DALI gateway mapping
- Wireless lighting control (Bluetooth Mesh, Zigbee, DALI-2 Part 104)
- Daylight harvesting and occupancy-based control strategies
- Power over Ethernet (PoE) lighting systems
- Lighting control cybersecurity and network segmentation