## Cascaded and Long Duration Timers

### Overview

**Cascaded timers** are two or more PLC timers connected so that the done (output) bit of one timer enables the next, producing a total delay equal to the sum of the individual presets. **Long duration timers** are timing constructs that produce delays beyond the native range of a single timer instruction, using cascading, timer-plus-counter combinations, clock-based comparisons, or wider data types.

Five related terms are used throughout this reference:

- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs.
- **On Delay Timer (TON)**: a timer whose output turns TRUE after its input has stayed TRUE continuously for the preset time, and which resets when the input goes FALSE.
- **Preset (PT / PRE)**: the programmed duration the timer counts toward.
- **Accumulated or Elapsed Time (ACC / ET)**: the running total of time the timer has counted so far.
- **Retentive Timer (RTO / TONR)**: a timer that holds its accumulated value when its input goes FALSE and clears only through an explicit reset.

**Key Points**

- A single timer is limited by its **data type range** (for example, a 32-bit signed millisecond value) and by its **time base**.
- Cascading adds presets: $T_{total} = T_1 + T_2 + \dots + T_n$.
- Each additional cascaded stage adds up to one scan of timing error.
- A **timer plus counter** arrangement multiplies a base interval by a count: $T_{total} = T_{base} \times N$.
- Delays of hours, days, or weeks should usually be based on **real-time clock (RTC)** values rather than scan-based timers, because RTC values are not lost by timer resets.
- Standard timers are generally **non-retentive** across power cycles, so long delays that must survive power loss require retentive data or RTC timestamps.

### Why Long Durations Need Special Techniques

**Range Limits of Timer Data Types**

Timer ranges are fixed by the platform's data type.

| Platform / Type | Storage | Approximate Maximum |
| --- | --- | --- |
| Allen-Bradley Logix `TIMER` (`.PRE`, `.ACC`) | 32-bit signed `DINT`, milliseconds | $2{,}147{,}483{,}647\ \text{ms} \approx 596.5\ \text{h} \approx 24.9\ \text{days}$ |
| IEC 61131-3 `TIME` (CODESYS, TwinCAT) | Implementation-dependent, commonly 32-bit unsigned milliseconds | [Unverified] Commonly about 49.7 days; verify per runtime |
| Siemens S7-1200/1500 `TIME` | 32-bit signed, milliseconds | About 24.8 days (`T#24D_20H_31M_23S_647MS`) |
| Siemens S7-1500 `LTIME` | 64-bit, nanoseconds | [Unverified] Very large range; verify in the CPU documentation |
| Allen-Bradley SLC 500 / PLC-5 timer | 16-bit word counts of a time base (1.0 s or 0.01 s) | 32,767 counts (about 9.1 h at 1.0 s; about 327.7 s at 0.01 s) |
| Siemens S7-300/400 S5 timer | 3-digit BCD value plus time base | Up to about 2 h 46 min 30 s (999 counts at a 10 s base) |

The maximum for a 32-bit signed millisecond value is computed as:

$$\frac{2{,}147{,}483{,}647\ \text{ms}}{1000 \times 3600 \times 24} \approx 24.86\ \text{days}$$

**Practical Concerns Beyond Range**

- **Power loss**: standard timer accumulators are typically lost on power cycle or STOP-to-RUN transitions.
- **Program download**: some controllers reset timer values when a program is downloaded.
- **Accuracy drift**: scan-based accumulation can drift from real time. [Inference] Drift is typically small but can accumulate over very long periods.
- **Human-readable schedules**: delays such as "every Monday at 06:00" are calendar events, not durations.

### Technique Selection Overview

```mermaid
flowchart TD
    A[Required delay] --> B{Within single timer range?}
    B -- Yes --> C[Use a single TON / TOF / RTO]
    B -- No --> D{Must survive power loss?}
    D -- No --> E{Total below about 2 to 3 times the timer maximum?}
    E -- Yes --> F[Cascade timers]
    E -- No --> G[Timer plus counter]
    D -- Yes --> H{Real-time clock available?}
    H -- Yes --> I[RTC timestamp comparison]
    H -- No --> J[Retentive timer plus retentive counter]
```

### Cascading Timers

**Principle**

In a cascade, the done bit of Timer 1 enables Timer 2, the done bit of Timer 2 enables Timer 3, and so on. The final done bit signals completion of the full delay.

$$T_{total} = \sum_{i=1}^{n} PT_i$$

When the initial enabling condition goes FALSE, every timer in the chain resets, because each downstream timer is enabled by an upstream done bit that drops when its timer resets.

