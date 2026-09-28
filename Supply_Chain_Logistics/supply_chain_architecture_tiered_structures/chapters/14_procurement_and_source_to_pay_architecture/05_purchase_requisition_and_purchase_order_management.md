## Purchase Requisition and Purchase Order Management

### Overview

Purchase requisition and purchase order management is the transactional core of Procure-to-Pay architecture — the process layer that converts an identified purchasing need into a formal, system-recorded commitment to a supplier. A **requisition** is an internal request document initiating the purchase and routing it through approval; a **purchase order (PO)** is the resulting formal, legally binding commercial document transmitted to the supplier once approved. The distinction between these two document types, and the controls governing their creation, approval, and modification, is central to procurement governance, budget control, and fraud prevention.

### Requisition-to-Order Process Flow

```mermaid
flowchart TD
    A[Need Identified] --> B{Buying Channel<br/>Catalog/Punchout/<br/>Non-Catalog}
    B --> C[Requisition Created]
    C --> D[Budget/Commitment<br/>Check]
    D --> E{Budget<br/>Available?}
    E -->|No| F[Rejected /<br/>Escalated for Override]
    E -->|Yes| G[Approval Workflow<br/>Routing]
    G --> H{Approved at<br/>All Required Levels?}
    H -->|No| I[Returned to Requester<br/>or Rejected]
    H -->|Yes| J[Purchase Order<br/>Generated]
    J --> K[PO Approval<br/>if separate from req approval]
    K --> L[PO Transmitted<br/>to Supplier]
    L --> M[Order Acknowledgment<br/>from Supplier]
    M --> N[Goods/Service Receipt]
```

### Requisition Types and Structures

#### Catalog Requisition

- Created by selecting items from hosted catalogs, punchout sessions, or marketplace channels
- Pre-populated with negotiated pricing, supplier, and item data — minimal manual entry, highest data accuracy
- Fastest path through approval given lower inherent risk (pre-vetted item and pricing)

#### Non-Catalog (Free-Text) Requisition

- Manually entered by the requester when no catalog match exists
- Higher error risk (incorrect pricing assumptions, ambiguous specifications, unverified supplier)
- Typically subject to additional approval scrutiny or routing to a buyer/category specialist for review before PO conversion

#### Blanket/Standing Requisition

- Establishes an approved spending authorization against a supplier for a defined period or dollar ceiling, allowing multiple subsequent releases without individual re-approval for each transaction
- Common for recurring, predictable purchases (e.g., a maintenance services blanket order releasing monthly against a pre-approved annual ceiling)

#### Service Requisition / Statement of Work (SOW)-Based Requisition

- Distinct from goods requisitions; typically references a Statement of Work document defining deliverables, milestones, and payment schedule rather than discrete quantities/unit prices
- Often requires specialized approval routing (legal, security review for data access, budget owner) given the less standardized nature of services procurement

### Purchase Order Types

| PO Type | Characteristics | Typical Use Case |
| --- | --- | --- |
| Standard PO | Single transaction, defined items/quantities/pricing, one-time fulfillment | Discrete one-off purchases |
| Blanket/Framework PO | Established ceiling/period, multiple releases/deliveries against it | Recurring purchases from a known supplier |
| Contract-Referenced PO | Explicitly linked to a negotiated master agreement; pricing/terms inherited from contract | Purchases against S2C-negotiated agreements |
| Planned/Scheduling Agreement PO | Tied to forecasted delivery schedule with periodic releases | Direct materials procurement (MRP-driven, per direct/indirect procurement architecture) |
| Service PO | References SOW/milestone structure rather than unit-quantity line items | Professional services, consulting |

### Approval Workflow Architecture

#### Delegation of Authority (DOA) Design

Approval routing is governed by a **Delegation of Authority matrix** defining who can approve spend at what threshold, typically combining multiple routing dimensions:

$$\text{Approval Path} = f(\text{Dollar Amount}, \text{Category}, \text{Cost Center}, \text{Requester Role}, \text{Supplier Risk Tier})$$

**Common Routing Rules**

