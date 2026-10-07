## Clustering Algorithms for Identifying Modules

### Overview

Clustering algorithms are the computational methods that operate on a Design Structure Matrix to automatically discover module boundaries, replacing manual, intuition-based reordering with a systematic search over possible groupings. As introduced under Design Structure Matrix (DSM) construction and analysis, clustering reorders a DSM's rows and columns to group densely interdependent elements near the diagonal; this topic examines the specific algorithmic approaches that perform this reordering at scale, where manual inspection becomes impractical.

### The Clustering Optimization Problem

Formally, DSM clustering seeks a partition of system elements into groups (clusters) that minimizes a cost function balancing two competing objectives:

- **Minimize inter-cluster dependencies**: dependencies that cross cluster boundaries represent coupling that must be managed through an explicit interface (see principles of clean interface design), so fewer and weaker cross-cluster connections are preferable
- **Minimize intra-cluster sparsity**: a cluster containing elements that do not actually interact much with each other provides little cohesion benefit, so clusters should be internally dense, not just externally sparse

A common formulation combines these into a single objective, such as minimizing total coordination cost:

$$\text{Cost} = \sum_{\text{inter-cluster pairs}} w_{ij} - \lambda \sum_{\text{intra-cluster pairs}} w_{ij}$$

where $w_{ij}$ is the dependency strength between elements $i$ and $j$, and $\lambda$ is a weighting parameter balancing the two objectives; exact formulations vary across specific algorithms.

### Hierarchical Clustering

#### Mechanism

- Begins with every element as its own singleton cluster
- Iteratively merges the two clusters with the strongest mutual dependency (or lowest merge cost) into a single cluster
- Continues merging until either a target number of clusters is reached or a threshold dependency strength is no longer met
- Produces a **dendrogram**: a tree structure showing the merge order, which can be cut at different levels to yield different numbers of clusters (coarser or finer modularization)

#### Strengths and Limitations

- Deterministic and computationally efficient for small-to-moderate systems
- The resulting clusters depend heavily on the chosen linkage criterion (e.g., single-linkage, complete-linkage, average-linkage), which determines how "distance" between clusters is measured during merging — different criteria can produce meaningfully different module boundaries from the same underlying DSM
- Does not explicitly optimize a global coupling/cohesion cost function; it is a greedy, bottom-up heuristic rather than a global optimizer

### Genetic Algorithms (GA) for DSM Clustering

#### Mechanism

- Represents a candidate clustering (an assignment of every element to a cluster) as a "chromosome"
- Maintains a population of candidate clusterings, evaluating each against the coordination cost function
- Applies genetic operators — selection (favoring lower-cost clusterings), crossover (combining two candidate clusterings), and mutation (randomly reassigning some elements) — across generations to search the space of possible clusterings
- Converges toward a low-cost (near-optimal) clustering after sufficient generations, though global optimality is not guaranteed

#### Strengths and Limitations

- Can escape local optima that greedy hierarchical approaches may become trapped in, since the search explores diverse candidate solutions in parallel
- Directly optimizes an explicit coordination cost function rather than relying on a fixed merge heuristic, making the clustering objective more transparent and tunable
- Computationally more expensive than hierarchical clustering and requires tuning of algorithm parameters (population size, mutation rate, number of generations)

### The Idicula-Gutierrez-Thebeau (IGT) Algorithm

- A widely cited clustering algorithm specifically developed for DSM analysis in engineering design contexts, combining elements of simulated annealing-style stochastic search with a DSM-specific cost function
- Iteratively proposes changes to the current clustering (moving an element between clusters, or merging/splitting clusters) and accepts or rejects each change based on whether it improves the coordination cost function, with some tolerance for temporarily accepting worse solutions (as in simulated annealing) to avoid premature convergence to a local optimum
- Commonly used as a benchmark or default clustering method in DSM-focused engineering design software, given its origin as a purpose-built method for this specific problem rather than a generic clustering technique adapted from another domain

### Clustering Algorithm Selection (svg_diagram)

```mermaid
flowchart TD
    A[DSM Populated with Dependencies] --> B{System Size and Complexity}
    B -- Small/Simple --> C[Hierarchical Clustering]
    B -- Large/Complex, Need Global Optimization --> D{Computational Budget Available?}
    D -- Limited --> E[IGT Algorithm]
    D -- Ample --> F[Genetic Algorithm]
    C --> G[Candidate Module Boundaries]
    E --> G
    F --> G
    G --> H[Engineering Review and Interface Definition]
```