**Timing Diagram**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" font-family="monospace" font-size="12">
<text x="430" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cascaded Timers Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35">
<line x1="120" y1="55" x2="120" y2="330" />
<line x1="300" y1="55" x2="300" y2="330" />
<line x1="480" y1="55" x2="480" y2="330" />
<line x1="660" y1="55" x2="660" y2="330" />
<line x1="740" y1="55" x2="740" y2="330" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="120" y="48">t0</text>
<text x="300" y="48">t1</text>
<text x="480" y="48">t2</text>
<text x="660" y="48">t3</text>
<text x="740" y="48">t4</text>
</g>
<g fill="currentColor" font-weight="bold">
<text x="20" y="85">Enable</text>
<text x="20" y="145">T1.DN</text>
<text x="20" y="205">T2.DN</text>
<text x="20" y="265">T3.DN</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M80,100 L120,100 L120,65 L740,65 L740,100 L820,100" />
<path d="M80,160 L300,160 L300,125 L740,125 L740,160 L820,160" />
<path d="M80,220 L480,220 L480,185 L740,185 L740,220 L820,220" />
<path d="M80,280 L660,280 L660,245 L740,245 L740,280 L820,280" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="120" y1="320" x2="300" y2="320" />
<line x1="300" y1="320" x2="480" y2="320" />
<line x1="480" y1="320" x2="660" y2="320" />
<line x1="120" y1="314" x2="120" y2="326" />
<line x1="300" y1="314" x2="300" y2="326" />
<line x1="480" y1="314" x2="480" y2="326" />
<line x1="660" y1="314" x2="660" y2="326" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="210" y="342">PT1</text>
<text x="390" y="342">PT2</text>
<text x="570" y="342">PT3</text>
<text x="430" y="380">All stages drop when Enable falls at t4. Total delay = PT1 + PT2 + PT3.</text>
</g>
</svg>

**Event Reference**

| Time | Event | Result |
| --- | --- | --- |
| t0 | Enable rises | Timer 1 starts |
| t1 | T1 accumulator reaches PT1 | T1.DN TRUE; Timer 2 starts |
| t2 | T2 accumulator reaches PT2 | T2.DN TRUE; Timer 3 starts |
| t3 | T3 accumulator reaches PT3 | T3.DN TRUE; total delay complete |
| t4 | Enable falls | All timers reset; all done bits FALSE |

### Ladder Logic Example: Cascaded Timers

**Example: Three-Stage Delay of 60 Hours Total (Allen-Bradley Logix)**

Assume a process needs a 600-hour hold, which exceeds the 596.5 hour range of one Logix timer. Two cascaded timers of 300 hours each avoid the limit.

```plaintext
Rung 0: First stage (300 h = 1,080,000,000 ms)

        Process_Enable                   +------------------------+
 -------] [-----------------------------| TON                    |
        XIC                              | Timer    Stage1_Tmr    |
| Preset   1080000000    |
| Accum    0             |
                                         +------------------------+

Rung 1: Second stage (300 h) enabled by Stage 1

        Stage1_Tmr.DN                    +------------------------+
 -------] [-----------------------------| TON                    |
        XIC                              | Timer    Stage2_Tmr    |
| Preset   1080000000    |
| Accum    0             |
                                         +------------------------+

Rung 2: Output after total delay

        Stage2_Tmr.DN                        Hold_Complete
 -------] [--------------------------------------( )-----
        XIC                                      OTE
```

The total is $300\ \text{h} + 300\ \text{h} = 600\ \text{h}$. The title of this example uses a description of "three-stage" for the general method, but this ladder uses two stages because two suffice for the required range.

**Output** (behavior trace):

| Time Since Enable | Process_Enable | Stage1_Tmr.DN | Stage2_Tmr.DN | Hold_Complete |
| --- | --- | --- | --- | --- |
| 0 h | TRUE | FALSE | FALSE | OFF |
| 300 h | TRUE | TRUE | FALSE | OFF |
| 600 h | TRUE | TRUE | TRUE | ON |
| Enable drops at any time | FALSE | FALSE | FALSE | OFF |

### Structured Text Example: Cascaded Timers

**Example: Two-Stage Cascade (IEC 61131-3 Structured Text)**



```
VAR
    tonStage1   : TON;
    tonStage2   : TON;
    bEnable     : BOOL;
    bComplete   : BOOL;
END_VAR

tonStage1(IN := bEnable,       PT := T#20D);
tonStage2(IN := tonStage1.Q,   PT := T#20D);

bComplete := tonStage2.Q;
```

