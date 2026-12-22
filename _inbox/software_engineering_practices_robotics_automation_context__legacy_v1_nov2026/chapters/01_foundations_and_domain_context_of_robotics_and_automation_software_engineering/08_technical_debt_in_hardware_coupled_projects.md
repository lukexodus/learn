## Technical Debt in Hardware Coupled Projects


### Overview

**Technical debt** is a metaphor, introduced by Ward Cunningham, for the future cost incurred by choosing an expedient design or implementation now instead of a better one that would take longer. Like financial debt, it carries **principal** (the work required to fix the shortcut) and **interest** (the recurring extra cost paid every time the shortcut slows down development, causes defects, or blocks change).

In **hardware-coupled projects** (robots, PLC-driven cells, embedded controllers, sensor-driven automation), the debt metaphor extends beyond code. Shortcuts interact with physical components, firmware, electronics, mechanical design, calibration, manufacturing, and the environment. Interest payments are often higher because changes may require physical access, recertification, recalibration, or field service, and because hardware iteration cycles are slower and costlier than software cycles.

**Key Points**

- Technical debt is not inherently bad. Deliberate, tracked, time-boxed debt can be a rational way to learn quickly. **Unrecognized or unmanaged** debt is the problem.
- Hardware coupling **amplifies interest**: a software shortcut can be locked in by hardware that cannot be changed cheaply, and a hardware shortcut can force software workarounds for the entire product lifetime.
- Debt in these projects spans multiple artifact types: code, firmware, interfaces, configuration, calibration data, tests, documentation, tooling, and the hardware design itself.
- Debt must be made **visible** (recorded, categorized, estimated) before it can be prioritized and repaid.
- Repayment strategy should be driven by **risk and interest rate** (safety relevance, change frequency, blast radius), not by aesthetic dislike of the code.

### The Debt Metaphor Applied to Hardware Coupling

| Concept | Software-Only Meaning | Hardware-Coupled Meaning |
| --- | --- | --- |
| Principal | Effort to refactor or rewrite | Effort to refactor **plus** possible hardware revision, recalibration, requalification, or field retrofit |
| Interest | Slower changes, more bugs | Slower changes, more bugs, **plus** site visits, scrapped hardware, manual workarounds, lost uptime |
| Default | System becomes unmaintainable | Product cannot be updated, certified, manufactured, or supported; fleet stranded on obsolete configuration |
| Bankruptcy | Rewrite | Redesign of hardware and software platform |

### Sources of Debt Specific to Hardware Coupling

```mermaid
mindmap
  root((Hardware-Coupled Debt))
    Code and Architecture
      Hardware logic in application code
      Timing assumptions embedded in logic
      Global state shared with ISRs
      Vendor SDK lock-in
    Interfaces and Protocols
      Undocumented registers and message formats
      Unversioned wire protocols
      Implicit units and frames
    Configuration and Calibration
      Hard-coded offsets and gains
      Untracked calibration files
      Per-unit manual tuning
    Hardware Design
      Missing test points and debug access
      No spare I/O or compute margin
      Non-updatable boot paths
      Sole-source or end-of-life parts
    Test and Verification
      No simulation model
      Manual bench-only tests
      Missing hardware-in-the-loop rig
    Process and Knowledge
      Tribal knowledge of quirks
      Missing wiring and pinout documentation
      Unrecorded workarounds
```

#### 1. Hardware Logic Leaking into Application Code

Direct register access, vendor SDK calls, and device-specific quirks scattered through business logic make it impossible to change the hardware, test without it, or reason about behavior.

**Debt-laden example (C++)**

```cpp
// motion_planner.cpp -- planner directly touches hardware
void MotionPlanner::execute(const Path& path) {
    for (auto& wp : path) {
        // encoder on SPI1, 4096 counts/rev, gear ratio measured by hand
        uint32_t enc = SPI1->DR;
        float angle_deg = enc * 360.0f / 4096.0f / 47.3f;
        if (angle_deg > 179.0f) { GPIOB->ODR |= (1 << 5); return; }  // limit switch
        TIM3->CCR1 = compute_pwm(wp, angle_deg);
    }
}
```

