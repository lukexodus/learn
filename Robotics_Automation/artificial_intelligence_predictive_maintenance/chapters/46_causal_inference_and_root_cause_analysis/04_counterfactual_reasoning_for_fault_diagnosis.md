## Counterfactual Reasoning for Fault Diagnosis

### Overview

Counterfactual reasoning for fault diagnosis asks a precisely defined "what if" question about a *specific* observed failure event: given the actual sequence of sensor readings and conditions that led to a particular fault, what would have happened to that same asset, at that same moment, had one specific factor been different — holding everything else about that unit's history fixed? This differs fundamentally from population-level causal-effect estimation (which answers "does this intervention reduce failure rates on average across the fleet") by instead answering unit-specific, retrospective questions such as "would this specific bearing have failed on this specific day if the lubrication schedule had been followed on time," which is precisely the question a maintenance engineer is implicitly asking when reviewing a failure incident.

### Counterfactuals vs. Interventions: A Critical Distinction

**Key Points**

- An **interventional** query (via the $do$-operator) asks about the effect of a hypothetical action applied prospectively, either to a specific unit going forward or across a population: "if we change the lubrication schedule for all pumps starting now, what will the fleet-wide failure rate become?"
- A **counterfactual** query asks about a specific unit's outcome under a hypothetical *retrospective* change, given everything already known and observed about that unit: "given that this specific pump failed on March 3rd under its actual lubrication schedule, would it still have failed on March 3rd had the schedule instead been followed correctly?"
- The counterfactual query conditions on the *actual, observed* outcome and history of the specific unit, using that observed data to infer the unit's specific latent (noise) factors — this is what makes it a strictly more demanding query than a population-level intervention, per Pearl's Ladder of Causation.
- For fault diagnosis specifically, counterfactual reasoning is what allows an engineer to move from "lubrication failures are generally associated with bearing wear" (population-level, associational) to "this specific bearing's failure was very likely attributable to lubrication starvation, given everything else we observed about this unit" (unit-specific, counterfactual).

### The Three-Step Counterfactual Computation Procedure

Given a validated Structural Causal Model (SCM) with structural equations $X_i = f_i(\text{Pa}(X_i), U_i)$, computing a counterfactual for a specific observed unit proceeds in three formal steps, following Pearl's framework:

**1. Abduction**: using the actual observed data for the specific unit (its full observed history of sensor readings and outcomes), infer the posterior distribution over the exogenous noise terms $U_i$ that are consistent with what was actually observed. This step effectively "explains" the unit's specific observed trajectory in terms of the model's latent factors.

$$P(U \mid \text{observed evidence } E)$$

**2. Action**: modify the structural equation for the variable being counterfactually changed, replacing its natural equation with a fixed value representing the hypothetical condition, i.e., applying $do(T = t')$ to the specific structural equation for $T$, while leaving all other structural equations unchanged.

**3. Prediction**: using the *modified* set of structural equations together with the *unit-specific* noise terms inferred in the abduction step, recompute the value of the outcome variable of interest.

$$Y_{T=t'}(u) = f_Y\left(\text{Pa}(Y)|_{T=t'}, U_Y = u\right)$$

