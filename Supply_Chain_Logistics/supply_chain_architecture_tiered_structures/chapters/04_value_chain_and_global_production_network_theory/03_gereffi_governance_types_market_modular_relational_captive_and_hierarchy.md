## Gereffi Governance Types: Market, Modular, Relational, Captive, and Hierarchy

### Overview

The Gereffi-Humphrey-Sturgeon (GHS) governance typology, introduced in their influential 2005 paper "The Governance of Global Value Chains," provides a five-type framework explaining how coordination and power are organized between lead firms and suppliers across internationally dispersed value chains. Building directly on the transaction cost economics foundation introduced in the Vertically Integrated Structures topic and the GCC-to-GVC transition covered previously in this chapter, this typology remains the most widely cited and applied governance classification system in global value chain research and practice.

**Key Points**

- The typology positions five governance types along a spectrum of increasing explicit coordination and power asymmetry between lead firms and suppliers: Market, Modular, Relational, Captive, and Hierarchy.
- Governance type is determined jointly by three variables: the complexity of information and knowledge transfer required for a transaction, the extent to which that complexity can be codified (reduced to transmittable specifications), and the capabilities of actual and potential suppliers relative to the requirements of the transaction.
- Unlike GCC's binary producer-driven/buyer-driven distinction, this typology is explicitly derived from and consistent with Williamson-style transaction cost economics, giving it stronger theoretical grounding for predicting *why* a given governance type emerges in a specific context.

### The Three Determining Variables

**Key Points**

- **Complexity of transactions**: how much information (specifications, tacit knowledge, technical requirements) must be transferred between buyer and supplier to complete the transaction to the required standard. Higher complexity increases the coordination burden.
- **Ability to codify transactions**: the extent to which the necessary information can be reduced to explicit, transmittable specifications (technical drawings, standardized data formats, formal contracts) without requiring extensive tacit knowledge exchange. Higher codifiability reduces the coordination burden even when complexity is high.
- **Capabilities in the supply base**: the extent to which actual and potential suppliers possess the competence to meet the buyer's requirements, including the ability to interpret and act on codified specifications independently. Higher supplier capability reduces the need for direct buyer oversight and intervention.

The interaction of these three variables — not any single one alone — determines which governance type an efficient transaction structure will exhibit.

```mermaid
flowchart TB
    Complexity[Transaction Complexity]
    Codify[Codifiability]
    Capability[Supplier Capability]
    Complexity --> Governance[Governance Type Outcome]
    Codify --> Governance
    Capability --> Governance
```

### The Five Governance Types

#### 1. Market

**Determining conditions**: low transaction complexity, high codifiability, high supplier capability.

Transactions are coordinated through price alone, with minimal explicit governance beyond the transaction itself. Buyers can readily switch between suppliers, and suppliers can readily switch between buyers, because product specifications require little transaction-specific knowledge transfer and many capable alternative partners exist on both sides.

**Example**: Purchasing standardized raw materials or basic commodity components where specifications are simple and widely understood, and numerous qualified suppliers compete on price.

#### 2. Modular

**Determining conditions**: high transaction complexity, but high codifiability; high supplier capability.

Suppliers produce "full packages" to a customer's technical specifications, taking full responsibility for process technology and component/module sourcing decisions themselves. The complexity is manageable despite being high because it can be codified into detailed technical standards that capable suppliers can interpret and execute with minimal buyer oversight.

**Example**: Contract electronics manufacturing, where a supplier receives detailed technical specifications and independently manages the full production process, sourcing sub-components as needed — directly reflecting the Modular and Ecosystem Based Structures topic from the prior chapter.

#### 3. Relational

**Determining conditions**: high transaction complexity, low codifiability; high supplier capability.

Complex transactions requiring significant tacit knowledge exchange that cannot be fully codified into explicit specifications. Coordination instead relies on mutual dependence, reputation, trust, and often geographic or social proximity, since detailed technical specification alone cannot substitute for direct, sustained interaction.

**Example**: Specialized component design collaborations requiring close, ongoing engineering dialogue between buyer and supplier engineering teams — connecting directly to the Industrial Cluster structures topic, where geographic proximity facilitates exactly this kind of tacit knowledge exchange.

#### 4. Captive

**Determining conditions**: high transaction complexity, high codifiability; low supplier capability.

Transactions could in principle be codified, but suppliers lack the independent capability to interpret and execute specifications without significant buyer intervention, monitoring, and control. This creates high supplier dependence on the lead firm, which typically provides technical assistance, monitors closely, and can exercise substantial control over supplier operations as a condition of the relationship.

**Example**: A lead firm providing detailed technical assistance, quality control oversight, and sometimes equipment or working capital to a lower-capability supplier who could not otherwise meet specifications independently — echoing the dependency dynamics observed in vertical keiretsu relationships despite the absence of equity ties.

#### 5. Hierarchy

**Determining conditions**: high transaction complexity, low codifiability; low supplier capability (or no capable external suppliers exist at all).

When transactions are too complex to codify and no external supplier possesses adequate capability, the lead firm vertically integrates the activity internally rather than attempting to govern it through any external relationship. This is the GVC framework's explicit point of convergence with vertical integration theory covered earlier in this curriculum.

**Example**: A firm bringing a highly specialized, proprietary process in-house because no external supplier has developed the tacit capability to execute it, and the risk of relying on an underdeveloped external supplier is unacceptable.

