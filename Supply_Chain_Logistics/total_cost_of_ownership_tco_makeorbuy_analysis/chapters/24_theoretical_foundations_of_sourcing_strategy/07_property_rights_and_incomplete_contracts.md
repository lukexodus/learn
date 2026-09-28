## Property Rights and Incomplete Contracts


### Overview

The Property Rights Theory of the firm, developed principally by Sanford Grossman, Oliver Hart, and John Moore (often abbreviated as the GHM model, with Hart and Moore receiving the 2016 Nobel Memorial Prize in Economic Sciences substantially for this work), provides a third major theoretical lens on the make-or-buy decision, distinct from both Transaction Cost Economics and the Resource-Based View. Where Williamson's TCE emphasizes governance structures adapting to specificity, uncertainty, and frequency, and RBV emphasizes competitive advantage arising from valuable, rare, inimitable resources, Property Rights Theory offers a more formally modeled explanation grounded in a single, precise mechanism: **who owns the residual rights of control over an asset determines who has the bargaining power and incentive to invest in it**, and ownership (rather than any contractual arrangement) is the answer to what "make" versus "buy" actually means at a foundational level.

### The Foundational Problem: Contracts Are Necessarily Incomplete

Property Rights Theory begins from the same behavioral premise underlying Transaction Cost Economics — bounded rationality means economic actors cannot foresee and specify contractual terms for every possible future contingency — but draws a different and more precise conclusion from it. Because no contract can specify every future state of the world, every real-world contract has **gaps**: situations that arise which the contract does not explicitly address.

**Sources of Contractual Incompleteness**

- **Unforeseen contingencies**: Future states of the world that the contracting parties simply did not anticipate at the time of contracting.
- **Costly contract specification**: Some contingencies may be foreseeable in principle but too costly, in time and negotiation effort, to write explicit terms for, particularly for low-probability events.
- **Unverifiability**: Even when a contingency is foreseen and a term could in principle be written, the relevant facts may not be verifiable by a third-party court or arbitrator (e.g., "reasonable effort" or "best quality" are notoriously difficult to verify externally even when both parties privately know whether the standard was met), rendering a written term unenforceable in practice regardless of its intent.

**Key Points**: Because contracts are necessarily incomplete, the critical question becomes: **who decides what happens in the gaps** — that is, in situations the contract did not anticipate or specify? Property Rights Theory's answer is that this authority follows ownership.

### Residual Rights of Control

The central theoretical construct of the GHM model is the **residual right of control**: the right to make all decisions concerning an asset's use that are not explicitly specified or allocated by a contract. Ownership of an asset is defined, in this framework, precisely as possession of these residual control rights.

$$\text{Ownership} \equiv \text{Residual Rights of Control over Non-Contracted Decisions}$$

This is a subtly different and more precise conception of ownership than the everyday legal or accounting notion — it is not about who holds title on paper in the abstract, but about who gets to decide what happens when a contract's terms run out, which is a direct source of bargaining power in any subsequent renegotiation.

### The Hold-Up Problem, Formalized

Property Rights Theory provides a more rigorous formal treatment of the same holdup problem introduced in the discussion of asset specificity under Transaction Cost Economics, but locates its root cause specifically in the **allocation of residual control rights** rather than in asset specificity as an independent, freestanding variable.

**The Underinvestment Result**

The GHM model's central formal result is that when relationship-specific investments are **non-contractible** (their value cannot be fully specified or verified in advance), the party who does *not* own the relevant asset will systematically **underinvest** in relationship-specific effort, because that party anticipates being unable to capture the full return on their investment during subsequent bargaining — the asset owner's residual control rights give them bargaining leverage in the ex-post (after-the-fact) renegotiation, allowing them to appropriate part of the value the non-owning party's investment created.

```mermaid
sequenceDiagram
    participant NonOwner as Non-Owning Party
    participant Owner as Asset-Owning Party
    NonOwner->>NonOwner: Anticipates making relationship-specific investment
    NonOwner->>NonOwner: Anticipates ex-post bargaining with Owner over surplus
    Note over NonOwner: Owner's residual control rights grant bargaining leverage
    NonOwner->>NonOwner: Rationally reduces investment below the jointly efficient level
    Note over NonOwner,Owner: Underinvestment occurs even though both parties would prefer efficient investment
```

`[Inference]` This formalization sharpens the practical prescription relative to a purely TCE-based analysis: rather than asking only "how specific is this asset," Property Rights Theory directs attention to the more actionable question of "whose investment is most critical to the relationship's success, and does that party currently hold the residual control rights needed to protect the return on that investment" — a reframing that shifts the analytical focus from the asset's abstract characteristics to the specific allocation of decision authority over it.

