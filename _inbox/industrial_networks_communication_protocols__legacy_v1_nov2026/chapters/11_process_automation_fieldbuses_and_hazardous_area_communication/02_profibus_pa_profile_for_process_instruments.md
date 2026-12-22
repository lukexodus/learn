## PROFIBUS PA Profile for Process Instruments


### Scope and Terminology

This reference covers the PROFIBUS PA device profile: the standardized data model, block structure, cyclic and acyclic data formats, status handling, device classes, identification, and engineering practice for process instruments such as transmitters, analyzers, and valve positioners.

- **PROFIBUS PA Profile:** A PI (PROFIBUS & PROFINET International) specification that defines a common application-layer behavior for process instruments on PROFIBUS PA. It is commonly published as *Profile for Process Control Devices* (PI order number 3.042). Current versions are generally referred to as **PA Profile 3.x** (for example 3.01 and 3.02). [Unverified: exact version numbers and publication dates differ between sources, so check the current PI catalogue.]
- **Physical Block (PB):** Holds device-wide data (identification, hardware and software revision, write protection, device status).
- **Transducer Block (TB):** Interfaces to the sensor or actuator hardware and converts between raw signals and engineering values.
- **Function Block (FB):** Implements a standardized function. The main types are Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), and Totalizer (TOT).
- **Slot / Index:** The addressing scheme of DPV1 acyclic services. Each block is mapped to a slot, and its parameters are addressed by index.
- **Ident number:** A 16-bit number that identifies the device type. It is either vendor-specific or a **profile ident number**.
- **Profile-specific GSD:** A generic device description based on the profile and not on a vendor's full feature set.
- **Status byte:** A one-byte quality indicator that accompanies each process value in cyclic data.
- **NAMUR NE 107:** A recommendation that classifies device diagnostics into Failure, Function check, Out of specification, and Maintenance required.
- **Mode (target, actual, permitted):** The operating-mode parameters of a block, such as Out of Service (OOS), Manual (MAN), and Automatic (AUTO).

The profile defines behavior at the application layer. The physical layer (MBP, IEC 61158-2) and the data link layer are the same as for other PA devices. The profile numbers, byte layouts, and parameter names below follow common PA Profile practice, but individual devices may implement optional features differently. Always confirm them against the device manual, its GSD file, and its EDD, FDI package, or DTM. Behavior may vary between devices and firmware versions.

---

### Purpose and Position in the Protocol Stack

Without a profile, each manufacturer would define its own data layout, units, status coding, and parameter indices, and instruments could not be exchanged without reengineering. The PA Profile addresses this by standardizing:

- The **block model** (what blocks exist and how they connect).
- The **cyclic data format** (value plus status).
- The **mandatory and optional parameters** of each block, with fixed index positions and data types.
- The **status and diagnostic semantics**.
- The **device classes** (Class A and Class B) with minimum functions.
- The **behavior** for modes, simulation, scaling, alarm limits, and failure handling.

| Layer | Content |
| --- | --- |
| Application / profile | PA Profile (blocks, parameters, status, classes) |
| DP application services | Cyclic `Data_Exchange`, acyclic DPV1 `Read` and `Write`, alarms |
| Data link | PROFIBUS FDL |
| Physical | MBP at 31.25 kbit/s (IEC 61158-2) |

```mermaid
flowchart TD
    A["Process variable"] --> B["Sensor hardware"]
    B --> C["Transducer Block (TB)"]
    C --> D["Function Block (AI)"]
    D --> E["Cyclic data: value + status byte"]
    E --> F["DP master / controller"]
    G["Physical Block (PB)"] -. "device status, write protection" .-> C
    G -. "mode and status inheritance" .-> D
    H["Acyclic DPV1 services"] -. "parameters, calibration, diagnostics" .-> G
    H -.-> C
    H -.-> D
```

---

### Device Classes and Compliance

The profile distinguishes functional levels so that a minimum interoperable set is guaranteed.

| Aspect | Class A | Class B |
| --- | --- | --- |
| Intent | Basic interchangeability at cyclic level | Extended functionality |
| Mandatory parameters | Minimum set | Minimum set plus additional mandatory parameters |
| Optional parameters | Optional features may exist | Broader set expected |
| Typical use | Simple instruments | Full-featured field devices |

[Inference: the exact split of mandatory and optional parameters between the classes depends on the profile version, so read the conformance tables of the profile revision claimed by the device.]

