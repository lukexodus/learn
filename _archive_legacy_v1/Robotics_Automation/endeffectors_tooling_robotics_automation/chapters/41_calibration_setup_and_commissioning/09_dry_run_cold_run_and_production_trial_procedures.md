## Dry Run, Cold Run, and Production Trial Procedures


### Overview

After an end-effector has been mechanically installed, calibrated, and its pneumatic, vacuum, electrical, and sensor circuits have been checked, it must be proven in the **complete cell** under progressively more realistic conditions. Three staged activities do this:

- **Dry run:** the robot executes the program with the tool mounted but **without product** (and normally without process energy or media), to prove motion, sequencing, clearances, I/O, and timing.
- **Cold run:** the full cycle runs with **surrogate parts or mock-ups** and the process **de-energized or replaced by a safe stand-in** (no arc, heat, adhesive, paint, laser, or hazardous media), to prove handling, handover, and fault recovery.
- **Production trial:** the system runs **real parts at production conditions and rate** to prove quality, cycle time, reliability, and operator and maintenance readiness.

Terminology varies between companies and industries. Some use "cold commissioning" for everything done without product, and some use "air run" or "air cut" for a dry run. Define the terms in the project's test plan before starting, and use the definitions in the table below as a working convention.

| Aspect | Dry run | Cold run | Production trial |
| --- | --- | --- | --- |
| **Workpiece** | None | Surrogate (dummy, mock-up, weighted blank) | Real production parts |
| **Process energy or media** | Off | Off or replaced by a safe stand-in | On |
| **Speed** | Stepped ramp from reduced to full | Full programmed speed | Full production rate |
| **Main purpose** | Motion, clearances, I/O, sequencing | Handling, handover, faults, restart | Quality, cycle time, reliability, readiness |
| **Typical evidence** | Checklist, clearance records, timing logs | Test matrix results, fault-injection log | Capability, yield, OEE, failure statistics |
| **Main risk exposure** | Collisions with fixtures or tool crashes | Dropped surrogate parts, wrong handover | Scrap, rework, process hazards, line stoppage |

**Key Points**

- Each stage has **entry criteria** and **exit criteria**. Do not advance until the previous stage's exit criteria are met and signed off.
- **Safety functions are validated before any automatic motion.** A dry run is not a safe substitute for safety verification, because a tool crash at full speed is as dangerous without a part as with one.
- Ramp **speed and scope gradually**: single-step, then low speed, then full speed, with the person at the emergency stop and the zone clear.
- Test **abnormal cases** (missing part, double pick, dropped part, air loss, power loss, restart after stop), because production conditions generate them.
- Reliability claims need **sample sizes** that support them. A handful of successful cycles does not demonstrate a low failure rate.
- Any change to tool, program, or parameters after a stage is complete requires a **regression decision**: which earlier tests must be repeated.
- Standards, site rules, and the robot and tool manufacturers' manuals govern. Confirm applicable requirements (for example ISO 10218-1 and -2 for industrial robots and systems, ISO/TS 15066 for collaborative operation, and the machine's own risk assessment) for your installation.

---

### Position in the Commissioning Lifecycle

```mermaid
flowchart TD
    A["Component checks: calibration, vacuum, pneumatic, sensors"] --> B["Safety function verification and E-stop tests"]
    B --> C["Dry run: motion, clearances, I/O, timing"]
    C --> D{"Dry-run exit criteria met?"}
    D -- No --> E["Correct program, tool, fixtures or I/O"]
    E --> C
    D -- Yes --> F["Cold run: surrogate parts, no process energy"]
    F --> G{"Cold-run exit criteria met?"}
    G -- No --> H["Correct handling, handover, fault handling"]
    H --> F
    G -- Yes --> I["Production trial: real parts, production rate"]
    I --> J{"Trial acceptance criteria met?"}
    J -- No --> K["Root cause, corrective action, regression tests"]
    K --> I
    J -- Yes --> L["Baseline record, training, handover to operations"]
```

