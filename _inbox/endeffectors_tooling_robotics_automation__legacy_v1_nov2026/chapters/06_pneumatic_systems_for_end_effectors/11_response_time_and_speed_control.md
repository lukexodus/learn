## Response Time and Speed Control


### Introduction and Scope

In a pneumatic end effector (parallel and angular grippers, vacuum ejector systems, pneumatic tool changers, small linear slides, clamps, and compliance devices), two properties set the achievable cycle time:

- **Response time:** the delay between a command (a digital output switching a valve) and the moment the actuator begins to move or reaches a useful force.
- **Speed control:** how the actuator's velocity, acceleration, and end-of-travel behavior are shaped once motion has started.

Compressed air is compressible, its flow is nonlinear, and the supply path (valve, tubing, fittings, rotary joints, tool changer pass-through) adds volume and restriction. A pneumatic end effector therefore behaves differently from an electric one, and several effects usually have to be traded against each other:

- Faster motion means higher impact energy, jaw bounce, and wear.
- Shorter tubing means more mass on the robot wrist (if valves are moved onto the tool).
- Higher supply pressure means more force and speed, but also more air consumption and noise.

Quoted values below are typical ranges for orientation only. Actual behavior varies with manufacturer, product series, installation, temperature, and air quality. Always verify against datasheets and measure on the real system.

### Anatomy of Pneumatic Response Time

