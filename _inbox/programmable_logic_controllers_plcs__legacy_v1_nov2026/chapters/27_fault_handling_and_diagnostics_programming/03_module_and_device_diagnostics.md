## Module and Device Diagnostics


### Prerequisites

Module and device diagnostics builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping and diagnostics. |
| **I/O module** | A hardware unit that exchanges signals between the controller and field devices. Examples are digital input, digital output, analog input, analog output, and specialty modules (counters, temperature, communication). |
| **Channel** | One individual signal point on an I/O module (for example, input 3 of an 8-point input module). |
| **Field device** | A sensor, actuator, drive, valve terminal, or instrument connected to the system, either wired to a module or networked on a fieldbus. |
| **Fieldbus / industrial network** | A digital communication network that links the controller to remote I/O and intelligent devices (for example, PROFINET, EtherNet/IP, EtherCAT, Modbus, PROFIBUS, IO-Link). |
| **Connection** | A defined communication relationship between the controller and a remote device or module, which is monitored for health. |
| **Fault** | A condition in which the controller, a module, or a connected device does not behave as designed. |
| **Major / minor fault** | A *major* fault stops controller execution by default and drives outputs to their fault state. A *minor* fault is recorded while execution continues. |
| **Safe state** | A defined output condition that the process can tolerate when control is lost or degraded. |
| **Signal quality** | A flag or value attached to a signal that states whether it can be trusted (good, uncertain, bad). |
| **Diagnostic** | Information that describes the health of a component, such as a status bit, a code, a text, or a timestamp. |

If any of these terms is unfamiliar, review it first. Diagnostics is the practice of *detecting, locating, and reporting* abnormal conditions, and that is not meaningful without I/O modules, channels, connections, and the fault classification concepts above.

### Concrete Starting Example

A conveyor line has a 16-channel analog input module that reads product weights. One morning, the weights from channel 5 jump between 0 and full scale. The line rejects good product, and operators lose trust in the scale.

Without diagnostics, the program only sees a number that is wrong. Three very different causes are possible:

- A **broken wire** on channel 5 (the signal floats).
- A **failed sensor** that outputs a fixed or erratic value.
- A **module problem** or **lost field power** affecting several channels.

With diagnostics, the module reports a **wire-break diagnostic on channel 5 only**, the module status is healthy, and the field supply is present. The program marks channel 5 as bad quality, substitutes the last good value for a short time, raises a maintenance alarm that names the channel, and a technician goes straight to the wiring of that one sensor.

This is the central idea of the topic. **Diagnostics converts "something is wrong" into "this specific component has this specific problem", and the program uses that information to protect the process and speed up repair.** The rest of the material builds the vocabulary, data sources, programming patterns, and cautions for doing this well.

### Why Diagnostics Matter

| Benefit | Explanation |
| --- | --- |
| **Faster repair** | Locating a fault to a channel or device cuts troubleshooting time, often the largest part of downtime. |
| **Process protection** | Bad data is recognized and handled before it drives actuators. |
| **Predictable degradation** | The program can run a degraded mode instead of failing suddenly. |
| **Early warning** | Some diagnostics (drifting values, marginal communication quality, low power supply voltage) appear before a failure. |
| **Accountability** | Logged diagnostics show when and in what order things happened. |

**Key Points**

- A control system that cannot tell a failed sensor from a real process value will act on bad data.
- Diagnostic information is only valuable if the **program reads it and responds**. Data that sits unused in a status area has no effect.
- Diagnostics add detection, but they do not make a standard controller a safety system. Safety functions use certified safety hardware.

### Diagnostic Hierarchy

Diagnostics exist at several levels, from the whole system down to one channel. A useful mental model is a tree.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img">
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Diagnostic Hierarchy (svg_diagram)</text>
<rect x="330" y="50" width="240" height="44" fill="#4e79a7" />
<text x="450" y="77" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#ffffff">1. Controller / system</text>
<line x1="450" y1="94" x2="450" y2="120" stroke="#333333" stroke-width="2" />
<rect x="330" y="120" width="240" height="44" fill="#59a14f" />
<text x="450" y="147" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">2. Network / connection</text>
<line x1="450" y1="164" x2="450" y2="190" stroke="#333333" stroke-width="2" />
<rect x="330" y="190" width="240" height="44" fill="#edc948" />
<text x="450" y="217" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">3. Station / rack / device</text>
<line x1="450" y1="234" x2="450" y2="260" stroke="#333333" stroke-width="2" />
<rect x="330" y="260" width="240" height="44" fill="#f28e2b" />
<text x="450" y="287" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">4. Module</text>
<line x1="450" y1="304" x2="450" y2="330" stroke="#333333" stroke-width="2" />
<rect x="330" y="330" width="240" height="44" fill="#e15759" />
<text x="450" y="357" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#ffffff">5. Channel / field signal</text>
<text x="600" y="77" font-family="sans-serif" font-size="12" fill="#111111">CPU state, power, memory, battery</text>
<text x="600" y="147" font-family="sans-serif" font-size="12" fill="#111111">Link up/down, cycle time, packet loss</text>
<text x="600" y="217" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="translate(70,0)">Device online, device error codes</text>
<text x="600" y="287" font-family="sans-serif" font-size="12" fill="#111111">Module OK, wrong module, supply fault</text>
<text x="600" y="357" font-family="sans-serif" font-size="12" fill="#111111">Wire break, short, over/under range</text>
<text x="40" y="77" font-family="sans-serif" font-size="12" fill="#111111">Broadest scope</text>
<text x="40" y="357" font-family="sans-serif" font-size="12" fill="#111111">Narrowest scope</text>
</svg>

