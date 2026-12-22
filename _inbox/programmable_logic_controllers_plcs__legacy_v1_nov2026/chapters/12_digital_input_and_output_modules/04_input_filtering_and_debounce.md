## Input Filtering and Debounce

### Overview

Digital input filtering and debouncing are techniques that keep a PLC from reacting to short-lived, unintended changes in an input signal. A discrete input module samples a voltage level and reports it as ON or OFF. In practice, field signals are rarely clean. Mechanical contacts oscillate when they open or close, electrical noise couples onto long cable runs, and inductive loads generate transients. Without filtering, the PLC can interpret one physical event as several logical events, which can cause double counting, false alarms, erratic sequencing, or nuisance trips.

Filtering is the general discipline of rejecting signal changes that do not persist long enough to be real. Debounce is the specific case of suppressing contact bounce. Both work by requiring a new input state to be stable for a minimum qualifying time before the PLC accepts it.

Filtering can be applied at three layers:

- **Analog or hardware conditioning** in the input circuit (resistors, capacitors, Schmitt trigger comparators, optocoupler response).
- **Module-level digital filtering** configured in the input module or CPU hardware settings.
- **User-program filtering** written in ladder logic, function block diagram, or structured text.

### Why Inputs Need Filtering

#### Contact Bounce

When a mechanical contact closes, the moving contact strikes the fixed contact and rebounds several times before settling. Each rebound momentarily opens the circuit. The same occurs on opening. Bounce durations depend on the device type, mechanical wear, actuation speed, and contact material. Typical figures range from well under a millisecond to several milliseconds for small switches and relays, and can reach tens of milliseconds for large or worn devices [Inference: actual values vary widely and should be measured for the specific device].

#### Electrical Noise and Transients

- Electromagnetic interference (EMI) from variable frequency drives, contactor coils, welders, and radio transmitters can couple capacitively or inductively into input wiring.
- Switching of inductive loads (solenoids, relay coils, motor starters) produces voltage spikes.
- Long unshielded cables act as antennas, and ground potential differences can induce common-mode disturbances.
- Poorly terminated or corroded connections cause intermittent contact resistance changes that appear as chatter.

#### Marginal or Slowly Changing Signals

A sensor whose output voltage hovers near the input threshold (for example, a slowly approaching metal target on an inductive proximity sensor, or a degraded supply) can toggle repeatedly around the switching point. Hysteresis in the input circuit and a filter time both reduce this chatter.

#### Mechanical Vibration

Limit switches and float switches mounted on vibrating machinery can chatter even when the process state has not changed.

**Key Points**

- Bounce, noise, and chatter all appear to the PLC as extra edges.
- The cure is the same in principle: accept a new state only after it has persisted for a qualifying time.
- Filtering always trades noise immunity against response speed.

### Signal Path and Where Filtering Occurs

The following diagram shows the typical path of a discrete signal from the field device to the control logic and where each filtering layer sits.

```mermaid
flowchart LR
    A["Field device contact or sensor"] --> B["Wiring and terminals"]
    B --> C["Input conditioning: divider, RC, Schmitt trigger"]
    C --> D["Optocoupler isolation"]
    D --> E["Module digital filter: on-delay and off-delay"]
    E --> F["Backplane or internal bus transfer"]
    F --> G["Input image table updated at scan start"]
    G --> H["User program debounce: TON, counter, shift register"]
    H --> I["Control logic"]
```

| Layer | Where it runs | Typical time scale | Independent of scan time? | Configurable? |
| --- | --- | --- | --- | --- |
| Hardware RC / Schmitt trigger | Input circuit | Microseconds to a few milliseconds | Yes | Generally fixed by the module design |
| Module digital filter | Module ASIC or CPU firmware | Microseconds to tens of milliseconds | Yes | Usually yes, per channel or per group |
| Program debounce | User program | Milliseconds to seconds | No (depends on scan or task period) | Fully |

[Inference] Filter delays at different layers are generally cumulative. A signal passing through a 10 ms module filter and then a 20 ms program debounce experiences approximately 30 ms of added delay, plus scan-related latency.

### Hardware Filtering

#### RC Low-Pass Filter

