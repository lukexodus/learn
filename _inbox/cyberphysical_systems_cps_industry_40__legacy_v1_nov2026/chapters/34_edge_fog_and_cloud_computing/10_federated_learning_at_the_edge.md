## Federated Learning at the Edge


### Overview and Definitions

**Federated Learning (FL)** is a distributed machine-learning paradigm in which many participants (*clients*) collaboratively train a shared model while their raw training data stays where it was generated. Clients compute updates locally and send only model parameters or gradients to an *aggregator*, which combines them into an improved *global model* and redistributes it. The foundational algorithm, Federated Averaging (FedAvg), was introduced by McMahan et al. (2017).

**Federated Learning at the Edge** applies this paradigm to the edge tier of a Cyber-Physical System (CPS): sensor nodes, machine controllers, industrial gateways and plant-level servers act as clients, and fog or cloud nodes act as aggregators.

**Refresher: the edge-fog-cloud continuum.** Computation is spread across tiers. The *edge* is at or near sensors and actuators, the *fog* is plant-level or regional aggregation nodes, and the *cloud* is elastic centralized compute. FL uses this hierarchy so that data stays low in the stack while model knowledge flows up and down.

**Core properties**

- **Data locality:** raw data never leaves the client, which reduces exposure and bandwidth.
- **Collaborative model improvement:** the global model benefits from data diversity across machines, lines and sites.
- **Iterative protocol:** training proceeds in communication rounds, not a single transfer.
- **Not automatically private:** model updates can leak information, so FL is typically combined with secure aggregation and differential privacy (see Privacy).

### Motivation in CPS and Industry 4.0

| Driver | Explanation |
| --- | --- |
| Data sovereignty and IP | Process recipes, machine settings and product images are competitively sensitive. Plants and OEM customers often cannot, or will not, share raw data. |
| Regulation and contracts | Data-minimization duties (for example under GDPR for personal data) and contractual limits on data export favor keeping data local. Applicability depends on jurisdiction and data type. |
| Bandwidth and cost | High-rate vibration, audio and video streams are expensive to move. Model updates are typically orders of magnitude smaller than the raw data that produced them. |
| Fleet learning | Many identical machines (pumps, spindles, AGVs) each see few failures. Pooling knowledge across the fleet improves detection of rare faults. |
| Heterogeneity capture | Different sites have different operating conditions. FL exposes the model to this diversity without centralizing the data. |
| Resilience | Local training and inference continue when WAN links fail, and updates are synchronized opportunistically. |
| Continuous adaptation | Models can follow concept drift (wear, seasonal conditions, new product variants) using fresh local data. |

### Federated Learning Taxonomy

#### By Data Partitioning

| Type | Partitioning | Industrial example |
| --- | --- | --- |
| Horizontal FL | Same feature space, different samples | Many plants with the same sensor set train one fault classifier |
| Vertical FL | Same entities, different features per party | An OEM holds machine design data and the operator holds process data for the same machines; training needs entity alignment (for example private set intersection) |
| Federated transfer learning | Little overlap in samples and features | Adapting a model from a data-rich domain to a data-poor site |

#### Cross-Device vs. Cross-Silo

| Aspect | Cross-device | Cross-silo |
| --- | --- | --- |
| Clients | Thousands to millions of devices (sensors, phones, wearables) | Few to dozens of organizations or plants |
| Availability | Intermittent; clients are sampled each round | Usually high; full participation common |
| Per-client compute | Constrained (MCU to small SoC) | Servers or industrial PCs |
| State | Typically stateless clients | Stateful, persistent clients |
| Main challenges | Dropouts, communication, energy | Governance, trust, legal agreements, non-IID data |
| Typical CPS example | Fleet of smart sensor nodes or AMRs | Several factories or an OEM and its customers |

#### Comparison with Related Paradigms

| Paradigm | Where data lives | What is exchanged | Notes |
| --- | --- | --- | --- |
| Centralized learning | Pooled in one place | Raw data | Simplest, highest accuracy ceiling, highest privacy and bandwidth cost |
| Federated learning | Stays on clients | Model updates | Needs an aggregator; iterative |
| Split learning | Stays on clients | Intermediate activations and gradients at a *cut layer* | Offloads compute to the server; per-step communication |
| Decentralized / gossip learning | Stays on peers | Model updates between neighbors | No central server; slower consensus [Inference on convergence behavior depends on topology] |

