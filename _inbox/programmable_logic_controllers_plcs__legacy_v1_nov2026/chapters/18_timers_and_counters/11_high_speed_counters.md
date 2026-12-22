## High Speed Counters


### Overview

A **high-speed counter (HSC)** is a counting function implemented in dedicated hardware inside a PLC (or on a dedicated counter module). It counts pulses independently of the program scan cycle. A standard software counter (CTU, CTD, CTUD) increments an accumulator on each FALSE → TRUE transition of an input, but it can only see that transition if the signal is sampled in one scan as FALSE and in a later scan as TRUE. An HSC counts each edge as it occurs at the input terminal and stores the result in a hardware register that the program reads or controls.

HSCs are used for incremental **encoders** (position and speed), **flow meters**, **tachometers**, high-speed product detection, and any pulse train too fast for scan-based counting.

**Key Points**

- An HSC counts in hardware, so its maximum input frequency is set by the input circuit and counter chip (typically kilohertz to hundreds of kilohertz), not by scan time.
- An HSC supports several **counting modes**: single pulse, pulse plus direction, separate up/down pulses, and **quadrature (A/B)** with optional ×1, ×2, or ×4 multiplication.
- Most HSCs add **comparators** (compare or preset values), **interrupts**, **direct output control**, **capture/latch**, **external reset or index**, **gate/hold**, and **frequency or period measurement**.
- The count is usually a 32-bit signed integer. At high rates, it can overflow within hours.
- HSC configuration, instruction sets, address mapping, and electrical specifications are vendor- and model-specific and are not defined by IEC 61131-3. Always verify against the manual for the target controller.

---

### Why Software Counters Are Not Enough

A software counter must observe both logic states of the pulse. Each state must last at least one scan time ($T_{scan}$), plus any input filter delay ($t_{filter}$):

$$f_{max,software} \approx \frac{1}{2 \times (T_{scan} + t_{filter})}$$

**Example**

With $T_{scan} = 10\ \text{ms}$ and $t_{filter} = 0$:

$$f_{max,software} \approx \frac{1}{2 \times 0.010\ \text{s}} = 50\ \text{Hz}$$

A typical encoder easily exceeds this. Consider a 1024 PPR (pulses per revolution) encoder at 3000 RPM:

$$f_{channel} = \frac{3000}{60} \times 1024 = 51{,}200\ \text{Hz}$$

This is about three orders of magnitude above what scan-based counting can follow. An HSC handles it in hardware.

Two additional limitations of software counting also motivate HSCs:

| Limitation | Effect | HSC Remedy |
| --- | --- | --- |
| Scan-time granularity | Counts missed or aliased at higher frequencies | Hardware edge capture |
| Output response tied to scan | Action occurs up to a scan late | Hardware compare drives outputs directly |
| No direction sensing from one input | Cannot distinguish forward from reverse | Quadrature decoding |
| Single-phase jitter at standstill | Edge chatter produces spurious counts | Quadrature decoding cancels back-and-forth edge jitter |

---

### Architecture

An HSC is a small signal-processing pipeline between the field device and the PLC program.

```mermaid
flowchart LR
    ENC["Encoder / Pulse Source"] --> COND["Input Conditioning and Filter"]
    COND --> DEC["Decoder: pulse-dir, up/down, quadrature"]
    DEC --> CNT["Counter Register (typically 32-bit)"]
    IDX["Index Z / External Reset / Gate / Capture Inputs"] --> CNT
    CNT --> CMP["Comparators: compare / preset values"]
    CMP --> OUT["Direct Hardware Outputs"]
    CMP --> INT["Interrupt / Event Task"]
    CNT --> IMG["Process Image / Data Table"]
    IMG --> PRG["PLC Program (scan-based)"]
    PRG --> CTL["Control: enable, reset, load, new compare values"]
    CTL --> CNT
```

| Block | Function |
| --- | --- |
| Input conditioning | Level matching (24 V, 5 V differential), filtering, and optional signal inversion |
| Decoder | Interprets the signal set as single-phase, up/down, or quadrature and generates count and direction events |
| Counter register | Holds the current value (usually 32-bit signed) |
| Comparators | Compare the register to one or more stored values; trigger outputs or interrupts without waiting for the scan |
| Capture/latch | Copies the count into a separate register on an external event |
| Control/status | Enable, reset, load, direction override, compare update, and status flags (overflow, compare reached, direction) |
| Process image link | Makes the count visible to the program, typically as a snapshot refreshed during the scan |

**Key Points**

- The counter register updates asynchronously from the program scan. A program that reads the value at several points in one scan can see different numbers. Copy the count to a local variable once per scan (or per task execution) and use that copy throughout.
- Control commands written by the program (for example, a new compare value) take effect with a latency that depends on the platform, often at the end of the scan or through a dedicated instruction. [Inference] Do not assume immediate application.

---

### Counting Modes and Input Signal Types