Devices are tested through the PI certification process, which includes protocol, profile conformance, and interoperability checks, and a certified device carries a certificate number that can be verified with PI.

---

### Block Model

#### Overview

A PA device has exactly one Physical Block, one or more Transducer Blocks, and one or more Function Blocks. The data path is:

$$\text{Sensor} \rightarrow \text{TB} \rightarrow \text{FB (AI)} \rightarrow \text{cyclic output}$$

For actuators, the data direction reverses:

$$\text{cyclic input} \rightarrow \text{FB (AO)} \rightarrow \text{TB} \rightarrow \text{Actuator}$$

| Block | Count | Responsibility |
| --- | --- | --- |
| Physical Block | 1 | Device identity and overall status |
| Transducer Block | 1 or more per measurement or actuator channel | Hardware abstraction, calibration, linearization |
| Function Block | 1 or more | Standardized I/O function with scaling, limits, and status |

#### Slot and Index Addressing

Blocks are mapped to slots, and each parameter has a relative index inside its block. A typical device layout:

| Slot (typical) | Block |
| --- | --- |
| 0 | Physical Block, or the device-level block |
| 1 | Function Block 1 (for example AI) |
| 2 | Function Block 2 |
| 3 | Transducer Block 1 |

Slot assignments and the number of blocks differ between devices. The device manual and GSD specify the actual structure. Use the EDD, FDI package, or DTM to browse parameters, and do not assume fixed slot numbers across vendors.

DPV1 services read or write a parameter by slot and index:

- `Read(slot, index, length)` returns the parameter record.
- `Write(slot, index, data)` writes it.

#### Standard Parameter Structure

Each block has parameters defined in a standardized table. Common parameters across blocks are:

| Parameter | Purpose |
| --- | --- |
| `BLOCK_OBJECT` | Describes block type, parent class, and revision |
| `ST_REV` | Static revision counter, incremented when a static parameter changes |
| `TAG_DESC` | Free-text tag description |
| `STRATEGY` | User-defined grouping value |
| `ALERT_KEY` | Identification number for alarm routing, set by the plant |
| `MODE_BLK` | Target, actual, and permitted modes |
| `ALARM_SUM` | Summary of current alarms and their state |

---

### Physical Block

The Physical Block represents the device as a whole.

#### Key Parameters

| Parameter | Content |
| --- | --- |
| `DEVICE_MAN_ID` | Manufacturer identification |
| `DEVICE_ID` | Device identification string |
| `DEVICE_SER_NUM` | Serial number |
| `HARDWARE_REVISION` | Hardware revision |
| `SOFTWARE_REVISION` | Firmware revision |
| `DEVICE_INSTALL_DATE` | Date of installation |
| `IDENT_NUMBER_SELECTOR` | Selects the vendor-specific or profile ident number |
| `FEATURE` / `COND_STATUS_DIAG` | Supported features and diagnostic conditioning options |
| `WRITE_LOCKING` | Software write protection |
| `DIAGNOSIS` / `DIAGNOSIS_EXTENSION` | Bit-coded device diagnostics, with a standard set and manufacturer extensions |
| `DIAGNOSIS_MASK` | Indicates which diagnostic bits the device supports |
| `HW_WRITE_PROTECTION` | State of the hardware write-protect switch |
| `FACTORY_RESET` | Reset parameters to defaults (device specific) |
| `DESCRIPTOR`, `MESSAGE` | Text fields for user annotation |

#### Ident Number Selection

A PA device can operate under different ident numbers, selected through `IDENT_NUMBER_SELECTOR`:

| Setting | Behavior | Typical use |
| --- | --- | --- |
| Manufacturer-specific | The vendor GSD and full feature set apply | Normal operation |
| Profile-specific (for example a transmitter profile ident number) | A generic profile GSD applies, with only profile functions visible in cyclic configuration | Device exchange between vendors, spare-part scenarios |
| Multi-variable profile ident number | Profile GSD for devices with several measured values | Devices with several AI blocks |

The master must be configured with the GSD matching the ident number that the device actually reports. A mismatch produces a parameterization or configuration fault, and the master does not start data exchange.

Profile-specific operation lets a replacement device from another vendor run in the same cyclic configuration, with the cost of reduced vendor-specific functions. After exchange, the vendor GSD can be applied through a planned engineering step.

#### Device Status and Diagnostics

The Physical Block aggregates the device state and exposes it in two ways:

1. In the **cyclic status byte** of the function block outputs (quality and substatus).
2. In the **diagnostic telegram** (standard diagnostic flags and extended diagnostic bytes), which the master can read at any time.

Typical diagnosis bits (names vary slightly by profile version):

- Hardware failure of the electronics.
- Hardware failure of the mechanics.
- Motor temperature too high or electronics temperature too high.
- Memory error.
- Measurement failure.
- Device not initialized.
- Maintenance required or maintenance demanded.
- Function check (local operation or simulation active).
- Out of specification.
- Ident number violation.

With NAMUR NE 107 mapping, these conditions are grouped into four categories.

| NE 107 category | Meaning | Typical cause |
| --- | --- | --- |
| Failure | Output invalid | Sensor break, electronics failure |
| Function check | Output temporarily invalid | Calibration, simulation, local operation |
| Out of specification | Operating outside specified limits | Process temperature above range, sensor drift |
| Maintenance required | Output valid, but wear is detected | Fouling, approaching service interval |

---

### Transducer Block

The Transducer Block hides the details of the measuring principle or actuator so that the Function Block sees a uniform interface.

#### Responsibilities

- Acquire and condition the raw sensor signal.
- Apply calibration, linearization, and compensation (for example temperature compensation).
- Convert to an engineering value with a unit.
- Manage sensor-specific parameters (sensor type, damping, trim values, limits).
- Report sensor status and limit information to the Function Block.

#### Standard and Specific Transducer Blocks

The profile defines standardized transducer block types for common measurement tasks, and vendors may extend them with additional parameters.

| Transducer block family | Typical instruments |
| --- | --- |
| Pressure | Pressure, differential pressure, level via hydrostatic pressure |
| Temperature | RTD and thermocouple transmitters |
| Level | Radar, ultrasonic, and capacitive level devices |
| Flow | Electromagnetic, Coriolis, vortex, and ultrasonic flow meters |
| Actuator | Valve positioners and actuators |
| Analyzer | pH, conductivity, and gas analyzers |

[Inference: the set of standardized transducer blocks and their precise identifiers depend on the profile version and on vendor extensions, so refer to the device documentation.]

#### Calibration Parameters

Typical transducer parameters include:

- Lower and upper sensor limits and the minimum span.
- Calibration points (low trim and high trim) with a calibration date and calibrator information.
- Damping or filter time.
- Zero offset and span trim.
- Engineering unit of the primary value.

Changing calibration parameters through DPV1 can alter the value that reaches the controller, so such changes should be done in a controlled way (for example with the loop in manual mode) and logged.

---

### Function Blocks

#### Analog Input (AI)

The AI block turns the primary value of a transducer block into a scaled, status-qualified value for the controller.

**Processing chain:**

```mermaid
flowchart LR
    TBV["Primary value from Transducer Block"] --> SIM{"Simulation enabled?"}
    SIM -- Yes --> SV["Simulated value and status"]
    SIM -- No --> CH["Channel value"]
    SV --> SC["Scaling: XD_SCALE to OUT_SCALE"]
    CH --> SC
    SC --> LIN["Linearization type: direct, indirect, indirect sq.root"]
    LIN --> FIL["Damping filter (PV_FTIME)"]
    FIL --> LIM["Limit checks and alarms"]
    LIM --> OUT["OUT = value + status"]
```

**Key AI parameters:**

| Parameter | Purpose |
| --- | --- |
| `OUT` | Output value and status (the cyclic value) |
| `PV_SCALE` / `XD_SCALE` | Scale of the transducer value (input range, unit, decimals) |
| `OUT_SCALE` | Scale of the output (output range, unit, decimals) |
| `LIN_TYPE` | Linearization: direct, indirect, or indirect with square root |
| `CHANNEL` | Selects which transducer value feeds this block |
| `PV_FTIME` | Filter time constant for the process value |
| `FSAFE_TYPE` | Fail-safe behavior: use fail-safe value, use last valid value, or use the wrong value with a bad status |
| `FSAFE_VALUE` | Value used when the fail-safe type selects a substitute |
| `ALARM_HYS` | Alarm hysteresis |
| `HI_HI_LIM`, `HI_LIM`, `LO_LO_LIM`, `LO_LIM` | Alarm limits |
| `HI_HI_ALM`, `HI_ALM`, `LO_ALM`, `LO_LO_ALM` | Alarm states |
| `SIMULATE` | Simulation control (enable, simulated value and status) |
| `BATCH` | Batch identification data |

