## Servo Loop Tuning


### Overview

Servo loop tuning is the process of selecting controller gains and filter parameters across the cascaded current, velocity, and position loops (introduced under Field-Oriented Control Basics, Closed-Loop Velocity and Torque Control, and Closed-Loop Position Control) to achieve stable, well-damped, and responsive closed-loop behavior for a specific motor, load, and mechanical coupling. This document consolidates the tuning principles referenced throughout prior servo-related topics into a systematic tuning methodology, covering sequential loop tuning order, standard tuning techniques, and the mechanical factors that most strongly influence achievable performance.

### Why Sequential, Inside-Out Tuning Is Required

**Key Points**

- As established under Field-Oriented Control Basics and reiterated under Closed-Loop Position Control and Closed-Loop Velocity and Torque Control, each outer loop's achievable bandwidth is fundamentally bounded by the bandwidth of the loop it commands: the position loop cannot respond faster than the velocity loop can deliver speed changes, and the velocity loop cannot respond faster than the current loop can deliver torque.
- Attempting to tune an outer loop before its inner loop is properly tuned produces misleading results, since any instability or sluggishness observed at the outer loop may actually originate from inadequate inner-loop performance rather than incorrect outer-loop gains — this is the core justification for the standard inside-out (current, then velocity, then position) tuning sequence used throughout the servo tuning process.
- Re-tuning an inner loop after outer loops have already been tuned generally requires re-tuning those outer loops as well, since their gains were selected based on the now-changed inner-loop dynamics — reinforcing the practical value of establishing each loop correctly before proceeding outward.

### Current Loop Tuning

**Key Points**

- The current loop is tuned first, using the motor's electrical parameters (winding resistance and inductance, per the $dq$-frame voltage equations introduced under Permanent Magnet Synchronous Motors) to compute or empirically adjust proportional and integral gains targeting the fastest stable current response the power stage and switching frequency can support.
- Many modern servo amplifiers automatically compute initial current loop gains from motor nameplate or auto-identified electrical parameters (per the auto-tuning and parameter identification discussion under Field-Oriented Control Basics), requiring minimal manual adjustment in most standard applications.
- Current loop bandwidth is generally the least load-dependent of the three loops, since it is governed primarily by fixed motor electrical parameters and switching frequency rather than by mechanical inertia or coupling characteristics — meaning current loop tuning, once established for a given motor/drive pairing, typically requires no further adjustment when load or mechanical configuration changes.

### Velocity Loop Tuning

**Key Points**

- With the current loop established, the velocity loop is tuned next, targeting a bandwidth substantially lower than the current loop (commonly 5–10× lower, per the bandwidth separation guideline introduced under Field-Oriented Control Basics) to avoid loop interaction.
- **Proportional gain** primarily determines velocity loop stiffness (how strongly the loop resists speed deviation under disturbance torque) and bandwidth; increasing it improves disturbance rejection and response speed up to the point where reduced stability margin produces oscillation or overshoot.
- **Integral gain** eliminates steady-state speed error under constant load torque (as noted under Closed-Loop Velocity and Torque Control) but, if set too aggressively relative to proportional gain, can introduce overshoot or oscillatory settling behavior following a disturbance or command change.
- **Velocity feedback filtering**: since velocity feedback is typically derived by differentiating position feedback (per Feedback Devices for Servo Control and Closed-Loop Velocity and Torque Control), some low-pass filtering is often necessary to suppress quantization noise, but excessive filtering introduces phase lag that reduces achievable stable gain and bandwidth — a direct trade-off requiring careful selection based on feedback device resolution and desired loop performance.
- **Load inertia ratio**: the ratio of reflected load inertia to motor rotor inertia is one of the most significant factors affecting achievable velocity loop gain and stability; higher inertia ratios generally require reduced gain to maintain adequate stability margin, and many servo amplifier auto-tuning routines specifically estimate this ratio as part of the tuning process.