(svg_diagram) The same progression, showing how realism and exposure grow together, is shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" width="100%" font-family="sans-serif" font-size="12">
<title>Staged Proving Progression (svg_diagram)</title>
<text x="480" y="24" text-anchor="middle" font-size="15" font-weight="bold">Staged Proving Progression (svg_diagram)</text>
<rect x="20" y="60" width="250" height="150" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="145" y="86" text-anchor="middle" font-weight="bold">1. Dry run</text>
<text x="145" y="110" text-anchor="middle">No product, no process energy</text>
<text x="145" y="130" text-anchor="middle">Speed ramp: step, low, full</text>
<text x="145" y="150" text-anchor="middle">Proves: motion, clearance,</text>
<text x="145" y="168" text-anchor="middle">I/O, timing, tool envelope</text>
<text x="145" y="194" text-anchor="middle" fill="#555">Exposure: crash risk</text>
<rect x="355" y="60" width="250" height="150" rx="8" fill="#fff4e5" stroke="#333" />
<text x="480" y="86" text-anchor="middle" font-weight="bold">2. Cold run</text>
<text x="480" y="110" text-anchor="middle">Surrogate parts, process off</text>
<text x="480" y="130" text-anchor="middle">Full programmed speed</text>
<text x="480" y="150" text-anchor="middle">Proves: handling, handover,</text>
<text x="480" y="168" text-anchor="middle">faults, restart, recovery</text>
<text x="480" y="194" text-anchor="middle" fill="#555">Exposure: drops, jams</text>
<rect x="690" y="60" width="250" height="150" rx="8" fill="#e6f4ea" stroke="#333" />
<text x="815" y="86" text-anchor="middle" font-weight="bold">3. Production trial</text>
<text x="815" y="110" text-anchor="middle">Real parts, real process</text>
<text x="815" y="130" text-anchor="middle">Production rate and shifts</text>
<text x="815" y="150" text-anchor="middle">Proves: quality, yield,</text>
<text x="815" y="168" text-anchor="middle">reliability, readiness</text>
<text x="815" y="194" text-anchor="middle" fill="#555">Exposure: scrap, process hazards</text>
<line x1="270" y1="135" x2="353" y2="135" stroke="#333" marker-end="url(#a3)" />
<line x1="605" y1="135" x2="688" y2="135" stroke="#333" marker-end="url(#a3)" />
<text x="312" y="125" text-anchor="middle" fill="#555">gate</text>
<text x="647" y="125" text-anchor="middle" fill="#555">gate</text>
<rect x="20" y="235" width="920" height="40" rx="6" fill="#f5f5f5" stroke="#999" />
<text x="480" y="260" text-anchor="middle" fill="#444">Each gate requires: exit criteria met, results recorded, open issues classified, sign-off by the responsible people.</text>
</svg>

---

### Entry Criteria (Pre-Run Gate)

Do not start motion until each item is confirmed and recorded.

| Area | Required before the first automatic motion |
| --- | --- |
| **Safety** | Risk assessment available for the commissioning activity. Safety functions (emergency stop, guard interlocks, light curtains, safety-rated speed or position limits, enabling device) verified. Zone cleared, and the person at the emergency stop identified |
| **Robot configuration** | Tool center point (TCP), payload mass and center of mass, and mounting orientation entered and checked. Joint limits, workspace limits, and speed limits set |
| **End-effector hardware** | Mechanical fit, torque marks, cabling and tubing dress verified through the full range of motion. Tool changer locked and sensed (if used) |
| **Fluid power** | Vacuum and pneumatic circuits leak-tested, pressures set, fail-safe states demonstrated |
| **Sensing** | Force and torque sensor zeroed and compensated, vacuum and proximity sensors scaled and verified, vision or position sensors calibrated |
| **I/O and communication** | Input and output mapping verified with forced signals, fieldbus status healthy, fail-safe behavior on communication loss configured |
| **Software** | Program version identified and backed up. Parameters recorded. A known-good rollback copy exists |
| **Environment and fixtures** | Fixtures, conveyors, feeders, and nests installed, secured, and clear of loose items. Collision zones documented |
| **People** | Test plan, roles, and stop authority agreed. Communication method (radio, hand signals) defined |

