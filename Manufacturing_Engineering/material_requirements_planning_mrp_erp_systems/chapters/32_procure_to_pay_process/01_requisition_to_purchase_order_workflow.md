## Requisition to Purchase Order Workflow

### Overview

The Requisition to Purchase Order Workflow is the front-end control process within Procure-to-Pay that governs how an internal need for goods or services is captured, validated, approved, and converted into a formal, legally binding purchase order sent to a supplier. This workflow serves as the primary spend-control checkpoint in the procurement cycle — ensuring that purchases align with budget authority, sourcing policy, and organizational approval hierarchies before financial commitment occurs, whether the demand originates from MRP-generated planned orders or manual ad hoc requests.

### Core Concepts

#### Purchase Requisition (PR)

A purchase requisition is an internal document representing a request to procure goods or services — it carries no legal or financial obligation to an external party and exists purely as an internal control and communication artifact between the requesting function and procurement:

$$Requisition = \{Material/Service, Quantity, Required\ Date, Cost\ Center/Account\ Assignment, Requestor\}$$

Requisitions originate from two primary sources:

- **MRP-Generated (System-Driven)**: Planned orders converted automatically or semi-automatically into purchase requisitions when MRP determines a net requirement must be covered by external procurement rather than internal production.
- **Manual (Ad Hoc)**: Direct entry by an employee for goods/services not driven by planning logic (office supplies, one-off services, non-stock items).

#### Purchase Order (PO)

A purchase order is the formal, externally binding document issued to a supplier, representing a legal offer (and upon supplier acceptance, a contract) to purchase specified goods or services under agreed terms:

$$PO = \{Supplier, Material/Service, Quantity, Price, Delivery\ Date, Terms\ and\ Conditions\}$$

The transition from requisition to PO is where internal intent becomes external commitment — a step that should never be taken without appropriate approval, since it creates a binding financial obligation.

### Requisition to PO Process Flow

```mermaid
flowchart TD
    A[Demand Identified] --> B{Source of Demand}
    B -- MRP Planned Order --> C[System Auto-Generates Purchase Requisition]
    B -- Manual Need --> D[Employee Creates Purchase Requisition]
    C --> E[Requisition Enters Approval Workflow]
    D --> E
    E --> F{Approval Rules Evaluated}
    F -- Value/Category Thresholds --> G[Route to Appropriate Approver Level]
    G --> H{Approved?}
    H -- No --> I[Rejected or Returned for Revision]
    I --> D
    H -- Yes --> J[Requisition Approved]
    J --> K{Source of Supply Determined?}
    K -- Yes - Existing Contract/Info Record --> L[Auto-Convert to PO or Suggest Source]
    K -- No --> M[Sourcing Process - RFQ, Quote Comparison]
    M --> N[Supplier Selected]
    N --> L
    L --> O[Purchase Order Created]
    O --> P{PO Requires Additional Approval?}
    P -- Yes, exceeds threshold --> Q[PO-Level Approval Workflow]
    P -- No --> R[PO Released/Transmitted to Supplier]
    Q --> S{Approved?}
    S -- Yes --> R
    S -- No --> T[PO Rejected/Returned]
    R --> U[Supplier Order Acknowledgment Expected]
    U --> V[Goods Receipt / Invoice Processing - Downstream P2P Steps]
```

### Approval Workflow Logic

Approval routing is typically governed by a combination of rules evaluated against the requisition's attributes, commonly configured as a **release strategy** or **approval hierarchy**:

$$Approval\ Path = f(Value\ Threshold, Material/Service\ Category, Cost\ Center, Requestor\ Role, Budget\ Availability)$$

Common configurations include:

- **Value-Based Tiers**: Single approver for low-value requisitions, escalating to multiple sequential or parallel approvers as value increases (e.g., under $1,000 auto-approved, $1,000–$10,000 requires manager approval, over $10,000 requires department head and finance approval).
- **Category-Based Routing**: Certain spend categories (capital equipment, IT hardware, professional services) require specialist approval (IT, Legal, Finance) regardless of value.
- **Budget Availability Check**: The requisition is validated against remaining budget on the relevant cost center or internal order before approval routing even begins, similar to the budget availability control mechanism discussed for internal orders.

$$\text{If } Requisition\ Value > Available\ Budget \rightarrow Block\ or\ Escalate\ for\ Budget\ Override\ Approval$$

### Source of Supply Determination

Once approved, a requisition must be matched to a source of supply before it can become a PO. ERP systems typically attempt automatic source determination first, falling back to manual sourcing only when no valid automatic source exists:

$$Source\ Determination\ Priority: Existing\ Contract \rightarrow Purchasing\ Info\ Record \rightarrow Source\ List \rightarrow Manual\ Sourcing/RFQ$$

- **Contract Reference**: If a valid, active blanket/outline agreement exists for the material and supplier combination, the requisition can be automatically released against that contract's pre-negotiated pricing and terms.
- **Purchasing Info Record**: Item-supplier-specific master data carrying the last known or agreed price and lead time, as referenced in supplier lead time management, enabling near-automatic PO generation.
- **Source List**: A configured list of approved suppliers for a given material, potentially with validity periods and a preferred/fixed source flag, used when multiple approved options exist and business rules must determine which to select.
- **Manual Sourcing/RFQ**: When no automatic source exists (new item, first-time purchase, or expired agreements), the requisition routes to a buyer for manual supplier selection, potentially triggering a formal Request for Quotation (RFQ) process.

### Requisition-to-PO Conversion Mechanics

$$PO\ Line\ Item = Requisition\ Line\ Item\ (copied) + Supplier\ Assignment + Negotiated/Contract\ Price$$

