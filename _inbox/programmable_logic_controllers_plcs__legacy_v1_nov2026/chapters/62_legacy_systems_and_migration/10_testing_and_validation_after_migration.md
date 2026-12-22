## Testing and Validation After Migration


Testing and validation after migration is the structured set of activities that prove a migrated control system (new PLC hardware, converted or rewritten logic, re-mapped I/O, upgraded HMI/SCADA and networks) performs the same required functions as the legacy system, or performs deliberately changed functions as specified, safely and repeatably. It combines code verification, simulation, wiring and I/O checks, functional and integration testing, performance measurement, safety and cybersecurity confirmation, controlled cutover, and post-startup monitoring. Evidence is collected at each stage so that the owner can approve the system for production.

**Key Points**

- A migration has no clean-sheet specification. The **legacy system's observed behavior is the de facto specification**, so an accurate pre-migration baseline is the foundation of every later test.
- Automated code conversion does not guarantee equivalent behavior. Differences in scan model, timers, math, data types, retentive memory, fault handling, and I/O update timing can change process outcomes even when the logic looks identical.
- Testing is **risk-based**: safety functions, interlocks, and critical control loops receive full verification, while low-risk functions may be sampled.
- Every test needs a requirement, a procedure, expected results, acceptance criteria, an executor, a witness where required, and a retained record.
- Cutover is not complete until a rehearsed **rollback plan** exists and the exit criteria for post-startup monitoring are met.
- Regulatory, safety, and cybersecurity obligations (for example GAMP 5, IEC 61511, IEC 62443) depend on the industry and jurisdiction. Confirm the applicable standards and editions for the site.

### Terminology and Refreshers

| Term | Meaning |
| --- | --- |
| Verification | Confirming the system was built correctly against its design (code, wiring, configuration) |
| Validation | Confirming the system does what the process actually needs in its operating environment |
| Testing | The execution activity that produces evidence for verification and validation |
| Scan cycle | The repeating PLC execution loop: read inputs, execute logic, write outputs, service communications. Scan time is the duration of one loop |
| FAT (Factory Acceptance Test) | Testing at the supplier or integrator site before shipment, usually using simulated I/O |
| SAT (Site Acceptance Test) | Testing at the installed location with real field devices and process connections |
| MOC (Management of Change) | The formal process that reviews, approves, and documents changes to a process or control system |
| Baseline | A recorded snapshot of legacy program, configuration, data, and behavior taken before migration |
| Regression test | A repeat of earlier passed tests after any change, to detect unintended side effects |
| Equivalence | The migrated system produces outputs within defined tolerances for the same inputs and conditions |
| Hypercare | A defined period of intensified support and monitoring after go-live |

### Why Post-Migration Validation Differs from New-Build Commissioning

| Factor | New build | Migration |
| --- | --- | --- |
| Reference specification | Written functional specification | Legacy behavior, often incompletely documented |
| Undocumented logic | Rare | Common (field patches, bypasses, operator workarounds) |
| Operator expectations | Learned from scratch | Strong habits built around legacy quirks |
| Process downtime | Not yet producing | Short outage windows, production pressure |
| Rollback | Not applicable | Required and must be rehearsed |
| Source-code reliability | Authoritative | May not match the running program (unsynchronized backups) |
| Hidden dependencies | Few | Other systems may read legacy registers, addresses, or timing |

### Validation Strategy and Planning

#### Migration Approach and Test Depth

| Approach | Description | Typical validation emphasis |
| --- | --- | --- |
| Like-for-like conversion | Automated or manual translation to the new platform with the same architecture | Behavioral equivalence, conversion artifacts, timing |
| Re-engineered logic | Rewritten to current standards, same process functions | Requirements traceability, full functional testing |
| I/O-retained (hybrid) | New CPU with existing field wiring or I/O racks | I/O mapping, address translation, signal scaling |
| Full replacement | New controllers, I/O, field wiring, and networks | Wiring checks, loop checks, full SAT |
| Phased/rolling | Area-by-area cutover with interim coexistence | Interface testing between old and new, partial cutover rollback |

#### Risk-Based Scope

| Criticality class | Examples | Minimum validation |
| --- | --- | --- |
| Safety-related | Emergency shutdown, burner management, safety interlocks | 100% functional test, independent witness, proof of response time |
| Process-critical | Primary control loops, batch sequences, product-quality functions | 100% functional test, dynamic loop response comparison |
| Operational | Standard motor control, conveyor sequencing | Full I/O check, sampled functional tests |
| Informational | Status displays, non-critical counters | Sampled checks, data comparison |

#### Entry and Exit Criteria

**Entry criteria (examples):**

- Approved MOC and migration design documents
- Frozen baseline backups (program, HMI, drive parameters, network configs)
- Approved test plan and protocols with traceability matrix
- Calibrated test equipment
- Resolved critical findings from the previous phase

**Exit criteria (examples):**

