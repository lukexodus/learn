## Serial, Assembly, Distribution, and General Network Structures


### Overview

Serial, assembly, distribution, and general network structures form a second, complementary classification system to the linear/convergent/divergent/hybrid topology archetypes covered previously — this one drawn primarily from operations research and inventory-theory literature, where it is used to determine which mathematical planning and optimization techniques apply to a given network's structure. Where the prior item's classification emphasized visual shape and centrality-based risk, this classification emphasizes structural constraints on material flow (particularly, how many predecessor and successor nodes each node may have) that directly determine tractability of inventory and production planning models.

**Key Points**

- This classification is defined by precise constraints on predecessor/successor count per node, distinguishing it from the shape-based linear/convergent/divergent/hybrid classification
- Serial structures are a special single-path case; assembly structures constrain each node to at most one successor; distribution structures constrain each node to at most one predecessor; general networks impose no such constraints
- These structural constraints directly determine which classical multi-echelon inventory optimization techniques are analytically tractable versus require heuristic or simulation-based approaches
- Real supply chains are typically general networks, but recognizing when a sub-portion of a chain reduces to the simpler assembly or distribution case allows exact optimization methods to be applied to that sub-portion

### Serial Structures

#### Definition

A serial structure is a strict sequential chain: node $1$ supplies node $2$, node $2$ supplies node $3$, and so on, with each node having exactly one predecessor and exactly one successor (except the endpoints). This is structurally identical to the linear topology from the prior item, but here framed specifically for its role as the foundational case in multi-echelon inventory theory.

```mermaid
graph LR
    E1["Echelon 1<br/>(raw material)"] --> E2["Echelon 2"] --> E3["Echelon 3"] --> E4["Echelon 4<br/>(customer-facing)"]
```

#### Role in Inventory Theory

The serial structure is the foundational building block of classical multi-echelon inventory theory because it is the simplest case for which exact, closed-form optimal inventory policies can be derived. Clark and Scarf's foundational work established that for a serial system, an **echelon base-stock policy** is optimal — one of the earliest and most influential results in multi-echelon inventory optimization. [Inference: this attributes a specific, well-documented foundational result (the Clark-Scarf theorem) to its established source in operations research literature; the precise technical conditions under which the theorem's optimality guarantee holds involve assumptions (e.g., on cost structure and demand distribution) beyond this curriculum's stated rigor target of intuition over full derivation.]

#### Echelon Stock Concept

A key concept enabled by serial structure: **echelon inventory** at a given stage is defined not as the stock physically at that stage, but as the sum of all inventory at that stage *and* every downstream stage:

$$\text{Echelon Inventory}(k) = \sum_{j=k}^{n} \text{Local Inventory}(j)$$

This reframing, which is only unambiguous to define in a serial (or, as covered below, assembly) structure where each node has a single successor, allows the multi-stage inventory problem to be decomposed into a set of simpler single-stage problems solved somewhat independently, which is the core technique underlying the Clark-Scarf result's tractability.

### Assembly Structures

#### Definition

An assembly structure constrains each node to have **at most one successor**, while permitting multiple predecessors — many upstream nodes can feed into a given node, but that node's output goes to only one place. This is structurally equivalent to the convergent topology from the prior item, but here the "at most one successor" constraint is the precise formal condition, rather than a general visual "narrowing" description.

```mermaid
graph LR
    A1["Component A"] --> M["Assembly Node<br/>(single successor)"]
    A2["Component B"] --> M
    A3["Component C"] --> M
    M --> N["Next Stage<br/>(also single successor)"]
```

#### Why the "At Most One Successor" Constraint Matters Analytically

