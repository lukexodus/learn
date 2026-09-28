## ISO 1219 Graphical Symbols

### Overview

ISO 1219 is the international standard governing graphical symbols and circuit diagrams for fluid power systems and general-purpose systems. It is published in two parts: ISO 1219-1, which defines the graphical symbols themselves, and ISO 1219-2, which specifies conventions for circuit diagram construction and component identification. The standard provides a universal symbolic language enabling hydraulic and pneumatic circuits to be documented and interpreted consistently across manufacturers, countries, and industries, independent of any specific vendor's product line.

### Standard Structure

**Key Points**

- **ISO 1219-1**: Defines individual graphical symbols for pumps, motors, cylinders, valves, conditioning equipment, and accessories.
- **ISO 1219-2**: Defines circuit diagram rules — line types, component numbering, port labeling conventions, and layout practices for assembling symbols into complete, readable schematics.
- Symbols are designed to represent component *function*, not physical construction or internal geometry — a directional control valve symbol communicates flow paths and actuation method without depicting the valve's actual spool shape or housing.

### Basic Line Conventions

**Key Points**

- **Solid line**: Main working line (pressure and return flow paths carrying primary system flow).
- **Dashed line**: Pilot, control, or drain line (carries no primary working flow, used for pilot pressure signals or case drain).
- **Dotted line**: Enclosure boundary, indicating a group of components contained within a single assembly (e.g., a valve manifold or power unit envelope).
- **Long-dash/short-dash (center) line**: Mechanical connection (shaft coupling, mechanical linkage between components).
- **Line crossing without a dot**: Lines pass without connection.
- **Line crossing with a dot**: Lines are electrically or hydraulically connected (a junction).

### Basic Component Symbols

**Fixed-Displacement Pump / Motor**

A circle with a single solid triangle indicates flow direction; the triangle points outward from the circle for a pump (flow leaving the component) and inward for a motor (flow entering to drive rotation).



```
   ___
  /   \
|  ▶  |     (svg_diagram) Fixed pump — outward triangle
  \___/
```

**Variable-Displacement Pump / Motor**

The same circle-and-triangle symbol with a diagonal arrow drawn across it at 45°, indicating the displacement (and therefore flow or torque) can be adjusted.

**Cylinders**

A rectangle with a smaller rectangle (piston) and a line (rod) extending from one end represents a cylinder. Single-acting cylinders show porting on only one side; double-acting cylinders show porting on both sides of the piston.

### Directional Control Valve (DCV) Symbols

Directional control valves are represented as a series of adjoining squares (envelopes), one square per switching position of the valve. Arrows within each envelope indicate flow path direction for that position; a blocked port is shown as a perpendicular line (T-shape) terminating the flow path within the envelope.

**Key Points**

- A **2-position, 2-way valve** is drawn with two squares, each showing the flow condition (open or blocked) for that position.
- A **4-way, 3-position valve** (common for double-acting cylinder control) is drawn with three squares: the two outer squares show the crossed and parallel flow paths for each energized position, and the center square shows the center (neutral) condition — commonly open-center, closed-center, tandem-center, or float-center configurations, each drawn with distinct internal flow arrows or blocked-port symbols.
- Port connections are drawn as lines entering the envelope from outside, positioned to align with the neutral (at-rest, or de-energized) position square.
- Actuation method (solenoid, manual lever, pilot pressure, spring return, detent) is symbolized at the ends of the valve envelope stack using standardized actuator symbols.

### Actuation Symbols

**Key Points**

- **Solenoid**: A diagonal-line rectangle or a labeled box, typically shown adjacent to the valve envelope with a connecting line.
- **Spring return**: A zig-zag line symbol, indicating the valve is spring-biased to a default position.
- **Manual lever**: A line with a perpendicular handle mark.
- **Pilot-operated (hydraulic or pneumatic pilot)**: A small rectangle with an internal flow-path line connected to a pilot supply line.
- **Push-button**: A circle atop a short vertical stem.
- **Detent**: A series of small notches, indicating the valve mechanically latches in each position until repositioned.

### Pressure and Flow Control Valve Symbols

**Key Points**

- **Relief valve**: A square envelope with an internal arrow showing flow diverted to tank when pilot pressure (sensed via a dashed line from the inlet) exceeds a spring-set threshold, symbolized by an adjustable spring arrow.
- **Pressure-reducing valve**: Similar square envelope, normally open, that closes as downstream pressure rises, symbolized with the pilot sensing line taken from the downstream (outlet) side.
- **Flow control valve (non-compensated)**: A line through a variable restriction symbol (an arrow crossing the flow line at an angle).
- **Pressure-compensated flow control valve**: The variable restriction symbol combined with a compensating spool envelope that maintains constant pressure drop across the orifice regardless of upstream/downstream pressure variation.
- **Check valve**: A ball-and-seat symbol (circle against a triangular seat) permitting flow in one direction only; a pilot-operated check valve adds a dashed pilot line and a small piston symbol enabling reverse flow when piloted open.

