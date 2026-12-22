## Timer Accuracy and Scan Time Effects


### Overview

PLC timers do not measure time continuously. They measure time **discretely**, once per program scan, and the observable behavior of every timer instruction is shaped by the scan cycle that drives it. **Timer accuracy** describes how closely the real elapsed time between a timer's enable event and its done-bit transition matches the programmed preset. **Scan time effects** are the systematic and random deviations introduced because the controller samples inputs, evaluates logic, and updates outputs in a repeating loop of finite, and sometimes variable, duration.

A **scan cycle** is the repeating sequence in which a PLC reads physical inputs into an input image table, executes the user program, and writes the output image table to physical outputs (plus housekeeping such as communications and diagnostics). **Scan time** (also called cycle time) is the duration of one such loop.

Understanding these effects matters for debouncing, sequencing, motor start delays, interlock timing, pulse generation, and any application where a few milliseconds change the outcome.

**Key Points**

- A timer's resolution and accuracy are bounded by scan time, timer implementation, time base, and I/O update behavior.
- The *same program* can produce different timing on different controllers, or on the same controller when the program grows or communication load changes.
- Timer behavior details (time base, rounding, behavior when the instruction is not scanned, and update points) vary by vendor, model, and firmware. Always verify against the manufacturer's documentation.

---

### The Scan Cycle and Where Timing Error Comes From

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Scan Cycle Timeline (svg_diagram)</text>
<rect x="30" y="50" width="130" height="50" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="95" y="80" text-anchor="middle">Input Read</text>
<rect x="160" y="50" width="200" height="50" fill="#eaf6ea" stroke="#2f7d32" />
<text x="260" y="80" text-anchor="middle">Program Execution</text>
<rect x="360" y="50" width="130" height="50" fill="#fff4e0" stroke="#b36b00" />
<text x="425" y="80" text-anchor="middle">Output Write</text>
<rect x="490" y="50" width="120" height="50" fill="#f6e8f6" stroke="#8a2f8a" />
<text x="550" y="80" text-anchor="middle">Housekeeping</text>
<rect x="610" y="50" width="130" height="50" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="675" y="80" text-anchor="middle">Next Input Read</text>
<line x1="30" y1="125" x2="610" y2="125" stroke="#333" stroke-width="2" />
<text x="320" y="145" text-anchor="middle">One scan period T_scan</text>
<line x1="215" y1="160" x2="215" y2="215" stroke="#c0392b" stroke-width="2" />
<text x="215" y="232" text-anchor="middle" fill="#c0392b">Event occurs just after input read</text>
<text x="215" y="250" text-anchor="middle" fill="#c0392b">(not seen until next scan)</text>
<line x1="600" y1="160" x2="600" y2="215" stroke="#2f7d32" stroke-width="2" />
<text x="600" y="232" text-anchor="middle" fill="#2f7d32">Timer value updated and</text>
<text x="600" y="250" text-anchor="middle" fill="#2f7d32">done bit evaluated</text>
</svg>

Timing error enters at four places:

1. **Input sampling delay.** A field event occurring anywhere within a scan is not visible to the program until the next input read.
2. **Timer evaluation granularity.** The timer instruction is evaluated once per scan (or at a fixed task period), so the done bit can change only at those evaluation instants.
3. **Output update delay.** The done bit drives a physical output only when the output image is written, which may be up to one scan later.
4. **Hardware delays.** Input filter time, output module switching time, and field device response add fixed latency independent of scan time.

---

### Timer Implementation Models

Controllers implement on-delay timing in one of two broad ways. Which one applies depends on the platform and instruction type.

| Model | How accumulated time is updated | Typical effect |
| --- | --- | --- |
| **Scan-accumulation (increment per scan)** | Each time the instruction executes, a fixed increment (the time base) is added, or the elapsed time since the previous evaluation is added. | Accuracy tied to scan time. If the instruction is not executed (skipped by a jump or inactive routine), time may not accumulate. |
| **Free-running reference (timestamp-based)** | The instruction stores a start timestamp from a continuous system clock and compares elapsed system time against the preset. | Time keeps advancing regardless of execution frequency. Done transition is detected at the first evaluation after the preset elapses. |

Many modern IEC 61131-3 runtimes (for example, the standard `TON` function block) behave like the timestamp model: the elapsed-time output `ET` reflects real elapsed time as of the evaluation, and the output `Q` goes true at the first evaluation where $ET \ge PT$. Some legacy instructions with fixed time bases, such as 10 ms or 100 ms increments, behave more like the accumulation model. [Inference] Exact behavior for a specific instruction should be confirmed in the vendor manual.

