## IO-Link Wireless


### Overview

IO-Link Wireless (IOLW) is the wireless extension of the IO-Link standard (IEC 61131-9, Single-drop digital communication interface for small sensors and actuators, SDCI). It is specified by the IO-Link Community as the *IO-Link Wireless System Extensions* (first published 2018, with later revisions). It replaces the last meter of cable between a field device (sensor, actuator, tool, gripper, RFID head) and a controller with a deterministic, low-latency radio link. It is designed for factory automation cells where cables wear out, rotate, or must be swapped quickly (tool changers, rotary tables, AGVs, moving grippers).

**Key Points**

- Operates in the 2.4 GHz ISM band (2400–2483.5 MHz), using 1 MHz channel spacing and 80 channels (nominal, per the specification).
- Uses a star topology: one **Wireless Master (W-Master)** serves multiple **Wireless Devices (W-Devices)** through **tracks**.
- Targets cycle times of about 5 ms with very high reliability, using a proprietary, deterministic TDMA-style MAC instead of Wi-Fi/Bluetooth/Zigbee stacks.
- Preserves the IO-Link application layer: the same IODD (IO Device Description), process data, parameter (ISDU) and event model apply, so engineering tools and PLC function blocks remain largely reusable.
- Device classes and vendor-specific numerical values (for example, exact latency figures, maximum device counts in a given installation) depend on the specification revision and hardware; verify against the current IO-Link Wireless specification.

### Background: IO-Link Wired in Brief

IO-Link wired is a point-to-point, 3-wire (L+, L−, C/Q) connection between a master port and one device. A short refresher, because IOLW builds on it:

- **Process Data (PD)**: cyclic, real-time input/output data.
- **ISDU (Indexed Service Data Unit)**: acyclic parameter read/write.
- **Events**: device-originated diagnostics/notifications.
- **IODD**: XML device description file, used by engineering tools.
- **Baud rates**: COM1 4.8 kbit/s, COM2 38.4 kbit/s, COM3 230.4 kbit/s.

IOLW keeps these concepts but replaces the physical layer, data link layer, and port semantics with a wireless equivalent.

### System Architecture

**Components**

| Component | Role |
| --- | --- |
| W-Master | Radio gateway. Hosts multiple **W-Ports** (logical ports) and connects upstream to fieldbus/Ethernet through a gateway function. |
| W-Bridge | Device that attaches one or more wired IO-Link or standard I/O devices to a W-Master wirelessly (a "wireless adapter" for legacy devices). |
| W-Device | A natively wireless IO-Link device or a W-Bridge. |
| W-Port | The logical port on a W-Master to which exactly one W-Device is assigned. |
| Track | A radio resource group: a W-Master transceiver serving a number of W-Devices in a fixed time frame. |
| Gateway / PLC | Upstream fieldbus (PROFINET, EtherNet/IP, etc.) or IO-Link Master-style integration. |

```mermaid
flowchart TD
    PLC["PLC / Fieldbus (PROFINET, EtherNet/IP)"] --> GW["Gateway / Controller"]
    GW --> WM["W-Master"]
    WM --> T1["Track 1 (Transceiver 1)"]
    WM --> T2["Track 2 (Transceiver 2)"]
    T1 --> D1["W-Device (Sensor)"]
    T1 --> D2["W-Device (Actuator)"]
    T1 --> D3["W-Bridge"]
    D3 --> WD1["Wired IO-Link Device"]
    T2 --> D4["W-Device (Tool changer)"]
    T2 --> D5["W-Device (RFID head)"]
```

### Physical Layer

**Radio characteristics**

- Band: 2.4 GHz ISM.
- Channels: 80 channels at 1 MHz spacing (nominal).
- Modulation: GFSK-type modulation with a 1 Mbit/s raw symbol rate is used in the specification (verify exact parameters in the current revision).
- Transmit power: low, in line with regional ISM regulations (for example ETSI EN 300 328 in Europe, FCC Part 15 in the US). Typical design power is around 10 dBm or lower, which keeps coexistence feasible in dense cells.
- Range: typically short (several meters up to tens of meters line of sight) [Inference: actual range depends strongly on antenna, environment, metal reflections, and interference].