**Scaling.** With `XD_SCALE` (input range) from $x_{lo}$ to $x_{hi}$ and `OUT_SCALE` from $y_{lo}$ to $y_{hi}$, the direct linear conversion is:

$$y = y_{lo} + (x - x_{lo}) \cdot \frac{y_{hi} - y_{lo}}{x_{hi} - x_{lo}}$$

For indirect linearization with square root (typically used for differential-pressure flow measurement), the process value is first normalized and then root-extracted:

$$y = y_{lo} + (y_{hi} - y_{lo}) \cdot \sqrt{\frac{x - x_{lo}}{x_{hi} - x_{lo}}}$$

**Example**

A differential pressure transmitter measures 0 to 250 mbar and the AI block is configured for indirect square root with an output scale of 0 to 100 m³/h. The measured value is 62.5 mbar.

- Normalized input: $\frac{62.5 - 0}{250 - 0} = 0.25$
- Square root: $\sqrt{0.25} = 0.5$
- Output: $0 + 100 \times 0.5 = 50\ \text{m}^3/\text{h}$

**Output**

The AI output is 50 m³/h, although the differential pressure is only 25 % of its span. This nonlinearity is the reason the linearization type must match the measurement principle, and mismatched settings are a common source of wrong flow readings. [Inference: some devices apply low-flow cutoff and other optional functions that change the result near zero, so check the device manual.]

**Fail-safe behavior.** If the transducer reports a bad status or the block is out of service, `FSAFE_TYPE` determines what the output holds:

| Setting | Output behavior |
| --- | --- |
| Use fail-safe value | `OUT` takes `FSAFE_VALUE` with status uncertain (substitute value) |
| Use last usable value | `OUT` holds the last good value with status uncertain (last usable value) |
| Use wrong value | `OUT` takes the actual (invalid) value with status bad |

#### Analog Output (AO)

The AO block receives a setpoint from the controller and hands it to the actuator transducer block.

| Parameter | Purpose |
| --- | --- |
| `SP` | Setpoint received from the controller (cyclic) |
| `OUT` | Value passed to the transducer (after scaling) |
| `READBACK` | Actual position or feedback value returned cyclically |
| `CHECKBACK` | Bit-coded actuator status (for example local override, fail-safe active, travel limit reached) |
| `RCAS_IN`, `RCAS_OUT` | Remote cascade input and output, used with cascaded control |
| `POS_D` | Discrete position feedback, for example open or closed |
| `FSAFE_TIME`, `FSAFE_TYPE`, `FSAFE_VALUE` | Fail-safe configuration when communication is lost |
| `IN_CHANNEL`, `OUT_CHANNEL` | Select feedback and output channels |
| `SP_RATE_UP`, `SP_RATE_DN` | Setpoint rate limits |
| `SP_HI_LIM`, `SP_LO_LIM` | Setpoint limits |

The AO block uses the **mode** to decide the source of the setpoint, as described in the Mode Handling section below.

#### Discrete Input (DI) and Discrete Output (DO)

- **DI** returns a discrete state (for example a limit switch or an alarm contact) with status. The cyclic format is a 1-byte value plus 1 status byte.
- **DO** receives a discrete command (for example open or close or on/off) with status and returns a readback value and a checkback word.

Both blocks share the same status concepts and modes as the analog blocks.

#### Totalizer (TOT)

The Totalizer accumulates a flow rate over time into a volume or mass. It supports a reset function, a preset value, and counting direction. Its cyclic output includes the totalized value and status, and it can be set to hold, count up, or count down.

**Example**

A flow meter delivers 36 m³/h into the totalizer for a continuous 10 minutes.

$$V = \dot{Q} \cdot t = 36\ \frac{\text{m}^3}{\text{h}} \times \frac{10}{60}\ \text{h} = 6\ \text{m}^3$$

**Output**

The totalizer value increases by 6 m³. The totalizer is typically updated at the device's internal execution rate, not at the bus cycle, so the totalized value stays correct even if some cyclic exchanges are missed.

---

### Cyclic Data Format

#### Standard Analog Format

An analog value in cyclic data takes **5 bytes**:

| Byte | Content |
| --- | --- |
| 1 – 4 | Value, 32-bit IEEE 754 single-precision floating point, big-endian |
| 5 | Status byte |

The decoded value is:

$$x = (-1)^{s} \cdot 2^{e - 127} \cdot \left(1 + \frac{m}{2^{23}}\right)$$

Here $s$ is the sign bit, $e$ is the 8-bit exponent field, and $m$ is the 23-bit mantissa field.

**Example**

The bytes `42 48 00 00` followed by status `80` are received.

- 32-bit pattern: `0x42480000` = binary `0 10000100 10010000000000000000000`
- $s = 0$, $e = 132$, $m = 0x480000 = 4718592$
- $x = 2^{132-127} \cdot \left(1 + \frac{4718592}{8388608}\right) = 32 \times 1.5625 = 50.0$

**Output**

The value is 50.0 (in the configured output unit). The status byte `0x80` indicates quality good (non-cascade), with substatus and limits of zero. [Inference: the hexadecimal encoding of the good status is commonly `0x80`, but always decode with the status table of the profile version.]

#### Status Byte Coding

The status byte carries three fields:

| Bits | Field | Meaning |
| --- | --- | --- |
| 7 – 6 | Quality | Bad, Uncertain, or Good |
| 5 – 2 | Substatus | Detail, depends on the quality |
| 1 – 0 | Limits | Not limited, low limited, high limited, or constant |

Quality values:

| Quality bits (7–6) | Meaning |
| --- | --- |
| 00 | Bad |
| 01 | Uncertain |
| 10 | Good (non-cascade) |
| 11 | Good (cascade) |

Limit bits:

| Limit bits (1–0) | Meaning |
| --- | --- |
| 00 | OK (not limited) |
| 01 | Low limited |
| 10 | High limited |
| 11 | Constant |

Representative substatus examples (not exhaustive, since the table is long and depends on the profile version):

| Quality | Substatus example | Meaning |
| --- | --- | --- |
| Bad | Non-specific | No further detail |
| Bad | Device failure | Electronics failure |
| Bad | Sensor failure | Sensor broken or disconnected |
| Bad | Out of service | Block is in OOS mode |
| Uncertain | Last usable value | Value held from earlier |
| Uncertain | Substitute value | Fail-safe or manual substitute |
| Uncertain | Sensor conversion not accurate | Out of range, drift |
| Good | Non-specific | Valid |
| Good | Active advisory alarm | Valid, with a low-priority alarm |
| Good | Active critical alarm | Valid, with a high-priority alarm |
| Good | Maintenance required | Valid, with maintenance demand |
| Good | Initiate fail-safe | Valid, with a request to the control system to go to a safe state |

[Inference: the substatus numbers are assigned in the profile tables, so use the official table for decoding in software.]

**Example**

The status byte `0x4C` (binary `0100 1100`):

- Quality bits 7–6: `01` = Uncertain
- Substatus bits 5–2: `0011` = (in many profile tables) a substitute-value or related uncertain detail
- Limit bits 1–0: `00` = not limited

**Output**

The controller sees an uncertain value. A well-designed control program degrades gracefully, for example by holding the last good output, switching to manual, or raising an operator alert, and does not treat the value as fully trusted. [Inference: substatus meanings depend on the profile table.]

#### Control Logic Guidance

- Always read and evaluate the status byte together with the value.
- Treat Bad as invalid: do not use the value in control calculations and trigger a defined fail-safe or fallback action.
- Treat Uncertain according to a documented plant philosophy (for example continue with warning, or fall back).
- Use the limit bits to detect saturation (for example a valve at its end stop), which supports anti-windup logic.
- Map Good plus maintenance substatus to a maintenance alert, and not to a control action.

---

### Mode Handling

Every block has a `MODE_BLK` parameter with three sub-elements: **Target** (requested mode), **Actual** (current mode), and **Permitted** (modes the block allows).

| Mode | Meaning |
| --- | --- |
| Out of Service (OOS) | Block does not execute, output status is bad (out of service) |
| Manual (MAN) | Output is set manually by the operator or engineering tool |
| Automatic (AUTO) | Normal operation, the block executes its function |
| Cascade (CAS) | Setpoint comes from a cascade input (for AO and control-related blocks) |
| Remote Cascade (RCAS) | Setpoint comes from the remote system (for example the DCS controller) |
| Local Override (LO) | Local fail-safe or override acts (read-only, set by the device) |
| Initialization Manual (IMAN) | Output tracks the downstream block during startup or mode transition |

