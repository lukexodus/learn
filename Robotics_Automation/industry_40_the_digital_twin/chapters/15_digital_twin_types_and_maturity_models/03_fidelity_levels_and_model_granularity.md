## Fidelity Levels and Model Granularity


### Overview

Fidelity and granularity describe orthogonal but frequently conflated dimensions of Digital Twin design: **fidelity** refers to how accurately a model represents the true behavior of the physical system, while **granularity** refers to the resolution at which the system is decomposed and modeled (spatial, temporal, or component-wise). Selecting the correct fidelity/granularity level for a given use case — rather than defaulting to "as high as possible" — is one of the most consequential architecture decisions in twin design, directly driving compute cost, latency, and maintainability.

### Defining Fidelity

**Key Points**

- Fidelity is the degree to which a model's outputs match the physical system's actual behavior, typically quantified against ground-truth measurement.
- Higher fidelity generally requires more computationally expensive modeling techniques and richer input data, creating a direct tradeoff against real-time responsiveness.
- Fidelity requirements should be derived from the twin's decision-support purpose, not treated as an independent goal.

Fidelity is commonly assessed via validation metrics comparing model prediction against measured ground truth:

$$\text{RMSE} = \sqrt{\frac{1}{n}\sum_{i=1}^{n}(y_{predicted,i} - y_{measured,i})^2}$$

A twin intended only for coarse anomaly flagging may tolerate high RMSE relative to a twin used for prescriptive control setpoint optimization, where small prediction errors compound into meaningfully suboptimal actuation decisions.

### Fidelity Level Hierarchy

| Fidelity Tier | Modeling Approach | Typical Compute Cost | Representative Use Case |
| --- | --- | --- | --- |
| Low fidelity | Lookup tables, simple regression, rule-based thresholds | Minimal (edge-deployable) | Basic threshold alarms, coarse status dashboards |
| Medium fidelity | Reduced-order models (ROM), surrogate models, statistical/ML models | Moderate | Predictive maintenance, RUL estimation |
| High fidelity | Full physics-based simulation (FEA, CFD, multibody dynamics) | High (often requires HPC/cloud batch) | Design validation, root-cause failure analysis |
| Ultra-high fidelity | Multi-physics coupled simulation with fine mesh/timestep resolution | Very high, typically offline | Certification-grade validation, safety-critical analysis |

```mermaid
flowchart TD
    A[Twin Purpose Defined] --> B{Decision Sensitivity to Model Error?}
    B -->|Low| C[Low Fidelity: Rule-based / Lookup]
    B -->|Moderate| D[Medium Fidelity: Surrogate / ROM]
    B -->|High, Safety-Critical| E[High Fidelity: Full Physics Simulation]
    C --> F[Deploy at Edge, Low Latency]
    D --> G[Deploy at Edge or Near-Edge]
    E --> H[Deploy in Cloud/HPC, Batch or Async]
```

[Inference] A common architectural pattern in mature twin deployments is a **fidelity cascade**, where a low-fidelity model runs continuously at the edge for real-time monitoring, and only triggers invocation of a high-fidelity model when an anomaly is detected — balancing responsiveness against compute cost, though the specific trigger thresholds are highly application-dependent.

### Reduced-Order Models (ROM) and Surrogate Modeling

Since full physics-based simulation is often too computationally expensive for real-time twin operation, **reduced-order models** approximate high-fidelity simulation behavior at drastically lower compute cost. Common techniques include:

- **Proper Orthogonal Decomposition (POD)**: Projects a high-dimensional simulation state onto a lower-dimensional basis capturing dominant modes of variation.
- **Polynomial/response surface surrogates**: Fit a low-order polynomial or Gaussian process regression to sampled outputs of the high-fidelity model across a design-of-experiments input space.
- **Neural network surrogates**: Train a neural network to approximate the input-output mapping of a computationally expensive solver, sometimes termed a "physics-informed neural network" (PINN) when physical constraints are embedded in the loss function.

$$y_{surrogate}(x) \approx y_{high-fidelity}(x), \quad \text{trained to minimize } \mathbb{E}\left[(y_{surrogate} - y_{high-fidelity})^2\right]$$