- All critical and major test cases passed; no open critical or major defects
- Minor defects have approved dispositions and owners
- Deviations documented and approved by the responsible authority
- As-built documentation updated and backups of the validated configuration stored under version control

#### Test Deliverables

- Validation or test master plan
- Requirements and traceability matrix
- Executed test protocols with signatures and dates
- Deviation and defect log
- Simulation and comparison reports
- Cutover and rollback procedure
- Final validation summary report

### Baseline Capture Before Migration

The baseline defines "correct" for equivalence testing. Capture it while the legacy system is still running.

| Baseline item | Purpose |
| --- | --- |
| Program upload and verified compare against offline source | Confirms the source matches the running logic |
| I/O list with addresses, tags, ranges, units, and wiring | Basis for address mapping and I/O checkout |
| Setpoints, limits, alarm thresholds, and recipes | Data validation after transfer |
| PID gains, time bases, and output limits | Loop equivalence |
| Timer and counter presets, retained values | Behavioral parity |
| Scan time, task rates, and I/O update rates | Performance comparison |
| Process trends (normal operation, startup, shutdown, upsets) | Dynamic comparison data |
| Interlock and sequence behavior (observed, video, operator interviews) | Captures undocumented behavior |
| Communication maps (registers, tags, message types) | Interface regression |
| Drive parameters and device configurations | Restoring field device state |
| As-found calibration data | Distinguishes instrument error from migration error |
| Alarm and event history | Typical event patterns for comparison |

Record file hashes or version identifiers of each backup so the baseline can be proven unchanged later.

### Test Levels and Phases