### Applying Property Rights Theory to Make-or-Buy: The Core Prescription

**Key Points**

Property Rights Theory's central practical prescription for ownership/integration decisions:

$$\text{Assign ownership (integrate/"make") to the party whose relationship-specific investment is most important to total surplus creation}$$

This produces a specific and somewhat counterintuitive analytical move relative to a naive application of Transaction Cost Economics: rather than asking only "is this transaction subject to holdup risk" (which might suggest integrating whenever any significant specific investment exists on either side), Property Rights Theory asks **whose investment matters more at the margin**, and assigns ownership accordingly — because giving ownership to the wrong party (the one whose investment is less critical) can actually be worse than leaving the asset under non-integrated market ownership, since it discourages the more important investment while providing comparatively little offsetting benefit.

**Comparing the Two Investment Scenarios**

| Scenario | Whose Investment Matters More | Property Rights Prescription |
| --- | --- | --- |
| Symmetric mutual investment importance | Both parties' investments are similarly critical | Ownership allocation involves an unavoidable trade-off; joint ownership or a carefully designed hybrid arrangement may be preferable to full integration by either party |
| Buyer's investment dominates | The buyer's complementary investment (e.g., deep internal integration effort) creates most of the relationship's value | Buyer should own the asset (i.e., the organization should "make," bringing the capability in-house) |
| Supplier's investment dominates | The supplier's specialized investment (e.g., proprietary process innovation) creates most of the relationship's value | Supplier should retain ownership (i.e., the organization should "buy," leaving the asset with the external party) |

### Technology Sourcing Application: Which Party's Investment Matters More

**Key Points**

Applying this lens to a modern technology make-or-buy decision requires explicitly identifying which side's complementary investment is more critical to the ultimate value created:

- **When the buying organization's integration investment dominates**: If most of the value in a technology relationship comes from the buying organization's deep internal customization, proprietary data integration, and organizational process redesign around a capability — while the underlying externally-sourced component is relatively generic — Property Rights Theory suggests the buying organization should own (build/control) that layer, since a vendor holding residual control rights over a component the buyer has invested heavily in customizing could hold up the buyer during contract renegotiation (e.g., a steep price increase upon renewal, knowing the buyer's switching cost is now very high due to the buyer's own sunk integration investment).
- **When the vendor's specialized investment dominates**: If most of the value comes from a vendor's ongoing, highly specialized R&D investment (e.g., a vendor continuously improving a proprietary algorithm or maintaining deep domain expertise no generalist internal team could easily replicate), Property Rights Theory suggests the vendor should retain ownership/control, since bringing the capability in-house (or contractually stripping the vendor of control rights) would blunt the vendor's incentive to continue making the specialized investment that generates most of the relationship's value.

`[Inference]` This reframing offers a distinct diagnostic question relative to the TCE-based asset specificity assessment covered earlier in this chapter: rather than asking only "how much would either party lose if this relationship ended" (the TCE quasi-rent framing), Property Rights Theory asks "if I could only protect one party's investment incentive through ownership, whose investment creates more total value" — a question that can, in some cases, point toward a different governance conclusion than a pure specificity assessment, particularly in cases of asymmetric investment importance.

### Incomplete Contract Theory: Contractual Gap-Filling Mechanisms

Distinct from, but closely related to, the ownership-allocation prescription above, Incomplete Contract Theory more broadly studies the mechanisms parties use to manage the inevitable gaps in any real contract, which is directly relevant to designing the relational and hybrid governance structures discussed under markets, hybrids, and hierarchies.

**Standard Gap-Filling Mechanisms**

- **Default rules and legal gap-filling**: Contract law itself supplies default terms for many common contingencies the parties did not explicitly address (e.g., default warranty terms, default remedies for breach), reducing but not eliminating the practical significance of incompleteness.
- **Renegotiation-design clauses**: Explicit contractual provisions establishing a process for renegotiation when unanticipated contingencies arise (e.g., pre-agreed arbitration mechanisms, price-adjustment formulas tied to observable indices) — an attempt to reduce the cost and opportunism-risk of ad hoc ex-post renegotiation.
- **Option and contingency clauses**: Contracts can explicitly allocate decision rights over specific, foreseeable-but-not-fully-specifiable contingencies (e.g., a right of first refusal, a most-favored-customer clause, a change-of-control provision) without needing to specify the exact substantive outcome in advance.
- **Reputation and repeated dealing**: As discussed under hybrid governance's mutual-hostage mechanisms, the shadow of future dealings can substitute for explicit contractual completeness by making opportunistic exploitation of a contractual gap costly to the exploiting party's future reputation and business prospects.