The total delay is 40 days. Each stage is within a 32-bit millisecond range of 24.8 days (signed) or 49.7 days (unsigned).

**Example: Generic Cascade Using an Array of Timers**

An array of timers with a loop handles any number of stages with one preset value.



```
VAR
    aTon        : ARRAY[1..4] OF TON;
    bEnable     : BOOL;
    bComplete   : BOOL;
    i           : INT;
END_VAR

aTon[1](IN := bEnable, PT := T#10D);

FOR i := 2 TO 4 DO
    aTon[i](IN := aTon[i-1].Q, PT := T#10D);
END_FOR;

bComplete := aTon[4].Q;
```

Total delay is $4 \times 10\ \text{days} = 40\ \text{days}$.

### Cascade Considerations

**Cumulative Scan Error**

Each stage detects its done condition on the scan after its accumulator reaches its preset, so the stage-to-stage handoff can add up to one scan time. For $n$ stages:

$$T_{total} \ \le\ \sum_{i=1}^{n} PT_i + n \cdot T_{scan}$$

[Inference] For example, with 4 stages and a 10 ms scan, the added error is at most about 40 ms. This is negligible against delays of days but significant for stages of tens of milliseconds.

**Cascade Reset Behavior**

If the master enable drops, all timers reset and the full delay restarts. If the process must tolerate brief enable interruptions, use retentive timers or a latched enable.

**Intermediate Outputs**

Each stage's done bit marks a milestone. This supports sequences such as "pre-warning at stage 1, shutdown at stage 3".

**Order of Execution**

The order of timer rungs affects when each done bit becomes visible within a scan. In most platforms, downstream timers that appear later in the program see the upstream done bit in the same scan. If a downstream timer appears earlier than its upstream timer, it sees the done bit one scan late.

### Timer Plus Counter Technique

**Principle**

A timer that generates a periodic tick (for example, one pulse per minute) can feed a counter that counts ticks. When the counter reaches the target count, the long delay has elapsed.

$$T_{total} = T_{tick} \times N$$

- $T_{tick}$ is the base period of the self-resetting timer.
- $N$ is the counter preset.

**Maximum Range**

For a 32-bit signed counter and a 1-minute tick:

$$T_{max} = 2{,}147{,}483{,}647 \times 1\ \text{min} \approx 4{,}086\ \text{years}$$

The range is limited in practice by the counter data type used and by the required resolution.

**Example: 8-Hour Delay with a 1-Minute Tick (Allen-Bradley Logix)**

```plaintext
Rung 0: Self-resetting 1-minute tick timer (runs while the long delay is enabled)

        Delay_Enable     Tick_Tmr.DN        +------------------------+
 -------] [-----------------]/[-------------| TON                    |
        XIC                 XIO             | Timer    Tick_Tmr      |
| Preset   60000         |
| Accum    0             |
                                            +------------------------+

Rung 1: Count each tick

        Tick_Tmr.DN                         +------------------------+
 -------] [--------------------------------| CTU                    |
        XIC                                 | Counter  Minute_Cnt    |
| Preset   480           |
| Accum    0             |
                                            +------------------------+

Rung 2: Long delay done

        Minute_Cnt.DN                            Long_Delay_Done
 -------] [--------------------------------------( )-----
        XIC                                      OTE

Rung 3: Reset counter when the long delay is disabled

        Delay_Enable                             Minute_Cnt
 -------]/[--------------------------------------(RES)---
        XIO                                      RES
```

The total is $480 \times 1\ \text{min} = 8\ \text{h}$.

**How it works:**

1. While `Delay_Enable` is TRUE and the tick timer has not finished, `Tick_Tmr` accumulates 60 seconds.
2. When `Tick_Tmr.DN` goes TRUE for one scan, the counter increments. On the next evaluation, the normally-closed `Tick_Tmr.DN` contact opens, which resets the timer, and the `DN` bit drops.
3. After 480 ticks, `Minute_Cnt.DN` turns on and signals completion.
4. When `Delay_Enable` drops, the counter resets.

**Example: Structured Text Version (IEC 61131-3)**



```
VAR
    tonTick     : TON;
    ctuMinutes  : CTU;
    bEnable     : BOOL;
    bDone       : BOOL;
END_VAR

// Self-resetting 1-minute tick
tonTick(IN := bEnable AND NOT tonTick.Q, PT := T#1M);

// Count each tick; reset when disabled
ctuMinutes(CU := tonTick.Q,
           R  := NOT bEnable,
           PV := 480);

bDone := ctuMinutes.Q;
```

