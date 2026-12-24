## Drive and Instrument Integration


### Overview

Drive and instrument integration is the practice of connecting variable frequency drives (VFDs), servo drives, soft starters, and field instruments (flow meters, pressure and temperature transmitters, analyzers, weigh cells, valve positioners, encoders) to a PLC so that the controller can command them, read their data, and diagnose them. The PLC does this over a communication network instead of dedicating a hardwired signal to every function.

Two device classes dominate:

- **Drives** are command-and-feedback devices. The PLC writes a control word and a speed or position reference, and reads a status word, actual values, and fault codes. Timing and state-machine correctness matter most.
- **Instruments** are measurement-and-diagnostic devices. The PLC reads process values with a status or quality indicator, and occasionally writes configuration such as ranges, units, damping, or tare. Scaling, quality handling, and acyclic parameter access matter most.

**Key Points**

- Integration has five layers: physical connection, network protocol, device profile (the meaning of the data), PLC data handling (scaling, state machines), and supervision (watchdogs, fault handling).
- A device profile such as PROFIdrive, CiA 402, or CIP AC Drive defines standard control and status words. Using a profile reduces vendor-specific code, but the application still needs the vendor's manual for parameters and features.
- Cyclic data carries control and process values. Acyclic services (parameter read/write, records, explicit messages) carry configuration and diagnostics.
- Hardwired safety functions or certified safety protocols (Safe Torque Off, PROFIsafe, CIP Safety, FSoE) handle safety. Standard communication must never be the only means of achieving a safety function.
- Every integration needs defined behavior for communication loss, device fault, and PLC stop. The drive's loss-of-communication reaction is configured in the drive, not in the PLC.
- Parameter numbers, data layouts, status bit meanings, and limits vary by manufacturer, product line, and firmware version. Always verify against the device manual.

### Integration Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img" aria-label="Drive and Instrument Integration Architecture (svg_diagram)">
<title>Drive and Instrument Integration Architecture (svg_diagram)</title>
<rect width="820" height="330" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Drive and Instrument Integration Architecture (svg_diagram)</text>
<rect x="20" y="50" width="170" height="60" fill="#cfe2ff" stroke="#333333" />
<text x="105" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HMI / SCADA</text>
<text x="105" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Commands, trends, alarms</text>
<rect x="320" y="50" width="180" height="60" fill="#d1f0d1" stroke="#333333" />
<text x="410" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PLC</text>
<text x="410" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scaling, state machines, supervision</text>
<rect x="630" y="50" width="170" height="60" fill="#ffe8b3" stroke="#333333" />
<text x="715" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Asset management</text>
<text x="715" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FDT/DTM, FDI, web server</text>
<line x1="190" y1="80" x2="320" y2="80" stroke="#333333" stroke-width="2" marker-start="url(#di_arr)" marker-end="url(#di_arr)" />
<line x1="500" y1="80" x2="630" y2="80" stroke="#333333" stroke-width="2" marker-start="url(#di_arr)" marker-end="url(#di_arr)" />
<line x1="410" y1="110" x2="410" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#di_arr)" marker-end="url(#di_arr)" />
<rect x="40" y="150" width="740" height="30" fill="#e0e0e0" stroke="#333333" />
<text x="410" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fieldbus / industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT, Modbus, PROFIBUS)</text>
<line x1="120" y1="180" x2="120" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#di_arr)" />
<line x1="300" y1="180" x2="300" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#di_arr)" />
<line x1="520" y1="180" x2="520" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#di_arr)" />
<line x1="700" y1="180" x2="700" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#di_arr)" />
<rect x="40" y="215" width="160" height="55" fill="#f3d1ff" stroke="#333333" />
<text x="120" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">VFD / soft starter</text>
<text x="120" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control word, speed ref</text>
<rect x="220" y="215" width="160" height="55" fill="#f3d1ff" stroke="#333333" />
<text x="300" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Servo drive</text>
<text x="300" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Position, torque, homing</text>
<rect x="440" y="215" width="160" height="55" fill="#cfe2ff" stroke="#333333" />
<text x="520" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Smart transmitter</text>
<text x="520" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PV + status, diagnostics</text>
<rect x="620" y="215" width="160" height="55" fill="#cfe2ff" stroke="#333333" />
<text x="700" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Analyzer / weigh cell</text>
<text x="700" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Values, tare, calibration</text>
<text x="410" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cyclic: control and process values. Acyclic: parameters, diagnostics, configuration.</text>
</svg>

### Connection Options

