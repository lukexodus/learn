## Foundation Fieldbus Function Blocks


### Overview

FOUNDATION Fieldbus (FF) is a digital, bidirectional communication system for process automation, standardized as IEC 61158 (Type 1) and IEC 61784-1 (CPF 1) and maintained by the FieldComm Group (which absorbed the Fieldbus Foundation and HART Communication Foundation). Its distinguishing feature is that control and I/O logic is distributed into the field devices themselves through standardized **function blocks (FBs)**. A transmitter can run the AI (analog input) block, a valve positioner can run the PID and AO blocks, and a complete control loop can execute without any involvement from a host system.

The FF architecture has two networks: **H1** (31.25 kbit/s, intrinsically safe capable, bus powered, field level) and **HSE** (High Speed Ethernet, 100 Mbit/s, controller and backbone level). Function blocks are defined in the **Function Block Application Process (FBAP)** of the User Layer, which sits above the Fieldbus Message Specification (FMS) and Fieldbus Access Sublayer (FAS).

**Key Points**

- A function block is a standardized, configurable algorithm with defined inputs, outputs, parameters, and execution behavior.
- Blocks are linked by **links** (function block links) that carry data between block outputs and inputs, within one device or across the bus.
- Every device contains a **Resource Block (RB)**, one or more **Transducer Blocks (TBs)**, and one or more **Function Blocks**.
- Execution is scheduled by the **Link Active Scheduler (LAS)** using a **macrocycle**, which gives deterministic, time-synchronized control.
- Parameter details, block counts, and execution times vary by manufacturer and device revision; verify against the device's DD files and capability documentation.

### Block Types in an FF Device

| Block Class | Role | Typical Count per Device |
| --- | --- | --- |
| **Resource Block (RB)** | Describes device hardware (identity, memory, mode, features, diagnostics) | Exactly 1 |
| **Transducer Block (TB)** | Interfaces sensor or actuator hardware to function blocks (calibration, linearization, range) | 1 or more |
| **Function Block (FB)** | Performs I/O, control, or calculation algorithms | Several, device dependent |
| **Standard block vs. Enhanced/Flexible** | Standard FBs follow FF specification exactly; **Flexible Function Blocks (FFB)** are user-programmable for custom logic | Device dependent |

```mermaid
flowchart LR
    SENSOR[Physical Sensor] --> TB[Transducer Block]
    TB --> AI[AI Function Block]
    AI -->|OUT link| PID[PID Function Block]
    PID -->|OUT link| AO[AO Function Block]
    AO --> TB2[Transducer Block]
    TB2 --> ACT[Valve Actuator]
    RB[Resource Block] -.->|Mode and Status Control| AI
    RB -.-> PID
    RB -.-> AO
```

### Standard Function Blocks

The FF specification defines a set of standard function blocks. The commonly implemented ones are listed below. Which blocks a device includes depends on its type.

#### Basic Blocks

| Block | Name | Function |
| --- | --- | --- |
| **AI** | Analog Input | Reads a transducer value, applies scaling, filtering, and alarms, and publishes `OUT` |
| **AO** | Analog Output | Receives `CAS_IN` or `SP`, applies limits, and writes to the actuator via the transducer block; provides readback |
| **DI** | Discrete Input | Reads a discrete transducer value, applies inversion and filtering |
| **DO** | Discrete Output | Writes a discrete value to the actuator |
| **MAI** | Multiple Analog Input | Publishes up to 8 analog values in one block |
| **MAO** | Multiple Analog Output | Receives up to 8 analog values |
| **MDI / MDO** | Multiple Discrete Input / Output | Multiple discrete channels |
| **PID** | PID Control | Full PID algorithm with feedforward, tracking, and mode control |

#### Advanced and Auxiliary Blocks

| Block | Name | Function |
| --- | --- | --- |
| **PD** | Proportional/Derivative | PD control without integral term |
| **ARTH** | Arithmetic | Computes expressions such as sum, difference, and flow compensation |
| **SPG** | Setpoint Ramp Generator | Ramps a setpoint to a target at a defined rate |
| **CHAR** | Signal Characterizer | Piecewise-linear characterization curves (up to 21 points) |
| **INT** | Integrator | Totalizes a flow or other signal over time |
| **ISEL** | Input Selector | Selects among up to 4 inputs (min, max, average, midpoint, first good) |
| **SPLT** | Splitter | Splits one control output into two (split range) |
| **AALM** | Analog Alarm | Advanced analog alarming |
| **DALM** | Discrete Alarm | Alarming for discrete signals |
| **TIME** | Timer | Timing functions |
| **LLAG** | Lead/Lag | Dynamic compensation |
| **DENS** | Density | Density and concentration calculation |
| **CNTR** | Counter | Event counting |
| **STEP** | Step Output PID | Controls motorized valves with three-state outputs |
| **SPG / BG** | Bias/Gain | Adds bias and gain to a signal |
| **OSDL** | Output Splitter/Selector | Output routing |

