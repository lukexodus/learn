## Buy Cost Build Up


### Overview

Buy Cost Build Up provides the structured methodology for constructing a complete and accurate estimate of the external "buy" alternative's total relevant cost — the direct counterpart to Make Cost Build Up. While a vendor quote may appear to be a single, ready-made figure requiring no further construction, treating a headline quoted price as the complete buy-side cost is one of the most common and consequential errors in Make-or-Buy analysis. A defensible buy cost build-up requires normalizing the vendor's quoted price into a comparable relevant-cost basis and then systematically adding the substantial category of costs that exist around, but are not included in, the vendor's contract price itself.

This topic completes the pairing established with Make Cost Build Up: both the make and buy sides require active construction, not passive acceptance of a readily available number, before they can be validly placed into the Incremental Cost Comparison framework established earlier in this chapter.

### Key Points

- **The headline vendor quote is rarely the complete buy-side cost** — it typically represents only the core service or license fee, excluding a range of surrounding costs the buying organization must still bear.
- **Total Cost of Ownership (TCO) thinking applies directly here** — the buy-side build-up is, in effect, a focused TCO exercise specifically for the vendor relationship, distinct from the broader make-versus-buy TCO comparison this entire curriculum addresses.
- **Transition and switching costs** are frequently the largest overlooked component — data migration, integration engineering, process redesign, and parallel-running periods during cutover all represent genuine relevant costs attributable specifically to the buy option.
- **Ongoing internal costs to manage the vendor relationship** (vendor management staff time, contract administration, quality oversight, integration maintenance) persist for the life of the engagement and must be included as recurring buy-side costs, not treated as if the vendor relationship is entirely self-sufficient once signed.
- **Contract structure and escalation terms** materially affect the true multi-period buy cost — per-unit pricing, minimum commitments, tiered volume discounts, annual escalation clauses, and renewal terms must all be modeled explicitly rather than assuming the initial quoted rate holds flat across the full comparison horizon.

### Buy Cost Build-Up Component Checklist

| Cost Category | Recurring or One-Time | Build-Up Method |
| --- | --- | --- |
| Core vendor contract/license/subscription fee | Recurring | Base quoted price, adjusted for contractual escalation clauses across the comparison horizon |
| Implementation/setup fee | One-time | Vendor's quoted implementation cost, if separately itemized |
| Data migration cost | One-time | Estimated internal or third-party effort to migrate existing data into vendor's system |
| Integration engineering cost | One-time (with possible recurring maintenance) | Estimated effort to build and maintain integrations with existing internal systems |
| Process redesign/change management cost | One-time | Estimated effort to adapt internal workflows to the vendor's system constraints |
| Training cost | One-time (or periodic with turnover) | Estimated staff hours for training on the new vendor system |
| Parallel-running/cutover cost | One-time | Estimated cost of running old and new systems simultaneously during transition validation |
| Ongoing vendor management overhead | Recurring | Estimated internal staff time for contract administration, relationship management, and quality oversight |
| Per-unit/usage overage charges | Recurring, variable | Estimated usage beyond any included baseline, at the vendor's overage rate |
| Exit/termination cost (end of horizon, if relevant) | One-time (if applicable) | Estimated cost of contract termination penalties or data extraction at the end of the comparison horizon |

### The Build-Up Formula

The total relevant buy cost for a given period can be expressed as:

$$C_{\text{buy}, t} = P_t \cdot (1 + e)^{t} + I_t \cdot \mathbb{1}[t = t_0] + Mig_t \cdot \mathbb{1}[t = t_0] + Int_t + VM_t + U_t$$

