## Step Angle, Full-Step, and Half-Step Operation

### Overview

Step angle defines the fundamental angular resolution of a stepper motor, and the drive sequencing pattern applied to the stator phases determines whether the motor operates in full-step or half-step mode, each offering distinct trade-offs in resolution, torque, and smoothness. This document develops the step angle relationship established under Stepper Motor Types: PM, VR, and Hybrid in greater depth, covering the specific phase energization sequences for full-step and half-step drive.

### Step Angle Fundamentals

**Key Points**

- Step angle $\theta_{step}$ is the mechanical angle traveled by the rotor for each single step command, determined by rotor tooth/pole count and stator phase configuration, as introduced under Stepper Motor Types: PM, VR, and Hybrid.
- Steps per revolution is simply $360°/\theta_{step}$: a common 1.8° hybrid stepper yields 200 steps per revolution; a 7.5° PM stepper yields 48 steps per revolution.
- This step angle represents the motor's native (full-step) resolution; half-stepping and microstepping (covered separately) further subdivide this native resolution through specific drive techniques rather than any change to the motor's physical construction.

### Two-Phase Bipolar Stepper Winding Configuration

Most stepper motors used in precision applications are two-phase bipolar hybrid designs (per Stepper Motor Types: PM, VR, and Hybrid), with two windings (Phase A and Phase B) each capable of being energized in either current polarity via an H-bridge driver circuit per phase. This configuration underlies the standard full-step and half-step sequences described below.

### Full-Step Operation: Wave Drive (One Phase On)

**Key Points**

- Only one phase is energized at any instant, cycling through the sequence: Phase A+, Phase B+, Phase A−, Phase B−, then repeating.
- Each energization state produces a stable rotor equilibrium at the corresponding stator pole alignment, and switching between successive states advances the rotor by exactly one full step angle.
- Because only one phase carries current at any instant, wave drive produces the **lowest torque** of the standard full-step drive modes (typically ~70% of the torque achievable with two-phase-on drive, since only half the available winding is contributing torque-producing MMF at any instant) and is now rarely used in preference to two-phase-on drive, given the torque penalty for no offsetting benefit.

### Full-Step Operation: Two-Phase-On Drive

**Key Points**

- Both phases are energized simultaneously at every step, cycling through the sequence: (A+, B+), (A−, B+), (A−, B−), (A+, B−), then repeating.
- The rotor equilibrium position for each two-phase-energized state falls at the vector sum of the two individual phase MMFs, positioned angularly between the two individual single-phase equilibrium positions used in wave drive — importantly, this produces the **same step angle magnitude** as wave drive (i.e., full steps), simply at rotor positions offset by half a step relative to the wave-drive sequence.
- Provides higher torque than wave drive (approximately 1.4× greater, following from the vector sum of two simultaneously energized phases each contributing comparable MMF magnitude) and is the standard full-step drive mode used in practice.

### Diagram: Full-Step Sequences Compared

```mermaid
flowchart LR
    A["Wave Drive Sequence<br/>(one phase on)"] --> A1["Step 1: A+ only"]
    A1 --> A2["Step 2: B+ only"]
    A2 --> A3["Step 3: A- only"]
    A3 --> A4["Step 4: B- only"]
    A4 --> A1
    B["Two-Phase-On Sequence<br/>(both phases on)"] --> B1["Step 1: A+ B+"]
    B1 --> B2["Step 2: A- B+"]
    B2 --> B3["Step 3: A- B-"]
    B3 --> B4["Step 4: A+ B-"]
    B4 --> B1
```

### Half-Step Operation

**Key Points**

- Half-step drive interleaves the wave-drive (single-phase-on) and two-phase-on sequences, alternating between one-phase-energized and two-phase-energized states at each successive step: (A+), (A+, B+), (B+), (A−, B+), (A−), (A−, B−), (B−), (A+, B−), then repeating.
- Because the wave-drive and two-phase-on equilibrium positions are offset from each other by half a full-step angle (as noted above), interleaving them produces steps at half the angular spacing of either sequence alone — doubling the number of steps per revolution and halving the effective step angle (e.g., a 1.8° full-step hybrid motor achieves 0.9° effective resolution in half-step mode, yielding 400 steps per revolution).
- Torque during half-step operation is **not uniform** across the sequence: single-phase-on steps produce lower torque (matching wave-drive torque) while two-phase-on steps produce higher torque (matching two-phase-on drive torque), producing a torque variation once per half-step cycle that can manifest as audible or mechanically perceptible unevenness, particularly at low speed.
- Some stepper drivers address this torque non-uniformity by boosting current during the single-phase-on states (raising their torque contribution toward the two-phase-on level), producing a smoother, more uniform torque profile across the half-step sequence — a refinement sometimes marketed as improved or "balanced" half-stepping.