**Frequency hopping**

IOLW uses **frequency hopping** (per time slot, the channel changes according to a hopping sequence) to achieve diversity against fading and interference. The master and devices follow a synchronized sequence derived from the track configuration. Hopping combined with retransmission within the cycle provides reliability.

**Coexistence and blacklisting**

- A **blacklist** of channels (for example, channels overlapping an active Wi-Fi network) can be configured so they are excluded from hopping sequences.
- The system is designed for operation alongside Wi-Fi and Bluetooth in the same band. Coexistence performance is an engineering outcome of site planning; validate with a site survey.

### Medium Access and Timing

IOLW uses a scheduled, time-division access method on top of frequency hopping (TDMA with FHSS), so latency is bounded and not contention-based.

**Key timing concepts**

- **Cycle time**: the repetition period in which every assigned W-Device gets a communication opportunity. The design target is about 5 ms for the wireless process data cycle, with scalability to longer cycles.
- **Time slot**: the basic scheduling unit. A slot carries a downlink (master to device) and uplink (device to master) exchange.
- **Sub-cycles and slot assignment**: slots are organized in a frame; devices are assigned fixed slots (and retransmission slots) within the frame.
- **Retransmissions**: lost frames are retried in subsequent, frequency-diverse slots within the same or next cycle, improving residual error probability.

$$T_{\text{cycle}} = N_{\text{slots}} \cdot T_{\text{slot}}$$

where $N_{\text{slots}}$ is the number of slots per frame (including retransmission reserves) and $T_{\text{slot}}$ is the slot duration.

**Capacity planning sketch**

$$N_{\text{devices}} \approx \frac{T_{\text{cycle}}}{T_{\text{slot}}} - N_{\text{reserve}}$$

where $N_{\text{reserve}}$ is the number of slots reserved for retransmissions and management. This is an illustrative planning relation, not a normative formula from the specification.

[Inference] Because the number of devices per track is bounded by slot count, larger installations add tracks (transceivers) rather than lengthen the cycle.

### Device Classes and Data Handling

IOLW defines communication capabilities for W-Devices, including process data sizes and cycle time options. Commonly cited capabilities (verify precise values in the specification):

- **Process data**: per-device input and output PD with configurable sizes, cycle time options, and support for **bidirectional** exchange in each cycle.
- **Multiple device types**: sensors (small PD), actuators (output PD), and complex devices (larger PD and frequent ISDUs).
- **Compact vs extended operation** (conceptual): small PD at fastest cycle versus larger PD with longer cycle [Inference: this trade-off follows from slot size and slot count].

### Protocol Stack

IOLW layers roughly map to the wired IO-Link stack but with a wireless data link:

```mermaid
flowchart TD
    APP["Application Layer: PD, ISDU, Events, IODD"] --> WDL["Wireless Data Link Layer: TDMA, ARQ, slot scheduling, addressing"]
    WDL --> WPL["Wireless Physical Layer: 2.4 GHz, FHSS, GFSK"]
    WSM["System Management: pairing, track assignment, blacklist, diagnostics"] --> WDL
    WSM --> WPL
```

**Layer functions**

| Layer | Function |
| --- | --- |
| Application | Process data exchange, acyclic parameterization (ISDU), events, IODD-based semantics. |
| Data link | Addressing, slot scheduling, acknowledgment, retransmission, sequence handling. |
| Physical | RF transmission, frequency hopping, modulation, channel management. |
| System management | Device pairing/learning, track assignment, configuration, radio diagnostics. |

### Connection Setup and Pairing

**Device discovery and pairing ("teach-in")**

