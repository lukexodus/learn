## FOUNDATION Fieldbus Function Blocks and Control in the Field


### Scope and Terminology

This reference covers the FOUNDATION Fieldbus (FF) H1 user layer: the block model (resource, transducer, and function blocks), standard function block types, block parameters, modes, status propagation, scheduling, field-based control strategies, device descriptions, and engineering and troubleshooting practice.

- **FOUNDATION Fieldbus H1:** The 31.25 kbit/s process-automation fieldbus of the FieldComm Group. It uses the IEC 61158-2 Type 1 physical layer and allows control algorithms to execute inside field devices.
- **User layer:** The FF layer above the application layer. It defines the standardized block model that gives devices from different vendors a common functional interface.
- **Block:** A named software object in a device that has parameters, an algorithm, and a mode. FF defines three block families.
- **Resource Block (RB):** Describes device-wide hardware and firmware characteristics. Each device has exactly one.
- **Transducer Block (TB):** Interfaces to the sensor or actuator hardware and conditions the raw signal.
- **Function Block (FB):** Implements a standardized control or I/O function (AI, AO, PID, and others) that can be linked to other function blocks.
- **Parameter:** A named, typed data item in a block, with a defined index, class (input, output, contained), and access rules.
- **Link (block link):** A connection from a block output parameter to a block input parameter. If both blocks are in the same device, the link is internal. Otherwise it becomes a scheduled publisher/subscriber exchange on the bus.
- **Macrocycle:** The repeating schedule period in which function block execution and scheduled communication are organized.
- **Device Description (DD) / EDDL / FDI package:** Machine-readable descriptions of device parameters, menus, and methods used by host tools.
- **Capabilities file (CFF):** A file describing the block types, counts, and execution capabilities of a device.
- **Control in the Field (CIF):** The practice of running control loops (for example PID) in field devices on the H1 segment instead of in a central controller.
- **Standards and documents:** IEC 61158 (Type 1 user and application layers), IEC 61804 (function blocks for process control and EDDL), and FieldComm Group specifications for function blocks (for example FF-891 and FF-890 series, and the transducer block specifications). [Unverified: specification numbers and revision levels vary by source, so check the current FieldComm Group catalogue.]

Parameter names, block counts, and execution times below follow common FF practice, but individual devices implement options differently. Always confirm them against the device manual, its DD or FDI package, and the capabilities file. Behavior may vary between devices and firmware versions.

---

### Block Model Overview

```mermaid
flowchart TD
    RB["Resource Block (device-wide state)"] -. "mode and status inheritance" .-> TB
    RB -. "mode and status inheritance" .-> FB
    S["Sensor"] --> TB["Transducer Block (signal conditioning, calibration)"]
    TB -- "CHANNEL" --> FB["Function Block (AI)"]
    FB -- "OUT" --> NEXT["Linked block: PID in same or another device"]
    NEXT -- "OUT" --> AO["Function Block (AO)"]
    AO -- "CHANNEL" --> TB2["Transducer Block (actuator)"]
    TB2 --> ACT["Actuator or valve"]
```

| Block family | Count per device | Responsibility |
| --- | --- | --- |
| Resource Block | 1 | Device identity, health, write protection, device-wide mode |
| Transducer Block | 1 or more | Hardware abstraction, calibration, linearization, units |
| Function Block | 1 or more (device-dependent) | Standardized I/O and control functions with linkable inputs and outputs |

Key concepts:

- **Interoperability:** Because function blocks are standardized, a PID block from vendor A can be linked to an AI block from vendor B and an AO block from vendor C.
- **Interchangeability:** A device can be replaced by another vendor's device with the same standard block set, subject to the device's supported options.
- **Distribution of execution:** Each block executes in the device that hosts it, on a schedule derived from the macrocycle.

---

### Resource Block

The Resource Block represents the device as a whole and gates the behavior of every other block.

| Parameter | Purpose |
| --- | --- |
| `MODE_BLK` | Target, actual, and permitted modes of the Resource Block |
| `RS_STATE` | State of the resource state machine (for example online, standby, failure) |
| `DD_RESOURCE`, `MANUFAC_ID`, `DEV_TYPE`, `DEV_REV`, `DD_REV` | Identification of the device type and the DD version |
| `HARD_TYPES` | Types of I/O hardware supported (scalar input, scalar output, discrete input, discrete output) |
| `FEATURES`, `FEATURE_SEL` | Supported and selected optional features (for example reports, fault state, soft write lock) |
| `WRITE_LOCK`, `WRITE_PRI`, `WRITE_ALM` | Software write protection and the related alarm |
| `FAULT_STATE`, `SET_FSTATE`, `CLR_FSTATE` | Fault-state indication and the means to force or clear it |
| `CYCLE_TYPE`, `CYCLE_SEL` | Supported and selected block execution methods (scheduled or completion of block execution) |
| `MIN_CYCLE_T` | Shortest macrocycle the device supports |
| `MEMORY_SIZE`, `NV_CYCLE_T` | Memory size and the interval for non-volatile storage updates |
| `FREE_SPACE`, `FREE_TIME` | Remaining memory and processing capacity as percentages |
| `BLOCK_ERR` | Bit-coded block error summary |
| `ALARM_SUM`, `ACK_OPTION`, `CONFIRM_TIME`, `LIM_NOTIFY`, `MAX_NOTIFY` | Alarm handling configuration |
| `ST_REV` | Static revision counter, incremented when a static parameter changes |
| `TAG_DESC`, `STRATEGY`, `ALERT_KEY` | User annotation, grouping, and alarm routing identification |
| `DEVICE_CERT`, `ITK_VER` | Interoperability test certification information |

**Mode inheritance.** If the Resource Block is Out of Service (OOS), all other blocks in the device are forced to OOS as well, because the device is considered not ready. If the Resource Block reports a fault state, the device can apply fail-safe actions to its output blocks.

**Typical use during commissioning:**

1. Place the Resource Block in OOS before changing device-wide settings.
2. Set `FEATURE_SEL` (for example enable reports and soft write lock).
3. Return the Resource Block to AUTO so the other blocks can run.

---

### Transducer Blocks

The Transducer Block isolates the function blocks from the details of the measuring principle or actuator.

#### Responsibilities