```mermaid
flowchart TD
    A["Capture legacy baseline"] --> B["Static verification: code review and conversion audit"]
    B --> C["Offline simulation or emulation"]
    C --> D["FAT with simulated I/O"]
    D --> E{"Exit criteria met?"}
    E -- "No" --> F["Log defect, correct, regression test"]
    F --> C
    E -- "Yes" --> G["Installation checks and I/O checkout"]
    G --> H["Loop checks and calibration"]
    H --> I["Functional, interlock, and safety tests"]
    I --> J["Integration tests: HMI, SCADA, networks, drives"]
    J --> K["Failure mode and power cycle tests"]
    K --> L{"SAT criteria met?"}
    L -- "No" --> F
    L -- "Yes" --> M["Cutover rehearsal and go/no-go review"]
    M --> N["Cutover"]
    N --> O["Parallel run or monitored operation"]
    O --> P["Hypercare and final validation report"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="900" height="270" role="img">
<title>Post-Migration Validation Phases (svg_diagram)</title>
<rect x="0" y="0" width="900" height="270" fill="#ffffff" />
<text x="450" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Post-Migration Validation Phases (svg_diagram)</text>
<rect x="10" y="70" width="130" height="80" rx="6" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="75" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1f3a6e">1. Baseline</text>
<text x="75" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1f3a6e">Capture</text>
<rect x="160" y="70" width="130" height="80" rx="6" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="225" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1f3a6e">2. Static</text>
<text x="225" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1f3a6e">Verification</text>
<rect x="310" y="70" width="130" height="80" rx="6" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="375" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1f3a6e">3. Simulation</text>
<text x="375" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1f3a6e">and FAT</text>
<rect x="460" y="70" width="130" height="80" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="525" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#6b4e16">4. I/O and</text>
<text x="525" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Loop Checks</text>
<rect x="610" y="70" width="130" height="80" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="675" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#6b4e16">5. Functional and</text>
<text x="675" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Integration SAT</text>
<rect x="760" y="70" width="130" height="80" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="825" y="105" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1b7f3b">6. Cutover and</text>
<text x="825" y="123" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Hypercare</text>
<line x1="140" y1="110" x2="158" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="290" y1="110" x2="308" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="440" y1="110" x2="458" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="590" y1="110" x2="608" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="740" y1="110" x2="758" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />

<text x="75" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Legacy behavior</text>

<text x="75" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">is the reference</text>

<text x="375" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Logic proven</text>

<text x="375" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">before install</text>

<text x="675" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Real devices,</text>

<text x="675" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">real process</text>

<text x="825" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Rollback ready</text>

<line x1="75" y1="225" x2="825" y2="225" stroke="#999999" stroke-width="1" stroke-dasharray="4 4" />
<text x="450" y="248" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#444444">Defects found at any phase return to correction and regression testing</text>
</svg>

#### Phase Summary

| Level | Objective | Environment | Typical evidence |
| --- | --- | --- | --- |
| Static verification | Confirm converted code, tags, and configuration match design | Offline engineering workstation | Review checklists, compare reports, cross-reference tables |
| Simulation | Exercise logic without hardware | PLC emulator, simulation software, soft PLC | Simulation logs, trend captures |
| FAT | Prove hardware, firmware, and logic at the supplier | Test bench with I/O simulators | Signed FAT protocols, witness records |
| I/O checkout | Prove each signal from field to PLC address | Installed site, de-energized then energized | I/O check sheets |
| Loop check | Prove analog scaling, units, and alarms end to end | Site with calibrator | Loop check records |
| Functional/SAT | Prove sequences and control strategy with real equipment | Site, with or without product | SAT protocols |
| Integration | Prove HMI, SCADA, MES, drives, and network behavior | Site | Interface test records |
| Fault injection | Prove safe behavior on failure | Site or bench | Fault test records |
| Parallel/hypercare | Detect issues under real production conditions | Live | Monitoring logs, issue log |

#### 1. Static Verification and Conversion Audit

Static verification examines code and configuration without executing them.

- **Source-to-running match:** Verify that the legacy source file matches the program actually running in the controller (upload and compare). A mismatch means the baseline is unreliable.
- **Conversion tool report review:** Resolve every warning, unsupported instruction, and manual-conversion marker.
- **Address and tag mapping audit:** Confirm that each legacy address maps to exactly one new tag with the correct data type, scaling, and units. Check for duplicates, orphan tags, and unused tags.
- **Cross-reference review:** Verify that every output coil or output tag has the intended number of writers. Multiple writers to one output behave differently on different platforms.
- **Logic review checklist:** Look for dead code, undocumented bypasses, hard-coded values, and legacy workarounds that no longer apply.
- **Instruction semantics review:** Inspect every instruction category listed in the platform differences table below.
- **Standards compliance:** Verify naming, comments, and structure against the new platform's programming standard.
- **Configuration audit:** Verify module configuration, safety settings, task periods, network addressing, and security settings.

#### 2. Offline Simulation and Emulation

Simulation allows repeated, safe testing before any hardware is installed.

- Use a PLC emulator or soft PLC when available. Simulated behavior may differ from real hardware in timing and diagnostics, so simulation does not replace on-hardware tests.
- Drive inputs from scripted stimulus files and record outputs for comparison with legacy recordings.
- Simulate abnormal conditions: sensor failure, out-of-range values, simultaneous events, and communication loss.
- Where practical, simulate the process (a simple plant model) to test closed-loop behavior.

#### 3. Factory Acceptance Test

- Use the actual production controller, modules, and firmware versions where possible.
- Simulate field I/O with switches, potentiometers, calibrators, or an I/O simulator.
- Test every discrete input and output, analog scaling (0, 25, 50, 75, 100% of span), alarms, and sequences.
- Record firmware and software versions of every component. A change in firmware after FAT should trigger regression testing.

#### 4. Installation, I/O Checkout, and Loop Checks

After installation, confirm each signal path physically and functionally. Wiring correctness (conductor-to-terminal verification) is a de-energized check. An **I/O checkout** is the energized check that a field device change appears at the correct PLC address and an output command operates the correct device.

| Signal type | Check | Acceptance |
| --- | --- | --- |
| Discrete input | Operate device, observe the tag | Correct tag changes state, correct polarity (N.O./N.C.) |
| Discrete output | Force or command output, observe device | Correct device operates, correct state on fault and stop |
| Analog input | Inject signal at 0, 25, 50, 75, 100% | Engineering value within accuracy limit |
| Analog output | Command value, measure with meter | Output current or voltage within accuracy limit |
| Thermocouple/RTD | Inject simulated temperature or compare to reference | Within module and sensor accuracy |
| Encoder/high-speed | Rotate or simulate pulses | Correct count, direction, and scaling |
| Alarm limits | Drive past limit | Alarm raises, clears with hysteresis as designed |

**Example**

A 4–20 mA pressure transmitter spanning 0–10 bar is migrated to an analog input module. Assume the module reports the nominal range as raw counts 0 to 27648 (a common convention on some platforms; confirm with the module datasheet). The standard linear scaling is:

$$EU = EU_{min} + \frac{C - C_{min}}{C_{max} - C_{min}}\left(EU_{max} - EU_{min}\right)$$

At a 12 mA input (50% of span), the raw count is 13824:

$$EU = 0 + \frac{13824 - 0}{27648 - 0}\left(10 - 0\right) = 5.00\ \text{bar}$$

If the converted logic retained the legacy scaling constant of 32767 counts instead:

$$EU_{wrong} = \frac{13824}{32767} \times 10 \approx 4.22\ \text{bar}$$

The error is about $0.78$ bar, or $7.8\%$ of span. This is a typical conversion defect that only an analog loop check at several points reveals.

#### 5. Functional and Sequence Testing

- Test each requirement in the functional specification (or the documented legacy behavior).
- Test **normal sequences** (startup, running, shutdown, product changeover), **manual and automatic modes**, and **transfers between modes** (bumpless transfer).
- Test **interlocks and permissives** individually: for each, create the condition and confirm the correct trip, indication, and reset behavior.
- Test **alarms** for correct priority, text, delay, hysteresis, acknowledgment, and shelving behavior.
- Test **boundary values** (just below, at, and just above limits), not only nominal values.
- Test **combinations and race conditions**, such as two inputs changing in the same scan.
- Verify **counters, totalizers, and timers** against known stimuli.
- Verify **recipes and batch data** transfer correctly (values, units, and limits).

#### 6. Control Loop Validation

Loops are sensitive to differences in algorithm form and time base.

| Parameter | Legacy form (examples) | Possible conversion | Check |
| --- | --- | --- | --- |
| Gain | Proportional band (PB, %) | $K_p = 100 / PB$ | Confirm direction and units |
| Integral | Repeats per minute $R$ | $T_i = 60 / R$ seconds | Confirm seconds vs minutes |
| Derivative | Minutes or seconds | Unit conversion | Confirm time base |
| Algorithm form | Parallel, series, or ISA-standard | Structural conversion of gains | Confirm which form each platform uses |
| Sample time | Fixed loop task period | Task or function block period | Confirm equal or compensated |
| Output limits and anti-windup | Fixed or configurable | Equivalent clamping | Confirm behavior at limits |

**Example**

A legacy controller is set with PB = 40% and 0.5 repeats per minute, and the new platform uses gain and integral time in seconds:

$$K_p = \frac{100}{40} = 2.5$$



$$T_i = \frac{60}{0.5} = 120\ \text{s}$$

If the new algorithm form differs (for example, series versus parallel), these simple conversions may not preserve the closed-loop response. Verify using step tests and compare response metrics such as rise time, overshoot, settling time, and steady-state error against the recorded baseline. Retune only under change control, and record the new values.

#### 7. Safety Function Validation

- Treat every safety function as requiring full revalidation after migration, regardless of how small the logic change appears. Apply the plant's functional safety procedures (for example, IEC 61511 for the process industry or the machinery standards applicable to the site) and any required independent assessment.
- Confirm that safety logic solver configuration, certified firmware versions, and safety parameters match the approved safety requirements specification.
- Measure the **safety function response time**, from detection to final element action, and compare it with the required process safety time.
- Verify safe states on power loss, loss of communication, module removal, and watchdog events.
- Verify bypass, override, reset, and maintenance procedures and their logging.
- Update the safety documentation and proof test procedures to reflect the new equipment.

#### 8. Communications and Integration Testing

| Interface | Tests |
| --- | --- |
| HMI/SCADA | Tag mapping, display values and units, alarm and event correlation, command writes and confirmations, security roles |
| Drives and smart devices | Parameter transfer, command and status word mapping, fault behavior, communication loss behavior |
| PLC-to-PLC | Data exchange mapping, update rate, handshake behavior, timeout handling |
| Historian/MES/ERP | Tag naming continuity, timestamp and quality codes, data gaps during cutover |
| Fieldbus/remote I/O | Node addressing, diagnostics, device replacement, redundancy switchover |
| Industrial protocols (for example Modbus, PROFINET, EtherNet/IP) | Register or tag maps, data types, byte and word order, update rates, connection limits |

Pay special attention to **byte and word order (endianness)** for 32-bit integers and floats, and to **data type width** changes (16-bit versus 32-bit), as these cause silent value corruption in third-party interfaces.

#### 9. Performance and Timing Verification

Measure, do not assume:

- **Scan time** (average and maximum) and **task execution time** under worst-case load, such as all alarms active and all communications running.
- **Input-to-output response time** for critical functions.
- **Network load and update-rate compliance** for cyclic connections.
- **HMI responsiveness** for alarm display and command execution.

For non-immediate I/O, an approximate worst-case response from input change to output change is:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

where $T_{filter}$ is the input filter delay, $T_{scan}$ is the scan time, and $T_{out}$ is the output module delay. For periodic tasks, utilization is:

$$U = \frac{T_{exec,max}}{T_{period}} \times 100\%$$

Define the allowable maximum utilization in the project specification. Leaving substantial headroom for future changes is common practice, but the specific limit is project-dependent.

**Example**

| Parameter | Legacy | Migrated |
| --- | --- | --- |
| Input filter | 10 ms | 3 ms |
| Scan time | 40 ms | 8 ms |
| Output delay | 10 ms | 1 ms |
| Worst-case response | $10 + 80 + 10 = 100$ ms | $3 + 16 + 1 = 20$ ms |

A faster response is not automatically an improvement. It can expose switch bounce previously hidden by the slower scan, cause pump or valve chatter, or break handshakes with partner devices that assumed a slower response. Evaluate the effect of timing changes on each dependent function.

#### 10. Fault Injection, Power Cycle, and Recovery Tests

| Scenario | Expected result to verify |
| --- | --- |
| Power loss and restoration | Retentive data preserved as specified; outputs return to safe or defined state; automatic restart behavior per design |
| CPU STOP/RUN transitions | Output state in STOP matches the design (hold, zero, or defined values) |
| First scan after download or restart | Initialization logic runs; no unintended actuation |
| Module failure or removal | Alarm raised; defined failure behavior; fault routines run |
| Communication loss to HMI, drives, or remote I/O | Timeout, alarm, and safe state per design |
| Sensor wire break or out-of-range signal | Detection, alarm, and fail-safe response |
| Redundancy switchover (if applicable) | Bumpless transition and no data loss |
| Program download and backup/restore | Restored system matches validated configuration |

#### 11. Regression Testing

After any defect fix, configuration change, or firmware update, repeat:

- The test that found the defect
- All tests touching the changed logic, tags, or modules
- A defined core regression suite (critical interlocks, key sequences, and loop checks)

Keep the regression suite automated or scripted where possible so it can be run quickly and identically.

#### 12. Cutover Rehearsal and Go/No-Go

Rehearse the cutover on the bench or during a planned shutdown to measure real durations and expose missing steps.

```mermaid
flowchart TD
    A["Pre-cutover checklist complete"] --> B{"Go/no-go review: criteria met?"}
    B -- "No" --> C["Defer cutover, resolve open items"]
    C --> A
    B -- "Yes" --> D["Secure process to safe state, isolate legacy"]
    D --> E["Back up final legacy state and data"]
    E --> F["Connect new controller and field wiring"]
    F --> G["Download validated program and configuration"]
    G --> H["Perform quick verification: I/O, key interlocks, comms"]
    H --> I{"Verification passed?"}
    I -- "No" --> J{"Fault resolvable within the cutover window?"}
    J -- "Yes" --> H
    J -- "No" --> K["Execute rollback to legacy system"]
    K --> L["Verify legacy restored, document root cause"]
    I -- "Yes" --> M["Restart process under supervision"]
    M --> N["Enter monitored operation and hypercare"]
