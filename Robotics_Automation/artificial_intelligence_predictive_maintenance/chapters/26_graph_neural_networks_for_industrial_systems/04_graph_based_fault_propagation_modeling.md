## Graph Based Fault Propagation Modeling

### Overview

Graph-based fault propagation modeling addresses a task distinct from general spatio-temporal forecasting or per-component health prediction: explicitly modeling how a fault or anomaly originating at one component spreads through an industrial system's graph structure to affect other components over time. Where general spatio-temporal GNNs (covered separately) predict future sensor values or RUL at each node, fault propagation modeling focuses specifically on characterizing the pathways, timing, and severity attenuation by which a localized disturbance influences the rest of the system — supporting root-cause localization (which component's fault explains the observed system-wide pattern), propagation forecasting (which components will be affected next and when), and cascading-failure risk assessment (whether a fault is likely to trigger a chain reaction of subsequent failures).

### Key Points

- **Propagation as a directed diffusion process**: Fault effects typically propagate along specific physical or functional pathways (not uniformly across the whole graph), motivating models that respect edge direction and can represent attenuation and delay along each pathway.
- **Root-cause localization**: Given an observed pattern of anomalies across multiple components, graph-based propagation models can be used inversely — to infer which upstream node most likely originated the disturbance, by comparing observed patterns against learned or simulated propagation signatures.
- **Cascading failure risk**: Some faults propagate benignly (attenuating quickly, affecting only immediate neighbors) while others can trigger cascading failures (amplifying or triggering additional faults along the propagation path); distinguishing these requires modeling propagation dynamics beyond simple correlation.
- **Message-passing as propagation simulation**: The same message-passing mechanism used for representation learning in GCNs can be repurposed as an explicit simulation of fault propagation, where each message-passing step corresponds to one discrete time increment of physical propagation.
- **Combining physical priors with learned dynamics**: Rather than learning propagation dynamics purely from data, physical propagation models (e.g., known transit-time formulas for fluid systems, known vibration transmission characteristics for mechanical systems) can be incorporated as structural priors that constrain or initialize the learned model.
- **Graph-based root-cause vs. black-box classification**: Framing root-cause analysis as inference over an explicit propagation graph provides interpretability (an inferred propagation path, not just a classification label) that is valuable for maintenance decision-making and post-incident analysis.

### Fault Propagation as Directed Message Passing

