## Fixed Asset Accounting


### Overview

Fixed Asset Accounting is the subledger responsible for tracking an organization's capitalized long-term assets — machinery, equipment, buildings, vehicles, and IT infrastructure — from acquisition through depreciation to eventual retirement or disposal. While MRP itself plans the flow of consumable materials and components rather than capital assets, fixed asset accounting intersects with the MRP-driven manufacturing environment in a specific and important way: the equipment and work centers that MRP's capacity requirements planning treats as available production resources are, from a financial perspective, depreciating fixed assets whose book value, useful life, and maintenance history are tracked in this subledger.

### Fixed Asset Lifecycle

```mermaid
flowchart TD
    A[Asset Acquisition:<br/>Purchase or Internal Construction] --> B[Asset Master Record Created]
    B --> C[Capitalization:<br/>Asset Value Posted to Balance Sheet]
    C --> D[Periodic Depreciation Run]
    D --> E[Book Value Reduces Over<br/>Useful Life]
    E --> F{Asset Disposed,<br/>Sold, or Scrapped?}
    F -->|Yes| G[Retirement Posting:<br/>Remove from Asset Register]
    F -->|No| D
```

#### Asset Master Record Structure

| Element | Definition |
| --- | --- |
| Asset Class | Groups assets with similar depreciation rules and GL account determination (e.g., machinery, vehicles, buildings, IT equipment) |
| Capitalization Date | The date from which depreciation begins to accrue |
| Useful Life | The estimated period over which the asset's cost is systematically expensed |
| Depreciation Area | A parallel valuation view (e.g., book depreciation for statutory reporting, tax depreciation for tax filing, group depreciation for consolidation) |
| Cost Center Assignment | Links the asset to the responsible cost center, often the same cost center associated with a production work center |

$$NetBookValue_t = AcquisitionCost - AccumulatedDepreciation_t$$

**Key Points**

- Multiple parallel depreciation areas allow the same physical asset to carry different book values simultaneously for local statutory reporting, tax reporting, and group consolidation — a structure that mirrors the earlier discussion of operating vs. group chart of accounts, applied specifically to capital asset valuation.
- Asset class configuration determines the default useful life and depreciation method, but individual asset master records can override these defaults where a specific piece of equipment's actual expected service life differs from the class default.

### Depreciation Methods

| Method | Calculation Basis | Characteristic |
| --- | --- | --- |
| Straight-Line | Equal expense each period over useful life | Simplest and most common for financial reporting |
| Declining Balance | Percentage applied to remaining net book value each period | Front-loads expense, often used for tax depreciation to accelerate deductions |
| Units of Production | Expense proportional to actual usage/output rather than elapsed time | Directly relevant for manufacturing equipment where wear correlates with production volume rather than calendar time |

$$Depreciation_{straight-line} = \frac{AcquisitionCost - SalvageValue}{UsefulLife}$$



$$Depreciation_{units\;of\;production} = \frac{AcquisitionCost - SalvageValue}{TotalEstimatedUnits} \times UnitsProduced_t$$

**Key Points**

- The units-of-production method is the depreciation approach most directly connected to MRP-driven activity, since the "units produced" figure it relies on is precisely the actual production quantity confirmed against production orders that MRP generated and scheduled — creating a rare direct data linkage between operational planning throughput and financial depreciation expense.
- Straight-line depreciation, being time-based rather than usage-based, means a work center's depreciation expense continues accruing on schedule regardless of whether MRP's capacity planning is fully utilizing that equipment — an important distinction when evaluating the true cost of idle or underutilized capacity identified through capacity requirements planning.

### The Asset-to-Work-Center Linkage

While not a mandatory system configuration in every implementation, mature manufacturing environments commonly link individual pieces of production equipment (asset master records) to the work centers used in routings and, consequently, in MRP's capacity requirements planning.