### Worked Example: Applying Property Rights Theory to a Software Integration Decision

Consider an organization deciding whether to acquire (fully own) a specialized software vendor whose product is deeply integrated into the organization's operations, versus maintaining a long-term licensing/partnership arrangement:

- **Step 1 — Identify the critical relationship-specific investments**: The organization has invested heavily in training staff, building custom workflows, and integrating the vendor's product with proprietary internal systems (buyer-side investment). The vendor continues to invest in product R&D, feature development, and maintaining specialized technical expertise (supplier-side investment).
- **Step 2 — Assess which investment matters more to future value creation**: `[Inference]` If the organization's own customization and integration work is largely complete and the primary ongoing value driver going forward is the vendor's continued product innovation, Property Rights Theory suggests the vendor should retain control (favoring continued licensing over acquisition) — acquiring the vendor and potentially disrupting its internal innovation-oriented culture and incentive structures (a commonly observed risk in technology acquisitions) could reduce the very investment that creates most of the ongoing value.
- **Step 3 — Consider hybrid ownership allocations**: If both investments remain roughly equally critical going forward, a Property Rights Theory-informed resolution might favor a hybrid arrangement short of full acquisition — for instance, an equity stake (partial ownership) combined with contractual governance rights over specific high-stakes decisions, rather than either full integration or a purely arm's-length licensing contract, directly connecting to the hybrid governance forms discussed under markets, hybrids, and hierarchies.

### Property Rights Theory Compared with Transaction Cost Economics

**Key Points**

| Dimension | Transaction Cost Economics | Property Rights Theory |
| --- | --- | --- |
| Root cause of holdup | Asset specificity generating quasi-rents | Non-contractibility of investment combined with ownership-based bargaining power |
| Central variable | Degree of asset specificity | Allocation of residual control rights, and relative importance of each party's investment |
| Prescription for high specificity | Integrate (vertically) to internalize the transaction | Assign ownership specifically to whichever party's investment is more critical — not automatically to either party |
| Treatment of the "wrong" integration | Less explicitly modeled — integration is generally treated as the safe default under high specificity | Explicitly modeled as potentially harmful — integrating the wrong party can worsen underinvestment relative to leaving the asset with the other party |
| Formal rigor | Primarily verbal/conceptual theory with extensive empirical testing | Formally mathematically modeled (the GHM model), enabling more precise comparative statics |

`[Inference]` In practical make-or-buy application, Property Rights Theory's most distinctive contribution relative to TCE is the caution against a reflexive "when in doubt, integrate" heuristic — a heuristic that a surface reading of Williamson's specificity-driven logic might encourage — by formally demonstrating that ownership itself is not a costless solution to holdup risk but a reallocation of bargaining power that can just as easily discourage the wrong party's investment if assigned without careful analysis of whose contribution actually drives value.

### Critiques and Limitations

- **High abstraction and stylization**: The formal GHM model, in its canonical form, involves simplifying assumptions (risk-neutral parties, specific bargaining protocols such as Nash bargaining over ex-post surplus) that make it analytically tractable but arguably distant from the complexity of real organizational and contractual environments — `[Speculation]` the degree to which the model's qualitative predictions survive relaxation of these stylized assumptions is a subject of continued theoretical and empirical research rather than settled consensus.
- **Difficulty of empirically identifying "which investment matters more"**: Unlike asset specificity, which can at least be assessed through the structured typology covered earlier in this chapter, determining which party's relationship-specific investment is more critical to surplus creation is often a genuinely difficult empirical and strategic judgment, with less structured guidance available for making that determination systematically compared to, for instance, VRIO's more checklist-like criteria.
- **Focus on physical/tangible asset ownership origins**: `[Inference]` The theory's original applications and canonical examples were often framed around tangible asset ownership (e.g., ownership of a factory or a specific piece of capital equipment); extending the "residual control rights" concept cleanly to modern technology contexts — where the relevant "asset" may be data, source code, or a customer relationship with more ambiguous or jointly-held control characteristics — sometimes requires interpretive adaptation not present in the original formal model.

**Next Steps**

- Transaction Cost Economics: Coasean and Williamsonian Foundations
- Asset Specificity, Uncertainty, and Transaction Frequency
- Markets, Hybrids, and Hierarchies as Governance Structures
- Contract Design: Renegotiation Clauses and Contingency Provisions
- Mergers and Acquisitions as a Governance Response to Holdup Risk
- Data and IP Ownership Allocation in Technology Vendor Contracts