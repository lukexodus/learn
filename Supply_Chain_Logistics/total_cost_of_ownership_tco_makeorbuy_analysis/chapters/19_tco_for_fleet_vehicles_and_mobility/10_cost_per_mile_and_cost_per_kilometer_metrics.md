## Cost Per Mile and Cost Per Kilometer Metrics

### Overview

Cost Per Mile and Cost Per Kilometer Metrics formalizes the per-distance normalization framework that has been used throughout this chapter as the standard unit for comparing vehicle economics across drivetrains, vehicle classes, and fleet applications. Where Vehicle Ownership Cost Components introduced the basic fixed-plus-variable cost-per-mile structure, this topic consolidates the metric's full construction, its component-level breakdown, its correct use for comparison and forecasting, and the common analytical errors that arise when it is computed or applied incorrectly.

### Full Cost-per-Mile Construction

$$C_{total/mile} = \underbrace{\frac{C_{fixed,annual}}{Miles_{annual}}}_{Fixed\ Component} + \underbrace{C_{fuel\ or\ energy/mile} + C_{maintenance/mile} + C_{tire/mile}}_{Variable\ Component}$$

Where the fixed component draws from Vehicle Ownership Cost Components and Insurance, Registration, and Tax Costs (depreciation, financing, insurance, registration, property tax, and any allocated infrastructure cost from Charging Infrastructure and Grid Costs), and the variable component draws from Fuel and Energy Costs and Maintenance, Tire, and Repair Costs.

$$C_{fixed,annual} = C_{depreciation} + C_{financing} + C_{insurance} + C_{registration/tax} + C_{infra,allocated}$$

### Cost-per-Mile as a Function of Mileage

Because the fixed component is spread across a variable denominator, cost per mile is not constant across mileage levels — it declines asymptotically as annual mileage increases, following the same idle-capacity-cost logic established for equipment ownership in Machine and Equipment Ownership Costs:

$$C_{total/mile}(Miles) = \frac{C_{fixed,annual}}{Miles} + C_{variable/mile}$$

**Example**

A fleet sedan with $7,200/year in fixed costs and $0.18/mile in variable costs, evaluated at three mileage levels:

| Annual Mileage | Fixed Cost/Mile | Variable Cost/Mile | Total Cost/Mile |
| --- | --- | --- | --- |
| 10,000 | $0.720 | $0.180 | $0.900 |
| 22,000 | $0.327 | $0.180 | $0.507 |
| 35,000 | $0.206 | $0.180 | $0.386 |

This nonlinear relationship means a single fleet-average cost-per-mile figure can materially misrepresent the economics of any individual vehicle whose mileage diverges from the fleet average — a low-mileage vehicle's true cost per mile is substantially understated by a fleet-blended figure, and a high-mileage vehicle's is correspondingly overstated.

```mermaid
flowchart TD
    A[Total Cost per Mile] --> B[Fixed Cost Component]
    A --> C[Variable Cost Component]
    B --> B1[Depreciation]
    B --> B2[Financing/Interest]
    B --> B3[Insurance]
    B --> B4[Registration and Tax]
    B --> B5[Allocated Infrastructure Cost]
    C --> C1[Fuel or Energy]
    C --> C2[Maintenance and Repair]
    C --> C3[Tires]
    B1 --> D[Divide by Annual Mileage]
    B2 --> D
    B3 --> D
    B4 --> D
    B5 --> D
    D --> E[Fixed Cost per Mile]
    E --> F[Total Cost per Mile]
    C1 --> F
    C2 --> F
    C3 --> F
```

### Segmentation for Accurate Comparison

**Key Points**

- **By Vehicle Class**: cost per mile should be computed separately for distinct vehicle classes (sedans, vans, heavy trucks) rather than blended, since fixed and variable cost structures differ substantially across classes.
- **By Drivetrain**: as established in Electric vs Internal Combustion Vehicle TCO, BEV and ICE cost-per-mile profiles have fundamentally different fixed/variable splits, and blending them obscures the mileage-crossover dynamic that should inform vehicle selection.
- **By Duty Cycle**: vehicles on stop-and-go urban routes versus highway routes exhibit different fuel/energy and maintenance cost-per-mile figures even within the same vehicle class, following the duty-cycle efficiency effects noted in Fuel and Energy Costs.
- **By Age Cohort**: since maintenance cost per mile rises with vehicle age (as modeled in Maintenance, Tire, and Repair Costs) while depreciation cost per mile generally falls, blending vehicles of different ages obscures the combined-cost-curve pattern relevant to replacement timing.

