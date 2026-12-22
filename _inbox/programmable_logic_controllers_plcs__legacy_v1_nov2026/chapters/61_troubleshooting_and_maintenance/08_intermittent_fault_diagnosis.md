## Intermittent Fault Diagnosis


### Overview

An **intermittent fault** is a malfunction that occurs sporadically, with no consistent trigger the technician can reproduce on demand. The machine stops, a sensor drops out, a drive trips, or a communication link blinks off, then everything appears normal when the technician arrives. Intermittent faults are widely regarded as the most time-consuming problems in PLC-controlled systems because the fault is rarely present while someone is looking at it.

The core difficulty is that traditional troubleshooting (measure, compare, replace) assumes the fault is **present** during diagnosis. Intermittent diagnosis therefore shifts the strategy from "find the failed component" to **"capture evidence of the failure when it happens, then correlate it with conditions."**

**Key Points**

- An intermittent fault has a cause that is **deterministic but hidden**: some condition (temperature, vibration, voltage dip, timing, product variation, electrical noise) crosses a threshold and the fault appears. The goal is to identify that condition.
- The most effective tools are **data capture** (latched fault bits, event logs, triggered traces, min/max recording), **pattern analysis** (when, where, how often), and **controlled isolation** (change one variable at a time).
- Replacing parts at random is expensive and often ineffective because the true cause (a loose terminal, a marginal supply, a design timing issue) remains.
- Software capabilities, diagnostic features, and terminology vary by manufacturer, platform, and firmware version. Verify against the documentation for the equipment in use.
- Safety systems must not be bypassed to chase an intermittent trip. If a safety circuit trips intermittently, it is reporting something real until proven otherwise.

### Characteristics and Classification

#### Types of Intermittent Behavior

| Pattern | Description | Typical Suspects |
| --- | --- | --- |
| **Random, no pattern** | Occurs at unpredictable times | Loose connections, marginal components, electrical noise |
| **Periodic** | Repeats at a regular interval (every 10 minutes, every shift change) | Timer-driven processes, scheduled network events, thermal cycling, compressor or heater cycling |
| **Event-correlated** | Occurs when another machine, motor, or process step operates | EMI from a drive or welder, voltage sag from a large load, shared supply, ground potential difference |
| **Condition-correlated** | Occurs with temperature, humidity, product type, or time of day | Thermal drift, condensation, sensor margin, material variation |
| **Position- or motion-correlated** | Occurs at a certain machine position or during movement | Flexing cable damage, connector strain, mechanical interference |
| **Load-correlated** | Occurs only under heavy demand | Undersized supply, voltage drop, weak connection under current, overloaded output |
| **Post-change** | Began after a change (program, parts, firmware, wiring, cleaning) | The change itself, or something disturbed during the change |
| **Single-scan or sub-scan** | Event too short for the program to observe reliably | Signal glitches, contact bounce, noise spikes, race conditions in the logic |

#### Hard Faults vs. Intermittent Faults vs. Latent Faults

| Type | Behavior | Diagnostic Approach |
| --- | --- | --- |
| **Hard fault** | Permanent; present until repaired | Direct measurement and replacement |
| **Intermittent fault** | Appears and disappears | Capture, correlate, isolate |
| **Latent fault** | Exists but has no visible effect until another condition arises (for example, a failed redundant supply, a blown protective device) | Proactive testing, diagnostics, and periodic function checks |

Intermittent faults frequently **progress** into hard faults. A connection that opens occasionally eventually opens permanently. Treating an intermittent fault as a warning has real maintenance value.

### Root Cause Categories

```mermaid
flowchart TD
    A["Intermittent fault"] --> B["Electrical connection"]
    A --> C["Power quality"]
    A --> D["Noise and interference"]
    A --> E["Environmental"]
    A --> F["Mechanical"]
    A --> G["Communications"]
    A --> H["Program and timing"]
    A --> I["Component degradation"]
    B --> B1["Loose or corroded terminal"]
    B --> B2["Broken conductor inside intact insulation"]
    B --> B3["Cold solder joint, worn connector"]
    C --> C1["Voltage sag or dropout"]
    C --> C2["Supply overload or failing capacitor"]
    C --> C3["Ground potential difference"]
    D --> D1["VFD or welder EMI"]
    D --> D2["Inductive load without suppression"]
    D --> D3["Poor shielding or grounding"]
    E --> E1["Temperature extremes"]
    E --> E2["Moisture and condensation"]
    E --> E3["Dust and contamination"]
    F --> F1["Vibration"]
    F --> F2["Cable flexing"]
    F --> F3["Misalignment or wear"]
    G --> G1["Packet loss, link flap"]
    G --> G2["Timeout shorter than recovery time"]
    G --> G3["Duplicate address, loops"]
    H --> H1["Race condition or scan-order issue"]
    H --> H2["Pulse shorter than scan time"]
    H --> H3["Multiple writers to a tag"]
    I --> I1["Aging sensor or relay contacts"]
    I --> I2["Thermal drift"]
    I --> I3["Failing module channel"]
```

#### Most Common Culprits in PLC Systems

| Rank (typical) | Cause | Why It Is Intermittent |
| --- | --- | --- |
| 1 | **Loose or high-resistance connections** | Resistance changes with vibration, temperature, and load |
| 2 | **Damaged cables (especially flexing cables)** | Internal conductors make and break contact as the cable moves |
| 3 | **Marginal or sagging power supply** | Voltage dips only when loads switch on |
| 4 | **Electrical noise (EMI)** | Depends on the operating state of nearby equipment |
| 5 | **Sensors at the edge of their operating margin** | Small changes in gap, temperature, or contamination cross the switching threshold |
| 6 | **Network issues** (link flaps, loops, timeouts) | Triggered by traffic bursts or reconfiguration events |
| 7 | **Program timing and logic issues** | Race conditions or scan-order dependencies that occur only with certain timing |
| 8 | **Environmental effects** | Condensation, heat, and contamination vary with the time of day or season |
| 9 | **Mechanical wear** | Components drift in and out of tolerance |

This ordering reflects widely reported field experience and is a heuristic [Inference]; the actual distribution varies by industry and installation.

### Systematic Methodology