### Practical Considerations in Algorithmic Clustering

#### Weighting Dependency Types

- Not all dependencies carry equal design significance; a strong energy-transfer dependency (e.g., a shared power path) may warrant more weight in the cost function than a weak informational dependency (e.g., an occasional status message)
- Clustering algorithms require these weights as an input, meaning the quality of the resulting clustering depends on the quality of the underlying dependency strength assessment — a step that still requires engineering judgment even when the clustering itself is automated

#### Constraints from Existing Standards

- Real modular robotic design often has pre-existing constraints (an established component-sharing strategy, a fixed platform interface — see platform-based design and product family architectures) that a pure cost-minimizing clustering algorithm does not know about
- Practical application typically treats algorithmic clustering output as a starting recommendation to be reviewed against such constraints, rather than as a final, unquestionable design decision

#### Validating Clustering Results Against Engineering Judgment

- A clustering algorithm optimizes strictly against the DSM's encoded dependencies; it cannot account for considerations outside the matrix (manufacturing constraints, safety requirements, organizational team boundaries) unless those are explicitly encoded as additional dependencies or constraints
- Clustering results should be reviewed by engineers familiar with the system to confirm the suggested module boundaries are sensible in light of considerations the DSM may not fully capture

**Example**

```plaintext
Applying hierarchical clustering to the joint assembly DSM
introduced under Design Structure Matrix construction:

Initial state: 6 singleton clusters (M, G, E, T, H, D)

Merge step 1: M and G merge (high dependency strength) ->
  {M,G}, E, T, H, D
Merge step 2: {M,G} and E merge -> {M,G,E}, T, H, D
Merge step 3: H merges with {M,G,E} due to structural/
  thermal dependencies -> {M,G,E,H}, T, D
Stopping point (threshold reached): further merges would
  combine weakly-connected elements (T, D) into the large
  cluster, which would reduce overall clustering quality

Resulting suggested modules:
  Module 1: {Motor, Gearbox, Encoder, Housing} -- "drivetrain
    module"
  Module 2: {Torque Sensor} -- separable inline module
  Module 3: {Motor Driver} -- separable electronics module

This matches the manual DSM interpretation from the prior
topic, but was derived here through a systematic merge
process rather than visual inspection.
```

#### Key Points

- Clustering algorithms automate the discovery of module boundaries from a populated DSM by optimizing a coordination cost function that balances minimizing inter-cluster dependencies against maximizing intra-cluster density
- Hierarchical clustering is computationally efficient and produces an interpretable dendrogram but is a greedy heuristic sensitive to the chosen linkage criterion, not a global optimizer
- Genetic algorithms and the IGT algorithm perform more thorough, cost-function-driven searches capable of escaping local optima, at higher computational cost and with additional parameter tuning requirements
- The quality of any clustering algorithm's output depends directly on the quality of the underlying dependency strength weighting in the DSM, which still requires engineering judgment to establish
- Algorithmic clustering results should be treated as a systematic starting recommendation for module boundary decisions, reviewed against real-world constraints (manufacturing, safety, organizational structure) that the DSM may not fully capture

### Algorithm Comparison

| Algorithm | Approach | Optimality | Computational Cost | Best Suited For |
| --- | --- | --- | --- | --- |
| Hierarchical clustering | Greedy bottom-up merging | Local (heuristic) | Low | Small-to-moderate systems, quick analysis |
| Genetic algorithm | Population-based stochastic search | Near-global (not guaranteed) | High | Large, complex systems with ample compute budget |
| IGT algorithm | Simulated-annealing-style stochastic search | Near-global (not guaranteed) | Moderate | DSM-specific engineering design applications |

**Next Steps**

- Coordination cost function formulation and parameter tuning for DSM clustering
- Simulated annealing fundamentals and its application to combinatorial design problems
- Multi-domain matrix (MDM) clustering across component, function, and organizational layers
- Software tools implementing IGT and genetic algorithm DSM clustering
- Integrating manufacturing and organizational constraints into automated clustering workflows