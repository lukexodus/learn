## Robot-to-Human Communication Signals


### Overview

**Robot-to-human communication signals** are the deliberate cues an Autonomous Mobile Robot (AMR) emits so that nearby people can understand what it is doing, what it will do next, what it perceives, and what it needs. The cues can be light, sound, projected graphics, on-screen text, motion, or signals sent to personal devices.

People do not read a robot's internal state, so they build a mental model from whatever the robot shows them. Missing, ambiguous, or misleading signals lead to hesitation, blocked aisles, and near-misses. This applies especially to **bystanders**, people who share space with the robot but have no training and no interface other than what they can see, hear, or feel.

Signals serve four functions:

1. **Inform:** state, mode, battery, task.
2. **Predict:** intent, such as direction of travel, turning, stopping, or reversing.
3. **Acknowledge:** confirm the robot has detected a person or obeyed a request, without overclaiming.
4. **Request or warn:** ask for right of way, ask for help, or warn of an imminent hazard.

**Key Points**

- Design signals from the human's **perceive, interpret, act** sequence and the time available to complete it, not from what is easy to mount on the robot.
- Use **multiple redundant channels** (light, sound, motion) so no single failure or environment condition removes the message.
- Keep a **small, consistent, learnable vocabulary** and never let one meaning have two signals or one signal two meanings.
- Signals must be **truthful**. An "I see you" cue must only appear when detection has actually occurred.
- Communication signals are **not safety functions**. Protective stopping, emergency stop, and speed and separation monitoring remain the job of safety-rated hardware and controllers designed to applicable standards.

### Communication Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 290" width="100%" role="img">
<title>Robot-to-Human Signal Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="290" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Robot-to-Human Signal Pipeline (svg_diagram)</text>
<rect x="20" y="55" width="190" height="95" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="115" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Robot state</text>
<text x="115" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">mode, intent,</text>
<text x="115" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">perception, confidence</text>
<rect x="250" y="55" width="190" height="95" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="345" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Encoder and arbiter</text>
<text x="345" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">meaning to signal,</text>
<text x="345" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">priority, escalation</text>
<rect x="480" y="55" width="190" height="95" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="575" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Channels</text>
<text x="575" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">light, sound, projection,</text>
<text x="575" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">display, motion</text>
<rect x="710" y="55" width="170" height="95" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="795" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Human</text>
<text x="795" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">perceive, interpret,</text>
<text x="795" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">act</text>
<line x1="210" y1="102" x2="248" y2="102" stroke="#555555" stroke-width="2" marker-end="url(#sgArr)" />
<line x1="440" y1="102" x2="478" y2="102" stroke="#555555" stroke-width="2" marker-end="url(#sgArr)" />
<line x1="670" y1="102" x2="708" y2="102" stroke="#555555" stroke-width="2" marker-end="url(#sgArr)" />
<path d="M795,150 L795,205 L115,205 L115,152" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#sgArr)" />
<text x="455" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Feedback: observed human behavior (distance, gaze, yielding) updates robot state</text>
<text x="450" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Signals are informational. Protective stopping stays with the safety-rated controller.</text>
</svg>

The loop is closed. The robot signals, the human responds, and the robot must observe that response (did the person step aside, stop, or keep walking?) and adapt.

### What Robots Communicate

| Message class | Example meaning | Who needs it | Time-criticality |
| --- | --- | --- | --- |
| Presence and state | "I am on, idle, charging, in manual mode" | Everyone nearby | Low |
| Intent (motion) | "Going straight, turning left, reversing, about to start" | Bystanders in the path | High |
| Awareness | "I have detected you" | People close to the path | High |
| Yielding or negotiation | "I am waiting for you to pass" or "please give way" | People at intersections and doorways | High |
| Hazard warning | "Stopping now," "stay clear" | Everyone within the hazard zone | Very high |
| Assistance request | "I am stuck, need a person" | Staff and technicians | Medium |
| Task feedback | "Load received," "ready to unload" | Operators handling cargo | Medium |
| Identity and ownership | Which robot, which fleet, which mission | Staff, maintenance | Low |

### Human Perception Constraints

Signal design starts with the **perceive, interpret, act** timeline. A person must detect the cue, understand it, and complete a response before the conflict point. If the closing speed between person and robot is $v_c$ and the robot needs stopping distance $d_{stop}$, a signal must already be perceivable at

