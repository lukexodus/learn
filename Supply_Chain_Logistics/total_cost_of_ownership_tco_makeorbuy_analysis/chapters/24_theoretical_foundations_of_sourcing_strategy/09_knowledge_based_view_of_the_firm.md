## Knowledge Based View of the Firm


### Overview

The Knowledge-Based View (KBV), developed principally through the work of Robert Grant and Ikujiro Nonaka, and building on earlier foundations laid by Edith Penrose's theory of firm growth, extends the Resource-Based View by proposing a more specific and, its proponents argue, more fundamental claim: knowledge is not merely one resource category among many but the single most strategically significant resource a firm possesses, and the firm's primary economic function is to serve as an efficient mechanism for **integrating** specialized knowledge held by individuals — not, as classical economic theory of the firm often implicitly assumed, for creating or storing knowledge itself. This reframing has direct and distinctive implications for make-or-buy analysis, particularly for decisions involving tacit expertise, organizational learning, and knowledge-intensive capabilities.

### The Foundational Premise: Knowledge Integration, Not Knowledge Creation

Grant's foundational argument observes that knowledge is typically created by individuals, not organizations — an organization's role is not primarily to generate new knowledge itself but to provide the mechanisms through which the specialized knowledge held by many different individuals can be **integrated** to produce goods and services, since no single individual can possess more than a small fraction of the total specialized knowledge required for most productive activities in a modern economy.

**Key Points**: This reframes the fundamental question "why does the firm exist" (Coase's original question, addressed by Transaction Cost Economics through the lens of transaction costs) as instead being substantially about **efficient knowledge integration** — firms exist because they provide superior mechanisms, relative to market contracting, for integrating the highly specialized (and, critically, often difficult-to-transfer) knowledge held by many individual specialists into a coherent productive output.

### Tacit Versus Explicit Knowledge

The KBV's most operationally important distinction, drawn substantially from Michael Polanyi's philosophical work on tacit knowledge and elaborated by Nonaka's organizational knowledge-creation theory, separates knowledge into two fundamentally different types with very different make-or-buy implications:

| Dimension | Explicit Knowledge | Tacit Knowledge |
| --- | --- | --- |
| Definition | Knowledge that can be codified, written down, and transmitted in formal, systematic language | Knowledge that is personal, context-specific, and difficult to formalize or communicate directly |
| Transferability | Relatively easy to transfer via documents, manuals, formal training, code, specifications | Difficult to transfer except through direct experience, observation, extended practice, and close interpersonal interaction |
| Typical technology examples | API documentation, written coding standards, formal architecture diagrams, published algorithms | Deep intuition for why a particular system behaves unexpectedly, judgment about which edge cases matter in a specific business context, skill in debugging an idiosyncratic legacy system |
| Make-or-buy implication | Relatively transferable via market contracting (a vendor can transmit explicit knowledge through documentation, licensing, and training) | Difficult to acquire via simple market contracting; typically requires either internal development over time or acquisition of the specific individuals/teams possessing it |

**Key Points**: The tacit/explicit distinction provides KBV's central practical prescription for sourcing decisions: **capabilities substantially dependent on tacit knowledge are poorly suited to simple market contracting (arm's-length "buy") and favor either internal development or acquisition of the specific human capital that embodies the knowledge**, while capabilities substantially reducible to explicit, codifiable knowledge are more readily and efficiently sourced through the market, since the codifiable knowledge itself can be transmitted, licensed, or documented without requiring the deep organizational integration tacit knowledge demands.

### The SECI Model of Knowledge Conversion

Nonaka's SECI model describes four modes through which tacit and explicit knowledge convert into one another within an organization, providing insight into how organizational knowledge — and by extension, organizational capability — is actually created and grown over time, which is directly relevant to assessing the feasibility and time-cost of a "build" decision for a knowledge-intensive capability.

```mermaid
flowchart TD
    A[Socialization: Tacit to Tacit] --> B[Externalization: Tacit to Explicit]
    B --> C[Combination: Explicit to Explicit]
    C --> D[Internalization: Explicit to Tacit]
    D --> A
    A1[Shared experience, observation, apprenticeship] -.-> A
    B1[Articulating tacit insight into concepts, metaphors, documentation] -.-> B
    C1[Systematizing and combining explicit knowledge into more complex explicit knowledge] -.-> C
    D1[Learning by doing - explicit knowledge becomes embodied tacit skill] -.-> D
```

