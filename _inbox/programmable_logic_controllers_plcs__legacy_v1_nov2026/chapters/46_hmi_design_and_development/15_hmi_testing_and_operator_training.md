## HMI Testing and Operator Training


### Overview

**HMI testing** is the planned set of activities that verify an operator interface is built as specified, behaves correctly with the real control system, and supports safe and effective operation. **Operator training** is the structured preparation of operators, supervisors, maintenance staff, and engineers to use the HMI correctly in normal, abnormal, and emergency conditions. The two disciplines are linked: testing proves the interface works, and training proves the people can work with it. Findings from each feed back into the other.

Several related terms are used throughout this reference:

- **Verification**: confirming that the HMI was built according to its specification ("did we build it right?").
- **Validation**: confirming that the HMI meets the real operational need ("did we build the right thing?").
- **Unit/object test**: testing one library object, faceplate, or screen in isolation.
- **Functional test**: testing that a function (for example, start a pump, acknowledge an alarm) works end to end.
- **Integration test**: testing the HMI with the real or simulated controller, network, servers, and historian.
- **FAT (Factory Acceptance Test)**: formal testing at the integrator or vendor facility before shipment.
- **SAT (Site Acceptance Test)**: formal testing after installation at the operating site.
- **Commissioning**: bringing the installed system into operation, including loop checks and sequence checks.
- **Simulation / emulation**: replacing real controllers or process equipment with software models so the HMI can be exercised without the plant.
- **Regression test**: re-running earlier tests after a change to detect unintended side effects.
- **Usability test**: observing representative users performing realistic tasks to find design problems.
- **Operator Training Simulator (OTS)**: a training environment that couples the real HMI to a process model.
- **Competency**: demonstrated ability to perform a task to a defined standard, as opposed to simply attending a course.

**Key Points**

- Testing is evidence-based. Every requirement should map to at least one test, and every test should record expected result, actual result, date, tester, and software version.
- The HMI must be tested **with failure conditions**, not only normal operation: communication loss, bad quality, alarm floods, rejected commands, and server restarts.
- Authoritative protections (interlocks, limits, safety functions) live in the controller and safety system. HMI tests verify that the display reflects and requests, while controller tests verify that protection actually acts.
- Operator training is not a one-time event. Changes to screens, alarms, and procedures require retraining and recorded competency checks.
- Requirements from standards and regulations (for example, ANSI/ISA-101.01 for HMI design, ANSI/ISA-18.2 and EEMUA 191 for alarm management, ISA/IEC 62443 for security, and GAMP-style validation in regulated industries) apply according to the industry and project. Verify which apply to the specific site.
- Test methods, tool names, and acceptance criteria vary by project, vendor, and software version. Verify against the project specification and the documentation of the platform in use.

### Why Testing and Training Matter

| Driver | Explanation |
| --- | --- |
| Safety and process protection | Display or command errors can lead to wrong operator actions |
| Reduced commissioning time | Defects found in the factory are cheaper to fix than defects found on site |
| Operator confidence | Trained operators trust and use the system correctly |
| Alarm response quality | Operators who understand alarm meaning respond faster and more accurately |
| Regulatory and audit evidence | Records show the system was verified and users were competent |
| Consistency | Standard test and training methods produce repeatable outcomes |
| Lower lifecycle cost | Early defect detection and good training reduce rework and abnormal events |

### Testing Lifecycle

Testing is staged. Each stage has a different environment, audience, and purpose.

```mermaid
flowchart TD
    A["Requirements and Functional Design Spec"] --> B["Test Plan and Test Cases"]
    B --> C["Object / Unit Testing: Symbols, faceplates, scripts"]
    C --> D["Integration Testing: HMI with simulated or real PLC"]
    D --> E["Internal Review: Usability and standards check"]
    E --> F["FAT: Formal acceptance at factory"]
    F --> G["Installation and Commissioning"]
    G --> H["SAT: Formal acceptance on site"]
    H --> I["Operation: Regression tests for each change"]
    I --> B
```

