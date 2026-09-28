## Pump Sizing and Selection


### Overview

Pump sizing and selection is the systematic process of determining the correct pump type, displacement, pressure rating, and drive speed for a given hydraulic application, balancing required actuator performance against cost, efficiency, reliability, and physical constraints. An undersized pump fails to meet actuator speed or force requirements; an oversized pump wastes energy, increases cost, and can introduce control difficulties — making a structured sizing methodology essential rather than optional.

### Step 1: Define Actuator Flow and Pressure Requirements

#### Flow Requirement

Required pump flow is derived from the actuator's needed speed and geometry. For a hydraulic cylinder:

$$Q = \frac{A \times v}{K}$$

Where $Q$ is required flow, $A$ is the effective piston area (accounting for rod-side area reduction on retraction), $v$ is desired actuator velocity, and $K$ is a units conversion constant appropriate to the unit system used.

For a hydraulic motor:

$$Q = D_{motor} \times N_{motor} / \eta_v$$

Where $D_{motor}$ is motor displacement per revolution and $N_{motor}$ is desired motor output speed.

#### Pressure Requirement

Required system pressure is derived from the maximum force or torque the actuator must produce:

$$P = \frac{F}{A}$$

For a cylinder, or:

$$P = \frac{2\pi \times T}{D_{motor}}$$

For a hydraulic motor, where $T$ is required torque.

**Key Points**

- Flow determines actuator speed; pressure determines actuator force/torque — these are independent requirements that must both be satisfied by the pump/system combination.
- When a system has multiple actuators operating simultaneously (or in sequence with overlapping demand), the pump must be sized for the peak combined flow demand of all actuators operating at once, not the sum of all actuators' individual maximum flows if they never operate together.
- A safety/design margin (commonly an additional percentage above calculated peak requirements) is typically applied to account for volumetric efficiency losses, future capacity needs, and calculation uncertainty. [Inference — the specific margin percentage applied is an engineering judgment call based on application criticality and is not a fixed universal figure.]

### Step 2: Select Pump Type

```mermaid
flowchart TD
    A[Define Application Requirements] --> B{Demand Profile}
    B -->|Constant, single actuator| C[Fixed Displacement Pump]
    B -->|Variable, multi-actuator, energy-sensitive| D[Variable Displacement Pump]
    C --> E{Pressure/Cost Priority}
    D --> F{Pressure/Precision Priority}
    E -->|Lower pressure, lowest cost| G[Gear Pump]
    E -->|Moderate pressure, quieter| H[Vane Pump]
    E -->|Higher pressure, best efficiency| I[Fixed Piston Pump]
    F -->|Standard variable control| J[Axial Piston, Swashplate]
    F -->|Highest pressure, compact high-angle| K[Axial Piston, Bent-Axis]
    F -->|Very high pressure, large power unit| L[Radial Piston]
```

The pump type decision should reference the comparative characteristics established for each architecture:

- **Fixed vs. variable displacement**: driven primarily by demand profile variability and the value of energy efficiency at partial/idle demand, as detailed in the fixed vs. variable displacement comparison.
- **Gear, vane, or piston construction**: driven by required pressure rating, budget, noise tolerance, contamination control capability, and efficiency requirements, as detailed in the respective construction-specific coverage.

**Key Points**

- Pump type selection is rarely driven by a single factor; it typically balances pressure requirement, duty cycle/demand variability, budget, noise constraints, and the facility's realistic fluid cleanliness/maintenance capability against a pump type's contamination sensitivity.
- Selecting a piston pump for an application with poor achievable fluid cleanliness (e.g., a facility without robust filtration and contamination control practices) can lead to premature failure despite the pump's theoretical performance advantages — practical maintenance capability should factor into the selection alongside performance specifications.

### Step 3: Determine Drive Speed and Prime Mover Sizing

#### Shaft Speed Selection

Pump shaft speed (commonly driven by a standard electric motor at fixed line frequency speeds, such as 1450/1750 or 2900/3500 rpm depending on motor poles and regional line frequency, or by a variable frequency drive for adjustable speed) interacts directly with required displacement:

$$D = \frac{Q_{required}}{N \times \eta_v}$$

A higher shaft speed allows a smaller-displacement (and often smaller, lower-cost) pump to achieve the same required flow, but very high pump speeds can introduce cavitation risk (since less time is available for each displacement chamber to fill during the suction stroke) and increased wear/noise, requiring a design trade-off against manufacturer-rated maximum speed limits.

#### Prime Mover (Motor) Power Sizing

Required input power to drive the pump is calculated from the hydraulic power output divided by overall pump efficiency:

$$P_{input} = \frac{Q \times P_{system}}{\eta_{overall}} \times K$$