Mode changes by the user must be within the permitted set. The **actual** mode may differ from the target mode because of conditions in the device (for example a Physical Block in OOS forces dependent blocks to OOS, or a fail-safe event forces Local Override).

**Mode inheritance:** If the Physical Block is out of service, the dependent function blocks cannot run in AUTO. The device state therefore propagates through the block hierarchy.

**Typical sequences:**

1. **Parameterization:** Set the target mode of the block to OOS, write the parameters, set the target back to AUTO. Many static parameters can only be written in OOS or MAN. [Inference: write restrictions depend on the specific parameter and device.]
2. **Commissioning with simulation:** Enable the simulation parameter (and the hardware simulation switch if the device requires it), inject a value with a chosen status, and verify the controller response. Disable simulation afterward.
3. **Loop check:** Put the loop in manual in the control system, then verify the measured value against a calibrator.

---

### Alarms and Events

PA devices use the DPV1 alarm mechanism and block-level alarm parameters.

- **Process alarms:** Limit violations (high-high, high, low, low-low) from the AI block.
- **Diagnostic alarms:** Device-related faults from the Physical Block (for example hardware failure).
- **Update events:** Notification that static parameters changed (the `ST_REV` counter incremented).
- **Status change events:** Notification of a change in quality or in device status, depending on device implementation.

Limit alarms include hysteresis:

$$\text{Alarm set: } x > L_{HI} \qquad \text{Alarm clear: } x < L_{HI} - H$$

where $L_{HI}$ is the high limit and $H$ is the value in `ALARM_HYS`. Hysteresis prevents alarm chatter when the measured value hovers near a limit.

Whether alarms are delivered as DPV1 alarm telegrams or only through diagnostic polling depends on the master and the device. Check the GSD and the master capabilities.

---

### Identification, Maintenance, and Asset Management

#### Identification Data

PA devices store identification data in the Physical Block and, in newer devices, through Identification & Maintenance (I&M) functions. Typical content is manufacturer, device type, serial number, firmware and hardware revision, tag, installation date, and descriptive text.

#### Device Description Technologies

| Technology | Role |
| --- | --- |
| GSD | Cyclic configuration of the device in the DP master or link |
| EDD (Electronic Device Description) | Text-based description of parameters, menus, and methods for engineering tools |
| FDT/DTM | Frame application with device-specific driver, richer user interfaces |
| FDI (Field Device Integration) | Unified package that combines EDD and optional UI plug-in technology, standardized across protocols |
| PDM or similar asset tools | Vendor engineering tools that use EDD, FDI, or DTM |

Asset management tools use acyclic DPV1 access to read diagnostics, trends, and calibration records, and to perform parameterization without interfering with cyclic control.

#### Typical Maintenance Tasks via the Profile

- Reading `DIAGNOSIS` and NE 107 status for health monitoring.
- Checking `ST_REV` to detect unauthorized or unrecorded parameter changes.
- Using `WRITE_LOCKING` and the hardware write-protect to prevent accidental changes.
- Archiving the parameter set at commissioning, so that a replacement device can be restored identically.
- Verifying and recording the calibration date and values.

---

### Engineering Workflow

```mermaid
flowchart TD
    A["1. Select devices and check profile conformance and certification"] --> B["2. Import GSD files into the DP master or DP/PA link"]
    B --> C["3. Assign addresses and select cyclic modules (AI, AO, DI, DO, TOT)"]
    C --> D["4. Map cyclic I/O to controller variables, including status bytes"]
    D --> E["5. Parameterize via EDD, FDI, or DTM: units, ranges, scaling, limits, fail-safe"]
    E --> F["6. Loop checks with simulation or calibrator"]
    F --> G["7. Verify alarms, diagnostics, and fail-safe behavior"]
    G --> H["8. Archive configuration and parameter sets"]
```

#### Step Details

