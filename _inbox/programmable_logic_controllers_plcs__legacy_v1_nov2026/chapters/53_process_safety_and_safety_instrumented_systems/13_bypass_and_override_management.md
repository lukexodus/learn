## Bypass and Override Management


### Prerequisites and Learning Progression

The material builds in this order: first what a safety function is, then why it must sometimes be disabled, then the controls that make disabling safe, then the PLC implementation, then the quantitative and lifecycle aspects. Each prerequisite below is needed for what follows it.

| Order | Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- | --- |
| 1 | Safety Instrumented Function (SIF) | Bypasses act on SIFs, so the structure of a SIF must be clear | A SIF is a sensor, logic solver, and final element chain that detects a hazardous condition and brings the process to a safe state. |
| 2 | De-energize-to-trip and fail-safe design | The safe state of a bypassed function determines what "bypass" physically does | In de-energize-to-trip designs, loss of power or signal causes the trip. A bypass must deliberately defeat that behavior. |
| 3 | Voting logic ($MooN$) | Bypassing one sensor in a voted group changes the effective architecture | $MooN$ means M of N sensors must agree before the trip action is taken. |
| 4 | Probability of Failure on Demand ($PFD$) and SIL | A bypassed SIF has no protective capability, so its PFD during the bypass is effectively 1 | $PFD$ is the probability that a safety function fails when a demand occurs. It maps to SIL 1–4. |
| 5 | Layers of Protection (LOPA) | Compensating measures during a bypass substitute for the lost layer | Independent protection layers (IPLs) each reduce the frequency of a hazardous event. Removing one raises the residual risk. |
| 6 | Management of Change (MOC) and permit-to-work | Bypass control is a specialized form of change control | MOC is the structured review of any change to a process or safety system before it is made. |

**Key Points**

- If the effect of bypassing on PFD is unclear, revisit prerequisite 4 before reading the risk calculations.
- If the difference between a sensor bypass and a final-element bypass is unclear, revisit prerequisites 1 and 3.

### Definitions and Terminology

Terminology varies between companies, vendors, and standards. [Unverified] The definitions below are commonly used but not universal, so confirm them against site procedures and the applicable standard edition.

| Term | Meaning |
| --- | --- |
| **Bypass** | Any means by which a safety function is prevented from performing its protective action, partially or fully. Often used as the umbrella term. |
| **Inhibit** | Suppresses the contribution of an input (typically a sensor or detector) to trip logic, for example during calibration. |
| **Override** | Blocks or defeats an output action or a permissive, for example preventing a valve from closing. |
| **Force** | Software-level replacement of a variable's value (input or output) by the engineering tool. A force is a bypass mechanism, and it is often the least visible. |
| **Reset** | Clears a latched trip after the condition has cleared. It is not a bypass. |
| **Defeat** | Informal term for an unauthorized or undocumented bypass. |
| **Maintenance bypass** | Planned bypass for testing, calibration, or repair. |
| **Operational bypass (start-up override)** | Planned bypass to allow a process to start, because trip conditions exist legitimately during start-up, such as low pressure on a pressure-low trip before the process is pressurized. |
| **Compensating measure** | Temporary risk-reduction action that substitutes for the lost safety function during a bypass. |
| **Bypass duration limit** | Maximum time a bypass may remain in place without re-authorization. |

#### Bypass Versus Related Concepts

| Concept | Is it a bypass? | Explanation |
| --- | --- | --- |
| Trip reset after a shutdown | No | The function remains active. It only re-arms after the demand clears. |
| Alarm acknowledgment | No | Silences the annunciation and does not alter trip logic. |
| Alarm shelving or suppression | Not a SIF bypass | It does affect operator awareness, so it falls under alarm management rules (ISA-18.2). |
| Sensor degradation of a voting group | Partly | Degrading 2oo3 to 1oo2 is an automatic, designed, pre-approved reconfiguration. A manual change of voting is a bypass. |
| Forcing a value in the PLC | Yes | It overrides the real signal and must be controlled the same as any other bypass. |
| Jumpering a field terminal | Yes | Physical bypass outside the PLC. Often invisible to software diagnostics. |

### Why Bypasses Exist and Why They Are Dangerous

Bypasses are necessary because safety functions must be tested, calibrated, and repaired, and because some process modes (start-up, shutdown, catalyst changes) legitimately violate normal trip conditions.

