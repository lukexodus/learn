## Uncertainty quantification in simulation results


### Conceptual Foundations

Uncertainty quantification (UQ) is the discipline of identifying, characterizing, and propagating the sources of uncertainty present in a simulation, so that a simulation's output can be reported not as a single deterministic number but as a **distribution or bounded range reflecting how confident that output actually is**. UQ is the formal machinery that connects the other topics in this chapter: verification establishes that a model is implemented correctly, validation establishes that it corresponds to reality within some measured discrepancy, and uncertainty quantification is what makes both of those comparisons *statistically meaningful* — without characterizing uncertainty, a validation comparison cannot distinguish a genuine model deficiency from ordinary noise, and a credibility framework cannot state how much confidence a decision-maker should place in a simulation's prediction.

A foundational distinction in UQ separates uncertainty into two categories with fundamentally different treatment:

- **Aleatory uncertainty** — inherent, irreducible randomness in the system itself (e.g., sensor thermal noise, natural variation in surface friction, stochastic contact dynamics). Aleatory uncertainty does not shrink with more knowledge or better modeling; it is properly represented as a probability distribution over outcomes, and the goal of UQ is to characterize that distribution accurately, not to eliminate it.
- **Epistemic uncertainty** — uncertainty arising from incomplete knowledge: unknown or poorly-calibrated model parameters, structural model-form assumptions, or limited real-world validation data. Epistemic uncertainty is, in principle, reducible with more data, better calibration, or improved model structure, and is often represented with intervals, possibility distributions, or a distribution over plausible parameter values rather than a single fixed probability distribution, reflecting that the analyst does not actually know the "true" distribution, only a range of plausible ones.

Conflating these two categories is a common and consequential UQ error: treating epistemic uncertainty (which could be reduced by better information) as if it were aleatory (irreducible randomness to simply be lived with) can lead to under-investment in exactly the data collection or model refinement that would meaningfully improve confidence, while treating aleatory uncertainty as if it were epistemic can lead to false confidence that further calibration will eliminate variability that is, in fact, fundamental to the system.

### Sources of Uncertainty in Robotics Simulation

- **Parametric uncertainty** — uncertain values for physical parameters such as friction coefficients, mass properties, actuator torque limits, sensor noise characteristics, or contact stiffness, typically because these values were estimated, measured with limited precision, or not directly measured for the specific hardware instance being modeled.
- **Model-form (structural) uncertainty** — uncertainty arising from simplifications or approximations in the model's mathematical structure itself, independent of parameter values — e.g., using a simplified rigid-body contact model when real contact dynamics involve deformation, or a linearized control model where the true system is nonlinear outside a limited operating range.
- **Numerical uncertainty** — discretization error, solver tolerance, and floating-point precision effects, which are in principle characterizable and reducible through the numerical verification activities discussed elsewhere in this chapter, but which still contribute uncertainty to any specific simulation output at a given configured resolution.
- **Input/scenario uncertainty** — uncertainty in initial conditions, environmental parameters, or task specifications that are themselves not perfectly known or controlled, particularly relevant when simulating deployment into real-world environments whose exact conditions cannot be fully specified in advance.
- **Measurement uncertainty in validation data** — as covered under statistical validation, the real-world reference data used to validate or calibrate a simulation carries its own instrumentation uncertainty, which propagates into any conclusion drawn about the simulation's accuracy.

### Uncertainty Propagation Methods

**Monte Carlo sampling.** The most broadly applicable and conceptually simple propagation method: repeatedly sample from the input parameter uncertainty distributions, run the simulation for each sampled parameter set, and characterize the resulting distribution of outputs empirically. Monte Carlo methods make no restrictive assumptions about the simulation's linearity or the shape of input distributions, but can be computationally expensive for high-fidelity physics simulations, since meaningful output-distribution characterization typically requires hundreds to thousands of independent simulation runs.

**Latin Hypercube Sampling (LHS) and other variance-reduction sampling.** Structured sampling strategies that achieve more uniform coverage of the input parameter space than naive random Monte Carlo sampling for a given number of samples, reducing the number of expensive simulation runs needed to characterize output uncertainty to a comparable statistical confidence level.

