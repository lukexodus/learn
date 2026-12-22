## Alarm Annunciation Sequences

### Overview

An **alarm annunciation sequence** defines how an alarm is presented to the operator and how its presentation changes as the alarm condition and the operator's actions change over time. A sequence specifies the visual indication (flashing or steady, color, symbol), the audible indication (tone, cadence, silence), the required operator actions (acknowledge, reset), and the conditions under which the indication clears.

The concept originates in hard-wired annunciator panels (lamp windows with horn, flasher, and pushbuttons) and is standardized in **ISA-18.1** (Annunciator Sequences and Specifications), which assigns letter-coded sequences such as "A" (automatic reset) and "M" (manual reset). Modern PLC and HMI/SCADA alarm systems follow the ISA-18.2 / IEC 62682 **alarm state model**, which expresses the same ideas in terms of states such as Normal, Unacknowledged, Acknowledged, and Return-to-Normal Unacknowledged.

In a PLC-based system the annunciation sequence is implemented in controller logic, in the HMI alarm server, or in a combination of both. The sequence must be **deterministic, consistent across all alarms of the same type, documented in the alarm philosophy, and tested**. This reference covers the classic ISA-18.1 sequences, the ISA-18.2 state model, audible and visual coding, first-out annunciation, horn and flasher logic, PLC implementation in Structured Text, testing, and pitfalls.

### Foundational Concepts

- **Annunciation**: the presentation of an alarm to the operator by visual, audible, or other means.
- **Alarm acknowledgment**: an operator action that confirms awareness of an alarm. It normally silences the audible signal and changes a flashing indication to steady.
- **Reset**: an action (manual) or condition (automatic) that returns the annunciation to its normal, non-alarm state after the process condition has cleared.
- **Return to normal (RTN)**: the point at which the process condition that caused the alarm is no longer present.
- **Flashing (flash)**: a visual attribute, commonly used to indicate an unacknowledged alarm or an unacknowledged return to normal.
- **Steady (fixed)**: a non-flashing indication, commonly used to indicate an acknowledged, still-active alarm.
- **Audible signal (horn, tone, buzzer)**: a sound used to draw attention to new alarms, usually differentiated by priority.
- **Silence**: an operator action that stops the audible signal without acknowledging the alarm. It is distinct from acknowledgment in some sequences.
- **First-out**: annunciation that identifies the first alarm in a group to occur, indicating the likely initiating cause.
- **Test**: a function that exercises all lamps, flashers, and horns to verify that the annunciator is working.
- **Ringback**: an indication given when an alarm returns to normal while it is still unacknowledged, or when it has been acknowledged and then returns to normal. Whether a ringback is annunciated is defined by the sequence.
- **Annunciator point / alarm point**: a single monitored condition and its associated indication.
- **Latching**: retaining the alarm indication until an operator action resets it, even if the process condition has cleared.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ISA-18.1 (Annunciator Sequences and Specifications) | Defines standard sequences (for example A, M, F1A, F2A, R, and others) for hard-wired annunciators and the letter-coded designations |
| ANSI/ISA-18.2 (2009, revised 2016) | Defines the alarm state model and the requirement that alarm presentation reflect those states |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-101 | HMI design, including color use, redundant coding, and alarm display practices |
| EEMUA 191 | Guidance on alarm presentation, audible signals, and acknowledgment practices |
| IEC 60073 / IEC 60204-1 | Colors and indications for indicator lights and machine controls (relevant to panel-mounted indicators) |
| ISO 11429 (withdrawn) and related guidance | Previously addressed auditory and visual danger signals. Confirm current applicability before citing |

**Note:** Sequence designations, color conventions, and cadence values differ between standards editions, vendors, and sites. Confirm all details against your alarm philosophy and the edition your organization has adopted.

### Elements of an Annunciation Sequence

A sequence is defined by how each of the following elements behaves in each state.

| Element | Typical options |
| --- | --- |
| Visual indication | Off, flashing, steady |
| Flash rate | Slow (about 1 Hz) or fast (about 2 to 3 Hz) |
| Audible indication | Silent, single tone, repeating tone, continuous |
| Acknowledgment | Required or not required, individual or group |
| Reset behavior | Automatic when condition clears, or manual after condition clears |
| Return-to-normal indication | None, flashing return, or audible return |
| First-out behavior | None, or latched first-out with distinct flash pattern |
| Test behavior | Exercises all outputs |

### Basic Sequence Behavior

The simplest meaningful sequence has four stages.

1. **Normal**: no indication.
2. **Alarm unacknowledged**: condition is true, indication flashes, audible sounds.
3. **Alarm acknowledged**: operator acknowledges, indication becomes steady, audible stops.
4. **Return to normal**: condition clears, indication goes out (automatic reset) or requires a reset (manual reset).

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> UnackAlarm : condition true
    UnackAlarm --> AckAlarm : acknowledge
    UnackAlarm --> RTNUnack : condition clears before acknowledge
    AckAlarm --> Normal : condition clears
    RTNUnack --> Normal : acknowledge