They are dangerous because the protected hazard is not removed while the protection is. A bypass is a planned reduction in safety, and the risk lasts as long as the bypass stays active.

| Risk factor | How it causes harm |
| --- | --- |
| Forgotten bypass | The SIF remains disabled indefinitely. The loss is invisible until a demand occurs. |
| Unauthorized bypass | Operators or technicians defeat a trip that causes nuisance shutdowns, without risk review. |
| Missing compensating measures | The process runs normally while its protection layer is missing. |
| Poor communication at shift change | The incoming shift does not know a SIF is bypassed. |
| Software forces left in the controller | The program appears normal on the HMI while the force silently masks reality. |
| Multiple simultaneous bypasses | Each may be acceptable alone, but combined they can remove all independent layers for one scenario. |

[Inference] Incident investigations in the process industry have repeatedly cited defeated or unmanaged protective systems as contributing factors. The exact attribution varies by incident, so consult published investigation reports for specific cases.

### Regulatory and Standards Context

[Unverified] Edition numbers and clause numbers should be confirmed against the current versions.

| Standard or guidance | Relevance |
| --- | --- |
| IEC 61511 / ANSI/ISA-84.00.01 | The process-industry SIS standard. Requires that operating and maintenance procedures cover bypass and override, and that compensating measures be defined while a SIF is bypassed. |
| IEC 61508 | General functional safety framework that treats modification and overrides under its lifecycle requirements. |
| OSHA 29 CFR 1910.119 (PSM, US) | Requires management of change and operating procedures for covered processes. |
| ISA-18.2 / IEC 62682 | Alarm management, including shelving and suppression of alarms. |
| API RP 14C (offshore) | Includes provisions for the use of shutdown bypasses and their control. |
| IEC 62443 | Cybersecurity, relevant to protecting forcing and bypass functions from unauthorized access. |

**Key Points**

- The standards require that bypassing be controlled by procedure. They typically do not prescribe a single mechanism, so the site's design and procedures define the details.
- Regulators and auditors commonly ask for evidence: bypass logs, authorizations, and records of compensating measures.

### Types of Bypass

```mermaid
flowchart TD
    A["Bypass mechanisms"] --> B["Input side"]
    A --> C["Logic side"]
    A --> D["Output side"]
    B --> B1["Sensor inhibit in PLC logic"]
    B --> B2["Hardwired bypass switch on input"]
    B --> B3["Forced input value via engineering tool"]
    B --> B4["Field jumper at terminal"]
    C --> C1["Voting reconfiguration"]
    C --> C2["Disabled rung or function block"]
    C --> C3["Modified setpoint or trip delay"]
    D --> D1["Output override switch"]
    D --> D2["Forced output value"]
    D --> D3["Manual valve bypass line"]
    D --> D4["Final element lockout"]
```

#### Classification by Location

| Location | Example | Visibility | Typical control |
| --- | --- | --- | --- |
| Sensor level | Pressure transmitter inhibit during calibration | Visible in PLC if done through logic | Software inhibit with HMI indication |
| Logic solver | Voting changed from 2oo3 to 1oo2 manually | Visible only through logic documentation | Controlled by MOC or bypass procedure |
| Final element | Valve held open by an override or by a manual bypass line | Often not visible to the PLC | Position feedback, lockout tags, physical locks |
| Whole function | SIF disabled for a start-up phase | Visible if tied to a start-up sequence | Time-limited permissive with alarms |

#### Classification by Purpose

| Purpose | Planned or unplanned | Example |
| --- | --- | --- |
| Maintenance | Planned | Calibrating a level transmitter |
| Proof testing | Planned | Partial stroke test of a shutdown valve |
| Start-up permissive | Planned | Bypassing low-flow trip until flow is established |
| Process upset response | Unplanned, urgent | Operator defeating a trip to keep production running during a transient |
| Nuisance trip avoidance | Often unauthorized | Defeating a sensor that gives spurious readings |

Unauthorized bypasses for nuisance trips are a known problem. The correct response is to fix the cause of the nuisance trip (sensor selection, voting, time filtering with justification), not to leave a function defeated.

### The Bypass Management Lifecycle