---

### Dry Run Procedure

#### Purpose

Verify that the robot, tool, cables, and surrounding equipment move through the complete cycle **safely, without collision, and in the intended sequence**, before any part or process is added.

#### Speed Ramp

Use a stepwise approach and hold at each step long enough to observe the whole cycle:

1. **Manual, reduced-speed jogging** (teach mode) through key waypoints to confirm geometry. Manual reduced speed is commonly limited to 250 mm/s (verify against the robot standard and manufacturer manual for your system).
2. **Single-step execution** of the program, line by line or move by move, checking each target and I/O action.
3. **Automatic at low override** (for example 10 %), observing the full cycle several times.
4. **Increase in stages** (for example 25 %, 50 %, 75 %, 100 %), pausing at each stage to review motion, vibration, and timing.
5. **Full programmed speed** for repeated cycles, without parts, long enough to observe thermal or cable behavior.

[Inference]: the percentage steps are a common practice and not a normative requirement. Choose them according to the risk assessment, the robot's capability, and how close fixtures and personnel are.

#### Motion and Clearance Checks

| Check | Method | What to look for |
| --- | --- | --- |
| **Tool envelope clearance** | Move through the path at low speed while watching the tool, cables, and tubing | Contact with fixtures, guards, conveyors, feeders, or other robots. Consider the **largest** tool configuration (open fingers, extended cups, pick-and-place height variation) |
| **Approach and retreat paths** | Verify straight-line approach vectors at pick and place | Tool tilt, cup compliance, and collisions with part-neighbors in magazines or trays |
| **Singularities and joint limits** | Observe joint velocities and warnings | Near-singular wrist configurations, joint limit stops, and large joint reorientations |
| **Reach and posture** | Run all targets in the cycle | Targets near the edge of the work envelope, or alternate arm configurations selected by the controller |
| **Cable and tube dress** | Run the full motion range slowly | Tension, snagging, kinks, twisting, and abrasion at the extremes |
| **Dynamic behavior** | Run at higher speeds | Tool vibration, oscillation on stop, tubing swing, and loose cable movement |
| **Timing** | Log cycle segments | Waits, handshakes with peripherals, and bottlenecks |

#### Tool Actions in a Dry Run

- **Vacuum tool:** Switching the vacuum on without a part is generally mechanically safe, but a free-running ejector ingests dust and wastes air, so keep it brief. Verify the **open-cup vacuum** value, the logic response, the blow-off function, and the fault that occurs when no part is detected.
- **Pneumatic or electric gripper:** Closing on nothing can drive the fingers to an end-stop or to their closed limit. Use limited force or travel, and verify that the gripper handles "no part" as intended (a fault, or a deliberate re-open). Do not close a powerful gripper repeatedly at full speed on nothing unless the manufacturer permits it.
- **Sensors:** Part-present, force, and proximity signals will not trigger naturally without a part. Use forced or simulated inputs where the control system allows it, and record that the signal was simulated. Remove simulations before the next stage, and verify they are removed.
- **Process equipment:** Keep welding power, laser, heating, spraying, dispensing, or machining spindles disabled. Verify with the lockout or the control configuration that they cannot fire in a dry run.

#### I/O and Handshake Checks

- Walk through every handshake with peripherals (conveyors, feeders, fixtures, vision, upstream and downstream machines) and verify signal order, timing, and timeouts.
- Confirm that the program **waits** for signals and does not assume them.
- Confirm the behavior when a signal does not arrive. The program should time out into a defined state and not hang silently.

#### Dry Run Exit Criteria (Example)

- All targets reached without collision at 100 % programmed speed.
- Defined clearance margin maintained between tool, cables, and the surroundings.
- All handshakes and I/O sequences verified, including timeouts.
- Measured cycle time within the planned value, with the main bottlenecks understood.
- No unresolved faults, warnings, or thermal alarms during the run.
- Safety functions re-verified after any program or layout change made during the stage.

---

