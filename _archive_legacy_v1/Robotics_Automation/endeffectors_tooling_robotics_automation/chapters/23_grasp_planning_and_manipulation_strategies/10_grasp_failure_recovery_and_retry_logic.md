## Grasp Failure Recovery and Retry Logic


### Overview and Scope

Grasp failure recovery is the set of detection, diagnosis, and corrective-action mechanisms that keep a robotic pick, transfer, or place cycle productive after a grasp does not go as planned. Retry logic is the policy layer that decides what to do next: repeat the same grasp, modify it, switch tools or modalities, re-present the object, or escalate to a human. The end-effector (the tool at the robot flange that contacts the workpiece) supplies the sensor signals, and the grasp planner (the software that chooses contact points and approach poses) supplies the alternative candidates.

- **Failure detection** identifies that a grasp has failed, and ideally when and how.
- **Failure classification** maps sensor evidence to a failure mode (miss, slip, double pick, drop, collision, and so on).
- **Recovery actions** are the corrective motions and tool operations: retry, re-grasp, re-present, switch modality, clear, or discard.
- **Retry policy** bounds the number and type of attempts, with escalation and learning rules.
- **Safe-state handling** guarantees that a failure never leaves the cell in a hazardous or unrecoverable condition.

**Key Points**

- Most production downtime from grasping comes from poor handling of partial failures, not from the failure itself. A cell that detects, classifies, and recovers autonomously keeps throughput high.
- Detection latency matters. A drop detected within milliseconds can be contained, while one detected at the place station may already have damaged product or the cell.
- Retries must change something. Repeating an identical grasp on an unchanged scene rarely succeeds unless the failure was a random transient.
- Every recovery loop needs a bound (attempt count, time budget) and an escalation path, otherwise the cell can livelock.
- Logged failure data is the main input for improving the planner, so recovery logic should record structured outcomes.

### Failure Taxonomy

| Failure mode | Phase | Typical causes | Primary detection signals | Usual first response |
| --- | --- | --- | --- | --- |
| Approach collision | Approach | Pose error, unmodeled clutter, calibration drift | Force/torque spike, joint-torque deviation, protective stop | Retreat, rescan, replan |
| Miss (no contact or no seal) | Engage | Pose error, object moved, wrong height | Vacuum not reached, jaw fully closed, no force | Retry with offset or new candidate |
| Partial seal or weak hold | Engage | Leak, porosity, tilted surface | Slow or shallow vacuum, low grip force | Adjust pose, more cups, other modality |
| Wrong object or wrong width | Verify | Misclassification, neighbor grasped | Jaw width, weight, vision check | Release, re-identify |
| Double pick | Verify | Stacked, nested, or sticking items | Weight high, vision, flow signature | Return extra item, re-singulate |
| Slip during lift | Lift | Low friction, off-COM grasp, insufficient force | Force derivative, tactile slip, weight drop | Regrasp with more force or better pose |
| Drop in transit | Transfer | Acceleration above holding limit, vacuum loss, power loss | Vacuum drop, weight change, presence sensor | Stop, log location, recover object |
| Pose shift or skew | Transfer | Shear load, soft item | Post-lift vision, tactile | Re-grasp or place to fixture |
| Misplace or release failure | Place | Pitch mismatch, sticking to cup, residual vacuum | Post-place vision, part still on tool | Blow-off, retry place, re-grasp |
| Jam or insertion failure | Place | Misalignment, compliance mismatch | Force/torque signature | Search pattern, retract, re-grasp |
| Tool fault | Any | Cup wear, filter clog, valve or motor fault | Trending vacuum, current, cycle counts | Switch to backup, schedule maintenance |

The taxonomy is a starting point. Real cells add application-specific modes, and the same signal can indicate more than one cause.

### Detection: Sensing and Signal Processing

#### Suction Signals

- **Vacuum level and rate of rise.** A seated cup reaches the target vacuum quickly. A leak produces a shallow final level or a slow rise, and a miss shows almost no change.
- **Flow sensing.** Flow through an ejector or line separates "sealed" from "leaking" even when absolute pressure is similar.
- **Decay test.** With the source valved off, the decay rate of vacuum indicates leak size.

A simple classifier for one channel uses final level and rise time:

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class VacuumThresholds:
    seated_kpa: float = -45.0     # at or below this: sealed
    leak_kpa: float = -15.0       # at or above this: miss
    max_rise_s: float = 0.25      # slower than this: suspect leak

