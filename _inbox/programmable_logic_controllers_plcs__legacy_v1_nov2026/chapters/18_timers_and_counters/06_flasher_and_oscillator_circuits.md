## Flasher and Oscillator Circuits

### Overview

A **flasher circuit** (also called a **blinker**, **flip-flop timer**, or **blink circuit**) is a PLC program construct that toggles a Boolean output between TRUE and FALSE at a regular interval, typically to drive an indicator lamp, beacon, or horn. An **oscillator circuit** is the more general term for any logic that produces a periodic Boolean signal, with a defined **period**, **frequency**, and **duty cycle**. Flashers and oscillators are built from timers, counters, scan-based toggling, or built-in system clock bits.

Five related terms are used throughout this reference:

- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs.
- **On Delay Timer (TON)**: a timer whose output turns TRUE after its input has stayed TRUE continuously for the preset time, and which resets when the input goes FALSE.
- **Off Delay Timer (TOF)**: a timer whose output turns TRUE immediately with its input and stays TRUE for the preset time after the input goes FALSE.
- **Pulse Timer (TP)**: a timer that produces a fixed-width output pulse on the rising edge of its input.
- **Rising Edge (R_TRIG)**: a transition of a Boolean signal from FALSE to TRUE, detected by comparing the current value to the value from the previous scan.

**Key Points**

- The **period** is the time for one complete on-off cycle: $T = T_{on} + T_{off}$.
- The **frequency** is the number of cycles per second: $f = 1 / T$, measured in hertz (Hz).
- The **duty cycle** is the fraction of each period the output is TRUE.
- Software oscillators are limited by the scan time, so they are suitable for indicators and slow process timing, but not for high-frequency signals.
- Most PLC platforms provide **built-in clock bits** (system clock memory) that generate fixed-frequency square waves with no program logic.
- Two-timer oscillators are the most portable design and work on almost every platform.

### Fundamental Parameters

**Period, Frequency, and Duty Cycle**

$$T = T_{on} + T_{off}$$



$$f = \frac{1}{T}$$



$$D = \frac{T_{on}}{T} \times 100\%$$

where $D$ is the duty cycle in percent. A **symmetric** (square-wave) oscillator has $D = 50\%$, meaning $T_{on} = T_{off}$.

**Worked Example**

A beacon must flash at 2 Hz with a 50 percent duty cycle.

$$T = \frac{1}{2\ \text{Hz}} = 0.5\ \text{s}$$



$$T_{on} = T_{off} = \frac{0.5\ \text{s}}{2} = 0.25\ \text{s} = 250\ \text{ms}$$

**Typical Flash Rates**

| Purpose | Typical Frequency | Typical Period | Notes |
| --- | --- | --- | --- |
| Slow attention indicator | 0.5 Hz | 2 s | Standby or idle status |
| Normal warning | 1 Hz | 1 s | Common default blink rate |
| Fast warning | 2 Hz | 0.5 s | Elevated urgency |
| Urgent alarm | 4 Hz | 0.25 s | Critical condition |

[Inference] Flash-rate conventions vary by industry, site standard, and applicable regulations (for example, alarm management standards and machine-safety standards), so confirm the required rates for the specific application.

### Timing Diagram