**Key Points**

- Always diagnose **top-down**: confirm the network and device are healthy before concluding that a channel has a problem.
- A fault at a higher level often **explains many alarms** at lower levels. A lost network connection makes every module behind it appear failed. Report the cause, not the flood of consequences.

### Sources of Diagnostic Information

#### Module Diagnostics

Modules report their health in several ways. The exact content depends on the module type and vendor.

| Diagnostic | Meaning | Typical modules |
| --- | --- | --- |
| **Module OK / fault** | Overall health of the module | All |
| **Wrong or missing module** | Installed hardware does not match the configuration | All |
| **Wire break (open circuit)** | A field wire is disconnected or a loop is open | Analog inputs (4–20 mA), digital inputs with monitoring, RTD and thermocouple inputs |
| **Short circuit** | A field wire is shorted or overloaded | Digital outputs, sensor supplies |
| **Overload / over-current** | Output current exceeds its limit | Digital and analog outputs |
| **Over-range / under-range** | Measured value is outside the valid range | Analog inputs |
| **Sensor or load supply fault** | Field power is missing or out of tolerance | Modules with separate field supply |
| **Over-temperature** | Module internal temperature too high | Output modules, power modules |
| **Parameter error** | The module's configuration is invalid | Configurable modules |
| **Calibration or reference error** | Internal reference or calibration is out of tolerance | Analog and temperature modules |
| **Communication error with backplane** | Module and the controller bus disagree | All |
| **Firmware / hardware fault** | Internal module failure | All |

[Unverified] Which of these diagnostics a given module supports, how they are enabled, and how they are presented differ by vendor, module family, and firmware version. Confirm them in the module's documentation and configuration tool.

#### Device Diagnostics (Networked Devices)

Intelligent field devices such as drives, valve terminals, and instruments often provide their own diagnostics over the network.

| Diagnostic | Meaning |
| --- | --- |
| **Device online / offline** | Whether the connection is alive |
| **Device status word** | Compact summary of device state (ready, running, fault, warning) |
| **Device fault or error code** | Specific failure, often with a manufacturer code table |
| **Warnings** | Condition that has not yet caused a stop (over-temperature warning, maintenance due) |
| **Identification data** | Model, serial number, firmware version |
| **Process data quality** | Whether the cyclic data is valid |
| **Maintenance indicators** | Operating hours, switching cycle counters, wear estimates |

#### Network and Connection Diagnostics

| Diagnostic | Meaning |
| --- | --- |
| **Link status** | Whether the physical link is up |
| **Connection state** | Established, timed out, or refused |
| **Cycle and update time** | Actual versus configured data exchange period |
| **Packet loss / retries** | Count of failed or repeated transmissions, indicating poor link quality |
| **Port statistics** | Error counters on switches and device ports |
| **Topology information** | Which device is connected to which port |
| **Timeouts and watchdog expirations** | A device stopped sending or receiving in time |

**Key Points**

- Network diagnostics often give **early warnings** (rising error counts, retries) before a connection is lost.
- Topology data helps to locate a break in a ring or line structure.

#### Controller System Diagnostics

| Diagnostic | Meaning |
| --- | --- |
| **Controller mode and fault status** | Run, Stop, major or minor fault flags |
| **Power supply and battery status** | Voltage health, backup battery low |
| **Memory and storage status** | Memory errors, card faults |
| **Task statistics** | Scan time, overruns, watchdog state |
| **Temperature and fan status** | Internal environment |

### How Diagnostic Data Reaches the Program

| Access method | Description | Notes |
| --- | --- | --- |
| **Diagnostic bits in the I/O image** | Status or diagnostic bits mapped alongside the process data | Fast and simple. Costs I/O image space. |
| **Module or device status structures** | System-provided data structures the program reads | Detailed, platform-specific naming. |
| **Diagnostic alarms / interrupts** | The module raises an event that triggers a handler or event task | Immediate. Arrives with "incoming" and "outgoing" event states. |
| **Function blocks / instructions to read diagnostics** | A call retrieves a diagnostic record on demand | Flexible. Can take several scans to complete. |
| **Diagnostic buffer / event log** | A chronological record of events | Good for history. Finite size. |
| **Network management protocols** | Standard protocols (for example, SNMP or a web interface) expose switch and device data | Useful for network health. Usually read by a slower task or a separate system. |
| **Acyclic communication** | On-demand reading of device parameters and diagnostics outside the cyclic data | Does not load the cyclic exchange, but is not deterministic. |