```mermaid
flowchart LR
    Market[Market:<br/>Low complexity,<br/>high codify,<br/>high capability] --> Modular[Modular:<br/>High complexity,<br/>high codify,<br/>high capability]
    Modular --> Relational[Relational:<br/>High complexity,<br/>low codify,<br/>high capability]
    Relational --> Captive[Captive:<br/>High complexity,<br/>high codify,<br/>low capability]
    Captive --> Hierarchy[Hierarchy:<br/>High complexity,<br/>low codify,<br/>low capability]
```

### Summary Table: Determining Variables by Governance Type

| Governance Type | Transaction Complexity | Codifiability | Supplier Capability | Coordination Mechanism | Power Asymmetry |
| --- | --- | --- | --- | --- | --- |
| Market | Low | High | High | Price | Minimal |
| Modular | High | High | High | Technical specifications | Low |
| Relational | High | Low | High | Trust, reputation, proximity | Moderate, mutual |
| Captive | High | High | Low | Buyer monitoring and assistance | High (supplier dependent) |
| Hierarchy | High | Low | Low/none available | Internal management authority | N/A (single firm) |

### Dynamic Movement Between Governance Types

**Key Points**

- Governance type is not fixed; as the three determining variables shift over time, an efficient governance structure will shift correspondingly. This dynamic property is one of the typology's key analytical strengths over the static GCC binary classification.
- **Supplier capability building** is a particularly important dynamic pathway: as suppliers in a captive relationship develop greater independent capability (often partly through the technical assistance provided by the lead firm itself), the relationship can migrate toward modular or relational governance, reducing lead-firm control but also reducing lead-firm coordination burden.
- **Codification improvements** (new technical standards, improved digital design-sharing tools) can shift a relational relationship toward modular governance by making previously tacit knowledge explicitly transmittable.
- **Rising transaction complexity** (e.g., due to increased product sophistication) can shift a market relationship toward modular or relational governance as simple price-based coordination becomes insufficient.
- This dynamic movement directly connects to the economic upgrading concept from the prior topic: functional upgrading by a supplier (moving into higher-value activities) is often both a cause and a consequence of governance type migration from captive toward relational or modular positions.

### Connecting Governance Types to Prior Curriculum Topics

**Key Points**

- **Market governance** aligns with classic arm's-length, mesh-style multi-sourcing relationships where numerous qualified suppliers compete on standardized terms.
- **Modular governance** is the direct transactional-level expression of the Modular and Ecosystem Based Structures topic, where standardized interfaces allow capable, independent module producers to serve a platform with minimal buyer oversight.
- **Relational governance** underpins the coordination logic of Industrial Cluster structures and vertical keiretsu relationships, where geographic proximity, repeated interaction, and mutual trust substitute for codified specification.
- **Captive governance** closely parallels the dependency dynamics of chaebol/keiretsu-affiliated suppliers and anchor-dominated supplier park tenancy, where a dominant firm exercises substantial control over a dependent supplier despite the absence of formal ownership.
- **Hierarchy governance** is the GVC framework's direct restatement of vertical integration: when no external governance arrangement can efficiently manage a transaction, the firm internalizes it.

### Analytical and Practical Applications

**Key Points**

- **Risk assessment**: governance type predicts where and how supply chain risk concentrates — captive relationships concentrate risk and recovery responsibility at the lead firm; market relationships distribute risk broadly but with limited lead-firm influence over any single supplier's recovery.
- **Sourcing strategy design**: understanding which governance type is appropriate for a given category (based on its actual complexity, codifiability, and available supplier capability) helps firms avoid mismatched governance choices, such as attempting pure market-based sourcing for a transaction whose complexity and low codifiability actually require relational governance.
- **Supplier development strategy**: firms operating captive relationships can make a deliberate strategic choice to invest in supplier capability building, understanding this will likely shift the relationship toward modular or relational governance over time — a trade-off between short-term control and long-term coordination cost reduction.
- **Upgrading strategy for suppliers**: suppliers seeking functional upgrading can use the typology to identify which capability investments (process capability, codification-compatible systems, direct relationship investment) would most effectively shift their governance position toward less dependent, higher-value arrangements.

### Common Pitfalls

- Applying a single governance type label to an entire firm or entire supply chain, when in practice different categories or product lines within the same firm's supply chain frequently exhibit different governance types simultaneously.
- Treating governance type as a permanent classification rather than recognizing it as a snapshot subject to change as complexity, codifiability, and capability evolve — often faster than firms' internal strategic assumptions are updated.
- Confusing captive governance (high dependence due to low supplier capability, despite high codifiability) with hierarchy (internalization due to inability to codify at all) — these represent different underlying conditions despite both involving significant lead-firm control.
- Assuming governance type alone determines value capture outcomes without also considering the broader Five Forces industry structure and value chain positioning (smile curve effects) covered in the preceding topics — governance type explains coordination mechanism, not the full picture of value distribution.

### Related Topics

- From Global Commodity Chains to Global Value Chains
- Value Chain Analysis and Five Forces Perspective
- Economic Upgrading (Process, Product, Functional, Inter-Chain)
- Vertically Integrated Structures
- Modular and Ecosystem Based Structures
- Industrial Cluster and Supplier Park Structures
- Keiretsu, Chaebol, and Business Group Structures