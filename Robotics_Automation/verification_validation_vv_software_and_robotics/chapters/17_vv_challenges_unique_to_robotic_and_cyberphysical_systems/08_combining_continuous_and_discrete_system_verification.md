## Combining Continuous and Discrete System Verification


### Overview

Robotic and cyber-physical systems characteristically combine **continuous dynamics** (physical quantities such as position, velocity, and force evolving according to differential equations) with **discrete logic** (mode switches, decision states, and software control flow governed by discrete events). This combination — formally termed a **hybrid system** — creates a Verification & Validation (V&V) challenge distinct from verifying either aspect alone, because the two domains use fundamentally different mathematical tools, and correctness properties often depend on their interaction rather than either domain in isolation.

### The Hybrid System Model

A hybrid system is typically modeled as a set of discrete **modes** (or locations), each governing a continuous dynamic behavior, with discrete **transitions** between modes triggered by conditions on the continuous state (guards) and potentially causing instantaneous changes to the continuous state (resets).

```mermaid
flowchart TD
    M1["Mode: Free Flight - Continuous Dynamics: Projectile Motion"] -->|Guard: Height = 0 - Ground Contact| M2["Mode: Ground Contact - Continuous Dynamics: Bounce Impulse"]
    M2 -->|Guard: Velocity > Threshold| M1
    M2 -->|Guard: Velocity <= Threshold| M3["Mode: At Rest - Continuous Dynamics: Static"]
```

**Key Points**

- Within each discrete mode, the system's behavior is governed by continuous dynamics (typically differential equations); the discrete mode determines *which* continuous dynamics apply at a given time.
- Transitions between modes occur when a **guard condition** on the continuous state becomes true (e.g., "height reaches zero"), and may apply a **reset** that instantaneously changes continuous state values (e.g., velocity reversing and attenuating upon a bounce).
- This structure applies directly to robot control architectures: a robot's discrete "mode" (e.g., Idle, Navigating, Avoiding, Fault, in a finite state machine) determines which continuous control law is active, and mode transitions are triggered by conditions on continuous sensor readings.

### Why Continuous and Discrete Verification Cannot Be Fully Separated

**Discrete Logic Verification Alone Is Insufficient**

Verifying only the discrete mode-transition logic (e.g., via model checking a finite state machine) can confirm properties like "the Fault mode is reachable from every other mode," but cannot by itself confirm that the continuous dynamics active within each mode actually behave safely — a state machine can be logically correct while the underlying continuous control law is unstable or violates a physical safety margin.

**Continuous Control Verification Alone Is Insufficient**

Verifying only the continuous control law within a single mode (e.g., via classical control-theoretic stability analysis) does not confirm the discrete switching logic behaves correctly — a well-designed, provably stable controller for a single mode says nothing about whether the system switches into or out of that mode at the correct time, or whether transient behavior immediately following a mode switch remains within safe bounds.

**Switching-Induced Instability**

[Inference] A commonly cited hybrid-system hazard is that individually stable continuous dynamics in each of two modes can combine, under sufficiently frequent or poorly-timed switching between them, to produce an overall unstable trajectory — a phenomenon not predictable from analyzing either mode's stability in isolation, and specifically motivating combined continuous-discrete analysis rather than separate verification of each domain.

```mermaid
flowchart LR
    STABLE1["Mode A Dynamics - Individually Stable"] --> SWITCH["Switching Logic"]
    STABLE2["Mode B Dynamics - Individually Stable"] --> SWITCH
    SWITCH -->|Poorly Timed / Frequent Switching| UNSTABLE["Combined Trajectory - Potentially Unstable"]
    SWITCH -->|Well-Designed Switching| SAFE["Combined Trajectory - Stable"]
```

### Formal Hybrid System Verification Approaches

**Hybrid Automata**

A formal modeling framework representing the system as a finite set of discrete modes, each with an associated continuous dynamic (typically a differential equation or inclusion), connected by guarded, reset-bearing transitions — the standard mathematical object underlying most formal hybrid-system verification techniques.

**Reachability Analysis**