```

### ISA-18.1 Standard Sequences

ISA-18.1 defines a family of sequences identified by letter codes. The table summarizes the most commonly encountered ones. The exact lamp and horn behavior, and the full list of designations, should be confirmed in the standard itself.

| Designation | Name | Summary of behavior |
| --- | --- | --- |
| A | Automatic reset | Alarm: flashing and horn. Acknowledge: steady and horn silenced. Return to normal while acknowledged: indication goes out automatically |
| M | Manual reset | Alarm: flashing and horn. Acknowledge: steady. After the condition clears, an operator reset action is required to extinguish the indication |
| R | Ringback | Alarm sequence as in A, but when the condition returns to normal, the indication flashes and a ringback signal is given until acknowledged, after which it goes out |
| F1A, F2A | First-out (several variants) | First alarm in a group flashes in a distinct pattern while subsequent alarms flash differently or are steady. Variants differ in how acknowledgment is handled |
| F3A and similar | First-out with ringback or reset variants | First-out annunciation combined with return-to-normal handling |

The sequence labeled **A** (automatic reset) is the basis of the typical alarm-list behavior on modern HMIs: an alarm appears and blinks, is acknowledged and goes steady, and disappears when the condition clears.

**Note:** The details of the first-out variants, and the legacy designations that include "silence" pushbuttons, differ in important ways. Treat the table above as orientation, and consult ISA-18.1 for the authoritative definitions [Inference, based on commonly cited summaries].

### Sequence A: Automatic Reset

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-label="Sequence A automatic reset timing (svg_diagram)">
<title>Sequence A Automatic Reset Timing (svg_diagram)</title>
<rect width="700" height="380" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Sequence A Automatic Reset Timing (svg_diagram)</text>
<text x="20" y="85" font-family="Arial, sans-serif" font-size="12" fill="#222222">Process condition</text>
<polyline points="150,100 150,100 220,100 220,60 480,60 480,100 670,100" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="20" y="175" font-family="Arial, sans-serif" font-size="12" fill="#222222">Operator ACK</text>
<polyline points="150,190 340,190 340,150 370,150 370,190 670,190" fill="none" stroke="#6aa84f" stroke-width="2.5" />
<text x="20" y="265" font-family="Arial, sans-serif" font-size="12" fill="#222222">Lamp</text>
<polyline points="150,280 220,280 220,240 235,240 235,280 250,280 250,240 265,240 265,280 280,280 280,240 295,240 295,280 310,280 310,240 325,240 325,280 340,280 340,240 480,240 480,280 670,280" fill="none" stroke="#f0ad4e" stroke-width="2.5" />
<text x="20" y="335" font-family="Arial, sans-serif" font-size="12" fill="#222222">Horn</text>
<polyline points="150,350 220,350 220,310 340,310 340,350 670,350" fill="none" stroke="#d9534f" stroke-width="2.5" />
<line x1="220" y1="45" x2="220" y2="360" stroke="#999999" stroke-dasharray="3 3" />
<line x1="340" y1="45" x2="340" y2="360" stroke="#999999" stroke-dasharray="3 3" />
<line x1="480" y1="45" x2="480" y2="360" stroke="#999999" stroke-dasharray="3 3" />
<text x="220" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Alarm</text>
<text x="340" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Acknowledge</text>
<text x="480" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Return to normal</text>
</svg>

Behavior in this sequence:

1. The condition becomes true. The lamp **flashes** and the **horn sounds**.
2. The operator acknowledges. The lamp becomes **steady** and the horn **silences**.
3. The condition clears. The lamp **goes out automatically**.

If the condition clears *before* the operator acknowledges, a pure sequence A (without ringback) typically extinguishes the indication only after acknowledgment, so a short-duration alarm is not lost. Behavior in this edge case differs between implementations, so the alarm philosophy should state it explicitly.

### Sequence M: Manual Reset

The manual reset sequence latches the alarm until an operator explicitly resets it after the condition has cleared. It is used where the operator must be certain that a transient event is not missed, or where the process requires deliberate verification before restart.

1. Alarm: lamp flashing, horn sounding.
2. Acknowledge: lamp steady, horn silenced.
3. Condition clears: lamp remains steady (latched).
4. Reset: lamp goes out, only if the condition is no longer present.

A reset pressed while the condition is still true must **not** clear the indication.

### Sequence R: Ringback

The ringback sequence announces the return to normal.

1. Alarm: lamp flashing (fast), horn sounding.
2. Acknowledge: lamp steady, horn silenced.
3. Condition clears: lamp flashes (usually at a slower rate to differentiate it), and a ringback tone may sound.
4. Acknowledge the return to normal: lamp goes out.

Ringback is useful where the operator should be told that a condition has cleared, for example when a manual action was taken to correct a condition and confirmation is desired. In large alarm systems it adds to the operator workload, so it is normally restricted to selected alarms.

### First-Out Annunciation

In a trip sequence, many alarms follow the initiating event within milliseconds to seconds. The operator needs to know **which one occurred first**. First-out annunciation latches the first alarm in a defined group and presents it differently from the rest.

Typical behavior:

1. The first alarm in the group flashes at a **distinct rate** (for example fast flash) or with a distinct symbol.
2. Subsequent alarms in the same group flash at the normal rate or are steady.
3. Acknowledgment changes the first-out lamp to a steady indication that is still distinguishable (for example a different color or steady-bright).
4. A reset clears the first-out latch after the event has been reviewed and the group has returned to normal.

#### First-Out Resolution

First-out accuracy is limited by the **scan time** of the logic. If two alarms occur within the same scan, the PLC cannot determine their order. Where order matters (for example turbine trips), use I/O modules with **sequence-of-events (SOE)** time-stamping, or dedicated annunciators, and import the time-stamped events into the alarm system.

#### First-Out Design Rules

- Define the group boundaries in the alarm philosophy. A group should correspond to one trip logic or one failure scenario.
- Define a **capture window** if alarms from different events could otherwise be mixed.
- Reset requires that the group conditions have cleared.
- The first-out indication must remain visible after acknowledgment until reset.
- Clearly distinguish the first-out indication by more than color alone.

### The ISA-18.2 Alarm State Model

Modern alarm systems are specified using the ISA-18.2 state model, which is the successor concept to the ISA-18.1 letter sequences. It describes the states in which an alarm can exist and the transitions between them.

| State | Condition | Typical presentation |
| --- | --- | --- |
| Normal | Condition false, no pending acknowledgment | No indication |
| Unacknowledged alarm | Condition true, not acknowledged | Flashing indication, audible |
| Acknowledged alarm | Condition true, acknowledged | Steady indication, no audible |
| Return-to-normal unacknowledged | Condition cleared before acknowledgment | Distinct indication until acknowledged (ringback-like), or retained in list |
| Shelved | Temporarily suppressed by the operator | Listed in a shelved-alarm list |
| Suppressed by design | Automatically suppressed by logic | Listed in a suppressed list |
| Out of service | Removed from service by authorization | Listed in an out-of-service list |

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> UnackAlarm : condition true after delays
    UnackAlarm --> AckAlarm : operator acknowledges
    UnackAlarm --> RTNUnack : condition clears
    AckAlarm --> Normal : condition clears
    RTNUnack --> Normal : operator acknowledges
    RTNUnack --> UnackAlarm : condition true again
    AckAlarm --> UnackAlarm : re-alarm (repeat annunciation, if configured)
    Normal --> Shelved : authorized shelve
    Shelved --> Normal : unshelve and condition false
    Shelved --> UnackAlarm : unshelve and condition true
    Normal --> SuppressedByDesign : suppression logic true
    SuppressedByDesign --> Normal : suppression logic false and condition false
    SuppressedByDesign --> UnackAlarm : suppression logic false and condition true
    Normal --> OutOfService : maintenance authorization
    OutOfService --> Normal : returned to service
```

