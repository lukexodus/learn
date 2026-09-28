## Focal Firm as the Reference Point for Tier Counting


### Definition

The **focal firm** is the company whose perspective anchors all tier numbering in a supply network — it is the origin node ($\text{tier} = 0$) from which every other entity's tier number is measured as a positional distance. Tier counting is not an absolute or global property of any supplier; it is always **relative to a chosen reference point**, and that reference point is, by convention, the firm conducting the analysis, design, or mapping exercise — typically the brand owner, OEM, or the entity that owns the customer relationship for the end product.

Formally, for a supply network modeled as a directed graph $G = (V, E)$ where an edge $S_i \rightarrow S_j$ denotes "$S_i$ supplies $S_j$," the focal firm $F \in V$ is designated $\text{tier}(F) = 0$, and every other node's tier is:

$$\text{tier}(S) = \min_{\text{paths } p:\, S \to F} |p|$$

i.e., the shortest path length (in supply hops) from that supplier to the focal firm, traversing the graph in the direction of material/value flow.

### Why a Reference Point Is Necessary

Without a designated focal firm, "tier" is meaningless — supply networks are not intrinsically layered; they are meshes of many-to-many buyer-supplier relationships. A given company might simultaneously sell to dozens of different downstream customers, each of whom would compute a different tier number for that same company. Tiering is therefore always an **egocentric graph measure** (analogous to eccentricity or distance-from-source in network theory), not a property inherent to the node itself.

This has several consequences central to the topic:

**1. Tier number is not a fixed attribute of a company**

The same supplier can hold different tier positions depending on whose supply chain is being mapped. A precision-bearing manufacturer might be:

- Tier 1 to a bicycle-component brand (direct contract)
- Tier 2 to a bicycle manufacturer (via that component brand)
- Tier 4 to a mass retailer (via manufacturer → component brand → sub-supplier chain)

**2. The focal firm choice is a modeling decision, not a fact of nature**

In multi-echelon analysis, whoever is running the mapping exercise selects the focal firm — usually themselves. A Tier 1 automotive supplier conducting its *own* supply chain risk assessment will designate *itself* as tier 0 and recompute tiers for its own upstream base; from its internal perspective, its own suppliers become "its Tier 1," even though the same companies might be "Tier 2" from the automaker's vantage point. This is sometimes called a **shifted reference frame** or **nested tiering perspective**.

**3. Downstream tiers can also be defined (less commonly)**

While tiering conventionally refers to upstream (supply-side) hops, the same distance logic can, in principle, extend downstream — e.g., "Tier 1 distributor," "Tier 2 retailer" — counting hops toward the end customer rather than away from them. Most supply chain tiering literature and practice, however, reserves "tier" specifically for the upstream/supplier direction, treating downstream layers under separate terminology (distribution channel echelons, e.g., "Level 1 distributor").

### Key Points

- **Tier 0 is a convention, not universal.** Some frameworks label the focal firm itself as "Tier 0"; others omit numbering the focal firm entirely and start supplier counting at "Tier 1" for the first upstream layer — both conventions are in active use, so tier numbering schemes should always be stated explicitly when shared across organizations.
- **Changing the focal firm re-derives the entire tier map.** There is no way to "translate" one firm's tier assignments into another firm's tier assignments without recomputing shortest paths from the new reference point — tier numbers do not compose additively across different focal-firm perspectives in any simple way, because paths can branch and merge.
- **Multi-focal-firm ambiguity is common in shared supplier networks.** A supplier serving multiple OEMs in the same industry (e.g., a common semiconductor fab serving several automakers) will have as many different tier assignments as there are focal firms querying it — this is a primary reason cross-industry standardized tier labeling (e.g., "this is a Tier 2 company," stated without reference to a specific focal firm) is imprecise and should generally be avoided in rigorous documentation.
- **The focal firm anchors contractual, not merely material, distance in most frameworks.** Tier assignment is generally based on the *contracting* relationship chain, not pure physical logistics flow — a distributor or trading company sitting between two manufacturers can compress or obscure the "true" positional tier depending on whether contracts or physical material flow are used as the graph's edges. Analysts must specify which edge-definition (contractual vs. physical-flow) they are using.
- **Practical mapping software and questionnaires** (e.g., supplier-provided sub-tier disclosure forms) implicitly assume a single organization is the reference point issuing the survey — respondents report "who is your Tier 1 supplier for X," and the resulting map is only valid from the surveying firm's perspective.

### Reference Frame Diagram

```mermaid
flowchart TB
    subgraph FrameA["Reference Frame: OEM as Focal Firm"]
        direction LR
        S3a["Company X
= Tier 3"] --> S2a["Tier 2"] --> S1a["Tier 1"] --> OEM["OEM
(Tier 0 / Focal Firm)"]
    end
    subgraph FrameB["Reference Frame: Company X as Focal Firm"]
        direction LR
        S3b["Raw Material Supplier
= Tier 1"] --> CX["Company X
(Tier 0 / Focal Firm)"]
    end
    S3a -.same physical entity as.-> S3b
```

The diagram shows the same physical entity ("Company X") occupying **Tier 3** in the OEM's reference frame while simultaneously being its **own Tier 0** when it runs its own internal supplier risk assessment — and it would occupy yet another tier number (likely Tier 1) in an intermediate Tier 2 supplier's reference frame.

### Example

A running-shoe brand (focal firm, Tier 0) sources as follows:

| Reference Frame | Entity | Assigned Tier |
| --- | --- | --- |
| Shoe brand's frame | Shoe assembly factory | Tier 1 |
| Shoe brand's frame | Rubber outsole compounder | Tier 2 |
| Shoe brand's frame | Synthetic rubber (SBR) producer | Tier 3 |
| Shoe brand's frame | Petrochemical feedstock refiner | Tier 4 |
| **Rubber compounder's own frame** | Synthetic rubber (SBR) producer | **Tier 1** (not Tier 3) |
| **Rubber compounder's own frame** | Petrochemical feedstock refiner | **Tier 2** (not Tier 4) |

When the rubber compounder runs its own supplier risk program, it correctly treats the SBR producer as its Tier 1 — the shoe brand's tier labels are irrelevant to that internal exercise. If the shoe brand's sustainability team requests "Tier 3 supplier disclosure" directly from the rubber compounder, they must communicate clearly that they mean "your Tier 1" (i.e., the compounder's own Tier 1 is the brand's Tier 3) — a frequent source of confusion in supply-chain transparency and conflict-minerals reporting programs.

### Next Steps

- **Multi-Echelon Supply Chain Network Modeling**
- **Sub-Tier Supplier Disclosure Programs and Cascading Surveys**
- **Nested / Recursive Tiering in Complex Assemblies**
- **Graph-Theoretic Representations of Supply Networks (Shortest-Path Algorithms)**
- **Shared Supplier Risk Across Multiple Focal Firms (Common-Mode Supplier Exposure)**
- **Contractual vs. Physical-Flow Edge Definitions in Supply Chain Graphs**