| Method | Typical use | Strengths | Limitations |
| --- | --- | --- | --- |
| Hardwired analog and discrete I/O | Simple speed reference (4–20 mA, 0–10 V), start/stop, ready/fault | Simple, universal, easy to troubleshoot | One signal per wire, no diagnostics, scaling errors, noise sensitivity |
| HART over 4–20 mA | Process instruments and valve positioners | Adds digital data to existing analog wiring | Slow (about 1200 bit/s), PLC needs a HART-capable I/O module or multiplexer |
| Modbus RTU (RS-485) | Drives, meters, analyzers, weigh controllers | Ubiquitous, simple, low cost | Master/slave polling, slow at scale, register-map dependent |
| Modbus TCP | Same device classes over Ethernet | Easy to use, open | Polling only, no built-in profile, 16-bit registers |
| PROFIBUS DP / PA | Drives (PROFIdrive), instruments (PA profile) | Mature, profile-based | Legacy, needs gateways for Ethernet PLCs |
| PROFINET IO | Drives and instruments in Siemens and mixed systems | Deterministic cyclic data plus acyclic records, profiles (PROFIdrive, PA over PROFINET) | Needs GSDML and controller configuration |
| EtherNet/IP | Rockwell and CIP-capable systems | Implicit cyclic I/O and explicit messaging, AC Drive profile | Needs EDS or Add-On Profile |
| EtherCAT | Servo drives, motion systems | Very low latency, distributed clocks, CiA 402 | Needs ESI and an EtherCAT master |
| CANopen / CiA 402 | Compact drives, machine builders | Standard drive profile | Limited bandwidth, specialized wiring |
| IO-Link | Smart sensors and small actuators | Point-to-point digital link, parameter storage, identification | Short distance, needs an IO-Link master |
| FOUNDATION Fieldbus, WirelessHART, OPC UA | Process instrumentation and gateways | Rich diagnostics, wireless or vendor-neutral models | Typically reached through a gateway or DCS-oriented interface |

Device description files (GSD, GSDML, EDS, ESI) define how a controller identifies and configures each device. They are imported into the engineering tool before the device is added to the project.

### Selecting an Interface

```mermaid
flowchart TD
    A["Device to integrate"] --> B{"Drive or instrument?"}
    B -- Drive --> C{"Motion control or axis synchronization?"}
    C -- Yes --> D["EtherCAT, PROFINET IRT, or CIP Motion with drive profile"]
    C -- No --> E{"Native fieldbus module available?"}
    E -- Yes --> F["PROFINET, EtherNet/IP, or fieldbus option card with standard profile"]
    E -- No --> G["Modbus TCP/RTU or hardwired I/O"]
    B -- Instrument --> H{"Digital diagnostics needed?"}
    H -- Yes --> I{"Network type?"}
    H -- No --> J["4-20 mA analog input"]
    I -- "Existing 4-20 mA loops" --> K["HART via HART-capable I/O"]
    I -- "New smart device" --> L["PROFINET, EtherNet/IP, IO-Link, or Modbus"]
```

### Cyclic and Acyclic Data

| Characteristic | Cyclic data | Acyclic data |
| --- | --- | --- |
| Content | Control word, setpoints, status word, actual values, process values with status | Parameters, calibration, identification, diagnostics, recipes |
| Timing | Fixed update interval, deterministic | On request, variable |
| Mapped to | PLC input/output image | Read/write instructions or function blocks |
| Examples | PROFINET IO data, CIP implicit I/O, EtherCAT PDOs | PROFINET record data, CIP explicit messages, CoE SDOs, Modbus holding registers outside the polled block |
| Used for | Running the machine | Commissioning and maintenance |

Keep cyclic data small and meaningful. Place rarely changing configuration in acyclic access and write it only on demand or during startup.

### Drive Integration

#### Standard Drive Profiles

| Profile | Network | Provides |
| --- | --- | --- |
| PROFIdrive | PROFIBUS, PROFINET | Application classes 1–6 (speed control, positioning, motion with synchronization), telegram types (for example standard telegram 1 for speed control), standard control and status words, parameter access mechanism |
| CiA 402 (IEC 61800-7-201) | CANopen, EtherCAT (CoE), others | State machine, control word `0x6040`, status word `0x6041`, operating modes (profile position, profile velocity, cyclic synchronous position/velocity/torque, homing) |
| CIP AC Drive / CIP Motion | EtherNet/IP | Standard objects for speed control and axis motion |
| Vendor-specific | Any | Manufacturer-defined control words and parameter lists |

#### PROFIdrive Telegram Example

Standard telegram 1 (speed control, 16-bit) carries:

| Direction | Word | Content |
| --- | --- | --- |
| PLC to drive | `STW1` | Control word 1 |
| PLC to drive | `NSOLL_A` | Speed setpoint, normalized |
| Drive to PLC | `ZSW1` | Status word 1 |
| Drive to PLC | `NIST_A` | Actual speed, normalized |

Setpoints and actuals are normalized: the value `16#4000` (16384) represents 100% of the reference speed set by a drive parameter, and the 16-bit range allows values above 100%. [Version dependent] Confirm the reference parameter and scaling for your drive family.