[Unverified] The names and mechanisms differ across vendors. For example, some platforms deliver channel diagnostics as events that call an organization block, while others expose them as members of a module status structure. Check the target platform's documentation.

**Key Points**

- **Cyclic** diagnostic data (bits in the I/O image) is cheap to read every scan.
- **Acyclic** diagnostic reads are asynchronous, so the program must handle the "busy" and "done" phases and must not assume the result is available in the same scan.
- Diagnostic events can arrive in bursts. Design the receiving logic to tolerate that.

### Event-Style Diagnostics: Incoming and Outgoing

Many platforms signal a diagnostic as an **event with a state**:

| Event state | Meaning |
| --- | --- |
| **Incoming (appears)** | The problem has just started |
| **Outgoing (disappears)** | The problem has just ended |

A program that responds only to "incoming" and never to "outgoing" will keep a fault latched forever. A program that responds only to the current state may miss a brief event.

**Recommended approach**

1. **Latch** the incoming event so brief faults are not lost.
2. Track the **present state** separately, so the program knows whether the condition still exists.
3. Require an **acknowledge** and a **reset** from an operator, and allow the reset to clear the latch **only when the present state is healthy**.

```iecst
// Per-channel diagnostic handling (conceptual structure)
// bDiagActive : present state (TRUE while the problem exists)
// bDiagLatch  : latched indication (stays TRUE until reset)

IF bDiagIncoming THEN
    bDiagActive := TRUE;
    bDiagLatch  := TRUE;
    IF NOT bFirstSeen THEN
        dtFirstSeen := GetDateTime();   // placeholder for platform time function
        bFirstSeen  := TRUE;
    END_IF
END_IF

IF bDiagOutgoing THEN
    bDiagActive := FALSE;
END_IF

// Reset only allowed when the condition is gone
IF bResetRequest AND NOT bDiagActive THEN
    bDiagLatch  := FALSE;
    bFirstSeen  := FALSE;
END_IF
```

### Signal Quality Pattern

The single most useful practice in diagnostics programming is to carry a **quality indication** with every important signal and to base control decisions on quality, not only on the value.

#### Quality States

| State | Meaning | Typical use of the value |
| --- | --- | --- |
| **Good** | All diagnostics healthy, value in range | Use normally |
| **Uncertain** | Marginal condition (for example, near range limit, minor warning) | Use with caution, raise a warning |
| **Bad** | Known problem (wire break, module fault, connection lost) | Do not use for control, apply fallback |

#### Evaluating Quality

```iecst
// Analog input quality evaluation
bModuleOk      := bModuleStatusOk AND bConnectionOk;
bChannelOk     := NOT bWireBreak AND NOT bShortCircuit AND NOT bSupplyFault;
bInRange       := (iRaw >= C_RAW_MIN) AND (iRaw <= C_RAW_MAX);
bNearLimit     := (iRaw < C_RAW_MIN + C_RAW_MARGIN) OR (iRaw > C_RAW_MAX - C_RAW_MARGIN);

IF bModuleOk AND bChannelOk AND bInRange THEN
    IF bNearLimit THEN
        eQuality := E_QUALITY_UNCERTAIN;
    ELSE
        eQuality := E_QUALITY_GOOD;
    END_IF
ELSE
    eQuality := E_QUALITY_BAD;
END_IF
```

#### Responding to Bad Quality

A common strategy is a **bounded substitution** followed by a defined fault state.

```iecst
CASE eQuality OF
    E_QUALITY_GOOD, E_QUALITY_UNCERTAIN:
        rProcessValue := REAL_FROM_RAW(iRaw);      // placeholder scaling
        rLastGood     := rProcessValue;
        tBadHold(IN := FALSE);
        bSignalFault  := FALSE;

    E_QUALITY_BAD:
        tBadHold(IN := TRUE, PT := T#500ms);
        rProcessValue := rLastGood;                // short hold of the last good value
        IF tBadHold.Q THEN
            bSignalFault  := TRUE;                 // escalate after the hold time
            rProcessValue := C_SAFE_VALUE;         // defined fallback
        END_IF
END_CASE
```

**Key Points**

- Holding the last good value is acceptable only for a **short, defined time** and only when the process can tolerate it. Indefinite holding is dangerous because the process may be changing while the program is using stale data.
- Choose the fallback (hold, default value, switch to manual, controlled stop) from the process hazard analysis.
- Evaluate quality **in one place** and let all later logic use the quality result, so the decision is consistent.

### Analog Input Diagnostics in Detail

Analog signals are the most diagnosable and the most commonly misread.

#### 4–20 mA Live-Zero Principle

A 4–20 mA loop uses 4 mA for the bottom of the range, not 0 mA. A reading well below 4 mA indicates a **wire break or a failed transmitter**, as opposed to a valid low process value.