### Marginal vs. Average Cost per Mile

A distinction relevant to incremental fleet decisions (adding a route, extending a driver's daily mileage) is between average cost per mile, as constructed above, and marginal cost per mile — the cost of one additional mile given the vehicle and its fixed costs already exist:

$$C_{marginal/mile} \approx C_{variable/mile}$$

Since fixed costs are sunk once the vehicle is acquired and in service, the marginal cost of an additional mile within the vehicle's existing capacity is approximately equal to the variable cost component alone, excluding depreciation, financing, and insurance, which do not change with a single additional mile driven (with the caveat that heavy additional mileage can accelerate mileage-adjusted depreciation, as modeled in Depreciation and Residual Value Forecasting, meaning the marginal-cost approximation holds best for moderate mileage additions rather than large step-changes in utilization).

[Inference] This distinction matters for decisions such as evaluating whether to add a marginal delivery stop or route extension to an already-scheduled vehicle: the correct comparison is the route's incremental revenue or value against its marginal (largely fuel, maintenance-wear, and driver time) cost, not against the fully-loaded average cost-per-mile figure, which would overstate the cost of incremental utilization of an already-owned vehicle.

### Cost per Mile in Cross-Fleet and Historical Benchmarking

$$C_{total/mile,fleet} = \frac{\sum_i C_{total,annual,i}}{\sum_i Miles_{annual,i}}$$

**Key Points**

- **Weighted vs. Simple Averages**: a fleet-wide cost-per-mile figure should be mileage-weighted (total fleet cost divided by total fleet miles) rather than a simple average of individual vehicle cost-per-mile figures, since a simple average overweights low-mileage vehicles whose inflated fixed-cost-per-mile would otherwise skew the fleet figure.
- **Trend Tracking Over Time**: cost per mile tracked over successive periods, informed by the telematics-validated actual cost data discussed in Telematics and Fleet Analytics, provides an early signal of cost drift (rising maintenance, fuel price changes) more directly than tracking absolute cost totals, which conflate cost change with fleet size or utilization change.
- **Benchmarking Against External References**: external industry cost-per-mile benchmarks can provide a useful sanity check, but [Unverified] such benchmarks vary substantially by vehicle class, region, duty cycle, and reporting methodology, so material deviation from a benchmark should prompt investigation into the specific driver of the difference rather than an assumption that the fleet's own figure is necessarily wrong.

### Applying Cost per Mile to Fleet Decisions

**Key Points**

- **Vehicle Class and Drivetrain Selection**: the mileage crossover analysis in Electric vs Internal Combustion Vehicle TCO is fundamentally a cost-per-mile comparison at varying utilization levels, making this metric the direct analytical tool for that decision.
- **Replacement Timing**: comparing a specific vehicle's current-year cost per mile (rising maintenance, falling depreciation) against the equivalent annual cost per mile of a replacement vehicle, following the equivalent-annual-cost logic from Depreciation and Residual Value Forecasting, is the standard basis for individual vehicle replacement decisions.
- **Route and Contract Pricing**: for fleets that bill internally or externally based on mileage or delivery volume, an accurate marginal-versus-average cost-per-mile distinction directly affects whether pricing covers true incremental cost versus fully-loaded cost, with different implications depending on whether the fleet is near or below its efficient capacity utilization.

### Common Pitfalls

**Key Points**

- Using a single fleet-wide cost-per-mile figure to evaluate individual vehicle decisions, when the fixed-cost-per-mile component varies substantially with each vehicle's actual mileage.
- Computing a fleet-average cost per mile as a simple average of per-vehicle figures rather than a mileage-weighted average, overweighting low-mileage vehicles.
- Applying the fully-loaded average cost per mile to marginal utilization decisions (an additional route or stop) rather than the appropriate marginal cost, which excludes already-sunk fixed costs.
- Blending vehicle classes, drivetrains, or age cohorts into a single cost-per-mile figure, obscuring the distinct cost structures and trends that should inform class-specific or age-specific decisions.
- Comparing an internal cost-per-mile figure against an external benchmark without accounting for methodology, region, and duty-cycle differences that can produce a large apparent gap without indicating an actual cost problem.

**Related Topics**

- Vehicle Ownership Cost Components
- Electric vs Internal Combustion Vehicle TCO
- Depreciation and Residual Value Forecasting
- Maintenance, Tire, and Repair Costs
- Telematics and Fleet Analytics
- Fleet Maintenance and Lifecycle Replacement Strategy
- Total Cost of Ownership (TCO) Modeling for Capital Assets