**Polynomial chaos expansion and surrogate modeling.** Rather than running the full simulation for every sampled parameter set, a cheaper approximate surrogate model (e.g., a polynomial chaos expansion, Gaussian process, or trained neural network) is fit to a limited number of full-simulation training runs, then used to rapidly estimate output uncertainty across the full parameter space at a fraction of the computational cost — appropriate when full simulation cost makes direct Monte Carlo propagation impractical, at the cost of introducing surrogate-model approximation error as an additional uncertainty source that itself should be characterized.

**Sensitivity analysis as an uncertainty-prioritization tool.** Local sensitivity analysis (perturbing one parameter at a time around a nominal point) or global sensitivity analysis (e.g., Sobol indices, which decompose output variance into contributions from each input parameter and their interactions) identifies which uncertain input parameters actually matter for output uncertainty — this is not itself a propagation method but is typically run alongside or before propagation to focus limited real-world calibration or data-collection effort on the parameters that most influence output uncertainty, rather than spreading effort uniformly across all uncertain inputs regardless of their actual impact.

**Interval and possibility-based methods for epistemic uncertainty.** When epistemic uncertainty is represented as an interval or a range of plausible values rather than a full probability distribution (reflecting genuine lack of knowledge about the underlying distribution shape), propagation methods such as interval arithmetic or Dempster-Shafer evidence theory produce bounded output ranges rather than a single probability distribution, appropriately reflecting that the analyst cannot honestly claim a precise probabilistic characterization of a quantity that is fundamentally a matter of incomplete knowledge rather than inherent randomness.

### UQ Workflow

```mermaid
flowchart TD
    A[Identify Uncertain Inputs] --> B{Classify Uncertainty Type}
    B -->|Aleatory - inherent randomness| C[Characterize as Probability Distribution]
    B -->|Epistemic - incomplete knowledge| D[Characterize as Interval or Distribution Family]
    C --> E[Select Propagation Method]
    D --> E
    E --> F[Monte Carlo / LHS Sampling]
    E --> G[Polynomial Chaos / Surrogate Model]
    E --> H[Interval / Evidence-Theoretic Propagation]
    F --> I[Run Simulation Across Sampled Inputs]
    G --> I
    H --> I
    I --> J[Characterize Output Uncertainty]
    J --> K[Global Sensitivity Analysis: Which Inputs Dominate Output Uncertainty?]
    K --> L{Epistemic Contribution Significant?}
    L -->|Yes| M[Prioritize Data Collection / Calibration for Dominant Parameters]
    M --> A
    L -->|No| N[Report Output Distribution with Aleatory/Epistemic Breakdown]
    N --> O[Feed into Validation Comparison and Credibility Assessment]
```

### Practical Example — Monte Carlo Uncertainty Propagation

```python
import numpy as np

def simulate_settling_time(mass_kg, friction_coeff, gain_kp, gain_kd):
    """
    Illustrative simplified simulation: settling time of a
    damped point-mass system under PD control, standing in for
    a full physics simulation for demonstration purposes.
    """
    natural_freq = np.sqrt(gain_kp / mass_kg)
    damping_ratio = (gain_kd + friction_coeff) / (2 * np.sqrt(gain_kp * mass_kg))
    damping_ratio = np.clip(damping_ratio, 0.05, 2.0)
    settling_time = 4.0 / (damping_ratio * natural_freq)
    return settling_time

def propagate_uncertainty(n_samples: int = 2000, seed: int = 42):
    rng = np.random.default_rng(seed)

    # Aleatory: friction varies run-to-run due to inherent surface variability
    friction_samples = rng.normal(loc=0.35, scale=0.05, size=n_samples)

    # Epistemic: mass is known imprecisely due to limited calibration
    # measurements -- represented as a bounded uniform range reflecting
    # genuine lack of knowledge rather than assumed randomness
    mass_samples = rng.uniform(low=4.7, high=5.3, size=n_samples)

    # Fixed nominal control gains (not treated as uncertain here)
    kp, kd = 40.0, 8.0

    outputs = np.array([
        simulate_settling_time(m, f, kp, kd)
        for m, f in zip(mass_samples, friction_samples)
    ])

    return {
        "mean_settling_time_s": np.mean(outputs),
        "std_settling_time_s": np.std(outputs),
        "90pct_interval_s": (np.percentile(outputs, 5), np.percentile(outputs, 95)),
        "n_samples": n_samples,
    }

result = propagate_uncertainty()
```

