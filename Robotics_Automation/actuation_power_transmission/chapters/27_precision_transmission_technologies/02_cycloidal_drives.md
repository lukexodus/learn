## Cycloidal Drives

### Overview

A cycloidal drive (also called a cycloidal speed reducer or cycloidal gearbox) is a mechanical reduction transmission that achieves high reduction ratios, high torsional stiffness, and high shock-load tolerance in a compact form by using an eccentrically driven lobed disc (the cycloidal disc) that rolls against a ring of fixed pins, rather than conventional meshing gear teeth. It is widely used in robotic joints, industrial gearmotors, and machine tool indexing where durability under shock loading is prioritized alongside precision.

### Core Components

1. **Input shaft with eccentric cam (eccentric bearing):** the high-speed input element, offset from the main output axis, that drives the cycloidal disc in an orbiting (not simple rotating) motion.
2. **Cycloidal disc:** a disc with a specially shaped lobed profile (a hypocycloidal or epicycloidal curve) with typically one fewer lobe than there are ring pins.
3. **Ring pins (fixed ring gear / pin ring):** a stationary ring of cylindrical pins (often each fitted with a small roller for reduced friction) that the cycloidal disc's lobes roll against.
4. **Output mechanism (output pins/rollers or output disc):** a set of pins passing through oversized holes in the cycloidal disc, which transfers only the disc's slow rotational component (not its orbital component) to the output shaft.

```mermaid
graph TD
    Input["Input Shaft"] --> Ecc["Eccentric Cam/Bearing"]
    Ecc -->|orbits| Disc["Cycloidal Disc (lobed profile)"]
    Disc -->|rolls against| Ring["Fixed Ring Pins"]
    Disc -->|drives via output pins| OutPins["Output Pins/Rollers"]
    OutPins --> Output["Output Shaft"]
```

### Operating Principle

The input shaft rotates an eccentric cam, which causes the cycloidal disc to **orbit** around the center axis (its geometric center traces a small circle) while its lobed outer profile continuously rolls, without slipping, against the fixed ring pins. Because the disc has one fewer lobe than there are ring pins, each full orbit of the eccentric causes the disc itself to counter-rotate by exactly one lobe-pitch relative to the ring.

This counter-rotation is the disc's true rotational (spin) component, distinct from its orbital motion. The output pins — passing through holes in the disc that are oversized relative to the pin diameter by exactly the eccentricity amount — extract only this rotational component and transfer it to the output shaft, canceling out the orbital component.

#### Reduction Ratio Formula

$$i = \frac{N_{disc}}{N_{ring} - N_{disc}} = N_{disc}$$

where $N_{disc}$ is the number of lobes on the cycloidal disc and $N_{ring}$ is the number of ring pins, with $N_{ring} = N_{disc} + 1$ in the standard single-disc design. A disc with 39 lobes and a ring with 40 pins gives:

$$i = \frac{39}{40 - 39} = 39$$

Single-stage ratios commonly range from about 30:1 to 200:1, comparable to strain wave (harmonic) drives, though achieved through an entirely different kinematic principle (rolling contact and orbital cancellation rather than elastic deformation).

### Key Points

- Because the cycloidal disc profile provides theoretical rolling contact across many pins simultaneously (commonly on the order of 30–50% of all ring pins engaged at any instant, depending on design), load is distributed across many contact points, giving cycloidal drives very high torque density and shock-load tolerance.
- Torsional stiffness is generally higher than strain wave (harmonic) drives of comparable size, since there is no reliance on elastic deformation of a thin flexible component as part of the working principle.
- Cycloidal drives are inherently rigid, robust mechanisms well suited to environments with impact loading, frequent direction reversals, or high-shock-load duty cycles (e.g., legged robot joints, heavy collaborative robot bases).
- Multiple cycloidal discs (commonly two, offset 180° in phase) are often used in a single stage to balance the eccentric orbital forces and reduce vibration.

### Balancing and Multi-Disc Design

A single cycloidal disc produces an inherently unbalanced orbital force (the eccentric mass orbiting off-axis). Production cycloidal gearboxes commonly use **two identical discs mounted 180° out of phase** on the same eccentric shaft (or on two lobes of a dual-lobe eccentric), so their orbital forces cancel, significantly reducing vibration and bearing loads. [Inference] The exact number of discs and phasing scheme is a manufacturer- and product-line-specific design choice; some compact designs use a single disc with added counterweights instead of a second disc.

### Performance Characteristics vs. Alternative Transmissions

| Property | Cycloidal | Strain Wave (Harmonic) | Planetary Gearbox |
| --- | --- | --- | --- |
| Single-stage ratio range | ~30:1–200:1 | ~30:1–320:1 | ~3:1–10:1 per stage |
| Backlash | Very low | Very low / near-zero | Low–moderate |
| Torsional stiffness | High | Moderate | High |
| Shock load tolerance | Very high | Lower (flexspline fatigue risk) | High |
| Weight/size for given ratio | Moderate–high | Low (very compact) | Moderate |
| Efficiency (typical) | Moderate (rolling + pin friction losses) | Moderate | High |
| Typical applications | Legged robots, heavy-duty joints, machine tool indexing | Robot arms, precision positioning, aerospace | General industrial power transmission |

### Failure Modes and Design Considerations

- **Ring pin and roller wear:** repeated rolling contact at the pin-disc interface is the primary long-term wear surface; roller-equipped pins reduce friction and wear compared to bare fixed pins.
- **Output pin/hole wear:** the oversized-hole output-pin interface undergoes cyclic contact loading each revolution and is a common wear-monitoring point in maintenance schedules.
- **Eccentric bearing loading:** the eccentric bearing carries the full orbital reaction force continuously and is often the component with the shortest service life in the assembly.
- **Lubrication requirements:** the multiple rolling/sliding interfaces (eccentric bearing, disc-to-pin contact, output pins) generally require continuous lubrication (grease or oil bath, depending on product line); lubrication breakdown accelerates wear across all contact surfaces simultaneously. [Unverified] Specific lubrication intervals and types are manufacturer- and duty-cycle-dependent and should be taken from the applicable product manual.

### Comparison of Kinematic Principle (Cycloidal vs. Harmonic)

```mermaid
graph LR
    subgraph Cycloidal
    C1["Eccentric orbital motion"] --> C2["Disc rolls on fixed pins"] --> C3["Output pins extract spin component"]
    end
    subgraph Harmonic-Strain-Wave
    H1["Elliptical wave generator"] --> H2["Flexspline elastically deforms"] --> H3["Tooth mesh point travels around ring"]
    end
```

### Typical Applications in Actuation Systems

- Legged and humanoid robot joints, where repeated impact loading during locomotion favors cycloidal drives' shock tolerance over harmonic drives.
- Heavy industrial robot arm joints and collaborative robot bases requiring high torsional stiffness for precise, non-compliant positioning under load.
- Machine tool rotary indexing tables and CNC rotary axes.
- Winch and hoist mechanisms requiring high reduction and resistance to shock loading from sudden load engagement.

**Related Topics**

- Harmonic strain wave drive kinematic principle (elastic deformation vs. rolling contact comparison)
- Eccentric bearing design and dynamic balancing in orbital mechanisms
- Torsional stiffness measurement and reflected inertia in robotic joint gearboxes
- Planetary gear train staging for ratios exceeding a single cycloidal stage
- Lubrication regimes for rolling-contact precision gearboxes