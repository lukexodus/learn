## Minimum Viable Robot (MVR) Scoping and Definition


### Overview

A **Minimum Viable Robot (MVR)** is the smallest physical (or hybrid physical-simulated) robotic system that can test the **riskiest assumption** about a product, mission, or research hypothesis with real-world evidence. It is the robotics analogue of the Minimum Viable Product (MVP) from lean product development, adapted for a domain where each increment costs real hardware, fabrication time, safety exposure, and integration effort.

The word *minimum* does not mean *crude* or *low quality*. It means **minimum scope needed to generate the specific learning you have decided to buy**. The word *viable* means the system must be functional enough, in the target physical conditions, to produce a **valid** result: a robot that fails for reasons unrelated to the hypothesis (a loose connector, a brownout, a wobbly chassis) produces noise, not evidence.

**MVR scoping** is the disciplined process of deciding what goes into that first increment, what is deliberately excluded, what is faked or simulated, and what evidence will judge success. **MVR definition** is the written artifact that captures those decisions so that mechanical, electrical, software, and test workstreams can proceed in parallel against a shared contract.

**Key Points**

- An MVR is defined by the **question it answers**, not by the feature list it contains.
- The scope is bounded by three coupled constraints: **learning goal**, **time box**, and **budget/safety envelope**. Trading one always pressures the others.
- Robotics adds a distinctive cost driver: the **integration surface** between mechanics, electronics, and software. Every added subsystem multiplies interfaces, so the MVR intentionally minimizes the number of integrated subsystems.
- A well-scoped MVR is **falsifiable**: it has explicit success and failure criteria decided *before* testing, so results cannot be rationalized after the fact.
- The MVR is an *increment on a path*, not a throwaway: its interfaces and lessons should carry forward into the next iteration.

### MVP Versus MVR: What Changes in Robotics

| Dimension | Software MVP | Robotics MVR |
| --- | --- | --- |
| Cost of an iteration | Low; deploy in minutes | High; parts, fabrication, assembly, shipping |
| Failure consequence | Bug, rollback | Damaged hardware, injury risk, lost days |
| Environment | Controlled runtime | Unstructured physical world (friction, lighting, dust, slopes, noise) |
| Integration risk | Mostly software interfaces | Mechanical, electrical, thermal, and software interfaces together |
| Fidelity of a fake | Easy (mock API, stub) | Harder (a "fake" arm still needs a believable interface) |
| Validation | Analytics, A/B tests | Physical trials with measured repeatability and statistics |
| Reversibility | High | Low for fabricated or purchased parts |
| Safety | Rarely physical | Mandatory consideration (e-stop, force/speed limits) |

Because iterations are expensive, the robotics MVR places heavier emphasis on **de-risking through cheaper proxies first** (analysis, simulation, cardboard mockups, teleoperation) and reserves the physical build for questions those proxies cannot answer.

### Core Concepts

#### Hypothesis, Riskiest Assumption, and Learning Goal

Every MVR begins with a statement of what you believe and what would change your mind.

- **Hypothesis**: "A low-cost differential-drive robot with a single 2D LiDAR can autonomously navigate between three named stations in a cluttered office with ≥ 90% success."
- **Riskiest assumption (RAT)**: the belief that, if false, invalidates the whole concept and cannot be resolved by analysis alone. Rank assumptions by **impact if wrong** and **uncertainty**, then attack the highest-scoring first.
- **Learning goal**: a specific, measurable statement of what evidence the MVR will produce.

$$\text{Risk score}_i = \text{Impact}_i \times \text{Uncertainty}_i$$

This scoring is a prioritization aid, not a physical law: the scales (for example 1–5) and the resulting ordering are subjective, so record the reasoning and revisit it when new evidence arrives.

#### Viability Threshold

Viability is the level of fidelity below which a test result cannot be trusted. Define it per subsystem: what must be *real*, what may be *approximated*, and what may be *faked*.