Problems: planner cannot be unit-tested off-target, the gear ratio and encoder resolution are magic numbers, the limit and safety response are embedded in path logic, and a motor or encoder change requires editing planning code.

**Repaid version: hardware abstraction boundary**

```cpp
// ports (interfaces) owned by the application
struct JointEncoder {
    virtual ~JointEncoder() = default;
    virtual double angle_rad() const = 0;      // output-shaft angle after gearing
};

struct JointDriver {
    virtual ~JointDriver() = default;
    virtual void command_effort(double normalized) = 0;   // range [-1, 1]
    virtual void disable() = 0;                            // safe state
};

// adapters own hardware detail
class SpiEncoder final : public JointEncoder {
public:
    SpiEncoder(SpiBus& bus, uint32_t counts_per_rev, double gear_ratio)
        : bus_(bus), counts_(counts_per_rev), ratio_(gear_ratio) {}
    double angle_rad() const override {
        return bus_.read_counts() * (2.0 * M_PI / counts_) / ratio_;
    }
private:
    SpiBus& bus_;
    uint32_t counts_;
    double ratio_;
};

class MotionPlanner {
public:
    MotionPlanner(JointEncoder& enc, JointDriver& drv) : enc_(enc), drv_(drv) {}
    // logic depends only on interfaces, so a simulated encoder/driver can be injected
private:
    JointEncoder& enc_;
    JointDriver& drv_;
};
```

Interest reduction: hardware substitution touches one adapter, and the planner is testable with simulated devices.

#### 2. Timing and Concurrency Assumptions

Code that works only because of incidental timing (a sleep long enough for a sensor to settle, an ISR that happens to finish before the next), creating fragile behavior that breaks with a compiler upgrade, clock change, or added load.

- Symptoms: "works on the bench, fails in the enclosure," non-reproducible glitches, fixes that consist of inserting delays.
- Repayment: replace delays with explicit synchronization or readiness signals, document timing contracts, measure worst-case execution time, and add timing assertions and tracing.

#### 3. Unversioned and Undocumented Interfaces

Wire protocols, register maps, CAN or fieldbus messages, and inter-process messages that evolve without version fields or schemas. Firmware and host software drift apart, and mixed-version fleets fail unpredictably.

**Debt-laden**: a struct memcpy'd across a serial link, implicit endianness and padding, no version.

**Repaid**: explicit schema with versioning and validation.

```c
#pragma pack(push, 1)
typedef struct {
    uint8_t  magic;          // 0xA5
    uint8_t  proto_version;  // increment on incompatible change
    uint16_t length;         // payload length, little-endian
    uint8_t  msg_type;
    uint8_t  payload[];
    // trailing CRC16 over header+payload
} Frame;
#pragma pack(pop)
```

Combine with a compatibility matrix (which firmware versions work with which host versions) checked at connection time.

#### 4. Configuration and Calibration Debt

Hard-coded offsets, gains, and thresholds tuned by hand on one unit and copied into source. Calibration files stored on a laptop, not in version control. Each unit's behavior becomes unreproducible.

**Repayment pattern**

- Treat calibration as a **versioned, per-unit, signed artifact** with a schema and validity checks.
- Store units in names or types (`offset_rad`, `gain_nm_per_amp`).
- Record calibration provenance: date, procedure version, tool version, operator or station ID.
- Validate at startup and fail safe if calibration is missing or out of plausible range.

```yaml
calibration:
  schema_version: 3
  robot_serial: "R-004217"
  procedure: "joint_zero_v2.1"
  performed_at: "2025-03-02T14:11:00Z"
  joints:
    - name: shoulder
      zero_offset_rad: 0.01732
      gear_ratio: 47.31
      encoder_counts_per_rev: 4096
      limits_rad: [-2.9, 2.9]
  checksum: "sha256:<digest>"
```

#### 5. Hardware Design Debt

Shortcuts in the physical design that constrain software for the life of the product:

- No spare compute, memory, or I/O headroom, forcing contorted software.
- Missing debug interfaces (JTAG/SWD, test points, UART) making field diagnosis costly.
- Firmware boot path that cannot be updated remotely or recovered from a bad flash.
- Sensor placement that requires software compensation for vibration or occlusion.
- Sole-source or soon-to-be-obsolete components creating forced redesigns.
- No hardware watchdog or independent safety path.

[Inference] Hardware debt tends to have the highest principal and the longest lock-in because paying it down usually means a new hardware revision, which is expensive and slow relative to a software change.

#### 6. Vendor SDK and Platform Lock-In

Deep dependency on a vendor's proprietary SDK, closed-source driver, or specific middleware version. Costs appear when the vendor changes licensing, discontinues a product, or introduces a breaking update.

Mitigations: wrap vendor APIs behind your own interface, isolate SDK-specific types from domain logic, pin and archive SDK versions, and track vendor end-of-life notices.

#### 7. Test and Simulation Debt

- No simulation model of the hardware, so every test needs the physical robot.
- Test rigs shared and scarce, creating scheduling bottlenecks.
- Only manual bench tests, with no automated regression.
- No recorded field data for replay.

Consequence: slow feedback loops, fear of change, and defects discovered late and expensively.

**Repayment**: build simulated device adapters, record and replay sensor data, add hardware-in-the-loop (HIL) automation, and convert every field defect into a regression test or scenario.

#### 8. Knowledge and Documentation Debt

Pinouts, wiring diagrams, timing constraints, sensor quirks, and workarounds known only to the engineer who built the prototype. This is a form of **bus-factor debt**.

Repayment: interface control documents, annotated schematics linked to firmware pin definitions, runbooks, and architecture decision records capturing why unusual choices were made.

### Types of Technical Debt

Adapting the widely used quadrant view (deliberate vs. inadvertent, prudent vs. reckless):

|  | Prudent | Reckless |
| --- | --- | --- |
| **Deliberate** | "Ship the prototype with hard-coded calibration to hit the pilot date; schedule the calibration service in the next milestone." | "We don't have time for interfaces or tests." |
| **Inadvertent** | "Now that we've seen the field data, we know the abstraction should have been drawn differently." | "What is a hardware abstraction layer?" |

Prudent, deliberate debt is a legitimate tool when it is **recorded, sized, owned, and scheduled**. Reckless debt compounds silently.

### Interest: Why Hardware Coupling Raises It

```mermaid
flowchart TD
    A[Shortcut taken] --> B[Hardware or field dependency on the shortcut]
    B --> C[Change requires physical access or requalification]
    C --> D[Higher cost per change]
    D --> E[Changes deferred]
    E --> F[More workarounds layered on top]
    F --> B
```

The reinforcing loop illustrates how debt compounds: expensive changes get deferred, and deferral encourages workarounds that further entrench the original shortcut.

Factors that increase interest in hardware-coupled projects:

- **Slow feedback loops:** flashing, deploying, and testing on a physical device is slower than running unit tests.
- **Scarce test assets:** limited prototypes or rigs create contention.
- **Field irreversibility:** bricked devices, damaged equipment, or on-site visits.
- **Certification coupling:** changing a safety-relevant component may require re-verification or re-approval.
- **Fleet heterogeneity:** every shortcut multiplies across hardware revisions.
- **Supply chain constraints:** part changes ripple into drivers, calibration, and mechanical fit.

A rough model for the cumulative cost of carrying a debt item:

$$C_{total}(t) = P + \sum_{k=1}^{t} I_k, \qquad I_k = f_k \cdot c_k$$

where $P$ is the principal (cost to repay now), $f_k$ is the frequency with which the debt affects work in period $k$, and $c_k$ is the incremental cost per occurrence. Repaying is worthwhile when the expected future interest exceeds the principal, adjusted for risk and the cost of capital (i.e., opportunity cost). [Inference] In practice $f_k$ and $c_k$ are estimated from experience and are imprecise; the model is useful for ranking and discussion rather than exact prediction.

### Identifying and Measuring Debt

#### Signals (smells) of hardware-coupled debt

