## Knowledge Based View and Knowledge Transfer


### Conceptual Foundations

**Key Points**

- The Knowledge-Based View (KBV), articulated primarily by Grant (1996) and Kogut & Zander (1992), extends the Resource-Based View (RBV) by treating knowledge as the single most strategically significant productive resource of the firm.
- KBV reframes the firm itself as an **institution for integrating knowledge**, not merely a nexus of contracts (as in agency theory) or a bundle of assets (as in RBV generally).
- In supply chain contexts, KBV explains why firms form and maintain inter-organizational relationships specifically to access, combine, or transfer knowledge that cannot be efficiently acquired through arm's-length market transactions.

The theory's foundational premise is that markets are poor mechanisms for trading knowledge itself (as opposed to goods embodying knowledge), because knowledge exchange suffers from information asymmetry problems that are more severe than for physical goods — a buyer cannot fully value knowledge without first acquiring it, at which point the seller has lost exclusivity (Arrow's information paradox).

### Taxonomy of Knowledge

**Tacit vs. Explicit Knowledge** (Polanyi, 1966)

| Dimension | Explicit Knowledge | Tacit Knowledge |
| --- | --- | --- |
| Codifiability | Can be written, formalized, transmitted in symbols | Difficult or impossible to fully articulate |
| Transfer mechanism | Documents, manuals, databases, patents | Observation, apprenticeship, joint practice, co-location |
| Transfer cost | Low marginal cost once codified | High — requires shared context and repeated interaction |
| Supply chain example | Technical specifications, ISO procedures, CAD files | Process know-how, quality "feel," troubleshooting intuition |

**Additional Distinctions**

- **Individual vs. Collective knowledge**: knowledge held by a single engineer vs. embedded in organizational routines and team practices.
- **Architectural vs. Component knowledge** (Henderson & Clark, 1990): knowledge of how components interact as a system vs. knowledge of individual components — critical for understanding why supply chain modularity affects what knowledge must be transferred.

### Core Theoretical Mechanisms

**1. Knowledge as the Basis for Firm Boundaries**

Grant's KBV argues that the firm exists because it can integrate specialized individual knowledge more efficiently than markets, through:

- **Rules and directives**: converting tacit knowledge into explicit, applicable standards (reduces need for direct transfer)
- **Sequencing**: organizing production so specialists apply knowledge independently in sequence
- **Routines**: embedding coordination patterns that do not require every actor to understand every other actor's knowledge base

**2. Absorptive Capacity** (Cohen & Levinthal, 1990)

A supplier's or buyer's ability to recognize, assimilate, and apply external knowledge is a function of its pre-existing related knowledge stock:

$$\text{Absorptive Capacity} = f(\text{Prior Related Knowledge}, \text{R\&D Intensity}, \text{Organizational Structure})$$

This has a direct supply chain implication: knowledge transfer initiatives (e.g., a buyer training a supplier on lean manufacturing) succeed only to the extent the receiving firm already possesses sufficient related knowledge to interpret and integrate what is transferred — [Inference] which is frequently cited in the literature as an explanation for why identical supplier-development programs produce highly uneven results across a buyer's supply base.

**3. Knowledge Transfer Channels in Inter-Firm Relationships**

```mermaid
flowchart TD
    A["Codified Transfer"] --> A1["Technical documentation, CAD/BOM data, patents, standards"]
    B["Embedded Transfer"] --> B1["Personnel exchange, joint engineering teams, co-location"]
    C["Embodied Transfer"] --> C1["Knowledge transferred via equipment, tooling, or components"]
    D["Encoded Transfer"] --> D1["Knowledge embedded in software, control systems, ERP configurations"]
    E["Relational Transfer"] --> E1["Learning-by-doing through repeated transaction cycles"]
```

### Knowledge Transfer Frictions in Supply Chains

**Stickiness (Szulanski, 1996)**

Knowledge transfer is not frictionless; Szulanski's framework identifies four originating sources of "stickiness" (transfer difficulty):

1. **Characteristics of the knowledge itself**: causal ambiguity (unclear why a practice works) and unproven-ness (lack of demonstrated track record)
2. **Characteristics of the source**: unmotivated or perceived-as-unreliable knowledge sources
3. **Characteristics of the recipient**: lack of absorptive capacity, lack of motivation ("not invented here" syndrome)
4. **Characteristics of the context**: barren organizational relationships, lack of established transfer channels