Not every block listed is implemented in typical field devices. Many devices provide AI, AO, PID, ISEL, ARTH, CHAR, SPLT, and INT blocks. [Inference: implementation depends on device and vendor.]

### Common Block Parameters

All function blocks share a set of universal parameters, and each block type adds algorithm-specific parameters.

| Parameter | Description |
| --- | --- |
| `ST_REV` | Static revision counter; increments when a static parameter is written |
| `TAG_DESC` | Text description of the block |
| `STRATEGY` | User-defined grouping identifier |
| `ALERT_KEY` | Identification number for alert grouping |
| `MODE_BLK` | Block mode structure: `TARGET`, `ACTUAL`, `PERMITTED`, `NORMAL` |
| `BLOCK_ERR` | Bit string listing error conditions |
| `TAG` | Block tag name (up to 32 characters) |

#### Parameter Classes

| Class | Storage | Behavior |
| --- | --- | --- |
| **Static** | Non-volatile | Configuration values; a write increments `ST_REV` |
| **Dynamic** | Volatile | Process values that change constantly (for example `OUT`) |
| **Non-volatile** | Preserved across power cycles | Some values such as calibration constants |

#### Status and Value

Every process value in FF is passed with a **status byte**, so the receiving block knows the data quality. A block I/O value is a data structure of value plus status:

| Bits | Field | Meaning |
| --- | --- | --- |
| 7-6 | Quality | Bad, Uncertain, Good (Non-cascade), Good (Cascade) |
| 5-2 | Substatus | Detail such as Non-specific, Sensor Failure, Out of Service, Initiate/Request, Do Not Select |
| 1-0 | Limits | Not limited, Low limited, High limited, Constant |

The status propagates through the loop, which enables features such as bumpless transfer and automatic fallback when a sensor fails.

### Block Modes

Each block operates in a **mode** stored in `MODE_BLK`. `TARGET` is the requested mode, `ACTUAL` is the current mode, `PERMITTED` lists allowed modes, and `NORMAL` is the normal operating mode used for alarming.

| Mode | Abbreviation | Meaning |
| --- | --- | --- |
| Out of Service | `OOS` | Block does not execute its algorithm; outputs are held; used for configuration |
| Initialization Manual | `IMAN` | Block output tracks downstream during cascade initialization |
| Local Override | `LO` | Block output follows a track value due to a local condition |
| Manual | `MAN` | Operator sets `OUT` directly |
| Automatic | `AUTO` | Local setpoint (`SP`) is used |
| Cascade | `CAS` | Setpoint comes from a remote block via `CAS_IN` |
| Remote Cascade | `RCAS` | Setpoint written by a host through `RCAS_IN` |
| Remote Output | `ROUT` | Output written by a host through `ROUT_IN` |

The `ACTUAL` mode is determined by `TARGET`, the resource block state, and input status. For example, if the Resource Block is in OOS, all function blocks in that device go to OOS. Changing to `OOS` is required before writing many static parameters.

```mermaid
stateDiagram-v2
    [*] --> OOS
    OOS --> MAN: Target MAN
    OOS --> AUTO: Target AUTO
    MAN --> AUTO: Operator or host
    AUTO --> CAS: Target CAS and good CAS_IN status
    CAS --> IMAN: Downstream not ready
    IMAN --> CAS: Downstream ready
    CAS --> AUTO: CAS_IN bad or lost
    AUTO --> OOS: Target OOS or RB in OOS
    MAN --> OOS
    CAS --> OOS
```

### AI Function Block

The AI block converts a transducer output to an engineering-unit value.