| Stage | Environment | Primary Goal |
| --- | --- | --- |
| Object/unit test | Developer workstation with simulated tags | Each object behaves correctly in every state |
| Integration test | HMI server plus PLC or emulator | Tag bindings, commands, alarms, history work end to end |
| Usability review | Representative users, realistic tasks | Find confusing layouts, wording, and workflows |
| FAT | Integrator facility, real or emulated controllers | Formal evidence against the specification before shipment |
| Commissioning | Installed plant | Loop checks, I/O checks, sequence checks with real equipment |
| SAT | Operating site | Formal acceptance in the final environment |
| In-service regression | Test/staging system, then production | Confirm changes do not break existing function |

### Test Planning

A test plan defines what will be tested, how, by whom, with what tools, and what counts as a pass.

| Plan Element | Content |
| --- | --- |
| Scope | Screens, objects, alarms, recipes, security, interfaces, and excluded items |
| Traceability | Matrix linking each requirement to its test cases |
| Environment | Hardware, software versions, simulators, network layout, test data |
| Roles | Test author, tester, witness, approver, defect owner |
| Entry criteria | Conditions to begin (for example, build frozen, tag list approved) |
| Exit criteria | Conditions to finish (for example, no open critical defects) |
| Defect handling | Severity levels, tracking system, retest rules |
| Records | Test sheets, screenshots, logs, signatures |
| Schedule and resources | Time allocated for testing, rework, and retest |

#### Defect Severity Example

| Severity | Definition | Typical Handling |
| --- | --- | --- |
| Critical | Could cause unsafe operation, loss of control visibility, or wrong command | Must be fixed and retested before acceptance |
| Major | Function fails or is misleading, with no safe workaround | Fix before acceptance, or approved concession |
| Minor | Function works but with inconvenience or cosmetic issue | Fix when practical, tracked to closure |
| Observation | Suggestion for improvement | Considered in later revisions |

#### Test Coverage Estimate

A simple coverage measure for planning and reporting is:

$$C = \frac{N_{tested}}{N_{total}} \times 100\%$$

where $N_{tested}$ is the number of requirements (or objects, or states) with an executed, passed test and $N_{total}$ is the total. For example, 188 of 200 requirements tested gives $C = 188/200 \times 100 = 94\%$. Coverage is a progress indicator and not proof of quality, because a test can be shallow. Exit criteria should state both coverage and defect conditions.

### Test Environments and Simulation

Testing on the live plant is risky and often impossible before startup, so simulation is central.

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Tag simulator on the HMI platform | Internal or OPC simulator drives tag values | Quick and inexpensive for object and screen tests | Does not exercise controller logic |
| PLC emulator/virtual controller | Vendor tool that runs the real control program on a PC | Tests real logic and structures, and supports closed-loop checks | Licensing and fidelity vary, and timing may differ from hardware |
| Real PLC on a test bench | Actual controller hardware with simulated I/O | Realistic communication and timing | Hardware and setup effort |
| Process model (soft plant) | Mathematical model of tanks, pumps, valves, and so on | Enables dynamic scenarios, upsets, and training | Model fidelity limits realism |
| Hardware-in-the-loop | Real controller connected to a simulator of the plant I/O | High realism for sequence and loop testing | Highest cost and complexity |

**Example: Simple Process Simulation for Testing (IEC 61131-3 Structured Text)**

A small tank model lets an HMI be exercised with realistic level changes. This is a teaching example and not a validated plant model.