---

### Quantifying the Error

Let $T_{scan}$ be the scan time (assumed constant for the first analysis) and $PT$ the timer preset.

#### Timestamp-based timer

The done bit can only change at an evaluation instant. If the enable event is detected at one evaluation and elapsed time is measured from that instant, then the done bit is set at the first evaluation at or after $PT$ has elapsed. The overshoot is therefore in the range:

$$0 \le \epsilon_{done} < T_{scan}$$

so the actual delay between the *detected* enable and the done bit lies in:

$$PT \le t_{actual} < PT + T_{scan}$$

#### Including the input and output stages

Measured from the *physical* input edge to the *physical* output response, the total worst-case delay for a timestamp-based timer is approximately:

$$t_{max} \approx t_{in\_filter} + T_{scan} + PT + T_{scan} + T_{scan} + t_{out\_switch}$$

where the three $T_{scan}$ terms represent: waiting for the next input read (up to one scan), the evaluation granularity overshoot (up to one scan), and the wait for the next output update (up to one scan). The best case is much smaller, so the **jitter** (variation between occurrences) is on the order of:

$$\Delta t_{jitter} \approx 3\,T_{scan}$$

[Inference] This three-scan bound is a conservative general model. Some controllers update inputs or outputs immediately within the scan or use dedicated I/O tasks, which reduces the bound.

**Example**

Assume $T_{scan} = 10$ ms, $PT = 500$ ms, input filter 5 ms, output switching 2 ms.

$$t_{max} \approx 5 + 10 + 500 + 10 + 10 + 2 = 537 \text{ ms}$$



$$t_{min} \approx 5 + 0 + 500 + 0 + 0 + 2 = 507 \text{ ms}$$

**Output**

| Quantity | Value |
| --- | --- |
| Programmed preset | 500 ms |
| Best-case physical delay | about 507 ms |
| Worst-case physical delay | about 537 ms |
| Jitter (max minus min) | about 30 ms |
| Worst-case error vs preset | about 37 ms (7.4%) |

#### Accumulation-based timer with fixed increments

When a timer adds a fixed time base per execution, accuracy depends on how the instruction behaves relative to the scan:

- If the instruction **adds the actual elapsed time** since last execution, the result is similar to the timestamp model.
- If the instruction **adds a fixed increment** only when its internal tick elapses (for example, a 10 ms time base), the timer can lose or gain up to one time base at the start, and the effective resolution equals the time base.
- If the scan time **exceeds** the time base, some platforms count only once per scan, so the timer runs slow: $t_{actual} \approx PT \times \lceil T_{scan} / TB \rceil$ for the worst case. [Unverified] Whether and how this occurs depends strictly on the instruction and firmware.

**Quantization error** for a fixed time base $TB$ is bounded by:

$$|\epsilon_{quant}| \le TB$$

For a preset of $PT$ and time base $TB$, the number of counts is $N = PT / TB$. The relative resolution is:

$$\frac{TB}{PT} = \frac{1}{N}$$

**Example**