```

Define in advance:

- Cutover window and the **point of no return** after which rollback is no longer practical
- Roles, communication channels, and decision authority
- The rollback procedure, including preservation of legacy hardware and wiring until hypercare ends
- Quick-verification tests that can be completed within the window

#### 13. Parallel Run and Shadow Mode

Where practical, run the new controller in **shadow mode** (reading the same inputs, computing outputs, but not driving the process) while the legacy controller continues to control. Compare outputs and internal states over representative operating periods.

- Shadow mode requires a safe way to feed identical inputs to both controllers (for example, parallel signal splitters, shared network data, or duplicate inputs) without degrading the legacy system.
- Timing differences mean outputs will not match sample for sample, so comparison uses tolerances and time windows (see the equivalence criteria below).
- Shadow mode does not exercise output wiring and final elements, so it complements, and does not replace, on-site output testing.

#### 14. Hypercare and Post-Startup Monitoring

- Assign dedicated support staff for a defined period [Inference: commonly several weeks, depending on process cycle length and risk].
- Monitor alarms, nuisance trips, scan time, communication diagnostics, and loop performance daily at first.
- Maintain an issue log with severity, root cause, and resolution.
- Observe infrequent events (seasonal changes, month-end processes, rare product changeovers) where possible before closing validation.
- Capture a final as-running backup after stabilization and issue the final validation report.

### Equivalence Criteria

Exact equality between legacy and migrated values is usually neither achievable nor necessary. Define criteria per signal class.

**Value tolerance**

$$\left|y_{new} - y_{legacy}\right| \le \max\left(\epsilon_{abs},\ \epsilon_{rel}\left|y_{legacy}\right|\right)$$

where $\epsilon_{abs}$ is an absolute tolerance (for example, instrument resolution) and $\epsilon_{rel}$ is a relative tolerance.

**Timing tolerance for event comparison**

$$\Delta t_{tol} \ge T_{resp,legacy} + T_{resp,new}$$

This is a conservative bound for comparing event timestamps when both controllers see the same input. Tighten it only with justification.

**Analog accuracy**

$$E_{\%span} = \frac{\left|EU_{measured} - EU_{reference}\right|}{EU_{max} - EU_{min}} \times 100\%$$

Acceptance limits come from the instrument and module specifications and the process requirements.

| Signal class | Typical comparison approach |
| --- | --- |
| Discrete outputs | Same state for the same conditions, within time window |
| Sequence steps | Same step order and transition conditions |
| Analog values | Tolerance per formula above |
| Timers and counters | Same elapsed or counted value within time-base resolution |
| Alarms | Same set of alarms with same priority and text, within time window |
| Control outputs | Same steady-state output; dynamic response within defined metrics |

### Platform Behavioral Differences to Validate

Behavior depends on the specific platforms and firmware versions involved. Treat the following as a checklist of areas to confirm in the vendors' documentation and by test.

| Area | Typical difference | Validation approach |
| --- | --- | --- |
| Execution order | Rung or network order, task priority, and program organization differ | Review execution order; test logic dependent on order |
| One-shot and edge detection | Memory bit handling and scan behavior differ | Test edge-triggered functions with single-scan inputs |
| Timers | Time base, resolution, accumulation, and reset behavior differ | Time-measure timers against a reference |
| Counters | Overflow and reset behavior, data width | Count past limits |
| Integer math | Word width, overflow, rounding, truncation | Boundary-value math tests |
| Floating-point | Precision and conversion behavior | Compare results at extremes and small differences |
| Data types | Signed or unsigned, bit packing, structure alignment | Review mappings and test interfaces |
| Retentive memory | What is retained on power loss or download | Power-cycle and download tests |
| First scan and initialization | Startup bits, initialization order | Cold and warm restart tests |
| Fault handling | Major and minor fault behavior, fault routines | Fault injection |
| I/O update model | Synchronous or asynchronous updates, immediate I/O | Timing measurements |
| Output state in STOP or fault | Hold last, zero, or configured safe value | Mode transition tests |
| String and message handling | Length limits, encoding | Test HMI and message interfaces |
| Communications | Connection limits, update rates, timeouts | Load and timeout tests |
| Security model | Accounts, password handling, ports, protections | Access and hardening tests |

### Test Case Design

#### Test Case Template

| Field | Content |
| --- | --- |
| Test ID | Unique identifier |
| Requirement reference | Requirement, interlock, or baseline item verified |
| Objective | What is being proven |
| Preconditions | System state, mode, forced values, equipment |
| Procedure | Numbered steps, each with an expected result |
| Acceptance criteria | Quantified pass/fail limits |
| Actual results | Recorded values and observations |
| Result | Pass, fail, or pass with approved deviation |
| Executed by / witnessed by | Names, signatures, dates |
| Defect reference | Linked defect ID if failed |

#### Example Test Cases

| ID | Requirement | Procedure | Expected result | Result |
| --- | --- | --- | --- | --- |
| TC-014 | Pump P-101 trips on low suction pressure | Set PT-101 simulated value below the low-low limit for longer than the trip delay | P-101 stops; alarm LL raised; restart blocked until reset | Pass |
| TC-021 | Tank level scaling | Inject 4, 8, 12, 16, 20 mA on LT-201 | HMI shows 0, 25, 50, 75, 100 percent within the specified error | Pass |
| TC-033 | Power restore behavior | Remove and restore controller power during running state | Retentive setpoints retained; motors remain off; operator restart required | Fail: setpoint reset to default (see defect D-07) |
| TC-040 | HMI-to-PLC command | Write setpoint 75.0 from HMI | PLC tag shows 75.0 within one second; value logged | Pass |

#### Traceability Matrix

| Requirement | Design element | Test case | Status |
| --- | --- | --- | --- |
| R-014 Low suction trip | FB_PumpControl, interlock I-14 | TC-014 | Passed |
| R-021 Level measurement accuracy | AI scaling block, module config | TC-021 | Passed |
| R-033 Power restore safe state | Retentive memory configuration | TC-033 | Failed, fix in progress |

Every requirement and every safety function should map to at least one executed test, and every test should trace back to a requirement.

#### Defect Classification

| Severity | Definition | Disposition |
| --- | --- | --- |
| Critical | Safety impact, uncontrolled process behavior, or loss of a critical function | Must be fixed and retested before progressing |
| Major | Significant function wrong or unreliable, workaround needed | Must be fixed or approved with documented mitigation |
| Minor | Cosmetic or low-impact function error | Scheduled fix with owner and date |
| Observation | Improvement suggestion | Logged for consideration |

### Practical Example: Automated Comparison of Legacy and Migrated Logs

The following Python script compares logged tag values from the legacy system and the migrated system (recorded under the same stimulus or during shadow mode) against per-tag tolerances. It requires `pandas` and assumes CSV files with columns `timestamp`, `tag`, and `value`. Adapt column names and tolerances to the actual data.

```python
import pandas as pd