def classify_suction(final_kpa: float, rise_s: float, th: VacuumThresholds) -> str:
    if final_kpa >= th.leak_kpa:
        return "MISS"
    if final_kpa <= th.seated_kpa and rise_s <= th.max_rise_s:
        return "HELD"
    return "WEAK"   # partial seal: candidate for in-place adjustment or regrasp
```

Thresholds are illustrative and depend on cup type, supply, and surface, so tune them per cell.

#### Finger Signals

- **Jaw position at closure.** Compare to expected object width. Fully closed means a miss, and an unexpected width means a wrong object or a misaligned grasp.
- **Motor current or grip force.** Confirms contact and force level for electric grippers.
- **Tactile or slip sensing.** Force or vibration derivatives indicate incipient slip before it becomes a drop.
- **Position drift while holding.** A slowly closing jaw under constant command can indicate a compliant or slipping object.

#### Whole-Tool Signals

- **Force-torque sensor at the flange.** Weight, COM offset, collision spikes, and in-transit changes.
- **Joint torque or motor current.** A coarse check on payload and collision.
- **Vision (pre-lift, post-lift, post-place).** Confirms presence, orientation, stray items, and residue on the tool.
- **Presence sensors.** Optical or inductive sensors on the tool detect held or missing parts.

#### Weight-Based Checks

Given expected mass $m_{exp}$ and measured mass $m_{meas}$ with noise standard deviation $\sigma$, a threshold test flags deviation:

$$\left|m_{meas}-m_{exp}\right|>k\,\sigma_{tot}$$

where $\sigma_{tot}=\sqrt{\sigma_{item}^2+\sigma_{sensor}^2}$ combines item-to-item and sensor variation and $k$ (often 3) sets the false-alarm rate. Dynamic measurements during acceleration need compensation (subtract the inertial term using the commanded acceleration), or weigh only during a slow or stationary segment.

#### Temporal Detection

Failures are phase-specific, so detection should be scheduled by phase:

1. **Pre-lift check** at the engage point: presence, seal or grip confirmation.
2. **Lift check** shortly after lift-off: mass, slip.
3. **Continuous monitoring** during transfer: vacuum or force trend, presence.
4. **Post-place check**: release confirmed, tool clear.

Use debouncing (a required number of consecutive samples, or a short time window) so sensor noise does not trigger false failures. Choose the window to be shorter than the time it takes the part to fall through the hazard zone.

### Diagnosis: From Signals to Failure Mode

A rule-based diagnosis table is transparent and easy to validate:

| Evidence pattern | Likely mode |
| --- | --- |
| Vacuum not reached, weight near zero | Miss |
| Vacuum reached but shallow, weight correct but unstable | Weak seal or partial leak |
| Vacuum good, weight about twice expected | Double pick |
| Jaw fully closed, no force | Miss (no object in jaw) |
| Jaw width off by more than tolerance | Wrong object or misaligned grasp |
| Sudden weight loss mid-transfer, vacuum loss | Drop |
| Gradual weight loss with slip signal | Slip during transfer |
| Force spike on approach | Collision |
| Part still on tool after release | Release failure (sticking, residual vacuum) |

A probabilistic alternative treats diagnosis as inference over failure modes $f$ given observations $\mathbf{o}$:

$$P(f\mid\mathbf{o})\propto P(\mathbf{o}\mid f)\,P(f)$$

The prior $P(f)$ comes from logged failure frequencies, and likelihoods from labeled traces. [Inference] Learned classifiers trained on sensor traces can improve diagnosis in complex cells, but deterministic rules should remain as a safety layer around them.

### Recovery Actions

#### Action Catalog

- **Immediate retry.** Repeat with no change. Only appropriate for transient causes such as a momentary seal failure.
- **Parametric retry.** Adjust parameters: pose offset along the surface normal, higher vacuum or grip force, slower approach, longer dwell.
- **Candidate retry.** Choose the next-best grasp from the planner's ranked list, which gives a different contact location or approach.
- **Modality switch.** Change from suction to fingers or the reverse, or enable additional cups or a different zone.
- **Nudge or re-present.** Push, tilt, shake, or flip the object to change its pose, then rescan and replan.
- **Re-singulate.** Separate stacked or clumped items, for example with a brush, air blast, or a dedicated singulation stage.
- **Regrasp.** Place the object on a fixture or surface and grasp again from a better pose.
- **Return-to-source.** Put the object (or an extra item in a double pick) back into the source container.
- **Discard or divert.** Route to a reject bin or manual station.
- **Tool recovery.** Blow off residue, run a cleaning cycle, swap to a backup tool or cup set.
- **Escalate.** Raise an alarm, request operator assistance, or stop the cell in a safe state.

#### Action Selection by Failure Mode

| Failure mode | Recommended recovery sequence |
| --- | --- |
| Approach collision | Retreat along approach axis, rescan, replan with updated collision map, limit retries |
| Miss | Parametric retry (offset, height), then candidate retry, then modality switch |
| Weak seal | Reposition toward flatter area, add cups or raise flow, then candidate retry |
| Wrong object | Release to the source or a reject location, re-identify |
| Double pick | Place extra item back, re-singulate, retry with stricter single-item grasp |
| Slip during lift | Regrasp from lower height, higher force or more cups, lower acceleration |
| Drop in transit | Safe stop, locate object by vision, recover or flag for manual removal |
| Release failure | Blow-off pulse, vibrate or wipe against an edge, verify tool clear |
| Jam during insertion | Retract, apply search pattern or reduced force, re-grasp and retry |
| Tool fault | Switch to backup, flag maintenance, continue at reduced rate if safe |

### Retry Policy

#### Bounded, Escalating Retries

A retry policy has a budget and an ordering, for example:

1. Attempt 1: nominal grasp.
2. Attempt 2: parametric retry (slight offset, adjusted force).
3. Attempt 3: next-best candidate on the same object.
4. Attempt 4: modality switch or re-present.
5. Attempt 5: escalate (divert, alarm, or manual).

Keep the budget small, since every failed attempt costs cycle time and may disturb the scene further. Set per-object, per-cycle, and per-time-window limits, for example no more than $N$ attempts per object and no more than $M$ failures per minute before pausing the cell.

#### Expected Cost of a Retry Strategy

Let $p_i$ be the success probability of attempt $i$ (conditional on earlier failures), $t_i$ its duration, and $t_{esc}$ the cost of escalation. The expected time for a sequence of $n$ attempts followed by escalation is:

$$E[T]=\sum_{i=1}^{n}\left(\prod_{j=1}^{i-1}(1-p_j)\right)t_i+\left(\prod_{j=1}^{n}(1-p_j)\right)t_{esc}$$

If attempts were independent with equal success probability $p$, the success probability within $n$ attempts would be $1-(1-p)^n$. In practice, attempts are strongly correlated. If the first grasp failed because the object is unsuitable, later identical attempts will also fail. Correlation makes independence-based estimates optimistic, so estimate $p_i$ from logged conditional data.

**Example.** Suppose $p_1=0.92$ (nominal), $p_2=0.60$ (parametric retry given failure), $p_3=0.50$ (next candidate), $t_1=t_2=t_3=1.2$ s, and $t_{esc}=8$ s. The probability that all three fail is $0.08\times0.40\times0.50=0.016$. Then:

$$E[T]=1.2+0.08(1.2)+0.08\cdot0.40(1.2)+0.016(8)=1.2+0.096+0.0384+0.128=1.4624\ \text{s}$$

A faster escalation, or a better second attempt, changes the trade-off. The numbers are illustrative.

#### When to Stop Retrying

Stop and escalate when any of these hold:

- The retry budget is exhausted.
- The failure signature repeats identically across attempts (the change did not help).
- The scene state has become uncertain (object moved unpredictably, vision cannot confirm).
- A safety-relevant event occurred (collision, drop over a hazard zone, tool fault).
- A time budget for the object or cycle is exceeded.

#### Escalation Ladder

1. Autonomous retry within the budget.
2. Divert or skip the object, continue with others.
3. Soft pause with operator notification, resume on acknowledgment.
4. Hard stop and safe state for safety events.

### Worked Example: Retry Controller

**Example**

The following Python implementation is a state-machine-style retry controller with a bounded budget, mode-specific actions, and modality fallback. It uses injected callables for motion and sensing so it can be tested without hardware. All parameters are illustrative.

```python
from dataclasses import dataclass, field
from enum import Enum, auto
from typing import Callable, List, Optional