```mermaid
flowchart TD
    A["Need identified"] --> B["Risk assessment of the bypass"]
    B --> C{"Acceptable with compensating measures?"}
    C -- No --> D["Reject or redesign: for example use online test facility or shutdown"]
    C -- Yes --> E["Authorization by defined roles"]
    E --> F["Apply bypass using controlled mechanism"]
    F --> G["Verify bypass is active and annunciated"]
    G --> H["Implement compensating measures"]
    H --> I["Monitor with time limit and handover logging"]
    I --> J{"Work complete or limit reached?"}
    J -- No --> I
    J -- Yes --> K["Remove bypass"]
    K --> L["Verify SIF is fully restored: functional check"]
    L --> M["Close out record and review for lessons learned"]
```

| Phase | Key actions | Typical output |
| --- | --- | --- |
| Request | Requester states the SIF, the reason, the planned duration, and the scope | Bypass request form |
| Risk assessment | Identify the hazard scenarios the SIF protects against and the remaining layers | Documented risk review |
| Authorization | Approval by operations supervision and, for higher-risk functions, by a safety or engineering representative | Signed or electronically approved permit |
| Application | Apply through the approved mechanism only | Active bypass with indication |
| Verification | Independent check that only the intended bypass is active | Verification record |
| Compensating measures | Substitute protection or reduced exposure | Documented measures in place |
| Monitoring | Review periodically and at shift change | Handover record |
| Removal | Remove the bypass and test restoration | Restoration test result |
| Close-out | Archive the record and update statistics | Closed log entry |

**Key Points**

- Authorization levels should scale with consequence. A bypass on a SIL 3 function normally needs more authority than one on a SIL 1 function or an alarm.
- Restoration verification is as important as application. A bypass removed without checking can leave the function in an unknown state.

### Risk Assessment of a Bypass

#### Quantifying the Impact

While a SIF is bypassed, its risk reduction contribution is lost. In LOPA terms, the frequency of the hazardous outcome becomes:

$$f_{outcome,bypassed} = f_{IE} \times \prod_{i \in remaining} PFD_i$$

where $f_{IE}$ is the initiating event frequency and the product includes only the remaining independent protection layers. Without the bypass:

$$f_{outcome,normal} = f_{IE} \times PFD_{SIF} \times \prod_{i \in remaining} PFD_i$$

The risk multiplication factor while bypassed is therefore:

$$RMF = \frac{f_{outcome,bypassed}}{f_{outcome,normal}} = \frac{1}{PFD_{SIF}}$$

**Example**

A SIF is rated SIL 2 with an achieved $PFD_{SIF} = 5\times10^{-3}$. The initiating event frequency is $0.1$ per year and one other IPL has $PFD = 0.1$.

$$f_{outcome,normal} = 0.1 \times 5\times10^{-3} \times 0.1 = 5\times10^{-5}\ \text{per year}$$



$$f_{outcome,bypassed} = 0.1 \times 0.1 = 1\times10^{-2}\ \text{per year}$$



$$RMF = \frac{1\times10^{-2}}{5\times10^{-5}} = 200$$

**Output**

| Condition | Outcome frequency (per year) |
| --- | --- |
| Normal operation | $5\times10^{-5}$ |
| SIF bypassed | $1\times10^{-2}$ |
| Risk multiplication | 200 times |

The values above are illustrative and not from a real plant.

#### Time-Weighted Exposure

The expected increase in outcome frequency over a period depends on how long the bypass lasts. For a bypass of duration $t_b$ (hours) relative to a year (8760 h):

$$\Delta f \approx f_{IE} \times \prod PFD_{remaining} \times \frac{t_b}{8760}$$

Continuing the example with a 24-hour bypass:

$$\Delta f \approx 0.1 \times 0.1 \times \frac{24}{8760} = 2.74\times10^{-5}\ \text{per year-equivalent}$$

This is a simplified average-frequency view and treats the demand as randomly distributed in time. It does not model demand correlation with the bypass reason, such as a bypass applied precisely because the process is unstable. [Inference] In practice a bypass is often applied because the process is already in an abnormal state, so the real demand rate during the bypass can be higher than the random average suggests.

A common risk-based practice is to compare the time-weighted risk with a company criterion and to require compensating measures if the exposure is not clearly negligible.

#### Questions the Risk Review Should Answer

| Question | Reason |
| --- | --- |
| Which hazard scenarios does this SIF protect against? | Defines the exposure |
| What other independent layers remain, and are they genuinely independent and functional? | Layers sharing the same sensor or logic are not independent |
| How long is the bypass needed? | Sets time limits and exposure |
| Could the bypass be avoided by an alternate method (online test, partial test, a redundant device)? | Prefer the approach with no loss of protection |
| What compensating measures are possible? | Defines substitute protection |
| Are other bypasses already active in the same area or on the same scenario? | Prevents stacked bypasses |
| What operating conditions should stop the bypass or trigger a shutdown instead? | Defines escalation conditions |