- Fear of touching a module because it "only works on the bench setup."
- Frequent regressions after hardware revisions or component substitutions.
- Bug reports that vanish when a delay or retry is added.
- Increasing number of `#ifdef BOARD_X` or `if (hw_rev == ...)` branches.
- Onboarding takes weeks because setup is manual and undocumented.
- Calibration or parameter values differ across units without recorded reason.
- Fixes require physical presence on site.
- Test suite that requires hardware and is therefore rarely run.

#### Quantitative indicators

| Indicator | What It Suggests |
| --- | --- |
| Change failure rate after deployment | Weak testing, hidden coupling |
| Mean time to reproduce a field issue | Poor observability, no replay |
| Lead time for a simple change | High friction, entrenched debt |
| Ratio of hardware-dependent to hardware-independent tests | Testability debt |
| Number of hardware-revision conditionals in code | Abstraction debt |
| Truck rolls / site visits per release | Updatability and diagnosability debt |
| Percentage of parameters under version control | Configuration debt |
| Static analysis findings, cyclomatic complexity, coupling metrics | Code-level debt hotspots |

**Example: counting hardware-revision branching (shell)**

```bash
# rough heuristic for abstraction debt: conditionals keyed on hardware revision
grep -RnE "hw_rev|HW_REV|BOARD_[A-Z0-9_]+" src/ | wc -l
```

Such counts are heuristics, not verdicts; they indicate where to look.

### Recording and Tracking Debt

Make debt explicit in a **debt register** so it can be prioritized alongside features.

```yaml
- id: TD-042
  title: "Gear ratio and encoder resolution hard-coded in planner"
  category: hardware_abstraction
  location: [src/planning/motion_planner.cpp]
  introduced: "2024-06 (prototype phase)"
  reason: "Pilot deadline; single hardware revision at the time"
  principal_estimate: "3 engineer-days"
  interest: "Every motor/encoder change requires planner edits; blocks simulation tests"
  safety_relevance: medium
  change_frequency: high
  blast_radius: "planner, tests, calibration tooling"
  owner: "motion-team"
  trigger_to_repay: "Before adopting Rev D actuator"
  status: open
```

Complement the register with in-code markers that reference the ticket so shortcuts remain discoverable:

```cpp
// TODO(TD-042): remove hard-coded gear ratio once calibration service lands
```

Untracked TODOs without owner or ticket tend to decay into permanent debt.

### Prioritizing Repayment

Rank items by combining **interest rate**, **risk**, and **principal**.

```mermaid
quadrantChart
    title Debt Prioritization
    x-axis Low Repayment Cost --> High Repayment Cost
    y-axis Low Interest and Risk --> High Interest and Risk
    quadrant-1 Plan as a project
    quadrant-2 Repay first
    quadrant-3 Leave or monitor
    quadrant-4 Opportunistic cleanup
    Hardcoded calibration: [0.3, 0.85]
    No hardware watchdog: [0.85, 0.9]
    Legacy logging format: [0.2, 0.25]
    Vendor SDK lock-in: [0.75, 0.55]
```

**Heuristics**

1. **Safety-relevant debt first:** missing safe-state handling, unvalidated inputs to actuators, absent watchdogs.
2. **High-change-frequency areas:** debt in code touched weekly costs more than debt in a stable corner.
3. **Debt that blocks other work:** items preventing simulation, automation, or OTA updates unlock further improvement.
4. **Cheap, high-yield fixes:** quick wins that reduce friction.
5. **Time-boxed hardware debt:** address before the next hardware revision freezes, since that is the cheapest window to fix design-level debt.
6. **Leave stable, isolated, low-risk debt alone:** rewriting for its own sake has cost and risk.

### Repayment Strategies

| Strategy | Description | Suitable When |
| --- | --- | --- |
| **Continuous refactoring** | Small improvements alongside feature work (boy-scout rule) | Debt is local and tests exist |
| **Strangler pattern** | Wrap the legacy component behind an interface and migrate functionality incrementally | Large legacy modules that cannot be replaced at once |
| **Characterization tests first** | Capture existing behavior (including recorded hardware traces) before changing code | Behavior is poorly understood |
| **Dedicated debt sprints / budget** | Reserve a fixed fraction of capacity (commonly 10-20%; team-dependent) | Debt is accumulating across areas |
| **Hardware revision window** | Bundle hardware-level fixes into the next board spin | Debt lives in the electrical or mechanical design |
| **Rewrite behind a frozen oracle** | Rebuild a component and validate against the old implementation as a reference | Code is entangled but behavior is trusted |
| **Automation investment** | Build HIL rigs, simulators, provisioning tools | Testability and process debt dominate |

