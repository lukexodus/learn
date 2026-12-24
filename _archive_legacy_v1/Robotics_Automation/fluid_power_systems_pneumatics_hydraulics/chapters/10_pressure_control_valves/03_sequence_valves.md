## Sequence Valves

### Overview

Sequence valves are pressure control valves that direct flow to a secondary circuit function only after a preceding function has reached a specific pressure threshold, enabling automatic, pressure-based sequencing of multiple actuators from a single pump without requiring separate directional valve switching or electronic control signals. They are normally closed and open when upstream (sensed) pressure reaches the valve's set point, at which point flow is permitted to continue on to the next circuit branch.

---

### Fundamental Operating Principle

**Key Points**

- A sequence valve is installed in the flow path to a secondary actuator or function, remaining closed (blocking flow to that branch) until the pressure in the primary (upstream) circuit reaches the valve's set pressure — typically indicating that the primary actuator has completed its motion and encountered increased resistance (e.g., a clamping cylinder reaching its clamped, stalled position).
- Once the set pressure is reached, the sequence valve opens, allowing flow to proceed to the secondary function, which then begins its motion.
- This provides **pressure-based sequencing**: the secondary function is guaranteed not to begin until the primary function has genuinely achieved sufficient pressure (typically indicating it has reached its mechanical limit or required force), rather than sequencing based purely on time or a separate position sensor.
- Sequence valves are commonly spool or poppet-based, with an adjustable spring setting the trigger pressure, conceptually similar in construction principle to a relief valve but functionally different: a relief valve dumps flow to tank when pressure is exceeded, while a sequence valve passes flow onward to a downstream circuit branch when pressure is exceeded.

```mermaid
flowchart TD
    Pump[Pump Supply] --> Primary[Primary Cylinder - Clamps First]
    Primary --> SeqValve[Sequence Valve - Closed Until Set Pressure]
    Primary -.Pressure Rises as Clamp Completes.-> SeqValve
    SeqValve -->|Opens at Set Pressure| Secondary[Secondary Cylinder - Moves Second]
```

---

### Typical Application: Clamp-and-Work Circuits

**Key Points**

- A classic sequence valve application: a workholding clamp cylinder must fully clamp a workpiece (reaching a pressure rise as it stalls against the workpiece) before a second cylinder (e.g., a drilling or pressing function) is permitted to advance, ensuring the workpiece is securely held before the working operation begins.
- The sequence valve is placed in the line feeding the second (working) cylinder; as long as the clamp cylinder has not yet stalled (pressure below the sequence valve's set point), the valve remains closed and the working cylinder cannot move, even though both cylinders may nominally be commanded simultaneously by a single directional control valve.
- This provides an inherent safety/process-correctness interlock without requiring a separate position sensor and electronic logic — the sequencing is achieved purely through the hydraulic pressure relationship, an advantage in simpler circuits where adding electronic sensing and control would increase cost and complexity.

---

### Internal Check Valve (Reverse Free-Flow)

**Key Points**

- Many sequence valves incorporate an integral **check valve** in parallel with the main sequence poppet/spool, allowing free reverse flow (bypassing the pressure-set restriction) when the circuit is reversed (e.g., during retraction of both cylinders).
- Without this integral check, the sequence valve's pressure-set restriction would also impede return flow during the retract stroke, potentially preventing proper retraction sequencing or causing unwanted pressure buildup during reversal.
- This check valve feature should be confirmed when specifying a sequence valve for a bidirectional (double-acting) circuit, since not all sequence valve variants include it, and using one without it in a circuit requiring free reverse flow would cause functional problems.

```mermaid
flowchart LR
    subgraph Sequence Valve Assembly
    MainPath["Main Sequence Path - Pressure Set, Forward Only"]
    CheckPath["Integral Check Valve Path - Free Reverse Flow"]
    end
    Forward[Forward Flow] --> MainPath
    Reverse[Reverse Flow] --> CheckPath
```

---

### External vs. Internal Pilot Sensing

**Key Points**

- **Internally piloted** sequence valves sense pressure from their own inlet port (the same line they control), directly reflecting the upstream primary circuit pressure at the valve's own location.
- **Externally piloted** sequence valves sense pressure from a separate, remote pilot line connected elsewhere in the circuit, useful when the relevant triggering pressure needs to be sensed at a different point than the valve's physical location (e.g., sensing pressure directly at the primary cylinder rather than at the sequence valve's own inlet, which may be affected by line losses or other circuit factors between the cylinder and the valve).
- Selection between internal and external piloting depends on where the most accurate and relevant triggering pressure signal is available in the specific circuit layout.