| Mode | Inputs | Direction Source | Typical Use |
| --- | --- | --- | --- |
| Single-phase up counter | 1 pulse input | Fixed (up) | Flow meter, product counting |
| Single-phase with direction input | Pulse + direction level | Direction input | Conveyors with known travel direction |
| Two-input up/down | Separate up-pulse and down-pulse inputs | Which input pulses | Bidirectional pulse sources |
| Quadrature (A/B) | Two channels 90° out of phase | Phase relationship (which leads) | Incremental encoders |
| Quadrature with index | A, B, and Z | Phase relationship; Z for reference | Position with homing reference |
| Period/frequency measurement | Single pulse input | Not applicable | Speed from tachometer or flow meter |

#### Quadrature Encoding

An incremental encoder produces two square-wave channels, **A** and **B**, offset by a quarter of a period (90° electrical). The order in which the channels change shows the direction of rotation: by common convention, A leading B counts up (forward), and B leading A counts down. The convention is configurable on most platforms and can usually be swapped by exchanging A and B wiring or setting an invert option.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 270" width="560" height="270" role="img" font-family="sans-serif" font-size="12">
<title>Quadrature Encoder Signals (svg_diagram)</title>
<text x="280" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Quadrature Encoder Signals, Forward Rotation (svg_diagram)</text>

<text x="8" y="90" fill="currentColor">Channel A</text>

<text x="8" y="160" fill="currentColor">Channel B</text>

<text x="8" y="210" fill="currentColor">4x count</text>

<g stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.5">
<path d="M 100 60 V 190" />
<path d="M 140 60 V 190" />
<path d="M 180 60 V 190" />
<path d="M 220 60 V 190" />
<path d="M 260 60 V 190" />
<path d="M 300 60 V 190" />
<path d="M 340 60 V 190" />
<path d="M 380 60 V 190" />
<path d="M 420 60 V 190" />
<path d="M 460 60 V 190" />
</g>
<path d="M 60 100 H 100 V 70 H 180 V 100 H 260 V 70 H 340 V 100 H 420 V 70 H 500" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 60 170 H 140 V 140 H 220 V 170 H 300 V 140 H 380 V 170 H 460 V 140 H 500" fill="none" stroke="currentColor" stroke-width="2" />
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="100" y="210">1</text>
<text x="140" y="210">2</text>
<text x="180" y="210">3</text>
<text x="220" y="210">4</text>
<text x="260" y="210">5</text>
<text x="300" y="210">6</text>
<text x="340" y="210">7</text>
<text x="380" y="210">8</text>
<text x="420" y="210">9</text>
<text x="460" y="210">10</text>
</g>
<g fill="currentColor" font-size="11">
<text x="8" y="238">1x: A rising edges only | 2x: both edges of A | 4x: every edge of A and B</text>
<text x="8" y="256">A leads B by 90 degrees (a quarter of one channel period) in forward rotation.</text>
</g>
</svg>

#### Quadrature Decoding Logic

The pair of channel states $(A, B)$ steps through a Gray-code sequence. In forward rotation: $00 \rightarrow 10 \rightarrow 11 \rightarrow 01 \rightarrow 00$. In reverse rotation, the sequence runs backward.

| Previous (A B) | New (A B) | Result |
| --- | --- | --- |
| 00 | 10 | +1 |
| 10 | 11 | +1 |
| 11 | 01 | +1 |
| 01 | 00 | +1 |
| 00 | 01 | −1 |
| 01 | 11 | −1 |
| 11 | 10 | −1 |
| 10 | 00 | −1 |
| Same state | Same state | 0 |
| 00 ↔ 11 or 01 ↔ 10 (both bits changed) | – | Invalid; at least one edge was missed |

```mermaid
stateDiagram-v2
    direction LR
    S00: A=0 B=0
    S10: A=1 B=0
    S11: A=1 B=1
    S01: A=0 B=1
    S00 --> S10: forward +1
    S10 --> S11: forward +1
    S11 --> S01: forward +1
    S01 --> S00: forward +1
    S00 --> S01: reverse -1
    S01 --> S11: reverse -1
    S11 --> S10: reverse -1
    S10 --> S00: reverse -1
```

An invalid (two-bit) transition indicates the signals changed faster than the decoder could resolve, or noise corrupted an edge. Some HSCs set an error flag. Many do not.

**Advantage over single-phase counting:** If a machine stops with an encoder edge sitting on a switching threshold, vibration can make a single channel chatter. A single-phase counter counts each chatter edge as a pulse. In quadrature decoding, the chatter moves back and forth between the same two states, producing $+1$ and $-1$ that cancel. The net count stays correct.

#### Multiplication Modes

| Mode | Counts Per Channel Cycle | Counts Per Revolution (for $PPR$ pulses per rev) |
| --- | --- | --- |
| ×1 | 1 | $PPR$ |
| ×2 | 2 | $2 \times PPR$ |
| ×4 | 4 | $4 \times PPR$ |

