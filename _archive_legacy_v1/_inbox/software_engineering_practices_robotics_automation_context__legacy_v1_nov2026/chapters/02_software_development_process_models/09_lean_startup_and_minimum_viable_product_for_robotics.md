## Lean Startup and Minimum Viable Product for Robotics


### Overview

**Lean Startup** is a methodology for developing products and businesses under conditions of extreme uncertainty. It was popularized by Eric Ries, building on Steve Blank's *Customer Development* and on lean manufacturing principles from the Toyota Production System. Its central premise is that the most valuable output of an early-stage effort is **validated learning** about customers, problems, and solutions, rather than features or polished artifacts.

The methodology is organized around the **Build–Measure–Learn (BML)** feedback loop: turn ideas into products, measure how customers actually respond, and use the resulting evidence to decide whether to **persevere** with the current strategy or **pivot** to a new one.

A **Minimum Viable Product (MVP)** is the version of a product that allows a team to collect the maximum amount of validated learning about customers with the least effort. An MVP is an *experiment vehicle*, not a smaller, cheaper, or buggier final product.

Robotics and automation complicate this picture. Unlike pure software, robotic products involve:

- **Physical hardware** with long lead times, tooling costs, and inventory risk
- **Safety hazards** to people, property, and the robot itself
- **Regulatory and certification burdens** (e.g., machinery safety standards, electromagnetic compatibility, medical device rules)
- **Unstructured environments** in which perception and control performance is difficult to predict
- **Integration with existing operations** (conveyors, PLCs, warehouse management systems, human workflows)
- **High customer switching and deployment costs**, which raise the bar for adoption

Consequently, applying Lean Startup to robotics requires adapting MVP design, experiment cost, and pivot criteria to physical and safety realities.

**Key Points**

- Lean Startup optimizes for **learning speed per unit cost**, not for build speed alone.
- A robotics MVP must be **safe first, minimal second**: safety cannot be the dimension that is minimized.
- Many robotics learning goals can be met **without building a robot** (simulation, Wizard-of-Oz, concierge, video prototypes).
- Hardware commitments (tooling, custom silicon, large inventory) should be **deferred until the riskiest assumptions are validated**.
- Behavior of any specific approach varies with domain, customer, regulation, and team maturity.

---

### Foundational Concepts

#### The Build–Measure–Learn Loop

```mermaid
flowchart LR
    I[Ideas / Hypotheses] --> B[Build: MVP or Experiment]
    B --> P[Product / Prototype in Use]
    P --> M[Measure: Actionable Metrics]
    M --> D[Data / Evidence]
    D --> L[Learn: Validate or Invalidate]
    L --> C{Persevere or Pivot?}
    C -->|Persevere| I
    C -->|Pivot| N[New Hypotheses]
    N --> I
```

The loop is planned **backwards**: teams first decide *what they need to learn*, then what to measure, and only then what to build. This inversion is important in robotics, where the temptation is to build impressive hardware before asking what question it answers.

#### Validated Learning

Validated learning is knowledge obtained through empirical experiments that test a specific hypothesis. It contrasts with *vanity metrics* (e.g., number of demo views) that flatter the team without informing decisions.

#### Innovation Accounting

Innovation accounting provides a structure for measuring progress when traditional financial metrics are not yet meaningful:

1. **Establish a baseline** using an MVP.
2. **Tune the engine**: run experiments to move key metrics toward the target.
3. **Pivot or persevere** based on whether metrics are improving.

#### Actionable versus Vanity Metrics

| Category | Vanity Metric | Actionable Metric (Robotics) |
| --- | --- | --- |
| Adoption | Website visits to product page | Number of pilot sites that run the robot on real tasks weekly |
| Performance | Peak speed in a lab demo | Task success rate over N hours of unscripted operation |
| Value | Investor interest | Cost per task versus current manual process |
| Reliability | Uptime on a single good day | Mean time between interventions (MTBI) across sites |
| Engagement | Demo video likes | Repeat usage by operators without engineer assistance |

#### Pivots

