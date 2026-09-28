## Pneumatic Cylinders: Single and Double Acting

### Overview

A pneumatic cylinder is the linear actuator of a compressed-air system, converting air pressure and flow into linear mechanical force and motion through a piston moving within a sealed cylindrical bore — architecturally similar to a hydraulic cylinder but designed around compressed air's lower operating pressure, compressibility, and direct-to-atmosphere exhaust characteristics established under compressed air properties and principles. As with hydraulic cylinders, the fundamental single-acting versus double-acting distinction governs construction, circuit requirements, and application suitability.

### Basic Construction

**Key Points**

- A pneumatic cylinder consists of a **barrel** (typically aluminum, given the lower pressure requirements compared to hydraulic barrels, though steel and other materials are used for specific application demands), a **piston** with sealing elements dividing the bore into two chambers, a **rod** transmitting output force/motion, **end caps** housing port connections and rod bushings/seals, and a **rod wiper/scraper seal** that excludes environmental contamination from the rod surface as it retracts into the cylinder
- Force output follows $F = P \times A$, the same fundamental pressure-area relationship established under fluid power principles, but at pneumatic pressure levels (typically 80-150 psi as discussed under compressed air properties) rather than hydraulic pressure levels, meaning pneumatic cylinders generally require proportionally larger bore diameter than a hydraulic cylinder to achieve an equivalent force output
- Unlike hydraulic cylinders, pneumatic cylinder exhaust air is vented directly to atmosphere (through the directional control valve's exhaust port, commonly fitted with a muffler/silencer to reduce noise) rather than returned through a closed circuit, a direct consequence of the open-system architecture discussed under pneumatic system architecture

### Single-Acting Cylinders

**Key Points**

- Compressed air is applied to only one side of the piston (typically extending the rod), with retraction accomplished by an external force — most commonly an internal return spring, though gravity or an external mechanical force can serve this role in some applications, paralleling the single-acting hydraulic cylinder configurations covered previously
- **Spring-return single-acting cylinders** are the most common single-acting pneumatic configuration: a compression spring (housed within the cylinder, on the non-pressurized side of the piston) stores energy during the pressure-driven extend stroke and returns the piston/rod on retraction once air pressure is released and exhausted
- Single-acting cylinders require only one air line/port and a simpler valve (often a 3-way directional valve, needing only to apply pressure or vent the single working port to exhaust) compared to double-acting designs, offering cost, simplicity, and reduced air consumption advantages, and are inherently fail-safe in a specific sense: loss of air supply results in the spring returning the actuator to its de-energized (typically retracted) position, a behavior sometimes deliberately exploited for safety-relevant applications
- Available stroke length is generally more limited in spring-return single-acting cylinders than in double-acting designs, since the return spring must fit within the cylinder housing and its compressed length constrains the achievable stroke for a given overall cylinder package size

### Double-Acting Cylinders

**Key Points**

- Compressed air can be applied to either side of the piston independently, providing powered force and controlled motion in both extend and retract directions, requiring two ports and a directional control valve capable of routing supply pressure to either port while exhausting the opposite port to atmosphere — the dominant pneumatic cylinder configuration for general industrial applications given its greater flexibility
- As with hydraulic double-acting cylinders, the effective piston area differs between extend (full bore area) and retract (bore area minus rod cross-sectional area) strokes, meaning retract force and speed characteristics differ from extend at the same supply pressure and flow, though this asymmetry is generally less operationally significant in pneumatic applications than in high-force hydraulic applications given the comparatively lower absolute force magnitudes typically involved
- **Through-rod (double rod-end) double-acting cylinders**: a variant with a rod extending from both ends, providing equal effective area (and thus symmetric force/speed) in both directions, useful where symmetric performance or a convenient through-rod mechanical linkage benefits the application design, paralleling the equivalent hydraulic cylinder variant

### Cushioning

**Key Points**

- Pneumatic cylinders very commonly incorporate end-of-stroke cushioning, arguably even more important than in hydraulic applications given that pneumatic cylinders often operate at higher speed (compressed air's low viscosity and the typically lighter loads involved allow faster cycling) and the compressed air's inherent "springiness" can otherwise contribute to a harsh, high-impact end-of-stroke condition without adequate deceleration
- Cushioning is typically implemented via an adjustable cushion needle valve that restricts exhaust air flow as a cushion piston/collar enters a reduced-clearance bore section near the end of stroke, progressively decelerating the piston before mechanical end-cap contact, with the cushioning intensity independently adjustable for each end of stroke via external adjustment screws in most industrial cylinder designs
- **External shock absorbers**: for applications with very high speed or mass requiring more deceleration capacity than internal cushioning alone can provide, external hydraulic shock absorbers (small self-contained units, despite being hydraulic internally, commonly used to decelerate pneumatic cylinder loads) are mounted to absorb the final portion of kinetic energy before end-of-stroke impact

### Comparison Summary

| Characteristic | Single-Acting | Double-Acting |
| --- | --- | --- |
| Powered directions | One (typically extend) | Both (extend and retract) |
| Retraction mechanism | Spring (most common) or gravity/external force | Compressed air |
| Ports required | One | Two |
| Air consumption | Lower | Higher |
| Fail-safe behavior on air loss | Spring returns to default position | No inherent fail-safe position (position holds only if valve traps air, subject to leakage) |
| Achievable stroke length | Generally limited by spring package | Generally longer strokes practical |
| Typical applications | Clamping, ejecting, simple safety-relevant actuation | General industrial actuation, robotics, material handling |

### System Architecture (Double-Acting Cylinder Circuit)

```mermaid
flowchart LR
    A[Compressed Air Supply] --> B[Point-of-Use FRL Unit]
    B --> C[Directional Control Valve]
    C -->|Port A: extend| D[Cylinder Cap-End]
    C -->|Port B: retract| E[Cylinder Rod-End]
    D --> F[Piston + Rod Assembly]
    E --> F
    F --> G[Load]
    C --> H[Exhaust Port A]
    C --> I[Exhaust Port B]
    H --> J[Muffler/Silencer]
    I --> J
    K[Cushioning: adjustable needle valve] -.decelerates near end of stroke.-> D
    K -.decelerates near end of stroke.-> E
```

- **Speed control via exhaust throttling**: pneumatic cylinder speed is very commonly controlled using flow control valves placed to throttle exhaust air (meter-out configuration, directly analogous to the meter-out approach discussed under hydraulic flow control valves), generally preferred over throttling supply air (meter-in) for pneumatic applications because the compressibility of trapped, throttled exhaust air on the "resisting" side provides smoother, more controllable deceleration behavior than attempting to meter the incoming (and expanding) supply-side air
- **Mounting styles**: pneumatic cylinders share the same general mounting style categories as hydraulic cylinders (clevis, trunnion, flange, foot mount, tie-rod), selected based on the required load path and any angular motion accommodation needed as the connected load moves through its range

### Applications

**Single-Acting**

- Clamping and workholding fixtures where spring return to an open/released position provides an inherent safety default
- Simple ejector and stamping mechanisms
- Safety-relevant actuators where loss of air supply should default to a specific safe position (spring-return achieving this without additional valve logic)

**Double-Acting**

- General industrial automation: pick-and-place mechanisms, indexing tables, general material handling
- Robotic end-effector actuation (grippers, though many gripper mechanisms use specialized dual-cylinder or rack-and-pinion rotary configurations)
- Assembly line workpiece positioning, clamping, and transfer mechanisms
- Packaging machinery requiring rapid, repeated cyclic actuation

### Design Considerations

- **Speed and cycle rate**: pneumatic cylinders are commonly operated at high cycle rates given compressed air's low viscosity and generally lighter application loads compared to hydraulic use cases; cylinder and valve sizing should account for the required cycle rate's air consumption to ensure the supply system (compressor, receiver, distribution) can sustain the demand without excessive pressure drop during peak-demand cycling
- **Bore sizing against available supply pressure**: since pneumatic system pressure is comparatively low and often subject to some fluctuation (per compressed air properties and principles), cylinder bore sizing should include margin against the minimum expected supply pressure rather than nominal pressure to ensure adequate force is available under all supply conditions
- **Lubrication requirements**: some pneumatic cylinder seal materials require ongoing lubrication (introduced via a lubricator in the point-of-use FRL unit, or by pre-lubricated "lube-free" seal materials designed to operate without added lubrication) — mismatching a lubricated-design cylinder with an unlubricated air supply (or vice versa, introducing oil mist into a system designed to remain oil-free) can lead to accelerated seal wear or contamination of downstream equipment, making this compatibility an important specification check
- **Environmental sealing and rod protection**: applications in dusty, wet, or otherwise contaminated environments benefit from additional rod boots or enhanced wiper seal designs to protect the rod surface and internal seals from contamination ingress, paralleling similar considerations for hydraulic cylinder rod protection

**Related Topics**

- Compressed Air Properties and Principles
- Pneumatic Directional Control Valves
- Pneumatic Circuit Design
- Compressed Air Preparation and Conditioning (FRL Units)
- Rotary Pneumatic Actuators
- Pneumatic Grippers and End Effectors