### Topology on the Edge-Fog-Cloud Continuum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#0f172a">Hierarchical Federated Learning Topology (svg_diagram)</text>
<rect x="300" y="46" width="200" height="60" rx="8" fill="#dbeafe" stroke="#334155" stroke-width="1.5" />
<text x="400" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Cloud</text>
<text x="400" y="92" text-anchor="middle" font-size="12" fill="#0f172a">Global aggregator / registry</text>
<rect x="40" y="154" width="380" height="222" rx="10" fill="none" stroke="#64748b" stroke-width="1.2" stroke-dasharray="6 4" />
<rect x="430" y="154" width="330" height="222" rx="10" fill="none" stroke="#64748b" stroke-width="1.2" stroke-dasharray="6 4" />
<rect x="120" y="170" width="220" height="56" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="230" y="194" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Fog aggregator A</text>
<text x="230" y="212" text-anchor="middle" font-size="12" fill="#0f172a">Plant-level server</text>
<rect x="460" y="170" width="220" height="56" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="570" y="194" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Fog aggregator B</text>
<text x="570" y="212" text-anchor="middle" font-size="12" fill="#0f172a">Plant-level server</text>
<rect x="60" y="300" width="100" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="110" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="110" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<rect x="180" y="300" width="100" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="230" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="230" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<rect x="300" y="300" width="100" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="350" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="350" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<rect x="450" y="300" width="90" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="495" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="495" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<rect x="555" y="300" width="90" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="600" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="600" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<rect x="660" y="300" width="90" height="56" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="705" y="324" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Client</text>
<text x="705" y="342" text-anchor="middle" font-size="11" fill="#0f172a">local data</text>
<line x1="400" y1="106" x2="230" y2="170" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="400" y1="106" x2="570" y2="170" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<text x="400" y="140" text-anchor="middle" font-size="11" fill="#0f172a">down: global model</text>
<text x="400" y="154" text-anchor="middle" font-size="11" fill="#0f172a">up: model update</text>
<line x1="230" y1="226" x2="110" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="230" y1="226" x2="230" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="230" y1="226" x2="350" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="570" y1="226" x2="495" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="570" y1="226" x2="600" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />
<line x1="570" y1="226" x2="705" y2="300" stroke="#334155" stroke-width="1.5" marker-start="url(#fla)" marker-end="url(#fla)" />

<text x="230" y="368" text-anchor="middle" font-size="11" fill="`#475569`">Plant A zone</text>

<text x="595" y="368" text-anchor="middle" font-size="11" fill="`#475569`">Plant B zone</text>

<text x="400" y="410" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">Raw data stays at clients; only model updates traverse the tiers.</text>

</svg>

#### Hierarchical FL

With partial aggregation at fog nodes, clients synchronize with a nearby aggregator frequently, and aggregators synchronize with the cloud less often. This cuts wide-area traffic and keeps data inside a plant's trust and network zone. For aggregator $\ell$ with client set $\mathcal{C}_\ell$ and $n_\ell = \sum_{k \in \mathcal{C}_\ell} n_k$:

$$w^{\ell} = \sum_{k \in \mathcal{C}_\ell} \frac{n_k}{n_\ell}\, w^{k}, \qquad w = \sum_{\ell} \frac{n_\ell}{n}\, w^{\ell}$$

A typical schedule runs $\tau_1$ local steps between client-to-fog aggregations and $\tau_2$ fog aggregations between fog-to-cloud synchronizations. Larger $\tau$ values save communication but increase divergence between groups.

### Mathematical Foundations

#### Federated Objective

For $K$ clients, where client $k$ holds a dataset $\mathcal{P}_k$ with $n_k = \lvert \mathcal{P}_k \rvert$ samples and $n = \sum_k n_k$:

$$\min_{w} F(w) = \sum_{k=1}^{K} \frac{n_k}{n}\, F_k(w), \qquad F_k(w) = \frac{1}{n_k} \sum_{i \in \mathcal{P}_k} \ell(w; x_i, y_i)$$

If client data were identically distributed (IID), each $F_k$ would approximate $F$. In practice, data are non-IID, so local optima diverge from the global optimum.

#### FedAvg

Hyperparameters: client fraction $C$, local epochs $E$, local batch size $B$, learning rate $\eta$.



```
Server executes:
  initialize w_0
  for each round t = 0, 1, ..., R-1:
      m   <- max(round(C * K), 1)
      S_t <- random subset of m clients
      for each client k in S_t (in parallel):
          w_{t+1}^k <- ClientUpdate(k, w_t)
      n_S     <- sum of n_k over k in S_t
      w_{t+1} <- sum over k in S_t of (n_k / n_S) * w_{t+1}^k

ClientUpdate(k, w):
  split local data P_k into batches of size B
  for epoch i = 1 .. E:
      for each batch b:
          w <- w - eta * grad_loss(w; b)
  return w
```

Equivalently, in update form with $\Delta_k = w_{t+1}^{k} - w_t$:

$$w_{t+1} = w_t + \sum_{k \in S_t} \frac{n_k}{n_S}\, \Delta_k$$

*FedSGD* is the special case of one local gradient step per round. FedAvg trades extra local computation for fewer communication rounds.

#### Generalized Server Optimizers (FedOpt)

Treat the averaged update $\bar{\Delta}_t$ as a pseudo-gradient and apply a server-side optimizer:

$$w_{t+1} = w_t + \eta_g \cdot \mathrm{ServerOpt}(\bar{\Delta}_t)$$

Examples are server momentum (FedAvgM), FedAdam, FedYogi and FedAdagrad. These often help with heterogeneous data, but the benefit is task-dependent.

#### Convergence Intuition

For smooth, strongly convex objectives, FedAvg converges at a rate of roughly $O(1/T)$ with suitably decaying step sizes, but with non-IID data the number of local steps introduces a drift error. More local epochs reduce communication but widen the gap between local and global solutions. The exact bounds depend on assumptions, and neural-network training lacks such guarantees, so tune $E$ empirically.

### Anatomy of a Training Round