The multiplier increases resolution but does not change the channel frequency. It does increase the **count rate** the decoder must process. Some datasheets specify the maximum frequency per channel, and others specify the maximum count rate. Always confirm which one applies.

---

### Resolution, Frequency, and Overflow Calculations

#### Resolution

Angular resolution per count:

$$\theta_{count} = \frac{360^\circ}{PPR \times M}$$

where $M$ is the multiplier (1, 2, or 4).

**Example:** $PPR = 1024$, $M = 4$:

$$\theta_{count} = \frac{360^\circ}{4096} \approx 0.0879^\circ$$

Linear resolution for a lead screw with lead $L$:

$$\Delta x_{count} = \frac{L}{PPR \times M}$$

**Example:** $L = 5\ \text{mm}$, $PPR = 1000$, $M = 4$:

$$\Delta x_{count} = \frac{5\ \text{mm}}{4000} = 0.00125\ \text{mm} = 1.25\ \mu\text{m}$$

Conversion from counts to engineering units:

$$x = N_{count} \times \Delta x_{count} + x_{offset}$$

#### Frequency

Channel frequency from shaft speed ($n$ in RPM):

$$f_{channel} = \frac{n}{60} \times PPR$$

Count rate at the decoder:

$$f_{count} = f_{channel} \times M$$

**Example:** $n = 3000\ \text{RPM}$, $PPR = 1024$, $M = 4$:

$$f_{count} = 50 \times 1024 \times 4 = 204{,}800\ \text{counts/s}$$

Maximum shaft speed for a given channel frequency limit $f_{lim}$:

$$n_{max} = \frac{60 \times f_{lim}}{PPR}$$

**Example:** $f_{lim} = 100\ \text{kHz}$ (per channel), $PPR = 1024$:

$$n_{max} = \frac{60 \times 100{,}000}{1024} \approx 5859\ \text{RPM}$$

#### Minimum Pulse Width and Filtering

For a symmetric square wave, the minimum high or low time is:

$$t_{min} = \frac{1}{2 f_{channel}}$$

At 100 kHz, $t_{min} = 5\ \mu\text{s}$. The input filter must pass signals of this width. As a rule of thumb, the filter time should be shorter than $t_{min}$:

$$f_{max,filter} \approx \frac{1}{2\, t_{filter}}$$

For example, a 1 ms input filter limits the usable frequency to about 500 Hz, regardless of the HSC hardware capability. Many HSC inputs have a configurable filter. Verify that it is set to a short value (or disabled) for fast signals, and balance this against noise immunity.

For quadrature signals, the manufacturer typically also specifies a **minimum time between A and B edges**. With a perfect 90° phase offset, edge spacing at $f_{channel}$ is $\frac{1}{4 f_{channel}}$, which is $2.5\ \mu\text{s}$ at 100 kHz.

#### Time to Counter Overflow

For a 32-bit signed register, starting from zero and counting in one direction:

$$T_{overflow} = \frac{2^{31}}{f_{count}}$$

**Example:** $f_{count} = 204{,}800\ \text{counts/s}$:

$$T_{overflow} = \frac{2{,}147{,}483{,}648}{204{,}800} \approx 10{,}486\ \text{s} \approx 2.9\ \text{h}$$

A continuously rotating, never-reset encoder wraps within hours. Rollover handling is therefore a design requirement for continuous applications (see the section on rollover and range handling).

---

### Electrical Interface

#### Encoder Output Types

| Output Type | Signal Level | Wiring Notes |
| --- | --- | --- |
| NPN open collector | Switches to 0 V; needs a pull-up | Match to sourcing-capable (PNP-type) or pull-up-equipped inputs |
| PNP open collector | Switches to supply voltage | Match to sinking-type inputs |
| Push-pull (HTL) | Actively driven between 0 V and supply (often 10–30 V) | Most compatible with 24 V DC HSC inputs |
| TTL / RS-422 line driver (differential) | 5 V differential pairs (A, /A, B, /B, Z, /Z) | Requires differential-capable HSC inputs; best noise immunity and longest cable runs |

**Important:** A 24 V single-ended HSC input does not accept a 5 V TTL or RS-422 signal directly. Choose an encoder whose output type matches the controller's HSC input, or use a level converter. Mismatched voltage levels cause missed counts or damaged inputs.

#### Wiring Practices

| Practice | Reason |
| --- | --- |
| Use shielded, twisted-pair cable; ground the shield at one end, per the manufacturer's guidance | Reduces coupled noise |
| Keep encoder cabling separate from motor and drive power cables | Prevents capacitive and inductive coupling |
| Use differential (line-driver) signals for long runs or noisy environments | Common-mode noise rejection |
| Keep cables as short as the application allows at high frequency | Capacitance rounds edges and reduces maximum frequency |
| Power the encoder from a clean, correctly sized supply | Supply dips produce false or missed pulses |
| Use the dedicated HSC terminals, not general-purpose inputs | Only HSC-capable terminals connect to the hardware counter |
| Set the input filter appropriate to the signal frequency | Too long loses pulses; too short passes noise |

