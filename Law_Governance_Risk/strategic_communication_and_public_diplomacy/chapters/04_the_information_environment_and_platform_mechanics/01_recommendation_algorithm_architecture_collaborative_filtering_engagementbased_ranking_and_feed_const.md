## Recommendation Algorithm Architecture: Collaborative Filtering, Engagement-Based Ranking, and Feed Construction

### Theoretical Framing: Why Architecture Is a Statecraft Variable

Before the technical mechanism, the theoretical stake: in Joseph Nye's soft power framework, influence operates through attraction and agenda-setting rather than coercion or payment. The information environment through which attraction and agenda-setting now travel is not neutral infrastructure — it is a set of engineered systems with specific optimization targets. When a state or non-state actor conducts public diplomacy or, adversarially, disinformation, the recommendation architecture is the terrain, not the message. Understanding it precisely is a prerequisite for both effective strategic narrative construction and defensive resilience planning, because the architecture determines which narratives get distributional advantage independent of their truth value or diplomatic merit.

### Collaborative Filtering: Mechanism

Collaborative filtering (CF) predicts a user's affinity for an item (post, video, account) based on the behavior of other users, not the item's content. Two canonical forms:

**User-based CF**: Find users with historically similar interaction patterns to the target user; recommend items those similar users engaged with that the target user hasn't seen. Similarity is typically computed via cosine similarity or Pearson correlation over interaction vectors.

$$\text{sim}(u,v) = \frac{\sum_{i \in I} r_{u,i} \cdot r_{v,i}}{\sqrt{\sum_{i \in I} r_{u,i}^2} \cdot \sqrt{\sum_{i \in I} r_{v,i}^2}}$$

where $r_{u,i}$ is user $u$'s implicit or explicit signal on item $i$.

**Item-based CF**: Compute similarity between items based on co-engagement patterns (users who liked A also liked B), then recommend items similar to what the user already engaged with. Item-based CF is more common in production systems because item-item similarity matrices are more stable over time than user-user matrices and scale better (items are typically far fewer than users, and their embeddings drift more slowly).

**Matrix factorization** is the modern generalization: decompose the sparse user-item interaction matrix $R$ into low-rank latent factor matrices $U$ (users × $k$ latent dimensions) and $V$ (items × $k$ latent dimensions), such that $R \approx U V^T$. Latent dimensions are not hand-labeled; they are learned directions in embedding space that happen to capture correlated taste patterns. This is the direct ancestor of the embedding-based retrieval used in modern two-tower neural architectures at platform scale.

**Key limitation — the cold-start problem**: CF requires interaction history. A new user or newly posted item has no signal, so pure CF cannot rank it. Platforms address this with content-based fallback (text/image embeddings) blended in until sufficient interaction data accumulates. This matters for information-operations analysis: a freshly created inauthentic account or a newly seeded narrative artifact initially propagates via content-similarity and network-seeding signals, not CF, until it accumulates engagement — a design fact exploited by coordinated campaigns that front-load artificial engagement to bootstrap past cold-start.

### Engagement-Based Ranking: Mechanism

Once a candidate set of items is retrieved (via CF, content similarity, or social-graph signals), a ranking model scores each candidate for a specific user at request time. Modern industrial rankers are multi-task neural networks (commonly a variant of a deep & cross network or multi-gate mixture-of-experts) that predict several engagement probabilities simultaneously:

$$P(\text{like}), \quad P(\text{share}), \quad P(\text{comment}), \quad P(\text{watch\_time} > \tau), \quad P(\text{report})$$

These are combined into a single utility score via a weighted linear or learned combination:

$$\text{score} = \sum_k w_k \cdot P(\text{action}_k \mid \text{user}, \text{item}, \text{context})$$

**The core incentive-alignment problem, stated precisely**: the weights $w_k$ are not proxies for "quality" or "public value" — they are proxies for predicted continued platform usage, because that is the metric tied to advertising revenue. Engagement signals correlate imperfectly with content that a normative communications framework would call informative or accurate. Empirically, negative-affect content (outrage, moral-emotional language, out-group derogation) tends to elevate several of these engagement sub-scores — particularly share and comment rate — independent of factual accuracy. This is not a claim that platforms deliberately optimize for misinformation; it is a structural claim about which engagement proxies the loss function rewards. [Inference: the magnitude of this effect varies by platform, model version, and time period, and platforms have adjusted weighting schemes in response to documented harms — the general direction of the incentive is well-documented in the recommender-systems and computational social science literature, but any specific numeric effect size should be treated as time- and platform-dependent.]

**Watch time / dwell time** deserves specific technical attention because it was a documented inflection point in recommendation history: YouTube's 2012 shift from click-through-rate optimization to watch-time optimization is a well-documented case (reported via Bloomberg and YouTube's own engineering communications) of a metric change that measurably altered content distribution, since watch-time optimization rewards content engineered to extend session length, not necessarily content that serves an external informational or diplomatic objective.