**Common `STW1` bit meanings (PROFIdrive speed control, typical)**

| Bit | Function |
| --- | --- |
| 0 | ON/OFF1 |
| 1 | No coast stop (OFF2) |
| 2 | No quick stop (OFF3) |
| 3 | Enable operation |
| 4 | Enable ramp generator |
| 5 | Unfreeze ramp generator |
| 6 | Enable setpoint |
| 7 | Acknowledge fault (rising edge) |
| 10 | Control by PLC (process data valid) |

Bit 10 is essential: many drives ignore cyclic process data unless "control by PLC" is set. Commonly, `16#047E` is written first to prepare the drive, then `16#047F` to start. [Unverified] Exact values depend on the drive family and configuration.

**Common `ZSW1` bit meanings (typical)**

| Bit | Function |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Ready to operate |
| 2 | Operation enabled |
| 3 | Fault present |
| 4 | OFF2 inactive |
| 5 | OFF3 inactive |
| 6 | Switch-on inhibit |
| 7 | Warning present |
| 8 | Setpoint/actual deviation within tolerance |
| 9 | Control requested |
| 10 | Target speed reached or exceeded |

#### CiA 402 State Machine

The CiA 402 control word drives a defined state machine. The PLC requests a transition by writing a command pattern to bits 0–3 (and 7 for fault reset), then watches the status word for the resulting state.

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: reaction complete
    Fault --> SwitchOnDisabled: Fault reset (rising edge on bit 7)
