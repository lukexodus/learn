## Iterative Learning Control

### Overview

Iterative Learning Control (ILC) is a control technique designed for systems that repeat the same task or trajectory multiple times, using tracking error from previous iterations (trials/repetitions) to progressively refine the control input applied on subsequent iterations. Unlike feedback control, which reacts within a single trial, ILC learns across trials, converging toward near-perfect tracking of a repeated reference trajectory as the number of iterations increases.

### The Repetitive Task Setting

**Key Points:**

- ILC applies specifically to tasks that are repeated under (approximately) identical conditions — the same reference trajectory, over the same finite time duration, starting from the same initial condition each time
- Common application domains include robotic manipulators performing repetitive pick-and-place or assembly motions, CNC machining repeated cutting passes, and batch process control (e.g., chemical batch reactors run repeatedly with the same recipe)
- Unlike classical feedback control, which must react to disturbances and tracking error as they occur within a single execution, ILC exploits the fact that the *same* task will be repeated again, allowing errors observed on trial $k$ to inform improvements to trial $k+1$

```mermaid
flowchart LR
    A[Trial k: Apply input u_k, observe error e_k] --> B[Learning Update Law]
    B --> C[Compute improved input u_k+1]
    C --> D[Trial k+1: Apply u_k+1, observe error e_k+1]
    D --> B
```

### Basic ILC Update Law

The most fundamental ILC update law adjusts the input trajectory for the next trial based on the error observed on the current trial:

$$u_{k+1}(t) = u_k(t) + L \cdot e_k(t)$$

Where:

- $u_k(t)$ is the input signal applied during trial $k$ (as a function of time within the trial)
- $e_k(t) = y_{ref}(t) - y_k(t)$ is the tracking error observed during trial $k$
- $L$ is the learning gain (a scalar, or more generally a learning operator/filter)

**Key Points:**

- This is conceptually distinct from feedback control: the correction is computed and applied entirely between trials (offline, using the full recorded error trajectory from the previous trial), not in real-time reaction to error as it occurs
- Over successive trials, if the learning law is well-designed and the system satisfies certain convergence conditions, the tracking error $e_k(t)$ diminishes toward zero (or a small bound) as $k \to \infty$, for every point in time across the trial — this is often described as achieving perfect tracking "in the limit" of many repetitions

```mermaid
flowchart TD
    A[Reference Trajectory y_ref - t] --> B[Trial 1: Large tracking error]
    B --> C[Trial 2: Reduced tracking error]
    C --> D[Trial 3: Further reduced error]
    D --> E["... Trial k: Error converges toward zero"]
```

### Convergence Conditions

**Key Points:**

- Convergence of the ILC update law depends on the relationship between the learning gain $L$ and the plant's dynamics; a common sufficient condition for convergence (for simple linear systems) involves a contraction-mapping-style requirement on the combined effect of the plant dynamics and the learning gain
- For a simple linear time-invariant plant with input-output gain $P$, a commonly cited convergence condition for the basic update law is:

$$|1 - LP| < 1$$

This ensures the error dynamics across trials form a contraction, guaranteeing monotonic (or at least eventual) convergence toward zero tracking error.

- [Unverified] This simplified condition applies to basic scalar/SISO linear system analysis; for more complex systems (MIMO, nonlinear, or with significant model uncertainty), convergence analysis is correspondingly more involved and specific convergence guarantees depend on the particular ILC variant and system class under consideration.

### ILC Update Law Variants

**P-type (Proportional) ILC**

The basic form shown above: correction proportional to the observed error at each time instant.

**D-type (Derivative) ILC**

Uses the derivative (or difference) of the error trajectory rather than the error itself:

$$u_{k+1}(t) = u_k(t) + L \cdot \dot{e}_k(t)$$

**PD-type ILC**

Combines proportional and derivative terms, analogous to how PD feedback control combines proportional and derivative response to instantaneous error:

$$u_{k+1}(t) = u_k(t) + L_p \cdot e_k(t) + L_d \cdot \dot{e}_k(t)$$

**Key Points:**

- The choice among these variants affects convergence speed and robustness properties differently, in a manner loosely analogous to how P, PD, and PID feedback gains affect classical control loop behavior — though the analysis is trial-domain (across iterations) rather than time-domain (within a single trial)
- [Unverified] Selection of the specific ILC variant and its learning gain(s) for a given application is typically guided by the plant's specific frequency-domain characteristics and desired convergence rate; general recommendations without reference to a specific plant model would be overly broad.

### ILC vs. Classical Feedback Control

