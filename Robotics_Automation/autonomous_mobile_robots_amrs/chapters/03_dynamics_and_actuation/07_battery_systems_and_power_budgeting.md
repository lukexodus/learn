## Battery Systems and Power Budgeting


### Overview

Battery systems supply the electrical energy that powers every actuator, sensor, and compute element on an Autonomous Mobile Robot (AMR). Power budgeting is the systematic process of estimating total energy/power demand, selecting battery chemistry and capacity accordingly, and ensuring the resulting system meets runtime, charging, and safety requirements. This section connects directly to the motor/drivetrain power draw established earlier in this chapter and extends the analysis to full-system energy planning.

### Battery Chemistry Overview

**Key Points**

- **Lithium-ion (Li-ion, various cathode chemistries)**: the dominant chemistry for modern AMRs, offering high energy density (energy per unit mass/volume), good cycle life, and low self-discharge relative to older chemistries. Common cathode variants include **NMC** (nickel-manganese-cobalt, favoring higher energy density) and **LFP** (lithium iron phosphate, favoring longer cycle life, better thermal stability, and improved safety margin at some cost to energy density).
- **Lead-acid**: lower cost per unit capacity and mature, well-understood technology, but substantially lower energy density (heavier for the same capacity) and shorter cycle life than lithium-ion — still found in some cost-sensitive or legacy AMR platforms, particularly larger industrial vehicles where weight is less constraining.
- **Nickel-metal hydride (NiMH)**: largely superseded by lithium-ion in new AMR designs due to lower energy density and higher self-discharge, though still occasionally used where lithium-ion's more complex protection/charging requirements are undesirable.
- **Key Points**: chemistry selection involves balancing energy density, cycle life (total charge/discharge cycles before capacity degrades below a usable threshold), cost, thermal safety margin, and charging speed capability — LFP has become an increasingly common choice for commercial AMR fleets specifically due to its favorable safety and cycle-life characteristics under the sustained, repeated deep-cycling typical of daily fleet operation.

### Battery Chemistry Comparison Table

| Property | Li-ion (NMC) | Li-ion (LFP) | Lead-acid | NiMH |
| --- | --- | --- | --- | --- |
| Energy density | High | Moderate–high | Low | Moderate |
| Cycle life (typical) | Moderate–high | High | Low–moderate | Moderate |
| Thermal safety margin | Moderate | High | High | High |
| Self-discharge rate | Low | Low | Moderate | Higher |
| Relative cost per kWh | Higher | Moderate | Low | Moderate |
| Common AMR use | Compact, weight-sensitive platforms | Fleet vehicles prioritizing cycle life/safety | Cost-sensitive, weight-tolerant platforms | Legacy or niche designs |

### Key Battery Parameters

**Key Points**

- **Capacity** (typically in ampere-hours, Ah, or watt-hours, Wh) quantifies total stored charge/energy — Wh (which incorporates nominal voltage) is generally the more directly useful figure for system-level runtime estimation, since it directly relates to total available energy regardless of pack voltage configuration.
- **C-rate**: a normalized measure of charge/discharge current relative to capacity (a 1C rate discharges the full rated capacity in 1 hour; a 2C rate in 30 minutes). Both continuous and peak C-rate ratings matter — exceeding a cell's rated C-rate risks accelerated degradation, excessive heat generation, or in extreme cases thermal runaway.
- **State of Charge (SoC)**: the current remaining capacity as a percentage of full capacity — the primary runtime-tracking metric, though its accurate estimation (via coulomb counting, voltage-based lookup, or more sophisticated model-based estimation) is itself a nontrivial engineering problem, particularly for lithium-ion chemistries with relatively flat voltage-vs-SoC discharge curves over much of their usable range.
- **Depth of Discharge (DoD)**: the fraction of capacity actually used in a given cycle — cycle life ratings are typically specified at a particular DoD (e.g., "80% DoD"), and shallower discharge cycles generally extend total achievable cycle count, an important consideration for battery sizing margin decisions.
- **Nominal voltage and pack configuration**: individual cell voltage (chemistry-dependent, e.g., ~3.2 V nominal for LFP, ~3.6–3.7 V nominal for NMC) is scaled to system voltage via series (S) connection and capacity via parallel (P) connection, commonly described in "SxPy" notation (e.g., "13S4P" for a 13-cell-series, 4-string-parallel pack).

