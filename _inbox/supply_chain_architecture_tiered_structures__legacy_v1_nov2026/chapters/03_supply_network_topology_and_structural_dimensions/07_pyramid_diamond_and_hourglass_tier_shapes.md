## Pyramid, Diamond and Hourglass Tier Shapes


### Foundations: Tiers and Width Profiles

A **tiered supply structure** organizes the upstream network around a **focal firm** (Tier 0), usually the brand owner or OEM. **Tier-1** suppliers sell directly to the focal firm, **Tier-2** suppliers sell to Tier-1, and so on to Tier-$K$, the deepest mapped tier.

The **tier width** $N_k$ is the number of distinct firms at tier $k$, with $N_0 = 1$. The sequence $(N_1, N_2, \dots, N_K)$ is the **width profile**. Plotting it against tier depth produces a recognizable silhouette, the **tier shape**.

The **inter-tier growth factor** is:

$$r_k = \frac{N_{k+1}}{N_k}$$

It decomposes into two structural drivers:

$$r_k = b_k\,(1-\sigma_k)$$

- $b_k$ is the mean number of distinct upstream suppliers per tier-$k$ firm (branching factor).
- $\sigma_k$ is the fraction of those supplier links that land on firms already counted at that tier (supplier sharing or overlap, $0 \le \sigma_k < 1$).

A tier widens when $r_k > 1$ and narrows when $r_k < 1$. Each tier shape is a different sign pattern of $r_k$.

**Key Points**

- A tier shape describes the count distribution of firms per tier, not spend, risk, or importance.
- Tier assignment depends on convention. A common rule is the shortest supply path to the focal firm, and the same firm can sit at several depths for different products. Shapes can change when the convention changes.
- This note focuses on upstream tiers. If downstream customer tiers are included, the focal firm itself can form the waist of an end-to-end hourglass (many suppliers, one manufacturer, many customers).

### Shape Taxonomy

| Shape | Width profile | Sign pattern of $r_k$ | Typical structural driver | Primary risk |
| --- | --- | --- | --- | --- |
| Pyramid | Monotonically widening with depth | $(+)$ | Bill-of-materials fan-out, low vertical integration | Opaque long tail, high mapping cost |
| Diamond | Narrow, bulge at an interior tier, narrow | $(+,-)$ | Tier-1 integrators, then specialist fan-out, then commodity consolidation | Dependence on integrators, hidden shared lower-tier nodes |
| Hourglass | Wide, narrow waist, wide | $(-,+)$ | Scarce process technology, scale economies, geographic concentration | Systemic chokepoint at the waist |
| Inverted pyramid (funnel) | Monotonically narrowing | $(-)$ | Single-source materials, dominant intermediates | Concentration throughout |
| Column | Roughly constant | $()$ | Parallel, similar-sized tiers | Varies |

[Inference] The mapping from industries to shapes is a modeling generalization. Actual shapes vary by product, mapping depth, and tier-assignment convention.

![placeholder-note]()