- **Threshold-based escalation**: Increasing approval levels required as dollar value rises (e.g., manager approval under $5,000; director approval $5,000–$50,000; VP/executive approval above $50,000)
- **Category-based routing**: Certain categories (IT, legal services, capital equipment) route to specialized approvers regardless of dollar threshold, given specialized review needs (security, contract risk)
- **Budget owner approval**: Cost center/budget owner approval ensuring alignment with departmental budget allocation, independent of the dollar-threshold hierarchy
- **Non-catalog additional scrutiny**: Free-text requisitions often carry an additional approval step (buyer/category manager review) not required for catalog requisitions

#### Approval Workflow Patterns

- **Sequential Approval**: Each approver in the chain must approve before routing to the next level
- **Parallel Approval**: Multiple approvers notified simultaneously, all required (or a defined subset) before proceeding
- **Conditional/Rules-Based Routing**: Workflow engine dynamically determines the approval path based on requisition attributes rather than a fixed static chain

### Budget and Commitment Control

A core control function of requisition/PO management is preventing overspend **before** it occurs, not only detecting it after the fact:

- **Commitment Accounting (Encumbrance)**: Budget is "reserved" or encumbered at the point of requisition/PO creation, reducing available budget visibility for subsequent purchases even before invoice/payment occurs
- **Real-Time Budget Check**: Requisition creation validated against remaining available budget for the relevant cost center/GL account before allowing submission
- **Budget Override Workflow**: Defined escalation path for legitimate over-budget requests requiring higher-level approval rather than simple rejection

$$\text{Available Budget} = \text{Total Budget} - \text{Actuals (Paid)} - \text{Open Commitments (Encumbered)}$$

### PO Lifecycle Management

#### Order Transmission

- Electronic transmission via EDI or cXML for integrated suppliers
- Email/PDF transmission for suppliers without electronic integration capability
- Supplier portal posting for suppliers accessing orders via a buyer-hosted self-service portal

#execution#### Order Acknowledgment and Change Management

- **PO Acknowledgment**: Supplier confirmation of order receipt and commitment to fulfill per stated terms (quantity, price, delivery date) — a control point surfacing discrepancies (e.g., supplier cannot meet requested delivery date) before the order proceeds unquestioned
- **PO Change Orders**: Formal amendment process when quantity, pricing, delivery date, or specification changes after initial issuance, requiring its own (often abbreviated) re-approval workflow depending on the magnitude of change
- **PO Cancellation**: Formal closure process when a need no longer exists, releasing any associated budget encumbrance

#### Open PO Management

- **Open PO Aging Reports**: Identifying POs issued but not yet received/invoiced beyond expected timeframes, surfacing potential fulfillment issues or forgotten/abandoned orders
- **PO Close-Out**: Formal closure once goods/services fully received and invoiced, releasing residual encumbrance and preventing indefinite "open" status that distorts budget visibility

### Governance and Fraud Controls

#### Segregation of Duties (SoD)

As introduced in the broader Source-to-Pay architecture, requisition and PO management sits at the center of critical SoD controls:

- The individual creating a requisition should generally not be the sole approver of that same requisition
- PO creation, goods receipt confirmation, and invoice approval roles should be structurally separated to prevent an individual from initiating and fully self-approving a fraudulent transaction end-to-end
- System-enforced controls (rather than purely policy-based) are considered the more robust control mechanism, since automated workflow routing cannot be manually bypassed the way an informal policy expectation can

#### Requisition/PO Splitting Detection

A common circumvention pattern is deliberately splitting a purchase into multiple smaller transactions to fall below an approval threshold. Mature systems monitor for:

- Multiple same-day or near-term requisitions to the same supplier from the same requester falling just under a threshold
- Pattern analysis flagging suspicious threshold-avoidance behavior for audit review

#### Audit Trail Requirements

- Full timestamped history of requisition/PO creation, modification, and approval actions retained for audit purposes
- Particularly critical for regulated industries or organizations subject to financial control audits (e.g., SOX compliance environments)

### Integration Points

