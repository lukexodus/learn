## Risk assessment using simulated failure scenarios


### Conceptual Foundations

Risk assessment using simulated failure scenarios is the practice of using simulation — rather than, or as a supplement to, purely analytical or expert-judgment-based risk assessment — to systematically explore how a robotic or digital-twin system behaves under hazardous or failure conditions, in order to quantify risk (the combination of hazard severity and likelihood) with empirical rigor. This connects directly to the functional safety standards discussed earlier in this chapter: those standards require a risk assessment to determine required SIL/PL integrity levels, and simulation is increasingly the mechanism by which the underlying risk estimates (hazard severity, exposure frequency, probability of occurrence) feeding that determination are generated or validated, rather than relying solely on qualitative expert estimation.

Traditional risk assessment methodologies — Failure Mode and Effects Analysis (FMEA), Hazard and Operability Study (HAZOP), Fault Tree Analysis (FTA), and Event Tree Analysis (ETA) — are fundamentally **analytical and enumerative**: an assessment team systematically identifies failure modes or hazards, and estimates their likelihood and consequence largely through expert judgment, historical failure-rate data, or simplified probabilistic models. Simulation-based risk assessment extends this by **actually executing** representative failure scenarios within a sufficiently validated digital twin or simulation environment, allowing consequence severity and, in some cases, likelihood to be estimated from observed simulated outcomes rather than purely analytical estimation — particularly valuable for robotic systems where the consequence of a given failure mode depends on complex, dynamic interactions (robot motion, human position, environmental geometry) that are difficult to reason about analytically but can be directly observed in simulation.

### Relationship to Traditional Risk Assessment Methods

Simulation-based risk assessment does not replace FMEA, HAZOP, or fault tree analysis but rather **complements and strengthens** each of them at specific points in the risk assessment process:

- **FMEA-simulation integration** — an FMEA identifies candidate failure modes and their qualitative severity/likelihood ratings; simulation can then be used to *quantify* the consequence severity of specific failure modes by actually executing them (directly connecting to the fault injection practices discussed earlier in this chapter) rather than relying solely on the FMEA team's qualitative severity estimate, and can reveal consequence severities the analytical FMEA process might have under- or over-estimated.
- **Fault tree quantification** — fault trees model how combinations of lower-level component failures propagate to a top-level hazardous event; simulation can validate or refine the probability estimates assigned to basic events and intermediate gates within the tree, particularly for failure combinations too complex to reason about purely analytically.
- **HAZOP scenario realization** — a HAZOP systematically applies guide words (e.g., "more," "less," "no," "reverse") to process/system parameters to identify deviations and their hazardous consequences; simulation allows a HAZOP-identified deviation to be actually executed within a digital twin to observe its real dynamic consequence rather than relying purely on the review team's mental model of the system's response.
- **Bow-tie analysis with simulated barriers** — bow-tie diagrams connect hazard causes (left side) through a central top event to consequences (right side), with preventive and mitigative barriers on each side; simulation can validate whether a specific barrier (e.g., a protective-stop safety function) actually performs as assumed when the corresponding cause-side failure scenario is simulated.

### Simulation-Based Risk Assessment Workflow

```mermaid
flowchart TD
    A[Analytical Risk Identification: FMEA, HAZOP, Fault Tree] --> B[Candidate Failure Modes and Hazard Scenarios]
    B --> C[Prioritize Scenarios for Simulation Based on Analytical Uncertainty]
    C --> D[Construct Simulated Failure Scenario]
    D --> E[Execute in Digital Twin / HIL / SIL Environment]
    E --> F[Fault Injection per Identified Failure Mode]
    F --> G[Observe Simulated Consequence: Severity, Propagation, Barrier Response]
    G --> H[Statistical Characterization Across Repeated Randomized Runs]
    H --> I[Refine Severity and Likelihood Estimates]
    I --> J[Update Fault Tree Probabilities / FMEA Severity Ratings]
    J --> K[Recompute Overall System Risk]
    K --> L{Risk Within Acceptable Tolerance?}
    L -->|No| M[Identify Design Mitigation or Additional Safety Function]
    M --> D
    L -->|Yes| N[Document Risk Assessment Evidence for Certification / Compliance]
```