```iecst
FUNCTION_BLOCK FB_TankSim
VAR_INPUT
    iInletOpen   : BOOL;     // inlet valve command
    iPumpRunning : BOOL;     // outlet pump running
    iDt          : REAL;     // scan period in seconds
END_VAR
VAR_IN_OUT
    Level        : REAL;     // percent, 0 to 100
END_VAR
VAR
    rInRate      : REAL := 2.0;   // percent per second when inlet open (illustrative)
    rOutRate     : REAL := 1.5;   // percent per second when pump running (illustrative)
END_VAR

IF iInletOpen THEN
    Level := Level + rInRate * iDt;
END_IF;
IF iPumpRunning THEN
    Level := Level - rOutRate * iDt;
END_IF;

// Clamp to physical limits
IF Level > 100.0 THEN Level := 100.0; END_IF;
IF Level < 0.0   THEN Level := 0.0;   END_IF;
```

**Output**

With the inlet open and the pump stopped, the level rises at 2 percent per second until it clamps at 100 percent, which can be used to test high-level alarms and interlock indications on the HMI. The rates are placeholders, and real behavior depends on the actual tank and flows.

**Key Points**

- Keep simulation logic **separate** from production logic, and make it impossible to leave simulation active in the delivered system. Use clearly labeled simulation modes, and remove or disable simulator code before go-live under change control.
- State the limits of the simulator in the test record. A passed test on a simple simulator does not prove behavior on the real plant.

### Object and Library Testing

Reusable symbols and faceplates are tested once against a **state matrix** so that every instance inherits verified behavior. For the design of parameterized per-device displays and their command handshake, see the topic *Faceplates and Reusable Objects*.

| Test | Expected Result |
| --- | --- |
| Every state of the device | Correct color, shape, and text for stopped, running, faulted, manual, and bad quality |
| Quality overlay | Bad or uncertain data is visibly distinct from "off" |
| Command handshake | A command sets a request, the controller decides, and the HMI shows the controller status |
| Interlock and permissive display | Each condition shows true or false correctly |
| Longest text and largest values | No clipping or overlap |
| Multiple instances | Each faceplate shows only its own device data |
| Security | Controls are disabled or rejected for unauthorized users |
| Missing member in the data type | Failure is visible and does not silently show a normal state |

### Functional and Integration Testing

#### Signal and Tag Verification

| Check | Method |
| --- | --- |
| Tag binding correctness | Force or simulate each controller value and confirm the correct screen element changes |
| Scaling and units | Compare displayed engineering values with known inputs (for example, 4 mA, 12 mA, 20 mA mapped to range limits) |
| Command path | Issue each command and confirm controller receipt and the resulting status |
| Write limits | Attempt values below, at, and above limits and confirm authoritative rejection in the controller |
| Quality handling | Disconnect a device and confirm bad-quality display and communication alarm |

A scaling check for a linear analog signal compares the displayed value to the expected value from:

$$x = x_{min} + \frac{I - I_{min}}{I_{max} - I_{min}} \times (x_{max} - x_{min})$$

where $I$ is the input signal and $[I_{min}, I_{max}]$ and $[x_{min}, x_{max}]$ are the signal and engineering ranges. For a 4–20 mA transmitter spanning 0–200 degrees C, a 12 mA input should display $0 + \frac{12 - 4}{20 - 4} \times 200 = 100$ degrees C. The acceptable tolerance is set by the project specification.

#### Navigation and Display Checks

- Every navigation button leads to the correct screen, and the back path works.
- Screen call-up times meet the specified targets on the target hardware.
- Alarm banner remains visible on every screen and is not covered by popups.
- Process graphics match the current P&IDs, including tag names and equipment labels.
- Consistent color, font, and symbol use across screens, consistent with the site display standard.

#### Alarm Testing

Alarm tests exercise the full chain from the controller to the operator. For alarm states, priorities, and display components, see the topic *Alarm Displays on HMI*.

| Test Case | Expected Result |
| --- | --- |
| Trigger each alarm | Appears with correct text, priority, area, time, and value |
| Acknowledge | State changes and audible silences as designed |
| Return to normal | Displays and clears according to configuration |
| Deadband and on-delay | A noisy input does not cause repeated activation |
| Shelve and unshelve | Alarm moves to the shelved list and returns after expiry |
| Flood simulation | Display stays responsive, with highest priority visible |
| Multi-station behavior | Acknowledgment and silence propagate as designed |
| Alarm response information | Help or rationalization text opens for the alarm |