```mermaid
flowchart TD
    A["Intermittent fault reported"] --> B["Step 1: Define and quantify"]
    B --> C["Step 2: Preserve evidence"]
    C --> D["Step 3: Review history and changes"]
    D --> E["Step 4: Instrument the system to capture the event"]
    E --> F["Step 5: Wait for and capture occurrences"]
    F --> G["Step 6: Correlate with conditions"]
    G --> H["Step 7: Form hypotheses and rank"]
    H --> I["Step 8: Test one hypothesis at a time"]
    I --> J{"Fault explained and reproducible?"}
    J -- "No" --> E
    J -- "Yes" --> K["Step 9: Correct the root cause"]
    K --> L["Step 10: Verify over an adequate observation period"]
    L --> M["Step 11: Document and prevent recurrence"]
```

#### Step 1: Define and Quantify the Problem

Replace vague reports ("it keeps stopping") with measurable facts.

| Question | Why It Matters |
| --- | --- |
| What exactly happens (which device, alarm, or symptom)? | Defines the effect to capture |
| How often (per hour, per shift, per week)? | Determines how long monitoring must run |
| How long does it last (milliseconds, seconds, until reset)? | Determines the needed capture resolution |
| Does it self-recover, or require a reset? | Self-recovery suggests a transient condition |
| What time of day, shift, product, or operating mode? | Reveals correlations |
| Which machine step or position? | Points to a sequence or mechanical correlation |
| What else was happening at the time? | Reveals noise sources or load events |
| When did it first appear? | Links to a change |

The **frequency** matters for planning. If a fault occurs on average once per $\bar{T}$ hours, the observation time needed to capture several occurrences scales with it. A rough planning estimate for the probability of capturing at least one event during an observation window $t$ (assuming events are random and independent, which may not hold) is:

$$P(\ge 1\ \text{event}) = 1 - e^{-t/\bar{T}}$$

**Example**

A fault occurs about once every $\bar{T} = 8$ hours on average. To have a 95% chance of capturing at least one occurrence:

$$0.95 = 1 - e^{-t/8} \Rightarrow t = -8 \ln(0.05) \approx 24\ \text{hours}$$

A one-hour monitoring window would give only about $1 - e^{-1/8} \approx 11.7\%$ chance. This shows why short spot checks usually fail and why continuous, automatic capture is needed. Real faults often cluster or follow patterns, so the formula is a planning aid, not a guarantee.

#### Step 2: Preserve Evidence

Evidence disappears when equipment is reset, powered down, or cleared. Before resetting anything:

1. **Photograph** displays, LEDs, and alarm screens.
2. **Record** active alarms and fault codes (drives, PLC, HMI, safety relays, network switches).
3. **Export or copy** the PLC diagnostic buffer, drive fault history, and switch logs.
4. **Note** the time of the fault, machine state, product, and operator actions.
5. **Save** a copy of the current PLC program and configuration for later comparison.

Many devices keep fault histories in volatile memory or in limited-size buffers that overwrite older entries; capture them promptly.

#### Step 3: Review History and Changes

| Source | What to Look For |
| --- | --- |
| Maintenance records | Recent repairs, replaced parts, adjustments |
| Program change logs and version control | Edits near the time the fault began |
| Firmware and configuration changes | Updates to PLC, drives, switches, and devices |
| Production changes | New products, speeds, materials, or recipes |
| Facility changes | New equipment, construction, relocated cables, power work |
| Seasonal or environmental patterns | Heat, humidity, rain, washdown cycles |
| Operator observations | Behaviors and conditions the operators noticed |

A **program compare** between the current program and an earlier known-good version can reveal unintended changes. Comparison tools vary by platform.

#### Step 4: Instrument the System

This is the step that turns an intermittent fault into diagnostic data. Techniques are covered in detail in the next section. The aim is to make the system **record its own state** at the moment of the fault.

#### Step 5: Capture Occurrences

Allow enough time for several occurrences. Do not alter anything else during this period unless necessary, so the data remains comparable.

#### Step 6: Correlate

Look for what was **different** during the failure compared with normal operation (see "Correlation and Pattern Analysis").

#### Step 7: Form and Rank Hypotheses

Rank hypotheses by:

1. **Evidence** (how well each explains the captured data)
2. **Likelihood** (how common this cause is)
3. **Cost and risk of testing** (cheap, safe tests first)

#### Step 8: Test One Hypothesis at a Time

Change a single variable, then observe. Changing several things at once makes it impossible to know which change mattered (and may mask the problem temporarily).

#### Step 9 to 11: Correct, Verify, Document

After correction, **continue monitoring** for a period long enough to be statistically meaningful given the fault frequency (see the planning formula above). An intermittent fault that "disappears" after an hour is not proven fixed.

### Instrumenting the PLC for Fault Capture

The PLC itself is often the best data logger on the machine. A few diagnostic routines make intermittent events visible.

#### 1. Latched Fault Bits and First-Out Indication

An intermittent event that lasts a fraction of a second is easily lost. **Latching** the event until it is manually reset preserves it. **First-out logic** records which fault in a group occurred first, which is usually the root cause because later faults are consequences.

**Example**

```pascal
// Structured Text: latch faults and capture first-out
// Assumes: Fault_Bits is an ARRAY[1..8] OF BOOL of live fault conditions,
//          Latched is an ARRAY[1..8] OF BOOL, FirstOut is an INT (0 = none)

VAR
    i : INT;
    AnyLatched : BOOL;
END_VAR

// Latch each fault condition (set-dominant until reset)
FOR i := 1 TO 8 DO
    IF Fault_Bits[i] THEN
        Latched[i] := TRUE;
    END_IF;
END_FOR;

// Determine whether any fault is already latched
AnyLatched := FALSE;
FOR i := 1 TO 8 DO
    IF Latched[i] THEN
        AnyLatched := TRUE;
    END_IF;
END_FOR;

// Capture the first-out only when no fault was previously latched
IF NOT Any_Latched_Prev THEN
    FOR i := 1 TO 8 DO
        IF Fault_Bits[i] AND FirstOut = 0 THEN
            FirstOut := i;
        END_IF;
    END_FOR;
END_IF;
Any_Latched_Prev := AnyLatched;

// Reset
IF Alarm_Reset THEN
    FOR i := 1 TO 8 DO
        Latched[i] := FALSE;
    END_FOR;
    FirstOut := 0;
END_IF;
```

**Output**