| Loop current | Interpretation |
| --- | --- |
| About 4 mA to 20 mA | Valid measurement range |
| Slightly below 4 mA or above 20 mA | Under-range or over-range (sensor limit or fault), often used by transmitters to signal a fault |
| Near 0 mA | Typical of a wire break or loss of loop power |

[Unverified] Specific thresholds (for example, the NAMUR NE43 levels often cited for fault signaling) and the raw count values that a module reports for under-range and over-range differ by module and configuration. Confirm the numeric ranges and diagnostic behavior in the module documentation.

#### Raw Count Range Check

Many analog modules deliver an integer raw value with defined nominal and over-range limits. For a module in which the nominal range maps to a raw span, the program can check the raw value before scaling.

**Scaling relationship**

$$\text{Value} = \text{Min} + \frac{\text{Raw} - \text{Raw}_{\min}}{\text{Raw}_{\max} - \text{Raw}_{\min}} \cdot (\text{Max} - \text{Min})$$

**Example:** a 4–20 mA transmitter measures 0 to 10 bar. The module maps 4 mA to raw 0 and 20 mA to raw 27648 (a common nominal span on some platforms, [Unverified] and module-dependent). A raw reading of 13824 gives:

$$\text{Value} = 0 + \frac{13824 - 0}{27648 - 0} \cdot (10 - 0) = 5.0 \text{ bar}$$

A raw value far below 0 would indicate a wire break or under-range condition. Check the range **before** scaling, and base the quality decision on that check plus the module's own channel diagnostics.

#### Additional Analog Plausibility Checks

| Check | Method | Detects |
| --- | --- | --- |
| **Rate of change limit** | Compare the change per scan to a maximum plausible rate | Spikes, intermittent contacts, noise |
| **Frozen value detection** | Value does not change at all for a long time, though the process is active | Stuck sensor, frozen communication data |
| **Cross-check** | Compare against a redundant or related signal | Drift, single-sensor failure |
| **Deviation from model** | Compare against an expected value computed from other process data | Gradual faults |

```iecst
// Rate-of-change plausibility check
rDelta := ABS(rProcessValue - rPrevValue);
IF rDelta > C_MAX_STEP_PER_SCAN THEN
    udiSpikeCount := udiSpikeCount + 1;
    bUncertain    := TRUE;
END_IF
rPrevValue := rProcessValue;
```

### Digital Input and Output Diagnostics

| Condition | Typical detection | Response |
| --- | --- | --- |
| **Wire break on a monitored input** | Module channel diagnostic | Signal quality bad, alarm |
| **Short circuit on sensor supply** | Module supply diagnostic | Alarm, check the wiring and sensor |
| **Output short circuit or overload** | Module output diagnostic | Alarm, the module may switch the channel off |
| **Output not following command** | Compare commanded state to a feedback signal | Actuator or wiring fault alarm |
| **Stuck input** | Input never changes when the process should change it | Plausibility alarm |
| **Chattering input** | Rapid toggling | Debounce, sensor or wiring check |

#### Command-Feedback Monitoring

For an actuator with a position or run feedback, compare the command to the feedback after an allowed travel time.

```iecst
// Valve command/feedback monitoring
tTravel(IN := (bValveCmd <> bValveFeedbackOpen), PT := T#3s);
bValveFault := tTravel.Q;       // command and feedback disagree for longer than 3 s
```

**Key Points**

- Feedback monitoring detects faults that **module diagnostics cannot see**, such as a stuck valve or a failed contactor. Module diagnostics usually only see the electrical interface.
- Choose the allowed travel time from the real actuator timing, with margin.

### Device and Network Connection Monitoring

#### Connection Health

Every remote module or device should have a monitored connection with a clear state.

| State | Meaning | Program behavior |
| --- | --- | --- |
| **Connected, data valid** | Normal | Use process data |
| **Connected, device fault** | Link is up but the device reports a fault | Use the device's fault code, apply the application response |
| **Connecting / starting** | Link is being established | Treat data as not valid |
| **Lost / timed out** | No communication | Mark all data from the device as bad quality, apply the output fault state |
| **Wrong device** | Identity does not match configuration | Refuse to use the device |

#### Heartbeat Monitoring

When a protocol does not provide a reliable liveness indication, add an application **heartbeat**: the device (or a partner controller) increments a counter, and the receiver checks that it keeps changing.

```iecst
// Heartbeat monitoring (receiver side, runs every scan)
udiScans := udiScans + 1;
IF udiRemoteBeat <> udiBeatSeen THEN
    udiBeatSeen := udiRemoteBeat;
    udiScans    := 0;                  // counter changed: remote is alive
END_IF
bRemoteStale := (udiScans > C_STALE_SCANS);    // example: 500 scans at 10 ms = 5 s
```

**Notes**

- Use a **changing counter** rather than a fixed bit. A fixed bit that is stuck at TRUE (a frozen data image) would look healthy.
- Choose the timeout from the update period of the partner, with margin for jitter.

#### Handling Reconnection

When a lost device reconnects, do not immediately resume full operation.