**Characterization test example**

```python
def test_planner_matches_recorded_field_traces():
    for trace in load_traces("regression/field_traces/*.mcap"):
        expected = trace.recorded_commands          # captured from the legacy system
        actual = run_planner_in_sim(trace.sensor_inputs)
        assert_commands_close(expected, actual, tol=1e-3)
```

Pinning current behavior using recorded data allows refactoring with confidence, even before the code is fully understood.

#### The Strangler Pattern for Hardware Interfaces

```mermaid
flowchart LR
    App[Application Logic] --> Port[New Hardware Interface / Port]
    Port --> New[New Adapter - clean implementation]
    Port --> Legacy[Legacy Adapter - wraps old direct-access code]
    Legacy --> HW[(Hardware)]
    New --> HW
    Sim[Simulated Adapter] --> Port
```

Steps: introduce the interface; wrap legacy code as one adapter so behavior is unchanged; route callers through the interface; migrate functionality to new adapters incrementally; delete the legacy adapter when unused. A simulated adapter falls out naturally, enabling automated testing.

### Preventing Debt Accumulation

#### Architectural practices

- Establish **hardware abstraction layers** and dependency direction rules: application logic depends on interfaces, never on device drivers.
- Prefer **capability manifests** (data describing what the hardware supports) over scattered revision checks.
- Define **versioned interfaces** for every boundary between firmware, host software, and services.
- Design for **updatability** from the start: recoverable boot paths, A/B partitions, and rollback.
- Reserve **hardware headroom** (compute, memory, I/O, connector pins) early; retrofitting is costly.
- Include **debug and test access** in the hardware design (test points, debug ports, logging channels).

#### Process practices

- **Definition of done** includes tests, documentation of interfaces and units, and configuration under version control.
- **Architecture decision records** for hardware/software trade-offs.
- **Design reviews with cross-disciplinary participation** (mechanical, electrical, firmware, software, test, operations) to surface coupling before it is built in.
- **Debt review** as a recurring agenda item, with new debt logged when incurred.
- **Automated gates in CI:** static analysis, unit and simulation tests, dependency and license checks, and checks that flag new hardware-revision conditionals.

#### Deliberate debt protocol

When taking on debt intentionally (for a demo or pilot):

1. State the shortcut and the reason.
2. Estimate principal and expected interest.
3. Assign an owner and a **repayment trigger** (date, milestone, or event).
4. Contain the blast radius (isolate the shortcut behind an interface if cheap).
5. Record it in the debt register.

### Special Cases in Hardware-Coupled Systems

#### Firmware and Embedded Constraints

Memory and CPU limits tempt developers toward global state, macros, and hand-optimized code that is hard to maintain. Repayment must respect resource budgets, so measure before and after (flash size, RAM, cycle counts); [Inference] abstraction overhead is often negligible compared to its maintenance benefit, but this must be verified on the actual target and toolchain, since compiler and platform behavior varies.

#### Safety-Related Code

Debt in safety functions is not just a maintenance concern but a hazard concern. Shortcuts such as skipping input plausibility checks, sharing memory between safety and non-safety code, or leaving diagnostic coverage undocumented can invalidate safety arguments. Changes in these areas typically require impact analysis and re-verification under the applicable standard (for example IEC 61508 or ISO 13849; applicability depends on product and jurisdiction).

#### Machine Learning Components

ML-specific debt includes unversioned datasets, undocumented preprocessing, entangled feature pipelines, and models tied to a specific sensor's characteristics. A sensor change can silently invalidate a model. Repayment: version data, code, and models together; record sensor and calibration provenance with training data; maintain evaluation suites tied to operational scenarios.