#### Mapping ISA-18.1 Sequences to the ISA-18.2 Model

| ISA-18.1 style behavior | ISA-18.2 state equivalent |
| --- | --- |
| Flashing lamp with horn | Unacknowledged alarm |
| Steady lamp after acknowledge | Acknowledged alarm |
| Automatic reset | Acknowledged alarm returns directly to Normal on clear |
| Manual reset (latched) | Condition cleared but alarm retained until reset (implemented as a latched state or a latched flag) |
| Ringback | Return-to-normal unacknowledged state |

ISA-18.2 does not require latching or manual reset as a general matter. Where required by the process, latching is added as a configured behavior.

### Presentation Coding

Annunciation uses several channels at once so that no single channel carries all the information.

| Channel | Use | Guidance |
| --- | --- | --- |
| Color | Indicates priority | Colors are defined in the alarm philosophy and ISA-101 practice. Reserve alarm colors for alarms |
| Flash | Indicates need for acknowledgment | Flashing should be reserved for unacknowledged states. Excessive flashing is distracting |
| Shape or symbol | Indicates priority and state | Provides redundancy for color-vision deficiency |
| Text / priority label | Names the alarm and priority | Visible in the alarm list |
| Audible tone | Indicates new alarm and priority | Distinct tones per priority, limited in number |
| Position | Sorting | Highest priority and newest first in the summary |

A common arrangement for visual state coding, shown as an illustration only:

| State | Flash | Fill / symbol emphasis |
| --- | --- | --- |
| Unacknowledged alarm | Flashing | Priority color, bold symbol |
| Acknowledged alarm | Steady | Priority color, standard symbol |
| Return-to-normal unacknowledged | Slow flash or distinct marker | Muted color, return marker |
| Shelved / suppressed / OOS | Not flashing | Distinct neutral symbol in separate list |

Key rules:

- Do not rely on **color alone**. A substantial share of males (roughly 8%) have some form of color-vision deficiency.
- Use flashing **sparingly**. Overuse reduces its effectiveness and increases fatigue.
- Keep the number of distinct audible signals small enough to be learned (commonly one distinct sound per priority level).
- Provide an **audible volume** control within safe limits, but never allow audible alarms to be disabled entirely by the operator without a controlled process.

### Audible Annunciation

#### Audible Patterns by Priority

An illustrative scheme (site-specific, defined in the alarm philosophy):

| Priority | Pattern | Purpose |
| --- | --- | --- |
| High | Fast repeating tone, high pitch, repeats until acknowledged | Immediate attention |
| Medium | Slower repeating or double beep | Prompt attention |
| Low | Single short beep | Awareness |
| Return to normal | Soft single tone or none | Optional confirmation |
| Diagnostic / system | Distinct timbre | Separates system faults from process alarms |

#### Horn Selection Logic

When several alarms are unacknowledged simultaneously, the horn pattern follows the **highest-priority** unacknowledged alarm. When that alarm is acknowledged, the horn pattern steps down to the next-highest priority that remains unacknowledged, or goes silent if none remain.

#### Audible Silence and Acknowledge

- **Acknowledge** changes the state of the alarm and silences its tone.
- **Silence** stops the horn only, without changing alarm states. Some sites provide both. The alarm philosophy should state which is used and how they are logged.
- A **re-sound** feature may repeat the audible for a high-priority alarm that remains unacknowledged for a defined period. Use re-sound carefully, as it adds to operator load.

#### Audible Considerations

- Audible levels should be above ambient noise but below levels that cause startle or hearing risk. Verify in the actual control room.
- Where several operators share a room, audible signals may need to be directed by console to avoid confusion between positions.
- A **pre-alarm tone** or a different sound for newly active alarms during a flood can help the operator keep track of the most recent events [Inference, site-dependent].

### Acknowledgment Models

| Model | Description | Considerations |
| --- | --- | --- |
| Individual acknowledgment | Operator acknowledges one alarm at a time | Encourages awareness. Slower during floods |
| Group acknowledgment | Operator acknowledges all alarms in a group or on a display | Faster, but risks acknowledging unseen alarms |
| Global acknowledge | One button acknowledges all alarms | Generally discouraged for process alarms, because it defeats the purpose of acknowledgment |
| Acknowledge with window restriction | Only alarms that are currently visible on the screen are acknowledged | Reduces the chance of acknowledging unseen alarms |
| Remote acknowledge | Acknowledge from a different console | Needs a defined policy so an alarm is not acknowledged by someone who cannot act on it |

