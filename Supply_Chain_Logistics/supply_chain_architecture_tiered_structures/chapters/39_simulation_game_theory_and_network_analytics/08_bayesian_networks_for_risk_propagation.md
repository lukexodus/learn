## Bayesian Networks for Risk Propagation


### Conceptual Foundation

A Bayesian network (BN) is a probabilistic graphical model that represents a set of random variables and their conditional dependencies as a **directed acyclic graph (DAG)**. In supply chain risk analysis, nodes represent risk events or states (e.g., "supplier bankruptcy," "port congestion," "raw material shortage," "final delivery delay") and directed edges represent probabilistic causal or influence relationships between them. Bayesian networks are particularly suited to modeling **risk propagation** across tiered supply chain structures because disruptions rarely stay localized — a Tier 2 supplier disruption propagates probabilistically through Tier 1, through the OEM, and potentially to end-customer service levels, and a BN captures exactly this cascading, conditional structure.

The core mathematical object is the **joint probability distribution** over all $n$ risk variables $X_1, \dots, X_n$, factored according to the graph structure using the **chain rule for Bayesian networks**:

$$P(X_1, \dots, X_n) = \prod_{i=1}^{n} P(X_i \mid \text{Pa}(X_i))$$

where $\text{Pa}(X_i)$ denotes the parent nodes of $X_i$ in the DAG. This factorization is what makes BNs computationally tractable relative to specifying a full joint distribution directly, which would require exponentially many parameters in the number of variables.

### Key Points

- Each node has an associated **Conditional Probability Table (CPT)** (for discrete variables) or **Conditional Probability Distribution (CPD)** (for continuous variables) specifying $P(X_i \mid \text{Pa}(X_i))$.
- The DAG structure encodes **conditional independence** assumptions: a node is conditionally independent of its non-descendants given its parents (the **Markov condition**).
- **d-separation** is the graph-theoretic criterion used to determine whether two variables are conditionally independent given a set of observed variables, without needing to inspect the numeric CPTs directly.
- BNs support two complementary types of reasoning relevant to supply chains: **predictive (causal) inference** — propagating risk forward from a root cause to downstream consequences — and **diagnostic (evidential) inference** — inferring the likely root cause backward, given an observed downstream disruption (e.g., "delivery was late — which upstream node most likely caused it?").

### Building a Supply Chain Risk Propagation Network

**Structural Design**

Nodes are typically organized by tier and risk category:

- **Tier-level nodes**: Tier 2 Supplier Risk → Tier 1 Supplier Risk → Manufacturing Risk → Distribution Risk → Customer Service Level
- **Risk category nodes** (feeding into tier nodes): geopolitical risk, natural disaster, financial distress, quality failure, capacity constraint, transportation disruption
- **Outcome nodes**: order fulfillment rate, lead time inflation, cost overrun, customer churn

Edges are drawn based on domain knowledge of causal influence (e.g., "Port Congestion" → "Inbound Logistics Delay" → "Manufacturing Start Delay" → "On-Time Delivery"), historical incident data, or structure-learning algorithms applied to historical disruption logs.

**Example — Three-Tier Risk Propagation Structure:**

```mermaid
flowchart LR
    A[Tier2 Supplier Financial Distress] --> B[Tier2 Supply Disruption]
    C[Natural Disaster Region X] --> B
    B --> D[Tier1 Raw Material Shortage]
    E[Tier1 Capacity Constraint] --> F[Tier1 Production Delay]
    D --> F
    F --> G[OEM Manufacturing Delay]
    H[Port Congestion] --> I[Inbound Logistics Delay]
    I --> G
    G --> J[Order Fulfillment Rate]
    K[Carrier Capacity Shortage] --> L[Outbound Distribution Delay]
    J --> M[Customer Service Level]
    L --> M
```

Each arrow corresponds to a conditional dependency to be quantified in a CPT; for example, $P(\text{Tier1 Production Delay} \mid \text{Tier1 Raw Material Shortage}, \text{Tier1 Capacity Constraint})$ would be a table with one row per combination of parent states.

