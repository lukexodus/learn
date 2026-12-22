## Keyence and Other Compact PLC Platforms


### Introduction

A **compact PLC** is a small, cost-conscious controller with fixed or lightly expandable I/O. It typically sits in a small enclosure and targets stand-alone machines, small production cells, building services, and test or special-purpose equipment. This reference covers two things:

1. **Keyence**, a Japanese manufacturer best known for sensors, vision, and measurement. Its **KV series** PLCs are designed to work with those products, using the engineering tool **KV STUDIO**.
2. A survey of other widely used compact platforms: Siemens LOGO! and S7-1200, Rockwell Micro800, IDEC MicroSmart/FC6A, Eaton easyE4, Unitronics, AutomationDirect Click and Do-more, LS Electric XGB, and open-style controllers such as Arduino Opta.

**IEC 61131-3 refresher:** This is the international standard defining PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and the program organization model (programs, function blocks, functions).

**Scan cycle refresher:** A PLC repeatedly reads inputs, executes the user program, services communications, and writes outputs. One pass of this loop is the scan cycle, and its duration is the scan time.

**Key Points**

- Compact PLCs differ widely in tools, memory maps, instruction sets, and communication stacks. Programs are not portable between vendors without re-implementation.
- Model names, memory sizes, port counts, supported protocols, and software features change with firmware and software releases. Verify against current vendor catalogs, manuals, and release notes.
- Items tagged [Unverified] or [Inference] are model- or version-dependent, or are general guidance not tied to a specific manual.

---

### Characteristics of Compact PLC Platforms

| Characteristic | Typical Compact PLC | Typical Modular PLC |
| --- | --- | --- |
| I/O capacity | Tens to a few hundred points | Hundreds to thousands |
| Expansion | Limited expansion units, signal boards, or plug-in cartridges | Rack-based, many module types |
| Program and data memory | Small to moderate | Large, often with removable storage |
| Built-in features | Integrated I/O, serial or Ethernet, sometimes high-speed counters and pulse outputs | Features added through modules |
| Redundancy and safety | Rare, usually via separate safety relays or safety modules | Available on high-end families |
| Cost and footprint | Low | Higher |
| Typical engineering effort | Low to moderate | Moderate to high |

[Inference] The boundary is not strict. Some compact families (for example Keyence KV-8000 or Siemens S7-1200) scale to substantial I/O and network features while keeping a compact form factor.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img" aria-label="Compact PLC machine architecture (svg_diagram)">
<title>Compact PLC Machine Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Compact PLC Machine Architecture (svg_diagram)</text>
<rect x="30" y="55" width="220" height="70" rx="6" fill="#e8f0fe" stroke="#334466" />
<text x="140" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Engineering PC</text>
<text x="140" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">KV STUDIO / CCW / TIA / WindLDR</text>
<rect x="300" y="55" width="220" height="70" rx="6" fill="#fff4e0" stroke="#664422" />
<text x="410" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HMI / Touch Panel</text>
<text x="410" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor protocol or Modbus</text>
<rect x="570" y="55" width="220" height="70" rx="6" fill="#e9f7ec" stroke="#2f6a3c" />
<text x="680" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">SCADA / Data Logger</text>
<text x="680" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus TCP / EtherNet/IP / OPC UA</text>
<line x1="40" y1="170" x2="780" y2="170" stroke="#333333" stroke-width="3" />
<text x="410" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet / RS-485 control network</text>
<line x1="140" y1="125" x2="140" y2="170" stroke="#333333" stroke-width="2" />
<line x1="410" y1="125" x2="410" y2="170" stroke="#333333" stroke-width="2" />
<line x1="680" y1="125" x2="680" y2="170" stroke="#333333" stroke-width="2" />
<rect x="270" y="215" width="280" height="90" rx="6" fill="#f3e8fe" stroke="#553377" />
<text x="410" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Compact PLC (CPU + onboard I/O)</text>
<text x="410" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Expansion units / signal boards / cartridges</text>
<text x="410" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HSC inputs, pulse outputs, analog</text>
<line x1="410" y1="170" x2="410" y2="215" stroke="#333333" stroke-width="2" />
<rect x="40" y="350" width="220" height="70" rx="6" fill="#fde8e8" stroke="#773333" />
<text x="150" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Sensors / Vision / Encoders</text>
<text x="150" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Discrete, analog, pulse, serial</text>
<rect x="300" y="350" width="220" height="70" rx="6" fill="#e8fafd" stroke="#2a6677" />
<text x="410" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Actuators</text>
<text x="410" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Contactors, valves, solenoids</text>
<rect x="560" y="350" width="220" height="70" rx="6" fill="#f5f5f5" stroke="#555555" />
<text x="670" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Drives / Servo / Stepper</text>
<text x="670" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pulse train or fieldbus</text>
<line x1="340" y1="305" x2="150" y2="350" stroke="#333333" stroke-width="2" />
<line x1="410" y1="305" x2="410" y2="350" stroke="#333333" stroke-width="2" />
<line x1="480" y1="305" x2="670" y2="350" stroke="#333333" stroke-width="2" />
</svg>