### Feed Construction: The Assembly Pipeline

The end-to-end pipeline that produces what a user sees is typically staged, not a single model:

```mermaid
flowchart LR
    A[Candidate Generation] --> B[Light Ranking]
    B --> C[Heavy Ranking]
    C --> D[Re-ranking / Business Logic]
    D --> E[Feed Assembly]
    A1[Collaborative Filtering] --> A
    A2[Social Graph] --> A
    A3[Content Embedding kNN] --> A
```

1. **Candidate generation**: retrieve a few hundred to few thousand candidates from a corpus of billions, using CF, social-graph traversal (who you follow, who they engage with — second-degree network signals), and content-embedding nearest-neighbor search. This stage optimizes for recall, not precision.
2. **Light ranking**: a cheap, low-latency model scores all candidates to cut the set down (e.g., to a few hundred) before expensive computation.
3. **Heavy ranking**: the full multi-task engagement model described above scores the reduced candidate set.
4. **Re-ranking / business logic**: diversity constraints (avoid showing five consecutive posts from one account), integrity filters (demote or remove policy-violating content, apply "borderline content" demotion — a documented category in several platforms' public integrity reports), and monetization insertion (ads).
5. **Feed assembly**: final ordered list returned to the client.

**Network-structure signal, precisely defined**: this is distinct from CF. Network-structure signals derive from graph topology — who is connected to whom, edge weights (interaction frequency), and structural position (e.g., betweenness centrality, community detection via modularity maximization). A common integrity-relevant application is detecting coordinated inauthentic behavior (CIB) — Facebook's own terminology, defined as networks of accounts working in concert to mislead about who is behind the activity, where the coordination itself, not the content, is the policy violation. CIB detection relies heavily on graph-structural anomalies: near-identical posting timestamps across accounts, unnaturally dense mutual-follow clusters, and content-similarity graphs where near-duplicate text propagates through accounts with no organic social connection. The documented 2018–2020 Internet Research Agency network takedowns (per Stanford Internet Observatory and Graphika joint reports) were substantially identified through this structural analysis, not primarily through content review.

### Disinformation-Resilience Implications: Mechanism, Not Playbook

Two structural properties of the architecture above are directly relevant to public-diplomacy resilience planning, described at the mechanism level:

- **Engagement-optimized ranking creates asymmetric distributional advantage for high-arousal content.** A strategic narrative competing for attention within this system is structurally disadvantaged if it is calibrated for accuracy and nuance rather than emotional activation, independent of the narrative's substantive merit. This is a standing design tension for any state communications apparatus operating on commercial platforms, not a solvable engineering bug.
- **Cold-start dynamics mean early engagement velocity has outsized influence on ultimate reach**, because early engagement signals are what CF and light-ranking stages use to decide whether to promote a candidate to heavy ranking at all. This is why coordinated amplification in a narrative's first hours of existence has disproportionate effect on its lifetime reach — a structural fact about the pipeline, independent of any single campaign's specific tactics, and one reason platforms weight early-engagement authenticity signals (device fingerprinting, account-age, network-structure anomalies) heavily in integrity systems.

### Policy Debate: Platform Regulation and Ranking Transparency

**Case for mandated algorithmic transparency / audits** (e.g., EU Digital Services Act Article 40 researcher data-access provisions): external accountability is impossible without visibility into ranking weights and A/B test history; self-regulation has a documented track record of prioritizing engagement metrics over integrity metrics when they conflict, since the former is directly revenue-linked and the latter is not.

**Case against mandated transparency / for platform discretion**: full algorithmic disclosure creates an adversarial roadmap — the same structural knowledge that enables audit also enables more precise gaming by sophisticated influence operations; ranking systems are also proprietary competitive assets, and disclosure mandates raise unresolved questions about which jurisdiction's regulatory framework governs a globally operating recommendation system trained on globally sourced data.

Both positions are actively contested in ongoing DSA implementation and in U.S. platform-regulation debates; no consensus resolution exists as of this writing. [Unverified as a settled policy matter — this remains an active, evolving regulatory area rather than a resolved question.]

**Next Steps**

- Two-tower neural retrieval architectures and embedding-space nearest-neighbor search at platform scale
- Coordinated inauthentic behavior detection: graph-theoretic and temporal-anomaly methods in depth
- Strategic narrative theory (Miskimmon, O'Loughlin, Roselle) as the communications-side counterpart to this technical architecture
- Content moderation classifier architecture and the precision/recall tradeoff in borderline-content demotion
- Case study: documented state-linked influence operation network takedowns (Stanford Internet Observatory / Graphika methodology)