**Fault Propagation via Message Passing (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Fault Propagation as Directed Message Passing (svg_diagram)</text>


<text x="150" y="55" font-family="sans-serif" font-size="12" text-anchor="middle">t = 0 (fault origin)</text>

<circle cx="150" cy="110" r="24" fill="`#991b1b`" stroke="`#7f1d1d`" stroke-width="2" />

<text x="150" y="115" font-family="sans-serif" font-size="10" fill="white" text-anchor="middle">V1</text>

<circle cx="90" cy="200" r="20" fill="`#e5e7eb`" stroke="`#9ca3af`" />

<text x="90" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">P1</text>

<circle cx="210" cy="200" r="20" fill="`#e5e7eb`" stroke="`#9ca3af`" />

<text x="210" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">T1</text>

<line x1="140" y1="130" x2="100" y2="182" stroke="`#9ca3af`" stroke-width="1.5" />

<line x1="160" y1="130" x2="200" y2="182" stroke="`#9ca3af`" stroke-width="1.5" />


<line x1="290" y1="150" x2="360" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#fp)" />


<text x="450" y="55" font-family="sans-serif" font-size="12" text-anchor="middle">t = 1 (1-hop propagated)</text>

<circle cx="450" cy="110" r="24" fill="`#f59e0b`" stroke="`#b45309`" stroke-width="2" />

<text x="450" y="115" font-family="sans-serif" font-size="10" fill="white" text-anchor="middle">V1</text>

<circle cx="390" cy="200" r="20" fill="`#fca5a5`" stroke="`#991b1b`" stroke-width="2" />

<text x="390" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">P1</text>

<circle cx="510" cy="200" r="20" fill="`#e5e7eb`" stroke="`#9ca3af`" />

<text x="510" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">T1</text>

<line x1="440" y1="130" x2="400" y2="182" stroke="`#991b1b`" stroke-width="2" />

<line x1="460" y1="130" x2="500" y2="182" stroke="`#9ca3af`" stroke-width="1.5" />


<line x1="590" y1="150" x2="660" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#fp)" />


<text x="750" y="55" font-family="sans-serif" font-size="12" text-anchor="middle">t = 2 (2-hop, attenuated)</text>

<circle cx="750" cy="110" r="24" fill="`#fde68a`" stroke="`#b45309`" stroke-width="2" />

<text x="750" y="115" font-family="sans-serif" font-size="10" text-anchor="middle">V1</text>

<circle cx="690" cy="200" r="20" fill="`#f59e0b`" stroke="`#b45309`" stroke-width="2" />

<text x="690" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">P1</text>

<circle cx="810" cy="200" r="20" fill="`#fde68a`" stroke="`#b45309`" stroke-width="2" />

<text x="810" y="205" font-family="sans-serif" font-size="9" text-anchor="middle">T1</text>

<line x1="740" y1="130" x2="700" y2="182" stroke="`#b45309`" stroke-width="2" />

<line x1="760" y1="130" x2="800" y2="182" stroke="`#b45309`" stroke-width="1.5" />

<text x="450" y="340" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">Color intensity ~ fault severity; each step = one discrete propagation increment (message-passing round)</text>

</svg>

### Formal Propagation Model

A discrete-time fault propagation process on a directed graph $G = (V, E)$ can be modeled as a state-update equation, where $s_i(t) \in \mathbb{R}$ represents the fault/anomaly severity state of node $i$ at time $t$:

$$s_i(t+1) = f\left(s_i(t), \sum_{j \in \mathcal{N}^{in}(i)} \alpha_{ji} \cdot g\big(s_j(t)\big)\right)$$

where $\mathcal{N}^{in}(i)$ is the set of nodes with edges directed into $i$ (upstream neighbors), $\alpha_{ji}$ is a learned or physically-derived propagation weight/attenuation factor for the edge $j \to i$, $g(\cdot)$ is a function representing the "signal" a source node transmits, and $f(\cdot)$ combines the node's own current state with incoming propagated influence (potentially including a decay term for the node's own state absent external influence, and a nonlinearity to model saturation or threshold effects). This formulation makes explicit that propagation involves: (1) a source severity, (2) an edge-specific attenuation/delay factor, and (3) a combination rule at the receiving node — each of which can be learned from data, specified from physical models, or a combination of both.

### Root-Cause Localization via Inverse Propagation Inference

Given an observed pattern of anomaly scores or health-indicator deviations across multiple nodes at a point in time, root-cause localization asks: which node most likely originated this pattern, given the learned or specified propagation model? This can be framed as an inference problem — evaluating, for each candidate origin node $v_k$, the likelihood of the observed multi-node pattern under a forward simulation of the propagation model starting from a fault at $v_k$:

$$\hat{v}_{root} = \arg\max_{v_k \in V} \, P\big(\text{observed pattern} \mid \text{fault originated at } v_k\big)$$