### What Simulation Adds Beyond Analytical Estimation

- **Empirical consequence severity, not just estimated severity** — rather than an assessor's qualitative judgment of "severe injury likely," simulation can directly observe the physical outcome of a specific failure scenario (e.g., simulated contact force, simulated separation distance at time of failure, simulated propagation of a cascading failure) and compare that outcome against established injury/damage thresholds, connecting directly to the biomechanical contact modeling discussed under safety-zone and collision-avoidance simulation earlier in this curriculum.
- **Exploration of failure combinations too complex for pure analysis** — modern robotic systems exhibit complex, often nonlinear interactions between subsystems (perception, planning, control, safety monitoring); simulating specific combinations of simultaneous or cascading failures can reveal emergent hazardous behaviors that a purely analytical, one-failure-mode-at-a-time FMEA process is structurally prone to miss, connecting to the combinatorial/interaction test case category discussed under test case design earlier in this chapter.
- **Quantified likelihood estimation via statistical sampling** — running large numbers of randomized simulated trials (varying initial conditions, disturbance timing, environmental parameters) allows empirical estimation of the probability that a given failure scenario produces a hazardous outcome, directly applying the Monte Carlo and sensitivity-analysis techniques discussed under uncertainty quantification earlier in this chapter to the specific problem of risk likelihood estimation.
- **Validation of assumed barrier/mitigation performance** — risk assessments frequently assume a specific safety function (a protective stop, an emergency shutdown, a redundant sensor) will perform as designed when needed; simulation-based fault injection directly tests whether that assumption holds under the actual dynamic conditions of the failure scenario, rather than treating the barrier's assumed reliability figure as given.

### Practical Example — Simulation-Augmented FMEA Severity Scoring

```python
from dataclasses import dataclass
from typing import Optional
import numpy as np

@dataclass
class FailureModeEntry:
    failure_mode_id: str
    description: str
    analytical_severity_estimate: int  # 1-10, from expert FMEA judgment
    simulated_severity_scores: Optional[list[float]] = None  # from repeated sim runs
    simulated_occurrence_rate: Optional[float] = None  # fraction of runs producing hazard

def refine_severity_with_simulation(entry: FailureModeEntry) -> dict:
    if entry.simulated_severity_scores is None:
        return {
            "failure_mode_id": entry.failure_mode_id,
            "refined_severity": entry.analytical_severity_estimate,
            "basis": "analytical_only",
        }

    sim_mean = np.mean(entry.simulated_severity_scores)
    sim_p95 = np.percentile(entry.simulated_severity_scores, 95)

    # Flag substantial disagreement between analytical estimate and
    # simulated evidence for review, rather than silently overriding
    # the analytical judgment with the simulation result
    discrepancy = abs(sim_mean - entry.analytical_severity_estimate)
    flagged_for_review = discrepancy >= 2.0

    return {
        "failure_mode_id": entry.failure_mode_id,
        "analytical_estimate": entry.analytical_severity_estimate,
        "simulated_mean_severity": sim_mean,
        "simulated_p95_severity": sim_p95,
        "flagged_for_review": flagged_for_review,
        "refined_severity": sim_p95 if flagged_for_review else entry.analytical_severity_estimate,
    }

# Example: an FMEA entry for a sensor-dropout-during-approach failure
# mode, refined using repeated HIL fault-injection trial results
entry = FailureModeEntry(
    failure_mode_id="FM-SENS-014",
    description="LiDAR dropout during human approach in collaborative cell",
    analytical_severity_estimate=6,
    simulated_severity_scores=[7.2, 6.8, 8.1, 6.5, 7.9, 6.1, 8.4],  # e.g., simulated contact-force-derived injury severity proxy
)
result = refine_severity_with_simulation(entry)
```

Flagging discrepancies between analytical and simulated severity estimates for **review rather than automatic override** reflects good risk-assessment practice: a large discrepancy might indicate the analytical FMEA team underestimated severity (in which case the simulated result should drive design mitigation), but it might equally indicate the simulation's plant model or fault-injection scenario does not accurately represent the real failure mode's conditions (in which case the *simulation*, not the analytical estimate, requires investigation) — a direct application of the statistical validation and credibility-assessment discipline introduced earlier in this chapter to the risk-assessment context specifically.