The total time from command to settled actuator is the sum of several phases. Some are dead time, where nothing moves yet, and the rest is motion.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img" aria-labelledby="rt-title">
<title id="rt-title">Pneumatic Response Time Breakdown (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pneumatic Response Time Breakdown (svg_diagram)</text>
<rect x="20" y="50" width="80" height="70" fill="#fde68a" stroke="#92400e" />
<text x="60" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Coil</text>
<text x="60" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_elec</text>
<rect x="100" y="50" width="110" height="70" fill="#fed7aa" stroke="#9a3412" />
<text x="155" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valve shift</text>
<text x="155" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_valve</text>
<rect x="210" y="50" width="130" height="70" fill="#bfdbfe" stroke="#1e40af" />
<text x="275" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Line fill</text>
<text x="275" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_line</text>
<rect x="340" y="50" width="120" height="70" fill="#c7d2fe" stroke="#3730a3" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pressure rise</text>
<text x="400" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_p</text>
<rect x="460" y="50" width="160" height="70" fill="#bbf7d0" stroke="#166534" />
<text x="540" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stroke / jaw travel</text>
<text x="540" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_stroke</text>
<rect x="620" y="50" width="80" height="70" fill="#e9d5ff" stroke="#6b21a8" />
<text x="660" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Settling</text>
<text x="660" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t_settle</text>
<path d="M20 135 H460 M20 128 V142 M460 128 V142" stroke="#111111" fill="none" />
<text x="240" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dead time (no visible motion)</text>
<path d="M460 135 H700 M460 128 V142 M700 128 V142" stroke="#111111" fill="none" />
<text x="580" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Motion and settling</text>
<line x1="20" y1="190" x2="705" y2="190" stroke="#111111" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="20" y="208" font-family="Arial, sans-serif" font-size="12" fill="#111111">command</text>
<text x="660" y="208" font-family="Arial, sans-serif" font-size="12" fill="#111111">time</text>
<text x="20" y="236" font-family="Arial, sans-serif" font-size="12" fill="#111111">Levers: valve type and size, valve-to-actuator distance, tube ID, regulated pressure,</text>
<text x="20" y="254" font-family="Arial, sans-serif" font-size="12" fill="#111111">flow control settings, cushioning, and the moving mass of the end effector.</text>
</svg>

$$t_{total} = t_{elec} + t_{valve} + t_{line} + t_{p} + t_{stroke} + t_{settle}$$



$$t_{dead} = t_{elec} + t_{valve} + t_{line} + t_{p}$$

| Phase | Symbol | Typical order of magnitude | Main levers |
| --- | --- | --- | --- |
| Control signal and coil energization | $t_{elec}$ | 1–10 ms | Driver voltage, peak-and-hold drive, I/O scan time |
| Spool or poppet shift | $t_{valve}$ | about 3–30 ms (type dependent) | Direct-acting vs pilot-operated, pilot pressure, valve size |
| Line propagation and fill | $t_{line}$ | about 1–50 ms | Tube length and inner diameter, fittings, manifold passages |
| Pressure build-up to breakaway | $t_{p}$ | about 5–100 ms | Chamber and dead volume, conductance, seal friction, load |
| Stroke or jaw travel | $t_{stroke}$ | tens to hundreds of ms | Bore, pressure, flow controls, load |
| Deceleration and settling | $t_{settle}$ | about 5–50 ms | Cushioning, stops, damping, jaw bounce |
| Force build-up and confirmation | $t_{grip}$ | about 5–50 ms | Regulated pressure, sensor debounce, switch hysteresis |

Valve datasheets often list ON and OFF switching times separately, and the OFF time is frequently longer because the return spring and exhaust path dominate. Many datasheet figures are measured at specified pressure, with no load and a defined tube length, so installed behavior is usually slower. Standards such as ISO 12238 describe how directional valve shifting time is measured. Check the current edition for the exact method.

Pressure waves travel at roughly the speed of sound ($c \approx 343$ m/s at 20 °C), so pure wave propagation in a 2 m tube costs only about 6 ms. In practice, the time needed to move enough air mass through the tube and fittings to raise the pressure dominates the line delay.

### Physical Fundamentals

#### Force Balance of a Double-Acting Actuator

$$p_1 A_1 - p_2 A_2 - F_f - F_L = m\,\ddot{x}$$

Here $p_1, A_1$ are the driving chamber pressure and area, $p_2, A_2$ are the exhaust chamber pressure and area (reduced by the rod area), $F_f$ is friction, $F_L$ is the external load (including gravity), and $m$ is the moving mass.

#### Compressible Flow Through a Restriction

For air ($\kappa \approx 1.4$), flow through an orifice or valve becomes choked (sonic) when the downstream-to-upstream absolute pressure ratio falls below the critical ratio:

$$\left(\frac{p_2}{p_1}\right)_{crit} = \left(\frac{2}{\kappa+1}\right)^{\frac{\kappa}{\kappa-1}} \approx 0.528$$

Choked mass flow depends only on upstream conditions:

$$\dot{m} = C_d A\, p_1 \sqrt{\frac{\kappa}{R T_1}}\left(\frac{2}{\kappa+1}\right)^{\frac{\kappa+1}{2(\kappa-1)}}$$

Choked flow is why opening a valve further past a point gives diminishing returns, and why the supply pressure matters so much for fill speed.

#### ISO 6358 Flow Characterization

Pneumatic components are commonly rated by two parameters from ISO 6358:

- **Sonic conductance $C$** in dm³/(s·bar), referenced to ANR conditions.
- **Critical pressure ratio $b$**.

For $p_2/p_1 \le b$ (choked):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}$$

For $p_2/p_1 > b$ (subsonic):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}\sqrt{1-\left(\frac{p_2/p_1 - b}{1-b}\right)^2}$$

In practical sizing, the free-air volumetric flow in L/s is approximately $Q_{ANR} \approx C\,p_1\,\sqrt{T_0/T_1}\,\sqrt{1-\left(\frac{p_2/p_1 - b}{1-b}\right)^2}$, with $p_1$ in bar (absolute) and a non-choked pressure ratio. When flow is choked, the final square-root factor is 1.

Cv and Kv ratings (liquid-derived coefficients) are also common on datasheets. Their conversion to $C$ and $b$ is approximate, so prefer ISO 6358 data where available.

**Series elements.** When several components are in series (valve, tube, fittings, flow control), the equivalent conductance is lower than any single element. A common approximation is $1/C_{eq}^2 = \sum 1/C_i^2$. [Inference] This is most reasonable when the elements have similar $b$ values, and the real result should be verified by measurement.

#### Steady Cylinder Velocity

