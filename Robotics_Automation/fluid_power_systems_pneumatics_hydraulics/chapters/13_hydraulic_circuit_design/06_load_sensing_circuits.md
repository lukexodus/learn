## Load Sensing Circuits

### Overview

Load sensing (LS) circuits are hydraulic control schemes that dynamically match pump output flow and pressure to the actual instantaneous demand of the actuator(s), rather than running a fixed-displacement pump at constant pressure and throttling excess flow across a relief valve. A load sensing line communicates the actual load-induced pressure back to a pressure-compensated variable-displacement pump, which adjusts its swash plate angle (and therefore flow output) to deliver only what the load requires plus a small pressure margin.

This approach dramatically reduces energy waste compared to fixed-displacement, relief-valve-throttled systems, since the pump does not generate high-pressure flow that is then throttled down and converted to heat.

### Core Operating Principle

A load sensing pump has two control ports: one sensing pump outlet pressure, and one sensing load-induced pressure (fed back from downstream of the metering orifice, typically at the actuator side of the directional control valve). The pump's compensator maintains a small, fixed pressure differential ($\Delta P$, typically 20-30 bar depending on manufacturer/design) between pump outlet pressure and load pressure.

$$P_{pump} = P_{load} + \Delta P_{margin}$$

If load pressure increases, the pump compensator increases pump pressure to maintain the margin. If the valve is metering flow (partially open), the pump only produces enough flow to satisfy the metering orifice at that margin pressure — it does not produce excess flow that must be dumped over a relief valve.

**Key Points**

- The load sensing line is typically a small-diameter hydraulic line carrying only a control signal (near-zero flow), not main circuit flow.
- Standby pressure (when no actuator is being commanded) is low — just the margin pressure above tank/zero load — minimizing pump power draw and heat generation at idle.
- The load sensing signal in multi-actuator systems is typically taken from a shuttle valve network that selects the highest load pressure among all active actuators (see Multi-Actuator section below).

### Circuit Example: Single-Actuator Load Sensing Circuit

**Example**

1. Directional control valve (DCV) with a load-sensing spool design meters flow to the cylinder based on operator/controller command (spool position).
2. A load sensing line taps pressure downstream of the metering orifice (i.e., actual load pressure) and routes it back to the pump's LS compensator port.
3. The pump compensator adjusts swash plate angle to deliver flow at $P_{load} + \Delta P_{margin}$.
4. As the cylinder moves and load changes (e.g., during a lift), the LS line continuously updates, and the pump continuously adjusts output pressure and flow to match.

```mermaid
flowchart LR
    Pump[Variable Displacement Pump w/ LS Compensator] --> DCV[Load-Sensing DCV]
    DCV --> Cyl[Cylinder]
    DCV -.LS signal line.-> Pump
    Cyl -.load pressure.-> DCV
```

### Multi-Actuator Load Sensing Circuits

#### Shuttle Valve Load Signal Selection

When multiple actuators are controlled from a single load sensing pump, each actuator's DCV generates its own local load pressure signal. These signals are compared using a network of shuttle valves (or a dedicated LS signal selection manifold), and the highest pressure signal among all active actuators is passed to the pump compensator.

**Key Points**

- The pump always compensates to satisfy the highest-demand actuator; lower-demand actuators receive their required flow through their own metering orifice at a pressure higher than their individual requirement (compensated internally, see below).
- Without additional compensation, the actuator with the highest load pressure requirement can starve lower-pressure actuators of flow when total demand exceeds pump capacity — this is addressed by individual pressure compensators.

#### Individual Pressure Compensators (Pressure-Compensated Flow Control per Section)

To ensure each actuator receives flow proportional to its commanded spool opening regardless of differing loads (a property called load independence), many load sensing valve stacks incorporate an individual pressure compensator at each section, maintaining a constant pressure drop across that section's metering orifice regardless of that actuator's specific load pressure.

**Key Points**

- This architecture is commonly referred to as LUDV (Lastunabhängige Durchflussverteilung, "load-independent flow distribution") or LS/PC (load sensing with pressure compensation), depending on manufacturer terminology.
- Ensures proportional, load-independent flow sharing: if pump flow is insufficient for all simultaneous demands, available flow is shared proportionally to commanded spool openings across all active sections, rather than being monopolized by the highest-pressure actuator.
- [Inference] The exact flow-sharing algorithm and compensator placement (upstream vs. downstream compensation) vary by manufacturer and should be verified against specific valve stack documentation for a given implementation.