| Condition | Result |
| --- | --- |
| Fault 3 occurs first, then faults 5 and 6 as consequences | `FirstOut = 3`; `Latched[3]`, `Latched[5]`, `Latched[6]` TRUE |
| Reset pressed | All latches and `FirstOut` cleared |

This pattern handles faults that occur simultaneously in the same scan in a simplified way (the lowest index wins), so a real implementation may need scan-order or timestamp consideration. Syntax varies across IEC 61131-3 implementations and ladder-based platforms.

#### 2. Event Counters and Duration Timers

Counting occurrences and measuring duration provides quantitative data for the problem definition.

| Metric | Method | Insight |
| --- | --- | --- |
| Number of occurrences | Counter on rising edge of the fault bit | Frequency, trend over time |
| Event duration | Timer accumulates while the fault is true | Short glitch vs. sustained |
| Time since last occurrence | Timer reset on each event | Periodicity |
| Time between occurrences | Store the value at each event | Pattern detection |
| Count per shift or per product | Counters tied to shift or recipe | Correlation to operating context |

**Example**

```pascal
// Structured Text: count rising edges and record the interval between events
// Assumes: Fault_Live (BOOL), TON_Since (TON for elapsed time), R_TRIG instance Fault_Trig

Fault_Trig(CLK := Fault_Live);          // R_TRIG: Q is TRUE for one scan on rising edge

TON_Since(IN := TRUE, PT := T#24h);     // free-running elapsed timer; reset on event

IF Fault_Trig.Q THEN
    Event_Count      := Event_Count + 1;
    Last_Interval    := TON_Since.ET;   // time since previous event
    Interval_Log[Log_Idx] := TON_Since.ET;
    Log_Idx          := (Log_Idx MOD 20) + 1;   // circular log of last 20 intervals
    TON_Since(IN := FALSE);             // restart the interval timer
END_IF;
```

Timer restart methods and R_TRIG usage differ among platforms; verify the platform's instruction behavior. The timer re-arming above is illustrative: on some platforms, you may need a separate reset instruction or a one-scan delay to restart cleanly.

#### 3. Event Log with Timestamps and Snapshots

When a fault occurs, store a **snapshot** of relevant data: the machine state, step number, speeds, temperatures, analog values, and the state of key inputs and outputs, along with a timestamp.

| Snapshot Content | Why |
| --- | --- |
| Date and time | Correlate with external events and shift data |
| Machine mode and sequence step | Locate the process position |
| Product or recipe ID | Material correlation |
| Key analog values (pressure, temperature, speed, current) | Condition correlation |
| Network connection status | Communication correlation |
| Supply voltage (if measured by an analog input or drive) | Power correlation |
| Drive status and current | Load correlation |
| Active alarms at the time | Cascade analysis |

Many platforms provide built-in data logging, event recording, or alarm history. Others require writing structured data (UDT or struct) into a circular buffer array or to a file, database, or historian.

**Example**

```pascal
// Structured Text: circular snapshot buffer (illustrative)
TYPE FaultSnapshot :
STRUCT
    Timestamp   : DATE_AND_TIME;
    FaultCode   : INT;
    SeqStep     : INT;
    ProductID   : INT;
    Temp_C      : REAL;
    Pressure    : REAL;
    DriveCurrent: REAL;
    SupplyOK    : BOOL;
END_STRUCT
END_TYPE

VAR
    Snap      : ARRAY[1..50] OF FaultSnapshot;
    SnapIdx   : INT := 1;
END_VAR

IF Fault_Trig.Q THEN
    Snap[SnapIdx].Timestamp    := Current_DT;     // from the system clock
    Snap[SnapIdx].FaultCode    := Active_Fault_Code;
    Snap[SnapIdx].SeqStep      := Sequence_Step;
    Snap[SnapIdx].ProductID    := Current_Product;
    Snap[SnapIdx].Temp_C       := Process_Temp;
    Snap[SnapIdx].Pressure     := Line_Pressure;
    Snap[SnapIdx].DriveCurrent := Motor_Current;
    Snap[SnapIdx].SupplyOK     := Supply_24V_OK;
    SnapIdx := (SnapIdx MOD 50) + 1;               // wrap around
END_IF;
```

The buffer holds the last 50 events; older entries are overwritten. If the controller loses power or is downloaded to, volatile data may be lost unless retentive memory or external storage is used [platform-dependent]. Retentive data behavior varies by platform.

#### 4. Pre-Trigger and Post-Trigger Capture (Trace)

A **trace** or **data logging** feature samples values every scan or at a fixed rate into a circular buffer, and freezes when a trigger fires, so you see what happened **before** and **after** the event. This is the most powerful way to see fast intermittent events.

| Parameter | Typical Choice |
| --- | --- |
| Sample rate | Per scan or per task cycle for fast events; slower for thermal or process trends |
| Trigger | Rising or falling edge of the fault bit, an analog threshold, or a combination |
| Pre-trigger | Enough to see the cause leading up to the event (for example, 50% of the buffer) |
| Post-trigger | Enough to see the effects |
| Channels | Suspected inputs, outputs, status bits, and analog values |

For a sampled signal, the sample period needed to resolve an event of duration $t_{event}$ should satisfy:

$$T_s \le \frac{t_{event}}{2}$$

A safer practice is to sample several times within the event duration. Software polling by an engineering workstation has limited and non-deterministic timing, so **controller-resident trace** is generally preferred for fast events. Trace capability, buffer size, and maximum rates depend on the controller and software.

#### 5. Monitoring Signal Quality at the PLC Input

For a pulse to be reliably recognized by the program, its width $t_p$ must exceed the scan time plus the input filter time:

$$t_p > T_{scan} + t_{filter}$$

A sensor glitch shorter than the input filter is rejected by the module and never seen. A glitch longer than the filter but shorter than a scan can be missed by the program if it appears and disappears between input updates (the behavior depends on whether the module latches, uses interrupts, or is read synchronously). This explains why some intermittent faults leave **no trace** in the PLC even though the machine reacted.

Options for catching short events:

| Technique | Use |
| --- | --- |
| Reduce or adjust the input filter (if the module supports it) | Allow shorter pulses to register (but also allows more noise through) |
| Use a high-speed input, interrupt input, or latching input | Capture fast pulses |
| Use a hardware counter | Count events too fast for the scan |
| Capture externally with an oscilloscope or logger | See the signal at the terminal |

