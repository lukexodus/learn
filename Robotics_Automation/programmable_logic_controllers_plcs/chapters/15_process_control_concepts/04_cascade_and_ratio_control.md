## Cascade and Ratio Control


### Overview

Cascade and ratio control are advanced control architectures built on top of the basic feedback control loop (introduced under closed-loop control and PID control theory). Both address limitations of a single PID loop by structuring multiple loops or variables together to improve disturbance rejection and coordinate related process quantities.

### Cascade Control

**Concept**

Cascade control nests two (or more) PID controllers, where the output of an outer ("master" or "primary") controller becomes the setpoint of an inner ("slave" or "secondary") controller, rather than driving the final actuator directly.

```mermaid
flowchart LR
    SP1[Primary Setpoint] --> S1((Sum))
    PV1[Primary PV] --> S1
    S1 -.error1.-> C1[Primary Controller]
    C1 -.output becomes.-> SP2[Secondary Setpoint]
    SP2 --> S2((Sum))
    PV2[Secondary PV] --> S2
    S2 -.error2.-> C2[Secondary Controller]
    C2 --> Act[Final Actuator]
    Act --> Proc2[Secondary Process]
    Proc2 --> PV2
    Proc2 --> Proc1[Primary Process]
    Proc1 --> PV1
```

**Key Points**

- The secondary loop must be significantly faster than the primary loop — a common heuristic guideline is a time-constant ratio of roughly 3:1 to 5:1 or greater between primary and secondary — so the secondary loop settles well before the primary loop needs to make its next correction.
- Disturbances entering the secondary loop (e.g., supply pressure fluctuations affecting a control valve) are corrected by the fast secondary controller before they propagate to and affect the primary process variable, which the primary loop alone would only detect after the disturbance had already impacted it.
- The secondary controller operates in **cascade mode**, receiving its setpoint dynamically from the primary controller's output, rather than from a fixed operator-entered setpoint.

**Example**

A classic cascade example is a jacketed reactor temperature control:

- **Primary loop**: Reactor temperature (slow-responding, large thermal mass) — the primary controller's output is not a valve position directly, but a setpoint for jacket temperature.
- **Secondary loop**: Jacket temperature (fast-responding) — a secondary controller manipulates the steam/coolant valve to hold the jacket at the setpoint dictated by the primary controller.

```mermaid
flowchart TB
    RT_SP[Reactor Temp Setpoint] --> RT_Ctrl[Primary: Reactor Temp Controller]
    RT_PV[Reactor Temp PV] --> RT_Ctrl
    RT_Ctrl -.computes.-> JT_SP[Jacket Temp Setpoint]
    JT_SP --> JT_Ctrl[Secondary: Jacket Temp Controller]
    JT_PV[Jacket Temp PV] --> JT_Ctrl
    JT_Ctrl --> Valve[Steam/Coolant Valve]
    Valve --> Jacket[Reactor Jacket]
    Jacket --> JT_PV
    Jacket --> Reactor[Reactor Contents]
    Reactor --> RT_PV
```

If steam supply pressure suddenly drops, the secondary (jacket) loop detects and corrects the resulting jacket temperature deviation quickly, long before the slow-responding reactor temperature itself would have drifted enough for the primary loop to react — this is the central disturbance-rejection benefit of the cascade structure.

**Tuning Sequence for Cascade Loops**

**Key Points**

- The secondary (inner) loop is always tuned first, with the primary loop in manual mode, since the primary loop's tuning depends on the secondary loop's dynamics being already established.
- Once the secondary loop is tuned and performing well, the primary (outer) loop is tuned with the secondary loop in cascade/auto mode, treating the entire secondary loop as an effectively fast, well-behaved subsystem within the primary loop's dynamics.
- [Inference] Retuning the secondary loop after the primary loop has been tuned generally requires re-tuning the primary loop as well, since the primary loop's tuning implicitly depends on the secondary loop's response characteristics.

### Ratio Control

**Concept**

Ratio control maintains a fixed proportional relationship between two process variables — typically two flows — where one variable is treated as an uncontrolled "wild" stream and the other is manipulated to track a defined ratio to it.

$$\text{Controlled Flow} = R \times \text{Wild Flow}$$

where $R$ is the desired ratio setpoint.

```mermaid
flowchart LR
    Wild[Wild Flow Transmitter] --> Mult["Multiplier x R"]
    Mult --> SP[Controlled Flow Setpoint]
    SP --> S((Sum))
    Controlled_PV[Controlled Flow PV] --> S
    S -.error.-> Ctrl[Flow Controller]
    Ctrl --> Valve[Control Valve]
    Valve --> Controlled_Stream[Controlled Flow Stream]
    Controlled_Stream --> Controlled_PV
```