| Fidelity tier | Meaning | Example |
| --- | --- | --- |
| **Real** | Actual hardware/software in target conditions | Real drive base and real floor surface for a traction question |
| **Approximated** | Representative substitute with known differences | Off-the-shelf arm standing in for the eventual custom arm |
| **Simulated** | Digital model replaces the physical element | Simulated warehouse layout, real robot |
| **Faked (Wizard-of-Oz)** | A human performs the function behind the scenes | Teleoperator drives while the "autonomy" UI is shown |
| **Excluded** | Not present; explicitly out of scope | Cosmetic shell, charging dock, fleet dashboard |

**Key Points**

- The most important scoping decision is **which subsystems must be Real** for the result to be valid. Everything else is a candidate for approximation, simulation, faking, or exclusion.
- Faking (Wizard-of-Oz) is legitimate for **learning about interaction and requirements**, but it cannot validate autonomy, reliability, or latency claims.

### The MVR Scoping Workflow

```mermaid
flowchart TD
    A["1. Capture mission and stakeholders"] --> B["2. List assumptions"]
    B --> C["3. Rank by risk<br/>(impact x uncertainty)"]
    C --> D["4. Select riskiest assumption(s)"]
    D --> E["5. Write falsifiable hypothesis<br/>+ success/failure criteria"]
    E --> F["6. Choose fidelity per subsystem<br/>(real / approx / sim / fake / excluded)"]
    F --> G["7. Define interfaces and system boundary"]
    G --> H["8. Time box, budget, safety envelope"]
    H --> I["9. Plan the test protocol<br/>+ instrumentation"]
    I --> J["10. Build MVR"]
    J --> K["11. Run trials, collect data"]
    K --> L{"Hypothesis supported?"}
    L -- "Yes" --> M["Persevere: expand scope"]
    L -- "No" --> N["Pivot or stop"]
    L -- "Inconclusive" --> O["Fix validity threats, re-run"]
    M --> A
    N --> A
    O --> I
```

#### Step 1: Capture Mission and Stakeholders

Write a one-paragraph mission statement covering the **user**, the **environment**, the **task**, and the **value**. Identify who will judge the result (customer, advisor, safety officer, operations team). Ambiguous stakeholders produce ambiguous success criteria.

#### Step 2: Enumerate Assumptions

Sort assumptions into categories to avoid tunnel vision:

- **Desirability**: does anyone need this outcome?
- **Feasibility (technical)**: can the physics, perception, and control achieve it?
- **Viability (economic)**: can it be built and operated at acceptable cost?
- **Operational**: can it be deployed, maintained, and supervised in practice?
- **Safety/regulatory**: can it operate acceptably around people and within rules?

#### Step 3: Rank by Risk

Use a matrix (impact vs. uncertainty) and select the top one to three assumptions. Test a single dominant assumption when possible; a scope that tries to retire many risks at once tends to become a full product build.

#### Step 4: Write a Falsifiable Hypothesis with Criteria

Structure: *"We believe [capability] will achieve [measurable outcome] under [conditions]. We will know we are right if [metric] meets [threshold] over [N trials]; we will know we are wrong if [failure condition]."*

Set thresholds **before** the first trial. Decide the sample size, because robotics results are statistical.

#### Step 5: Assign Fidelity Per Subsystem

Walk every subsystem (locomotion, manipulation, sensing, compute, power, communications, enclosure, UI, safety) and assign a fidelity tier from the table above. Justify each with reference to the riskiest assumption: *"Does this subsystem's fidelity affect whether the test is valid?"*

#### Step 6: Draw the System Boundary and Interfaces

Decide what is *inside* the MVR and what is treated as environment. Define each interface (mechanical mounting pattern, electrical connector and voltage, message type, coordinate frame) even for faked or simulated parts, so real components can replace them later without redesign.

#### Step 7: Time Box, Budget, and Safety Envelope

Assign a fixed schedule (for example one to three sprints), a spending cap, and non-negotiable safety limits (hardware emergency stop, speed/force caps, exclusion zones, supervised operation). If the scope does not fit the time box, **cut scope, not safety**.

#### Step 8: Plan the Test Protocol and Instrumentation