A **pivot** is a structured course correction designed to test a new fundamental hypothesis about product, strategy, or engine of growth. Common pivot types adapted for robotics:

| Pivot Type | Description | Robotics Example |
| --- | --- | --- |
| **Zoom-in** | A single feature becomes the whole product | A general mobile manipulator becomes a dedicated bin-picking cell |
| **Zoom-out** | The product becomes a feature of a larger offering | A standalone inspection robot becomes a module in a full inspection platform |
| **Customer segment** | Same product, different customer | A warehouse robot repositioned for hospital supply delivery |
| **Customer need** | Same customer, different problem | Delivery robot reoriented to inventory scanning |
| **Platform** | Application becomes platform, or the reverse | A vertical application becomes a fleet-management and SDK platform |
| **Business architecture** | High-margin/low-volume to low-margin/high-volume, or vice versa | Selling robots outright shifts to Robotics-as-a-Service (RaaS) |
| **Technology** | Achieve the same outcome with different technology | Replace LiDAR-based localization with vision-based localization |
| **Channel** | Change distribution or sales channel | Direct sales to system-integrator partnerships |

---

### Adapting Lean Startup to Robotics

#### Constraints That Change the Playbook

| Software Assumption | Robotics Reality | Adaptation |
| --- | --- | --- |
| Deploy in minutes | Shipping, installation, commissioning take weeks | Use remote pilots, simulation, and staged on-site trials |
| Marginal cost near zero | Each unit has bill-of-materials (BOM) and support cost | Track unit economics from the first pilot |
| Bugs are recoverable | Faults can injure people or damage assets | Safety envelope is a fixed gate on any experiment |
| Users self-serve | Users need training, site prep, integration | Measure *time-to-first-value* including deployment effort |
| Rapid A/B testing | Small sample sizes, physical variability | Use sequential testing, matched sites, and qualitative interviews |
| Pivot is cheap | Hardware pivot can strand inventory and tooling | Prefer modular architectures and delay irreversible commitments |

#### The Riskiest Assumption Test (RAT)

Before building anything, list assumptions and rank them by **uncertainty × impact**. Typical robotics assumption categories:

- **Desirability**: Does the customer have this problem urgently enough to pay?
- **Feasibility**: Can perception, planning, and manipulation meet the required reliability?
- **Viability**: Do unit economics work at realistic scale?
- **Safety and compliance**: Can the system be certified for the target environment?
- **Operability**: Can non-experts deploy and operate it?

Design the **cheapest experiment** that could falsify the riskiest assumption.

$$\text{Assumption Priority} = U \times I$$

where $U \in [0,1]$ is the uncertainty about the assumption and $I \in [0,1]$ is the impact on the business if the assumption is wrong. [Inference] Simple multiplicative scoring is a common heuristic, not a standardized formula, and teams often substitute weighted or ordinal scales.

---

### MVP Types for Robotics

MVPs need not be functioning robots. The following spectrum ranges from zero-hardware experiments to near-production pilots.

#### 1. Problem-Discovery MVPs (No Robot)

- **Customer interviews and site visits**: observe manual workflows, quantify task frequency, cost, and injury rates.
- **Time-and-motion studies**: measure how humans currently perform the task.
- **Landing page / letter-of-intent (LOI) tests**: gauge willingness to commit before any prototype exists.

#### 2. Concierge MVP

A human manually delivers the service the robot would eventually provide, while the team observes edge cases.

**Example:** For a proposed shelf-restocking robot, staff perform restocking with a tablet interface that mimics the intended workflow, capturing task frequencies, exceptions, and layouts.

#### 3. Wizard-of-Oz MVP

The customer interacts with what appears to be an autonomous system, but a human operator controls parts of it remotely.

**Example:** A teleoperated mobile manipulator fetches items while the customer believes autonomy is being tested. The team learns which behaviors customers value and which tasks demand autonomy versus remote assistance.

**Caveats:** Ethical practice requires that participants are not deceived in ways that create safety or consent issues. The remote operator must be able to stop the robot at any time, and the safety system must not depend on the human's attention.