| Parameter | Purpose |
| --- | --- |
| `CHANNEL` | Selects the transducer block output to read |
| `XD_SCALE` | Scale of the transducer value (`EU_100`, `EU_0`, units, decimal places) |
| `OUT_SCALE` | Scale of the block output |
| `L_TYPE` | Linearization type: Direct, Indirect, or Indirect Square Root |
| `LOW_CUT` | Low cutoff for square-root flow signals |
| `PV_FTIME` | Filter time constant (seconds) |
| `PV` | Process variable after filtering |
| `OUT` | Block output (value and status) |
| `SIMULATE` | Simulation of input for testing |
| `HI_HI_LIM`, `HI_LIM`, `LO_LIM`, `LO_LO_LIM` | Alarm limits |
| `ALARM_HYS` | Alarm hysteresis |

Linearization modes:

- **Direct**: `OUT` equals `PV` with no scaling change (`OUT_SCALE` follows `XD_SCALE`).
- **Indirect**: linear conversion from `XD_SCALE` to `OUT_SCALE`.
- **Indirect Square Root**: square root conversion, used for differential-pressure flow transmitters.

For indirect linearization the conversion is:

$$OUT = \frac{(PV - XD_{0})}{(XD_{100} - XD_{0})} \times (OUT_{100} - OUT_{0}) + OUT_{0}$$

For indirect square root:

$$OUT = \sqrt{\frac{PV - XD_{0}}{XD_{100} - XD_{0}}} \times (OUT_{100} - OUT_{0}) + OUT_{0}$$

Filtering is a first-order lag applied to `PV` with time constant $\tau = PV\_FTIME$:

$$PV_{n} = PV_{n-1} + \frac{\Delta t}{\tau + \Delta t}\left(x_{n} - PV_{n-1}\right)$$

where $\Delta t$ is the block execution period. [Inference: exact filter discretization may differ per implementation.]

### PID Function Block

The FF PID block is a full-featured controller with scaling, mode handling, tracking, feedforward, and alarms.

#### Inputs and Outputs

| Parameter | Direction | Purpose |
| --- | --- | --- |
| `IN` | Input | Process variable from an AI block |
| `CAS_IN` | Input | Remote setpoint from another block (cascade) |
| `FF_VAL` | Input | Feedforward value |
| `BKCAL_IN` | Input | Back-calculation from the downstream block for bumpless transfer and anti-windup |
| `TRK_IN_D`, `TRK_VAL` | Input | Track enable and value |
| `RCAS_IN`, `ROUT_IN` | Input | Setpoint and output from a host |
| `OUT` | Output | Control output |
| `BKCAL_OUT` | Output | Back-calculation output to the upstream block |
| `RCAS_OUT`, `ROUT_OUT` | Output | Readback to host |

#### Key Tuning and Configuration Parameters

| Parameter | Description |
| --- | --- |
| `SP` | Setpoint |
| `GAIN` | Proportional gain |
| `RESET` | Integral time (seconds per repeat) |
| `RATE` | Derivative time (seconds) |
| `BAL_TIME` | Time for bias balancing during mode transitions |
| `BYPASS` | Bypass (skips control algorithm, passes SP to OUT) |
| `PV_SCALE`, `OUT_SCALE` | Engineering unit scaling |
| `SP_HI_LIM`, `SP_LO_LIM` | Setpoint limits |
| `OUT_HI_LIM`, `OUT_LO_LIM` | Output limits |
| `SP_RATE_UP`, `SP_RATE_DN` | Setpoint rate limits |
| `FF_SCALE`, `FF_GAIN` | Feedforward scaling and gain |
| `CONTROL_OPTS` | Bit string: direct acting, track enable, use PV for BKCAL_OUT, and others |
| `STATUS_OPTS` | Bit string controlling status handling (for example "Target to Manual if Bad IN") |
| `SHED_OPT` | Behavior when remote cascade communication is lost |

#### Algorithm Structure

In the FF standard PID, the control equation is commonly expressed in an interacting or a non-interacting form depending on the implementation. A representative velocity-form description is:

$$OUT(s) = GAIN \left[ \left(1 + \frac{1}{RESET \cdot s}\right)E(s) + RATE \cdot s \cdot PV_{f}(s) \right] + FF\_GAIN \cdot FF(s)$$

The FF PID default configuration applies derivative action to PV (not to error) to avoid derivative kick, and `CONTROL_OPTS` and structure options (for example "PI action on error, D on PV") can alter this. [Unverified: exact structure depends on the `FORM` or structure parameters implemented by the device vendor.]