Decide how each metric is measured, with what sensors or ground truth, under what conditions, and how many repetitions. Instrument the MVR to capture the data *needed to judge the hypothesis*, including logs, video, and timestamps.

### Scope Boundaries: In, Out, Faked, and Deferred

A useful scoping artifact is a four-column boundary table. It prevents scope creep by making exclusions explicit.

| Subsystem | In scope (Real) | Approximated / Simulated | Faked | Deferred / Excluded |
| --- | --- | --- | --- | --- |
| Drive base | Off-the-shelf diff-drive, real floor |  |  | Custom chassis, suspension |
| Localization | 2D LiDAR + wheel odometry |  |  | Multi-floor mapping |
| Planning | Global + local planner (existing stack) |  |  | Fleet-level scheduling |
| Manipulation |  |  |  | Arm, gripper (not needed for hypothesis) |
| Human interface |  |  | Wizard-of-Oz voice commands | Production voice stack |
| Power | Battery + fused distribution |  |  | Docking and auto-charge |
| Enclosure | Bare frame with safety bumper |  |  | Industrial-design shell |
| Safety | Hardware e-stop, speed cap |  |  | Full certification |

**Key Points**

- **Exclusions are decisions**, not omissions. Recording them protects the time box and gives stakeholders a shared expectation of what the demo will not show.
- Anything **deferred** should be tied to the future milestone at which it will be reconsidered, so it is not forgotten.

### Defining Requirements for the MVR

Requirements for an MVR should be **minimal, testable, and traceable to the hypothesis**. Distinguish three categories:

- **Hypothesis-critical requirements**: without these, the test is invalid (for example, localization error small enough to reach stations).
- **Safety-critical requirements**: mandatory regardless of scope (for example, hardware e-stop, current limiting).
- **Enabling requirements**: needed to run the test but not part of the claim (for example, a way to reset the robot between trials).

Write each requirement in a verifiable form:

```markdown
| ID    | Requirement                                                        | Type              | Verification              |
|-------|--------------------------------------------------------------------|-------------------|---------------------------|
| MVR-1 | Robot shall reach each of 3 stations within 0.20 m of the goal     | Hypothesis-critical | 30 trials, tape-marked goals |
| MVR-2 | Robot shall complete a station-to-station run in under 90 s        | Hypothesis-critical | Timestamped logs          |
| MVR-3 | Hardware e-stop shall remove motor power without software involvement | Safety-critical | Bench test before each session |
| MVR-4 | Speed shall be capped at 0.5 m/s in the trial area                 | Safety-critical   | Config audit + speed log  |
| MVR-5 | Battery shall sustain ≥ 60 min of trial operation                  | Enabling          | Discharge log             |
| MVR-6 | System shall log pose, commands, and sensor health at ≥ 10 Hz      | Enabling          | Log inspection            |
```

### Success Metrics and Statistical Validity

Robotics outcomes vary from trial to trial, so define metrics that can be estimated with a stated confidence.

**Example metrics**

- **Success rate** $\hat{p} = k/n$ (successes over trials)
- **Mean time to goal** and its variability
- **Position error** relative to ground truth
- **Mean time between interventions** (how often a human must help)
- **Energy per task**

For a success-rate claim, the sample size matters. An approximate (normal-approximation) confidence interval for a proportion is:

$$\hat{p} \pm z_{\alpha/2}\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

**Example**

An MVR completes 27 of 30 navigation trials: $\hat{p} = 0.90$. With $z_{0.975} \approx 1.96$:

$$0.90 \pm 1.96\sqrt{\frac{0.90 \times 0.10}{30}} \approx 0.90 \pm 0.107$$

The interval is roughly $[0.79, 1.00]$. A claim of "at least 90% success" is therefore **not established** by 30 trials, even though the point estimate equals 90%. The normal approximation is unreliable for small $n$ or proportions near 0 or 1; for such cases an exact (Clopper–Pearson) or Wilson interval is more appropriate. Decide the trial count *before* testing, based on how tight a bound the decision requires.

**Key Points**

