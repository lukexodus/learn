## Component Sizing Workflow


### Overview

Component sizing workflow describes the systematic sequence for translating load, speed, and duty cycle requirements into specific component selections — pump, motor/prime mover, valves, cylinders/motors, lines, and reservoir — for a complete fluid power system. Rather than sizing each component in isolation, an effective workflow moves through a defined order where each step's output becomes the next step's input, with cross-checks and iteration built in when a downstream requirement forces reconsideration of an earlier choice. This topic consolidates concepts from load/duty cycle analysis and power/torque calculations into a structured, end-to-end sizing sequence.

### Why Sequence Matters

Fluid power component sizing is not a simple linear lookup process — actuator selection depends on required force/speed, but pump selection depends on actuator flow/pressure requirements plus efficiency losses, and prime mover selection depends on pump input power requirements plus duty cycle thermal considerations. A component chosen too early without downstream requirements in view can force a costly redesign later; conversely, attempting to size everything simultaneously without a defined sequence risks circular reasoning and inconsistent assumptions across components.

### Overall Sizing Sequence

```mermaid
flowchart TD
    A[1. Define application requirements: force/torque, speed, stroke/travel, duty cycle] --> B[2. Select and size actuator: cylinder bore/rod or motor displacement]
    B --> C[3. Calculate actuator flow and pressure requirements per operating phase]
    C --> D[4. Select directional and control valves sized for required flow with acceptable pressure drop]
    D --> E[5. Calculate line sizing for acceptable velocity and pressure drop]
    E --> F[6. Sum pressure drops: actuator + valves + lines to determine required pump output pressure]
    F --> G[7. Determine required pump flow from actuator speed requirements plus any losses]
    G --> H[8. Select pump: fixed or variable displacement, sized for flow and pressure]
    H --> I[9. Calculate required prime mover power from pump input power requirement]
    I --> J[10. Cross-check duty cycle RMS/thermal requirement against prime mover and pump ratings]
    J --> K{All checks pass?}
    K -->|No| L[Revisit affected component - possibly larger actuator, different valve, or resized lines]
    K -->|Yes| M[11. Size reservoir based on pump flow and heat load]
    L --> C
    M --> N[12. Verify heat balance: reservoir plus any required heat exchanger against duty cycle heat generation]
    N --> O[13. Finalize filtration, instrumentation, and safety/interlock requirements]
```

### Step 1: Define Application Requirements

Before any component selection, the complete set of mechanical requirements must be established: required force or torque (including any variation through the stroke/cycle, per load and duty cycle analysis), required speed at each operating phase, total travel/stroke length, and the full duty cycle profile (cycle time, frequency, rest periods). This step also captures any constraints not purely load-driven — available installation space, ambient environment, required precision/control mode (as covered in closed-loop control topics if applicable), and any mandated component standards or customer specifications.

### Step 2: Actuator Selection and Sizing

**Cylinder Sizing**

Using the required force and available (or targeted) system pressure, calculate minimum required bore diameter:

$$A_{min} = \frac{F_{max}}{p_{system}}$$

then select the next standard bore size at or above this calculated minimum, since custom bore sizes carry cost and lead-time penalties compared to standard catalog sizes. Rod diameter selection must additionally account for buckling resistance (particularly for long-stroke cylinders under compressive load), typically evaluated via Euler's column buckling formula or a manufacturer-provided rod sizing chart rather than force/area alone. [Inference — the general principle that rod diameter selection for long-stroke/high-compressive-load cylinders requires buckling analysis beyond simple force/area sizing is a widely recognized consideration in cylinder selection practice; specific buckling calculation methodology and safety factors vary by design standard and application criticality.]

**Motor Sizing**

Using required torque and targeted system pressure, calculate minimum required displacement:

$$D_{min} = \frac{2\pi \times T_{max}}{p_{system} \times \eta_{mechanical}}$$

then verify the selected motor's speed range (given anticipated flow supply) covers the required operating speed range, since displacement and speed are inversely related for a given flow supply.

### Step 3: Actuator Flow and Pressure Requirements per Phase

For each distinct phase identified in the duty cycle profile (rapid traverse, work phase, dwell, return), calculate the specific flow and pressure requirement using the actuator's now-fixed physical dimensions (bore/rod area or motor displacement) combined with the phase's required force/speed — this produces the actual operating envelope the upstream components (valves, pump) must be capable of supplying across the full cycle, not just at a single design point.

### Step 4: Valve Selection

**Flow Capacity and Pressure Drop**

