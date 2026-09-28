## Causal Discovery in Industrial Time Series

### Overview

Causal discovery in industrial time series is the task of inferring directed causal relationships between sensor variables (vibration, temperature, pressure, current, etc.) and process/failure outcomes directly from time-ordered observational data, without relying on designed experiments. Unlike the static (cross-sectional) causal discovery setting, time series causal discovery can exploit temporal precedence — a cause must occur no later than its effect — as a powerful structural constraint, substantially narrowing the space of plausible causal graphs and enabling algorithms specifically designed to detect **lagged** and **contemporaneous** causal relationships between continuously monitored process variables.

### Why Temporal Structure Matters for Causal Discovery

**Key Points**

- Temporal precedence provides a built-in constraint unavailable in static causal discovery: an effect cannot precede its cause in time, which rules out entire classes of edge orientations a priori.
- Industrial processes typically exhibit **lagged causality** — a change in one variable (e.g., increased load) affects another variable (e.g., bearing temperature) only after some delay determined by physical response time (thermal time constants, mechanical propagation delay).
- Distinguishing lagged causal effects from purely autocorrelated (self-predictive) dynamics is essential, since many industrial time series are highly autocorrelated even absent any external causal driver, which can produce misleading apparent "causal" relationships if autocorrelation is not properly accounted for.
- Feedback loops and cyclic relationships are common in real control systems (e.g., a PID controller creates a closed loop between setpoint error and actuator output), which violates the acyclicity assumption of standard static causal discovery and requires dedicated time-series-aware methods.

### Granger Causality: The Classical Baseline

**Granger causality** is the foundational time-series causal-discovery concept: a variable $X$ "Granger-causes" $Y$ if past values of $X$ improve the prediction of $Y$ beyond what is achievable using past values of $Y$ alone.

Formally, comparing a restricted autoregressive model:

$$Y_t = \sum_{i=1}^{p} \alpha_i Y_{t-i} + \epsilon_t$$

against an unrestricted model including lagged $X$:

$$Y_t = \sum_{i=1}^{p} \alpha_i Y_{t-i} + \sum_{i=1}^{p} \beta_i X_{t-i} + \epsilon_t$$

$X$ is said to Granger-cause $Y$ if the unrestricted model significantly reduces prediction error relative to the restricted model, typically assessed via an F-test on the joint significance of the $\beta_i$ coefficients.

**Limitations**: Granger causality is a predictive-improvement criterion, not a guarantee of true causal mechanism — it is well known to produce spurious causal claims in the presence of unmeasured confounders that affect both $X$ and $Y$ with different lags, and it assumes linear relationships unless extended to nonlinear variants (e.g., kernel-based or neural-network-based Granger causality).

### Constraint-Based Methods for Time Series

**PCMCI (PC + Momentary Conditional Independence)** extends constraint-based causal discovery (the PC algorithm) to time series by explicitly modeling time-lagged variables as separate nodes in an extended graph, then applying conditional independence testing while controlling for the false-positive inflation that arises from testing many lagged variable pairs.

The procedure operates in two stages:

1. **Condition selection (PC1 step)**: for each variable, identify a parsimonious set of likely parent variables (across all considered lags) using iterative conditional independence testing, reducing the conditioning set size to control computational cost and false positives.
2. **Momentary Conditional Independence (MCI) test**: test the independence of each candidate parent-child pair conditional on the parents of *both* variables, which specifically addresses the autocorrelation problem — since conditioning includes the child's own parents, a purely autocorrelation-driven false edge is much more likely to be correctly removed.

$$X_{t-\tau}^i \perp X_t^j \mid \mathcal{P}(X_t^j) \setminus X_{t-\tau}^i, \ \mathcal{P}(X_{t-\tau}^i)$$

where $\mathcal{P}(\cdot)$ denotes the parent set identified in the condition-selection step.

### Score-Based and Structural Approaches

**VAR-based structure learning**: fitting a sparse Vector Autoregression (VAR) model with an $L_1$ (LASSO) penalty on the coefficient matrix yields a sparse causal graph directly from the nonzero coefficients, under the assumption of linear lagged dependencies.

$$\mathbf{X}_t = \sum_{\tau=1}^{p} \mathbf{A}_\tau \mathbf{X}_{t-\tau} + \mathbf{E}_t, \quad \text{with } \|\mathbf{A}_\tau\|_1 \text{ penalized}$$

**Neural Granger Causality**: replaces the linear VAR model with a neural network (e.g., a component-wise MLP or LSTM per output variable) and derives causal structure from input-feature sparsity patterns (e.g., via group-lasso penalties on the first-layer weights corresponding to each candidate cause variable), extending Granger-style reasoning to nonlinear industrial dynamics that linear VAR models cannot capture.

**Additive Noise Models (ANM) for time series**: extend the static causal-discovery principle that in a true causal direction $X \to Y$, the residual noise after regressing $Y$ on $X$ is independent of $X$, whereas in the anti-causal direction this independence typically fails — a principle usable for lag-by-lag orientation of edges even between variables at the same or adjacent time steps.

### Architecture: Applying Causal Discovery to a Multi-Sensor Process

```mermaid
flowchart TD
    A[Raw Multi-Sensor Time Series] --> B[Stationarity Check + Preprocessing]
    B --> C[Lag Selection]
    C --> D[Causal Discovery Algorithm: PCMCI / VAR-Lasso / Neural Granger]
    D --> E[Candidate Time-Lagged Causal Graph]
    E --> F[Domain Expert Validation Against Known Physics]
    F --> G[Validated Causal Graph]
    G --> H[Root-Cause Attribution for New Anomalies]
    G --> I[Intervention Simulation via do-calculus]
```

