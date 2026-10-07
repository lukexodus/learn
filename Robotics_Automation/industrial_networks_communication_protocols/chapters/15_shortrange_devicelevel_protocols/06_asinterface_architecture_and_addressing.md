## AS-Interface Architecture and Addressing


### Overview

AS-Interface (Actuator-Sensor Interface, AS-i) is a low-cost, device-level network standardized in IEC 62026-2 (and EN 50295), and maintained by AS-International Association. It connects binary and simple analog sensors and actuators to a controller over a single unshielded two-wire cable that carries both data and auxiliary power. Its design goals are minimal wiring effort, fast installation (piercing-tap connectors), and deterministic cyclic communication at the lowest field level.

**Key Points**

- Single-master, multi-slave, polled (master-slave) protocol on a two-wire, polarity-protected yellow profile cable.
- Data and power (nominally 24 V DC, about 30 V AS-i supply) share the same cable; an optional second (black) cable carries 24 V DC auxiliary power for actuators.
- Topology is free: line, star, tree, or ring (no termination resistors required).
- Maximum cable length is 100 m per segment, extendable to about 300 m with repeaters/extenders (version-dependent).
- Coding uses Alternating Pulse Modulation (APM) with Manchester-like bit coding; cycle time is 5 ms for up to 31 standard slaves and about 10 ms for 62 A/B slaves (specification-defined figures; verify against the current profile revision).
- Addressing is slave-based: each slave holds an address (1–31) in non-volatile memory, optionally with an A/B sub-address to double capacity to 62 slaves.

### Specification Versions

| Version | Slaves | Data per slave | Notable features |
| --- | --- | --- | --- |
| V2.0 | 31 (standard) | 4 bits in / 4 bits out | Original specification, 5 ms cycle |
| V2.1 | 62 (A/B) | 4 bits in / 3 bits out for B slaves | Extended addressing, analog via multiplexed profile (7.3), 10 ms cycle |
| V3.0 | 62 (A/B) | Up to 4 in/4 out, plus extended transfer | Combined Transaction (16-bit analog values), Gateway features, Safety at Work integration |
| ASi-5 | up to 96 | Up to 32 bits per slave (cyclic) | Higher bit rate, IO-Link integration, 1.27 ms min cycle to about 10 ms range; not wire-level compatible with earlier versions (verify against current ASi-5 specification) |

[Inference] Mixed ASi-3 and ASi-5 operation on the same physical cable is supported by dedicated gateways/masters; details depend on manufacturer implementation.

### Physical Architecture

**Components**

| Component | Function |
| --- | --- |
| AS-i Master | Controls the network, polls slaves, manages address tables, interfaces to PLC or fieldbus (as embedded master card or gateway). |
| AS-i Slave | Sensor/actuator interface module or integrated chip (ASIC) with 4 data I/O bits and 4 parameter bits. |
| AS-i Power Supply | Special supply with data decoupling (inductive) to keep communication signals from being shorted by the supply. |
| Yellow Flat Cable | Shaped, self-healing two-wire cable, polarity-protected through geometry. |
| Black Flat Cable | Optional 24 V DC auxiliary power for actuators. |
| Repeater / Extender | Extends maximum segment length. |
| Addressing Unit | Handheld device to set slave addresses. |

```mermaid
flowchart TD
    PLC["PLC / Fieldbus (PROFINET, PROFIBUS, EtherNet/IP)"] --> GW["AS-i Master / Gateway"]
    PS["AS-i Power Supply (with data decoupling)"] --> CABLE["Yellow Cable (Data + 30 V Power)"]
    GW --> CABLE
    CABLE --> S1["Slave 1 (Sensor)"]
    CABLE --> S2["Slave 2 (Valve)"]
    CABLE --> S3["Slave 3A (Sensor)"]
    CABLE --> S4["Slave 3B (Actuator)"]
    CABLE --> REP["Repeater"]
    REP --> S5["Slave 10 (Analog Module)"]
    BLK["Black Cable: 24 V DC Auxiliary"] --> S2
```

### Topology and Cabling

- **Topologies**: line, tree, star, and ring are all valid, because the network is a single shared bus electrically and needs no terminators.
- **Cable length**: 100 m max per segment without repeaters; repeaters extend the total span, with a total limit commonly quoted around 300 m [Inference: actual limits depend on the specification version, cable type, and loading].
- **Connection method**: piercing-tap connectors penetrate the cable insulation and contact the conductors. The cable's elastomer seals itself when the connector is removed.
- **Power budget**: the AS-i supply is typically limited to about 8 A total with a per-slave current limit; the total budget constrains the number and type of slaves [Inference: verify the supply rating against the actual master and power supply datasheets].
- **Voltage drop**: long runs with many loaded slaves require care; place the power supply centrally where practical.