- Acquire and condition the raw hardware signal.
- Apply calibration, linearization, and compensation (for example temperature or static-pressure compensation).
- Convert the result to an engineering value with a unit.
- Report sensor status and limits to the function block.
- Provide diagnostics (sensor failure, out-of-range, drift) that feed status and alarms.

#### Standard and Manufacturer-Specific Transducer Blocks

| Transducer family | Typical instruments |
| --- | --- |
| Pressure | Pressure, differential pressure, level by hydrostatic pressure |
| Temperature | RTD and thermocouple transmitters |
| Flow | Differential-pressure, magnetic, Coriolis, vortex flow meters |
| Level | Radar, ultrasonic, guided-wave radar |
| Valve positioner | Positioners, actuators |
| Analyzer | pH, conductivity, gas analyzers |

[Inference: the set of standardized transducer blocks and their identifiers depends on the specification revision. Many vendors add manufacturer-specific parameters (or whole manufacturer-specific transducer blocks) on top of the standardized core.]

#### Connection to Function Blocks

The function block's `CHANNEL` parameter selects which transducer output (or input) it uses. A multi-variable device (for example a flow meter with volume flow, temperature, and density) has several transducer channels, and each AI block selects one.

**Typical transducer-level parameters:**

- Sensor range limits and the minimum span.
- Calibration points and calibration date.
- Damping or filter time.
- Engineering unit of the primary value.
- Sensor type and connection (for example 2-wire, 3-wire, or 4-wire RTD).

Changes to calibration or sensor type affect what reaches the control loop, so they should be made with the loop in manual or the block in OOS, and logged.

---

### Function Block Fundamentals

#### Common Parameters

Every function block carries a standard set of parameters.

| Parameter | Purpose |
| --- | --- |
| `ST_REV` | Static revision, incremented on changes to static parameters |
| `TAG_DESC` | User-defined description |
| `STRATEGY` | User-defined grouping value |
| `ALERT_KEY` | Alarm routing identifier (1 – 255) |
| `MODE_BLK` | Target, actual, permitted, and normal modes |
| `BLOCK_ERR` | Bit-coded block error summary |
| `BLOCK_ALM` | Block alarm (configuration or hardware conditions) |

#### Parameter Classes

| Class | Description | Typical behavior |
| --- | --- | --- |
| Input | Receives data from another block via a link | Value and status arrive from the linked output |
| Output | Produces data for other blocks | Value and status are published or passed internally |
| Contained | Configuration or internal data | Written by the engineering tool or operator |
| Static / dynamic / non-volatile | Storage and change-tracking class | Static parameters increment `ST_REV` when changed |

#### Value and Status Pair

Block input and output parameters are **DS-65** structures (value plus status). In common FF implementations, this is a floating-point value with a one-byte status. [Inference: the exact structure name and layout are defined in the FF specification, so check the specification for byte-level decoding.]

The **status byte** carries three fields:

| Bits | Field | Meaning |
| --- | --- | --- |
| 7 – 6 | Quality | Bad, Uncertain, Good (non-cascade), Good (cascade) |
| 5 – 2 | Substatus | Detail, depends on the quality |
| 1 – 0 | Limits | Not limited, low limited, high limited, constant |

Representative substatus examples (not exhaustive):

| Quality | Substatus example | Meaning |
| --- | --- | --- |
| Bad | Non-specific | No further detail |
| Bad | Device failure | Electronics failure |
| Bad | Sensor failure | Sensor broken or disconnected |
| Bad | Out of service | Block in OOS mode |
| Bad | Not connected | Input link missing or broken |
| Uncertain | Last usable value | Value held from earlier |
| Uncertain | Substitute | Fail-safe or manual substitute |
| Uncertain | Sensor conversion not accurate | Out of range, drift |
| Good (non-cascade) | Non-specific | Valid |
| Good (cascade) | Initialization acknowledge | Cascade handshake |
| Good (cascade) | Initialization request | Cascade handshake |
| Good (cascade) | Not invited | Downstream block is not accepting the setpoint |
| Good (cascade) | Do not select | Downstream block cannot be selected |
| Good (cascade) | Local override | Downstream block has been overridden locally |
| Good (cascade) | Fault state active | Downstream block is in a fault state |

[Inference: the substatus codes are assigned in the specification tables. Use the official table when decoding in software.]

Status information travels with the value through every link, so a downstream block always knows the quality of the data it receives and whether a downstream block is ready for cascade control.

---

### Mode Handling

Each block has a `MODE_BLK` parameter with four sub-elements.

| Sub-element | Meaning |
| --- | --- |
| Target | The mode requested by the user or system |
| Actual | The mode the block is really operating in |
| Permitted | The set of modes the block allows |
| Normal | The mode the block is normally expected to be in (used for alarming deviations) |

#### Mode Definitions

| Mode | Abbreviation | Meaning |
| --- | --- | --- |
| Out of Service | OOS | Block does not execute, outputs have bad status (out of service), and the block can be configured |
| Initialization Manual | IMAN | Output follows the downstream block during startup or a mode transition (cascade initialization) |
| Local Override | LO | A fail-safe or local condition forces the output, and the mode is set by the block, not by the user |
| Manual | MAN | The output is written directly by an operator or tool |
| Automatic | AUTO | The block runs with its local setpoint |
| Cascade | CAS | The setpoint comes from a linked cascade input (`CAS_IN`) |
| Remote Output | ROUT | The output is written remotely, for example by a host |
| Remote Cascade | RCAS | The setpoint is written remotely by a host through the `RCAS_IN` parameter |

The actual mode can differ from the target mode, and the common reasons are:

- The Resource Block is OOS, so every block is forced to OOS.
- An input has bad status, so a PID cannot remain in CAS or AUTO.
- A downstream block is not ready for cascade (not invited), so the upstream block falls back.
- Fault state is active on an output block, so it enters local override or applies its fault action.

#### Mode Rules

- Static configuration parameters generally can only be written in **OOS** (and some in MAN). [Inference: write restrictions depend on the parameter and the device.]
- A user can only select a target mode that is in the permitted set.
- For a safe commissioning workflow, set the target mode of the block to OOS, write parameters, then restore the previous target mode.

**Typical sequence for a loop change:**

