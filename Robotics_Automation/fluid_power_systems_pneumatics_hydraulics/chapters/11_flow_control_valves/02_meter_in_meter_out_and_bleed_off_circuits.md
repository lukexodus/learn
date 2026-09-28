## Meter In, Meter Out, and Bleed Off Circuits

### Overview

Meter-in, meter-out, and bleed-off are the three fundamental circuit arrangements for placing a flow control valve to regulate actuator speed. Refresher: fixed versus adjustable flow controls covered the flow control valve itself as a component; this topic addresses **where** that flow control is placed within the circuit relative to the actuator, which fundamentally changes circuit behavior, particularly under varying or overrunning load conditions.

---

### Meter-In Circuits

#### Configuration

The flow control valve is placed in the supply line, between the directional control valve and the actuator's inlet port, restricting the flow rate entering the actuator.

**Key Points**

- Actuator speed is controlled by directly limiting how much flow can enter the actuator, with excess pump flow (beyond what the metered orifice allows through) typically being diverted across the system relief valve (in a fixed-displacement pump circuit) or accommodated by a variable-displacement pump reducing output.
- Well suited to applications with a **resistive load** — a load that resists the direction of actuator motion (e.g., lifting a weight, pushing against resistance) — since the metered inlet flow directly and predictably governs actuator speed when the load is working against the supply.
- Poorly suited to **overrunning loads** (where the load tends to drive the actuator faster than supply flow dictates, such as a weight lowering under gravity): in this condition, the load can pull ahead of the metered inlet flow, potentially causing cavitation (the actuator's outlet chamber emptying faster than the inlet can refill it) and loss of speed control — refresher, this is the same fundamental issue addressed by counterbalance valves, which use meter-out control specifically to avoid this problem.
- Generates less heat than bleed-off circuits in many configurations, since excess flow (when using a fixed-displacement pump) is relieved at system pressure rather than continuously bled off, though this still represents an energy loss compared to a variable-displacement pump matched to actual demand.

```mermaid
flowchart LR
    Pump[Pump Supply] --> DCV[Directional Control Valve]
    DCV --> FlowControl[Flow Control Valve - Meters Inlet Flow]
    FlowControl --> ActuatorIn[Actuator Inlet]
    ActuatorOut[Actuator Outlet] --> DCV
    DCV --> Tank[Return to Tank]
```

---

### Meter-Out Circuits

#### Configuration

The flow control valve is placed in the return line, between the actuator's outlet port and the directional control valve/tank, restricting the flow rate leaving the actuator.

**Key Points**

- Actuator speed is controlled by restricting how quickly fluid can exit the actuator, meaning the actuator cannot move faster than the metered outlet allows — this makes meter-out circuits inherently well suited to **overrunning loads**, since the load cannot outrun the outlet restriction regardless of how much it wants to accelerate the actuator.
- Refresher: this is precisely the operating principle used by counterbalance valves and brake valves, both of which are specialized meter-out devices for overrunning-load control.
- Provides smoother, more stable speed control under varying or overrunning load conditions compared to meter-in, since the outlet restriction directly resists any tendency of the load to accelerate the actuator.
- Generally results in the actuator's inlet chamber operating at full system pressure (since inlet flow is not restricted), which can increase seal loading and, in some cases, component stress compared to meter-in circuits where inlet pressure is reduced by the upstream restriction.
- Common applications: any actuator subject to overrunning loads (vertical cylinders, motor-driven loads with significant inertia), and general-purpose speed control where smooth, load-independent control is valued over minimizing heat generation.

```mermaid
flowchart LR
    Pump[Pump Supply] --> DCV[Directional Control Valve]
    DCV --> ActuatorIn[Actuator Inlet - Full Pressure]
    ActuatorOut[Actuator Outlet] --> FlowControl[Flow Control Valve - Meters Outlet Flow]
    FlowControl --> DCV
    DCV --> Tank[Return to Tank]
```

---

### Bleed-Off Circuits

#### Configuration

The flow control valve is placed in a branch line teed off the supply line before the actuator, diverting a portion of pump flow directly to tank; the remaining (unrestricted) flow proceeds to the actuator inlet.

**Key Points**

- Actuator speed is controlled indirectly: as the bleed-off valve opens more, a greater proportion of pump flow is diverted to tank, leaving less flow to reach the actuator, thereby slowing it; as the bleed-off valve closes, more flow reaches the actuator, speeding it up.
- The actuator's own inlet flow path is **not** directly restricted (unlike meter-in), meaning the actuator inlet operates at a pressure determined by the load itself (system pressure adjusts to whatever the load requires, up to the pump's capability), rather than having pressure dropped across a metering restriction in the actuator's direct flow path.
- Can offer improved efficiency compared to meter-in or meter-out in specific circuit configurations, since the relief valve does not need to continuously handle the full pump output at full pressure — however, this efficiency advantage depends significantly on specific circuit design and pump type. [Inference] Bleed-off efficiency benefits are most pronounced with fixed-displacement pumps in circuits with excess pump capacity relative to actuator demand, and the general efficiency comparison across all three circuit types depends heavily on specific load, pump, and duty cycle conditions.
- Not suitable for overrunning loads, similar to meter-in circuits, since the actuator's outlet is unrestricted and the load could still outrun the available inlet flow.
- Provides less precise speed control than meter-in or meter-out in many cases, since bleed-off valve flow-pressure characteristics interact with pump flow characteristics indirectly rather than directly restricting the actuator's own flow path; speed can be more sensitive to load changes as a result.
- Less commonly used than meter-in or meter-out in modern circuit design, but still found in specific applications, particularly where efficiency gains from reduced relief valve losses in fixed-displacement pump systems are valued and the load remains resistive (non-overrunning).