In practice, this is often approximated by comparing the observed anomaly onset times and severities across nodes against the expected propagation delay and attenuation pattern for each candidate origin (i.e., which candidate origin's expected propagation signature best matches the observed timing and severity pattern across the graph), rather than exhaustively simulating full likelihood computation for every candidate.

### Graph-Based Root-Cause Localization Pipeline

```mermaid
flowchart TD
    A[Multi-node anomaly scores observed] --> B[Extract onset time and severity per node]
    B --> C[For each candidate origin node]
    C --> D[Simulate expected propagation pattern from that origin using learned/physical model]
    D --> E[Compare simulated pattern to observed pattern]
    E --> F{All candidates evaluated?}
    F -->|No| C
    F -->|Yes| G[Rank candidates by pattern match likelihood]
    G --> H[Report most likely root-cause node and inferred propagation path]
```

### Cascading Failure Risk Assessment

Beyond simple propagation, some fault patterns can trigger cascading effects — where a fault at one component increases the failure probability of a connected component beyond what simple signal propagation alone would predict (e.g., increased mechanical load on a downstream component due to an upstream component's degraded output, accelerating the downstream component's own degradation rate). Modeling this requires distinguishing between:

- **Signal propagation**: The observable sensor effect of a fault spreading (e.g., vibration transmitted through a shared shaft), which is what basic message-passing propagation models capture.
- **Failure-probability propagation**: The increased likelihood of a connected component itself developing a new, physically distinct fault as a consequence of the first fault's presence — a fundamentally different (and generally harder to model) phenomenon requiring either historical incident data documenting such cascades, or physically-informed models of load redistribution and stress transfer between connected components.

[Inference] Distinguishing genuine cascading failure risk from mere signal propagation typically requires historical incident data specifically documenting cascade events, since a purely data-driven correlation-based model trained on routine operational data may not have observed enough actual cascading failure incidents to learn this distinction reliably; this is a known limitation acknowledged in the reliability engineering literature rather than a fully solved problem, and physically-informed structural/mechanical models often supplement data-driven approaches for this specific sub-task.

### Example: Learnable Propagation Model via Gated Message Passing

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch_geometric.nn import MessagePassing

class FaultPropagationLayer(MessagePassing):
    def __init__(self, hidden_dim):
        super().__init__(aggr='add', flow='source_to_target')
        self.edge_weight_net = nn.Sequential(
            nn.Linear(hidden_dim * 2, hidden_dim),
            nn.ReLU(),
            nn.Linear(hidden_dim, 1),
            nn.Sigmoid()  # attenuation factor in [0, 1]
        )
        self.update_gate = nn.Sequential(
            nn.Linear(hidden_dim * 2, hidden_dim),
            nn.Sigmoid()
        )
        self.candidate = nn.Linear(hidden_dim * 2, hidden_dim)

    def forward(self, x, edge_index):
        # x: (N, hidden_dim) current severity/state representation
        return self.propagate(edge_index, x=x)

    def message(self, x_i, x_j):
        # x_j: source node state, x_i: target node state
        alpha = self.edge_weight_net(torch.cat([x_i, x_j], dim=-1))  # learned attenuation
        return alpha * x_j

    def update(self, aggr_out, x):
        gate = self.update_gate(torch.cat([x, aggr_out], dim=-1))
        candidate_state = torch.tanh(self.candidate(torch.cat([x, aggr_out], dim=-1)))
        return gate * candidate_state + (1 - gate) * x  # GRU-style state update


class FaultPropagationSimulator(nn.Module):
    def __init__(self, input_dim, hidden_dim, num_propagation_steps):
        super().__init__()
        self.input_proj = nn.Linear(input_dim, hidden_dim)
        self.prop_layer = FaultPropagationLayer(hidden_dim)
        self.num_steps = num_propagation_steps
        self.severity_head = nn.Linear(hidden_dim, 1)

    def forward(self, x0, edge_index):
        # x0: (N, input_dim) initial fault indicator (e.g., one-hot at origin node)
        h = self.input_proj(x0)
        trajectory = [self.severity_head(h).squeeze(-1)]
        for _ in range(self.num_steps):
            h = self.prop_layer(h, edge_index)
            trajectory.append(self.severity_head(h).squeeze(-1))
        return torch.stack(trajectory, dim=1)  # (N, num_steps+1) severity over simulated time
```

Training against observed multi-node severity trajectories from historical incidents:

```python
model = FaultPropagationSimulator(input_dim=4, hidden_dim=32, num_propagation_steps=5)
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.MSELoss()

for incident in historical_incident_loader:
    # incident.x0: (N, input_dim) initial state at fault onset
    # incident.severity_trajectory: (N, num_steps+1) observed severity over time
    optimizer.zero_grad()
    predicted_trajectory = model(incident.x0, incident.edge_index)
    loss = criterion(predicted_trajectory, incident.severity_trajectory)
    loss.backward()
    optimizer.step()


def localize_root_cause(model, observed_pattern, edge_index, candidate_origins):
    """Score each candidate origin by how well simulated propagation matches observed pattern."""
    scores = {}
    for origin_idx in candidate_origins:
        x0 = torch.zeros(observed_pattern.size(0), model.input_proj.in_features)
        x0[origin_idx, 0] = 1.0  # one-hot fault indicator at candidate origin
        simulated = model(x0, edge_index)
        scores[origin_idx] = -F.mse_loss(simulated, observed_pattern).item()
    return max(scores, key=scores.get), scores
```

### Output

Given historical incident data documenting a known fault origin and its subsequent multi-node severity trajectory, the trained propagation simulator learns edge-specific attenuation factors that can be inspected directly (via the `edge_weight_net` output for each edge) to reveal which pathways carry fault influence most strongly. Applied to a new, unlabeled anomaly pattern, the root-cause localization function ranks candidate origin nodes by how well a simulated propagation from each explains the observed pattern, returning both a most-likely root cause and — because the underlying model is graph-structured rather than a black-box classifier — an explicit simulated propagation path and timing that can be directly reviewed by a maintenance engineer.

### Common Pitfalls

- Training a propagation model exclusively on routine operational (non-fault) correlation data and applying it to genuine fault propagation inference, when the dynamics of correlated normal variation and genuine fault propagation are not necessarily the same phenomenon — a propagation model intended for root-cause analysis should ideally be trained or validated on actual historical fault/incident data where available.
- Treating all edges as having symmetric, equal propagation strength when physical asymmetry (e.g., flow direction) genuinely differs in each direction, producing an inaccurate root-cause ranking that does not respect the true directional propagation physics.
- Conflating signal propagation (observable sensor effect spreading) with failure-probability propagation (cascading risk of new faults), and using a model validated only on the former to make claims about the latter, which the model was not designed or trained to capture.
- Over-relying on a purely data-driven propagation model without incorporating available physical priors (known transit times, known transmission mechanisms), when such priors could substantially constrain and improve a model trained on a limited number of historical incidents.
- Reporting root-cause localization results as definitive without conveying uncertainty; especially with limited historical incident data, several candidate origins may produce similarly plausible simulated patterns, and this ambiguity should be communicated rather than collapsed into a single confident answer.

### Comparison: Propagation Modeling Approaches

| Approach | Requires historical incident/fault data | Captures directional asymmetry | Provides interpretable propagation path | Suited for cascading-failure risk |
| --- | --- | --- | --- | --- |
| Simple correlation-based association | No (routine data suffices) | No (typically symmetric) | Limited | No |
| Learned directed message-passing simulator | Yes, ideally with fault incidents | Yes | Yes (edge weights, trajectory) | Partially, with sufficient incident data |
| Physics-informed propagation model | No (uses domain equations) | Yes, by construction | Yes | Yes, if physical load-transfer modeled |
| Hybrid physics-informed + learned | Beneficial but not strictly required | Yes | Yes | Best-suited, combines both strengths |

**Related Topics**

- Physics-Informed Neural Networks for Propagation Dynamics
- DCRNN Diffusion Convolution for Directed Propagation Graphs
- Historical Incident Data Curation for Fault Propagation Model Training
- Cascading Failure Risk Modeling in Reliability Engineering
- Interpretable Root-Cause Analysis and Maintenance Decision Support
- Message-Passing Neural Networks (MPNN) General Framework