ISA-18.2 requires that acknowledgment be a **deliberate** operator action, and that bulk acknowledgment features be controlled. The alarm philosophy should define permitted models, which alarms may be acknowledged in groups, and which require individual acknowledgment (commonly the highest-priority and highly managed alarms).

#### Acknowledgment Rules

- The acknowledgment must be **recorded** with a timestamp and operator identifier.
- Acknowledging an alarm that is **no longer active** moves it from Return-to-Normal Unacknowledged to Normal.
- An alarm that **re-activates** after acknowledgment normally re-enters the Unacknowledged state and re-annunciates. Some sites count it as a new occurrence.
- An alarm acknowledged while the condition is active must **not** clear when the operator acknowledges. Acknowledgment confirms awareness; it does not remove the problem.

### Repeat Annunciation (Re-Alarm)

Some systems re-annunciate an acknowledged alarm that remains active after a defined time, to prevent a standing alarm from being forgotten.

- Re-alarm applies to selected alarms, normally high-priority ones.
- The interval is defined in the philosophy (for example every 15 minutes).
- Re-alarm adds to operator load and can itself become a nuisance, so it should be used selectively.

The next re-alarm time is:

$$t_{next} = t_{ack} + n \cdot T_{repeat}$$

where $t_{ack}$ is the acknowledgment time, $T_{repeat}$ is the repeat interval, and $n = 1, 2, 3, \dots$ counts the repeats since acknowledgment.

### Flash Generation

A flasher is a periodic Boolean signal used to drive blinking indications. In a PLC it is typically generated with a pair of timers or a system clock bit.

For a flash with an on-time $T_{on}$ and off-time $T_{off}$, the frequency and duty cycle are:

$$f = \frac{1}{T_{on} + T_{off}},\qquad \text{duty} = \frac{T_{on}}{T_{on} + T_{off}}$$

**Example:** $T_{on} = 250$ ms and $T_{off} = 250$ ms gives:

$$f = \frac{1}{0.5\ \text{s}} = 2\ \text{Hz},\qquad \text{duty} = 50\%$$

Slow flash (about 1 Hz) and fast flash (about 2 Hz) are commonly used as two distinct patterns. These numbers are conventional starting points, not requirements [Inference].

**Important:** A single common flash signal should drive all flashing indications so that all lamps blink in synchrony. Independent per-alarm flashers produce a chaotic display.

### PLC Implementation

The following IEC 61131-3 Structured Text examples are vendor-neutral patterns. Syntax details vary between platforms, so adapt to your environment.

#### Data Types

```st
TYPE E_AlmState :
(
    Normal         := 0,
    UnackAlarm     := 1,
    AckAlarm       := 2,
    RTNUnack       := 3
) INT;
END_TYPE

TYPE E_AlmSeq :
(
    SeqA := 0,    // automatic reset
    SeqM := 1,    // manual reset (latched)
    SeqR := 2     // ringback
) INT;
END_TYPE

TYPE E_AlmPriority :
(
    Low    := 1,
    Medium := 2,
    High   := 3
) INT;
END_TYPE
```

#### Common Flasher and Horn Pattern Generator

```st
FUNCTION_BLOCK FB_FlashGen
VAR_INPUT
    SlowOn   : TIME := T#500ms;
    SlowOff  : TIME := T#500ms;
    FastOn   : TIME := T#250ms;
    FastOff  : TIME := T#250ms;
END_VAR
VAR_OUTPUT
    SlowFlash : BOOL;
    FastFlash : BOOL;
END_VAR
VAR
    tSlowOn   : TON;
    tSlowOff  : TON;
    tFastOn   : TON;
    tFastOff  : TON;
END_VAR

// Slow flasher: two cascaded on-delay timers form an oscillator
tSlowOff(IN := NOT tSlowOn.Q, PT := SlowOff);
tSlowOn(IN := tSlowOff.Q, PT := SlowOn);
SlowFlash := tSlowOn.Q;

// Fast flasher
tFastOff(IN := NOT tFastOn.Q, PT := FastOff);
tFastOn(IN := tFastOff.Q, PT := FastOn);
FastFlash := tFastOn.Q;
```

Notes:

- Resolution is limited by the task period. A 250 ms phase is not reliably generated in a 500 ms task.
- Many platforms provide system clock bits (for example 1 Hz or 2 Hz memory bits). Using those is simpler where available, and names differ between platforms.
- Instantiate **one** `FB_FlashGen` per controller or per HMI group and distribute its outputs.

#### Per-Alarm Sequence Block

This block implements sequences A, M, and R with acknowledgment, reset, first-out interaction, and ISA-18.2-style states.