**Accuracy Considerations**

Each tick may be late by up to one scan. Over $N$ ticks, if the timer restarts from zero on each tick, the error accumulates:

$$\text{Drift} \ \le\ N \cdot T_{scan}$$

For 480 ticks and a 10 ms scan, the worst-case drift is 4.8 s over 8 hours, which is about 0.017 percent. [Inference] Many platforms add leftover time or use a system clock comparison that avoids this drift, so the real error can be smaller. Verify against the timer's behavior on the specific controller.

**Reducing Drift**

- Use a **free-running clock bit** (system clock memory byte or a periodic task) as the tick source instead of a self-resetting timer.
- Use an **RTC timestamp comparison** for long durations (described below).
- Use the platform's **cyclic interrupt** task as a stable time base.

### Real-Time Clock Timestamp Technique

**Principle**

Instead of counting elapsed time, record a **start timestamp** and compare it to the current RTC value. The delay has elapsed when:

$$t_{now} - t_{start} \ \ge\ T_{delay}$$

This approach has several advantages:

- No timer accumulator range limit beyond the timestamp data type.
- Survives scan skips and, if the timestamp is stored retentively, power cycles.
- Immune to the scan-time drift of scan-based timers.

**Concerns**

- RTC changes (manual adjustment, daylight saving time, network time synchronization) shift $t_{now}$. Use a monotonic or UTC-based clock when available.
- The RTC value of a controller without a battery or capacitor can reset to a default after long power loss. [Unverified] Hold-up time varies by model.

**Example: 72-Hour Delay with Retentive Timestamp (IEC-Style Structured Text)**

The platform-specific function for reading the system date and time differs between vendors (for example, `RD_SYS_T` on Siemens and `GSV` with a `WallClockTime` or a system time object on Allen-Bradley). The example uses a generic function name `GetSystemTimeSeconds()` as a placeholder.



```
VAR RETAIN
    udiStartTime   : UDINT;      // Start timestamp in seconds, retained
    bRunning       : BOOL;
END_VAR
VAR
    udiNow         : UDINT;
    udiElapsed     : UDINT;
    bStart         : BOOL;
    bCancel        : BOOL;
    bDelayDone     : BOOL;
    rtStart        : R_TRIG;
END_VAR

udiNow := GetSystemTimeSeconds();   // Platform-specific placeholder

rtStart(CLK := bStart);

IF rtStart.Q AND NOT bRunning THEN
    udiStartTime := udiNow;
    bRunning     := TRUE;
END_IF;

IF bCancel THEN
    bRunning := FALSE;
END_IF;

IF bRunning THEN
    udiElapsed := udiNow - udiStartTime;
    bDelayDone := (udiElapsed >= 259200);     // 72 h x 3600 s
ELSE
    udiElapsed := 0;
    bDelayDone := FALSE;
END_IF;
```

**Notes:**

- Unsigned subtraction of $udiNow - udiStartTime$ handles wraparound correctly when the counter wraps from its maximum back to zero. This is true for unsigned modular arithmetic in standard IEC implementations. Verify on the specific platform.
- The `VAR RETAIN` declaration keeps the start timestamp through power loss. Retention behavior and syntax vary by platform.

### Chained Timer and Counter for Very Long Delays (Retentive)

A retentive combination holds both the timer and the counter state through power loss. It does not track time during the power outage itself, so it measures **powered-on duration**, not wall-clock duration.

| Requirement | Suitable Technique |
| --- | --- |
| Measure powered run time only | Retentive timer plus retentive counter |
| Measure total elapsed calendar time | RTC timestamp comparison |
| Measure time only while a process is active | Retentive timer enabled by the process signal |
| Count discrete events instead of time | Counter only |

**Example: Powered-On Hours with Hour Counter (Structured Text)**



```
VAR RETAIN
    udiHours     : UDINT;
    tonrMinute   : TONR;
END_VAR
VAR
    bProcessOn   : BOOL;
    bHourReset   : BOOL;
    bServiceDue  : BOOL;
    rtMinute     : R_TRIG;
END_VAR

// Retentive 1-hour accumulator, reset every hour by the logic below
tonrMinute(IN := bProcessOn, R := rtMinute.Q, PT := T#1H);
rtMinute(CLK := tonrMinute.Q);

IF rtMinute.Q THEN
    udiHours := udiHours + 1;
END_IF;

IF bHourReset THEN
    udiHours := 0;
END_IF;

bServiceDue := (udiHours >= 8000);
```