### Compensating Measures

A **compensating measure** reduces the likelihood or consequence of the hazard while the SIF is unavailable. It does not restore the SIF's risk reduction exactly, and it should be chosen so the combined residual risk is tolerable per the site's criteria.

| Category | Examples |
| --- | --- |
| Operational restriction | Reduce throughput, lower operating pressure or temperature, switch to a safer mode |
| Increased monitoring | Dedicated operator watches the relevant parameter, with rapid manual trip authority |
| Manual response | Assigned operator ready at a manual shutdown location with a defined trigger value |
| Alternative instrumentation | Use an independent transmitter or local gauge with readings at defined intervals |
| Access control | Restrict personnel in the exposed area |
| Reduced hazard inventory | Isolate or drain inventory |
| Process hold | Pause hazardous operations such as transfers or hot work |

**Key Points**

- A compensating measure that depends on operator response should be realistic: the operator needs time, information, and authority. [Unverified] The credit given to such measures in a quantitative review is limited by the response time available and is set by company policy.
- Compensating measures should be recorded on the bypass authorization so the shift that inherits the bypass knows them.

### Authorization and Roles

| Role | Typical responsibility |
| --- | --- |
| Requester (maintenance or operations) | Identifies the need and defines scope and duration |
| Operations supervisor | Authorizes in light of current process conditions |
| Control room operator | Receives the bypass, knows the compensating measures, and monitors |
| Safety or process engineering | Reviews higher-risk bypasses and sets the rules for the system |
| Independent verifier | Confirms the bypass state in the system matches the authorization |
| Management | Reviews bypass statistics and performance |

Authorization tiers are often tied to risk:

| Tier | Example condition | Authorization |
| --- | --- | --- |
| Low | Alarm-only function or non-SIL protective function | Operations supervisor |
| Medium | SIL 1 SIF, short duration, other layers intact | Operations supervisor plus engineering input |
| High | SIL 2 or higher, long duration, or multiple layers affected | Senior management or a safety review team |
| Emergency | Urgent bypass to prevent a greater hazard | Defined fast-track with mandatory after-action review |

The tiers above are an illustrative structure. Each organization defines its own.

### PLC Implementation

#### Design Principles

| Principle | Explanation |
| --- | --- |
| Fail to a visible state | A bypass must always be clearly indicated, never silent |
| Least privilege | Only authorized personnel can set a bypass, via key switch, password, or role |
| Time limiting | A bypass expires automatically or alarms when the time limit passes |
| One bypass equals one record | Each bypass has an identifier tied to a log entry |
| Hardwired and software states reconcile | The PLC reads the position of hardwired bypass switches so that the software knows about them |
| No hidden forces | Forced values in the controller are monitored and alarmed |
| Reset on restart | After a power cycle or mode change, bypasses should default to inactive (unless the safety philosophy says otherwise) |
| Safety function isolation | Bypass logic is part of the safety program and is protected with the same rigor |

#### Bypass Function Block

The following IEC 61131-3 Structured Text sketch shows a time-limited, authorized, annunciated bypass with a maximum duration and automatic expiry. It is an educational illustration, not a certified safety function. Vendor safety PLC libraries and certification rules apply to real implementations.

```pascal
FUNCTION_BLOCK FB_SIFBypass
VAR_INPUT
    Request        : BOOL;          // operator request from HMI
    KeySwitch      : BOOL;          // physical authorization key (hardwired input)
    MaxDuration    : TIME := T#4h;  // maximum bypass time
    WarnFraction   : REAL := 0.8;   // warn at this fraction of the limit
    CancelCmd      : BOOL;          // operator cancel
    ProcessTripCnd : BOOL;          // abnormal condition that must cancel the bypass
END_VAR
VAR_OUTPUT
    BypassActive   : BOOL;
    ExpiringSoon   : BOOL;
    Expired        : BOOL;
    TimeRemaining  : TIME;
END_VAR
VAR
    tElapsed       : TON;
    RT_Request     : R_TRIG;
    WarnTime       : TIME;
END_VAR

RT_Request(CLK := Request);

// Activate only when requested while the key is in the authorized position
IF RT_Request.Q AND KeySwitch AND NOT BypassActive THEN
    BypassActive := TRUE;
    Expired := FALSE;
END_IF;

// Cancel on command, key removal, expiry, or an abnormal condition
IF BypassActive AND (CancelCmd OR NOT KeySwitch OR ProcessTripCnd OR Expired) THEN
    BypassActive := FALSE;
END_IF;

tElapsed(IN := BypassActive, PT := MaxDuration);
Expired := tElapsed.Q;

WarnTime := REAL_TO_TIME(TIME_TO_REAL(MaxDuration) * WarnFraction);
ExpiringSoon := BypassActive AND (tElapsed.ET >= WarnTime);

IF BypassActive THEN
    TimeRemaining := MaxDuration - tElapsed.ET;
ELSE
    TimeRemaining := T#0s;
END_IF;
```

