## Neural Architecture Search and Model Scaling


### Overview

Neural Architecture Search (NAS) automates the design of neural network architectures, replacing manual, expertise-driven architecture engineering with a search process over a defined space of possible architectures. Model scaling addresses a related but distinct question: given a base architecture, how should depth, width, resolution, or other dimensions be adjusted to trade off accuracy against computational cost. Both are directly relevant to deploying vision models across the wide range of compute budgets found in robotics — from cloud-scale training servers to microcontroller-class edge devices.

### The NAS Problem Formulation

NAS frames architecture design as an optimization problem over three components:

1. **Search space**: the set of possible architectures the search can produce (e.g., choices of layer type, kernel size, connectivity pattern at each position in a network template).
2. **Search strategy**: the algorithm used to explore the search space (reinforcement learning, evolutionary algorithms, gradient-based/differentiable methods).
3. **Performance estimation strategy**: how candidate architectures are evaluated, since fully training each candidate to convergence is often prohibitively expensive.

```mermaid
flowchart TD
    A[Define Search Space] --> B[Search Strategy proposes candidate architecture]
    B --> C[Performance Estimation Strategy evaluates candidate]
    C --> D{Search budget exhausted?}
    D -->|No| E[Update search strategy based on evaluation]
    E --> B
    D -->|Yes| F[Select best-found architecture]
    F --> G[Full training of final selected architecture]
```

### Search Strategies

#### Reinforcement Learning-Based NAS

**[Confirmed]** The earliest prominent NAS approach (Zoph and Le, 2017) framed architecture generation as a sequential decision process: a recurrent neural network "controller" generates architecture descriptions (as a sequence of layer/hyperparameter choices), each candidate architecture is trained and evaluated, and the resulting validation accuracy serves as a reward signal used to update the controller via policy gradient methods (REINFORCE). **[Confirmed]** This original approach was documented as requiring substantial computational resources — the original paper reported using hundreds of GPUs over multiple days — since each candidate architecture required full or near-full training to obtain a reliable reward signal, motivating the more efficient search strategies developed subsequently.

#### Evolutionary/Genetic Algorithms

Maintains a population of candidate architectures, iteratively applying mutation (small random structural changes) and selection (retaining higher-performing candidates, discarding weaker ones) across generations, optionally with crossover operations combining traits from multiple parent architectures. **[Inference]** Evolutionary approaches share the same fundamental performance-estimation cost challenge as RL-based NAS — each population member typically requires training to be evaluated — though they do not require a differentiable or explicitly parameterized controller, offering a conceptually simpler search mechanism at similar computational expense.

#### Differentiable Architecture Search (DARTS)

**[Confirmed]** DARTS reformulated the discrete architecture search problem (choosing among distinct discrete operations at each point in the network) as a continuous relaxation: rather than selecting one discrete operation (e.g., a specific choice of $3\times3$ conv, $5\times5$ conv, or pooling) at each edge in a computation graph, DARTS computes a weighted combination of *all* candidate operations, with the weights themselves being continuous, learnable parameters optimized jointly with the network weights via gradient descent:

$$\bar{o}^{(i,j)}(x) = \sum_{o \in \mathcal{O}} \frac{\exp(\alpha_o^{(i,j)})}{\sum_{o' \in \mathcal{O}} \exp(\alpha_{o'}^{(i,j)})} \, o(x)$$

After the continuous search converges, the final discrete architecture is obtained by selecting, at each edge, the operation with the highest learned weight $\alpha_o$. **[Confirmed]** This continuous relaxation is what made DARTS dramatically cheaper than RL/evolutionary NAS — search can be performed via standard gradient descent on a single supernet encompassing all candidate operations simultaneously, rather than training many separate discrete candidate architectures from scratch, reducing search cost from many GPU-days/weeks to typically a few GPU-days on comparable search spaces.

#### Weight-Sharing / One-Shot NAS

A broader category encompassing DARTS and related methods: rather than training each candidate architecture independently, a single large "supernet" containing all possible architectures as subgraphs is trained once, with individual candidate architectures evaluated by extracting and directly using the corresponding subset of already-trained weights, avoiding per-candidate training entirely during the search phase.

### Performance Estimation Shortcuts

Beyond weight-sharing, other techniques reduce the cost of evaluating candidate architectures during search:

- **Proxy tasks**: training on a smaller dataset, for fewer epochs, or at lower resolution than the final target task, then assuming relative rankings transfer to the full-scale setting.
- **Learning curve extrapolation**: predicting a candidate's eventual converged performance from its early training trajectory, avoiding full training.
- **Zero-cost proxies**: [Inference] more recent research has explored estimating architecture quality from properties computable at initialization (before any training), such as gradient-based sensitivity measures, though the reliability of such zero-cost proxies as a substitute for genuine training-based evaluation varies across search spaces and is an active area of ongoing research rather than a fully settled practice.

### Hardware-Aware NAS

**[Confirmed]** As covered in efficient edge architecture design, hardware-aware NAS incorporates measured on-device latency (or other hardware-specific metrics like energy consumption) directly into the search objective or reward signal, rather than relying solely on proxy metrics like FLOPs or parameter count — this was a key methodological shift in architectures like MobileNetV3 and hardware-specific NAS variants, motivated by the documented gap between FLOP-based efficiency estimates and actual measured latency across different hardware backends.

### Model Scaling: Beyond Fixed Architecture Design

Given a base architecture (whether hand-designed or NAS-derived), model scaling addresses how to adjust its size to fit a different compute budget or accuracy target, without a full architecture redesign.