- **Pre-register the pass/fail rule.** Choose thresholds and the trial count in advance to avoid post-hoc rationalization.
- Report **failures with root causes** (mechanical, electrical, perception, planning, environment) rather than only the success rate; the distribution of failure causes directs the next iteration.
- Treat the **first few trials** as shakedown, not data, and document the rule for what counts as a valid trial.

### Threats to Validity

An MVR can mislead if extraneous factors dominate the result.

| Threat | Description | Mitigation |
| --- | --- | --- |
| Hardware unreliability | Loose wiring or brownouts cause failures unrelated to the hypothesis | Layered bring-up, strain relief, power budget, pre-trial checklist |
| Environment mismatch | Test floor/lighting differs from the target | Test in representative conditions; record conditions |
| Operator bias | Experimenter nudges outcomes (resets, retries) | Written protocol; log every intervention |
| Overfitting to the demo | Tuned to one route or scene | Vary start poses and conditions across trials |
| Simulation gap | Sim passes, hardware fails | Require a hardware gate for any physical claim |
| Small sample | Too few trials to support the claim | Compute required n; report intervals |
| Instrumentation error | Ground truth or logging is itself inaccurate | Calibrate reference measurements |
| Scope creep | Extra features dilute the test | Boundary table; change-control on scope |

Behavior of hardware and software varies with version, configuration, and conditions, so treat every MVR result as evidence for the conditions actually tested, not as a universal guarantee.

### Interface-First Scoping

Because an MVR is meant to evolve, **define interfaces even where implementations are temporary**. This preserves modularity and lets components be replaced without rewriting the system.

```mermaid
flowchart LR
    subgraph MVR["MVR Boundary"]
        P["Planner<br/>(existing stack)"]
        L["Localization<br/>(2D LiDAR + odom)"]
        D["Drive Base<br/>(off-the-shelf)"]
        S["Safety Layer<br/>(HW e-stop, speed cap)"]
        U["Operator Interface<br/>(Wizard-of-Oz stub)"]
    end
    ENV["Environment<br/>(office, stations)"]
    OP["Human Operator"]
    OP --> U
    U -- "goal message" --> P
    L -- "pose" --> P
    P -- "velocity cmd" --> S
    S -- "limited cmd" --> D
    D -- "odometry" --> L
    ENV -- "scan data" --> L
    D --> ENV
```

#### Encoding the MVR Contract in Configuration

Capturing scope decisions in a version-controlled file makes the definition executable and auditable.

```yaml
# mvr_definition.yaml — single source of truth for the MVR scope
mvr:
  id: "NAV-MVR-001"
  version: "0.1.0"
  hypothesis: >
    A differential-drive robot with one 2D LiDAR can navigate between three
    named stations in a cluttered office with >=90% success.
  riskiest_assumption: "Low-cost single-LiDAR localization is sufficient in clutter"
  time_box_days: 14
  budget_cap_usd: 1500
  success_criteria:
    success_rate_min: 0.90
    confidence_level: 0.95
    trials_planned: 60
    goal_tolerance_m: 0.20
    max_run_time_s: 90
  failure_criteria:
    - "Any safety-limit violation"
    - "More than 3 human interventions in any 20-trial block"
  fidelity:
    drive_base:   {tier: real}
    localization: {tier: real}
    planner:      {tier: real}
    manipulator:  {tier: excluded}
    voice_ui:     {tier: faked, method: wizard_of_oz}
    enclosure:    {tier: excluded}
    docking:      {tier: deferred, revisit_at: "milestone-2"}
  safety:
    hardware_estop: required
    max_speed_mps: 0.5
    supervised_operation: true
    exclusion_zone_m: 1.0
  instrumentation:
    log_rate_hz: 10
    record_video: true
    ground_truth: "tape-marked goals + overhead camera"
```

#### Automated Scope Check

A small script can flag scope violations, such as trying to include a subsystem marked `excluded`, or a missing safety line.

