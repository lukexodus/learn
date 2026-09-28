## Adhesive, Sealant, and Gasket Dispensing Systems

### Overview

Adhesive, sealant, and gasket dispensing end-effectors deposit a controlled bead or pattern of viscous or semi-viscous material along a programmed path, serving functions ranging from structural bonding and vibration damping to environmental sealing and in-place gasket formation. Unlike spray-based painting, dispensing typically delivers material as a continuous, positive-displacement bead rather than an atomized cloud, making bead geometry consistency — rather than atomization quality — the central process control concern.

### Material Categories and Application Functions

**Key Points**

- **Structural adhesives**: bond components with load-bearing requirements, often requiring precise bead placement and volume since inadequate coverage directly compromises joint strength
- **Sealants**: provide environmental sealing (moisture, dust, gas) along a joint or seam, where continuity of the bead (no gaps) is often more critical than precise volume control
- **Formed-in-place gaskets (FIPG)**: dispense a bead of material directly onto a mating surface that cures or cross-links in place to form a gasket, eliminating the need for a separately manufactured gasket component, common in engine and housing assembly applications
- Material viscosity varies enormously across this category — from low-viscosity sealants to highly thixotropic structural adhesives — and dispensing system design must be matched to the specific material's flow behavior

### Dispensing Technologies

#### Positive Displacement Pumps

Positive displacement dispensing uses a pump mechanism (such as a piston, gear, or progressive cavity pump) that delivers a precisely metered volume of material per unit of pump motion, largely independent of material viscosity or back-pressure variation within the pump's operating range. This makes positive displacement systems well-suited to applications requiring precise, repeatable bead volume control, particularly for structural adhesives where under- or over-application directly affects joint performance.

- **Piston pumps**: deliver material through a reciprocating piston, offering precise volumetric control and generally good performance across a range of viscosities
- **Progressive cavity pumps**: use a rotating helical rotor within a stator to move material through the pump smoothly and continuously, well-suited to abrasive-filled or shear-sensitive materials that could be damaged by more aggressive pumping mechanisms
- **Gear pumps**: use meshing gears to move material, offering continuous flow and good metering accuracy for lower-viscosity, non-abrasive materials

#### Pressure-Time (Timed Air-Pressure) Dispensing

A simpler dispensing approach applies regulated air pressure to a material reservoir for a controlled duration, extruding material through a nozzle. This method is generally lower cost and mechanically simpler than positive displacement pumping, but dispensed volume is more sensitive to variations in material viscosity, temperature, and reservoir fill level, making it less suited to applications with tight volume/bead consistency requirements.

#### Auger Valve Dispensing

An auger (screw-type) valve uses a small rotating screw within the dispensing nozzle to meter material flow, offering fine, responsive control particularly well-suited to dispensing very precise, small bead volumes or intricate dot/pattern dispensing, common in electronics assembly applications.

### Bead Geometry Control

#### Bead Width and Height (Z-Axis Coupling)

Bead cross-sectional geometry is governed by the combination of material flow rate, nozzle orifice geometry, standoff distance, and robot travel speed — analogous in principle to the film-build relationship in spray coating, but producing a discrete extruded bead rather than a distributed film.

$$V_{bead} \propto \frac{Q}{v}$$

where $V_{bead}$ is bead cross-sectional volume per unit length, $Q$ is material flow rate, and $v$ is robot travel speed. As with painting, maintaining consistent bead geometry through path corners and speed transitions requires flow rate compensation synchronized to instantaneous travel speed, since a robot decelerating without corresponding flow reduction will deposit excess material and produce a locally oversized bead.

**Key Points**

- Nozzle standoff distance and angle affect not only bead placement accuracy but also bead cross-sectional shape (a nozzle held too far from the surface can produce an inconsistent, wavering bead rather than a controlled deposit)
- For gasket-forming applications, bead height and width tolerances are often tightly specified, since an undersized bead risks inadequate sealing while an oversized bead risks squeeze-out into adjacent functional areas upon assembly clamping
- Bead start/stop control (precise triggering at path start and end points) prevents material buildup ("blobbing") at pass endpoints or gaps at pass starts, both common visible defects in dispensing applications

#### Corner and Direction-Change Compensation

Path corners and direction changes present a particular bead-consistency challenge, since robot velocity naturally decelerates through tight corners; dispensing controllers commonly implement corner-specific flow compensation (reducing flow proportionally as speed decreases) to prevent material pile-up at corners, following the same underlying principle as flow-to-speed compensation but often requiring more aggressive real-time response given the sharper velocity transitions typical at path corners compared to gentle curves.

### Nozzle Design and Tip Selection

- **Round orifice nozzles**: produce a circular bead cross-section, the most common general-purpose configuration
- **Flat/fan tip nozzles**: spread material into a wider, flatter bead, useful for surface sealing applications requiring broader coverage rather than a raised bead
- **Two-component mixing nozzles**: for two-part adhesives or sealants (requiring in-line mixing of resin and hardener/catalyst immediately before dispensing), a static mixing nozzle ensures thorough component mixing within a limited working (pot) life before the mixed material begins to cure

### Two-Component Material Systems

Many structural adhesives and some sealants are supplied as two-component systems requiring precise ratio mixing immediately before application, since premixing in bulk would result in the material curing in the supply system before use.

**Key Points**

- Two-component metering systems use separate positive displacement pumps for each component, precisely controlled to maintain the specified mix ratio (which may be far from 1:1 depending on the chemistry, sometimes on the order of 10:1 or greater)
- Mix ratio accuracy directly affects cured material properties; an incorrect ratio can result in under-cured, weakened, or otherwise off-specification material properties
- Static mixing nozzles are typically single-use or limited-life consumables, requiring integration of nozzle change or cleaning cycles into the production sequence, since a nozzle left with cured material inside will not mix correctly on subsequent use