### Inference Mechanisms

**Exact Inference**

For small-to-moderate networks, exact inference algorithms compute posterior probabilities precisely:

- **Variable elimination**: sequentially sums out (marginalizes) non-query variables from the joint factorization, exploiting the graph structure to avoid full joint enumeration.
- **Junction tree (clique tree) algorithm**: converts the DAG into an undirected, triangulated tree of cliques, enabling efficient exact inference even in networks with multiple parents per node (a common feature in risk networks, since a disruption node often has several contributing causes).

Exact inference complexity is exponential in the **treewidth** of the moralized, triangulated graph, meaning highly interconnected risk networks (dense cross-tier dependencies) can become computationally expensive to solve exactly. [Inference] For supply chain risk networks with more than roughly 30-50 densely connected nodes, practitioners commonly favor approximate inference for tractability, though the exact threshold depends heavily on the specific graph's connectivity pattern.

**Approximate Inference**

- **Monte Carlo sampling** (e.g., **likelihood weighting**, **Gibbs sampling**): generates samples from the joint distribution consistent with observed evidence, estimating posterior probabilities from sample frequencies. This scales better to large, densely connected risk networks than exact methods.
- **Loopy belief propagation**: applies the belief propagation message-passing algorithm even on graphs with cycles (after moralization), often converging to good approximations in practice despite lacking the exact convergence guarantees that hold on tree-structured graphs.

**Example — Diagnostic Inference:**

Given observed evidence that "Order Fulfillment Rate" has dropped sharply this month, diagnostic inference computes the posterior probability of each potential root cause:

$$P(\text{Tier2 Financial Distress} \mid \text{Low Fulfillment Rate}) \quad \text{vs.} \quad P(\text{Port Congestion} \mid \text{Low Fulfillment Rate})$$

By comparing these posteriors (computed via Bayes' rule applied through the network's factorization), a risk analyst can rank likely root causes to prioritize investigation — this is the core value proposition of BN-based root-cause analysis over simple correlation-based dashboards, since the BN accounts for the full causal path structure rather than pairwise statistical association alone.

### Parameter Estimation and Structure Learning

- **Parameter learning** (given a fixed structure): CPT entries are estimated from historical incident data using **Maximum Likelihood Estimation (MLE)** when data is complete, or **Expectation-Maximization (EM)** when some incident data is missing or latent (e.g., root cause of a historical delay was never definitively confirmed).
- **Structure learning** (learning the DAG itself from data): two broad approaches —
  - **Constraint-based methods** (e.g., the PC algorithm): use conditional independence tests on historical data to infer which edges should exist.
  - **Score-based methods** (e.g., hill-climbing with BIC or BDeu scoring): search the space of possible DAGs to maximize a fit score penalized for complexity.
- In practice, supply chain risk BNs are frequently built as **hybrid models**: domain experts specify the initial DAG structure based on known process flows and causal logic, while CPT parameters are estimated or refined from historical ERP, logistics, and incident-tracking data. [Inference] Pure data-driven structure learning is less common in this domain because historical supply chain disruption data is often sparse, unbalanced (rare high-impact events), and confounded by unrecorded contextual factors, making expert-elicited structure a more reliable practical starting point.

### Handling Continuous and Hybrid Variables

Many supply chain risk metrics are continuous (e.g., lead time in days, financial loss in dollars) rather than discrete. Two standard extensions:

- **Discretization**: continuous variables are binned into discrete states (e.g., "delay: 0-2 days / 3-7 days / >7 days"), simplifying CPT specification at the cost of information loss at bin boundaries.
- **Gaussian Bayesian Networks / Conditional Linear Gaussian (CLG) models**: represent continuous nodes with (conditional) Gaussian distributions, allowing exact inference for networks with a mix of discrete and continuous nodes under specific structural constraints (discrete nodes cannot have continuous parents in the standard CLG formulation).