[Unverified] Function and conversion names such as `TIME_TO_REAL` and `REAL_TO_TIME` vary between PLC vendors and IEC 61131-3 implementations. Check the target platform's library.

#### Applying the Bypass to a Trip Path

The bypass block does not replace trip logic. It conditions it:

```pascal
// Trip from a SIF with an authorized, active bypass
// TripDemand is TRUE when the process condition requires a trip.
// Bypass.BypassActive is the output of FB_SIFBypass.
// OutputToValve is de-energize-to-trip (TRUE = valve held open).

SIF_TripDemand := TripDemand AND NOT Bypass.BypassActive;

// Trip action remains active in all other cases
OutputToValve := NOT SIF_TripDemand AND NOT TripLatch;

// The bypassed demand is still recorded so operators know it occurred
BypassedDemandEvent := TripDemand AND Bypass.BypassActive;
```

**Key Points**

- A demand that occurs during a bypass should always generate a distinct alarm and log entry. This tells the operators that protection was needed while absent.
- The `ProcessTripCnd` input allows the design to cancel the bypass automatically when a defined, more severe condition occurs, such as a very high pressure beyond the maintenance operating envelope.

#### Voting Group Sensor Inhibit

Inhibiting one sensor in a voting group changes the effective voting. A common documented approach for 2oo3 is:

| Sensors healthy and not inhibited | Voting applied |
| --- | --- |
| 3 | 2oo3 |
| 2 | 1oo2 (trip on either), or 2oo2 where the safety philosophy allows |
| 1 | 1oo1 |
| 0 | Trip or alarm, as defined in the safety requirements specification |

```pascal
FUNCTION_BLOCK FB_Vote2oo3WithInhibit
VAR_INPUT
    V1, V2, V3  : BOOL;    // sensor in trip condition
    Inh1, Inh2, Inh3 : BOOL;  // sensor inhibited or faulted
END_VAR
VAR_OUTPUT
    Trip          : BOOL;
    DegradedState : BOOL;
END_VAR
VAR
    nAvail, nVote : INT;
END_VAR

nAvail := BOOL_TO_INT(NOT Inh1) + BOOL_TO_INT(NOT Inh2) + BOOL_TO_INT(NOT Inh3);
nVote  := BOOL_TO_INT(V1 AND NOT Inh1) + BOOL_TO_INT(V2 AND NOT Inh2) + BOOL_TO_INT(V3 AND NOT Inh3);
DegradedState := nAvail < 3;

CASE nAvail OF
    3: Trip := nVote >= 2;
    2: Trip := nVote >= 1;
    1: Trip := nVote >= 1;
    0: Trip := TRUE;
END_CASE;
```

The design must also prevent two sensors in the same group from being inhibited at once without higher authorization. Allowing one maintenance inhibit and treating a second as a high-tier bypass is one common approach.

#### Hardwired and Software Bypass Reconciliation

| Mechanism | Strength | Weakness |
| --- | --- | --- |
| Hardwired key switch | Independent of software, visible in the field | Physical position may not be read by PLC unless wired as an input |
| Software inhibit | Easy to log and time-limit | Depends on software integrity and cybersecurity |
| Combined (key switch input plus software logic) | Authorization physically controlled, state logged by software | Requires design care so the switch input is monitored for faults |

A well-designed system reads the physical key position as a digital input and combines it with the software request, as shown in the function block above.

#### Force Management

Forcing is a high-risk practice for safety logic.