| Aspect | Feedback Control (e.g., PID) | Iterative Learning Control |
| --- | --- | --- |
| Correction timing | Real-time, within a single trial | Between trials, using full previous trial's error data |
| Requires task repetition | No | Yes — fundamentally relies on repeated execution of the same task |
| Handles novel/one-off disturbances | Yes, reacts within the trial | Poorly — ILC assumes repeatability; non-repeating disturbances are not learned away |
| Achievable tracking accuracy for repeated tasks | Limited by loop bandwidth/gain | Can achieve very high accuracy for the specific repeated trajectory, improving over trials |
| Requires plant model | Not necessarily (empirical tuning) | Convergence analysis benefits from at least an approximate plant model, though model-free ILC variants exist |

**Key Points:**

- ILC and feedback control are frequently combined rather than used as alternatives: a feedback controller handles real-time disturbance rejection and stability within each trial, while an ILC term learns and compensates for the *repeatable* component of tracking error across trials
- ILC's core limitation is its reliance on repeatability: disturbances or reference changes that are *not* consistent from trial to trial cannot be learned away by the ILC update law, and may even degrade ILC's learned correction if they occur inconsistently

```mermaid
flowchart TD
    A[Reference Trajectory] --> B[Feedforward: ILC-learned input u_k]
    A --> C[Feedback Controller - handles real-time/non-repeating disturbances]
    B --> D[Sum]
    C --> D
    D --> E[Plant]
    E --> F[Output y_k]
    F --> G[Compute error e_k = yref - yk]
    G --> H[ILC Update Law for next trial]
    H --> B
```

### Practical Applications

**Robotic Manipulators**

Repetitive pick-and-place, welding, or assembly tasks where the same trajectory is executed repeatedly; ILC can substantially reduce trajectory tracking error compared to feedback control alone, particularly for high-speed motions where feedback loop bandwidth limitations would otherwise cause significant tracking lag.

**CNC Machining**

Repeated cutting passes along the same tool path; ILC can compensate for repeatable dynamic effects (e.g., consistent servo lag or repeatable disturbances from the cutting process) to improve surface finish/precision over successive passes.

**Batch Process Control**

Chemical or manufacturing batch processes run repeatedly with the same recipe/profile; ILC can improve batch-to-batch consistency by learning from the tracking error of previous batches.

### Practical Example: Simplified P-type ILC Update

**Example:**

```python
# Simplified P-type ILC update across trials
def ilc_update(previous_input_trajectory, reference_trajectory, 
                observed_output_trajectory, learning_gain):
    """
    previous_input_trajectory: u_k(t), array over the trial's time steps
    reference_trajectory: y_ref(t), array over the trial's time steps
    observed_output_trajectory: y_k(t), array over the trial's time steps
    learning_gain: L, scalar learning gain
    """
    error_trajectory = reference_trajectory - observed_output_trajectory
    next_input_trajectory = previous_input_trajectory + learning_gain * error_trajectory
    return next_input_trajectory

# Executed once per completed trial, using the full recorded error
# trajectory from that trial to compute the input for the next trial
```

[Unverified] This pseudocode illustrates the conceptual P-type ILC update structure only; a deployed implementation requires careful learning gain selection based on convergence analysis for the specific plant, appropriate handling of trial-to-trial initial condition variation (a common source of practical ILC performance degradation if not addressed), and typically some form of low-pass filtering of the learned input to avoid amplifying high-frequency measurement noise across iterations.

### Common Pitfalls

- **Assuming ILC handles non-repeating disturbances**: ILC is fundamentally designed for the repeatable component of tracking error; applying it to tasks with significant trial-to-trial variability (in disturbances, initial conditions, or the reference itself) will not produce the expected convergence benefit and may degrade performance
- **Noise amplification across iterations**: Without appropriate filtering, ILC's iterative correction can inadvertently amplify high-frequency measurement noise present in the error signal over successive trials, since the update law directly incorporates the (possibly noisy) observed error
- **Neglecting initial condition variation**: Practical implementations often assume each trial starts from an identical initial state; real systems with some initial condition drift between trials can experience degraded ILC convergence if this is not explicitly addressed (e.g., via a reset mechanism or robustness margin in the learning gain)
- **Overly aggressive learning gain**: Choosing a learning gain without verifying the convergence condition (e.g., the contraction-mapping-style requirement for basic linear ILC) risks divergence rather than convergence across trials

### Related Topics

- Repetitive control (a related technique for continuously periodic, rather than trial-based, repeated disturbances)
- Feedforward control and its combination with feedback for tracking improvement
- System identification for ILC convergence analysis and gain selection
- Batch process control and pharmaceutical/chemical manufacturing applications
- Robotic trajectory tracking and high-speed repetitive motion control
- Adaptive control as a related but distinct learning-based control paradigm