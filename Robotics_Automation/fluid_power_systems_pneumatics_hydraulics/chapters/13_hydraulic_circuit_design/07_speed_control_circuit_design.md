## Speed Control Circuit Design


### Overview

Speed control circuits regulate actuator velocity by controlling the rate of fluid flow into or out of a cylinder or motor. Since actuator speed is directly proportional to flow rate ($v = Q/A$ for cylinders, $N = Q/D$ for motors), speed control is fundamentally flow control. Three primary metering configurations exist — meter-in, meter-out, and bleed-off — each with distinct performance characteristics, efficiency profiles, and suitability for different load conditions.

### Fundamental Relationship

For a hydraulic cylinder, extension/retraction speed relates to flow and piston area as:

$$v = \frac{Q}{A}$$

For a hydraulic motor, rotational speed relates to flow and displacement as:

$$N = \frac{Q}{D}$$

Where $Q$ is flow rate, $A$ is effective piston area, $D$ is motor displacement per revolution, and $v$/$N$ are linear/rotational speed respectively. Controlling actuator speed therefore requires controlling $Q$ delivered to (or allowed to leave) the actuator.

### Meter-In Circuits

#### Operating Principle

A flow control valve is placed in the line feeding the actuator (upstream of the cylinder/motor inlet), restricting the flow rate entering the actuator regardless of pump output. Excess pump flow beyond what the metering valve allows is diverted across a relief valve back to tank.

**Key Points**

- Effective and precise for resistive (opposing) loads, where the load acts against the direction of motion (e.g., lifting a weight, extending against friction).
- Poor performance for overrunning loads (loads that pull the actuator faster than commanded, e.g., lowering a weight), since the load can pull ahead of the metered flow, causing cavitation on the cylinder inlet side and erratic, jerky motion.
- Requires a relief valve to handle excess pump flow, resulting in throttling losses (heat generation) when the metering valve is significantly restricting flow relative to pump output.

#### Circuit Example: Meter-In Speed Control

**Example**

1. Pump delivers flow toward the directional control valve.
2. A flow control valve (often a pressure-compensated type) is installed in the line to the cylinder's cap-side (extend) port.
3. As the flow control valve restricts flow, excess pump output is diverted across the system relief valve to tank.
4. Cylinder extends at a speed set by the flow control valve's orifice setting, independent of load variation (with a pressure-compensated valve) up to the valve's compensation range limit.

```mermaid
flowchart LR
    P[Pump] --> DCV[Directional Control Valve]
    DCV --> FCV[Flow Control Valve - Meter-In]
    FCV --> Cyl[Cylinder Cap Side]
    Cyl -->|Rod Side Return| DCV
    DCV --> Tank[Tank]
    P -.excess flow.-> RV[Relief Valve]
    RV --> Tank
```

### Meter-Out Circuits

#### Operating Principle

A flow control valve is placed in the return line from the actuator (downstream of the cylinder/motor outlet), restricting the rate at which fluid can leave the actuator. This creates a controlled back-pressure that resists the load, providing stable speed control even under overrunning load conditions.

**Key Points**

- Superior control for overrunning loads, since the metering valve maintains back-pressure on the actuator outlet, preventing the load from running away regardless of load direction relative to motion.
- Generates more heat than meter-in for a given restriction, since the valve throttles flow that is at or near full system pressure (having just exited the actuator) rather than throttling supply-side flow before pressure buildup.
- Subjects the actuator's rod-side seals to elevated back-pressure continuously during metered motion, a factor in seal selection and rated pressure.
- Preferred default choice in circuits where load direction (resistive vs. overrunning) may vary or is uncertain, due to consistent behavior across both load types.

#### Circuit Example: Meter-Out Speed Control

**Example**

1. Pump delivers flow through the directional control valve to the cylinder's cap-side (extend) port at full available flow.
2. A flow control valve is installed in the rod-side return line.
3. As the cylinder extends, return flow from the rod side is restricted, creating back-pressure that controls extension speed regardless of whether the load resists or assists motion.
4. Excess pump flow (beyond what the cylinder can accept while being speed-limited by the meter-out valve) is diverted across the relief valve.

```mermaid
flowchart LR
    P[Pump] --> DCV[Directional Control Valve]
    DCV --> Cyl[Cylinder Cap Side]
    Cyl -->|Rod Side| FCV[Flow Control Valve - Meter-Out]
    FCV --> DCV
    DCV --> Tank[Tank]
    P -.excess flow.-> RV[Relief Valve]
    RV --> Tank
```

### Bleed-Off Circuits

#### Operating Principle

A flow control valve is installed in parallel with the actuator supply line, diverting a controlled portion of pump flow directly to tank before it reaches the directional control valve and actuator. The remaining flow (pump output minus bleed-off flow) proceeds to the actuator.

$$Q_{actuator} = Q_{pump} - Q_{bleed}$$

**Key Points**