### Slave Structure

Each standard AS-i slave integrates:

- **4 data inputs (D0–D3)** and **4 data outputs** (for V2.0 slaves; B-slaves in V2.1 have 3 outputs because one bit is reserved for the address extension/selection flag).
- **4 parameter bits (P0–P3)** written by the master, used to configure slave behavior.
- **Profile identifiers**: IO code, ID code, extended ID code 1, extended ID code 2, which identify the slave type to the master.
- **Non-volatile address register**: stores the address (0–31).
- **Watchdog**: slaves enter a safe state if no master call is received within roughly 40 ms [Inference: typical value; verify against the specific ASIC].

**Slave Profile Notation**

A profile is written as `S-X.Y.Z`, where:

- `S` = slave type (for example `S-7.A.E` for 4-input/4-output analog slaves in a combined-data-transfer profile)
- `X` = IO configuration
- `Y` = ID code
- `Z` = extended ID code (when applicable)

### Addressing

**Address space**

- Address **0** is reserved as the default address of factory-new slaves (a new slave is delivered with address 0 and must be assigned before use).
- Addresses **1–31** are valid operational addresses on standard networks.
- In extended addressing (V2.1 and later), addresses **1A–31A** and **1B–31B** are available, giving up to 62 slaves. A and B slaves with the same number share the same physical address and are distinguished by a selection bit.

| Mode | Address range | Max slaves |
| --- | --- | --- |
| Standard | 1–31 | 31 |
| Extended (A/B) | 1A–31A, 1B–31B | 62 |
| ASi-5 | Extended range | up to 96 (verify current specification) |

**A/B slave addressing mechanism**

In the extended address mode, the master alternates between A and B slaves sharing an address number on successive cycles. The slave's fourth output bit (D3 on the output side) acts as a selection bit in the master call, so B slaves have only 3 usable output bits. This is why the cycle doubles to 10 ms: each A/B address pair is polled in alternating cycles.

$$T_{\text{cycle}} = (N_{\text{slaves}} + 2) \cdot T_{\text{tx}}$$