```mermaid
flowchart LR
    Pump[Pump Supply] --> Tee{Flow Splits}
    Tee --> ActuatorIn[Actuator Inlet - Unrestricted]
    Tee --> BleedOff[Bleed-Off Flow Control - Diverts Flow to Tank]
    BleedOff --> Tank1[Tank]
    ActuatorIn --> Actuator[Actuator]
    Actuator --> DCV[Directional Control Valve]
    DCV --> Tank2[Return to Tank]
```

---

### Comparative Summary

| Characteristic | Meter-In | Meter-Out | Bleed-Off |
| --- | --- | --- | --- |
| Valve location | Supply line, before actuator | Return line, after actuator | Branch line, diverting supply before actuator |
| Suitable for overrunning loads | No | Yes | No |
| Actuator inlet pressure | Reduced by metering restriction | Full system pressure | Determined by load (system pressure) |
| Typical efficiency (fixed-displacement pump) | Moderate (excess flow relieved at pressure) | Moderate (similar relief loss characteristic) | Potentially better in specific configurations |
| Speed control precision/stability | Good for resistive loads | Good, including overrunning loads | Generally less precise, more load-sensitive |
| Common pairing | Resistive load applications | Overrunning load applications, counterbalance/brake valve function | Resistive load applications prioritizing specific efficiency characteristics |

---

### Selection Considerations

**Key Points**

- The single most important selection factor is whether the load is **resistive** or **overrunning**: overrunning loads require meter-out (or a dedicated meter-out device like a counterbalance or brake valve) to maintain control; meter-in and bleed-off are unsuitable for overrunning conditions and risk cavitation or loss of speed control.
- For resistive loads where either meter-in or bleed-off could apply, meter-in generally offers more precise, predictable speed control, while bleed-off may offer efficiency advantages in specific fixed-displacement pump configurations with significant excess pump capacity — the choice depends on which characteristic (precision vs. potential efficiency) is prioritized for the specific application.
- Meter-out circuits generally increase pressure loading on the actuator's inlet side and associated seals compared to meter-in, a factor worth considering in component life and seal selection for meter-out-heavy circuit designs.
- In circuits combining multiple actuators or varying load conditions across a duty cycle, a single metering approach may not be optimal throughout — some circuit designs use different metering strategies for different phases of motion (e.g., meter-in during resistive lifting, meter-out during overrunning lowering) via appropriately configured valving.

---

**Related Topics**

- Fixed versus adjustable flow controls
- Pressure-compensated flow control valves
- Counterbalance valves
- Brake valves
- Relief valves, direct acting and pilot operated
- Cylinder synchronization methods (related flow-control application)