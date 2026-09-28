## Maintenance, Tire, and Repair Costs

### Overview

Maintenance, Tire, and Repair Costs covers the variable operating cost category driven by vehicle wear, scheduled service intervals, and component replacement over a fleet vehicle's service life. Introduced in Vehicle Ownership Cost Components, this category is distinguished from other variable costs by its tendency to increase with vehicle age and cumulative mileage — the inverse pattern of the declining-balance depreciation curve established in Depreciation and Residual Value Forecasting — making the interaction between these two cost trends central to fleet replacement timing decisions.

### Cost Component Breakdown

**Key Points**

- **Scheduled Maintenance**: oil changes, filter replacement, fluid service, and inspection intervals defined by manufacturer service schedules or fleet policy, generally predictable in both timing and cost.
- **Wear Item Replacement**: brakes, belts, batteries, and other components with a known service life range that varies with driving conditions and vehicle usage pattern.
- **Tires**: a distinct, high-mileage-sensitivity wear cost frequently tracked separately due to its material per-mile cost impact, covered in detail below.
- **Unscheduled Repair**: unplanned mechanical or electrical failures, inherently less predictable than scheduled maintenance and typically the primary source of maintenance cost variance within a fleet.
- **Warranty-Covered vs. Out-of-Warranty Repair**: repair cost profile shifts materially once a vehicle exits its manufacturer warranty period, a threshold relevant to both cost forecasting and replacement timing.

### Maintenance Cost as a Function of Age and Mileage

$$C_{maintenance}(t) = C_{base} + \alpha \times t + \beta \times M_t$$

Where $C_{base}$ represents a baseline scheduled maintenance cost, $\alpha$ captures age-related cost growth (component degradation over time independent of usage, such as rubber and seal deterioration), and $\beta \times M_t$ captures mileage-driven wear cost accumulating with cumulative distance $M_t$.

**Example**

A fleet van's maintenance cost model: $C_{base} = \$650$/year, $\alpha = \$180$/year of age, $\beta = \$0.028$/mile, at 24,000 miles/year:

$$C_{maintenance}(Year\ 1) = 650 + 180(1) + 0.028(24{,}000) = 650 + 180 + 672 = \$1{,}502$$



$$C_{maintenance}(Year\ 5) = 650 + 180(5) + 0.028(120{,}000) = 650 + 900 + 3{,}360 = \$4{,}910$$

This example illustrates the characteristic maintenance cost growth pattern — nearly tripling from Year 1 to Year 5 in this case — that must be weighed against declining depreciation cost when determining the economically optimal replacement point, following the combined-cost-curve logic introduced in Depreciation and Residual Value Forecasting.

### Tire Cost Modeling

Tires represent a distinct wear category due to their direct, near-linear relationship with mileage rather than age:

$$C_{tire/mile} = \frac{C_{tire\ set}}{L_{tire}}$$

Where $C_{tire\ set}$ is the full cost of a tire set (and associated mounting/balancing labor) and $L_{tire}$ is expected tire life in miles.

**Example**

A fleet sedan's tire set costs $620 (four tires plus installation) with an expected service life of 45,000 miles:

$$C_{tire/mile} = \frac{620}{45{,}000} \approx \$0.0138/\text{mile}$$

At 22,000 miles/year, this represents approximately $304/year in tire cost — a figure that should be tracked separately from general maintenance since tire life is heavily influenced by factors (driving style, load, alignment, road surface) that can be specifically managed and monitored through fleet telematics, distinct from the broader maintenance cost drivers.

**Key Points**

- **Tire Type and Application Match**: fleet vehicles operating on varied terrain or load profiles may require tire specifications (load rating, tread pattern) that trade off purchase cost against expected tire life, requiring a per-mile cost comparison rather than a purchase-price comparison alone.
- **Rotation and Alignment Practices**: preventive tire maintenance can materially extend tire life, representing a small scheduled-maintenance investment that reduces the larger tire replacement cost category.
- **Load and Idle Time Effects**: vehicles with high static load or extended idle/parking time in extreme conditions can experience accelerated tire wear independent of mileage, a factor not captured by a pure per-mile cost model.