```python
import yaml
from pathlib import Path

REQUIRED_SAFETY = {"hardware_estop", "max_speed_mps", "supervised_operation"}
VALID_TIERS = {"real", "approximated", "simulated", "faked", "excluded", "deferred"}

def validate_mvr(path: str) -> list[str]:
    """Return a list of scope/definition problems found in an MVR file."""
    cfg = yaml.safe_load(Path(path).read_text())["mvr"]
    problems: list[str] = []

    # Safety must be explicit, regardless of scope.
    missing = REQUIRED_SAFETY - set(cfg.get("safety", {}))
    if missing:
        problems.append(f"Missing safety fields: {sorted(missing)}")

    # Every subsystem needs a valid fidelity tier.
    for name, spec in cfg.get("fidelity", {}).items():
        tier = spec.get("tier")
        if tier not in VALID_TIERS:
            problems.append(f"{name}: invalid fidelity tier '{tier}'")
        if tier == "faked" and "method" not in spec:
            problems.append(f"{name}: faked subsystem must state its method")
        if tier == "deferred" and "revisit_at" not in spec:
            problems.append(f"{name}: deferred subsystem must state revisit milestone")

    # Success criteria must be defined before testing.
    sc = cfg.get("success_criteria", {})
    for key in ("success_rate_min", "trials_planned", "confidence_level"):
        if key not in sc:
            problems.append(f"success_criteria missing '{key}'")

    # A very small trial count cannot support a high success-rate claim.
    if sc.get("trials_planned", 0) < 30:
        problems.append("trials_planned < 30: interval will be too wide to support claim")

    return problems

if __name__ == "__main__":
    issues = validate_mvr("mvr_definition.yaml")
    print("MVR definition OK" if not issues else "\n".join(issues))
```

**Output**



```
MVR definition OK
```

This check is a lightweight guardrail: it enforces that the scope artifact is complete, not that the scope is *wise*. Human review of the riskiest-assumption choice remains necessary.

### Choosing Cheaper Proxies Before Building

Before committing to fabricated hardware, exhaust cheaper ways to retire risk. Each proxy answers a narrower question at lower cost.

| Proxy | Cost/time | Answers | Cannot answer |
| --- | --- | --- | --- |
| Analytical estimate (torque, power, reach, battery life) | Minutes | Order-of-magnitude feasibility | Real-world friction, noise, integration |
| Simulation / digital twin | Hours–days | Planner logic, kinematics, coarse dynamics | Contact fidelity, sensor artifacts |
| Cardboard / foam mockup | Hours | Form, ergonomics, workspace, clearances | Dynamics, performance |
| Teleoperated prototype (Wizard-of-Oz) | Days | Task feasibility, interaction design, requirements | Autonomy, latency, reliability |
| Off-the-shelf reference platform | Days | Integrated performance of a known baseline | Custom-hardware advantages |
| Subsystem test rig | Days | One component's behavior in isolation | Full-system interactions |
| Full MVR | Weeks | End-to-end viability of the core loop | Production cost, manufacturability |

**Key Points**

- Move **up the ladder only when the current rung has answered its question**. A robot built to answer something a spreadsheet could have answered is wasted scope.
- Prefer **existing modules and reference platforms** for everything that is not the riskiest assumption; reserve custom fabrication for the part that embodies the hypothesis.

### Worked Example: Scoping an MVR for an Assistive Object-Retrieval Robot

**Mission**: A home assistive robot fetches small household objects for a mobility-limited user.

**Assumption inventory (selected)**

| # | Assumption | Impact | Uncertainty | Score |
| --- | --- | --- | --- | --- |
| A1 | A low-cost arm can grasp everyday objects from a shelf at ≥ 80% | 5 | 4 | 20 |
| A2 | Users accept the robot moving in living spaces | 4 | 3 | 12 |
| A3 | Robot can navigate typical home clutter | 4 | 3 | 12 |
| A4 | Battery supports a useful day | 3 | 2 | 6 |
| A5 | Speech commands are reliable enough | 3 | 3 | 9 |

**Decision**: A1 has the highest score, so the first MVR targets **grasping**, not navigation or speech.

**MVR scope**