```st
FUNCTION_BLOCK FB_Annunciator
VAR_INPUT
    Cond        : BOOL;          // alarm condition after delays, suppression, and shelving
    Seq         : E_AlmSeq;      // configured sequence
    Ack         : BOOL;          // acknowledge command (level or edge, edge-detected inside)
    Reset       : BOOL;          // manual reset command (sequence M)
    Test        : BOOL;          // lamp test
    SlowFlash   : BOOL;          // common flasher
    FastFlash   : BOOL;          // common flasher
END_VAR
VAR_OUTPUT
    State       : E_AlmState;
    Lamp        : BOOL;          // visual output
    NeedsHorn   : BOOL;          // TRUE while an unacknowledged alarm or ringback exists
    Latched     : BOOL;          // TRUE if held by manual reset sequence
END_VAR
VAR
    rtCond      : R_TRIG;
    rtAck       : R_TRIG;
    rtReset     : R_TRIG;
    condPrev    : BOOL;
END_VAR

rtCond(CLK := Cond);
rtAck(CLK := Ack);
rtReset(CLK := Reset);

CASE State OF

    E_AlmState.Normal:
        IF rtCond.Q THEN
            State := E_AlmState.UnackAlarm;
        END_IF;

    E_AlmState.UnackAlarm:
        IF rtAck.Q THEN
            State := E_AlmState.AckAlarm;
        ELSIF NOT Cond THEN
            // Condition cleared before the operator acknowledged
            IF Seq = E_AlmSeq.SeqA THEN
                // Hold in RTNUnack so a short alarm is never lost
                State := E_AlmState.RTNUnack;
            ELSIF Seq = E_AlmSeq.SeqM THEN
                // Remain latched, still needs acknowledgment and reset
                State := E_AlmState.UnackAlarm;
                Latched := TRUE;
            ELSIF Seq = E_AlmSeq.SeqR THEN
                State := E_AlmState.RTNUnack;
            END_IF;
        END_IF;

    E_AlmState.AckAlarm:
        IF Cond THEN
            ;   // remain acknowledged while the condition persists
        ELSE
            IF Seq = E_AlmSeq.SeqA THEN
                State := E_AlmState.Normal;
            ELSIF Seq = E_AlmSeq.SeqM THEN
                Latched := TRUE;    // stays steady until manual reset
            ELSIF Seq = E_AlmSeq.SeqR THEN
                State := E_AlmState.RTNUnack;
            END_IF;
        END_IF;

    E_AlmState.RTNUnack:
        IF Cond THEN
            State := E_AlmState.UnackAlarm;   // re-activated
        ELSIF rtAck.Q THEN
            State := E_AlmState.Normal;
        END_IF;

END_CASE;

// Manual reset for sequence M: only when the condition is clear and the alarm acknowledged
IF Latched AND rtReset.Q AND NOT Cond AND (State = E_AlmState.AckAlarm) THEN
    Latched := FALSE;
    State   := E_AlmState.Normal;
END_IF;

// Output mapping
CASE State OF
    E_AlmState.Normal:
        Lamp      := FALSE;
        NeedsHorn := FALSE;
    E_AlmState.UnackAlarm:
        Lamp      := FastFlash;
        NeedsHorn := TRUE;
    E_AlmState.AckAlarm:
        Lamp      := TRUE;
        NeedsHorn := FALSE;
    E_AlmState.RTNUnack:
        Lamp      := SlowFlash;
        NeedsHorn := (Seq = E_AlmSeq.SeqR);    // ringback tone only for sequence R
END_CASE;

// Lamp test overrides the lamp output only. It does not change the logical state.
IF Test THEN
    Lamp := TRUE;
END_IF;
```

Implementation notes:

- In sequence M, an alarm that clears while still unacknowledged remains in `UnackAlarm` with `Latched := TRUE`, so the operator still receives the full acknowledge-then-reset path. The `Cond` check on `UnackAlarm` is evaluated every scan, so the latch flag is set once the condition drops.
- The `Ack` input should be an **edge-triggered** command mapped from a single deliberate HMI action. A level-held acknowledge would silently acknowledge every future alarm.
- If the HMI is the authoritative alarm server, the same state model is implemented there, and the PLC supplies only the condition and timestamps. Avoid maintaining two independent state machines for the same alarm, because they will diverge.
- Retentive storage of `State` determines behavior after a controller restart. Many sites prefer that annunciation states re-initialize from the live condition on start, so that an alarm still true at start-up re-annunciates as unacknowledged [Inference, site-dependent].

#### Horn Priority Selection and Silence

```st
FUNCTION_BLOCK FB_HornControl
VAR_INPUT
    UnackHigh   : BOOL;          // any unacknowledged High alarm
    UnackMed    : BOOL;          // any unacknowledged Medium alarm
    UnackLow    : BOOL;          // any unacknowledged Low alarm
    RTNTone     : BOOL;          // any ringback pending
    SilenceCmd  : BOOL;          // operator silence command
    SlowFlash   : BOOL;
    FastFlash   : BOOL;
    HornTest    : BOOL;
END_VAR
VAR_OUTPUT
    HornOut     : BOOL;          // physical or logical horn output
    ToneSelect  : INT;           // 0 silent, 1 single beep, 2 slow pulse, 3 fast pulse, 4 ringback
END_VAR
VAR
    rtSilence   : R_TRIG;
    silenced    : BOOL;
    prevTone    : INT;
    rtLowNew    : R_TRIG;
END_VAR

rtSilence(CLK := SilenceCmd);

// Determine the highest-priority pending signal
IF UnackHigh THEN
    ToneSelect := 3;
ELSIF UnackMed THEN
    ToneSelect := 2;
ELSIF UnackLow THEN
    ToneSelect := 1;
ELSIF RTNTone THEN
    ToneSelect := 4;
ELSE
    ToneSelect := 0;
END_IF;

// Silence applies to the tone currently sounding. A higher-priority tone re-sounds.
IF rtSilence.Q THEN
    silenced := TRUE;
END_IF;
IF (ToneSelect > prevTone) OR (ToneSelect = 0) THEN
    silenced := FALSE;
END_IF;
prevTone := ToneSelect;

// Output pattern
IF silenced THEN
    HornOut := FALSE;
ELSE
    CASE ToneSelect OF
        3: HornOut := FastFlash;
        2: HornOut := SlowFlash;
        1: HornOut := TRUE;
        4: HornOut := SlowFlash AND FastFlash;   // short, distinct pulse pattern
        ELSE HornOut := FALSE;
    END_CASE;
END_IF;

IF HornTest THEN
    HornOut := TRUE;
END_IF;
```

Notes:

- The ordering of `ToneSelect` values is used for the "new higher-priority alarm re-sounds" rule. The numeric ordering must match the priority order. The ringback value (4) is intentionally given its own value, so it must be handled explicitly if it should rank below Low in priority. Adjust the logic to your philosophy.
- The ringback pattern using `SlowFlash AND FastFlash` is only a placeholder for a distinct pulse pattern. Real systems use a dedicated tone or sound file on the HMI.
- A physical horn on a PLC output should be driven by a relay or module suitable for the load. A modern system commonly sends `ToneSelect` to the HMI, which plays the corresponding sound.

#### Aggregation of Unacknowledged Counts by Priority

```st
PROGRAM PRG_AnnunciatorSummary
VAR CONSTANT
    N : INT := 8;
END_VAR
VAR
    fbFlash  : FB_FlashGen;
    fbHorn   : FB_HornControl;
    aAnn     : ARRAY[1..N] OF FB_Annunciator;
    aCond    : ARRAY[1..N] OF BOOL;
    aSeq     : ARRAY[1..N] OF E_AlmSeq;
    aPrio    : ARRAY[1..N] OF E_AlmPriority;
    aAck     : ARRAY[1..N] OF BOOL;
    aReset   : ARRAY[1..N] OF BOOL;
    lampTest : BOOL;
    silence  : BOOL;
    i        : INT;
    uH, uM, uL, rtn : BOOL;
END_VAR

fbFlash();

uH := FALSE; uM := FALSE; uL := FALSE; rtn := FALSE;

FOR i := 1 TO N DO
    aAnn[i](Cond := aCond[i], Seq := aSeq[i], Ack := aAck[i], Reset := aReset[i],
            Test := lampTest, SlowFlash := fbFlash.SlowFlash, FastFlash := fbFlash.FastFlash);

    IF aAnn[i].State = E_AlmState.UnackAlarm THEN
        CASE aPrio[i] OF
            E_AlmPriority.High:   uH := TRUE;
            E_AlmPriority.Medium: uM := TRUE;
            E_AlmPriority.Low:    uL := TRUE;
        END_CASE;
    ELSIF aAnn[i].State = E_AlmState.RTNUnack AND aSeq[i] = E_AlmSeq.SeqR THEN
        rtn := TRUE;
    END_IF;
END_FOR;

fbHorn(UnackHigh := uH, UnackMed := uM, UnackLow := uL, RTNTone := rtn,
       SilenceCmd := silence, SlowFlash := fbFlash.SlowFlash, FastFlash := fbFlash.FastFlash,
       HornTest := lampTest);
```

#### First-Out Group Block

```st
FUNCTION_BLOCK FB_FirstOutGroup
VAR_INPUT
    Cond      : ARRAY[0..7] OF BOOL;   // conditions of the group members
    Ack       : BOOL;                  // acknowledge for the group
    Reset     : BOOL;                  // reset, honored only when all members are clear
    FastFlash : BOOL;
    SlowFlash : BOOL;
END_VAR
VAR_OUTPUT
    FirstIdx  : INT := -1;             // -1 means no first-out captured
    FirstLamp : ARRAY[0..7] OF BOOL;   // lamp for the first-out member
    OtherLamp : ARRAY[0..7] OF BOOL;   // lamp for subsequent members
END_VAR
VAR
    i         : INT;
    anyCond   : BOOL;
    locked    : BOOL;
    acked     : BOOL;
    rtAck     : R_TRIG;
    rtRst     : R_TRIG;
    seen      : ARRAY[0..7] OF BOOL;   // member has been active since capture
END_VAR

rtAck(CLK := Ack);
rtRst(CLK := Reset);

anyCond := FALSE;
FOR i := 0 TO 7 DO
    IF Cond[i] THEN anyCond := TRUE; END_IF;
END_FOR;

// Capture the first member. If several are active in the same scan, the lowest
// index wins and the true order cannot be resolved at this scan resolution.
IF NOT locked AND anyCond THEN
    FOR i := 0 TO 7 DO
        IF Cond[i] AND FirstIdx = -1 THEN
            FirstIdx := i;
        END_IF;
    END_FOR;
    locked := TRUE;
    acked  := FALSE;
END_IF;

IF locked THEN
    FOR i := 0 TO 7 DO
        IF Cond[i] THEN seen[i] := TRUE; END_IF;
    END_FOR;
    IF rtAck.Q THEN acked := TRUE; END_IF;

    // Reset only when all conditions have cleared
    IF rtRst.Q AND NOT anyCond THEN
        locked   := FALSE;
        FirstIdx := -1;
        acked    := FALSE;
        FOR i := 0 TO 7 DO seen[i] := FALSE; END_FOR;
    END_IF;
END_IF;

// Lamp outputs
FOR i := 0 TO 7 DO
    FirstLamp[i] := FALSE;
    OtherLamp[i] := FALSE;
    IF locked AND seen[i] THEN
        IF i = FirstIdx THEN
            // first-out: fast flash until acknowledged, then steady
            IF acked THEN FirstLamp[i] := TRUE; ELSE FirstLamp[i] := FastFlash; END_IF;
        ELSE
            // subsequent: slow flash until acknowledged, then steady
            IF acked THEN OtherLamp[i] := Cond[i]; ELSE OtherLamp[i] := SlowFlash; END_IF;
        END_IF;
    END_IF;
END_FOR;
```

The first-out lamp remains lit after acknowledgment until a successful reset. The reset is honored only when every member condition has cleared. Group definitions, latch timing, and the handling of simultaneous alarms differ between sites, so adapt them to the philosophy.

#### Lamp Test

The lamp test must exercise every indication and the horn without changing the logical alarm state and without generating alarm events. In the blocks above, `Test` overrides only the output. A real system should also verify that the test cannot mask a genuine alarm display during the test, and that the test auto-times out if the button is held or stuck.

```st
FUNCTION_BLOCK FB_LampTestTimeout
VAR_INPUT
    TestBtn   : BOOL;
    MaxTime   : TIME := T#10s;
END_VAR
VAR_OUTPUT
    TestActive : BOOL;
END_VAR
VAR
    tonMax : TON;
END_VAR

tonMax(IN := TestBtn, PT := MaxTime);
TestActive := TestBtn AND NOT tonMax.Q;
```