---

### Keyence KV Series

#### Positioning

Keyence's PLC line is built around tight integration with the company's sensors, vision systems, code readers, laser markers, and HMIs. [Inference] A typical use case is a machine that already uses Keyence sensing and inspection products, where a KV controller reduces the effort of connecting and configuring them.

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **KV Nano (KV-N series)** | Compact, cost-sensitive machines | Fixed-I/O base units with expansion units. [Unverified] Onboard high-speed counters, pulse outputs, and communication ports vary by model |
| **KV-5000 / KV-5500** | Mid-range, building-block style | Unit-based expandable system. [Unverified] Largely succeeded by newer families |
| **KV-7000 / KV-7500 / KV-7300** | Higher-performance, unit-based | Built-in communication options and a large range of special units |
| **KV-8000** | High-performance machine control | Fast instruction execution, built-in industrial Ethernet options, and motion and sensor-integration features (model-dependent) |
| **KV-X series** | Newer generation, network-centric | [Unverified] Built-in industrial Ethernet features such as EtherCAT or EtherNet/IP on some models |

[Unverified] Family names, lifecycle status, and capability splits change over time. Confirm the current lineup in the Keyence catalog.

#### Hardware Architecture

A typical KV system consists of:

1. **CPU unit** with onboard communication ports and an SD card slot (model-dependent).
2. **Expansion I/O units** for discrete and analog signals.
3. **Special units** for high-speed counting, positioning, temperature input, serial communication, and network connectivity.
4. **Power supply** (24 V DC or AC, by model).

Units are added in sequence on the expansion bus. The software's **Unit Editor** must match the physical sequence, because the I/O assignment depends on it.

#### Engineering Software: KV STUDIO

| Feature | Description |
| --- | --- |
| **Ladder editor** | Main programming language, with mnemonic and graphical views |
| **Ladder function blocks** | Reusable ladder-based blocks [Unverified: name and exact scope vary by version] |
| **KV Script** | Keyence's text-based language for calculation-heavy logic [Unverified: syntax is proprietary and version-dependent] |
| **Unit Editor** | Configure and assign the physical unit sequence and parameters |
| **Monitor and simulator** | Online monitoring, and an offline simulator on supported versions |
| **Sensor and vision tools** | Integrated setup for compatible Keyence peripherals [Unverified: depends on product and software version] |
| **Documentation and comments** | Comments and labels attached to device addresses |

[Unverified] Whether a given KV family supports IEC 61131-3 Structured Text, Function Block Diagram, or SFC directly depends on the model and the KV STUDIO version. Check the current manual.

#### Memory and Addressing

Keyence uses device-type prefixes with channel-and-bit numbering.

| Device | Type | Description |
| --- | --- | --- |
| `R` | Bit and word | Relays. Inputs and outputs live in this area, assigned by unit position |
| `MR` | Bit and word | Internal auxiliary relays |
| `LR` | Bit and word | Latch (retentive) relays |
| `CR` | Bit | Control relays, with predefined system functions |
| `T` / `C` | Bit and word | Timers and counters |
| `DM` | Word | Data memory, a general 16-bit register area |
| `EM` / `FM` | Word | Extended and file memory areas [Unverified: ranges and retention differ by model] |
| `TM` | Word | Temporary data memory (cleared at power-up) [Unverified] |
| `CM` | Word | Control memory, with predefined system functions |
| `W` | Bit and word | Link relays |
| `Z` | Word | Index registers for indirect addressing |