1. The W-Master enters a pairing or learning mode for a chosen W-Port.
2. The W-Device, previously placed in pairing mode (for example by a button, magnet, or wired IO-Link setup), responds to the master's invitation.
3. The master and device exchange identifiers (device identity, vendor ID, device ID) and the master assigns the device to a track and slot configuration.
4. The master stores the assignment; the device stores its master association and hopping parameters.
5. Upon subsequent power-up, the devices reconnect according to the stored association without repeated pairing.

**Security note**

The IO-Link Wireless system extensions define mechanisms to reduce unintended connections (association, device identity matching). A strict security posture (for example, link encryption, authenticated pairing) depends on the specification revision and implementation [Unverified]. Treat IOLW as part of a defense-in-depth design: physically control pairing access, segment networks, and do not assume radio-level confidentiality unless the product documentation guarantees it.

### Engineering Workflow

1. **Site survey**: measure existing 2.4 GHz usage (Wi-Fi APs, Bluetooth, other wireless systems). Choose blacklist settings.
2. **Planning**: determine number of W-Devices per cell, required cycle time, PD sizes; choose number of tracks.
3. **Mounting**: place W-Master antennas with clear line of sight where possible; avoid shadowing by large metal structures.
4. **Commissioning**: configure the W-Master (track, cycle time, blacklist), pair W-Devices to W-Ports, import IODDs into the engineering tool.
5. **Integration**: map W-Port process data into the PLC using the gateway's fieldbus interface (for example, PROFINET with IO-Link master function blocks).
6. **Validation**: monitor radio quality indicators (RSSI-type values, packet error counters, retransmission counts) under worst-case conditions (moving machinery, peak Wi-Fi load).
7. **Maintenance**: device replacement follows the same model as wired IO-Link: a replacement W-Device can be automatically re-parameterized by the master if data storage is used.

### Example

**Example: Tool changer on a robot with wireless sensors**

A robot end-effector carries a gripper with a position sensor and a pressure sensor. Wiring through a rotating joint is unreliable. A W-Bridge on the tool plate connects wired IO-Link sensors and the gripper valve, and communicates with a W-Master mounted on the robot arm base.

Configuration steps (illustrative pseudo-configuration, not vendor syntax):

```plaintext
W-Master:
  track[1]:
    cycle_time: 5 ms
    blacklist: channels overlapping Wi-Fi channel 6
    ports:
      W-Port 1: W-Bridge (gripper)
      W-Port 2: W-Device (position sensor)
      W-Port 3: W-Device (pressure sensor)
Fieldbus gateway:
  PROFINET slot mapping:
    Slot 1 -> W-Port 1 (PD in 2 bytes, PD out 2 bytes)
    Slot 2 -> W-Port 2 (PD in 2 bytes)
    Slot 3 -> W-Port 3 (PD in 2 bytes)
```

**Output**

The PLC reads process data each cycle from the gateway's mapped I/O image, for example:

```plaintext
Cycle 1024: Port1.PD_in = 0x0003 (gripper closed, part present)
            Port2.PD_in = 0x01F4 (position = 500 counts)
            Port3.PD_in = 0x0062 (pressure = 98 kPa, scaled)
```

### PLC-Side Handling (Conceptual Code)

The following illustrative structured-text-style logic reads a wireless sensor's process data and detects link loss. Function and variable names are placeholders; actual vendor function blocks differ.

```plaintext
PROGRAM WirelessSensorMonitor
VAR
    pd_in      : WORD;
    port_valid : BOOL;
    lost_count : INT := 0;
END_VAR

// Read mapped process data image
pd_in      := GatewayImage.Port2.PD_in;
port_valid := GatewayImage.Port2.PD_valid;

IF NOT port_valid THEN
    lost_count := lost_count + 1;
    IF lost_count > 3 THEN
        // Safe-state handling for non-safety logic
        SetAlarm('W-Device link lost');
    END_IF
ELSE
    lost_count := 0;
    position := WORD_TO_INT(pd_in);
END_IF
```

### Comparison with Other Short-Range Options