### Diagram: Sequential Loop Tuning Order

```mermaid
flowchart LR
    A["Step 1: Current Loop<br/>Tune for fastest stable<br/>torque response"] --> B["Step 2: Velocity Loop<br/>Tune for 5-10x slower<br/>bandwidth than current loop"]
    B --> C["Step 3: Position Loop<br/>Tune for 5-10x slower<br/>bandwidth than velocity loop"]
    C --> D["Step 4: Feedforward Tuning<br/>Reduce following error<br/>without affecting stability"]
```

### Position Loop Tuning

**Key Points**

- With current and velocity loops established, the position loop is tuned last, again targeting a bandwidth 5–10× lower than the velocity loop, following the same bandwidth-separation logic applied at each preceding stage.
- Position proportional gain determines position loop stiffness and response speed; as discussed under Closed-Loop Position Control, this trades off against overshoot and settling time, with critically damped or slightly underdamped tuning typically targeted for a practical balance.
- Integral action at the position loop level is less universally applied than at the velocity loop level, since velocity loop integral action already addresses steady-state error under constant disturbance in many system architectures; when position-loop integral action is used, it requires particular care to avoid windup during large position steps or saturation conditions.

### Feedforward Gain Tuning

**Key Points**

- As introduced under Closed-Loop Position Control, velocity and acceleration feedforward terms reduce following error during dynamic motion by supplying much of the required control effort directly from the commanded trajectory rather than relying on feedback error alone.
- Feedforward gains are typically tuned after the feedback (P/PI/PID) gains at each loop level are established, since feedforward primarily improves tracking performance without directly affecting closed-loop stability — feedforward gain errors manifest as residual following error rather than instability, distinguishing feedforward tuning from the stability-sensitive feedback gain tuning at each loop level.
- Overly aggressive feedforward gain (exceeding the actual system's true inertia or velocity-related parameters) can itself introduce following error of the opposite sign or excite mechanical resonance, so feedforward tuning still requires empirical verification against actual measured following error rather than being set purely from nominal system parameters.

### Auto-Tuning Approaches

**Key Points**

- **Step/relay-based auto-tuning**: the drive commands a small test motion (a step or a relay-feedback oscillation) and analyzes the resulting response (rise time, overshoot, oscillation frequency) to compute gains via established tuning rules (e.g., Ziegler-Nichols-derived methods adapted for servo applications), providing a fast, largely automated starting point requiring minimal operator expertise.
- **Frequency response (chirp/sweep) auto-tuning**: the drive injects a swept-frequency test signal and measures the system's frequency response directly, identifying resonance frequencies (relevant to the mechanical resonance considerations discussed below) and computing gains to achieve a target bandwidth and phase margin — generally more thorough than simple step-response methods but requiring longer test time.
- **Adaptive/self-tuning drives**: some advanced servo amplifiers continuously monitor closed-loop performance during normal operation and incrementally adjust gains in response to detected load changes or performance degradation, reducing the need for periodic manual re-tuning in applications with varying load conditions.
- Auto-tuning results should generally be verified against the application's actual operating conditions (representative load, full range of motion, typical disturbance sources) rather than accepted purely from a no-load or reduced-range test condition, since tuning validity can be sensitive to exactly the load and range conditions under which the test was performed.

### Mechanical Resonance and Notch Filtering

**Key Points**

- Mechanical resonance in the motor-coupling-load system (arising from finite coupling stiffness, belt/pulley compliance, or structural flexibility in the driven mechanism) can limit achievable velocity or position loop gain, since attempting to tune through a resonant frequency risks exciting sustained oscillation — conceptually related to, but mechanically distinct from, the stepper motor resonance phenomenon discussed under Resonance, Damping, and Stall Conditions, here arising from coupling/load compliance rather than the motor's inherent magnetic step-to-step equilibrium behavior.
- **Notch filters**: a common mitigation technique, inserted into the velocity or current loop signal path to attenuate gain specifically at the identified mechanical resonance frequency, allowing higher overall loop gain (and thus better performance at other frequencies) than would otherwise be stable given the resonance.
- **Low-pass filtering**: general high-frequency attenuation applied to feedback or command signals to suppress noise and unmodeled high-frequency dynamics, though excessive low-pass filtering introduces phase lag that can itself limit achievable stable gain, requiring a balance similar to the velocity feedback filtering trade-off noted above.
- Frequency response auto-tuning (noted above) is particularly valuable for identifying mechanical resonance frequencies requiring notch filter placement, since these frequencies are not generally predictable from motor nameplate data alone and depend on the specific mechanical assembly.

### Diagram: Effect of Mechanical Resonance on Achievable Gain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<title>Loop Gain vs Frequency with Resonance and Notch Filter (svg_diagram)</title>
<line x1="40" y1="220" x2="470" y2="220" stroke="#333" stroke-width="1.5" />
<line x1="40" y1="220" x2="40" y2="30" stroke="#333" stroke-width="1.5" />
<text x="200" y="245" font-size="12" fill="#333">Frequency</text>
<text x="15" y="130" font-size="12" fill="#333" transform="rotate(-90 15 130)">Gain</text>
<path d="M 40 180 L 200 170 C 230 160, 250 60, 270 60 C 290 60, 310 160, 340 170 L 460 190" stroke="#c0392b" stroke-width="2.5" fill="none" stroke-dasharray="6,3" />
<text x="280" y="45" font-size="11" fill="#c0392b">Without notch filter (resonance peak)</text>
<path d="M 40 180 L 200 170 C 230 170, 250 210, 270 210 C 290 210, 310 170, 340 170 L 460 190" stroke="#2980b9" stroke-width="3" fill="none" />
<text x="330" y="225" font-size="11" fill="#2980b9">With notch filter applied</text>
</svg>

### Practical Tuning Workflow Summary

**Key Points**

- Confirm current loop performance (often pre-tuned automatically from motor parameters) before proceeding to velocity loop tuning.
- Tune velocity loop proportional gain first for desired stiffness/bandwidth, then add integral gain to eliminate steady-state error, verifying stability margin (absence of oscillation or excessive overshoot) at each step.
- Identify and address mechanical resonance via notch filtering before pushing velocity loop gain to its maximum achievable value, since resonance is often the binding constraint on achievable gain in real mechanical systems.
- Tune position loop proportional (and, if used, integral) gain for the desired settling time/overshoot balance, maintaining the 5–10× bandwidth separation from the already-tuned velocity loop.
- Add and tune velocity/acceleration feedforward gains last, verifying reduced following error during representative dynamic motion without introducing new instability or overshoot.
- Validate final tuning under representative load, full range of motion, and realistic disturbance conditions, since tuning performed only under idealized or no-load conditions may not generalize to actual operating conditions.

### Application Guidance

**Key Points**

- Use manufacturer-provided auto-tuning as a starting point for the majority of standard servo applications, reserving manual gain adjustment for fine-tuning specific performance characteristics (overshoot, settling time, following error) beyond what auto-tuning alone achieves.
- Prioritize frequency response (chirp/sweep) auto-tuning or dedicated resonance identification procedures in systems with known or suspected mechanical compliance (belt drives, long shafts, gearboxes with backlash), given the significant impact mechanical resonance can have on achievable gain and performance.
- Re-validate tuning whenever load inertia, mechanical coupling, or range of motion changes significantly, since gains tuned for one configuration may not remain stable or optimal under substantially different conditions.

**Related Topics**

- Field-Oriented Control Basics
- Closed-Loop Velocity and Torque Control
- Closed-Loop Position Control
- Servo Amplifiers and Drives
- Feedback Devices for Servo Control
- Resonance, Damping, and Stall Conditions
- PID Controller Tuning Methods