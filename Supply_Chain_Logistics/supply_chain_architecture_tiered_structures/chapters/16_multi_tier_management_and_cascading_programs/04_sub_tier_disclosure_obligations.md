## Sub Tier Disclosure Obligations

### Definition and Scope

Sub-tier disclosure obligations are contractual and regulatory requirements compelling suppliers to reveal information about their own upstream supply base — sub-tier supplier identities, locations, ownership, materials sourcing, and practices — to the buying organization. These obligations form the informational backbone that makes multi-tier visibility and cascading enforcement possible; without disclosure, flow-down clauses and N-tier risk programs have no data to act on.

**Key Points**

- Disclosure obligations are distinct from flow-down compliance clauses: flow-down requires a sub-tier to *behave* a certain way, while disclosure requires the immediate supplier to *reveal information about* that sub-tier
- Obligations range from simple sub-supplier identification to detailed material/component-level traceability
- Disclosure scope and depth are typically risk-tiered rather than applied uniformly across the entire supply base

### Categories of Disclosure Obligations

#### 1. Supplier Identity Disclosure

The baseline requirement: naming sub-tier suppliers involved in producing goods/services for the buyer, typically including legal entity name, facility location(s), and role in the value chain.

#### 2. Material and Component Traceability Disclosure

Requiring identification of the origin of specific materials or components, often down to raw material extraction in regulated categories.

**Example**

Conflict minerals reporting under frameworks referencing tin, tantalum, tungsten, and gold (3TG) typically requires suppliers to disclose the smelters and refiners in their supply chain, not merely their immediate sub-supplier, since smelter-level data is what regulatory reporting (e.g., via the Conflict Minerals Reporting Template, CMRT) actually requires.

#### 3. Ownership and Beneficial Interest Disclosure

Disclosure of ownership structure, particularly relevant for:

- Sanctions and export control compliance (identifying prohibited parties)
- Conflict-of-interest screening
- Politically exposed persons (PEP) or state-owned enterprise identification in certain regulated industries

#### 4. Practices and Conditions Disclosure

Disclosure extending beyond "who" to "how," covering labor practices, environmental compliance, and working conditions at sub-tier facilities — increasingly required under human rights and forced labor due diligence regimes.

#### 5. Change Notification Disclosure

Ongoing (not just point-in-time) obligation to notify the buyer of material changes: new sub-tier suppliers introduced, facility relocations, ownership changes, or sub-tier supplier substitutions.

### Disclosure Depth vs. Tier Distance

```mermaid
flowchart TD
    OEM[OEM] -->|Full disclosure required| T1[Tier 1: Complete identity + practices]
    T1 -->|Partial disclosure required| T2[Tier 2: Identity + material origin]
    T2 -->|Minimal/targeted disclosure| T3[Tier 3: Critical-material origin only]
    T3 -.->|Rarely direct| T4[Tier 4+: Typically opaque without targeted programs]
```

[Inference] The degree of disclosure attenuation at each tier shown above reflects common industry practice rather than a fixed rule; regulated categories (e.g., conflict minerals, forced labor in specific commodities like cotton or cobalt) often mandate disclosure to the raw-material or smelter level regardless of nominal tier distance, overriding the general attenuation pattern.

### Regulatory Drivers for Disclosure

| Regulation/Framework | Jurisdiction | Disclosure Focus |
| --- | --- | --- |
| Dodd-Frank Act Section 1502 | United States | Conflict minerals (3TG) smelter/refiner origin |
| EU Conflict Minerals Regulation | European Union | 3TG importers, smelters/refiners |
| UK Modern Slavery Act | United Kingdom | Forced labor risk in supply chains (statement-based, not granular disclosure) |
| German Supply Chain Due Diligence Act (LkSG) | Germany | Human rights and environmental risk across direct and, conditionally, indirect suppliers |
| EU Corporate Sustainability Due Diligence Directive (CSDDD) | European Union | Extends due diligence obligations further into the value chain |
| California Transparency in Supply Chains Act | US (California) | Disclosure of anti-slavery/trafficking efforts (company-level statement) |

[Unverified] Regulatory requirements in this space are actively evolving; specific thresholds, applicability criteria, and enforcement timelines (particularly for CSDDD and LkSG) should be verified against current legal text and implementation guidance rather than assumed static, as amendments and phased applicability dates are common in this regulatory area.

### Disclosure Collection Mechanisms

#### 1. Standardized Reporting Templates

