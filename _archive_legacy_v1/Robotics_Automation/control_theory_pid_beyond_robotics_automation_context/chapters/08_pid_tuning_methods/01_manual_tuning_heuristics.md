## Manual Tuning Heuristics

### Overview

Manual tuning refers to the practice of adjusting PID gains through direct observation of closed-loop response, without a formal plant model or automated tuning algorithm. Despite the existence of systematic methods (Ziegler-Nichols, relay feedback, model-based pole placement), manual tuning remains widely used in practice — particularly for commissioning, field adjustment, and situations where an accurate plant model is unavailable or a formal method's initial estimate needs refinement. This reference presents the standard heuristic procedure and the qualitative reasoning behind each adjustment step.

### Prerequisites and Setup

**Key Points**

- Manual tuning requires the ability to observe the closed-loop response in real time — a step response plot, oscilloscope trace, or logged sensor data with sufficient resolution to see rise time, overshoot, and settling behavior.
- Before tuning, verify basic sanity conditions: correct sensor scaling/units, correct sign of feedback (positive feedback due to a sign error will diverge immediately at any nonzero gain), and reasonable actuator saturation limits configured.
- Begin with all gains at conservative (small or zero) values: $K_p$ small, $K_i=0$, $K_d=0$. This avoids introducing multiple simultaneous effects that are difficult to disentangle when several gains are changed at once.

### The Classical Manual Tuning Procedure

**Key Points**

The standard sequence is: **tune $K_p$ first (with $K_i=K_d=0$), then add $K_d$ to control overshoot, then add $K_i$ to eliminate residual offset**, iterating as needed since the three gains interact (see Effect of Each PID Term on Transient Response).

### Step 1: Tune Proportional Gain

**Procedure**

1. With $K_i=K_d=0$, apply a step reference and observe the response.
2. Gradually increase $K_p$ from a small initial value.
3. Watch for: increasing responsiveness (shorter rise time) accompanied by increasing oscillation as $K_p$ grows (see Proportional Control and Its Limitations for the underlying mechanism).
4. Continue increasing $K_p$ until the response exhibits **sustained oscillation** (undamped, constant-amplitude cycling) — this identifies the **ultimate gain** $K_u$, the proportional gain at which the closed-loop system sits exactly at the stability boundary.
5. Back off from $K_u$ to a fraction that gives a reasonably fast but acceptably damped response — a common starting heuristic is roughly $K_p\approx0.5K_u$, though the appropriate fraction depends on the specific overshoot/speed tradeoff desired [Inference — this fraction is a widely used rule-of-thumb starting point, closely related to (though distinct from) the formal Ziegler-Nichols ultimate-gain method, and is not a universally optimal value for all plants].

**Key Points**

- Observing $K_u$ directly on real hardware carries risk: pushing gain to the point of sustained oscillation can stress mechanical components or trigger safety limits, particularly in robotic actuators. This step is sometimes performed cautiously in small increments with an operator ready to reduce gain immediately, or substituted with a **relay feedback test** (see PID Tuning Methods: Ziegler-Nichols and Relay Feedback) for a safer automated equivalent.

### Step 2: Add Derivative Gain to Reduce Overshoot

**Procedure**

1. With $K_p$ set from Step 1 (at a value below $K_u$ but still showing some overshoot/oscillation), begin increasing $K_d$ from zero.
2. Observe reduced overshoot and faster damping of oscillation as $K_d$ increases (see Derivative Control and Damping Improvement).
3. Increase $K_d$ until overshoot reaches an acceptable level, watching for two failure signs: **excessive derivative noise** (visible high-frequency chatter in the control signal or audible actuator buzz) and **overdamping** (the response becomes sluggish, rise time increases noticeably).
4. Because adding damping via $K_d$ recovers some stability margin, it is often possible to **return to Step 1 and increase $K_p$ further** now that $K_d$ compensates for the reduced damping — this iterative back-and-forth between $K_p$ and $K_d$ is a normal part of manual tuning.

**Key Points**

- If derivative noise is problematic before acceptable damping is reached, this signals either that the derivative filter cutoff needs adjustment (see Derivative Control and Damping Improvement) or that sensor noise is too high for aggressive derivative action on this signal — in which case relying more on inherent mechanical damping or reducing $K_p$ instead may be more practical than pushing $K_d$ further.

### Step 3: Add Integral Gain to Eliminate Steady-State Error

**Procedure**

1. With $K_p$ and $K_d$ set from Steps 1–2, observe the steady-state error remaining after the transient settles (see Proportional Control and Its Limitations, Limitation 1).
2. Begin increasing $K_i$ from zero, in small increments.
3. Observe the steady-state error shrinking toward zero as $K_i$ increases.
4. Watch for the onset of a slow oscillatory mode ("hunting") — a low-frequency ringing that appears even though the initial transient looked well-damped from Steps 1–2 (see Integral Control and Elimination of Steady-State Error and Effect of Each PID Term on Transient Response).
5. Choose the smallest $K_i$ that eliminates steady-state error within an acceptable settling time, backing off if hunting becomes visible.

**Key Points**