Where $K$ is a units conversion constant (e.g., converting flow in L/min and pressure in bar to kW requires the appropriate constant). The prime mover (electric motor or engine) must be sized to deliver at least this input power at the required speed, with an additional margin for starting torque, duty cycle, and efficiency losses in any intermediate coupling.

**Example**

A system requires 60 L/min of flow at 180 bar to meet actuator speed and force requirements. Referencing a candidate pump's performance curve, overall efficiency at 180 bar is 88%. Required input power:

$$P_{input} = \frac{60 \, \text{L/min} \times 180 \, \text{bar}}{0.88 \times 600} \approx 20.5 \text{ kW}$$

(using the common approximate conversion constant of 600 for L/min × bar to kW at unity efficiency). A standard electric motor size would then be selected at or above this calculated requirement — typically rounding up to the next standard motor frame size available (e.g., 22 kW) rather than a precisely matched non-standard size, and accounting for any additional starting torque or duty cycle considerations specific to the application. [Inference — the exact conversion constant and rounding practice can vary by regional standard and unit convention; verify against the specific engineering reference or motor manufacturer data being used for final sizing.]

**Key Points**

- Motor/prime mover sizing must account for actual (not theoretical) pump efficiency at the intended operating pressure, since undersizing based on theoretical flow-pressure product without an efficiency correction will undersize the prime mover.
- Standard motor frame sizes are typically discrete, not continuous, so final selection usually rounds up to the nearest available standard size above the calculated requirement.
- Starting torque requirements (particularly for fixed displacement pumps starting under load, or piston pumps with unfavorable low-pressure/low-speed torque characteristics) should be checked against the motor's starting torque capability, not just running power.

### Step 4: Verify Inlet (Suction) Conditions

Pump inlet conditions are a frequently underestimated sizing factor, since inadequate suction-side design causes cavitation regardless of how correctly the pump's displacement and pressure rating were otherwise selected.

- **Suction line sizing**: Inlet piping must be sized generously (typically larger diameter than discharge piping) to minimize suction-side pressure drop and velocity, since pumps are far more sensitive to suction restriction than discharge restriction.
- **Maximum suction lift**: If the pump is mounted above the reservoir fluid level, verify the pump manufacturer's maximum allowable suction lift is not exceeded, particularly accounting for cold-start fluid viscosity, which is far less forgiving of suction restriction than warm operating viscosity.
- **NPSH-equivalent margin**: While hydraulic pumps do not always use net positive suction head (NPSH) terminology as formally as centrifugal pumps, an equivalent principle applies — available suction pressure at the pump inlet must exceed the pump's minimum required inlet pressure across the full range of operating conditions, including cold startup and maximum-viscosity fluid.

**Key Points**

- Suction-side design should be verified against worst-case conditions (coldest expected startup temperature, maximum specified fluid viscosity, lowest reservoir fluid level), not typical steady-state warm operating conditions alone.
- A pump correctly sized for discharge flow and pressure can still fail prematurely from cavitation if suction-side conditions were not verified with equal rigor.

### Step 5: Reservoir and Thermal Sizing Cross-Check

Pump selection should be cross-checked against reservoir sizing (to ensure adequate fluid volume and residence time for air release and heat dissipation) and system thermal balance (to confirm the selected pump's efficiency losses, converted to heat, do not exceed the system's heat dissipation capacity at sustained duty cycle) — since a pump that meets flow and pressure requirements in isolation can still cause system-level problems if these secondary factors are not verified.

```mermaid
flowchart TD
    A[Pump Selected for Flow/Pressure] --> B[Calculate Heat Generated: Input Power x (1 - Overall Efficiency)]
    B --> C{System Heat Dissipation Capacity Sufficient?}
    C -->|Yes| D[Selection Confirmed]
    C -->|No| E[Add Heat Exchanger or Increase Reservoir Size]
```

### Summary Selection Checklist

**Key Points**

- Calculate required flow and pressure from actual actuator demand, including simultaneous multi-actuator peak demand where applicable.
- Select pump architecture (fixed vs. variable; gear, vane, or piston) based on demand profile, pressure requirement, budget, noise, and realistic contamination control capability.
- Size displacement against available/selected drive speed, respecting manufacturer maximum speed limits.
- Size the prime mover using actual (not theoretical) efficiency at the intended operating pressure, rounding to standard available motor sizes and verifying starting torque.
- Verify suction-side conditions against worst-case (cold start, maximum viscosity, minimum reservoir level) scenarios, not typical operating conditions alone.
- Cross-check the selection against reservoir volume and system thermal balance before finalizing.

### Related Topics

- Pump performance curves and volumetric efficiency
- Fixed versus variable displacement pumps
- Pump cavitation causes and prevention
- Reservoir design and sizing
- System heat generation and cooling requirements
- Electric motor selection for hydraulic power units