Ignoring transients and leakage, the piston velocity is set by the actual volumetric flow at chamber conditions:

$$v \approx \frac{Q_{chamber}}{A}$$

The free-air flow $Q_{ANR}$ needed is the chamber flow multiplied by the absolute chamber pressure divided by atmospheric pressure:

$$Q_{ANR} = A\,v\,\frac{p_{c}}{p_{atm}}$$

#### Chamber Pressure Dynamics

For an ideal-gas chamber with polytropic exponent $n$ (use $\kappa$ for an adiabatic estimate):

$$\frac{dp}{dt} = \frac{nRT}{V}\left(\dot{m}_{in} - \dot{m}_{out}\right) - \frac{n\,p}{V}\frac{dV}{dt}$$

The second term shows that as the piston moves and the chamber volume grows, pressure falls. This is why a cylinder with an undersized supply path slows down during the stroke.

#### Fill-Time Estimate (Choked Phase)

To estimate how long it takes to raise a chamber of volume $V_c$ (in dm³) from $p_0$ to a target $p_t$ (both absolute, in bar) through a path with sonic conductance $C$ at supply pressure $p_s$ (absolute, bar):

$$t_{fill} \approx \frac{V_c\,(p_t - p_0)}{p_{atm}\;C\;p_s}$$

This assumes choked inflow throughout, so it is a lower bound. Once the chamber pressure exceeds roughly $b\,p_s$, inflow becomes subsonic and the real fill is slower.

### Speed Control Techniques

#### Meter-Out (Exhaust Throttling)

The supply air enters the driven chamber freely (through the check valve in a one-way flow control), while the exhaust from the opposite chamber is throttled by the needle.

- **Advantages:** both chambers stay pressurized, which stiffens the actuator. Speed is much less sensitive to load changes, resists overrunning (pulling) loads, and reduces stick-slip at low speeds.
- **Drawbacks:** the exhaust-side pressure can intensify. Because the rod reduces the annular area, the exhaust-chamber pressure at light load can approach $p_1 A_1 / A_2$, which exceeds supply pressure. For a 32 mm bore with a 12 mm rod, $A_1/A_2 \approx 1.16$.
- **Use:** the default choice for double-acting cylinders and double-acting grippers.

#### Meter-In (Supply Throttling)

The supply into the driven chamber is throttled, and the exhaust flows freely.

- **Advantages:** simple, no pressure intensification, and suitable for single-acting (spring-return) cylinders where only the supply side can be throttled.
- **Drawbacks:** speed varies with load. An overrunning load can pull the piston ahead of the air supply, causing uncontrolled motion. Stick-slip is more likely at low speed.
- **Use:** single-acting actuators, very small volumes, and cases where a controlled pressure rise is wanted, for example to limit the initial impact of a clamp.

| Aspect | Meter-out | Meter-in |
| --- | --- | --- |
| Speed stability under varying load | Good | Poor to moderate |
| Overrunning (pulling) load | Controlled | Risk of runaway |
| Single-acting cylinders | Not applicable | Standard method |
| Pressure intensification risk | Yes (annular exhaust) | No |
| Low-speed smoothness | Better | Prone to stick-slip |
| Typical end-effector use | Double-acting grippers, slides | Single-acting grippers, small clamps |

#### Flow Control Valve (Speed Controller) Selection and Placement

A one-way flow control valve combines an adjustable needle with a check valve that allows free flow in the bypass direction.

- **Cylinder-mounted (direct-in-port, banjo, or elbow) types:** screw straight into the actuator port. They minimize the air volume between the throttle and the piston, giving the most repeatable and stable speed control. On compact end effectors this is the preferred option.
- **In-line types:** inserted in the tube. They are easier to fit in some layouts but leave extra volume between the throttle and the actuator.
- **Sizing:** choose a controller whose fully open conductance is not the system bottleneck. A controller sized for the actuator port thread and the target flow range gives finer adjustment and better resolution.
- **Resolution:** as a practical rule of thumb, aim for the final setting to sit at a mid-range needle position rather than nearly closed, where small adjustments produce large speed changes.
- **Locking:** use lock nuts or tamper-resistant needles so settings survive vibration from robot motion.