### Conditioning and Accessory Symbols

**Key Points**

- **Filter/strainer**: A square with an internal dashed diagonal line.
- **Heat exchanger (cooler)**: A square with internal zig-zag lines and arrows indicating heat transfer direction.
- **Reservoir (vented)**: An open-top rectangle (three-sided box), with return lines shown terminating above or below the fluid line depending on whether the return is above or below fluid level.
- **Reservoir (pressurized)**: A fully closed rectangle.
- **Accumulator**: A circle or oval divided by a line, often with a small triangle or gas symbol indicating the gas-charged side (for gas-loaded types).
- **Pressure gauge**: A circle with an internal needle/pointer symbol.
- **Pressure switch**: A circle with an internal switch-contact symbol.

### Example: Simple Double-Acting Cylinder Circuit



```
===MERMAID_DIAGRAM===
flowchart LR
    RES[Reservoir] --> PUMP[Fixed Displacement Pump]
    PUMP --> RV[Relief Valve to Tank]
    PUMP --> DCV[4-Way 3-Position DCV - Solenoid A / Spring / Solenoid B]
    DCV -->|Position A| CYLCAP[Cylinder Cap End]
    DCV -->|Position B| CYLROD[Cylinder Rod End]
    DCV -->|Center Position| RES
    CYLCAP --> CYL[Double-Acting Cylinder]
    CYLROD --> CYL
    CYL --> DCV
    RV --> RES
```

[Inference] This flowchart is a functional representation of circuit logic for documentation clarity; the actual ISO 1219 schematic would render each component using its standardized graphical symbol rather than labeled boxes, and arrows would represent physical hydraulic lines rather than generic flowchart connectors.

### Circuit Diagram Conventions (ISO 1219-2)

**Key Points**

- **Component identification**: Each component is assigned a reference designation (e.g., a letter prefix indicating component type plus a sequential number, such as valve "1V1" or pump "1P1"), cross-referenced to a bill of materials or parts list.
- **Port labeling**: Standardized port letters are used across valve types — commonly P (pressure supply), T or R (tank/return), A and B (working ports to actuator), X and Y (pilot ports), and L (case drain leakage).
- **Diagram layout**: Components are conventionally arranged with the power source (pump/reservoir) at the bottom, working lines flowing upward, and actuators (cylinders/motors) at the top, though this convention varies by regional practice and drawing standard.
- **Component condition shown**: Valves are drawn in their normal, de-energized, at-rest condition (springs relaxed, solenoids de-energized) unless otherwise noted.

### ISO 1219 vs. Other Regional Standards

**Key Points**

- **ANSI/ISO comparability**: The American National Standards Institute symbol set (historically ANSI Y32.10, now largely harmonized with ISO 1219 through joint standardization efforts) uses closely aligned but not always identical conventions; some legacy American schematics predate this harmonization and use older symbol variants.
- **JIC (Joint Industrial Council)**: An older American symbol convention still occasionally referenced in legacy industrial documentation, largely superseded by ISO/ANSI harmonized symbols in current practice.
- [Unverified] The degree of current divergence between region-specific national standards and ISO 1219 varies by country and industry sector; engineers working across international supply chains should verify which specific standard revision a given schematic or specification references.

### Practical Application Guidelines

**Key Points**

- Always draw valve symbols in their de-energized/at-rest state to avoid ambiguity about default system behavior on power loss.
- Label all working ports (P, T, A, B, etc.) directly on the symbol or with a clear reference table, particularly for multi-valve stacks or manifolds.
- Maintain consistent line weight and type throughout a drawing set — mixing working-line and pilot-line conventions inconsistently is a common source of schematic misinterpretation in the field.
- Cross-reference every symbol's reference designation to a bill of materials listing manufacturer part number, so the schematic remains actionable for maintenance and procurement.

### Conclusion

ISO 1219 provides the standardized symbolic vocabulary that makes fluid power schematics interpretable across manufacturers, disciplines, and borders. Mastery of its symbol set — pumps, motors, valves, actuators, and conditioning equipment — combined with the circuit diagram conventions in ISO 1219-2, is foundational for reading, troubleshooting, and designing hydraulic and pneumatic systems from a schematic alone, without reference to any single vendor's proprietary documentation style.

**Related Topics**

- Directional control valve center configurations (open, closed, tandem, float)
- Hydraulic circuit design: meter-in, meter-out, and bleed-off flow control
- Component reference designation and bill of materials cross-referencing
- Pneumatic-specific symbol variants (air preparation units, silencers, exhaust symbols)
- Reading and troubleshooting circuits from schematics
- CAD/schematic software conventions for fluid power documentation