ALIGN_WINDOW = pd.Timedelta("500ms")  # time-alignment tolerance (set from response-time analysis)

# Per-tag tolerances: absolute and relative (project-specific values)
TOLERANCES = {
    "TT101.PV": {"abs": 0.5, "rel": 0.00},
    "PT201.PV": {"abs": 0.0, "rel": 0.01},
    "LT301.PV": {"abs": 0.2, "rel": 0.005},
}


def load(path):
    df = pd.read_csv(path, parse_dates=["timestamp"])
    return df.sort_values("timestamp")


def compare_tag(legacy, new, tag, tol):
    a = legacy[legacy["tag"] == tag][["timestamp", "value"]].rename(columns={"value": "legacy"})
    b = new[new["tag"] == tag][["timestamp", "value"]].rename(columns={"value": "new"})

    # Align each legacy sample with the nearest migrated sample inside the window
    merged = pd.merge_asof(a, b, on="timestamp", direction="nearest", tolerance=ALIGN_WINDOW)
    unmatched = int(merged["new"].isna().sum())
    merged = merged.dropna(subset=["new"]).copy()

    merged["err"] = (merged["new"] - merged["legacy"]).abs()
    # limit = max(abs tolerance, relative tolerance * |legacy|)
    merged["limit"] = (merged["legacy"].abs() * tol["rel"]).clip(lower=tol["abs"])

    fails = merged[merged["err"] > merged["limit"]]
    return {
        "samples": len(merged),
        "unmatched": unmatched,
        "fails": len(fails),
        "max_err": float(merged["err"].max()) if len(merged) else float("nan"),
        "first_fail": fails["timestamp"].iloc[0] if len(fails) else None,
    }