**Key Points**

- The "wild" stream is typically a flow that cannot be conveniently controlled or is dictated by an upstream process (e.g., a feed rate set by an upstream unit), while the "controlled" stream (e.g., an additive, catalyst, or reagent) is adjusted to maintain the desired ratio.
- The ratio setpoint $R$ is usually operator-adjustable, allowing the process recipe or blend ratio to be changed without redesigning the control scheme itself.
- Ratio control is a form of feedforward control (introduced under open-loop vs. closed-loop control) — it reacts to the measured wild flow directly rather than waiting for a downstream quality deviation to be detected.

**Example**

A common application is fuel-to-air ratio control in a combustion process, where air flow may be the wild variable (determined by combustion demand) and fuel flow is ratio-controlled to maintain a target air-fuel ratio for combustion efficiency and emissions control.

```text
// Simplified ratio control pseudocode
Wild_Flow_PV := ReadTransmitter(Air_Flow_Sensor);
Ratio_SP := 14.7;  // e.g., target air-fuel mass ratio
Controlled_Flow_SP := Wild_Flow_PV / Ratio_SP;

Error := Controlled_Flow_SP - Fuel_Flow_PV;
Fuel_Valve_Output := PID_Compute(Error);
```

[Inference] The specific ratio value and units (mass ratio, volumetric ratio, or a normalized index) depend entirely on the process chemistry and instrumentation involved, so numeric ratio setpoints such as the one above are illustrative rather than universally applicable.

**Ratio Control Variants**

- **Uncompensated ratio control**: The ratio setpoint is a fixed constant, without adjustment for other conditions.
- **Compensated ratio control**: The ratio setpoint itself is dynamically adjusted based on a secondary measurement — for example, adjusting a fuel-air ratio setpoint based on measured exhaust oxygen concentration to maintain optimal combustion across varying fuel quality or ambient conditions.

### Combining Cascade and Ratio Control

**Key Points**

- These architectures are not mutually exclusive: a ratio-controlled flow setpoint can itself serve as the setpoint for an inner cascaded flow loop, layering both concepts in a single control strategy.
- [Inference] In practice, blending, dosing, and combustion control applications frequently combine ratio control (to compute the target flow) with a fast inner flow-control loop (to actually achieve that flow reliably against supply pressure variations) — effectively a cascade structure where the primary "controller" is a ratio calculation rather than a PID block.

```mermaid
flowchart LR
    Wild[Wild Flow] --> RatioCalc["Ratio Calculation x R"]
    RatioCalc --> InnerSP[Inner Flow Setpoint]
    InnerSP --> InnerCtrl[Inner Flow PID Controller]
    InnerPV[Inner Flow PV] --> InnerCtrl
    InnerCtrl --> Valve[Control Valve]
    Valve --> Flow[Controlled Flow Stream]
    Flow --> InnerPV
```

### Comparative Summary

| Characteristic | Cascade Control | Ratio Control |
| --- | --- | --- |
| Structure | Nested primary/secondary PID loops | Feedforward multiplier relating two flows |
| Primary benefit | Rejects disturbances entering the inner loop before they affect the outer variable | Maintains a fixed proportional relationship between two variables |
| Typical variables | Temperature (outer) / flow or pressure (inner) | Two flow streams (wild and controlled) |
| Requires | Fast, well-behaved secondary loop dynamics | Reliable, accurate measurement of the wild variable |

### Practical Design Considerations

**Key Points**

- Both structures depend on accurate, low-noise measurement of the variables involved — a noisy wild-flow measurement in ratio control directly propagates as noise into the controlled flow setpoint, and a poorly performing secondary loop in cascade control undermines the entire primary loop's benefit.
- Bumpless transfer logic (introduced under PID tuning) is particularly important in cascade loops: when the secondary loop is switched from manual to cascade mode, the transition must not introduce a setpoint discontinuity that disturbs the process.
- [Inference] Both cascade and ratio structures add engineering and commissioning complexity relative to a single PID loop, so they are generally justified specifically where a single-loop PID cannot adequately reject a known, identifiable disturbance pathway or maintain a required proportional relationship.

**Next Steps**

- Feedforward control combined with feedback trim (introduced under open-loop vs. closed-loop control)
- Override (select) control for constraint handling in multivariable processes
- Model Predictive Control (MPC) for coordinated multivariable control beyond cascade/ratio structures
- Combustion control and emissions-related compensated ratio schemes
- Instrumentation accuracy and its propagated effect on ratio control precision