### Worked Example

A boiler feedwater system has three related alarms in one first-out group: `LALL-501` (drum level very low), `PAL-502` (feed pump discharge pressure low), and `FAL-503` (feed flow low). A pump trip causes all three. The group uses sequence A for individual lamps and first-out annunciation for the group. Priorities are High, Medium, and Medium respectively.

**Scenario timeline (scan period 100 ms):**

| Time | Event | State and annunciation |
| --- | --- | --- |
| T+0.0 s | Pump trip. `PAL-502` goes true | Captured as first-out. Lamp fast flash. High-priority tone not active (Medium) so medium tone sounds |
| T+0.3 s | `FAL-503` goes true | Subsequent member. Lamp slow flash. Medium tone continues |
| T+4.0 s | `LALL-501` goes true | Subsequent member. High priority. Horn changes to the High pattern |
| T+6.0 s | Operator acknowledges `LALL-501` | Lamp steady. High tone steps down to Medium (two Medium alarms still unacknowledged) |
| T+8.0 s | Operator acknowledges the group (`PAL-502`, `FAL-503`) | Lamps steady. First-out lamp remains lit. Horn silent |
| T+120 s | Pump restarted, `FAL-503` clears | `FAL-503` returns to Normal automatically (sequence A) |
| T+130 s | `PAL-502` clears, `LALL-501` clears later at T+150 s | Individual lamps extinguish on clear |
| T+155 s | Operator presses first-out reset | All group conditions clear, so first-out latch resets and the first-out lamp extinguishes |

**Output**

Final annunciator states and flags during the sequence:

| Time | `PAL-502` | `FAL-503` | `LALL-501` | First-out index | Horn |
| --- | --- | --- | --- | --- | --- |
| T+0.0 s | UnackAlarm (fast flash) | Normal | Normal | `PAL-502` | Medium pattern |
| T+0.3 s | UnackAlarm | UnackAlarm (slow flash) | Normal | `PAL-502` | Medium pattern |
| T+4.0 s | UnackAlarm | UnackAlarm | UnackAlarm | `PAL-502` | High pattern |
| T+6.0 s | UnackAlarm | UnackAlarm | AckAlarm | `PAL-502` | Medium pattern |
| T+8.0 s | AckAlarm (steady first-out) | AckAlarm | AckAlarm | `PAL-502` | Silent |
| T+155 s | Normal | Normal | Normal | none | Silent |

The operator can see at a glance that the pump discharge pressure alarm occurred first. Note that the order shown depends on scan resolution. If the underlying event order matters, SOE time-stamping at the I/O level should be used.

### Annunciation During Special Conditions

| Condition | Recommended handling |
| --- | --- |
| Controller restart | Re-evaluate all conditions. Alarms active at start-up annunciate as unacknowledged, with a defined start-up inhibit for non-critical alarms if the philosophy allows |
| Operator log-in or console hand-over | Pending unacknowledged alarms remain unacknowledged. Do not auto-acknowledge on log-in |
| Communication loss between PLC and HMI | HMI shows a clear communication-failure indication. Alarms already in the PLC retain their states, and the HMI resynchronizes on reconnection |
| Time change (daylight saving, clock sync) | Alarm records use a consistent time base such as UTC to avoid ordering errors |
| Alarm flood | Keep priority-ordered presentation. Do not auto-acknowledge or automatically drop alarms. Optionally use a controlled reduced display |
| Redundant controller switchover | Annunciation state should transfer, or re-initialize safely so no unacknowledged alarm is silently lost |
| Shelved, suppressed, or out-of-service alarms | Presented in separate lists, with re-annunciation when they return and the condition is active |

### Hard-Wired Annunciator Considerations

Some plants retain hard-wired annunciators or use them for safety-related indications independent of the PLC.

- Hard-wired annunciators implement ISA-18.1 sequences in dedicated hardware, with their own flasher, horn, and pushbuttons for acknowledge, reset, and test.
- When the PLC drives annunciator windows, provide **dry contacts or discrete outputs** per point, and decide whether the PLC or the annunciator performs sequence logic. Avoid doing both.
- An annunciator that is independent of the control system retains its function if the controller fails. This is a design choice, driven by risk assessment, for the most critical indications.
- Power-supply and wiring faults on annunciators should themselves generate an indication.
- Test the horn and lamp circuits periodically. The built-in test function exists for this purpose.

### Verification and Testing

- **Sequence tests**: for each configured sequence (A, M, R), step through alarm, acknowledge, clear, and reset, and compare the lamp, horn, and state against the specification.
- **Edge-case tests**: condition clears before acknowledgment, condition re-activates after acknowledgment, reset pressed while the condition is true, acknowledge pressed while the condition is false.
- **Priority tests**: with several unacknowledged alarms of different priorities, confirm that the horn follows the highest priority, steps down on acknowledgment, and re-sounds for a new higher-priority alarm.
- **Silence tests**: confirm that silence stops only the audible and does not change the alarm state, and that a new alarm re-sounds the horn.
- **First-out tests**: inject two alarms in the correct and reversed orders, and confirm capture of the right first-out and that reset requires all conditions to be clear.
- **Flasher synchronization**: confirm all lamps blink in phase.
- **Lamp and horn test**: confirm every output exercises, and the logical alarm states are unchanged.
- **Restart and failover tests**: verify behavior after a controller restart, a download, an HMI reconnect, and a redundant switchover.
- **Load tests**: apply a flood of alarms and confirm the annunciation logic and HMI keep up without dropping or misordering events.
- **Acknowledgment logging**: confirm that each acknowledgment, reset, and silence is recorded with a time and operator identifier.
- **Documentation**: record results in the commissioning or validation documentation.