A resistor-capacitor network at the input smooths fast transients. The time constant is:

$$\tau = RC$$

For a capacitor charging from 0 V toward a source voltage $V_s$, the voltage reaches a threshold $V_{th}$ after:

$$t_{on} = -\tau \ln\left(1 - \frac{V_{th}}{V_s}\right)$$

For discharge from $V_0$ down to a lower threshold $V_{off}$:

$$t_{off} = \tau \ln\left(\frac{V_0}{V_{off}}\right)$$

**Example (idealized model)**

Assume $V_s = 24$ V, an ON threshold of 15 V, and an OFF threshold of 5 V.

- Charge time to ON: $t_{on} = -\tau \ln(1 - 15/24) \approx 0.98\tau$
- Discharge time to OFF: $t_{off} = \tau \ln(24/5) \approx 1.57\tau$

The two delays differ because the ON and OFF thresholds sit at different points on the exponential curve. A designer targeting about 3 ms of on-delay would choose $\tau \approx 3.1$ ms, for example $R = 3.1$ kΩ and $C = 1$ µF. A real input circuit includes current-limiting resistors, LED and transistor characteristics, and the sensor's own output impedance, so this model gives estimates only.

#### Schmitt Trigger and Hysteresis

An RC filter alone leaves a slowly changing voltage lingering near the switching threshold, which can cause the digital stage to chatter. A Schmitt trigger uses two thresholds, a higher one for rising signals and a lower one for falling signals, which produces a clean digital edge from a slowly changing input. The gap between the two thresholds is the hysteresis.

IEC 61131-2 defines the voltage and current characteristics of PLC digital input types, which establish the nominal ON and OFF regions for a compliant input. Consult the module datasheet for the specific thresholds.

#### Optocoupler Response

The optocoupler used for galvanic isolation has finite turn-on and turn-off times, which add a small inherent delay and a small amount of filtering. These delays are typically small relative to configurable filter times.

### Module-Level Input Filters

Most modern discrete input modules and CPU-integrated inputs provide a configurable digital filter implemented in firmware or dedicated hardware. It operates independently of the program scan.

#### Behavior

- The module continuously samples the input at a fast internal rate.
- A new state is accepted only after the signal has remained in that state for the configured filter time.
- Pulses shorter than the filter time are ignored.
- Some products support separate times for the OFF-to-ON and ON-to-OFF transitions (asymmetric filtering). Others use a single time for both.

The effective result is an on-delay and an off-delay applied to every channel, and the minimum detectable pulse width equals the filter time.

#### Representative Vendor Settings

[Unverified] The values below are representative and vary by model, firmware version, and module catalog number. Always verify against the current datasheet or manual for the exact hardware.

| Platform | Typical configurable item | Typical range or default |
| --- | --- | --- |
| Siemens S7-1200 / S7-1500 | Input filter time on digital inputs | Microsecond to roughly 20 ms options; a default of several milliseconds is common |
| Rockwell Automation Logix discrete input modules | Filter time for OFF-to-ON and ON-to-OFF transitions | Selectable steps from 0 ms to roughly 20 ms on many modules |
| Mitsubishi FX series | Input filter adjustment through a special register | Default on the order of 10 ms, adjustable |
| Omron CP series | Input time constant in PLC Setup | Default on the order of several milliseconds, selectable steps from 0 up to tens of milliseconds |

The software navigation for these settings differs between engineering tools and versions. In general, they appear in the hardware or module properties of the input module (for example "Input filter", "Input time constant", or "Filter time").

#### Choosing Symmetric vs Asymmetric Filtering

- **Symmetric** (same on-delay and off-delay) is appropriate for most contact-type devices.
- **Asymmetric** is useful when a rapid response in one direction is important. For example, a short on-delay for an emergency stop request signal combined with a longer off-delay to prevent premature release.

**Key Points**

- Module filters operate regardless of scan time, which makes them more reliable than program-only debouncing.
- Setting the filter to the minimum value that reliably suppresses the observed bounce gives the fastest response.
- Setting the filter too long can cause fast pulses to be missed entirely.

### Software Debounce

When the module has no adjustable filter, or when longer qualifying times are required, debouncing is implemented in the user program. Each of the following techniques is common.