**Bit numbering convention:** A relay address like `R00015` means channel `R000`, bit 15. Bits within a channel are numbered 00 to 15, and the next channel begins at `R00100`. This is neither octal nor hexadecimal. It is a decimal bit number from 00 to 15 appended to the channel number.

**Example**

| Address | Meaning |
| --- | --- |
| `R00000` | Channel 0, bit 0 |
| `R00015` | Channel 0, bit 15 |
| `R00100` | Channel 1, bit 0 |
| `R00115` | Channel 1, bit 15 |

[Unverified] The exact input and output relay ranges, retentive ranges, and extended device areas depend on the model. Confirm in the manual for the CPU and the installed units.

#### Ladder Mnemonic Examples

Keyence mnemonics resemble other Japanese-style instruction lists.

**Example: Seal-in (start/stop latch)**

```text
LD   R000       // start pushbutton (NO)
OR   R500       // seal-in contact
ANB  R001       // stop input, contact of a NC-wired input is TRUE when healthy
OUT  R500       // motor output
```

[Unverified] The exact mnemonic spelling (for example `ANB` versus `AND NOT`-style forms), operand format, and input and output relay addresses depend on the family and software version. Verify in the instruction reference.

**Output**

| Condition | Result |
| --- | --- |
| Start pressed and stop healthy | Output turns on and latches |
| Stop opens | Output turns off |

**Key Points**

- Stop pushbuttons are typically wired normally closed so that a wire break stops the machine. A normal stop pushbutton is not a safety function. Emergency stop must use certified safety hardware.

#### Communication

| Interface | Typical Use | Notes |
| --- | --- | --- |
| **Host Link (KV protocol)** | Programming, HMI, SCADA drivers | Serial and Ethernet variants. [Unverified] Frame and command details are in the Keyence manuals |
| **Modbus RTU / TCP** | Third-party devices and SCADA | Master and slave support is model- and unit-dependent |
| **EtherNet/IP** | Scanner or adapter, I/O with third-party PLCs | [Unverified] Built-in on some KV families or via an Ethernet unit |
| **EtherCAT** | Motion and I/O | [Unverified] Built-in on some newer families or via a dedicated unit |
| **PROFINET, DeviceNet, CC-Link, and others** | Plant integration | [Unverified] Typically via dedicated communication units |
| **Serial (RS-232C / RS-422A / RS-485)** | Barcode readers, meters, drives | Via onboard ports or serial units |

#### Sensor and Vision Integration

The practical differentiator of the Keyence ecosystem is the ability to connect the company's peripherals directly to the PLC. Typical patterns:

- Vision systems exchange results (OK/NG, measured values) and trigger commands with the PLC over Ethernet, serial, or I/O.
- Code readers send decoded data to PLC registers over serial or Ethernet.
- Measurement sensors and displacement sensors deliver analog, serial, or network data.
- [Unverified] Software support in KV STUDIO for configuring compatible products can reduce manual register mapping. Confirm per product pair.

**Key Points**

- Treat vendor-integrated setup as a convenience, and document the register map independently so the project survives replacement of a peripheral.
- Keep trigger and result handshakes explicit: command bit, busy flag, done flag, error flag, and a timeout.

#### Motion and High-Speed Functions

| Function | Notes |
| --- | --- |
| **High-speed counters** | Onboard or via units for encoders and pulse counting. Channels and maximum frequency vary by model |
| **Pulse outputs** | For stepper and servo drives. Frequency and axes vary by model. Use transistor outputs, not relays |
| **Positioning units** | Multi-axis positioning on dedicated units [Unverified] |
| **Networked motion** | EtherCAT-capable models for servo axes [Unverified] |

---

### Other Compact PLC Platforms

#### Overview Table