Text-based width profiles in SVG form (raw, unrendered by any diagram widget):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" font-family="sans-serif">
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tier Width Profiles (svg_diagram)</text>
<text x="170" y="56" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Pyramid</text>
<text x="470" y="56" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Diamond</text>
<text x="770" y="56" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Hourglass</text>
<text x="20" y="94" font-size="12" fill="currentColor">Tier 0</text>
<text x="20" y="132" font-size="12" fill="currentColor">Tier 1</text>
<text x="20" y="170" font-size="12" fill="currentColor">Tier 2</text>
<text x="20" y="208" font-size="12" fill="currentColor">Tier 3</text>
<text x="20" y="246" font-size="12" fill="currentColor">Tier 4</text>
<rect x="165" y="75" width="10" height="28" rx="3" fill="#e08a2c" />
<rect x="152" y="113" width="36" height="28" rx="3" fill="#4a7fb5" />
<rect x="130" y="151" width="80" height="28" rx="3" fill="#4a7fb5" />
<rect x="105" y="189" width="130" height="28" rx="3" fill="#4a7fb5" />
<rect x="80" y="227" width="180" height="28" rx="3" fill="#4a7fb5" />
<text x="320" y="94" font-size="12" fill="currentColor">Tier 0</text>
<text x="320" y="132" font-size="12" fill="currentColor">Tier 1</text>
<text x="320" y="170" font-size="12" fill="currentColor">Tier 2</text>
<text x="320" y="208" font-size="12" fill="currentColor">Tier 3</text>
<text x="320" y="246" font-size="12" fill="currentColor">Tier 4</text>
<rect x="465" y="75" width="10" height="28" rx="3" fill="#e08a2c" />
<rect x="445" y="113" width="50" height="28" rx="3" fill="#4a7fb5" />
<rect x="410" y="151" width="120" height="28" rx="3" fill="#4a7fb5" />
<rect x="380" y="189" width="180" height="28" rx="3" fill="#4a7fb5" />
<rect x="435" y="227" width="70" height="28" rx="3" fill="#4a7fb5" />
<text x="620" y="94" font-size="12" fill="currentColor">Tier 0</text>
<text x="620" y="132" font-size="12" fill="currentColor">Tier 1</text>
<text x="620" y="170" font-size="12" fill="currentColor">Tier 2</text>
<text x="620" y="208" font-size="12" fill="currentColor">Tier 3</text>
<text x="620" y="246" font-size="12" fill="currentColor">Tier 4</text>
<rect x="765" y="75" width="10" height="28" rx="3" fill="#e08a2c" />
<rect x="685" y="113" width="170" height="28" rx="3" fill="#4a7fb5" />
<rect x="730" y="151" width="80" height="28" rx="3" fill="#4a7fb5" />
<rect x="758" y="189" width="24" height="28" rx="3" fill="#c0392b" />
<rect x="695" y="227" width="150" height="28" rx="3" fill="#4a7fb5" />
<text x="170" y="282" text-anchor="middle" font-size="12" fill="currentColor">Width grows with depth (r_k &gt; 1)</text>
<text x="470" y="282" text-anchor="middle" font-size="12" fill="currentColor">Width peaks at an interior tier</text>
<text x="770" y="282" text-anchor="middle" font-size="12" fill="currentColor">Interior minimum = waist (red)</text>
</svg>

Orange marks the focal firm and red marks the bottleneck tier. Bar widths are illustrative, not empirical.

### Pyramid Shape

**Structure.** Each tier has more firms than the tier above it ($r_k > 1$ for every $k$). When supplier sharing is low, the profile approximates geometric growth:

$$N_k \approx N_1 \prod_{j=1}^{k-1} r_j$$

The mean growth factor over the mapped depth is:

$$\bar r = \left(\frac{N_K}{N_1}\right)^{\frac{1}{K-1}}$$

**Drivers**

- Bill-of-materials explosion. A finished product decomposes into assemblies, sub-assemblies, parts, and materials, each with its own supplier set.
- Low vertical integration and heavy outsourcing of component manufacture.
- Hierarchical supplier systems, such as the multi-layer primary, secondary, and tertiary supplier hierarchy documented in Japanese automotive keiretsu-style structures.
- Catalog or commodity parts sourced from many small specialists.

**Strengths**

- Competitive pressure at lower tiers keeps prices low and substitution easy for commodity items.
- Failure of one lower-tier firm usually has local impact.
- Delegated management: each tier manages the tier beneath it.

**Weaknesses and risks**

- Visibility decays with depth. The focal firm usually contracts only with Tier-1, so Tier-3 and deeper nodes form an opaque long tail.
- Compliance exposure (labor, environmental, sanctions, conflict-materials rules) concentrates in the least visible tiers. Regulatory requirements vary by jurisdiction.
- Mapping cost grows with $N_k$, which makes exhaustive mapping impractical.

**Management strategies**

- Cascade requirements through Tier-1 contracts so each tier flows obligations down.
- Prioritize deep mapping by spend, criticality, and risk rather than by completeness.
- Use BOM-driven mapping for critical parts only.
- Use supplier-declared sub-tier disclosures with audit sampling.

**Example**

Illustrative profile for a vehicle program: $(N_1,N_2,N_3) = (150,\ 1200,\ 9000)$.

$$\bar r = (9000/150)^{1/2} = 60^{1/2} \approx 7.75$$

Each tier is roughly eight times wider than the previous one. These values are invented for illustration and are not empirical data.