### Dynamic Bayesian Networks (DBNs) for Temporal Risk Propagation

Supply chain risk evolves over time, and a static BN captures only a single time-slice snapshot. **Dynamic Bayesian Networks** extend the framework by replicating the network structure across discrete time steps and adding temporal edges (typically first-order Markov: $X_t$ depends on $X_{t-1}$):

$$P(X_{0:T}) = P(X_0) \prod_{t=1}^{T} P(X_t \mid X_{t-1})$$

This enables modeling of risk states that persist or evolve — e.g., a supplier's financial distress risk this quarter depends probabilistically on its financial distress state last quarter, in addition to current external shocks. DBNs are the natural bridge between static risk-propagation BNs and full discrete-event or agent-based supply chain simulation models, and are structurally related to **Hidden Markov Models (HMMs)** as a special case with a single hidden state variable.

### Comparison to Related Techniques

| Technique | Captures Causality | Handles Uncertainty | Temporal Dynamics | Typical Use |
| --- | --- | --- | --- | --- |
| Bayesian Network | Yes (via DAG) | Yes (probabilistic) | No (static) | Root-cause & propagation snapshot |
| Dynamic Bayesian Network | Yes | Yes | Yes | Evolving risk states over time |
| FMEA (Failure Mode and Effects Analysis) | Partial (qualitative) | Limited (ordinal scoring) | No | Structured qualitative risk ranking |
| Monte Carlo Simulation | No inherent causal structure | Yes | Optional | Aggregate outcome distribution under uncertainty |
| System Dynamics | Yes (feedback loops) | Limited (typically deterministic) | Yes (continuous time) | Long-run structural feedback effects |

### Practical Implementation Pattern (Python, `pgmpy`)

```python
from pgmpy.models import DiscreteBayesianNetwork
from pgmpy.factors.discrete import TabularCPD
from pgmpy.inference import VariableElimination

# Define structure
model = DiscreteBayesianNetwork([
    ('Tier2_Disruption', 'Tier1_Shortage'),
    ('Tier1_Shortage', 'Production_Delay'),
    ('Port_Congestion', 'Production_Delay'),
    ('Production_Delay', 'Fulfillment_Rate')
])

# Define CPTs (illustrative binary states: 0 = No/Low, 1 = Yes/High)
cpd_t2 = TabularCPD('Tier2_Disruption', 2, [[0.9], [0.1]])
cpd_port = TabularCPD('Port_Congestion', 2, [[0.85], [0.15]])
cpd_t1 = TabularCPD('Tier1_Shortage', 2,
                     [[0.95, 0.2], [0.05, 0.8]],
                     evidence=['Tier2_Disruption'], evidence_card=[2])
cpd_prod = TabularCPD('Production_Delay', 2,
                       [[0.97, 0.6, 0.5, 0.05],
                        [0.03, 0.4, 0.5, 0.95]],
                       evidence=['Tier1_Shortage', 'Port_Congestion'],
                       evidence_card=[2, 2])
cpd_fulfill = TabularCPD('Fulfillment_Rate', 2,
                          [[0.98, 0.3], [0.02, 0.7]],
                          evidence=['Production_Delay'], evidence_card=[2])

model.add_cpds(cpd_t2, cpd_port, cpd_t1, cpd_prod, cpd_fulfill)
model.check_model()

# Diagnostic inference: given low fulfillment, what's P(Tier2 disruption)?
infer = VariableElimination(model)
result = infer.query(variables=['Tier2_Disruption'], evidence={'Fulfillment_Rate': 1})
print(result)
```

This pattern generalizes directly to larger tiered networks; `pgmpy` supports exact inference (variable elimination, belief propagation) and approximate sampling-based inference for larger models. Behavior of specific library functions may vary slightly across `pgmpy` versions, so version-specific API details should be checked against current documentation before production use.