| Aspect | IO-Link Wireless | Bluetooth Low Energy | Wi-Fi (802.11) | IO-Link Wired |
| --- | --- | --- | --- | --- |
| Band | 2.4 GHz | 2.4 GHz | 2.4/5 GHz | Cable |
| Access | Scheduled TDMA + FHSS | Connection events / advertising | Contention (CSMA/CA) | Master-polled |
| Latency behavior | Deterministic, about 5 ms cycle target | Variable, typically tens of ms and up | Variable | Deterministic, about 0.4–few ms |
| Topology | Star, multiple tracks | Star / mesh options | Infrastructure | Point-to-point |
| Application layer | IO-Link (IODD, PD, ISDU) | GATT profiles | IP-based | IO-Link |
| Industrial device model | Native | Requires adaptation | Requires adaptation | Native |

### Functional Safety Considerations

- IOLW, as defined by the core extensions, is aimed at standard (non-safety) communication.
- Safety-related functions over wireless links require a safety protocol layer (black channel principle, for example, as used in IO-Link Safety, which is a separate specification) and certified components. Whether and how IO-Link Safety operates over the wireless medium depends on the specification version and product certification [Unverified]; check current IO-Link Community documents.
- Do not use IOLW process data for safety functions without explicit certification and a documented safety concept.

### Typical Applications

- **Tool changing systems** where contact-free data transfer avoids connector wear.
- **Rotary tables, turntables, and indexing machines** where slip rings are costly or noisy.
- **AGVs/AMRs and mobile platforms** carrying sensors/actuators.
- **Retrofit wireless links** for hard-to-cable locations using W-Bridges.
- **Packaging machinery** with frequent format changes and movable modules.
- **Assembly cells** with modular, reconfigurable stations.

### Design Guidelines

- Keep a clear radio path; metal enclosures shield or reflect 2.4 GHz strongly.
- Use separate tracks for high-density device clusters rather than stretching cycle time.
- Reserve retransmission capacity; do not plan for 100% slot utilization.
- Configure blacklist entries based on measured Wi-Fi channels, not assumptions.
- Monitor link quality counters during commissioning and operation; set alarms on rising retransmission rates.
- Use IODD and data storage features to simplify device replacement.
- Validate in worst-case conditions: peak interference, maximum machine movement, all devices active.
- Treat latency and reliability numbers from datasheets as conditional on the tested environment [Inference: results vary with RF conditions and installation].

### Limitations and Caveats

- Operates in a shared unlicensed band; interference cannot be eliminated, only mitigated.
- Range and reliability are installation-dependent.
- Ecosystem breadth (number of products, vendors) is smaller than wired IO-Link; check availability of required device types.
- Battery-powered W-Devices trade cycle time against battery life [Inference: shorter cycles increase radio duty cycle].
- Specification details (parameters, limits, optional features) vary by revision; confirm with the current IO-Link Wireless specification and product manuals.

**Key Points (Summary)**

- IOLW is wireless IO-Link with deterministic TDMA over frequency-hopped 2.4 GHz.
- The W-Master serves W-Devices via tracks and W-Ports, preserving the IO-Link application model.
- Planning centers on site survey, track/slot design, blacklist configuration, and retransmission headroom.
- Safety use requires separate, certified mechanisms.

**Conclusion**

IO-Link Wireless extends the proven IO-Link device model to situations where cables are impractical, offering bounded latency through scheduled access and frequency hopping rather than best-effort wireless. Its value is greatest in moving, rotating, or frequently reconfigured machine sections, provided the RF environment is surveyed and link quality is monitored.

**Related Topics**

- IO-Link (IEC 61131-9) wired communication and IODD
- IO-Link Safety
- Wireless coexistence in the 2.4 GHz ISM band
- Frequency Hopping Spread Spectrum (FHSS) and TDMA scheduling
- Bluetooth Low Energy and IEEE 802.15.4/WirelessHART in industrial settings
- Industrial Wi-Fi and deterministic wireless (Wi-Fi 6/TSN concepts)
- PROFINET and EtherNet/IP gateway integration for IO-Link masters
- RF site survey methods for industrial cells