#### Quick Exhaust Valves

A quick exhaust valve placed directly at the actuator port lets the exhaust bypass the tubing and the main valve and vent to atmosphere through a large port near the cylinder.

- It can substantially increase speed in the vented direction and shortens exhaust time.
- If it is fitted on the same port where meter-out throttling is wanted, the throttling is bypassed. Use it only on the direction that should be fast, or combine it with throttling arranged for the other direction.
- It reduces back pressure, so the cushioning and load-holding behavior changes. Re-verify impact at end of travel.
- Noise increases, and a silencer is usually necessary.

#### Pressure Regulation for Speed and Force

- Lowering regulated pressure reduces both force and, usually, speed. A dedicated regulator per direction (dual-pressure circuits) allows a fast, full-pressure grip with a gentler, lower-pressure release or return.
- Lower pressure reduces the pressure drop across the valve, which can lower flow (the subsonic regime), so speed does not scale linearly with pressure.
- A stable supply is essential. Repeatable response requires repeatable pressure.

#### Cushioning and Deceleration

Kinetic energy at end of travel is:

$$E_k = \tfrac{1}{2}\,m\,v^2$$

- **Adjustable pneumatic cushioning:** traps air near end of stroke and bleeds it through an adjustable orifice. Tightening the screw increases deceleration distance and time, which costs cycle time.
- **Fixed elastomer cushions or stops:** simple and compact but limited in energy capacity.
- **External shock absorbers:** handle higher energy and give smoother deceleration. They add mass and installation complexity.
- Compare $E_k$ and the effective moving mass with the cushion or stop rating in the actuator datasheet. Exceeding it shortens service life and can shake sensors loose.

For grippers, jaw velocity at contact matters. Slowing the final closing speed, for example with a flow control on the closing port, reduces rebound and prevents marking or dropping delicate parts.

#### Valve and Tubing Optimization

- **Shorten the path:** mount the control valve as close to the actuator as practical. Dead volume between valve and actuator must be filled and exhausted every cycle.
- **Increase conductance:** use larger-bore tubing and fittings where flow is limiting, but not larger than needed, since larger tubes add volume.
- **Minimize restrictions:** each elbow, push-in fitting, and rotary joint adds restriction. Tool changers and rotary unions can have small pass-through ports that limit flow.
- **Match valve to actuator:** an oversized valve adds cost and mass, an undersized one throttles the stroke.
- **Valve on tool vs. on robot arm:**

| Option | Response | Moving mass at wrist | Notes |
| --- | --- | --- | --- |
| Valves mounted on the end effector | Faster (short lines) | Higher | Needs electrical lines through the tool interface |
| Valves on forearm or cell manifold | Slower (long lines) | Lower | Easier maintenance, fewer wires in the tool |

#### Local Air Buffering

A small accumulator close to the end effector supplies burst flow during the stroke and limits supply pressure sag, which would otherwise make the stroke slower than expected when other consumers draw air. Size the buffer so the pressure drop during one stroke stays small relative to the supply pressure.

#### Proportional and Servo-Pneumatic Control

When on/off valves with needle throttles are not enough, proportional components give controllable, repeatable speed or force:

- **Proportional pressure regulators:** a setpoint voltage or current sets the output pressure. They allow adjustable grip force and speed profiles per part type.
- **Proportional flow or directional valves (for example 5/3 types):** meter flow continuously. With a position sensor, they enable closed-loop servo-pneumatic positioning. Typical control approaches combine PID with velocity and acceleration feedforward, friction compensation, and dead-band compensation.
- **High-speed on/off valves with PWM:** approximate proportional behavior by modulating the duty cycle. Usable switching frequency depends strongly on the valve, and noise and wear rise with frequency.
- The achievable positioning accuracy and bandwidth depend on valve dynamics, friction, tube volumes, and sensor quality. Compressibility makes high stiffness and high bandwidth hard to achieve, so [Inference] sub-millimeter positioning is attainable on well-built systems but should be validated per application.

