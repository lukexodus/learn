## Positive Displacement Versus Dynamic Compressors


### Overview

Air compressors, the prime movers that generate compressed air for pneumatic systems, fall into two fundamentally different families based on their compression mechanism: positive displacement compressors, which trap and mechanically reduce the volume of a fixed quantity of air, and dynamic compressors, which impart kinetic energy to a continuous air stream through high-speed rotating elements and then convert that kinetic energy into pressure. This fundamental distinction drives virtually every downstream difference in performance characteristic, application suitability, and operating behavior between the two families.

### Positive Displacement Compressors

#### Operating Principle

A positive displacement compressor traps a fixed volume of air within an enclosed space and then mechanically reduces that space, forcing the trapped air into a smaller volume and thereby raising its pressure, following the same fundamental gas law relationship ($PV = \text{constant}$ at fixed temperature) that governs compression behavior generally. This trap-and-reduce cycle repeats continuously as the compressor operates.

```mermaid
flowchart LR
    A[Air Drawn Into Enclosed Chamber] --> B[Chamber Volume Mechanically Reduced]
    B --> C[Trapped Air Compressed to Higher Pressure]
    C --> D[Compressed Air Discharged]
    D --> A
```

#### Common Positive Displacement Types

- **Reciprocating (piston) compressors**: A piston moves within a cylinder, drawing air in through an inlet valve on the downstroke and compressing/discharging it through an outlet valve on the upstroke; available in single-stage and multi-stage configurations.
- **Rotary screw compressors**: Two meshing helical rotors (male and female) trap air in the space between the rotor lobes and the housing, progressively reducing this trapped volume as the rotors turn and the meshing point advances along the rotor length; available in oil-injected (lubricated) and oil-free configurations.
- **Rotary vane compressors**: Sliding vanes in a rotor, similar in principle to a vane pump, trap and compress air as the rotor turns within an eccentric housing.
- **Scroll compressors**: An orbiting scroll element meshes with a fixed scroll, progressively trapping and compressing air pockets as the orbiting motion moves the trapped volume toward the center; common in smaller oil-free applications.

#### Characteristic Performance Behavior

Positive displacement compressors deliver a relatively constant volume of air per cycle/revolution largely independent of discharge pressure (within their design operating range), meaning their flow output curve versus pressure is comparatively flat. Output flow is primarily varied by changing speed (rpm) or, in some designs, by unloading mechanisms (e.g., inlet valve modulation on screw compressors, or unloading specific cylinders on multi-cylinder reciprocating units).

**Key Points**

- Positive displacement compressors are well suited to applications requiring stable flow across a range of discharge pressures, since flow output does not collapse as pressure rises within the design range.
- Reciprocating compressors are common for smaller capacity and intermittent-duty applications (workshops, small industrial), while rotary screw compressors dominate continuous-duty medium-to-large industrial compressed air supply due to their smoother output, lower vibration, and better duty-cycle tolerance.
- Multi-staging (compressing air through two or more sequential compression stages with intercooling between stages) is common in higher-pressure positive displacement applications, improving efficiency by keeping each stage's compression ratio, and resulting discharge temperature, more moderate than a single-stage compression to the same final pressure would produce.

### Dynamic Compressors

#### Operating Principle

A dynamic compressor accelerates a continuous stream of air to high velocity using a rapidly rotating impeller, then decelerates this high-velocity airflow through a diffuser section, converting the air's kinetic energy into static pressure. Unlike positive displacement compression, no air is ever mechanically trapped in an enclosed, shrinking volume — compression occurs through continuous fluid dynamic energy conversion.

```mermaid
flowchart LR
    A[Continuous Air Stream Enters] --> B[Rotating Impeller Accelerates Air to High Velocity]
    B --> C[Diffuser Section: Velocity Converted to Pressure]
    C --> D[Compressed Air Discharged Continuously]
```

#### Common Dynamic Compressor Types

- **Centrifugal compressors**: Air enters axially at the impeller center (eye) and is flung radially outward by impeller rotation, gaining velocity, which is then converted to pressure in a surrounding volute/diffuser; commonly multi-staged for higher pressure ratios, with intercooling between stages.
- **Axial compressors**: Air flows parallel to the rotating shaft through alternating rows of rotating (rotor) and stationary (stator) airfoil blades, with each stage incrementally raising pressure; common in very high-flow applications such as large industrial processes and gas turbine compressor sections, less common in general industrial compressed air supply compared to centrifugal designs.