Directional and flow control valves must be sized so that their pressure drop at the required flow rate remains within an acceptable margin of the overall system pressure budget — an undersized valve (rated for lower flow than actually required) will produce excessive pressure drop, wasting energy as heat and potentially preventing the actuator from achieving required speed even if the pump can supply adequate flow.

**Valve Sizing Charts**

Most valve manufacturers publish pressure-drop-versus-flow curves for each valve size/configuration; selection should target a flow rate that keeps pressure drop within a reasonable fraction of total available system pressure (commonly a design target of limiting individual valve pressure drop to a modest percentage of total circuit pressure budget, though the specific acceptable percentage depends on the overall circuit's pressure margin and efficiency goals). [Unverified — while keeping valve-specific pressure drop to a limited percentage of overall system pressure budget is a widely applied general design practice, no single universal percentage figure applies uniformly across all applications; specific targets should be set based on the particular system's efficiency and thermal requirements.]

### Step 5: Line Sizing

Using target fluid velocity ranges (as discussed in hose selection: commonly cited rule-of-thumb ranges of roughly 0.6–1.2 m/s for suction lines and 3–6 m/s for pressure/return lines, though these figures are general industry heuristics rather than fixed universal standards), calculate minimum required internal diameter for each line segment based on that segment's flow requirement, then select the appropriate hose or tube size and pressure rating per the criteria covered in hose selection and pressure rating topics.

### Step 6: Pressure Drop Summation

Total required pump output pressure equals the actuator's required operating pressure at its most demanding phase, plus the sum of pressure drops through all valves and lines in the flow path at that operating condition:

$$p_{pump} = p_{actuator} + \sum \Delta p_{valves} + \sum \Delta p_{lines}$$

This summation should be performed for the worst-case (highest total pressure drop) operating condition within the duty cycle, since sizing based on a less demanding phase could leave the pump unable to meet requirements during the actual peak-demand phase.

### Step 7-8: Pump Flow and Selection

Required pump flow is determined by the actuator's maximum required flow (accounting for the fastest required speed phase), plus any additional flow consumed by other simultaneously operating circuit branches in a multi-actuator system. Pump type selection (fixed displacement, pressure-compensated variable displacement, load-sensing variable displacement) depends on the duty cycle's flow variability and the desired efficiency/complexity trade-off — a duty cycle with widely varying flow demand across its phases often favors variable displacement pump architecture to avoid excessive relief valve dumping (and associated heat generation) during lower-demand phases.

### Step 9: Prime Mover Sizing

As detailed in power and torque requirement calculations, required prime mover shaft power is calculated by dividing required hydraulic output power by the pump's overall efficiency, then verified against both peak power capability and duty-cycle RMS/thermal requirements.

### Step 10: Duty Cycle Cross-Check

Before finalizing pump and prime mover selection, the RMS-equivalent load across the full duty cycle (as detailed in load and duty cycle analysis) must be checked against each component's continuous/thermal rating — a component that satisfies peak requirements may still fail this check if the duty cycle involves frequent or prolonged high-demand phases.

### Step 11-12: Reservoir and Thermal Management

Reservoir sizing (per reservoir design and sizing) and heat exchanger sizing (per heat exchangers: air-cooled and water-cooled) both depend directly on the duty-cycle-derived heat generation estimate, closing the loop back to the original duty cycle analysis that began the sizing sequence.

### Step 13: Filtration, Instrumentation, and Safety Finalization

