## Sources and Types of Uncertainty


### Overview

Every Total Cost of Ownership (TCO) or Make-or-Buy analysis rests on estimates rather than certainties, and understanding where that uncertainty originates and how it behaves is a prerequisite for modeling it correctly. Uncertainty is not a single, uniform phenomenon — different sources of uncertainty have different statistical properties, respond to different mitigation strategies, and warrant different treatment in a cost model. Conflating them (for example, treating a fundamentally unknowable future event the same way as a measurement error) leads to either false precision or unusable, overly conservative estimates.

**Key Points**

- The foundational distinction in uncertainty analysis is between aleatory uncertainty (inherent randomness) and epistemic uncertainty (lack of knowledge), which call for different modeling and mitigation responses.
- Uncertainty in a TCO model originates from multiple distinct sources: data quality, estimation methodology, scope definition, future market conditions, and human judgment.
- Not all uncertainty can or should be quantified numerically; some sources are better addressed through structured qualitative disclosure.
- The estimate class of an analysis is directly tied to how much uncertainty remains, since higher estimate classes reflect greater scope definition and correspondingly narrower uncertainty.

### The Fundamental Distinction: Aleatory vs. Epistemic Uncertainty

#### Aleatory Uncertainty

Aleatory uncertainty (from the Latin *alea*, "dice") refers to inherent, irreducible randomness in a system — variability that exists even with perfect information. It cannot be eliminated through better data collection or analysis, only characterized statistically.

**Examples in TCO/Make-or-Buy analysis:**

- Natural variation in equipment failure timing, even for identical units operating under identical conditions
- Random variation in task completion time between different instances of the same well-defined process
- Inherent volatility in commodity input prices (e.g., raw material costs) driven by market dynamics

#### Epistemic Uncertainty

Epistemic uncertainty (from the Greek *episteme*, "knowledge") refers to uncertainty arising from incomplete knowledge or information — and unlike aleatory uncertainty, it is, in principle, reducible through additional data collection, research, or analysis.

**Examples in TCO/Make-or-Buy analysis:**

- Not yet knowing a vendor's final negotiated contract price (resolvable through continued negotiation)
- Uncertainty about a legacy system's true support labor hours due to incomplete time-tracking data (resolvable through a time study)
- Uncertainty about whether a regulatory change will affect compliance costs (partially resolvable through monitoring and legal consultation)

```mermaid
flowchart TD
    A[Uncertainty in TCO estimate] --> B[Aleatory: inherent randomness]
    A --> C[Epistemic: incomplete knowledge]
    B --> D[Cannot be reduced; characterize statistically]
    C --> E[Can be reduced via more data, research, or elicitation]
    D --> F[Model via probability distributions]
    E --> G[Prioritize collection effort where reduction is feasible and material]
```

[Inference] In practice, most real-world cost uncertainty is a blend of both types, and the aleatory/epistemic distinction is sometimes difficult to cleanly separate for a specific cost driver; the distinction remains useful primarily as a guide to whether further data collection is likely to narrow the uncertainty (epistemic-dominant) or whether the residual variability should simply be accepted and modeled statistically (aleatory-dominant).

### Sources of Uncertainty in TCO / Make-or-Buy Analysis

#### 1. Data Quality and Measurement Uncertainty

Uncertainty introduced by imperfect data collection — self-report bias in interviews and surveys, instrumentation gaps in system logs, and sampling error in activity sampling studies. A concise refresher: data quality assessment and cleansing addresses identifying and correcting these issues directly; the residual uncertainty that remains even after cleansing is what must be carried forward into the cost model.

#### 2. Estimation Methodology Uncertainty

Uncertainty arising from the choice of estimating technique itself — a parametric cost model, an analogous-estimate comparison, or an expert-judgment elicitation each carry different inherent error characteristics, and the estimate class framework formalizes how this uncertainty narrows as scope definition matures.

#### 3. Scope and Definition Uncertainty

Uncertainty about what is actually included in the comparison — an incompletely defined project scope, ambiguous requirements, or an evolving specification all introduce uncertainty that is distinct from measurement error, since the underlying "true value" being estimated is itself not yet fixed.

#### 4. Market and External Environment Uncertainty

Uncertainty originating outside the organization's direct control — future inflation rates, vendor pricing changes, currency fluctuation (for cross-border sourcing decisions), commodity price volatility, and regulatory or policy change. This category directly informs cost forecasting and trend analysis, where escalation rates and growth assumptions must themselves be treated as uncertain rather than fixed.

#### 5. Technological Uncertainty

Uncertainty about whether a proposed technology (particularly for "make" options involving custom development, or emerging tools/platforms) will perform as expected, integrate successfully, or remain viable over the TCO evaluation horizon — especially relevant for recent or rapidly evolving technology where limited track record exists.

#### 6. Organizational and Behavioral Uncertainty

Uncertainty about how people and processes will actually behave — whether staff will achieve assumed productivity levels after a system change, whether a vendor relationship will perform as contractually specified, or whether organizational change management will succeed as planned. This overlaps with the soft and intangible cost category, since organizational uncertainty often resists direct monetization.

#### 7. Model and Structural Uncertainty

Uncertainty about whether the cost model itself correctly represents the real cost structure — whether all material cost categories have been identified, whether the relationships between cost drivers are correctly specified, and whether the model's simplifying assumptions hold in practice.

