## Tier 1 Cascaded Data Requests

### Definition and Scope

Tier 1 cascaded data requests are a mapping data-collection mechanism in which the OEM directs a data request to its Tier 1 supplier, and the Tier 1 in turn cascades that same request downstream to its own sub-tier suppliers, aggregating and relaying the resulting sub-tier data back to the OEM. This mechanism operationalizes the "Tier 1 as Lead Integrator" governance model, discussed earlier in this curriculum, specifically for mapping and data-collection purposes — distinguishing it from direct self-disclosure surveys (covered in the prior topic), where the OEM or its platform distributes the survey directly to sub-tier respondents rather than routing collection through the Tier 1.

**Key Points**

- The Tier 1 acts as both a relay (passing the OEM's request downstream) and an aggregator (compiling sub-tier responses before returning consolidated data to the OEM)
- This mechanism leverages the Tier 1's existing commercial relationship and leverage over its own sub-tiers, which is often stronger than any leverage the OEM could exert directly on a distant sub-tier
- Cascaded requests inherit the general risks of intermediated data collection — fidelity loss, delay, and potential filtering — that are structurally distinct from the risks of direct supplier-to-OEM disclosure

### Rationale for Cascaded (vs. Direct) Data Requests

#### 1. Leveraging Tier 1 Commercial Relationships

A Tier 1 supplier typically holds stronger commercial leverage over its own sub-tier suppliers than an OEM holds directly, particularly where the sub-tier has no independent commercial relationship or awareness of the OEM at all. Routing the request through the Tier 1 uses that existing leverage rather than requiring the OEM to establish new leverage from scratch.

#### 2. Scalability Given Limited OEM Resources

An OEM sourcing from many Tier 1 suppliers, each with numerous sub-tiers, cannot practically manage direct data collection relationships with the entire multiplied sub-tier population; cascading distributes that collection burden across each Tier 1's own resources.

#### 3. Consistency with Contractual Cascading Obligations

Cascaded data requests are the operational mechanism through which the contractual flow-down and disclosure obligations discussed earlier in this curriculum are actually fulfilled — the contract establishes the obligation to cascade; the data request process is how that obligation is executed in practice.

#### 4. Tier 1 Contextual Knowledge

The Tier 1 often has better contextual understanding of which of its own sub-tiers are relevant to a specific OEM data request (e.g., which sub-tier actually supplies the material in question for the specific part the OEM is asking about), reducing the risk of the OEM's request being misdirected or incomplete if sent to an undifferentiated sub-tier population directly.

### Cascaded Data Request Workflow

```mermaid
flowchart TD
    A[OEM Defines Data Request] --> B[Request Sent to Tier 1]
    B --> C[Tier 1 Identifies Relevant Sub-Tier Suppliers]
    C --> D[Tier 1 Cascades Request to Sub-Tiers]
    D --> E[Sub-Tier Suppliers Respond to Tier 1]
    E --> F[Tier 1 Aggregates and Reviews Sub-Tier Responses]
    F --> G[Tier 1 Submits Consolidated Data to OEM]
    G --> H{OEM Data Quality Review}
    H -->|Sufficient| I[Integration into Mapping/MDM System]
    H -->|Gaps/Concerns| J[Follow-up Request to Tier 1]
    J --> C
```

### Data Fidelity Risks Specific to Cascading

#### 1. Information Loss Through Relay

Each intermediary step in a cascaded request introduces potential for information loss, simplification, or misinterpretation — the sub-tier's original response may not be transmitted to the OEM with full fidelity, particularly where the Tier 1 summarizes or reformats data rather than passing through raw responses.

#### 2. Selective Filtering

A Tier 1 facing its own commercial or reputational considerations regarding specific sub-tier relationships may consciously or unconsciously filter what information reaches the OEM, whether through incomplete relay, selective emphasis, or delayed disclosure of unfavorable findings.

[Inference] This filtering risk connects directly to the incentive-alignment challenges discussed in the Tier 1 cascading incentives topic — a Tier 1 lacking strong incentive to diligently and transparently relay sub-tier data has structural opportunity to filter information in a cascaded request model, distinct from the incentive question of whether the Tier 1 bothers to make the initial cascade request at all.

#### 3. Cascading Delay

Each additional relay step in the request-response chain adds time, meaning cascaded data requests generally take longer to complete than direct requests, an important consideration where timely data is required (e.g., a rapidly evolving risk situation).

#### 4. Aggregation Errors

Where a Tier 1 must consolidate responses from multiple sub-tier suppliers into a single submission to the OEM, transcription, categorization, or summarization errors can be introduced during the aggregation step itself, independent of any accuracy issues in the original sub-tier responses.

### Mitigating Fidelity Risks

#### 1. Raw Data Pass-Through Requirements

Contractually or procedurally requiring the Tier 1 to submit sub-tier responses in their original form (e.g., original completed CMRT documents from each sub-tier) alongside or instead of a Tier 1-summarized version, preserving traceability to the original source.

#### 2. Direct Verification Sampling

Periodically verifying a sample of cascaded data directly with the originating sub-tier (via spot-check outreach or audit) to assess whether Tier 1-relayed data accurately reflects what the sub-tier actually reported — connecting to the audit verification mechanisms discussed elsewhere in this curriculum.

#### 3. Standardized Cascading Templates

Requiring the Tier 1 to use standardized instruments (e.g., CMRT/EMRT) for its own sub-tier data collection, reducing the Tier 1's discretion in how sub-tier data is formatted and reducing aggregation-error risk relative to free-form data collection.

#### 4. Defined Cascading Timelines and Escalation Triggers

Establishing clear expected timelines for cascaded request completion, with defined escalation procedures where a Tier 1 significantly exceeds expected response time — addressing the cascading-delay risk through proactive monitoring rather than passive waiting.

### Cascaded Requests vs. Direct Requests: Comparative Considerations

| Dimension | Tier 1 Cascaded Request | Direct Sub-Tier Self-Disclosure |
| --- | --- | --- |
| Leverage over sub-tier | Higher (via Tier 1's existing relationship) | Lower (OEM often has no direct relationship) |
| Scalability for OEM | Higher (distributes collection burden) | Lower (OEM manages collection directly) |
| Data fidelity risk | Higher (relay/filtering risk) | Lower (direct source) |
| Speed | Slower (multi-step relay) | Potentially faster (direct) |
| Suitable for | Broad sub-tier base under lead-integrator model | Highest-priority/critical sub-tier nodes |

[Inference] Given these trade-offs, mature mapping programs likely apply cascaded requests as the default mechanism for the broader sub-tier base while reserving direct requests for the highest-priority nodes identified through prioritization frameworks — mirroring the hybrid direct-versus-indirect engagement logic discussed earlier in this curriculum, though the specific mix applied varies by organization and is not governed by a standardized ratio.

### Governance and Contractual Basis

Cascaded data requests derive their enforceability from the same contractual mechanisms discussed in the cascading requirements topic:

- **Flow-down clauses** obligating the Tier 1 to cascade data requests to its own sub-tiers
- **Reporting timelines** specifying expected turnaround for cascaded request completion
- **Data accuracy representations** — the Tier 1 warranting the accuracy of data it relays, creating contractual accountability for fidelity even where the underlying data originated with a sub-tier outside direct OEM privity (connecting to the privity and liability limits discussed elsewhere in this curriculum)

### Integration with Broader Mapping Program Design

**Key Points**

- Cascaded requests should be sequenced and prioritized consistent with the scope/depth/prioritization framework established earlier in this chapter — not every data request needs to cascade to full sub-tier depth for every product category
- Cascaded request data should feed the same centralized mapping/MDM infrastructure as data from other collection methods (self-disclosure surveys, manual workshops), avoiding siloed, method-specific data repositories
- Where cascaded requests reveal or confirm sub-tier identity data, this connects directly to AVL nomination and audit-targeting decisions discussed elsewhere in this curriculum

### Common Pitfalls

- **Assuming cascaded data equals verified data** — treating Tier 1-relayed sub-tier information with the same confidence as independently verified data, without accounting for the relay and filtering risks inherent to cascading
- **No raw data preservation** — accepting only Tier 1-summarized data without requiring or retaining original sub-tier source documentation, undermining traceability and future verification capability
- **Uniform reliance on cascading regardless of criticality** — applying cascaded requests even for the highest-priority, highest-risk sub-tier nodes where direct engagement (per the earlier direct-vs-indirect topic) would provide more reliable and timely data
- **No fidelity verification sampling** — never independently checking whether cascaded data accurately reflects what sub-tiers actually reported, leaving filtering or aggregation errors undetected
- **Undefined escalation for cascading delay** — lacking clear timelines or escalation triggers for slow or incomplete cascaded responses, allowing data gaps to persist without resolution

### Related Topics

- Cascading Requirements Through Contracts and Purchase Terms
- Tier 1 as Lead Integrator Responsible for Sub Tiers
- Supplier Self Disclosure Surveys
- Incentives for Tier 1 Cascading Behavior
- Direct Engagement with Sub Tiers Versus Indirect Management
- Legal Limits: Privity of Contract and Liability Exposure
- Mapping Scope, Depth, and Product Prioritization