### End-Effector Integration Considerations

#### Dispense Valve Mounting and TCP

The dispensing valve or nozzle assembly mounts to the robot wrist with the nozzle tip precisely calibrated as the TCP, similar in principle to arc welding torch TCP calibration referenced to the contact tip, since bead placement accuracy depends directly on accurate knowledge of the nozzle's actual position relative to the robot's programmed path.

#### Height/Standoff Sensing

For applications with part-to-part surface variation, some dispensing end-effectors integrate height sensing (mechanical, capacitive, or laser-based, conceptually similar to the standoff sensing used in laser cutting heads) to maintain consistent nozzle-to-surface distance despite fixturing or part variation, supporting more consistent bead geometry than a purely position-controlled path would achieve.

#### Purge and Cleaning Stations

Dispensing cells commonly integrate a purge or cleaning station the robot periodically visits to clear the nozzle of any partially cured or contaminated material, verify continued dispense flow (often via a test dispense onto a sensor or waste collection point), and, for two-component systems, manage mixing nozzle replacement.

### Integration Workflow

**Example**

A representative integration sequence for a robotic structural adhesive dispensing cell:

1. Select dispensing technology (positive displacement, pressure-time, or auger valve) based on the material's viscosity, required volume precision, and whether it is single- or two-component
2. For two-component materials, configure and calibrate the metering system's mix ratio accuracy before any production dispensing
3. Mount the dispense valve/nozzle assembly to the robot wrist and calibrate nozzle tip TCP
4. Program the dispense path with defined flow-to-speed compensation, particularly through corners, and precise start/stop trigger timing at pass boundaries
5. Integrate height/standoff sensing if part-to-part surface variation is significant
6. Configure and integrate a purge/cleaning station cycle, including mixing nozzle replacement scheduling for two-component systems
7. Conduct first-article parts with bead geometry measurement (width, height, continuity) and, for structural or sealing applications, appropriate destructive or functional testing
8. Establish ongoing bead inspection (vision-based or manual) and statistical monitoring for production quality assurance

### Diagram: Two-Component Dispensing System Architecture

```mermaid
flowchart TD
    A[Component A Reservoir] --> B[Component A Metering Pump]
    C[Component B Reservoir] --> D[Component B Metering Pump]
    B --> E[Static Mixing Nozzle]
    D --> E
    E --> F[Robot-Mounted Dispense Valve]
    F --> G[Bead Deposited Along Programmed Path]
    G --> H{Bead Geometry Within Spec?}
    H -->|No| I[Adjust Flow-to-Speed Ratio or Mix Ratio]
    I --> F
    H -->|Yes| J[Continue Production]
```

### Diagram: Bead Cross-Section and Flow-Speed Relationship (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 280">
\<style\>
.lbl { font-family: sans-serif; font-size: 12px; fill: #222; }
.title { font-family: sans-serif; font-size: 14px; fill: #111; font-weight: bold; }
.nozzle { fill: #90a4ae; stroke: #37474f; stroke-width: 2; }
.bead_good { fill: #66bb6a; stroke: #2e7d32; stroke-width: 1; }
.bead_bad { fill: #ef9a9a; stroke: #c62828; stroke-width: 1; }
.surface { fill: #cfd8dc; stroke: #607d8b; stroke-width: 1; }
\</style\>
<text x="90" y="24" class="title">Bead Consistency: Compensated vs Uncompensated (svg_diagram)</text>
<rect x="40" y="120" width="220" height="20" class="surface" />
<path d="M 60 120 Q 90 90, 120 120 Q 150 90, 180 120 Q 210 90, 240 120 Z" class="bead_good" />
<text x="60" y="160" class="lbl">Flow-compensated: uniform bead through speed changes</text>
<rect x="300" y="120" width="220" height="20" class="surface" />
<path d="M 320 120 Q 340 100, 360 120 Q 390 60, 420 120 Q 440 105, 460 120 Q 500 40, 520 120 Z" class="bead_bad" />
<text x="300" y="160" class="lbl">Uncompensated: pile-up at deceleration points</text>
</svg>

### Common Integration Pitfalls

- Selecting pressure-time dispensing for an application requiring tight bead volume consistency, underestimating its sensitivity to viscosity and temperature variation compared to positive displacement systems
- Inadequate corner flow compensation, producing visible material pile-up at path direction changes
- Mix ratio drift in two-component systems going undetected without periodic verification, risking under-cured or off-specification material properties
- Neglecting mixing nozzle replacement scheduling, allowing cured material buildup to compromise mixing quality in subsequent dispense cycles
- Treating nozzle TCP calibration casually, underestimating how directly bead placement accuracy depends on precise knowledge of actual nozzle tip position

**Conclusion**

Adhesive, sealant, and gasket dispensing systems require careful matching of dispensing technology to material viscosity and volume-precision requirements, with positive displacement pumping generally preferred where consistent, repeatable bead volume is critical. Reliable bead geometry across a production run depends on flow-to-speed compensation through path corners, precise nozzle TCP calibration, and, for two-component materials, robust mix ratio control and mixing nozzle management as integrated elements of the dispensing cell design.

**Related Topics**

- Spray gun and atomization technologies for robotic painting (flow-to-speed compensation parallel)
- Coating thickness control and overspray management
- Tool-center-point (TCP) calibration and accuracy verification
- Laser welding and cutting head integration (standoff sensing parallel)
- Cable and hose routing and strain relief (fluid line routing for dispensing systems)
- Force-controlled machining and compliant tool holders (height/standoff sensing parallels)