### Uncertainty Source Summary Table

| Source | Type (Dominant) | Reducible Through | Typical TCO Impact Area |
| --- | --- | --- | --- |
| Data quality/measurement | Epistemic | Better data collection, triangulation, cleansing | All cost categories |
| Estimation methodology | Epistemic | Advancing estimate class, more detailed engineering | Overall point estimate accuracy |
| Scope/definition | Epistemic | Clarifying requirements, finalizing specifications | Baseline comparison validity |
| Market/external environment | Aleatory (largely) | Limited; can be monitored and hedged, not eliminated | Forecasting, escalation rates |
| Technological | Mixed | Piloting, proof-of-concept, vendor track record research | Build/implementation cost, reliability |
| Organizational/behavioral | Mixed | Change management planning, phased rollout | Soft costs, productivity assumptions |
| Model/structural | Epistemic | Peer review, expanded scope of cost categories considered | Entire model validity |

### How Uncertainty Type Affects Modeling Choice

```mermaid
flowchart TD
    A[Identify uncertainty source for a given cost driver] --> B{Primarily aleatory?}
    B -- Yes --> C[Model with probability distribution: normal, lognormal, Poisson, etc.]
    B -- No, primarily epistemic --> D{Can additional data collection reduce it before the decision deadline?}
    D -- Yes --> E[Invest in targeted data collection: interview, time study, vendor quote]
    D -- No, time/cost prohibitive --> F[Represent as a range via expert judgment: three-point estimation]
    C --> G[Feed distribution into Monte Carlo or analytical propagation]
    E --> H[Narrow the range, then re-model]
    F --> G
```

#### Aleatory Uncertainty Treatment

Because aleatory uncertainty is irreducible, it is appropriately modeled using probability distributions calibrated from historical data — e.g., using an exponential or Weibull distribution for equipment failure timing (informed by MTBF data), or a normal distribution for task-time variation observed in a time study.

#### Epistemic Uncertainty Treatment

Because epistemic uncertainty is, in principle, reducible, the analyst faces a genuine decision: invest further effort in data collection to narrow it, or accept the current level of uncertainty and represent it explicitly (commonly via three-point/PERT estimation or structured expert elicitation) if further reduction is not cost-justified given the decision's stakes and timeline.

$$\text{Value of additional information} > \text{Cost of collecting it} \implies \text{Invest in reduction}$$

This is a simplified decision rule; [Inference] a fully rigorous version of this comparison (formally known in decision analysis as the "value of information") requires estimating how much the additional data would actually change the decision outcome, which is itself often only roughly approximable in practice rather than precisely calculable.

### Uncertainty Across the Estimate Lifecycle

Uncertainty is not static — it should be expected to narrow as an analysis progresses through the estimate classification stages, though it rarely disappears entirely, since aleatory and residual epistemic components typically persist even in a mature, contract-ready estimate.

```mermaid
flowchart LR
    A[Class 5: Wide uncertainty, dominated by scope/definition gaps] --> B[Class 4: Narrowing as concept firms up]
    B --> C[Class 3: Further narrowing via vendor engagement, preliminary data]
    C --> D[Class 2: Detailed proposals reduce most epistemic uncertainty]
    D --> E[Class 1: Residual uncertainty mostly aleatory + unresolved contract terms]
```

### Distinguishing Quantifiable from Non-Quantifiable Uncertainty

Not every source of uncertainty can or should be forced into a numeric probability distribution. Some — particularly organizational, technological, and model-structural uncertainty tied to genuinely novel circumstances — are better handled through structured qualitative disclosure, consistent with the explicit non-monetized disclosure approach used for intangible costs that resist reliable quantification.

| Uncertainty Characteristic | Recommended Treatment |
| --- | --- |
| Sufficient historical/comparable data exists | Quantify via probability distribution |
| No historical precedent, but SME judgment is available and calibratable | Quantify via structured expert elicitation (three-point, Delphi) |
| Genuinely novel, speculative, or contested (e.g., unprecedented regulatory change) | Disclose qualitatively; avoid false quantification |

### Common Pitfalls

- Conflating aleatory and epistemic uncertainty, leading to wasted effort trying to "collect more data" to reduce a source of uncertainty that is fundamentally irreducible.
- Presenting a single point estimate without characterizing which of the sources above contribute most to its uncertainty, obscuring where further analytical effort would be most valuable.
- Assuming all epistemic uncertainty is worth reducing regardless of cost, without weighing the value of additional information against its collection cost and the decision timeline.
- Forcing a numeric probability distribution onto a genuinely novel or speculative uncertainty source where no defensible historical or expert-calibrated basis exists, creating false quantitative precision.
- Treating uncertainty as static after the initial estimate is produced, rather than expecting and tracking its narrowing as the estimate class matures.
- Ignoring model/structural uncertainty — the possibility that the cost model itself omits a material cost category — which quantitative sensitivity analysis on the existing model inputs cannot detect.

**Next Steps / Related Topics**

- Estimate Classes and Accuracy Ranges
- Data Quality Assessment and Cleansing
- Handling Missing and Conflicting Data
- Probability Distributions for Cost Modeling
- Monte Carlo Simulation for TCO Analysis
- Sensitivity Analysis and Tornado Diagrams
- Contingency and Risk Loading in TCO Models