- Many safety PLCs block or severely restrict forcing in the safety program. [Unverified] The exact restrictions vary by vendor and certification, so check the safety manual.
- Where forcing is possible, a controlled procedure should treat each force as a bypass with authorization and a record.
- The PLC should expose "forces active" status as a diagnostic that raises an alarm on the HMI.
- Before commissioning and after maintenance, an audit should list all active forces and confirm none remain unintentionally.

### Operator Interface and Annunciation

| Element | Purpose |
| --- | --- |
| Dedicated bypass status panel or HMI page | One place to see all active bypasses |
| Persistent indicator for each bypassed SIF | Visible at the operator station, not hidden in a menu |
| Alarm on bypass activation | Draws attention at the moment of change |
| Alarm on time warning and expiry | Prevents forgetting |
| Alarm on a demand during bypass | Highlights that protection would have acted |
| Color and symbol standards | Consistent, distinct from normal process alarms |
| Shift handover report | Automatic list of active bypasses, reasons, owners, remaining time |

**Key Points**

- A bypass indicator that is easy to ignore defeats the purpose of controlling it. Persistent visibility is a design requirement.
- A count of active bypasses is a useful at-a-glance measure for supervisors and management.

### Operational Bypasses and Start-Up Overrides

Some trips cannot be active at start-up because the process begins outside the trip's normal operating window. Examples include low-flow, low-pressure, or low-level trips.

| Approach | Description | Considerations |
| --- | --- | --- |
| Start-up permissive with automatic re-arm | The trip is inhibited until a process condition is met, then re-arms automatically | Preferred over a timed override, because it ties to the real process state |
| Timed override | The trip is inhibited for a fixed time | Risky if the process takes longer or shorter than planned |
| Sequenced bypass | Part of a start-up sequence that applies and removes the bypass in defined steps | Needs verification of each step and clear failure handling |
| Manual operator bypass with permit | Operator applies the bypass under procedure | Needs the full bypass lifecycle |

```mermaid
stateDiagram-v2
    [*] --> Armed
    Armed --> StartupBypassed: Start-up requested and authorized
    StartupBypassed --> Armed: Process condition reached
    StartupBypassed --> Armed: Time limit expired
    StartupBypassed --> Tripped: Hazard condition beyond start-up limits
    Armed --> Tripped: Trip demand
    Tripped --> Armed: Condition cleared and reset
```

**Example**

A pressure-low trip on a compressor suction line cannot be active while the line is being pressurized. The design applies the following rule:

1. The low-pressure trip is inhibited when the start-up permit is active.
2. The inhibit auto-removes when suction pressure exceeds the low setpoint plus a margin for a confirmation time.
3. If the pressure has not reached the re-arm value within the maximum start-up time, the inhibit expires and the trip becomes active, which shuts the unit down.
4. Any high-pressure trip stays active throughout.

**Output**

The low-pressure protection is absent only during a defined, shortest-possible window, and the design closes the window automatically.

### Maintenance Bypass and Testing

| Activity | Bypass approach | Notes |
| --- | --- | --- |
| Sensor calibration in a 2oo3 group | Inhibit that one sensor, voting degrades | Other two sensors continue protecting |
| Single-sensor SIF calibration | Needs either a temporary alternative or process shutdown | Higher-tier bypass needed |
| Partial stroke test of a shutdown valve | Online test with a defined stroke limit and alarm | Reduces need for a full bypass, test may itself carry a small risk of spurious closure |
| Final element full test | Usually needs the process isolated or a manual bypass line | Manual bypass lines are themselves a bypass and need control |
| Logic solver modification | Needs MOC and often a shutdown or redundant solver switch-over | Higher risk |
| Proof test of the entire loop | Often performed during a planned turnaround | Prefer no bypass if the process is already down |

**Key Points**

- Online test facilities such as partial stroke testing and redundant architectures reduce the need for bypassing. They are a design choice that lowers operating risk.
- A manual bypass valve around a shutdown valve is a common weak point. Lockout, car-seal, or key interlock practices help keep it closed or controlled.

### Records, Auditing, and Performance Metrics

#### Required Records

| Record | Content |
| --- | --- |
| Bypass request and authorization | SIF identifier, reason, scope, duration, approvers |
| Risk assessment | Scenarios affected, remaining layers, compensating measures |
| Application and removal timestamps | Who applied and removed, with verification |
| Event log | PLC time-stamped records of activation, expiry, cancellations, demands during bypass |
| Restoration test | Evidence that the SIF works after removal |
| Handover entries | Confirmation the next shift was informed |