| Platform | Vendor | Typical Software | Languages | Notes |
| --- | --- | --- | --- | --- |
| **LOGO! 8** | Siemens | LOGO! Soft Comfort | FBD-style logic and LAD | Logic module for very small tasks, with onboard display on many models |
| **S7-1200** | Siemens | TIA Portal | LAD, FBD, SCL | Built-in PROFINET, signal boards, signal modules, and communication modules |
| **Micro800 (Micro820 / 830 / 850 / 870)** | Rockwell Automation | Connected Components Workbench | LD, FBD, ST | IEC 61131-3 with user-defined function blocks and plug-in modules |
| **FC6A / MicroSmart (FC5A)** | IDEC | WindLDR | Ladder-centric | Compact units with expansion and communication options |
| **easyE4** | Eaton | easySoft | Circuit-diagram style, with function blocks | Small control relay replacement with onboard display on many models |
| **Vision / UniStream / Samba** | Unitronics | VisiLogic / UniApps | Ladder-centric | PLC and HMI in one unit on many models |
| **Click / Do-more** | AutomationDirect | Click Programming Software / Do-more Designer | Ladder-centric | Click is low-cost and Do-more is more capable |
| **XGB (XBC / XBM)** | LS Electric | XG5000 | LD, IL, SFC and others | Compact and modular, common in Asian markets |
| **Opta** | Arduino | Arduino PLC IDE | IEC 61131-3 languages, plus Arduino code | [Unverified] Positioned toward small and IoT-enabled applications |

[Unverified] Language support, model lineups, and software names change with releases. Confirm in current vendor documentation.

#### Siemens LOGO! and S7-1200

- **LOGO!** is a logic module for very small tasks such as lighting, pumps, gates, and small HVAC. The logic uses function blocks (AND, OR, timers, counters, and others) connected on a canvas.
- **S7-1200** is a compact controller with built-in PROFINET. It uses a tag-based memory model with data blocks (DBs), and TIA Portal is the engineering environment. Typical program structure uses Organization Blocks (OBs), Function Blocks (FBs), Functions (FCs), and Data Blocks.
- [Unverified] Execution speed, memory sizes, I/O counts, and available signal boards vary by CPU model and firmware.

#### Rockwell Micro800

- Programmed in **Connected Components Workbench** with IEC 61131-3 languages, variables by name, and user-defined function blocks.
- Models range from fixed-I/O controllers (Micro810/820/830) to expandable controllers (Micro850/870) with plug-in modules. [Unverified] Exact I/O capacity and Ethernet features vary by model.
- Communication typically includes Modbus RTU and, on Ethernet-capable models, Modbus TCP and EtherNet/IP. [Unverified]

#### IDEC, Eaton, Unitronics, AutomationDirect, LS Electric, Arduino Opta

- **IDEC FC6A:** Compact ladder-centric controllers with expansion and Ethernet or serial options.
- **Eaton easyE4:** A small controller bridging relay logic and PLC capability, typically programmed in a circuit-diagram view with function blocks. [Unverified]
- **Unitronics:** Often integrates PLC, HMI, and I/O in a single package, with a single engineering tool for both PLC logic and screens. [Unverified]
- **AutomationDirect Click and Do-more:** Cost-focused PLCs with ladder programming. Do-more adds more advanced instruction and communication features. [Unverified]
- **LS Electric XGB:** Compact and modular family using XG5000. [Unverified]
- **Arduino Opta:** A small industrial-style controller programmable with IEC 61131-3 languages or Arduino-style code. [Unverified] Confirm certifications, environmental ratings, and supported protocols against requirements before choosing it for production machinery.

---

### Common Foundations

#### Scan Time and Response Time

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ and $T_{out}$ are the I/O refresh times, $T_{prog}$ is the user program execution time, and $T_{comm}$ is the time servicing communication and system tasks.

A conservative worst-case input-to-output response for a point updated once per scan is:

$$t_{resp} \approx t_{filter} + 2 \times T_{scan} + t_{out}$$

**Example**

An input has a 10 ms filter, the scan time is 5 ms, and the output delay is 5 ms.

$$t_{resp} \approx 10 + 2 \times 5 + 5 = 25\ ms$$

[Inference] This is a planning estimate. Interrupt inputs, immediate I/O refresh instructions, and high-speed counters respond faster than a scan-based estimate. Verify by measurement.

#### High-Speed Counter Frequency

**Quadrature encoder refresher:** A quadrature encoder outputs two pulse trains (A and B) offset by 90 degrees. A counter can count one, two, or four edges per encoder line (1x, 2x, 4x), which determines the count rate.

The required counter input frequency is:

$$f = \frac{n}{60} \times N_{ppr} \times k$$

where $n$ is the speed in rpm, $N_{ppr}$ is the encoder pulses per revolution, and $k$ is the multiplication factor.

**Example**

An encoder with $N_{ppr} = 1000$ runs at $n = 3000$ rpm with 4x counting.

$$f = \frac{3000}{60} \times 1000 \times 4 = 200000\ Hz = 200\ kHz$$