[Unverified] The exact `TONR` parameter names and retention behavior depend on the platform. The sketch above shows the pattern: a retentive timer accumulates a short interval, and a retained counter variable accumulates the number of completed intervals.

### Comparison of Long Duration Techniques

| Property | Single Timer | Cascaded Timers | Timer + Counter | RTC Timestamp | Retentive Timer + Counter |
| --- | --- | --- | --- | --- | --- |
| **Maximum range** | Data type limit | $n \times$ data type limit | Very large | Very large | Very large |
| **Complexity** | Lowest | Low | Moderate | Moderate | Moderate to high |
| **Intermediate milestones** | None | Done bit per stage | Counter value | Computed | Counter value |
| **Cumulative scan error** | Up to one scan | Up to $n$ scans | Up to $N$ scans (if self-resetting) | Negligible | Up to one scan per interval |
| **Survives power loss** | No (standard) | No (standard) | No (unless retentive) | Yes (if timestamp retained and RTC valid) | Yes (retentive data) |
| **Counts power-off time** | No | No | No | Yes | No |
| **Affected by RTC changes** | No | No | No | Yes | No |

### Applications

| Application | Technique | Typical Duration |
| --- | --- | --- |
| **Curing or aging process** | Cascaded timers | 24 to 100 h |
| **Preventive maintenance interval** | Retentive timer plus counter | 500 to 8000 h |
| **Filter or consumable replacement** | Retentive timer plus counter | 100 to 2000 h |
| **Cyclic lubrication** | Timer plus counter | Hours to days |
| **Pump alternation (lead-lag swap)** | RTC timestamp or timer plus counter | 8 h to 7 days |
| **Reservoir or tank rest period** | Cascaded timers | Hours to days |
| **Scheduled sanitation (CIP) interval** | RTC timestamp | Days to weeks |
| **Delayed shutdown or standby** | Cascaded timers | Minutes to hours |
| **Greenhouse or lighting photoperiod** | RTC schedule | 8 to 18 h daily |
| **Warranty or license time-out** | RTC timestamp | Days to months |

**Warning:** Standard PLC timers are not safety functions. Safety-related delays must use certified safety relays or safety-rated function blocks.

### Design Considerations

**Choose the Technique by Requirement**

Decide first whether the application measures **elapsed run time**, **total calendar time**, or **event counts**. These produce different outcomes after a power loss.

**Retain Critical Data Explicitly**

Mark timestamps, counters, and accumulators as retentive in the platform's memory configuration. Verify the retentive memory size and test by cycling power.

**Avoid Overlapping Timer Tags**

Each cascade stage must use a unique timer instance with a single call site. Reuse leads to unpredictable accumulation.

**Validate Presets**

For HMI-adjustable presets, apply range checks that keep each stage within the data type range.

**Use Consistent Units**

Express presets in a single unit within the project (for example, always seconds in a `DINT`) and convert at the boundaries. Mixed units are a common source of 1000-fold errors.

**Consider Task Execution**

Timers in tasks that are paused, disabled, or run in a slow periodic task update at that task's rate. A timer in a skipped routine can stall. Platforms differ on whether time elapsed during a skipped period is counted. [Unverified] Verify this for the specific controller.

**Provide Manual Override and Reset**

Long-duration logic should include a way to cancel, restart, or force completion during commissioning and maintenance. Waiting days for a test is impractical. A scaling factor or "test mode" preset (for example, treating one minute as one hour) allows efficient testing.

**Document the Meaning of Each Delay**

Record the source of every long delay (process specification, manufacturer interval, regulatory requirement) so maintainers do not shorten it unknowingly.

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Timer preset rejected or wraps to a negative value | Value exceeds data type range | Use a larger data type, cascade, or use timer plus counter |
| Delay is 1000 times too short or long | Unit mismatch (seconds versus milliseconds, or time base counts) | Re-check units and the time base |
| Cascaded delay restarts unexpectedly | Master enable flickers or the cascade is in skipped code | Debounce the enable, or use retentive timers or a latched enable |
| Final stage never completes | An intermediate done bit never reaches the next stage, or timers share a tag | Verify each rung and use unique timer tags |
| Delay is lost after power cycle | Timers, counters, or timestamps are non-retentive | Declare the data retentive and test power-cycle behavior |
| Delay completes at the wrong time of day | RTC was changed, or daylight saving or time-zone shifts affected local time | Use UTC or a monotonic clock |
| Counter-based delay is slightly long | Self-resetting tick timer accumulates per-tick scan error | Use a free-running clock bit or an RTC comparison |
| Counter increments multiple times per tick | Tick `DN` stays TRUE for more than one scan | Use a one-shot or the self-resetting rung arrangement |
| Delay counts during an outage when it should not (or does not when it should) | Wrong technique for the requirement | Select RTC for calendar time, retentive timer for powered time |
| Test takes days to verify | No test-mode scaling | Add a testing preset or time scale factor |