- **Socialization (tacit to tacit)**: Knowledge transfer through shared experience, observation, imitation, and practice without necessarily any explicit articulation — the classic mechanism, for instance, by which apprenticeship or close pair-programming between a senior and junior engineer transfers debugging intuition that has never been, and perhaps cannot be fully, written down.
- **Externalization (tacit to explicit)**: The genuinely creative and often organizationally valuable process of articulating tacit knowledge into explicit concepts, models, metaphors, or documentation — this conversion is often the most difficult step in the cycle, since the whole nature of tacit knowledge is that it resists straightforward verbalization, and organizations that successfully externalize valuable tacit knowledge into documented form gain the ability to scale and transfer it more broadly than pure socialization would allow.
- **Combination (explicit to explicit)**: Systematizing, sorting, combining, and reconfiguring existing explicit knowledge into new, more complex explicit knowledge — this is the mode most directly amenable to formal information systems, documentation platforms, and knowledge-management technology.
- **Internalization (explicit to tacit)**: The process by which explicit knowledge (documentation, formal training materials) is absorbed through practice into embodied, tacit skill — an individual reading a well-written architectural design document and, over subsequent months of hands-on work, converting that explicit knowledge into genuine, internalized expertise.

`[Inference]` This cyclical model has a direct implication for the time horizon of "build" decisions involving substantially tacit-knowledge-dependent capabilities: since tacit knowledge accumulates through repeated cycles of socialization, externalization, combination, and internalization rather than being acquirable instantaneously through a single training event or documentation effort, a "build" TCO estimate that assumes rapid internal capability development for a genuinely tacit-knowledge-intensive domain likely understates the true time-to-competency, independent of the nominal engineering-hours estimate.

### KBV's Distinctive Contribution to Make-or-Buy Analysis

**Key Points**

Comparing KBV's diagnostic lens to the frameworks previously treated in this chapter:

| Framework | Primary Diagnostic Question for Make-or-Buy |
| --- | --- |
| Transaction Cost Economics | Does this transaction involve high asset specificity and uncertainty, creating holdup risk under market contracting? |
| Resource-Based View / Core Competence | Is this resource/competence valuable, rare, inimitable, and does the organization have the capacity to exploit it? |
| Property Rights Theory | Whose relationship-specific investment is more critical to value creation, and does that party hold residual control rights? |
| Agency Theory | What are the ongoing monitoring, bonding, and residual-loss costs of delegating this task to an internal or external agent? |
| Knowledge-Based View | Is the capability substantially dependent on tacit knowledge that resists market transfer, or is it substantially reducible to transferable explicit knowledge? |

KBV's distinctive practical value is in explaining a pattern the other frameworks do not directly address: **why some capabilities that appear, on a pure Transaction Cost Economics analysis, to involve only moderate asset specificity or holdup risk are nonetheless very difficult to successfully outsource or acquire quickly** — because the binding constraint is not contractual/governance risk but the sheer difficulty of transferring the underlying tacit knowledge through any contractual mechanism at all, regardless of how well the contract is designed.

### Absorptive Capacity

A closely related and highly practical concept, developed by Wesley Cohen and Daniel Levinthal, is **absorptive capacity**: a firm's ability to recognize the value of new, external knowledge, assimilate it, and apply it to commercial ends. Critically, Cohen and Levinthal's central finding is that absorptive capacity is **substantially a function of a firm's pre-existing related knowledge** — an organization with little existing internal expertise in a domain will struggle to effectively evaluate, absorb, and productively use externally-sourced knowledge in that same domain, even when the external knowledge is nominally available for purchase or licensing.

**Direct Make-or-Buy Implication**

`[Inference]` This creates an important practical caution for a pure "buy" strategy applied to a domain where the organization currently has minimal internal expertise: acquiring a vendor's technology, licensing a knowledge-intensive service, or even hiring a small number of external experts may fail to produce the expected organizational capability improvement if the organization lacks sufficient pre-existing related knowledge to effectively absorb, integrate, and productively apply what has been acquired — suggesting that some minimal internal capability investment (a "build" component, even if modest) may be a practical prerequisite for a "buy" strategy to succeed in a genuinely unfamiliar knowledge domain, rather than build and buy being purely substitutable options.