This specific constraint — not merely "many inputs converge," but *each node's output has only one downstream destination* — is what makes assembly systems tractable for extensions of the echelon-stock technique from serial systems. Because each node's output flows to exactly one place, echelon inventory remains well-defined (the sum of a node's stock and all downstream stock is unambiguous, since "downstream" traces a single path from any given node). Multi-echelon assembly systems have been shown, under appropriate conditions, to admit similar echelon base-stock optimality results to the pure serial case. [Inference: this generalization of Clark-Scarf-style results to assembly systems is a documented extension in the multi-echelon inventory literature; specific optimality conditions and any restrictions (e.g., on lead-time structure) are beyond this curriculum's rigor target and should be verified against the specific model formulation in use for any applied analysis.]

#### Example

An electronics assembly system where a single final-product node draws from a converging tree of sub-assembly nodes — each sub-assembly itself potentially converging from multiple component nodes — but where every node in the tree has exactly one downstream destination (no component is shared across two different final products), qualifies as a pure assembly structure. This precise single-successor property is what distinguishes it analytically from a **general network**, covered below, where a component might feed into two or more different downstream assemblies.

### Distribution Structures

#### Definition

A distribution structure constrains each node to have **at most one predecessor**, while permitting multiple successors — a given node's supply comes from only one place, but its output can go to many downstream destinations. This is structurally equivalent to the divergent topology from the prior item, with "at most one predecessor" as the precise formal condition.

```mermaid
graph LR
    S["Single Source<br/>(at most one predecessor throughout)"] --> D1["DC 1"]
    S --> D2["DC 2"]
    D1 --> R1["Retailer A"]
    D1 --> R2["Retailer B"]
    D2 --> R3["Retailer C"]
```

#### Analytical Role

Distribution structures are the setting for classical multi-echelon distribution inventory problems, notably including the analysis of **allocation policies** — how a single upstream source should ration or distribute limited available supply among multiple downstream destinations when total demand exceeds available supply. This connects directly to the rationing/allocation nonlinearity discussed under nonlinear behavior in the prior chapter: distribution-structure analysis is where the formal allocation-policy design work (which downstream node gets priority, and by what rule) is actually carried out.

#### Example

A single regional warehouse allocating a constrained inventory of a popular product across ten retail locations during a demand surge is a canonical distribution-structure planning problem. Because the structure guarantees each retail location's supply traces back to exactly one predecessor (the single warehouse), the allocation problem is well-defined and tractable: the warehouse's optimal policy can be analyzed as a single-source, multi-destination rationing decision, without the added complexity of a retail location potentially drawing from two independent, uncoordinated sources.

### General Network Structures

#### Definition

A general network structure imposes neither constraint: nodes may have multiple predecessors *and* multiple successors simultaneously — a component can feed into multiple different downstream products, and a downstream node can draw from multiple independent upstream sources, without restriction.

```mermaid
graph LR
    S1["Supplier 1"] --> A["Product A"]
    S1 --> B["Product B"]
    S2["Supplier 2"] --> A
    S2 --> C["Product C"]
    A --> D1["Market 1"]
    A --> D2["Market 2"]
    B --> D2
```

In this example, Supplier 1 has multiple successors (feeds both Product A and Product B), and Product A has multiple predecessors (draws from both Supplier 1 and Supplier 2) — violating both the assembly and distribution constraints simultaneously.

#### Why Most Real Supply Chains Are General Networks

Real supply chains overwhelmingly take this general form, because real components are frequently shared across multiple products (violating the assembly "at most one successor" constraint) and real products frequently draw on multiple, overlapping supplier bases for shared components (violating the distribution "at most one predecessor" constraint, when traced back far enough). This is a direct practical consequence of the modularity principle discussed at the start of this curriculum: shared components and platforms, which modularity deliberately promotes for cost and flexibility reasons, are precisely what breaks the clean assembly/distribution structural constraints.

#### Analytical Consequence: Loss of Tractability