- **Real**: low-cost arm, gripper, RGB-D camera, grasp-planning software, a fixed shelf with representative objects.
- **Approximated**: a static tabletop base (no mobility) approximating the arm's eventual mounting height.
- **Faked**: object selection via a simple touchscreen (Wizard-of-Oz for speech).
- **Excluded**: mobile base, navigation, docking, enclosure, speech stack.
- **Safety**: force-limited gripper, hardware e-stop on arm power, guarded workspace.

**Hypothesis**: "With an RGB-D camera and an off-the-shelf grasp planner, the arm will grasp at least 80% of 10 representative objects from the shelf across 100 attempts (95% confidence)."

**Why this scope is minimal yet viable**: removing the mobile base eliminates entire integration surfaces (odometry, localization, drive electronics, tip-over risk) while keeping every element that determines whether *grasping* works (reach geometry, lighting, object variety, perception, control). The test result therefore speaks directly to A1.

**Test protocol sketch**

```python
import random, statistics

OBJECTS = ["mug", "pill_bottle", "remote", "book", "cup",
           "phone", "glasses_case", "banana", "keys", "bottle"]
N_TRIALS = 100
RNG = random.Random(42)  # fixed seed for reproducible ordering

def run_trial(obj: str, pose_jitter_cm: float) -> dict:
    """Place object with jittered pose, attempt grasp, return structured result."""
    # ... place object, run perception + grasp planner, execute, verify lift ...
    return {"object": obj, "success": True, "cause": None, "time_s": 12.4}

results = []
for i in range(N_TRIALS):
    obj = RNG.choice(OBJECTS)
    jitter = RNG.uniform(0.0, 3.0)            # vary pose to avoid overfitting
    results.append(run_trial(obj, jitter))

k = sum(r["success"] for r in results)
p_hat = k / N_TRIALS
se = (p_hat * (1 - p_hat) / N_TRIALS) ** 0.5
print(f"Success: {k}/{N_TRIALS} = {p_hat:.2%} ± {1.96*se:.2%} (95% normal approx.)")

# Root-cause breakdown of failures directs the next iteration
from collections import Counter
causes = Counter(r["cause"] for r in results if not r["success"])
print("Failure causes:", dict(causes))
```

**Interpreting outcomes**

- **≥ threshold with tight interval** → persevere: add the mobile base as the next MVR increment, reusing the arm interface.
- **Below threshold, dominated by perception failures** → pivot the approach (different camera, lighting, or grasp method) and re-test.
- **Below threshold, dominated by gripper mechanics** → the hardware concept is at fault; redesign the end-effector.
- **Failures dominated by test-rig artifacts** (loose mount, power dips) → result is *inconclusive*; fix validity threats and re-run.

### Persevere, Pivot, or Stop

After the trials, make an explicit decision rather than drifting.

```mermaid
flowchart TD
    A["Trial data + failure analysis"] --> B{"Criteria met<br/>with confidence?"}
    B -- "Yes" --> C["PERSEVERE<br/>Expand scope by one subsystem"]
    B -- "No" --> D{"Failure cause?"}
    D -- "Concept flaw" --> E["PIVOT<br/>Change approach / assumption"]
    D -- "Implementation flaw" --> F["ITERATE<br/>Fix and re-test same hypothesis"]
    D -- "Test-validity flaw" --> G["RE-RUN<br/>Repair rig, repeat protocol"]
    D -- "Assumption unattainable" --> H["STOP<br/>Retire concept, record lessons"]
```

**Key Points**

- Distinguish **concept flaws** from **implementation flaws** using the recorded failure causes; treating an implementation bug as a concept failure prematurely kills viable ideas, while treating a concept flaw as a bug wastes iterations.
- Record the **decision and rationale** in a decision log so later teams understand why scope changed.

### Managing Scope Growth After the First MVR

Once an MVR succeeds, resist adding everything at once. Expand along a **staged roadmap** where each stage retires the next-riskiest assumption.

| Stage | Adds | New risk retired |
| --- | --- | --- |
| MVR-0 | Grasping on fixed shelf | Can the arm/perception do the core task? |
| MVR-1 | Mobile base + basic navigation | Can it get to the shelf reliably? |
| MVR-2 | Integrated fetch-and-return in a real room | Does the end-to-end loop work outside the lab? |
| MVR-3 | Real users, supervised trials | Is it acceptable and useful? |
| Pre-production | Custom enclosure, manufacturability, certification | Can it be built and supported at cost? |