where $u$ is the specific noise realization inferred for this unit in step 1. The result, $Y_{T=t'}(u)$, is the counterfactual outcome — what $Y$ *would have been* for this specific unit, had $T$ been $t'$ instead of its actual observed value.

### Why This Matters for Fault Diagnosis Specifically

Fault diagnosis is inherently retrospective and unit-specific: an engineer investigating a failed asset is not asking "does this factor generally matter," but "did this factor matter *for this particular failure*." Counterfactual reasoning formalizes this retrospective, case-specific question, producing outputs directly usable in failure investigation reports and enabling several distinct diagnostic use cases:

- **Necessity assessment**: "was the observed root-cause factor *necessary* for this failure to occur?" — computed by checking whether the counterfactual outcome, under the hypothetical absence of the suspected cause, would have avoided the failure.
- **Sufficiency assessment**: "was the observed root-cause factor *sufficient* to produce this failure on its own?" — computed by checking whether imposing the suspected cause alone (holding all other observed factors at their actual values) reproduces the failure.
- **Attribution ranking across multiple candidate causes**: when several plausible contributing factors were present simultaneously, counterfactual reasoning can rank them by the magnitude of counterfactual outcome change each would have produced individually, providing a principled decomposition of "how much did each factor contribute" rather than an ad hoc judgment call.

### Architecture: Counterfactual Diagnosis Pipeline

```mermaid
flowchart TD
    A[Observed Failure Event + Full Sensor History] --> B[Fitted Structural Causal Model]
    B --> C[Abduction: Infer Unit-Specific Noise Terms]
    C --> D[Define Counterfactual Query: Modify Specific Structural Equation]
    D --> E[Action: Apply Modified Equation, Freeze Others]
    E --> F[Prediction: Recompute Outcome Under Modified Equations]
    F --> G[Compare Counterfactual Outcome to Actual Observed Outcome]
    G --> H[Necessity / Sufficiency / Attribution Conclusion]
```

### Approximate Counterfactual Estimation with Machine-Learned Models

Exact structural-equation-based counterfactual computation requires a fully specified SCM, which is often unavailable in complex industrial systems. In practice, several approximate approaches are used:

**Twin Network Method**: construct two copies of the causal graph — a "factual" network using the actual observed values, and a "counterfactual" network sharing the same inferred exogenous noise terms but with the intervened variable set to its hypothetical value — allowing the counterfactual outcome to be computed via standard probabilistic inference over the combined twin-network structure.

**Deep Structural Causal Models**: neural-network-parameterized structural equations (e.g., normalizing-flow-based or VAE-based) allow abduction (inferring latent noise) and counterfactual prediction to be performed via learned, differentiable mappings rather than requiring hand-specified equations, extending counterfactual reasoning to high-dimensional sensor data (e.g., raw vibration waveforms or thermal images) where hand-derived structural equations would be impractical. [Inference: the fidelity of counterfactuals produced this way is bounded by how well the learned generative model captures the true underlying causal mechanism, and is generally harder to validate than counterfactuals from a hand-specified, physically-grounded SCM.]

**Counterfactual Explanation via Nearest Valid Instance**: a more pragmatic, model-agnostic approximation frequently used with black-box predictive models (rather than full SCMs) — instead of computing a true structural counterfactual, find the minimal change to the input features that would have flipped the model's prediction from "failure" to "no failure," subject to plausibility constraints:

$$x^{cf} = \arg\min_{x'} \; d(x, x') \quad \text{s.t.} \quad f(x') = \text{"no failure"}$$

This is a widely used practical technique for generating human-interpretable "what would need to change" explanations from an existing predictive model, though it is explicitly an approximation to true causal counterfactual reasoning — it identifies input changes that alter the *model's* prediction, not verified changes to the true underlying causal mechanism, since the predictive model itself may rely on non-causal correlates.

### Example: Counterfactual Diagnosis for a Specific Motor Failure

**Example**

1. **Observed event**: Motor M-2217 failed on 2026-04-11 due to winding insulation breakdown; actual operating history showed elevated ambient temperature (38°C average, vs. fleet median 24°C) and a lubrication interval that was overdue by 9 days at time of failure.
2. **Structural causal model** (previously fitted on fleet data): ambient temperature $\to$ bearing friction $\to$ mechanical vibration $\to$ winding stress; lubrication interval $\to$ bearing friction (parallel path).
3. **Abduction**: infer this specific unit's exogenous noise terms from its full observed sensor history — capturing any unit-specific idiosyncrasies (e.g., this unit's particular manufacturing tolerance) not explained by the two known upstream factors.
4. **Counterfactual query 1 (necessity of lubrication delay)**: recompute winding stress trajectory with lubrication interval set to its scheduled (on-time) value, holding ambient temperature and this unit's inferred noise terms at their actual values.
5. **Counterfactual query 2 (necessity of ambient temperature)**: recompute with ambient temperature set to the fleet median, holding lubrication delay and noise terms at actual values.

**Output**



```
Unit: M-2217, Failure Date: 2026-04-11

Counterfactual Query 1: Lubrication on schedule (no 9-day delay)
  Counterfactual Winding Stress at Failure Time: 62% of actual observed level
  Counterfactual Outcome: Failure NOT predicted to occur
  Necessity Assessment: Lubrication delay assessed as a NECESSARY
  contributing factor for this specific failure

Counterfactual Query 2: Ambient temp at fleet median (24C vs actual 38C)
  Counterfactual Winding Stress at Failure Time: 89% of actual observed level
  Counterfactual Outcome: Failure still predicted to occur (reduced margin)
  Necessity Assessment: Elevated ambient temperature assessed as a
  CONTRIBUTING but NOT independently necessary factor

Conclusion: Lubrication delay identified as the primary necessary
cause for this specific failure event; elevated ambient temperature
was an aggravating but not independently decisive factor.
```

### Common Pitfalls

- **Treating population-level intervention estimates as if they were unit-specific counterfactuals**: an average treatment effect across a fleet does not, by itself, answer whether a specific unit's specific failure would have been prevented — this requires the unit-specific abduction step, not just the population-level structural equations.
- **Skipping abduction and using population-average noise instead of unit-specific inferred noise**: this collapses the counterfactual query back into an ordinary interventional query, discarding the case-specific information that distinguishes a counterfactual from a general intervention estimate.
- **Confusing model-explanation counterfactuals with causal counterfactuals**: the "nearest valid instance" approach explains *a predictive model's* decision boundary, which is not the same as identifying the true causal factor responsible for the actual physical failure, especially when the underlying predictive model relies partly on non-causal correlates.
- **Over-interpreting counterfactual outputs as certain**: all counterfactual conclusions inherit uncertainty from the fitted SCM itself (structural misspecification, unmeasured confounders), and should be reported with appropriate confidence bounds rather than as definitive fact, particularly when the underlying causal graph was only partially validated.

### Conclusion

Counterfactual reasoning provides the formal machinery to answer the specific, retrospective question a fault-diagnosis investigation actually needs answered: not "does this factor matter in general," but "did this factor cause this specific failure, for this specific asset, given everything else observed about it." Through the abduction-action-prediction procedure — or its approximations via twin networks, deep structural causal models, or model-explanation techniques — counterfactual reasoning enables necessity and sufficiency assessment and principled multi-factor attribution, extending root-cause analysis beyond population-level causal graphs into unit-specific, incident-level diagnostic conclusions.

**Next Steps**

- Twin Network Methods for Practical Counterfactual Computation
- Deep Structural Causal Models for High-Dimensional Sensor Data
- Necessity and Sufficiency Formalization in Causal Fault Diagnosis
- Counterfactual Explanations for Black-Box Predictive Maintenance Models
- Uncertainty Quantification in Counterfactual Outcome Estimation
- Integrating Counterfactual Diagnosis into Failure Investigation Reporting Workflows