class Outcome(Enum):
    SUCCESS = auto()
    MISS = auto()
    WEAK = auto()
    DOUBLE_PICK = auto()
    SLIP = auto()
    COLLISION = auto()
    DROP = auto()


class Action(Enum):
    RETRY_SAME = auto()
    RETRY_OFFSET = auto()
    NEXT_CANDIDATE = auto()
    SWITCH_MODALITY = auto()
    RESINGULATE = auto()
    REPLAN_AFTER_RESCAN = auto()
    DIVERT = auto()
    SAFE_STOP = auto()


@dataclass
class Grasp:
    modality: str            # "suction" or "finger"
    pose: tuple              # (x, y, z, rx, ry, rz)
    force_scale: float = 1.0
    speed_scale: float = 1.0


@dataclass
class RetryState:
    attempts: int = 0
    history: List[Outcome] = field(default_factory=list)


MAX_ATTEMPTS = 4

# Ordered recovery preferences per failure mode
POLICY = {
    Outcome.MISS:        [Action.RETRY_OFFSET, Action.NEXT_CANDIDATE, Action.SWITCH_MODALITY],
    Outcome.WEAK:        [Action.NEXT_CANDIDATE, Action.SWITCH_MODALITY],
    Outcome.DOUBLE_PICK: [Action.RESINGULATE, Action.NEXT_CANDIDATE],
    Outcome.SLIP:        [Action.RETRY_SAME, Action.SWITCH_MODALITY],   # RETRY_SAME adds force, slows down
    Outcome.COLLISION:   [Action.REPLAN_AFTER_RESCAN],
    Outcome.DROP:        [Action.SAFE_STOP],
}


