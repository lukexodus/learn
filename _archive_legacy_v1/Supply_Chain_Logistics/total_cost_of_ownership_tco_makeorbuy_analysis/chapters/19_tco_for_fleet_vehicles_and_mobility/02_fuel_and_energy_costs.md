## Fuel and Energy Costs

### Overview

Fuel and Energy Costs comprise the primary variable operating expense in vehicle Total Cost of Ownership (TCO), scaling directly with distance driven and vehicle efficiency. As identified in Vehicle Ownership Cost Components, this category typically represents the largest or second-largest variable cost line after maintenance, and its volatility — driven by commodity fuel price fluctuation or electricity rate structures — makes it a key source of TCO forecasting uncertainty distinct from the comparatively stable fixed-cost components.

### Fuel Cost Model for Internal Combustion Vehicles

$$C_{fuel,annual} = \frac{Miles_{annual}}{MPG} \times Price_{fuel/gallon}$$

Or in metric terms using fuel consumption rate directly:

$$C_{fuel,annual} = \frac{Distance_{annual}}{100} \times L_{100km} \times Price_{fuel/liter}$$

**Example**

A delivery van driven 24,000 miles/year at 16 MPG combined, with diesel priced at $3.85/gallon:

$$C_{fuel,annual} = \frac{24{,}000}{16} \times 3.85 = 1{,}500 \times 3.85 = \$5{,}775$$



$$C_{fuel/mile} = \frac{5{,}775}{24{,}000} \approx \$0.241/\text{mile}$$

### Electric Vehicle Energy Cost Model

$$C_{energy,annual} = \frac{Distance_{annual}}{Range_{efficiency}} \times Price_{electricity/kWh}$$

Typically expressed using efficiency in kWh per 100 miles or kWh per mile:

$$C_{energy,annual} = Miles_{annual} \times kWh_{per\ mile} \times Price_{electricity/kWh}$$

**Example**

A fleet EV driven 24,000 miles/year with an efficiency of 0.32 kWh/mile, charged at a blended rate of $0.13/kWh (mixing depot off-peak charging and occasional public fast-charging at a higher rate):

$$C_{energy,annual} = 24{,}000 \times 0.32 \times 0.13 = \$998.40$$



$$C_{energy/mile} = \frac{998.40}{24{,}000} \approx \$0.0416/\text{mile}$$

Comparing this directly against the diesel van example illustrates the substantial per-mile energy cost gap commonly observed between electric and internal combustion drivetrains, though [Unverified] the magnitude of this gap is highly dependent on local electricity and fuel prices, charging infrastructure mix (depot vs. public fast-charging), and vehicle class, so a specific ratio should not be assumed to generalize across markets or fleet types.

### Charging Infrastructure Cost Considerations

**Key Points**

- **Depot/Home Charging**: typically the lowest-cost charging pathway, often using off-peak electricity rates, but requires upfront charger hardware and installation investment amortized across the fleet.
- **Public/Fast Charging**: convenience-priced, frequently several times the cost per kWh of depot charging, and typically used only when depot charging is insufficient for route requirements.
- **Charging Infrastructure Capital Cost**: charger hardware, electrical service upgrades, and installation cost should be annualized (via the Capital Recovery Factor method established in capital equipment TCO) and allocated across the vehicles served by that infrastructure, rather than omitted from the energy cost comparison.
- **Demand Charges**: as in industrial energy billing (see the utility cost structure discussed for manufacturing equipment), depot charging at scale can trigger demand-based utility charges if multiple vehicles charge simultaneously, which is a facility-level cost that should be allocated back to the fleet's energy cost total.

$$C_{charging\ infra,annual} = (C_{charger\ hardware} + C_{installation}) \times CRF + C_{demand\ charges,annual}$$

### Fuel/Energy Cost Sensitivity and Price Volatility

Because fuel and electricity prices fluctuate independently of fleet operating decisions, TCO models should incorporate a price sensitivity range rather than a single point estimate:

$$C_{fuel,annual}(P) = \frac{Miles_{annual}}{MPG} \times P$$

**Example**

Using the delivery van above, a sensitivity range of diesel price from $3.20 to $4.60/gallon:

$$C_{fuel,low} = 1{,}500 \times 3.20 = \$4{,}800 \qquad C_{fuel,high} = 1{,}500 \times 4.60 = \$6{,}900$$

This $2,100 annual swing across a plausible price range — roughly 36% of the base-case estimate — illustrates why fuel cost is typically the single largest source of variance in a multi-year fleet TCO forecast, and why fleet replacement and vehicle-class decisions benefit from sensitivity or scenario analysis rather than reliance on a current-price snapshot.

```mermaid
flowchart TD
    A[Vehicle Drivetrain Type] --> B{ICE or EV}
    B -->|ICE| C[Model Fuel Cost: Miles / MPG x Price per Gallon]
    B -->|EV| D[Model Energy Cost: Miles x kWh per Mile x Price per kWh]
    C --> E[Apply Fuel Price Sensitivity Range]
    D --> F[Add Charging Infrastructure Annualized Cost]
    F --> G[Apply Electricity Price and Demand Charge Sensitivity]
    E --> H[Combine into Total Variable Fuel/Energy Cost]
    G --> H
    H --> I[Feed into Vehicle Cost-per-Mile Model]
```

### Efficiency Degradation and Duty Cycle Effects

**Key Points**

- **Driving Conditions**: stop-and-go urban driving typically reduces internal combustion fuel efficiency and, to a lesser degree, EV energy efficiency, relative to steady highway speeds, meaning fleet-average efficiency figures should reflect the actual duty cycle rather than manufacturer-rated combined figures alone.
- **Load and Payload**: cargo weight and trailer towing reduce efficiency for both drivetrain types, and fleets with variable load profiles should model fuel/energy cost against typical operating load rather than an unloaded rating.
- **Climate Effects**: cold weather reduces EV range and efficiency more significantly than it affects internal combustion efficiency, due to battery thermal management and cabin heating load; this seasonal variation is a relevant input for fleets operating EVs in cold climates.
- **Vehicle Age**: internal combustion engine efficiency can degrade gradually with age and deferred maintenance; EV battery degradation similarly reduces usable range over vehicle life, both of which should be reflected in multi-year TCO projections rather than held constant at the new-vehicle rating.

### Fuel/Energy Cost in the Broader TCO and Replacement Context

**Key Points**

- Fuel/energy cost per mile, combined with the fixed cost per mile established in Vehicle Ownership Cost Components, produces the total cost-per-mile figure used for fleet-wide budgeting and vehicle-class comparison.
- When comparing internal combustion and electric vehicle options for fleet replacement, the fuel/energy cost differential must be evaluated alongside the acquisition price differential and charging infrastructure investment using the same Life-Cycle Cost and payback methodology applied to capital equipment alternatives, rather than in isolation.
- Route and duty-cycle-specific efficiency data, where available from fleet telematics, produces materially more accurate fuel/energy cost projections than manufacturer-rated efficiency figures applied uniformly across a fleet with varied operating conditions.

### Common Pitfalls

**Key Points**

- Using manufacturer-rated fuel economy or energy efficiency figures without adjustment for actual fleet duty cycle, load, and climate conditions, which can materially understate real-world fuel/energy cost.
- Omitting charging infrastructure capital cost when comparing EV energy cost per mile against internal combustion fuel cost per mile, understating the true cost of the EV alternative.
- Modeling fuel/energy cost at a single current price point without sensitivity analysis, understating the forecast uncertainty in multi-year fleet budgets.
- Ignoring demand charges and public fast-charging cost premiums when projecting EV fleet energy cost, particularly for fleets with limited depot charging capacity relative to fleet size.
- Failing to account for battery degradation or engine efficiency decline over vehicle age in multi-year TCO projections, holding first-year efficiency constant across the full ownership period.

**Related Topics**

- Vehicle Ownership Cost Components
- Electric Vehicle Fleet Transition Economics
- Fleet Maintenance and Lifecycle Replacement Strategy
- Telematics and Fleet Utilization Analytics
- Lease vs. Buy Analysis for Fleet Vehicles
- Total Cost of Ownership (TCO) Modeling for Capital Assets
- Charging Infrastructure Planning and Capital Investment