| Upstream/Downstream Process | Integration Relationship |
| --- | --- |
| Spend Classification | Requisition category coding feeds spend analysis data pipeline |
| Catalog/Punchout/Marketplace | Primary requisition creation channel for contract-compliant purchasing |
| Supplier Master Data | PO transmission requires accurate, current supplier contact/system integration data |
| Contract Repository | Contract-referenced POs inherit pricing/terms validation against negotiated agreement |
| Goods Receipt / Three-Way Match | PO serves as the baseline reference document for invoice matching validation |
| Budget/Financial Planning | Commitment accounting directly affects real-time budget availability reporting |

### Common Failure Modes and Mitigations

**Excessive Non-Catalog Requisition Volume**

High reliance on free-text requisitions indicates poor catalog coverage, driving both compliance risk and downstream matching exceptions from inaccurate manual pricing entry.

*Mitigation:* Catalog/punchout coverage expansion (per catalog and marketplace buying architecture) directly targeting the categories generating the most non-catalog volume.

**Approval Bottlenecks from Overly Complex Routing**

Excessive approval layers or poorly designed conditional routing rules create requisition processing delays, encouraging workarounds (e.g., requesters splitting purchases to avoid slow approval paths).

*Mitigation:* Periodic DOA matrix review balancing control rigor against processing efficiency; routing complexity should scale with actual risk, not apply uniformly regardless of transaction risk profile.

**Threshold Splitting to Circumvent Approval**

As noted above, deliberate transaction splitting to avoid higher-level approval requirements.

*Mitigation:* System-based pattern monitoring and periodic audit sampling specifically targeting threshold-adjacent transaction clusters.

**Weak PO Change Order Discipline**

Informal handling of order modifications (verbal agreements, unofficial email changes) outside the formal change order process creates discrepancies between system records and actual supplier commitments, generating matching exceptions downstream.

*Mitigation:* Enforced formal change order workflow as the only sanctioned path for post-issuance PO modification, with system controls preventing informal bypass.

**Perpetually Open POs Distorting Budget Visibility**

Accumulation of POs never formally closed out (despite fulfillment completion) creates inflated encumbrance figures that misrepresent true available budget.

*Mitigation:* Regular open PO aging review and automated close-out triggers based on receipt/invoice completion status.

### Example

**Scenario:** A mid-size organization redesigning its requisition/PO approval architecture after identifying processing delays and compliance gaps.

1. **Current State Assessment**: Analysis reveals 35% of requisitions are non-catalog free-text, contributing to a high three-way match exception rate; approval workflow uses a single fixed five-level sequential chain regardless of transaction risk, creating average 6-day approval cycle times even for low-risk catalog purchases
2. **DOA Redesign**: New tiered routing implemented — catalog requisitions under $2,500 route through single-manager approval with automated budget check only; non-catalog and higher-value requisitions retain multi-level review; IT and legal categories route to specialized approvers regardless of dollar value
3. **Commitment Accounting**: Real-time budget check implemented at requisition submission, preventing over-budget requisitions from entering the approval queue at all rather than being caught only at invoice stage
4. **SoD Enforcement**: System configuration updated to structurally prevent a requisition's creator from serving as its sole approver, and to require a separate individual for goods receipt confirmation than the original requester
5. **Outcome**: Average approval cycle time for catalog-based low-risk requisitions drops from 6 days to under 4 hours; open PO aging report implementation surfaces and closes 340 forgotten open POs, releasing $1.2M in stale encumbrance and correcting budget visibility distortion

### Related Topics

- Source-to-Contract and Procure-to-Pay Process Architecture
- Catalog, Marketplace, and Punchout Buying
- Three-Way Match and Invoice Exception Management
- Direct Versus Indirect Procurement Structures
- Segregation of Duties and Procurement Fraud Controls
- Contract Compliance and Maverick Spend Monitoring
- Statement of Work (SOW) Structures for Services Procurement
- Budget Commitment Accounting and Encumbrance Management
- Supplier Master Data Governance
- Spend Analysis and Spend Classification