def choose_action(outcome: Outcome, state: RetryState) -> Action:
    if outcome == Outcome.DROP or outcome == Outcome.COLLISION and state.attempts >= 2:
        return Action.SAFE_STOP
    if state.attempts >= MAX_ATTEMPTS:
        return Action.DIVERT
    options = POLICY.get(outcome, [Action.DIVERT])
    # Use the count of previous failures of this same type to move down the list
    same_count = sum(1 for h in state.history if h == outcome) - 1
    idx = min(max(same_count, 0), len(options) - 1)
    # If the same failure repeated past the end of the list, escalate
    if same_count >= len(options):
        return Action.DIVERT
    return options[idx]


def apply_action(action: Action, g: Grasp, ranked: List[Grasp]) -> Optional[Grasp]:
    if action == Action.RETRY_OFFSET:
        x, y, z, rx, ry, rz = g.pose
        return Grasp(g.modality, (x + 0.004, y, z, rx, ry, rz), g.force_scale, g.speed_scale)
    if action == Action.RETRY_SAME:
        return Grasp(g.modality, g.pose, min(g.force_scale * 1.25, 1.5), g.speed_scale * 0.7)
    if action == Action.NEXT_CANDIDATE:
        return ranked.pop(0) if ranked else None
    if action == Action.SWITCH_MODALITY:
        alt = [c for c in ranked if c.modality != g.modality]
        if alt:
            ranked.remove(alt[0])
            return alt[0]
        return None
    if action in (Action.RESINGULATE, Action.REPLAN_AFTER_RESCAN):
        return ranked.pop(0) if ranked else None   # assume rescan refreshed the ranking
    return None


def run_pick(first: Grasp, ranked: List[Grasp],
             execute: Callable[[Grasp], Outcome],
             on_recovery: Callable[[Action], None]) -> str:
    state = RetryState()
    g = first
    while True:
        outcome = execute(g)
        state.attempts += 1
        state.history.append(outcome)
        if outcome == Outcome.SUCCESS:
            return "SUCCESS"
        action = choose_action(outcome, state)
        if action == Action.SAFE_STOP:
            return "SAFE_STOP"
        if action == Action.DIVERT:
            return "DIVERT"
        on_recovery(action)
        nxt = apply_action(action, g, ranked)
        if nxt is None:
            return "DIVERT"
        g = nxt


if __name__ == "__main__":
    script = iter([Outcome.MISS, Outcome.WEAK, Outcome.SUCCESS])
    ranked = [Grasp("suction", (0.30, 0.10, 0.05, 0, 0, 0)),
              Grasp("finger",  (0.30, 0.10, 0.04, 0, 0, 0))]
    log = []
    result = run_pick(
        Grasp("suction", (0.30, 0.11, 0.05, 0, 0, 0)),
        ranked,
        execute=lambda g: next(script),
        on_recovery=lambda a: log.append(a.name),
    )
    print("Result  :", result)
    print("Actions :", log)