### Power Budgeting Methodology

**Key Points**

- A power budget itemizes every electrical load on the AMR (drive motors, onboard compute, sensors — LiDAR, cameras, IMU — communication radios, auxiliary actuators, cooling fans, indicator lights) with each load's **average** and **peak** power draw, then aggregates these into system-level average and peak demand figures.
- **Average power draw** determines steady-state runtime (given battery capacity), while **peak power draw** determines instantaneous current/discharge-rate requirements on the battery and power distribution wiring — both must be checked independently, since a system with modest average draw but very high peak draw (e.g., simultaneous max-acceleration driving plus peak sensor/compute load) can still require a battery sized for the peak current capability even if energy capacity alone would seem to leave ample runtime margin.
- Runtime estimation:

$$t_{\text{runtime}} = \frac{E_{\text{battery}} \times \text{DoD}_{\text{usable}}}{P_{\text{avg}}}$$

where $E_{\text{battery}}$ is total pack energy (Wh), $\text{DoD}_{\text{usable}}$ is the fraction of capacity planned for use (commonly less than 100% to preserve cycle life and reserve margin), and $P_{\text{avg}}$ is average system power draw over the mission profile.

### Power Budget Allocation Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Typical AMR Power Budget Allocation (svg_diagram)</text>

<rect x="250" y="60" width="200" height="120" fill="#1f6feb" />
<text x="350" y="125" text-anchor="middle" font-size="12" fill="#fff">Drive motors (~50–65%)</text>
<rect x="250" y="180" width="200" height="60" fill="#e05d44" />
<text x="350" y="215" text-anchor="middle" font-size="12" fill="#fff">Perception sensors (~15–25%)</text>
<rect x="250" y="240" width="200" height="40" fill="#0a9" />
<text x="350" y="265" text-anchor="middle" font-size="12" fill="#fff">Compute (~8–15%)</text>
<rect x="250" y="280" width="200" height="30" fill="#a06" />
<text x="350" y="300" text-anchor="middle" font-size="11" fill="#fff">Comms/auxiliary (~5–10%)</text>

<text x="350" y="335" text-anchor="middle" font-size="11" fill="#555">Illustrative allocation — actual proportions vary substantially by platform and payload</text>

</svg>

### Worked Example: Runtime Estimation from Power Budget

**Example**

Given: total average system power draw across all loads $P_{\text{avg}} = 180\ \text{W}$ (drive motors at moderate duty cycle, perception sensors, and onboard compute combined), battery pack energy $E_{\text{battery}} = 960\ \text{Wh}$, planned usable depth of discharge $\text{DoD}_{\text{usable}} = 80\%$ (reserving the remaining 20% to preserve cycle life and provide a safety margin).

$$t_{\text{runtime}} = \frac{960 \times 0.80}{180} = \frac{768}{180} \approx 4.27\ \text{hours}$$

**Output**

The AMR can operate for approximately 4.27 hours under this average power profile before requiring a recharge — this figure should additionally be checked against the actual mission's peak-power episodes (e.g., sustained high-speed travel or simultaneous full-load driving and full-sensor-suite operation) to confirm the battery's peak discharge current rating is not separately the limiting constraint, independent of this average-power-based runtime estimate.

### Charging Considerations

**Key Points**