#### Vacuum and Suction Systems

Vacuum end effectors have their own response behavior, with two main phases: **evacuation (attach)** and **release (blow-off)**.

For a vacuum generator with approximately constant effective pumping speed $S$ evacuating a volume $V$ from $p_1$ to $p_2$ (absolute pressures):

$$t_{evac} \approx \frac{V}{S}\,\ln\frac{p_1}{p_2}$$

Ejector pumping speed falls as the vacuum level increases, so this is an optimistic estimate and the real time is longer.

Practical levers:

- Minimize the volume between the generator and the cups. Mount the ejector at or near the tool.
- Match nozzle size and supply pressure to the generator's rated optimum, since oversupplying pressure can reduce efficiency in some designs.
- Use bellows cups where height compensation is needed, but remember their larger and more flexible volume increases evacuation time.
- Leaky or porous parts reduce achievable vacuum and extend evacuation time.
- Release time is controlled by the blow-off pulse. Adjustable blow-off flow and duration prevent both slow release and parts being blown away.
- Clogged filters raise flow resistance. Maintenance directly affects response time.
- Vacuum switch setpoint and hysteresis determine when the control declares the part gripped. Setting the threshold too high adds time, and too low risks premature motion.

#### Gripper-Specific Considerations

Required clamping force rises with robot acceleration. For a friction-type grip:

$$F_{grip} \ge \frac{m\,(g + a)\,S_f}{\mu\,n_f}$$

where $m$ is part mass, $a$ the peak acceleration (or the vector sum for multi-axis motion), $S_f$ a safety factor, $\mu$ the friction coefficient between jaw and part, and $n_f$ the number of friction surfaces (for example 2 for a two-jaw gripper), with $F_{grip}$ taken as the force per jaw. Faster robot motion needs more grip force, which needs higher pressure or a larger gripper. Higher pressure adds closing speed and impact.

Datasheet closing and opening times are typically given at a specified pressure without payload. Part contact, fingers with added mass, and long finger geometry increase the effective times.

### Reference Circuit

The following circuit shows a 5/2 solenoid valve driving a double-acting actuator with meter-out speed controllers on both ports.

```mermaid
flowchart LR
    S["Supply 0.6 MPa"] --> FRL["Filter and regulator"]
    FRL --> V["5/2 solenoid valve"]
    V -->|"Port A: extend air"| FA["Speed controller A: free flow in, throttled exhaust out"]
    V -->|"Port B: retract air"| FB["Speed controller B: free flow in, throttled exhaust out"]
    FA --> CAP["Cylinder cap-end chamber"]
    FB --> ROD["Cylinder rod-end chamber"]
    CAP --- PIS["Piston and rod"]
    ROD --- PIS
    PIS --> SEN["Position sensors at end positions"]
    SEN --> PLC["Controller input"]
```

Each speed controller is mounted so its needle throttles air leaving the chamber while the check valve passes air entering. This gives meter-out behavior in both directions. Controller A therefore sets the retraction speed (when cap-end air exhausts), and Controller B sets the extension speed. Orientation conventions differ between manufacturers, so verify on the product drawing.

### Design Workflow

```mermaid
flowchart TD
    A["Define required cycle time and moving mass"] --> B["Calculate required velocity and flow"]
    B --> C["Select actuator and supply pressure"]
    C --> D["Size valve and tubing from conductance"]
    D --> E{"Load type?"}
    E -->|"Single-acting or very light load"| F["Meter-in speed control"]
    E -->|"Double-acting or overrunning load"| G["Meter-out speed control"]
    F --> H["Check impact energy against cushion rating"]
    G --> H
    H --> I{"Cycle time met?"}
    I -->|"No"| J["Shorten lines, add quick exhaust, raise pressure, or enlarge valve"]
    J --> D
    I -->|"Yes"| K["Measure, tune, and lock settings"]
    K --> L["Document final settings and verify at min and max load"]
```

### Worked Calculations

**Example**

*Sizing the supply path for a pneumatic slide on an end effector.*