Check this figure against the maximum input frequency of the specific counter input on the chosen model, including the counting mode. [Unverified] Maximum frequency often differs between single-phase and quadrature modes and between onboard and unit-based counters.

#### Pulse Output Frequency

$$f = \frac{v}{p} \times N_{ppr}$$

where $v$ is the linear speed, $p$ is the travel per motor revolution, and $N_{ppr}$ is the pulses per revolution set in the drive.

**Example**

$p = 5\ mm$ per revolution, $N_{ppr} = 5000$, $v = 100\ mm/s$.

$$f = \frac{100}{5} \times 5000 = 100000\ Hz = 100\ kHz$$

If the PLC cannot reach this frequency, reduce the pulses per revolution on the drive, reduce the speed, or use a fieldbus-based motion option. Relay outputs cannot generate pulse trains.

---

### Programming Examples (Portable IEC 61131-3 Structured Text)

The following blocks are written in standard Structured Text so the logic can be ported. On platforms without ST support, translate the logic to ladder and adapt declarations, timers, and I/O mapping to the platform's conventions.

#### Example: Motor Control with Feedback Supervision

**Example**

```iecst
FUNCTION_BLOCK FB_MotorControl
VAR_INPUT
    xStart           : BOOL;        // momentary start (NO)
    xStopOK          : BOOL;        // TRUE = stop circuit healthy (NC wiring)
    xOverloadOK      : BOOL;        // TRUE = healthy
    xRunFeedback     : BOOL;        // contactor auxiliary contact
    xReset           : BOOL;
    tFeedbackTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    xContactor       : BOOL;
    xRunning         : BOOL;
    xFault           : BOOL;
END_VAR
VAR
    tonFeedback      : TON;
    rtReset          : R_TRIG;
    xLatch           : BOOL;
END_VAR

// Feedback supervision using previous-scan contactor state
tonFeedback(IN := xContactor AND NOT xRunFeedback, PT := tFeedbackTimeout);
IF tonFeedback.Q OR NOT xOverloadOK THEN
    xFault := TRUE;
END_IF

// Reset on rising edge, only when causes are cleared
rtReset(CLK := xReset);
IF rtReset.Q AND xOverloadOK AND xStopOK AND NOT tonFeedback.Q THEN
    xFault := FALSE;
END_IF

// Seal-in
IF NOT xStopOK OR xFault THEN
    xLatch := FALSE;
ELSIF xStart THEN
    xLatch := TRUE;
END_IF

xContactor := xLatch AND NOT xFault;
xRunning   := xContactor AND xRunFeedback;
```

**Output**

| Condition | Result |
| --- | --- |
| Start pressed, no fault | `xContactor` latches TRUE |
| Stop circuit opens | `xContactor` drops to FALSE |
| Feedback missing for more than 2 s | `xFault` TRUE and contactor drops |
| Overload trips | `xFault` TRUE until the cause clears and a reset edge occurs |

#### Example: Analog Scaling with Clamping

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

**Example**

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT;
    iRawMax : INT;
    rEngMin : REAL;
    rEngMax : REAL;
END_VAR
VAR
    rSpan   : REAL;
    rRaw    : REAL;
END_VAR

rSpan := INT_TO_REAL(iRawMax) - INT_TO_REAL(iRawMin);
IF rSpan = 0.0 THEN
    F_Scale := rEngMin;          // avoid division by zero
    RETURN;
END_IF

IF iRaw < iRawMin THEN
    rRaw := INT_TO_REAL(iRawMin);
ELSIF iRaw > iRawMax THEN
    rRaw := INT_TO_REAL(iRawMax);
ELSE
    rRaw := INT_TO_REAL(iRaw);
END_IF

F_Scale := rEngMin + ((rRaw - INT_TO_REAL(iRawMin)) / rSpan) * (rEngMax - rEngMin);
```

**Output**

For a hypothetical module raw range of 0 to 4000 mapped to 0 to 10 bar, a raw value of 1000 gives:

$$y = 0 + \frac{1000}{4000} \times 10 = 2.5\ bar$$

[Unverified] Real modules use different raw ranges (for example 0 to 4000, 0 to 8000, 0 to 32000, or signed). Many modules offer built-in scaling parameters. Confirm in the module manual and check live-zero handling for 4–20 mA signals.

#### Example: Vision Inspection Handshake

A typical pattern for triggering a vision system or code reader from a PLC and waiting for a result.

**Example**

```iecst
FUNCTION_BLOCK FB_InspectionHandshake
VAR_INPUT
    xRequest     : BOOL;          // start an inspection cycle
    xBusy        : BOOL;          // from camera/reader: busy
    xDone        : BOOL;          // from camera/reader: result ready
    xResultOK    : BOOL;          // inspection OK result
    tTimeout     : TIME := T#3S;