#### 4. Simulation and Digital-Twin MVP

Software-only experiments in physics-based simulation to validate feasibility (e.g., grasp success across object distributions, navigation in layouts derived from the customer's floor plan).

**Limitation:** The *sim-to-real gap* means simulation results can overestimate real performance. [Inference] Simulation is best used to eliminate clearly infeasible options and to prioritize real-world tests, not to certify performance.

#### 5. Video / Demonstration MVP

A scripted, clearly labeled demonstration or rendered concept video used to gauge interest. Useful for desirability tests but silent on feasibility.

#### 6. Single-Feature (Functional) Prototype MVP

A physical prototype that performs **one core task** under constrained conditions.

**Example:** A single-arm cell that picks one product family from a fixed-position tote, built from off-the-shelf arm, gripper, and camera.

#### 7. Piecemeal MVP

The prototype is assembled from existing commercial components and services (collaborative arm, commodity depth camera, cloud vision API) to avoid custom engineering.

#### 8. Pilot / Limited-Deployment MVP

A small number of robots deployed at real customer sites under close supervision, with defined scope, safety measures, and success criteria. This is often the first MVP that produces credible commercial evidence.

#### 9. Robotics-as-a-Service (RaaS) Pilot

Customers pay a recurring fee for outcomes (e.g., per pick or per hour) rather than purchasing hardware. This tests willingness to pay and reveals true operating costs while limiting customer capital risk.

**MVP Selection Guide**

| Learning Goal | Suitable MVP Type | Approx. Relative Cost |
| --- | --- | --- |
| Is the problem real and painful? | Interviews, site observation, LOIs | Very low |
| What workflow steps matter? | Concierge | Low |
| What level of autonomy is required? | Wizard-of-Oz | Low–medium |
| Is the algorithmic approach feasible? | Simulation, offline dataset benchmarks | Low–medium |
| Does the hardware concept function? | Single-feature prototype, piecemeal MVP | Medium |
| Will customers pay, and what does it cost to serve? | Pilot, RaaS pilot | Medium–high |

Relative costs vary widely by domain; treat the column as an ordinal guide only.

---

### Defining a Robotics MVP: A Structured Method

#### Step 1: State the Hypothesis

Use a falsifiable format:

> *We believe that [customer segment] will [behavior] because [reason]. We will know this is true when [measurable signal] reaches [threshold] within [time].*

**Example:**

> We believe that mid-size e-commerce fulfillment centers will adopt a robotic tote-unloading cell for at least 30% of inbound totes because unloading is their top source of back injuries. We will know this is true when three pilot sites each route at least 30% of inbound totes to the cell for four consecutive weeks with an intervention rate below 1 per 100 totes.

#### Step 2: Define the Learning Objective and Success Criteria

Pre-register thresholds **before** running the experiment to prevent post-hoc rationalization.

#### Step 3: Choose the Cheapest Valid Experiment

Pick the least expensive MVP type that can *actually* falsify the hypothesis. If a concierge test can answer the question, do not build hardware.

#### Step 4: Establish the Safety Envelope

Independent of the experiment's learning goals, define non-negotiable safety constraints:

- Hazard identification for the prototype and test environment
- Speed and force limits; protective stops; emergency stop accessibility
- Separation of humans and robots where required (fencing, light curtains, safety-rated scanners) or power-and-force-limited operation for collaborative applications
- Trained operators, supervised operation, and incident-reporting procedures
- Compliance with applicable local regulations and site rules

Applicable standards depend on robot type and jurisdiction; commonly referenced ones include ISO 10218 (industrial robots), ISO/TS 15066 (collaborative operation), ISO 13849-1 (safety-related control systems), IEC 61508 (functional safety), and ISO 3691-4 (driverless industrial trucks). Consult current editions and qualified safety professionals.

#### Step 5: Instrument the Prototype

Design telemetry into the MVP so the Measure step is automatic.

#### Step 6: Run, Measure, and Decide

Compare results with pre-registered thresholds and decide to persevere, pivot, or stop.

---

### Instrumentation for Measurement

The following ROS 2–style logging node illustrates how an MVP can record actionable metrics such as task outcomes, human interventions, and cycle times, so that experiments yield evidence rather than anecdotes.

**Example (Python, ROS 2 `rclpy`)**

```python
#!/usr/bin/env python3
"""MVP telemetry node: records task outcomes and human interventions
to a JSON Lines file for later analysis of experiment metrics."""
import json
import time
from pathlib import Path

import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class MvpTelemetry(Node):
    def __init__(self) -> None:
        super().__init__("mvp_telemetry")
        self.declare_parameter("log_path", "/var/log/mvp/events.jsonl")
        self.declare_parameter("site_id", "pilot_site_01")
        self.log_path = Path(self.get_parameter("log_path").value)
        self.site_id = self.get_parameter("site_id").value
        self.log_path.parent.mkdir(parents=True, exist_ok=True)

        # Topics carrying JSON-encoded event payloads (illustrative)
        self.create_subscription(String, "/task_events", self.on_task_event, 10)
        self.create_subscription(String, "/intervention_events", self.on_intervention, 10)

    def _write(self, kind: str, payload: dict) -> None:
        record = {
            "t": time.time(),
            "site": self.site_id,
            "kind": kind,
            **payload,
        }
        with self.log_path.open("a", encoding="utf-8") as f:
            f.write(json.dumps(record) + "\n")

    def on_task_event(self, msg: String) -> None:
        # Expected payload: {"task_id": "...", "result": "success|failure", "cycle_s": 7.4}
        self._write("task", json.loads(msg.data))

    def on_intervention(self, msg: String) -> None:
        # Expected payload: {"task_id": "...", "reason": "grasp_fail|nav_stuck|other"}
        self._write("intervention", json.loads(msg.data))


def main() -> None:
    rclpy.init()
    node = MvpTelemetry()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Example (analysis script computing MVP metrics)**

```python
#!/usr/bin/env python3
"""Compute experiment metrics from telemetry logs."""
import json
from collections import Counter
from pathlib import Path
from statistics import mean, median

def load(path: str):
    return [json.loads(line) for line in Path(path).read_text().splitlines() if line]

events = load("events.jsonl")
tasks = [e for e in events if e["kind"] == "task"]
interventions = [e for e in events if e["kind"] == "intervention"]

n_tasks = len(tasks)
n_success = sum(1 for t in tasks if t["result"] == "success")
success_rate = n_success / n_tasks if n_tasks else 0.0
intervention_rate_per_100 = 100 * len(interventions) / n_tasks if n_tasks else 0.0
cycle_times = [t["cycle_s"] for t in tasks if "cycle_s" in t]

print(f"tasks:                     {n_tasks}")
print(f"success rate:              {success_rate:.3f}")
print(f"interventions / 100 tasks: {intervention_rate_per_100:.2f}")
print(f"cycle time mean/median:    {mean(cycle_times):.2f} / {median(cycle_times):.2f} s")
print("intervention causes:", Counter(i["reason"] for i in interventions).most_common())
```

**Output**

```text
tasks:                     1240
success rate:              0.962
interventions / 100 tasks: 3.87
cycle time mean/median:    7.81 / 7.40 s
intervention causes: [('grasp_fail', 31), ('nav_stuck', 12), ('other', 5)]
```

The numbers above are illustrative. Real telemetry pipelines should add timestamps synchronized across devices, schema versioning, data-retention and privacy controls, and secure transport.

#### Comparing Experiment Results Statistically

With small pilot samples, the difference between a baseline and a variant should be judged with appropriate uncertainty estimates. For a success proportion $\hat{p}$ observed over $n$ trials, an approximate 95% confidence interval (normal approximation) is:

$$\hat{p} \pm 1.96\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

The normal approximation is unreliable for small $n$ or when $\hat{p}$ is near 0 or 1; the Wilson score or Clopper–Pearson intervals are preferable in those cases.

---

### Engineering Architecture for Learning Speed

The architecture of a robotics MVP should make the *next* experiment cheap. Practical patterns:

- **Modular, interface-driven design**: separate perception, planning, control, and application logic behind stable interfaces (e.g., ROS 2 topics/services/actions) so components can be swapped without rewrites.
- **Hardware abstraction layers**: isolate drivers so the same software runs on a development kit and on the later custom platform.
- **Configuration over code**: expose tunable parameters (thresholds, speeds, task sequences) through configuration files or dashboards.
- **Teleoperation and remote assistance from day one**: lets the MVP handle long-tail failures while data on those failures is collected for later automation.
- **Data flywheel**: log sensor streams and outcomes so failures become training and test data.
- **Simulation parity**: maintain a simulation model of the MVP setup to reproduce field issues and test changes before deployment.
- **Over-the-air (OTA) updates** with rollback, so iterations reach pilot sites quickly and safely.

```mermaid
flowchart TD
    subgraph Robot MVP
        S[Sensors] --> PER[Perception Module]
        PER --> PLN[Planner / Task Logic]
        PLN --> CTL[Controller]
        CTL --> ACT[Actuators]
        SAF[Safety Controller: E-stop, limits, monitors] --> ACT
        PLN --> TEL[Telemetry Logger]
        PER --> TEL
    end
    TEL --> CLD[(Cloud / Data Store)]
    CLD --> DASH[Metrics Dashboard]
    CLD --> SIM[Simulation and Replay]
    OP[Remote Operator Console] <--> PLN
    DASH --> DEC{Persevere or Pivot?}
    SIM --> DEC
```

The **safety controller** is shown as independent of the experimental application logic so that iteration on the learning-oriented software does not weaken safeguards. [Inference] Independence of safety functions is a widely recommended design principle; specific requirements depend on the applicable standard and risk assessment.

---

### Cost and Risk Management for Hardware MVPs

#### Delay Irreversible Commitments

| Commitment | Risk if Made Early | Deferral Strategy |
| --- | --- | --- |
| Injection-molding tooling | Expensive rework if form factor changes | 3D printing, CNC, urethane casting for early units |
| Custom PCB or ASIC | Long spins, obsolete assumptions | Dev boards, carrier boards, FPGA prototypes |
| Large component orders | Stranded inventory after a pivot | Small lots, distributor stock, second-source planning |
| Custom actuators | Long lead times | Off-the-shelf servos, harmonic drives, cobot arms |
| Certification of final design | Re-testing after each change | Pre-compliance testing; freeze design only after validation |

#### Unit Economics from the Start

Track the metrics that ultimately determine viability:

$$\text{Contribution Margin per Unit} = \text{Revenue per Unit} - \left(\text{BOM} + \text{Assembly} + \text{Installation} + \text{Support} + \text{Warranty}\right)$$



$$\text{Payback Period} = \frac{\text{Customer Capital Cost}}{\text{Annual Savings from Automation}}$$

A robotics MVP that solves the task but requires an engineer on-site every day can validate *desirability* while invalidating *viability*, which is a valuable learning outcome.

#### Technical Debt Considerations

MVP code and hardware are deliberately expedient. Manage debt consciously:

- Record shortcuts in a debt register with the trigger that requires repayment (e.g., before second pilot site, before certification).
- Never take shortcuts on **safety-related** functions.
- Plan a **rebuild-versus-evolve** decision at product-market-fit milestones.

---

### Lean Startup Workflow for a Robotics Venture: Example Walkthrough

**Scenario:** A startup proposes an autonomous floor-cleaning robot for mid-size retail stores.

| Phase | Hypothesis | Experiment | Metric and Threshold | Outcome |
| --- | --- | --- | --- | --- |
| 1. Problem | Store managers spend significant labor on after-hours floor cleaning and find quality inconsistent | 20 interviews, observation of 5 stores | ≥ 60% report cleaning as a top-3 labor pain | Validated for a segment; grocery stores most acute |
| 2. Solution interest | Managers would pay a monthly fee for reliable autonomous cleaning | Concierge trial: staff follow the robot's planned route sheets manually; LOIs solicited | ≥ 5 LOIs at target price | 4 LOIs; price sensitivity identified |
| 3. Feasibility | Navigation in cluttered aisles is achievable with commodity sensors | Simulation on real store floor plans plus a piecemeal prototype on a commercial cleaning base | Coverage ≥ 90%, ≤ 1 stuck event per 4 hours | Coverage met; stuck events too high near pallets |
| 4. Pivot decision | Aisle clutter is the dominant failure | *Pivot (customer segment)* to big-box retail with wider aisles | Re-run feasibility test | Stuck events fall within threshold |
| 5. Pilot | Pilot sites accept the robot with limited supervision | 3 sites, 8-week RaaS pilot, remote-assist enabled | Intervention rate < 2 per shift; retention past week 8 | Two of three sites continue; one pauses due to schedule conflicts |
| 6. Scale readiness | Unit economics support expansion | Cost model from pilot telemetry | Contribution margin > 0 at 50 units [Unverified] | Requires reducing remote-assist labor per robot |

This illustrative walkthrough shows how evidence drives a **customer-segment pivot** and how the MVP type evolves from interviews to a RaaS pilot.

---

### Integrating Lean Startup with Engineering Practices

| Engineering Practice | Contribution to Lean Robotics |
| --- | --- |
| Continuous integration with simulation and hardware-in-the-loop | Shortens Build and Measure phases |
| Feature flags and staged rollouts | Enable per-site experiments and safe rollback |
| Automated regression suites on recorded data | Prevent iteration from degrading previously validated behavior |
| Architecture decision records (ADRs) | Capture why pivots and design choices were made |
| Risk registers and hazard logs | Maintain safety visibility as designs change quickly |
| Definition of Done that includes telemetry and safety checks | Ensures each increment is measurable and safe |
| Retrospectives tied to innovation accounting | Connect team process improvement with validated-learning outcomes |

Lean Startup also composes with other process models: **Scrum sprints** can execute the Build phase; **Stage-Gate** decisions can be framed as persevere/pivot checkpoints once a product is past initial validation. [Inference] Organizations frequently blend these models, and the optimal mix varies with product maturity and regulatory exposure.

---

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Description | Mitigation |
| --- | --- | --- |
| **"Minimum" without "Viable"** | MVP too weak to yield trustworthy evidence | Define what evidence is needed, then build the smallest artifact that can produce it |
| **Demo-driven development** | Optimizing for a polished, brittle demo | Test on unscripted tasks in real environments |
| **Safety as a variable** | Cutting protective measures to move faster | Treat the safety envelope as a fixed constraint |
| **Solution-first thinking** | Building the robot before validating the problem | Run problem interviews and concierge tests first |
| **Vanity metrics** | Celebrating impressions rather than usage | Use actionable metrics with pre-registered thresholds |
| **Premature scaling** | Investing in production, hiring, and marketing before validation | Gate scaling on innovation-accounting milestones |
| **Endless pivoting** | Changing direction without a testable hypothesis | Require each pivot to state a new falsifiable hypothesis |
| **Never pivoting** | Sunk-cost attachment to hardware investments | Set persevere/pivot review dates and stop criteria in advance |
| **Overfitting to a single pilot site** | Solving one customer's quirks | Validate across multiple sites and environments |
| **Ignoring service costs** | Hidden support and integration burden | Track hours of engineer time per deployment as a metric |
| **Deceptive Wizard-of-Oz** | Misleading participants in ways that impact consent or safety | Disclose appropriately and maintain independent safety systems |

---

### Illustration: Robotics MVP Learning Ladder

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, sans-serif" font-size="12">
<title>Robotics MVP Learning Ladder (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Robotics MVP Learning Ladder (svg_diagram)</text>

<rect x="30" y="240" width="120" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="90" y="262" text-anchor="middle">Interviews /</text>
<text x="90" y="278" text-anchor="middle">Site Study</text>
<rect x="150" y="205" width="120" height="85" fill="#e0e7ff" stroke="#4338ca" />
<text x="210" y="240" text-anchor="middle">Concierge</text>
<text x="210" y="256" text-anchor="middle">MVP</text>
<rect x="270" y="170" width="120" height="120" fill="#ede9fe" stroke="#6d28d9" />
<text x="330" y="225" text-anchor="middle">Wizard-of-Oz /</text>
<text x="330" y="241" text-anchor="middle">Simulation</text>
<rect x="390" y="135" width="120" height="155" fill="#fce7f3" stroke="#be185d" />
<text x="450" y="205" text-anchor="middle">Single-Feature</text>
<text x="450" y="221" text-anchor="middle">Prototype</text>
<rect x="510" y="100" width="120" height="190" fill="#fde68a" stroke="#b45309" />
<text x="570" y="190" text-anchor="middle">Supervised</text>
<text x="570" y="206" text-anchor="middle">Pilot</text>
<rect x="630" y="65" width="110" height="225" fill="#bbf7d0" stroke="#15803d" />
<text x="685" y="175" text-anchor="middle">RaaS /</text>
<text x="685" y="191" text-anchor="middle">Scaled Pilot</text>

<line x1="30" y1="305" x2="740" y2="305" stroke="#374151" stroke-width="1.5" />
<polygon points="740,305 730,300 730,310" fill="#374151" />
<text x="385" y="322" text-anchor="middle">Increasing cost, fidelity, and commercial evidence →</text>
<text x="30" y="56" font-size="11">Each step is taken only if the riskiest remaining assumption cannot be tested more cheaply.</text>
</svg>

---

### Practical Checklist: Planning a Robotics MVP Experiment

1. **Hypothesis**: Is it falsifiable, with a metric, threshold, and time window?
2. **Riskiest assumption**: Is this the assumption with the highest uncertainty × impact?
3. **Cheapest valid test**: Could a lower-fidelity MVP produce the same evidence?
4. **Safety envelope**: Are hazards identified, mitigations in place, and operators trained?
5. **Instrumentation**: Are metrics captured automatically with trustworthy timestamps?
6. **Ethics and consent**: Are participants informed, and is data handled appropriately?
7. **Success and stop criteria**: Are thresholds and decision dates pre-registered?
8. **Reversibility**: Does the experiment avoid irreversible hardware or contractual commitments?
9. **Learning capture**: Will results, decisions, and rationale be documented?
10. **Next-step options**: Are persevere and pivot paths pre-thought so the team can act quickly?

---

### Conclusion

Lean Startup and the MVP concept give robotics teams a disciplined way to convert uncertainty into evidence before committing scarce capital to hardware, certification, and scale. In robotics, the key adaptations are:

- Prefer **low-cost learning vehicles** (interviews, concierge, Wizard-of-Oz, simulation) before building hardware.
- Keep **safety non-negotiable** and architecturally independent of experimental logic.
- Design MVPs with **telemetry and modularity** so each iteration is measurable and cheap.
- Judge progress by **innovation accounting and actionable metrics**, including unit economics and operational burden.
- Use **pivots** deliberately, driven by pre-registered thresholds, and defer irreversible hardware commitments until core assumptions are validated.

The approaches and thresholds shown are reference patterns; actual outcomes depend on domain, customer environment, regulatory context, team capability, and execution.

---

**Related Topics**

- Customer Development and problem–solution fit versus product–market fit
- Business Model Canvas and Lean Canvas for robotics ventures
- Experiment design, sequential testing, and small-sample statistics for pilots
- Robotics-as-a-Service (RaaS) business and pricing models
- Wizard-of-Oz and teleoperation-assisted autonomy design
- Simulation, digital twins, and sim-to-real transfer for early validation
- Safety standards and risk assessment for prototypes (ISO 10218, ISO/TS 15066, ISO 13849)
- Technology Readiness Levels (TRL) and Manufacturing Readiness Levels (MRL)
- Design for Manufacturing and Assembly (DFMA) during MVP-to-product transition
- Hybrid Agile and Stage-Gate governance for post-MVP scaling
- Data flywheels and continuous learning pipelines for fleet robotics
- Technical debt management and rebuild-versus-evolve decisions