### Cold Run Procedure

#### Purpose

Prove the **handling and process sequence** with surrogate parts and without the dangerous or irreversible aspects of the real process, and prove that the system **detects and recovers from abnormal situations**.

#### Surrogate Parts

Surrogates should reproduce what matters to the tool:

| Property | Why it matters |
| --- | --- |
| **Mass and center of mass** | Vacuum holding margin, gripper force, robot payload limits, F/T compensation |
| **Dimensions and tolerance extremes** | Fit in grippers, nests, and fixtures. Include the largest and smallest allowed parts |
| **Surface condition** | Cup sealing and friction. Include smooth, rough, dusty, or lightly oiled variants if they occur in production |
| **Stiffness and fragility** | Deflection under vacuum, risk of damage, or crushing under grip force |
| **Features** | Holes, edges, pick-zone shape and local curvature |

Use surrogates that are safe to drop and cheap to replace for the first runs, then progress to representative parts. Mark them clearly so they do not enter production.

#### Process Stand-Ins

- **Welding or laser:** disable power or use the process in "simulation" or "dry" mode. Verify the path, the tool orientation, and the standoff using a marking aid or a light pointer if permitted.
- **Dispensing or painting:** use water, a safe test fluid, or air (only if approved and compatible with the equipment), and capture it safely.
- **Heating, curing, or machining:** hold at ambient conditions or use a dummy cycle.
- **Hazardous media:** substitute where possible. Do not introduce the real medium before the production trial gate.

Document precisely what was replaced, so that the production trial adds only the items that were previously excluded.

#### Cold Run Test Matrix

Run each case several times and record the results.

| Category | Case | Verify |
| --- | --- | --- |
| **Nominal** | Standard part at nominal position | Pick, transport, place, and release succeed. Timing within limits |
| **Boundary** | Largest, smallest, heaviest, and lightest permitted parts. Positions at tolerance limits | Grip or vacuum margin, no collision, correct detection |
| **Abnormal part presentation** | Missing part, double pick, skewed part, part in the wrong orientation | Detection and defined response (retry, skip, alarm) |
| **Process errors** | Part dropped in transit, placement failure, fixture not ready | Fault detected, the robot stops or recovers safely, and no collision occurs on recovery |
| **Fluid-power faults** | Supply air loss and vacuum loss while holding a surrogate | Defined safe state, held or dropped as designed, alarm raised |
| **Power and safety events** | Emergency stop during pick, transport, and place. Power loss. Guard opened | Correct stop category, the part state is known, and restart is controlled |
| **Sensor faults** | Disconnected or blocked sensor, noisy signal | Fault detected, no unsafe motion |
| **Communication faults** | Loss of fieldbus or peripheral handshake | Configured fail-safe behavior |
| **Restart and recovery** | Resume after a stop at each major step | The program resumes safely or restarts from a defined safe point. The tool state (open, closed, holding) is handled correctly |
| **Tool change** (if used) | Change from and to the tool with all pass-through lines | Locked, sensed, and leak-free after the change. Correct tool data loaded |
| **Changeover** | Product or recipe change | Correct parameters, tool configuration, and fixtures |

#### Fault Injection Guidelines

- Inject faults one at a time, at a controlled point in the cycle, and with a catch area (foam or a tray) under any part that may drop.
- Use real mechanisms (closing a valve, removing a connector) where practical, because simulated faults in software cannot reveal wiring or pneumatic errors.
- Record the response time from fault to detection and from detection to safe state, and compare it with the design requirement.
- After each recovery, verify that the cell can return to normal operation without manual intervention beyond what the procedure states.

#### Cold Run Exit Criteria (Example)

- Every test-matrix case executed with the documented expected response.
- No uncontrolled drop, collision, or unsafe motion in any case.
- Recovery and restart procedures verified, written down, and understood by the operators who will use them.
- Cycle time and handshake behavior consistent with the dry run at full speed, with surrogate parts.
- Open issues classified and none classed as critical.

---

### Production Trial Procedure

#### Purpose