```mermaid
sequenceDiagram
    participant S as Aggregation server
    participant C1 as Client 1
    participant C2 as Client 2
    participant Cn as Client n
    S->>S: Select clients for round t
    S->>C1: Send global model w_t and config
    S->>C2: Send global model w_t and config
    S->>Cn: Send global model w_t and config
    par Local training
        C1->>C1: Train E epochs on local data
    and
        C2->>C2: Train E epochs on local data
    and
        Cn->>Cn: Train E epochs on local data
    end
    C1-->>S: Update (optionally clipped, masked, compressed)
    C2-->>S: Update (optionally clipped, masked, compressed)
    Cn--x S: Dropped or timed out
    S->>S: Aggregate received updates
    S->>S: Evaluate, log and update model registry
```

**Round stages**

1. **Eligibility check:** clients report availability (idle, power, link quality).
2. **Selection:** the server samples participants.
3. **Broadcast:** the server sends the model plus hyperparameters (epochs, learning rate, clipping bound).
4. **Local training:** clients train on local data, ideally in low-priority or idle time so real-time control tasks are not disturbed.
5. **Upload:** clients send compressed, optionally masked or noised updates.
6. **Aggregation:** the server combines updates after a quorum or a deadline.
7. **Evaluation and release:** the new model is validated before being promoted.

### Algorithms and Variants

| Algorithm | Idea | Addresses |
| --- | --- | --- |
| FedAvg | Weighted average of locally trained models | Baseline |
| FedProx | Adds a proximal term limiting local drift | Heterogeneous data and variable local work |
| SCAFFOLD | Uses control variates to correct client drift | Strong non-IID drift |
| FedNova | Normalizes updates by the number of local steps | Objective inconsistency with unequal local work |
| FedOpt family (FedAdam, FedYogi, FedAvgM) | Adaptive or momentum optimizers on the server | Faster, more stable convergence |
| FedBN | Keeps BatchNorm statistics local | Feature shift across clients |
| Personalization (Per-FedAvg, pFedMe, Ditto, FedPer, local fine-tuning) | Learn a global initialization plus client-specific components | Clients whose optimum differs from the global one |
| Clustered FL (for example IFCA) | Group similar clients and train one model per cluster | Multi-modal client populations |
| Asynchronous FL (FedAsync, FedBuff) | Aggregate updates as they arrive, with staleness weighting | Stragglers and intermittent clients |
| Hierarchical FL | Multi-tier aggregation | Wide-area traffic and trust zones |
| Knowledge-distillation FL (FedDF, FedMD) | Exchange predictions or distill into the global model | Heterogeneous model architectures |

**FedProx.** Each client minimizes

$$\min_{w} \; F_k(w) + \frac{\mu}{2}\,\lVert w - w_t \rVert^2$$

The coefficient $\mu$ controls how far local models may move from the current global model.

**SCAFFOLD.** Local steps are corrected by the difference between the server control variate $c$ and the client control variate $c_k$:

$$w \leftarrow w - \eta\,\big(g_k(w) - c_k + c\big)$$

This costs extra communication (control variates are the size of the model) and client state.

### Data Heterogeneity (Non-IID)

| Skew type | Description | Industrial example |
| --- | --- | --- |
| Label distribution skew | Clients see different class proportions | One plant sees mostly bearing faults, another mostly misalignment |
| Feature (covariate) shift | Same labels, different input distributions | Sensor mounting position or ambient noise differs |
| Concept shift | Same inputs, different labels | Different tolerance definitions for "defect" per site |
| Quantity skew | Very different dataset sizes | A busy line vs. a rarely used one |
| Temporal skew | Data collected in different periods | Seasonal or wear-related drift |

**Effects.** Slower and less stable convergence, client drift, accuracy that varies strongly across clients, and weight-divergence between local models.

**Simulating label skew with a Dirichlet partition.** A common experimental approach draws each class's client proportions from $\mathrm{Dir}(\alpha)$; small $\alpha$ (for example 0.1) gives extreme skew and large $\alpha$ approaches IID.

```python
import numpy as np

def dirichlet_partition(labels, num_clients, alpha, rng):
    """Return a list of index lists, one per client, with label skew controlled by alpha."""
    classes = np.unique(labels)
    idx_by_client = [[] for _ in range(num_clients)]
    for c in classes:
        idx_c = np.where(labels == c)[0]
        rng.shuffle(idx_c)
        p = rng.dirichlet(alpha * np.ones(num_clients))
        cuts = (np.cumsum(p) * len(idx_c)).astype(int)[:-1]
        for k, part in enumerate(np.split(idx_c, cuts)):
            idx_by_client[k].extend(part.tolist())
    return idx_by_client
```

**Mitigations.** FedProx or SCAFFOLD, server optimizers, fewer local epochs, personalization layers, clustering, and a small shared (non-sensitive or synthetic) dataset to stabilize training, where policy allows.

### Systems Heterogeneity and Client Selection

Edge clients differ in compute, memory, battery, link quality and availability. Under synchronous FL, the round time is set by the slowest participant:

$$T_{round} = \max_{k \in S_t}\big(T_k^{comp} + T_k^{comm}\big), \qquad T_k^{comp} = \frac{E\, n_k\, c}{f_k}, \qquad T_k^{comm} = \frac{V_{up}}{B_k^{up}} + \frac{V_{down}}{B_k^{down}}$$