Distinguishing which inputs were sampled from an aleatory distribution (friction, treated as genuinely random run-to-run) versus an epistemic range (mass, treated as an unknown but fixed true value the analyst has imperfect knowledge of) matters for interpreting the resulting output distribution correctly: the aleatory contribution represents irreducible output variability, while the epistemic contribution represents a range that better mass calibration could, in principle, narrow — a distinction that a single combined output distribution alone does not communicate.

### Reporting Uncertainty Alongside Simulation Results

A UQ-informed simulation report differs from a purely deterministic one in several concrete ways:

- **Point estimates are always accompanied by a stated interval or distribution**, not reported as if they were exact.
- **Aleatory and epistemic contributions are reported separately where feasible**, since they carry different implications — an epistemic-dominated uncertainty band signals that further data collection could meaningfully tighten confidence, while an aleatory-dominated band signals that the output variability reflects genuine system randomness that no amount of additional modeling effort will eliminate.
- **Sensitivity results accompany uncertainty bounds**, identifying which input uncertainties are actually responsible for output uncertainty, so that downstream decisions about where to invest calibration or data-collection effort are evidence-based rather than uniform or intuition-driven.
- **Uncertainty bounds are explicitly scoped to the domain of applicability** over which the underlying input uncertainty characterizations were established, consistent with the domain-of-applicability principle emphasized throughout validation and credibility assessment practice.

### Relationship to Validation and Credibility Assessment

Uncertainty quantification is not a standalone activity but the connective layer feeding the other verification-and-validation topics in this chapter:

- A **statistical validation** comparison between simulation and real-world data is only interpretable given a characterization of both sides' uncertainty — UQ supplies the uncertainty bands that make a validation comparison a genuine statistical test rather than an unqualified point comparison.
- **Model credibility assessment frameworks** (such as ASME V&V 40) explicitly list uncertainty quantification and sensitivity analysis as required credibility-factor activities, since a risk-informed judgment about whether a model is credible enough for its context of use depends directly on how large and how well-characterized its output uncertainty is.
- **Regression testing** for stochastic simulation and control software depends on UQ-informed statistical comparison methods (distinguishing genuine regressions from expected run-to-run aleatory variance) rather than naive exact-match comparison, directly reusing UQ's aleatory/epistemic framing to avoid false-positive regression flags.

[Inference] The recurring emphasis across this chapter's topics on reporting confidence intervals, statistical comparisons, and risk-scaled rigor rather than single deterministic claims reflects uncertainty quantification functioning as a unifying methodology underlying verification, validation, credibility assessment, and regression testing alike, rather than a separate, independent technique — each of those activities implicitly or explicitly depends on some characterization of uncertainty to be statistically meaningful.

[Unverified] The specific propagation method most appropriate for a given simulation (Monte Carlo, surrogate modeling, interval methods) depends heavily on the computational cost of the underlying simulation, the number of uncertain inputs, and whether uncertainty is predominantly aleatory or epistemic in character; no single method shown here should be treated as universally preferable, and method selection is itself a modeling decision requiring justification within a credibility assessment.

**Related Topics:**

- Aleatory versus epistemic uncertainty classification methodology
- Global sensitivity analysis techniques (Sobol indices, variance decomposition)
- Surrogate modeling and polynomial chaos expansion for computationally expensive simulations
- Statistical validation against real-world data as a UQ-dependent comparison methodology
- Model credibility assessment frameworks requiring UQ as a formal credibility factor
- Domain randomization as a practical, simulation-side analog to aleatory uncertainty sampling