1. Confirm the device identity and state.
2. Wait for the data to be valid for a short **stabilization time**.
3. Re-initialize any state that was lost (for example, parameters written at startup).
4. Require an operator reset for severe losses.
5. Bound the number of automatic re-enable attempts.

### Configuring the Controller's Reaction

Whether a module or device loss stops the controller is usually a **configuration decision**.

| Role of the module or device | Typical configuration |
| --- | --- |
| **Critical to safe operation** (process cannot continue without it) | Loss causes a controller major fault, or a program-driven controlled stop |
| **Important, with a degraded mode** | Loss is a minor fault. The program applies a defined degraded mode and alarm |
| **Optional equipment** (may be removed or powered down) | Loss is reported only as an application status |

Also set, for each output module:

| Setting | Purpose |
| --- | --- |
| **Output fault state** | What outputs do when the controller faults or the connection is lost (off, hold, defined value) |
| **Output fault-state timeout** | Some platforms allow a delay before the fault state is applied. [Unverified] Availability varies. |
| **Diagnostics enabled per channel** | Many modules only report wire-break and similar diagnostics if enabled in the configuration |

**Key Points**

- **Enable** the diagnostics you plan to use. On many platforms, channel diagnostics are off by default or must be activated for each channel.
- Match the output fault state to the process safe state, using the hazard analysis.
- Document the classification of every module and device.

### Diagnostic Alarm Design

A raw flood of diagnostic bits does not help an operator. Design the presentation.

#### Alarm Content

A useful diagnostic alarm answers:

| Question | Example |
| --- | --- |
| **What** failed? | "Wire break" |
| **Where**? | "Analog module 3, channel 5, tank T-101 level transmitter" |
| **When**? | Timestamp |
| **How severe**? | Severity level |
| **What to do**? | "Check wiring at terminal X5-3 and transmitter supply" |

#### Severity Levels

| Level | Name | Example | Response |
| --- | --- | --- | --- |
| 0 | Information | Device firmware version read | Log only |
| 1 | Warning | Network error counter rising, power supply voltage low | HMI notification, maintenance planning |
| 2 | Minor fault | Non-critical sensor bad | Alarm, degraded operation |
| 3 | Major process fault | Critical device lost | Controlled shutdown |
| 4 | Critical | Controller major fault | Controller stops, outputs to fault state |

[Inference] This scale is a design convention, and it is not defined by IEC 61131-3. Organizations may use their own.

#### Alarm Suppression and Grouping

| Technique | Purpose |
| --- | --- |
| **Root-cause suppression** | When a network connection is lost, suppress the alarms of every module behind it and show one "connection lost" alarm |
| **Grouping** | Combine related channel alarms into one module alarm with detail on request |
| **Delay (on-delay filtering)** | Require a condition to persist for a short time before alarming, to avoid nuisance alarms from brief disturbances |
| **Shelving** | Allow temporary, authorized suppression of a known faulty signal, with a time limit and a record |
| **Rate limiting** | Prevent a chattering diagnostic from flooding the alarm list |

**Key Points**

- **Never suppress silently.** Every suppression must be visible and logged.
- Suppression of consequential alarms must **not** hide the root cause.

### Diagnostic Data Architecture

A scalable design uses a **uniform diagnostic structure** for every monitored item, instead of ad hoc logic for each device.

```iecst
TYPE ST_DiagItem :
STRUCT
    sName        : STRING[40];     // human-readable name, e.g. 'AI Module 3 Ch5 T-101 Level'
    eQuality     : E_Quality;      // good, uncertain, bad
    bActive      : BOOL;           // present condition
    bLatched     : BOOL;           // latched until reset
    udiCode      : UDINT;          // vendor or application fault code
    eSeverity    : E_Severity;     // 0 to 4
    dtFirstSeen  : DATE_AND_TIME;  // time of first occurrence
    udiCount     : UDINT;          // occurrence counter
    bSuppressed  : BOOL;           // shelved by an authorized user
END_STRUCT
END_TYPE
```

**Benefits**

| Benefit | Explanation |
| --- | --- |
| **Consistency** | Every item behaves the same way and is presented the same way |
| **Scalability** | Add an item by instantiating the structure and mapping its source |
| **Central handling** | One routine can scan the array to build the alarm list, the first-out record, and summary flags |
| **Testability** | One tested function block handles every item |

**Summary flags** derived from the array let the HMI show a single "any diagnostic active" indicator and drill down.

```iecst
// Scan all items (bounded loop, constant limit)
bAnyActive := FALSE;
bAnyLatched := FALSE;
FOR i := 1 TO C_NUM_ITEMS DO
    IF aDiag[i].bActive    THEN bAnyActive  := TRUE; END_IF
    IF aDiag[i].bLatched   THEN bAnyLatched := TRUE; END_IF
END_FOR
```

### Diagnostic Processing Flow