- A common practical guideline: increase $K_i$ only until the steady-state error is acceptably small **and** no visible slow oscillation appears — do not continue increasing $K_i$ "for good measure" once offset is eliminated, since excess integral gain primarily adds risk (windup, hunting) without further benefit.
- If actuator saturation is a realistic operating condition, anti-windup logic (see Integral Windup and Its Consequences) should be implemented and verified during this step, not added as an afterthought — windup symptoms can otherwise be mistaken for a simple "too much $K_i$" tuning problem.

```mermaid
flowchart TD
    A["Start: Kp small, Ki=0, Kd=0"] --> B["Increase Kp until sustained oscillation (Ku) observed"]
    B --> C["Back off Kp to fraction of Ku (e.g. ~0.5*Ku)"]
    C --> D["Increase Kd to reduce overshoot/damp oscillation"]
    D --> E{"Derivative noise or overdamping?"}
    E -->|"Yes"| F["Reduce Kd or adjust derivative filter"]
    E -->|"No, acceptable"| G["Optionally revisit Kp now that damping improved"]
    F --> G
    G --> H["Increase Ki to eliminate steady-state error"]
    H --> I{"Slow oscillation (hunting) appears?"}
    I -->|"Yes"| J["Reduce Ki; verify anti-windup if actuator saturates"]
    I -->|"No, error eliminated acceptably"| K["Tuning complete; validate across operating range"]
    J --> K
```

### Qualitative Symptom-to-Adjustment Reference

| Observed Symptom | Likely Cause | Typical Adjustment |
| --- | --- | --- |
| Slow response, large steady-state error | $K_p$ too low | Increase $K_p$ |
| Fast response but excessive overshoot/ringing | $K_p$ too high relative to damping | Decrease $K_p$ or increase $K_d$ |
| High-frequency chatter in control signal | $K_d$ too high, or sensor noise excessive | Decrease $K_d$ or add/tighten derivative filter |
| Sluggish, overdamped response | $K_d$ too high | Decrease $K_d$ |
| Persistent nonzero steady-state error | $K_i$ too low (or zero) | Increase $K_i$ (verify plant/loop Type) |
| Slow oscillation developing over several cycles | $K_i$ too high relative to $K_p$/$K_d$ | Decrease $K_i$ |
| Large overshoot only after actuator briefly saturates | Integral windup | Add/verify anti-windup logic |

[Inference] This table reflects commonly cited diagnostic heuristics in the practical control-tuning literature; real systems can exhibit overlapping or ambiguous symptoms (e.g., sensor noise can be mistaken for excessive $K_d$), and correctly attributing a symptom to its root cause often requires isolating one gain change at a time as described in the procedure above.

### Practical Tuning Considerations

**Key Points**

- **Change one gain at a time** wherever possible — simultaneous changes to multiple gains make it difficult to attribute an observed change in behavior to a specific cause, extending the overall tuning effort.
- **Test across the operating range**, not just at a single setpoint or load condition — gains tuned for one operating point (e.g., an unloaded robotic arm) may be poorly matched at another (e.g., the same arm carrying a payload), particularly for plants with significant nonlinearity or load-dependent dynamics.
- **Document the tuning history** (which gains were tried, what symptoms resulted) — this is especially valuable when tuning is revisited later or performed by a different engineer, and helps avoid re-exploring already-rejected gain combinations.
- Manual tuning is inherently more time-consuming and less repeatable than systematic methods, but remains valuable as a **refinement step** after an initial estimate from a formal method (Ziegler-Nichols, relay feedback, or model-based design), and as the practical fallback when no reliable plant model is available for formal tuning.

### Practical Considerations for Robotics

**Key Points**

- For robotic joints, manual tuning is often performed with the joint unloaded first (establishing baseline gains), then re-validated under representative payload/load conditions, since inertia and gravity loading directly affect the achievable $K_u$ and the resulting gain choices.
- Safety limits (software position/velocity/torque limits) should be conservatively configured *before* beginning the $K_u$-search step (Step 1), since deliberately pushing toward the stability boundary carries inherent risk of large-amplitude oscillation on physical hardware.
- Behavior observed during manual tuning on a test bench or simulation may not fully transfer to the deployed system if friction, backlash, or structural compliance differ between the test and deployment configurations (behavior may vary depending on how representative the tuning setup is of final deployment conditions).

**Conclusion**: Manual tuning heuristics — proportional gain to the oscillation boundary, then derivative to restore damping, then integral to eliminate offset — provide a practical, model-free procedure for arriving at reasonable PID gains through direct observation. While more labor-intensive and less systematic than formal methods, the underlying symptom-diagnosis logic (which gain to blame for which observed misbehavior) remains foundational even when formal tuning methods are used, since their initial estimates are frequently refined using exactly this manual diagnostic reasoning.

**Related Topics**

- PID Tuning Methods: Ziegler-Nichols Ultimate Gain and Reaction Curve Methods
- Relay Feedback Auto-Tuning
- Effect of Each PID Term on Transient Response
- Integral Windup and Anti-Windup Verification During Tuning
- Model-Based Pole Placement and Optimization-Based Tuning