#### Characteristic Performance Behavior

Dynamic compressors exhibit a fundamentally different flow-pressure relationship than positive displacement types: flow output varies significantly and continuously with discharge pressure, following a characteristic performance curve where flow decreases as discharge pressure (backpressure) increases at a given rotational speed. This relationship introduces a critical operational constraint unique to dynamic compressors: **surge**.

##### Surge

If discharge pressure rises (or downstream flow demand drops) beyond the point the compressor's characteristic curve can sustain forward flow at that speed, flow can momentarily reverse, causing a violent, cyclical flow instability (surge) that produces severe vibration, noise, and potential mechanical damage if not prevented by control systems (anti-surge valves, recirculation/blow-off control) that maintain minimum flow above the surge line.

```mermaid
flowchart TD
    A[Dynamic Compressor Operating Point] --> B{Flow vs. Surge Line}
    B -->|Flow Above Surge Line| C[Stable Operation]
    B -->|Flow Approaches/Crosses Surge Line| D[Surge: Flow Instability, Vibration, Potential Damage]
    D --> E[Anti-Surge Control: Recirculation/Blow-Off Valve Opens]
    E --> F[Flow Restored Above Surge Line]
```

**Key Points**

- Dynamic compressors require minimum flow to remain above their surge line at all times; this makes them poorly suited to applications with highly variable or intermittent demand unless equipped with robust anti-surge control systems.
- Dynamic compressors excel in applications requiring very high, continuous flow at relatively stable discharge pressure — large industrial processes, certain large-scale plant air supply systems — where their high flow capacity per unit size becomes advantageous.
- Because dynamic compressors have no close-tolerance mechanical trapping elements analogous to positive displacement pistons or rotors, they are inherently oil-free in the compression path, which can be advantageous for high-purity air requirements, though this depends on specific bearing and seal design.

### Comparative Summary

| Characteristic | Positive Displacement | Dynamic |
| --- | --- | --- |
| Compression mechanism | Mechanical trapping and volume reduction | Kinetic energy imparted, then converted to pressure |
| Flow vs. pressure relationship | Relatively flat/stable across pressure range | Flow varies significantly with pressure |
| Typical capacity range | Small to large | Very large, best suited to high continuous flow |
| Suitability for variable/intermittent demand | Good | Poor, without anti-surge control |
| Key operational hazard | Overpressure/overload if relief protection fails | Surge (flow instability) if operated below minimum flow |
| Common types | Reciprocating, rotary screw, rotary vane, scroll | Centrifugal, axial |
| Typical industrial compressed air role | Dominant choice for general industrial and mobile applications | Large-scale continuous-demand plant air, certain process applications |

[Inference — specific capacity and pressure ranges vary considerably by manufacturer and model; the positioning described reflects general industry patterns rather than fixed universal boundaries, and specific application sizing should reference manufacturer performance data.]

**Example**

A general manufacturing facility with fluctuating, intermittent pneumatic tool and automation demand throughout the day is well suited to a rotary screw (positive displacement) compressor, or a bank of several units staged to match variable demand, since positive displacement output remains stable and controllable across the facility's variable flow requirements without risk of the flow instability that would affect a dynamic compressor operated well below its design flow. By contrast, a large continuous process requiring a very high, relatively constant flow of compressed air — such as certain large-scale pneumatic conveying or process air applications — may be more efficiently served by a centrifugal (dynamic) compressor, where the large flow requirement plays to the dynamic compressor's strength in high-capacity continuous service, provided the process demand remains reliably above the compressor's surge line.

**Key Points**

- The choice between positive displacement and dynamic compressor families is primarily driven by required flow capacity and demand variability: positive displacement compressors dominate variable-demand and small-to-medium capacity applications, while dynamic compressors are favored for very large, continuous, relatively stable flow requirements.
- Surge represents a unique and potentially damaging operational hazard specific to dynamic compressors that has no direct equivalent in positive displacement compressor operation.
- Within the positive displacement family, rotary screw compressors have become the dominant technology for continuous-duty industrial compressed air supply due to their favorable balance of efficiency, reliability, and smooth output compared to reciprocating designs.

### Related Topics

- Reciprocating compressor construction and staging
- Rotary screw compressor construction: oil-injected vs. oil-free
- Ideal gas laws and air compressibility
- Compressor control strategies: load/unload, modulation, variable speed drive
- Multi-stage compression and intercooling
- Compressor sizing and selection for variable demand systems