Show that, with real parts, real process, and real operators, the cell meets **quality, throughput, and reliability** requirements, and that operations and maintenance can run it.

#### Planning

1. **Define the objectives and the acceptance criteria** before the trial starts, in writing, with the customer or the process owner.
2. **Define the lots and the duration:** for example a small first lot with intensive inspection, then larger lots, then continuous running across several shifts at the target rate. Include **variation sources**: part batches, operators, shifts, ambient conditions, and consumable wear.
3. **Define the sampling and inspection plan:** what is measured, how often, with which instruments, and who judges the result.
4. **Define data capture:** what the controller logs automatically (cycle times, vacuum or grip values, forces, faults) and what is recorded manually (downtime causes, interventions).
5. **Define the intervention rules:** what operators may adjust, who approves parameter changes, and how changes are recorded.
6. **Define the stop and escalation rules:** conditions that stop the trial (for example a safety event, or a defined number of consecutive failures) and who decides.
7. **Prepare the people:** training for operators and maintenance, including fault recovery and cup or filter changes.

#### Ramp-Up

Start below the target rate with extra inspection, then step up to the nominal rate as the failure and quality data support it. Where a downstream process cannot absorb rejects or stops, use buffers or manual verification in the first stage.

#### Metrics

**Cycle time and throughput.** Compare measured segment times with the plan. Report distribution (mean, spread, and worst cases), not just the average, because stops and occasional long cycles reduce throughput.

**Pick or handling success rate.** For $n$ cycles with $k$ failures, the observed failure rate is $k/n$. Because $k/n$ is itself uncertain, use a confidence bound. With **zero failures** in $n$ independent trials, the reliability $R$ demonstrated at confidence $C$ satisfies

$$R^{\,n}\le 1-C\quad\Longrightarrow\quad n\ge\frac{\ln(1-C)}{\ln R}$$

For example, demonstrating $R=0.999$ at $C=95\,\%$ with zero failures needs

$$n\ge\frac{\ln(0.05)}{\ln(0.999)}\approx 2994\ \text{cycles}$$

and $R=0.9999$ needs about 29 956 cycles. A common approximation is $n\approx 3/(1-R)$ at 95 % confidence. The calculation assumes independent cycles with a constant failure probability, which real systems only approximate (wear, batch effects, and operator changes create dependence), so treat it as a planning guide.

If failures occur, use the **Clopper–Pearson (exact) one-sided upper bound** on the failure probability $p$ for $k$ failures in $n$ trials at confidence $C$:

$$p_U=B^{-1}\!\left(C;\,k+1,\,n-k\right)$$

where $B^{-1}$ is the quantile function of the Beta distribution. As a rough check, 2 failures in 5000 cycles gives an upper bound of about 0.0013 at 95 % confidence.

**Process capability.** For a measured characteristic (for example, placement offset) with specification limits $LSL$ and $USL$, mean $\mu$, and standard deviation $\sigma$,

$$C_{pk}=\min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

Example: placement tolerance $\pm0.5$ mm, mean offset $0.1$ mm, $\sigma=0.08$ mm gives $C_{pk}=\min(0.4/0.24,\ 0.6/0.24)=1.67$. This index assumes approximately normal, stable data, so check the control chart and the data distribution first. The $C_{pk}$ target (for example 1.33 or 1.67) is set by the customer or the quality system, not by a universal rule.

**Overall equipment effectiveness (OEE).**

$$\text{OEE}=A\times P\times Q$$

with availability $A$, performance $P$ (actual vs ideal rate), and quality $Q$ (good parts over total). Example: $A=0.92$, $P=0.95$, $Q=0.99$ gives $\text{OEE}\approx0.865$.

**Maintenance-related metrics.** Track downtime events, mean time between failures (MTBF), mean time to repair (MTTR), consumable change intervals (cups, filters, fingers), and the effect of cleaning or adjustments.

**Example: trial statistics helper**