```mermaid
flowchart LR
    A[Equipment Master<br/>PM Module] --> B[Linked Asset Master<br/>Fixed Asset Accounting]
    A --> C[Linked Work Center<br/>PP Module]
    C --> D[Routing Operations]
    D --> E[MRP Capacity Requirements<br/>Planning]
    B --> F[Depreciation Expense<br/>Absorbed into<br/>Work Center Cost Rate]
```

| Linked Object | Module | Role in the Chain |
| --- | --- | --- |
| Equipment Master | Plant Maintenance | Physical asset tracked for maintenance history and downtime |
| Asset Master Record | Fixed Asset Accounting | Same physical asset tracked for depreciation and book value |
| Work Center | Production Planning | The capacity-planning object MRP's CRP evaluates for availability |
| Cost Center / Activity Rate | Controlling | Where depreciation expense is absorbed into the hourly rate charged to production orders |

**Key Points**

- When this linkage is established, depreciation expense for a piece of equipment becomes one component (alongside labor, energy, and overhead) of the activity rate charged to production orders for time confirmed on that work center — meaning MRP-driven production volume indirectly determines how quickly depreciation expense is absorbed into product cost via the confirmed activity quantity, particularly under an activity-based or units-of-production approach.
- The same equipment breakdown discussed in the Plant Maintenance module — which reduces work center capacity and triggers MRP rescheduling — has no direct effect on the asset's depreciation schedule under straight-line depreciation (the asset continues depreciating on schedule while idle), a mismatch that finance and operations should jointly recognize when evaluating the true cost impact of unplanned downtime.
- Capital expenditure decisions to acquire additional production equipment (a new asset) are frequently justified using capacity analysis derived from MRP's capacity requirements planning output — demonstrating that a work center is a persistent bottleneck — even though the capital budgeting and asset capitalization process itself sits entirely within fixed asset accounting and investment approval workflows.

### Asset Acquisition Paths Relevant to a Manufacturing Environment

| Acquisition Path | Description | Relevance |
| --- | --- | --- |
| External Purchase | Asset acquired via a purchase order, capitalized upon goods receipt/invoice | Standard path for purchased production equipment; parallels the MRP-driven procurement process but for a capital, not consumable, item |
| Internal Order / Asset Under Construction (AUC) | Asset built internally over time (e.g., a custom production line), costs collected on an internal order before final capitalization | Common for large capital projects where a production line is assembled from multiple purchased components and internal labor over an extended period |
| Low-Value Asset | Assets below a capitalization threshold, expensed immediately rather than depreciated over time | Small tools and equipment that may still appear on a BOM or as a work center resource without being tracked as a depreciable fixed asset |

```mermaid
flowchart TD
    A[Capital Project Approved:<br/>New Production Line] --> B[Asset Under Construction<br/>Internal Order Created]
    B --> C[Purchase Orders for<br/>Equipment Components]
    B --> D[Internal Labor Hours<br/>Confirmed]
    C & D --> E[Costs Accumulate on<br/>Internal Order]
    E --> F[Final Settlement:<br/>Capitalize to Asset Master]
    F --> G[New Work Center Created:<br/>Available for MRP Capacity Planning]
```

**Key Points**

- The Asset Under Construction process is directly relevant to expanding MRP-planned capacity: a new work center only becomes available for capacity requirements planning once the underlying equipment is operational, but the financial capitalization event (settlement of the AUC to a final asset) may occur on a slightly different timeline than the operational go-live, requiring coordination between finance and production planning teams during a capacity expansion project.
- Purchase orders for capital equipment components follow the standard procure-to-pay cycle discussed in Accounts Payable, but post to an asset-related GL account (via the internal order settlement) rather than to inventory or direct expense, distinguishing capital procurement from the MRP-driven consumable material procurement covered throughout this curriculum.

### Asset Retirement and Its Interaction with Capacity Planning