#### Metrics

| Metric | Meaning |
| --- | --- |
| Number of active bypasses (snapshot) | Current exposure |
| Bypass duration distribution | Identifies long-duration bypasses |
| Bypass frequency per SIF | Highlights problem instruments or nuisance trips |
| Percent of bypasses with completed compensating measures | Compliance indicator |
| Number of bypasses exceeding their time limit | Procedural discipline |
| Demands during bypass | Near-miss indicator |
| Unauthorized bypass findings from audits | Culture and control strength |

A useful aggregate exposure indicator is the bypass availability loss for a SIF over a period $T$:

$$U_{bypass} = \frac{\sum t_{b,i}}{T}$$

where $t_{b,i}$ is the duration of each bypass. This feeds into the SIF's operational availability, and a sustained high value suggests that the design (for example a lack of online test capability or a nuisance trip problem) needs correction.

**Example**

A SIF has three bypasses in a year, lasting 6 h, 20 h, and 10 h.

$$U_{bypass} = \frac{6 + 20 + 10}{8760} = 4.1\times10^{-3}$$

**Output**

The SIF was unavailable for about 0.41 % of the year because of bypasses. The result is compared with the SIF's design $PFD_{avg}$ (for a SIL 2 function this is between $10^{-3}$ and $10^{-2}$), so bypass unavailability can be of the same order as the designed failure probability. [Inference] When bypass unavailability is comparable to the designed PFD, the real-world risk reduction can be materially lower than the design calculation suggests, so many sites track it explicitly.

### Auditing and Detection of Unauthorized Bypasses

| Method | What it finds |
| --- | --- |
| Periodic force and bypass audit in the PLC | Forces, disabled logic, and modified parameters |
| Comparison of the running program with the approved baseline | Unapproved changes |
| Walk-down of field wiring and terminals | Jumpers, lifted leads, closed manual bypass valves |
| Review of trip and demand logs | Functions that never trip despite plant upsets |
| Review of calibration and test records | Gaps that may hide a defeated function |
| Operator interviews and anonymous reporting channels | Cultural drivers of bypassing |
| Cybersecurity access logs | Unauthorized engineering-station access |

**Key Points**

- A trip function that never operates is not automatically healthy. Proof testing, and in some cases trending of the sensor signal, help confirm that it is alive.
- A pattern of repeated bypasses on one instrument usually points to a technical or procedural problem that should be corrected permanently.

### Management of Change and Permanent Bypass Prevention

A temporary bypass that becomes long-term is a modification of the safety design and needs MOC. Good practice sets a hard time limit after which a bypass is either removed or converted to a controlled modification.

| Situation | Correct handling |
| --- | --- |
| Bypass needed beyond the authorized time | Re-authorize with fresh risk review, or escalate to MOC |
| Equipment permanently degraded | Repair or replace, or formally modify the safety design |
| Nuisance trip repeatedly causing bypass | Investigate root cause. Consider better sensor selection, voting, or a justified, documented time delay |
| Process change makes SIF unsuitable | Re-run the hazard review and update the safety requirements specification |

### Cybersecurity Considerations

| Risk | Mitigation |
| --- | --- |
| Unauthorized software bypass from an engineering workstation | Role-based access, authentication, logging |
| Remote manipulation of bypass bits through a network | Segment networks, restrict write access, and prefer hardwired authorization for critical bypasses |
| Tampering with the key switch signal | Wire-break and short-circuit detection on the switch input |
| Modification of time limits | Protect parameters under change control |
| Loss of audit trail | Write-once or tamper-evident logging where possible |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Bypass without compensating measures | Unprotected hazard for the duration | Make compensating measures a mandatory field on the permit |
| No time limit | Forgotten bypass | Automatic expiry and escalation alarms |
| Silent forces | Real signal hidden | Force status alarms and periodic audits |
| Bypass information not handed over | Next shift unaware | Automatic handover report |
| Multiple bypasses on one scenario | All layers removed together | Cross-check active bypasses during authorization |
| Overriding a trip to reduce nuisance shutdowns | Chronic loss of protection | Treat as a design problem and fix the cause |
| Software state not reflecting hardwired bypass | Operators misled | Read hardwired bypass switch positions in the PLC |
| Restoration not tested | Function left disabled or altered | Mandatory restoration verification |
| Inconsistent terminology | Misunderstanding between teams | Define terms in the site procedure |
| Bypass logic itself is not protected | Easy to defeat | Apply access control and change management to bypass logic |