def main(legacy_path, new_path):
    legacy, new = load(legacy_path), load(new_path)
    overall_ok = True
    for tag, tol in TOLERANCES.items():
        r = compare_tag(legacy, new, tag, tol)
        ok = r["fails"] == 0 and r["unmatched"] == 0
        overall_ok &= ok
        print(f"{tag}: samples={r['samples']} unmatched={r['unmatched']} "
              f"fails={r['fails']} max_err={r['max_err']:.2f} -> {'PASS' if ok else 'FAIL'}")
        if r["first_fail"] is not None:
            print(f"    first out-of-tolerance sample at {r['first_fail']}")
    return 0 if overall_ok else 1


if __name__ == "__main__":
    raise SystemExit(main("legacy_log.csv", "migrated_log.csv"))
```

**Output**

```text
TT101.PV: samples=3600 unmatched=2 fails=0 max_err=0.31 -> FAIL
PT201.PV: samples=3600 unmatched=0 fails=14 max_err=2.84 -> FAIL
    first out-of-tolerance sample at 2026-11-23 08:14:07
LT301.PV: samples=3600 unmatched=0 fails=0 max_err=0.12 -> PASS
```

The output above is illustrative. `TT101.PV` fails because two legacy samples have no migrated sample within the alignment window (a logging gap to investigate), and `PT201.PV` exceeds its relative tolerance, which suggests a scaling or filtering difference. Script behavior depends on how the logs were recorded and synchronized, so confirm that both systems share a common time source before trusting time alignment.

### Practical Example: Test Sequencer Function Block (IEC 61131-3 Structured Text)

A small test-harness function block can apply a stimulus and verify the response within a time limit. It is intended for bench, FAT, and SAT use only, and should be removed or disabled before production release under change control. Timer and function block details vary between platforms.

```iecst
FUNCTION_BLOCK FB_TestStep
VAR_INPUT
    Execute          : BOOL;            (* rising start; hold TRUE until Done *)
    Stimulus         : BOOL;            (* value applied to the stimulus output *)
    ExpectedResponse : BOOL;            (* required value of the monitored signal *)
    ActualResponse   : BOOL;            (* monitored signal *)
    MaxResponseTime  : TIME := T#500ms; (* allowed response time *)