Most ERP systems maintain a **document flow link** between the originating requisition and the resulting PO, preserving traceability — critical for audit purposes and for MRP to correctly recognize that a previously open planned order requirement is now covered by a firm purchase commitment rather than still being an open net requirement.

$$MRP\ Element\ Status\ Transition: Planned\ Order \rightarrow Purchase\ Requisition \rightarrow Purchase\ Order\ (firmed\ receipt)$$

This status transition matters directly to MRP logic: once a requisition converts to a PO, the corresponding MRP element becomes a firm, scheduled receipt rather than a merely planned one, changing how MRP treats it in subsequent planning runs (a PO is generally not automatically rescheduled or deleted by MRP the way a planned order can be, since it now represents an external commitment).

### Worked Example — Threshold-Based Approval Routing

**Scenario**: A company's approval policy routes requisitions as follows: under $2,500 → auto-approved (assuming budget available); $2,500–$25,000 → requires cost center manager approval; over $25,000 → requires cost center manager AND procurement director approval; capital equipment (any value) → additionally requires finance controller approval regardless of the value tier.

**Requisition A**: $1,800 office equipment, non-capital category.

$$\text{Value} < \$2{,}500 \rightarrow Auto\text{-}approved\ (pending\ budget\ check)$$

**Requisition B**: $18,000 production tooling, capital equipment category.

$$\$2{,}500 < \text{Value} (\$18{,}000) < \$25{,}000 \rightarrow Cost\ Center\ Manager\ Approval\ Required$$



$$\text{Capital\ Equipment\ Flag} \rightarrow Additional\ Finance\ Controller\ Approval\ Required$$

Resulting approval path: Cost Center Manager AND Finance Controller (parallel or sequential, per configuration) — two approvals required despite being below the $25,000 threshold that would normally require only a single manager approval, because the capital equipment category rule adds an approver independent of the value-based tier.

**Requisition C**: $42,000 raw material purchase, non-capital.

$$\text{Value} > \$25{,}000 \rightarrow Cost\ Center\ Manager\ AND\ Procurement\ Director\ Approval\ Required$$

This layered rule evaluation — value thresholds combined with category-specific overrides — is typical of real-world release strategy configuration, where multiple independent rule dimensions can each add required approvers rather than a single simple value ladder determining the entire path.

### Requisition vs. PO-Level Approval

Some organizations require approval only at the requisition stage (trusting that conversion to PO, if within the approved requisition's parameters, needs no further gate), while others require a second approval specifically at PO creation — particularly when the PO's final negotiated price, supplier, or terms differ materially from what was originally requisitioned:

$$\text{If } PO\ Price > Requisition\ Estimated\ Price \times Tolerance\% \rightarrow Trigger\ PO\text{-}Level\ Re\text{-}Approval$$

This tolerance-based re-approval trigger prevents a scenario where a requisition is approved based on an estimated price, but the buyer subsequently negotiates (or is forced to accept) a significantly higher price without any further oversight check.

### Module Implementation by ERP System

- **SAP S/4HANA**: Purchase requisitions (`ME51N`) with release strategy configuration (characteristics, classes, and release codes/groups) governing approval routing; automatic PO creation from released requisitions where source of supply is determined; Purchase Order release strategy configured independently and can layer additional approval beyond requisition-level release.
- **Oracle Fusion Cloud Procurement**: Self-Service Procurement (requisitioning) with configurable approval rules based on FlexFields (amount, category, business unit); automatic sourcing via Approved Supplier Lists and negotiated agreements; Purchasing module handles PO-level approval independently.
- **Microsoft Dynamics 365 Supply Chain Management**: Purchase requisitions with workflow-based approval configured via the Workflow module (conditional routing based on amount, category, and organizational hierarchy); automatic PO generation from approved requisitions referencing trade agreements.
- **Coupa, SAP Ariba, and other dedicated procurement platforms**: Frequently deployed as the front-end requisitioning and approval layer even when the core ERP handles downstream PO execution and financial posting, given these platforms' typically more sophisticated guided-buying and catalog-driven requisitioning user experience.

Specific transaction codes, release strategy/workflow configuration mechanics, and automatic sourcing rule precedence vary meaningfully by platform and release; validate against current vendor documentation for the specific version deployed.

### Common Pitfalls

- **Requisitions Bypassed via Direct PO Creation**: Buyers creating purchase orders directly without a corresponding approved requisition, circumventing the budget and approval controls the requisition step was designed to enforce.
- **Stale Source of Supply Data**: Purchasing info records or source lists not maintained, causing requisitions to route unnecessarily to manual sourcing/RFQ even when a valid negotiated agreement should have enabled automatic conversion.
- **Approval Fatigue from Over-Broad Routing Rules**: Configuring approval thresholds too low or too broad, routing high volumes of low-risk requisitions through unnecessary approval steps, slowing procurement cycle time without proportional control benefit.
- **PO Price Deviation Not Monitored**: No tolerance-based re-approval trigger configured, allowing significant price increases between requisition estimate and final PO to pass without additional scrutiny.
- **Document Flow Traceability Broken**: Manual workarounds (deleting and recreating requisitions, manually keying POs without system-linked conversion) severing the requisition-to-PO audit trail, complicating both compliance review and MRP's ability to correctly track firmed supply.

### Related Topics

- Supplier Lead Time and Reliability Management
- Internal Orders and Cost Objects
- Three-Way Match: PO, Receipt, and Invoice
- Blanket Purchase Orders and Contract Management
- Request for Quotation (RFQ) and Supplier Bid Comparison
- Budgeting, Planning, and Forecasting
- Approved Supplier List (ASL) Management
- Spend Analysis and Procurement Reporting