Alarm count against the project's alarm rationalization list should be verified: every configured alarm should exist in the list, and the list should not contain alarms missing from the system.

#### Trend and History Testing

For trend and historian design, see the topic *Trends and Historical Charts*.

- Logged tags match the logging specification (interval, deadband, retention).
- A communication outage appears as a gap and not a straight line.
- Short spikes remain visible at long time spans.
- Live versus historical mode is clearly indicated.
- Exported data matches displayed data, including units and timestamps.

#### Recipe and Data Entry Testing

For recipe handling and entry validation, see the topic *Recipe Screens and Data Entry*.

- Out-of-range and wrong-type entries are rejected with a clear reason.
- Downloads during a disallowed process state are rejected by the controller.
- A failed transfer leaves the active recipe unchanged.
- Edited-but-not-downloaded values are visibly distinct from active values.
- Audit records show user, time, old value, new value, and reason.

#### Security and Access Testing

For roles, authentication, and audit design, see the topic *User Management and Access Control*.

- Each role can perform only its permitted actions, including via crafted requests that bypass hidden buttons.
- Inactivity timeouts and logins behave as specified, and view-only access and alarm visibility remain.
- Audit entries exist for each test action and cannot be modified by users.
- Default credentials are removed or disabled before handover.

#### Multi-Language and Remote Client Testing

- For multilingual projects, switch every language at runtime and check clipping, glyph coverage, number formats, and alarm text, as described in the topic *Multi Language Support*.
- For web and mobile clients, test supported browsers, devices, touch targets, connection loss, and remote write limits, as described in the topic *Mobile and Web Based HMIs*.

#### Performance and Communication Testing

For performance targets and communication tuning, see the topic *HMI Performance and Communication Optimization*.

- Measure screen call-up time and update latency against targets.
- Test with maximum planned clients and a simulated alarm flood.
- Run a long-duration soak test to detect memory or handle growth.
- Verify behavior under communication loss and recovery, and under server or network failover where redundancy exists.

### Failure and Abnormal-Condition Testing

Normal-operation tests are insufficient. Abnormal tests find the hazards.

| Scenario | What to Verify |
| --- | --- |
| Controller offline | All dependent values show bad quality, a communication alarm is raised, and no stale value appears normal |
| HMI server restart | Active alarms and states are restored as designed, and clients reconnect |
| Network interruption on a client | Clear connection-lost indication, and no replay of queued process commands |
| Power loss and restart | Controller and HMI return to a defined, safe state, and retained recipes and settings are as designed |
| Database or historian unavailable | Operation continues, logging uses store-and-forward where configured, and status is visible |
| Rejected command | Operator receives an explicit reason, and the display reflects the true state |
| Simultaneous conflicting commands from two stations | Controller arbitrates deterministically, and both stations show the resulting state |
| Time source loss | Timestamps and alarm sequencing behavior are as documented |
| License or certificate expiry | Behavior and warnings are as expected, with no sudden loss of visibility |

Fault injection should be coordinated with process and safety personnel, and any test that could affect real equipment must be controlled by an approved procedure.

### Acceptance Testing: FAT and SAT

| Aspect | FAT | SAT |
| --- | --- | --- |
| Location | Integrator or vendor facility | Operating site |
| Equipment | Real or emulated controllers, simulated I/O | Installed field devices and equipment |
| Focus | Software functions, screens, alarms, sequences, security | Installed integration, real instruments, network, final performance |
| Witnesses | Customer, integrator | Customer, integrator, operations |
| Output | FAT report with deviations | SAT report, punch list, handover acceptance |

**Acceptance documentation**

- Approved test procedures with unique test IDs
- Completed test sheets with expected versus actual results and signatures
- Deviation and concession log with approved disposition
- Software and configuration version identification
- Evidence such as screenshots, exported logs, and alarm journal extracts
- A punch list of open items with owners and due dates