END_VAR
VAR_OUTPUT
    Done        : BOOL;
    Pass        : BOOL;
    StimulusOut : BOOL;
    ElapsedTime : TIME;
END_VAR
VAR
    tmr   : TON;
    state : INT := 0;
END_VAR

CASE state OF
    0: (* Idle *)
        IF Execute THEN
            Done := FALSE;
            Pass := FALSE;
            StimulusOut := Stimulus;
            state := 1;
        END_IF;

    1: (* Apply stimulus and wait for response *)
        tmr(IN := TRUE, PT := MaxResponseTime);
        ElapsedTime := tmr.ET;
        IF ActualResponse = ExpectedResponse THEN
            Pass := TRUE;
            Done := TRUE;
            state := 2;
        ELSIF tmr.Q THEN
            Pass := FALSE;
            Done := TRUE;
            state := 2;
        END_IF;

    2: (* Report, then release when Execute drops *)
        tmr(IN := FALSE, PT := MaxResponseTime);
        IF NOT Execute THEN
            StimulusOut := FALSE;
            state := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

Record `ElapsedTime` in the test protocol as evidence of response time. Its resolution is limited by the scan time, so it is not a substitute for external timing measurement on safety-critical functions.

### Cybersecurity and Access Validation

- Confirm unused ports, services, and protocols are disabled and the controller's security features (user accounts, password protection, communication protection, firmware signature checks) are configured per the site security policy.
- Verify role-based access on the HMI/SCADA and engineering software, including write permissions for critical setpoints.
- Verify network segmentation, firewall rules, and remote access paths, and confirm that the architecture matches the approved design (for example, aligned with IEC 62443 zone and conduit concepts, where the site adopts that standard).
- Confirm that default credentials are changed, and that backup files and engineering workstations are protected.
- Confirm event logging, time synchronization, and audit trails operate as required.

### Regulated Industry Considerations