Computes (or conservatively over-approximates) the set of continuous states reachable by the hybrid system over time, across all possible mode-switching sequences, to verify that an unsafe region of the continuous state space is never entered. [Unverified] Exact reachability computation is generally undecidable for hybrid automata with nontrivial continuous dynamics, so practical tools typically compute conservative over-approximations of the reachable set — meaning a tool reporting "safe" provides a genuine guarantee, while a tool reporting "potentially unsafe" may include false positives introduced by the approximation, a distinction that should be understood when interpreting reachability analysis results.

**Hybrid Model Checking**

Extends discrete model checking to hybrid automata, verifying temporal-logic safety properties (e.g., "the system's continuous state never enters the unsafe region while in the Navigating mode") across the combined discrete-continuous state space, subject to the same decidability and scalability caveats as reachability analysis for nontrivial continuous dynamics.

**Barrier Certificates and Lyapunov-Based Methods**

Analytical techniques that construct a mathematical function (a barrier certificate or a mode-dependent Lyapunov function) proving that the system's continuous trajectory cannot cross into an unsafe region, or that overall stability is maintained across mode switches, without requiring exhaustive state-space exploration — applicable where such a certificate can be constructed, which is not guaranteed for arbitrary system dynamics.

### Practical (Non-Exhaustive) Verification Strategies

Because fully formal hybrid verification is often intractable for real-world robot complexity, practical V&V typically combines formal analysis (where feasible, often on a simplified or abstracted model) with empirical testing targeted specifically at the discrete-continuous interaction:

**Mode-Transition Boundary Testing**

Deliberately test system behavior with the continuous state initialized at, or driven toward, the exact boundary conditions that trigger a discrete mode transition — since transition boundaries are where discrete-continuous interaction effects are most likely to surface, as opposed to testing only well within a single mode's stable interior.

**Transient Response Testing Across Switches**

Explicitly measure and bound the continuous system's transient behavior (overshoot, settling time, peak deviation) immediately following each possible discrete mode transition, since a control law that is well-behaved in steady state within a mode may exhibit problematic transients specifically at the switching instant.

**Chattering Detection**

Test for **chattering** — rapid, repeated switching between two or more modes near a guard boundary, often caused by sensor noise near the switching threshold — since chattering can itself degrade or destabilize control performance even if each individual mode's dynamics are well-behaved; mitigations such as hysteresis in the guard condition are a common design response requiring their own verification.

**Simulation-Based Hybrid Trajectory Testing**

Simulate the combined hybrid system across a range of initial conditions and disturbance scenarios, systematically exercising different mode-switching sequences rather than only a single nominal trajectory, to empirically characterize behavior the formal methods above may not tractably cover.

### V&V Strategy Comparison

| Approach | Strength | Limitation |
| --- | --- | --- |
| Discrete-only verification (model checking a mode graph) | Exhaustively verifies transition logic properties | Blind to continuous dynamics' actual safety within each mode |
| Continuous-only verification (control-theoretic stability analysis) | Rigorous stability guarantees within a single mode | Blind to switching-induced instability and transition-timing errors |
| Hybrid reachability/model checking | Directly verifies combined discrete-continuous safety properties | Often computationally intractable or requires conservative approximation for complex dynamics |
| Barrier certificates/Lyapunov methods | Analytical, scalable proof of safety/stability where applicable | Constructing a valid certificate is not always possible for arbitrary dynamics |
| Mode-transition boundary and transient testing | Practical, targets the highest-risk interaction points empirically | Not exhaustive; can miss untested transition scenarios |

**Conclusion**

Verifying a robotic system's continuous dynamics and discrete logic as separate, independent concerns misses precisely the class of hazards that arise from their interaction — switching-induced instability, boundary-triggered transients, and chattering among them. Rigorous V&V for hybrid systems therefore requires explicit attention to the discrete-continuous interface: formal hybrid-system analysis where computationally tractable, complemented by targeted empirical testing specifically focused on mode-transition boundaries and post-switch transient behavior, rather than treating separately-verified discrete logic and separately-verified continuous control as sufficient evidence of combined system safety.

**Next Steps**

- Hybrid Automata Modeling for Robotic Control Systems
- Reachability Analysis Tools and Conservative Approximation Techniques
- Barrier Certificate and Lyapunov-Based Hybrid Stability Proofs
- Chattering Detection and Hysteresis-Based Mitigation Design
- Transient Response Characterization Across Discrete Mode Switches