```python
import numpy as np

def zero_failure_trials(reliability, confidence=0.95):
    """Number of consecutive successes needed to demonstrate `reliability` at `confidence`."""
    return int(np.ceil(np.log(1.0 - confidence) / np.log(reliability)))

def failure_upper_bound(n, k, confidence=0.95):
    """One-sided Clopper-Pearson upper bound on failure probability (requires SciPy)."""
    from scipy.stats import beta
    if k >= n:
        return 1.0
    return float(beta.ppf(confidence, k + 1, n - k))

def cpk(samples, lsl, usl):
    x = np.asarray(samples, dtype=float)
    mu, sigma = x.mean(), x.std(ddof=1)
    return min((usl - mu) / (3 * sigma), (mu - lsl) / (3 * sigma))

def oee(availability, performance, quality):
    return availability * performance * quality

def cycle_time_summary(cycle_times_s):
    c = np.asarray(cycle_times_s, dtype=float)
    return {
        "n": c.size,
        "mean": c.mean(),
        "std": c.std(ddof=1),
        "p95": np.percentile(c, 95),
        "p99": np.percentile(c, 99),
        "max": c.max(),
    }

print(zero_failure_trials(0.999))      # cycles needed, zero failures, 95 % confidence
print(zero_failure_trials(0.9999))
print(round(oee(0.92, 0.95, 0.99), 3))
```

**Output (illustrative)**

```text
2994
29956
0.865
```

#### Data Review During the Trial

- Review logs at defined intervals (for example per shift) and look for **trends** (vacuum level drifting, cycle time creeping up, increasing retries), not only for stops.
- Categorize every stop (tool, program, peripheral, parts, operator, other) and the corrective action, so that the corrective effort targets the dominant causes.
- Keep a **parameter change log**. A trial that includes undocumented adjustments does not prove the final configuration.
- Compare end-of-trial baseline measurements (vacuum on a reference part, grip force, cup and filter condition) with the pre-trial baseline to detect wear.

#### Production Trial Exit Criteria (Example)

- Quality, yield, and capability targets met over the agreed sample size and duration.
- Cycle time and throughput at or above the target rate, including stops (that is, measured OEE meeting the target).
- Failure statistics meeting the stated reliability target at the stated confidence, or a documented, accepted deviation.
- No open critical or major issues. Minor issues listed with owners and due dates.
- Operators and maintenance staff trained, and recovery and maintenance procedures proven in practice.
- Final program and parameters backed up, version-identified, and frozen under change control.

[Inference]: all numeric targets above are examples of how acceptance criteria are structured. Real values come from the contract, the quality system, and the process requirements.

---

### Safety During Each Stage

- **Safety verification precedes motion.** Test the emergency stop, protective stops, interlocks, and safety-rated limits before the dry run. Re-test after any change to the safety configuration.
- **Restrict access** during runs. People who must be near the cell (for example, to observe a clearance) use the reduced-speed mode and the enabling device as defined by the procedure, never a bypass.
- **Tool-specific hazards:** sharp or hot tooling, stored pneumatic energy, vacuum-held heavy parts that can fall, lasers, and process emissions. Control them with guarding, signage, catch trays, and PPE.
- **Recovery hazards:** a stopped cycle may hold a part, leave a gripper closed on a jammed workpiece, or retain pressurized lines. Define who may enter and how to make the cell safe before intervening.
- **Temporary measures** (for example, bypassed devices or simulated signals) must be authorized, recorded, time-limited, and removed. A common failure is a forced I/O or a bypass left active into production.
- **Stop authority:** anyone in the team can stop the test at any time, and restarting requires the agreement of the lead.

---

### Documentation, Records, and Change Control

| Document | Content |
| --- | --- |
| **Test plan** | Scope, stages, entry and exit criteria, responsibilities, safety measures, test matrix |
| **Test protocols and checklists** | Step-by-step procedures with expected results and space for measured values |
| **Run logs** | Date and time, program version, parameters, operator, results, deviations |
| **Data files** | Controller and sensor logs, with the configuration needed to interpret them |
| **Issue list (punch list)** | Each issue with severity (for example critical, major, minor), owner, due date, and closure evidence |
| **Deviation and change records** | Any departure from the plan or change to the tool, program, or parameters, with the approval and the regression decision |
| **Sign-off sheet** | Gate approvals by the responsible parties |
| **Baseline record** | Reference values for later comparison (cycle times, vacuum, grip force, sensor offsets, cup and filter state) |

