## Sub Tier Supplier Nomination and Approved Vendor Lists

### Definition and Scope

Sub-tier supplier nomination is the process by which a buying organization (OEM) designates, approves, or restricts the specific sub-tier suppliers (Tier 2 and beyond) that a Tier 1 supplier is permitted or required to use for a given component, material, or process. An **Approved Vendor List (AVL)** — also referred to as Approved Manufacturer List (AML) or Approved Supplier List (ASL) — is the formal, maintained record of these sanctioned sub-tier sources, typically tied to a specific part number, specification, or process.

**Key Points**

- Nomination shifts sourcing control at the sub-tier level from the Tier 1 to the OEM, partially overriding the Tier 1's normal sourcing autonomy
- AVLs are most common for safety-critical, regulated, or high-IP-sensitivity components
- Nomination is a stronger form of control than disclosure or flow-down clauses — it constrains *which* sub-tier can be used, not merely *how* that sub-tier must behave

### Rationale for OEM-Directed Nomination

An OEM typically asserts sub-tier nomination rights for reasons including:

- **Quality assurance** — ensuring a sub-tier meets performance/reliability standards the OEM has independently validated, rather than trusting Tier 1's own qualification alone
- **Design-critical dependencies** — a component's performance may be tied to specific material properties or process capabilities only certain sub-tier suppliers can reliably deliver
- **Risk consolidation and diversification control** — preventing the Tier 1 from inadvertently concentrating sourcing with a single sub-tier that creates unacceptable single-source risk across the OEM's broader supply base
- **Regulatory/certification requirements** — some regulated industries require component-level traceability to specifically qualified sources (e.g., aerospace-approved forgings)
- **Cost and leverage management** — OEM may negotiate favorable terms directly with a preferred sub-tier and mandate its use to capture that value across multiple Tier 1 relationships

[Inference] The relative emphasis among these drivers is highly industry-dependent; aerospace and medical device sectors tend to weight regulatory/certification and quality assurance most heavily, while consumer electronics may weight cost leverage and design-critical dependencies more heavily. No universal weighting applies across industries.

### AVL Structure and Governance

```mermaid
flowchart TD
    Spec[Part/Process Specification] --> AVL[Approved Vendor List]
    AVL --> S1[Approved Sub-Tier Supplier A]
    AVL --> S2[Approved Sub-Tier Supplier B]
    AVL --> S3[Approved Sub-Tier Supplier C - Conditional]
    T1[Tier 1 Supplier] -->|Must select from| AVL
    OEM[OEM Engineering/Quality] -->|Maintains and approves changes to| AVL
    T1 -.->|Requests addition/deviation| OEM
```

#### Typical AVL Record Fields

- Part number or specification reference
- Approved sub-tier supplier name and facility/site location
- Approval status (fully approved, conditionally approved, approved with restrictions, probationary)
- Approval date and expiration/re-qualification date
- Process or material scope of the approval (an approval may be scoped narrowly, e.g., valid only for a specific alloy or process)
- Qualification evidence reference (test reports, PPAP documentation, audit results)

### Nomination Models

#### 1. Directed Sourcing (Mandatory Nomination)

The OEM specifies the exact sub-tier supplier the Tier 1 must use for a given part; no substitution is permitted without formal OEM approval.

**Example**

An OEM specifies that all castings for a safety-critical bracket must be sourced from a single named foundry, because that foundry is the only qualified source meeting the OEM's fatigue-testing requirements for that alloy and geometry.

#### 2. Restricted Sourcing (AVL-Constrained Selection)

The Tier 1 may choose among multiple pre-approved sub-tier suppliers on the AVL but cannot introduce an unlisted source without going through the OEM approval process.

#### 3. Approved-with-Notification

The Tier 1 may select from the AVL and is only required to notify (not seek pre-approval from) the OEM when selecting among already-approved sources — a lighter-weight governance model typically applied to lower-criticality components.

#### 4. Open Sourcing with Disclosure

No formal AVL constraint exists; the Tier 1 has sourcing autonomy but must disclose the sub-tier chosen (see disclosure obligations). This is the default for non-critical, non-regulated components.

### Qualification and Addition Process

Adding a new sub-tier supplier to an AVL typically follows a structured qualification sequence:

1. **Nomination request** — Tier 1 (or occasionally OEM procurement/engineering) proposes a candidate sub-tier supplier
2. **Capability assessment** — technical review of the candidate's process capability, equipment, and quality systems
3. **Sample/trial production** — first-article or trial parts produced and evaluated against specification
4. **Qualification testing** — formal validation (e.g., PPAP submission, material certification, destructive/non-destructive testing as applicable)
5. **Approval decision** — OEM engineering and/or quality function grants approval, often with defined scope limitations
6. **AVL update** — formal addition to the list with full record documentation
7. **Periodic re-qualification** — many AVLs require re-validation at defined intervals or upon process changes

[Unverified] Specific qualification testing requirements (e.g., PPAP levels, sample sizes, statistical acceptance criteria) are highly specification- and industry-dependent and should be confirmed against the applicable quality standard (e.g., AIAG PPAP manual, AS9145 for aerospace APQP) rather than treated as universal.

### AVL Change Management

Because AVLs govern safety- or performance-critical sourcing, changes are typically subject to formal change control:

| Change Type | Typical Approval Requirement |
| --- | --- |
| Addition of new approved source | Full qualification process, OEM sign-off |
| Removal of a source (e.g., due to non-conformance) | Documented cause, notification to affected Tier 1s |
| Scope expansion (e.g., new process/material for existing source) | Incremental qualification for the new scope |
| Temporary deviation (e.g., emergency alternate source) | Expedited approval with time-bound validity, often requiring subsequent full qualification |

**Example**

During a supply disruption, a Tier 1 requests emergency approval to use an unlisted sub-tier supplier for a short production run. The OEM grants a time-limited deviation approval contingent on incoming inspection of 100% of parts, with the understanding that full AVL qualification must follow within a defined window if the relationship is to continue.

### Interaction with Multi-Sourcing Strategy

AVLs are a key control point for balancing risk diversification against qualification cost:

$$\text{Effective Redundancy} = \min(N_{\text{approved sources}}, N_{\text{sources Tier 1 actively uses}})$$

An AVL listing multiple approved sources provides limited practical risk mitigation if the Tier 1 sources exclusively from one of them in practice; genuine redundancy requires both formal approval *and* active dual-sourcing behavior.

**Key Points**

- A long AVL is not equivalent to actual supply resilience if usage is concentrated in a single approved source
- OEMs increasingly track *actual volume allocation* across AVL entries, not just list membership, to assess real diversification
- Qualification cost (time, testing, engineering resource) creates a natural tension against maintaining large, redundant AVLs

### Risk Considerations

- **Qualification bottleneck risk** — lengthy qualification processes can delay the Tier 1's ability to respond to disruption by switching sources, partially offsetting the risk-mitigation intent of the AVL
- **Stale approval status** — an AVL entry approved years earlier may not reflect the sub-tier's current quality system state or facility condition without re-qualification triggers
- **Tier 1 workaround risk** — a Tier 1 facing cost or capacity pressure may be incentivized to deviate from the AVL without proper disclosure, particularly where OEM audit coverage of actual sourcing practice is limited
- **Single-source AVLs masquerading as controlled** — an AVL with only one approved entry provides governance/traceability benefits but none of the resilience benefits typically associated with formal approved-vendor programs

### Common Pitfalls

- **Treating AVL approval as permanent** — omitting re-qualification cadence, allowing approvals to persist despite facility, ownership, or process changes at the sub-tier
- **No visibility into actual allocation** — maintaining a multi-source AVL without tracking real production volume split, masking effective single-source dependency
- **Overly restrictive AVLs for non-critical parts** — applying heavy nomination governance uniformly rather than risk-tiering the approach (mirroring the segmentation logic applied elsewhere in multi-tier governance)
- **Disconnected AVL and disclosure data** — maintaining the AVL and sub-tier disclosure records in separate systems without reconciliation, allowing discrepancies between "approved" and "actually used" suppliers to go undetected

### Related Topics

- Tier 1 as Lead Integrator Responsible for Sub Tiers
- Production Part Approval Process (PPAP) and Qualification Testing
- Multi-Sourcing and Supply Base Diversification Strategy
- Sub Tier Disclosure Obligations
- Engineering Change Management Across Supply Tiers
- Single-Source Risk Identification and Mitigation
- Supplier Requalification and Periodic Audit Cadence