Anti-windup and bumpless transfer are implemented through the `BKCAL_IN` and `BKCAL_OUT` chain: the downstream block reports its actual state (including limits) upstream, and the upstream block adjusts its integral term to match.

### AO Function Block

| Parameter | Purpose |
| --- | --- |
| `SP` | Setpoint or position command |
| `CAS_IN` | Cascade input from a controller |
| `PV` | Readback position (actual value) |
| `OUT` | Output to the transducer block |
| `READBACK` | Actual actuator feedback |
| `CHANNEL` | Selects the transducer output channel |
| `PV_SCALE`, `XD_SCALE` | Scaling |
| `IO_OPTS` | Options: SP-PV Track in Man, Fault State to Value, Use Fault State value on restart, and others |
| `FSTATE_TIME`, `FSTATE_VAL` | Fault-state delay and value (for example valve fail position) |
| `SP_RATE_UP`, `SP_RATE_DN` | Rate limits for setpoint changes |
| `BKCAL_OUT` | Back-calculation to the upstream PID |

**Fault state**: if the AO block stops receiving valid `CAS_IN` for `FSTATE_TIME` seconds, it moves to `FSTATE_VAL` (or holds last value), providing predictable failure behavior.

### Links, Scheduling, and Communication

#### Link Types

| Link Type | Description |
| --- | --- |
| **Publisher/Subscriber (cyclic)** | A block output is published on the bus at a scheduled time; subscribers receive it |
| **Client/Server** | Acknowledged request/response used by hosts to read and write parameters |
| **Report distribution (Source/Sink)** | Alarms and events sent to hosts |
| **Trend** | Trending of values with time stamps |

Publisher/subscriber links carry the block output value and status in a **Compel Data (CD)** token exchange initiated by the LAS. This scheduled communication is deterministic. Acyclic communication (operator writes, configuration, alarms) uses remaining time in the macrocycle through token passing.

#### Link Active Scheduler and Macrocycle

The **LAS** is a device with a link master capability that controls bus timing. A **macrocycle** is the repeating schedule containing:

1. Function block execution start times in each device.
2. Compel Data transmissions for each published value.
3. Unscheduled time for acyclic communications, live list maintenance, and other traffic.

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant T as Transmitter (AI)
    participant C as Controller Device (PID)
    participant V as Valve Positioner (AO)
    LAS->>T: Execute AI (time offset 0)
    T->>T: AI runs
    LAS->>T: Compel Data (AI.OUT)
    T-->>C: Publish AI.OUT
    LAS->>C: Execute PID (time offset)
    C->>C: PID runs
    LAS->>C: Compel Data (PID.OUT)
    C-->>V: Publish PID.OUT
    LAS->>V: Execute AO (time offset)
    V->>V: AO runs
    V-->>C: BKCAL_OUT link (next cycle)
    LAS->>LAS: Unscheduled time (acyclic traffic)
```

Macrocycle duration equals the loop execution period. Typical H1 macrocycles are 250 ms to 1 s for control loops, depending on the number of loops per segment.

A rough bus time budget for scheduled traffic:

$$T_{macro} \ge \sum_{i}(T_{FB,i}) + \sum_{j}(T_{CD,j}) + T_{unsched}$$

where $T_{FB}$ is the sequential function block execution time (when blocks depend on each other), $T_{CD}$ is the communication time for each scheduled publication, and $T_{unsched}$ is the reserved time for acyclic messages. Each publication of a short value typically takes on the order of 10 to 20 ms on H1 at 31.25 kbit/s. [Inference: actual timing depends on frame sizes and device turnaround.]

#### Control in the Field

Because AI, PID, and AO can all run in field devices, a loop can execute with the host disconnected. The design guidelines:

- Keep the loop's blocks on the same segment to minimize publish/subscribe hops.
- Place the PID in the valve positioner (or transmitter) to reduce communication cycles: AI in the transmitter publishes to PID in the positioner, and the PID to AO exchange is internal to the device.
- Limit loops per segment based on macrocycle length (commonly 12 to 16 devices per segment for control, with roughly 4 to 6 fast control loops depending on cycle time). [Inference: rule of thumb; refer to vendor guidelines.]

### Cascade Initialization and Bumpless Transfer

Cascade initialization uses `BKCAL_OUT` and `BKCAL_IN` links in the reverse direction of the data flow.

```mermaid
flowchart LR
    AI1[AI: Primary PV] --> PID1[PID Primary]
    PID1 -->|OUT to CAS_IN| PID2[PID Secondary]
    AI2[AI: Secondary PV] --> PID2
    PID2 -->|OUT to CAS_IN| AO1[AO]
    AO1 -.->|BKCAL_OUT| PID2
    PID2 -.->|BKCAL_OUT| PID1