**Preprocessing considerations specific to time series**:

- **Stationarity**: most causal discovery methods assume (at least local) stationarity; industrial signals with trends or regime changes (e.g., seasonal load variation) typically require detrending or differencing before discovery, since violations of stationarity can produce spurious apparent causal edges.
- **Lag selection**: the maximum lag $\tau_{max}$ considered must be chosen based on domain knowledge of realistic physical response times (e.g., thermal lag on the order of minutes vs. vibration propagation on the order of milliseconds); too small a maximum lag misses true delayed effects, while too large a lag increases the search space and false-positive risk.
- **Sampling rate mismatch**: sensors sampled at different native rates (as is typical when combining vibration, thermal, and process control data) must be resampled to a common time base before multivariate causal discovery, analogous to the alignment step required in multimodal fusion pipelines.

### Distinguishing Discovered Structure from True Mechanism

A causal graph discovered purely from observational industrial data carries several caveats that must be made explicit when using it for root-cause analysis:

- **Latent confounders**: an unmeasured variable (e.g., an unlogged control-system setpoint change) can produce an apparent lagged causal edge between two measured variables that are, in truth, both driven by the unmeasured confounder — a limitation that no purely observational method can fully rule out without additional assumptions or experimental data.
- **Sensor placement artifacts**: two sensors physically close together on the same asset may show strong apparent causal connection purely due to shared local vibration transmission, rather than any deeper causal mechanism connecting the physical quantities they measure.
- **Aggregation and windowing choices**: the discovered graph's edges and their apparent lags can shift depending on the time-window granularity used for discretization, so results should be checked for stability across a reasonable range of window sizes. [Inference: which specific window size is "correct" is generally not determinable from data alone and should be guided by known physical response times of the modeled subsystem.]

### Example: Discovering the Causal Chain Behind Gearbox Overheating

**Example**

1. **Variables monitored**: input torque, gear mesh vibration RMS, oil temperature, oil viscosity (derived), bearing temperature — sampled at a common 1 Hz rate after resampling.
2. **Preprocessing**: differencing applied to remove a slow seasonal ambient-temperature trend; maximum lag set to 30 minutes based on known thermal time constants of the gearbox housing.
3. **Discovery method**: PCMCI applied with a partial-correlation conditional independence test (assuming approximately linear-Gaussian relationships after preprocessing).
4. **Discovered graph** (illustrative): torque $\to$ vibration (lag ~0 min, near-instantaneous mechanical coupling); vibration $\to$ oil temperature (lag ~12 min, consistent with frictional heat accumulation); oil temperature $\to$ oil viscosity (lag ~5 min); oil viscosity $\to$ bearing temperature (lag ~8 min, consistent with reduced lubrication film effectiveness).
5. **Domain validation**: the discovered chain matches known tribological mechanism (heat degrades lubricant viscosity, which increases friction and bearing temperature), giving confidence the discovered structure is not merely a data-driven artifact.

**Output**



```
Discovered Causal Chain (validated):
Torque --(lag ~0min)--> Vibration RMS
Vibration RMS --(lag ~12min)--> Oil Temperature
Oil Temperature --(lag ~5min)--> Oil Viscosity (derived)
Oil Viscosity --(lag ~8min)--> Bearing Temperature

Root-Cause Attribution for New Anomaly:
Bearing Temp Spike @ 14:32 -> traced back through chain ->
Torque Spike @ 14:07 (25 min prior) identified as root driver
```

### Common Pitfalls

- **Ignoring autocorrelation when using naive Granger causality**: without proper conditioning (as MCI provides), highly autocorrelated variables can produce spurious apparent Granger-causal relationships purely through shared persistence, not true causal influence.
- **Applying static (non-temporal) causal discovery to time series data**: treating temporally ordered samples as i.i.d. cross-sectional data discards the precedence constraint that makes time-series causal discovery more tractable, and can produce cyclic or physically nonsensical graphs.
- **Choosing an inappropriate maximum lag without domain grounding**: an arbitrary or default lag window not informed by the physical time constants of the monitored subsystem risks either missing genuine delayed effects or inflating false-positive edges.
- **Treating a discovered graph as definitively causal without validation**: as with static causal discovery, purely data-driven structure should be checked against known physical/engineering mechanism before being used to justify a maintenance intervention.

### Conclusion

Causal discovery in industrial time series extends general causal discovery principles by exploiting temporal precedence as a structural constraint, using methods such as Granger causality, PCMCI, sparse VAR structure learning, and neural Granger causality to infer lagged and contemporaneous causal relationships directly from continuously monitored sensor streams. Careful attention to stationarity, lag selection, sampling-rate alignment, and the risk of latent confounding is essential, and discovered graphs should generally be validated against known physical mechanism before being used as the basis for root-cause attribution or intervention planning.

**Next Steps**

- PCMCI and PCMCI+ Algorithm Implementation Details
- Neural Granger Causality Architectures for Nonlinear Industrial Dynamics
- Handling Non-Stationarity and Regime Switching in Causal Discovery
- Validating Discovered Causal Graphs Against Physics-Based Models
- Causal Discovery Under Feedback Loops and Closed-Loop Control
- From Discovered Causal Graphs to Automated Root-Cause Attribution Systems