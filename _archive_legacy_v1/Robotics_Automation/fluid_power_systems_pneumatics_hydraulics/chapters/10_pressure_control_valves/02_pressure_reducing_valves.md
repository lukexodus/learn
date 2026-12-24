## Pressure Reducing Valves


### Overview

Pressure reducing valves (PRVs) maintain a lower, controlled outlet pressure in a branch circuit even when supplied from a higher-pressure main system line. Unlike relief valves, which protect against excessive pressure by opening to tank/atmosphere when pressure exceeds a limit, pressure reducing valves are **normally open** and actively throttle flow to hold downstream pressure at a set value regardless of upstream pressure fluctuations, as long as upstream pressure remains above the reduced setting.

---

### Fundamental Operating Principle

**Key Points**

- A pressure reducing valve senses **downstream (outlet) pressure** and uses that sensed pressure to modulate a metering orifice, throttling flow whenever downstream pressure reaches the valve's set point — this is the opposite sensing arrangement from a relief valve, which senses upstream (inlet/system) pressure.
- The valve remains fully open (offering minimal flow restriction) as long as downstream pressure is below the set point; as downstream pressure approaches the set point, the valve progressively closes (throttles) to limit further pressure rise, maintaining downstream pressure at or near the set value.
- This normally-open, downstream-pressure-sensing behavior means a pressure reducing valve is functionally very different from a relief valve, despite both being pressure control devices — a relief valve limits pressure by dumping excess flow to tank, while a reducing valve limits pressure by restricting flow into the downstream branch.
- Pressure reducing valves are typically **not** used to protect against overpressure originating downstream of themselves (e.g., from an external force pushing back on a cylinder); a separate relief valve is generally still needed in the reduced-pressure branch for true overpressure protection in that circuit segment.

```mermaid
flowchart LR
    HighP[High-Pressure Main Supply] --> PRV[Pressure Reducing Valve]
    PRV -->|Throttled Flow| LowP[Reduced, Controlled Outlet Pressure]
    LowP -.Sensed Downstream Pressure.-> PRV
```

---

### Direct-Acting Pressure Reducing Valves

#### Construction

A direct-acting PRV uses a spool (most commonly) that is held open by a spring, with downstream pressure fed back to act on the spool in opposition to the spring. As downstream pressure rises toward the spring's set force, the spool moves to progressively restrict the flow path, throttling supply flow to limit further downstream pressure rise.

**Key Points**

- Relatively simple single-stage construction, similar in overall philosophy to a direct-acting relief valve but with reversed sensing (downstream rather than upstream) and a normally-open (rather than normally-closed) default state.
- Exhibits pressure override characteristics analogous to direct-acting relief valves: as flow demand increases, the regulated downstream pressure can drift somewhat from the nominal set point, since the spool position (and thus throttling degree) must shift to accommodate different flow rates at a given downstream pressure target.
- Generally suited to smaller flow capacities and less critical pressure regulation tolerance applications, where the simplicity and cost advantage of a single-stage design outweighs the reduced regulation precision compared to pilot-operated versions.

---

### Pilot-Operated Pressure Reducing Valves

#### Construction

Similar in concept to pilot-operated relief valves, a pilot-operated PRV uses a small pilot stage (sensing downstream pressure against a light, adjustable pilot spring) to control a larger main spool or poppet, providing tighter pressure regulation with less variation as flow demand changes.

**Key Points**

- Refresher: pilot-operated relief valves achieve tighter pressure regulation (lower override) than direct-acting relief valves by using a lightly-sprung pilot stage to control a hydraulically-balanced main stage; pilot-operated PRVs apply the same two-stage principle to pressure reduction, achieving similarly improved regulation precision over a range of flow demands.
- Preferred for larger flow capacity branch circuits or applications requiring tight, consistent downstream pressure regardless of flow demand variation.
- Often include a remote pilot porting option, similarly to pilot-operated relief valves, allowing remote or multiple selectable pressure settings.

---

### Internal Leakage Path (Critical Design Feature)

**Key Points**

