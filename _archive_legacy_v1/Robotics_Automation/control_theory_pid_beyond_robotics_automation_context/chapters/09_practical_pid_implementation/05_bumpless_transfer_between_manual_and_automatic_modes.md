## Bumpless Transfer Between Manual and Automatic Modes

### Overview

Bumpless transfer refers to the practice of switching a control loop between manual (operator-driven) and automatic (PID feedback) control modes — or between different automatic controllers/gain sets — without introducing a sudden, discontinuous jump in the control output. Such a "bump" can cause abrupt actuator motion, mechanical stress, or process disturbance, making bumpless transfer a standard requirement in industrial process control and a relevant consideration in robotics wherever mode switching (manual jog, autonomous control, gain re-tuning) occurs during operation.

### The Core Problem: Discontinuity at Mode Switch

**Key Points**

- In **manual mode**, an operator (or a higher-level supervisory system) directly commands the actuator output $u_{manual}(t)$, with the PID controller's internal state (particularly the integral accumulator) potentially becoming stale or inconsistent with the actual applied output.
- If the controller then switches to **automatic mode** without adjustment, the PID's computed output $u_{ideal}(t)=K_pe(t)+I(t)+D(t)$ may differ substantially from the last manually-applied value $u_{manual}$, producing an instantaneous step discontinuity in the commanded output at the moment of transfer.
- This discontinuity can cause a sudden actuator jump — undesirable in most applications and potentially hazardous in robotics (sudden joint motion) or process control (sudden valve position change) contexts.

### Bumpless Transfer from Manual to Automatic

**Procedure**

The standard technique **initializes the integral accumulator** at the moment of transfer such that the automatic controller's computed output exactly matches the last manual output:

$$I_{init}=u_{manual}-K_pe(t_{switch})-D(t_{switch})$$

so that immediately after switching:

$$u_{ideal}(t_{switch})=K_pe(t_{switch})+I_{init}+D(t_{switch})=u_{manual}$$

**Example**

Pseudocode for the transfer moment:



```
// While in manual mode, continuously track what automatic would compute:
e = setpoint - measurement
D = compute_derivative_on_measurement(measurement)
// At the instant of switching to automatic:
I_init = u_manual - Kp*e - D
I = I_init
mode = AUTOMATIC
// From this point forward, standard automatic PID computation proceeds,
// now starting from a consistent integral state
```

**Output**: At the exact instant of transfer, $u_{ideal}=u_{manual}$ exactly — no discontinuity. As time progresses under automatic control, the integral term evolves normally from this initialized value, and the output smoothly transitions into standard closed-loop behavior.

**Key Points**

- This requires the controller to **continuously compute** what the automatic output *would be* even while operating in manual mode (i.e., continuously evaluating $e(t)$, $D(t)$, and tracking what $I$ would need to be) — this is sometimes called "tracking mode" for the automatic controller's internal state while manual control is active.
- Without this continuous background tracking, the transfer calculation would need to be done reactively at the moment of switching, which is more error-prone and can still introduce a small transient if not computed carefully.

```mermaid
flowchart TD
    A["Manual mode: operator sets u_manual directly"] --> B["Controller continuously tracks e(t), D(t) in background"]
    B --> C["Continuously compute what I would need to be for u_ideal = u_manual"]
    C --> D{"Operator requests switch to automatic?"}
    D -->|"No"| B
    D -->|"Yes"| E["Initialize I = tracked value at switch instant"]
    E --> F["u_ideal(switch) = Kp*e + I_init + D = u_manual exactly"]
    F --> G["Automatic mode proceeds normally from this consistent state"]
```

### Bumpless Transfer from Automatic to Manual

**Key Points**

- The reverse transfer (automatic to manual) is generally simpler: the operator typically begins manual control from whatever the last automatic output value was, so the manual command can be initialized to match $u_{ideal}$ at the moment of switch, and the operator then adjusts from there.
- Some implementations provide an explicit "manual output tracks automatic output" behavior immediately before the switch, so the operator sees and can smoothly take over from the current automatic value rather than an arbitrary starting point.

### Relationship to Anti-Windup (Back-Calculation)

**Key Points**