In pharmaceutical, medical, food, and other regulated sectors, migrations typically follow a computerized system validation framework, such as GAMP 5, with installation, operational, and performance qualification (IQ/OQ/PQ) stages. Electronic records and signatures may be subject to rules such as 21 CFR Part 11 or EU Annex 11. Typical expectations include documented risk assessments, approved protocols before execution, contemporaneous recording of results, independent review, and controlled deviation handling. Requirements and editions vary by jurisdiction and company policy, so confirm them with the quality unit.

### Documentation and Handover

| Document | Content |
| --- | --- |
| Validated program and configuration backup | Controller, HMI/SCADA, drives, network devices, with version identifiers and checksums |
| As-built drawings | Electrical, network, and I/O documentation reflecting field reality |
| Updated functional description | Actual implemented behavior, including approved changes |
| Test records | Executed, signed protocols and attachments |
| Deviation and defect log | Closed items with dispositions and approvals |
| Operating and maintenance procedures | Updated for the new platform |
| Spare parts and firmware inventory | Versions and locations |
| Training records | Operators, maintenance, and engineering staff |
| Final validation summary report | Scope, results, deviations, and approval to operate |

Store backups in version control with restricted write access, and keep an offline copy.

### Common Migration Defects and Their Detection

| Defect | Typical cause | Best detection method |
| --- | --- | --- |
| Wrong analog scaling | Legacy count range retained after module change | Multi-point loop check |
| Inverted or misrouted signal | Address mapping error, N.O./N.C. confusion | I/O checkout with real devices |
| Timer or counter behavior difference | Time base or accumulate semantics differ | Timed bench test |
| Edge-triggered logic misfires | One-shot semantics differ | Single-scan and rapid-toggle tests |
| Lost retentive data on restart | Retentive range not configured | Power-cycle test |
| Unintended output state on STOP or fault | Different default fault behavior | Mode transition and fault tests |
| Interface data corruption | Byte or word order, data width mismatch | Interface value tests with known patterns |
| Loop instability | Algorithm form or time base mismatch | Step test and trend comparison |
| Scan overrun | More code or faster tasks than hardware can support | Worst-case scan measurement |
| Nuisance trips after cutover | Faster response exposing noise or bounce | Hypercare monitoring, filter and delay review |
| Duplicate output writers | Conversion merged logic from multiple places | Cross-reference review |
| Missing legacy workaround | Undocumented logic not carried over | Operator interviews, behavior comparison |
| Alarm differences | Priority, deadband, or delay not migrated | Alarm configuration comparison and tests |

### Best Practices

- Begin planning validation at the migration design stage, not after conversion.
- Capture a thorough baseline and confirm that the source code matches the running program.
- Involve operators and maintenance staff early to document undocumented behaviors and workarounds.
- Require independent test execution or witnessing for safety and critical functions.
- Test boundaries, abnormal conditions, and fault responses, not only nominal operation.
- Automate comparisons and regression suites where possible, and keep scripts under version control.
- Put every change found during testing under change control, with regression testing.
- Keep the legacy system intact and restorable until hypercare is complete.
- Record firmware and software versions at every test stage, and retest on version change.
- Measure and document timing rather than relying on specification values.
- Define acceptance criteria numerically before testing starts.

### Common Pitfalls

- Assuming automated conversion preserves behavior without verifying it.
- Testing only the "happy path" and skipping interlocks, faults, and restart behavior.
- Using the wrong baseline (an outdated backup that differs from the running program).
- Declaring equivalence on logic comparison alone, without dynamic and timing comparison.
- Overlooking third-party systems that read controller data (reports, historians, remote monitoring).
- Compressing testing to fit the shutdown window, leaving no time for rollback.
- Leaving forced I/O, test code, or simulated values active after testing.
- Treating the first week of stable operation as proof, when infrequent events remain untested.
- Failing to update documentation and training before handover.

**Conclusion**

Testing and validation after migration provide the objective evidence that a replacement control system is safe, correct, and fit for production. Because the legacy system is the working reference, success depends on capturing its behavior accurately, verifying conversion results statically and dynamically, proving every signal and function from the field to the operator, measuring timing and loop performance, and rehearsing cutover with a workable rollback. Quantified acceptance criteria, traceable test records, and disciplined change control turn the migration from a risky substitution into a verifiable and auditable transition, and they give operations and maintenance a trustworthy baseline for the system's future life.

**Related Topics**

- Legacy program upload, documentation, and reverse engineering
- Automated code conversion tools and conversion audit techniques
- I/O address mapping and tag database migration
- PLC emulation and simulation environments
- Hardware-in-the-loop and digital twin testing
- Control loop retuning and algorithm conversion
- Functional safety revalidation and proof testing
- HMI/SCADA migration validation
- Network and protocol migration testing (fieldbus to industrial Ethernet)
- Cutover planning, rollback strategies, and shutdown scheduling
- Computerized system validation (GAMP 5, IQ/OQ/PQ)
- Operator and maintenance training for migrated systems
- Version control, backup, and configuration management for PLC projects
- Industrial cybersecurity validation (IEC 62443)