A timer with $TB = 100$ ms and preset of 3 counts gives a nominal 300 ms delay, but depending on when the enable arrives within the current tick, the first count can be anywhere from nearly 0 to 100 ms long. The actual delay lies roughly between 200 ms and 300 ms (or between 300 and 400 ms, depending on the implementation's rounding convention).

**Output**

| Enable arrival within tick | Approximate first-count length | Approximate total delay |
| --- | --- | --- |
| Just before tick boundary | near 0 ms | about 200 ms |
| Mid-tick | about 50 ms | about 250 ms |
| Just after tick boundary | about 100 ms | about 300 ms |

---

### Variable Scan Time Effects

Scan time is rarely constant. It varies with:

- **Program path:** conditional execution (jumps, subroutine calls, state machine branches, `IF` blocks) changes how much code executes each scan.
- **Communication load:** servicing HMI, SCADA, OPC UA, or fieldbus requests can lengthen or interleave with the scan.
- **Diagnostics and housekeeping:** online edits, trend recording, and logging add overhead.
- **Interrupts and higher-priority tasks:** event or periodic tasks can preempt the main task, extending its wall-clock cycle.
- **Program growth:** adding code during commissioning increases baseline scan time.

For a timestamp-based timer, variable scan time **does not change the programmed delay**, but it changes the **overshoot** distribution. For a scan-dependent accumulator, variable scan time **can change the delay itself**.

**Key Points**

- Check the controller's scan time diagnostics (current, minimum, maximum) during commissioning under full load, not just at idle.
- Re-measure after every significant program change.
- Watch for **watchdog** faults: if scan time exceeds the configured watchdog limit, the CPU typically faults or stops.

---

### Edge Cases and Behavioral Hazards

#### 1. Timer not executed during part of the sequence

If a timer instruction sits inside a routine, subroutine, or branch that is **not scanned** for some period, its behavior depends on the model:

- Accumulation-based timers may **hold** the accumulated value, **reset**, or **continue**, depending on the platform.
- Timestamp-based timers may jump to done immediately on the next execution because system time has advanced.

[Inference] A common design rule: keep timer instructions in code that executes every scan, or explicitly reset them when their routine is deactivated.

#### 2. Preset shorter than scan time

If $PT < T_{scan}$, the timer cannot resolve the preset. The done bit becomes true at the first evaluation after enable, so the effective delay is one scan, not $PT$.

$$t_{effective} \approx T_{scan} \quad \text{when } PT \ll T_{scan}$$

**Example**

A 2 ms on-delay on a controller with a 15 ms scan acts as a 15 ms (one-scan) delay at best. Use a periodic or interrupt task, or a hardware feature (high-speed counter compare, timer module, or fast I/O), for sub-scan timing.

#### 3. Timer-based pulse generators (oscillators)

A classic two-timer oscillator, where one timer's done bit resets the other, has a period that is **at least** two scans longer than the sum of its presets in the worst case, because each timer's reset and re-enable propagate through the scan:

$$T_{osc} \approx PT_{on} + PT_{off} + (\text{1 to 2}) \times T_{scan}$$

Frequency is therefore lower than the ideal $1/(PT_{on} + PT_{off})$, and it can vary from cycle to cycle with scan jitter.

**Example**

```iecst
(* Two-TON oscillator: nominal 500 ms ON + 500 ms OFF *)
TonOff(IN := NOT TonOn.Q, PT := T#500ms);
TonOn(IN := TonOff.Q,     PT := T#500ms);
Blink := TonOn.Q;
```

**Output**

| Scan time | Observed period (typical) | Observed frequency |
| --- | --- | --- |
| 1 ms | about 1001 to 1003 ms | about 0.998 Hz |
| 10 ms | about 1010 to 1030 ms | about 0.97 to 0.99 Hz |
| 50 ms | about 1050 to 1150 ms | about 0.87 to 0.95 Hz |

[Inference] Values illustrate the trend; real figures depend on the timer model and program structure. A timestamp-based or system-clock-bit approach (see below) gives better long-term frequency accuracy.

#### 4. Retriggering and edge detection

A timer started from a one-scan pulse (rising-edge detect) can miss events shorter than one scan, because an input pulse that begins and ends between two input reads is never seen. A pulse must be **longer than the scan time plus input filter time** to be captured reliably, unless a hardware latch or interrupt input is used.

$$t_{pulse,min} > T_{scan} + t_{in\_filter}$$

#### 5. Retentive and non-retentive behavior across power cycles and mode changes

On power loss or STOP-to-RUN transitions, a non-retentive timer typically resets, while a retentive timer keeps its accumulated value (platform specific). A retentive timer driven by the wall clock model may or may not account for time elapsed while the controller was off. [Unverified] Confirm behavior on the target platform.

#### 6. Integer and unit limits

Timers store the preset and accumulated value in finite-width registers. A 16-bit counter with 10 ms time base has a maximum of 32,767 counts (about 327 seconds if signed), or 65,535 (about 655 seconds if unsigned). Longer delays need cascaded timers, a wider data type (such as 32-bit `TIME`/`DINT`), or a real-time-clock-based calculation.

$$t_{max} = N_{max} \times TB$$

**Example**

For a signed 16-bit accumulator ($N_{max} = 32767$) and $TB = 10$ ms:

$$t_{max} = 32767 \times 0.010 = 327.67 \text{ s}$$



---

### Scan Time Measurement

Measure scan time directly on the target hardware under realistic load. Common approaches include:

- **Built-in diagnostics:** many controllers expose last, minimum, and maximum scan time through system tags, status words, or diagnostic buffers.
- **Self-measuring program:** compute the difference between successive reads of a high-resolution system clock.
- **Output toggle on an oscilloscope:** toggle a digital output every scan, then measure the period externally. This captures the true wall-clock scan including I/O update.

```iecst
(* Self-measured scan time using a monotonic microsecond tick, if available *)
(* NowUs: free-running microsecond counter provided by the platform *)
ScanTimeUs := NowUs - LastNowUs;
LastNowUs  := NowUs;

IF ScanTimeUs > MaxScanUs THEN
    MaxScanUs := ScanTimeUs;
END_IF
```

An averaged value smooths noise, for example with a simple exponential filter:

$$\bar{T}_{n} = \alpha\,T_{n} + (1-\alpha)\,\bar{T}_{n-1}, \quad 0 < \alpha \le 1$$

**Key Points**

- Always record the **maximum** scan time, since the worst case drives timing correctness and watchdog margin.
- Test while HMI screens are open, trends are active, and all communications are running.

---

### Techniques to Improve Timing Performance

| Technique | How it helps | Trade-off |
| --- | --- | --- |
| Reduce scan time | Shrinks every scan-related error term proportionally. | Requires code optimization, hardware upgrade, or restructuring. |
| Fixed-period (cyclic) task or interrupt | Executes timing-critical logic at a deterministic interval independent of the main scan. | Needs careful task priority design; shared data requires protection. |
| System clock bits / pulse memory | Uses a hardware-derived clock (for example, a 1 Hz or 10 Hz pulse bit) for accurate long-term frequency. | Fixed frequencies only; edge count still sampled per scan. |
| Hardware high-speed counters or timer modules | Count and compare independently of the scan with microsecond-class resolution. | Hardware dependent; additional configuration. |
| Immediate / direct I/O instructions | Read or write physical I/O mid-scan, removing input and output image delay for selected points. | Slightly increases scan time; breaks the "consistent snapshot" property. |
| Timestamp-based timers | Delay not affected by variation in scan time. | Overshoot still up to one scan. |
| Smart or intelligent I/O (time-stamped inputs, scheduled outputs) | Hardware records event time and fires outputs at precise times. | Higher cost; vendor-specific programming. |
| Input filter tuning | Shorter filter reduces fixed latency, longer filter improves noise immunity. | Trade-off between speed and noise rejection. |
| Avoid conditional skipping of timer code | Prevents unintended hold, reset, or jump behavior. | May increase scan time slightly. |
| Distribute heavy logic across scans | Evens out scan time spikes. | Adds complexity to state management. |

---

### Design Example: Cascaded Long Delay with Drift Awareness

For long delays (minutes to hours), accuracy requirements are typically relaxed in absolute terms, but cumulative error matters if the timer is **re-triggered repeatedly from its own output**. A timer that restarts every cycle by its own done bit adds up to one scan of overshoot **per cycle**:

$$t_{drift} = N_{cycles} \times \bar{\epsilon}_{overshoot}$$

with $\bar{\epsilon}_{overshoot} \approx T_{scan}/2$ on average for a randomly phased evaluation (and closer to a full $T_{scan}$ if the timer is reset inside the same scan that detects done).

**Example**

A 60-second cycle timer restarted by its own done bit, with $T_{scan} = 20$ ms and average overshoot of 10 ms:

$$t_{drift} = 1440 \times 0.010 = 14.4 \text{ s per day}$$

**Output**

| Quantity | Value |
| --- | --- |
| Nominal cycles per day | 1440 |
| Average overshoot per cycle | about 10 ms |
| Accumulated drift per day | about 14.4 s |
| Resulting cycle count after 24 h | about 1439.76 instead of 1440 |

**Mitigation:** drive periodic events from the real-time clock (for example, trigger when the minute value changes) or from a free-running clock-pulse bit, rather than from a self-resetting timer. Calendar-based triggers do not accumulate drift.

```iecst
(* Drift-free once-per-minute event using the RTC minute value *)
IF Snap.Valid AND (Snap.Minute <> LastMinute) THEN
    MinuteTick := TRUE;
    LastMinute := Snap.Minute;
ELSE
    MinuteTick := FALSE;
END_IF
```

---

### Analysis Flow for Timing-Critical Logic

```mermaid
flowchart TD
    A[Define required timing and tolerance] --> B[Measure max scan time under full load]
    B --> C{Tolerance greater than 3 x max scan time plus I/O latency?}
    C -- Yes --> D[Standard timer in main task is acceptable]
    C -- No --> E{Can scan time be reduced enough?}
    E -- Yes --> F[Optimize code or move logic to faster task]
    E -- No --> G[Use cyclic task / interrupt / hardware timer or HSC]
    D --> H[Verify timer model: timestamp or accumulation]
    F --> H
    G --> H
    H --> I[Test boundary cases: skipped code, preset below scan, power cycle]
    I --> J[Commission and re-measure after program changes]
```

---

### Worked Example: Interlock Debounce

**Problem.** A limit switch input is subject to contact bounce of up to 8 ms. A 20 ms on-delay debounce is used. Scan time is 12 ms (maximum 18 ms), input filter 3 ms. Determine the effective response time and whether the design is acceptable for a required response within 60 ms.

**Solution.**

Worst-case response from physical closure to debounced bit:

$$t_{max} \approx t_{in\_filter} + T_{scan,max} + PT + T_{scan,max}$$



$$t_{max} \approx 3 + 18 + 20 + 18 = 59 \text{ ms}$$

Adding the output stage ($T_{scan,max}$ for the output update, plus a 2 ms output switching time):

$$t_{total,max} \approx 59 + 18 + 2 = 79 \text{ ms}$$

**Output**

| Stage | Worst-case contribution |
| --- | --- |
| Input filter | 3 ms |
| Wait for input read | 18 ms |
| Debounce preset | 20 ms |
| Timer evaluation overshoot | 18 ms |
| Wait for output update | 18 ms |
| Output switching | 2 ms |
| **Total** | **about 79 ms** |

The design **fails** a 60 ms requirement in the worst case. Options include moving the debounce into a 2 ms cyclic task (reducing each scan term to about 2 ms), using a hardware input filter configured to 10 to 20 ms with the PLC timer removed, or relaxing the requirement if the application permits.

---

### Common Pitfalls

- Designing timers using the **average** scan time rather than the **maximum**.
- Using a PLC timer for sub-scan delays or very short pulses.
- Assuming the done bit transitions exactly at the preset time.
- Chaining many timers in series (each adds up to one scan of overshoot) or building oscillators from self-resetting timers and expecting precise frequency.
- Placing timer instructions in conditionally executed code and expecting continuous timing.
- Ignoring input filter and output switching times in total response calculations.
- Testing at idle and then deploying with heavy communication or HMI load.
- Not re-checking scan time after program modifications.
- Confusing scan-based timing with wall-clock timing across power cycles and mode changes.
- Treating timer accuracy as a software-only issue and ignoring the hardware delays and field device response.

---

### Best Practices Checklist

- Record minimum, average, and maximum scan time under worst-case load and design against the maximum.
- Keep the timer preset comfortably above several scan times when accuracy matters (a common rule of thumb is a preset of at least 10 scans for about 10% resolution).
- Place timing-critical logic in a fixed-period task or interrupt, or use hardware timing features.
- Use calendar or system-clock-bit references for long-term periodic events, to avoid cumulative drift.
- Verify whether the platform's timer instruction is timestamp-based or accumulation-based, and how it behaves when not executed.
- Account for input filter time, output module delay, and field device response in end-to-end timing.
- Document the assumed scan time and timing tolerance in the program comments or design specification.
- Re-test timing after any change to code size, communication configuration, or task priorities.
- Add diagnostics: monitor maximum scan time and alarm when it approaches the watchdog limit.

---

**Conclusion**

Timer accuracy in a PLC is fundamentally limited by the scan-driven way timers are evaluated. A programmed preset defines the *minimum* intended delay, while the actual response includes up to a scan of overshoot, input and output update latency, hardware delays, and, for some timer types, scan-dependent accumulation error. By measuring maximum scan time, understanding the timer implementation model, and moving critical timing into deterministic tasks or hardware, designers can keep timing behavior predictable and verifiable. Specific timer semantics, resolution, and update behavior differ by vendor and firmware, so each design should be validated on the target controller.

**Related Topics**

- Scan cycle architecture and input/output image tables
- Cyclic (periodic) tasks, interrupt tasks, and task priority design
- High-speed counters and hardware timer/compare modules
- Immediate (direct) I/O instructions
- Input filter configuration and contact debounce techniques
- Watchdog timers and scan time monitoring
- Real time clock and drift-free periodic scheduling
- Retentive versus non-retentive timers and power-cycle behavior
- Sequence of events recording and time-stamped inputs
- Motion and fast-process timing with dedicated controllers