### Diamond Shape

**Structure.** The profile widens, peaks at an interior tier $k^*$, then narrows:

$$r_{k^*-1} > 1 \quad\text{and}\quad r_{k^*} < 1$$

A **bulge index** quantifies how pronounced the middle is:

$$B = \frac{N_{k^*}}{\max(N_1, N_K)}$$

A value $B \gg 1$ indicates a strong diamond. [Inference] Practitioner thresholds (for example $B > 2$) are heuristics, not standards.

**Drivers**

- Modular product architecture. The focal firm buys complete modules from a few **Tier-1 system integrators**, which in turn source from many specialist Tier-2 firms.
- Consolidation near raw materials, where a few producers supply metals, resins, or specialty alloys to many component makers.
- Risk-sharing partnerships. Some aircraft programs delegate large structural sections to a small set of Tier-1 partners.

**Strengths**

- The focal firm manages fewer direct relationships.
- Integrators carry coordination, quality, and sub-tier compliance burden.
- Specialist depth at the bulge tier.

**Weaknesses and risks**

- The few Tier-1 integrators become high-leverage dependencies, and their bargaining power can erode the focal firm's margins.
- Many Tier-2 firms may rely on the same narrow Tier-3 commodity producers. The shared lower-tier node is invisible from Tier-1 alone, creating hidden concentration.
- [Inference] An apparent narrowing at deep tiers may be a mapping artifact (the survey stopped early) rather than true consolidation. Validate with independent data before concluding that the bottom of the diamond is real.

**Example**

Illustrative aerospace-style profile $(N_1,N_2,N_3) = (25,\ 400,\ 120)$.

$$B = \frac{400}{\max(25,120)} = \frac{400}{120} \approx 3.33$$

The strong bulge sits at Tier-2.

### Hourglass Shape

**Structure.** The profile has an interior minimum, the **waist**, at tier $k_w$:

$$r_{k_w-1} < 1 \quad\text{and}\quad r_{k_w} > 1$$

The **waist index** compares the waist with the smaller of its two flanking peaks:

$$H = \frac{N_{k_w}}{\min\!\left(\max_{1\le j<k_w} N_j,\ \max_{k_w<j\le K} N_j\right)}$$

Values of $H \ll 1$ indicate a pronounced bottleneck. [Inference] Practitioner thresholds (for example $H < 0.5$) are heuristics.

**Drivers**

- Scarce or capital-intensive process technology, such as advanced fabrication or specialty refining.
- Strong economies of scale that favor a few large processors.
- Geographic concentration of resources or processing capacity.
- Intellectual property or licensing that restricts who can perform a step.

**Strengths**

- Standardized interface at the waist and scale efficiencies.
- Many alternative raw sources upstream and many consumers downstream.

**Weaknesses and risks**

- A single event at the waist (outage, sanction, export control, fire, capacity shortage) can disrupt a large share of end-to-end supply paths. Define the **waist path share**:

$$P_{waist} = \frac{\text{supply paths passing through waist-tier firms}}{\text{all supply paths to the focal firm}}$$

- Wide tiers on both sides create a false sense of diversification, because all flows must pass through the narrow point.
- Switching cost is high because qualification of an alternate waist supplier can be slow. Actual duration varies by industry and product.

**Mitigations**

- Qualify and maintain alternate sources at the waist, even at low volume.
- Hold strategic buffer inventory of waist-tier outputs.
- Use long-term agreements and capacity reservations.
- Design for material or process flexibility (substitutable inputs).
- Pursue recycling or secondary-supply loops that bypass the primary waist.
- Monitor waist firms with early-warning indicators (financial, geopolitical, operational).

**Example**

Illustrative rare-earth-magnet-style profile $(N_1,N_2,N_3,N_4) = (120,\ 30,\ 6,\ 90)$, with the waist at Tier-3 (separation and refining). Publicly reported processing concentration in a few countries is a common reason such waists form. Verify current figures from primary sources.

$$H = \frac{6}{\min(120,\ 90)} = \frac{6}{90} \approx 0.067$$

Structural sketch of a minimal hourglass network (supply flows upward toward the focal firm):