A passed FAT does not guarantee a passed SAT, because installed instruments, network conditions, and real process behavior can reveal new issues. Plan time for site retest.

### Regression Testing and Change Control

Each change (a new screen, a modified alarm limit, a library update, a software patch) can affect existing behavior.

| Practice | Rationale |
| --- | --- |
| Change request with impact assessment | Identifies what could be affected |
| Test in a staging environment first | Protects the running plant |
| Re-run a defined regression suite | Detects unintended side effects |
| Update test cases and documentation | Keeps records aligned with the system |
| Version-control projects and libraries | Enables comparison and rollback |
| Record who approved and deployed | Supports accountability and audits |
| Backup before deployment | Allows restoration |

A **library update** is high impact because it can change every instance of an object. Test the library on the full state matrix and on a representative sample of pages before releasing it.

### Usability and Human Factors Testing

Usability testing checks that real users can complete tasks efficiently and correctly. It complements functional testing, because a display can function correctly and still mislead.

| Method | Description | Typical Findings |
| --- | --- | --- |
| Heuristic/standards review | Expert checks displays against the site standard and ANSI/ISA-101.01-style principles | Inconsistent colors, cluttered layouts, poor hierarchy |
| Task-based walkthrough | Operators perform realistic tasks while observers note difficulties | Unclear navigation, missing information |
| Scenario/upset exercises | Operators respond to simulated abnormal events | Alarm overload, hard-to-find information |
| Think-aloud sessions | User narrates reasoning while working | Misinterpretation of labels and symbols |
| Time-on-task measurement | Time and error count for key tasks | Slow or error-prone workflows |
| Questionnaire/interview | Structured feedback after use | Preferences and pain points |
| Readability checks | Viewing distance, lighting, font size on target hardware | Unreadable text, glare |

Typical task success rate:

$$S = \frac{N_{success}}{N_{attempts}} \times 100\%$$

For example, 17 successful completions in 20 attempts gives $S = 85\%$. Targets are set per project, and failures should be analyzed for design causes rather than blamed on users.

Include operators in the review **early**, because late discovery of workflow mismatches is expensive. Test with representative users, including night-shift and less experienced staff where relevant.

### Operator Training Program

#### Training Needs Analysis

Training begins by identifying who needs what.

| Role | Typical Training Content |
| --- | --- |
| Operator | Navigation, process overview, alarm response, routine operations, abnormal and emergency responses |
| Shift supervisor | Operator content plus approvals, shelving authority, recipe management, reporting |
| Maintenance technician | Diagnostics, device faceplates, bypass and override procedures, calibration checks |
| Control/automation engineer | Architecture, configuration, library use, backup and restore, security administration |
| Administrator | User management, patching, backup, audit review |
| New starter | Foundational process knowledge plus HMI basics |

#### Training Methods

| Method | Description | Best For |
| --- | --- | --- |
| Classroom/instructor-led | Presentation and discussion | Concepts, standards, philosophies |
| Hands-on on the real HMI (training mode) | Practice on the actual interface with simulated or isolated data | Navigation and routine tasks |
| Operator Training Simulator | HMI coupled to a dynamic process model | Upsets, startups, shutdowns, emergencies |
| Scenario drills | Scripted abnormal events with defined expected responses | Alarm handling and decision-making |
| On-the-job training with a mentor | Supervised work in the live plant | Real-world context and local practices |
| E-learning | Self-paced modules | Basics, refreshers, policy updates |
| Job aids | Quick-reference cards and embedded help | Infrequent tasks |
| Walk-throughs of P&IDs against screens | Mapping physical plant to displays | Process understanding |