### Worked Example: Transmitter Calibration in a 2oo3 Level Group

**Scenario:** A high-high level SIF on a vessel uses three level transmitters in a 2oo3 arrangement. Transmitter LT-102 needs a calibration check.

**Steps**

| Step | Action | Result |
| --- | --- | --- |
| 1 | Requester submits the bypass request for LT-102 with an expected duration of 2 hours | Request logged |
| 2 | Risk review confirms the other two transmitters are healthy and that voting degrades to 1oo2 | Spurious trip risk rises and protection remains |
| 3 | Authorization by the shift supervisor, because only one sensor in the group is affected | Authorization recorded |
| 4 | Key switch turned and inhibit requested on the HMI | `BypassActive` for LT-102, group `DegradedState` alarm |
| 5 | Compensating measures confirmed: no filling operations during the work, operator monitors level on LT-101 and LT-103 | Documented |
| 6 | Technician calibrates LT-102 | Work done |
| 7 | Inhibit removed. Technician verifies LT-102 reading against reference | Calibration verified |
| 8 | Group voting returns to 2oo3 and the alarm clears | Restoration confirmed |
| 9 | Record closed with timestamps | Close-out |

**Trace of voting during the bypass**

| Condition | LT-101 | LT-102 | LT-103 | Voting state | Trip? |
| --- | --- | --- | --- | --- | --- |
| Normal | OK | OK | OK | 2oo3 | No |
| During calibration, level normal | OK | Inhibited | OK | 1oo2 | No |
| During calibration, LT-101 high-high | High | Inhibited | OK | 1oo2 | Yes (1 of 2 available) |
| During calibration, LT-101 and LT-103 high-high | High | Inhibited | High | 1oo2 | Yes |

**Output**

The bypass is limited to one sensor, the protection is retained through degraded voting, and exposure is limited to the 2-hour window. The risk review should note that during 1oo2 operation the spurious trip probability rises while the hazard-detection capability remains.

### Checkpoint Questions

1. What is the difference between a trip reset and a bypass?

   *Answer:* A reset re-arms a function after the demand has cleared and the function stays active. A bypass prevents the function from acting.
2. A SIF has $PFD_{SIF} = 2\times10^{-2}$. What is the risk multiplication factor while it is bypassed, assuming the other layers are unchanged?

   *Answer:* $RMF = \frac{1}{PFD_{SIF}} = \frac{1}{2\times10^{-2}} = 50$.
3. Why is a forced PLC value considered a bypass?

   *Answer:* It replaces the real input or output value with a fixed one, so the logic acts on false information and the protective action may not occur.
4. Why should a bypass have an automatic time limit?

   *Answer:* To prevent forgotten bypasses. Expiry or escalation alarms force a deliberate decision to extend or remove it.
5. A site has three bypasses totaling 36 hours on one SIF in a year. What is $U_{bypass}$?

   *Answer:* $\frac{36}{8760} = 4.1\times10^{-3}$.
6. Why is a start-up permissive with automatic re-arm usually preferred over a fixed timed override?

   *Answer:* The re-arm is tied to the actual process condition, whereas a fixed time may be too short or too long for the real start-up.
7. Why should the PLC read the position of a hardwired bypass key switch?

   *Answer:* So the software state, annunciation, and logs reflect the real condition, and the switch input can be diagnosed for wiring faults.

### Conclusion

Bypass and override management turns a necessary but risky activity into a controlled, visible, time-limited, and auditable process. The PLC provides the mechanisms: authorized activation, annunciation, timers, degraded voting, and logging. The safety outcome depends equally on procedures, risk-based authorization, compensating measures, restoration testing, and a culture that treats nuisance trips as design problems to solve rather than functions to defeat.

### Related Topics

- Management of Change (MOC) for safety systems
- Permit-to-work and lockout/tagout integration
- Proof testing and partial stroke testing strategies
- Safety Requirements Specification (SRS) and operating mode definitions
- Alarm management, shelving, and suppression (ISA-18.2)
- Layers of Protection Analysis and credit for compensating measures
- Voting architectures and degraded-mode design
- Safety PLC forcing restrictions and engineering station security
- Operator training and human factors in safety system operation
- Cybersecurity for safety instrumented systems (IEC 62443)