Industry-standard templates reduce friction and improve data comparability across suppliers.

**Example**

The **Conflict Minerals Reporting Template (CMRT)** and **Extended Minerals Reporting Template (EMRT)**, maintained by the Responsible Minerals Initiative (RMI), are widely adopted standardized formats suppliers complete to disclose smelter/refiner-level sourcing.

#### 2. Supplier Self-Assessment Questionnaires (SAQs)

Structured questionnaires covering disclosure topics, often administered via SRM/SIM platforms, completed periodically (e.g., annually) or triggered by contract milestones.

#### 3. Contractual Disclosure Schedules

Formal exhibits attached to purchase agreements listing required disclosure content, format, and frequency — the contractual counterpart making the questionnaire/template obligatory rather than voluntary.

#### 4. Third-Party Verification and Data Aggregation Platforms

Platforms that collect, validate, and sometimes independently verify supplier-disclosed data, often aggregating disclosures across an entire industry to reduce duplicate reporting burden on shared sub-tier suppliers (a single smelter, for instance, may supply many OEMs and would otherwise face redundant disclosure requests).

### Legal and Contractual Basis for Compelling Disclosure

Disclosure obligations are typically embedded via:

- **Representation and warranty clauses** — supplier warrants the accuracy of disclosed information
- **Ongoing covenant clauses** — supplier covenants to update disclosures upon material change, not merely at contract signing
- **Audit and inspection rights** — buyer's right to verify disclosed information independently
- **Non-disclosure consequences clauses** — remedies (including termination) for failure to disclose or for material misrepresentation

$$\text{Disclosure Compliance Risk} = f(\text{Sub-tier Leverage}, \text{Regulatory Exposure}, \text{Tier Distance})$$

[Speculation] This is a conceptual relationship for reasoning about where disclosure gaps are most likely to occur, not a validated predictive formula; actual risk depends on numerous situational factors not captured in a simple functional form.

### Challenges to Effective Disclosure

#### 1. Sub-Tier Reluctance

Sub-tier suppliers may resist disclosure due to competitive sensitivity (revealing their own supply base can expose sourcing advantages to competitors) or administrative burden, especially where they serve multiple buyers each demanding disclosure.

#### 2. Verification Difficulty

Self-reported disclosure is inherently subject to accuracy risk; independent verification (audits, third-party data) is resource-intensive and cannot practically cover the entire sub-tier base.

#### 3. Disclosure Fatigue

Sub-tier suppliers receiving overlapping, non-standardized disclosure requests from many buyers may respond with lower data quality or delayed responses — a key reason standardized templates (e.g., CMRT) and shared industry platforms have gained adoption.

#### 4. Dynamic Supply Base

Sub-tier relationships change over time (re-sourcing, mergers, facility changes); a disclosure captured at one point becomes stale without an enforced update mechanism.

### Best-Practice Design Principles

**Key Points**

- Tie disclosure scope to risk classification — apply granular, verified disclosure requirements to strategic/high-risk categories and lighter-touch disclosure to low-risk commodity categories
- Use standardized, industry-recognized templates where available to reduce supplier burden and improve response quality
- Build in a defined update cadence and change-notification trigger, not just a one-time disclosure at onboarding
- Pair disclosure collection with a verification sampling program rather than accepting all self-reported data at face value
- Where feasible, participate in shared industry disclosure platforms to reduce redundant burden on common sub-tier suppliers

### Common Pitfalls

- **Collecting disclosure without acting on it** — gathering sub-tier data that is never analyzed, risk-scored, or integrated into sourcing decisions
- **One-time disclosure assumption** — treating an onboarding-time disclosure as permanently valid without refresh triggers
- **Uniform disclosure demands regardless of risk** — imposing the same granular disclosure burden on non-critical commodity suppliers as on strategic ones, generating unnecessary friction
- **No verification sampling** — relying entirely on unverified self-attestation for high-risk disclosure categories (e.g., forced labor, conflict minerals) where regulatory or reputational exposure is significant

### Related Topics

- Conflict Minerals Reporting Template (CMRT) and Industry Standards
- Forced Labor and Human Rights Due Diligence in Supply Chains
- N-Tier Supply Chain Mapping and Visibility Tools
- Cascading Requirements Through Contracts and Purchase Terms
- Third-Party Verification and Supply Chain Audit Programs
- Supplier Self-Assessment Questionnaire (SAQ) Design
- Regulatory Compliance Frameworks: LkSG, CSDDD, and Dodd-Frank 1502