```

**Output**

```text
Result  : SUCCESS
Actions : ['RETRY_OFFSET', 'NEXT_CANDIDATE']
```

The first attempt misses, so the controller applies `RETRY_OFFSET` (the first entry for `MISS`). That attempt reports a weak seal, and the first entry for `WEAK` is `NEXT_CANDIDATE`, which pulls the next-ranked grasp. The third attempt succeeds. The operator-precedence expression in `choose_action` (`DROP or (COLLISION and attempts >= 2)`) is intentional: a drop always stops the cell, while a collision stops it only after repeated occurrences. This controller omits details a real cell needs, such as timeouts, scene refresh between attempts, and persistence of the history across objects.

### Recovery Flow

The following flowchart shows a typical control flow for one pick, from attempt to outcome:

```mermaid
flowchart TD
    A["Plan grasp and execute"] --> B["Engage and verify"]
    B --> C{"Grasp verified?"}
    C -- "Yes" --> D["Lift and monitor"]
    D --> E{"Hold stable during transfer?"}
    E -- "Yes" --> F["Place and confirm release"]
    F --> G{"Release and tool clear?"}
    G -- "Yes" --> H["Cycle complete"]
    G -- "No" --> I["Blow-off or wipe, re-check"]
    I --> G
    C -- "No" --> J["Classify failure"]
    E -- "No" --> K{"Dropped or slipping?"}
    K -- "Drop" --> L["Safe stop, locate object, log"]
    K -- "Slip" --> J
    J --> M{"Budget remaining and safe?"}
    M -- "Yes" --> N["Select recovery action"]
    N --> O["Modify grasp or scene"]
    O --> A
    M -- "No" --> P["Divert object or escalate to operator"]
    L --> P
```

### Recovery State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Plan: object available
    Plan --> Execute: grasp selected
    Execute --> Verify: contact made
    Verify --> Transfer: grasp OK
    Verify --> Diagnose: grasp failed
    Transfer --> Place: hold stable
    Transfer --> Diagnose: slip or drop detected
    Place --> Idle: release confirmed
    Place --> Diagnose: release or placement failed
    Diagnose --> Recover: budget remaining
    Diagnose --> Escalate: budget exhausted or unsafe
    Recover --> Plan: modified grasp or scene
    Escalate --> SafeState: safety event
    Escalate --> Idle: object diverted
    SafeState --> Idle: operator reset
```

### Specific Recovery Techniques

#### Suction Recovery

- **Pose offset along the surface.** Shifting the cup toward a flatter or less porous region often fixes a weak seal. Use the surface normal map to choose the direction.
- **Cup count and zoning.** Activate additional cups or a larger zone if the flat patch allows. Deactivate cups not fully covered by the object so they do not leak.
- **Vacuum dwell and ramp.** Allow more build-up time for leaky surfaces before lift. Use a staged lift (slow initial rise) to confirm the seal.
- **Approach compliance.** Lower approach speed and use bellows or Z-float to seat the cup, especially on tilted surfaces.
- **Blow-off for release.** A short positive-pressure pulse breaks residual vacuum on release. Tune the pulse so it does not push the part off its placement.
- **Recovery from contamination.** Wipe, clean, or change the cup when success rate trends down. A declining seal rate on one channel often indicates a worn or contaminated cup.

#### Finger Recovery

- **Regrasp at another width or feature.** Rotate the approach, or grasp a different pair of faces.
- **Force escalation within limits.** Increase grip force stepwise up to a cap that protects fragile parts.
- **Pad change or profile change.** A tool with alternative pad materials or stepped jaws can switch to a higher-friction or form-closed profile.
- **Slip response.** When a slip signal fires during transfer, reduce acceleration, increase force, or move to a safe location and regrasp.
- **Pre-shaping and opening.** Open the jaws to the expected width plus clearance before approach to avoid pushing the object.

#### Scene-Level Recovery

- **Rescan after every disturbance.** Objects shift after a failed attempt, so refresh perception before the next plan.
- **Nudge strategies.** A small push or tilt can expose a graspable surface, but must be planned against neighbors and fragile items.
- **Shake or vibration.** Useful to settle or separate items in a bin, at the cost of further disturbing the scene.
- **Tote or bin rotation, flip, or re-feed.** Present the contents again in a different arrangement.
- **Dropped item handling.** Use vision to find the item, decide if it is safe to retrieve autonomously, and otherwise flag a location for manual pickup.