END_VAR
VAR_OUTPUT
    xTrigger     : BOOL;          // trigger command to camera/reader
    xPass        : BOOL;
    xFail        : BOOL;
    xComError    : BOOL;
END_VAR
VAR
    eStep        : INT := 0;      // 0 idle, 1 triggered, 2 waiting, 3 evaluate
    tonWait      : TON;
    rtReq        : R_TRIG;
END_VAR

rtReq(CLK := xRequest);
tonWait(IN := (eStep = 1) OR (eStep = 2), PT := tTimeout);

CASE eStep OF
    0:
        xTrigger := FALSE;
        IF rtReq.Q THEN
            xPass := FALSE; xFail := FALSE; xComError := FALSE;
            xTrigger := TRUE;
            eStep := 1;
        END_IF
    1:
        IF xBusy THEN
            xTrigger := FALSE;   // drop trigger once acknowledged by busy
            eStep := 2;
        ELSIF tonWait.Q THEN
            xTrigger := FALSE;
            xComError := TRUE;
            eStep := 0;
        END_IF
    2:
        IF xDone THEN
            eStep := 3;
        ELSIF tonWait.Q THEN
            xComError := TRUE;
            eStep := 0;
        END_IF
    3:
        xPass := xResultOK;
        xFail := NOT xResultOK;
        eStep := 0;
END_CASE
```

**Output**

- Request rising edge raises `xTrigger` and moves to the wait step.
- When the device reports busy, the trigger drops, and when done is reported the result is latched into `xPass` or `xFail`.
- If the device never acknowledges or never completes within the timeout, `xComError` is set and the block returns to idle.

[Inference] Exact handshake bit names, trigger polarity, and timing requirements depend on the specific camera, reader, and communication method. Adapt to the peripheral's documentation.

---

### Cross-Platform Pattern Comparison

| Pattern | Keyence KV (IL, illustrative) | Mitsubishi / Delta style (IL) | Siemens S7-1200 (LAD/SCL) | Rockwell Micro800 (ST) |
| --- | --- | --- | --- | --- |
| Normally-open contact | `LD R000` | `LD X0` | `A %I0.0` style in LAD | `Input1` in ST or LD contact |
| Normally-closed contact | `LDB R000` | `LDI X0` | `AN` style in LAD | `NOT Input1` |
| Series NC contact | `ANB R001` | `ANI X1` | Series NC contact | `AND NOT Input2` |
| Output | `OUT R500` | `OUT Y0` | `=` coil | `Output1 := ...;` |
| Memory style | Device letter plus channel and bit | Device letter plus octal or decimal index | Tags, optional absolute addressing | Named variables |
| Timer | `TMR` style instruction [Unverified] | `TMR T0 K50` style | IEC timer instance (`TON`) | IEC timer instance (`TON`) |

[Unverified] Mnemonic spelling and operand format vary by family and tool version. The table is conceptual.

---

### Platform Selection

```mermaid
flowchart TD
    A[Define machine requirements] --> B{I/O count and complexity}
    B -- Very small, relay replacement --> C[LOGO! / easyE4 / Click]
    B -- Small to mid machine --> D{Main need}
    B -- Larger or network-heavy --> E[Move to a modular or high-end family]
    D -- Tight vision and sensor integration --> F[Keyence KV-N / KV-8000 / KV-X]
    D -- IEC 61131-3 with open libraries --> G[Micro800 / S7-1200 / CODESYS-based compact]
    D -- Integrated PLC and HMI --> H[Unitronics / IDEC / all-in-one units]
    D -- Existing installed base --> I[Stay with the installed vendor family]
    F --> J[Confirm network, motion, and certification needs against catalog]
    G --> J
    H --> J