---

### Core HSC Functions

| Function | Description | Typical Use |
| --- | --- | --- |
| **Count value read** | Program reads the counter register | Position display, speed computation |
| **Preset/load** | Program writes a value into the counter register | Set position after homing; set an offset |
| **Reset** | Counter forced to 0 by the program or an external input | Zeroing at a home switch |
| **Index (Z) reset/capture** | Z pulse occurs once per revolution and resets, or latches, the count | Absolute reference after homing |
| **Compare / set-reset points** | One or more values compared against the count in hardware; reaching them triggers an output or an interrupt | Cutters, fillers, labelers, diverters |
| **Interrupt on event** | Compare hit, direction change, overflow, or index triggers a high-priority task | Time-critical response |
| **Capture/latch** | External input copies the present count into a register at the instant of the event | Registration mark, product edge position |
| **Gate/hold** | Enables or freezes counting from an external input or program bit | Count only while a gate sensor is active |
| **Direction override** | Program or input sets count direction | Pulse-plus-direction applications |
| **Frequency/period measurement** | Hardware or firmware measures pulse rate | Speed display, flow rate |
| **Status flags** | Overflow, underflow, compare reached, direction, error | Diagnostics and logic |

---

### Speed and Frequency Measurement

Speed is derived from counting pulses over time. Two basic methods exist, and they behave differently at low and high speeds.

| Method | Principle | Best At | Weakness |
| --- | --- | --- | --- |
| **Frequency (gated) method** | Count pulses $\Delta N$ in a fixed gate time $T_{gate}$ | High speeds | Coarse resolution at low speed (±1 count error is large relative to $\Delta N$) |
| **Period method** | Measure the time between pulses (or edges) with a fast clock | Low speeds | At high speeds, the period is short and clock quantization error grows |
| **Combined (M/T-style) method** | Count both pulses and clock ticks over a whole number of pulses | Wide speed range | More complex; availability depends on the hardware |

Speed from the frequency method:

$$n = \frac{\Delta N}{PPR \times M} \times \frac{60}{T_{gate}}$$

Quantization error of the gated method is ±1 count:

$$\varepsilon_{rel} \approx \frac{1}{\Delta N}$$

**Example**

An encoder with $PPR = 1024$, $M = 4$ (4096 counts/rev) turns at 60 RPM (1 rev/s). With $T_{gate} = 100\ \text{ms}$:

$$\Delta N = 4096 \times 1 \times 0.1 = 409.6\ \text{counts}$$

The relative error is about $\frac{1}{409.6} \approx 0.24\%$. The speed resolution per count is:

$$\frac{60}{4096 \times 0.1} \approx 0.1465\ \text{RPM}$$

**Smoothing:** A first-order low-pass filter reduces the quantization noise at the cost of response delay:

$$v_f[k] = \alpha\, v[k] + (1 - \alpha)\, v_f[k-1], \qquad 0 < \alpha \leq 1$$



---

### Configuration Workflow

1. **Define the signal.** Identify encoder PPR, output type (HTL, NPN, PNP, TTL/RS-422), maximum speed, and whether an index or reference sensor exists.
2. **Calculate frequencies.** Compute $f_{channel}$ and $f_{count}$ at maximum speed, and compare against the HSC datasheet limit (confirm whether the limit is per channel or per count).
3. **Select HSC-capable inputs.** Each HSC maps to specific physical terminals. Identify the terminals for the chosen counter.
4. **Choose the counting mode.** Select single-phase, pulse plus direction, up/down, or quadrature, with the multiplier ($\times 1$, $\times 2$, $\times 4$).
5. **Configure filters.** Set input filter times consistent with the signal frequency and noise environment.
6. **Configure reset, index, gate, and capture behavior.** Decide which external inputs are used and with which edge or level.
7. **Set compare/preset values and actions.** Define compare points, output assignments, and interrupt tasks.
8. **Map addresses.** Note where the count, status bits, and control words appear in program memory.
9. **Write the program logic.** Read the count into a local variable, apply scaling, manage compare updates, and handle rollover and faults.
10. **Commission.** Verify direction, counts per revolution (turn the shaft one revolution and check), index behavior, and compare responses at low speed first, then at maximum speed.

---

### Platform Implementations

HSC is not standardized by IEC 61131-3, so each vendor uses its own configuration tools and instructions. The table below gives representative features. Details, supported counting modes, maximum frequencies, and instruction names vary by model and firmware, so verify them in the relevant manual.

