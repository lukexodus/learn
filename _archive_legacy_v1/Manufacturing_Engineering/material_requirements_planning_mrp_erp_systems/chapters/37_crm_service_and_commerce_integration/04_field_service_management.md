## Field Service Management


### Overview

Field Service Management (FSM) is the CRM/operations subsystem governing the scheduling, dispatch, execution, and closure of on-site service work — equipment installation, maintenance, repair, and inspection performed by technicians at customer locations. It integrates deeply with case management (as the escalation destination for on-site-required issues), inventory management (consuming spare parts), and asset management (tracking the service history of specific installed equipment), making it one of the more operationally cross-functional CRM modules in an ERP landscape.

### Core Functional Components

**Work Order Management**

- Work order creation: generated from an escalated customer case, a preventive maintenance schedule, or a direct service request, capturing required skills, estimated duration, parts likely needed, and priority/severity
- Work order types: reactive/break-fix (responding to a reported failure), preventive maintenance (scheduled, condition-independent servicing), and predictive maintenance (triggered by condition-monitoring/IoT sensor thresholds)
- Status lifecycle: typically tracked through stages such as Created → Scheduled → Dispatched → En Route → On Site → Completed → Closed

**Scheduling and Dispatch Optimization**

- Skills-based matching: assigning work orders to technicians certified/qualified for the specific equipment or service type
- Geographic/route optimization: minimizing technician travel time and maximizing daily job count through route-optimized scheduling algorithms, factoring in traffic, technician location, and job duration estimates
- Real-time dispatch adjustment: dynamic re-routing when a technician runs over on a prior job, a higher-priority emergency job arrives, or a technician reports unavailability

**Mobile Field Execution**

- Mobile work order access: technicians receive full job details, customer history, asset service history, and relevant knowledge articles on a mobile device
- Digital checklists/procedures: structured, often mandatory step-by-step service procedures ensuring consistency and capturing completion evidence (photos, signatures, meter readings)
- Parts consumption capture: recording parts used from the technician's mobile inventory (van stock) against the work order, driving both inventory depletion and job costing

**Asset and Installed Base Management**

- Installed base tracking: a record of specific equipment units at specific customer locations, including serial number, installation date, warranty status, and full service history
- Preventive maintenance scheduling: automated work order generation based on time-based (e.g., every 90 days) or usage-based (e.g., every 500 operating hours) triggers tied to specific installed assets
- Warranty/contract entitlement validation: verifying service coverage status before work order creation to determine billable vs. covered service

### Data Flow Architecture

```mermaid
flowchart TD
    A[Case Escalation] --> D[Work Order Creation]
    B[Preventive Maintenance Schedule] --> D
    C[Direct Service Request] --> D
    D --> E{Entitlement Check - Warranty/Contract}
    E --> F[Skills-Based Technician Matching]
    F --> G[Route Optimization / Scheduling]
    G --> H[Mobile Dispatch to Technician]
    H --> I[On-Site Execution]
    I --> J[Parts Consumption from Van Stock]
    J --> K[Inventory Management - Stock Depletion]
    I --> L[Digital Completion Checklist]
    L --> M[Work Order Closure]
    M --> N[Installed Base Service History Update]
    M --> O[Billing / Invoice Generation]
```

### Key Points

- **Van stock as a distinct inventory location**: Technician vehicles are typically modeled as their own inventory location/warehouse within the ERP, requiring replenishment planning (min/max or usage-based restocking) distinct from central warehouse logic, since under-stocked van inventory is a leading cause of first-time-fix failure requiring a costly return visit
- **First-Time Fix Rate as the core FSM efficiency metric**: The percentage of work orders resolved without requiring a follow-up visit is widely treated as the single most impactful FSM KPI, since repeat visits compound both labor cost and customer dissatisfaction — driving investment in accurate initial diagnosis, adequate van stock, and complete asset history availability to the technician
- **Preventive maintenance as demand generator**: Scheduled PM work orders create a predictable, forecastable parts-consumption pattern that can feed into MRP as a recurring planned demand signal, distinct from the unpredictable nature of reactive break-fix demand — this predictability is often leveraged for smoother spare-parts procurement planning

### Key Performance Metrics

**First-Time Fix Rate**

$$FTFR = \frac{Work\ Orders\ Resolved\ on\ First\ Visit}{Total\ Work\ Orders} \times 100$$

**Mean Time to Repair (MTTR)**

$$MTTR = \frac{Total\ Repair\ Time\ Across\ Incidents}{Number\ of\ Incidents}$$

**Technician Utilization Rate**

$$Utilization\ Rate = \frac{Billable/Productive\ Hours}{Total\ Available\ Hours} \times 100$$

**Schedule Compliance**

$$Schedule\ Compliance\ \% = \frac{Jobs\ Started\ Within\ Promised\ Window}{Total\ Scheduled\ Jobs} \times 100$$

### Integration with Inventory and MRP

Field service parts consumption creates a distinct but connected demand stream within the broader material planning picture:

- **Van stock replenishment**: Consumed parts trigger replenishment orders against the van's inventory location, typically using reorder-point logic tuned to that technician's historical consumption pattern and service territory
- **Spare parts demand forecasting**: Aggregate historical work order parts consumption (particularly for preventive maintenance, given its predictability) feeds spare parts demand forecasting, which functions similarly to independent demand forecasting in standard MRP for service/repair parts inventory
- **Reverse logistics**: Defective parts removed during repair are often tracked through a return-to-depot or return-to-vendor process, particularly for warranty-covered repairs requiring defective-part return as a condition of vendor warranty credit

### Example

A preventive maintenance work order is auto-generated for an installed industrial compressor that has reached its 500-operating-hour threshold. The system validates the unit is under an active service contract (fully covered, non-billable), matches the job to a technician certified on that compressor model within a 15-mile radius, and schedules it into an optimized route alongside two other nearby jobs.

The technician completes the PM using a digital checklist, records a filter replacement (consuming 1 unit from van stock), and captures a customer signature. Work order closure triggers:

1. Van stock inventory depletion for the consumed filter, evaluated against that van's reorder point
2. Installed base service history update for the specific compressor serial number
3. Automatic scheduling of the next PM work order based on the recurring 500-hour interval

### Common Integration Points

| System | Interaction |
| --- | --- |
| Case Management | On-site-required cases escalate into work orders |
| Inventory Management | Van stock depletion and replenishment; central warehouse spare parts |
| Asset/Installed Base Management | Service history, warranty status, PM scheduling triggers |
| Contract/Warranty Management | Entitlement validation determining billable vs. covered service |
| MRP / Spare Parts Planning | Aggregate consumption data feeds spare parts demand forecasting |
| Billing/Invoicing | Non-covered service work generates billable invoice records |

### Next Steps

- Customer Service and Case Management Integration
- Spare Parts Inventory and Demand Forecasting
- Preventive vs. Predictive Maintenance Strategy
- Warranty and Service Contract Management
- Route Optimization and Scheduling Algorithms
- Asset/Installed Base Data Architecture