```mermaid
flowchart TD
    A["Read diagnostic sources<br/>(I/O image bits, status structures, events)"] --> B["Evaluate signal quality<br/>(module, connection, channel, range)"]
    B --> C{"Quality good?"}
    C -- "Yes" --> D["Use value normally"]
    C -- "No" --> E["Apply bounded fallback<br/>(hold, substitute, degraded mode)"]
    E --> F{"Condition persists<br/>beyond hold time?"}
    F -- "No" --> D
    F -- "Yes" --> G["Escalate: set fault, controlled stop,<br/>or safe state as designed"]
    B --> H["Latch event, capture first-out,<br/>timestamp, increment counter"]
    H --> I["Group and suppress consequential alarms,<br/>raise alarm with location and action"]
    I --> J["Operator acknowledge and reset<br/>(only when condition is gone)"]
    J --> K["Write history to log"]
```

### Worked Example: Diagnostics for a Packaging Line Remote I/O Station

**Scenario:** a packaging line has a remote I/O station connected over an industrial network. The station contains a 16-channel digital input module, a 16-channel digital output module, and a 4-channel analog input module (4–20 mA) for weighing. The requirements are:

1. Loss of the network connection to the station must cause a controlled stop of the line, not a controller stop.
2. A wire break on a weigh channel must switch that channel to bad quality, hold the last value for 500 ms, then trigger a controlled stop.
3. A short circuit on a digital output must alarm with the output's address and name.
4. Alarms caused by the lost connection must be grouped under one root-cause alarm.
5. All diagnostics must record a first-out event with a timestamp.

**Step 1: Classify each condition**

| Condition | Source | Level | Response |
| --- | --- | --- | --- |
| Station connection lost | Connection status | 3 | Root-cause alarm, controlled stop, outputs to configured fault state |
| Analog channel wire break | Channel diagnostic | 2, then 3 after 500 ms | Quality bad, short hold, controlled stop |
| Digital output short circuit | Channel diagnostic | 2 | Alarm with address and name, channel may switch off |
| Sensor supply fault | Module diagnostic | 2 | Alarm, affected inputs marked uncertain or bad |
| Network error counter rising | Network statistics | 1 | Warning, maintenance planning |

**Step 2: Configure the platform**

| Item | Setting |
| --- | --- |
| Station connection loss | Does **not** cause a controller major fault (program handles it) |
| Output module fault state | Outputs **off** (de-energized, the safe state for this line) |
| Analog channel diagnostics | Wire-break and over/under-range diagnostics **enabled** for all four channels |
| Digital output diagnostics | Short-circuit diagnostics **enabled** |

**Step 3: Program the handling**

```iecst
// ---- Station connection monitoring ----
bStationOk := bConnectionEstablished AND bStationIdentityOk;

// ---- Root-cause grouping ----
IF NOT bStationOk THEN
    aDiag[C_IDX_STATION].bActive := TRUE;
    // suppress consequential alarms of modules behind this station
    bSuppressStationChildren := TRUE;
ELSE
    aDiag[C_IDX_STATION].bActive := FALSE;
    bSuppressStationChildren := FALSE;
END_IF

// ---- Analog channel quality (repeat per channel) ----
bAiOk := bStationOk AND NOT bAiWireBreak AND (iAiRaw >= C_RAW_MIN) AND (iAiRaw <= C_RAW_MAX);

tAiBad(IN := NOT bAiOk, PT := T#500ms);
IF bAiOk THEN
    rWeight   := (INT_TO_REAL(iAiRaw) / 27648.0) * rFullScale;  // placeholder scaling
    rLastGood := rWeight;
ELSE
    rWeight   := rLastGood;                                     // short hold
END_IF

IF tAiBad.Q THEN
    bRequestControlledStop := TRUE;                             // escalate
END_IF

// ---- Alarm publication (child alarms suppressed under root cause) ----
aDiag[C_IDX_AI1].bActive := NOT bAiOk AND NOT bSuppressStationChildren;
```

**Step 4: Verify on a test system**

| Test | Expected result |
| --- | --- |
| Unplug the network cable to the station | One root-cause alarm. Controlled stop. Child alarms suppressed. Controller stays in Run. |
| Disconnect one weigh transmitter wire | Channel quality bad. Value held 500 ms. Then controlled stop and alarm naming the channel. |
| Short an output channel on the bench | Output diagnostic alarm with address and name |
| Reconnect the network | Station re-identified, data stable for a set time, operator reset required before restart |
| Cause two faults in sequence | First-out record keeps the earlier one |

**Output**



```
Station link lost:   1 root alarm, controlled stop, controller Run
Weigh wire break:    quality bad -> hold 500 ms -> controlled stop
Output short:        channel alarm with name and address
First-out:           earliest fault preserved with timestamp
```

**Conclusion:** the design detects faults at the narrowest level possible, avoids alarm floods through root-cause grouping, bounds substitution time, and reserves the controller's own stop for unrecoverable conditions.

### Diagnostics for Predictive Maintenance

Beyond fault detection, diagnostic data can show **degradation before failure**.