| Platform | HSC Provision | Configuration/Instruction Style | Notes |
| --- | --- | --- | --- |
| Siemens S7-1200 | Onboard HSC inputs on the CPU (plus optional signal board inputs) | Device configuration (CPU properties → High-speed counters): counting type, operating phase, input filtering, event assignment. `CTRL_HSC` instruction for runtime control | Operating phases include single phase, two phase, and A/B counter, with an optional four-times mode. Count value maps to a configurable input address |
| Siemens S7-1500 | Technology module (for example, TM Count 2x24V, TM PosInput) and onboard counting on compact CPUs | Technology object (High-Speed Counter) configured in the project; function blocks to control it | Offers features such as capture, compare, and measurement with the technology object handling the interfacing |
| Allen-Bradley MicroLogix 1100/1400 | Onboard HSC | `HSC` instruction with an HSC data structure (accumulator, preset, high and low setpoints, overflow and underflow bits, status bits); `HSL` (load) and `RAC` (reset accumulator) instructions | Multiple modes cover pulse, up/down, and quadrature counting, with and without external reset and hold |
| Allen-Bradley Micro800 (Micro820/830/850) | Embedded HSC inputs | `HSC` and `HSC_SET_STS` function blocks in Connected Components Workbench | Function-block-based interface |
| Allen-Bradley Logix5000 (ControlLogix/CompactLogix) | Dedicated counter modules (for example, 1769-HSC for the CompactLogix 1769 I/O family) | Module configuration profile; module tags (count, status, compare) read and written by the program | Count and control data appear as module tags updated on the module's RPI |
| Mitsubishi FX series | Hardware high-speed counters in the C235–C255 range | Counter assigned to specific X inputs; instructions such as `DHSCS` (set on compare), `DHSCR` (reset on compare), and `DHSZ` (zone compare) | 32-bit up/down counters. The set includes single-phase single-count, single-phase two-count, and two-phase counters. Total simultaneous count frequency is limited by the CPU |
| Omron CP/CJ series | High-speed counter inputs (built-in or on special units) | `INI` (mode control) and `PRV` (read HSC value) instructions | Features and frequencies are model-dependent |
| Schneider Modicon M241/M251 | Embedded fast counter inputs | HSC function block in Machine Expert | Configuration via the function block and controller I/O settings |
| Beckhoff TwinCAT | Incremental encoder interface terminals (for example, EL5101) | Terminal configuration in the TwinCAT System Manager; counter value appears in process data | Distributed on EtherCAT; counting is in the terminal's hardware |
| CODESYS-based controllers | Vendor-specific | Vendor library or device description | No standard HSC function block in the IEC library |

**Important:** Compare feature sets carefully when moving between platforms. Items such as the number of simultaneous HSC channels, whether frequency limits apply per channel or per count, compare points available, the capture feature, and update latency of the count in program memory differ across models.

---

### Programming Examples

The examples below show vendor-neutral patterns. Each uses a count value that the platform's HSC places in program memory (for example, an input address or module tag). Substitute the correct address and instructions for the target controller.

#### Example: Position and Speed from an HSC Count

```pascal
PROGRAM HscPositionSpeed
VAR
    diCountRaw    : DINT;     // Raw HSC count mapped from hardware
    diCountNow    : DINT;     // Local snapshot, taken once per execution
    diCountPrev   : DINT;     // Count at previous execution
    diDelta       : DINT;     // Counts since previous execution
    rMmPerCount   : REAL := 0.00125;   // Linear resolution
    rSamplePeriodS: REAL := 0.010;     // Task period in seconds (periodic task)
    rPositionMm   : REAL;
    rSpeedMmPerS  : REAL;
    rSpeedFiltered: REAL;
    rAlpha        : REAL := 0.2;       // Filter coefficient
END_VAR

// Take one snapshot so all calculations use the same value
diCountNow := diCountRaw;

// Delta using DINT subtraction (see rollover notes)
diDelta    := diCountNow - diCountPrev;
diCountPrev := diCountNow;

// Scale to engineering units
rPositionMm  := DINT_TO_REAL(diCountNow) * rMmPerCount;
rSpeedMmPerS := (DINT_TO_REAL(diDelta) * rMmPerCount) / rSamplePeriodS;

// First-order smoothing
rSpeedFiltered := rAlpha * rSpeedMmPerS + (1.0 - rAlpha) * rSpeedFiltered;
```

Run this in a **periodic task** with a fixed period. Speed computed in a variable-period scan has a variable time base and a corresponding error. [Inference] If the task jitters, use a measured elapsed time (from a system timer) instead of a constant period.

#### Example: Compare Window and Rollover-Safe Delta

```pascal
// Position window check with the local snapshot
xInCutWindow := (diCountNow >= diCutStart) AND (diCountNow <= diCutEnd);

// Delta safe across a single 32-bit wrap (two's complement arithmetic)
diDelta := diCountNow - diCountPrev;
```

[Inference] DINT subtraction produces the correct signed difference across one wrap when the platform performs two's complement wraparound arithmetic. Some controllers raise an arithmetic overflow fault or saturate instead. Test this on the actual data type and controller.