#### Technique 1: On-Delay Timer Qualification

An on-delay timer (TON) times how long the raw input has been true. The debounced output is set only when the timer completes. Using two timers, one for rising and one for falling, produces symmetric debouncing.

Text representation of the ladder logic:

```text
Rung 1: Qualify rising edge
|--[ IN_RAW ]--[/ DB_OUT ]------------[ TON  Tmr_On   PT=T#20ms ]--|

Rung 2: Qualify falling edge
|--[/ IN_RAW ]--[ DB_OUT ]------------[ TON  Tmr_Off  PT=T#20ms ]--|

Rung 3: Update debounced output
|--[ Tmr_On.Q  ]------------------------------------( S  DB_OUT )--|
|--[ Tmr_Off.Q ]------------------------------------( R  DB_OUT )--|
```

Operation:

1. When the raw input goes true and the debounced output is still false, `Tmr_On` runs.
2. If the raw input drops again before the preset elapses, the timer resets, which rejects the bounce.
3. If the raw input stays true for 20 ms, `Tmr_On.Q` sets `DB_OUT`.
4. The falling direction works the same way using `Tmr_Off`.

#### Technique 2: Structured Text Function Block (Timer-Based)

```iecst
FUNCTION_BLOCK FB_Debounce
VAR_INPUT
    IN    : BOOL;
    T_ON  : TIME := T#20ms;
    T_OFF : TIME := T#20ms;
END_VAR
VAR_OUTPUT
    Q : BOOL;
END_VAR
VAR
    tonRise : TON;
    tonFall : TON;
END_VAR

tonRise(IN := IN AND NOT Q, PT := T_ON);
tonFall(IN := (NOT IN) AND Q, PT := T_OFF);

IF tonRise.Q THEN
    Q := TRUE;
ELSIF tonFall.Q THEN
    Q := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

Usage in a program:

```iecst
fbStartPB(IN := I_StartPB, T_ON := T#25ms, T_OFF := T#25ms);
IF fbStartPB.Q THEN
    // act on the debounced start signal
END_IF;
```

[Inference] Timer resolution and behavior depend on the platform. On many controllers, a TON instruction is evaluated once per scan, so the effective debounce time is quantized to scan multiples.

#### Technique 3: Sample-Counting (Integrator) Filter

The raw input is sampled at a fixed period. A counter tracks how many consecutive samples disagree with the current output. When the count reaches $N$, the output follows the input.

$$t_{debounce} = N \times T_s$$

```iecst
FUNCTION_BLOCK FB_CountDebounce
VAR_INPUT
    IN : BOOL;
    N  : UINT := 5;
END_VAR
VAR_OUTPUT
    Q : BOOL;
END_VAR
VAR
    cnt : UINT;
END_VAR

IF IN = Q THEN
    cnt := 0;
ELSE
    cnt := cnt + 1;
    IF cnt >= N THEN
        Q := IN;
        cnt := 0;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Call this block from a periodic (cyclic) task with a fixed period, such as 1 ms, so that $T_s$ is deterministic. If it is called from the main scan, $T_s$ equals the scan time, which may vary.

#### Technique 4: Shift-Register (Consecutive Samples) Filter

An 8-bit history register shifts in the newest sample each call. The output goes true only when all stored samples are 1 and false only when all are 0. Any mixed pattern leaves the output unchanged.

```iecst
hist := SHL(IN := hist, N := 1) OR BOOL_TO_BYTE(IN);

IF hist = 16#FF THEN
    Q := TRUE;
ELSIF hist = 16#00 THEN
    Q := FALSE;
END_IF;
```

[Unverified] Function names and syntax for shift and conversion operations differ between vendor IEC 61131-3 implementations. Verify availability in the target platform.

#### Technique 5: Lockout (Dead-Time) Debounce

The first edge is accepted immediately, and further changes are ignored for a fixed lockout period. This gives zero response delay on the leading edge and works well for simple pushbuttons, but it offers no protection against noise that occurs before a genuine press, because a spurious first edge is accepted.

#### State Machine View

```mermaid
stateDiagram-v2
    [*] --> Low
    Low --> RisingCandidate: IN goes high
    RisingCandidate --> Low: IN goes low, timer reset
    RisingCandidate --> High: IN stable high for T_ON
    High --> FallingCandidate: IN goes low
    FallingCandidate --> High: IN goes high, timer reset
    FallingCandidate --> Low: IN stable low for T_OFF
```

#### Comparison of Techniques

| Technique | Rejects noise before first edge | Response delay on leading edge | Complexity | Scan dependence |
| --- | --- | --- | --- | --- |
| TON qualification | Yes | Equal to preset | Low | Quantized to scan |
| Sample counting | Yes | $N \times T_s$ | Medium | Depends on call period |
| Shift register | Yes | Window length | Medium | Depends on call period |
| Lockout | No | None | Low | Quantized to scan |

### Timing Analysis and Response Time

#### Response Time Budget

The total delay from a physical event to a PLC output reaction is the sum of several contributions:

$$t_{response} = t_{sensor} + t_{filter} + t_{scan} + t_{output}$$

In the worst case, the scan contribution can approach two scan cycles. An input change occurring immediately after the input image is read waits one full scan to be read, and the output is written at the end of the scan in which it was processed [Inference: exact behavior depends on the controller's I/O update model, such as immediate I/O instructions or synchronous I/O features].

**Example**

- Sensor delay: 1 ms
- Module filter: 10 ms
- Scan time: 8 ms (worst case about 16 ms of scan latency)
- Output module delay: 2 ms

$$t_{response,worst} \approx 1 + 10 + 16 + 2 = 29 \text{ ms}$$

#### Minimum Pulse Width and Maximum Frequency

A pulse must be present for at least the filter time to be recognized:

$$t_{pulse,min} \geq t_{filter}$$

For a symmetric square wave (50 percent duty cycle), the upper frequency limit is approximately:

$$f_{max} \approx \frac{1}{2\,t_{filter}}$$

**Example**

With a 10 ms filter, $f_{max} \approx 1/(2 \times 0.010) = 50$ Hz. A sensor generating pulses at 100 Hz will be partially or completely suppressed.

#### Scan-Time Aliasing

The PLC reads the input image once per scan. A bounce or noise pulse shorter than the scan period may or may not be captured, depending on exactly when sampling occurs. This produces intermittent errors that are hard to reproduce. For this reason:

- A program-only debounce that depends on scan sampling is statistically weaker than a hardware or module filter that samples much faster than the scan.
- Short bounce events such as sub-millisecond ringing are best handled at the module or hardware level.

#### AC Input Modules

AC input modules rectify and filter the AC waveform, and the input must remain above threshold long enough to be recognized. Typical turn-off delays are on the order of up to one cycle of the line frequency (about 16.7 ms at 60 Hz or 20 ms at 50 Hz), and some modules have a longer turn-off time due to the rectifier filter capacitor [Inference: figures vary by module design; consult the datasheet]. Leakage current through solid-state switches or surge suppressors can keep an AC input energized when the switch is open.

### Selecting Filter Times

Choose a filter time that exceeds the longest expected bounce or noise pulse while remaining short enough to detect the fastest legitimate event.

$$t_{bounce,max} < t_{filter} < t_{pulse,min,real}$$

| Application | Guidance |
| --- | --- |
| Pushbuttons and selector switches | A filter of roughly 10 to 30 ms is a common starting point; humans cannot press and release faster than this |
| Mechanical limit switches | Measure bounce; start around 5 to 15 ms and adjust |
| Relay or contactor auxiliary contacts | Start near 10 ms; consider vibration and coil transients |
| Inductive or photoelectric sensors (solid state) | Often need little or no bounce filtering; a short filter handles noise |
| Fast pulse counting or encoders | Disable or minimize the filter, or use dedicated high-speed inputs |
| Noisy environments with long cable runs | Use a longer filter combined with shielding and proper grounding |

[Inference] These ranges are common starting points rather than rules. The correct value depends on measured behavior of the specific device and installation.

**Selection procedure**

1. Measure or estimate the worst-case bounce or noise duration (an oscilloscope or the module's diagnostic tools give the best result).
2. Determine the shortest legitimate pulse or the fastest state change the process requires.
3. Choose a filter time with margin above the first value and below the second.
4. Verify the total response time against the process requirement.
5. Test under real operating conditions, including worst-case vibration and electrical noise.

### Special Cases

#### High-Speed Counter and Pulse Inputs

Dedicated high-speed counter (HSC) inputs, encoder inputs, and frequency-measurement inputs use their own fast filters, often in the microsecond range. Applying a typical millisecond-scale filter to these inputs would reject valid pulses. Use the high-speed input configuration provided for the purpose and follow the module's maximum frequency specification.

#### Pulse Catch and Interrupt Inputs

Many CPUs offer a feature that latches a short pulse so the program sees it on the next scan even if the pulse was shorter than the scan time, or that triggers an interrupt routine on an edge. These features interact with the input filter. The filter still sets the minimum pulse width that can be captured.

#### Two-Wire Sensors and Leakage

Two-wire proximity sensors draw a small leakage current when OFF. If that leakage exceeds the input module's maximum OFF-state current, the input can remain ON or flicker. A filter does not fix this. A bleeder resistor or a compatible sensor is required.

#### Safety Inputs

Safety-rated input modules and safety relays have their own certified filtering, discrepancy-time monitoring, and test-pulse handling. Do not add or change filtering on safety inputs using standard (non-safety) program logic. Any changes to safety function timing must follow the safety manufacturer's instructions and a documented safety validation. Longer filter times increase the safety response time that must be included in the safety distance and timing calculations.

#### Hysteresis for Analog-Derived Digital Signals

When a digital condition is derived by comparing an analog value against a setpoint, such as a level above 80 percent, the comparison itself should include hysteresis (a separate ON and OFF threshold) or a minimum on-time. This avoids chatter near the setpoint in the same way as a Schmitt trigger.

### Commissioning and Troubleshooting

**Symptoms of inadequate filtering**

- A counter increments by two or more for a single actuation.
- A pushbutton triggers toggle logic twice, so it appears to do nothing.
- Intermittent faults that disappear when the signal is forced or when the machine is idle.
- Input status LEDs flicker, or the PLC reports brief input transitions in a trend or trace.

**Symptoms of excessive filtering**

- Fast sensor pulses are missed or counted incorrectly.
- Sluggish response to operator actions or process events.
- Missed events when material moves quickly past a sensor.

**Diagnostic steps**

1. Observe the input status in the programming software and note any chatter.
2. Use a trace, data log, or high-speed trend to capture the transitions, bearing in mind that a scan-based capture can miss fast events.
3. Use an oscilloscope at the input terminals to see the actual waveform, bounce duration, and noise amplitude.
4. Check wiring: shield termination, separation from power cables, correct grounding, and tight connections.
5. Add suppression across inductive loads such as RC snubbers, diodes, or varistors as appropriate to the load type.
6. Adjust the module filter time, then verify behavior.
7. Add program-level debounce only if the hardware filter range is insufficient.

### Common Pitfalls

- **Debouncing in software only** when the module filter is the right tool. Scan-based sampling can alias short noise events.
- **Stacking filters** at several layers without accounting for the combined delay.
- **Filtering fast pulses** on a standard input instead of using a high-speed input.
- **Choosing the filter time by guess.** Measure the actual bounce or noise.
- **Treating filtering as a substitute for good wiring.** Filters mask symptoms of poor grounding, shielding, or suppression; they do not remove the underlying noise source.
- **Altering filtering on safety circuits** without following the safety validation procedure.
- **Forgetting that the filter affects every use of the input**, including interlocks and edge-detect logic that expect fast response.

**Example**

A packaging line uses a mechanical limit switch to count cartons. Cartons arrive at most once every 100 ms. Each carton holds the switch closed for about 40 ms. The switch bounces for up to 6 ms on closing and 6 ms on opening. The PLC scan time is 8 ms.

*Without a filter*, each actuation can generate several short pulses. Because the scan is 8 ms and the bounce is 6 ms, the program sometimes sees one extra edge and sometimes none, so the count error is intermittent.

*Selecting the filter*

- Maximum bounce: 6 ms, so the filter must exceed 6 ms.
- Shortest legitimate pulse: 40 ms, so the filter must stay below 40 ms.
- Choose 15 ms, which gives margin over the bounce and well under the pulse width.
- Added response delay: 15 ms, which is acceptable for a 100 ms product cycle.

*Configuration summary*

| Item | Value |
| --- | --- |
| Input channel | Carton limit switch |
| Module filter (both directions) | 15 ms |
| Counter instruction | Count up on rising edge of the filtered input |
| Program debounce | None needed |

**Output**

| Condition | Raw edges seen by PLC per carton | Counts per carton |
| --- | --- | --- |
| No filter | 1 to 3 (varies by scan timing) | 1 to 3 (unreliable) |
| 15 ms module filter | 1 | 1 |

### Graphical Summary

The following illustration shows a bouncing raw input and the clean output produced by an on-delay and off-delay filter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Contact Bounce and Filtered Output (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Contact Bounce and Filtered Output (svg_diagram)</text>
<text x="60" y="48" font-size="12" font-family="sans-serif" fill="currentColor">Raw input (bouncing)</text>
<polyline fill="none" stroke="#d9480f" stroke-width="2" points="60,110 120,110 120,60 135,60 135,110 145,110 145,60 160,60 160,110 168,110 168,60 175,60 175,110 183,110 183,60 400,60 400,110 412,110 412,60 420,60 420,110 425,110 425,60 432,60 432,110 680,110" />
<text x="40" y="64" font-size="11" font-family="sans-serif" fill="currentColor" text-anchor="end">ON</text>
<text x="40" y="114" font-size="11" font-family="sans-serif" fill="currentColor" text-anchor="end">OFF</text>
<text x="60" y="150" font-size="12" font-family="sans-serif" fill="currentColor">Filtered output</text>
<polyline fill="none" stroke="#1971c2" stroke-width="2" points="60,220 233,220 233,170 482,170 482,220 680,220" />
<text x="40" y="174" font-size="11" font-family="sans-serif" fill="currentColor" text-anchor="end">ON</text>
<text x="40" y="224" font-size="11" font-family="sans-serif" fill="currentColor" text-anchor="end">OFF</text>
<line x1="120" y1="40" x2="120" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" opacity="0.5" />
<line x1="183" y1="40" x2="183" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" opacity="0.5" />
<line x1="233" y1="40" x2="233" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" opacity="0.5" />
<line x1="432" y1="40" x2="432" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" opacity="0.5" />
<line x1="482" y1="40" x2="482" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" opacity="0.5" />
<line x1="183" y1="262" x2="233" y2="262" stroke="currentColor" stroke-width="1.5" />
<text x="208" y="280" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">t_filter</text>
<line x1="432" y1="262" x2="482" y2="262" stroke="currentColor" stroke-width="1.5" />
<text x="457" y="280" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">t_filter</text>
<text x="150" y="250" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">bounce</text>
<text x="422" y="40" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">bounce</text>
</svg>

The filtered output rises only after the raw input has stayed ON for the full filter time following the last bounce, and falls only after the raw input has stayed OFF for the full filter time.

**Conclusion**

Input filtering and debounce protect a PLC from interpreting bounce, noise, and chatter as genuine process events. The most reliable approach is layered: good wiring and suppression practices at the source, a module-level digital filter sized with margin above measured bounce, and program-level debounce only where a longer or more specialized qualifying time is needed. Every filter adds delay and sets a minimum detectable pulse width, so the filter time must be selected from the measured bounce on one side and the fastest legitimate signal on the other, and then verified against the overall response time requirement of the process. Fast pulse signals belong on dedicated high-speed inputs, and safety inputs must be handled under their own certified rules.

**Related Topics**

- Discrete input module circuitry and sinking vs sourcing configurations
- IEC 61131-2 input types and threshold characteristics
- High-speed counter inputs and encoder interfacing
- Interrupt-driven and pulse-catch input configuration
- PLC scan cycle and I/O update models, including immediate I/O
- Edge detection (one-shot) instructions
- Noise suppression, shielding, and grounding for control wiring
- Surge and transient suppression across inductive loads
- Two-wire proximity sensor leakage current and bleeder resistors
- Safety input modules, discrepancy time, and safety response time
- Discrete output module delays and response-time budgeting