1. **Selection:** Confirm that the device implements the needed transducer and function block types, the profile version, and any required certifications (for example Ex approval, SIL where applicable).
2. **GSD import:** Use the vendor GSD for full function or the profile-specific GSD when interchangeability is the priority. The imported GSD must match the ident number set in the device.
3. **Module selection:** The GSD lists the modules (for example "AI", "AI + TOT", "AO with READBACK and CHECKBACK"). The module order in the configuration determines the order of the cyclic data in the I/O image, and the configuration must match the device's block order.
4. **Mapping:** Create controller data structures that hold the 4-byte float and the status byte for each value. Many controller libraries provide ready-made PA device blocks that decode the value and status.
5. **Parameterization:** Set units, `XD_SCALE`, `OUT_SCALE`, linearization type, damping, alarm limits, and fail-safe settings. For valve positioners, set travel limits, setpoint rates, and the fail-safe position.
6. **Loop check:** Compare the controller value against a reference, for each loop. Use simulation to test the alarm, status, and fail-safe responses.
7. **Verification:** Test the behavior when the device loses communication, as determined by the fail-safe time (`FSAFE_TIME`) in AO blocks, or when the sensor is disconnected.
8. **Archive:** Store the GSD versions, parameter sets, and device revision data as part of the as-built documentation.

#### Cyclic Module Layout Example

A multi-variable flow meter provides two AI blocks (volume flow, temperature) and a totalizer.

| Module order | Content | Cyclic bytes |
| --- | --- | --- |
| 1 | AI (volume flow): value + status | 5 |
| 2 | AI (temperature): value + status | 5 |
| 3 | TOT: totalized value + status | 5 |
| Output (optional) | TOT control byte (reset, preset, mode) | 1 |

Total input 15 bytes and output 1 byte in this example. [Inference: the actual module list and byte counts come from the vendor GSD.]

---

### Device Replacement and Interchangeability

A major benefit of the profile is the ability to replace a device with minimum engineering.

| Scenario | Approach |
| --- | --- |
| Same vendor, same model | Assign the same address, optionally restore the saved parameter set, and verify the ident number and configuration |
| Same vendor, newer revision | Check GSD and firmware compatibility, and check parameter-set transfer |
| Different vendor, same function | Switch the replacement device to the profile ident number, and operate with the profile GSD in the master |
| Permanent change to another vendor's full feature set | Import the new GSD, reconfigure modules, and update the engineering project in a planned change |

**Key Points**

- Profile-specific operation guarantees only the profile functions, and vendor-specific diagnostics and parameters are not available in this mode.
- Scaling, units, and alarm limits are not automatically transferred between vendors, so reparameterize the replacement and verify with a loop check.
- Document the profile ident number and the vendor GSD version for each device type in the plant.
- In hazardous areas, the replacement must carry the same or better Ex approval and be compatible with the segment's FISCO or entity parameters.

---

### Interaction with the Physical Layer and Segment Design

The profile sits above the MBP physical layer, but the two interact in practice.

- **Cycle time:** The number of devices and the cyclic data length per device drive the PA cycle time. Each analog value uses 5 bytes on the PA side plus telegram overhead. Because PA runs at 31.25 kbit/s (32 µs per bit), cycle times are typically in the hundreds of milliseconds for a full segment. [Inference: actual values depend on the coupler or link and on acyclic traffic.]
- **Update rate versus execution rate:** Function blocks execute at a device-internal rate (often tens of milliseconds to a second, depending on the measurement principle). The cyclic value on the bus is the latest available output, so a faster bus cycle does not make the measurement faster than the device's own update.
- **Acyclic traffic:** Heavy acyclic access (for example asset tools reading many parameters) shares bandwidth with cyclic exchange. Plan acyclic activity for non-critical periods on busy segments.
- **Ex segments:** Fewer devices per segment means shorter cycles but more segments, so the profile choices (number of cyclic modules per device) affect segment loading.

**Example**

Each PA device exchanges one AI value, so 5 bytes input. At 31.25 kbit/s, one octet takes $8 \times 32\ \mu s = 256\ \mu s$ of wire time. A rough estimate for the data bytes alone is:

$$T_{data} = 5 \times 256\ \mu s = 1.28\ \text{ms}$$

**Output**

About 1.3 ms per device for the data octets alone. Telegram overhead, preambles, response delays, and master processing add multiples of this, so a design estimate must use the coupler or link vendor's cycle time tables. [Inference]

---

### Safety and Special Considerations