---

### External vs. Internal Drain

**Key Points**

- Sequence valves, like many pilot-sensing pressure control valves, may require an **external drain** connection to route internal case leakage directly to tank at low pressure, rather than relying on an internal drain path that could be affected by downstream pressure in the secondary branch.
- Using an internal drain in a circuit where the secondary (downstream) branch can see significant pressure may cause that downstream pressure to affect the sequence valve's spring chamber, altering its effective set pressure — external draining avoids this interaction, an important detail in circuits where precise sequencing pressure is critical.

---

### Comparison with Related Pressure Control Valves

**Key Points**

- Refresher: relief valves are normally closed and dump flow to tank when upstream pressure exceeds their setting, protecting against overpressure — sequence valves share this normally-closed, pressure-triggered-opening behavior but direct flow onward to a productive downstream function rather than to tank.
- Refresher: pressure reducing valves are normally open and throttle based on sensed downstream pressure to limit a branch's pressure — sequence valves are normally closed and triggered by upstream pressure, the functional opposite in both default state and sensing location.
- **Counterbalance valves** (a related pressure control valve type used to prevent an overrunning load from free-falling) share some construction similarity with sequence valves (both are typically normally-closed, pressure-set devices with an integral reverse-flow check) but serve a different primary purpose: load holding/control against gravity-induced overrunning, rather than sequencing between two circuit functions.

---

### Sizing and Setting Considerations

**Key Points**

- The sequence valve's set pressure must be established reliably above the primary function's normal working pressure (during its motion, before stalling) but below the maximum system relief pressure, ensuring the valve remains closed during normal primary motion and opens specifically once the primary function has stalled/completed.
- Adequate margin between the primary function's working pressure and the sequence valve's set point should account for normal pressure variation during the primary function's stroke (e.g., due to friction variation or minor load changes) to avoid premature or unreliable triggering.
- Flow capacity of the sequence valve must be adequate for the secondary function's flow requirements once triggered, similar to general valve flow-capacity sizing considerations.
- In circuits with more than two sequenced functions, multiple sequence valves can be chained, each triggering the next function once its preceding stage reaches its set pressure, though circuit complexity and the risk of unreliable sequencing (due to pressure variation accumulating across multiple stages) increases with the number of chained stages. [Inference] For complex multi-stage sequencing, many modern designs favor electronic position sensing and PLC-based sequencing over long chains of purely hydraulic pressure-based sequence valves, due to improved reliability and diagnostic visibility, though purely hydraulic sequencing remains valid and common for simpler two- or three-stage applications.

---

### Selection Considerations

**Key Points**

- Simple two-stage sequencing applications (e.g., clamp-then-work circuits) where cost and simplicity are prioritized over diagnostic feedback favor standard hydraulic sequence valves.
- Applications requiring reverse free-flow during circuit retraction require confirming the sequence valve includes an integral check valve.
- Circuits where downstream secondary-branch pressure could interact with the sequence valve's own pilot/spring chamber favor externally drained (and possibly externally piloted) sequence valve variants.
- Applications requiring high reliability, diagnostic feedback, or complex multi-stage sequencing may favor electronic (sensor-and-PLC-based) sequencing over purely hydraulic sequence valve chains, reserving hydraulic sequence valves for simpler two-stage interlocks or as a backup/redundant safety interlock alongside electronic control.

---

**Related Topics**

- Relief valves, direct acting and pilot operated
- Pressure reducing valves
- Counterbalance valves and overrunning load control
- Clamp-and-work circuit design for machine tool applications
- Pilot-operated valve construction and external vs. internal piloting
- PLC-based sequencing and position sensor integration