Given: 32 mm bore, 12 mm rod, 100 mm stroke, horizontal, moving mass 3 kg, supply 0.6 MPa gauge (about 7.0 bar absolute), target extension time 0.25 s.

1. **Average velocity:** $v = 0.100 / 0.25 = 0.4$ m/s.
2. **Piston area:** $A = \frac{\pi}{4}(32\ \text{mm})^2 \approx 804\ \text{mm}^2 = 8.04\times10^{-4}\ \text{m}^2$.
3. **Chamber flow:** $Q = A\,v = 8.04\times10^{-4} \times 0.4 \approx 3.22\times10^{-4}$ m³/s $= 0.322$ L/s.
4. **Free-air flow**, assuming a working chamber pressure of about 3.5 bar absolute:



   $$Q_{ANR} \approx 0.322 \times \frac{3.5}{1.013} \approx 1.11\ \text{L/s} \approx 67\ \text{L/min}$$
5. **Required sonic conductance**, assuming $b \approx 0.35$ and a pressure ratio $p_2/p_1 = 3.5/7.0 = 0.5$ (subsonic):



   $$\sqrt{1-\left(\frac{0.5-0.35}{0.65}\right)^2} = \sqrt{1-0.0533} \approx 0.973$$



   $$C_{req} \approx \frac{1.11}{7.0 \times 0.973} \approx 0.163\ \text{dm}^3/(\text{s·bar})$$
6. **Margin:** applying a factor of 1.5 for fittings, tubing, and friction gives a design target of roughly $C_{eq} \ge 0.25$.
7. **Series check:** with a valve of $C = 0.5$ and a tube-and-fitting set of $C = 0.4$:



   $$\frac{1}{C_{eq}^2} = \frac{1}{0.5^2} + \frac{1}{0.4^2} = 4 + 6.25 = 10.25 \Rightarrow C_{eq} \approx 0.31$$

   This meets the target of 0.25 [Inference, since the series rule is an approximation].
8. **Impact energy:** $E_k = \tfrac{1}{2}(3)(0.4)^2 = 0.24$ J. Compare this to the cushion or stop rating.
9. **Exhaust intensification check:** $A_1/A_2 = 804/(804-113) \approx 1.16$, so with meter-out and light load the exhaust-chamber pressure can approach about 1.16 times the regulated supply pressure.

**Output**

| Quantity | Value |
| --- | --- |
| Required average velocity | 0.4 m/s |
| Required free-air flow | about 67 L/min |
| Required conductance (before margin) | about 0.16 dm³/(s·bar) |
| Design target (with margin) | about 0.25 dm³/(s·bar) or higher |
| Impact energy at 0.4 m/s | 0.24 J |

**Example**

*Effect of valve-to-gripper distance on pressure build-up.*

Given: a gripper chamber of 10 mL (0.010 dm³), target 4 bar absolute from atmosphere, supply 7 bar absolute, path conductance $C = 0.2$ dm³/(s·bar), tube inner diameter 4 mm.

- **Valve far from the gripper (2 m tube):** tube volume is $\frac{\pi}{4}(4\ \text{mm})^2 \times 2000\ \text{mm} \approx 25.1$ mL. Total volume is 35.1 mL (0.0351 dm³).



  $$t_{fill} \approx \frac{0.0351 \times (4-1.013)}{1.013 \times 0.2 \times 7} \approx 0.074\ \text{s}$$
- **Valve mounted next to the gripper (0.2 m tube):** tube volume is about 2.5 mL, total about 12.5 mL (0.0125 dm³).



  $$t_{fill} \approx \frac{0.0125 \times (4-1.013)}{1.013 \times 0.2 \times 7} \approx 0.026\ \text{s}$$

**Output**

| Configuration | Estimated lower-bound fill time |
| --- | --- |
| 2 m tube between valve and gripper | about 74 ms |
| 0.2 m tube between valve and gripper | about 26 ms |

The tube holds 2.5 times the air volume of the gripper chamber itself, so shortening the line saves roughly 48 ms per actuation in this estimate. Both figures are lower bounds, because the choked-flow assumption does not hold for the entire fill.