```

#### Selection Criteria Checklist

| Criterion | Questions to Answer |
| --- | --- |
| I/O and expansion | Is there headroom of at least 20 percent, and which expansion types exist? |
| Performance | Is scan time and instruction speed sufficient, and are fast inputs and outputs available? |
| Motion | How many axes, which interface (pulse or network), and which maximum frequency? |
| Communication | Which protocols are required, and are they onboard or optional modules? |
| Software | Which languages are supported, and are libraries, simulation, and version control adequate? |
| Environment and certification | Which temperature, vibration, and regulatory approvals are needed? |
| Support and lifecycle | Is local technical support available, and what is the product lifecycle status? |
| Total cost | Are licenses, cables, and communication options included in the comparison? |

---

### Project Workflow

```mermaid
flowchart TD
    A[Create I/O list and functional specification] --> B[Select platform and CPU model]
    B --> C[Create project and configure units or modules]
    C --> D[Assign I/O addresses, symbols, and comments]
    D --> E[Write logic: ladder, ST, or vendor language]
    E --> F[Compile and fix errors]
    F --> G{Hardware available?}
    G -- No --> H[Use simulator if supported]
    G -- Yes --> I[Configure connection: USB, serial, or Ethernet]
    H --> I
    I --> J[Download program and settings]
    J --> K[Commission: monitor, tune, test faults]
    K --> L[Set password protection and archive project]
