## Data-Driven Control Methods

<syllabot_broad_topic/>

### Overview

Data-driven control encompasses control design approaches that construct a controller directly from measured input-output data, without requiring an explicit first-principles derivation of the plant's dynamic model. This spans a spectrum from techniques that identify a model from data and then apply model-based design (indirect data-driven control), to methods that bypass explicit modeling entirely and compute controller parameters directly from data (direct data-driven control).

### Motivation: Why Data-Driven Control?

**Key Points:**

- Many real-world plants are difficult or costly to model accurately from first principles (complex nonlinearities, unknown parameters, or systems too complex for tractable analytical derivation)
- Even when a physics-based model can be derived, its parameters (masses, friction coefficients, inertias) often require experimental identification anyway, motivating a fully data-driven approach in some cases
- Data-driven methods can adapt to systems where sufficient input-output data is available but the underlying physical mechanisms are poorly understood or impractical to model in detail

### Indirect vs. Direct Data-Driven Control

```mermaid
flowchart TD
    A[Measured Input-Output Data] --> B{Indirect or Direct?}
    B -->|Indirect| C[System Identification: Fit a Model]
    C --> D[Apply Classical Model-Based Control Design]
    B -->|Direct| E[Compute Controller Parameters Directly from Data]
    D --> F[Resulting Controller]
    E --> F
```

| Aspect | Indirect (Identify-then-Design) | Direct Data-Driven |
| --- | --- | --- |
| Intermediate model | Explicit model identified first | No explicit model constructed |
| Design approach | Classical control design applied to identified model | Controller parameters computed directly from data |
| Error sources | Model identification error, plus design error | Data-dependent estimation error only |
| Interpretability | Model provides physical insight | Often less interpretable |
| Common techniques | System identification (ARX, state-space identification) + PID/LQR/MPC design | Virtual Reference Feedback Tuning (VRFT), data-driven predictive control |

### System Identification (Indirect Approach)

System identification builds an explicit mathematical model of the plant from measured input-output data, which is then used with classical model-based control design methods.

**Common Model Structures:**

- **ARX (AutoRegressive with eXogenous input)**: $y(t) = a_1 y(t-1) + ... + a_n y(t-n) + b_1 u(t-1) + ... + b_m u(t-m) + e(t)$
- **State-space identification**: Estimates state-space matrices ($A$, $B$, $C$, $D$) directly from input-output data, often via subspace identification methods
- **Nonlinear model structures**: Neural networks, Gaussian processes, or nonlinear ARX variants for systems with significant nonlinearity (see neural network control approaches for the neural network case specifically)

```mermaid
flowchart LR
    A[Apply Test Input - e.g., PRBS signal] --> B[Record Output Response]
    B --> C[Fit Model Structure to Data]
    C --> D[Validate Model on Held-Out Data]
    D --> E[Use Model in Control Design]
```

**Key Points:**

- Input signal design matters significantly: a **Pseudo-Random Binary Sequence (PRBS)** or similar persistently-exciting input is commonly used to ensure the collected data adequately excites the system's dynamics across relevant frequencies, since a poorly chosen test input can leave parts of the dynamics unidentifiable
- Model validation on data separate from the identification (training) data is standard practice to check that the identified model generalizes, rather than merely fitting the specific identification dataset
- Once identified, the model can be used with any classical model-based design method: pole placement, LQR, MPC, etc.

### Direct Data-Driven Control

Rather than identifying an explicit model, direct methods compute controller parameters (e.g., PID gains, or a state-feedback control law) directly from the collected data, bypassing the intermediate modeling step.

**Virtual Reference Feedback Tuning (VRFT)**

A representative direct data-driven method: given a single input-output experiment on the real plant and a desired closed-loop reference model, VRFT computes controller parameters that make the closed-loop behavior approximate the reference model, using the collected data directly in an optimization (typically a least-squares fit) rather than an intermediate plant model.

```mermaid
flowchart TD
    A[Single Input-Output Experiment on Real Plant] --> B[Define Desired Reference Model - closed-loop behavior]
    B --> C[Compute Virtual Reference Signal from Data]
    C --> D[Least-Squares Fit Controller Parameters]
    D --> E[Resulting Controller - no explicit plant model used]
```

**Key Points:**

- VRFT-style methods can be attractive when only a single (or limited) experimental dataset is available and building a full identified model would be disproportionate effort relative to the control design task
- [Unverified] The achievable closed-loop performance and available theoretical guarantees for VRFT and related direct methods depend on the specific controller structure chosen (e.g., PID vs. more general parameterizations) and the richness of the available data; these details are more thoroughly treated in the dedicated data-driven control literature than can be fully captured in a general overview.

### Data-Driven Predictive Control (Willems' Fundamental Lemma-Based Methods)