- The back-calculation anti-windup technique (see Anti-Windup Techniques: Clamping, Back-Calculation) uses a structurally similar mechanism — continuously correcting the integral state toward consistency with the actual applied output — to handle actuator saturation.
- Bumpless transfer can be viewed as a related, more general application of the same underlying principle: keeping the integral accumulator consistent with whatever output is actually being applied to the plant, whether that inconsistency arises from actuator saturation (anti-windup's concern) or from a mode switch/manual override (bumpless transfer's concern).
- Some controller implementations unify both concerns into a single "tracking" mechanism, where the integral state is continuously driven toward consistency with the actual applied output regardless of whether the discrepancy comes from saturation or manual override [Inference — this unified implementation approach is a common architectural pattern in industrial controller design, though specific implementations vary and not all separate the two concerns identically].

### Bumpless Gain Changes (Online Re-Tuning)

**Key Points**

- A related scenario: changing PID gains ($K_p$, $K_i$, or $K_d$) while the controller is actively running in automatic mode — for instance, during online re-tuning or when switching between pre-configured gain sets for different operating regimes (gain scheduling).
- A naive gain change can produce a discontinuity if, for example, the integral term's *equivalent contribution* changes abruptly due to how the gain change interacts with the stored accumulator value (particularly relevant if gains are stored/applied in time-constant form, $T_i=K_p/K_i$, where changing $K_p$ alone implicitly changes the effective $K_i$).
- Bumpless gain-switching techniques generally involve recomputing or rescaling the integral accumulator at the moment of the gain change so that the controller's total output $u_{ideal}$ remains continuous despite the new gain values taking effect — the specific rescaling calculation depends on the controller's exact parametrization (parallel vs. ISA/time-constant form, see The Complete PID Control Law) [Inference — the exact rescaling approach depends on the specific gain parametrization and controller architecture in use, and is not identical across all implementations].

### Practical Implementation Considerations

**Key Points**

- Implementing bumpless transfer requires the controller architecture to support **continuous background computation** of the "would-be" automatic state even while not actively controlling the plant — this has a modest but real computational cost that must be budgeted in resource-constrained embedded implementations.
- The transfer logic must be carefully tested across realistic switching scenarios (switching during a transient, switching during steady-state, switching during actuator saturation) since edge cases can interact in ways not obvious from the basic transfer calculation alone.
- Many industrial PID controller function blocks and commercial motion controllers provide built-in bumpless transfer support as a standard, configurable feature — verifying that this feature is correctly enabled and configured (particularly the mode-tracking/background computation aspect) is important rather than assuming it is automatically active [Unverified — specific bumpless-transfer feature availability, naming, and default configuration vary across different vendors' controller products and firmware versions].

### Practical Considerations for Robotics

**Key Points**

- Robotic systems frequently switch between manual **jog/teach modes** (direct operator control, common during setup, calibration, or maintenance) and **automatic trajectory-following modes** — bumpless transfer is directly relevant here to avoid a sudden joint motion jump when switching a robotic joint controller from manual jogging back to automatic position control.
- **Safety implication**: an un-bumped transfer that produces a sudden actuator command jump is a genuine safety concern in robotics, particularly in collaborative or human-proximate robotic applications, where unexpected sudden motion could pose a hazard — this elevates bumpless transfer from a mere quality-of-control concern to a safety-relevant implementation requirement in such contexts.
- Robotic systems with **gain scheduling** (different PID gains for different configurations, payloads, or motion regimes) should apply bumpless gain-switching logic when transitioning between scheduled gain sets during continuous operation, to avoid discontinuous control commands at the switching boundary — this is a direct application of the bumpless gain-change considerations discussed above.

**Conclusion**: Bumpless transfer addresses the practical reality that control systems rarely operate in a single fixed mode throughout their operational life — manual override, mode switching, and online re-tuning are common operational needs, and each introduces the risk of a discontinuous control output unless the controller's internal state (particularly the integral accumulator) is deliberately kept consistent with whatever output is actually being applied. The core technique — continuously tracking what the "other" mode's state would need to be, and initializing accordingly at the moment of transfer — parallels the back-calculation anti-windup mechanism and represents a standard, expected feature in any production-quality PID controller implementation, with particular safety relevance in robotics applications involving human-proximate operation.

**Related Topics**

- Anti-Windup Techniques: Clamping, Back-Calculation (Related Tracking Mechanism)
- Gain Scheduling for Multi-Regime Operating Conditions
- Discrete-Time PID Implementation and State Management
- Safety-Critical Considerations in Collaborative Robotics Control
- Manual/Teach Modes and Operator Override in Robotic Motion Control