### Diagram: Half-Step Interleaved Sequence

```mermaid
flowchart LR
    S1["Step 1: A+<br/>(single phase, lower torque)"] --> S2["Step 2: A+ B+<br/>(two phase, higher torque)"]
    S2 --> S3["Step 3: B+<br/>(single phase, lower torque)"]
    S3 --> S4["Step 4: A- B+<br/>(two phase, higher torque)"]
    S4 --> S5["Step 5: A-<br/>(single phase, lower torque)"]
    S5 --> S6["..."]
```

### Comparison: Wave, Two-Phase-On, and Half-Step Drive

| Characteristic | Wave Drive (Full-Step) | Two-Phase-On (Full-Step) | Half-Step |
| --- | --- | --- | --- |
| Steps per revolution (1.8° motor example) | 200 | 200 | 400 |
| Effective step angle | Full (1.8°) | Full (1.8°) | Half (0.9°) |
| Relative torque | Lowest (~70% of two-phase-on) | Highest of the two full-step modes | Alternates between wave-drive and two-phase-on torque levels each step |
| Torque uniformity | Uniform (constant, but lower) | Uniform (constant, higher) | Non-uniform unless current-boosted on single-phase steps |
| Typical usage | Rarely used in practice | Standard default full-step mode | Common where finer resolution than full-step is needed without full microstepping electronics |

### Positional Accuracy Considerations

**Key Points**

- Both full-step and half-step operation rely on the rotor settling at the intended magnetic equilibrium position for each energization state; mechanical load, friction, and rotor inertia can cause transient overshoot or oscillation around the equilibrium before settling, particularly at higher step rates approaching the motor's resonance characteristics (a topic developed further under stepper torque-speed and resonance behavior).
- Because each step corresponds to a discrete, repeatable magnetic equilibrium rather than a continuously tracked position, open-loop step counting (without an encoder) can reliably track cumulative position over many steps provided the motor never loses synchronization (skips a step) due to excessive load, acceleration, or resonance effects — the fundamental basis of open-loop stepper positioning referenced under Stepper Motor Types: PM, VR, and Hybrid.
- Half-stepping's alternating torque profile means the weaker (single-phase-on) steps are more susceptible to step loss under load than the stronger (two-phase-on) steps, an additional practical consideration when selecting half-step drive for torque-margin-limited applications.

### Relationship to Microstepping

**Key Points**

- Full-step and half-step drive both energize phases at fixed, discrete current levels (on, off, or reversed polarity) with no intermediate current values; microstepping extends this same interleaving principle by proportioning current between simultaneously energized phases at many intermediate levels (rather than simply switching each phase fully on or off), synthesizing intermediate rotor equilibrium positions between the full-step or half-step positions.
- Half-step operation can be understood as the simplest, coarsest case of microstepping — a two-level subdivision (single-phase and two-phase states) rather than the many-level current proportioning used in true microstepping drives.

### Application Guidance

**Key Points**

- Use **two-phase-on full-step drive** as the standard default where the motor's native step resolution is adequate for the application and maximum torque per step is desired without additional drive complexity.
- Use **half-step drive** where finer resolution than full-step is needed and full microstepping drive electronics are unavailable or unnecessary, accepting the non-uniform torque profile unless current-boosted balanced half-stepping is available.
- Reserve **wave drive** for legacy or very simple drive circuits only, given its consistent torque disadvantage relative to two-phase-on drive at no compensating benefit.
- For applications demanding smooth motion and fine resolution beyond what half-step provides, proceed to full microstepping drive rather than attempting to further subdivide half-step timing alone.

**Related Topics**

- Stepper Motor Types: PM, VR, and Hybrid
- Stepper Motor Microstepping Techniques
- Stepper Motor Torque-Speed Characteristics and Resonance
- Open-Loop vs. Closed-Loop Stepper Positioning
- Stepper Driver H-Bridge Circuit Design