Where $P_t$ is the base contract price with escalation rate $e$ applied compounding over period $t$, $I_t$ is one-time implementation cost, $Mig_t$ is one-time migration cost (both applied only in the initial period $t_0$), $Int_t$ is ongoing integration maintenance cost, $VM_t$ is ongoing vendor management overhead, and $U_t$ is any variable usage overage cost.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 420" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Buy Cost Build-Up: Beyond the Headline Quote (svg_diagram)</text>
<rect x="150" y="60" width="300" height="50" rx="6" fill="#eaf2ff" stroke="#2c5f9e" stroke-width="2" />
<text x="300" y="90" font-size="13" font-weight="bold" text-anchor="middle">Headline Vendor Quote (visible)</text>
<line x1="300" y1="110" x2="300" y2="135" stroke="#333" stroke-width="1.5" />
<polygon points="300,135 293,123 307,123" fill="#333" />
<text x="330" y="128" font-size="10">+ hidden costs</text>
<rect x="60" y="140" width="160" height="45" fill="#fff8e0" stroke="#b8860b" />
<text x="140" y="167" font-size="10" text-anchor="middle">Implementation &amp; Setup</text>
<rect x="230" y="140" width="160" height="45" fill="#fff8e0" stroke="#b8860b" />
<text x="310" y="167" font-size="10" text-anchor="middle">Data Migration</text>
<rect x="400" y="140" width="160" height="45" fill="#fff8e0" stroke="#b8860b" />
<text x="480" y="167" font-size="10" text-anchor="middle">Integration Engineering</text>
<rect x="60" y="195" width="160" height="45" fill="#ffe6e6" stroke="#c0392b" />
<text x="140" y="222" font-size="10" text-anchor="middle">Training &amp; Change Mgmt</text>
<rect x="230" y="195" width="160" height="45" fill="#ffe6e6" stroke="#c0392b" />
<text x="310" y="222" font-size="10" text-anchor="middle">Ongoing Vendor Mgmt</text>
<rect x="400" y="195" width="160" height="45" fill="#ffe6e6" stroke="#c0392b" />
<text x="480" y="222" font-size="10" text-anchor="middle">Usage Overages</text>
<rect x="145" y="255" width="310" height="45" fill="#e6ffe9" stroke="#1a7f37" />
<text x="300" y="282" font-size="11" text-anchor="middle">True Total Relevant Buy Cost</text>
<line x1="140" y1="240" x2="250" y2="255" stroke="#333" stroke-width="1" />
<line x1="310" y1="240" x2="300" y2="255" stroke="#333" stroke-width="1" />
<line x1="480" y1="240" x2="350" y2="255" stroke="#333" stroke-width="1" />
</svg>

### Worked Numerical Example

A vendor quotes $100,000/year for a document management SaaS platform. Naive comparison would treat this figure as the complete buy-side cost. A proper build-up reveals:

**One-time costs (Year 1 only):**

- Implementation fee (separately itemized by vendor): $15,000
- Data migration (estimated internal effort to extract and transform existing records): $25,000
- Integration engineering (connecting to existing identity provider and internal systems): $20,000
- Staff training: $8,000
- Total one-time: $68,000

**Recurring annual costs:**

- Base subscription fee, with a contractual 4% annual escalation: $100,000 (Year 1), $104,000 (Year 2), $108,160 (Year 3)
- Ongoing vendor management overhead (estimated 0.15 FTE contract administration and quality oversight): $18,000/year
- Estimated annual usage overage (based on projected volume exceeding included baseline): $5,000/year

| Year | Base Fee (Escalated) | One-Time | Vendor Mgmt | Overage | Total Buy Cost |
| --- | --- | --- | --- | --- | --- |
| 1 | $100,000 | $68,000 | $18,000 | $5,000 | $191,000 |
| 2 | $104,000 | — | $18,000 | $5,000 | $127,000 |
| 3 | $108,160 | — | $18,000 | $5,000 | $131,160 |
| **3-Year Total** |  |  |  |  | **$449,160** |

Against a naive comparison using only the headline $100,000/year quote (implying a 3-year total of roughly $300,000 before escalation), the true build-up total of $449,160 is substantially higher — a difference of nearly $150,000 that would have been entirely invisible without systematically applying this build-up checklist.

### Worked Example: Government Document Management System

Applying buy cost build-up methodology to components of the platform already favored for outsourcing per the earlier Strategic Fit and Supply Market analyses:

- **Document storage infrastructure (cloud provider)**: Beyond the headline per-gigabyte storage and per-request pricing, a complete build-up must include data egress fees (often charged separately and easily underestimated for a document-heavy system with frequent citizen access), any required compliance/certification add-on fees relevant to government data handling, and the internal engineering cost of building and maintaining the integration between the application layer and the storage API — none of which appear in a simple headline storage-rate quote.
- **Authentication/identity provider**: Beyond the quoted per-user or per-authentication pricing, a build-up should include one-time integration engineering cost to connect the identity provider to the existing application stack, ongoing vendor management overhead for monitoring service reliability (particularly important given the perception-sensitivity of authentication failures established in the Brand and Perception topic), and any required government-specific compliance certification fees that may apply on top of the provider's standard commercial pricing.
- **Interim off-the-shelf BPM tool** (per the buy-then-build pattern established in the Speed to Market topic): The build-up must explicitly include the eventual migration/exit cost of moving off this interim tool once the internal workflow engine is ready, since this is a genuinely relevant one-time cost attributable to the buy decision's full lifecycle, not merely its ongoing subscription fee during the interim period.
- **Managed OCR/PDF processing API**: A build-up should account for the specific volume-based pricing tier the LGU's actual document processing volume falls into (since per-unit rates often step down at higher volume tiers, and using a low-volume introductory rate in the cost comparison could understate true cost if volume estimates prove too conservative, or overstate cost if a higher-tier discount applies).

### Common Pitfalls

- **Accepting the headline quoted price as the complete cost figure**, systematically understating true buy-side cost and biasing the Incremental Cost Comparison artificially toward buy.
- **Ignoring contractual escalation clauses**, using the initial-year rate flat across the full multi-period comparison horizon and thereby understating later-period buy costs.
- **Underestimating data migration and integration engineering effort**, particularly for legacy systems with significant historical data or complex existing integrations, since vendors have limited incentive to surface these costs proactively during the sales process.
- **Omitting ongoing vendor management overhead entirely**, treating the buy option as requiring zero internal staff time once signed, when in practice contract administration, quality monitoring, and escalation handling require genuine and recurring internal effort.
- **Failing to model exit costs for interim or fixed-term vendor arrangements**, particularly relevant for buy-then-build strategies where the full cost of the buy option should include its eventual replacement, not just its operating period.

### Mermaid Diagram: Buy Cost Build-Up Process

```mermaid
flowchart TD
    A[Obtain Headline Vendor Quote] --> B[Apply Contractual Escalation Clauses Across Horizon]
    B --> C[Identify One-Time Implementation and Migration Costs]
    C --> D[Identify Integration Engineering Costs]
    D --> E[Identify Training and Change Management Costs]
    E --> F[Estimate Ongoing Vendor Management Overhead]
    F --> G[Estimate Variable Usage/Overage Charges]
    G --> H{Fixed-Term or Interim Arrangement?}
    H -- Yes --> I[Include Eventual Exit/Migration Cost]
    H -- No --> J[Assemble Period-by-Period Total Relevant Buy Cost]
    I --> J
    J --> K[Feed into Incremental Cost Comparison Schedule]
```

### Conclusion

Buy Cost Build Up demands the same disciplined, component-by-component construction applied to the make side, recognizing that a vendor's headline quoted price systematically excludes implementation, migration, integration, training, ongoing vendor management, and potential exit costs that are all genuinely relevant to a complete buy-side cost estimate. Contractual escalation clauses and volume-tiered pricing structures must be explicitly modeled across the full comparison horizon rather than assumed flat at the initial quoted rate. Only once both the make cost build-up and buy cost build-up have been constructed with equivalent rigor — capturing the full relevant cost of each alternative rather than an artificially narrow subset — can the Incremental Cost Comparison framework established earlier in this chapter produce a valid and decision-ready result.

**Related Topics**

- Relevant Cost Analysis for Make or Buy (Prerequisite Framework)
- Incremental Cost Comparison (Differential Cost Schedule Technique)
- Make Cost Build Up (Paired Methodology)
- Total Cost of Ownership: Vendor Relationship Cost Components
- Contract Escalation Clause Modeling in Vendor Cost Projections
- Vendor Lock-In and Data Portability Risk Assessment