$$d_{sig} \ge v_c\,(t_{det} + t_{int} + t_{act}) + d_{stop}$$

where $t_{det}$ is detection time, $t_{int}$ is interpretation time, and $t_{act}$ is action time. As an illustration, with $v_c = 1.5$ m/s and a combined perception-response time of 2.5 s, the signal must be perceivable at about 3.75 m plus stopping distance [Inference: the timing values are placeholders, and real values vary widely with attention, workload, age, and familiarity, so measure them with representative users].

Consequences for design:

- **Visibility range matters more than aesthetics.** Signals must be perceivable from the distances and angles where people actually are, including around corners and racking.
- **Divided attention is the norm.** Workers look at loads, screens, and other people, so peripheral-friendly cues (large-area light, motion, sound) outperform small text.
- **Learnability limits vocabulary size.** Bystanders may never receive training, so common cues should resemble familiar conventions such as vehicle turn signals and traffic colors.
- **Habituation erodes attention.** Signals that fire constantly (continuous beeping) get filtered out. Reserve the most salient signals for the rare situations that need action.

### Visual Signals

#### Light bars and beacons

Robot-mounted lights are the most common channel. They can encode meaning along several independent dimensions.

| Dimension | What it can encode | Design guidance |
| --- | --- | --- |
| Color | State category (normal, caution, fault, charging) | Use few colors, keep meanings stable, and never use color alone |
| Temporal pattern | Urgency and activity (steady, slow pulse, fast flash) | Faster and more intense patterns should map to more urgent messages |
| Spatial position | Direction, side, or locus of attention | Indicate turns on the side of travel, and use moving "chase" patterns to show heading |
| Brightness | Salience, proximity, ambient adaptation | Adapt to ambient light so signals remain visible in daylight without dazzling in dark areas |
| Extent | Robot size and footprint cue | Wrap-around light bars give 360° visibility |

Practical guidance:

- **Visibility from all sides.** Bystanders approach from any direction, so mount lights (or a mast beacon) so they are visible over payloads, shelving, and other robots.
- **Flash rates.** Beacons commonly use about 1 to 2 Hz. General accessibility guidance (WCAG) limits content to no more than three flashes per second to reduce seizure risk, so keep flash rates at or below that unless a specific standard requires otherwise [Unverified: confirm against the standards and regulations that apply to your site and product].
- **Color vision deficiency.** Red-green confusion affects a meaningful fraction of the population (commonly cited as roughly 1 in 12 men), so add pattern, position, or motion differences to color differences.
- **Convention.** Colors in industrial contexts follow conventions such as IEC 60073, ISO 3864, and ANSI Z535 (verify current editions), where red typically signals danger or emergency, yellow or amber caution or abnormal conditions, green normal or safe conditions, and blue a mandatory action or information. No single universal AMR scheme exists, so publish your own per site and train people on it.
- **Directional indication.** Vehicle-style turn signals are widely understood. Flash the side toward which the robot will turn, starting before the turn.

#### Floor projection

Projecting the intended path, a stopping boundary, or a hazard zone onto the floor externalizes intent geometrically, showing *where* the robot will go rather than symbolizing it.

- **Strengths:** unambiguous spatial meaning, visible to people approaching from the side, and it reveals the robot's reserved corridor.
- **Limits:** low contrast on bright or glossy floors and in daylight, occlusion by loads or people, and dependence on floor geometry. Projected lines can also mislead if they show a planned path that the robot later abandons.
- **Practice:** project a compact, short-horizon path plus a stop or caution zone, update it as fast as the plan changes, and treat it as a supplement to light and sound cues.

#### Displays and text

Screens suit stationary or low-speed interaction (loading stations, elevators, queues) and rich status. They suit fast-moving intent signaling poorly.

- **Prefer pictograms and short phrases** over sentences. Consider multilingual sites.
- **Size characters for distance.** For a viewing distance $d$ and a chosen visual angle $\theta$, the character height is

$$h = 2d\tan\!\left(\frac{\theta}{2}\right)$$

Reading-oriented guidance often cites minimum visual angles of around 16 to 22 arcminutes for legibility under good conditions, and glanceable signage for people who are moving or distracted should be substantially larger [Inference: apply a safety factor of two to three or more, and verify with user testing].