```

Sequence during transition to cascade:

1. Secondary loop or AO is in manual or not ready and reports status `IR` (Initialization Request) on `BKCAL_OUT`.
2. Upstream block goes to `IMAN`, initializing its output to match the downstream value.
3. When downstream becomes ready, it reports normal status and the upstream returns to `CAS`.
4. The transfer occurs without a step change in output.

### Alarms and Events

| Alarm Type | Source | Description |
| --- | --- | --- |
| **Block alarm** | All blocks | Reports `BLOCK_ERR` conditions (for example configuration error, out of service) |
| **Process alarm** | AI, PID, DI, and others | Limit alarms (HI_HI, HI, LO, LO_LO), deviation, and discrete alarms |
| **Update event** | All blocks | Generated when a static parameter is written (`ST_REV` changes) |
| **Write alarm** | Resource Block | Generated when write-protection is defeated |

Alarm priority (0 to 15) is set by parameters such as `HI_PRI`, and alarms are delivered to hosts via report distribution. Alarms require acknowledgement (`ACK_OPTION`), and timestamps use the network time distributed by the LAS/time master.

### Device Description and Configuration Tools

| Item | Description |
| --- | --- |
| **DD (Device Description)** | Binary `.ffo`/`.sym` files (from `.ddl` source) describing block parameters, menus, methods, and units in a standardized language |
| **CFF (Capabilities File)** | Text file listing device capabilities and block information for offline configuration |
| **EDDL** | Electronic Device Description Language (IEC 61804) used for DDs |
| **FDI** | Field Device Integration, the modern package combining EDDL and UIP for FF, HART, and other protocols |
| **Host / engineering system** | Loads CFF/DD, creates control strategy, assigns tags, and builds link and schedule tables |

Typical engineering workflow:

```mermaid
flowchart TD
    A[Import DD and CFF Files] --> B[Create Control Strategy: Place FBs in Devices]
    B --> C[Define Links Between Block Parameters]
    C --> D[Generate LAS Schedule and Macrocycle]
    D --> E[Assign Device Tags and Node Addresses]
    E --> F[Download Configuration to Devices]
    F --> G[Set Blocks to Target Mode]
    G --> H[Verify Status, Alarms, and Loop Response]
```

### Configuration Example

The following YAML is a conceptual representation of a flow-control loop configuration that a host tool would generate. Real tools use proprietary formats.

```yaml
segment: H1-Seg-01
macrocycle_ms: 500
devices:
  - tag: FT-101
    node: 0x14
    blocks:
      - name: FT101_AI
        type: AI
        channel: 1
        l_type: indirect_square_root
        xd_scale: {eu_0: 0, eu_100: 250, units: inH2O}
        out_scale: {eu_0: 0, eu_100: 100, units: m3/h}
        pv_ftime: 1.0
        schedule_offset_ms: 0
  - tag: FV-101
    node: 0x15
    blocks:
      - name: FV101_PID
        type: PID
        gain: 0.8
        reset: 20.0
        rate: 0.0
        out_hi_lim: 100
        out_lo_lim: 0
        control_opts: [bypass_enable]
        schedule_offset_ms: 120
      - name: FV101_AO
        type: AO
        channel: 1
        fstate_time: 5
        fstate_val: 0
        schedule_offset_ms: 220
links:
  - {from: FT101_AI.OUT, to: FV101_PID.IN}
  - {from: FV101_PID.OUT, to: FV101_AO.CAS_IN}
  - {from: FV101_AO.BKCAL_OUT, to: FV101_PID.BKCAL_IN}
```

**Example**

Mode change sequence to configure and start the loop:

1. Set `FV101_PID.MODE_BLK.TARGET` to `OOS`.
2. Write `GAIN`, `RESET`, `SP_HI_LIM`, and `OUT_HI_LIM`.
3. Set `FV101_AO.MODE_BLK.TARGET` to `CAS`.
4. Set `FV101_PID.MODE_BLK.TARGET` to `AUTO`, and verify `ACTUAL` follows.
5. Set `FV101_PID.SP` and observe `OUT`, `BKCAL_OUT`, and `PV` statuses are Good.

### Reading Parameters Programmatically

Hosts typically access FF parameters via HSE gateways, OPC UA, or vendor drivers. A conceptual Python example (hypothetical client library):

```python
from ff_client import FFClient  # hypothetical library

