## Sole Source Versus Single Source Distinctions


### Overview

"Sole source" and "single source" are frequently used interchangeably in casual practitioner discussion, but they represent a meaningful conceptual distinction with direct implications for risk assessment and sourcing strategy: **sole sourcing describes a market condition** (only one supplier is capable of fulfilling the requirement), whereas **single sourcing describes a strategic choice** (multiple suppliers could fulfill the requirement, but the firm deliberately consolidates volume with one). This distinction was introduced briefly in the preceding sourcing-structures topic and is developed in full depth here, since conflating the two leads to materially different — and potentially mismatched — risk management approaches.

**Key Points**

- **Sole source** = no viable alternative supplier exists; the constraint originates in the **external supply market**.
- **Single source** = viable alternatives exist, but the buyer **chooses** to consolidate with one supplier; the constraint originates in **internal buyer strategy**.
- The distinction matters because the appropriate risk mitigation approach differs fundamentally: sole-source risk requires market-development effort (creating an alternative where none exists), while single-source risk can be mitigated by a straightforward internal decision to re-diversify.

---

### Defining Sole Sourcing

Sole sourcing exists when, as a matter of market fact, only one supplier is capable of meeting the buyer's requirement at the time of assessment. Common underlying causes include:

#### 1. Patent or Proprietary Technology Protection

The required component, material, or process is protected by patent, trade secret, or other legal exclusivity, meaning no other supplier can legally offer an equivalent without infringing.

#### 2. Natural or Resource-Based Monopoly

The required input depends on a geographically concentrated natural resource, specialized geological deposit, or unique environmental condition available from only one source.

#### 3. Extremely High Technical Barriers to Entry

The required capability demands such specialized equipment, expertise, or process maturity that, while not legally protected, no other supplier has yet achieved the necessary technical capability (common in cutting-edge manufacturing processes or emerging technology categories).

#### 4. Regulatory or Certification Exclusivity

Regulatory approval processes (e.g., certain pharmaceutical ingredients, aerospace-certified components) may have been completed with only one supplier, and qualifying an alternative would require a lengthy independent certification process.

#### 5. Contractual or Legacy Lock-In from Prior Design Decisions

A product's original design specification may have been built around a specific supplier's proprietary interface, formulation, or component architecture, such that switching suppliers would require a costly and lengthy redesign — functionally creating sole-source dependency even though, in principle, alternative underlying technology exists.

---

### Defining Single Sourcing (by Choice)

Single sourcing by choice exists when the buyer has deliberately decided to concentrate all volume with one supplier despite the existence of other qualified or qualifiable alternatives, typically motivated by:

- **Volume leverage maximization**: consolidating spend to secure the most favorable pricing tier.
- **Relationship depth and co-investment benefits**: enabling deeper collaborative planning, joint development, and shared investment that would be harder to justify or replicate across multiple suppliers.
- **Reduced coordination and qualification overhead**: avoiding the administrative cost of managing and auditing multiple supplier relationships.
- **Quality/specification consistency**: minimizing variance that could arise from multiple suppliers interpreting the same specification differently.

---

### Comparative Distinction

| Dimension | Sole Sourcing | Single Sourcing (by Choice) |
| --- | --- | --- |
| Origin of constraint | External supply market condition | Internal strategic decision |
| Alternative suppliers | None currently viable | Exist, but not currently engaged |
| Reversibility | Low — requires market development, new capability creation, or redesign | High — a straightforward decision to re-diversify, subject to switching/qualification lead time |
| Primary risk mitigation lever | Develop/qualify a genuinely new alternative source, or redesign to remove dependency | Deliberately re-engage a second supplier from the already-viable alternative pool |
| Typical Kraljic association | Often Strategic or Bottleneck (supply risk is inherently structural) | Can appear in any quadrant, but most deliberately chosen in Strategic (partnership) or Leverage (max leverage) |
| Negotiating leverage dynamic | Buyer has limited leverage; supplier has structural power | Buyer retains latent leverage (credible threat of re-diversifying) even while concentrated |

```mermaid
flowchart TB
    Q{Do viable alternative
suppliers currently exist
in the market?}
    Q -->|No| SS[Sole Source:
Market constraint —
no alternative capable
supplier currently exists]
    Q -->|Yes, but buyer
uses only one| SIS[Single Source by Choice:
Strategic decision to
concentrate volume]

    SS --> R1[Mitigation: Develop new
supplier capability, redesign
to remove dependency,
or accept structural risk]
    SIS --> R2[Mitigation: Re-engage
existing qualified
alternative if risk
tolerance changes]
```

---

### Why the Distinction Matters for Risk Management

#### Misdiagnosis Risk

A common practical failure is treating a single-source-by-choice situation as if it were sole-sourced (assuming no alternative exists, when in fact one was simply not engaged) — leading to unnecessary risk tolerance or overinvestment in supply-continuity contingency planning for a risk that could be resolved simply by re-diversifying. Conversely, treating a genuinely sole-sourced item as if a "quick re-diversification" were readily available (when in fact no qualified alternative exists) leads to dangerously underestimating disruption risk and lead time for remediation.