**Example**

```python
import math


def min_char_height_mm(distance_m: float, arcmin: float = 20.0) -> float:
    """Character height subtending `arcmin` arcminutes at `distance_m`."""
    theta = math.radians(arcmin / 60.0)
    return 2.0 * distance_m * math.tan(theta / 2.0) * 1000.0


for d in (1, 2, 3, 5):
    print(f"d={d} m  h_min={min_char_height_mm(d):.2f} mm")
```

**Output**

```text
d=1 m  h_min=5.82 mm
d=2 m  h_min=11.64 mm
d=3 m  h_min=17.45 mm
d=5 m  h_min=29.09 mm
```

These values are minimums at 20 arcminutes. A robot display meant to be read at 3 m by a walking person should use characters several times taller than 17 mm.

#### Anthropomorphic and gaze cues

Some AMRs use stylized "eyes" or a head-like indicator to show attention and direction. A gaze direction that matches the direction of travel can convey intent quickly and intuitively. The risks are **over-attribution** (people assume the robot perceives and understands more than it does) and **expectation mismatch**. If the robot "looks" at a person, observers may assume it has detected and will avoid them, so a gaze cue must reflect actual detection state.

### Auditory Signals

Sound reaches people who are not looking at the robot, which makes it valuable for warnings and for attention capture. It is limited by noise, hearing protection, and annoyance.

**Sound classes**

| Class | Use | Notes |
| --- | --- | --- |
| Continuous or periodic tone | Reversing, motion in progress | Quickly habituated, so use sparingly and only where needed |
| Earcon (short, distinct sound) | State changes (start moving, docking complete) | Compact, learnable, and low annoyance |
| Warning tone (rising urgency) | Imminent hazard | Reserve for events needing immediate response |
| Speech | Rare, explanatory, or request messages ("Excuse me, robot passing") | Language-dependent, hard in noise, and irritating when repeated |

**Urgency mapping.** Research on perceived urgency of auditory warnings (e.g., work by Edworthy and colleagues) finds that faster repetition, higher pitch, and more energy at higher levels increase perceived urgency. This lets a single sound family express escalating levels, but overusing high-urgency sounds trains people to ignore them.

**Audibility.** A signal must exceed the masking effect of ambient noise. Standards for auditory danger signals in workplaces (e.g., ISO 7731) call for the signal level to exceed ambient noise by a margin, commonly cited as about 15 dB(A) [Unverified: confirm the requirement against the current edition and your application]. In a free field, level falls with distance by

$$L(d) = L_{1\,\mathrm{m}} - 20\log_{10}(d)$$

so doubling the distance costs about 6 dB. Reverberant indoor spaces, obstacles, and absorption change the actual values.

A fixed volume is either too quiet in a loud hall or unnecessarily loud in a quiet one. Adapting output to ambient noise, within safe limits, addresses both.

**Example**

```python
def alert_level_db(ambient_dba: float, margin_db: float = 15.0,
                   floor_dba: float = 55.0, ceiling_dba: float = 85.0) -> float:
    """Target output level: ambient plus margin, clamped to [floor, ceiling]."""
    return min(ceiling_dba, max(floor_dba, ambient_dba + margin_db))


for amb in (40, 60, 70, 80, 90):
    lvl = alert_level_db(amb)
    note = "  <- rely on non-audio cues" if lvl - amb < 15.0 else ""
    print(f"ambient={amb:2d} dB(A)  level={lvl:4.1f} dB(A)  margin={lvl - amb:5.1f} dB{note}")
```

**Output**

```text
ambient=40 dB(A)  level=55.0 dB(A)  margin= 15.0 dB
ambient=60 dB(A)  level=75.0 dB(A)  margin= 15.0 dB
ambient=70 dB(A)  level=85.0 dB(A)  margin= 15.0 dB
ambient=80 dB(A)  level=85.0 dB(A)  margin=  5.0 dB  <- rely on non-audio cues
ambient=90 dB(A)  level=85.0 dB(A)  margin= -5.0 dB  <- rely on non-audio cues
```

The ceiling exists to limit annoyance and hearing exposure [Inference: the 55 and 85 dB(A) bounds are illustrative, so set them with an acoustic assessment of the site]. When the ceiling prevents the margin from being met, the design must lean on light, motion, or other cues. This is one reason audio should never be the only channel.