```mermaid
flowchart TD
    A["Training Needs Analysis: Roles and tasks"] --> B["Define Learning Objectives and Competency Criteria"]
    B --> C["Develop Materials: Slides, exercises, scenarios, job aids"]
    C --> D["Prepare Training Environment: Training mode or simulator"]
    D --> E["Deliver Training"]
    E --> F["Assess Competency: Practical tests and scenarios"]
    F --> G{"Competent?"}
    G -- No --> H["Coach and Retrain"]
    H --> F
    G -- Yes --> I["Record and Authorize for Duties"]
    I --> J["Refresher and Change-Triggered Retraining"]
    J --> A
```

#### Training Environment Design

| Option | Description | Considerations |
| --- | --- | --- |
| Dedicated training system | Separate HMI server and clients connected to a simulator | Safest, and allows any scenario without plant risk |
| Training mode on the production HMI | Same software, with tags redirected to a simulator | Realistic but must be impossible to confuse with live mode |
| Offline replica | Copy of the project on a PC with simulated tags | Inexpensive, with limited process realism |
| Live plant shadowing | Observation of real operations | Context, with limited hands-on practice |

**Key Points**

- A training environment must be **unmistakable**. Use a prominent, persistent banner and distinct appearance so that no one can mistake simulated data for live data, and make it technically impossible for training sessions to write to real controllers.
- Keep the training HMI **version-aligned** with the production HMI, so operators do not learn screens that differ from the plant.

#### Training Content for Alarm Response

Alarm response training connects the display to action. For each key alarm, trainees should learn:

| Item | Content |
| --- | --- |
| Meaning | What the alarm indicates and how it is generated |
| Consequence | What could happen if no action is taken |
| Response | The expected operator actions and the related displays |
| Time available | How long the operator has to respond |
| Escalation | Who to inform and when |
| Related alarms | Alarms that commonly appear together |

This information normally originates from the alarm rationalization records and is linked from the alarm display for reference during operation.

#### Training Scenarios

| Scenario Type | Example |
| --- | --- |
| Normal startup | Bring a pump station online from standby |
| Normal shutdown | Shut down a unit in the correct sequence |
| Mode change | Switch a device from automatic to manual and back |
| Single alarm | Respond to a high-level alarm |
| Multiple related alarms | Loss of a utility causing several alarms |
| Alarm flood | Prioritize during a plant upset |
| Instrument failure | Recognize a frozen or bad-quality transmitter |
| Communication loss | Respond to a controller offline condition |
| Equipment failure | Handle a tripped pump and switch to standby |
| Emergency | Follow the emergency procedure, including when the HMI is unavailable |
| HMI loss | Operate or reach a safe state using local controls and procedures |

An effective drill includes **injected faults** at defined times, **observers** with a checklist, and a **debrief** that compares actions with the expected response.

### Competency Assessment

Training attendance does not prove competence. Assessment should be task-based and recorded.

| Assessment Method | Description |
| --- | --- |
| Practical demonstration | Trainee performs defined tasks on the HMI or simulator |
| Scenario evaluation | Trainee responds to an injected event, assessed against criteria |
| Written/oral questioning | Checks understanding of process, alarms, and procedures |
| Observation on the job | Assessor observes real operations |
| Time and error metrics | Measures speed and accuracy for key tasks |

An example competency scoring approach uses weighted criteria:

$$Score = \sum_{i=1}^{n} w_i \cdot s_i, \qquad \sum_{i=1}^{n} w_i = 1$$

where $s_i$ is the score on criterion $i$ (for example, as a fraction between 0 and 1) and $w_i$ is its weight. For instance, with weights 0.4 (correct alarm response), 0.3 (safe command use), 0.2 (navigation efficiency), and 0.1 (communication) and scores 0.9, 1.0, 0.8, and 0.7, the total is $0.4 \times 0.9 + 0.3 \times 1.0 + 0.2 \times 0.8 + 0.1 \times 0.7 = 0.89$. Pass marks are a site decision, and **critical-safety criteria should be pass/fail requirements** instead of being averaged away by higher scores elsewhere.

