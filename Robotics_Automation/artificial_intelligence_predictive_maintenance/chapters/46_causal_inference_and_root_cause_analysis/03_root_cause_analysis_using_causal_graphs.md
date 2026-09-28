## Root Cause Analysis Using Causal Graphs

### Overview

Root cause analysis (RCA) using causal graphs is the practice of tracing an observed failure or anomaly backward through a validated causal graph — a directed graph encoding known or discovered cause-effect relationships between process variables, components, and failure modes — to identify the originating factor(s) responsible, rather than merely the symptom that triggered detection. Where correlational anomaly detection answers "something is wrong," causal-graph-based RCA answers "this specific upstream factor, through this specific mechanism, produced the observed downstream symptom," which is the information actually needed to select an effective corrective action.

### From Anomaly Detection to Root Cause Attribution

**Key Points**

- An anomaly detector typically flags the variable or sensor exhibiting the most statistically unusual behavior, which is frequently a **downstream symptom** rather than the originating cause — e.g., a bearing temperature spike is the symptom, while a lubrication pump degradation upstream is the actual root cause.
- A causal graph encodes the propagation pathways by which a root-cause disturbance travels through the system to eventually manifest in the observed, detectable symptom.
- RCA using causal graphs formalizes the intuitive engineering practice of "tracing back through the process" into a systematic, auditable, and automatable procedure applicable across large sensor fleets where manual tracing does not scale.
- This approach is distinct from purely statistical root-cause approaches (e.g., ranking features by correlation with the anomaly) because it explicitly respects the causal graph's directionality and known confounding structure, avoiding the spurious attributions correlational methods are prone to.

### Prerequisite: A Validated Causal Graph

Root-cause analysis using causal graphs presupposes a causal graph has already been established, typically through some combination of:

- **Domain-expert elicitation**: engineers encode known physical/mechanical causal relationships (e.g., "increased load causes increased current draw") directly as a DAG.
- **Data-driven causal discovery**: algorithms such as PCMCI or constraint-based discovery infer candidate causal edges from historical time-series data, which are then validated against known physics before use.
- **Hybrid construction**: a domain-expert-specified skeleton (known major causal pathways) is refined or extended using discovered edges from data, combining reliability of expert knowledge with the ability of data-driven methods to surface less obvious relationships.

The reliability of any downstream root-cause conclusion is bounded by the fidelity of this underlying causal graph — an incorrect or incomplete causal graph will produce confidently wrong root-cause attributions, so validation against known engineering mechanism remains an essential prerequisite step rather than an optional check.

### Formal RCA Procedure: Anomaly Propagation Backtracking

Given a validated causal DAG $G$ and an observed anomaly at node $Y$ (the detected symptom), the backtracking procedure identifies candidate root causes as follows:

**1. Identify Ancestor Set**: compute the set of all ancestor nodes of $Y$ in $G$ — every variable that could, through some directed path, have causally influenced $Y$:

$$\text{Anc}(Y) = \{X : X \rightarrow \cdots \rightarrow Y \text{ exists in } G\}$$

**2. Score Each Ancestor by Anomaly Evidence**: for each ancestor $X \in \text{Anc}(Y)$, assess whether $X$ itself shows anomalous behavior at a time consistent with the causal lag along its path to $Y$ (relevant particularly in time-series causal graphs, where each edge carries an associated propagation delay).

**3. Rank by Path-Weighted Anomaly Score**: combine each ancestor's own anomaly score with the strength/reliability of the causal path connecting it to $Y$, producing a ranked list of most-likely root causes rather than a single deterministic answer, since multiple ancestors may show partial anomalous evidence simultaneously:

$$\text{RootCauseScore}(X) = \text{AnomalyScore}(X) \times \prod_{\text{edges } e \in \text{path}(X \to Y)} w_e$$

where $w_e$ represents the estimated causal strength of each edge along the path (e.g., a normalized regression coefficient or discovered edge weight from the causal discovery step).

**4. Filter Non-Root Nodes**: ancestors that are themselves fully explained by another, more upstream anomalous ancestor (i.e., their own anomalous behavior is itself just a downstream consequence of an already-identified anomaly further upstream) are typically deprioritized in favor of the most upstream anomalous node(s) along each path — this is the graph-based operationalization of "root" cause as opposed to "intermediate" cause.

```mermaid
flowchart TD
    A[Lubrication Pump Degradation] --> B[Reduced Oil Flow]
    B --> C[Increased Friction]
    C --> D[Bearing Temperature Rise]
    C --> E[Vibration Amplitude Increase]
    D --> F[ANOMALY DETECTED: Temp Sensor Alarm]
    E --> G[Secondary Symptom: Vibration Alarm]
```

In this illustrative structure, an alarm firing at node F (bearing temperature) triggers backtracking through the ancestor chain $F \leftarrow D \leftarrow C \leftarrow B \leftarrow A$, correctly identifying the lubrication pump (node A) — several causal steps removed from the directly observed alarm — as the root cause, rather than stopping at the immediately preceding node (friction) or the alarm node itself.

### Handling Multiple Simultaneous Symptoms

Industrial anomalies frequently manifest across several correlated sensors simultaneously (as in the example above, both temperature and vibration alarms firing from a shared upstream cause). Causal-graph RCA handles this naturally by computing the **intersection of ancestor sets** across all simultaneously anomalous symptom nodes:

$$\text{CommonRootCauses} = \bigcap_{i} \text{Anc}(Y_i)$$

A root cause appearing in the ancestor set of *multiple* simultaneously observed symptoms receives substantially stronger evidential support than one explaining only a single symptom, since it provides a single unifying explanation for the full observed anomaly pattern rather than requiring multiple independent (and coincidentally simultaneous) causes.

### Distinguishing Root-Cause Graphs from Fault Trees

Root-cause causal graphs share conceptual similarity with traditional **Fault Tree Analysis (FTA)** used in reliability engineering, but differ in important respects:

| Aspect | Fault Tree Analysis | Causal Graph RCA |
| --- | --- | --- |
| Construction | Manually built by reliability engineers, top-down from failure event | Can be data-driven (discovered) or hybrid, potentially covering the full sensor network |
| Logic | Boolean AND/OR gates connecting failure events | Continuous/probabilistic causal strength along edges |
| Temporal dynamics | Typically static (event occurred / did not occur) | Naturally incorporates lagged, continuous-time causal propagation |
| Quantitative scoring | Probability of top event given component failure probabilities | Anomaly-score-weighted path attribution, continuously updated with live sensor data |

In practice, a causal-graph RCA system can be viewed as a data-driven, continuously-updating generalization of the fault-tree concept, capable of ranking candidate root causes using live anomaly evidence rather than only static failure probabilities.

### Example: RCA for a Simultaneous Temperature and Vibration Alarm

**Example**

1. **Trigger**: bearing temperature alarm and vibration alarm fire within 3 minutes of each other on the same gearbox.
2. **Causal graph** (previously validated via the causal discovery + domain review process): lubrication pump pressure $\to$ oil flow rate $\to$ friction coefficient $\to$ {bearing temperature, vibration amplitude}.
3. **Ancestor sets**: $\text{Anc}(\text{Temp Alarm}) = \{\text{Friction, Oil Flow, Pump Pressure}\}$; $\text{Anc}(\text{Vibration Alarm}) = \{\text{Friction, Oil Flow, Pump Pressure}\}$ — identical ancestor sets, since both symptoms share the same upstream chain.
4. **Anomaly scoring along the chain**: pump pressure sensor shows a 22% drop starting 40 minutes prior (consistent with known propagation lag to the observed symptoms); oil flow and friction show corresponding anomalies at intermediate lags.
5. **Conclusion**: pump pressure drop identified as root cause, since it is the most upstream node showing primary (not merely propagated) anomalous behavior, and it explains both simultaneously observed symptoms.

**Output**



```
Symptoms Detected: Bearing Temp Alarm (14:32), Vibration Alarm (14:35)
Common Ancestor Set: {Friction Coefficient, Oil Flow Rate, Pump Pressure}
Anomaly Timeline:
  Pump Pressure:    -22% deviation starting 13:52 (40 min prior)
  Oil Flow Rate:    -15% deviation starting 14:05 (27 min prior)
  Friction Coeff:   +18% deviation starting 14:18 (14 min prior)
Root Cause Identified: Lubrication Pump Pressure Degradation
Confidence: 0.91 (explains both symptoms via shared ancestor; upstream-most anomalous node)
Recommended Action: Inspect lubrication pump and pressure regulator
```

### Common Pitfalls

- **Using an unvalidated or purely data-driven causal graph without expert review**: an incorrect graph structure (e.g., a reversed edge, or a missing confounder) will produce root-cause conclusions that are internally consistent with the graph but do not reflect physical reality.
- **Ignoring propagation lag when scoring ancestor anomalies**: without correctly modeling the delay between an upstream disturbance and its downstream manifestation, the anomaly-timing evidence used to rank candidate root causes can be misapplied to the wrong node.
- **Conflating "most upstream" with "most anomalous"**: a node further upstream is not automatically the root cause if it does not itself show anomalous behavior — the correct procedure identifies the most upstream node that is *itself* anomalous, not simply the most upstream node in the graph overall.
- **Failing to account for multiple independent root causes**: not every simultaneous multi-symptom event has a single unifying root cause; the intersection-of-ancestors approach should be treated as one strong piece of evidence, not proof that a shared cause exists, since coincidental independent faults remain possible. [Inference: distinguishing a genuine shared root cause from coincidental simultaneous independent faults generally requires either a sufficiently high-confidence causal graph or corroborating maintenance/inspection evidence.]

### Conclusion

Root cause analysis using causal graphs formalizes the process of tracing an observed anomaly backward through validated cause-effect relationships to identify the true originating factor, rather than stopping at the most immediately detectable symptom. By combining ancestor-set identification, propagation-lag-aware anomaly scoring, and intersection analysis across simultaneously observed symptoms, this approach provides an auditable, automatable, and fleet-scalable alternative to manual engineering root-cause tracing — provided the underlying causal graph has been adequately validated against known physical mechanism.

**Next Steps**

- Constructing and Validating Causal Graphs from Domain Expertise and Data
- Propagation-Lag Modeling for Time-Aware Root-Cause Scoring
- Comparing Causal-Graph RCA to Traditional Fault Tree Analysis
- Handling Multiple Independent Simultaneous Root Causes
- Integrating Causal-Graph RCA with Automated Maintenance Recommendation Systems
- Uncertainty Quantification for Root-Cause Attribution Confidence Scores