### Practice Exercises

**Exercise 1:** A concrete curing station requires a 30-day hold, but the platform's timer maximum is about 24.8 days. Design the logic using cascaded timers.

**Solution:** Use two 15-day stages.



```
tonStage1(IN := bCuringActive, PT := T#15D);
tonStage2(IN := tonStage1.Q,   PT := T#15D);
bCuringDone := tonStage2.Q;
```

The total is $15 + 15 = 30\ \text{days}$.

**Exercise 2:** A pump must be serviced after 6000 hours of run time. Describe a design that survives power loss.

**Solution:** Use a retentive 1-hour timer that is enabled by the pump-running signal. Each time the timer completes, a retained counter increments and the timer resets. The service lamp turns on when the counter reaches 6000. A keyed reset clears the counter after service.

**Exercise 3:** Compute the counter preset needed for a 36-hour delay with a 15-minute tick.

**Solution:**

$$N = \frac{36\ \text{h} \times 60\ \text{min/h}}{15\ \text{min}} = \frac{2160}{15} = 144$$

The counter preset is 144.

**Exercise 4:** A cascade has 5 stages and the controller scan time is 25 ms. What is the worst-case added handoff error?

**Solution:** The added error is at most $n \cdot T_{scan} = 5 \times 25\ \text{ms} = 125\ \text{ms}$. [Inference] This is an upper bound, and the actual error is often smaller.

**Exercise 5:** Explain why an RTC timestamp comparison measures a different quantity than a retentive timer.

**Solution:** A retentive timer accumulates time only while the controller is powered and the timer is enabled, so it measures powered, active duration. An RTC timestamp comparison measures the difference between two points on the calendar clock, which includes time while the controller was powered off, provided the RTC kept running.

**Exercise 6:** A 100-hour delay is needed, and it must restart from zero if the process is interrupted. Choose between a cascade and a retentive approach.

**Solution:** Use a standard (non-retentive) timer. Because 100 hours is within the range of a 32-bit millisecond timer (about 596.5 h on Logix and about 24.8 days, or about 595 h, on Siemens `TIME`), no cascade is required. A non-retentive timer resets on interruption, which matches the requirement.

### Best Practices

- Select the technique by what must be measured: run time, calendar time, or events.
- Keep each cascaded stage well inside the timer's range, with margin.
- Give every timer and counter a unique, descriptive name, such as `Tmr_Cure_Stage1`.
- Store long presets in named constants or configuration data rather than as literals scattered through the program.
- Declare timestamps, counters, and accumulators retentive when they must survive power loss, and verify by testing.
- Prefer RTC timestamp comparison for delays measured in days or longer when calendar accuracy matters.
- Use a free-running clock source rather than a self-resetting timer for high-accuracy tick generation.
- Add a test-mode time scale to shorten commissioning checks.
- Expose elapsed and remaining time to the HMI for operators and maintenance staff.
- Log completion events with timestamps for traceability.
- Protect reset and override functions with access control.
- Never use standard PLC timers for functional safety timing.

**Conclusion**

Cascaded and long duration timers extend a controller's timing capability past the range of a single timer instruction. Cascading sums presets across stages, a timer plus counter multiplies a base interval by a count, and an RTC timestamp comparison measures calendar time without an accumulator range limit. The correct choice depends on whether the application measures powered run time, calendar time, or event counts, on whether the delay must survive power loss, and on the accuracy needed. Platform-specific data type limits, retentive memory settings, and per-scan error accumulation must be verified against the manufacturer's documentation.

**Related Topics**

- On Delay Timers (TON)
- Off Delay Timers (TOF)
- Retentive Timers (RTO / TONR)
- Pulse Timers (TP)
- Up Counters and Down Counters (CTU / CTD)
- System clock bits and cyclic interrupt tasks
- Real-time clock (RTC) access and time synchronization
- Retentive memory configuration and power-cycle behavior
- Run-hour meters and preventive maintenance scheduling
- Scan cycle and task configuration