Other audio considerations:

- **Localizability.** Broadband and multi-frequency sounds are generally easier to localize than pure tones, and the sound should help people tell *which* robot is signaling [Inference: verify with in-situ testing].
- **Hearing protection and hearing loss.** Both reduce audibility, particularly at higher frequencies.
- **Environment.** Warehouses, hospitals, and public spaces have very different tolerance for noise. Hospitals and nighttime operations often require quieter, light-first signaling.

### Motion as a Signal

A robot's motion is itself a message. People infer intent from trajectory, speed, and acceleration whether or not the designer meant them to.

- **Legibility** means the motion lets an observer infer the robot's goal quickly. **Predictability** means the motion matches what an observer would expect given a known goal. They can conflict, since the most predictable path to a goal may reveal the goal late, while a slightly exaggerated path may make it clear earlier (as described in research on legible robot motion by Dragan and colleagues).
- **Yielding behaviors** communicate cooperation. Decelerating early, stopping with clear margin, and holding still in a visibly non-threatening posture tell a person "you go first." Creeping forward while a person is still deciding tells them the opposite.
- **Pre-motion cues.** Signal before moving (light, brief tone, or a small rotation toward the intended direction) so that starting from rest does not surprise anyone.
- **Speed modulation.** Slowing near people, at blind corners, and in doorways is both a safety behavior and a signal of awareness.

**Proxemics** (the study of interpersonal space) provides a useful frame for how signals should escalate with distance. Hall's commonly cited zones are intimate (below about 0.45 m), personal (about 0.45 to 1.2 m), social (about 1.2 to 3.6 m), and public (beyond about 3.6 m). People react differently to robots in each zone, and cultural and situational variation is large [Inference: treat the boundaries as design heuristics and calibrate them by testing].

| Motion cue | Likely reading by observers |
| --- | --- |
| Early, smooth deceleration toward a person | "It has seen me and will yield" |
| Stopping and waiting at an intersection | "It is giving way" |
| Turning in place toward the intended direction before moving | "It is about to go that way" |
| Sudden start from rest | Surprise, possible alarm |
| Hesitant stop-start "dithering" | Confusion about who has right of way |

### Haptic and Personal-Device Channels

