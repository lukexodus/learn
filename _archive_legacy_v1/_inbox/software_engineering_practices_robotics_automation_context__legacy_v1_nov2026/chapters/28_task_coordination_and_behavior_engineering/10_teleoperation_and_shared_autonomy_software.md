## Teleoperation and Shared Autonomy Software


### Overview

**Teleoperation** is the control of a robot by a human who is physically separated from it by distance, a barrier, or a difference in scale. **Shared autonomy** is the family of methods in which control of a single robot is distributed between the human and the robot's own autonomy, with the split decided by software instead of fixed in advance. Typical applications are remote inspection, surgical and nuclear handling, bomb disposal, space and undersea work, assistive manipulation for people with motor impairments, and remote assistance for warehouse and delivery robots.

Two supporting concepts are used throughout:

- A **finite state machine (FSM)** is a set of states with event-driven transitions. It is the usual way to model control modes and authority handover.
- A **watchdog** is a monitor that expects periodic heartbeats and triggers a handler when they stop. It guards against silent loss of the operator or the link.

**Key Points**

- The central design question is **who holds control authority, and when does it change?** Software must make that answer explicit, observable to the operator, and safe under failure.
- Control strategies form a spectrum: direct manual control, assisted (shared) control, traded control, supervisory control, and full autonomy. Real systems move along this spectrum at runtime.
- Latency, jitter, and packet loss are first-class design inputs. They determine safe speed, which control strategy is usable, and what the operator display must compensate for.
- Operator commands should never reach the actuators unconditioned. A robot-side gate applies timeouts, limits, and filters, and it must keep working when the link or the operator disappears.
- Shared autonomy needs an estimate of **operator intent** (a belief over goals) and an **arbitration** rule that converts that belief into a blend of human and robot commands.
- Safety filters (barrier-function-based or rule-based) sit after arbitration and enforce constraints regardless of who is steering.
- Mode awareness is a human-factors requirement as much as a software one. Operators must always know what the robot is doing and who is in charge.
- Teleoperation software is a remote-access system and needs authentication, authorization, encryption, and audit logging.
- Software safeguards complement safety-rated hardware (emergency stop, safe torque off) and never replace it.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| **Operator (human-in-the-loop)** | The person issuing commands and interpreting feedback. |
| **Local / master side** | The operator's station: input devices, displays, haptic hardware. |
| **Remote / follower side** | The robot, its sensors, and its onboard controllers. |
| **Control authority** | Which agent's commands currently drive the actuators. |
| **Level of autonomy (LOA)** | How much of the sense-decide-act cycle the robot performs without human input. |
| **Direct control** | Operator commands map directly (after conditioning) to actuator setpoints. |
| **Supervisory control** | The operator issues goals or tasks, and the robot executes them autonomously while the operator monitors. |
| **Shared control** | Human and robot commands are combined continuously into one command. |
| **Traded control** | Authority alternates between human and robot in discrete phases. |
| **Transparency** | How faithfully the operator perceives the remote environment, ideally as if interacting directly with it. |
| **Round-trip time (RTT)** | Delay from operator action to the operator seeing its effect, which includes the uplink, onboard processing, sensing, encoding, and the downlink. |
| **Jitter** | Variation in delay between successive packets. |
| **Intent (goal) inference** | Estimating what the operator is trying to achieve from their inputs. |
| **Arbitration** | The rule that combines human and robot commands into a single output. |
| **Virtual fixture** | A software-generated guide or constraint that biases or restricts operator motion, such as a line to follow or a region to avoid. |
| **Passivity** | A property of a system that does not generate net energy. Passivity-based design preserves stability under delay and contact. |
| **Neglect time / interaction time** | How long a robot can run without attention, and how long each operator intervention takes. |

### Spectrum of Control

| Mode | Operator Input | Robot Contribution | Typical Use | Main Risk |
| --- | --- | --- | --- | --- |
| **Direct (manual)** | Continuous low-level commands (velocity, joint, pose) | Command conditioning and safety limits only | Short-delay, high-dexterity work | Operator fatigue, delay sensitivity |
| **Assisted** | Continuous commands | Corrections such as obstacle avoidance, stabilization, alignment | Driving, manipulation near obstacles | Operator fights the assistance when it disagrees |
| **Shared (blended)** | Continuous commands | Policy toward an inferred goal, blended with the operator | Assistive manipulation, grasping | Wrong goal inference, loss of operator agency |
| **Traded** | Takes over for selected phases | Executes other phases autonomously | Approach autonomously, operator performs the fine task | Handover transients, mode confusion |
| **Supervisory** | Goals, waypoints, task selection | Plans and executes autonomously | High-delay links, multi-robot supervision | Operator out of the loop, slow reaction to surprises |
| **Autonomous with remote assistance** | Responds to robot help requests | Runs independently and asks for help when stuck | Fleets of delivery or warehouse robots | Queueing of requests, context loss at handoff |