#### 6. Heartbeats and Watchdog Counters

A **heartbeat** is a value that increments or toggles periodically in one device and is monitored by another. A frozen heartbeat reveals a stuck or disconnected device even if its data values look plausible (a stale value that is still "good").

| Use | Method |
| --- | --- |
| Detect a frozen device or network link | Monitor the heartbeat for changes within a time window |
| Detect scan-time problems | Compare scan counters with a real-time clock |
| Detect stale data from a remote system | Check data age against a threshold |

#### 7. Scan Time and Controller Diagnostics

Intermittent behavior can come from the controller itself.

| Diagnostic | What It Reveals |
| --- | --- |
| Maximum scan time (watermark) | Occasional long scans from heavy communications, large loops, or interrupts |
| Watchdog or major-fault history | Occasional scan overruns or program faults |
| Communications load | Bursts of traffic slowing the scan |
| Battery or memory status | Retentive memory issues |
| Controller mode changes | Unexpected run/stop transitions |
| Diagnostic buffer | Time-stamped hardware and system events |

### Hardware-Side Monitoring Tools

Not all intermittent faults can be seen from within the PLC. External instruments capture what the PLC cannot.

| Tool | What It Captures | Typical Use |
| --- | --- | --- |
| **Multimeter Min/Max/Average function** | Highest, lowest, and average readings over a period | Supply voltage dips, intermittent opens (resistance) |
| **Data-logging multimeter or voltage recorder** | Time-stamped readings over hours or days | Long-term supply monitoring |
| **Oscilloscope with trigger** | Fast signal glitches, noise, switching transients | Sensor outputs, serial buses, supply ripple |
| **Power quality analyzer** | Sags, swells, harmonics, transients, frequency variation | Supply disturbances, VFD effects |
| **Clamp meter with inrush or logging mode** | Current peaks and trends | Motor starts, overloads |
| **Thermal (infrared) camera** | Hot connections and overheating devices | Loose terminals, overloaded components |
| **Cable tester / TDR** | Cable continuity, length, and faults | Hidden cable damage |
| **Network analyzer / managed switch counters** | CRC errors, link flaps, loss | Communication faults |
| **Vibration meter** | Mechanical vibration levels | Bearing and mounting issues |
| **Temperature and humidity loggers** | Environmental conditions | Condition correlation |
| **Event recorders / sequence-of-events recorders** | Precise timestamped event order across devices | Cascade analysis in larger systems |

#### Using an Oscilloscope or Logger on Discrete Signals

A glitch on a sensor line can be monitored by connecting a scope (with proper probe and safety practice) between the signal and its reference and setting a trigger on a falling edge or on a runt pulse. Scopes with single-shot capture or segmented memory can hold many events. For low-voltage (24 VDC) control wiring, ensure the scope's ground reference does not create a short or ground loop on the circuit; use isolated or differential measurement where appropriate.

#### Measuring Supply Dips

