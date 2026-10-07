## Trust and predictability in robot behavior


### Overview

**Trust** in human-robot interaction is commonly defined, following Lee and See's work on trust in automation, as the attitude that an agent will help an individual achieve their goals in a situation marked by uncertainty and vulnerability. **Predictability** is the degree to which an observer can correctly anticipate what a robot will do next, given what they have seen so far.

For Autonomous Mobile Robots (AMRs), both properties matter because AMRs share space with people who did not design them and may not understand them: warehouse pickers, hospital staff, hotel guests, and pedestrians. An AMR that behaves unpredictably forces nearby people to spend attention on it, to keep extra distance, or to work around it. An AMR that is trusted too much is dangerous in a different way: people walk into its blind spots or ignore its warnings.

**Key Points**

- The design goal is **calibrated trust**, meaning trust that matches the robot's actual capability, not maximal trust.
- Trust is a property of the human, while **trustworthiness** is a property of the robot. Design changes the robot, and trust follows through experience.
- Predictability comes from consistent, smooth, convention-following motion. Legibility comes from motion that reveals intent. Transparency comes from communicating state and reasons.
- Trust is usually reported to be lost faster than it is gained, so failure handling matters as much as nominal performance.
- Safety must never depend on human trust or attention. Trust engineering sits on top of an independent safety layer.

### Conceptual Foundations

#### Trust Models

| Framework | Dimensions | Use for AMR design |
| --- | --- | --- |
| Lee and See (trust in automation) | Performance, process, purpose | Ask what the robot does, how it decides, and why it exists |
| Mayer, Davis, and Schoorman (organizational trust) | Ability, benevolence, integrity | Interpret trust in the robot's competence and in the operating organization |
| Hancock et al. (HRI trust meta-analysis) | Robot, human, and environment factors | Prioritize robot performance and attributes, which the meta-analysis reported as the strongest influences on trust |

#### Related Concepts

| Concept | Definition | AMR example |
| --- | --- | --- |
| Reliance | Observable behavior of depending on the robot | A picker leaves items for the AMR to carry |
| Trust | Attitude or belief about the robot | A picker believes the AMR will stop for them |
| Trustworthiness | The robot's actual capability and integrity | The AMR's real detection rate and stopping performance |
| Calibration | Match between trust and trustworthiness | A picker's confidence is neither above nor below the AMR's actual reliability |

#### Miscalibration

Parasuraman and Riley described three failure patterns in human use of automation:

- **Misuse:** overreliance, such as stepping in front of an AMR because it "always stops".
- **Disuse:** underreliance, such as blocking an AMR or disabling its sensors because it is "unreliable".
- **Abuse:** designers deploying automation without regard for its effect on human operators.