Sheridan's classic ten-level scale of automation runs from "the human does everything" to "the computer does everything and ignores the human." Systems rarely sit at one level. A good teleoperation stack lets the level change safely during a mission.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 410" width="800" height="410" font-family="sans-serif">
<title>Shared Autonomy Control Pipeline (svg_diagram)</title>
<rect width="800" height="410" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold">Shared Autonomy Control Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="110" height="60" rx="8" fill="#e8eef9" stroke="#444444" />
<text x="75" y="105" text-anchor="middle" font-size="13">Operator</text>
<rect x="160" y="70" width="120" height="60" rx="8" fill="#e8eef9" stroke="#444444" />
<text x="220" y="94" text-anchor="middle" font-size="13">Input Mapping</text>
<text x="220" y="112" text-anchor="middle" font-size="11">deadzone, scaling</text>
<rect x="320" y="70" width="130" height="60" rx="8" fill="#e6f4e6" stroke="#444444" />
<text x="385" y="94" text-anchor="middle" font-size="13">Arbitration</text>
<text x="385" y="112" text-anchor="middle" font-size="11">blend human + robot</text>
<rect x="490" y="70" width="120" height="60" rx="8" fill="#f8c9c0" stroke="#444444" />
<text x="550" y="94" text-anchor="middle" font-size="13">Safety Filter</text>
<text x="550" y="112" text-anchor="middle" font-size="11">limits, barriers</text>
<rect x="650" y="70" width="130" height="60" rx="8" fill="#fdf3dc" stroke="#444444" />
<text x="715" y="94" text-anchor="middle" font-size="13">Robot Controller</text>
<text x="715" y="112" text-anchor="middle" font-size="11">and actuators</text>
<line x1="130" y1="100" x2="158" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="280" y1="100" x2="318" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="450" y1="100" x2="488" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="610" y1="100" x2="648" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<text x="299" y="92" text-anchor="middle" font-size="11">u_h</text>
<rect x="160" y="200" width="130" height="60" rx="8" fill="#f1e6f5" stroke="#444444" />
<text x="225" y="224" text-anchor="middle" font-size="13">Intent Inference</text>
<text x="225" y="242" text-anchor="middle" font-size="11">belief over goals</text>
<rect x="330" y="200" width="130" height="60" rx="8" fill="#f1e6f5" stroke="#444444" />
<text x="395" y="224" text-anchor="middle" font-size="13">Autonomy Policy</text>
<text x="395" y="242" text-anchor="middle" font-size="11">robot command u_r</text>
<rect x="520" y="200" width="260" height="60" rx="8" fill="#e6f4e6" stroke="#444444" />
<text x="650" y="224" text-anchor="middle" font-size="13">State and Scene Model</text>
<text x="650" y="242" text-anchor="middle" font-size="11">pose, obstacles, goals, health</text>
<line x1="220" y1="130" x2="220" y2="198" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="290" y1="230" x2="328" y2="230" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="395" y1="198" x2="395" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<text x="403" y="170" font-size="11">u_r</text>
<line x1="270" y1="198" x2="345" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<text x="296" y="160" font-size="11">belief</text>
<line x1="520" y1="230" x2="462" y2="230" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="550" y1="198" x2="550" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<line x1="715" y1="130" x2="715" y2="198" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<text x="723" y="168" font-size="11">sensing</text>
<rect x="160" y="330" width="500" height="50" rx="8" fill="#e8eef9" stroke="#444444" />
<text x="410" y="352" text-anchor="middle" font-size="13">Operator Display and Haptics</text>
<text x="410" y="370" text-anchor="middle" font-size="11">video, map, mode indicator, intent overlay, force feedback</text>
<line x1="600" y1="260" x2="600" y2="328" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
<polyline points="160,355 75,355 75,132" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#sa_arrow)" />
</svg>

Component responsibilities:

- **Input mapping** converts raw device signals into normalized commands (deadzones, response curves, scaling, clutching).
- **Intent inference** maintains a belief over the operator's possible goals using the history of their inputs and the scene.
- **Autonomy policy** produces the command the robot would issue to reach a goal, usually the most likely one.
- **Arbitration** blends the human command $u_h$ and robot command $u_r$ using the belief and a policy for how much assistance is appropriate.
- **Safety filter** modifies the blended command only as much as needed to satisfy constraints (speed, workspace, obstacle clearance).
- **State and scene model** supplies pose, obstacles, candidate goals, and health data to every other block.
- **Operator display** closes the loop. It must show the robot's mode, its intent estimate, and any limits that are currently modifying the operator's commands.

### Communication, Latency, and Telemetry

#### Latency Budget

RTT is the sum of many stages, and each one should be measured separately.

| Stage | Examples |
| --- | --- |
| Input and mapping | Device polling, filtering, serialization |
| Uplink | Network propagation, queueing, retransmission |
| Robot-side processing | Command gate, controller update period |
| Actuation and sensing | Actuator response, camera exposure and readout |
| Encoding | Video compression, point-cloud packing |
| Downlink | Network, jitter buffer |
| Decoding and display | Decoder, render, monitor refresh |