**Competency records** should hold the trainee, role, training and assessment dates, assessor, version of the HMI and procedures used, results, and any restrictions or required retraining. Authorization to perform tasks (for example, permission to shelve alarms or approve recipes) should be linked to recorded competency, and the HMI role assignment should reflect it. For role design, see the topic *User Management and Access Control*.

### Refresher and Change-Triggered Training

| Trigger | Action |
| --- | --- |
| New or modified screens | Brief walkthrough and updated job aids |
| Alarm limit or priority changes | Update alarm response material and inform affected operators |
| New equipment or process change | Training on new displays and procedures |
| Software upgrade changing behavior | Retrain on changed behavior |
| Incident or near miss | Review with the HMI, and update training scenarios |
| Time-based refreshers | Periodic drills, especially for rare emergencies |
| Staff changes and returns from long absence | Re-induction and reassessment |

A change management process should include a **training impact** question: does this change affect what operators see or do? If yes, training and documentation are part of the change package and must be completed before or at go-live.

### Documentation and Operator Support Materials

| Document | Purpose |
| --- | --- |
| Operator manual / quick-reference cards | Navigation map, common tasks, alarm summary basics |
| Screen and navigation map | Overview of the display hierarchy |
| Alarm response guide | Meaning, consequence, and action for each alarm |
| Standard operating procedures (SOPs) | Steps for operations that involve the HMI |
| Emergency procedures | Actions when the HMI or control system is unavailable |
| Embedded help or tooltips | Context-sensitive guidance |
| Glossary | Defined terms and abbreviations, including per language |
| Release notes | Summary of changes for each update |
| Administrator guide | Backup, restore, user management, and security procedures |

Documentation must stay current. Obsolete screenshots and procedures cause confusion, so version-control documents with the HMI project.

### Worked Example: Testing and Training for a Pump Station HMI Upgrade

**Situation:** a water pump station is upgrading its HMI. Operators, a supervisor group, and maintenance technicians will use the new system.

1. **Requirements to tests:** the functional design lists 120 requirements. A traceability matrix assigns one or more test cases to each, with 5 critical items (command safety, bad-quality display, alarm acknowledgment, role enforcement, recipe or setpoint rejection).
2. **Object testing:** the motor and valve faceplates are tested against the full state matrix on a developer workstation using a tag simulator, then library version 1.0.0 is frozen.
3. **Integration testing:** the HMI connects to a PLC emulator running the real control program. Commands, alarms, and write limits are tested. Out-of-range writes from a second client are confirmed to be rejected by the controller.
4. **Failure testing:** the emulated controller is stopped. All dependent values show bad quality, a communication alarm appears, and recovery is confirmed. The HMI server is restarted to confirm alarm restoration.
5. **Usability review:** three operators complete eight key tasks on the test system. Two tasks show hesitation at an unclear navigation label, which is renamed. Task success rises from 80% to 100% in the retest.
6. **FAT:** the customer witnesses the formal procedure. Two minor deviations are logged and one major defect (a missing alarm entry) is fixed and retested before acceptance.
7. **Training development:** a training mode with simulated tags is built, with a persistent "TRAINING" banner and write paths isolated from the real controllers. Scenarios include startup, a tripped pump with standby changeover, a high-level alarm, and a communication loss.
8. **Training delivery and assessment:** each operator completes classroom orientation, hands-on practice, and three scenarios. Competency is recorded with critical-safety criteria as pass/fail.
9. **SAT and commissioning:** loop and I/O checks confirm scaling and tag binding with real instruments. SAT repeats key alarm and command tests on site, and one network-related latency issue is corrected.
10. **Go-live and follow-up:** the library, project, and documents are version-controlled, with a rollback backup. A two-week review gathers operator feedback, and a refresher drill is scheduled.

### Test Case Template