- **Charging time** depends on charger current capability relative to battery capacity (again expressible via C-rate) and on the charging profile — lithium-ion charging conventionally uses **Constant Current / Constant Voltage (CC/CV)**: constant current until a voltage threshold is reached, then constant voltage with tapering current until fully charged, with the CV tail phase often consuming a disproportionate share of total charge time for the last ~10–20% of capacity.
- **Fast charging** (higher C-rate charging) trades charge time against accelerated cycle-life degradation and increased thermal management demands — a relevant fleet-operations tradeoff for AMRs operating on tight duty cycles requiring rapid turnaround between shifts.
- **Automated charging/docking** (AMR autonomously navigating to and engaging a charging station) is a common design requirement for fleet-deployed AMRs, requiring reliable dock-detection and precision docking maneuvering (relevant to the AMR's localization and control capabilities covered elsewhere in this curriculum) in addition to the electrical charging interface itself.
- **Battery swapping** (physically exchanging a depleted pack for a charged one) is an alternative to onboard charging used in some high-utilization fleet deployments, trading mechanical design complexity (quick-release battery mounting) for near-zero downtime compared to waiting through a full charge cycle.

### Battery Management System (BMS)

**Key Points**

- A **Battery Management System** monitors and protects the pack, typically performing: **cell voltage monitoring** (detecting over/under-voltage conditions on individual cells within the series stack), **cell balancing** (equalizing charge across cells to prevent capacity mismatch and premature pack-level capacity loss from a single weak cell), **temperature monitoring**, **current monitoring** (for overcurrent protection and SoC estimation via coulomb counting), and **fault protection** (disconnecting the pack via contactors/fuses under detected fault conditions).
- BMS-reported SoC and State of Health (SoH, a measure of remaining usable capacity relative to original rated capacity, decreasing gradually over the battery's service life) are essential inputs to higher-level AMR fleet management systems for scheduling charging and predicting remaining mission capability.
- [Inference] The specific balancing strategy (passive resistive balancing vs. active charge-transfer balancing) and its associated efficiency/cost tradeoffs are pack-design-specific choices rather than governed by a single universal standard.

### Power Budgeting Process Flow

```mermaid
flowchart TD
    A[Enumerate all electrical loads: drive, sensors, compute, comms, auxiliary] --> B[Estimate average and peak power per load]
    B --> C[Aggregate system-level average and peak power]
    C --> D[Define mission profile and duty cycle]
    D --> E[Calculate required battery energy for target runtime]
    E --> F[Verify battery peak discharge C-rate meets peak power demand]
    F --> G{Both energy and peak-current requirements met?}
    G -->|No| H[Increase battery capacity or reduce loads/duty cycle]
    H --> E
    G -->|Yes| I[Select chemistry, cell count, and BMS]
    I --> J[Define charging strategy: onboard charging, fast-charge, or swap]
```

### Practical Design Considerations

**Key Points**

- **Weight and volume impact**: battery mass is often a significant fraction of total AMR mass, directly affecting the rigid-body dynamics parameters (mass, CoM location, inertia) established earlier in this chapter — larger batteries extend runtime but increase drivetrain torque/power requirements to move the added mass, creating a genuine sizing trade-off rather than a strictly beneficial "bigger is always better" relationship.
- **Safety margin and derating**: batteries are typically sized with meaningful margin beyond the nominal calculated requirement to account for battery aging/capacity fade over service life, temperature-dependent capacity variation (most chemistries deliver reduced effective capacity at low temperatures), and unmodeled/unplanned load spikes.
- **Redundancy and safety-critical loads**: some AMR designs isolate safety-critical systems (e.g., emergency stop circuitry, critical sensor/compute for collision avoidance) onto a separate, independently monitored power path or backup supply, ensuring these functions remain operational even under a main battery/power-system fault.

**Related Topics**

- Motor driver electronics and H-bridges
- Torque, speed, and power tradeoffs
- Rigid body dynamics for mobile robots (mass/CoM impact of battery placement)
- Battery Management System (BMS) design and cell balancing strategies
- Automated docking and charging navigation
- Thermal management for continuous-duty drivetrains