#### Legacy Industrial Automation (PLC and Fieldbus)

Long-lived installations often carry decades-old ladder logic, undocumented wiring, and vendor-specific tools. Debt here is typically knowledge and documentation debt combined with obsolescence risk. Repayment often starts with **documenting and characterizing** existing behavior before any replacement.

#### Multi-Revision Fleets

Every hardware revision in the field multiplies the test matrix. Maintain a **support matrix**, retire old revisions on a published schedule, and avoid letting temporary revision-specific patches become permanent branching.

### Case Illustration: Accumulating Debt Across a Product Lifecycle

| Stage | Shortcut | Immediate Benefit | Later Interest |
| --- | --- | --- | --- |
| Prototype | Hard-coded IP address, gains, and thresholds | Demo in days | Every site requires code edits |
| Prototype | Sensor driver called directly from planner | Fast integration | Cannot simulate; sensor swap rewrites planner |
| EVT | Delay-based sensor settling | Works on bench | Random failures under thermal load |
| Pilot | Manual per-unit calibration on laptop | Units shipped on time | Calibration lost or unreproducible after a repair |
| Production | Unversioned serial protocol | No schema work | Mixed firmware/host versions cause field faults |
| Fleet | No rollback path in updater | Simpler updater | A faulty release requires physical recovery |

Each row is individually defensible in isolation; the accumulation is what makes later phases expensive.

### Communicating Debt to Stakeholders

Technical debt competes with features for scarce capacity, so communicate in terms stakeholders value:

- **Risk:** "This missing watchdog means a software hang can leave the drive enabled."
- **Cost:** "Each hardware revision costs an extra two weeks due to this coupling."
- **Speed:** "Feature delivery in this module takes 3x longer than in the abstracted modules."
- **Capability:** "Fixing this unblocks remote updates and reduces site visits."

Avoid framing debt as "the code is ugly." Tie it to schedule, reliability, safety, cost, or customer impact, backed by data from the indicators above where available.

### Common Pitfalls

- **Treating all debt as equal:** spending effort on cosmetic cleanup while safety-relevant shortcuts remain.
- **Big-bang rewrites:** long freezes, divergence from the evolving hardware, and loss of embedded field knowledge.
- **Ignoring hardware in the debt inventory:** counting only code while the largest interest payments come from board-level decisions.
- **No owner or trigger:** debt items that are logged but never scheduled.
- **Refactoring without tests:** changing behavior that cannot be verified, especially with hardware-dependent timing.
- **Over-abstraction:** speculative interfaces for hardware variants that never materialize, adding complexity (a different form of debt).
- **Paying down debt in stable, isolated code:** low return on effort.
- **Assuming simulation equals reality:** [Inference] the simulation-to-hardware gap means repaid testability debt still needs periodic hardware validation.
- **Hiding debt:** underreporting shortcuts erodes trust and prevents informed prioritization.

### Conclusion

Technical debt in hardware-coupled projects behaves like debt in any software system, but with **higher principal and higher interest**, because hardware slows iteration, entrenches shortcuts, and raises the cost of field change and recertification. Effective management combines three habits: **prevent** avoidable debt through abstraction boundaries, versioned interfaces, managed calibration, and updatable, testable hardware designs; **make** all debt visible and owned through a register and explicit repayment triggers; and **repay** strategically by prioritizing safety-relevant, high-change, and blocking items using incremental techniques such as characterization tests and the strangler pattern. Deliberate, well-documented debt is a legitimate tool; unmanaged debt eventually dictates what the product can and cannot become.

**Related Topics**

- Hardware Abstraction Layers and Ports-and-Adapters Architecture
- Characterization Testing and Legacy Code Refactoring
- Strangler Fig Pattern for Embedded and Robotics Systems
- Calibration and Configuration Management for Robot Fleets
- Interface Versioning and Protocol Compatibility Matrices
- Hardware-in-the-Loop Test Automation and Simulation Fidelity
- Architecture Decision Records and Design Reviews
- Design for Testability and Design for Serviceability in Hardware
- Component Obsolescence Management and Vendor Lock-In Mitigation
- Safety-Critical Change Impact Analysis