- **Write protection:** Use hardware write protection and `WRITE_LOCKING` after commissioning. This protects against accidental or unauthorized changes of safety-relevant parameters.
- **Simulation risk:** Active simulation produces a plausible-looking value. The status byte and a diagnostic bit indicate simulation, so the control program should alarm when simulation is active in operation.
- **Functional safety:** The standard PA profile is not a safety profile. For safety instrumented functions, PROFIsafe over PA exists in some product lines, or safety-rated devices with their own proof-test procedures are used. Consult the device safety manual and the applicable standards (IEC 61508 and IEC 61511). [Inference: PROFIsafe support on PA depends on the product.]
- **Fail-safe configuration:** For actuators, define the valve's safe position both mechanically (spring return) and in the AO fail-safe parameters.
- **Units:** Verify engineering units explicitly. A unit mismatch between the transmitter and the controller scaling is a common source of commissioning errors.
- **Byte order:** Cyclic floating-point values are big-endian, and some controller platforms need byte swapping when mapping to native variables.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Value is correct but status is bad | Block in OOS, sensor failure, or device failure | Read `MODE_BLK`, Physical Block diagnostics, and transducer status |
| Status uncertain with substitute value | Fail-safe action active, or simulation enabled | Check `FSAFE_TYPE`, simulation parameter, and the cause of the fault |
| Configuration fault at start of data exchange | GSD or module mismatch, or ident number mismatch | Compare the configured modules with the device, and check `IDENT_NUMBER_SELECTOR` |
| Value off by a constant factor | Wrong scaling, unit, or linearization | Review `XD_SCALE`, `OUT_SCALE`, and `LIN_TYPE` |
| Flow reading wrong at low flow | Square root linearization and cutoff behavior | Check linearization and any low-flow cutoff parameter |
| Value nonsense (huge or tiny) | Byte order or wrong data type in controller mapping | Check big-endian float decoding |
| Cannot write a parameter | Block not in OOS or MAN, write lock active, or hardware protection on | Set mode, release `WRITE_LOCKING`, and check the hardware switch |
| Setpoint ignored by actuator | AO block not in AUTO or CAS or RCAS, or local override active | Check actual mode and `CHECKBACK` |
| Alarms never appear in the control system | Alarm routing or masks missing, or `ALERT_KEY` wrong | Check alarm configuration in master and device |
| Different behavior after device exchange | Parameter differences, profile versus vendor mode | Compare parameter sets and verify the ident number mode |
| `ST_REV` increases unexpectedly | Static parameter changed by a tool or operator | Review the change log, and apply write protection |
| Slow response to setpoint change | PA cycle time, rate limits in AO, or valve dynamics | Review `SP_RATE_UP` and `SP_RATE_DN`, and measure the PA cycle |

---

### Best-Practice Checklist

**Key Points**

- Choose devices that conform to a documented PA Profile version, and prefer PI-certified products.
- Decide early between vendor-specific and profile-specific GSD operation for each device type, and keep it consistent.
- Always map and evaluate the status byte together with the value in the control program.
- Select the linearization type and scaling to match the measurement principle, and verify units explicitly.
- Define fail-safe behavior for every AI and AO block, and test it.
- Use the mode concept correctly: parameterize in OOS or MAN, and return to AUTO afterward.
- Treat simulation as a commissioning-only function, and alarm on active simulation.
- Apply hardware and software write protection after commissioning, and watch `ST_REV` for unexpected changes.
- Use EDD, FDI, or DTM packages from the vendor for parameterization and diagnostics, and integrate NE 107 messages into asset management.
- Archive GSD versions, parameter sets, and calibration records.
- Account for the 31.25 kbit/s PA speed when planning devices and cyclic modules per segment.
- Keep the replacement strategy documented, including how profile ident numbers are used.

**Conclusion**

The PROFIBUS PA Profile gives process instruments a common application model: a Physical Block for identity and device health, Transducer Blocks for hardware abstraction, and Function Blocks that deliver values with a standardized status byte. Together with defined modes, fail-safe handling, alarms, and device classes, this model enables vendor-independent cyclic integration, clear diagnostics, and practical device replacement. Reliable use depends on correct GSD and module configuration, consistent scaling and units, disciplined mode and write-protection handling, and control logic that respects the status information delivered with every process value.

**Related Topics**

- PROFIBUS PA and MBP transmission (IEC 61158-2)
- PA device profile versions and PI certification process
- GSD file structure and profile-specific GSDs
- DPV1 acyclic services (Read, Write, alarms) and slot/index addressing
- EDD, FDT/DTM, and FDI device integration technologies
- NAMUR NE 107 diagnostic classification and asset management
- Valve positioner and actuator blocks (AO, DO) in detail
- FISCO, intrinsic safety, and Ex segment design
- PROFIsafe on PA and functional safety (IEC 61508, IEC 61511)
- Ethernet-APL and the PROFINET process device profile (PA Profile for PROFINET)