#### Trust Calibration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="100%" role="img" aria-label="Trust calibration (svg_diagram)">
<title>Trust Calibration (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Trust Calibration (svg_diagram)</text>
<line x1="80" y1="340" x2="600" y2="340" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="340" x2="80" y2="50" stroke="currentColor" stroke-width="2" />
<text x="340" y="382" text-anchor="middle" font-size="13" fill="currentColor">Actual robot reliability / capability</text>
<text transform="translate(30,195) rotate(-90)" text-anchor="middle" font-size="13" fill="currentColor">Human trust</text>
<text x="80" y="358" text-anchor="middle" font-size="11" fill="currentColor">low</text>
<text x="590" y="358" text-anchor="middle" font-size="11" fill="currentColor">high</text>
<text x="64" y="340" text-anchor="end" font-size="11" fill="currentColor">low</text>
<text x="64" y="60" text-anchor="end" font-size="11" fill="currentColor">high</text>
<line x1="80" y1="340" x2="580" y2="70" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text transform="translate(330,195) rotate(-28.4)" text-anchor="middle" font-size="12" fill="currentColor">Calibrated trust (ideal)</text>
<text x="200" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Overtrust: misuse</text>
<text x="200" y="130" text-anchor="middle" font-size="11" fill="currentColor">trust exceeds capability</text>
<text x="470" y="300" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Undertrust: disuse</text>
<text x="470" y="320" text-anchor="middle" font-size="11" fill="currentColor">capability exceeds trust</text>
</svg>

#### Trust Dynamics

- **Dispositional trust:** a person's general tendency to trust technology.
- **Initial (situational) trust:** formed before interaction, from appearance, reputation, and organizational endorsement.
- **Learned (dynamic) trust:** updated through direct experience of robot behavior.
- **Asymmetry:** a single visible failure, especially one that feels dangerous, is commonly reported to reduce trust more than one success raises it [Inference: magnitude varies with severity, context, and individual].

### Predictability, Legibility, and Transparency

These three properties are related but distinct.

| Property | Question it answers | Mechanism | Example |
| --- | --- | --- | --- |
| Predictability | What will it do next? | Behave as the observer expects | Robot keeps a straight, steady line down the aisle |
| Legibility | Where is it going? | Motion that reveals the goal early | Robot shifts right early to show it will pass on the right |
| Transparency | What state is it in and why? | Signals and displays | Light pattern shows "yielding" |
| Explainability | Why did it do that? | Reasons given on request or after the event | "Stopped: person detected in path" |

Legibility and predictability can conflict. Dragan, Lee, and Srinivasa formalized this. If the observer expects the robot to follow an approximately cost-optimal trajectory $\xi$ with cost $C[\xi]$, the probability of a trajectory given start $S$ and goal $G$ is:

$$P(\xi \mid S,G) \propto e^{-C[\xi]}$$

The most **predictable** trajectory is the cost-minimizing one:

$$\xi_P = \arg\min_{\xi} C[\xi]$$

For **legibility**, the observer sees only a trajectory prefix $\xi_{S\to Q}$ ending at point $Q$ and infers the goal. With $V_G(q) = -\min_{\xi_{q\to G}} C[\xi]$ as the (negative) cost-to-go, the goal posterior is approximately:

$$P(G \mid \xi_{S\to Q}) \propto \frac{e^{-C[\xi_{S\to Q}] - V_G(Q)}}{e^{-V_G(S)}}\,P(G)$$

A legible trajectory makes this posterior peak at the true goal $G^*$ as early as possible. It usually deviates from the straight-line optimum by *exaggerating* the motion toward the goal. This is a simplified statement of the published formulation, which also weights earlier portions of the trajectory more heavily.

**Example**

An AMR approaches a corridor junction with a person walking toward it. A straight-line path toward the middle gives the person no cue about which side the robot will pass on. A legible AMR moves 0.3 to 0.5 m toward its chosen side well before the meeting point, so the person can infer its intent from the motion alone. This costs a slightly longer path and is the price of legibility.

### Factors That Shape Trust in AMRs

| Category | Factors | Design levers |
| --- | --- | --- |
| Robot performance | Reliability, task success, stopping behavior, failure rate | Rigorous validation, fail-safe defaults |
| Robot behavior | Smoothness, consistency, social conventions, speed | Motion planning, velocity shaping, hysteresis |
| Robot appearance | Size, shape, color, anthropomorphic cues | Form factor, restrained styling |
| Communication | Signal clarity, state visibility, explanation | Lights, sounds, displays, apps |
| Human | Prior experience, training, propensity to trust, attitudes toward robots | Onboarding, demonstrations |
| Environment | Task risk, time pressure, crowding, organizational culture | Site design, procedures, staffing |

The Hancock et al. meta-analysis reported that robot-related factors, especially performance and attributes, had the largest effects on trust, and that environmental factors had smaller effects. Human-related factors had comparatively small effects in the studies reviewed [Inference: effect sizes depend on the studies included and may not transfer to a specific deployment].

Anthropomorphic appearance tends to raise expectations of capability, which can produce a gap between what people expect and what the AMR can do [Inference: the effect is task- and population-dependent]. A neutral, functional appearance that matches actual capability is usually safer.

### Designing Predictable Motion

#### Principles

1. **Smoothness:** limit acceleration and jerk. Abrupt starts, stops, and swerves are hard to anticipate and feel unsafe.
2. **Consistency:** behave the same way in the same situation, across time and across every robot in the fleet.
3. **Convention:** follow local passing conventions (keep left or right, depending on site and region), yield rules, and speed limits.
4. **Hysteresis:** do not flip between routes on marginal cost changes, since oscillating decisions look erratic.
5. **Graded response:** speed should vary smoothly with distance to people, not switch between "full speed" and "stop".
6. **Predictable failure:** every fault should produce a small, known set of behaviors (for example, stop in place and signal).

#### Jerk-Limited Motion

The jerk cost over a trajectory of duration $T$ is:

$$J = \int_0^T \left\lVert \dddot{x}(t) \right\rVert^2 dt$$

Minimizing $J$ produces smooth velocity profiles, and velocity smoothing filters approximate this by limiting acceleration and deceleration. Nav2 is the ROS 2 navigation framework, and its velocity smoother node limits the rate of change of velocity commands:

```yaml
velocity_smoother:
  ros__parameters:
    smoothing_frequency: 20.0
    scale_velocities: false
    feedback: "OPEN_LOOP"
    max_velocity: [1.5, 0.0, 1.8]
    min_velocity: [-0.3, 0.0, -1.8]
    max_accel: [1.0, 0.0, 2.0]
    max_decel: [-1.5, 0.0, -2.5]
    odom_topic: "odom"
    odom_duration: 0.1
    deadband_velocity: [0.0, 0.0, 0.0]
    velocity_timeout: 1.0
```

The three array entries are the x, y, and angular components. Parameter names and defaults can differ between Nav2 releases, so verify them against the installed version.

#### Proximity-Based Speed Governor

A proximity governor makes speed a smooth, learnable function of distance to the nearest person. People can learn that the robot "slows as it gets close", which is a predictability property in itself. It also applies a physical stopping-distance cap so the ramp can never be more aggressive than the robot's braking allows.

The ramp speed is:

$$v_{ramp}(d) = v_{nom}\cdot \text{clamp}\!\left(\frac{d - d_{stop}}{d_{slow} - d_{stop}},\,0,\,1\right)$$

The braking cap, for reaction latency $t_r$, deceleration $a$, and residual clearance $d_m$, is:

$$v_{cap}(d) = -a\,t_r + \sqrt{a^2 t_r^2 + 2a\,(d - d_m)}$$

The commanded limit is $\min(v_{ramp}, v_{cap})$.

```python
import math
from dataclasses import dataclass


def clamp(x, lo, hi):
    return max(lo, min(hi, x))


@dataclass
class SpeedGovernor:
    v_nom: float = 1.5     # m/s, nominal cruise speed
    d_stop: float = 0.5    # m, distance at which allowed speed reaches zero
    d_slow: float = 3.0    # m, distance beyond which cruise speed is allowed
    decel: float = 1.0     # m/s^2, reliable braking capability
    t_react: float = 0.3   # s, perception plus actuation latency
    margin: float = 0.5    # m, residual clearance kept when stopped

    def ramp_speed(self, d):
        s = (d - self.d_stop) / (self.d_slow - self.d_stop)
        return self.v_nom * clamp(s, 0.0, 1.0)

    def braking_cap(self, d):
        free = d - self.margin
        if free <= 0.0:
            return 0.0
        a, t = self.decel, self.t_react
        return -a * t + math.sqrt((a * t) ** 2 + 2.0 * a * free)

    def max_speed(self, d):
        return min(self.ramp_speed(d), self.braking_cap(d))


gov = SpeedGovernor()
for d in (4.0, 2.0, 1.0, 0.6):
    print(f"d={d:.1f} m -> v_max={gov.max_speed(d):.2f} m/s")
```

**Output**

```plaintext
d=4.0 m -> v_max=1.50 m/s
d=2.0 m -> v_max=0.90 m/s
d=1.0 m -> v_max=0.30 m/s
d=0.6 m -> v_max=0.06 m/s
```

In this parameter set the ramp is the binding constraint at every distance shown. The braking cap only binds if the ramp is tuned to be more permissive than the robot's physical stopping ability. The governor assumes the person is static or slow-moving. For fast-approaching people or moving obstacles, add a closing-speed term or time-to-collision limit.

#### Route Hysteresis

Planners that re-evaluate routes every cycle can flip between near-equal alternatives, producing visible dithering. A selector with a switching margin and a minimum dwell time suppresses this:

$$\text{switch if}\quad C_{new} < (1-\delta)\,C_{current} \;\;\text{and}\;\; t - t_{switch} \ge t_{dwell}$$

```python
import math


class PathSelector:
    """Keeps the current route unless a candidate is clearly and durably better."""

    def __init__(self, switch_margin=0.15, min_dwell_s=2.0):
        self.margin = switch_margin
        self.min_dwell = min_dwell_s
        self.current = None
        self.t_switch = -math.inf

    def select(self, costs, now):
        """costs: dict route_id -> current cost of every candidate route."""
        best = min(costs, key=costs.get)
        if self.current is None or self.current not in costs:
            return self._switch(best, now)
        clearly_better = costs[best] < costs[self.current] * (1.0 - self.margin)
        dwelled = (now - self.t_switch) >= self.min_dwell
        if best != self.current and clearly_better and dwelled:
            return self._switch(best, now)
        return self.current

    def _switch(self, route, now):
        self.current, self.t_switch = route, now
        return route


sel = PathSelector()
print(sel.select({"L": 10.0, "R": 10.4}, now=0.0))
print(sel.select({"L": 10.0, "R": 9.6}, now=1.0))
print(sel.select({"L": 10.0, "R": 8.0}, now=3.0))
```

**Output**

```plaintext
L
L
R
```

At $t=1$ the right route is only 4% cheaper, so the robot keeps the left route. At $t=3$ the right route is 20% cheaper and the dwell time has elapsed, so it switches.

#### Social Navigation

Human-aware navigation treats people as more than moving obstacles. Common practices include:

- **Personal space:** Hall's proxemics describes intimate, personal, social, and public zones. Commonly cited approximate boundaries are about 0.45 m, 1.2 m, and 3.6 m, and real distances vary with culture, context, and individual.
- **Social cost layers:** add an asymmetric cost around each tracked person, larger in front than behind. In the person's heading-aligned frame $(x', y')$, an asymmetric Gaussian cost is:

$$C_{social}(x',y') = A\exp\!\left(-\frac{x'^2}{2\sigma_{x}^2} - \frac{y'^2}{2\sigma_{y}^2}\right)$$

with $\sigma_x$ chosen larger for $x'>0$ (in front of the person) than for $x'<0$.

- **Costmap:** in Nav2, a costmap is a grid of traversal costs the planner and controller use to avoid obstacles. Social costs can be added as an extra layer. Third-party social layer plugins exist, and their availability and interfaces vary by ROS 2 distribution.
- **Passing behavior:** pass at a comfortable lateral distance, avoid cutting through conversing groups, and slow before doorways and blind corners.
- **Speed zones:** Nav2's costmap speed filter can publish speed limits from a mask, so speed can drop in designated areas such as pedestrian crossings. Confirm the feature and message types for the installed release.

### Communicating Intent and State

#### Signal Modalities

| Modality | Strengths | Limitations |
| --- | --- | --- |
| Implicit motion (slowing, early lateral shift) | Needs no attention or training | Ambiguous if not exaggerated |
| Lights (LED bars, turn indicators) | Visible at range, silent | Compromised by glare, distance, and color vision differences |
| Floor projection (path or zone) | Shows the intended path directly | Limited in bright light or on dark floors |
| Sound (tones, speech) | Works out of line of sight | Hard to hear in loud environments, can annoy |
| On-robot display | Rich information | Needs proximity and attention |
| Fleet app or AR overlay | Full context for supervisors | Not accessible to bystanders |

#### Design Guidelines

- **Consistency:** the same state must always produce the same signal, on every robot at a site.
- **Redundancy:** convey safety-relevant states through more than one channel, for example light plus motion.
- **Salience without alarm:** reserve urgent signals for urgent states, since constant alarms cause habituation.
- **Small vocabulary:** a handful of clearly distinguishable states is easier to learn than dozens.
- **Accessibility:** do not rely on color alone, and consider color vision deficiency and hearing limitations.
- **Compliance:** safety standards such as ISO 3691-4 contain requirements for warning devices on driverless industrial trucks. Consult the current edition and site risk assessment for requirements that apply to your machine.

#### State Model and Signal Mapping

```mermaid
stateDiagram-v2
    [*] --> Cruising
    Cruising --> Yielding: person or vehicle in path
    Yielding --> Cruising: path clear
    Yielding --> Blocked: no safe progress after wait limit
    Blocked --> HelpRequested: recovery behaviors exhausted
    HelpRequested --> Teleoperated: operator takes control
    Teleoperated --> Cruising: operator releases robot
    Cruising --> Fault: safety fault
    Yielding --> Fault: safety fault
    Blocked --> Fault: safety fault
    Fault --> [*]
```

An **example** signal convention for these states (illustrative, not a standard):

| State | Light pattern | Sound | Meaning to nearby people |
| --- | --- | --- | --- |
| Cruising | Steady, with turn indicators when turning | None | Moving normally |
| Yielding | Slow pulse | None | Has seen you and is giving way |
| Blocked | Fast pulse | Soft tone | Cannot proceed, may need help |
| HelpRequested | Distinct alternating pattern | Soft tone | Remote assistance has been requested |
| Teleoperated | Distinct steady color | None | A remote person is driving |
| Fault | Solid warning color | Alarm | Stopped, do not approach |

### Explanation and Failure Communication

#### Explanation Content

A useful explanation states **what** the robot is doing, **why**, and **what happens next**. A template is:

> "Stopped: person detected in path. Will resume when the path is clear, or request help in 20 s."

A **contrastive explanation** answers why the robot did one thing instead of another ("Why did you not go left?"), which often matches what people actually want to know. Explanations are cheap to generate when planners and behavior trees expose structured reason codes. A behavior tree is a hierarchical structure of conditions and actions commonly used to organize robot decision-making, and the node that failed is a natural source for the reason code.

#### Explanation Message

```plaintext
# BehaviorExplanation.msg
builtin_interfaces/Time stamp
string robot_id
uint8 state                 # enumerated state, e.g. YIELDING
string reason_code          # machine-readable, e.g. PERSON_IN_PATH
string human_text           # short display or speech text
float32 eta_s               # estimated seconds until state may change, -1 if unknown
string[] resume_conditions  # e.g. ["path_clear", "operator_release"]
```

Keep `reason_code` values stable across software versions so that logs, dashboards, and analytics remain comparable, and keep `human_text` short enough to read in a glance.

#### Failure Handling and Trust Repair

- **Fail predictably:** consistent stop-in-place behavior is easier for people to learn than situation-specific improvisation.
- **Acknowledge the failure:** stating that the robot is stuck and what it is doing is generally better than silent hesitation.
- **Offer a path forward:** resume conditions and help requests reduce uncertainty.
- **Repair is context-dependent:** studies of apologies and explanations from robots report mixed findings depending on task, severity, and the type of trust violation [Inference: do not assume any single repair strategy works universally].
- **Log every incident:** logs support root-cause analysis and give the organization an honest account to share with staff.

### Trust Calibration Techniques

#### Overtrust and Undertrust in Practice

| Pattern | Typical observed behavior | Risk |
| --- | --- | --- |
| Overtrust | Walking in blind spots, ignoring warnings, following the robot into restricted areas, standing in its path expecting it to stop | Collisions, injury |
| Undertrust | Blocking or avoiding the robot, tampering with sensors or safety features, refusing to work near it | Lost productivity, unsafe workarounds |

Robinette et al. (2016) reported an evacuation study in which participants followed an emergency-guide robot even after it had performed poorly, an example of overtrust in a high-stakes setting.

#### Calibration Methods

1. **Communicate limitations:** tell staff plainly what the AMR cannot detect or do, such as glass, transparent obstacles, or low objects.
2. **Onboarding and training:** demonstrate normal and failure behavior, including the robot's stop response, so expectations are realistic.
3. **Show confidence:** when perception or localization confidence is low, slow down and signal it.
4. **Give performance feedback:** dashboards showing task success and intervention rates let supervisors calibrate trust in the fleet.
5. **Graduated exposure:** introduce robots gradually and expand scope as confidence and evidence accumulate.
6. **Avoid overpromising:** marketing language and anthropomorphic styling can inflate expectations.

#### Calibrated Robot Self-Confidence

If a robot reports a confidence value, that value needs to be accurate for the report to be useful. Expected calibration error (ECE) measures the gap between reported confidence and observed accuracy, computed over $M$ confidence bins $B_m$ and $n$ total samples:

$$\text{ECE} = \sum_{m=1}^{M}\frac{|B_m|}{n}\,\bigl|\,\text{acc}(B_m) - \text{conf}(B_m)\,\bigr|$$

A robot that says "90% confident" and is right only 60% of the time invites overtrust in its self-reports.

#### A Simple Trust Model for Simulation and Analysis

A Beta-distribution estimate tracks a person's assumed trust from a stream of satisfactory and unsatisfactory interactions. A failure weight $w_f > 1$ encodes the asymmetry described earlier:

$$T = \frac{\alpha}{\alpha + \beta}, \qquad \alpha \leftarrow \alpha + 1 \ \text{(success)}, \qquad \beta \leftarrow \beta + w_f \ \text{(failure)}$$

```python
class BetaTrust:
    """Illustrative trust estimate for simulation and analysis, not a validated model of any person."""

    def __init__(self, fail_weight=3.0):
        self.a = 1.0   # pseudo-count of satisfactory interactions (uniform prior)
        self.b = 1.0   # pseudo-count of unsatisfactory interactions
        self.fail_weight = fail_weight

    def update(self, success):
        if success:
            self.a += 1.0
        else:
            self.b += self.fail_weight

    @property
    def trust(self):
        return self.a / (self.a + self.b)


t = BetaTrust()
for _ in range(8):
    t.update(True)
print(round(t.trust, 3))    # after 8 successes
t.update(False)
print(round(t.trust, 3))    # after one failure
```

**Output**

```plaintext
0.9
0.692
```

Starting from $\alpha=9$ and $\beta=4$ after the failure, recovering to $T=0.9$ requires $\alpha=36$, which is 27 additional successes. This illustrates why avoiding early, visible failures matters. The failure weight and update rule are modeling choices [Inference: the weight is not empirically calibrated here]. More sophisticated dynamic models of human trust, such as Bayesian network approaches fitted to experimental data, exist in the research literature.

### Measuring Trust and Predictability

#### Trust and Attitude Instruments

| Instrument | What it measures |
| --- | --- |
| Muir trust scale | Trust in automated systems, based on Muir's model |
| Jian et al. trust in automated systems scale | Trust and distrust items for automation |
| Schaefer Trust Perception Scale-HRI | Perceived trust in robots |
| Godspeed questionnaire | Anthropomorphism, animacy, likeability, perceived intelligence, perceived safety |
| NASA-TLX | Subjective workload |
| Negative Attitudes toward Robots Scale (NARS) | General attitudes toward robots |

Use the current published version and validation notes for any instrument, and confirm that it suits your population and language.

#### Behavioral and Operational Measures

| Measure | Interpretation |
| --- | --- |
| Distance people keep from the AMR | Comfort and perceived risk (compare with site baseline) |
| Yielding and avoidance behavior of people | Whether people act as if they expect the robot to yield |
| Override or intervention rate | Human corrections of robot behavior |
| Reaction to warnings | Whether signals are noticed and understood |
| Workarounds and tampering incidents | Signs of undertrust or frustration |
| Near-miss reports | Safety-relevant miscalibration |

Physiological measures such as heart rate or electrodermal activity are sometimes used, but their link to trust specifically is indirect [Inference: interpret with caution].

#### Predictability and Legibility Metrics

**Observer prediction error.** Ask people to forecast the robot's position at a horizon $\tau$ and compare with the actual trajectory:

$$E_{pred} = \frac{1}{N}\sum_{i=1}^{N}\left\lVert \hat{x}_i(t_i+\tau) - x_r(t_i+\tau)\right\rVert$$

**Path repeatability.** For repeated runs of the same task, the mean lateral deviation from the mean path:

$$\sigma_{path} = \frac{1}{K}\sum_{k=1}^{K}\left\lVert p_k - \bar{p} \right\rVert$$

**Other measures:**

- Time until observers correctly identify the robot's intended route (legibility).
- Replanning or route-switch events per hour.
- Peak and RMS jerk during operation near people.
- Count of "surprise" events reported by nearby staff.

#### Study Design Notes

- Use **counterbalanced within-subject or between-subject** designs to separate the effect of a behavior from order effects.
- Wizard-of-Oz prototypes (where a hidden human controls parts of the robot) can test signals before full autonomy is ready.
- Measure trust at several points in time, since initial and learned trust differ.
- Obtain ethics approval for studies with human participants, and record informed consent, especially where video or tracking is used.
- Field data from real deployments usually differ from laboratory results, so plan for both.

### Safety, Standards, and Ethics

#### Trust Does Not Replace Safety

- Protective stops, safety-rated sensing, and speed limits must work regardless of what people expect or do.
- Trust engineering makes the robot easier to live with, and it does not reduce the need for hazard analysis.
- Relevant standards depend on machine type and region. Examples include ISO 3691-4 (driverless industrial trucks), ANSI/RIA R15.08 (industrial mobile robots), and ISO 13482 (personal care robots). IEEE 7001 addresses transparency of autonomous systems. Consult the current editions and a qualified safety engineer.

#### Ethical Considerations

- **Deceptive cues:** avoid designs that suggest the robot is more capable, aware, or social than it is, since this encourages overtrust.
- **Privacy:** people trust systems less when they do not know what cameras and sensors record. Communicate what is sensed, retained, and shared.
- **Accountability:** keep event logs and a clear responsible party, so that incidents can be reviewed and explained.
- **Worker context:** in workplaces, robots are also monitoring and management tools, so organizations should be open about how robot data is used.
- **Inclusion:** signals should work for people with different sensory abilities and cultural expectations.

### Design and Deployment Process

1. **Identify stakeholders:** co-workers, bystanders, supervisors, maintainers, and visitors, each with different needs and knowledge.
2. **Define behavior conventions:** passing side, yield rules, speeds near people, and standard failure responses, documented site-wide.
3. **Implement motion policies:** smoothing, hysteresis, proximity speed governance, and social costs.
4. **Design the signal set:** a small, consistent vocabulary across lights, sound, and displays.
5. **Onboard people:** demonstrate normal behavior, limitations, and what to do when the robot is stuck.
6. **Pilot and measure:** collect surveys, behavior data, and near-miss reports from a limited deployment.
7. **Monitor in the field:** track intervention rates, surprises, and workarounds, and review incidents promptly.
8. **Iterate:** change behavior or signals based on evidence, and update training accordingly.

**Fleet consistency:** every robot at a site should follow the same conventions and signals. Mixed behavior across robots or vendors forces people to learn several rulebooks and undermines predictability.

### Worked Example: AMR Meeting a Picker in a Narrow Aisle

**Scenario:** An AMR travelling at nominal speed $v_{nom} = 1.5$ m/s approaches a picker walking toward it in a warehouse aisle.

1. **Detection and tracking:** the AMR tracks the picker's position and heading.
2. **Early legible shift:** the AMR moves toward the site's standard passing side, 0.4 m of lateral offset, before the gap closes. This tells the picker which side to expect.
3. **Graded slowing:** the speed governor from the earlier code reduces allowed speed as distance falls: 1.50 m/s at 4.0 m, 0.90 m/s at 2.0 m, 0.30 m/s at 1.0 m.
4. **Signal:** the AMR shows the "Yielding" light pattern so the picker knows it has been seen.
5. **Pass:** once the picker has passed, the AMR returns to cruising and clears the yielding signal.
6. **If blocked:** if the aisle is obstructed and no safe progress is possible for the wait limit, the AMR moves to the "Blocked" state, signals it, and requests help with an explanation message giving the reason and resume conditions.

**Conclusion**

Trust and predictability are engineered outcomes of consistent motion, readable intent, honest communication of limitations, and safe failure behavior. The target is calibrated trust, where people rely on the AMR as much as its demonstrated capability warrants. Measured behavior in the field is the best evidence that the target has been reached, and designers should treat surveys as supporting data. All of this rests on an independent safety layer that does not depend on human expectations.

**Related Topics**

- Human-aware and social navigation planning
- Proxemics and personal-space models
- Legible and predictable motion planning
- Explainable robotics and behavior-tree introspection
- Trust repair after robot failure
- Shared autonomy and teleoperation handoff design
- External human-machine interfaces (eHMI) for mobile robots
- Trust measurement instruments and study design in HRI
- Functional safety standards for AMRs (ISO 3691-4, ISO 13482, ANSI/RIA R15.08)
- Transparency of autonomous systems (IEEE 7001)
- Robot ethics, privacy, and workplace deployment