#### Single-Dimension Scaling

Traditionally, models were scaled along a single axis in isolation:

- **Depth scaling**: adding more layers (as in ResNet-50 → ResNet-101 → ResNet-152).
- **Width scaling**: increasing the number of channels per layer (as in Wide ResNets).
- **Resolution scaling**: increasing input image resolution.

**[Confirmed]** Each single-dimension scaling approach shows diminishing accuracy returns as it is pushed further in isolation — for example, very deep networks scaled purely in depth face increasingly difficult optimization even with residual connections, and very wide networks scaled purely in width show accuracy gains that saturate while computational cost continues to grow — this diminishing-returns pattern was the specific empirical observation motivating compound scaling.

#### Compound Scaling (EfficientNet)

As detailed in efficient architecture design, EfficientNet's compound scaling method jointly scales depth, width, and resolution using a single compound coefficient $\phi$:

$$d = \alpha^\phi, \quad w = \beta^\phi, \quad r = \gamma^\phi, \quad \text{s.t. } \alpha\cdot\beta^2\cdot\gamma^2 \approx 2$$

with $\alpha, \beta, \gamma$ found via a small grid search on the base model and held fixed across the scaling family (B0 through B7). **[Confirmed]** This joint scaling was documented to achieve better accuracy-efficiency trade-offs than any single-dimension scaling strategy at matched computational budget, based on the argued rationale that higher input resolution benefits from correspondingly greater network depth (to maintain adequate receptive field coverage relative to the larger image) and width (to capture more fine-grained patterns present at higher resolution).

#### Diagram: Single-Dimension vs. Compound Scaling (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 260">
<text x="325" y="24" font-size="16" text-anchor="middle" font-weight="bold">Scaling Strategies (svg_diagram)</text>
<g transform="translate(30,50)">
<text x="70" y="-10" font-size="11" text-anchor="middle">Depth only</text>
<rect x="20" y="0" width="30" height="30" fill="#4A90D9" />
<rect x="20" y="35" width="30" height="30" fill="#4A90D9" />
<rect x="20" y="70" width="30" height="30" fill="#4A90D9" />
<rect x="20" y="105" width="30" height="30" fill="#4A90D9" />
<rect x="20" y="140" width="30" height="30" fill="#4A90D9" />
</g>
<g transform="translate(180,50)">
<text x="70" y="-10" font-size="11" text-anchor="middle">Width only</text>
<rect x="0" y="60" width="140" height="30" fill="#57A773" />
</g>
<g transform="translate(360,50)">
<text x="70" y="-10" font-size="11" text-anchor="middle">Resolution only</text>
<rect x="10" y="10" width="120" height="120" fill="none" stroke="#E27D60" stroke-width="3" />
</g>
<g transform="translate(520,50)">
<text x="65" y="-10" font-size="11" text-anchor="middle">Compound (d+w+r)</text>
<rect x="20" y="0" width="90" height="25" fill="#9B59B6" opacity="0.8" />
<rect x="20" y="30" width="90" height="25" fill="#9B59B6" opacity="0.8" />
<rect x="20" y="60" width="90" height="25" fill="#9B59B6" opacity="0.8" />
<rect x="20" y="90" width="90" height="25" fill="#9B59B6" opacity="0.8" />
<rect x="5" y="-5" width="120" height="130" fill="none" stroke="#9B59B6" stroke-width="2" stroke-dasharray="4" />
</g>
</svg>

### NAS Strategy Selection Guide

```mermaid
flowchart TD
    A[Architecture Design Task] --> B{Compute budget for search itself?}
    B -->|Very limited| C[Use existing scaling family, e.g. EfficientNet B0-B7, no fresh NAS]
    B -->|Moderate, single search run feasible| D[Differentiable/weight-sharing NAS: DARTS-style]
    B -->|Large, e.g. for a new hardware target| E[Hardware-aware NAS with measured latency reward]
    A --> F{Need to fit existing architecture to new compute budget?}
    F -->|Yes, quick single-axis adjustment| G[Single-dimension scaling: depth or width or resolution]
    F -->|Yes, want best trade-off, willing to search scaling coefficients| H[Compound scaling, EfficientNet-style]
```

### Practical Considerations and Limitations

**[Confirmed]** NAS-derived architectures have sometimes been found to transfer scaling coefficients or design motifs poorly across substantially different domains or datasets than the one the search was originally conducted on, since the search process implicitly optimizes for characteristics (input statistics, object scale distribution, dataset size) specific to its search-time setting — this is a documented caveat noted in NAS literature, not merely a hypothetical concern, and is relevant when considering applying an off-the-shelf NAS-derived architecture (or its scaling recipe) to a robotics dataset with substantially different image statistics or object scale distribution than the search's original benchmark (typically ImageNet).

**[Inference]** For most applied robotics vision work, using an existing, well-validated architecture family (ResNet, EfficientNet, MobileNet) with its published scaling recipe is generally more practical than running a fresh NAS search from scratch, given the substantial computational cost of search even with modern efficient search strategies — fresh NAS is more commonly justified when targeting a genuinely novel hardware platform lacking well-suited existing architectures, or when operating at a scale (e.g., large industrial deployment) where the upfront search cost is justified by deployment-scale efficiency gains.

**Related Topics**

- EfficientNet and compound scaling in depth
- MobileNet family and hardware-aware efficient architecture design
- DARTS and differentiable architecture search methods
- Zero-cost NAS proxies and early-stopping performance estimation
- Knowledge distillation as a complementary model compression technique
- Transfer learning of NAS-derived architectures to new domains