1. Put the PID in MAN so the valve holds its position.
2. Set the PID target mode to OOS if static parameters need editing.
3. Edit parameters (tuning, limits, scaling).
4. Return the PID to MAN, check the output, then AUTO or CAS (with bumpless transfer).

---

### Standard Function Block Types

FF defines standard function block sets. The most commonly used are listed below.

#### Basic Set (Fieldbus Foundation Specification)

| Block | Name | Typical use |
| --- | --- | --- |
| AI | Analog Input | Transmitter measurement with scaling and alarms |
| AO | Analog Output | Valve or actuator command with readback |
| DI | Discrete Input | Switches and status inputs |
| DO | Discrete Output | On/off devices |
| PID | Proportional-Integral-Derivative | Closed-loop control |
| MAI | Multiple Analog Input | Several analog values from one block (for example a multivariable device) |
| MAO | Multiple Analog Output | Several analog outputs |
| MDI | Multiple Discrete Input | Several discrete inputs |
| MDO | Multiple Discrete Output | Several discrete outputs |
| BG | Bias/Gain station | Bias and gain on a signal (for example ratio or feed-forward trim) |
| RA | Ratio | Ratio control of a controlled variable to a wild variable |
| CS | Control Selector | Select among control outputs (override and constraint control) |
| SPG | Setpoint Ramp Generator | Setpoint ramp and soak profiles |
| MC | Manual Loader | Operator manual output station |
| OS | Output Splitter | Split one controller output to two actuators (split range) |
| IS | Input Selector | Select among up to four inputs (for example median, high, low, or average) |
| AR | Arithmetic | General arithmetic functions on inputs |
| CHAR | Signal Characterizer | Curve-based input/output characterization |
| LLAG | Lead/Lag | Dynamic compensation |
| SPLT | Splitter | Alternative splitter function |
| DEAD | Dead Time | Delay compensation |
| INT | Integrator | Totalization of rates |
| TIMER, ALM (analog and discrete alarm blocks), and others | Supporting functions | Timing and alarm handling |