Use a **definition-of-done per stage** and a **change-control rule**: any new requirement must be tied to a hypothesis or safety need, or it is deferred.

### Common Pitfalls and Anti-Patterns

| Anti-pattern | Consequence | Better practice |
| --- | --- | --- |
| Defining the MVR as a feature list | Builds a product, learns little | Define by hypothesis and evidence |
| "Minimum" interpreted as sloppy | Invalid results from flaky hardware | Set a viability threshold; keep hypothesis-critical parts robust |
| Testing many assumptions at once | Confounded results, long integration | One dominant assumption per MVR |
| No pre-stated success criteria | Post-hoc rationalization | Pre-register thresholds and trial count |
| Ignoring safety in the name of speed | Injury or damage; halted project | Safety is a fixed floor, not a scope variable |
| Building custom hardware for non-critical parts | Wasted time and cost | Use off-the-shelf for everything except the risky element |
| Demo-driven tuning | Impressive demo, fragile system | Randomize conditions; report distributions |
| No exclusion list | Scope creep | Boundary table with explicit exclusions |
| Treating the MVR as disposable | Lessons and interfaces lost | Preserve interfaces, data, and decision log |
| Skipping cheap proxies | Expensive builds for answerable questions | Climb the proxy ladder in order |

### MVR Definition Document: Template

A concise, version-controlled document aligns all workstreams. A one- to two-page template:

```markdown
# MVR Definition — <Name> v<version>

## 1. Mission and Stakeholders
<user, environment, task, value; who judges the result>

## 2. Hypothesis and Riskiest Assumption
<falsifiable statement; why this assumption is the riskiest>

## 3. Success and Failure Criteria
<metrics, thresholds, trial count, confidence level, stop conditions>

## 4. Scope Boundary
<table: subsystem × (Real / Approximated / Simulated / Faked / Excluded / Deferred)>

## 5. Requirements
<hypothesis-critical, safety-critical, enabling; each verifiable>

## 6. Interfaces and System Boundary
<mechanical, electrical, software, coordinate frames; diagram>

## 7. Constraints
<time box, budget cap, safety envelope, facilities>

## 8. Test Protocol and Instrumentation
<procedure, conditions, ground truth, logging, operator rules>

## 9. Threats to Validity and Mitigations
<table>

## 10. Decision Rule
<persevere / pivot / iterate / re-run / stop criteria>

## 11. Roadmap
<next MVR increments; deferred items with revisit milestones>

## 12. Change Log and Decision Log
<dated entries>
```

### Conclusion

Scoping a Minimum Viable Robot is an exercise in **disciplined subtraction guided by a testable question**. The essential moves are consistent: name the riskiest assumption, write a falsifiable hypothesis with pre-committed thresholds, assign a fidelity tier to every subsystem (spending real fidelity only where validity demands it), define interfaces so the system can grow, hold safety as a fixed floor, plan statistically meaningful trials, and make an explicit persevere/pivot/stop decision from the evidence. Done well, the MVR converts the expensive, slow nature of hardware into a sequence of small, informative bets, each leaving behind reusable interfaces, data, and a documented rationale for the next increment.

### Related Topics

- Lean startup and build-measure-learn applied to hardware products
- Risk management and FMEA (Failure Modes and Effects Analysis) for prototypes
- Requirements engineering and traceability for robotic systems
- Wizard-of-Oz experiment design and human-robot interaction studies
- Experimental design and statistics for robot trials (confidence intervals, power analysis)
- Systems architecture: interface definition and modular decomposition
- Simulation and digital twins for pre-build risk reduction
- Safety engineering: hazard analysis, e-stop design, and risk assessment for prototypes
- Technology readiness levels (TRL) and staged maturation of robotic products
- Design for manufacturing and assembly (DFM/DFA) for the post-MVR transition
- Product roadmapping and staged-release planning for robotics