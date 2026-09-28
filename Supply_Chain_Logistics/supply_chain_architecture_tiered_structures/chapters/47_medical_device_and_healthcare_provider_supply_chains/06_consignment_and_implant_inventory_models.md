## Consignment and Implant Inventory Models

### Overview

Consignment inventory places physical stock at a healthcare facility while ownership remains with the manufacturer or distributor until the item is used, at which point ownership transfers and billing occurs. This model is especially prevalent for orthopedic, cardiovascular, and spinal implants, where the wide range of sizes, configurations, and options required for a single procedure makes traditional purchase-and-hold inventory financially and logistically impractical for most healthcare facilities.

### Core Structural Distinction from Purchase Inventory

```mermaid
flowchart TD
    A[Purchase Inventory Model] --> A1[Facility Buys Stock
Upfront]
    A1 --> A2[Facility Owns Inventory
from Receipt]
    A2 --> A3[Facility Bears Carrying
Cost and Obsolescence Risk]

    B[Consignment Inventory Model] --> B1[Supplier Places Stock
at Facility]
    B1 --> B2[Supplier Retains
Ownership Until Use]
    B2 --> B3[Ownership Transfers
and Billing Triggered
at Point of Use]
    B3 --> B4[Supplier Bears Carrying
Cost Until Consumption]
```

### Why Implants Structurally Require Consignment

**Key Points**

- A single orthopedic procedure (e.g., total knee replacement) may require a surgeon to have multiple implant sizes and configuration options physically available in the operating room, since the correct size is often only confirmed intraoperatively based on the patient's anatomy — this makes it impractical to purchase and hold only the single unit that will ultimately be used.
- Purchasing an entire size/configuration set outright would require the facility to carry substantial working capital in inventory that, for any given procedure, will be mostly unused and returned — consignment shifts this carrying burden to the supplier, who can redeploy the unused units across multiple facilities rather than having capital tied up at a single location.
- [Inference] This dynamic likely explains why consignment is concentrated in device categories with high per-unit cost and high size/configuration variability, since the working capital and obsolescence risk being shifted from facility to supplier is most consequential precisely in those categories.

### Consignment Inventory Lifecycle

```mermaid
flowchart LR
    A[Supplier Ships
Consigned Set to Facility] --> B[Set Stored at
Facility - OR/Cath Lab]
    B --> C[Surgeon Selects
Appropriate Item
During Procedure]
    C --> D[Item Used:
Ownership Transfers,
Billing Triggered]
    D --> E[Unused Items
Returned to Set]
    E --> F[Set Replenished/
Restocked by Supplier]
    F --> B
    D --> G[Usage Data Captured
for Billing and
Inventory Reconciliation]
```

### Documentation and Reconciliation Requirements

**Key Points**

- Every consigned item used in a procedure requires documentation capturing which specific unit (often tracked to the lot/serial number level via UDI, see unique device identification and traceability) was implanted, supporting both accurate billing and the traceability needed for recall management or adverse event investigation.
- Reconciliation between what was shipped to the facility, what remains in the consigned set, and what was billed as used must be performed regularly, since discrepancies (missing documentation, unreported usage, expired stock) directly affect both supplier revenue recognition and facility inventory accuracy.
- **Example**: If a spinal implant set contains twelve screw size variants and a procedure uses two, proper reconciliation requires confirming that exactly two units are billed as consumed, that the UDI/lot data for those two specific units is captured in the patient record for traceability, and that the remaining ten units are still physically accounted for in the set — a gap in this reconciliation (for instance, a used item not properly documented) creates both a billing discrepancy for the supplier and a traceability gap that would complicate a future recall investigation if that specific lot were later found to have a quality issue.

### Consignment Set Management Structure