The practical significance of this classification is that general networks generally do **not** admit the same exact, closed-form optimal policy results available for serial and assembly structures. The echelon-stock concept, which relies on each node's downstream inventory position being well-defined via a single successor path, breaks down when a node has multiple successors — there is no longer a single unambiguous "downstream" to sum inventory over. [Inference: this tractability loss for general networks, relative to the serial/assembly special cases, is a well-established finding in the multi-echelon inventory optimization literature; specific classes of general networks may admit specialized tractable results under additional restrictive assumptions, which is an active area of ongoing operations-research work rather than a fully closed question.] Practical planning for general network structures typically relies instead on heuristic policies, decomposition approximations (treating sub-portions of the network as if they were serial or assembly for planning purposes), or simulation-based optimization rather than exact analytical solutions.

### Practical Application: Decomposing General Networks Into Tractable Sub-Structures

#### The Practical Value of This Classification

Even though most real supply chains are general networks in full, this classification remains practically valuable because it directs where exact optimization methods *can* still be validly applied: a sub-portion of a general network that happens to satisfy the assembly or distribution constraint locally can be analyzed using the more powerful, exact echelon-based methods, even if the network as a whole cannot.

```mermaid
graph TD
    A["Map full network structure"] --> B{"Does this sub-portion<br/>satisfy assembly or<br/>distribution constraints?"}
    B -->|Yes| C["Apply exact echelon-stock<br/>optimization to this sub-portion"]
    B -->|No| D["Apply heuristic, decomposition,<br/>or simulation-based methods"]
```

#### Example

A manufacturer's full component-sourcing network is a general network (several key components are shared across multiple final products, violating the assembly constraint at the network-wide level). However, examining just the final-assembly stage for a single specific product line — where that product line's own final assembly draws from several dedicated, non-shared sub-assemblies — reveals that this specific sub-portion of the network satisfies the assembly-structure constraint locally, even though the network as a whole does not. The planning team can therefore validly apply exact echelon base-stock optimization to that single product line's dedicated assembly sub-network, while relying on heuristic or simulation-based methods for the shared-component portions of the broader network where the assembly constraint breaks down.

### Comparative Summary

| Structure | Predecessor Constraint | Successor Constraint | Tractability | Classical Result |
| --- | --- | --- | --- | --- |
| Serial | At most one | At most one | Exact optimal policy known | Clark-Scarf echelon base-stock policy |
| Assembly | Multiple allowed | At most one | Exact optimal policy known (under conditions) | Echelon base-stock extensions |
| Distribution | At most one | Multiple allowed | Allocation policy analysis tractable | Allocation/rationing policy theory |
| General | Multiple allowed | Multiple allowed | Generally intractable for exact closed-form solutions | Heuristic/decomposition/simulation methods |

### Relationship to the Prior Item's Classification

This item's classification and the prior item's linear/convergent/divergent/hybrid classification describe overlapping but distinct concerns: the prior item's classification is primarily visual and risk-oriented (where does structural risk concentrate), while this item's classification is primarily formal and optimization-oriented (which exact planning methods apply). Serial corresponds to linear; assembly corresponds to convergent; distribution corresponds to divergent — but this item's precise "at most one predecessor/successor" formal constraints are what actually determine mathematical tractability, a level of precision the shape-based classification alone does not provide.

**Conclusion**

Serial, assembly, distribution, and general network structures classify supply chains by precise predecessor/successor constraints rather than visual shape, and this precision directly determines which classical multi-echelon inventory optimization techniques — most notably echelon base-stock policies, originating from the Clark-Scarf serial-system result — can be applied exactly versus only approximately. Because most real supply chains are general networks due to shared components and platforms (a direct consequence of the modularity principle), the practical value of this classification lies less in labeling an entire chain and more in identifying which specific sub-portions of a general network locally satisfy the assembly or distribution constraints, allowing exact optimization methods to be validly applied where the structure permits.

### Related Topics

- Clark-Scarf Theorem and Echelon Base-Stock Policy Derivation
- Multi-Echelon Inventory Optimization Under General Network Constraints
- Allocation and Rationing Policy Design for Distribution Systems
- Decomposition Heuristics for Non-Tractable Network Structures
- Shared Component Platforms and Their Effect on Network Classification
- Simulation-Based Optimization for General Supply Network Planning