A more recent direction in direct data-driven control uses raw trajectory data directly within a Model Predictive Control-style optimization, exploiting a result (Willems' fundamental lemma) showing that, under certain conditions, a sufficiently rich, finite input-output trajectory dataset can represent all possible system trajectories of a linear time-invariant system, without needing to first extract an explicit state-space model.

```mermaid
flowchart TD
    A[Collected Input-Output Trajectory Data] --> B[Construct Data-Based Trajectory Representation]
    B --> C[Formulate Predictive Control Optimization Directly on Data]
    C --> D[Solve for Optimal Control Sequence]
    D --> E[Apply First Control Input - Receding Horizon]
    E --> A
```

**Key Points:**

- This approach (sometimes referred to under names such as "Data-EnabLed Predictive Control" or similar terms in the literature) directly parallels classical Model Predictive Control's receding-horizon structure, but replaces the explicit state-space model with the raw data representation
- Requires the collected data to be "persistently exciting" of a sufficient order (a formal condition related to the richness of the input signal used during data collection) for the fundamental lemma's representation guarantee to hold
- [Unverified] This is a comparatively more recent and mathematically involved area within data-driven control; specific algorithmic variants, computational complexity considerations, and robustness properties in the presence of measurement noise are active topics in the ongoing control theory literature, and details should be verified against current, specific sources for particular application needs.

### Reinforcement Learning as Data-Driven Control

Reinforcement learning (see reinforcement learning for control) is itself a form of data-driven control — a model-free RL policy is derived entirely from interaction data (states, actions, rewards) without an explicit plant model, placing it conceptually within the direct data-driven control category, though RL is typically treated as a distinct topic area due to its distinct algorithmic tools (value functions, policy gradients) and its typical framing around reward maximization rather than tracking/regulation objectives.

### Comparison with Classical Model-Based Design

| Aspect | Classical Model-Based Design | Data-Driven Control |
| --- | --- | --- |
| Requires explicit plant model | Yes (from first principles or identification) | Not necessarily (direct methods bypass this) |
| Data requirements | Model parameters (from physics or identification experiments) | Rich, persistently-exciting input-output trajectory data |
| Design maturity/theory | Well-established (decades of control theory) | Growing rapidly; some methods (VRFT) well-established, others (data-driven predictive control) more recent |
| Handles nonlinearity/complexity | Requires nonlinear modeling techniques | Can potentially sidestep explicit nonlinear model derivation, depending on method |
| Interpretability | High (physical model provides insight) | Variable; direct methods generally offer less physical insight than an identified model |

### Practical Example: Simplified System Identification and Control Design Pipeline

**Example:**

```python
# Simplified conceptual indirect data-driven control pipeline
def identify_and_design_controller(input_data, output_data, model_order):
    """
    input_data, output_data: recorded experimental input-output sequences
    model_order: assumed order for the ARX model structure
    """
    # Step 1: Fit ARX model parameters via least-squares
    model_params = fit_arx_model(input_data, output_data, model_order)
    
    # Step 2: Validate model on held-out data (conceptual - separate dataset needed)
    validation_error = validate_model(model_params, held_out_input, held_out_output)
    
    # Step 3: Use identified model in classical control design (e.g., pole placement)
    controller_gains = design_controller_from_model(model_params)
    
    return controller_gains, validation_error
```

[Unverified] This pseudocode illustrates the conceptual indirect data-driven pipeline structure only; a real implementation requires careful test input design (e.g., PRBS signal generation) to ensure adequate excitation, appropriate model order selection (often via information criteria or cross-validation), and validation against data not used in identification — none of which are fully detailed in this simplified example.

### Common Pitfalls

- **Insufficiently exciting test data**: Input signals that do not adequately excite the system across relevant frequencies/operating conditions produce identified models (or direct controller parameters) that fail to capture important dynamics, degrading closed-loop performance in ways not apparent from the identification data alone
- **Overfitting to identification data**: Without validation on separate held-out data, an identified model or directly-computed controller may fit the specific identification dataset well while generalizing poorly to actual operating conditions
- **Ignoring measurement noise effects**: Both indirect and direct data-driven methods can be sensitive to measurement noise in the collected data; insufficient noise-handling (e.g., inadequate averaging, filtering, or robust estimation techniques) can bias identified models or directly-computed controller parameters
- **Assuming direct methods eliminate all modeling risk**: While direct data-driven control bypasses explicit model construction, it does not eliminate the underlying risk that the collected data inadequately represents the true system behavior across the full range of conditions the controller will encounter in deployment

### Related Topics

- System identification techniques (ARX, state-space, nonlinear model structures) in depth
- Model Predictive Control and its extension to data-driven predictive control formulations
- Reinforcement learning for control as a model-free data-driven paradigm
- Neural network control approaches for nonlinear data-driven modeling
- Persistent excitation conditions and experiment design for system identification
- Adaptive control as a related online, data-informed control paradigm