## Causal Inference Fundamentals


### Overview

Causal inference is the branch of statistical methodology concerned with determining whether and how one variable *causes* changes in another, as distinct from merely observing that the two variables are correlated. In predictive maintenance, this distinction is operationally critical: a model can observe that high ambient temperature correlates with bearing failures without this implying that reducing ambient temperature will prevent failures — the true cause might be a confounding variable such as increased load during hot periods. Causal inference provides the formal tools (causal graphs, do-calculus, counterfactual reasoning) needed to distinguish genuine causal drivers of failure from merely predictive but non-causal correlates, which matters directly for deciding *which* interventions (maintenance actions) will actually reduce failure rates.

### Correlation vs. Causation: Why It Matters for Maintenance

**Key Points**

- A purely predictive (correlational) model can flag an upcoming failure accurately without identifying an actionable cause, which limits its usefulness for prescriptive maintenance decisions ("what should we change to prevent this?").
- Spurious correlations frequently arise in industrial data due to **confounding variables** — a shared cause that drives both the observed predictor and the outcome without the predictor causing the outcome directly.
- Example: elevated motor current and increased bearing wear may both be driven by an underlying increase in mechanical load, without elevated current *causing* the wear directly; intervening on current alone (e.g., electrical filtering) would not address the wear.
- Causal inference lets a system distinguish "this sensor reading predicts failure" from "changing this variable will change the failure rate," which is the distinction between a *diagnostic* model and a *prescriptive* one.

### The Structural Causal Model (SCM) Framework

A **Structural Causal Model**, formalized primarily by Judea Pearl, represents a system as a set of variables connected by directed causal relationships, encoded as a **Directed Acyclic Graph (DAG)** together with structural equations.

Each variable $X_i$ is generated as a deterministic or stochastic function of its direct causes (parents in the graph) and an exogenous noise term:

$$X_i = f_i(\text{Pa}(X_i), U_i)$$

where $\text{Pa}(X_i)$ denotes the parent variables of $X_i$ in the causal graph, and $U_i$ is an exogenous noise term representing unmodeled influences.

### Causal Graphs and the Three Elementary Structures

Causal DAGs are built from three elementary connection patterns, each with different statistical implications:

**1. Chain**: $A \rightarrow B \rightarrow C$ — $A$ causes $C$ only through $B$; conditioning on $B$ blocks the causal path (renders $A$ and $C$ independent given $B$).

**2. Fork (Common Cause / Confounder)**: $A \leftarrow B \rightarrow C$ — $B$ is a confounder causing both $A$ and $C$; $A$ and $C$ will appear correlated even though neither causes the other, unless $B$ is conditioned on.

**3. Collider**: $A \rightarrow B \leftarrow C$ — $B$ is a common effect of $A$ and $C$; critically, conditioning on a collider *induces* a spurious association between $A$ and $C$ that did not exist unconditionally (this is the source of "selection bias" and "collider bias").

```mermaid
flowchart LR
    subgraph Chain
    A1[Load] --> B1[Vibration] --> C1[Bearing Wear]
    end
    subgraph Fork_Confounder
    B2[Ambient Temp] --> A2[Motor Current]
    B2 --> C2[Bearing Wear]
    end
    subgraph Collider
    A3[Sensor Fault] --> B3[Maintenance Flag]
    C3[Actual Wear] --> B3
    end
```

Correctly identifying which pattern applies to a given set of variables determines whether conditioning on (or controlling for) a variable will remove bias or introduce it — a chain or fork should generally be conditioned on to remove confounding bias, while a collider should generally *not* be conditioned on, since doing so introduces bias rather than removing it.

### Confounding, Backdoor Paths, and Adjustment

A **backdoor path** is any non-causal path connecting a treatment variable $T$ (e.g., a maintenance intervention) to an outcome $Y$ (e.g., failure occurrence) that proceeds through a confounder. The **backdoor criterion** specifies that if a set of variables $Z$ blocks all backdoor paths from $T$ to $Y$ (and contains no descendants of $T$), then the causal effect of $T$ on $Y$ can be estimated by adjusting for $Z$:

$$P(Y \mid do(T=t)) = \sum_z P(Y \mid T=t, Z=z) \, P(Z=z)$$

The $do(\cdot)$ operator, central to Pearl's framework, denotes an **intervention** — forcibly setting $T=t$ for the entire population, as opposed to merely observing that $T=t$ occurred naturally. This distinction is precisely what separates a causal query ("if we performed this maintenance action, would failure rates drop?") from an observational query ("among assets where this maintenance action happened to occur, what were failure rates?") — the two can differ substantially whenever confounding is present.

### Counterfactual Reasoning

A **counterfactual** asks what would have happened to a *specific* unit under a different (unobserved) condition, holding all else about that unit fixed: "would this specific bearing have failed if the lubrication schedule had been followed on time?" Formally, using the structural equations of the SCM, a counterfactual is computed via a three-step procedure:

1. **Abduction**: infer the exogenous noise terms $U_i$ consistent with the observed data for this specific unit.
2. **Action**: modify the structural equation for the intervened variable, replacing $do(T=t')$.
3. **Prediction**: recompute the outcome using the modified equations and the inferred noise terms.

Counterfactuals sit at the top of what Pearl terms the **Ladder of Causation**, a hierarchy of increasingly demanding causal queries:

| Rung | Level | Example Question | Requires |
| --- | --- | --- | --- |
| 1 | Association | "What sensor readings are typical before failure?" | Observational data only |
| 2 | Intervention | "What happens to failure rate if we change lubrication schedule?" | Causal graph + $do$-calculus |
| 3 | Counterfactual | "Would *this specific* bearing have failed if it had been lubricated on time?" | Full structural causal model |

### Estimating Causal Effects from Observational Data

Since randomized controlled experiments (deliberately varying maintenance actions across a fleet) are often costly or operationally risky, causal effects in predictive maintenance are frequently estimated from purely observational data, using several standard techniques:

**Propensity Score Methods**: estimate the probability of receiving a "treatment" (e.g., a specific maintenance intervention) given observed covariates, then match or reweight units with similar propensity scores but different treatment status to approximate a randomized comparison:

$$e(x) = P(T=1 \mid X=x)$$

**Instrumental Variables (IV)**: when unmeasured confounding is suspected, an instrumental variable — a variable that affects the treatment but has no direct effect on the outcome except through the treatment — can be used to isolate the causal effect even without observing the confounder directly.

**Difference-in-Differences**: compares the change in outcome over time between a group that received an intervention and a comparable group that did not, controlling for time-invariant confounding and shared temporal trends.

### Causal Discovery: Learning the Graph from Data

When the causal graph itself is not known a priori, **causal discovery algorithms** attempt to infer it from observational data, typically under assumptions such as the **Markov condition** (each variable is independent of its non-descendants given its parents) and **faithfulness** (all independencies in the data are implied by the graph structure, not incidental).

- **Constraint-based methods** (e.g., the PC algorithm): use conditional independence tests to iteratively remove edges between variables found to be independent given some conditioning set, then orient remaining edges using rules derived from collider detection.
- **Score-based methods**: search over the space of possible DAGs, scoring each candidate graph's fit to the data (e.g., via BIC) and selecting the highest-scoring structure.
- **Constraints in industrial settings**: known physical/temporal ordering (a sensor reading cannot cause an earlier maintenance action) is commonly used to substantially restrict the search space, improving the reliability of discovered structures relative to fully data-driven discovery. [Inference: causal discovery from purely observational industrial data is inherently limited in what it can conclusively establish — discovered graphs should generally be treated as hypotheses for domain-expert validation rather than definitive causal claims, particularly when unmeasured confounders are plausible.]

### Example: Distinguishing Cause from Confounder in Bearing Failure

**Example**

Observed data across a fleet of 300 motors shows: elevated motor current correlates with bearing failure ($r = 0.61$). Two competing causal hypotheses:

**Hypothesis A (Direct Cause)**: elevated current $\rightarrow$ resistive heating $\rightarrow$ lubricant breakdown $\rightarrow$ bearing failure.

**Hypothesis B (Confounding)**: increased mechanical load $\rightarrow$ elevated current, and independently, increased mechanical load $\rightarrow$ bearing failure — current and failure are correlated only because both share the common cause of load.

**Causal test**: condition on load (hold load statistically constant across comparison groups) and re-examine the current-failure correlation.

**Output**



```
Unconditional correlation (current, failure): r = 0.61
Correlation conditional on load (load held constant): r = 0.04
Conclusion: Hypothesis B (confounding via load) is supported.
Recommended Adjustment: Load, not current, should be the primary
target variable for causal maintenance intervention (e.g.,
load-balancing / duty-cycle adjustment).
```

### Common Pitfalls

- **Adjusting for a collider**: including a variable that is a common effect of two others (rather than a common cause) in a regression or matching procedure induces bias rather than removing it — a frequent and non-obvious error.
- **Assuming no unmeasured confounding**: all observational causal-effect estimates rely on an assumption (ignorability / unconfoundedness) that cannot be directly verified from the data itself; sensitivity analysis is typically required to assess robustness to this assumption.
- **Conflating predictive feature importance with causal effect**: a feature can be highly predictive (e.g., in a gradient-boosted model's feature importance ranking) without being causal, since predictive models are optimized purely for association, not for intervention-invariance.
- **Extrapolating causal discovery results without domain validation**: purely data-driven causal discovery can produce structurally valid but physically implausible graphs, especially with limited sample sizes or unmeasured latent confounders.

### Conclusion

Causal inference fundamentals — structural causal models, DAGs, the backdoor criterion, the $do$-operator, and counterfactual reasoning — provide the formal machinery needed to move predictive maintenance systems beyond pure pattern-matching toward genuinely prescriptive decision-making. Distinguishing confounding from direct causation determines whether a proposed maintenance intervention will actually change failure rates, making these tools foundational for root-cause analysis and for designing maintenance policies grounded in mechanism rather than mere statistical association.

**Next Steps**

- Directed Acyclic Graphs and Structural Equation Modeling for Industrial Systems
- Propensity Score Matching for Observational Maintenance Data
- Causal Discovery Algorithms (PC, GES) Applied to Sensor Fleets
- Counterfactual Explanations for Predictive Maintenance Model Outputs
- Instrumental Variable Selection in Industrial Causal Analysis
- From Causal Graphs to Prescriptive Maintenance Policy Design