where $T_{\text{tx}}$ is the duration of one master-call/slave-response transaction (approximately 150 µs, per the specification's standard timing) and $N_{\text{slaves}}$ is the number of addressed slaves. The additional 2 accounts for the protocol overhead/standby slots. This yields about $(31+2) \cdot 150 \approx 5\ \text{ms}$ for a fully populated standard network [Inference: figures rounded; exact per-call timing is defined in IEC 62026-2].

**Addressing methods**

1. **Handheld addressing unit**: connect the slave to the unit, read its address, write the new address. Used for offline addressing before installation.
2. **Master-based addressing**: the master or PLC tool writes the new address over the bus. Only one slave with address 0 should be present at a time, since the master addresses the slave found at address 0.
3. **Automatic address programming (AAP)**: when a slave fails and is replaced, a factory-new slave (address 0) is connected, and the master automatically assigns it the missing address. This works only if exactly one slave is missing.
4. **Pre-addressing in the engineering phase**: slaves are addressed on a bench before mounting.

**Address programming rules**

- Do not connect two slaves with address 0 simultaneously when using master-based addressing.
- Keep an address table (project documentation); duplicate addresses cause communication errors because two slaves answer the same call.
- After replacement, verify the profile (ID codes) matches the configuration; AAP will not check process semantics.

### Master Configuration Data

The master maintains:

- **LDS (List of Detected Slaves)**: slaves actually detected on the bus.
- **LAS (List of Activated Slaves)**: slaves the master includes in the cyclic data exchange.
- **LPS (List of Permanent Slaves)**: configured (expected) slaves, including their profile data.
- **Configuration Data Image (CDI)**: expected ID codes and IO codes per address.
- **Actual Configuration Data (ACD)**: what the slaves report.
- **Parameter Image (PI)**: parameter bits written to slaves.

**Master operating modes**

| Mode | Behavior |
| --- | --- |
| Offline phase | Initial state; the master resets and initializes. |
| Startup / detection | Master scans all addresses and builds the LDS. |
| Activation | Master activates the slaves in the LPS whose profiles match. |
| Normal operation | Cyclic data exchange and ongoing slave monitoring. |
| Configuration mode | Master lists detected slaves and allows programming the LPS and addresses; slaves are not necessarily in normal operation. |
| Protected mode | Only slaves in the LPS and matching the configuration are activated; mismatches raise a configuration error flag. |

### Protocol Frames

AS-i uses a fixed-length master call and slave response.

**Master call (14 bits)**

| Field | Bits | Purpose |
| --- | --- | --- |
| Start bit (ST) | 1 | Frame start |
| Control bit (CB) | 1 | Distinguishes data/parameter calls from management commands |
| Address (A4–A0) | 5 | Slave address (0–31) |
| Information (I4–I0) | 5 | Data bits (output data or parameter/command) |
| Parity (PB) | 1 | Even parity |
| End bit (EB) | 1 | Frame end |

**Slave response (7 bits)**

| Field | Bits | Purpose |
| --- | --- | --- |
| Start bit | 1 | Frame start |
| Information (I3–I0) | 4 | Input data |
| Parity | 1 | Even parity |
| End bit | 1 | Frame end |

The pause between master call and slave response is 3 to 10 bit times, and the master waits for a response or a timeout before the next call [Inference: bit-time figures quoted from standard timing; verify in the specification].

**Line coding**

- **Alternating Pulse Modulation (APM)** encodes bits as current-shaped pulses converted to voltage pulses by the cable inductance and the supply decoupling network.
- Nominal bit rate is 167 kbit/s.
- Data is transmitted on top of the DC supply without requiring a separate communication wire pair.

**Master call types**

| Call | Purpose |
| --- | --- |
| Data exchange | Write output bits, read input bits |
| Write parameter | Set the 4 parameter bits |
| Read ID / IO code | Retrieve profile information |
| Address assignment | Write a new address to a slave (from address 0 or current address) |
| Reset slave | Return slave to initial state |
| Delete address | Reset the slave address to 0 |

### Analog and Extended Data

- **Multiplexed analog (profile 7.3)**: 16-bit analog values are split into 4-bit nibbles over multiple cycles, increasing effective latency [Inference: update time scales with the number of nibbles and the cycle time].
- **Combined Transaction (V3.0)**: transfers larger data blocks across multiple cycles using a defined handshake.
- **ASi-5**: native support for larger cyclic data blocks (up to 32 bits) and IO-Link integration for parameterization and diagnostics.

### Safety at Work

AS-Interface Safety at Work integrates safety-related devices (emergency stops, light curtains, safety door switches) on the same yellow cable as standard devices.

- Safety slaves transmit a 4-bit code sequence over 8 consecutive cycles, where the master-side **Safety Monitor** evaluates the sequence against an expected pattern.
- Safe and standard slaves share the bus; the **Safety Monitor** acts as a passive listener with its own relays or safe outputs.
- Certification levels: up to SIL 3 (IEC 61508) and PL e / Category 4 (ISO 13849) are commonly cited for the system, depending on device and implementation [Unverified: verify the certified level for each product in its safety manual].
- Safety-related addressing must match the safety configuration in the Safety Monitor; replacement of safe slaves requires a documented code-table teach-in procedure.

### Diagnostics

- **Master flags**: configuration error (CER), peripheral fault (PF), offline status, auto-address enabled, and others are exposed to the PLC through the gateway.
- **Duplicate address detection**: the master flags two slaves at one address through inconsistent responses (implementation-specific).
- **Electrical diagnostics**: dedicated tools measure voltage levels, signal quality, and noise on the AS-i cable [Inference: useful for detecting voltage drop or EMI before failures occur].
- **Slave-level diagnostics**: peripheral fault (PF) bits from slaves with internal monitoring.

### Gateway Integration

AS-i masters typically appear as I/O modules to higher-level controllers:

- **PROFINET, PROFIBUS, EtherNet/IP, Modbus TCP, CANopen, DeviceNet** gateways map the AS-i input/output image into process image bytes.
- Each slave's 4 bits map to a nibble in the image; A/B slave outputs map into separate areas.
- Acyclic services (parameter writes, address assignment, diagnostics) are exposed through command interfaces or web interfaces on the gateway.

### Example

**Example: Small conveyor cell with mixed slaves**

```plaintext
AS-i Network (Standard + Extended addressing)

Address  Device                     Profile         Data
1        Photoelectric sensor       S-0.0 (4 in)    D0 = object present
2        Inductive sensor           S-0.0 (4 in)    D0 = position
3A       Push button module         S-0.0 (in)      D0,D1 = buttons
3B       Indicator lamp module      S-0.0 (out)     D0,D1 = lamps (3 out bits max)
4        Valve block (4 valves)     S-0.0 (4 out)   D0..D3 = valves
5        Analog input (0-10 V)      S-7.3.x         16-bit value in 4 nibbles
```

**Commissioning steps (illustrative)**

1. Connect a factory-new slave (address 0) to the bus.
2. Use the master configuration tool to set it to address 1.
3. Repeat, connecting one new slave at a time, for addresses 2 through 5 (or pre-address with a handheld unit).
4. Enter Configuration mode and read the LDS.
5. Store the actual configuration as the LPS/CDI.
6. Switch to Protected mode.
7. Check the PLC for the configuration error flag = 0.

**Output**

```plaintext
Master status after commissioning:
  LDS: 1, 2, 3A, 3B, 4, 5
  LPS: 1, 2, 3A, 3B, 4, 5
  Mode: Protected
  CER (config error): 0
  Cycle time: about 10 ms (extended addressing active)
```

### PLC Handling (Conceptual Code)

Illustrative structured-text-style logic for reading inputs and monitoring the config error flag. Names are placeholders; vendor function blocks differ.

```plaintext
PROGRAM ASiMonitor
VAR
    photo_sensor   : BOOL;
    valve_cmd      : BOOL;
    cer_flag       : BOOL;
    offline        : BOOL;
END_VAR

photo_sensor := ASi_Image.Slave1.In.D0;
cer_flag     := ASi_Master.Flags.ConfigError;
offline      := ASi_Master.Flags.Offline;

IF cer_flag OR offline THEN
    valve_cmd := FALSE;   // fallback state
    RaiseAlarm('AS-i configuration or communication fault');
ELSE
    valve_cmd := photo_sensor;
END_IF

ASi_Image.Slave4.Out.D0 := valve_cmd;
```

### Comparison with Related Protocols

| Aspect | AS-Interface | IO-Link | CANopen / DeviceNet |
| --- | --- | --- | --- |
| Topology | Free (line, tree, star, ring) | Point-to-point | Bus (trunk/drop) |
| Cabling | Two-wire yellow profile with power | 3/5-wire M12 cable | Shielded twisted pair with power |
| Data per node | 4 bits (ASi-5: up to 32 bits) | Bytes to tens of bytes | Bytes |
| Addressing | Slave address 1–31 (A/B to 62) | Port-based (master port) | Node ID |
| Cycle time | 5 ms / 10 ms | About 0.4 ms and up | Configurable |
| Typical use | Binary devices, simple analog | Smart sensors, parameterization | Complex devices |

### Design Guidelines

- Plan the power budget: sum slave currents and check the AS-i supply capacity; use the black cable for high-current actuators.
- Use a dedicated AS-i power supply with data decoupling, and never a standard 24 V supply.
- Keep address documentation current; label each slave physically with its address.
- Prefer the A/B extended mode only when more than 31 slaves are required, since it doubles the cycle time.
- Use Protected mode in production to detect missing or mismatched slaves.
- Verify the AAP behavior in the commissioning plan; it works only with one failed slave at a time.
- Segment large installations with multiple masters rather than stretching limits.
- Validate cable voltage levels and signal quality after installation.

### Limitations and Caveats

- Data per slave is small (4 bits in classic versions); large data needs ASi-5 or alternative buses.
- Single-master architecture gives no inherent master redundancy; redundancy relies on vendor-specific solutions [Inference].
- Cable length is short relative to some fieldbuses without repeaters.
- Features vary across specification versions and vendors; mixed-version systems need compatibility checks.
- Timing and capacity values are specification-dependent and should be verified against the applicable revision and product datasheets.

**Key Points (Summary)**

- AS-i is a polled single-master, multi-slave bus carrying data and power on a two-wire cable.
- Addresses 1–31 (A/B extended to 62) are stored in slave non-volatile memory; new slaves ship with address 0.
- The master tracks LDS, LAS, LPS, and configuration images and supports Protected mode and automatic address programming.
- Cycle time is 5 ms (standard) or 10 ms (A/B); ASi-5 extends capacity and data width.
- Safety at Work integrates safe devices on the same cable.

**Conclusion**

AS-Interface simplifies device-level wiring by merging power and data on a single, topology-flexible cable and using slave-side addressing with simple master management. Understanding the slave address model (including A/B extension), the master's list structures, and the commissioning and replacement workflows is central to building maintainable installations.

**Related Topics**

- AS-i Safety at Work and Safety Monitor configuration
- ASi-5 and IO-Link integration
- AS-i gateway configuration (PROFINET, EtherNet/IP)
- Alternating Pulse Modulation and line coding
- AS-i power supply and cable design
- Analog profiles and Combined Transaction
- IEC 62026-2 standard structure
- Comparison of device-level buses (IO-Link, CANopen, DeviceNet)