| Field | Example |
| --- | --- |
| Test ID | `ALM-012` |
| Requirement reference | `REQ-045` |
| Objective | Verify high-level alarm appears, acknowledges, and returns to normal |
| Preconditions | Tank simulation active, operator logged in, no active alarms |
| Steps | 1. Raise level above the high limit. 2. Observe alarm. 3. Acknowledge. 4. Lower level below the limit minus deadband. |
| Expected result | Alarm appears in banner and summary with priority 2, text correct. Flashing stops on acknowledge. Alarm clears after return to normal and acknowledgment. |
| Actual result | (recorded during test) |
| Pass/Fail | (recorded) |
| Tester/witness/date | (recorded) |
| Software versions | HMI project v1.0.0, PLC program v1.0.0 |
| Evidence | Screenshot and journal export |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Testing only normal operation | Hazards in failure modes remain undiscovered | Include fault, loss, and recovery scenarios |
| Tests not tied to requirements | Gaps and unprovable coverage | Traceability matrix |
| Relying on the HMI to prove protection works | Unverified interlocks and limits | Test protection in the controller and safety system separately |
| Leaving simulation code or modes active | False data on live equipment | Separate simulation, change control, and go-live checklist |
| No usability testing with real operators | Confusing displays pass functional tests | Task-based sessions with representative users |
| Late involvement of operators | Expensive rework | Early reviews and prototypes |
| Training environment resembles production without clear marking | Operators confuse simulated and real data | Persistent banner and isolated write paths |
| Training version differs from production | Operators learn the wrong screens | Version-align training and production |
| Attendance recorded instead of competency | Untrained operators in role | Practical assessment and recorded authorization |
| No retraining after changes | Operators unaware of new behavior | Training impact in change control |
| Skipping regression tests after small changes | Unexpected breakage | Defined regression suite |
| Testing on a developer PC only | Problems on target hardware appear late | Test on target panels and clients |
| FAT treated as sufficient | Site-specific issues missed | Plan and resource SAT |
| Undocumented concessions | Unclear acceptance basis | Deviation log with approvals |
| Alarm response information absent in training | Slow or wrong response | Link rationalization content to alarm displays and training |
| Test data left in production | Confusing history and reports | Cleanup procedure and data separation |
| Emergency procedures untested for HMI-unavailable cases | Confusion during a real failure | Include HMI-loss drills |

### Documentation Checklist for Testing and Training

- Test plan with scope, environment, roles, entry and exit criteria
- Requirements-to-test traceability matrix
- Test cases and completed test sheets with evidence and signatures
- Simulator and emulator descriptions, with limitations
- Defect log and deviation or concession records
- FAT and SAT reports and punch lists
- Regression suite definition and execution records
- Usability test plans, findings, and resolutions
- Training needs analysis by role
- Training materials, scenarios, and job aids
- Training environment description and safeguards against live writes
- Competency criteria, assessments, and authorization records
- Refresher schedule and change-triggered training records
- Version identification for HMI, PLC program, library, and documents
- Operator manuals, alarm response guides, SOPs, and emergency procedures

**Conclusion**

HMI testing and operator training together establish that the interface is correct and that people can use it safely. Effective testing proceeds in stages from object tests and simulation through integration, FAT, and SAT, traces every requirement to a test, and deliberately exercises failure and abnormal conditions while keeping authoritative protection tested in the controller. Usability testing with representative operators finds problems that functional tests miss. Training builds on the same material: role-based needs analysis, hands-on practice in a clearly marked training environment or simulator, realistic scenarios, task-based competency assessment recorded against authorization, and retraining triggered by changes. Version control, change management, and regression testing keep both the system and the people aligned over the full lifecycle.

**Related Topics**

- FAT, SAT, and commissioning procedures for control systems
- Virtual commissioning and PLC emulation
- Operator Training Simulators and dynamic process models
- ANSI/ISA-101.01 HMI design lifecycle and usability evaluation
- Alarm rationalization and alarm response documentation
- GAMP-style computerized system validation in regulated industries
- Regression test automation for HMI projects
- Human factors engineering and cognitive workload
- Competency management and authorization systems
- Emergency response and loss-of-HMI procedures
- Version control and change management for HMI projects
- Incident review and feeding lessons learned into training