#### Multi-Channel and Multi-Object Recovery

- Treat each channel independently. A partial success should proceed (place the good items), then retry only the failed channels in a later cycle.
- After a double pick in a multi-channel tool, identify the offending channel from per-channel vacuum or weight, and release only that item.
- Keep channel-level statistics so chronic failures localize to a specific cup or valve.

### Adaptive Retry and Learning

#### Per-Class Success Statistics

Maintain a Beta-Bernoulli estimate of success probability for each combination of modality $m$ and object class $c$:

$$\hat p_{m,c}=\frac{\alpha_{m,c}+s_{m,c}}{\alpha_{m,c}+\beta_{m,c}+s_{m,c}+f_{m,c}}$$

where $s$ and $f$ are observed successes and failures, and $\alpha,\beta$ are prior pseudo-counts. The planner uses $\hat p$ to reorder candidates and modalities, so a chronically failing choice is demoted automatically.

#### Bandit-Style Exploration

When several parameter settings (force, offset, speed) are plausible, a multi-armed bandit method (for example Thompson sampling) balances exploiting the best-known setting against exploring alternatives. Constrain exploration to safe parameter ranges, and avoid exploring on valuable or fragile items.

#### Failure Logging

Log each attempt with a structured record:

| Field | Purpose |
| --- | --- |
| Timestamp, cycle ID, object ID or class | Traceability |
| Grasp (modality, pose, parameters) | Reproducibility |
| Sensor traces (vacuum, force, jaw position) | Diagnosis and classifier training |
| Outcome label and failure mode | Statistics |
| Recovery action taken and its result | Policy evaluation |
| Scene snapshot reference | Root-cause analysis |

Keep raw trace windows around failures, since labeled failure traces are valuable training data. Respect storage limits by retaining full traces for failures and summaries for successes.

#### Learning-Based Recovery

[Inference] Some research and commercial systems use learned policies (reinforcement or imitation learning) to choose recovery actions such as nudges and re-grasps. They can handle complex clutter, but they are harder to validate, so pair them with hard safety limits and deterministic fallbacks.

### Motion and Dynamics Considerations

- **Retreat paths.** After a failed approach, retract along the approach axis or a known-safe path. A retry that re-plans through the same contact can repeat a collision.
- **Reduced speed on retry.** Slower approach and lift improve seal formation and reduce slip risk, at a time cost.
- **Acceleration limits from holding force.** After a weak-hold detection, reduce the permitted acceleration. For normal-loaded suction the vertical bound is approximately $a_{max}\le\dfrac{F_{hold}}{S\,m}-g$, where $S$ is the safety factor, and lateral limits are lower when friction carries the load.
- **Payload parameters.** After a modality or grasp change, update the robot's payload mass, COM, and inertia before the transfer move so the controller's dynamics model remains correct.
- **Containment of drops.** Plan transfer paths so a drop falls into a safe zone (over the source container or a catch tray), and prefer lower paths over people and equipment.

### Safe-State Handling and Safety

- **Loss of vacuum or grip.** Include protective hardware such as check valves, vacuum reservoirs, self-locking or spring-closed jaws, and mechanical retainers where a drop is hazardous.
- **Hazard-aware response.** A drop over a person or fragile equipment is a safety event. The response is a controlled stop rather than an automatic retry.
- **Protective stops.** A collision or force-limit violation should trigger the robot's protective stop, and the recovery logic should not automatically resume without a defined restart condition.
- **Functional safety.** Safety-related sensing and control of gripping, vacuum, and stop functions can be assessed under ISO 13849-1, and robot cell safety under ISO 10218. Collaborative operation guidance is in ISO/TS 15066. Standard editions and scope change over time, so verify the current versions for your application.
- **Do not bypass safeguards in recovery.** Automatic recovery must not reduce the safety level, for example by muting a light curtain or entering a guarded area. Manual intervention procedures need lock-out and tag-out or safe-reduced-speed modes as defined by the risk assessment.
- **Behavior disclaimer.** Detection thresholds, recovery effectiveness, and timing vary with hardware, materials, and cell conditions, so validate all logic on the actual system.

### Architecture for Recovery Logic