- Because a pressure reducing valve must be able to relieve downstream pressure that rises due to external causes (e.g., thermal expansion of trapped fluid, or an external force acting on a downstream actuator pushing fluid back), many PRV designs incorporate an internal **bleed/drain path** to tank, allowing a small continuous leakage flow that lets the valve respond to and relieve unwanted downstream pressure rise even when no forward flow is being demanded.
- This internal drain path is a functionally important distinction from a simple check valve or one-way restrictor: without it, a PRV could only restrict *forward* flow and would be unable to respond to downstream pressure increases caused by conditions other than excess forward supply flow.
- The drain path represents a continuous (though typically small) flow loss even in steady-state operation, an efficiency consideration in circuits with many PRVs or where this small continuous flow loss is significant relative to total system flow.
- Some PRV designs are available without an internal drain (non-relieving or "closed" type) for applications where the constant small bleed-off is undesirable; these versions cannot relieve downstream overpressure from external causes and typically require an external check valve or relief provision in the downstream circuit if that protection is needed.

```mermaid
flowchart TD
    Downstream[Downstream Pressure Rises - External Cause] --> Sense[Sensed by PRV Pilot/Spool]
    Sense --> Drain[Internal Bleed/Drain Path Opens]
    Drain --> Tank[Flow to Tank - Relieves Downstream Pressure]
```

---

### Applications

**Key Points**

- **Multiple-pressure-zone circuits**: A single high-pressure pump supplies a main system, while one or more branches require a lower, precisely controlled pressure for a specific function (e.g., a clamping circuit requiring lower, controlled force than the main press cylinder circuit) — PRVs allow one pump to serve multiple pressure zones without requiring separate pumps for each zone.
- **Pilot supply pressure regulation**: Providing a stable, reduced pilot pressure signal from a higher main system pressure, ensuring consistent pilot-operated valve shifting force regardless of main system pressure fluctuations.
- **Protecting pressure-sensitive downstream components**: Instrumentation, certain cylinder seals, or components with lower pressure ratings than the main system can be protected by reducing pressure in their supply branch to within their rated tolerance.
- **Sequential clamping circuits**: Often paired with sequence valves in circuits requiring a lower, controlled clamping force to be established and held before a higher-pressure main operation proceeds.

---

### Pressure Reducing Valves vs. Relief Valves: Key Distinctions

| Characteristic | Relief Valve | Pressure Reducing Valve |
| --- | --- | --- |
| Default (normal) state | Closed | Open |
| Pressure sensed | Upstream (inlet/system) | Downstream (outlet) |
| Function | Limits maximum system pressure by dumping excess flow to tank | Maintains a lower, controlled branch pressure by throttling supply |
| Typical circuit location | Directly off main pump line, or protecting a specific circuit segment | In-line, feeding a specific lower-pressure branch |
| Internal drain path | Not applicable in the same sense | Often required (relieving type) to handle downstream overpressure from external causes |

---

### Pneumatic Pressure Reducing (Regulation)

**Key Points**

- Pneumatic systems commonly use **pressure regulators** performing a conceptually similar function — reducing and stabilizing downstream air pressure from a higher main supply line pressure — though pneumatic regulators are often discussed as a distinct FRL (filter-regulator-lubricator) component category rather than always being classified alongside hydraulic pressure reducing valve terminology.
- The fundamental principle (sensing downstream pressure, throttling supply flow to maintain a set downstream value) is analogous between hydraulic PRVs and pneumatic pressure regulators, though the mechanical implementation details (often diaphragm-based sensing in pneumatic regulators) commonly differ from typical hydraulic spool/poppet PRV construction.

---

### Selection and Sizing Considerations

**Key Points**

- Required downstream pressure setting, flow capacity, and acceptable pressure regulation tolerance (override) at that flow should be established first, then matched against direct-acting (simpler, less precise) or pilot-operated (more precise, higher capacity) valve options accordingly.
- Whether the downstream circuit requires the valve's internal relieving/drain capability (to handle externally-caused downstream pressure rise) should be assessed; if so, a relieving-type PRV should be specified rather than a non-relieving type.
- The continuous small drain flow loss inherent to relieving-type PRVs should be accounted for in overall system flow and heat generation calculations, particularly in circuits using multiple PRVs.
- Upstream (supply) pressure must remain reliably above the desired downstream set pressure with adequate margin; a PRV cannot increase pressure, only reduce and regulate it, so adequate upstream pressure margin is a basic prerequisite for correct operation.

---

**Related Topics**

- Relief valves, direct acting and pilot operated
- Sequence valves and counterbalance valves
- Pneumatic FRL units (filter, regulator, lubricator)
- Multiple-pressure-zone hydraulic circuit design
- Pilot-operated valve construction and remote pilot porting
- Hydraulic circuit efficiency and heat generation from bleed/drain flows