**Regression decision.** When a change is made after a stage, decide which earlier tests must be repeated:

- A change to a **waypoint, speed, or tool geometry** requires at least clearance checks and a dry-run pass of the affected path.
- A change to **gripper parameters, vacuum thresholds, or surrogate-to-real part properties** requires the relevant cold-run cases and a trial sample.
- A change to **safety configuration** requires re-verification of the affected safety functions.
- A change to **sensor calibration or zeroing** requires re-checking the dependent detection and force functions.

[Inference]: the scope listed per change type is a reasonable default, and the final decision should follow the project's change-management procedure.

---

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Collision appears only at full speed | Path blending or overshoot changes with speed, or tool swing | Re-run the ramp in smaller steps, review blending and acceleration settings, add clearance |
| Dry run passes but the cold run drops parts | Surrogates lighter or cleaner than the real parts, or lacking margin in vacuum or grip | Use more representative surrogates, re-measure the holding margin |
| Cold run passes but the production trial fails | Real surface, variation, or contamination not represented | Add real-part variation, clean or change cups, tune thresholds on real parts |
| Intermittent faults after many cycles | Cable fatigue, wear, drift, thermal effects | Review trends, inspect the dress pack and the consumables, log temperature |
| Restart after a stop fails or crashes | Tool or part state not handled, program resumes from an unsafe point | Define and test recovery points, check the tool state at restart |
| Simulated signal left active | No removal check | Add a checklist step and a controller-side check for forced I/O before automatic mode |
| Parameters differ between the tested and the delivered version | Undocumented changes | Enforce version control, backups, and a final comparison before handover |
| Performance good on day shift, worse on night shift | Operator practice, ambient temperature, part supply variation | Review the shift data, standardize the procedure, and extend the trial across shifts |
| Throughput below target despite short cycle time | Stops, waiting on peripherals, minor jams | Analyze the stop log, improve the handshakes, and reduce the top stop causes |

---

### Handover to Operations

- **Frozen configuration:** program, parameters, safety configuration, and PLC logic backed up with version identifiers, and stored where operations can retrieve them.
- **Procedures:** start-up, normal operation, shutdown, fault recovery, tool change, changeover, cleaning, and consumable replacement.
- **Training records** for operators and maintenance.
- **Spare parts and consumables** identified and stocked (cups, filters, fingers, seals, sensors, tubing).
- **Maintenance schedule** with the baseline values and the re-check intervals.
- **Open items** with owners and dates, and a defined escalation path to the integrator or the tool supplier.
- **Warranty and support terms**, if applicable, and the rule for who may change what after handover.

**Conclusion**

Dry runs, cold runs, and production trials turn a set of individually verified components into a proven production system. The dry run establishes that the motion, tool envelope, I/O, and timing are right, with no product and no process energy. The cold run shows that the handling and fault behavior are right with surrogate parts. The production trial demonstrates quality, rate, and reliability with real parts, supported by statistics sized to the claim being made. Throughout, safety verification comes first, each stage has written entry and exit criteria, abnormal cases are tested deliberately, changes are controlled with a regression decision, and the baseline is recorded for operations. The formulas and thresholds shown here are planning examples, and the contract, quality system, applicable standards, and manufacturer documentation define the actual requirements.

**Related Topics**

- Factory acceptance test (FAT) and site acceptance test (SAT) planning
- Robot safety function validation and risk assessment for commissioning
- Collision detection, protective stops, and recovery strategies
- Offline programming and simulation for virtual commissioning
- Statistical process control and capability studies for robotic handling
- Fault injection and failure mode and effects analysis (FMEA) for end-effectors
- OEE analysis and downtime classification
- Configuration management and backup of robot and PLC programs
- Operator training and standard work for robotic cells
- Condition monitoring and preventive maintenance for end-effectors