### Preventive vs. Reactive Maintenance Strategy

The maintenance strategy trade-off established for capital equipment in Changeover and Downtime Costs applies directly to fleet vehicles:

$$Total\ Maintenance\ Cost = C_{PM} + C_{breakdown} \times f_{breakdown}$$

Where $C_{PM}$ is scheduled preventive maintenance cost and $f_{breakdown}$ is the expected frequency of unplanned failures, which preventive maintenance is intended to reduce.

```mermaid
flowchart TD
    A[Maintenance Strategy Choice] --> B[Reactive: Repair on Failure]
    A --> C[Preventive: Scheduled Interval-Based]
    A --> D[Predictive: Telematics/Condition-Based]
    B --> B1[Lowest Direct Maintenance Spend, Highest Breakdown Risk]
    C --> C1[Moderate Spend, Reduced Unplanned Failure Frequency]
    D --> D1[Highest Data/Sensor Investment, Earliest Fault Detection]
    B1 --> E[Total Fleet Downtime and Repair Cost]
    C1 --> E
    D1 --> E
```

For fleet vehicles specifically, unplanned breakdown cost includes not only repair expense but also the opportunity cost of the vehicle's removal from service, which can be substantial for routes or applications with limited spare vehicle capacity — a fleet-specific parallel to the bottleneck downtime cost concept established in Throughput and Capacity Cost Analysis for equipment.

### Maintenance Cost Data and Telematics Integration

**Key Points**

- **Predictive Maintenance via Telematics**: onboard diagnostics and telematics data (engine fault codes, battery health, brake wear sensors) enable condition-based maintenance triggers rather than purely mileage- or time-based scheduling, following the same predictive maintenance data requirements established in Asset Management Systems and Data for industrial equipment.
- **Maintenance History as Resale Value Input**: as noted in Depreciation and Residual Value Forecasting, documented maintenance history can materially support resale value, creating a link between maintenance investment and the residual value term of the vehicle TCO equation.
- **Cost Benchmarking Across Fleet Vehicles**: aggregating maintenance and repair cost data by vehicle make/model/age cohort allows a fleet to identify vehicles with disproportionately high maintenance cost — a signal relevant to both maintenance strategy adjustment and replacement timing decisions.

### Maintenance Cost Differential by Drivetrain

As introduced in Electric vs Internal Combustion Vehicle TCO, BEVs generally have fewer scheduled maintenance items than comparable ICE vehicles due to the absence of engine oil changes, spark plugs, and exhaust system service. However, both drivetrain types share tire, brake, and suspension maintenance categories, and BEVs introduce their own distinct wear and service categories (high-voltage battery system service, thermal management system maintenance) that should be itemized separately rather than assumed to be uniformly lower across every maintenance category.

### Common Pitfalls

**Key Points**

- Modeling maintenance cost as constant across a vehicle's service life rather than as a function of age and cumulative mileage, understating total ownership cost for vehicles held beyond early service years.
- Treating tire cost as embedded within general maintenance cost rather than tracking it separately by expected mileage life, obscuring a cost category that is often directly manageable through driving behavior and preventive practices.
- Selecting a maintenance strategy based on minimizing direct scheduled maintenance spend without accounting for the resulting increase in unplanned breakdown frequency and associated vehicle-out-of-service cost.
- Applying a generic BEV maintenance-savings assumption uniformly across all maintenance categories rather than itemizing which specific service categories are reduced, eliminated, or newly introduced relative to ICE vehicles.
- Failing to connect maintenance history data to resale value forecasting, understating the return on preventive maintenance investment when it is evaluated only against direct repair-cost avoidance.

**Related Topics**

- Vehicle Ownership Cost Components
- Depreciation and Residual Value Forecasting
- Electric vs Internal Combustion Vehicle TCO
- Fleet Maintenance and Lifecycle Replacement Strategy
- Telematics and Fleet Utilization Analytics
- Changeover and Downtime Costs
- Asset Management Systems and Data