```mermaid
flowchart BT
    M1["Tier-3 Source M1"] --> R1
    M2["Tier-3 Source M2"] --> R1
    M3["Tier-3 Source M3"] --> R1
    M4["Tier-3 Source M4"] --> R1
    M5["Tier-3 Source M5"] --> R1
    R1["Tier-2 Processor R1 (waist)"]
    R1 --> A1["Tier-1 A1"]
    R1 --> A2["Tier-1 A2"]
    R1 --> A3["Tier-1 A3"]
    R1 --> A4["Tier-1 A4"]
    A1 --> OEM["Focal firm (Tier 0)"]
    A2 --> OEM
    A3 --> OEM
    A4 --> OEM
```

### Nominal Count vs. Effective Count

Raw firm counts overstate diversity when spend is dominated by a few suppliers. For tier $k$, let $s_{i,k}$ be supplier $i$'s share of spend (or volume) at that tier. The **Herfindahl-Hirschman Index** and **effective supplier count** are:

$$HHI_k = \sum_i s_{i,k}^2 \qquad N_k^{eff} = \frac{1}{HHI_k}$$

A tier with 5 listed suppliers and shares $(0.60, 0.20, 0.10, 0.05, 0.05)$ has:

$$HHI = 0.36+0.04+0.01+0.0025+0.0025 = 0.415 \qquad N^{eff} = \frac{1}{0.415} \approx 2.41$$

Classifying shapes on $N_k^{eff}$ as well as $N_k$ often reveals a hidden waist. A nominally wide tier with very high concentration behaves like a narrow one.

### Classifying Shapes From Data

The classification procedure compresses the sequence of inter-tier changes into a sign pattern, ignoring changes smaller than a tolerance $\epsilon$.

```mermaid
flowchart TD
    A["Collect width profile N_1 ... N_K"] --> B["Compute relative change d_k between consecutive tiers"]
    B --> C["Map d_k to sign: + if above eps, - if below -eps, else 0"]
    C --> D["Drop zeros and merge consecutive duplicate signs"]
    D --> E{"Compressed sign sequence"}
    E -->|"empty"| F["Column"]
    E -->|"+"| G["Pyramid"]
    E -->|"-"| H["Inverted pyramid"]
    E -->|"+ then -"| I["Diamond"]
    E -->|"- then +"| J["Hourglass"]
    E -->|"anything else"| K["Complex or multimodal"]
```

**Example**

A script that assigns tiers by shortest supply path (breadth-first search), computes the width profile, classifies the shape, and computes an effective supplier count:

```python
from collections import defaultdict, deque


def tier_widths(edges, focal):
    """edges: iterable of (supplier, customer) pairs.
    Tier = shortest supply path to the focal firm."""
    suppliers_of = defaultdict(set)
    for supplier, customer in edges:
        suppliers_of[customer].add(supplier)

    tier = {focal: 0}
    queue = deque([focal])
    while queue:
        node = queue.popleft()
        for s in suppliers_of[node]:
            if s not in tier:          # first visit = minimum tier
                tier[s] = tier[node] + 1
                queue.append(s)

    widths = defaultdict(int)
    for k in tier.values():
        widths[k] += 1
    return [widths[k] for k in sorted(widths) if k > 0]


def classify_tier_shape(widths, eps=0.15):
    signs = []
    for a, b in zip(widths, widths[1:]):
        d = (b - a) / a
        s = 1 if d > eps else -1 if d < -eps else 0
        if s != 0 and (not signs or signs[-1] != s):
            signs.append(s)
    return {
        (): "column",
        (1,): "pyramid",
        (-1,): "inverted pyramid (funnel)",
        (1, -1): "diamond",
        (-1, 1): "hourglass",
    }.get(tuple(signs), "complex / multimodal")


def effective_count(spend_by_supplier):
    total = sum(spend_by_supplier.values())
    hhi = sum((v / total) ** 2 for v in spend_by_supplier.values())
    return 1 / hhi


edges = [
    ("A1", "OEM"), ("A2", "OEM"), ("A3", "OEM"), ("A4", "OEM"),
    ("R1", "A1"), ("R1", "A2"), ("R1", "A3"), ("R1", "A4"),
    ("M1", "R1"), ("M2", "R1"), ("M3", "R1"), ("M4", "R1"), ("M5", "R1"),
]

widths = tier_widths(edges, "OEM")
print("widths:", widths)
print("shape:", classify_tier_shape(widths))
print("effective count:",
      round(effective_count({"S1": 60, "S2": 20, "S3": 10, "S4": 5, "S5": 5}), 2))
```