**Example**: Rather than running a full CFD simulation of coolant flow through an engine block at every timestep, a surrogate model trained on hundreds of offline CFD runs across varying flow rates and temperatures can predict coolant temperature distribution in milliseconds, suitable for real-time twin operation.

### Defining Granularity

**Key Points**

- Granularity describes the level of decomposition at which a system is modeled — spatially (mesh resolution), temporally (sampling/update rate), or structurally (how finely subsystems are broken into individually modeled components).
- Granularity choices are largely independent of fidelity choices: a coarse-granularity model can still be high-fidelity within each coarse element, and a fine-granularity model can use low-fidelity approximations per element.
- Over-granular decomposition increases integration complexity and data volume without necessarily improving decision-relevant accuracy.

### Granularity Dimensions

```mermaid
flowchart LR
    A[Granularity] --> B[Spatial Granularity]
    A --> C[Temporal Granularity]
    A --> D[Structural Granularity]
    B --> B1["Mesh resolution / spatial resolution of sensors"]
    C --> C1["Sampling rate / update frequency"]
    D --> D1["Component vs. Asset vs. System decomposition depth"]
```

**Spatial granularity** determines, for example, whether a thermal twin of a machine represents temperature as a single lumped-parameter value, a handful of zone-averaged values, or a full 3D temperature field from a fine FEA mesh. Increasing mesh density improves spatial resolution but increases solve time roughly with the number of elements/nodes, often superlinearly for implicit solvers.

**Temporal granularity** determines the twin's update/sampling rate, which must be selected according to the physical time constants of the phenomena being monitored, per the **Nyquist–Shannon sampling theorem**:

$$f_{sample} \geq 2 f_{max}$$

where $f_{max}$ is the highest frequency component of interest in the physical signal. Undersampling a fast-changing phenomenon (e.g., vibration-based fault detection) produces aliasing artifacts that can be misinterpreted as valid signal.

**Structural granularity** determines how finely the physical system is decomposed into individually modeled twin components — mirroring the component/asset/system/process hierarchy, but as a continuous design choice rather than a fixed set of tiers. A pump twin, for instance, could be modeled as a single lumped-parameter black box, or decomposed into separately modeled impeller, bearing, seal, and motor sub-twins.

### The Fidelity-Granularity Tradeoff Matrix

|  | Low Granularity | High Granularity |
| --- | --- | --- |
| **Low Fidelity** | Fast, coarse status monitoring; minimal insight into failure mode | Fast per-element, but many simple elements; useful for large-scale coarse system twins |
| **High Fidelity** | Accurate at aggregate level, but limited diagnostic specificity | Maximum insight and diagnostic specificity; highest compute/data cost |

[Inference] Selecting a point in this matrix should be driven by the **cost of a wrong decision** the twin is meant to support — a monitoring twin whose false negative triggers a safety incident justifies substantially higher fidelity/granularity investment than a twin used only for high-level fleet status dashboards, though quantifying this cost-benefit tradeoff numerically is often organization-specific.

### Practical Selection Workflow

```mermaid
flowchart TD
    A[Define Twin's Decision-Support Objective] --> B[Identify Physical Phenomena of Interest]
    B --> C[Determine Minimum Temporal Resolution via Nyquist Criterion]
    C --> D[Determine Minimum Spatial/Structural Decomposition Needed]
    D --> E[Select Fidelity Tier per Sub-Model]
    E --> F[Validate Against Ground Truth: RMSE/Error Metrics]
    F --> G{Meets Decision-Accuracy Requirement?}
    G -->|No| H[Increase Fidelity or Granularity Selectively]
    H --> F
    G -->|Yes| I[Freeze Model Configuration for Deployment]
```

**Related Topics**

- Proper Orthogonal Decomposition and other model order reduction techniques
- Physics-informed neural networks (PINNs) for hybrid surrogate modeling
- Nyquist sampling theory applied to industrial sensor deployment
- Multi-fidelity model cascades and edge/cloud compute partitioning
- Validation and verification (V&V) methodology for simulation models
- Mesh convergence studies in FEA/CFD model development