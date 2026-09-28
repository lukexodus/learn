## Good Manufacturing and Good Distribution Practices


### Overview

Good Manufacturing Practices (GMP) and Good Distribution Practices (GDP) are regulatory-grade quality frameworks that govern, respectively, how a product is produced and how it is stored, transported, and handled after production, up to the point of final use. Both originated in pharmaceutical regulation but the underlying discipline — documented, controlled, and verifiable processes rather than informal or tribal-knowledge practices — has been adopted across food, medical device, and increasingly general high-reliability manufacturing supply chains. In a tiered supply chain, GMP/GDP matter specifically because compliance is not a single-organization property: a product manufactured under full GMP discipline at Tier 1 can still fail its regulatory quality status if Tier 2 raw material handling or downstream distribution logistics violate GDP, since most regulatory frameworks treat the entire chain of custody as part of the product's compliance boundary.

### Good Manufacturing Practices (GMP)

**Core Principles**

GMP is built on a small set of durable principles that repeat across every specific regulatory text (FDA 21 CFR Parts 110/117/210/211, EU GMP, ICH Q7 for active pharmaceutical ingredients):

- **Documented procedures**: every process step that can affect product quality has a written, approved procedure; work is not performed from memory or informal instruction.
- **Qualified personnel**: staff performing quality-affecting tasks have documented training and demonstrated competency for that specific task.
- **Validated processes and equipment**: manufacturing processes and the equipment executing them are formally validated to consistently produce the intended result before being relied upon in production, not merely assumed to work.
- **Contemporaneous record-keeping**: records of what was actually done are created at the time the work occurs, not reconstructed afterward — this is the basis of the "ALCOA" data integrity principle (Attributable, Legible, Contemporaneous, Original, Accurate), widely used in pharmaceutical and increasingly general quality contexts.
- **Segregation and contamination control**: physical and procedural controls preventing cross-contamination between materials, batches, or products, including facility design, cleaning validation, and controlled material flow.
- **Deviation management**: any departure from an approved procedure is formally documented, assessed for product impact, and dispositioned — not silently absorbed as a one-off exception.

**Quality Management System (QMS) Foundation**

GMP is typically implemented through a formal QMS, which provides the structural components — document control, training records, equipment calibration schedules, deviation/CAPA (Corrective and Preventive Action) processes, and internal audit programs — that make the core principles enforceable and auditable rather than aspirational.

**Batch/Lot Release**

A GMP-compliant batch cannot ship until a formally authorized Quality Unit (independent of production) reviews the batch record and certifies that all specifications, in-process controls, and deviations have been satisfactorily resolved. This release gate is the mechanism that prevents schedule pressure from overriding quality determination — production and quality release authority are structurally separated specifically so one cannot override the other under deadline pressure.

```mermaid
flowchart TD
    A["Raw material received"] --> B["Incoming QC release"]
    B --> C["Production per validated procedure"]
    C --> D["In-process controls / testing"]
    D --> E{"Deviation occurred?"}
    E -->|Yes| F["Deviation investigation and disposition"]
    E -->|No| G["Batch record compiled"]
    F --> G
    G --> H["Quality Unit review
(independent of production)"]
    H --> I{"Release decision"}
    I -->|Approved| J["Batch released for distribution"]
    I -->|Rejected| K["Batch quarantined / rejected"]
```

### Good Distribution Practices (GDP)

**Core Principles**

GDP governs the chain of custody after manufacture, addressing risks that GMP does not cover because they occur outside the manufacturing facility:

- **Storage condition control**: temperature, humidity, and light-exposure requirements maintained continuously, with documented monitoring (not spot-checks) especially for temperature-sensitive product (cold chain).
- **Chain of custody documentation**: an unbroken record of every party that held the product from manufacture to final delivery, closing the same provenance gap that enables counterfeit or grey-market diversion (see Counterfeit and Grey Market Part Prevention).
- **Transport qualification**: vehicles and packaging used for transport are validated to maintain required conditions across the actual transit duration and route, not merely assumed adequate.
- **Segregation during storage and transport**: preventing contamination or mix-up between different products, lots, or, in regulated pharma contexts, between quarantined and released stock.
- **Traceability continuity**: GDP explicitly extends the traceability chain established under GMP (see Lot, Batch, and Serial Traceability) through every distribution hand-off, so a product's genealogy remains reconstructable after it leaves the manufacturer's direct control.