**Output**

```text
widths: [4, 1, 5]
shape: hourglass
effective count: 2.41
```

Results depend on the tier-assignment convention (the script uses first-visit shortest path), on data completeness, and on the tolerance $\epsilon$. Behavior and outputs will vary with real-world data. Cycles and firms that appear at multiple depths are handled here only by the minimum-tier rule.

### Comparative Analysis

| Dimension | Pyramid | Diamond | Hourglass |
| --- | --- | --- | --- |
| Direct-relationship load for the focal firm | High (many Tier-1) | Low (few integrators) | Varies |
| Visibility into deep tiers | Poor, long tail | Moderate, depends on integrators | Poor outside the waist |
| Single points of failure | Few, local | Integrator tier, shared lower-tier nodes | Waist tier, systemic |
| Substitutability of nodes | High at lower tiers | Moderate | Low at the waist |
| Bargaining power of focal firm | Higher at wide tiers | Lower toward integrators | Lowest at the waist |
| Mapping cost | Highest (breadth) | Moderate | Targeted at the waist |
| Typical priority action | Risk-based sampling, cascade contracts | Integrator governance, sub-tier transparency | Waist redundancy, buffers |

### Composite Networks and Dynamics

A focal firm's overall supply network is usually the superposition of many **product-level** shape profiles. One product line may be pyramid-shaped (mechanical parts), another hourglass-shaped (a semiconductor-dependent module), and the enterprise-level profile may mask both. Analyze shapes per product family or critical BOM branch, then aggregate.

Shapes also change over time through:

- Supplier consolidation (mergers) and capacity shifts, which can turn pyramids into diamonds or hourglasses.
- Outsourcing or insourcing decisions by the focal firm.
- New entrants and qualification of alternates, which can widen a waist.
- Regulatory or geopolitical shocks that remove nodes from a tier.

[Inference] Long-run consolidation pressure in capital-intensive tiers tends to narrow those tiers, but the direction and speed depend on industry and policy context.

### Practical Workflow for Determining Tier Shape

1. Scope the product or BOM branch and fix the mapping depth $K$.
2. Gather multi-tier data from ERP records, supplier declarations, trade and customs data, and commercial supply-chain datasets.
3. Resolve entities (deduplicate legal entities, subsidiaries, and name variants).
4. Assign tiers using a documented convention (for example, minimum path length).
5. Compute $N_k$, $r_k$, $HHI_k$, and $N_k^{eff}$.
6. Classify shape and compute the relevant index ($\bar r$, $B$, or $H$).
7. Validate against known critical suppliers and test sensitivity to the tier-assignment convention.
8. Attach actions by shape (cascade, integrator governance, waist redundancy) and review on a regular cycle.

**Common pitfalls**

- Assuming every supply network is a pyramid.
- Equating firm count with resilience while ignoring concentration.
- Stopping the mapping too shallow and mistaking truncation for consolidation.
- Mixing tier conventions across product lines.
- Treating Tier number as a proxy for spend or criticality.

**Conclusion**

Tier shape is a compact structural summary of how breadth changes with depth. Pyramids concentrate risk in visibility, diamonds concentrate it in integrators and hidden shared lower tiers, and hourglasses concentrate it in the waist. Pairing width profiles with concentration measures ($HHI_k$, $N_k^{eff}$) and path-based exposure ($P_{waist}$) turns a visual shape into an actionable risk and governance profile.

**Related Topics**

- Supply network depth, breadth, and horizontal and vertical span
- Bow-tie network architecture
- Supplier concentration measures (HHI, Gini, effective count)
- N-tier mapping and visibility techniques
- Network centrality and chokepoint identification (betweenness, path share)
- Vertical integration and make-versus-buy effects on tier shape
- Tier-1 system integrator and modular sourcing models
- Dual sourcing and redundancy at bottleneck tiers
- Disruption propagation and ripple-effect modeling across tiers
- Multi-tier membership and tier-assignment conventions