| Component | Function |
| --- | --- |
| Loaner/consignment set | The physical collection of implant options placed at the facility for a given procedure type or surgeon preference |
| Case scheduling coordination | Aligning set delivery with scheduled procedures, particularly for sets that rotate between multiple facilities rather than remaining permanently on-site |
| Sales representative involvement | Often manages set delivery, restocking, and case coverage (clinical support during the procedure) as a bundled service alongside the consignment arrangement itself |
| Expiration and sterility management | Sterile consigned implants carry expiration dates requiring rotation management to prevent expired stock remaining in a set (see cold chain and temperature controlled distribution's broader theme of shelf-life management, though implants are not typically cold chain products) |

### Rotating vs. Dedicated Consignment Sets

**Key Points**

- **Dedicated sets**: remain permanently at a single facility, appropriate for high-volume procedure types where the facility's case load justifies the supplier maintaining inventory there continuously without needing to redeploy it elsewhere.
- **Rotating/loaner sets**: shared across multiple facilities on a scheduled basis, appropriate for lower-volume or highly specialized procedure types where dedicating a full set to any single facility would be inefficient given infrequent use.
- [Inference] The choice between dedicated and rotating set models likely reflects a direct trade-off between procedure volume at a given facility and the supplier's total set inventory investment — high-volume facilities justify dedicated sets, while lower-volume or specialty facilities are more efficiently served through a rotating pool that maximizes utilization of a smaller number of physical sets across a wider facility network.

### Billing and Revenue Recognition Implications

**Key Points**

- Because ownership transfer and revenue recognition occur at the point of use rather than at shipment, consignment introduces a structural timing dependency between clinical documentation accuracy and supplier financial reporting — a delay or gap in usage documentation directly delays the supplier's ability to recognize revenue and bill the facility.
- This creates an incentive structure where suppliers often invest significantly in reconciliation technology and personnel (including the sales representative case coverage function) specifically to minimize the documentation gap between actual use and captured billing data.
- From the facility's perspective, consignment simplifies balance sheet inventory management (since consigned stock is not a facility asset) but requires robust internal controls to ensure usage is accurately reported to the supplier, since underreporting creates supplier relationship friction while overreporting risks billing disputes.

### Interaction with Broader Distribution Structure

**Key Points**

- Consignment models typically operate alongside, rather than replacing, the specialty distributor channel discussed in distributor and group purchasing organization tiers — a specialty distributor or the manufacturer's direct sales organization commonly manages the physical logistics of shipping, restocking, and retrieving consigned sets, even though the commercial ownership structure differs from standard purchase distribution.
- GPO contracts can still govern the pricing terms applied to consigned items once used, meaning the consignment physical logistics model and the GPO commercial pricing structure operate as separate but interacting layers of the same overall relationship.

### Risk and Control Considerations

| Risk Area | Description | Mitigation Approach |
| --- | --- | --- |
| Inventory shrinkage/loss | Consigned items lost, damaged, or unaccounted for without triggering a billing event | Regular physical reconciliation audits against shipping and usage records |
| Expired stock in active sets | Sterile implants exceeding shelf life while sitting unused in a consigned set | Rotation protocols prioritizing use of nearer-expiry stock; systematic expiration date tracking |
| Documentation gaps affecting traceability | Used item not properly logged with UDI/lot data in patient record | Point-of-use scanning integration with both billing and clinical documentation systems |
| Revenue recognition delay | Gap between physical use and billing system capture | Sales representative case coverage combined with electronic usage capture systems |

### Common Structural Pitfalls

- Treating consignment purely as a billing/ownership mechanism without recognizing its dependency on accurate, timely point-of-use documentation for both revenue recognition and clinical traceability
- Underestimating the reconciliation labor burden required to maintain accuracy across a large, frequently rotating set inventory
- Failing to align expiration date rotation practices with actual facility usage patterns, risking expired sterile stock remaining in circulation within a consigned set
- Assuming GPO contract pricing and consignment physical logistics are the same relationship, when they typically represent separate layers (commercial terms versus physical distribution/inventory management) that must be coordinated rather than assumed automatically aligned

**Related Topics**

- UDI capture integration with point-of-use billing and clinical documentation systems
- Case coverage service models bundled with consignment logistics
- Revenue recognition timing standards for consignment inventory arrangements
- Loaner/rotating set scheduling optimization across multi-facility networks
- Expiration date rotation protocols for sterile implant inventory
- GPO contract pricing interaction with consignment billing triggers