**Cold Chain as the Canonical GDP Example**

Temperature-sensitive products (vaccines, biologics, certain electronic components with storage temperature limits) require continuous monitoring across every custody transfer. A single unmonitored or out-of-range interval anywhere in the chain — at a distributor's warehouse, during a truck transfer, at a final-tier storage point — can invalidate the product's usability even though manufacturing itself was fully compliant, which is precisely why GDP is treated as a distinct discipline from GMP rather than an extension automatically covered by it.

### Interaction with Multi-Tier Structure

**Key Points**

- A product's overall GMP/GDP compliance status is only as strong as its weakest tier: an OEM cannot certify final product compliance if a Tier 2 raw material supplier's GMP documentation is incomplete, or if a Tier 1 distributor's GDP temperature logs have gaps, regardless of how rigorous the OEM's own internal processes are.
- Regulatory audits frequently extend to supplier tiers directly (supplier audits, "for-cause" inspections), meaning GMP/GDP is a **flow-down contractual requirement**, not merely an internal aspiration — supply agreements typically obligate lower tiers to maintain equivalent documentation standards and to permit audit access.
- Qualification of a new supplier under a GMP-governed supply chain typically requires a documented supplier audit (or acceptance of a valid third-party certification) before that supplier's material can be used in GMP-released product, paralleling the Approved Vendor List concept in counterfeit prevention but with regulatory rather than purely quality-driven rigor.
- GDP failures are frequently invisible at receipt: a temperature excursion during transport may leave no visible physical defect, meaning downstream tiers depend entirely on the upstream party's monitoring records being complete and honest — there is often no independent verification available at the receiving dock.

### Regulatory Frameworks by Domain

| Domain | GMP Framework | GDP Framework |
| --- | --- | --- |
| Pharmaceuticals | FDA 21 CFR 210/211, EU GMP, ICH Q7 | EU GDP Guidelines (2013/C 343/01), FDA guidance |
| Food | FDA 21 CFR 117 (FSMA), Codex Alimentarius | HACCP-linked cold chain requirements |
| Medical Devices | FDA 21 CFR 820 (QSR) / ISO 13485 | Device-specific storage/handling per labeling |

[Inference] The GDP framework is least formally codified for food and general industrial goods compared to pharmaceuticals; many non-pharma supply chains implement GDP-equivalent practices under internal quality manuals or customer-specific requirements rather than a single named regulatory GDP standard, since a unified "food GDP" regulation analogous to the EU pharmaceutical GDP guideline does not exist in the same explicit form.

### Common Failure Modes

- **GMP treated as manufacturing-only, with distribution assumed to inherit compliance automatically**: leading to unmonitored storage or transport gaps that undermine an otherwise fully compliant batch.
- **Deviation culture that discourages documentation**: informal workarounds during production pressure that are never logged as deviations, breaking the contemporaneous record-keeping principle and creating latent data integrity risk discoverable only during a later audit.
- **Supplier GMP qualification treated as a one-time gate rather than an ongoing requirement**: a supplier's certification lapses or their process drifts post-qualification without periodic re-audit catching it.
- **Cold chain monitoring gaps during custody hand-offs**: temperature logging equipment tied to one carrier's leg of transport, with no continuous record across a hand-off to a different carrier or a cross-dock transfer point.

### Related Topics

- Corrective Action and Preventive Action (CAPA) processes and their relationship to 8D
- Lot, Batch, and Serial Traceability as the technical backbone of both GMP and GDP
- Supplier qualification, audit programs, and Approved Vendor Lists
- ISO 13485, ICH Q7, and 21 CFR Part 11 (electronic records/signatures) compliance
- Cold chain logistics and continuous environmental monitoring systems
- Counterfeit and Grey Market Part Prevention (shared chain-of-custody dependency)