**Example**

*Vacuum evacuation time estimate.*

Given: cup and tube volume 0.1 dm³, ejector pumping speed taken as constant at 0.5 dm³/s, evacuating from 101.3 kPa to 40 kPa absolute (about −61 kPa gauge).

$$t_{evac} \approx \frac{0.1}{0.5}\,\ln\frac{101.3}{40} \approx 0.2 \times 0.929 \approx 0.19\ \text{s}$$

**Output**

The optimistic estimate is about 0.19 s. Because ejector pumping speed falls as vacuum deepens, the real time is longer and should be confirmed by measuring with a vacuum sensor.

**Example**

*Illustrative cycle-time budget for one extend action.*

| Phase | Time (ms) |
| --- | --- |
| Output scan and coil ($t_{elec}$) | 5 |
| Valve shift ($t_{valve}$) | 12 |
| Line fill and pressure rise ($t_{line}+t_p$) | 25 |
| Stroke ($t_{stroke}$) | 250 |
| Settling ($t_{settle}$) | 20 |
| **Total** | **312** |

**Output**

About 42 ms of the 312 ms is dead time before the actuator moves. Issuing the output command early (see the next section) can hide that dead time behind robot motion.

### Control-Side Strategies

- **Sensor-confirmed sequencing:** advance the program on actuator-position or grip-confirmation signals, not on fixed timers. Fixed timers either waste time (conservative) or cause failures (too short) when conditions change.
- **Lead-time triggering:** issue the valve command before the robot reaches its target, based on position or distance along the path. The dead time $t_{dead}$ then overlaps with robot motion. Many robot controllers offer path-triggered or distance-triggered digital outputs for this purpose.
- **Overlapping actions:** begin releasing or closing during final approach where the process tolerates it.
- **Debounce and filtering:** keep sensor debounce short enough that it does not dominate $t_{grip}$, but long enough to reject bounce.
- **Profile switching:** for grippers with a proportional regulator, close at a low-pressure gentle contact setting and then step up to full grip force.
- **Per-recipe parameters:** store pressure and timing values per part type so settings are repeatable across changeovers.

### Measurement and Tuning Procedure

**Instrumentation**

- Pressure transducers at the actuator ports (and, if needed, at the valve outlet).
- Position feedback from end-position sensors, or an analog displacement sensor for full stroke traces.
- A data logger, oscilloscope, or PLC trace capturing the valve command and the sensor response with sub-millisecond to millisecond resolution.
- Measure the delay from valve command to first pressure rise, to first motion, and to end-of-stroke confirmation.

**Tuning steps**

1. Set supply regulation to the intended working pressure and confirm it holds during the stroke.
2. Fit flow controls for meter-out, with needles fully open, and confirm the actuator runs at maximum speed without overshoot problems.
3. Close the needle on one direction at a time until the target stroke time is reached.
4. Adjust cushioning from a tight setting toward open until the stop is smooth without excess settling time.
5. Verify at minimum and maximum expected load, and at minimum expected supply pressure.
6. Record settings (needle turns, regulator pressure, cushion screw position) and lock them.
7. Re-measure after warm-up and after a period of operation, since seal friction and temperature shift speed.

### Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Slow extension or closing | Undersized valve or tubing, low supply pressure, restrictive tool changer or rotary pass-through | Increase conductance, shorten line, raise pressure, inspect pass-through ports |
| Speed differs between directions | Different effective areas (rod), different line lengths, unequal needle settings | Tune each direction separately |
| Jerky or stick-slip motion at low speed | Meter-in on a double-acting cylinder, high seal friction, dry seals | Use meter-out, review lubrication specification, avoid extreme low speeds |
| Hammering at end of stroke | Cushion too open, mass too large, excess speed | Tighten cushion, reduce speed, add shock absorber |
| Cylinder or gripper does not move at low pressure | Breakaway pressure not met, flow control too closed | Open needle, raise pressure, check friction |
| Speed drifts through the day | Supply pressure fluctuation, temperature change, filter clogging | Add local buffer and regulator, check filtration |
| Part dropped during fast robot moves | Grip force or vacuum insufficient for acceleration | Increase grip force, vacuum level, or reduce acceleration |
| Slow vacuum attach | Large dead volume, clogged filter, leaky part, undersized ejector | Shorten lines, clean or replace filter, check seal, resize ejector |
| Part blown away at release | Blow-off too strong or too long | Reduce blow-off flow and duration |
| Excess noise on exhaust | Quick exhaust without silencer | Fit silencers |