[Inference: the exact list of standardized and optional blocks depends on the specification revision. Devices usually implement only a subset, and counts and execution times are stated in the device's capabilities file.]

#### Block Counts and Execution Capability

Field devices have limited processing capacity. A typical transmitter might offer 2 to 5 AI blocks and 1 PID block. A valve positioner might offer an AO block, a PID block, and a few auxiliary blocks. Hosts and linking devices often provide a broader set. Always check the capabilities file for instantiable block types, maximum counts, and execution times.

---

### Analog Input (AI) Block

The AI block turns a transducer value into a scaled, status-qualified, alarm-checked output.

```mermaid
flowchart LR
    CH["Transducer value (CHANNEL)"] --> SIM{"SIMULATE enabled?"}
    SIM -- Yes --> SV["Simulated value and status"]
    SIM -- No --> V["Transducer value and status"]
    SV --> XD["Scale: XD_SCALE to OUT_SCALE (by L_TYPE)"]
    V --> XD
    XD --> FIL["Damping filter (PV_FTIME)"]
    FIL --> LC["Low cutoff (optional)"]
    LC --> AL["Limit alarms with hysteresis"]
    AL --> OUT["OUT: value + status"]
```

| Parameter | Purpose |
| --- | --- |
| `OUT` | Block output (value and status) |
| `PV` | Process value after conversion and filtering, before output mode selection |
| `CHANNEL` | Selects the transducer output used as input |
| `XD_SCALE` | Scale of the transducer value (range, unit, decimal places) |
| `OUT_SCALE` | Scale of the block output |
| `L_TYPE` | Linearization type: direct, indirect, or indirect square root |
| `PV_FTIME` | Time constant of the PV damping filter |
| `LOW_CUT` | Low-flow cutoff (applies with the square root type) |
| `FSAFE_TYPE`, `FSAFE_VAL` | Behavior when an input fault or fault state occurs |
| `SIMULATE` | Simulation of the input value and status |
| `IO_OPTS`, `STATUS_OPTS` | Options such as low cutoff and the handling of uncertain status |
| `HI_HI_LIM`, `HI_LIM`, `LO_LO_LIM`, `LO_LIM`, `ALARM_HYS` | Alarm limits and hysteresis |
| `HI_HI_ALM`, `HI_ALM`, `LO_ALM`, `LO_LO_ALM` | Alarm states |
| `HI_HI_PRI` and related | Alarm priorities |

**Scaling.** With `XD_SCALE` from $x_{lo}$ to $x_{hi}$ and `OUT_SCALE` from $y_{lo}$ to $y_{hi}$, direct linearization gives:

$$y = y_{lo} + (x - x_{lo}) \cdot \frac{y_{hi} - y_{lo}}{x_{hi} - x_{lo}}$$

Indirect square-root linearization (typical for differential-pressure flow) gives:

$$y = y_{lo} + (y_{hi} - y_{lo}) \cdot \sqrt{\frac{x - x_{lo}}{x_{hi} - x_{lo}}}$$

**Example**

A differential pressure transmitter measures 0 to 400 mbar, and the AI block uses indirect square root with `OUT_SCALE` of 0 to 120 m³/h. The input is 100 mbar.

- Normalized input: $\frac{100 - 0}{400 - 0} = 0.25$
- Square root: $\sqrt{0.25} = 0.5$
- Output: $0 + 120 \times 0.5 = 60\ \text{m}^3/\text{h}$

**Output**

The AI output is 60 m³/h even though the differential pressure is only 25 % of the span. This nonlinearity is why the linearization type must match the measurement principle. With `LOW_CUT` enabled, the output near zero flow is forced to zero below a set threshold, which prevents noise from appearing as flow. [Inference: details of the low-cutoff behavior differ between devices.]

**Filter.** A first-order damping filter with time constant $\tau$ (set by `PV_FTIME`) and execution period $T_s$ behaves approximately as:

$$y_n = y_{n-1} + \frac{T_s}{\tau + T_s}\,(x_n - y_{n-1})$$

A larger $\tau$ smooths noise and slows the response. Because the filter sits in the loop, it should be considered together with the PID tuning.

**Alarm hysteresis.**

$$\text{Alarm set: } y > L_{HI} \qquad \text{Alarm clear: } y < L_{HI} - H$$

where $L_{HI}$ is the high limit and $H$ is the value of `ALARM_HYS` (expressed as a percentage of the output span in the standard definition). [Inference: confirm the hysteresis unit in the device documentation.]

**Fail-safe behavior.** `FSAFE_TYPE` determines what the output does when the input status is bad.

| Setting | Output behavior |
| --- | --- |
| Use fail-safe value | `OUT` takes `FSAFE_VAL` with uncertain status (substitute) |
| Use last usable value | `OUT` holds the last good value with uncertain status |
| Use wrong value | `OUT` follows the invalid value with bad status |

---

### Analog Output (AO) Block

The AO block receives a setpoint (from a controller or an operator) and drives the actuator transducer block. It returns a readback of the actual position.

| Parameter | Purpose |
| --- | --- |
| `SP` | Setpoint |
| `OUT` | Output value passed to the transducer |
| `PV` | Process value derived from the readback, in the `PV_SCALE` |
| `READBACK` | Actual actuator position (value and status) |
| `CAS_IN` | Cascade input from an upstream block (for example PID `OUT`) |
| `BKCAL_OUT` | Back-calculation output toward the upstream block, used for bumpless transfer and anti-windup |
| `RCAS_IN`, `RCAS_OUT` | Remote cascade setpoint in and readback out, for host control |
| `ROUT_IN`, `ROUT_OUT` | Remote output in and out |
| `PV_SCALE`, `XD_SCALE` | Scales for the process value and for the actuator transducer value |
| `IO_OPTS` | Options such as setpoint tracking, fault state to value, and increase-to-close |
| `SHED_OPT` | Behavior when the remote cascade or remote output connection is lost |
| `FSTATE_TIME`, `FSTATE_VAL` | Fault-state delay and the value applied |
| `SP_RATE_UP`, `SP_RATE_DN`, `SP_HI_LIM`, `SP_LO_LIM` | Setpoint rate and range limits |
| `CHANNEL` | Selects the actuator transducer channel |

**BKCAL (back calculation).** The AO block's `BKCAL_OUT` tells the upstream PID the actual position or the limit state of the valve, and the PID uses this to initialize in manual and to avoid integral windup. This is the heart of bumpless, status-aware cascade control on FF.

**Fault state.** If the fault state is active (because of loss of communication or because `SET_FSTATE` was written), the AO block moves to the configured fault-state value after `FSTATE_TIME`, or it holds the last value, depending on `IO_OPTS`. The valve's own mechanical failure action (spring return) remains the ultimate safe action.

---

### Discrete Input (DI) and Discrete Output (DO)

- **DI** reads a discrete signal from a transducer channel (for example a limit switch or a vibration alarm) and provides it as a status-qualified discrete value (`OUT_D`). It offers inversion (`INVERT` in `IO_OPTS`), an output filter time (`PV_FTIME`), and a discrete alarm (`DISC_LIM`, `DISC_PRI`).
- **DO** takes a discrete setpoint (`SP_D`) from a cascade input (`CAS_IN_D`) or an operator and writes it to a discrete transducer channel, with a readback (`READBACK_D`) and a fault-state behavior (`FSTATE_TIME`, `FSTATE_VAL_D`).

Both blocks use the same mode and status concepts as the analog blocks.

---

### PID Block

The PID block is the core of control in the field. The standard block offers several options for the control algorithm, setpoint handling, feed-forward, and cascade initialization.

#### Block Diagram

```mermaid
flowchart LR
    IN["IN (process variable)"] --> PVF["PV filter (PV_FTIME)"]
    PVF --> ERR["Error calculation (SP - PV)"]
    SPIN["SP (from CAS_IN, RCAS_IN, or local)"] --> SPR["Setpoint rate and limits"]
    SPR --> ERR
    ERR --> ALG["PID algorithm (GAIN, RESET, RATE)"]
    FF["FF_VAL (feed-forward)"] --> FFS["Feed-forward scale and gain"]
    FFS --> SUM["Sum"]
    ALG --> SUM
    SUM --> OL["Output limits and rate"]
    OL --> OUT["OUT"]
    BK["BKCAL_IN (from downstream block)"] --> OL
    OL --> BKO["BKCAL_OUT (to upstream block)"]
```

#### Key Parameters

| Parameter | Purpose |
| --- | --- |
| `SP` | Working setpoint |
| `PV` | Process variable after filtering |
| `OUT` | Controller output |
| `IN` | Process variable input (from an AI block) |
| `CAS_IN` | Cascade setpoint input |
| `BKCAL_IN` | Back-calculation input from the downstream block |
| `BKCAL_OUT` | Back-calculation output to the upstream block |
| `FF_VAL` | Feed-forward input value |
| `RCAS_IN`, `RCAS_OUT`, `ROUT_IN`, `ROUT_OUT` | Remote cascade and remote output, with the host |
| `TRK_IN_D`, `TRK_VAL` | Output tracking (external track switch and track value) |
| `GAIN` | Proportional gain |
| `RESET` | Integral time (in seconds per repeat) |
| `RATE` | Derivative time (in seconds) |
| `PV_SCALE`, `OUT_SCALE` | Scales for process value and output |
| `SP_HI_LIM`, `SP_LO_LIM`, `SP_RATE_UP`, `SP_RATE_DN` | Setpoint limits and ramp rates |
| `OUT_HI_LIM`, `OUT_LO_LIM` | Output limits |
| `BAL_TIME` | Time over which the integral term is balanced when changing modes |
| `BYPASS` | Bypass the algorithm and pass the setpoint to the output |
| `SHED_OPT` | Behavior on loss of remote cascade |
| `CONTROL_OPTS`, `STATUS_OPTS` | Options (direct acting, PV for BKCAL, track enable, and others) |
| `FF_SCALE`, `FF_GAIN` | Feed-forward scale and gain |
| `HI_HI_LIM`, `HI_LIM`, `LO_LIM`, `LO_LO_LIM`, `DV_HI_LIM`, `DV_LO_LIM` | PV and deviation alarm limits |

#### Algorithm

A typical interpretation of the FF PID uses the error $e = SP - PV$ (reverse acting) or $e = PV - SP$ (direct acting, selected with `CONTROL_OPTS`). In the Laplace domain, an ideal form is:

$$U(s) = K_c \left( 1 + \frac{1}{T_i s} + T_d s \right) E(s) + FF$$

with $K_c$ = `GAIN`, $T_i$ = `RESET`, and $T_d$ = `RATE`. Most implementations apply derivative action to the PV only (not the setpoint) to avoid derivative kick, and they filter the derivative term. [Inference: the exact algorithm structure (for example whether proportional action also applies to PV only) is implementation-dependent, so check the device documentation before transferring tuning values between vendors.]

A discrete (positional) approximation at execution period $T_s$ is:

$$u_n = K_c \left[ e_n + \frac{T_s}{T_i}\sum_{k=0}^{n} e_k + \frac{T_d}{T_s}(e_n - e_{n-1}) \right]$$

**Example: P and I contribution**

A flow loop has `GAIN = 0.8`, `RESET = 20 s`, and `RATE = 0`. The PID executes every $T_s = 0.5\ \text{s}$. A setpoint step creates a constant error of 10 % of the span.

- Proportional contribution: $K_c \cdot e = 0.8 \times 10 = 8\ \%$
- Integral rate: $\frac{K_c \, e}{T_i} = \frac{0.8 \times 10}{20} = 0.4\ \%/\text{s}$
- After 5 s of constant error: integral contribution $\approx 0.4 \times 5 = 2\ \%$, so output change $\approx 8 + 2 = 10\ \%$

**Output**

The controller output moves 8 % immediately, then ramps at 0.4 % per second while the error persists. In practice the error falls as the loop responds, so the integral term settles at the value that holds the valve at the new position. [Inference: this is an idealized open-loop illustration.]

#### Setpoint Handling and Cascade

- **Setpoint source:** `SP` comes from the operator in AUTO, from `CAS_IN` in CAS, or from the host through `RCAS_IN` in RCAS.
- **Setpoint tracking:** Options in `CONTROL_OPTS` allow the setpoint to track the PV in MAN, so the transfer to AUTO is bumpless.
- **Rate and limits:** `SP_RATE_UP` and `SP_RATE_DN` limit how fast the setpoint can change, and `SP_HI_LIM` and `SP_LO_LIM` clamp it.

**Cascade initialization (bumpless startup).** In a cascade (master PID feeding the setpoint of a slave PID), the slave's `BKCAL_OUT` returns to the master's `BKCAL_IN`. When the slave is not in CAS (for example in MAN), its back-calculation signals "not invited" via the status. The master then enters IMAN and tracks the slave's setpoint. When the slave returns to CAS, a handshake (initialization request and acknowledge in the status substatus) completes the transfer without a bump.

```mermaid
sequenceDiagram
    participant M as Master PID
    participant S as Slave PID
    participant V as AO (valve)
    Note over S: Slave in MAN, master in IMAN
    S-->>M: BKCAL_OUT (status: not invited)
    M->>M: Track slave SP, OUT follows BKCAL
    Note over S: Operator selects CAS
    S-->>M: BKCAL_OUT (status: initialization request)
    M->>S: OUT (status: initialization acknowledge)
    Note over M,S: Master AUTO, slave CAS, no output bump
    S->>V: OUT to AO CAS_IN
    V-->>S: BKCAL_OUT (valve position and limits)
```

#### Anti-Windup and Limit Handling

When the downstream block (AO) reaches a limit (for example the valve is fully closed), its `BKCAL_OUT` status carries the **limit** bits (low limited, high limited). The PID reads these through `BKCAL_IN` and stops integrating in the limited direction, which prevents integral windup. This works automatically across devices because the limit information travels with the status, which is a design advantage over analog control where windup protection must be configured separately.

#### Feed-Forward

`FF_VAL` accepts a disturbance measurement. It is scaled by `FF_SCALE` and multiplied by `FF_GAIN`, then added to the PID output. This reduces the effect of measurable disturbances (for example a flow demand change) before the feedback loop reacts.

#### Tracking and Bypass

- **Output tracking** (`TRK_IN_D` and `TRK_VAL`) forces the output to follow a tracking value when the track switch is active, often used for startup sequences or interlocks.
- **Bypass** passes the setpoint directly to the output scaled to the output range, which is used in override and ratio schemes.

#### Tuning Considerations

- Tuning values depend on the **execution period** of the PID and the **macrocycle timing** of the whole loop (AI to PID to AO), because the total loop dead time includes block execution, communication, and any actuator response.
- Use the same time units and scaling conventions throughout. In FF, `RESET` is an integral time (seconds per repeat), and some other systems use repeats per minute, so conversion is needed when migrating tuning from another system.
- Test the tuning through the entire operating range, and verify bumpless transfer between modes.

---

### Other Useful Function Blocks

#### Input Selector (IS)

Selects among up to four inputs, with modes such as first good, minimum, maximum, middle (median), or average. A frequent use is a **2-out-of-3 median selection** of three redundant transmitters for a robust process value.

**Example**

Three pressure transmitters report 10.2, 10.3, and 14.9 bar (the third has failed high). Median selection returns:

$$\text{median}(10.2,\ 10.3,\ 14.9) = 10.3\ \text{bar}$$

**Output**

The faulty reading is ignored automatically, and the selected value (10.3 bar) is passed on with good status. A mismatch between inputs can be alarmed using the block's disable and diagnostic features. [Inference: this applies to median selection and not to the average, where a failed input would pull the result.]

#### Output Splitter (OS)

Splits one controller output into two outputs for split-range control (for example a heating valve and a cooling valve, or two valves of different sizes). Break points are set with `IN_ARRAY` and `OUT_ARRAY` parameters. [Inference: parameter names vary between implementations.]

#### Ratio (RA) and Bias/Gain (BG)

- **RA** maintains a ratio between a controlled flow and a wild flow (for example fuel to air).
- **BG** adds a bias and gain to a signal, used for trimming and feed-forward conditioning.

#### Control Selector (CS)

Chooses among two or three controller outputs (high or low select), used for **override or constraint control** (for example a pressure controller overriding a flow controller to protect equipment).

#### Arithmetic (AR), Characterizer (CHAR), Lead/Lag (LLAG), Dead Time (DEAD), Integrator (INT)

- **AR** performs configured arithmetic functions such as flow compensation with inputs for pressure and temperature.
- **CHAR** applies a curve defined by up to 21 points, for linearizing a nonlinear measurement or valve characteristic. [Inference: the point count depends on the implementation.]
- **LLAG** provides dynamic compensation for feed-forward signals.
- **DEAD** adds a delay.
- **INT** integrates a rate over time (for example totalizing flow) and offers reset and preset functions.

---

### Control in the Field: Architectures

#### Placement of Function Blocks

Function blocks can live in the transmitter, the valve positioner, or the host (controller or linking device). The placement decides whether a loop is fully field-based or depends on the host.

| Architecture | AI | PID | AO | Bus traffic | Remarks |
| --- | --- | --- | --- | --- | --- |
| Host-based control | In transmitter | In host | In positioner | AI to host, host to AO (two publications per loop) | Familiar, central, host dependent |
| Control in the positioner | In transmitter | In positioner | In positioner | AI to positioner (one publication per loop) | Fewer bus transactions, PID next to the valve |
| Control in the transmitter | In transmitter | In transmitter | In positioner | PID output to AO (one publication per loop) | PID next to the measurement |
| Cascade in the field | Several transmitters | Master and slave PIDs in devices | In positioner | Reduced traffic, as blocks in the same device exchange data internally | More engineering to manage |

```mermaid
flowchart LR
    subgraph T["Transmitter FT-101"]
        AI1["AI"]
    end
    subgraph P["Positioner FV-101"]
        PID1["PID"]
        AO1["AO"]
    end
    AI1 -- "scheduled publication (CD)" --> PID1
    PID1 -- "internal link, no bus traffic" --> AO1
    HOST["Host: operator setpoint, monitoring"] -. "acyclic or RCAS" .-> PID1
```

#### Why Control in the Field

| Benefit | Explanation |
| --- | --- |
| Reduced bus traffic | Blocks in the same device exchange data internally, which lowers scheduled load |
| Faster, more deterministic loops | Fewer communication hops, and execution is coordinated by the macrocycle |
| Autonomy | A segment can continue operating its loops if the host or the host interface is lost, provided a backup LAS exists and fail-safe settings allow it |
| Fewer failure points | Less dependence on controller I/O cards and cabling |
| Reduced hardware | Fewer controller I/O channels per loop |
| Better diagnostics | Status and limit information flows through the loop, including from the final control element |

#### Limitations and Considerations

| Consideration | Explanation |
| --- | --- |
| Device processing capacity | Field devices have limited block counts and execution speed |
| Maintainability | Loops spread across devices need consistent documentation and tools, and device replacement needs the block configuration restored |
| Loop visibility | Operators and engineers need host-level displays of field-based loops (through the host's block and status access) |
| Complexity | Complex strategies are easier to maintain in a controller |
| Safety | Standard FF control is not a safety function. Safety instrumented functions use separate certified devices and logic solvers per IEC 61511 |
| Upgrade and tuning workflow | Tuning changes need access to the device through the host or a configuration tool |
| Interoperability limits | Optional features differ, so mixed-vendor loops need verification |

[Inference: the right split between field-based and host-based control depends on the plant's philosophy, device capabilities, and the system vendor's tools.]

#### Host Interaction: RCAS and ROUT

A host can write setpoints or outputs to a field block through **remote cascade (RCAS)** or **remote output (ROUT)**. This allows advanced control in the host, such as model predictive control, to manipulate field PID setpoints while the basic loop remains in the field. The block monitors the host's updates, and `SHED_OPT` defines what happens if the updates stop (for example fall back to AUTO, hold, or move to a defined mode). This provides a safe degradation path.

---

### Scheduling Function Block Execution

Function block execution is **time-synchronized** with scheduled communication through the link schedule.

- The engineering tool assigns each block a **start time** (offset) within the **macrocycle**, based on block execution durations and data dependencies.
- A publisher block's output is communicated by a Compel Data (CD) from the Link Active Scheduler at an offset **after** the block finishes and **before** the subscribing block starts.
- Blocks in the same device that feed each other are scheduled back to back with no communication in between.

```mermaid
gantt
    title Loop timing in a 1000 ms macrocycle (times in ms)
    dateFormat  X
    axisFormat %L
    section Transmitter (AI)
    AI execution            :a1, 0, 30
    section Bus
    CD and data AI to PID   :c1, 30, 60
    section Positioner (PID, AO)
    PID execution           :b1, 60, 110
    AO execution            :b2, 110, 140
    section Bus
    Unscheduled traffic     :u1, 140, 1000
```

**Loop latency.** The delay from measurement to valve action in a field-based loop is roughly:

$$T_{loop} \approx T_{AI} + T_{comm} + T_{PID} + T_{AO} + T_{transducer}$$

**Example**

From the Gantt layout above: AI finishes at 30 ms, the communication (CD plus data) ends at 60 ms, the PID runs 60 – 110 ms, and the AO ends at 140 ms.

$$T_{loop} = 140\ \text{ms}$$

With the macrocycle period of 1000 ms, the loop executes once per second, so the measurement-to-actuator delay is 140 ms and the **update period** is 1000 ms. A faster loop needs a shorter macrocycle.

**Output**

For a 1 s macrocycle the loop update rate is 1 Hz and the in-cycle latency is 140 ms. Many process loops such as temperature and level tolerate this. Fast flow and pressure loops may need macrocycles of 250 ms to 500 ms, which raises the scheduled loading. [Inference: the achievable macrocycle depends on device `MIN_CYCLE_T` and on the segment loading.]

**Cycle selection guidelines:**

- Select the macrocycle to suit the **fastest loop** on the segment, and to leave adequate time for unscheduled traffic (alarms, diagnostics, and configuration access).
- Execution rates of individual blocks can be integer multiples of the macrocycle (for example a slow temperature loop executing every second macrocycle), which spreads loading.
- Remember that the link also carries live-list probing and time distribution.

**Tuning interaction.** The PID's execution period equals its schedule period, and the effective dead time includes the communication delay and the actuator response, so the PID should be tuned with the actual macrocycle in place. Changing the macrocycle later changes the loop dynamics and normally requires re-checking the tuning.

---

### Alarms, Events, and Trends

- **Alarm conditions** include process limits (AI and PID: high-high, high, low, low-low, deviation) and block conditions (`BLOCK_ALM`, for configuration errors, simulation active, and input failure).
- **Alarm handling parameters** (`ALERT_KEY`, `ACK_OPTION`, priority parameters such as `HI_PRI`, `LIM_NOTIFY`, `MAX_NOTIFY`, `CONFIRM_TIME`) control routing, priority, acknowledgment, and flow control of alarm reports.
- **Report distribution:** Alarms and events are sent to the host by an unscheduled report distribution (source-sink) communication when the device receives the token. Receipt is confirmed by the host acknowledging the alarm.
- **Time stamps:** Alarms carry time stamps from the application clock, which depends on a time publisher on the link.
- **Trends:** Some devices have trend objects that sample block parameters at set intervals and store them in the device for retrieval by the host, which is useful for loop analysis without loading the scheduled traffic.

**Alarm hysteresis and chatter.** Set `ALARM_HYS` high enough to suppress chatter from process noise, and keep priorities consistent with the plant's alarm philosophy (for example IEC 62682 or the ISA-18.2 lifecycle approach).

---

### Device Descriptions and Host Integration

| Technology | Role |
| --- | --- |
| DD (Device Description, EDDL) | Describes the device's parameters, menus, methods, and display, so any compliant host can configure the device |
| CFF (Capabilities File) | Lists block types, counts, execution times, and VCR resources, so the configuration tool can plan the strategy |
| FDI package | Unified device package (EDD plus an optional UI plug-in) used across several protocols |
| DTM / FDT | Vendor-specific drivers for frame applications (used in some environments) |

The host tool uses the DD to display parameters with proper labels, units, and enumerations, to run **methods** (for example calibration procedures), and to enforce write rules. The CFF lets the tool check that a planned strategy fits the device (for example that enough PID blocks exist and that the execution time fits the macrocycle).

**Interoperability and certification.** FieldComm Group runs **Interoperability Test Kit (ITK)** certification. A device with a valid ITK registration has passed protocol, block, and DD conformance testing. Check the registration, the ITK version, and the supported options when specifying devices.

---

### Engineering Workflow

```mermaid
flowchart TD
    A["1. Define control strategy and loop placement (field or host)"] --> B["2. Check device capabilities (CFF, DD): block types, counts, execution times"]
    B --> C["3. Commission devices: tags and addresses"]
    C --> D["4. Instantiate blocks and configure parameters (scales, limits, fail-safe)"]
    D --> E["5. Create block links (internal and bus)"]
    E --> F["6. Generate and download schedule and macrocycle"]
    F --> G["7. Verify block modes, status, and data flow"]
    G --> H["8. Tune loops and test cascade, bumpless transfer, and fail-safe"]
    H --> I["9. Archive configuration and document"]
```

#### Step Details

1. **Strategy:** Draw the loop diagrams, decide which loops run in the field, and list the measurements and valves involved.
2. **Capability check:** Confirm that each device supports the needed block types and enough instances, and that the execution times fit the intended macrocycle.
3. **Commissioning:** Assign physical device tags and permanent addresses (devices start at a default address).
4. **Block configuration:** Set `CHANNEL`, `XD_SCALE`, `OUT_SCALE`, `L_TYPE`, damping, alarm limits, fail-safe behavior, and PID parameters. Static parameters are written with the block in OOS.
5. **Links:** Connect output parameters to input parameters (for example AI `OUT` to PID `IN`, PID `OUT` to AO `CAS_IN`, AO `BKCAL_OUT` to PID `BKCAL_IN`). Remember the back-calculation link, which is essential for bumpless transfer.
6. **Schedule:** The tool computes the macrocycle and the block execution times. Check warnings for overloaded cycles or insufficient time for unscheduled traffic, and download to the LAS and the backup Link Masters.
7. **Verification:** Check each block's actual mode and the status of every linked value (good, with no unexpected limits).
8. **Tuning and tests:** Tune the PID loops, test mode changes (MAN to AUTO to CAS) for bumpless behavior, simulate input faults, and verify fail-safe and shed behavior.
9. **Archive:** Save the project, schedule, parameter sets, DD and CFF versions, and the loop documentation.

#### Example Loop Configuration (Flow Control in the Positioner)

| Block | Device | Key settings |
| --- | --- | --- |
| AI-101 | Flow transmitter FT-101 | `CHANNEL` flow, `L_TYPE` indirect square root, `XD_SCALE` 0 – 400 mbar, `OUT_SCALE` 0 – 120 m³/h, `PV_FTIME` 1 s |
| PID-101 | Positioner FV-101 | `GAIN` 0.8, `RESET` 20 s, `RATE` 0, `PV_SCALE` 0 – 120 m³/h, `OUT_SCALE` 0 – 100 %, reverse acting |
| AO-101 | Positioner FV-101 | `CHANNEL` valve position, `FSTATE_TIME` 5 s, `FSTATE_VAL` per valve fail action, `IO_OPTS` per valve action |

Links: AI-101 `OUT` to PID-101 `IN` (bus), PID-101 `OUT` to AO-101 `CAS_IN` (internal), AO-101 `BKCAL_OUT` to PID-101 `BKCAL_IN` (internal).

[Inference: example values only. Use the process requirements and the device documentation.]

---

### Safety, Reliability, and Special Considerations

- **Write protection:** Use the Resource Block `WRITE_LOCK` and hardware write protection after commissioning, and monitor `ST_REV` to detect unrecorded changes.
- **Simulation:** Enabling `SIMULATE` produces plausible values. Many devices need a hardware simulate jumper or switch as an additional guard, and active simulation raises a block alarm. Treat simulation as commissioning only.
- **Fail-safe configuration:** Define behavior for every AI (substitute or last value), every AO and DO (fault-state value), and every PID (shed behavior), and test it.
- **Mechanical fail action:** The valve's spring action and the `increase to close` option must agree with the PID's direct or reverse action, otherwise the loop acts in the wrong direction. Verify with an actual stroke test.
- **Functional safety:** Standard function blocks are not safety-rated. For safety functions, use certified devices and logic solvers per IEC 61508 and IEC 61511. FF-based safety communication exists in some product lines but depends on the vendor. [Inference: availability varies.]
- **Units and scales:** Check engineering units and scale limits explicitly. Mismatched `XD_SCALE` and `OUT_SCALE` are a common source of commissioning errors.
- **Dependence on LAS:** Field-based loops need an active LAS. Configure a backup Link Master and verify it holds the current schedule.
- **Cybersecurity:** Restrict access to host and engineering tools that can write blocks and schedules, and apply the plant's defense-in-depth measures (for example IEC 62443).

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Block actual mode stays OOS although target is AUTO | Resource Block in OOS, block not scheduled, or configuration error | Check the Resource Block mode, `BLOCK_ERR`, and the schedule download |
| PID output does not move in AUTO | Input status bad, `BKCAL_IN` not connected or limited, wrong action, or output limits | Check `IN` status, the BKCAL link, `CONTROL_OPTS`, and the output limits |
| PID oscillates after mode change | Poor tuning, loop dead time changed by macrocycle, or missing setpoint tracking | Retune, check the macrocycle, and enable the appropriate tracking options |
| Bump when switching from MAN to AUTO or CAS | Missing BKCAL link, wrong `BAL_TIME`, or status not "invited" | Verify the back-calculation link and the cascade handshake |
| Cascade master stays in IMAN | Slave not in CAS, `BKCAL` status not ready, or the slave in LO | Check the slave's actual mode and its `BKCAL_OUT` status |
| Integral windup after valve saturation | Back-calculation link missing | Link `BKCAL_OUT` of the AO to `BKCAL_IN` of the PID |
| Flow reading wrong at low flow | Linearization or low-cutoff setting | Check `L_TYPE`, `LOW_CUT`, and the scales |
| Value correct but status bad | Sensor failure, block in OOS, or input link broken | Read transducer and resource diagnostics, and check links |
| Subscribers show stale data | Missed CD, publisher offline, or schedule problem | Check the live list, publisher status, and the schedule |
| Schedule generation fails | Execution times exceed the macrocycle, or too many publications | Lengthen the macrocycle, move blocks into the same device, or reduce publications |
| Cannot write a parameter | Block not in OOS, write lock active, or hardware protection on | Set the mode, release the lock, and check the hardware switch |
| Valve moves in the wrong direction | Direct or reverse action mismatch, or `increase to close` mismatch | Check the PID action and the AO `IO_OPTS` against the valve's fail action |
| RCAS or ROUT loop sheds unexpectedly | Host update stopped or `SHED_OPT` too strict | Check the host connection and the `SHED_OPT` and time-out settings |
| Parameters differ after device replacement | Parameters not restored | Re-download the saved configuration and verify `ST_REV` and DD versions |
| Alarms flood the host | Low hysteresis, noisy measurement, or no priority filter | Increase `ALARM_HYS`, add damping, and review priorities |

Always verify the **physical layer and the data link layer** (power, signal, live list, active LAS) before debugging block behavior, because lost publications show up in the function blocks as bad or stale inputs.

---

### Comparison with Controller-Based Architectures

| Aspect | FF control in the field | Host-based control with PROFIBUS PA or HART |
| --- | --- | --- |
| Control location | Field devices (or host) | Controller |
| Bus role | Peer-to-peer publication between devices | Master polls devices, with the controller closing the loop |
| Loop on bus loss | Can continue with a backup LAS | Stops or goes to fail-safe at the controller |
| Status handling | Value and status travel through every link, including back-calculation | Status handled in the controller's I/O drivers |
| Device interchangeability | Standard block sets and DD | PA profile blocks and GSD, with control in the controller |
| Engineering effort | Strategy, links, and schedule | Controller logic and I/O mapping |
| Typical loop update | Hundreds of ms to seconds | Controller scan plus the bus cycle |

**Key Points**

- FF distributes both measurement and control, which reduces bus traffic and controller dependency but increases the need for good engineering documentation and tool support.
- Status and limit propagation, including back-calculation, makes cascade control, anti-windup, and fail-safe behavior part of the protocol rather than an add-on.
- Whether to run loops in the field is an architecture decision that weighs autonomy and traffic reduction against maintainability and device capacity.

---

### Best-Practice Checklist

**Key Points**

- Verify the capabilities file and the DD of every device before designing the strategy, and check block counts and execution times.
- Keep tightly coupled blocks (AI to PID to AO) in as few devices as practical, so internal links remove bus traffic and delay.
- Always connect the back-calculation link (`BKCAL_OUT` to `BKCAL_IN`) in every loop and cascade.
- Choose linearization (`L_TYPE`), scales, units, and damping to match the measurement principle, and verify them with a calibrator or simulation.
- Define the fail-safe behavior of every AI, AO, DO, and PID, and test it during commissioning.
- Match the PID direct or reverse action with the valve's mechanical fail action and the AO options.
- Tune with the real macrocycle in place, and re-check the tuning if the macrocycle changes.
- Leave adequate unscheduled time on the segment for alarms, diagnostics, and engineering access.
- Use `WRITE_LOCK` and hardware protection after commissioning, treat simulation as commissioning only, and watch `ST_REV` for changes.
- Document the strategy with loop diagrams, block locations, and links, and archive the schedule and parameter sets.
- Configure a backup Link Master holding the current schedule for field-based loops.
- Do not use standard function blocks for safety instrumented functions without certified devices and the applicable safety lifecycle.

**Conclusion**

FOUNDATION Fieldbus defines a standardized user layer of resource, transducer, and function blocks that lets measurement, control, and actuation run inside field devices. Value-and-status pairs, a defined mode model, and back-calculation signaling give cascade control, bumpless transfer, anti-windup, and fail-safe handling a common, interoperable basis. Control in the field reduces bus traffic and controller dependency, but it depends on correct block configuration, a consistent schedule, an active LAS with a backup, and thorough commissioning tests. Reliable systems result from matching the architecture to device capabilities and plant philosophy, tuning loops with the real macrocycle, and keeping complete documentation of the distributed strategy.

**Related Topics**

- FOUNDATION Fieldbus Link Active Scheduler and Link Master
- FOUNDATION Fieldbus H1 physical layer and segment design
- FOUNDATION Fieldbus application layer: FMS, FAS, and VCR types
- Device descriptions: EDDL, CFF, and FDI packages
- PID tuning and cascade, feed-forward, ratio, and override control strategies
- Valve positioner diagnostics and final control element performance
- FOUNDATION Fieldbus HSE and linking devices
- NAMUR NE 107 diagnostics and asset management
- Functional safety (IEC 61508 and IEC 61511) and its relation to fieldbus devices
- Migration from FOUNDATION Fieldbus to Ethernet-APL and related technologies