- More energy-efficient than meter-in or meter-out for resistive loads, since it does not require the relief valve to handle excess flow at full system pressure — the diverted flow bypasses at whatever pressure is needed to overcome the load, not full relief setting.
- Does not provide precise speed control under overrunning loads, since it exerts no control over the return/outlet side of the actuator.
- Speed accuracy is more sensitive to load variation than meter-in/meter-out with pressure-compensated valves, since bleed-off flow diversion is influenced by actuator back-pressure.
- Best suited to applications prioritizing energy efficiency over precise speed regulation under variable load, such as simple resistive-load feed circuits.

#### Circuit Example: Bleed-Off Speed Control

**Example**

1. Pump flow splits at a tee: one path to the directional control valve and cylinder, one path through a bleed-off flow control valve directly to tank.
2. Increasing the bleed-off valve's opening diverts more flow to tank, reducing flow (and therefore speed) delivered to the cylinder.
3. System operates near the actual load-required pressure rather than full relief pressure, improving efficiency for resistive loads.

```mermaid
flowchart LR
    P[Pump] --> Tee((Tee))
    Tee --> DCV[Directional Control Valve]
    Tee --> FCV[Flow Control Valve - Bleed-Off]
    FCV --> Tank[Tank]
    DCV --> Cyl[Cylinder]
    Cyl --> DCV
    DCV --> Tank
```

### Comparison of Metering Configurations

| Characteristic | Meter-In | Meter-Out | Bleed-Off |
| --- | --- | --- | --- |
| Resistive load control | Excellent | Good | Good |
| Overrunning load control | Poor (cavitation risk) | Excellent | Poor |
| Energy efficiency | Moderate (relief losses) | Lower (higher throttling losses) | Higher (for resistive loads) |
| Heat generation | Moderate | Higher | Lower (resistive loads) |
| Speed stability under load variation | Good (with pressure compensation) | Very good | Fair |
| Typical application | Feed/clamp with known resistive load | Lowering/overrunning loads, variable load direction | Simple resistive-load, efficiency-focused circuits |

### Pressure-Compensated Flow Control Valves

#### Operating Principle

A pressure-compensated flow control valve maintains a constant flow rate despite variation in load-induced pressure by internally regulating the pressure drop across its metering orifice to a constant value, using an internal compensator spool.

**Key Points**

- Eliminates speed variation with changing load, unlike a simple fixed-orifice (needle valve) flow control, whose flow rate — and thus actuator speed — varies with pressure differential across the orifice per the orifice flow equation.
- Adds cost and requires a minimum pressure drop across the valve to maintain compensation, slightly reducing available system pressure margin.
- Standard choice in circuits with variable load, particularly meter-in configurations feeding cylinders with changing resistive load through the stroke.

The general orifice flow relationship illustrating why compensation matters:

$$Q = C_d \cdot A_o \cdot \sqrt{\frac{2\Delta P}{\rho}}$$

Where $C_d$ is the discharge coefficient, $A_o$ is orifice area, $\Delta P$ is pressure drop across the orifice, and $\rho$ is fluid density. Without compensation, flow (and thus speed) varies with the square root of $\Delta P$, which itself changes as load pressure changes.

### Speed Control in Motor Circuits

**Key Points**

- Meter-in and meter-out principles apply equally to hydraulic motor circuits, though meter-out (or counterbalance valve use) is strongly preferred for overrunning loads such as a winch lowering a suspended load.
- Variable-displacement motors provide an alternative, non-throttling speed control method by directly varying motor displacement ($D$) rather than metering flow, improving efficiency at the cost of motor complexity and cost.
- Electro-hydraulic proportional flow control (proportional valves driven by a controller) is increasingly used in motor speed control for programmable acceleration/deceleration profiles.

### Common Design Pitfalls

**Key Points**

- Using meter-in control on an application with an overrunning load phase (even briefly) risks cylinder cavitation and violent, uncontrolled motion once the load overtakes the metered flow.
- Selecting a non-pressure-compensated (needle-type) flow control valve in an application with significant load variation results in inconsistent actuator speed throughout the stroke or across different load conditions.
- Neglecting heat generation from meter-out circuits in continuous-duty applications can lead to excessive fluid temperature rise, requiring larger reservoirs or dedicated cooling.
- Bleed-off circuits used on applications with load direction reversal (resistive to overrunning) provide inadequate control during the overrunning phase, similar to meter-in limitations.

### Conclusion

Speed control circuit design requires matching the metering configuration to load characteristics: meter-in for straightforward resistive loads, meter-out for overrunning or variable-direction loads, and bleed-off where energy efficiency is prioritized for purely resistive applications. Pressure-compensated flow control valves are standard practice wherever load pressure varies significantly during the motion cycle, ensuring consistent, predictable actuator speed.

**Related Topics**

- Counterbalance valves for overrunning load control
- Pressure-compensated vs. non-compensated flow control valve construction
- Proportional and servo valve-based electrohydraulic speed control
- Regenerative circuits for increasing extension speed
- Variable-displacement pump and motor speed control strategies
- Heat generation and thermal management in throttled hydraulic circuits