### Safety and Reliability

- Follow applicable pneumatic and machine safety requirements such as ISO 4414, and the integration requirements of the robot cell.
- Fast pneumatic motion creates pinch and crush hazards at fingers and clamps. Limit speed and force to what the process needs, and guard accordingly.
- Consider loss of air supply: use grippers with spring or mechanical holding where a dropped part is a hazard, and valves with defined fail positions.
- Release stored pressure before maintenance, including any local accumulator.
- Lock or seal flow control needles to prevent unintended changes.
- Vibration from robot motion can loosen fittings and settings, so use thread locking and secure tubing with strain relief and routing that tolerates the motion range.
- Air quality affects response drift over time. Maintain filtration and follow the actuator manufacturer's lubrication guidance, since changes in lubrication alter friction and speed.

### Common Pitfalls

- Sizing only the actuator and ignoring the conductance of fittings, tool changers, and rotary joints.
- Using in-line flow controls far from the actuator, which leaves large uncontrolled volumes.
- Applying meter-in to double-acting cylinders with variable or pulling loads.
- Adding a quick exhaust valve on the throttled port and then wondering why the speed control no longer works.
- Relying on datasheet response times without accounting for installed tube length and load.
- Using fixed timers instead of sensor confirmation.
- Ignoring exhaust-side pressure intensification with meter-out and a large rod-to-bore ratio.

**Key Points**

- Total response time is dead time (electrical, valve shift, line fill, pressure rise) plus motion and settling. Dead time can often be hidden with lead-time triggering.
- Compressibility and flow nonlinearity (choked vs subsonic flow) mean speed does not scale linearly with pressure or needle position.
- Use ISO 6358 parameters ($C$ and $b$) to size valves and tubing, and remember that series elements lower the overall conductance.
- Meter-out is the standard for double-acting actuators because it gives load-insensitive, stable speed. Meter-in suits single-acting actuators.
- Mount valves and flow controls as close to the actuator as practical, since dead volume must be filled every cycle.
- Control impact energy ($E_k = \tfrac{1}{2} m v^2$) with cushions, stops, or shock absorbers, not only with speed settings.
- Vacuum systems follow their own timing (evacuation and release), driven by volume, ejector pumping speed, and filter condition.
- Verify all estimates by measurement. Behavior varies with product, installation, and operating conditions.

**Conclusion**

Response time and speed in pneumatic end effectors come from the interaction of valve dynamics, air volume, flow conductance, friction, and load. Good designs size the supply path from flow requirements, keep dead volume small, choose the speed-control method to match the load type, manage impact energy deliberately, and use control-side techniques such as lead-time triggering and sensor confirmation to shorten the effective cycle. Proportional and servo-pneumatic components extend the controllable range when fixed throttles are not enough, at the cost of complexity. Measuring the actual response under real conditions remains the final check on any calculation.

**Related Topics**

- ISO 6358 flow characterization and measurement methods
- Directional control valve types, solenoid drive, and peak-and-hold circuits
- Pneumatic gripper types, grip force calculation, and finger design
- Vacuum generators, ejector selection, and suction cup design
- Valve islands, manifolds, and tool changer air passages
- Proportional pressure regulators and servo-pneumatic positioning
- Pressure intensification and exhaust-side sizing
- Shock absorbers and end-of-travel energy management
- Air preparation, filtration, and air quality effects on friction
- Energy efficiency and compressed-air consumption of end effectors
- Sensor integration and grip confirmation strategies
- Safe-state and fail-safe design for pneumatic tooling