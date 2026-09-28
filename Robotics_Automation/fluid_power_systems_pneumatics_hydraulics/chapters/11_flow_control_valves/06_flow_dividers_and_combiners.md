## Flow Dividers and Combiners

### Overview

Flow dividers split a single incoming flow into two or more separate, controlled outputs; flow combiners perform the reverse function, merging two or more separate flows into a single combined output while maintaining a defined ratio between the contributing flows. Refresher: cylinder synchronization methods introduced flow divider/combiner valves specifically as a technique for synchronizing multiple cylinders; this topic expands on the internal construction, types, and broader applications of these valves beyond that single use case.

---

### Fundamental Function

**Key Points**

- Unlike simple flow control valves (needle valves, fixed orifices), which regulate a single flow path's rate, flow dividers and combiners manage the **proportional relationship between two or more flow paths**, ensuring that flow is split (or combined) according to a defined ratio — commonly but not necessarily 50/50 — regardless of differing downstream (or upstream, for combiners) resistance on each path.
- This proportional-control behavior is what distinguishes flow dividers from simply teeing a line and installing separate flow controls on each branch: separate independent flow controls do not inherently maintain a fixed ratio between branches if the downstream loads differ, since each branch would independently follow its own pressure-flow relationship — a true flow divider actively links the branches to enforce the ratio.

---

### Rotary (Gear-Type) Flow Dividers

#### Construction

Two or more meter sections (essentially small gear pump/motor elements) are mechanically coupled on a common shaft within a single housing. Incoming flow drives the gear sections as a motor would be driven, and because the sections are mechanically locked together via the shared shaft, each section displaces a proportional (often equal) volume of fluid per shaft revolution, regardless of differing downstream resistance on each output.

**Key Points**

- Provides positive-displacement-based proportional division: the mechanical coupling between gear sections physically enforces the flow ratio, making this the most precise and load-independent division method among common flow divider types.
- Can be manufactured with sections of different displacement to provide non-50/50 division ratios (e.g., 60/40) by using different-sized gear sections on the common shaft, rather than being limited to equal splits.
- Divider-only versions split flow on one direction of travel but do not enforce equal return flow; **divider-combiner** versions perform the proportional function in both directions, correcting for potential desynchronization during the return stroke as well — refresher, this distinction is particularly important in cylinder synchronization applications where both extend and retract strokes must remain synchronized.
- Some accumulated proportional drift can occur over time due to internal leakage in each gear section, meaning periodic resynchronization (e.g., running actuators to a common mechanical stop) may still be beneficial in precision applications despite the inherently good division accuracy.
- Can be cascaded (using multiple divider stages) to split flow among three, four, or more outputs, though cascading adds complexity and potential additional leakage-related drift compared to a single-stage division.

```mermaid
flowchart LR
    Inlet[Single Inlet Flow] --> Shaft[Common Mechanically Coupled Shaft]
    Shaft --> Section1[Gear Section 1]
    Shaft --> Section2[Gear Section 2]
    Section1 --> Out1[Proportional Output 1]
    Section2 --> Out2[Proportional Output 2]
```

---

### Spool-Type (Pressure-Compensated) Flow Dividers

#### Construction

A spool-type flow divider uses a pressure-balanced spool that automatically throttles the higher-pressure (lower-resistance) branch to equalize the pressure drop between both output branches, causing flow to divide roughly proportionally between them.

**Key Points**

- Operates on a self-balancing pressure-equalization principle rather than the positive-displacement mechanical linkage used in gear-type dividers, generally resulting in lower division accuracy under significantly unequal branch loading compared to gear-type designs.
- Generates additional heat and pressure loss due to the inherent throttling action used to balance the branches, an efficiency trade-off compared to the more direct mechanical coupling of gear-type dividers.
- Generally lower cost than gear-type dividers, making them a reasonable choice where precise division accuracy is less critical or where cost is a primary constraint.

---

### Flow Combiners

**Key Points**

- A flow combiner performs the functional reverse of a divider: two or more incoming flows are merged into a single output while a defined ratio (often but not necessarily equal) is maintained between the contributing sources, useful in applications requiring the return flow from two synchronized actuators to be recombined and returned to tank in a controlled, balanced manner.
- Many commercial "divider-combiner" valve products are bidirectional by design, functioning as a divider when flow travels one direction (e.g., supplying two cylinders during extension) and as a combiner when flow travels the opposite direction (e.g., merging return flow from both cylinders during retraction), refersher: this bidirectional capability is exactly what distinguishes a true divider-combiner from a divider-only valve in cylinder synchronization applications.
- Gear-type construction extends naturally to combining function, since the same mechanically coupled gear sections that enforce proportional division when driven as motors can enforce proportional combination when driven as pumps (i.e., when flow direction reverses through the unit).

---

### Applications Beyond Cylinder Synchronization

**Key Points**

- **Proportional flow splitting for multiple parallel functions**: Beyond synchronizing matched cylinders, flow dividers can proportion flow among functions requiring a defined, non-equal ratio of flow (e.g., a primary function requiring 70% of available flow and a secondary function requiring 30%), useful in circuits with simultaneous but differently-sized flow demands from a single pump source.
- **Load-independent flow sharing in multi-motor drive systems**: Applications with multiple hydraulic motors (e.g., multiple wheel or track drive motors on mobile equipment) that must maintain a proportional speed relationship despite differing load on each motor, similar in principle to cylinder synchronization but applied to continuous rotary motors rather than linear cylinders.
- **Balanced flow distribution in lubrication or cooling circuits**: Ensuring multiple lubrication or cooling points receive a proportional, balanced share of available flow despite differing downstream restriction at each point.

---

### Comparative Summary

| Characteristic | Gear-Type (Rotary) Divider | Spool-Type (Pressure-Compensated) Divider |
| --- | --- | --- |
| Division mechanism | Positive-displacement, mechanically coupled | Pressure-balancing (throttling) |
| Accuracy under unequal loading | Higher | Lower |
| Efficiency | Better (less inherent throttling loss) | Lower (throttling generates heat) |
| Cost | Higher | Lower |
| Bidirectional (divider-combiner) capability | Commonly available | Less commonly configured for combining |
| Non-50/50 ratio capability | Yes, via differently sized sections | Limited, typically simpler equal-split designs |

---

### Sizing and Selection Considerations

**Key Points**

- Required division/combination accuracy under the expected range of load imbalance between branches should be the primary factor distinguishing between gear-type and spool-type designs — applications with potentially significant load imbalance between branches favor gear-type dividers for their positive-displacement-based accuracy.
- Whether both forward (dividing) and reverse (combining) proportional control is needed should be confirmed, and a true divider-combiner specified rather than a divider-only unit if bidirectional synchronization or flow balancing is required.
- Flow capacity and pressure rating must be matched to the application's actual flow and pressure requirements, as with any hydraulic component, alongside the specific division/combination performance characteristics.
- For applications requiring non-equal split ratios, availability of the required ratio should be confirmed with the specific manufacturer, since not all divider designs offer arbitrary ratio flexibility. [Inference] Available ratio options vary by manufacturer and product line.
- Periodic resynchronization practices (e.g., cycling to a common mechanical stop) remain good practice even with high-accuracy gear-type dividers in precision multi-actuator applications, since some accumulated drift from internal leakage is inherent to all these designs over extended operation.

---

**Related Topics**

- Cylinder synchronization methods
- Pressure compensated flow control valves
- Multi-motor drive circuit design for mobile equipment
- Hydraulic circuit design for parallel actuator functions
- Fluid cleanliness and filtration for precision-clearance components
- Series (regenerative) circuit synchronization for matched cylinders