| Indicator | What it can show |
| --- | --- |
| Rising network error or retry counts | Failing cable, connector, or noise problem |
| Supply voltage trending downward | Aging power supply, overloaded circuit |
| Rising device or module temperature | Cooling problem, overload |
| Increasing output switching cycles | Wear of relays and contactors |
| Growing valve travel time | Mechanical wear, air supply problem |
| Rising number of brief signal quality drops | Intermittent wiring fault |

**Approach**

1. **Count** events and occurrences, not only present states.
2. **Trend** key values over time (in the controller's slow task or in an external system).
3. **Set warning thresholds** below the fault threshold, so there is time to plan maintenance.
4. **Use persistent storage** for counters if they must survive a restart.

**Example: threshold with hysteresis**

```iecst
// Warning when supply voltage falls below 22 V, clear above 23 V
IF rSupplyV < 22.0 THEN
    bSupplyWarn := TRUE;
ELSIF rSupplyV > 23.0 THEN
    bSupplyWarn := FALSE;
END_IF
```

Hysteresis (different on and off thresholds) prevents the warning from flickering around a single threshold.

**Key Points**

- [Inference] Threshold values must be derived from device specifications and operating experience. The values shown here are illustrative, not universal.
- A warning with no assigned action is just noise. Define who responds and how.

### Timing and Load Considerations

Diagnostics have a cost, and the design must account for it.

| Concern | Guidance |
| --- | --- |
| **Execution time** | Scanning many diagnostic items takes time. Use bounded loops with constant limits and measure the cost. |
| **Task placement** | Evaluate fast diagnostics (quality of a signal used in a fast loop) in the same task. Run summary and reporting logic in a slow task. |
| **Acyclic reads** | These can take multiple scans and may compete for communication resources. Do not issue many at once. Queue them and bound the rate. |
| **Event bursts** | A single root cause (such as a power loss on a station) can generate dozens of events at once. Handlers must be short and tolerate bursts. |
| **Network load** | Frequent polling of device diagnostics loads the network. Prefer event-based or cyclic diagnostic bits where available. |
| **Logging volume** | Rate-limit repeating events and use a ring buffer, counting dropped entries. |

**Key Points**

- Diagnostic code that exceeds its time budget in a fast task is a fault in itself. Include it in the execution time budget.
- Use a **slow task** for reporting and **fast logic** only for quality decisions that the fast control actually needs.

### Safety and Standards Considerations

- **Diagnostics are not functional safety.** Safety functions (emergency stop, guard locking, safe speed) use certified safety controllers and modules, following IEC 61508, IEC 62061, and ISO 13849, and the manufacturer's safety manual. A standard controller's diagnostics do not provide a safety integrity level.
- **Safety systems have their own diagnostics.** Safety modules perform internal tests (for example, discrepancy monitoring of dual channels, test pulses on outputs). Do not reproduce or override these in standard logic.
- **Do not mask diagnostics to keep running.** Suppressing or ignoring a diagnostic so that the line runs can hide a developing hazard. Any suppression must be authorized, time-limited, recorded, and justified.
- **Define the safe state** for every output and verify that it is applied on each type of loss (module, connection, controller).
- **Document** the diagnostic design: which diagnostics are enabled, what each means, the response, and who is responsible.

[Inference] Regulatory and customer requirements for diagnostics differ by industry (machinery, process, pharmaceutical, building automation). Confirm the applicable requirements for the specific application.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Diagnostics not enabled in the configuration | The module never reports the fault | Enable and verify each diagnostic on each channel |
| Reading diagnostics but not acting on them | Information has no effect | Link every diagnostic to a defined response |
| Using the value without checking quality | Control acts on bad data | Evaluate quality in one place and base decisions on it |
| Holding the last good value indefinitely | Process may change while the program uses stale data | Bound the hold time and then escalate |
| Responding only to "incoming" events | Fault never clears, or a brief event is missed | Track present state and latch separately |
| Alarm floods from one root cause | Operators cannot find the real problem | Group alarms and suppress consequences under a root cause |
| Silent suppression of alarms | Real faults hidden | Make every suppression visible, authorized, and time-limited |
| Fixed-bit heartbeat | A frozen image looks healthy | Use a changing counter |
| Ignoring reconnection behavior | Resuming with stale or uninitialized state | Verify identity, wait for stable data, re-initialize |
| Output fault state left at default | Default may not match the process safe state | Set it per module from the hazard analysis |
| Making every module loss a controller major fault | Nuisance stops for non-critical items | Classify by role, provide degraded modes |
| Making no module loss a major fault | Controller runs blind on critical I/O | Make critical losses visible and handled |
| Overwriting diagnostic data | Original cause lost | Capture first-out and copy data into program-owned variables |
| Ad hoc logic per device | Inconsistent behavior, hard to maintain | Use a uniform diagnostic structure and reusable function blocks |
| No testing of fault paths | Handlers fail at the first real fault | Inject faults on a test system and verify responses |
| Treating diagnostics as safety | False sense of integrity | Use certified safety hardware for safety functions |

### Design Checklist

| Question | Pass condition |
| --- | --- |
| Is every module and device classified (critical, degraded-mode, optional)? | Yes, and documented |
| Are the needed diagnostics enabled per module and channel? | Yes, verified |
| Is the output fault state set for every output module? | Yes, matching the safe state |
| Is signal quality evaluated centrally for every important signal? | Yes |
| Is substitution of bad data bounded in time? | Yes |
| Are incoming and outgoing events both handled, with latch and present state separate? | Yes |
| Are connections monitored, including identity and heartbeat where needed? | Yes |
| Is reconnection behavior defined? | Yes |
| Are alarms grouped by root cause, with locations and actions? | Yes |
| Is there a first-out record with timestamps? | Yes |
| Is a uniform diagnostic structure used? | Yes |
| Is the diagnostic code time-budgeted and bounded? | Yes |
| Have all fault paths been tested by injection? | Yes |
| Are safety functions kept on certified safety hardware? | Yes |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. Why does a reading near 0 mA on a 4–20 mA input suggest a fault rather than a valid low process value?
2. A network connection to a remote station is lost, and 40 channel alarms appear. How should the design present this to the operator?
3. A program latches a channel diagnostic on the "incoming" event and never clears it. What is wrong, and what is a better approach?
4. Why is a heartbeat built from a changing counter preferable to a fixed bit?
5. A valve command is TRUE, but the open-feedback stays FALSE. Which kind of diagnostic detects this, and why can the module's own diagnostics not detect it?
6. Why must the program evaluate diagnostics top-down (network, device, module, channel)?
7. Can a standard module's diagnostics replace safety diagnostics for a guard door interlock? Explain.

**Answers**

1. A 4–20 mA loop uses 4 mA as the live zero for the bottom of the range, so valid signals stay at or above about 4 mA. A reading near 0 mA is outside the measurement range and typically indicates a wire break, a failed transmitter, or lost loop power.
2. As one root-cause alarm ("station connection lost") with the module and channel alarms suppressed or grouped beneath it, since they are consequences. The suppression must be visible and the detail available on request.
3. The fault never clears because the "outgoing" event and the present state are ignored. Better: latch the incoming event, track the present state separately, and allow a reset to clear the latch only when the condition is gone.
4. A fixed bit stuck at TRUE (for example, from a frozen data image) looks healthy. A counter that must keep changing proves that the partner is actively updating the data.
5. Command-versus-feedback monitoring with a travel-time limit. The module's diagnostics only see the electrical interface (wire break, short circuit) and cannot see that the mechanical valve did not move.
6. A fault at a higher level explains many faults below it. Checking the network and device first avoids chasing channel-level symptoms that are consequences of a higher-level cause.
7. No. Safety functions require certified safety hardware and logic that meet the applicable standards. Standard diagnostics provide no safety integrity level.

### Summary

**Key Points**

- Diagnostics exist at several levels: **controller, network, device, module, and channel**. Evaluate top-down and report root causes instead of floods of consequences.
- Diagnostic data arrives as **I/O image bits, status structures, events, function-block reads, and logs**. Acyclic reads are asynchronous and need busy and done handling.
- **Enable** the diagnostics in the configuration, and **make the program respond** to them.
- Attach **signal quality** to important signals, evaluate it in one place, and **bound** any substitution or hold of stale values before escalating.
- Handle **incoming and outgoing** events with a **latch** and a separate **present-state** flag, with reset allowed only when the condition is gone.
- Add **plausibility checks** (range, rate of change, frozen value, command-feedback) for faults that modules cannot detect.
- Monitor **connections** with identity checks and changing-counter heartbeats, and define a careful **reconnection** procedure.
- Configure **module and device loss behavior** and **output fault states** from the hazard analysis.
- Present alarms with **what, where, when, severity, and action**, group them by root cause, and never suppress silently.
- Use a **uniform diagnostic structure**, budget the execution time, test every fault path by injection, and keep safety functions on certified safety hardware.

**Conclusion**

Module and device diagnostics turn vague symptoms into precise, actionable information. A sound design enables the available diagnostics, evaluates signal quality centrally, handles events with proper latching and reset rules, monitors connections and plausibility, and presents alarms by root cause with clear locations and actions. Together with deliberate configuration of module loss behavior and output fault states, this approach protects the process, shortens repair time, and gives early warning of developing problems, while leaving true safety functions to certified safety systems.

**Related Topics**

- Major and minor fault classification and controller response
- Fault routines and error organization blocks
- Diagnostic interrupts and event-driven handling
- Signal quality, validation, and substitution strategies
- Alarm management, prioritization, and rationalization
- Fieldbus and industrial Ethernet diagnostics (PROFINET, EtherNet/IP, EtherCAT)
- IO-Link device diagnostics and parameter access
- Network monitoring with SNMP and switch diagnostics
- First-out analysis, event logs, and diagnostic buffers
- Safe state definition and output fault-state configuration
- Predictive maintenance and condition monitoring
- Functional safety architectures and safety diagnostics (IEC 61508, IEC 62061, ISO 13849)