**Appropriability Concerns**

A firm sharing proprietary process knowledge with a supplier faces a **knowledge leakage risk**: the supplier may apply the transferred knowledge to serve the firm's competitors. This creates a structural tension in supply chain knowledge transfer:

$$\text{Net Value of Transfer} = \text{Performance Gain from Supplier Capability} - \text{Expected Cost of Competitive Leakage}$$

Firms manage this tension through:

- Selective disclosure (transferring only the minimum knowledge needed for the specific task)
- Contractual IP protections and non-compete clauses
- Relationship-specific customization of transferred knowledge (reducing its value if leaked to a third party)
- Maintaining "core" knowledge in-house while transferring only "peripheral" application knowledge

### KBV vs. Related Theories

| Dimension | Knowledge-Based View | Resource-Based View (RBV) | Transaction Cost Economics |
| --- | --- | --- | --- |
| Core resource | Knowledge specifically (tacit + explicit) | Any valuable, rare, inimitable, non-substitutable (VRIN) resource | N/A — focuses on transaction attributes |
| Firm boundary logic | Efficiency of knowledge integration vs. market | Bundling of resources for competitive advantage | Minimization of contracting/monitoring costs |
| Supply chain implication | Partner selection based on complementary knowledge bases | Partner selection based on complementary VRIN resources | Partner selection/governance based on asset specificity |
| Unit of value creation | Combinative capability across firm boundaries | Firm-level resource stock | Transaction-level cost minimization |

### Application: Supplier Development and Capability Transfer

**Mechanism Design for Effective Transfer**

1. **Diagnose absorptive capacity gap**: assess supplier's existing related knowledge before designing a transfer program.
2. **Match transfer channel to knowledge type**: codified knowledge (specs, standards) via documentation; tacit knowledge (process know-how) via embedded personnel exchange or joint problem-solving teams.
3. **Sequence disclosure**: begin with low-appropriability-risk knowledge to build trust before transferring higher-value proprietary knowledge.
4. **Institutionalize via routines**: convert successfully transferred tacit knowledge into explicit standard operating procedures to reduce future transfer costs and dependency on specific individuals.

### Worked Example

An automotive OEM seeks to transfer Six Sigma quality methodology to a Tier 2 casting supplier with historically high defect rates.

- **Absorptive capacity assessment**: Supplier has basic statistical process control (SPC) knowledge but no prior Six Sigma exposure — moderate absorptive capacity.
- **Stickiness diagnosis**: Knowledge is moderately tacit (requires practiced application, not just reading a manual); source (OEM's quality engineers) is credible; recipient shows motivation (defect rates threaten contract renewal) — low-to-moderate stickiness.
- **Transfer channel selected**: Embedded transfer — OEM embeds a quality engineer at the supplier's facility for 6 months (joint problem-solving), supplemented by codified DMAIC documentation.
- **Appropriability management**: OEM transfers general Six Sigma methodology (widely available, low proprietary value) but withholds its proprietary defect-prediction algorithm (high proprietary value), thereby capturing supplier capability improvement while limiting competitive leakage.
- **Institutionalization**: After 6 months, defect-reduction routines are codified into the supplier's own internal SOPs, reducing future dependency on the embedded engineer.

### Critiques and Limitations

- **Boundary-setting ambiguity**: Critics argue KBV, taken to its logical extreme, struggles to explain why firms don't simply expand indefinitely to internalize all valuable knowledge — the theory under-specifies the *costs* of knowledge integration within a single firm.
- **Overlap with RBV**: Some scholars (e.g., Foss) contend KBV is not a fully distinct theory but a specialized subset of RBV, since knowledge is simply one (albeit important) VRIN resource category.
- **Measurement difficulty**: Tacit knowledge, absorptive capacity, and stickiness are inherently difficult to operationalize and measure empirically, limiting large-sample testing.
- **Underspecifies negative transfer**: The framework centers on beneficial knowledge transfer but pays less systematic attention to how flawed or outdated practices can also propagate through supply chain knowledge-sharing channels.

### Related Topics

- Resource-Based View (RBV) and VRIN Framework
- Absorptive Capacity and Supplier Development Programs
- Organizational Learning Theory in Buyer-Supplier Relationships
- Intellectual Property Protection in Outsourcing Arrangements
- Communities of Practice Across Firm Boundaries
- Dynamic Capabilities Theory
- Modularity Theory and Architectural Knowledge