```mermaid
flowchart LR
    S["Sensors: vacuum, force, jaw, vision"] --> D["Detector: debounce and phase logic"]
    D --> C["Classifier: rules and learned models"]
    C --> P["Policy engine: budget, ordering, escalation"]
    P --> A["Action library: retry, regrasp, re-present, divert"]
    A --> M["Motion and tool controller"]
    M --> S
    C --> L["Logger: structured events and traces"]
    P --> L
    L --> U["Statistics and adaptive priors"]
    U --> P
    P --> X["Safety supervisor: stop and interlock handling"]
```

Design notes:

- Keep the **safety supervisor independent** from the retry policy, so a logic bug in recovery cannot suppress a stop.
- Make the **action library declarative** (actions with preconditions and effects), so new recovery behaviors can be added without rewriting the controller.
- Express the **policy as data** (tables or configuration) for auditability and site-specific tuning.
- Include a **simulation or replay mode** that feeds recorded traces into the detector and policy to test changes before deployment.
- Expose **rejection and escalation reasons** as explicit codes (for example `VAC_LEAK_PERSISTENT`, `DOUBLE_PICK_UNRESOLVED`, `RETRY_BUDGET_EXHAUSTED`) so operators can diagnose quickly.

### Metrics and Commissioning

**Metrics**

- First-pass success rate and overall success rate after recovery.
- Mean and tail attempts per successful pick.
- Recovery success rate by failure mode and by action.
- Mean time to recover and the throughput loss attributable to recovery.
- Escalation rate (diverts, operator calls) per thousand picks.
- Drop rate, double-pick rate, and false-alarm rate of the detector.

**Commissioning checklist**

1. Characterize sensor signatures for each failure mode by deliberate fault injection: blocked cups, removed objects, double items, wet or dusty surfaces, wrong parts.
2. Set detection thresholds and debounce windows from measured distributions, and confirm the false-alarm rate is acceptable.
3. Verify each recovery action in isolation, then in sequence, including the escalation and safe-state paths.
4. Test retry bounds by forcing persistent failures and confirming the cell escalates rather than looping.
5. Validate drop containment and hazard-zone response at maximum speed and payload.
6. Run a soak test at target rate and review the failure log to tune the policy.
7. Confirm that restart after a stop requires the defined operator action.

### Common Pitfalls

- Retrying unchanged. An identical retry on an identical scene repeats the failure. Vary pose, force, candidate, or modality.
- Skipping rescans. Failed attempts disturb the scene, so stale perception leads to repeated collisions or misses.
- Unbounded loops. Without attempt and time budgets, the cell can livelock on an unpickable object.
- Coarse detection. A single "gripper OK" signal hides which channel failed, and delays or misroutes recovery.
- Over-sensitive detectors. Noise-triggered failures waste cycles, so use debouncing and phase-aware thresholds.
- Ignoring correlated failures. Attempts on the same object are not independent, so budget estimates based on independence are optimistic.
- Forgetting payload updates after a regrasp or modality change, which degrades motion accuracy and holding-force margins.
- Letting recovery override safety. Recovery actions must stay within safety limits and never suppress stop conditions.
- No data capture. Without structured logs, the same failure modes persist and the planner cannot improve.
- Treating learned confidence as a guarantee. Keep explicit checks and bounded policies around learned components.

**Conclusion**

Grasp failure recovery turns isolated grasp errors into handled events. Reliable systems detect failures quickly with modality-specific sensing, diagnose them by phase and signature, and respond with actions that change something meaningful: pose, force, candidate, modality, or scene. A bounded, escalating retry policy prevents livelock and protects throughput, while an independent safety supervisor ensures that recovery never compromises safe operation. Structured logging and per-class statistics close the loop, allowing the planner to demote poor choices and improve over time.

**Related Topics**

- Vacuum and force sensing for grasp verification, and slip detection with tactile sensors
- Double-pick detection and sheet or stack separation methods
- Grasp quality metrics and ranked candidate generation for retry
- Suction versus finger selection logic and modality fallback
- Re-grasp planning, regrasp fixtures, and in-hand repositioning
- Bin-picking scene disturbance handling and re-presentation strategies
- Payload identification and per-cycle payload updates in robot controllers
- Reinforcement and imitation learning for recovery policies
- Functional safety for gripping, vacuum loss response, and drop-hazard mitigation
- Condition monitoring and predictive maintenance for cups, valves, and grippers