#### Example: Siemens SCL Runtime Control (S7-1200)

```pascal
"CTRL_HSC_1"(
    hsc       := "HSC_1_HwId",
    dir       := FALSE,
    cv        := FALSE,
    rv        := FALSE,
    period    := FALSE,
    newDir    := 0,
    newCv     := 0,
    newRv     := 0,
    newPeriod := 0,
    busy      => "HSC1_Busy",
    status    => "HSC1_Status"
);
```

The instruction writes new parameters (direction, current value, reference value, period) to a configured HSC when the matching enable flag is set. Parameter names and behavior can change between CPU firmware and TIA Portal versions, so confirm them in the system manual.

#### Example: Zero the Count When the Home Reference Is Found

```pascal
VAR
    fbIndexEdge : R_TRIG;
END_VAR

fbIndexEdge(CLK := xIndexPulseSeen);

IF xHomingActive AND fbIndexEdge.Q THEN
    // Command the HSC to load a defined value (vendor-specific instruction)
    // e.g., Load/Preset: HSC := 0
    xHomed := TRUE;
END_IF
```

The actual load or reset action uses the platform's HSC load or control instruction. Writing directly to the count register is not possible on all controllers.

---

### Compare Outputs and Response Latency

The principal advantage of an HSC compare function is that the output switches **in hardware** when the count equals (or crosses) a compare value, without waiting for the program scan.

Position error caused by control latency at speed $v$:

$$\varepsilon_{pos} = v \times t_{latency}$$

**Example**

A conveyor moves at $v = 2\ \text{m/s}$ and a diverter must fire at a given position:

| Method | Latency | Position Error |
| --- | --- | --- |
| Hardware compare and direct output | ≈ 1 ms or less ([Inference]: depends on the module) | $2\ \text{m/s} \times 0.001\ \text{s} = 2\ \text{mm}$ |
| Scan-based comparison, 10 ms scan | up to ≈ 10 ms plus output update | $2\ \text{m/s} \times 0.010\ \text{s} = 20\ \text{mm}$ |

In addition to latency, consider **repeatability**. A fixed hardware delay can be compensated by shifting the compare value earlier:

$$N_{compare} = N_{target} - \frac{v \times t_{delay}}{\Delta x_{count}}$$

where $t_{delay}$ is the known output and actuator delay. Because the compensation is velocity-dependent, it is accurate only at the speed for which it was computed. Some applications use velocity-scaled compensation, updating the compare value from the measured speed.

#### Typical Compare Patterns

| Pattern | Behavior |
| --- | --- |
| Set on compare | Output turns ON when $CV$ reaches the compare value |
| Reset on compare | Output turns OFF at a second compare value (window or pulse width) |
| Zone/window compare | Output is ON while $CV$ is between a lower and upper limit |
| Multi-step table | A list of compare values is stepped through, with the program (or hardware) loading the next entry when each one fires |
| Interrupt on compare | A time-critical interrupt task runs on a hit |

**Caution:** If the compare value is written while the count is already beyond it, behavior depends on the platform. The compare may fire immediately, never fire, or fire only on a later crossing. Update compare values early enough that they remain ahead of the count. [Inference] Where the hardware compares for equality only, a count that jumps past the value (for example, because of a fast count rate or a skipped edge) can miss it, so prefer crossing or window compares where the platform offers them.

---

### Homing and Index Pulse Usage

An incremental encoder reports only **relative** motion. After power-up, the PLC does not know the absolute position. Homing creates a reference:

1. Move the axis slowly toward a home sensor (limit switch or proximity sensor).
2. When the sensor activates, reverse or continue at slow speed to the next **index (Z) pulse**. The Z pulse occurs at one fixed shaft angle per revolution, so it gives a more repeatable reference than the mechanical switch alone.
3. On the Z pulse, load or reset the HSC to the defined home value (often 0 or a home offset).
4. Set a `Homed` status bit. All position-dependent logic checks this bit before operating.

**Caution:** The home sensor edge position can vary with temperature and speed. Using the index pulse after approaching from a consistent direction and speed improves repeatability. Retained counts are not trustworthy after a power loss or any motion while the controller was off, so require re-homing unless an absolute encoder is used.

---

### Rollover and Range Handling

| Situation | Risk | Mitigation |
| --- | --- | --- |
| Continuous rotation (conveyor, spindle), never reset | 32-bit count wraps within hours at high rates | Use delta arithmetic, reset at the index, or accumulate in a 64-bit software variable |
| Unidirectional counting beyond range | Count wraps to a large negative value and compare logic breaks | Compare using differences from a reference, or reset periodically |
| Bidirectional travel with a limited range | Normally no wrap | Detect negative or out-of-range values as faults |
| Cyclic axis (rotary table) | Count should be modular | Reset at the index or compute the position as a modulo of counts per revolution |

Rotary position from a continuous count:

$$\theta = \left( N \bmod (PPR \times M) \right) \times \frac{360^\circ}{PPR \times M}$$

Software accumulation of a delta-based total (guarding against wrap):

```pascal
diDelta     := diCountNow - diCountPrev;      // Wrap-safe difference
diCountPrev := diCountNow;
liTotal     := liTotal + DINT_TO_LINT(diDelta);   // 64-bit running total
```

The sample interval must be short enough that the count cannot change by more than half the register range between samples, otherwise the direction of a wrap is ambiguous:

$$T_{sample} < \frac{2^{31}}{f_{count,max}}$$



---

### Selection Criteria

| Criterion | Question |
| --- | --- |
| Frequency | Does the HSC meet $f_{channel}$ and $f_{count}$ at maximum speed with margin? Is the specification per channel or per count? |
| Signal compatibility | Does the input accept the encoder's signal type (HTL 24 V, NPN/PNP, 5 V differential)? |
| Channels | How many axes or counters are needed simultaneously? Do multiple HSCs share a total frequency budget? |
| Modes | Are quadrature, ×4, pulse plus direction, and index supported? |
| Compare and output | Are there enough compare points, and do outputs switch directly in hardware? |
| Capture | Is hardware latch available for registration applications? |
| Update rate | How fast does the count reach the program (scan, interrupt, or module RPI)? |
| Register width | Is 32-bit sufficient for the rate and travel? |
| Diagnostics | Are wire-break, invalid-transition, and overflow flags available? |
| Safety | Standard HSCs are not safety-rated. If the position or speed feeds a safety function, use safety-rated encoders and modules per the applicable standards |

**Hardware tiers:**

| Tier | Description | Typical Use |
| --- | --- | --- |
| Onboard HSC inputs | Built into the CPU | Small machines, a few counters, moderate frequencies |
| Dedicated counter/technology modules | Plug-in modules with extended features | Higher frequency, more compare points, line-driver inputs |
| Motion controllers/servo drives | Integrated encoder feedback and position loops | Closed-loop motion control |

---

### Applications

| Application | HSC Features Used | Notes |
| --- | --- | --- |
| Cut-to-length | Quadrature count, compare output | Compare fires the cutter at the length setpoint, with latency compensation |
| Labeling/registration | Capture on mark sensor, compare | Captured position corrects the label placement |
| Filling and dosing by flow | Single-phase count from a flow meter, compare | Compare at the target pulse count closes the valve |
| Motor speed monitoring | Frequency or period measurement | Over- and under-speed alarms |
| Conveyor tracking | Quadrature count, capture | Track product positions between a sensor and a rejector |
| Indexing and rotary tables | Quadrature count, index reset | Modular position |
| Winding and spooling | Count of turns, length computation | Count with the diameter-corrected length |
| Machine-tool/axis positioning (open-loop reporting) | Quadrature ×4, index homing | High-resolution position feedback |
| Flow totalization | Single-phase count | Combined with scaling per pulse |

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No counts at all | HSC not enabled; wrong terminals; wrong mode; no encoder power; signal level mismatch | Verify configuration, wiring to the HSC terminals, encoder supply, and input LEDs (if provided) |
| Counts in the wrong direction | A/B swapped; direction convention inverted | Swap A and B, or use the invert/direction setting |
| Counts per revolution too low or too high by a factor of 2 or 4 | Wrong multiplier ($\times 1$, $\times 2$, $\times 4$) | Compare counts per revolution to $PPR \times M$ |
| Count drifts with no mechanical motion | Noise on the signal; poor shielding or grounding; chatter on an edge in single-phase mode | Inspect cable routing and shielding; use differential signals; use quadrature mode |
| Counts lost at high speed | Frequency above the hardware limit; filter time too long; cable capacitance rounding edges; supply dip | Recalculate $f_{channel}$ and $f_{count}$, shorten the filter, and review cable length |
| Count loses accuracy after some runtime | Missed pulses accumulating; coupling or encoder slip | Test with a long run and a return to a known mechanical reference; check mounting and coupling |
| Index reset occurs at inconsistent counts | Index not used consistently; mechanical backlash; wrong edge/level setting | Approach home from one direction at constant slow speed |
| Compare output fires late or not at all | Compare value written after the count passed it; wrong direction or mode; output not mapped to the HSC | Update compare values earlier; verify compare conditions and output assignments |
| Position value inconsistent within one scan | Program reads the live register at multiple points | Copy to a local snapshot once per cycle |
| Speed reading noisy at low speed | Gate time too short (large ±1 count error) | Lengthen the gate, use the period method, or filter the result |
| Value jumps or goes negative | 32-bit wrap | Use delta logic, reset at the index, or accumulate to 64-bit |
| Count differs between controllers after porting | Differences in modes, update timing, compare semantics, or overflow behavior | Re-verify against each vendor's documentation |
| Count changes during power-off movement | Encoder only reports motion while powered | Re-home after power-up |