For video, **glass-to-glass latency** (camera exposure to pixel change on the operator's screen) is the figure that matters for driving and manipulation.

#### Effects of Delay

- Operators facing noticeable delay tend to switch to a **move-and-wait** strategy: command a small motion, stop, and wait for confirmation. This lowers speed and raises task time.
- Under continuous control, delay inside a closed human-robot loop reduces stability margins and can induce oscillation.
- In bilateral (force-reflecting) teleoperation, delay can destabilize contact interactions, because the communication channel can inject energy.
- Variable delay (jitter) is often harder to manage than constant delay, because the operator cannot learn to compensate for it.
- Thresholds at which performance degrades depend on the task and the operator. Figures often quoted for driving (acceptable below roughly a few hundred milliseconds) and for haptic transparency (tens of milliseconds) are guidelines [Inference], so measure with real operators on your own task.

#### Delay-Aware Speed Limiting

The robot must be able to stop within the distance it can see to be clear, even while the operator is effectively blind during the round trip. Let $v$ be speed, $T=T_{rtt}+T_{react}$ the effective blind interval (RTT plus operator or system reaction), $a$ the guaranteed deceleration, and $d$ the distance known to be clear. The required stopping distance is:

$$d \ge vT + \frac{v^2}{2a}$$

Solving the quadratic for the maximum safe speed gives:

$$v_{max} = a\left(-T + \sqrt{T^2 + \frac{2d}{a}}\right)$$

**Example**

With $a = 2\ \text{m/s}^2$, $T = 0.5\ \text{s}$, and $d = 3\ \text{m}$:

$$v_{max} = 2\left(-0.5 + \sqrt{0.25 + 3}\right) \approx 2.61\ \text{m/s}$$

As measured RTT grows, $v_{max}$ falls. A robust system measures RTT continuously and lowers its speed limit automatically, instead of using a constant tuned for good network conditions. The deceleration $a$ must be a value the robot can guarantee on the worst surface and payload, and $d$ must come from onboard sensing, not from the delayed operator video.

#### Latency Mitigation Techniques

| Technique | Idea | Caveat |
| --- | --- | --- |
| **Predictive display** | Render a model-based "ghost" of where the robot will be after the delay, overlaid on the delayed video | Accuracy depends on the dynamics model |
| **Smith predictor** | Use a model of the remote plant to predict the response and remove the delay from the feedback loop | Sensitive to model error |
| **Supervisory / goal-based commands** | Operator sends goals, and the robot closes the fast loop onboard | Less direct control |
| **Local autonomy for fast loops** | Obstacle avoidance and stabilization run onboard, independent of the link | Needs trustworthy onboard sensing |
| **Wave variables (passivity)** | Encode velocity and force into wave signals so the delayed channel stays passive | Reduces transparency |
| **Time-stamped commands** | Reject or interpolate commands by age, never apply stale ones blindly | Requires clock sync or relative aging |
| **Adaptive video encoding** | Trade resolution and frame rate for latency under bandwidth limits | Quality drops under load |
| **Edge compute / local relay** | Reduce network path length | Deployment complexity |

#### Telemetry and Transport Design

- **Separate channels by need**: low-rate, high-priority control and status traffic must not queue behind bulk video or map data.
- **Control channel**: small messages, bounded age, no unbounded retransmission. A late command is worse than a lost command, so prefer an unreliable or best-effort transport with sequence numbers and age limits over ordered reliable delivery that stalls the stream.
- **Video channel**: real-time protocols such as WebRTC provide congestion control and low-latency encoding. Exact behavior depends on the implementation.
- **Heartbeats** in both directions let each side detect link loss quickly.
- **Time synchronization**: use a monotonic clock for local timeouts and a synchronized reference (such as network time protocols) only where cross-machine timestamps are needed.
- **Bandwidth adaptation**: degrade gracefully (lower frame rate, resolution, or point-cloud density) and tell the operator when quality has dropped.

A ROS 2 example of a command topic with bounded age (QoS support for these policies varies across middleware implementations [Unverified for any specific vendor]):

```python
from rclpy.duration import Duration
from rclpy.qos import QoSProfile, HistoryPolicy, ReliabilityPolicy

cmd_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,                                   # only the newest command matters
    reliability=ReliabilityPolicy.BEST_EFFORT, # never stall waiting for a retransmit
    deadline=Duration(seconds=0.1),            # event if commands stop arriving
    lifespan=Duration(seconds=0.2),            # drop commands older than 200 ms
)
```

### Input Devices and Command Mapping

| Device | Typical Mapping | Notes |
| --- | --- | --- |
| Gamepad / joystick | Rate (velocity) control | Cheap, familiar, needs deadzone and response curves |
| 6-DoF space mouse | Cartesian twist | Good for end-effector motion, easy to over-command |
| Leader-follower arm | Position control | High transparency, workspace matching needed |
| Haptic master (e.g., stylus-type devices) | Position control with force reflection | Needs a high-rate local haptic loop |
| VR controllers / headset | Pose tracking plus gaze or head-driven camera | Latency and motion-sickness constraints |
| Keyboard / touchscreen | Goal selection, waypoints | Common in supervisory control |
| Voice / gesture / EMG / brain-computer interface | Low-bandwidth discrete or continuous signals | Usually combined with shared autonomy to compensate for the limited signal |

#### Rate Control and Position Control

- **Rate control**: device deflection maps to velocity. Suitable when the robot's workspace is much larger than the device's.
- **Position control**: device pose maps to robot pose. Gives intuitive precision but requires workspace matching, scaling, and clutching.
- **Indexing (clutching)**: while a clutch is released, the device can be repositioned without moving the robot. When it is engaged again, the robot follows device *deltas* from that moment, which allows an unlimited robot workspace from a small device.
- **Motion scaling**: a factor $k_s$ between device and robot motion, $\Delta x_{robot} = k_s \Delta x_{device}$. Scaling below 1 gives precision (surgical work), and above 1 gives reach.

#### Deadzone and Response Curve

A normalized input $x\in[-1,1]$ is rescaled past a deadzone $d$, then shaped by an exponential-style curve with blend factor $k$:

$$x' = \operatorname{sgn}(x)\,\frac{\max(0,\,|x|-d)}{1-d} \qquad u = u_{max}\left(k\,x'^3 + (1-k)\,x'\right)$$

```python
import math

def map_stick(x, deadzone=0.1, k=0.5, u_max=1.0):
    """Deadzone-rescaled cubic response curve for one joystick axis."""
    s = (abs(x) - deadzone) / (1.0 - deadzone)
    if s <= 0.0:
        return 0.0
    s = min(s, 1.0)
    return math.copysign(u_max * (k * s**3 + (1.0 - k) * s), x)

for x in (0.05, 0.55, 1.0, -0.55):
    print(f"{x:+.2f} -> {map_stick(x):+.4f}")
```

**Output**

```text
+0.05 -> +0.0000
+0.55 -> +0.3125
+1.00 -> +1.0000
-0.55 -> -0.3125
```

The deadzone removes stick noise at rest. The cubic term gives fine control near the center while still allowing full speed at full deflection.

### Bilateral Teleoperation and Haptics

In **bilateral** teleoperation, the operator both commands the robot and feels the interaction forces it experiences.

| Architecture | Operator → Robot | Robot → Operator | Notes |
| --- | --- | --- | --- |
| Position-position | Master position | Slave position error becomes force on the master | Simple, with limited transparency |
| Position-force | Master position | Measured contact force | Needs a force sensor |
| Four-channel | Position and force both ways | Position and force both ways | Highest potential transparency, hardest to stabilize under delay |

- **Transparency** means the operator feels the environment's impedance as if touching it directly. Ideal transparency and robust stability under delay conflict, and the design chooses a point between them.
- **Haptic rate**: the local haptic rendering loop commonly runs near 1 kHz, much faster than the network and video rates. Keep it local and decouple it from the network, so network jitter does not enter the rendering loop.
- **Passivity-based control**: the energy a channel delivers must not exceed the energy put into it. **Wave variables** transform the power variables (velocity $\dot{x}$ and force $F$) into wave signals using a characteristic impedance $b$:

$$u = \frac{b\,\dot{x} + F}{\sqrt{2b}} \qquad v = \frac{b\,\dot{x} - F}{\sqrt{2b}}$$

The power flow becomes $P = \dot{x}F = \tfrac{1}{2}u^2 - \tfrac{1}{2}v^2$. A pure delay on $u$ and $v$ stores energy but cannot create it, which keeps the channel passive for any constant delay. The cost is a "softened" feel of the environment.

- **Force clipping and virtual damping**: limit the force sent to the operator and add damping near the limits to avoid injury or instability.
- **Haptic cues in shared autonomy** can communicate intent. For example, a gentle force toward the likely goal is easier to override than an abrupt change in robot motion.

### Robot-Side Command Conditioning and Protection

Everything coming from the operator is untrusted input. The robot-side gate is the last software stage before the controller, and it must work even if the operator, network, or UI misbehaves.

Functions of a command gate:

- **Command timeout**: if no fresh command arrives within the timeout, command zero (or a defined safe behavior).
- **Deadman (enable) input**: motion is allowed only while an enabling input is held. Releasing it stops motion.
- **Clamping**: enforce velocity, acceleration, jerk, and workspace limits.
- **Asymmetric rate limiting**: allow deceleration to be faster than acceleration so that stopping is quick and starting is smooth.
- **Sequence and age checks**: ignore duplicated, reordered, or stale packets.
- **Source arbitration**: when several command sources exist (operator, autonomy, safety), a priority multiplexer selects exactly one and falls through to lower priorities on timeout. In ROS-based systems, a velocity multiplexer node with per-source priorities and timeouts is a common implementation [Unverified for any specific release].

```python
class CommandGate:
    """Clamp, rate-limit, and time out a 1-D velocity command (illustrative).

    Times are integer milliseconds so timeout comparisons are exact.
    """

    def __init__(self, v_max, accel, decel, timeout_ms):
        self.v_max, self.accel, self.decel = v_max, accel, decel
        self.timeout_ms = timeout_ms
        self.v = 0.0
        self.target = 0.0
        self.last_cmd_ms = None

    def on_command(self, t_ms, v_cmd, deadman):
        self.last_cmd_ms = t_ms
        self.target = v_cmd if deadman else 0.0

    def step(self, t_ms, dt_s):
        target = self.target
        if self.last_cmd_ms is None or t_ms - self.last_cmd_ms > self.timeout_ms:
            target = 0.0                                   # stale or no command
        target = max(-self.v_max, min(self.v_max, target))
        limit = (self.decel if abs(target) < abs(self.v) else self.accel) * dt_s
        diff = target - self.v
        self.v += max(-limit, min(limit, diff))
        return self.v


gate = CommandGate(v_max=1.0, accel=2.0, decel=4.0, timeout_ms=300)
for t in range(0, 1100, 100):
    if t <= 400:                                           # link drops after t = 400 ms
        gate.on_command(t, v_cmd=1.5, deadman=True)        # operator asks for 1.5 (over limit)
    v = gate.step(t, dt_s=0.1)
    print(f"t={t:4d} ms  v={v:.1f}")
```

**Output**

```text
t=   0 ms  v=0.2
t= 100 ms  v=0.4
t= 200 ms  v=0.6
t= 300 ms  v=0.8
t= 400 ms  v=1.0
t= 500 ms  v=1.0
t= 600 ms  v=1.0
t= 700 ms  v=1.0
t= 800 ms  v=0.6
t= 900 ms  v=0.2
t=1000 ms  v=0.0
```

The commanded 1.5 is clamped to 1.0, acceleration is limited to $0.2$ per step, and the robot holds speed until the 300 ms timeout expires (at the 800 ms step, since 400 ms have elapsed), then decelerates faster than it accelerated. Note the cost of a timeout: the robot keeps moving for up to the timeout duration after link loss, so the timeout and the stopping distance must be included in the safety analysis. Hardware safety functions remain responsible for emergency stopping.

### Shared Autonomy

#### Formulation

At each control step, the final command is a function of the human command $u_h$, the robot's proposed command $u_r$, and a belief $b$ about the operator's goal:

$$u = \mathcal{A}(u_h,\, u_r,\, b)$$

where $\mathcal{A}$ is the arbitration function. The simplest and most common form is a linear blend:

$$u = (1-\alpha)\,u_h + \alpha\,u_r, \qquad \alpha\in[0,\alpha_{max}]$$

and the design problem is choosing $\alpha$, which can depend on belief confidence, distance to the goal, proximity to hazards, operator performance, or an explicit operator setting. Capping $\alpha_{max}<1$ ensures the operator can always influence the motion.

#### Arbitration Methods

| Method | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Fixed blending** | Constant $\alpha$ | Predictable | Ignores context |
| **Confidence-based blending** | $\alpha$ grows with belief confidence | Assists only when intent is clear | Wrong confident beliefs mislead |
| **Policy blending** (Dragan and Srinivasa) | Blend operator and robot *policies* weighted by confidence | Smooth and legible | Needs goal models and a cost function |
| **Hindsight optimization** (Javdani et al.) | Act to minimize expected cost over goals, given the belief | Helps under goal uncertainty | Computationally heavier |
| **Virtual fixtures** | Project or constrain operator motion to guide it | Intuitive for precision tasks | Fixture geometry must be defined |
| **Override / veto** | Autonomy acts only when a rule fires (collision imminent) | Operator keeps full control otherwise | Little proactive help |
| **Traded control** | Discrete handoffs by phase | Clear authority | Handover transients |
| **Learned assistive policies** | A trained model produces corrective or complementary actions | Can handle complex tasks | Behavior outside the training distribution can be unpredictable [Unverified for any specific system] |

#### Intent Inference

Maintain a belief $b(g)$ over a set of candidate goals $g\in\mathcal{G}$ and update it with Bayes' rule after each operator input:

$$b_{t+1}(g) = \frac{P(u_{h}\mid g, x_t)\;b_t(g)}{\sum_{g'} P(u_{h}\mid g', x_t)\;b_t(g')}$$

A common likelihood model assumes operators move roughly toward their goal. With $\theta_g$ the angle between the operator's command and the direction to goal $g$, and $\beta$ a rationality (noise) parameter:

$$P(u_h\mid g, x)\;\propto\;\exp\!\big(\beta\cos\theta_g\big)$$

This is a von Mises form over direction. Its normalizing constant does not depend on the goal, so it cancels in the update above.

Considerations:

- Candidate goals come from the scene model (detected objects, waypoints, docking points) and may change, so the belief must be re-initialized when they do.
- Add a **forgetting** factor or minimum probability so the belief can recover when the operator changes their mind.
- The likelihood model is an assumption. Operators who take indirect paths around obstacles violate it, so use a cost-based likelihood where paths are not straight.
- Expose the belief to the operator (for example, highlight the likely target) so wrong inferences can be noticed and corrected.

#### Example: Goal Inference with Confidence-Based Blending

```python
import math


def unit(v):
    n = math.hypot(v[0], v[1])
    return (v[0] / n, v[1] / n)


def goal_posterior(prior, pose, goals, u_h, beta=5.0):
    """Bayesian update with a von Mises-style directional likelihood."""
    uh = unit(u_h)
    weights = {}
    for name, pos in goals.items():
        d = unit((pos[0] - pose[0], pos[1] - pose[1]))
        cos_theta = uh[0] * d[0] + uh[1] * d[1]
        weights[name] = prior[name] * math.exp(beta * cos_theta)
    z = sum(weights.values())
    return {name: w / z for name, w in weights.items()}


def blend(u_h, u_r, posterior, alpha_max=0.8, c0=0.5):
    """Assist only when the best goal's probability exceeds c0."""
    confidence = max(posterior.values())
    alpha = alpha_max * max(0.0, (confidence - c0) / (1.0 - c0))
    u = ((1 - alpha) * u_h[0] + alpha * u_r[0],
         (1 - alpha) * u_h[1] + alpha * u_r[1])
    return u, alpha


pose = (0.0, 0.0)
goals = {"A": (5.0, 0.0), "B": (0.0, 5.0), "C": (-5.0, 0.0)}
prior = {g: 1.0 / 3.0 for g in goals}
u_h = (0.6, 0.8)                                   # operator pushes mostly toward B

post = goal_posterior(prior, pose, goals, u_h)
best = max(post, key=post.get)
speed = math.hypot(*u_h)
d = unit((goals[best][0] - pose[0], goals[best][1] - pose[1]))
u_r = (speed * d[0], speed * d[1])                 # robot heads straight to the best goal
u, alpha = blend(u_h, u_r, post)

print("posterior:", " ".join(f"P({g})={p:.3f}" for g, p in post.items()))
print(f"assist weight alpha={alpha:.3f}")
print(f"blended command=({u[0]:.3f}, {u[1]:.3f})")
```

**Output**

```text
posterior: P(A)=0.269 P(B)=0.731 P(C)=0.001
assist weight alpha=0.369
blended command=(0.379, 0.874)
```

The operator's command points between goals A and B but leans toward B. The posterior favors B at 73%, which yields a moderate assist weight, and the blended command bends the motion toward B without taking over. As more consistent inputs arrive the belief sharpens and $\alpha$ rises toward $\alpha_{max}$. If the operator turns toward A, the belief shifts and the assistance follows.

#### Virtual Fixtures

A **guidance fixture** attracts operator motion toward a preferred direction subspace. Let the columns of $D$ span the preferred directions (for example, along a tube or a cutting line), $D^{+}$ be its pseudoinverse, and $\lambda\in[0,1]$ a stiffness:

$$u = D D^{+} u_h + (1-\lambda)\,\big(I - D D^{+}\big)\,u_h$$

The first term keeps motion along the preferred directions. The second attenuates motion off the path. At $\lambda=0$ the operator has full control, and at $\lambda=1$ motion is confined to the subspace. **Forbidden-region fixtures** instead limit motion into protected volumes. Fixtures are widely used in surgical and precision tasks, and they can be rendered through haptics, through command projection, or both.

#### Safety Filtering

A **safety filter** takes the nominal (blended) command and minimally modifies it so that a safety constraint holds. A common formulation uses a **control barrier function (CBF)** $h(x)$ that is nonnegative in the safe set, and solves:

$$u^{*} = \arg\min_u \;\|u - u_{nom}\|^2 \quad \text{s.t.}\quad \dot{h}(x,u)\ge -\gamma\,h(x)$$

For a single-integrator robot at position $p$ and a circular obstacle at $p_o$ with radius $r$, use $h = \|p-p_o\|^2 - r^2$. Then $\dot h = a^\top u$ with $a = 2(p-p_o)$, the constraint is a half-space in $u$, and the solution is a closed-form projection:

$$u^{*} = u_{nom} + \max\!\Big(0,\; \frac{-\gamma h - a^\top u_{nom}}{\|a\|^2}\Big)\,a$$

```python
def cbf_filter(p, obstacle, radius, u_nom, gamma=1.0):
    """Minimal-deviation velocity satisfying a single-obstacle barrier constraint."""
    ax, ay = 2.0 * (p[0] - obstacle[0]), 2.0 * (p[1] - obstacle[1])
    h = (p[0] - obstacle[0]) ** 2 + (p[1] - obstacle[1]) ** 2 - radius ** 2
    slack = ax * u_nom[0] + ay * u_nom[1] + gamma * h        # must be >= 0
    if slack >= 0.0:
        return u_nom                                         # already safe
    lam = -slack / (ax * ax + ay * ay)
    return (u_nom[0] + lam * ax, u_nom[1] + lam * ay)


u_nom = (1.0, 0.5)
for label, obs in (("obstacle 2.0 m ahead", (2.0, 0.0)),
                   ("obstacle 1.0 m ahead", (1.0, 0.0)),
                   ("obstacle behind", (-2.0, 0.0))):
    u = cbf_filter((0.0, 0.0), obs, 0.5, u_nom)
    print(f"{label}: u=({u[0]:.4f}, {u[1]:.4f})")
```

**Output**

```text
obstacle 2.0 m ahead: u=(0.9375, 0.5000)
obstacle 1.0 m ahead: u=(0.3750, 0.5000)
obstacle behind: u=(1.0000, 0.5000)
```

The filter leaves the command untouched when it is safe, trims the forward component slightly at 2 m, and cuts it sharply at 1 m, while the lateral component the operator wants is preserved. This is the "minimally invasive" behavior that keeps the operator feeling in control. Real systems extend this to multiple constraints (a quadratic program), higher-order dynamics, and uncertainty margins. Its guarantees hold only as far as the model and the obstacle estimates are accurate.

#### Failure Modes of Shared Autonomy

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Wrong-goal assistance | Belief collapses onto the wrong target | Cap $\alpha$, use forgetting, show the belief, make override easy |
| Operator–autonomy conflict ("fighting the robot") | Both push in different directions | Reduce assistance when disagreement persists, signal the conflict |
| Loss of agency | Autonomy takes over too much | Keep $\alpha_{max}<1$, support explicit opt-out |
| Over-trust or complacency | Operator relies on assistance beyond its competence | Display confidence and limits, train operators on failure cases |
| Oscillation between goals | Belief flips under noise | Hysteresis on the selected goal, smoothing |
| Stale scene model | Goals or obstacles outdated | Timestamps, staleness limits, degrade assistance |

### Mode Management and Authority Handover

Control modes are best modeled as an FSM with explicit authority. The mode state is also the source of truth for the operator display.

```mermaid
stateDiagram-v2
    [*] --> Standby
    Standby --> Manual : operator engages with deadman held
    Manual --> Assisted : enable assistance
    Assisted --> Manual : disable assistance
    Manual --> Supervised : issue task goal
    Assisted --> Supervised : issue task goal
    Supervised --> Assisted : operator takes over
    Supervised --> HelpRequested : robot cannot proceed
    HelpRequested --> Assisted : operator accepts request
    Assisted --> Standby : operator disengages
    Manual --> SafeHold : link loss or deadman released
    Assisted --> SafeHold : link loss or fault
    Supervised --> SafeHold : fault
    SafeHold --> Standby : fault cleared and acknowledged
```

Design rules:

- **One authority at a time per degree of freedom.** Define precisely who owns each axis or subsystem (for example, the operator drives while autonomy owns the camera gimbal).
- **Explicit transitions.** Handover happens through a request and acknowledgment, not an implicit change. The robot or operator must not silently take over.
- **Bumpless transfer.** Initialize the incoming controller from the current state and ramp authority over a short interval so the robot does not jerk. A smoothstep weight with transfer duration $\tau$ and $s = t/\tau$ is:

$$\alpha(t) = 3s^2 - 2s^3, \qquad s=\min\!\left(\max\!\left(\frac{t}{\tau},0\right),1\right)$$

```python
def handover_weight(t, tau):
    s = min(max(t / tau, 0.0), 1.0)
    return 3 * s**2 - 2 * s**3

for t in (0.0, 0.25, 0.5, 0.75, 1.0):
    print(f"t={t:.2f}s alpha={handover_weight(t, 1.0):.2f}")
```

**Output**

```text
t=0.00s alpha=0.00
t=0.25s alpha=0.16
t=0.50s alpha=0.50
t=0.75s alpha=0.84
t=1.00s alpha=1.00
```

The weight has zero slope at both ends, so there is no step in commanded acceleration when the handover begins or ends.

- **Latched safe hold.** After link loss or a fault, the system enters a state that requires an explicit operator acknowledgment (and a check that the hazard is cleared) before motion resumes. This prevents a flickering link from repeatedly re-enabling motion.
- **Mode awareness.** Show the current mode, who has authority, active limits, and pending transitions prominently. Mode confusion ("automation surprise") is a leading human-factors cause of teleoperation incidents.
- **Defined link-loss behavior per mode.** A manually driven robot should stop. A supervised robot with a safe, bounded task may complete or abandon it safely, and the policy must be decided by hazard analysis.

### Supervisory Control and Remote Assistance

In supervisory control the operator commands at the level of goals and tasks, and the robot's executive (for example a behavior tree or a task state machine) carries out the work.

- **Task-level commands**: select a target on a map or image, approve a plan, or trigger a named skill, such as "pick this object" or "dock at station 3."
- **Plan preview and approval**: show the intended path or motion on the operator display before execution, and let the operator approve, edit, or reject it.
- **Waypoint editing**: allow the operator to adjust intermediate goals without taking direct control.
- **Remote assistance (help requests)**: when onboard recovery is exhausted, the robot pauses safely and requests help with a *context packet*: the error code, a snapshot of sensor data, the task state, what was attempted, and suggested options. The operator resolves the situation by selecting an option, drawing a path, or taking temporary control, then hands authority back.
- **Request queueing and triage** matter when many robots share few operators. Priority should consider safety risk, blocked throughput, and waiting time, with aging so no request starves.

**Fan-out** estimates how many robots one operator can supervise. With neglect time $NT$ (how long a robot runs acceptably without attention) and interaction time $IT$ (how long each intervention takes):

$$FO \approx \frac{NT + IT}{IT}$$

**Example**

With $NT = 60\ \text{s}$ and $IT = 15\ \text{s}$, $FO \approx (60+15)/15 = 5$ robots per operator. Improving autonomy (raising $NT$) or the interface (lowering $IT$) increases the supportable fleet size. This is a first-order estimate that ignores correlated failures and queueing variability.

### Operator Interface and Human Factors

- **Situational awareness**: provide enough views (forward camera, wide-angle or surround view, map, robot state) for the operator to understand surroundings, robot configuration, and mode. Camera placement and field of view strongly affect driving and manipulation performance.
- **Delay-aware display**: show the measured latency and age of the video, and overlay predictive graphics where possible.
- **Overlays**: planned path, intent belief, safety limits in effect, and obstacle clearance reduce the need to infer the robot's reasoning.
- **Workload**: balance information against clutter. Measure workload with instruments such as NASA-TLX and with task-level performance.
- **Attention and vigilance**: monitoring tasks lower alertness over time, so use shift limits, engagement checks, and alarms that are meaningful rather than frequent.
- **Training and certification**: operators need practice with failure modes, latency degradation, and mode handovers, not just nominal operation.
- **Accessibility**: assistive teleoperation requires input mapping tuned to the user's abilities, and shared autonomy often exists mainly to bridge a narrow input channel.
- **Alarm design**: prioritize, de-duplicate, and make actionable. Too many alarms train operators to ignore them.

### Security

Teleoperation is remote control of a physical machine, so a compromised session can cause physical harm.

- **Authentication and authorization**: strong identity for operators, role-based permissions (observer, operator, supervisor), and per-robot access scopes.
- **Encryption**: protect control, video, and telemetry in transit. Use mutual authentication between operator station and robot.
- **Replay and injection protection**: sequence numbers and authenticated, time-bounded messages so old commands cannot be replayed.
- **Session control**: one active controller per robot (or per axis), explicit takeover rules, and automatic expiry on inactivity.
- **Audit logging**: record who issued which command, in which mode, with timestamps, to support investigation and compliance.
- **Network segmentation and least privilege**: separate control networks from general traffic, and expose only necessary ports.
- **Fail-safe on security events**: an authentication failure or integrity error during a session should drop the robot to a safe hold.

### Frameworks and Technologies

| Technology | Role | Notes |
| --- | --- | --- |
| **ROS 2 and DDS middleware** | Messaging, QoS policies, node lifecycles | QoS behavior varies by implementation |
| **Velocity multiplexers (e.g., `twist_mux`)** | Priority arbitration among command sources, with timeouts | Common in mobile-robot stacks |
| **`teleop_twist_joy`, `teleop_twist_keyboard`** | Joystick and keyboard to velocity commands | Joystick node supports an enable button for deadman behavior |
| **MoveIt Servo** | Real-time Cartesian or joint servoing from operator twists, with singularity and collision slowdown | Details vary by release |
| **`ros2_control`** | Hardware abstraction and controllers beneath the teleop layer | Provides a standard command and state interface |
| **Behavior trees (BehaviorTree.CPP, py_trees)** | Supervisory task execution and help-request logic | Suited to goal-level commands |
| **WebRTC** | Low-latency browser-compatible video and data channels | Congestion control built in |
| **rosbridge, Foxglove** | Web-based visualization and control of ROS systems | Useful for remote operator UIs |
| **MAVLink and ground-control software** | Command, telemetry, and mission handling for UAVs and ground vehicles | Includes manual-control and mission modes |
| **Haptic SDKs and device drivers** | Rendering and device I/O for haptic masters | Needs a real-time-capable loop |
| **OR-Tools / optimization libraries** | Optimization for arbitration and safety filters | Quadratic programs for CBF filters |

Versions, message types, and defaults change over time, so verify against the documentation for the release in use [Unverified for any specific version].

### Evaluation and Testing

**Metrics**

| Metric | Meaning |
| --- | --- |
| Task completion time and success rate | Overall effectiveness |
| Error and collision count | Safety and precision |
| Intervention rate and autonomy ratio | Fraction of time autonomy versus human drives |
| Operator workload (NASA-TLX, secondary-task load) | Cognitive demand |
| Agreement between operator intent and assistance | Quality of intent inference |
| Override frequency | A proxy for assistance that does not match the operator |
| RTT, jitter, packet loss, glass-to-glass latency | Link quality |
| Time to recover from link loss | Resilience |
| Handover duration and transient size | Smoothness of authority transfer |

**Test strategies**

- **Unit tests** for the command gate (timeouts, clamping, rate limits), the arbitration function, and the mode FSM, including every illegal transition.
- **Property tests**: output never exceeds the configured limits, stale commands never move the robot, and releasing the deadman always results in deceleration to zero.
- **Latency and loss injection**: emulate delay, jitter, and packet loss on the real network path and verify behavior across the range.

```bash
# Add 100 ms delay with 20 ms jitter and 1% loss on the operator-robot interface (Linux)
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms loss 1%
# Remove the impairment
sudo tc qdisc del dev eth0 root netem
```

- **Simulation** with scripted operator models to test intent inference, including operators who change goals mid-task or take indirect paths.
- **Hardware-in-the-loop** tests with real links and real emergency stops.
- **Human-subject studies** with representative operators, using counterbalanced conditions (no assistance, fixed assistance, adaptive assistance) and measuring both performance and subjective workload.
- **Fault injection**: kill the operator station, freeze the video, corrupt packets, spoof stale timestamps, and verify the safe-hold behavior.
- **Replay tests**: replay recorded sessions through new arbitration or inference versions and compare belief trajectories and commands.

### Safety Considerations

- Teleoperation and shared-autonomy software is **not** a safety function. Protective stops, speed-and-separation monitoring, and emergency stops belong to safety-rated hardware or certified controllers, and software must react to them.
- Provide a **physical emergency stop** at the robot (and, where applicable, at the operator station), independent of the communication link and the software stack.
- Treat the **operator's view as delayed and incomplete**. Obstacle detection and stopping that protects people must run onboard, independent of operator attention and link quality.
- Size the speed limit from the stopping distance, measured latency, and the guaranteed deceleration, not from the operator's reflexes.
- Define and test **link-loss behavior** for each mode. It is a hazard-analysis decision whether a robot stops, holds, or completes a bounded task.
- **Never auto-resume** after a safety stop or link loss. Require explicit acknowledgment and a hazard-cleared check.
- Limit autonomy's authority to override the operator to cases justified by risk analysis, and make every override visible and logged.
- Keep recovery and assistance motions within the same speed, force, and workspace limits as normal motion.
- Where people share the workspace, apply human-presence logic that reduces speed or stops motion regardless of operator commands.
- Formal assessment follows the standards applicable to the machine and application (for example ISO 10218 for industrial robots, ISO 13849 for safety-related control systems, and the relevant standards for mobile machines or medical devices). Consult the editions that apply to your deployment.

### Design Guidelines and Anti-Patterns

| Anti-Pattern | Why It Hurts | Better Practice |
| --- | --- | --- |
| Passing operator commands straight to actuators | No protection from errors, noise, or stale data | A robot-side gate with limits, timeouts, and deadman |
| Constant speed limit independent of latency | Unsafe when the link degrades | Compute the limit from measured RTT and stopping distance |
| Ordered, reliable transport for commands | A retransmission stall delivers old commands late | Best-effort delivery with sequence numbers and age limits |
| No timeout on commands | Robot keeps moving after link loss | Short command timeout, plus a hardware backup |
| Silent mode changes | Mode confusion and surprise | Explicit transitions, prominent mode display |
| Full autonomy takeover in shared control | Operator loses agency and trust | Cap the assist weight, keep override easy |
| Belief that never forgets | Cannot recover from a wrong inference | Forgetting factor, hysteresis, visible belief |
| Showing delayed video as if live | Operators misjudge position | Display latency and predictive overlays |
| Auto-resume after fault or link loss | Unsafe restart | Latched safe hold with acknowledgment |
| Treating teleoperation software as a safety layer | Unsafe if software fails | Independent safety-rated protection |
| Unauthenticated control channel | Anyone on the network can drive the robot | Mutual authentication, encryption, audited sessions |
| Help requests with no context | Operator wastes time reconstructing the situation | Context packet with state, history, and options |
| Tuning only with expert operators | Performance fails with typical users | Test with representative operators and conditions |
| Abrupt authority handover | Jerk, instability, and mistakes | Bumpless transfer with a ramped weight |

**Conclusion**

Teleoperation and shared autonomy software combines communication engineering, control, estimation, and human factors. A robust design conditions every operator command at the robot, sizes motion limits from measured latency and stopping distance, and uses transport choices that favor fresh commands over complete delivery. Authority is explicit: an FSM tracks the control mode, handovers are requested and ramped, and the operator display always reflects who is in charge. Shared autonomy infers the operator's intent, blends commands with a bounded assist weight, and passes the result through a safety filter that changes the command only as much as constraints require. Supervisory control and remote assistance extend this to high-delay links and fleets, with fan-out governed by neglect time and interaction time. Security, safety-rated hardware, and fault-injection testing complete the picture, because the system must remain safe when the operator, the link, or the autonomy itself fails.

**Related Topics**

- Bilateral teleoperation control theory (four-channel architectures, passivity, wave variables, scattering transformations)
- Haptic rendering and device control
- Predictive displays and model-based delay compensation
- Policy blending, hindsight optimization, and Bayesian goal inference
- Control barrier functions and quadratic-program safety filters
- Learning from demonstration and learned assistive policies for shared control
- Brain-computer and electromyography interfaces for assistive robot control
- Human-robot interaction metrics and workload assessment (NASA-TLX, situational awareness measures)
- Multi-robot supervision, operator scheduling, and queueing of help requests
- Real-time video streaming, congestion control, and WebRTC for robotics
- Secure remote access, identity management, and audit for robot fleets
- Functional safety standards for remotely operated machines