| Retirement Scenario | Description | MRP/Capacity Implication |
| --- | --- | --- |
| Sale of Asset | Equipment sold to a third party, often at end of useful life or during a facility consolidation | Associated work center must be deactivated or its capacity reduced before MRP's capacity requirements planning is next run, or infeasible schedules will result |
| Scrapping | Equipment disposed of with no recovery value, often due to obsolescence or damage beyond repair | Same capacity-deactivation requirement as sale; may follow an unresolved Plant Maintenance breakdown notification |
| Partial Retirement | A portion of a larger asset (e.g., one line within a multi-line asset) is retired | Requires careful work center capacity model updates to reflect only the remaining active capacity |

**Key Points**

- A gap between an asset's financial retirement (removed from the asset register) and its operational deactivation (work center still configured as available capacity in the routing/capacity planning master data) is a common data synchronization failure that can cause MRP's capacity leveling to schedule production against equipment that no longer physically exists.
- Coordinating asset retirement timing with work center deactivation is properly a joint responsibility between finance (asset accounting) and production planning/plant maintenance, since neither function alone has full visibility into both the financial and operational consequences of the change.

### Integrated Example

**Example**

A manufacturer capitalizes a new CNC machining center at $850,000, capitalization date January 1, useful life 10 years, straight-line depreciation, with a linked equipment master and work center "WC-CNC-05."

1. The asset master's straight-line depreciation posts $85,000 annually ($7,083/month) to the depreciation expense account, absorbed into Cost Center "CC-Machining" and reflected in the activity rate charged to production orders confirming time on WC-CNC-05.
2. Over the year, MRP-driven production orders confirm 1,800 machine hours against WC-CNC-05, well below the theoretical capacity of 2,400 hours (limited by an unplanned three-week breakdown captured as a Plant Maintenance notification earlier in the year).
3. Despite the reduced utilization from the breakdown, the straight-line depreciation expense continues accruing at the same $7,083/month, meaning the effective depreciation cost per machine hour actually produced is higher than originally budgeted — a variance that finance flags during the annual capacity utilization and cost review.
4. The following year, capacity planning identifies WC-CNC-05 as a persistent bottleneck based on MRP's capacity requirements planning output across multiple planning cycles, supporting a capital request for a second CNC machining center; this new asset, once approved and capitalized through the Asset Under Construction process, becomes work center "WC-CNC-06," expanding the capacity pool MRP can schedule against.

### Cross-Structure Integration Summary

| Fixed Asset Element | Owning Process | MRP-Related Interaction |
| --- | --- | --- |
| Asset Master / Depreciation | Fixed Asset Accounting | Indirect — depreciation expense absorbed into work center activity rates used for production order costing |
| Units-of-Production Depreciation | Fixed Asset Accounting | Direct data linkage — depends on actual production quantities confirmed against MRP-generated production orders |
| Asset Under Construction | Fixed Asset Accounting / Controlling | Governs when new MRP-plannable capacity (a new work center) becomes available |
| Asset Retirement | Fixed Asset Accounting | Must be synchronized with work center deactivation to prevent MRP from scheduling against non-existent capacity |
| Equipment-Asset Linkage | Plant Maintenance / Fixed Asset Accounting | Connects physical maintenance history (breakdown/downtime) with financial depreciation and capital investment justification |

[Inference] The specific terminology (asset class, depreciation area, Asset Under Construction, low-value asset) follows conventions common to SAP ERP/S4HANA Asset Accounting as a widely referenced implementation pattern; other platforms (Oracle Assets, Microsoft Dynamics 365 Fixed Assets) implement functionally equivalent capabilities under different terminology, while the underlying principles of parallel depreciation valuation and the financial-operational linkage between capital equipment and production capacity are general characteristics of manufacturing-oriented ERP systems.

### Next Steps

- **Related Topics**:
  - Asset Under Construction (AUC) Processing and Capital Project Settlement
  - Parallel Depreciation Areas for Statutory, Tax, and Group Reporting
  - Work Center Cost Rate Determination and Activity Type Planning
  - Capacity Requirements Planning (CRP) and Bottleneck Identification
  - Capital Expenditure Justification Using Utilization Data
  - Equipment Master Data Synchronization Across PM, PP, and Asset Accounting