```

| Command | Control word bits 7, 3, 2, 1, 0 (typical) | Resulting transition |
| --- | --- | --- |
| Shutdown | `0 x 1 1 0` | To Ready to Switch On |
| Switch on | `0 0 1 1 1` | To Switched On |
| Enable operation | `0 1 1 1 1` | To Operation Enabled |
| Disable voltage | `0 x x 0 x` | To Switch-On Disabled |
| Quick stop | `0 x 0 1 x` | To Quick Stop Active |
| Fault reset | rising edge on bit 7 | Leaves Fault |

The status word is decoded with a mask. For example, `(statusword AND 16#006F) = 16#0027` means Operation Enabled. [Verify] Check the exact masks in the CiA 402 specification (IEC 61800-7-201) and the drive manual.

#### Control Sequence Rules

1. The PLC must not assume a command took effect. It must wait for the matching status feedback before the next step.
2. Fault reset requires an edge, and the fault cause must be removed first.
3. Setpoints should be zeroed before disabling, and ramps should be handled by the drive's ramp function. Commanding a PLC-side ramp on top of a drive ramp can cause oscillation.
4. Start commands should be gated by machine interlocks in the PLC, and stop commands should always be honored.

#### Example: PROFIdrive Speed Control in SCL

This function block controls one drive with standard telegram 1. It reads its inputs from the drive's process image, runs a simple state sequence, and normalizes the speed.



```
FUNCTION_BLOCK "FB_DriveSpeed"
VAR_INPUT
    enable      : Bool;
    start       : Bool;            // level: run request
    faultReset  : Bool;            // reset request (edge-detected)
    speedRef    : Real;            // setpoint in % of reference speed (-200..200)
    zsw1        : Word;            // status word from the drive (input image)
    nistA       : Int;             // normalized actual speed from the drive
END_VAR
VAR_OUTPUT
    stw1        : Word;            // control word to the drive (output image)
    nsollA      : Int;             // normalized setpoint to the drive
    ready       : Bool;
    running     : Bool;
    fault       : Bool;
    actualSpeed : Real;            // % of reference speed
    cmdTimeout  : Bool;            // drive did not follow the command
END_VAR
VAR
    state       : Int;
    rstPrev     : Bool;
    rstEdge     : Bool;
    tStep       : TON_TIME;
    clamped     : Real;
END_VAR

#rstEdge := #faultReset AND NOT #rstPrev;
#rstPrev := #faultReset;

#fault   := #zsw1.%X3;
#ready   := #zsw1.%X0 AND #zsw1.%X1;
#running := #zsw1.%X2;
#actualSpeed := INT_TO_REAL(#nistA) * 100.0 / 16384.0;

// Clamp the setpoint to the permitted range (-200 .. 200 %)
#clamped := LIMIT(MN := -200.0, IN := #speedRef, MX := 200.0);

// Timeout supervision: any waiting state must complete within 5 s
#tStep(IN := (#state = 10) OR (#state = 20) OR (#state = 30), PT := T#5S);
#cmdTimeout := #tStep.Q;

CASE #state OF
    0:  // Disabled: OFF1 not requested, PLC control bit set so process data is valid
        #stw1 := 16#0400;
        #nsollA := 0;
        IF #enable AND NOT #fault THEN
            #state := 10;
        END_IF;
        IF #fault AND #rstEdge THEN
            #stw1 := 16#0480;       // fault acknowledge pulse plus PLC control
        END_IF;

    10: // Clear switch-on inhibit: OFF2 and OFF3 inactive, ON/OFF1 still 0
        #stw1 := 16#047E;
        #nsollA := 0;
        IF #zsw1.%X1 OR #zsw1.%X0 THEN
            #state := 20;
        ELSIF #tStep.Q THEN
            #state := 99;
        END_IF;

    20: // Switch on, wait for ready to operate
        #stw1 := 16#047F;
        #nsollA := 0;
        IF #running THEN
            #state := 30;
        ELSIF #tStep.Q THEN
            #state := 99;
        END_IF;

    30: // Operating: write the setpoint only while start is requested
        #stw1 := 16#047F;
        IF #start THEN
            #nsollA := REAL_TO_INT(#clamped * 16384.0 / 100.0);
        ELSE
            #nsollA := 0;
        END_IF;
        IF NOT #enable THEN
            #state := 40;
        ELSIF #fault THEN
            #state := 99;
        END_IF;

    40: // Controlled stop: OFF1 (ramp down), then return to disabled
        #stw1 := 16#047E;
        #nsollA := 0;
        IF NOT #running THEN
            #state := 0;
        END_IF;

    99: // Fault: stop commanding, wait for acknowledge
        #stw1 := 16#0400;
        #nsollA := 0;
        IF NOT #fault AND NOT #cmdTimeout THEN
            #state := 0;
        ELSIF #fault AND #rstEdge THEN
            #stw1 := 16#0480;
        END_IF;

    ELSE
        #state := 0;
END_CASE;
```

**Notes on the example**

- The `STW1` values are the commonly used pattern for standard telegram 1. [Unverified] Confirm against your drive's documentation. Some products require different bits, for example to enable the ramp generator or to bypass an internal interlock.
- Process image words are used directly here. In an actual project, map the drive's input and output addresses to the block's `zsw1`, `nistA`, `stw1`, and `nsollA` terminals, and consider the byte order if the data is accessed through a non-native interface.
- Bits 7 (fault acknowledge) and 3 (enable operation) are commonly acted on with rising edges. Check your drive's behavior when sequencing.
- A simple fault latch such as state 99 should be extended with an operator-visible alarm and the drive's fault code.

#### Modbus Drive Example

Where a drive offers only Modbus, the control word and setpoint are holding registers. The register addresses below are illustrative.

| Register (illustrative) | Direction | Content |
| --- | --- | --- |
| 2000 | PLC to drive | Command word |
| 2001 | PLC to drive | Frequency reference, 0.01 Hz units |
| 2100 | Drive to PLC | Status word |
| 2101 | Drive to PLC | Output frequency, 0.01 Hz units |
| 2102 | Drive to PLC | Output current, 0.1 A units |
| 2103 | Drive to PLC | Active fault code |

Write the command word and reference together in one multiple-register write (function code 16) so the drive receives a consistent pair, and read status and actual values in one read (function code 3). Poll rates of 50–200 ms are common for supervision. Check whether the drive requires a "Modbus control" mode setting and whether it supports a communication watchdog.

### Scaling and Engineering Units

**Normalized drive values.** For a PROFIdrive-style normalized value $N$ where $16384$ equals 100% of a reference $R_{ref}$:

$$R_{actual}=\frac{N}{16384}\cdot R_{ref}$$

For $N=8192$ and $R_{ref}=1500\ \text{rpm}$:

$$R_{actual}=\frac{8192}{16384}\cdot 1500=750\ \text{rpm}$$

**Frequency to speed.** For a motor with $p$ pole pairs at frequency $f$ (ideal synchronous speed):

$$n_s=\frac{60\,f}{p}$$

For $f=50$ Hz and $p=2$, $n_s=1500$ rpm. The actual shaft speed is lower by the slip.

**Linear scaling of raw values.** For a raw analog or register value between $x_{min}$ and $x_{max}$ representing engineering range $y_{min}$ to $y_{max}$:

$$y=y_{min}+(x-x_{min})\cdot\frac{y_{max}-y_{min}}{x_{max}-x_{min}}$$

**4–20 mA analog input.** With raw counts commonly spanning 0 to 27648 for 0–100% on many Siemens analog modules (other vendors differ):

$$y=y_{min}+\frac{x-5530}{27648-5530}\cdot (y_{max}-y_{min})\quad\text{(4 mA is about 5530 counts on such modules)}$$

**Example:** A pressure transmitter spans 0 to 10 bar on a module where 4 mA reads 5530 and 20 mA reads 27648. A raw value of 16589 is

$$y=\frac{16589-5530}{27648-5530}\cdot 10\approx 5.0\ \text{bar}$$

A raw value well below 4 mA (for example under about 3.8 mA by NAMUR NE43 convention) indicates a wire break or transmitter failure. Treat it as a fault and not as a low process value.

**Quantization and resolution.** For an ADC with $n$ effective bits across span $S$, one count equals

$$\Delta=\frac{S}{2^{n}}$$

Do not over-interpret displayed digits: the usable accuracy comes from the instrument's specification and the loop, not from the number of decimals shown.

### Instrument Integration

#### Process Values with Status

Modern digital instruments transmit a measured value together with a quality indicator. PROFINET and PROFIBUS PA profile devices send a 4-byte floating-point value plus a 1-byte status. The status byte uses a quality field (Bad, Uncertain, Good) with substatus and limit bits. [Unverified] The exact bit decoding is defined by the PROFIBUS PA profile.

| Quality | Meaning | PLC behavior |
| --- | --- | --- |
| Good | Valid measurement | Use for control |
| Uncertain | Value present but reliability reduced (for example substitute value, sensor conversion not accurate, maintenance needed) | Use with caution. Raise a warning and consider switching to a backup. |
| Bad | Value not usable (device failure, sensor failure, out of service, no communication) | Do not use for control. Substitute a safe value or trip to a safe state per the process design. |

Treat the value and its status as a pair at the variable level. A good habit is a structure of `{ value : Real; quality : Byte; valid : Bool }` and a validation function that all control logic calls.

#### Handling Instrument Data in the PLC

**Validation pipeline**

1. Verify communication health (module diagnostics, device present).
2. Decode and check the quality byte.
3. Check the value for plausibility (not NaN or infinity, within the instrument range with margin).
4. Apply scaling and units conversion if required.
5. Apply filtering, deadband, or rate-of-change limiting for use in control.
6. Publish the validated value and a validity flag. Downstream logic uses the flag.

**SCL example: validated analog value**



```
FUNCTION "FC_ScaleAnalog" : Bool
VAR_INPUT
    rawIn     : Int;       // raw counts from the analog module
    rawLow    : Int;       // counts at engineering minimum (for example 5530 for 4 mA)
    rawHigh   : Int;       // counts at engineering maximum (for example 27648)
    engLow    : Real;
    engHigh   : Real;
    underLim  : Int;       // below this count: underrange or wire break
    overLim   : Int;       // above this count: overrange
END_VAR
VAR_OUTPUT
    engOut    : Real;
    wireBreak : Bool;
    overRange : Bool;
END_VAR

#wireBreak := #rawIn < #underLim;
#overRange := #rawIn > #overLim;

IF #wireBreak OR #overRange THEN
    #engOut := 0.0;                 // do not use. The caller must act on the flags
    FC_ScaleAnalog := FALSE;
ELSE
    #engOut := #engLow + (INT_TO_REAL(#rawIn - #rawLow)
               * (#engHigh - #engLow)) / INT_TO_REAL(#rawHigh - #rawLow);
    FC_ScaleAnalog := TRUE;
END_IF;
```

Typical thresholds for a 4–20 mA input on the module in the example are `underLim` slightly below the 4 mA count (for example about 4900) and `overLim` near the overrange limit (for example about 29000). [Unverified] Use the thresholds stated in the module's manual.

**Digital filtering.** A first-order low-pass filter applied at sample period $T_s$ with time constant $\tau$:

$$y_k=y_{k-1}+\alpha\,(x_k-y_{k-1}),\qquad \alpha=\frac{T_s}{\tau+T_s}$$

For $T_s=100$ ms and $\tau=1$ s, $\alpha=0.1/1.1\approx 0.091$. Filtering adds delay of about $\tau$ to the value, so apply it only where the control loop can tolerate it.

#### Acyclic Parameter Access

Configuration such as range, units, damping, zero trim, and alarms is accessed through acyclic services:

| Network | Mechanism |
| --- | --- |
| PROFINET | Record data read/write (index, slot, subslot), I&M records for identification |
| EtherNet/IP | Explicit messages to CIP objects, parameter object |
| EtherCAT | CoE SDO read/write on the object dictionary |
| Modbus | Holding register read/write |
| HART | Universal and common-practice commands through a HART master |
| IO-Link | ISDU (index/subindex) read/write |

Write configuration data deliberately: only on request, only when the machine is in a safe state, and with a read-back verification. Frequent writes to non-volatile parameters wear out the device's memory.

#### IO-Link Example

IO-Link devices connect to an IO-Link master that exposes the devices on the fieldbus.

| Data type | Content |
| --- | --- |
| Process data | Cyclic input and output bytes defined by the device's IODD |
| Service data (ISDU) | Parameters, identification, diagnostics |
| Events | Warnings and errors reported to the master |

Process data layouts (for example a 16-bit value plus two status bits) come from the IODD. Parameter server functions in the master can store parameters so a replacement sensor is configured automatically. [Version dependent] Support depends on master and device.

### Motion and Servo Integration

Servo drives add position control and synchronization to speed control.

| Concept | Description |
| --- | --- |
| Operating modes | Profile position, profile velocity, cyclic synchronous position/velocity/torque, homing (CiA 402 mode numbers 1, 3, 8, 9, 10, 6 respectively) |
| Cyclic synchronous modes | The PLC or motion controller computes the trajectory and sends a new target every cycle. The drive follows. Requires a time-synchronized network. |
| Homing | The drive or controller establishes the reference position using a limit switch, index pulse, or hard stop |
| Distributed clocks / IRT | Network-level time synchronization so axes sample and update simultaneously |
| Cycle time and jitter | The control cycle must be short enough for the dynamics, and the network jitter must be small relative to it |
| Following error | Difference between commanded and actual position, monitored against a limit |

The position update interval limits achievable velocity resolution. For a position target updated every $T_c$ with position change $\Delta p$ per cycle, the implied velocity is

$$v=\frac{\Delta p}{T_c}$$

For $\Delta p=0.2\ \text{mm}$ and $T_c=1\ \text{ms}$, $v=200\ \text{mm/s}$.

**Motion function block pattern.** Most platforms provide PLCopen Motion Control function blocks (`MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveVelocity`, `MC_Halt`, `MC_Reset`, `MC_ReadStatus`, and so on) that hide the drive's control word. Axis objects bind to the drive's process data, and the PLC logic works with axis states (Disabled, Standstill, Homing, Discrete Motion, Continuous Motion, Stopping, Error Stop). Use these blocks where available instead of writing control words directly. [Version dependent] Instruction names and parameters vary by vendor library.

### Timing and Performance

**Update time budget.** For a drive command, the time between a PLC output change and the drive's response is approximately

$$T_{resp}\approx T_{scan}+T_{net}+T_{drv,cycle}+T_{drv,proc}$$

where $T_{scan}$ is the PLC's scan or task cycle, $T_{net}$ is the network cycle, $T_{drv,cycle}$ is the drive's communication cycle, and $T_{drv,proc}$ is its internal processing. This is an approximation. [Inference] Actual values depend on task synchronization.

**Example:** With $T_{scan}=10$ ms, $T_{net}=4$ ms, $T_{drv,cycle}=2$ ms, and $T_{drv,proc}=2$ ms, $T_{resp}\approx 18$ ms. A command/feedback handshake can take roughly twice that.

**Modbus polling budget.** For a Modbus RTU network with $N$ devices, per-device transaction time $T_{tx}$:

$$T_{poll}=N\cdot T_{tx}$$

A transaction on a serial line needs request and response frames plus turnaround. The serial frame time is

$$T_{frame}=\frac{n_{bits}\cdot n_{bytes}}{baud}$$

where $n_{bits}$ is bits per character (11 for 8 data bits, parity, and one stop bit). For a 12-byte read request of one register plus the 7-byte response, at 19200 baud:

$$T_{frame}\approx\frac{11\cdot (8+7)}{19200}\approx 8.6\ \text{ms}$$

plus turnaround and the 3.5-character silent interval. With 10 devices, $T_{poll}$ is near 100 ms before overhead, so large serial networks quickly become slow. Prioritize safety-relevant and fast signals and poll the rest less often.

**Network load for cyclic data.** For $N$ devices each exchanging $B$ bytes per cycle $T_u$ (ignoring overhead):

$$BW=\frac{8\,N\,B}{T_u}$$

For 20 drives with 8 bytes each at 4 ms, $BW=8\cdot 20\cdot 8/0.004=320\ \text{kbit/s}$, which is small on 100 Mbit/s Ethernet. Update time and jitter, not bandwidth, are normally the design limits.

### Communication Supervision and Failure Behavior

```mermaid
flowchart TD
    A["Cyclic cycle"] --> B{"Device present and no network fault?"}
    B -- No --> C["Mark data invalid, raise comm alarm"]
    C --> D["Apply fail-safe action: stop request, hold, or substitute value"]
    B -- Yes --> E{"Drive fault bit or instrument quality bad?"}
    E -- Yes --> F["Latch fault, record code, stop or substitute per process design"]
    E -- No --> G["Normal operation"]
    D --> H{"Link restored?"}
    F --> H
    H -- Yes --> I["Require re-sync and operator or logic acknowledge"]
    I --> A
    H -- No --> D
    G --> A
```

**Communication-loss behavior must be configured on both sides.**

| Side | Configuration |
| --- | --- |
| Drive | Communication timeout (watchdog) time, and the reaction when it elapses: coast stop, ramp stop, hold last value, or fault. Set this deliberately and test it. |
| PLC | Detect device failure through module diagnostics, station-failure organization blocks or faults, or connection status tags. Mark values invalid and apply the fallback. |
| Network | Use redundant media or rings (MRP, DLR, HSR/PRP) where availability demands it. |

Without a configured drive watchdog, a drive that loses the network may keep running at the last speed reference. The setting is device-specific and typically disabled or very long by default on some products. [Unverified] Check the default for your drive.

**Startup and PLC stop.** When the PLC enters STOP, outputs follow the configured reaction (typically zero or hold, depending on platform and module settings). Set the drive's response so that a PLC stop does not leave the process in an unsafe condition. After restart, the drive should begin in a disabled state and require a deliberate enable sequence.

**Fault handling for drives**

- Read the fault code (for example, a parameter or object) and expose it on the HMI with a text. Do not rely on a generic "fault" bit alone.
- Distinguish warnings (continue operation) from faults (stop) and inhibits (cannot start).
- Reset faults only after the cause is addressed and, where necessary, after an explicit operator action. Automatic repeated resets can damage equipment.

### Functional Safety

- Safe Torque Off (STO) and other safety functions of drives (SS1, SLS, SDI) are activated through certified safety channels: hardwired safety inputs on the drive, or a safety protocol (PROFIsafe, CIP Safety, FSoE) carried by a safety PLC.
- Standard cyclic control words, even if they contain a stop bit, are not safety functions. Do not use them to satisfy a safety requirement.
- Safety-related instruments (for example SIL-rated transmitters) require the specified safety communication, voting, and proof test process, defined by the safety design under IEC 61511 or IEC 61508 as applicable.
- Keep the safety application separate from the standard application. A standard PLC may not override, mask, or reset a safety function without defined, validated logic.
- Safety function response time must be calculated for the complete chain including the network. Follow the safety manual of each component.

### Commissioning and Diagnostics

**Commissioning sequence**

1. Wire and power the device. Verify grounding, shielding, and termination (for example RS-485 termination and biasing, and shielded cable grounding practice).
2. Import the device description file and add the device to the project.
3. Assign network address, device name, or station number.
4. Configure the device's communication parameters (protocol selection, telegram type, baud rate, parity, watchdog).
5. Download the project and confirm the device connects and module diagnostics are clear.
6. Verify data mapping using simulated or known values and bit-by-bit checking of the control and status words.
7. Test with the motor uncoupled or the process in a safe state where possible. Check rotation direction, limits, and ramp settings.
8. Test failure modes: cable unplug, PLC stop, power cycle, and fault injection.
9. Record final parameters, versions, and settings in the documentation.

**Tools**

| Tool | Purpose |
| --- | --- |
| Drive configuration software (vendor tool) | Parameterization, trace, fault history |
| PLC online watch tables and traces | Observe control and status words, speed, and quality |
| Network analyzer (Wireshark) | Inspect protocol traffic on Ethernet-based networks |
| Serial line analyzer and Modbus master tools | Debug RS-485 communication |
| HART communicator and asset management software | Instrument configuration and diagnostics |
| IO-Link master web interface or engineering tool | View process data and parameters |

### Parameter and Data Management

- **Backup and restore:** keep a current backup of every drive and instrument configuration with the PLC project. Use parameter server or fieldbus parameter storage functions where available, so a replacement device is loaded automatically.
- **Standardize through user-defined types:** define one data structure per device type (for example `UDT_Drive`, `UDT_AnalogIn`) with command, status, setpoint, actual, and diagnostic fields. Reuse it across all instances so HMI faceplates and alarm logic can be generated consistently.
- **Document the data map:** list every cyclic signal, its direction, units, scaling, and valid range.
- **Control writes:** gate acyclic parameter writes with permissions and a state check, and verify by reading back.
- **Version control:** record firmware and file versions for each device. A firmware update can change parameter numbers or defaults.

**Example data structures**

| Structure | Suggested fields |
| --- | --- |
| `UDT_Drive` | `cmdEnable`, `cmdStart`, `cmdReset`, `speedRef`, `stsReady`, `stsRunning`, `stsFault`, `stsWarning`, `speedActual`, `currentActual`, `faultCode`, `commOk` |
| `UDT_AnalogIn` | `raw`, `eng`, `unit`, `quality`, `valid`, `alarmLow`, `alarmHigh`, `wireBreak`, `simulate` |
| `UDT_Axis` | `power`, `homed`, `positionActual`, `positionTarget`, `velocityActual`, `followingError`, `axisState`, `errorId` |

### Electrical and Installation Considerations

- **EMC:** VFDs produce electrical noise. Use shielded motor cable terminated at both ends with 360-degree connections, route motor cables away from communication and analog cables, and cross them at right angles. Install line or output filters per the drive manual.
- **Grounding and shielding:** follow a consistent scheme. Shield termination practice differs for analog, RS-485, and Ethernet cables.
- **RS-485:** use a daisy-chain topology, terminate both physical ends (typically 120 Ω), apply bias resistors once at one point, and limit stub lengths. Check that all devices share the same baud rate, parity, and stop bits.
- **Ethernet:** use industrial-grade cables and connectors, stay within 100 m per copper segment, and keep link speeds and duplex settings consistent. Use managed switches with the features the protocol needs (for example, IGMP snooping for multicast I/O, LLDP for topology).
- **Analog loops:** use twisted shielded pairs, respect loop power limits, and ground the shield at one end to avoid ground loops. Isolate where the module requires it.
- **Power and heat:** account for harmonics and heat dissipation in the panel design. This is outside the communication scope but affects reliability.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Drive ignores commands | Control by PLC bit not set, drive in local mode, wrong command source parameter, switch-on inhibit active | Check status word bits, command source parameter, OFF2/OFF3 bits, enable inputs |
| Drive does not leave switch-on inhibit | Hardwired enable or STO missing, OFF2/OFF3 not released, previous fault | Verify the safety and enable terminals and the state of bits 1 and 2 |
| Drive starts but speed is wrong | Normalization or reference value mismatch, wrong scaling | Compare reference parameter, check raw words in hex |
| Communication fault on drive | Watchdog timeout, cable problem, wrong telegram, device name or address wrong | Check diagnostics, topology, telegram configuration, and watchdog time |
| Intermittent loss of communication | EMC, loose connector, termination problems, switch settings | Check shield terminations, replace cables, capture traffic |
| Values change in discrete steps or jump | Wrong data type, word or byte order, scaling errors | Test with known values, check endianness and register order |
| Analog value stuck at zero or full scale | Wire break, wrong module range, wrong scaling constants | Measure loop current, check module configuration, review thresholds |
| Instrument reads fine but quality is Uncertain | Maintenance required, sensor drift, substitute value in use | Read device diagnostics through HART, PA, or acyclic data |
| Modbus timeouts | Wrong slave ID, baud/parity mismatch, termination, polling too fast | Check settings on both ends, increase timeout, lengthen the polling interval |
| Parameter write has no effect | Device requires a save or reset command, write protected, value out of range | Read back, check write-enable parameters, check range limits |
| Axis following error | Tuning, mechanical issues, network jitter, torque limits | Check trace data, cycle jitter, and drive tuning |
| Drive reset does nothing | Fault cause still present, edge not seen, reset bit stuck | Remove the cause, generate a clean 0 to 1 edge, check status |

### Best Practices Checklist

- Use the device's standard profile and telegram where one exists, and consider a vendor library or function block that encapsulates control words.
- Obtain and archive the correct description file, firmware version, and parameter backup for every device.
- Implement drive control as an explicit state machine that waits for status feedback and has timeouts.
- Always handle the status or quality information of instrument data, and define a substitute or trip behavior for invalid values.
- Configure and test the drive's communication watchdog and fail-safe reaction, and test PLC STOP and restart behavior.
- Normalize and scale values through documented constants, and verify them with known inputs.
- Separate cyclic control data from acyclic configuration access, and verify acyclic writes by reading them back.
- Use user-defined types and standard blocks so every drive and instrument is handled the same way.
- Provide HMI faceplates with commands, states, fault codes, and diagnostics.
- Keep safety functions on certified safety channels. Never rely on standard network control for safety.
- Follow EMC and wiring guidelines, and test communication under real noise conditions.
- Record commissioning results, including parameter lists and test outcomes.

**Conclusion**

Drive and instrument integration connects the PLC's control logic to the devices that move product and measure the process. A reliable result depends on choosing a suitable interface, using the standard device profile, handling status and quality together with values, scaling carefully, and supervising communication from both ends. The device's own configuration, especially its communication watchdog and fault reaction, is as important as the PLC program. Safety functions remain on certified safety paths, and every integration is verified by deliberately testing fault and recovery behavior. These principles hold across Siemens, Rockwell, Beckhoff, Mitsubishi, and other platforms even where instruction names and parameter numbers differ.

**Related Topics**

- PROFIdrive application classes and telegram types
- CiA 402 and PLCopen Motion Control function blocks
- CIP Motion and EtherNet/IP AC Drive profile
- EtherCAT distributed clocks and CoE object dictionary
- HART and WirelessHART integration
- IO-Link master configuration and IODD files
- Modbus RTU and Modbus TCP register mapping
- Safe Torque Off and safety communication (PROFIsafe, CIP Safety, FSoE)
- Device description files (GSD, GSDML, EDS, ESI)
- Asset management with FDT/DTM and FDI
- Network redundancy (MRP, DLR, PRP/HSR)
- EMC and shielding practices for drives and instrumentation