- **Wearables and phones** can deliver vibration or notifications to staff (for example, a technician's badge alerting them to a nearby moving robot). They only reach people who carry the device and have it enabled, so they cannot be relied on for bystanders.
- **Augmented reality** headsets or handheld AR can overlay robot paths and status in the operator's field of view. Adoption in industrial settings depends on equipment cost, comfort, and site policy.
- **Tags and zone-based alerting** (for example, radio-tagged personnel) can trigger stronger robot behavior near tagged people, but the communication design must still work for untagged visitors.

### Multimodal Design and Redundancy

| Channel | Strengths | Weaknesses |
| --- | --- | --- |
| Light | Silent, works at distance, encodes state and direction | Occlusion, glare, color-vision limits, needs line of sight |
| Floor projection | Shows exact spatial extent | Washed out on bright or reflective floors, occluded by loads and people |
| Sound | Reaches people not looking, works around corners | Masked by noise, annoyance, localization ambiguity |
| Speech | Rich, explicit | Language, noise, repetitiveness |
| Display | Detailed information | Needs proximity and attention |
| Motion | Always present, intuitive | Ambiguous without context, constrained by dynamics |
| Personal device | Targeted, private | Coverage gaps, requires a device |

Principles for combining channels:

1. **Redundant coding:** convey critical messages through at least two independent channels (for example, light plus motion, or light plus sound).
2. **Congruence:** all channels must agree. A green "all clear" light with a warning tone confuses observers.
3. **Synchronization:** cues tied to an event (a turn signal, a start-of-motion chime) should be timed to that event. Latencies of a few hundred milliseconds may already feel disconnected [Inference: verify acceptable latency by testing].
4. **Escalation:** increase salience with risk (color, rate, volume, added channels) so that the strongest signals are rare and meaningful.
5. **Graceful degradation:** if one channel fails or is masked, the others carry the message.

### Signal Semantics and Grammar

A **signal grammar** maps each meaning to a signal in a stable, documented way. The table below is an illustrative vocabulary. Adapt it to your site and applicable standards.

| Meaning | Light (illustrative) | Sound (illustrative) | Motion or behavior |
| --- | --- | --- | --- |
| Idle / available | Steady dim green | None | Stationary |
| Moving normally | Slow green pulse | None | Constant speed |
| Turning | Amber flash on the turning side | None or soft tick | Turn preceded by short signal delay |
| Reversing | Amber (rear emphasis) | Repeating soft tone | Low speed |
| Yielding / waiting | Slow amber pulse | None | Stopped or slowed, clear margin |
| Person detected, slowing | Amber, brighter or faster | Single short cue | Deceleration |
| Needs assistance | Fast amber flash | Attention chime | Stationary |
| Protective stop | Steady red | None or brief tone | Stopped |
| Fault | Flashing red | Alarm tone | Stopped |
| Charging | Slow blue pulse | None | Docked |

Design rules for the grammar:

- **One meaning, one signal:** no synonyms, and no signal doing double duty.
- **Distinguishability:** signals that must not be confused should differ in more than one dimension (for example, both color and temporal pattern).
- **Consistency across the fleet and product line:** including robots from different vendors where feasible, and consistent with dashboards, documentation, and signage.
- **Cultural and regulatory awareness:** color meanings vary by culture and industry, so validate them against local conventions.
- **Truthfulness (calibration):** display an "aware of you" signal only when the perception system has confirmed a detection. False acknowledgement is worse than no acknowledgement because it gives people a reason to trust a robot that has not seen them. Similarly, path projections should reflect the actual planned path.

### Escalation Policy

A communication policy chooses how strongly to signal based on proximity and closing speed. **Time-to-collision (TTC)** is the time until the person and robot would meet if both kept their current motion, computed as

$$TTC = \frac{d}{v_c}, \quad v_c > 0$$

where $d$ is the separation distance and $v_c$ is the closing speed. If the two are not closing, TTC is undefined (treated as infinite).

```mermaid
flowchart TD
    P["Person detected with sufficient confidence"] --> M["Compute distance d and closing speed v"]
    M --> T["TTC = d / v, infinite if not closing"]
    T --> D{"d at most 0.5 m"}
    D -->|"yes"| S["STOP level: safety controller stops the robot, steady red"]
    D -->|"no"| W{"TTC at most 2 s or d at most 1.2 m"}
    W -->|"yes"| WA["WARNING level: fast amber flash, alert tone, slow down"]
    W -->|"no"| C{"TTC at most 5 s or d at most 3.6 m"}
    C -->|"yes"| CA["CAUTION level: amber pulse, yield posture, single cue"]
    C -->|"no"| A{"d at most 8 m"}
    A -->|"yes"| AW["AWARE level: normal motion signals"]
    A -->|"no"| N["NONE level: baseline state signal"]
```

**Example**

The function below maps distance and closing speed to a communication level. It is an illustrative policy for choosing *signals*. The actual protective stop must come from the safety-rated system, and the thresholds are placeholders to be set by a risk assessment and user testing.

```python
from enum import IntEnum
import math


class Level(IntEnum):
    NONE = 0
    AWARE = 1
    CAUTION = 2
    WARNING = 3
    STOP = 4


def escalation_level(distance_m: float, closing_speed_mps: float) -> Level:
    ttc = distance_m / closing_speed_mps if closing_speed_mps > 0 else math.inf
    if distance_m <= 0.5:
        return Level.STOP
    if ttc <= 2.0 or distance_m <= 1.2:
        return Level.WARNING
    if ttc <= 5.0 or distance_m <= 3.6:
        return Level.CAUTION
    if distance_m <= 8.0:
        return Level.AWARE
    return Level.NONE


cases = [(10.0, 1.0), (6.0, 1.0), (4.0, 1.0), (3.0, 0.0),
         (2.0, 1.5), (1.0, 0.0), (0.4, 0.2), (5.0, -0.5)]
for d, v in cases:
    print(f"d={d:4.1f} m  v={v:4.1f} m/s -> {escalation_level(d, v).name}")
```

**Output**

```text
d=10.0 m  v= 1.0 m/s -> NONE
d= 6.0 m  v= 1.0 m/s -> AWARE
d= 4.0 m  v= 1.0 m/s -> CAUTION
d= 3.0 m  v= 0.0 m/s -> CAUTION
d= 2.0 m  v= 1.5 m/s -> WARNING
d= 1.0 m  v= 0.0 m/s -> WARNING
d= 0.4 m  v= 0.2 m/s -> STOP
d= 5.0 m  v=-0.5 m/s -> AWARE
```

In production, add **hysteresis** (higher thresholds to leave a level than to enter it) and minimum dwell times so signals do not flicker as a person hovers near a threshold.

### Arbitration and Implementation

Several software components (navigation, safety monitor, task manager, fleet manager) may want to control the same light bar or speaker. A **signal arbiter** resolves conflicts by priority and expiry.

Design points:

- **Priority ordering:** safety and fault states always outrank task or convenience signals.
- **Expiry and refresh:** each request has a lifetime and must be renewed, so a crashed component cannot leave a stale signal on display.
- **Defined fallback:** when no valid request exists, show an explicit "signal unavailable" pattern rather than a dark or "idle" indication. A dead light must never read as "safe and idle."
- **Hardware-level safety indication:** signals that must reflect a protective stop or emergency stop should be driven by the safety system's outputs, independent of application software.
- **Health monitoring:** detect failed LEDs, speakers, and projectors (for example, by monitoring drive current or including a heartbeat) and report them to the fleet system [Inference: the method depends on hardware].

**Example**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class SignalRequest:
    source: str
    priority: int         # higher wins
    color: str
    pattern: str          # "steady", "pulse", "flash"
    label: str
    expires_at: float     # seconds; requests must be refreshed


class SignalArbiter:
    def __init__(self):
        self._reqs: dict[str, SignalRequest] = {}

    def submit(self, req: SignalRequest) -> None:
        self._reqs[req.source] = req

    def withdraw(self, source: str) -> None:
        self._reqs.pop(source, None)

    def current(self, now: float):
        self._reqs = {s: r for s, r in self._reqs.items() if r.expires_at > now}
        if not self._reqs:
            return None
        return max(self._reqs.values(), key=lambda r: (r.priority, r.expires_at))


arb = SignalArbiter()


def show(t: float) -> None:
    r = arb.current(t)
    text = f"{r.label:<10} {r.color}/{r.pattern}" if r else "no live request -> fallback pattern"
    print(f"t={t:3.1f}  {text}")


arb.submit(SignalRequest("nav", 10, "green", "pulse", "moving", 5.0))
show(1.0)
arb.submit(SignalRequest("yield", 20, "amber", "pulse", "yielding", 4.0))
show(2.0)
arb.submit(SignalRequest("safety", 100, "red", "steady", "stopped", 6.0))
show(3.0)
show(4.5)
show(5.5)
show(6.5)
```

**Output**

```text
t=1.0  moving     green/pulse
t=2.0  yielding   amber/pulse
t=3.0  stopped    red/steady
t=4.5  stopped    red/steady
t=5.5  stopped    red/steady
t=6.5  no live request -> fallback pattern
```

**Integration notes**

- In ROS 2 systems, a common pattern is a dedicated signal manager node that subscribes to request messages from multiple publishers, applies arbitration, and drives the LED controller, audio player, and projector. Message definitions and package choices vary by project.
- Keep signal timing tied to the *plan*: for turns and starts, emit the cue a defined lead time before motion begins, and hold it briefly after motion ends [Inference: lead times on the order of 1 to 3 s are typical starting points, so tune them by testing].
- Version the signal vocabulary and keep it in a shared, machine-readable spec used by the robot firmware, fleet dashboard, and training material, so all three stay in sync.

### Standards and Regulation

Requirements depend on robot type, region, and application. The list below names commonly relevant documents. Verify current editions and applicability with your compliance team.

- **ISO 3691-4:** safety requirements for driverless industrial trucks, including warning-signal considerations.
- **ANSI/A3 R15.08 series:** safety standard for industrial mobile robots in North America.
- **IEC 60073, ISO 3864, ANSI Z535:** color and safety-sign conventions.
- **ISO 7731:** auditory danger signals for workplaces.
- **ISO 11428 and ISO 11429:** ergonomic requirements for visual danger signals and for systems of auditory and visual danger and information signals.
- **ISO 7010 and ISO 9186:** safety-sign graphics and methods for testing comprehension of graphical symbols.
- **WCAG:** accessibility guidance relevant to displays and flashing content.

### Evaluation

Test signals with people who were not involved in the design, in the real environment, under realistic distraction.

| Metric | What it tells you |
| --- | --- |
| Detection distance and angle coverage | Whether the signal is perceivable where people are |
| Comprehension rate | Whether people interpret the meaning correctly |
| Appropriate-action rate and response time | Whether people do the right thing, fast enough |
| Nuisance and annoyance ratings | Whether signals will be tolerated over long shifts |
| Habituation over time | Whether repeated exposure erodes response |
| Robustness | Performance under glare, noise, occlusion, and with hearing protection |

Comprehension testing is a proportion, so report it with a confidence interval. The Wilson score interval behaves better than the naive normal interval at small samples:

$$\hat{p} \in \frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

**Example**

```python
import math


def wilson_interval(k: int, n: int, z: float = 1.96):
    p = k / n
    den = 1 + z * z / n
    center = (p + z * z / (2 * n)) / den
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / den
    return p, center - half, center + half


p, lo, hi = wilson_interval(34, 40)
print(f"comprehension={p:.3f}  95% CI=({lo:.3f}, {hi:.3f})")
```

**Output**

```text
comprehension=0.850  95% CI=(0.709, 0.929)
```

Comprehension thresholds for signs and symbols are commonly cited as about 67% (ISO 9186-based practice) and 85% (ANSI Z535.3-based practice) [Unverified: confirm the exact criteria and test protocol in the current documents]. Note that 34 of 40 correct looks like 85%, but the lower bound of the interval is about 71%, so a larger sample is needed before claiming to meet an 85% criterion. Use test scenarios that include distraction, noise, and partial occlusion, and include people from different roles and language backgrounds.

### Common Pitfalls

- **Too many signals or too many meanings,** which no one can learn.
- **Continuous alerting,** which causes habituation, so people stop reacting to the very cue that matters.
- **Color-only coding,** which fails for color-vision deficiency and in glare.
- **Audio as the only warning,** which fails in noise and with hearing protection.
- **Overclaiming awareness,** such as showing "I see you" without a confirmed detection.
- **Signals inconsistent across models, sites, or software versions.**
- **No fail-safe indication:** a dark or frozen light bar that looks like a normal state.
- **Late signals:** cues that begin at the same instant as the motion, leaving no time to react.
- **Ignoring context:** loud signals in hospitals or at night, or quiet signals in noisy plants.
- **Testing only with engineers,** who already know what the signals mean.
- **Treating communication as safety:** relying on lights and sounds to prevent collisions instead of safety-rated protective functions.

**Key Points**

- Robots must communicate **state, intent, awareness, requests, and warnings** so people can share space with them safely and efficiently.
- Design backward from the human **perceive, interpret, act** timeline, and ensure signals are perceivable at the distances and angles that matter.
- Combine **light, sound, projection, display, and motion** with redundant coding and congruent meaning across channels.
- Use a **small, documented, consistent grammar**, validated for comprehension with untrained users.
- **Escalate** signal strength with proximity and time-to-collision, add hysteresis, and reserve the strongest cues for rare, urgent events.
- Keep signals **truthful** and fail into a defined, visible **fallback** state rather than darkness.
- **Arbitrate** signal sources by priority and expiry, and drive safety-related indications from safety-rated outputs.
- Evaluate with real users in real conditions, and report comprehension with confidence intervals.

**Conclusion**

Robot-to-human communication signals let untrained people predict and cooperate with an AMR. Effective signaling rests on human perception limits, a small consistent vocabulary, redundant channels, honest reporting of what the robot perceives, and motion that reinforces rather than contradicts the message. Signals complement safety-rated protective functions and do not replace them. Numeric thresholds, color conventions, and standards cited here vary by jurisdiction, edition, site, and user population, so verify them against current documents and validate every design with representative people in the real environment.

**Related Topics**

- Legible and predictable motion planning
- Proxemics and socially aware navigation
- Human intent recognition and pedestrian prediction
- Explainable robot behavior and status messaging
- Interface design for operators and fleet dashboards
- Multimodal alerting and alarm management
- Auditory display design and psychoacoustics for warning sounds
- Augmented reality for robot intent visualization
- Functional safety for mobile robots (ISO 3691-4, ISO 13849, ANSI/A3 R15.08)
- Human-subject evaluation methods and comprehension testing for signals