```mermaid
flowchart TD
    Pump[LS Variable Displacement Pump] --> Manifold[Valve Stack Manifold]
    Manifold --> Sec1[Section 1: DCV + Pressure Compensator]
    Manifold --> Sec2[Section 2: DCV + Pressure Compensator]
    Manifold --> Sec3[Section 3: DCV + Pressure Compensator]
    Sec1 --> CylA[Actuator A]
    Sec2 --> CylB[Actuator B]
    Sec3 --> CylC[Actuator C]
    Sec1 -.LS signal.-> Shuttle[Shuttle Valve Network]
    Sec2 -.LS signal.-> Shuttle
    Sec3 -.LS signal.-> Shuttle
    Shuttle -->|Highest LS signal| Pump
```

### Pump Compensator Behavior at Saturation

When total commanded flow across all actuators exceeds maximum pump output (a condition called saturation), the pump cannot maintain the margin pressure for all sections simultaneously. Behavior at saturation depends on valve stack design:

**Key Points**

- Without load-independent compensation (LUDV/LS-PC), the highest-pressure-demand actuator tends to receive priority, and lower-pressure actuators may slow or stall — an undesirable but common outcome in simpler LS systems.
- With LUDV/LS-PC compensation, all active sections proportionally reduce flow together, maintaining the commanded ratio between actuators even though total flow is reduced — motion becomes uniformly slower rather than uneven.
- Priority flow devices can be added to guarantee a specific actuator (e.g., steering on mobile equipment) always receives its full required flow even during saturation, at the expense of other actuators.

### Load Sensing vs. Fixed-Displacement Relief-Valve Systems

| Characteristic | Load Sensing | Fixed-Displacement + Relief Valve |
| --- | --- | --- |
| Standby power draw | Low (margin pressure only) | High (full pressure, excess flow dumped) |
| Heat generation | Low | High (throttling losses) |
| Response to varying load | Automatic pump adjustment | Requires manual/fixed relief setting |
| Multi-actuator flow sharing | Proportional (with LUDV/LS-PC) | Prone to priority/starvation issues |
| System complexity/cost | Higher (compensator, LS lines, valve stack) | Lower |
| Common applications | Mobile equipment (excavators, loaders), industrial machinery with variable demand | Simple, low-duty-cycle circuits |

### Advantages and Trade-offs

**Key Points**

- Significant energy savings over the duty cycle, particularly in applications with highly variable flow demand (e.g., excavators cycling between digging, swinging, and traveling).
- Reduced heat generation lowers cooling system requirements and extends fluid/seal life.
- Increased system cost and complexity due to variable-displacement pump, compensator, LS plumbing, and (for multi-actuator systems) pressure-compensated valve sections.
- LS line response time and dynamic stability require careful tuning (orifices, dampening) to avoid oscillation (hunting) between pump and load signal, particularly in systems with long LS line runs or highly dynamic load changes.

### Common Design Pitfalls

**Key Points**

- Excessively long or small-diameter LS signal lines introduce lag, causing sluggish pump response or instability (pressure oscillation/hunting).
- Neglecting individual pressure compensators in multi-actuator systems leads to unpredictable, load-dependent flow sharing that can surprise operators during simultaneous multi-function operation.
- Incorrect margin pressure setting: too low a margin causes sluggish response to sudden load/demand changes; too high a margin increases standby losses, partially negating the energy efficiency benefit of load sensing.

### Conclusion

Load sensing circuits significantly improve hydraulic system efficiency by matching pump output to actual actuator demand rather than continuously operating at full pressure and throttling excess flow. Single-actuator implementations are relatively straightforward, while multi-actuator systems require shuttle valve networks and, for predictable flow sharing under saturation, individual pressure compensators (LUDV/LS-PC architecture). The efficiency gains come at the cost of increased system complexity and the need for careful dynamic tuning.

**Related Topics**

- Variable-displacement axial piston pump construction and swash plate control
- Pressure-compensated flow control valves
- LUDV/LS-PC valve stack architecture in mobile hydraulics
- Priority flow (priority divider) circuits for steering and safety-critical functions
- Electrohydraulic load sensing (electronically controlled LS pumps)
- Energy efficiency comparison: load sensing vs. constant pressure vs. constant flow systems