client = FFClient("opc.tcp://ff-gateway:4840")
client.connect()

pv = client.read("FT101_AI.OUT")
print(f"Flow: {pv.value:.2f} status=0x{pv.status:02X}")

mode = client.read("FV101_PID.MODE_BLK")
print("PID actual mode:", mode.actual, "target:", mode.target)

# Request Auto mode
client.write("FV101_PID.MODE_BLK.TARGET", "AUTO")
client.disconnect()
```

**Output** (illustrative)

```text
Flow: 62.45 status=0xC0
PID actual mode: AUTO target: AUTO
```

Status byte `0xC0` corresponds to Good (Non-cascade) with no substatus and no limits.

### HSE and Function Blocks

**HSE (High Speed Ethernet)** extends the FBAP model to Ethernet-based devices such as controllers and linking devices.

| Element | Description |
| --- | --- |
| **Linking Device (LD)** | Bridges H1 segments to HSE; can host function blocks and act as a proxy for H1 devices |
| **HSE FBs** | Standard blocks plus **Flexible Function Block (FFB)** for programmable logic (IEC 61131-3 style) |
| **Publisher/Subscriber over UDP** | HSE uses IP multicast or unicast for cyclic data exchange |
| **Redundancy** | HSE supports Local Area Network Redundancy (LAN redundancy) with fault-tolerant Ethernet |
| **Time distribution** | SNTP-based time synchronization |

FFBs allow ladder, function block diagram, and structured text implementation of custom logic in HSE devices, while standard H1 devices use fixed blocks.

### Multi-Variable and Advanced Blocks

Multiple-input and multiple-output blocks (MAI, MAO, MDI, MDO) reduce bus traffic by packaging several values in one publication.

| Block | Benefit |
| --- | --- |
| MAI | One publication carries up to 8 channels (for example multivariable temperature or pressure transmitters) |
| MAO | Consumes up to 8 values from a controller |
| ISEL | Implements 2-out-of-3 or median selection for redundant transmitters |
| SPLT | Split-range control for two valves in sequence |
| CHAR | Linearization of nonlinear valve characteristics or flow curves |
| ARTH | Pressure and temperature compensated gas flow: $Q_c = Q \sqrt{\frac{P}{T}}$ |

Redundant measurement example: three transmitters each provide an AI. An ISEL block in a downstream device selects the median with `SELECT_TYPE` set to Median, and the PID uses the selected value with status propagated for diagnostics.

### Design and Best Practices

1. **Place blocks strategically**: AI in the transmitter, PID and AO in the positioner where possible, reducing published values and macrocycle time.
2. **Limit devices and loops per segment**: follow vendor guidelines for the number of devices (commonly 12 to 16 in control applications) and reserve time for acyclic traffic.
3. **Use redundant LAS**: configure at least one backup link master so scheduling continues if the primary LAS fails.
4. **Define fault states**: set `FSTATE_VAL` and `FSTATE_TIME` on AO blocks and `SHED_OPT` on PID blocks to match safe process behavior.
5. **Use status handling**: set `STATUS_OPTS` so the loop falls back to Manual on bad inputs rather than continuing with stale values.
6. **Document tuning**: store `GAIN`, `RESET`, and `RATE` with engineering units, and remember that FF `RESET` is in seconds per repeat.
7. **Avoid excessive publisher counts**: consolidate signals with MAI and MAO blocks when possible.
8. **Keep firmware and DD versions consistent**: a DD revision mismatch can hide parameters or cause faulty displays.
9. **Simulate before commissioning**: use `SIMULATE` on AI blocks and enable the simulate jumper or switch in the Resource Block to test strategies.
10. **Backup configuration**: export the host database, including link tables and schedules, since LAS schedule loss disrupts control.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Block stays in OOS | Resource Block in OOS, target mode not set, `BLOCK_ERR` configuration error | Check RB mode and `BLOCK_ERR` bits |
| Block `ACTUAL` mode differs from `TARGET` | Bad input status, `BKCAL_IN` initialization request, permitted mode limits | Inspect input status and `MODE_BLK.PERMITTED` |
| PID output not moving | Wrong mode, output limits, bad `BKCAL_IN`, `BYPASS` enabled | Check mode, `OUT_HI_LIM`, `OUT_LO_LIM`, and link statuses |
| Link not delivering value | Missing schedule entry, wrong parameter reference, device not in live list | Verify link table, schedule download, and live list |
| "Bad: Non-specific" on IN | Publisher not scheduled, publisher block OOS, communication loss | Check publisher block mode and LAS schedule |
| Intermittent loss of control | Macrocycle overrun, low signal quality, insufficient unscheduled time | Review bus loading, signal levels, and schedule utilization |
| Cannot write a parameter | Block not in OOS for static parameter, write lock on device | Set OOS, check RB `WRITE_LOCK` and hardware write protect |
| Fault state triggered on AO | `CAS_IN` status bad or lost for `FSTATE_TIME` | Check upstream PID or link status |
| Device configuration mismatch | DD or CFF revision mismatch | Verify device revision and DD version in the host |
| Alarm flood | Low hysteresis, noisy signals | Increase `ALARM_HYS`, adjust filtering |

Useful tools: FF bus analyzers, host diagnostic screens for live list and schedule usage, segment health tools (signal level, noise, jitter), and physical layer checks (terminators, power supply voltage, and polarity on the H1 segment).

### Comparison with Other Field-Level Approaches

| Attribute | FF H1 Function Blocks | HART (4-20 mA) | PROFIBUS PA | PLC/DCS-Centric Control |
| --- | --- | --- | --- | --- |
| Control location | Field devices or host | Host only | Host (PA cyclic I/O) | Central controller |
| Standard algorithm blocks | Yes (AI, AO, PID, and others) | No | Physical, transducer, and function blocks for I/O only | Vendor specific |
| Loop behavior on host failure | Can continue | Stops without host | Depends on host | Depends on controller |
| Network | Digital, 31.25 kbit/s | Analog plus FSK | Digital, 31.25 kbit/s (MBP) | Varies |
| Determinism | Scheduled macrocycle | n/a | Scan-cycle dependent | Scan-cycle dependent |
| Diagnostics | Rich (status, alarms) | Limited | Rich | Depends on I/O |

### Common Pitfalls

- Leaving the Resource Block or a function block in OOS after configuration, so control does not start.
- Writing static parameters without changing the block to OOS first.
- Assuming AO and PID are hosted in the same device without verifying which device runs each block, which increases macrocycle time.
- Overloading a segment with too many loops, leaving insufficient unscheduled time for acyclic communication.
- Incorrect `XD_SCALE` versus `OUT_SCALE` configuration, causing scaling errors or "Config Error" in `BLOCK_ERR`.
- Neglecting `BKCAL` links, resulting in bumps or integral windup during mode transitions.
- Using Direct linearization on a DP flow signal when Indirect Square Root is needed.
- Not setting fault-state values on final control elements.
- Mismatched DD or firmware versions between the host and devices.
- Failing to configure a backup LAS.

**Conclusion**

Foundation Fieldbus function blocks move measurement, control, and actuation algorithms into field devices using a standardized set of blocks (AI, AO, PID, and others) tied together by typed links with propagated status, hierarchical modes, and a time-scheduled macrocycle managed by the Link Active Scheduler. The resource, transducer, and function block model separates hardware description, signal conditioning, and control logic, which supports interoperability across vendors. Reliable designs place blocks to minimize communication hops, budget macrocycle time, set explicit fail-safe behavior, use back-calculation for bumpless transfer, and maintain matching device descriptions and backups of link and schedule data. Block availability, execution times, and parameter details vary by device and vendor, so consult device documentation, DD and CFF files, and FieldComm Group specifications.

**Related Topics**

- FF H1 physical layer: wiring, segment design, and intrinsic safety (FISCO, FNICO)
- Link Active Scheduler, link master redundancy, and macrocycle design
- FF PID tuning and advanced regulatory control with function blocks
- Resource Block and Transducer Block parameters and diagnostics
- FF HSE, linking devices, and Flexible Function Blocks
- Device Description (EDDL), CFF files, and FDI packages
- Ethernet-APL and the future of process field networks
- Alarm management with FF block alarms and ISA-18.2
- Migration from FF to Ethernet-APL, HART-IP, or PROFINET
- FF diagnostics: PlantWeb-style alerts and NAMUR NE 107 status signals