where $c$ is cycles per sample, $f_k$ is the client CPU frequency, $V$ are transferred volumes and $B$ are bandwidths. A common dynamic-energy model for client compute is

$$E_k^{comp} = \kappa\, f_k^{2}\, c\, E\, n_k, \qquad E_k^{comm} = P_{tx}\,\frac{V_{up}}{B_k^{up}}$$

where $\kappa$ is a hardware-dependent switched-capacitance constant. Treat it as an approximate model.

**Mitigation strategies**

- **Deadline-based rounds:** accept only updates that arrive before a timeout, and over-select clients to compensate for dropouts.
- **Resource-aware selection:** prefer clients with sufficient battery, idle CPU and a good link, while correcting for the participation bias this introduces.
- **Utility-based selection:** prioritize clients with high training loss or informative data.
- **Partial work:** allow weaker clients to run fewer local steps (FedProx and FedNova handle this more gracefully than naive FedAvg).
- **Asynchronous or buffered aggregation:** do not wait for stragglers, weighting stale updates down.
- **Industrial scheduling:** run local training only in maintenance windows, idle shifts or on spare cores, and cap its CPU and network usage so control loops are unaffected.

### Communication Efficiency

Communication is usually the dominant cost in cross-device FL. For $K_r$ participating clients per round, $R$ rounds, downlink volume $V_{down}$ and uplink volume $V_{up}$ per client:

$$V_{total} = R \cdot K_r \cdot \big(V_{down} + V_{up}\big)$$

**Example (illustrative).** A model with $P = 10^6$ float32 parameters is 4 MB. With $K_r = 100$ and $R = 200$:

| Scheme | Per client per round | Total |
| --- | --- | --- |
| Uncompressed (4 MB down, 4 MB up) | 8 MB | $8 \times 100 \times 200 = 160{,}000$ MB, about 160 GB |
| Int8 uplink quantization (4 MB down, 1 MB up) | 5 MB | about 100 GB |
| Top-1% sparsified uplink (about 10,000 values at 8 B each, roughly 80 KB up) | about 4.08 MB | about 81.6 GB |

Once the uplink is compressed, the downlink dominates, so downlink compression and partial-model broadcast matter too.

**Techniques**

| Technique | Mechanism | Notes |
| --- | --- | --- |
| Quantization of updates | Lower-precision update values (for example 8-bit or stochastic quantization, QSGD) | Keep rounding unbiased where convergence analysis requires it |
| Sparsification | Send only top-$k$ entries by magnitude, with *error feedback* (accumulate unsent residuals locally) | Requires index overhead; residual state lives on the client |
| Structured updates and low-rank | Constrain updates to low-rank or random-mask subspaces | Reduces size before upload |
| Sketching | Compress updates with count-sketch style projections | Reduces uplink; may cost accuracy |
| More local computation | Increase $E$ to reduce rounds | Limited by client drift |
| Partial training | Freeze most layers and train only some (for example the last layers or biases) | Cuts compute, memory and communication together |
| Federated dropout / sub-model training | Each client trains a random sub-network | Reduces both directions |
| Delta encoding and entropy coding | Send updates relative to the global model, then compress | Cheap and often effective |
| Hierarchical aggregation | Aggregate in the fog before the WAN hop | Cuts wide-area bytes |

### Resource-Constrained Training on Edge Devices

**Refresher: TinyML** is machine learning on microcontrollers with kilobytes of RAM. **Quantization** represents weights and activations with fewer bits (for example int8 instead of float32). Both matter because on-device training is more demanding than inference.

Training memory is approximately

$$M_{train} \approx P\,(b_w + b_g + b_{opt}) + M_{act}$$

where $P$ is the parameter count, $b_w, b_g, b_{opt}$ are bytes per parameter for weights, gradients and optimizer state, and $M_{act}$ is stored activations for backpropagation.

| Optimizer (float32) | Bytes per parameter (weights + gradients + state) |
| --- | --- |
| Plain SGD | 8 |
| SGD with momentum | 12 |
| Adam | 16 |

A 1-million-parameter model with Adam needs about 16 MB before activations, which is far beyond an MCU but fine on a gateway. A 5,000-parameter model with Adam needs about 80 KB before activations.

**Edge-friendly approaches**

- **Train only a small part:** freeze a pre-trained feature extractor and federate only the classifier head, biases or small adapter modules.
- **Run FL on gateways, not sensors:** MCU sensor nodes stream features or run inference only, while a nearby gateway trains on their behalf and joins the federation.
- **Sparse and memory-efficient updates:** update selected layers or channels to avoid storing all activations.
- **Quantized or low-precision local training:** research prototypes exist, but accuracy and framework support vary [Inference on production readiness].
- **Non-gradient learners:** federated decision trees, k-means or statistical models for very small devices.
- **Research prototypes** of federated transfer learning on microcontrollers (for example TinyFedTL-style work) show feasibility for small models, though production tooling is limited.

### Privacy

#### Threats

FL protects raw data from transmission, but updates still reveal information:

| Attack | Description |
| --- | --- |
| Gradient/model inversion | Reconstructing training inputs from updates (shown most effectively for small batches and early training) |
| Membership inference | Determining whether a given record was in a client's training data |
| Property inference | Learning aggregate properties of a client's data |
| Honest-but-curious server | The aggregator inspects individual updates |

#### Secure Aggregation

Secure aggregation (Bonawitz et al., 2017) lets the server learn only the *sum* of client updates, not individual ones. The core idea is pairwise masking: for each pair of clients $(i, j)$ with $i < j$, a shared random vector $s_{ij}$ is derived from a key agreement. Client $i$ adds $+s_{ij}$ and client $j$ adds $-s_{ij}$ to its update, so masks cancel in the sum. Production protocols add key agreement, secret sharing to survive dropouts, and double masking to handle clients that vanish mid-round.

```python
import numpy as np

def mask_updates(updates, seed=123):
    """Toy pairwise masking. Real protocols derive seeds via key agreement,
    use modular integer arithmetic, and handle dropouts with secret sharing."""
    K = len(updates)
    masked = [u.astype(np.float64).copy() for u in updates]
    for i in range(K):
        for j in range(i + 1, K):
            s = np.random.default_rng([seed, i, j]).normal(size=updates[0].shape)
            masked[i] += s
            masked[j] -= s
    return masked

updates = [np.random.default_rng(k).normal(size=5) for k in range(4)]
masked = mask_updates(updates)
print(np.allclose(sum(updates), sum(masked)))   # True, up to floating-point error
```

#### Differential Privacy (DP)

**Refresher:** differential privacy bounds how much any single record can influence an output. A randomized mechanism $M$ is $(\varepsilon, \delta)$-DP if for neighboring datasets $D, D'$ and any output set $S$:

$$\Pr[M(D) \in S] \le e^{\varepsilon}\,\Pr[M(D') \in S] + \delta$$

In DP-FedAvg (user-level DP), each client update is clipped to an $\ell_2$ norm bound $C$ and Gaussian noise is added:

$$\tilde{\Delta}_k = \Delta_k \cdot \min\!\left(1, \frac{C}{\lVert \Delta_k \rVert_2}\right), \qquad \bar{\Delta}_t = \frac{1}{m}\left(\sum_{k \in S_t} \tilde{\Delta}_k + \mathcal{N}(0, \sigma^{2} C^{2} I)\right)$$

For a single Gaussian release with $\varepsilon < 1$, the classical condition is $\sigma \ge \sqrt{2\ln(1.25/\delta)}/\varepsilon$ (with sensitivity normalized to $C$). Across many rounds, privacy loss composes, so use a privacy accountant (moments accountant or Rényi DP) to track the cumulative $(\varepsilon, \delta)$. Subsampling clients each round amplifies privacy.

```python
import numpy as np

def dp_aggregate(deltas, clip_norm, noise_multiplier, rng):
    """Central DP aggregation: clip each client update, sum, add Gaussian noise, average."""
    clipped = []
    for d in deltas:
        norm = np.linalg.norm(d)
        clipped.append(d * min(1.0, clip_norm / (norm + 1e-12)))
    total = np.sum(clipped, axis=0)
    total = total + rng.normal(0.0, noise_multiplier * clip_norm, size=total.shape)
    return total / len(deltas)
```

The trade-off is accuracy vs. privacy: stronger privacy (smaller $\varepsilon$) needs more noise or more participants per round. DP can be applied centrally (trusted aggregator adds noise), locally (each client noises its own update, with a larger utility cost), or in distributed form combined with secure aggregation.

#### Other Protections

- **Homomorphic encryption (HE):** the server aggregates encrypted updates. It is secure but computationally and bandwidth heavy for large models.
- **Trusted execution environments (TEEs):** aggregation runs in attested hardware enclaves; trust shifts to the hardware vendor and is exposed to side-channel risks.
- **Data minimization and governance:** FL does not by itself make data anonymous. Contracts and access control remain necessary, and legal assessment should confirm applicability of data-protection and data-sharing regulations.

### Security and Robustness

| Attack | Goal | Mechanism |
| --- | --- | --- |
| Data poisoning | Degrade accuracy | Malicious clients train on corrupted data or flipped labels |
| Model poisoning | Corrupt global model | Send crafted, possibly scaled, updates |
| Backdoor / model replacement | Insert hidden trigger behavior | Boost a malicious update so it survives averaging |
| Sybil attack | Gain influence | Spawn many fake clients |
| Free-riding | Benefit without contributing | Send random or stale updates |
| Server compromise | Steal updates or alter the model | Attack the aggregator |

**Defenses**

- **Norm clipping/bounding** of updates, which also supports DP.
- **Robust aggregation:** coordinate-wise median, trimmed mean, Krum/Multi-Krum (select updates close to their neighbors), geometric median.
- **Anomaly screening** of updates (cosine similarity, norm outliers).
- **Client authentication and attestation:** device identity with certificates and secure boot or remote attestation so only genuine devices participate.
- **Authenticated, encrypted transport** (mutual TLS) and signed model artifacts.
- **Validation before release:** evaluate each candidate global model on a held-out trusted dataset and keep rollback available.

Caveats: with non-IID data, benign clients can look like outliers, so robust aggregators may discard useful minority updates. Secure aggregation hides individual updates and so conflicts with update-level screening unless combined with specialized protocols.

```python
import numpy as np

def trimmed_mean(updates, beta=0.1):
    """Coordinate-wise trimmed mean: drop the beta fraction of extreme values on each side."""
    U = np.sort(np.stack(updates), axis=0)
    k = int(beta * len(updates))
    return U[k:len(updates) - k].mean(axis=0)
```

### Reference Architecture for Industrial Deployment

#### Mapping to Plant Levels and Security Zones

| Level (ISA-95 / Purdue style) | FL role | Notes |
| --- | --- | --- |
| Sensors, actuators, PLCs (Levels 0-1) | Data sources; rarely trainers | Real-time control must not be disturbed |
| Edge gateway / industrial PC (Levels 2-3) | FL client and/or local aggregator | Trains on buffered local data in idle windows |
| Plant or site server (Level 3) | Fog aggregator | Inside the plant's trust zone |
| DMZ / enterprise (Levels 3.5-4) | Gateway for traffic leaving the plant | Conduits are firewalled per IEC 62443 zone-and-conduit principles |
| Cloud / data center | Global aggregator, model registry, MLOps | Receives only model updates and metrics |

#### Components

- **Client runtime:** data buffer (ring buffer or small local store), preprocessing, trainer, FL agent, resource monitor.
- **Aggregation service:** round orchestration, client registry, aggregation (optionally secure/DP), evaluation.
- **Model registry and artifact store:** versioning, signing, lineage (data windows, hyperparameters, round, client count).
- **Policy engine:** eligibility rules, participation quotas, privacy budget tracking.
- **Monitoring:** per-round participation, update norms, validation metrics, per-client performance and drift.
- **Update distribution:** staged rollout, canary clients, shadow mode and rollback.

#### Protocols and Deployment

- **Transport:** gRPC or HTTPS/2 (for example, Flower uses gRPC) or MQTT for light-weight, intermittently connected devices, always with mutual TLS in production.
- **Orchestration:** containers on gateways with K3s/KubeEdge or IoT edge runtimes, with OTA delivery of client code and models.
- **Local scheduling:** pin training to lower-priority cores or time windows, cap CPU and memory, and pause training on load spikes.
- **Offline behavior:** queue updates and resume when connected, and always keep the last known-good model for inference.

### Frameworks and Tooling

| Framework | Notes |
| --- | --- |
| Flower (`flwr`) | Framework-agnostic (PyTorch, TensorFlow, JAX, scikit-learn and others); supports simulation and real deployments; strategy abstraction for FedAvg, FedProx, FedAdam and others |
| TensorFlow Federated (TFF) | Research-oriented simulation and federated computation APIs |
| NVIDIA FLARE | Enterprise-oriented, with cross-silo workflows, provisioning and privacy features |
| OpenFL (Intel) | Cross-silo focus |
| FedML | Cross-device and cross-silo training, simulation and MLOps platform |
| FATE (WeBank) | Industrial FL with vertical FL and HE/secure computation support |
| PySyft / OpenMined | Privacy-preserving data science tooling |
| IBM Federated Learning | Enterprise FL library |
| Benchmarks | LEAF, FedScale (system and data heterogeneity), FLamby (healthcare silos) |

APIs change between releases, so consult current documentation before building on the examples below.

### Worked Example: FedAvg and FedProx Simulation

This NumPy simulation trains logistic regression on 10 simulated plants with quantity skew and feature shift, and compares FedAvg, FedProx and a centralized reference.

```python
import numpy as np

rng = np.random.default_rng(42)
D = 20  # features (a bias column is appended)

def sigmoid(z):
    return 1.0 / (1.0 + np.exp(-np.clip(z, -30, 30)))

w_true = rng.normal(size=D + 1)

def make_client(n, shift):
    X = rng.normal(loc=shift, scale=1.0, size=(n, D))
    X = np.hstack([X, np.ones((n, 1))])
    y = (sigmoid(X @ w_true) > rng.uniform(size=n)).astype(float)
    return X, y

# Quantity skew and covariate shift across 10 clients
sizes  = rng.integers(50, 500, size=10)
shifts = rng.normal(0.0, 0.7, size=10)
clients = [make_client(int(n), float(s)) for n, s in zip(sizes, shifts)]

X_test, y_test = make_client(2000, 0.0)   # neutral global test set

def local_train(w, X, y, epochs, lr, batch, mu=0.0, w_global=None):
    n = len(X)
    for _ in range(epochs):
        idx = rng.permutation(n)
        for s in range(0, n, batch):
            b = idx[s:s + batch]
            p = sigmoid(X[b] @ w)
            g = X[b].T @ (p - y[b]) / len(b)
            if mu > 0.0:
                g = g + mu * (w - w_global)       # FedProx proximal gradient
            w = w - lr * g
    return w

def fedavg(clients, rounds=40, frac=0.5, epochs=3, lr=0.1, batch=32, mu=0.0):
    w = np.zeros(D + 1)
    for _ in range(rounds):
        m = max(1, int(frac * len(clients)))
        sel = rng.choice(len(clients), m, replace=False)
        updates, sizes_sel = [], []
        for k in sel:
            X, y = clients[k]
            updates.append(local_train(w.copy(), X, y, epochs, lr, batch, mu, w))
            sizes_sel.append(len(X))
        weights = np.array(sizes_sel, dtype=float)
        weights /= weights.sum()
        w = np.sum([wt * u for wt, u in zip(weights, updates)], axis=0)
    return w

def accuracy(w, X, y):
    return float(np.mean((sigmoid(X @ w) > 0.5) == y))

for name, mu in [("FedAvg", 0.0), ("FedProx (mu=0.1)", 0.1)]:
    w = fedavg(clients, mu=mu)
    print(f"{name}: global test accuracy = {accuracy(w, X_test, y_test):.3f}")

# Centralized reference (pooled data, which FL avoids in practice)
Xc = np.vstack([c[0] for c in clients]); yc = np.concatenate([c[1] for c in clients])
w_c = local_train(np.zeros(D + 1), Xc, yc, epochs=40, lr=0.1, batch=32)
print(f"Centralized: global test accuracy = {accuracy(w_c, X_test, y_test):.3f}")
```

**Output**

Exact numbers depend on the random seed and library version, so none are quoted here. Typical qualitative behavior [Inference]:

- The centralized run acts as an upper-bound reference.
- FedAvg approaches it but usually trails slightly, and the gap widens as feature shift and the number of local epochs grow.
- FedProx can reduce drift under strong heterogeneity, and with mild heterogeneity may offer little or no gain.
- To study the effects, vary `shifts`, `epochs`, `frac`, `mu`, and the Dirichlet $\alpha$ for label skew.

### Worked Example: Flower with PyTorch

The following shows a cross-silo deployment in which each plant gateway trains a small classifier on local sensor features, and a fog aggregator coordinates. Flower's API has evolved (newer releases also provide a `ClientApp`/`ServerApp` project layout), so check the documentation for your installed version.

**Client (`client.py`)**

```python
from collections import OrderedDict
import flwr as fl
import torch
import torch.nn as nn

class Net(nn.Module):
    def __init__(self, n_in=64, n_out=2):
        super().__init__()
        self.net = nn.Sequential(nn.Linear(n_in, 32), nn.ReLU(), nn.Linear(32, n_out))
    def forward(self, x):
        return self.net(x)

def get_params(model):
    return [v.detach().cpu().numpy() for v in model.state_dict().values()]

def set_params(model, params):
    state = OrderedDict((k, torch.tensor(v)) for k, v in zip(model.state_dict().keys(), params))
    model.load_state_dict(state, strict=True)

class PlantClient(fl.client.NumPyClient):
    def __init__(self, model, train_loader, val_loader):
        self.model, self.train_loader, self.val_loader = model, train_loader, val_loader

    def get_parameters(self, config):
        return get_params(self.model)

    def fit(self, parameters, config):
        set_params(self.model, parameters)
        epochs = int(config.get("local_epochs", 1))
        lr = float(config.get("lr", 0.01))
        opt = torch.optim.SGD(self.model.parameters(), lr=lr)
        loss_fn = nn.CrossEntropyLoss()
        self.model.train()
        for _ in range(epochs):
            for xb, yb in self.train_loader:
                opt.zero_grad()
                loss_fn(self.model(xb), yb).backward()
                opt.step()
        return get_params(self.model), len(self.train_loader.dataset), {}

    def evaluate(self, parameters, config):
        set_params(self.model, parameters)
        self.model.eval()
        loss_fn = nn.CrossEntropyLoss(reduction="sum")
        total_loss, correct, n = 0.0, 0, 0
        with torch.no_grad():
            for xb, yb in self.val_loader:
                logits = self.model(xb)
                total_loss += loss_fn(logits, yb).item()
                correct += (logits.argmax(1) == yb).sum().item()
                n += len(yb)
        return total_loss / n, n, {"accuracy": correct / n}

if __name__ == "__main__":
    model = Net()
    train_loader, val_loader = load_local_data()      # plant-specific; never leaves the gateway
    fl.client.start_client(
        server_address="fog-aggregator.plant.local:8080",
        client=PlantClient(model, train_loader, val_loader).to_client(),
        # root_certificates=Path("ca.crt").read_bytes(),   # enable TLS in production
    )
```

**Server (`server.py`)**

```python
import flwr as fl

def fit_config(server_round: int):
    return {"local_epochs": 2, "lr": 0.05 if server_round < 10 else 0.01}

def weighted_accuracy(metrics):
    # metrics: list of (num_examples, {"accuracy": value}) from clients
    total = sum(n for n, _ in metrics)
    return {"accuracy": sum(n * m["accuracy"] for n, m in metrics) / total}

strategy = fl.server.strategy.FedAvg(          # alternatives: FedProx(proximal_mu=0.1), FedAdam, ...
    fraction_fit=0.5,
    fraction_evaluate=0.5,
    min_fit_clients=4,
    min_evaluate_clients=4,
    min_available_clients=6,
    on_fit_config_fn=fit_config,
    evaluate_metrics_aggregation_fn=weighted_accuracy,
)

fl.server.start_server(
    server_address="0.0.0.0:8080",
    config=fl.server.ServerConfig(num_rounds=50),
    strategy=strategy,
    # certificates=(ca_bytes, server_cert_bytes, server_key_bytes),  # TLS in production
)
```

**Operational notes**

- Run `server.py` on the fog node and one `client.py` per gateway.
- Log per-round metrics and update norms for monitoring and anomaly screening.
- Add secure aggregation, DP and robust aggregation through the framework's strategy or privacy extensions where available, and verify what your version supports.

### Evaluation and Metrics

| Metric | Why it matters |
| --- | --- |
| Global test accuracy / F1 / AUC | Overall model quality on a representative held-out set |
| Per-client accuracy distribution (mean, variance, worst decile) | Fairness; global averages can hide poorly served clients |
| Personalized vs. global performance | Shows whether personalization is needed |
| Rounds-, bytes- and time-to-target | Efficiency of the federated protocol |
| Client energy and compute per round | Feasibility on battery or shared-CPU devices |
| Participation and dropout rates | Reliability of the federation |
| Privacy budget $(\varepsilon, \delta)$ | Cumulative DP guarantee |
| Robustness under attack | Accuracy under poisoning or backdoors |
| Drift indicators | Detects when retraining or personalization is needed |

For anomaly detection in industrial settings, also report the *false-alarm rate per day per machine*, which per-window accuracy numbers can hide.

### Choosing a Strategy

```mermaid
flowchart TD
    A["Start: define FL task"] --> B{"Raw data movable under policy and cost?"}
    B -->|Yes| C["Centralized training likely simpler"]
    B -->|No| D{"Thousands of devices or a few silos?"}
    D -->|Thousands| E["Cross-device: partial participation, compression, DP"]
    D -->|Few silos| F["Cross-silo: full participation, secure aggregation, contracts"]
    E --> G{"Strong non-IID drift?"}
    F --> G
    G -->|Yes| H["FedProx, SCAFFOLD, personalization or clustering"]
    G -->|No| I["FedAvg baseline"]
    H --> J{"Untrusted participants?"}
    I --> J
    J -->|Yes| K["Robust aggregation, attestation, update screening"]
    J -->|No| L["Standard aggregation"]
```

### Challenges and Open Problems

- **Statistical heterogeneity:** non-IID data remains the main source of accuracy loss and instability.
- **Label scarcity:** clients often lack labels (failures are rare and labeling needs experts). Semi-supervised, self-supervised and federated anomaly-detection approaches are active areas.
- **Model heterogeneity:** devices with different capabilities may need different architectures, which requires distillation-based or sub-model methods.
- **Concept drift:** the federation must detect and adapt to changing machine behavior without forgetting.
- **Privacy-utility trade-offs:** DP noise and secure-aggregation overhead affect accuracy and cost.
- **Trust and incentives:** cross-organization FL needs governance, contribution measurement (data valuation) and fair benefit sharing.
- **Debuggability and reproducibility:** without access to client data, diagnosing failures is hard, so rely on logging, per-client metrics and controlled simulations.
- **Real-time coexistence:** training must not disturb deterministic control workloads on shared hardware.
- **Lifecycle and compliance:** versioning, provenance, rollback and evidence for audits across a fleet.
- **Production maturity:** many techniques are validated mainly in simulation or on benchmark datasets, so expect integration effort for real plants [Inference].

### Best-Practice Checklist

1. Confirm that FL is needed (data cannot or should not be pooled), since centralized training is simpler when allowed.
2. Establish a local-only baseline and a centralized reference (where feasible) to quantify what federation adds.
3. Characterize client data heterogeneity first, and simulate it (for example with Dirichlet partitions) before deployment.
4. Start with FedAvg, then add FedProx, server optimizers or personalization if drift appears.
5. Budget communication, compute, memory and energy per client, and compress both directions.
6. Train only in resource-safe windows and never at the expense of real-time control.
7. Use mutual TLS, device identity and signed models, and layer secure aggregation and DP according to the threat model.
8. Clip update norms, use robust aggregation where participants are not fully trusted, and validate every candidate model before release.
9. Track per-client metrics, fairness and drift, not just a global average.
10. Version everything (model, hyperparameters, round, participating clients), roll out in stages, and keep a rollback path and a non-ML fallback.

**Conclusion**

Federated Learning at the Edge lets CPS and Industry 4.0 deployments learn from distributed machine, line and plant data without centralizing it, aligning model improvement with data sovereignty, bandwidth limits and the continuum's hierarchical structure. Its practical success depends on handling non-IID data, heterogeneous and intermittent clients, communication and energy constraints, and layered privacy and security protections, while keeping training from interfering with real-time operations. Treat FL as a system design problem across algorithms, networking, security and lifecycle management rather than only an optimization algorithm.

**Related Topics**

- Differential privacy accounting (moments accountant, Rényi DP)
- Secure multi-party computation and homomorphic encryption for aggregation
- Personalized and clustered federated learning
- Asynchronous and hierarchical federated optimization
- Split learning and federated split learning
- Federated analytics and federated evaluation
- Vertical federated learning and private set intersection
- Federated self-supervised and semi-supervised learning
- Byzantine-robust aggregation and backdoor defenses
- On-device training and memory-efficient fine-tuning
- MLOps for edge fleets (OTA updates, shadow mode, canary rollouts)
- Trusted execution environments and remote attestation for edge nodes
- IEC 62443 zone-and-conduit design for ML data flows