## AS-Interface Safety at Work


### Overview

AS-Interface Safety at Work (ASi Safety) is the functional safety extension of AS-Interface (AS-i), the device-level network standardized in IEC 62026-2. It allows safety-related devices (emergency stop buttons, door interlock switches, light curtains, safety mats, safe outputs) to share the same two-wire yellow AS-i cable with standard (non-safe) sensors and actuators. It follows the **black channel principle**: the transmission medium and standard AS-i components are not assumed to be safe, and safety is achieved by the end nodes (safe slaves and the safety monitor) through a dedicated safety protocol layered above standard AS-i communication.

A refresher on the underlying standard network: AS-i is a single-master, multi-slave, cyclically polled bus. Each slave has an address (1–31, or 1A–31B in extended mode), transfers 4 input bits and 4 output bits per cycle, and the master polls all slaves in a 5 ms (standard) or up to about 10 ms (extended addressing) cycle. ASi Safety reuses these standard data bits to carry a safety code sequence.

**Key Points**

- Safety and standard devices coexist on the same cable, using the same master and gateway, with no separate safety wiring.
- Safety is implemented by the **Safety Monitor** (or safety-capable controller) and the **safe slaves**, not by the standard AS-i master.
- Safe input slaves transmit a **4-bit code sequence over 8 consecutive cycles**; the monitor compares the received sequence against a stored expected sequence.
- The system is commonly certified up to SIL 3 (IEC 61508 / IEC 62061) and PL e, Category 4 (ISO 13849-1), depending on the product and configuration [Unverified: confirm the certified level in each product's safety manual and certificate].
- Safe outputs (ASi Safe Output Modules) are controlled by the monitor through a safe output sequence, and react to loss of communication by switching off.
- Safety Monitors can be stand-alone, or integrated into masters or gateways; newer generations also support safe fieldbus gateways (for example PROFIsafe or CIP Safety) depending on the vendor [Inference: availability is product-specific].

### Safety Concept: Black Channel Principle

The black channel approach treats the entire communication path as potentially faulty. It must be able to detect the following error types:

| Error type | Mitigation in ASi Safety |
| --- | --- |
| Corruption | Code sequence comparison, parity and protocol checks |
| Repetition (stuck data) | Changing code sequence each cycle |
| Deletion / loss | Timeout monitoring by the safety monitor (watchdog) |
| Insertion | Unique slave address and sequence position |
| Incorrect sequence | Fixed cyclic sequence of 8 code words |
| Delay | Response time monitoring, slave-level watchdog |
| Masquerade | Per-slave unique code table |
| Memory / addressing faults | Code table assigned per slave and verified at commissioning |

### Architecture

**Components**

| Component | Function |
| --- | --- |
| AS-i Master | Standard master, handles cyclic exchange; not safety-relevant |
| ASi Safety Monitor | Listens to the safe slaves' responses, evaluates the code sequence, runs the safety logic, drives safe relay or semiconductor outputs |
| Safe Input Slave | Connects a safety sensor (dual-channel), generates the code sequence |
| Safe Output Slave | Receives the safe output code and drives actuators (contactors, valves) |
| Standard Slaves | Non-safe sensors and actuators, sharing the same cable |
| Gateway | Connects the AS-i master to PLC or fieldbus, and optionally transmits safety status as standard information |

```mermaid
flowchart TD
    PLC["PLC / Fieldbus"] --> GW["AS-i Master / Gateway"]
    GW --> CABLE["Yellow AS-i Cable (Data + Power)"]
    CABLE --> SM["ASi Safety Monitor (passive listener)"]
    CABLE --> SI1["Safe Input Slave: E-Stop"]
    CABLE --> SI2["Safe Input Slave: Door Switch"]
    CABLE --> SO1["Safe Output Slave: Contactor"]
    CABLE --> ST1["Standard Slave: Sensor"]
    SM --> REL["Safe Relay / Safe Outputs"]
    SI1 -. "Code sequence" .-> SM
    SI2 -. "Code sequence" .-> SM
```

**Safety Monitor operating principle**

The Safety Monitor is connected to the AS-i cable, but it does not take part in the master-slave protocol. It listens (passively) to the master calls and slave responses. For each configured safe slave, it reads the 4-bit response in each cycle and checks it against the expected code word from its stored table. If the sequence matches, the safety function is considered enabled for that input; if not, the monitor switches its safe outputs off. This design means that the standard master can be replaced or updated without affecting the safety function.

### Safe Input Slaves and Code Sequences

**Code sequence mechanism**

- A safe input slave holds a **code table** of 8 four-bit words, programmed at manufacture (fixed, slave-unique code for dual-channel devices) or taught to the monitor during commissioning.
- In each AS-i cycle, the slave sends one 4-bit word; over 8 cycles, it sends the full sequence.
- When the safety device is actuated (for example, the emergency stop pressed), the slave outputs the **all-zero code** (0000) instead of the sequence. The monitor interprets this as a demand and switches outputs off.
- If a fault occurs (for example, open circuit, cross circuit, or contact discrepancy on the two channels), the slave sends no valid sequence, and the monitor reacts as if a demand had occurred.

$$N_{\text{sequence}} = 8 \ \text{cycles}, \qquad T_{\text{safe-detect}} \approx T_{\text{cycle}} \cdot 8 \ (\text{worst case, sequence detection})$$

[Inference] The approximate detection time above follows from the 8-word sequence length; the actual **safety response time** is defined by the specific monitor and must be taken from the product's manual and calculated for the complete chain (sensor, slave, bus, monitor, output, actuator).

**Dual-channel monitoring**

Dual-channel safety devices (for example, emergency stops with two contacts) connect both channels to the slave. The slave ASIC monitors channel synchronization and discrepancy time, and sends the code sequence only when both channels are in the enabled state and consistent.

**Standard devices with safety characteristics**

- **Two-channel, contact-based devices**: connect through a dedicated safe input module.
- **Electronic safety sensors (OSSD outputs)**: connect through a safe input module supporting OSSD signals.
- **Integrated safe devices**: safety ASIC inside the sensor housing (for example, non-contact door switches with AS-i connection).

### Safe Output Slaves

- Safe output modules contain dual-channel switching elements, typically with force-guided relays or electronic switches, and an internal monitoring circuit.
- The monitor sends a **safe output code sequence** (through the standard output data bits of the slave address), and the module evaluates it.
- If the sequence is interrupted, incorrect, or absent, the module switches off its outputs (de-energized safe state).
- Modules typically provide feedback (for example, external device monitoring/EDM input to verify contactor status) [Inference: feature availability depends on the module].

### Safety Monitor Configuration

Safety Monitors are configured with vendor-specific software (graphical function block editor) on a PC, connected through USB, serial, or Ethernet.

**Typical configuration steps**

1. **Address the slaves**: assign unique AS-i addresses to all safe slaves (standard AS-i addressing procedures apply, including A/B addressing where supported).
2. **Connect the monitor** and open the configuration software.
3. **Define the safe slaves**: choose the device type (for example, dual-channel with discrepancy time, single-channel, coded OSSD).
4. **Teach the code tables**: in teach-in mode, the monitor reads and stores each slave's code sequence, and the user confirms the slave identity (for example, by actuating the device).
5. **Build the safety logic**: combine inputs with function blocks (AND, OR, muting, two-hand control, safe delay, restart logic, etc.).
6. **Assign outputs**: map logic results to relay outputs, semiconductor outputs, or safe output slaves.
7. **Validate and lock**: verify the configuration, compute the configuration checksum, and protect it with a password.
8. **Document and print the report**, including the checksum and the verification log.

**Start and restart behavior**

| Mode | Behavior |
| --- | --- |
| Automatic start | Outputs re-enable automatically when inputs return to the enabled state (only allowed where a risk assessment permits) |
| Monitored start | A reset pulse or button is required before re-enabling outputs |
| Manual start | A manual reset after demand with defined signal edge |

### Response Time Considerations

The total safety response time $T_{\text{resp}}$ for a safety function is the sum of all elements in the chain:

$$T_{\text{resp}} = T_{\text{sensor}} + T_{\text{slave}} + T_{\text{bus}} + T_{\text{monitor}} + T_{\text{output}} + T_{\text{actuator}}$$

where $T_{\text{bus}}$ depends on the AS-i cycle time and the number of cycles the monitor needs to detect a missing code. The monitor's datasheet typically specifies a maximum response time (often quoted in the range of tens of milliseconds for the monitor-plus-bus portion, for example up to about 40 ms) [Unverified: confirm actual values in product documentation, since they vary by device and configuration].

For stopping-distance calculations (ISO 13855), the response time feeds into the minimum safety distance $S$:

$$S = K \cdot T + C$$

where $K$ is the approach speed (for example, 1600 mm/s for hand approach or 2000 mm/s in some cases, depending on the standard version and application), $T$ is the total stopping time (response plus machine stopping time), and $C$ is an additional distance depending on the device and application. Always use the values from the current edition of the standard and the application.

### Example

**Example: Emergency stop and guard door on a conveyor cell**

```plaintext
AS-i network (standard + safety)

Address  Device                         Type                  Function
1        Photoelectric sensor           Standard input        Part present
2        Valve block                    Standard output       Diverter
5        E-Stop pushbutton              Safe input (2-ch)     Emergency stop
6        Guard door switch              Safe input (2-ch)     Door closed
7        Contactor module               Safe output           Motor power off
```

**Safety logic in the monitor (conceptual)**

```plaintext
Inputs:
  ES1  = Slave 5 (E-Stop), discrepancy time 100 ms
  DR1  = Slave 6 (Door), discrepancy time 500 ms
  RST  = Reset button (standard input, monitored)

Logic:
  SAFE_OK = ES1 AND DR1
  ENABLE  = SAFE_OK AND (monitored start via RST)

Outputs:
  Slave 7 (safe output, contactor K1) = ENABLE
  Monitor relay output 1              = ENABLE
```

**Output**

```plaintext
State table (monitor diagnostics)
  E-Stop released, door closed, reset pressed:
     ES1 = 1, DR1 = 1, ENABLE = 1  -> Slave 7 ON
  E-Stop pressed:
     ES1 = 0 (code sequence 0000), ENABLE = 0 -> Slave 7 OFF
  Door opened:
     DR1 = 0, ENABLE = 0 -> Slave 7 OFF, restart requires reset
  Cable break to slave 6:
     DR1 sequence lost (timeout) -> ENABLE = 0 -> Slave 7 OFF
```

### Reading Safety Status in the PLC

The monitor can send non-safe diagnostic information to the PLC through a gateway or through an AS-i diagnostic slave. This is for **visualization and diagnostics only**; it must not be used to implement the safety function itself.

```plaintext
PROGRAM SafetyDiagnostics
VAR
    estop_active : BOOL;
    door_open    : BOOL;
    monitor_ok   : BOOL;
END_VAR

// Diagnostic bits from the monitor (non-safe information)
estop_active := NOT ASi_Image.Monitor.Diag.ES1_Enabled;
door_open    := NOT ASi_Image.Monitor.Diag.DR1_Enabled;
monitor_ok   := ASi_Image.Monitor.Diag.DeviceOK;

IF NOT monitor_ok THEN
    RaiseAlarm('Safety monitor fault');
END_IF

// HMI indication only; machine stop is performed by the safety outputs
HMI.EStopLamp := estop_active;
HMI.DoorLamp  := door_open;
```

Variable names are placeholders; real integrations use vendor-specific diagnostic mappings.

### Diagnostics and Maintenance

- **Monitor diagnostics**: show the state of each safe slave (enabled, demand, fault, missing), discrepancy errors, cross-circuit and sequence errors.
- **Device replacement**: a replaced safe slave has a different code table (or must be re-taught). Many monitors support a **service mode** where a replacement slave's code can be taught after authorization, for example by a password-protected confirmation and function check.
- **Proof tests**: safety devices with limited diagnostic coverage require periodic functional tests (for example, actuating each emergency stop), with intervals defined by the risk assessment and device documentation.
- **Cable and voltage**: standard AS-i checks (supply voltage, signal quality) also apply; poor signal quality leads to nuisance safety shutdowns because missing codes are treated as a demand.
- **Configuration integrity**: store the configuration checksum and protect access (password, physical lock) to prevent unauthorized changes.

### Integration with Safe Fieldbuses

Some safety monitors and gateways expose safety data to a safety PLC through safe fieldbus profiles (for example PROFIsafe over PROFINET, or CIP Safety over EtherNet/IP). In such designs:

- The monitor or gateway acts as a safe device (F-device) toward the safety PLC.
- Safe input states from ASi safe slaves can be mapped into the safety PLC's F-I/O image.
- The safety PLC can command safe output slaves through the monitor or gateway [Inference: architecture and available mappings differ across vendors; consult the product documentation].

### Design Guidelines

- Perform a **risk assessment** (ISO 12100) and determine the required performance level or SIL before selecting devices.
- Use certified components only, and keep configuration software and firmware versions consistent with the certificate.
- Verify that the **complete safety function** (sensor, slave, monitor, output, actuator) achieves the required PL or SIL, including PFH, diagnostic coverage, and common cause failure considerations.
- Keep the AS-i cable signal quality high; do not rely on the bus being error-free, because errors cause safe-state demands and downtime.
- Use separate safety monitors for independent machine zones to limit the impact of a single shutdown and to shorten response times.
- Employ monitored start and external device monitoring (EDM) for contactors where required.
- Document addresses, code table teach-in, discrepancy times, and validation results.
- Validate every safety function after commissioning and after every modification, including failure-injection tests (cable break, discrepancy, short circuit).
- Restrict access to configuration tools and use password protection.

### Limitations and Caveats

- Safety capability depends on certified product combinations; a generic AS-i slave cannot be used for a safety function.
- Shared cable means that cable damage can simultaneously disable standard and safety functions; the safe state is reached, but availability suffers.
- Response times are longer than with hard-wired safety circuits in some configurations, so stopping-distance calculations must use verified values [Inference].
- Extended addressing and larger networks lengthen the cycle time, which influences the bus portion of the response time.
- Feature sets, certification levels, and integrations differ by vendor and generation; verify against the applicable certificates, manuals, and current AS-International specifications.
- ASi-5 safety concepts and their relationship to classic ASi Safety at Work may differ in details; verify against the current specification and product documents [Unverified].

**Key Points (Summary)**

- ASi Safety uses the black channel principle with an 8-cycle, 4-bit code sequence per safe slave.
- The Safety Monitor passively listens, evaluates code sequences, and executes safety logic independent of the standard master.
- Demand, fault, or communication loss all lead to the safe state (all-zero or missing code, outputs off).
- Commissioning involves addressing, code teach-in, logic configuration, checksum protection, and validation.
- Total safety response time must be computed for the whole chain and used for safety distance calculations.

**Conclusion**

AS-Interface Safety at Work merges safety and standard communication on one cable by moving safety responsibility into certified end devices and a dedicated monitor, using coded sequences over an untrusted channel. Sound results depend on correct risk assessment, certified components, careful commissioning and teach-in, verified response times, and disciplined validation and maintenance.

**Related Topics**

- Functional safety standards: IEC 61508, ISO 13849-1, IEC 62061
- Black channel principle and safety communication protocols (PROFIsafe, CIP Safety, FSoE)
- AS-Interface architecture, addressing, and ASi-5
- Safety function blocks: muting, two-hand control, safe delay
- ISO 13855 safety distance calculation
- Safety validation and proof-test planning
- IO-Link Safety
- Safe gateways and safety PLC integration