```

---

### Communication Basics

| Protocol | Typical Use | Notes |
| --- | --- | --- |
| **Modbus RTU / ASCII** | Meters, drives, HMIs, legacy devices | Master-slave serial, widely supported |
| **Modbus TCP** | SCADA, HMIs, gateways | Ethernet variant of Modbus |
| **EtherNet/IP** | Distributed I/O and scanners | Common with Rockwell-influenced systems |
| **PROFINET** | Siemens-centric plants | Native on S7-1200, via modules elsewhere |
| **EtherCAT** | Servo and I/O | Available on specific compact motion controllers |
| **Vendor serial or Ethernet protocols** | HMI, SCADA, programming | Examples include Keyence Host Link and others. They are typically unauthenticated |

Modbus function code summary: FC01 (read coils), FC02 (read discrete inputs), FC03 (read holding registers), FC04 (read input registers), FC05/FC06 (write single coil/register), FC15/FC16 (write multiple coils/registers).

#### Modbus Addressing Caution

Modbus documentation often uses one-based register numbering while the wire protocol uses zero-based offsets. Each vendor also maps its own memory areas (for example DM registers or tag data) to Modbus addresses differently. Verify the mapping and offset convention in the controller manual and in the master's configuration before commissioning.

---

### Cybersecurity and Access Protection

Many compact controllers rely on serial or vendor-specific protocols that provide no authentication or encryption. Protection therefore depends on architecture and device settings.

- Segment control networks and restrict engineering access with firewalls, VPN, or managed switches, following IEC 62443 guidance.
- Set program, upload, and online-change passwords where the CPU and software support them. [Unverified] Protection levels differ by vendor and model.
- Disable unused ports and services, and change default IP addresses and station numbers where practical.
- Do not expose Modbus TCP, EtherNet/IP, or vendor-specific ports directly to untrusted networks.
- Treat removable media (SD cards, USB sticks) as a path for unauthorized program changes, and control physical access.
- Keep firmware and engineering software current, reading release notes for security fixes.
- Archive backups in controlled storage, with firmware and software versions recorded.

---

### Migration and Interoperability

| Scenario | Notes |
| --- | --- |
| **Within a vendor family** | Usually supported by the vendor tool with CPU type changes. Review instruction compatibility, memory ranges, and unit assignments |
| **Keyence KV family upgrade** | [Inference] KV STUDIO generally supports project conversion between KV families, but unit configuration, special unit parameters, and high-speed functions need review |
| **Cross-vendor migration** | No automatic conversion. Rebuild from the functional specification, I/O list, and documented logic |
| **PLCopen XML exchange** | [Unverified] Supported by some IEC 61131-3 tools for exchanging POU logic, but vendor-specific libraries and I/O are not carried over |
| **Compact to modular upgrade** | Reuse structured logic as function blocks, and rework addressing, tasks, and communication |

---

### Best Practices

1. **Maintain a master I/O list** with terminal, device address, symbolic name, and wiring type (NO or NC) for every point.
2. **Confirm addressing conventions** (channel-and-bit, octal, hexadecimal, or tag-based) before wiring and communication maps are built.
3. **Use symbols and comments** even in device-addressed tools, and document every register block shared with an HMI, SCADA, or peripheral.
4. **Verify the unit or module sequence** against the physical hardware, since misordered configurations cause wrong I/O assignment.
5. **Understand retentive areas.** Place only values that must survive power loss in latched or flash-backed ranges, and avoid writing to flash-backed storage cyclically because endurance is limited. [Inference]
6. **Handle faults explicitly**: communication timeouts, sensor out-of-range checks, feedback supervision, and peripheral error states.
7. **Use explicit handshakes** for vision systems, code readers, and drives, with busy, done, error, and timeout logic.
8. **Control scan time** by limiting large loops, large block moves, and heavy communication instructions per scan.
9. **Use hardware high-speed functions** (counters, interrupts, pulse outputs) for fast events rather than scan-based inputs.
10. **Keep safety functions on certified safety hardware**, not on standard inputs and outputs.
11. **Pin and record versions** of firmware, expansion units, and engineering software, and archive the project before every commissioning change.

---

### Common Issues and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Cannot connect to the PLC | Wrong port, baud rate, IP address, or driver. Cable pinout or USB driver problem | Verify settings on both sides, test the cable, and confirm the selected connection driver |
| Wrong I/O point activates | Address numbering misunderstood, or unit sequence differs from the configuration | Compare the I/O list with terminal labels and check the unit configuration against the hardware |
| Unit not recognized or error LED on | Unit configuration mismatch, bus fault, or unsupported unit combination | Compare the unit editor with hardware, check unit LEDs, and review power budget |
| Communication works intermittently | Missing RS-485 termination or bias, noise, ground differences | Add termination at bus ends, use shielded twisted pair, and check grounding |
| Modbus data off by one register | Zero-based versus one-based confusion | Verify the mapping convention in documentation and master settings |
| Vision or reader result never arrives | Handshake bits misinterpreted, trigger polarity wrong, or timeout too short | Review the handshake documentation, monitor busy and done signals, and extend the timeout where appropriate |
| Counter value drifts or misses pulses | Input frequency above limit, wrong counting mode, noise, or filter setting too slow | Check maximum frequency, counting mode, shielding, and input filter settings |
| Retained data lost on power cycle | Value placed in a non-retentive range, battery depleted, or memory cleared at download | Move the value to a retentive range, check battery status, and review download options |
| Scan time too long or watchdog error | Excessive loops, heavy communication, or large block moves | Measure scan time, optimize the program, and reduce communication load |
| Pulse axis loses steps | Frequency above output limit, acceleration too high, or relay output used | Check maximum frequency, ramp settings, and output type |
| Analog value incorrect | Range mismatch between module configuration, wiring, and scaling | Verify channel configuration, wiring, and scaling parameters |

---

**Conclusion**

Compact PLCs trade capacity and expansion flexibility for low cost, small size, and fast setup. Keyence's KV series is distinguished by its integration with the company's sensing, vision, and identification products, using KV STUDIO and a relay-and-data-memory addressing model. Other compact platforms (Siemens LOGO! and S7-1200, Rockwell Micro800, IDEC, Eaton, Unitronics, AutomationDirect, LS Electric, and Arduino Opta) offer different balances of IEC 61131-3 support, built-in networking, integrated HMI, and cost. Reliable results on any of them depend on verifying addressing conventions, retentive memory behavior, unit configuration, communication settings, and high-speed I/O limits against current vendor documentation, and on keeping logic structured enough to be re-implemented on another platform when requirements outgrow the controller.

**Related Topics**

- Keyence KV STUDIO project structure, Unit Editor, and ladder function blocks
- Keyence KV Script and text-based programming options
- Keyence vision, code reader, and sensor integration with PLC handshakes
- High-speed counter and pulse-output configuration on compact PLCs
- Siemens S7-1200 and TIA Portal programming
- Rockwell Micro800 and Connected Components Workbench
- IDEC, Eaton, Unitronics, AutomationDirect, and LS Electric compact PLC workflows
- Modbus RTU and Modbus TCP register mapping and troubleshooting
- EtherNet/IP and EtherCAT on compact controllers
- Portable IEC 61131-3 function block design across vendors
- IEC 62443 cybersecurity measures for legacy industrial protocols
- Project backup, version control, and change management for PLC software