### Common Pitfalls

- **Acknowledgment treated as a fix**: the alarm clears from the list on acknowledgment even though the condition persists, hiding an active problem.
- **Global acknowledge**: a single button acknowledges every alarm, destroying the value of acknowledgment as a deliberate action.
- **Level-triggered acknowledge**: a held or stuck acknowledge input silently acknowledges all subsequent alarms.
- **Independent flashers per alarm**: lamps blink out of phase and the display appears chaotic.
- **Overuse of flashing and ringback**: too many flashing or ringback indications increase workload and reduce their meaning.
- **Color-only distinction**: priorities or states that cannot be told apart without color vision.
- **Horn not following priority**: a Low alarm masks a High alarm because the audible pattern is not selected by priority.
- **Silence that acknowledges**: silencing the horn changes alarm states and hides unacknowledged alarms.
- **Lost short alarms**: an alarm that clears before acknowledgment disappears without a record.
- **Reset that clears an active condition**: manual reset honored while the process condition is still true.
- **First-out reset too early**: the latch clears before the group has returned to normal, losing the initiating-cause information.
- **First-out at scan resolution only**: relying on scan-order for sequences where millisecond resolution is needed.
- **Duplicated state machines**: the PLC and HMI each maintain annunciation states that disagree.
- **Retentive states after restart**: acknowledged states retained across a restart so a still-active alarm is not re-annunciated.
- **Auto-acknowledge on log-in or hand-over**: pending alarms disappear without operator awareness.
- **Lamp test that masks real alarms or has no timeout**: a stuck test input hides genuine annunciation.
- **Inconsistent time bases**: controller and HMI clocks differ, misordering events and corrupting first-out analysis.
- **Undocumented sequences**: sequences chosen alarm by alarm without a philosophy-defined standard.

### Management of Change

- The assignment of a sequence, the first-out grouping, the audible pattern, and the acknowledgment model are part of the alarm configuration and are subject to the site's management of change process.
- Changes affecting Safety, Environmental, or Quality class alarms normally require additional review.
- Record the justification, the approver, and the date in the master alarm database.
- After a change, repeat the relevant sequence tests.
- Keep the master alarm database as the single authoritative source, and periodically reconcile the controller and HMI configuration against it.

### Platform Notes

Behavior and features differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (ALMD / ALMA, FactoryTalk Alarms and Events)**: the alarm instructions and alarm servers implement acknowledge, return-to-normal acknowledgment, and related states. Which acknowledgment and return-to-normal options are available, and how they map to ISA-18.2 states, is version-dependent [Unverified]. Consult the product documentation.
- **Siemens (TIA Portal / WinCC)**: alarm classes define whether an alarm requires acknowledgment and how it is displayed, and the HMI alarm view implements the visual behavior. The set of classes and the available acknowledgment options vary between WinCC variants [Unverified].
- **CODESYS-based controllers**: the Alarm Manager supports alarm classes with acknowledgment behavior. Flasher and horn logic is often implemented in the application. Features depend on the runtime and licensing.
- **Hard-wired annunciators and safety-related panels**: follow the manufacturer's sequence configuration (commonly selectable ISA-18.1 sequences) and the site safety procedures.
- **General rule**: use the native alarm state model of the HMI/SCADA platform where it satisfies the philosophy, and implement controller-side logic only for functions that must run independently of the HMI. Maintain one authoritative annunciation state per alarm.

**Key Points**

- An **annunciation sequence** specifies the visual, audible, acknowledgment, reset, and return-to-normal behavior of an alarm over time.
- **ISA-18.1** defines letter-coded sequences such as **A** (automatic reset), **M** (manual reset), **R** (ringback), and first-out variants. **ISA-18.2** expresses the same behavior as an alarm state model (Normal, Unacknowledged, Acknowledged, Return-to-Normal Unacknowledged).
- **Acknowledgment** confirms awareness and silences the tone. It does not clear an active condition, and it must be a deliberate, logged operator action.
- The horn follows the **highest-priority unacknowledged** alarm, steps down as alarms are acknowledged, and re-sounds for new higher-priority alarms.
- **Silence** and **acknowledge** are different operations. Do not let silence change alarm states.
- **First-out** identifies the initiating alarm in a group. Its resolution is limited by scan time, so use SOE time-stamping where order matters.
- Use one common flasher so lamps blink in phase, reserve flashing for states that need action, and never rely on color alone.
- Avoid global acknowledge, level-triggered acknowledge, and duplicated state machines in the PLC and HMI.
- Test the edge cases, restart and failover behavior, and priority logic, and manage all configuration changes under management of change.

**Conclusion**

Alarm annunciation sequences determine how reliably an operator notices, understands, and responds to abnormal conditions. A well-designed sequence is simple, consistent, and explicit about every state: what the lamp and horn do when the alarm appears, when it is acknowledged, when the condition clears, and when it is reset. Whether implemented with classic ISA-18.1 sequences on hard-wired panels or with the ISA-18.2 state model in a PLC and HMI, the same principles apply: deliberate acknowledgment, priority-driven audible signals, restrained use of flashing, first-out information for trips, a single authoritative state machine per alarm, and thorough testing of edge cases. Done well, annunciation focuses operator attention on what matters most when it matters most.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm priority and classification
- Alarm limits, deadbands, and delays
- Alarm shelving and suppression
- Alarm floods and nuisance alarms
- First-out and consequential alarm design
- Sequence-of-events (SOE) recording and time synchronization
- HMI alarm summary and ISA-101 presentation
- Audible alarm design and control-room acoustics
- Hard-wired annunciator specification and ISA-18.1 sequences
- Alarm logging, historian integration, and audit trail design
- Management of change for alarm configuration