---

### Best Practices

**Key Points**

- Calculate $f_{channel}$ and $f_{count}$ at maximum speed and confirm margin against the HSC datasheet, including whether the limit is per channel or per count.
- Match the encoder output type and voltage level to the HSC input. Use differential line drivers for long cables and noisy environments.
- Prefer quadrature decoding over single-phase counting where direction or standstill jitter matters.
- Set input filter times deliberately: short enough for the signal frequency, long enough to reject noise.
- Take one snapshot of the HSC count per task execution and use that snapshot for all calculations.
- Compute speed in a periodic task with a known time base, and filter the result.
- Use hardware compare and direct outputs for time-critical actions, and load the next compare value early.
- Define a homing procedure with an index pulse, and require re-homing after power loss when using incremental encoders.
- Plan for rollover with delta arithmetic, index reset, or wider accumulation. Calculate $T_{overflow}$ at worst-case rate.
- Monitor diagnostics: invalid transitions, overflow flags, wire-break indications, and count plausibility checks (such as an unexpected count change while an axis is stopped).
- Validate counts per revolution and direction at commissioning, first at low speed and then at full speed.
- Do not assume safety rating: use safety-rated encoders and modules for safety functions.
- Treat vendor-specific behavior (modes, compare semantics, update latency, instruction names) as documented platform behavior, and re-verify it when porting between controllers.

---

### Practice Exercises

1. **Frequency check.** An encoder has $PPR = 2500$ and runs at 1800 RPM. Calculate $f_{channel}$ and the $\times 4$ count rate. Does a controller with a 200 kHz per-channel HSC limit have sufficient margin?
2. **Resolution.** A belt-driven axis moves 120 mm per encoder revolution with $PPR = 500$ and $\times 4$ decoding. Find the linear resolution per count.
3. **Overflow time.** Compute $T_{overflow}$ for a 32-bit signed counter at $f_{count} = 150{,}000\ \text{counts/s}$ (counting one direction from zero). Propose a strategy to keep the position valid in continuous service.
4. **Speed measurement.** With $PPR = 1024$, $M = 4$, and $T_{gate} = 50\ \text{ms}$, compute the speed resolution (RPM per count) and the ±1 count relative error at 120 RPM.
5. **Latency compensation.** A reject pusher has a 15 ms actuation delay and the product moves at 0.8 m/s. With a resolution of 0.05 mm per count, by how many counts must the compare value be advanced?
6. **Quadrature decode.** Starting from state $(A,B) = (1,1)$, the sequence $(0,1) \rightarrow (0,0) \rightarrow (1,0)$ occurs. Using the standard convention, state the net count change and the direction of rotation.
7. **Fault diagnosis.** An axis returns to the same mechanical point but the count differs by about 40 counts after each run. List four possible causes and a test for each.
8. **Compare design.** Describe a procedure that updates the next compare value from a table when each compare fires, including how to avoid writing a value that the count has already passed.

**Example (Exercise 1 Solution)**

$$f_{channel} = \frac{1800}{60} \times 2500 = 75{,}000\ \text{Hz}$$



$$f_{count} = 75{,}000 \times 4 = 300{,}000\ \text{counts/s}$$

A 200 kHz per-channel limit is exceeded by neither figure for the channel frequency (75 kHz is well within 200 kHz), giving a margin factor of about 2.7. If the limit applies to the **count** rate instead, 300 kHz exceeds 200 kHz, so the specification must be read carefully.

**Example (Exercise 6 Solution)**

The sequence $11 \rightarrow 01 \rightarrow 00 \rightarrow 10$ follows the table entries $11 \rightarrow 01$ (+1), $01 \rightarrow 00$ (+1), and $00 \rightarrow 10$ (+1), for a net change of $+3$ counts, which is forward rotation under the convention that A leads B.

---

**Conclusion**

High-speed counters extend PLC counting beyond the limits of scan-based logic by decoding and counting pulses in dedicated hardware, with comparators, capture, index handling, and direct outputs that act independently of the program cycle. Dependable use depends on matching signal type and voltage to the input, verifying that frequencies stay within hardware limits, choosing the right counting mode and multiplier, and planning for homing, rollover, and speed-measurement trade-offs. Platform differences in configuration, instruction sets, compare semantics, and update latency must be verified against vendor documentation, and counts per revolution, direction, and compare behavior should be validated during commissioning at both low and maximum speed.

---

**Related Topics**

- Up Counters (CTU)
- Down Counters (CTD)
- Up/Down Counters (CTUD)
- Counter Reset and Rollover Strategies
- Incremental and Absolute Encoders
- Quadrature Decoding and Index Pulses
- Interrupt and Event-Driven Tasks in PLCs
- Input Filtering and Debounce Techniques
- Motion Control Basics (Pulse-Train Outputs and Positioning)
- Frequency and Speed Measurement Techniques
- Technology Modules and Specialty I/O