#### Differing Time Horizons for Risk Mitigation

- **Single-source risk mitigation** can often be executed relatively quickly, since qualified or qualifiable alternative suppliers already exist in the market — the primary lead time is supplier onboarding and volume ramp-up, not fundamental capability development.
- **Sole-source risk mitigation** typically requires a much longer time horizon: developing a new supplier's technical capability from scratch, navigating patent/IP constraints, pursuing regulatory certification, or executing a product redesign to remove the dependency entirely — each of which can take months to years rather than weeks.

#### Differing Negotiating Dynamics

In a sole-source relationship, the supplier holds genuine structural market power, and the buyer's negotiating leverage is fundamentally limited until an alternative is developed or the dependency is redesigned away. In a single-source-by-choice relationship, the buyer retains latent leverage even while concentrated, since the credible threat of re-engaging an already-viable alternative supplier constrains the current supplier's pricing and service behavior — a materially different negotiating dynamic despite both situations superficially appearing as "one supplier."

---

### Example: Illustrative Scenario Distinguishing the Two

**Sole-source example**: A pharmaceutical manufacturer sources a specific active ingredient from a single supplier because that supplier holds the sole regulatory approval (from the relevant health authority) for producing that ingredient at the required purity and safety standard. No alternative supplier currently possesses the necessary regulatory certification. Mitigating this risk requires either sponsoring a second supplier through the multi-year certification process or reformulating the drug to use a differently-sourced ingredient — both lengthy, resource-intensive undertakings.

**Single-source-by-choice example**: The same manufacturer sources standard glass vials for packaging from a single supplier, despite at least three other qualified glass vial manufacturers being readily available in the market and already meeting the required specifications. The firm chose single sourcing to maximize volume-based pricing and simplify quality audits. If the firm's risk tolerance changes (e.g., after observing capacity strain at the current supplier), it could re-engage one of the already-qualified alternative vial suppliers relatively quickly, since the market constraint that exists for the active ingredient does not apply here.

---

### Assessment Framework: Determining Which Condition Applies

A structured assessment to correctly classify a given supply relationship should ask:

1. **Are there other suppliers currently capable of meeting the technical specification, quality standard, and required certification/regulatory status?** If genuinely none exist → sole source.
2. **If alternatives exist, have they simply not been engaged due to a deliberate strategic choice (leverage, relationship depth, simplicity)?** If so → single source by choice.
3. **Is the apparent "sole source" condition actually a legacy design lock-in** (i.e., an alternative technology exists, but the current product design specifically requires this supplier's proprietary interface)? This is a hybrid case — technically sole-sourced under the current design, but potentially resolvable through redesign rather than requiring net-new supplier capability development.
4. **What is the realistic time horizon to develop or engage an alternative under each condition?** This directly informs whether near-term risk mitigation planning (dual sourcing, buffer inventory) or longer-term structural planning (redesign, new supplier development, strategic quasi-integration investment) is the appropriate response.

---

### Interaction with Prior Frameworks

- **Kraljic Matrix**: sole-sourced items are disproportionately likely to fall into the **Bottleneck** (if lower spend impact) or **Strategic** (if high spend impact) quadrants, since supply risk is structurally elevated by definition; single-sourced-by-choice items can appear in any quadrant, reflecting that the concentration is a choice rather than a market constraint.
- **Quasi-Integration**: genuinely sole-sourced strategic items are strong candidates for quasi-integration mechanisms (minority equity, co-investment in dedicated capacity) specifically because the market cannot readily supply an alternative — investing directly in the sole supplier's capability or resilience may be the most viable risk mitigation available.
- **Reshoring/Insourcing for Control**: a sole-source condition arising from proprietary/legacy design lock-in may be resolved through control-motivated insourcing (bringing the capability in-house) rather than attempting to develop an external alternative supplier.

---

### [Inference] Practical Prevalence of Misclassification

Because distinguishing genuine market-level sole sourcing from strategically chosen single sourcing requires an active supply-market scan (rather than simply observing "we currently have one supplier"), organizations without a disciplined category management and supply-market intelligence practice may be prone to misclassifying single-source-by-choice situations as sole-sourced by default, without verifying whether the underlying market constraint is genuine. This risk of misclassification is a reasonable inference from the practical difficulty of the underlying assessment rather than a documented statistic, and its prevalence likely varies significantly with an organization's category management maturity.

---

**Related Topics**

- Single, Dual, and Multiple Sourcing Structures
- Kraljic Portfolio Matrix (Bottleneck and Strategic Quadrant Risk)
- Quasi-Integration and Partial Ownership Structures
- Insourcing Critical Components for Control
- Supplier Qualification and Certification Lead Times
- Supply Market Intelligence and Scanning Practices