### Risk Propagation Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" font-family="Arial, sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Bayesian Network Risk Propagation Across Tiers (svg_diagram)</text>
<rect x="20" y="60" width="140" height="50" rx="6" fill="#fde2e2" stroke="#c0392b" stroke-width="1.5" />
<text x="90" y="80" text-anchor="middle" font-size="11" fill="#1a1a1a">Tier 2 Supplier</text>
<text x="90" y="95" text-anchor="middle" font-size="11" fill="#1a1a1a">Disruption</text>
<rect x="200" y="60" width="140" height="50" rx="6" fill="#fdebd0" stroke="#d35400" stroke-width="1.5" />
<text x="270" y="80" text-anchor="middle" font-size="11" fill="#1a1a1a">Tier 1 Material</text>
<text x="270" y="95" text-anchor="middle" font-size="11" fill="#1a1a1a">Shortage</text>
<rect x="200" y="150" width="140" height="50" rx="6" fill="#fdebd0" stroke="#d35400" stroke-width="1.5" />
<text x="270" y="170" text-anchor="middle" font-size="11" fill="#1a1a1a">Port</text>
<text x="270" y="185" text-anchor="middle" font-size="11" fill="#1a1a1a">Congestion</text>
<rect x="380" y="105" width="140" height="50" rx="6" fill="#fcf3cf" stroke="#b7950b" stroke-width="1.5" />
<text x="450" y="125" text-anchor="middle" font-size="11" fill="#1a1a1a">Production</text>
<text x="450" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Delay</text>
<rect x="560" y="105" width="140" height="50" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="630" y="125" text-anchor="middle" font-size="11" fill="#1a1a1a">Fulfillment</text>
<text x="630" y="140" text-anchor="middle" font-size="11" fill="#1a1a1a">Rate</text>
<line x1="160" y1="85" x2="198" y2="85" stroke="#555" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="270" y1="110" x2="270" y2="148" stroke="#555" stroke-width="0" />
<line x1="340" y1="85" x2="420" y2="120" stroke="#555" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="340" y1="175" x2="420" y2="140" stroke="#555" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="520" y1="130" x2="558" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#arrow)" />

<text x="360" y="260" text-anchor="middle" font-size="10" fill="#555">Forward arrows: predictive (causal) inference. Reverse queries: diagnostic (root-cause) inference.</text>

</svg>

### Practical Considerations and Limitations

- **DAG acyclicity constraint**: real supply chain risk feedback loops (e.g., a delay causes expediting costs, which strains supplier finances, which increases future delay risk) are inherently cyclic; standard static BNs cannot represent feedback directly and require either a Dynamic Bayesian Network (unrolling the cycle across time steps) or a different formalism (e.g., system dynamics) to capture true feedback loops.
- **Data sparsity for rare, high-impact events**: catastrophic supply chain disruptions (e.g., a Tier 2 supplier's factory fire) are by nature low-frequency, meaning CPT parameters for such nodes often rely heavily on expert elicitation rather than robust historical estimation, introducing subjective uncertainty into the model's outputs.
- **Sensitivity to structural assumptions**: because inference results depend entirely on the assumed DAG structure, an incorrectly specified causal edge (e.g., omitting a real dependency, or assuming a spurious one) can produce confidently wrong risk propagation estimates; sensitivity analysis and expert structural validation are standard mitigations.
- **Computational scaling**: as noted under inference mechanisms, exact inference tractability degrades with network density and treewidth; large enterprise-scale, multi-tier risk networks with hundreds of nodes typically require approximate inference or network decomposition into modular sub-networks joined at key interface variables.

### Related Topics

- Dynamic Bayesian Networks and Hidden Markov Models for temporal risk evolution
- Monte Carlo simulation for supply chain disruption impact quantification
- Structural equation modeling and causal inference (Pearl's do-calculus) for supply chain root-cause analysis
- Network centrality and graph analytics for identifying critical propagation nodes
- Failure Mode and Effects Analysis (FMEA) as a complementary qualitative risk framework
- Digital twin architectures incorporating probabilistic risk models
- Multi-echelon inventory optimization under correlated supply risk