### Scenario Selection and Prioritization

Because exhaustive simulation of every conceivable failure combination is computationally infeasible, simulation-based risk assessment requires deliberate prioritization of which scenarios warrant the investment of dedicated simulation study:

- **High analytical uncertainty** — failure modes where the FMEA/HAZOP team's confidence in their qualitative severity or likelihood estimate is low are strong candidates for simulation-based refinement, since simulation adds the most value precisely where analytical judgment is least reliable.
- **High assumed consequence severity** — failure modes analytically rated as high-severity warrant simulation-based confirmation given the outsized impact of getting a high-severity rating wrong in either direction (under-mitigating a genuinely severe hazard, or over-engineering mitigation for a hazard whose real severity was overestimated).
- **Novel or unprecedented system configurations** — failure modes involving genuinely new combinations of subsystems, sensors, or operating environments without established historical failure-rate data are better suited to simulation-based empirical estimation than to purely historical-data-driven analytical approaches.
- **Failure modes underlying safety functions with high required SIL/PL** — consistent with the risk-informed rigor-scaling principle from functional safety standards, failure scenarios underlying the highest-integrity safety functions warrant the most thorough simulation-based risk characterization, since errors in their risk assessment carry the greatest consequence.

### Limitations and Validity Considerations

- **Simulation risk assessment inherits plant model validity limits** — the credibility of any simulation-derived severity or likelihood estimate is bounded by the underlying plant/environment model's validated fidelity for the specific failure conditions being simulated; a risk assessment relying on simulation results from an unvalidated or poorly-validated model for the relevant failure regime can produce a false sense of quantitative rigor while actually being less reliable than careful expert judgment.
- **Rare-event probability estimation remains statistically challenging** — even with simulation, estimating the likelihood of very rare hazardous events (as required for high-SIL safety function justification) via direct Monte Carlo sampling can require an impractically large number of simulated trials; specialized rare-event simulation techniques (e.g., importance sampling) exist to address this but introduce their own methodological assumptions requiring separate justification.
- **Simulated severity is a proxy, not a direct injury measurement** — as discussed under safety-zone and collision-avoidance simulation, simulated contact-force or separation-distance outcomes are proxies for injury severity via established biomechanical models; the risk assessment's validity depends on the validated accuracy of that proxy relationship, not merely on the simulation's physical accuracy in isolation.
- **Analytical methods remain necessary for scenario identification** — simulation-based risk assessment does not replace the systematic hazard/failure-mode *identification* that FMEA and HAZOP provide; simulation is a tool for characterizing and quantifying scenarios once identified, not a substitute for the structured process of identifying which scenarios warrant assessment in the first place.

[Inference] The complementary rather than substitutive relationship between simulation-based and traditional analytical risk assessment reflects the broader pattern established throughout this curriculum: simulation strengthens the *quantitative and empirical* grounding of an assessment (consequence severity, statistical likelihood estimation, barrier-performance validation) while structured analytical methods remain necessary for the *systematic identification* of what should be assessed in the first place — neither approach alone provides comprehensive risk assessment coverage.

[Unverified] Specific severity-scoring scales, discrepancy thresholds, and scenario-prioritization criteria shown here are illustrative rather than normatively defined; actual risk assessment methodology should follow the specific requirements of the applicable functional safety standard (IEC 61508, IEC 62061, ISO 13849) and organizational risk assessment procedures rather than the simplified illustrative scoring shown in the example.

**Related Topics:**

- Functional safety standards relevant to robotic systems as the framework defining required risk assessment rigor
- Fault injection and edge-case testing as the mechanism for executing simulated failure scenarios
- Uncertainty quantification methods for statistical likelihood estimation of rare failure events
- Safety zone and collision-avoidance simulation for biomechanical consequence-severity modeling
- Model credibility assessment frameworks for validating simulation-derived risk estimates
- Bow-tie and fault tree analysis integration with simulation-based barrier validation