The following diagram shows a symmetric oscillator output and an asymmetric one, with the same period.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" font-family="monospace" font-size="12">
<text x="430" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Oscillator Waveforms: 50% and 25% Duty Cycle (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35">
<line x1="100" y1="50" x2="100" y2="290" />
<line x1="260" y1="50" x2="260" y2="290" />
<line x1="420" y1="50" x2="420" y2="290" />
<line x1="580" y1="50" x2="580" y2="290" />
<line x1="740" y1="50" x2="740" y2="290" />
<line x1="180" y1="50" x2="180" y2="290" />
<line x1="340" y1="50" x2="340" y2="290" />
<line x1="500" y1="50" x2="500" y2="290" />
<line x1="660" y1="50" x2="660" y2="290" />
</g>
<g fill="currentColor" font-weight="bold">
<text x="20" y="100">Q1 50%</text>
<text x="20" y="220">Q2 25%</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M100,120 L100,80 L180,80 L180,120 L260,120 L260,80 L340,80 L340,120 L420,120 L420,80 L500,80 L500,120 L580,120 L580,80 L660,80 L660,120 L740,120 L740,80 L780,80" />
<path d="M100,240 L100,200 L140,200 L140,240 L260,240 L260,200 L300,200 L300,240 L420,240 L420,200 L460,200 L460,240 L580,240 L580,200 L620,200 L620,240 L740,240 L740,200 L780,200" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="100" y1="300" x2="260" y2="300" />
<line x1="100" y1="294" x2="100" y2="306" />
<line x1="260" y1="294" x2="260" y2="306" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="180" y="322">T (period)</text>
<text x="140" y="68">T_on</text>
<text x="220" y="140">T_off</text>
</g>
</svg>

### Method 1: Built-In System Clock Bits

Most PLC platforms provide **clock memory bits** that toggle at fixed frequencies without any program logic. The bits are enabled in the CPU or controller configuration.

| Platform | Mechanism | Typical Frequencies |
| --- | --- | --- |
| Siemens S7-1200/1500 | **Clock memory byte** (enabled in CPU properties, assigned to a memory byte) | 10, 5, 2.5, 2, 1.25, 1, 0.625, 0.5 Hz |
| Siemens S7-300/400 | Clock memory byte in CPU parameters | Same set of frequencies |
| Allen-Bradley SLC 500 / MicroLogix | Free-running clock status bits in the status file (for example, `S:4` clock bits) | [Unverified] Typically 1 s and 0.5 s; verify per model |
| Mitsubishi | Special relays such as `SM412` (1 s clock), `SM411` (0.2 s clock), `SM410` (0.1 s clock) | 0.1 s, 0.2 s, 1 s, 2 s, and others |
| Omron | Condition flags such as the 1 s, 0.1 s, and 0.02 s clock pulse bits | 0.02 s, 0.1 s, 0.2 s, 1.0 s, 60 s |
| Allen-Bradley Logix | No standard clock bits; oscillators are built from timers or from the controller's wall-clock time | Not applicable |

**Example: Siemens Clock Memory Byte**

When the clock memory byte is configured as `MB100`, the individual bits correspond to these frequencies:

| Bit | Frequency (Hz) | Period (s) |
| --- | --- | --- |
| `M100.0` | 10 | 0.1 |
| `M100.1` | 5 | 0.2 |
| `M100.2` | 2.5 | 0.4 |
| `M100.3` | 2 | 0.5 |
| `M100.4` | 1.25 | 0.8 |
| `M100.5` | 1 | 1 |
| `M100.6` | 0.625 | 1.6 |
| `M100.7` | 0.5 | 2 |

```plaintext
Rung 1: Flash the alarm lamp at 1 Hz while the alarm is active

        Alarm_Active        M100.5              Alarm_Lamp
 -------] [-----------------] [---------------------( )-----
```

**Advantages and Limits**

- No logic is required, and there is no per-scan maintenance.
- Clock bits are free-running, so the **phase at which a flash starts is arbitrary**. A flash may begin with a partial on or off interval when the alarm starts.
- Frequencies are fixed to the vendor's set.
- [Unverified] Clock bits are typically updated by the system rather than the program, and the exact update behavior (cyclic, per-scan) varies by platform.

### Method 2: Two-Timer Oscillator

The **two-timer oscillator** is the most portable design. One timer sets the off time, a second sets the on time, and each timer's done bit enables the other.

**Circuit Operation**

```mermaid
flowchart LR
    A[Enable] --> B[TON_Off: delays turn-on by T_off]
    B -->|DN| C[Output on]
    C --> D[TON_On: times T_on]
    D -->|DN| E[Resets TON_Off]
    E --> B
```

**Example: Two-Timer Oscillator (IEC 61131-3 Structured Text)**



```
VAR
    tonOff      : TON;
    tonOn       : TON;
    bEnable     : BOOL;
    bFlash      : BOOL;
END_VAR

// Off-time timer runs while enabled and while the on-timer has not finished
tonOff(IN := bEnable AND NOT tonOn.Q, PT := T#500MS);

// On-time timer runs while the off-timer is done
tonOn(IN := tonOff.Q, PT := T#500MS);

// Output is TRUE during the on interval
bFlash := tonOff.Q;
```

**How it works:**

1. When `bEnable` goes TRUE, `tonOff` starts timing the off interval, and `bFlash` is FALSE.
2. When `tonOff` reaches its preset, `tonOff.Q` goes TRUE. `bFlash` turns on, and `tonOn` starts timing.
3. When `tonOn` reaches its preset, `tonOn.Q` goes TRUE, which sets the `IN` of `tonOff` to FALSE.
4. `tonOff` resets, `tonOff.Q` drops, and `bFlash` turns off. `tonOn.IN` becomes FALSE, so `tonOn` resets and its `Q` drops.
5. On the next evaluation, `tonOff.IN` becomes TRUE again and the cycle repeats.

The period is $T = PT_{off} + PT_{on} + $ up to a couple of scan times of overhead (see accuracy section).

**Example: Ladder Logic (Allen-Bradley Logix)**

```plaintext
Rung 0: Off-time timer

        Flash_Enable       Flash_On_Tmr.DN      +------------------------+
 -------] [-----------------]/[-----------------| TON                    |
        XIC                  XIO                | Timer    Flash_Off_Tmr |
| Preset   500           |
| Accum    0             |
                                                +------------------------+

Rung 1: On-time timer

        Flash_Off_Tmr.DN                        +------------------------+
 -------] [-------------------------------------| TON                    |
        XIC                                     | Timer    Flash_On_Tmr  |
| Preset   500           |
| Accum    0             |
                                                +------------------------+

Rung 2: Drive the flasher output

        Flash_Off_Tmr.DN                             Flash_Out
 -------] [--------------------------------------------( )-----
        XIC                                           OTE
```

**Output** (behavior trace, 500 ms on and 500 ms off):

| Time (ms) | Flash_Enable | Flash_Off_Tmr.DN | Flash_On_Tmr.DN | Flash_Out |
| --- | --- | --- | --- | --- |
| 0 | TRUE | FALSE | FALSE | OFF |
| 500 | TRUE | TRUE | FALSE | ON |
| 1000 | TRUE | TRUE (one scan) then FALSE | TRUE (one scan) then FALSE | OFF |
| 1500 | TRUE | TRUE | FALSE | ON |

**Design Notes**

- The **ordering of rungs** affects whether the on-timer's done bit is visible in the same scan. [Inference] In most scan-based implementations, the on-timer's done bit rises for exactly one scan, which resets the off-timer and ends the on interval.
- The on-time and off-time are set independently, so **any duty cycle** is possible.
- The oscillator runs only while `bEnable` is TRUE. When the enable drops, both timers reset and the output stops.

### Method 3: Self-Resetting Single Timer with a Toggle Bit

A single timer that resets itself generates a periodic tick, and a toggle bit flips on each tick. This produces a symmetric (50 percent) waveform, with the output toggling every $PT$, so the full period is $2 \times PT$.

**Example: Self-Resetting Timer and Toggle (IEC 61131-3 Structured Text)**



```
VAR
    tonTick     : TON;
    rtTick      : R_TRIG;
    bEnable     : BOOL;
    bToggle     : BOOL;
END_VAR

tonTick(IN := bEnable AND NOT tonTick.Q, PT := T#500MS);
rtTick(CLK := tonTick.Q);

IF rtTick.Q THEN
    bToggle := NOT bToggle;
END_IF;

IF NOT bEnable THEN
    bToggle := FALSE;
END_IF;
```

**Frequency Relationship**

$$T = 2 \times PT, \qquad f = \frac{1}{2 \times PT}$$

With $PT = 500\ \text{ms}$, $T = 1\ \text{s}$ and $f = 1\ \text{Hz}$.

**Advantages and Limits**

- Uses one timer and one toggle bit.
- Gives only 50 percent duty cycle.
- Each tick is delayed by up to one scan, and the self-reset adds a small error to the period (see the accuracy section).

### Method 4: Scan-Based Toggle and Counter Oscillator

A **scan-based oscillator** toggles a bit every scan or every $N$ scans. The period depends on the scan time, so it is not stable if the scan time varies.

**Example: Scan-Based Toggle (IEC 61131-3 Structured Text)**



```
VAR
    bToggle     : BOOL;
END_VAR

bToggle := NOT bToggle;
```

The output toggles every scan, so $T = 2 \times T_{scan}$.

**Warning:** This approach is generally unsuitable for lamps and process timing because the frequency changes with program size, communication load, and other tasks. It can produce a waveform too fast to see or too fast for an output module (a relay output can be damaged by switching every scan). [Inference] It is rarely used outside diagnostics and test routines.

**Example: Scan Counter Divider**



```
VAR
    iScanCount  : INT;
    bToggle     : BOOL;
END_VAR

iScanCount := iScanCount + 1;
IF iScanCount >= 50 THEN
    iScanCount := 0;
    bToggle    := NOT bToggle;
END_IF;
```

The period is $T = 2 \times 50 \times T_{scan}$. With $T_{scan} = 10\ \text{ms}$, $T = 1\ \text{s}$. If the scan time changes, the frequency changes proportionally.

### Method 5: Cyclic Interrupt Task Oscillator

A **cyclic (periodic) task** runs at a fixed time interval, independent of the main scan. Toggling a bit inside a periodic task gives a stable, scan-independent time base.

**Example: Toggle in a 250 ms Periodic Task (Structured Text)**



```
// Task configuration: periodic task, interval 250 ms
VAR_GLOBAL
    bToggle250  : BOOL;
END_VAR

bToggle250 := NOT bToggle250;
```

The period is $2 \times 250\ \text{ms} = 500\ \text{ms}$, which gives a frequency of 2 Hz.

**Advantages and Limits**

- The period is determined by the task interval, not by the main scan time.
- A periodic task that overruns its interval can skip or delay executions. [Unverified] Behavior on overrun is platform-specific, so confirm it in the task configuration documentation.
- Periodic tasks consume CPU time, so use a short interval only where required.

### Method 6: Flip-Flop Based Oscillator

A **flip-flop oscillator** uses a set-reset latch and two timers: one timer sets the latch, and the other resets it.

**Example: Set-Reset Latch with Two Timers (IEC 61131-3 Structured Text)**



```
VAR
    tonOnTime   : TON;
    tonOffTime  : TON;
    bState      : BOOL;
    bEnable     : BOOL;
END_VAR

// Timer measures the on interval while the state is TRUE
tonOnTime(IN := bEnable AND bState, PT := T#300MS);

// Timer measures the off interval while the state is FALSE
tonOffTime(IN := bEnable AND NOT bState, PT := T#700MS);

IF tonOffTime.Q THEN
    bState := TRUE;
END_IF;

IF tonOnTime.Q THEN
    bState := FALSE;
END_IF;

IF NOT bEnable THEN
    bState := FALSE;
END_IF;
```

This yields a period of 1 s with a 30 percent duty cycle. The flip-flop approach holds the state explicitly in `bState`, so the transitions are easy to trace, and it is a clear way to document the on and off timing separately.

### Method 7: Pulse Timer Based Oscillator

A **pulse timer (TP)** can generate a fixed-width flash, and a periodic trigger starts each pulse.

**Example: Periodic Trigger Driving a TP (Structured Text)**



```
VAR
    tonPeriod   : TON;
    tpFlash     : TP;
    bEnable     : BOOL;
    bLamp       : BOOL;
END_VAR

// 1 s periodic trigger
tonPeriod(IN := bEnable AND NOT tonPeriod.Q, PT := T#1S);

// Each trigger produces a 200 ms flash
tpFlash(IN := tonPeriod.Q, PT := T#200MS);
bLamp := tpFlash.Q;
```

The result is a 1 Hz flash with a 20 percent duty cycle. This is useful for strobe-like indicators where only a brief flash is wanted.

### Comparison of Oscillator Methods

| Property | System Clock Bits | Two-Timer | Self-Reset + Toggle | Scan-Based | Cyclic Task | Flip-Flop | TON + TP |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Program logic needed** | None | Low | Low | Very low | Low | Moderate | Low |
| **Adjustable duty cycle** | No (fixed 50%) | Yes | No (50%) | No | No (50%) | Yes | Yes |
| **Adjustable frequency** | Fixed set | Any | Any | Depends on scan | Any (task interval) | Any | Any |
| **Stable if scan time varies** | Yes | Yes | Yes (mostly) | **No** | Yes | Yes | Yes |
| **Portable across vendors** | No | **Yes** | Yes | Yes | Task setup differs | Yes | Needs a TP |
| **Phase aligned to enable** | No (free-running) | Yes | Yes | No | No | Yes | Yes |
| **Timers consumed** | 0 | 2 | 1 | 0 | 0 | 2 | 2 |
| **Typical use** | Standard lamp flash | General purpose | Simple 50% blinker | Diagnostics | Precise time base | Documented logic | Strobe-like flash |

### Accuracy and Scan Effects

**Period Error in Timer-Based Oscillators**

A timer-based oscillator evaluates the timer once per scan. Each timer completion is detected on the first scan after the accumulator reaches the preset, so each half-cycle can be late by up to one scan time. For a two-timer oscillator:

$$T_{actual} \ \le\ PT_{on} + PT_{off} + 2 \cdot T_{scan}$$

[Inference] This bound is typical when timers compare a system clock against a stored start time and each completion adds up to one scan of detection delay. The exact value varies with the platform's timer implementation.

**Worked Example**

- $PT_{on} = PT_{off} = 500\ \text{ms}$
- $T_{scan} = 20\ \text{ms}$

The ideal period is 1000 ms, and the worst-case period is 1040 ms, or a frequency error of about 4 percent. For a visual indicator this is not noticeable. For timing signals that other equipment synchronizes to, use a hardware timer, a cyclic task, or a built-in clock bit.

**Frequency Error Accumulates**

Because a self-resetting timer restarts from zero after each cycle, the lost fractions of a scan do not carry over. The oscillator therefore runs slightly slow, and the error over $N$ cycles is up to $N \cdot 2 \cdot T_{scan}$ in the two-timer design. [Inference] Some platforms carry over the overshoot when a timer restarts, which reduces the drift. Verify the behavior on the specific controller.

**Minimum Practical Period**

The half-period should be at least a few scan times to give a stable waveform:

$$PT \ \ge\ 5 \times T_{scan} \quad \text{(rule of thumb)}$$

[Inference] This is a conservative engineering guideline, not a vendor rule. A shorter half-period gives more jitter, and it can fall below the output module's response time.

**Output Hardware Limits**

| Output Type | Typical Limitation |
| --- | --- |
| Relay | Mechanical life, usually rated in operations; avoid fast flashing |
| Transistor (sourcing or sinking) | Suitable for fast switching; check the module's maximum frequency |
| Triac | Suitable for AC lamps; limited minimum load and switching rate |

[Unverified] Rated switching frequency and life vary by module, so check the output module datasheet. A 2 Hz flash on a relay output performs 172,800 operations per day.

### Synchronized and Phase-Shifted Flashers

**Synchronized Flashers**

When several lamps must flash together, drive all of them from **one oscillator bit**. Separate oscillators started at different times flash out of step.

```plaintext
Rung 1: One oscillator output drives several lamps in unison

        Alarm_A            Flash_Out             Lamp_A
 -------] [-----------------] [------------------------( )-----

        Alarm_B            Flash_Out             Lamp_B
 -------] [-----------------] [------------------------( )-----
```

**Alternating (Wig-Wag) Flashers**

Two lamps that alternate (for example, a railway-crossing style signal) use the oscillator output and its inverse.



```
VAR
    bFlash      : BOOL;     // From any 50% oscillator
    bLampLeft   : BOOL;
    bLampRight  : BOOL;
END_VAR

bLampLeft  := bFlash;
bLampRight := NOT bFlash;
```

**Phase-Shifted Multi-Output Chaser**

A chaser sequence (running lights) can be built from a counter that steps on each oscillator tick.



```
VAR
    rtTick      : R_TRIG;
    iStep       : INT;
    bFlash      : BOOL;
    abLamp      : ARRAY[0..3] OF BOOL;
    i           : INT;
END_VAR

rtTick(CLK := bFlash);

IF rtTick.Q THEN
    iStep := iStep + 1;
    IF iStep > 3 THEN
        iStep := 0;
    END_IF;
END_IF;

FOR i := 0 TO 3 DO
    abLamp[i] := (iStep = i);
END_FOR;
```

Each lamp turns on for one tick in turn, and the pattern repeats every four ticks.

### Common Flasher Applications

| Application | How the Oscillator Is Used | Typical Rate |
| --- | --- | --- |
| **Alarm lamp (unacknowledged)** | Flashes until acknowledged, then turns steady | 1 to 2 Hz |
| **Machine status beacon** | Flash patterns indicate states (idle, running, fault) | 0.5 to 2 Hz |
| **Pre-start warning** | Flashes a beacon and horn before a machine starts | 1 to 2 Hz |
| **Pilot light for ready or standby** | Slow flash indicates readiness | 0.5 Hz |
| **Traffic or crossing simulation** | Alternating outputs | 1 Hz |
| **HMI blinking indicator** | Blink attribute driven by an oscillator tag | 1 Hz |
| **Duty-cycle control (slow PWM)** | On and off intervals set heating or dosing average | Seconds to minutes |
| **Periodic sampling trigger** | Oscillator edge triggers a measurement or log | Seconds to minutes |
| **Lubrication or purge cycling** | Repeats an on-off valve pattern | Seconds to minutes |

### Flasher with Acknowledge (Alarm Sequence)

A typical alarm lamp flashes while an alarm is active and unacknowledged, turns steady when acknowledged, and turns off when the alarm clears.



```
VAR
    bAlarm      : BOOL;     // Alarm condition
    bAckPB      : BOOL;     // Acknowledge pushbutton
    bAcked      : BOOL;     // Latched acknowledge
    bFlash      : BOOL;     // From an oscillator
    bLamp       : BOOL;
    rtAlarm     : R_TRIG;
END_VAR

rtAlarm(CLK := bAlarm);

// Clear the acknowledge when a new alarm begins
IF rtAlarm.Q THEN
    bAcked := FALSE;
END_IF;

// Latch the acknowledge while the alarm is present
IF bAckPB AND bAlarm THEN
    bAcked := TRUE;
END_IF;

IF NOT bAlarm THEN
    bAcked := FALSE;
END_IF;

// Flash when unacknowledged, steady when acknowledged
bLamp := bAlarm AND ((NOT bAcked AND bFlash) OR bAcked);
```

**Output** (behavior):

| Alarm State | Acknowledged | Lamp |
| --- | --- | --- |
| No alarm | n/a | OFF |
| Alarm active | No | Flashing |
| Alarm active | Yes | Steady ON |
| Alarm cleared | n/a | OFF |

### Slow PWM and Duty-Cycle Oscillators

A **variable duty-cycle oscillator** adjusts $T_{on}$ while keeping the period fixed, giving a software **pulse-width modulation** (PWM) output for slow processes such as electric heater control.

$$T_{on} = D \times T, \qquad T_{off} = T - T_{on}$$

**Example: Slow PWM for a Heater (Structured Text)**



```
VAR
    tonOn       : TON;
    tonOff      : TON;
    rPower      : REAL;      // Demand 0.0 to 100.0 percent
    tPeriod     : TIME := T#10S;
    tOnTime     : TIME;
    tOffTime    : TIME;
    bHeater     : BOOL;
    bState      : BOOL;
    bEnable     : BOOL;
END_VAR

// Clamp the demand and compute the intervals
IF rPower < 0.0 THEN rPower := 0.0; END_IF;
IF rPower > 100.0 THEN rPower := 100.0; END_IF;

tOnTime  := REAL_TO_TIME(rPower / 100.0 * TIME_TO_REAL(tPeriod));
tOffTime := tPeriod - tOnTime;
```

**Note:** The `TIME_TO_REAL` and `REAL_TO_TIME` conversion functions differ between platforms, and some return values in milliseconds, whereas others differ in scaling. [Unverified] Confirm the conversion functions and units in the platform documentation before using them.

For a demand of 30 percent and a period of 10 s:

$$T_{on} = 0.30 \times 10\ \text{s} = 3\ \text{s}, \qquad T_{off} = 7\ \text{s}$$

**Design Considerations for Slow PWM**

- Choose the period short enough for the process to average the power but long enough to avoid excessive switching of the output device.
- Use a **solid-state relay** (SSR) for periods of a few seconds or shorter.
- Preserve the duty cycle when demand changes, by recalculating the intervals only at the start of each period to avoid glitches.
- For very high switching rates or precise PWM, use the controller's hardware PWM or high-speed output function.

### Design Considerations

**Start Phase**

Two-timer and self-resetting designs start with a known phase when enabled. Free-running clock bits start at an arbitrary phase. Choose according to whether the first flash should begin with a full on interval.

**Single Shared Oscillator**

Generate one oscillator per rate and distribute its output bit. This guarantees synchronization and reduces the timer count.

**Unique Timer Instances**

Each timer must be a unique instance with a single call site. Reusing a timer in multiple rungs causes unpredictable behavior.

**Timer Execution Every Scan**

Oscillator timers must execute every scan. If they are in code that is skipped (a jumped routine or a conditionally called function block), the oscillator stalls, and the lamp may remain stuck ON or OFF.

**Stuck-Output Hazard**

If the oscillator stops while a lamp is ON, the lamp stays ON. For alarm indications, supervise the oscillator, for example by flashing both a lamp and a diagnostic bit, or by using a watchdog.

**Behavior on Power-Up and Mode Change**

Standard timers are non-retentive, so oscillators restart at power-up or at a STOP-to-RUN transition. [Unverified] Initial state and phase at startup vary by platform, so test them.

**Output Wear**

Limit relay flash rates, and use transistor or solid-state outputs where frequent switching is needed.

**Visual Perception**

Flash rates above about 4 Hz appear to blur for many observers, and rates in the range of roughly 3 to 30 Hz can be uncomfortable or hazardous for people prone to photosensitive responses. [Unverified] Consult the applicable standards and the site safety guidelines for signal rates on human-facing indicators.

**Warning:** A software flasher is not a safety function. Safety-related warning signals (for example, machine start-up warnings required by safety regulations) must follow the applicable standard and may require certified safety devices.

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output never flashes | Enable is FALSE, or timers are not scanned | Check the enable logic and confirm the timers execute each scan |
| Output stays ON | Oscillator stopped while the output was TRUE | Move timers into always-executing code, and supervise the oscillator |
| Flash rate is half or double the expected rate | Confusion between the half-period and full period | Remember $T = 2 \times PT$ for toggle designs and $T = PT_{on} + PT_{off}$ for two-timer designs |
| Flash rate changes during operation | Scan-based oscillator and variable scan time | Use timers, a clock bit, or a cyclic task |
| Lamps flash out of step | Multiple independent oscillators | Drive all lamps from one oscillator bit |
| Output flickers rapidly | A one-scan pulse feeds the output directly | Stretch the pulse with a timer, or use the oscillator output instead |
| First flash is short or irregular | Free-running clock bit started mid-cycle | Use a timer-based oscillator that starts on enable |
| Relay burns out early | Flash rate is too high for a mechanical relay | Use a transistor or solid-state output |
| Period is longer than programmed | Cumulative scan-time error in a self-resetting timer | Reduce the scan time, use a clock bit, or use a cyclic task |
| Clock bit has no effect | The clock memory byte is not enabled in the configuration | Enable it in the controller properties and download the configuration |
| Duty cycle differs from the setting | Timers have different presets, or on/off timing is swapped | Check which timer controls the on interval and which controls the off interval |
| Alarm lamp never turns steady after acknowledge | Acknowledge logic is overwritten by the oscillator term | Check the priority between flashing and steady states |

### Practice Exercises

**Exercise 1:** Design a 2 Hz symmetric flasher using two timers. Give the preset values.

**Solution:** The period is $T = 1 / 2 = 0.5\ \text{s}$, so each half is 250 ms.



```
tonOff(IN := bEnable AND NOT tonOn.Q, PT := T#250MS);
tonOn(IN := tonOff.Q,                  PT := T#250MS);
bFlash := tonOff.Q;
```

**Exercise 2:** A beacon must be ON for 200 ms and OFF for 800 ms. Determine the frequency and duty cycle, and give the presets.

**Solution:** The period is $T = 200 + 800 = 1000\ \text{ms}$, so $f = 1\ \text{Hz}$. The duty cycle is $D = 200 / 1000 = 20\%$. Set the off-timer to `T#800MS` and the on-timer to `T#200MS`.

**Exercise 3:** A self-resetting timer with a toggle bit produces a 0.5 Hz output. What is the timer preset?

**Solution:** The period is $T = 1 / 0.5 = 2\ \text{s}$. Because $T = 2 \times PT$, $PT = 1\ \text{s}$.

**Exercise 4:** A scan counter divider toggles a bit after 40 scans. The scan time is 25 ms. What is the output frequency?

**Solution:** The period is $T = 2 \times 40 \times 25\ \text{ms} = 2000\ \text{ms} = 2\ \text{s}$, so $f = 0.5\ \text{Hz}$.

**Exercise 5:** Explain why two independent flasher timers started by different alarms can appear out of step, and give a design that avoids it.

**Solution:** Each timer starts counting when its own alarm begins, so the phases differ by the time between the alarm starts. To synchronize them, generate one free-running oscillator bit and gate each lamp with its alarm and the shared bit.

**Exercise 6:** Compute $T_{on}$ and $T_{off}$ for a slow PWM heater output with a 20 s period and a 65 percent demand.

**Solution:**

$$T_{on} = 0.65 \times 20\ \text{s} = 13\ \text{s}, \qquad T_{off} = 20 - 13 = 7\ \text{s}$$

**Exercise 7:** A relay output is flashed at 2 Hz for 8 hours per day. How many switching cycles occur per day, and why does this matter?

**Solution:** There are 2 cycles per second, so $2 \times 3600 \times 8 = 57{,}600$ cycles per day. Each cycle is one closing and one opening of the contact. Mechanical relay life is rated in a finite number of operations, so this rate can wear the contact out within months. Use a transistor or solid-state output.

### Best Practices

- Use built-in clock bits for simple lamp flashing when the platform provides them.
- Use a two-timer oscillator when the duty cycle, the start phase, or portability matters.
- Generate one oscillator per flash rate and share its output among all lamps that must be synchronized.
- Define standard flash rates (for example, slow, normal, fast) in one place for the whole project.
- Use descriptive names, such as `Osc_1Hz` and `Tmr_Flash_On`.
- Keep timer presets in named constants or configuration data.
- Execute oscillator logic every scan, in code that is never skipped.
- Avoid scan-based toggling for any signal that humans or other equipment depend on.
- Choose output hardware that suits the switching rate, and do not flash relay outputs at high rates.
- Combine flashing with an acknowledge sequence for alarm indications.
- Supervise the oscillator in critical alarm indications.
- Follow applicable standards for signal rates and colors on human-facing indicators.
- Test the enable, disable, power-up, and mode-change behaviors during commissioning.
- Never rely on a software flasher for functional safety signals.

**Conclusion**

Flasher and oscillator circuits turn a controller's timing resources into periodic signals for indicators, duty-cycle control, and cyclic events. They can be built from built-in clock bits, two timers, a self-resetting timer with a toggle bit, a counter-divided scan toggle, a cyclic task, a flip-flop with two timers, or a periodic trigger driving a pulse timer. The right choice depends on the required frequency, the duty cycle, the start phase, the accuracy, and the portability. Scan-time effects, output hardware limits, and the stuck-output hazard when an oscillator stops must be considered, and vendor-specific features such as clock memory bytes and system clock bits must be verified against the manufacturer's documentation.

**Related Topics**

- On Delay Timers (TON)
- Off Delay Timers (TOF)
- Pulse Timers (TP)
- Retentive Timers (RTO / TONR)
- Cascaded and Long Duration Timers
- Up Counters and Down Counters (CTU / CTD)
- Edge detection (R_TRIG, F_TRIG, ONS)
- System clock memory and cyclic interrupt tasks
- Pulse-width modulation (PWM) and pulse-train output (PTO)
- Alarm management and acknowledge sequences
- Scan cycle and task configuration