### Applying KBV to a Technology Sourcing Decision: Worked Example

Consider an organization evaluating whether to build an internal machine learning operations (MLOps) capability versus engaging an external consultancy or licensing a managed platform:

- **Assess the explicit-knowledge component**: Standard MLOps tooling configuration, established architectural patterns, and widely-documented best practices constitute substantially explicit, codifiable knowledge — readily transferable via a vendor's documentation, a consultancy's standard playbook, or a managed platform's built-in workflows.
- **Assess the tacit-knowledge component**: Judgment about which specific model-monitoring alerts genuinely matter for the organization's particular business context, intuition for diagnosing subtle data-drift issues specific to the organization's proprietary data characteristics, and institutional knowledge of how the organization's specific stakeholders will react to model behavior changes constitute substantially tacit knowledge that is unlikely to transfer completely even through an otherwise well-executed consulting engagement or platform licensing arrangement.
- **Assess organizational absorptive capacity**: If the organization has minimal pre-existing internal data science or software engineering capability, `[Inference]` a pure "buy" (fully outsourced consultancy build, with no internal capability investment) risks producing a working system that the organization cannot effectively maintain, adapt, or troubleshoot once the consultancy engagement ends, since the tacit organizational learning that would normally accumulate during a build process never developed internally — favoring at minimum a hybrid approach where internal staff are embedded alongside external experts specifically to enable the socialization and internalization knowledge-conversion modes described above.

### Knowledge-Based View and Vendor Transition/Exit Risk

**Key Points**

KBV provides a distinctive lens for assessing switching costs and exit risk in "buy" decisions, complementing the asset-specificity-based switching cost analysis covered under Transaction Cost Economics: a vendor relationship that has become substantially reliant on the vendor's tacit, non-codified expertise (rather than merely their explicit, documented processes) presents elevated switching risk **even if formal data portability and contractual exit terms are favorable**, since the organization may find that critical operational knowledge existed only in the heads of specific vendor personnel and was never adequately externalized into transferable documentation during the course of the relationship — a risk that argues for contractually requiring ongoing knowledge-externalization deliverables (documentation, recorded training, structured knowledge-transfer sessions) throughout a vendor engagement, not merely at its termination.

### Critiques and Limitations

- **Overlap and boundary ambiguity with the Resource-Based View**: `[Speculation]` Some scholars have questioned whether KBV constitutes a genuinely distinct theory from RBV or is more accurately characterized as a specific, elaborated application of RBV focused on one particular resource category (knowledge) — a debate that remains somewhat unresolved in the strategic management literature, though the tacit/explicit distinction and the SECI model are broadly agreed to offer practically useful analytical tools regardless of how the theory is formally classified relative to RBV.
- **Difficulty of ex-ante tacit-knowledge assessment**: Precisely because tacit knowledge resists codification and explicit articulation by definition, assessing in advance how much of a given capability's value depends on tacit versus explicit knowledge is itself a somewhat tacit, judgment-intensive exercise — there is no simple checklist analogous to VRIO's four criteria for making this determination with high confidence before a sourcing decision is made and its consequences observed.
- **Potential for overstating tacit-knowledge barriers as a defensive rationale**: `[Inference]` Similar to the risk noted under Core Competence Theory of stakeholders over-claiming core-competency status for self-interested reasons, internal teams facing a potential outsourcing decision have an incentive to characterize their work as more tacit-knowledge-dependent and less codifiable than may genuinely be the case, reinforcing the importance of independent, decision-rights-governed evaluation rather than relying solely on the affected team's own characterization of their knowledge base.

**Related Topics**

- Resource-Based View of the Firm and the VRIO Framework
- Core Competence Theory and the Risk of Core Rigidity
- Organizational Learning and the SECI Knowledge-Creation Model
- Absorptive Capacity and Prerequisite Internal Expertise for Vendor Engagements
- Knowledge Transfer and Exit Planning in Vendor Relationships
- Dynamic Capabilities and the Sensing/Seizing/Transforming Framework