Once core power transmission components are sized, remaining system elements are finalized: filtration level (particularly critical if proportional or servo valves are used, per those topics' contamination sensitivity discussions), pressure/flow instrumentation placement (per pressure gauges, sensors, and switches), and safety interlocks/relief protection appropriate to the application's risk profile.

### Iteration and Cross-Checks

```mermaid
flowchart LR
    A[Actuator sizing] -->|flow/pressure requirement| B[Valve sizing]
    B -->|pressure drop feedback| A
    B -->|total pressure drop| C[Pump sizing]
    C -->|input power requirement| D[Prime mover sizing]
    D -->|duty cycle thermal check| C
    C -->|flow and heat generation| E[Reservoir/cooling sizing]
    E -->|thermal capacity feedback| D
```

Sizing workflows are rarely perfectly linear in practice — a valve pressure drop calculation might reveal that the initially selected actuator bore size results in excessive system pressure, prompting a return to Step 2 with a larger bore; or a duty cycle thermal check might reveal the initially selected pump/prime mover combination is inadequate, prompting reconsideration of pump type (e.g., switching to variable displacement to reduce RMS heat load) rather than simply oversizing the prime mover. [Inference — this iterative, non-strictly-linear nature of real-world component sizing workflows is a widely recognized characteristic of engineering design processes generally, including fluid power system design specifically.]

### Component Sizing Workflow Overview (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Fluid Power Component Sizing Sequence (svg_diagram)</text>

<rect x="30" y="60" width="100" height="50" fill="#e8f4fc" stroke="#333" stroke-width="2" />
<text x="80" y="88" text-anchor="middle" font-size="10" fill="#333">Requirements</text>
<path d="M 130 85 L 170 85" stroke="#333" stroke-width="2" />
<rect x="170" y="60" width="100" height="50" fill="#f5eadd" stroke="#333" stroke-width="2" />
<text x="220" y="88" text-anchor="middle" font-size="10" fill="#333">Actuator</text>
<path d="M 270 85 L 310 85" stroke="#333" stroke-width="2" />
<rect x="310" y="60" width="100" height="50" fill="#dfeee0" stroke="#333" stroke-width="2" />
<text x="360" y="88" text-anchor="middle" font-size="10" fill="#333">Valves/Lines</text>
<path d="M 410 85 L 450 85" stroke="#333" stroke-width="2" />
<rect x="450" y="60" width="100" height="50" fill="#f0e0e0" stroke="#333" stroke-width="2" />
<text x="500" y="88" text-anchor="middle" font-size="10" fill="#333">Pump</text>
<path d="M 550 85 L 590 85" stroke="#333" stroke-width="2" />
<rect x="590" y="60" width="60" height="50" fill="#eaeaea" stroke="#333" stroke-width="2" />
<text x="620" y="88" text-anchor="middle" font-size="10" fill="#333">Prime</text>
<text x="620" y="100" text-anchor="middle" font-size="9" fill="#333">mover</text>

<path d="M 500 110 L 500 180" stroke="#333" stroke-width="2" />
<rect x="440" y="180" width="120" height="50" fill="#cfe3f0" stroke="#333" stroke-width="2" />
<text x="500" y="208" text-anchor="middle" font-size="10" fill="#333">Reservoir/</text>
<text x="500" y="220" text-anchor="middle" font-size="10" fill="#333">cooling</text>

<path d="M 360 110 L 360 140 L 220 140 L 220 110" stroke="#c0392b" stroke-width="1.5" fill="none" stroke-dasharray="4,3" />
<text x="290" y="155" text-anchor="middle" font-size="9" fill="#c0392b">Feedback: revise actuator if pressure budget exceeded</text>

<text x="340" y="280" text-anchor="middle" font-size="10" fill="#333">Each stage's output feeds the next; failed cross-checks loop back to an earlier stage</text>

</svg>

### Common Workflow Pitfalls

- **Sizing components independently without cross-checking**: selecting a pump and prime mover based on a rough estimate rather than the actual actuator-derived flow/pressure requirement, resulting in mismatch discovered only during commissioning
- **Skipping the duty cycle thermal cross-check**: sizing purely to peak power without verifying RMS/thermal adequacy, leading to premature overheating in service despite seemingly adequate peak-rated components
- **Sizing lines and valves as an afterthought**: treating line/valve pressure drop as negligible rather than calculating it explicitly, leading to underestimated required pump pressure and underperforming actual actuator speed
- **Ignoring buckling/mechanical constraints in cylinder rod sizing**: sizing rod diameter purely by force/area calculation without checking compressive buckling resistance for long-stroke applications under compressive load

### Key Points

- Component sizing follows a defined sequence — actuator, then valves/lines, then pump, then prime mover, then reservoir/cooling — because each stage's output determines the next stage's input requirement.
- Peak and RMS/thermal duty cycle checks must both be satisfied; a component sized to one criterion may still fail the other.
- Real sizing workflows are iterative: a downstream finding (e.g., excessive pressure drop or inadequate thermal margin) often requires revisiting an earlier component choice.
- Pressure drop through valves and lines must be explicitly calculated and summed into the required pump output pressure, not assumed negligible.
- Reservoir and cooling sizing close the loop back to the duty-cycle-derived heat generation estimate that initiated the overall sizing process.

**Related Topics**

- Load and duty cycle analysis (the foundational input to this workflow)
- Power and torque requirement calculations (equations used within actuator and pump sizing steps)
- Reservoir design and sizing / Heat exchangers: air cooled and water cooled (thermal management closing the sizing loop)
- Hose selection, pressure rating, and bend radius (line sizing step detail)
- Pump types and selection criteria (fixed vs. variable displacement trade-offs)