A 24 VDC supply may read normal on a static check yet sag briefly when a contactor or motor starts. A voltage logger or scope with a trigger set slightly below the lowest acceptable voltage (for example, below the lowest voltage guaranteed by the controller's specification) captures such dips. Compare the observed minimum voltage with the device datasheet limits.

For a supply with a total load current $I_{load}$ and a source resistance (including wiring and connections) $R_{src}$, the voltage at the load is:

$$V_{load} = V_{supply} - I_{load} \times R_{src}$$

**Example**

A $24.0\ \text{V}$ supply feeds a load group drawing $6\ \text{A}$ through wiring and connections with a total resistance of $0.15\ \Omega$:

$$V_{load} = 24.0 - 6 \times 0.15 = 23.1\ \text{V}$$

If a loose terminal adds $0.5\ \Omega$ intermittently, $R_{src} = 0.65\ \Omega$ and:

$$V_{load} = 24.0 - 6 \times 0.65 = 20.1\ \text{V}$$

That drop may be low enough to reset a device or drop out a relay with a pickup threshold near 20 V, producing a fault that comes and goes with the connection resistance. This illustrates why a high-resistance connection is both intermittent and load-dependent.

### Correlation and Pattern Analysis

Collecting data is half the work; the other half is finding what distinguishes failures from normal operation.

#### Correlation Checklist

| Dimension | Question | Method |
| --- | --- | --- |
| **Time** | Does it occur at certain times of day or on certain days? | Plot event timestamps on a timeline or histogram |
| **Interval** | Are the gaps between events constant or clustered? | Compare logged intervals |
| **Machine state** | Does it occur in a particular mode or sequence step? | Check the step captured in snapshots |
| **Position** | Does it occur at a certain axis position or cycle angle? | Compare with motion data |
| **Product** | Is it tied to a product, recipe, or material lot? | Check the product ID in snapshots |
| **Temperature and humidity** | Does it follow ambient or process temperature? | Compare logged environmental data |
| **Electrical events** | Does it follow the start of a motor, heater, or welder? | Compare with equipment event logs and power logs |
| **Operator action** | Does it follow a specific action (door open, mode switch)? | Interview and review HMI logs |
| **Network activity** | Does it follow backups, downloads, or scans? | Compare with IT schedules and switch logs |
| **Maintenance events** | Does it follow cleaning, washdown, or adjustment? | Check records |
| **Equipment** | Does it occur on one machine or several? | Compare across identical machines |

#### Interval Analysis

If recorded intervals between events cluster around a fixed value, a periodic cause is likely.

**Example**

| Event | Time | Interval from previous |
| --- | --- | --- |
| 1 | 08:02 | n/a |
| 2 | 08:47 | 45 min |
| 3 | 09:32 | 45 min |
| 4 | 10:18 | 46 min |
| 5 | 11:03 | 45 min |

The roughly constant 45-minute interval suggests a **periodic** source: a timer-driven process, a scheduled task, a cyclic heater or compressor, a network lease renewal, or thermal cycling. The next step is to list every system on the site with a 45-minute cycle. Different intervals suggest different causes; random scatter suggests a mechanical or environmental trigger.

#### Comparing Failure Snapshots with Normal Operation

For each captured event, compare the snapshot with a baseline of normal values.

| Parameter | Normal | At Failure Events | Interpretation |
| --- | --- | --- | --- |
| Supply voltage | 24.0-24.3 V | 21.5 V, 21.8 V, 21.2 V | A consistent voltage dip points to a supply or connection problem |
| Motor current | 12 A | 12 A | Current is not implicated |
| Temperature | 35-40 °C | 36 °C | Temperature is not implicated |
| Active product | Mixed | Product B in all events | Product-related cause (for example, sensor margin or load) |

When one parameter differs consistently between failures and normal operation while others do not, that parameter is a strong lead. Correlation does not prove causation, so confirm with a controlled test.

#### Fault Tree and "Is / Is Not" Analysis

An **Is / Is Not** comparison structures the evidence:

| Dimension | IS (where the fault occurs) | IS NOT (where it could occur but does not) | Distinction |
| --- | --- | --- | --- |
| Which machine | Line 2 | Lines 1 and 3 | Something unique to Line 2 |
| Which device | Sensor 4B | Sensors 4A and 4C | Specific to that sensor, its cable, or its target |
| When | After lunch, afternoon | Morning | Temperature, load, or shift-related |
| Which product | Large boxes | Small boxes | Target size or sensing margin |

The "distinction" column suggests where to look. A fault specific to one device points to that device and its cable and mounting; one that affects all devices on a supply or switch points to the shared element.

### Isolation Techniques

Once evidence points to a region of the system, isolate by **controlled substitution or elimination**.

#### Half-Split Strategy

Divide the suspected path in two, test which half contains the fault, and repeat. For intermittent faults, the "test" is a monitoring period, not a single measurement, so each split takes time. Prioritize splits that are cheap and reversible.

#### Substitution

| Method | Notes |
| --- | --- |
| Swap a suspect cable with a known good one | Change only the cable |
| Swap a suspect sensor with an identical known good unit | Verify the replacement is the same type and settings |
| Move a signal to a spare input channel | Tests whether the module channel is the problem |
| Swap two identical modules or devices (if safe and the configuration allows) | If the fault **follows** the part, the part is faulty; if it stays at the location, the location (wiring, power, environment) is faulty |
| Substitute a temporary power supply | Test whether the supply is marginal |
| Temporarily run a temporary shielded cable | Test whether noise or cable damage is involved |

**Key Points**

- The **"follows the part"** test is very informative: when the fault moves with a swapped component, the component is the cause; when the fault stays in place, look at wiring, supply, environment, or the program.
- Change **one** thing at a time and monitor long enough before drawing a conclusion.
- Record every swap with date and time so the monitoring data can be interpreted.

#### Stress Testing

Gently provoking the fault can make it reproducible. Safety, authorization, and machine state must be controlled.

| Stress | Method | Reveals |
| --- | --- | --- |
| **Mechanical (wiggle test)** | Flex cables and connectors, tap devices and enclosures, while monitoring the signal | Broken conductors, loose terminals, cracked solder joints |
| **Thermal** | Warm a suspect component gently (within limits) or cool it | Temperature-sensitive failures |
| **Load** | Increase load or run multiple loads together | Marginal supply or high-resistance connections |
| **Vibration** | Operate the machine at speeds that excite vibration | Vibration-sensitive connections |
| **Voltage** | Vary supply voltage within safe, specified limits | Components with narrow supply margins |
| **EMI** | Operate suspected noise sources (drive, welder) | Noise susceptibility |
| **Moisture** | Controlled, safe exposure or inspection after washdown | Moisture ingress |

**Cautions**

- Do not wiggle or tap anything near moving machinery, high voltage, hot surfaces, or hazardous energy sources. Apply lockout/tagout where required.
- Do not use heat guns, freeze sprays, or other methods on energized or sensitive electronics unless the manufacturer's guidance and site procedures permit it.
- Do not apply a stress outside the equipment's specified limits.
- Never defeat safety functions for a stress test.

#### Elimination and Simplification

If possible, reduce the system to a simpler configuration that still shows the fault, or run subsets to see which conditions are necessary.

| Approach | Example |
| --- | --- |
| Run the machine in a reduced mode | Disable half the stations and see if the fault persists |
| Disconnect nonessential devices from a shared supply or network | Determine whether another device is responsible |
| Test the device on a bench with the same signals | Separate the device from the installation environment |
| Replicate the fault in simulation (when possible) | Test program timing issues without the hardware |

### Diagnosing Specific Intermittent Fault Categories

#### 1. Loose and High-Resistance Connections

**Signs:** faults correlated with vibration or temperature; heat discoloration; faults appearing under heavier current; fault disappears when terminals are wiggled or tightened.

| Check | Method |
| --- | --- |
| Visual inspection | Discoloration, melted insulation, loose strands, corrosion |
| Terminal torque check | Use a torque screwdriver to the manufacturer's value (with the circuit de-energized) |
| Thermal imaging | Under load, look for hot spots at terminations |
| Voltage drop test | Measure voltage across a connection **under load**; a significant drop across a connection indicates high resistance |
| Resistance measurement | Only on de-energized circuits; low-ohm measurements need a suitable meter |

The voltage drop across a connection is $V_{drop} = I \times R_{contact}$. Even small resistances produce significant voltage and heat at high current. Heat generated at the connection is:

$$P = I^2 R_{contact}$$

For $I = 10\ \text{A}$ and $R_{contact} = 0.2\ \Omega$:

$$P = 10^2 \times 0.2 = 20\ \text{W}$$

At that power, a small terminal becomes hot enough to degrade insulation and worsen the connection, a runaway process that explains why loose connections often fail progressively.

Corrective action includes cleaning, re-terminating, using proper ferrules, retorquing, and replacing damaged terminals. Where spring-clamp or screw terminals are used, follow the manufacturer's conductor preparation and torque instructions.

#### 2. Cable Damage and Flexing Failures

**Signs:** faults correlated with motion or position; signals that change when cables move; damage hidden inside intact jackets.

| Check | Method |
| --- | --- |
| Position-correlated logging | Capture the axis or machine position at fault events |
| Continuity monitoring during movement | Monitor signal or resistance while moving the cable (de-energized for resistance) |
| Visual inspection at bend and clamp points | Kinks, crush marks, jacket wear |
| Cable tester or TDR | Locate breaks |
| Substitution | Replace the section with flex-rated cable |

Use cables rated for continuous flexing in drag chains and robot applications, observe minimum bend radii, and provide strain relief.

#### 3. Power Supply and Power Quality Problems

**Signs:** several unrelated devices misbehave at once; PLC resets or modules drop out; faults correlate with large loads starting; brownout or momentary dropouts.

| Check | Method |
| --- | --- |
| DC supply output under load | Meter with Min/Max or a logger; scope for ripple and dips |
| Supply loading | Compare total load current with the supply rating (and apply a margin) |
| AC input quality | Power quality analyzer: sags, swells, transients |
| Shared supply paths | Check whether sensitive devices share a supply with inductive or high-inrush loads |
| Supply capacity during startup | Inrush from many devices energizing together |
| Connections between the supply and loads | Voltage drops under load |
| Redundant supply modules and diodes | One supply of a redundant pair can fail while the other masks it (a latent fault) |

Consider ride-through: a DC supply has a hold-up time (specified by the manufacturer) during which it keeps its output after input loss. If AC dips exceed the hold-up time, the DC output collapses and devices reset.

#### 4. Electrical Noise and EMI

**Signs:** faults correlate with the operation of VFDs, welders, large contactors, or radio equipment; analog signals jitter; communication errors increase; faults happen at switching moments.

| Mitigation | Description |
| --- | --- |
| Separate power and signal cables | Maintain spacing and cross at right angles |
| Use shielded twisted-pair cable | Correct shield termination per the manufacturer and site standards |
| Proper grounding and bonding | Low-impedance connections between equipment |
| Suppress inductive loads | Flyback diodes for DC coils; RC snubbers or MOVs for AC coils |
| Line reactors, chokes, and filters on drives | Reduce conducted noise |
| Shielded motor cable with 360-degree shield termination | Reduce radiated noise |
| Use fiber optic links for communications in noisy areas | Immune to electrical interference |
| Increase input filter time (carefully) | Reject short noise spikes (but slows response) |
| Debounce in the program | Require the signal to be stable for a short time |

Diagnostic approach: reproduce the correlation by operating the suspected noise source while observing the victim signal with a scope.

#### 5. Sensors at the Margin

**Signs:** fault correlates with product type, temperature, or buildup; sensor LED flickers; dirty environment.

| Check | Method |
| --- | --- |
| Sensing distance margin | Compare the working gap with the rated sensing range and any material reduction factor |
| Signal strength or stability indicator (if available) | Many photoelectric and smart sensors show margin or provide a diagnostic output |
| Contamination | Clean lenses, faces, and reflectors |
| Alignment and mounting | Check for movement or loosened brackets |
| Target variation | Material, color, surface finish, size, speed |
| Temperature effects | Compare with the rated range |

A sensor operating near its switching threshold will chatter. Increasing the margin (closer mounting, a more sensitive model, a different sensing principle) is usually more robust than relying on filtering.

#### 6. Network and Communication Faults

**Signs:** brief communication losses; devices drop and reconnect; HMI data intermittently stale; drive "communication loss" faults.

| Check | Method |
| --- | --- |
| Link flap count and CRC errors | Managed switch port counters, tracked over time |
| PLC diagnostic buffer | Time-stamped connection losses |
| Timeouts versus recovery times | Compare device timeout settings with the time needed for ring or spanning-tree recovery |
| Traffic bursts | Network monitoring; check scheduled backups or scans |
| Duplicate addresses and loops | ARP data, switch logs |
| Power to network devices | Supply dips resetting switches |
| Packet capture with triggering | Capture before and after a drop (with authorization) |

The connection timeout for cyclic I/O is $T_{timeout} = N_{miss} \times T_{update}$. A network disruption longer than this value triggers a fault. A very short timeout (for example, a few consecutive missed packets at a fast update rate) can make the system sensitive to disturbances that last only milliseconds.

#### 7. Program Logic and Timing Issues

Not every intermittent fault is hardware. Software behaviors can produce sporadic effects.

| Issue | Description | Detection |
| --- | --- | --- |
| **Multiple writers (double coil)** | Two logic locations write the same output or tag; the last executed wins on each scan, and behavior changes with conditions | Cross-reference to list all writers |
| **Scan-order dependency** | Logic result depends on the order of execution, so a value is one scan late or early | Review execution order; use consistent patterns |
| **One-shot (edge) handling errors** | Edge detection fails if a pulse is missed or if a one-shot is reused | Review edge instructions and their memory bits |
| **Race condition between tasks** | Interrupt or periodic tasks modify data used by the main task | Use data coherence techniques (atomic copies, buffering) as the platform provides |
| **Uninitialized or retentive variables** | Value persists unexpectedly across restarts or modes | Initialization review |
| **Timer or counter reset conflicts** | Reset and enable conditions overlap | Trace the timer's inputs |
| **Data type and overflow issues** | Counters or math exceeding range, producing sporadic wrap-around | Monitor extremes; check data types |
| **Sampling aliasing** | Sporadic events missed because of the scan or poll interval | Controller-resident trace |
| **Unexpected writes from HMI, SCADA, or other PLCs** | External systems modify tags | Check external tag access; review the HMI and SCADA tag references (not shown in the PLC's cross reference) |
| **Forced values** | A force remains active or is removed unexpectedly | Check force status |
| **Mode transitions** | Run/stop/test mode changes or restarts | Controller event log |
| **Memory or resource exhaustion** | Buffers, arrays, connections, or memory pools fill occasionally | Monitor resource counters |

**Example: Edge Detection Missed by a Short Pulse**

A sensor pulse shorter than the scan can be seen by the input module but not by the program, so the rising-edge instruction never fires. The count appears to "miss" parts occasionally. The fix is to use a high-speed counter input, an interrupt, or a latching input module feature (platform-dependent), or to slow the process so that pulses are long enough.

#### 8. Thermal and Environmental Effects

| Check | Method |
| --- | --- |
| Panel temperature | Temperature logger inside the enclosure over a full day |
| Ventilation and fans | Inspect filters and fans; check airflow |
| Condensation | Inspect for moisture; compare faults with humidity and dew point changes |
| Sunlight or heat sources near devices | Thermal imaging |
| Washdown and dust | Seals, glands, and enclosure ratings |

Temperature-related faults are often correlated with time of day or season. Components such as power supplies, drives, and PLC modules have derating curves; operating near upper limits reduces margin.

#### 9. Component Degradation

Aging relays, electrolytic capacitors, contactor contacts, and sensor elements drift. Intermittent faults can be an early indication.

| Component | Typical Early Signs |
| --- | --- |
| Relay or contactor contacts | Occasional failure to make, chatter, voltage drop across closed contacts |
| Electrolytic capacitors (supplies, drives) | Increased ripple, startup problems, resets under load, bulging |
| Cooling fans | Intermittent overtemperature trips, noise |
| Batteries | Loss of retained data, memory faults |
| Output modules | Occasional loss of output, rising leakage |
| Sensors | Sensitivity drift, noisy output |

Track operating hours and replacement intervals, and trend values where possible.

### Intermittent Fault Diagnostic Workflow Example

**Scenario:** A packaging line stops about 2 to 3 times per shift with a "Conveyor 3 jam" alarm. Operators find no jam, clear the alarm, and restart. Maintenance has replaced the photoeye twice without improvement.

**Step 1: Define.** The alarm appears at unpredictable times, lasts under 1 second at the sensor, and is cleared by a reset. It began about 3 weeks ago.

**Step 2: History.** Three weeks ago, a new product (clear plastic wrap) started running, and a drive on a nearby conveyor was replaced.

**Step 3: Instrument.** The program is modified to log a snapshot on each jam alarm: product ID, conveyor speed, photoeye state, the 24 V supply status, and a timestamp. A scope-based logger is also placed on the photoeye signal.

**Example**

Captured data after one shift:

| Event | Time | Product | Conveyor Speed | Photoeye Signal Behavior (scope) |
| --- | --- | --- | --- | --- |
| 1 | 09:12 | Clear wrap | 100% | Brief dropout while the product passes |
| 2 | 11:40 | Clear wrap | 100% | Brief dropout while the product passes |
| 3 | 13:05 | Clear wrap | 100% | Brief dropout while the product passes |
| (no events with the previous opaque product) |  |  |  |  |

**Step 4: Correlate.** All events occur with the clear product. No correlation with supply voltage (the supply log is stable). The scope shows the photoeye output dropping out briefly when a transparent section passes, producing a pulse that the program interprets as an end of the product followed by a new product start, causing a logic error.

**Step 5: Hypothesis.** The photoelectric sensor's sensing margin is inadequate for clear material, and the logic has no debounce for the dropout.

**Step 6: Test.** The sensor is replaced with a model better suited to clear materials (the datasheet lists transparent-object detection), and a short **off-delay debounce** (tuned from the scope-measured dropout duration, with margin) is added to the logic as a secondary measure.

**Step 7: Verify.** The line runs for several shifts, and the logger shows no further jam alarms with the clear product. The finding and the change are documented, and the sensor selection guideline for transparent products is added to the maintenance notes.

**Conclusion:** The "jam" was not a jam. The cause was an application-margin problem, found through data capture and correlation, not by replacing the same sensor type repeatedly.

### Debounce and Filtering: Treat Symptoms Carefully

Filtering and debounce can stabilize a marginal signal, but they can also **hide** a developing fault or slow a needed response.

| Technique | Benefit | Risk |
| --- | --- | --- |
| Input filter time increase | Rejects short noise pulses | Slows response, can miss legitimate fast signals |
| Program debounce (on-delay or off-delay timers) | Ignores brief chatter | Adds delay; hides underlying cause |
| Hysteresis on analog thresholds | Prevents chatter around a setpoint | Reduces sensitivity |
| Averaging or filtering analog values | Smooths noise | Adds lag, masks transients |
| Latching with timed reset | Holds short events | Can mask the real duration |

**Key Points**

- Filtering is legitimate engineering when the cause is understood (for example, mechanical contact bounce). Using it **before** understanding the cause can mask a worsening problem and delay a proper repair.
- Whenever a filter is added, **keep a counter** of filtered events so that growth in the number of suppressed glitches remains visible.
- Never add filtering or delay to safety functions without following the safety validation process.

### Documentation and Knowledge Capture

Intermittent faults often recur or appear on similar machines. Good records pay off.

| Record | Contents |
| --- | --- |
| **Fault log entry** | Date, symptom, frequency, conditions, evidence captured |
| **Investigation notes** | Hypotheses tested, results, tools used |
| **Root cause** | The identified cause and how it was confirmed |
| **Corrective action** | What was changed (part, program, wiring, settings) |
| **Verification** | Monitoring period and results after the fix |
| **Preventive action** | What was done to prevent recurrence or to detect it earlier |
| **Lessons learned** | Notes for similar equipment and for design standards |

Update drawings, parameter backups, and program archives to reflect any changes.

### Preventive Strategies

| Strategy | Description |
| --- | --- |
| **Build diagnostics into the design** | Include timeouts, proof-of-action checks, wire-break detection, first-out logic, and event logging in standard program templates |
| **Standardize installation practice** | Torque specifications, ferrules, strain relief, shielded cables, cable routing, labeling |
| **Use quality components** | Industrial-rated connectors, flex-rated cables, appropriately rated sensors |
| **Design for margin** | Sensing distances, supply capacity (a typical rule of thumb is $I_{supply} \ge 1.25 \times \sum I_{loads}$), voltage drop, and temperature headroom |
| **Condition monitoring** | Trend supply voltage, temperatures, currents, cycle times, and communication error counters |
| **Scheduled inspections** | Thermal imaging of connections, terminal re-torque checks, cleaning, filter changes |
| **Maintain spare parts** | Critical sensors, cables, and modules for fast substitution |
| **Maintain baselines** | Record normal values (voltages, currents, scan time, network counters) for comparison |
| **Control changes** | Use change management so that new faults can be traced to specific changes |
| **Train technicians** | Teach evidence-based intermittent diagnosis rather than parts swapping |

### Safety Considerations

**Key Points**

- **Never bypass or jumper safety devices** (e-stops, interlocks, light curtains, safety relays, safety PLC inputs) to work around an intermittent trip. Intermittent safety faults can indicate a real hazard, and bypassing removes protection. Follow the manufacturer's procedures and the site's safety process.
- **Apply lockout/tagout** before touching conductors or mechanical parts. The wiggle test and similar techniques require care around energized circuits and moving equipment.
- **Use appropriately rated instruments** and follow electrical safety procedures when monitoring live circuits.
- **Avoid unsafe operation of equipment** to provoke a fault. If a fault could cause injury or damage, reproduce it only under controlled, approved conditions (for example, with the machine in a safe state or on a test setup).
- **Do not leave temporary monitoring wiring or jumpers in place** unreviewed. Remove or properly document and approve any temporary diagnostic equipment.
- **Coordinate with operations** so that production and process risks are understood when instrumentation is installed or conditions are changed.
- Behavior, diagnostics, and best practices differ by manufacturer and model; verify against the official documentation.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Replacing parts without evidence | Wasted time and money; the cause remains | Capture data first |
| Resetting alarms and losing history | Evidence lost | Record and export logs before resetting |
| Monitoring for too short a time | Fault not captured; false confidence | Plan the observation window from the fault frequency |
| Changing several things at once | Cannot identify what worked | Change one variable at a time |
| Declaring success too early | Fault returns | Monitor for several multiples of the typical interval |
| Relying on software polling to catch fast events | Events missed between samples | Use controller-resident trace or external instruments |
| Ignoring the physical layer | Overlooking loose terminals and damaged cables | Inspect connections, cables, and power early |
| Adding filters to hide symptoms | Masks degradation | Keep suppressed-event counters; find the cause |
| Trusting a "good" static measurement | Intermittent conditions are not present during the check | Use Min/Max, logging, and stress testing |
| Not checking external systems (HMI, SCADA, other PLCs) | Missing writers or load from outside the PLC project | Review external tag access and network clients |
| Skipping the change history | Missing an obvious trigger | Review maintenance, program, and production changes |
| Bypassing safety circuits | Serious injury risk | Follow safety procedures; treat safety trips as real |
| Poor documentation | The same fault recurs and is rediagnosed | Record findings and update standards |
| Assuming a single cause | Multiple contributing factors missed | Consider that two marginal conditions can combine to produce a fault |

### Quick Reference: Symptom to Likely Cause and First Action

| Symptom | Likely Causes | First Action |
| --- | --- | --- |
| Random input dropouts | Loose terminal, damaged cable, sensor margin, noise | Latch and log the input; scope the signal; check the connection |
| Several devices fail together | Supply dip, shared ground issue, switch reset | Log supply voltage with Min/Max; check shared elements |
| Fault correlates with motion or position | Cable flexing damage, connector strain | Log position at events; flex-test the cable under controlled conditions |
| Fault correlates with another machine starting | EMI, voltage sag, ground potential difference | Compare event timestamps; scope and power-log |
| Fault at a fixed interval | Timer-driven process, scheduled network task, thermal cycling | Analyze event intervals; list periodic processes |
| Fault with certain products | Sensor margin, load differences | Capture the product ID; check sensor margin |
| Fault with temperature or time of day | Thermal drift, condensation, overheating | Log temperature in the enclosure and at the device |
| Drive or device "communication loss" sporadically | Link flaps, EMI, timeout too short, switch issues | Check switch counters and the diagnostic buffer; compare timeouts with recovery times |
| Count or event missed occasionally | Pulse shorter than scan plus filter, edge detection error | Check pulse width; use a high-speed input or interrupt |
| Output misbehaves occasionally | Multiple writers, forced values, external writes | Cross-reference; check forces and external tag access |
| Controller occasionally faults or resets | Supply dips, scan watchdog, memory or battery problems | Check controller fault log, scan time maximum, supply quality |
| Fault disappears when equipment is touched or moved | Loose connection or cable damage | Inspect and re-terminate; test the cable |

### Best Practices

1. **Treat intermittent faults as data problems:** the goal is to capture the event, not to guess at the cause.
2. **Preserve evidence first,** before resetting, rebooting, or replacing anything.
3. **Quantify** frequency, duration, and conditions to plan the monitoring effort.
4. **Build self-diagnostics into the PLC:** latched faults, first-out, event counters, snapshots, and triggered traces.
5. **Use external instruments** (scope, loggers, power analyzers, thermal imaging) for what the PLC cannot see.
6. **Start with the common causes:** connections, cables, power supplies, noise, sensor margin, and network issues.
7. **Correlate systematically** by time, state, product, position, temperature, and external events.
8. **Isolate with controlled substitution,** and use the "follows the part" test.
9. **Change one variable at a time** and keep a log of each change.
10. **Verify the fix over a long enough period,** based on the fault frequency.
11. **Do not mask symptoms** with filters or delays without understanding the cause and keeping visibility of suppressed events.
12. **Protect safety functions** and follow lockout/tagout and site procedures.
13. **Document root cause and corrective action,** and update standards, spares, and maintenance plans.
14. **Learn from patterns:** recurring intermittent faults across machines point to a design, installation, or maintenance practice that needs improvement.

### Next Steps and Practice

1. Add a latched fault bit, an event counter, and a timestamped snapshot buffer to a training PLC program, then trigger test faults and review the captured data.
2. Configure a controller-resident trace with a pre-trigger and post-trigger, and capture a simulated short input glitch.
3. Use a multimeter's Min/Max function to capture a deliberate supply dip caused by a loaded circuit, then compute the voltage drop across a loosened terminal.
4. Practice a wiggle test on a de-energized training cable while monitoring continuity, then repeat on a low-voltage circuit under safe, supervised conditions.
5. Calculate the observation time required to capture an event with 95% probability for several mean time between events values.
6. Build an Is / Is Not table for a sample case with faults at one station but not at identical stations.
7. Analyze a set of sample event timestamps to detect a periodic pattern.
8. Practice the "follows the part" swap test on a trainer with two identical sensors and a deliberately marginal connection.
9. Write a short procedure for evidence preservation (what to photograph, export, and record) before resetting a faulted machine.
10. Review an existing PLC program for places where debounce was added, and add counters so that suppressed events become visible.

**Related Topics**

- Online Monitoring and Cross Reference Tools
- Using Multimeters and Loop Calibrators
- Diagnosing Sensors and Actuators
- Diagnosing Motors and Drives
- Diagnosing Network Problems
- Data Logging and Trace Configuration
- Power Quality and 24 VDC Supply Troubleshooting
- Grounding, Shielding, and Noise Mitigation
- Oscilloscope Use in Industrial Troubleshooting
- Thermal Imaging for Electrical Maintenance
- Root Cause Analysis Methods (5 Whys, Fishbone, Is/Is Not)
- Alarm Management and First-Out Design
- Predictive Maintenance with PLC Data
- PLC Program Compare and Version Control
- Lockout/Tagout and Electrical Safety