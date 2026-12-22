## Motor Sizing and Duty Cycle Analysis


### Role in End-Effector Design

Electric end effectors (parallel and centering grippers, screwdriving and nutrunning heads, dispensing and press-fit tools, Z-compensators, wrist rotators, tool-changer lock actuators) are built around a small motor, a transmission, and a thermal budget. Sizing decides whether the tool:

- Reaches its required **force, torque, speed, and stroke** (kinematic and static adequacy).
- Survives its **duty cycle** without overheating (thermal adequacy).
- Fits the **mass, envelope, and power budget** of the robot flange (system adequacy).

Two properties of end-effector duty cycles make sizing different from general motion-control sizing:

1. **Holding dominates heating.** A gripper often holds force for far longer than it moves. A motor holding torque at standstill dissipates $I^2R$ heat with zero mechanical output.
2. **Cycles are short and intermittent.** Moves last tenths of a second and the cycle may last seconds, so continuous-rating comparisons are misleading, while short thermal transients can still exceed limits if a hold runs long.

Undersizing causes stalls, lost steps, force droop, overheating, and demagnetization. Oversizing adds mass at the end of the arm (reducing robot payload and dynamics), cost, and drive current requirements.

```mermaid
flowchart TD
    A["1. Define task: force, stroke, speed, cycle, environment"] --> B["2. Choose motion profile and cycle timeline"]
    B --> C["3. Choose transmission and ratio (screw lead, gear ratio, pinion diameter)"]
    C --> D["4. Compute load force or torque, friction, and reflected inertia"]
    D --> E["5. Build torque versus time at the motor shaft"]
    E --> F["6. Extract peak torque, peak speed, RMS torque, RMS current"]
    F --> G{"Inside torque-speed envelope with margin?"}
    G -- No --> C
    G -- Yes --> H{"RMS torque and winding temperature within derated limits?"}
    H -- No --> I["Reduce hold current, add lock or brake, change ratio, or upsize motor"]
    I --> C
    H -- Yes --> J{"Voltage, power, regeneration, and gearhead limits satisfied?"}
    J -- No --> C
    J -- Yes --> K["7. Select drive and validate by test: current, temperature, force"]
```

### Requirements Capture

| Parameter | Questions to Answer | Why It Matters |
| --- | --- | --- |
| Grip or process force | Peak force, hold force, force ramp time | Sets hold torque, which often dominates RMS torque |
| Stroke and move time | Distance, allowed time, settling | Sets peak speed and acceleration |
| Payload and orientation | Mass, gravity direction, robot accelerations | Sets friction-grip force and gravity load |
| Cycle | Moves per minute, hold time, idle time | Sets duty factor and thermal averaging |
| Ambient | Temperature, enclosure, heat-sinking to the tool body | Sets thermal derating |
| Supply | Bus voltage, current limit at the tool flange, regeneration path | Sets voltage headroom and peak power |
| Power-off behavior | Must the grip hold without power? | Drives choice of self-locking stage, brake, or latch |
| Control and accuracy | Position resolution, force accuracy, feedback type | Affects ratio, encoder, backlash, and drive choice |
| Mass and envelope | Maximum tool mass, diameter, length | Constrains motor frame and gearhead |
| Life | Cycles per year, service interval | Sets gearhead, screw, and bearing ratings |

### Motion Profiles and Their Demands

For a rest-to-rest move of distance $s$ in time $T$, the profile shape determines peak speed and peak acceleration. Acceleration torque scales with peak acceleration.

**Trapezoidal profile** with symmetric acceleration and deceleration time $t_a$:

$$v_{pk} = \frac{s}{T - t_a}, \qquad a_{pk} = \frac{v_{pk}}{t_a}, \qquad t_{cruise} = T - 2t_a$$

| Profile | Peak Velocity | Peak Acceleration | Comment |
| --- | --- | --- | --- |
| Triangular (bang-bang) | $2s/T$ | $4s/T^2$ | Lowest possible peak acceleration for the move time; abrupt jerk |
| Trapezoidal, thirds | $1.5\,s/T$ | $4.5\,s/T^2$ | Common default; finite jerk steps at corners |
| Cycloidal | $2s/T$ | $2\pi s/T^2 \approx 6.28\,s/T^2$ | Smooth acceleration, higher peak |
| Minimum-jerk quintic | $1.875\,s/T$ | $5.77\,s/T^2$ | Smooth, low vibration |

Smoother profiles reduce vibration and gripper-jaw impact but raise the peak acceleration (and peak torque) for the same move time. Check the peak torque of the chosen profile, not only the average.

### Load Force and Torque Models

#### Friction-Grip Force Requirement

For a part held by friction between $n_f$ contact surfaces with friction coefficient $\mu$, a conservative grip force is:

$$F_{grip} = \frac{S\,m_p\,(g + a_p)}{\mu\,n_f}$$

where $m_p$ is the part mass, $a_p$ the peak acceleration the robot imposes along the worst-case direction, and $S$ a safety factor (commonly 2 or higher, application-dependent). Form-closed grips (shaped jaws that surround the part) need less friction force.

**Example**: $m_p = 1.5$ kg, $\mu = 0.4$, $n_f = 2$, $a_p = 5$ m/s², $S = 2$:

$$F_{grip} = \frac{2 \times 1.5 \times (9.81 + 5)}{0.4 \times 2} \approx 55.5\ \text{N}$$

For collaborative applications, applicable standards and technical specifications (for example ISO 10218 and ISO/TS 15066) may limit gripping force and pressure, which can cap $F_{grip}$ [verify current editions].

#### Torque Required at the Motor

| Transmission | Motor Torque to Produce Load Force $F$ or Torque $T_L$ | Reflected Inertia |
| --- | --- | --- |
| Screw, lead $L$, efficiency $\eta$ (driving) | $T = \dfrac{F\,L}{2\pi\,\eta}$ | $m\left(\dfrac{L}{2\pi}\right)^2$ |
| Screw, load back-driving | $T = \dfrac{F\,L\,\eta'}{2\pi}$ | same |
| Rack and pinion, pinion radius $r$ | $T = \dfrac{F\,r}{\eta}$ | $m\,r^2$ |
| Gearhead, ratio $i$, efficiency $\eta_g$ (driving) | $T = \dfrac{T_L}{i\,\eta_g}$ | $J_L/i^2$ |
| Gearhead, load back-driving | $T = \dfrac{T_L\,\eta_g}{i}$ | $J_L/i^2$ |

A screw is **self-locking** when its lead angle is at or below the thread friction angle. Such screws have forward efficiency below about 50%, and a motor holding force through one needs little or no current once the load is applied. The same friction-wedge principle applies to worm gearing. Self-locking is a friction-dependent property that can erode under vibration, wear, and lubricant changes, so it should not be the sole holding mechanism in safety-relevant functions.

The efficiency applied to each phase depends on **direction of power flow**. When the motor drives the load, divide by $\eta$. When the load drives the motor (overhauling load, braking), multiply by $\eta$ (or $\eta'$), because friction now assists holding.

#### Friction Terms

$$T_f = T_c\,\operatorname{sgn}(\omega) + b\,\omega$$

with Coulomb friction $T_c$ (seals, guides, bearings, preload drag) and viscous friction $b$. Guide and seal friction in small grippers can be a large fraction of cruise torque. Use datasheet or measured breakaway values.

#### Process Loads in Common Tools

- **Screwdriving heads**: final tightening torque, torque ramp-up time, and reaction torque. The motor drives through a gearhead to the bit. The torque profile is a ramp, so use the ramp integral below for RMS.
- **Press-fit and Z-compensation actuators**: force versus stroke curve, with energy per stroke. Peak force may occur at end of stroke where speed is low.
- **Dispensing and pump drives**: viscous load that scales with flow rate, often continuous duty.
- **Wrist and tool-rotation axes**: inertia-dominated, with high acceleration torque and low static load.
- **Tool-changer lock actuators**: infrequent actuation, high locking force, long holds (often through a self-locking or over-center stage).

### Inertia and Ratio Selection

The total inertia seen at the motor shaft is:

$$J_{tot} = J_{rotor} + J_{coupling} + J_{screw\ or\ gear\ input} + J_{load,refl}$$

**Inertia ratio** is $J_{load,refl}/J_{rotor}$. Servo drive vendors commonly recommend keeping it below a few to roughly ten, depending on required bandwidth and mechanical stiffness [Inference: vendor-dependent]. Low ratios improve control stability and make load-side disturbances easier to reject.

**Maximum load acceleration.** For a given motor and a load inertia $J_L$ reflected through a ratio $i$, the motor torque needed for load angular acceleration $\alpha_L$ (ignoring friction and losses) is:

$$T_m = \left(J_m\,i + \frac{J_L}{i}\right)\alpha_L$$

Minimizing over $i$ gives the **optimal ratio**:

$$i_{opt} = \sqrt{\frac{J_L}{J_m}}$$

At that ratio the reflected load inertia equals the rotor inertia. This applies to inertia-dominated rotary axes such as wrist rotators. For screw-driven grippers the load inertia reflected through the lead is usually much smaller than the rotor and screw inertia, so the optimum is not the binding criterion.

**Key Points**

- Reflected linear inertia scales with the square of lead, $m(L/2\pi)^2$. Halving the lead cuts reflected inertia by a factor of 4 while doubling the force per unit torque.
- In small grippers, rotor and screw inertia often dominate acceleration torque, so motion phases can be cheap while the hold phase is expensive.
- Higher gear ratios reduce required motor torque but raise motor speed, back-EMF, and gearhead input-speed stress.

### Torque Versus Time at the Motor Shaft

For a phase with motor-side inertia $J_{ms}$ (rotor, coupling, screw), linear mass $m$, external force $F_{ext}$, and friction force $F_{fr}$:

$$T_{motor}(t) = J_{ms}\,\alpha_m + \frac{L}{2\pi\,\eta}\left(m\,a + F_{fr} + F_{ext}\right)$$

with $\alpha_m = 2\pi a/L$. The motor-side inertia term is not divided by $\eta$. The load-side terms are divided by $\eta$ when the motor drives the load and multiplied by it when the load drives the motor.

Build a table with one row per phase: duration, speed, torque. Typical gripper phases are:

1. Approach: accelerate, cruise, decelerate.
2. Contact and force build: torque ramps to hold torque.
3. Hold: constant torque for the process duration.
4. Release and return: accelerate, cruise, decelerate (mirror torques).
5. Idle: zero or reduced current.

### Motor Technologies and Their Sizing Rules

| Technology | Torque Limit | Speed Behavior | Sizing Guidance |
| --- | --- | --- | --- |
| Brushed DC | Continuous (thermal), peak (commutation, demagnetization) | Roughly linear torque-speed line | Check brush life at high duty; simple to size with $K_t$, $R$ |
| Brushless DC / servo (PMSM) | Continuous (thermal), peak (drive current, demagnetization) | Constant-torque region, then voltage-limited drop | Size by RMS torque and peak torque inside the envelope |
| Stepper (open loop) | Holding torque (static), pull-out torque (falls with speed) | Torque drops rapidly above corner speed; resonance zones | Use dynamic pull-out torque at operating speed with a generous margin (commonly 1.5 to 2 times) [Inference]; no overload recovery |
| Closed-loop stepper | Like stepper, with current boosting under load | Same decay, but lost steps are detected or avoided | Smaller margin acceptable; still derate for heating |
| Voice coil / linear motor | Force constant, thermal limit | Short stroke, direct drive | Size by force RMS and stroke; no transmission |

**DC and brushless motor model.** With torque constant $K_t$ (N·m/A), back-EMF constant $K_e$ (V·s/rad, numerically equal to $K_t$ in SI units for line-to-line values), and terminal resistance $R$:

$$T = K_t\,I, \qquad V = K_e\,\omega + R\,I$$



$$T_{stall} = \frac{K_t\,V}{R}, \qquad \omega_{no\text{-}load} = \frac{V}{K_e}$$

The **motor constant** $K_m = K_t/\sqrt{R}$ (N·m/√W) measures how efficiently the motor converts heat into torque:

$$P_{cu} = I^2 R = \left(\frac{T}{K_m}\right)^2$$

Copper loss rises with the square of torque. A holding torque twice as high costs four times the heat.

**Torque-speed envelope.** The usable region is bounded by:

1. **Peak torque**, set by drive current limit and magnet demagnetization limit.
2. **Continuous torque**, set by thermal limit (usually for a stated ambient and mounting).
3. **Voltage limit**, where back-EMF plus resistive drop reaches the bus voltage, so torque falls with speed.
4. **Mechanical speed limit**, set by bearings, commutation, or gearhead input speed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-label="Torque-Speed Envelope with Cycle Operating Points (svg_diagram)">
<title>Torque-Speed Envelope with Cycle Operating Points (svg_diagram)</title>
<rect width="860" height="400" fill="#ffffff" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold">Torque-Speed Envelope with Cycle Operating Points (svg_diagram)</text>
<line x1="80" y1="330" x2="740" y2="330" stroke="#e0e0e0" />
<line x1="80" y1="267.5" x2="740" y2="267.5" stroke="#eeeeee" />
<line x1="80" y1="205" x2="740" y2="205" stroke="#eeeeee" />
<line x1="80" y1="142.5" x2="740" y2="142.5" stroke="#eeeeee" />
<line x1="80" y1="80" x2="740" y2="80" stroke="#eeeeee" />
<line x1="210" y1="80" x2="210" y2="330" stroke="#eeeeee" />
<line x1="340" y1="80" x2="340" y2="330" stroke="#eeeeee" />
<line x1="470" y1="80" x2="470" y2="330" stroke="#eeeeee" />
<line x1="600" y1="80" x2="600" y2="330" stroke="#eeeeee" />
<line x1="80" y1="330" x2="760" y2="330" stroke="#222222" stroke-width="1.5" />
<line x1="80" y1="80" x2="80" y2="330" stroke="#222222" stroke-width="1.5" />
<text x="80" y="346" text-anchor="middle">0</text>
<text x="210" y="346" text-anchor="middle">1000</text>
<text x="340" y="346" text-anchor="middle">2000</text>
<text x="470" y="346" text-anchor="middle">3000</text>
<text x="600" y="346" text-anchor="middle">4000</text>
<text x="730" y="346" text-anchor="middle">5000</text>
<text x="72" y="334" text-anchor="end">0</text>
<text x="72" y="271.5" text-anchor="end">50</text>
<text x="72" y="209" text-anchor="end">100</text>
<text x="72" y="146.5" text-anchor="end">150</text>
<text x="72" y="84" text-anchor="end">200</text>
<text x="405" y="372" text-anchor="middle">Speed (rpm)</text>
<text x="28" y="205" text-anchor="middle" transform="rotate(-90 28 205)">Torque (mN·m)</text>
<polyline points="80,105 587.7,105 742.1,330" fill="none" stroke="#1565c0" stroke-width="2.5" />
<text x="100" y="97" fill="#1565c0">Peak torque 180 mN·m (drive current limit)</text>
<text x="656" y="188" fill="#1565c0">Voltage-limited, 24 V bus</text>
<line x1="80" y1="255" x2="730" y2="255" stroke="#2e7d32" stroke-width="2" stroke-dasharray="7 4" />
<text x="300" y="248" fill="#2e7d32">Continuous rating 60 mN·m (25 °C ambient)</text>
<line x1="730" y1="80" x2="730" y2="330" stroke="#757575" stroke-dasharray="4 4" />
<text x="736" y="92" fill="#555555">5000 rpm limit</text>
<circle cx="80" cy="230.5" r="6" fill="#ffb74d" stroke="#e65100" stroke-width="1.5" />
<text x="96" y="226" fill="#e65100">Grip hold, 79.58 mN·m at 0 rpm</text>
<circle cx="358.6" cy="301.8" r="5" fill="#90caf9" stroke="#1565c0" stroke-width="1.5" />
<circle cx="358.6" cy="311.7" r="5" fill="#ce93d8" stroke="#6a1b9a" stroke-width="1.5" />
<circle cx="358.6" cy="325" r="5" fill="#b0bec5" stroke="#455a64" stroke-width="1.5" />
<text x="358.6" y="290" text-anchor="middle" fill="#555555">2143 rpm</text>
<text x="372" y="305" font-size="11">Accel 22.57</text>
<text x="372" y="316" font-size="11">Decel 14.61 (regenerative)</text>
<text x="372" y="328" font-size="11">Cruise 3.98</text>
<text x="40" y="392" font-size="11" fill="#555555">Schematic: Kt = 0.045 N·m/A, R = 1.4 Ω, 24 V bus; envelope drawn with cold winding resistance</text>
</g>
</svg>

### Duty Cycle Analysis

#### Duty Factor and Duty Types

The **duty factor** is $D = t_{on}/t_{cycle}$. Electric machine standards (IEC 60034-1) classify duty into types: S1 continuous, S2 short-time, S3 intermittent periodic, and further variants including starting and braking effects (S4 to S10) [verify current edition]. Most end-effector actuators are S3-like. Catalog continuous ratings (S1) are therefore conservative for short cycles but optimistic if a hold lasts longer than the winding thermal time constant.

#### Root-Mean-Square (RMS) Torque

Heating is proportional to the time integral of $T^2$. For a cycle with $N$ constant-torque phases:

$$T_{rms} = \sqrt{\frac{\sum_{k=1}^{N} T_k^2\,t_k}{t_{cycle}}}$$

Include idle time in $t_{cycle}$ (with its torque, which may be zero). For a phase where torque ramps linearly from $T_1$ to $T_2$ over $t$ (for example a screwdriving torque ramp or gripper force build), the contribution is:

$$\int_0^{t} T^2\,dt = \frac{t\,\left(T_1^2 + T_1 T_2 + T_2^2\right)}{3}$$

RMS current follows as $I_{rms} = T_{rms}/K_t$, valid while $K_t$ is constant (no magnetic saturation, magnet temperature drift accounted for).

**Checks to run for every candidate:**

1. **Peak torque**: $T_{peak}$ (with margin) inside the peak envelope at its operating speed.
2. **Peak speed**: below the motor and gearhead limits, with voltage headroom.
3. **RMS torque**: below the thermally derated continuous torque.
4. **Drive current**: $I_{peak}$ and $I_{rms}$ within the drive's peak and continuous ratings.
5. **Winding temperature**: below the insulation class limit, at maximum ambient.

#### Thermal Model

A lumped model for the winding has thermal resistance $R_{th}$ (K/W, winding to ambient) and thermal capacitance $C_{th}$ (J/K):

$$C_{th}\,\frac{dT_w}{dt} = P_{cu} - \frac{T_w - T_a}{R_{th}}, \qquad \tau = R_{th}\,C_{th}$$

**Steady-state rise** with constant power $P$: $\Delta T = P\,R_{th}$. For transient power steps:

$$T_w(t) = T_a + P R_{th}\left(1 - e^{-t/\tau}\right) + (T_{w0} - T_a)\,e^{-t/\tau}$$

Real motors have multiple time constants. The winding heats within seconds to tens of seconds, while the housing and the tool body it mounts to take minutes to tens of minutes. Datasheets sometimes give separate winding-to-housing and housing-to-ambient resistances [Inference: typical ranges, check the specific datasheet]. The RMS (averaged) method is valid when the **cycle time is much shorter than the winding time constant**. If a hold is comparable to or longer than the winding time constant, evaluate the transient directly.

**Short overload (adiabatic) limit.** For pulses much shorter than the winding-to-housing time constant, nearly all heat stays in the winding:

$$t_{max} \approx \frac{C_w\,\Delta T_{allow}}{I^2 R}$$

where $C_w$ is the winding heat capacity. This bounds how long a peak-current hold may last.

#### Resistance and Torque-Constant Drift

Copper resistance rises with temperature:

$$R(T) = R_{25}\left[1 + \alpha_{Cu}\,(T - 25)\right], \qquad \alpha_{Cu} \approx 0.00393\ \text{K}^{-1}$$

Neodymium magnets weaken as they warm, so $K_t$ falls (on the order of −0.1 % per kelvin for NdFeB, magnet-grade dependent [Inference]). A hot motor needs more current for the same torque, which creates more heat.

**Thermally allowed RMS torque** at ambient $T_a$ and winding limit $T_{w,max}$:

$$T_{rms,max} = K_t\sqrt{\frac{T_{w,max} - T_a}{R_{th}\,R(T_{w,max})}}$$

**Steady-state winding temperature** with resistance feedback (closed form), where $a = R_{th}\,I_{rms}^2\,R_{25}$ and temperatures are in °C:

$$T_w = \frac{T_a + a\,(1 - 25\,\alpha_{Cu})}{1 - a\,\alpha_{Cu}}$$

If the denominator reaches zero or becomes negative, the model predicts thermal runaway.

#### Hold Phase: The Dominant Heat Source in Grippers

During a hold, mechanical power is zero but electrical power is $I_{hold}^2 R$. Because torque enters squared, a 1 s hold at hold torque can contribute far more to RMS than all motion phases combined. Options for reducing hold heat:

```mermaid
flowchart TD
    A["Hold phase dominates T_rms?"] -->|No| Z["Size on motion phases and peak torque"]
    A -->|Yes| B{"Must hold with power off?"}
    B -->|Yes| C["Self-locking stage with validated margin, or spring-applied brake, or over-center latch"]
    B -->|No| D{"Hold force can be lower than grip-build force?"}
    D -->|Yes| E["Reduce hold current after grasp is established"]
    D -->|No| F["Upsize motor, raise Kt winding, or add ratio to cut current"]
```

- **Reduce hold current** after the grasp is established if friction or form closure needs less force than the initial grasp. Stepper drivers often offer automatic standstill current reduction.
- **Self-locking transmission** (low-lead screw, worm stage): motor current can go to zero after clamping. Efficiency is below 50%, which raises motion torque, and release needs assist torque.
- **Spring-applied or electromagnetic brake**: holds without current. Verify brake holding torque exceeds the maximum external load with margin.
- **Over-center toggle or wedge mechanisms**: hold with geometry, at the cost of a nonlinear force-stroke relationship.
- **Pulsed re-grip** or force servoing: only where drift is tolerable.
- **Higher-$K_m$ motor or higher ratio**: lowers current for the same output torque.

#### Drive Current Limits

Check drive ratings against the computed currents:

$$I_{drive,cont} \ge I_{rms}, \qquad I_{drive,peak} \ge I_{peak}$$

Drives also derate with switching frequency, bus voltage, and ambient temperature. Stepper drivers specify RMS-equivalent phase current, which is not the same as the peak phase current setting.

### Voltage, Power, and Regeneration

**Voltage check** at the most demanding point (usually end of acceleration at peak speed):

$$V_{req} = K_e\,\omega_{pk} + R_{hot}\,\frac{T_{acc}}{K_t}$$

Keep headroom below the bus voltage for drive losses, supply sag, and PWM limits (commonly 10 to 20 % or more [Inference]). Use hot resistance for conservatism.

**Power**: peak mechanical power $P_{mech} = T\omega$, peak electrical power approximately $V_{req} I$. Robot tool-flange supplies are often limited to a modest current at 24 V [Inference: robot-model dependent], so total power, inrush, and cable voltage drop must fit the available budget.

**Regeneration**: deceleration of rotating inertia returns energy. The kinetic energy at peak speed is:

$$E_{kin} = \tfrac{1}{2}\,J_{tot}\,\omega_{pk}^2$$

Part is lost in friction and winding resistance, and the remainder charges the bus capacitance. Small grippers usually absorb this in bus capacitance. Larger or high-speed tools may need a braking resistor, a supply that can sink current, or an energy-limited deceleration profile. If the supply cannot sink current, bus overvoltage faults may result.

### Gearhead Selection and Checks

| Stage Type | Typical Single-Stage Efficiency | Back-Drivable | Typical Use in End Effectors |
| --- | --- | --- | --- |
| Spur | ~95–98% | Yes | Simple ratios, parallel axes |
| Planetary | ~90–97% | Yes | In-line motor gearheads, wrists, screwdriving heads |
| Harmonic (strain wave) | ~65–90% | Partially, at high ratio | Compact, zero-backlash joints |
| Worm | ~30–90% (lead-angle dependent) | Often not | Right-angle packaging, holding |
| Belt and pulley | ~95–98% | Yes | Offset drives, low noise |

[Inference: ranges are representative heuristics, so verify against vendor data.]

Check for each gearhead candidate:

1. **Output torque ratings**: continuous, peak (acceleration and braking), and emergency-stop values, each compared with the corresponding application torque.
2. **Input speed limits**: both maximum and mean input speed (the average over the cycle).
3. **Backlash and torsional stiffness**: against positioning and force-control requirements.
4. **Life**: rated hours at the application's load and speed, often scaled with a cubic or similar load-life relationship [Inference: type-dependent].
5. **Efficiency at temperature**: grease viscosity increases in cold ambients, which raises friction and start-up torque.
6. **Radial and axial load capacity**: for pinions, pulleys, and tool spindles mounted on the output shaft.

Select the ratio so the motor runs at a speed with useful torque capability and voltage headroom. Then recompute reflected inertia and RMS torque, because the ratio feeds both.

### Safety Margins and Derating

[Inference: values are typical engineering practice, so confirm against company or vendor standards.]

| Item | Typical Practice |
| --- | --- |
| Peak torque | Computed peak with 20–50 % margin below the peak rating, depending on load uncertainty |
| RMS torque | At or below roughly 70–85 % of the ambient-derated continuous torque |
| Winding temperature | Keep a margin below the insulation class limit at maximum ambient |
| Voltage | 10–20 % or more headroom at peak speed and acceleration |
| Stepper dynamic torque | Required torque at speed well below the pull-out curve, often by a factor of 1.5–2 |
| Efficiency | Use conservative (low) efficiency for torque, and high efficiency for holding or back-drive assumptions |
| Friction | Include cold-start and aged values |
| Gearhead | Compare against peak and emergency-stop torque, not only nominal torque |

### Worked Calculation

The script sizes an electric parallel gripper driven by a lead screw. The single motor candidate is illustrative, not a catalog part. The cycle is a 20 mm close move in 0.20 s (0.06 s acceleration and deceleration), a 1.00 s grip hold at 100 N axial force, a 20 mm open move in 0.20 s, and 1.60 s idle, giving a 3.00 s cycle. The screw has 4 mm lead and 80 % forward efficiency, and the moving mass is 0.5 kg with 5 N of guide and seal friction. The ambient is 40 °C and the winding limit is 125 °C.

```python
import math

# --- Drive, load, and cycle definition ---
lead, eta = 0.004, 0.80                     # screw lead (m/rev), forward efficiency
m_mov, F_fr, F_grip = 0.5, 5.0, 100.0       # moving mass (kg), friction (N), hold force (N)
stroke, t_move, t_acc = 0.020, 0.20, 0.06   # m, s, s
t_hold, t_cycle = 1.00, 3.00                # s, s

# --- Motor candidate (illustrative, not a catalog part) ---
Kt, R25, J_rotor = 0.045, 1.4, 4.0e-6       # N*m/A (= V*s/rad), ohm, kg*m^2
T_cont, T_peak_rated = 0.060, 0.180         # N*m
V_bus, n_max = 24.0, 5000.0                 # V, rpm
alpha_cu, T_amb, T_wmax, Rth = 0.00393, 40.0, 125.0, 30.0   # 1/K, degC, degC, K/W

k = lead / (2 * math.pi)                    # linear travel per radian (m/rad)

# Trapezoidal profile with equal acceleration and deceleration times
v_pk = stroke / (t_move - t_acc)
a_pk = v_pk / t_acc
t_cru = t_move - 2 * t_acc
w_pk, alpha = v_pk / k, a_pk / k

# Inertias at the motor shaft
J_screw = 0.5 * 7850 * math.pi * 0.005**2 * 0.08 * 0.005**2   # 10 mm x 80 mm steel
J_cpl = 0.1e-6
J_load = m_mov * k**2
J_ms = J_rotor + J_cpl + J_screw            # accelerated without efficiency loss

def drive_torque(F_N):
    """Motor torque to push axial force F_N through the screw (motor driving)."""
    return F_N * k / eta

T_acc = J_ms * alpha + drive_torque(m_mov * a_pk + F_fr)
T_cru = drive_torque(F_fr)
T_dec = -J_ms * alpha + drive_torque(-m_mov * a_pk + F_fr)
T_hold = drive_torque(F_grip)

# Open-move torques mirror the close-move magnitudes (direction-referenced)
phases = [("Close accel", t_acc, T_acc), ("Close cruise", t_cru, T_cru),
          ("Close decel", t_acc, T_dec), ("Grip hold", t_hold, T_hold),
          ("Open accel", t_acc, T_acc), ("Open cruise", t_cru, T_cru),
          ("Open decel", t_acc, T_dec)]
t_idle = t_cycle - sum(p[1] for p in phases)
phases.append(("Idle (zero current)", t_idle, 0.0))

def rms(phs, t_total):
    return math.sqrt(sum(T**2 * t for _, t, T in phs) / t_total)

T_rms = rms(phases, t_cycle)

# Thermal limits with copper resistance feedback
R_hot = R25 * (1 + alpha_cu * (T_wmax - 25.0))
T_allow = Kt * math.sqrt((T_wmax - T_amb) / (Rth * R_hot))
I2 = (T_rms / Kt) ** 2
a_th = Rth * I2 * R25
T_w = (T_amb + a_th * (1 - alpha_cu * 25.0)) / (1 - a_th * alpha_cu)
P_cu = I2 * R25 * (1 + alpha_cu * (T_w - 25.0))

# Voltage at end of acceleration, using hot resistance
V_req = Kt * w_pk + (T_acc / Kt) * R_hot

# Hold share, no-hold alternative, regeneration, and rotary ratio example
integral = sum(T**2 * t for _, t, T in phases)
hold_share = T_hold**2 * t_hold / integral
T_rms_nohold = rms([p for p in phases if p[0] != "Grip hold"], t_cycle)
E_regen = 0.5 * (J_ms + J_load) * w_pk**2
J_rot_load = 1.2e-4
i_opt = math.sqrt(J_rot_load / J_rotor)

I_hold, I_cont = T_hold / Kt, T_cont / Kt
print(f"Profile   : v_pk={v_pk:.3f} m/s ({w_pk*60/(2*math.pi):.0f} rpm), a_pk={a_pk:.2f} m/s^2, "
      f"alpha={alpha:.0f} rad/s^2, cruise={t_cru:.2f} s")
print(f"Inertia   : J_rotor={J_rotor:.2e}, J_screw={J_screw:.2e}, J_load_refl={J_load:.2e} kg*m^2, "
      f"non-rotor/rotor={(J_cpl + J_screw + J_load) / J_rotor:.2f}")
print("Cycle torque (motor shaft, direction-referenced):")
for name, t, T in phases:
    print(f"  {name}: {t:.2f} s, {T*1000:.2f} mN*m")
print(f"T_rms     : {T_rms*1000:.2f} mN*m (allowed {T_allow*1000:.2f} mN*m at {T_amb:.0f} C ambient, "
      f"utilization {T_rms/T_allow*100:.1f} %)")
print(f"T_peak    : {T_hold*1000:.2f} mN*m ({T_hold/T_peak_rated*100:.1f} % of the "
      f"{T_peak_rated*1000:.1f} mN*m peak rating), hold current {I_hold:.2f} A vs {I_cont:.2f} A continuous")
print(f"Thermal   : winding {T_w:.1f} C (limit {T_wmax:.1f} C, margin {T_wmax - T_w:.1f} K), "
      f"copper loss {P_cu:.2f} W")
print(f"Voltage   : {V_req:.2f} V needed at peak speed and acceleration "
      f"({V_req/V_bus*100:.0f} % of {V_bus:.0f} V bus), speed at "
      f"{w_pk*60/(2*math.pi)/n_max*100:.0f} % of the {n_max:.0f} rpm limit")
print(f"Hold share: {hold_share*100:.1f} % of the integral of T^2*t is the grip hold; "
      f"without it T_rms = {T_rms_nohold*1000:.2f} mN*m")
print(f"Regen     : {E_regen:.2f} J released per stop at peak speed")
print(f"Gearhead  : optimal ratio for J_load={J_rot_load:.1e} kg*m^2 on a {J_rotor:.1e} kg*m^2 rotor = {i_opt:.2f}")
```

**Output**

```plaintext
Profile   : v_pk=0.143 m/s (2143 rpm), a_pk=2.38 m/s^2, alpha=3740 rad/s^2, cruise=0.08 s
Inertia   : J_rotor=4.00e-06, J_screw=6.17e-07, J_load_refl=2.03e-07 kg*m^2, non-rotor/rotor=0.23
Cycle torque (motor shaft, direction-referenced):
  Close accel: 0.06 s, 22.57 mN*m
  Close cruise: 0.08 s, 3.98 mN*m
  Close decel: 0.06 s, -14.61 mN*m
  Grip hold: 1.00 s, 79.58 mN*m
  Open accel: 0.06 s, 22.57 mN*m
  Open cruise: 0.08 s, 3.98 mN*m
  Open decel: 0.06 s, -14.61 mN*m
  Idle (zero current): 1.60 s, 0.00 mN*m
T_rms     : 46.27 mN*m (allowed 54.24 mN*m at 40 C ambient, utilization 85.3 %)
T_peak    : 79.58 mN*m (44.2 % of the 180.0 mN*m peak rating), hold current 1.77 A vs 1.33 A continuous
Thermal   : winding 97.0 C (limit 125.0 C, margin 28.0 K), copper loss 1.90 W
Voltage   : 11.08 V needed at peak speed and acceleration (46 % of 24 V bus), speed at 43 % of the 5000 rpm limit
Hold share: 98.6 % of the integral of T^2*t is the grip hold; without it T_rms = 5.45 mN*m
Regen     : 0.12 J released per stop at peak speed
Gearhead  : optimal ratio for J_load=1.2e-04 kg*m^2 on a 4.0e-06 kg*m^2 rotor = 5.48
```

The values were derived by hand from the formulas above, so a run may differ in the last printed digit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-label="Duty Cycle Torque Profile (svg_diagram)">
<title>Duty Cycle Torque Profile (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Duty Cycle Torque Profile (svg_diagram)</text>
<line x1="80" y1="81.8" x2="860" y2="81.8" stroke="#eeeeee" />
<line x1="80" y1="169.1" x2="860" y2="169.1" stroke="#eeeeee" />
<line x1="80" y1="300" x2="860" y2="300" stroke="#eeeeee" />
<rect x="80" y="207.1" width="15.6" height="49.2" fill="#90caf9" stroke="#1565c0" />
<rect x="95.6" y="247.7" width="20.8" height="8.7" fill="#b0bec5" stroke="#455a64" />
<rect x="116.4" y="256.4" width="15.6" height="31.9" fill="#90caf9" stroke="#1565c0" />
<rect x="132" y="82.7" width="260" height="173.6" fill="#ffcc80" stroke="#e65100" />
<rect x="392" y="207.1" width="15.6" height="49.2" fill="#90caf9" stroke="#1565c0" />
<rect x="407.6" y="247.7" width="20.8" height="8.7" fill="#b0bec5" stroke="#455a64" />
<rect x="428.4" y="256.4" width="15.6" height="31.9" fill="#90caf9" stroke="#1565c0" />
<line x1="80" y1="256.4" x2="860" y2="256.4" stroke="#222222" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="300" stroke="#222222" stroke-width="1.5" />
<line x1="80" y1="138" x2="860" y2="138" stroke="#c62828" stroke-width="2" stroke-dasharray="7 4" />
<line x1="80" y1="155.4" x2="860" y2="155.4" stroke="#2e7d32" stroke-width="2" stroke-dasharray="7 4" />
<text x="452" y="132" fill="#c62828">Allowed RMS 54.24 mN·m (derated, 40 °C ambient)</text>
<text x="452" y="171" fill="#2e7d32">Cycle RMS torque 46.27 mN·m</text>
<text x="262" y="75" text-anchor="middle" fill="#e65100">Grip hold, 79.58 mN·m for 1.00 s</text>
<text x="72" y="85.8" text-anchor="end">80</text>
<text x="72" y="173" text-anchor="end">40</text>
<text x="72" y="260.4" text-anchor="end">0</text>
<text x="72" y="304" text-anchor="end">-20</text>
<text x="24" y="180" text-anchor="middle" transform="rotate(-90 24 180)">Motor torque (mN·m)</text>
<text x="80" y="318" text-anchor="middle">0</text>
<text x="132" y="318" text-anchor="middle">0.20</text>
<text x="392" y="318" text-anchor="middle">1.20</text>
<text x="444" y="318" text-anchor="middle">1.40</text>
<text x="860" y="318" text-anchor="middle">3.00</text>
<line x1="82" y1="336" x2="130" y2="336" stroke="#222222" />
<line x1="134" y1="336" x2="390" y2="336" stroke="#222222" />
<line x1="394" y1="336" x2="442" y2="336" stroke="#222222" />
<line x1="446" y1="336" x2="858" y2="336" stroke="#222222" />
<text x="106" y="352" text-anchor="middle">Close move</text>
<text x="262" y="352" text-anchor="middle">Grip hold</text>
<text x="418" y="352" text-anchor="middle">Open move</text>
<text x="652" y="352" text-anchor="middle">Idle, zero current (1.60 s)</text>
<text x="470" y="378" text-anchor="middle">Time within the 3.00 s cycle (s)</text>
<rect x="610" y="66" width="12" height="12" fill="#90caf9" stroke="#1565c0" />
<text x="628" y="76">Accel 22.57 / decel -14.61 mN·m</text>
<rect x="610" y="84" width="12" height="12" fill="#b0bec5" stroke="#455a64" />
<text x="628" y="94">Cruise 3.98 mN·m</text>
<rect x="610" y="102" width="12" height="12" fill="#ffcc80" stroke="#e65100" />
<text x="628" y="112">Grip hold 79.58 mN·m</text>
<text x="40" y="394" font-size="11" fill="#555555">Illustrative sizing example: torques referred to the motor shaft; open-move torques mirror close-move magnitudes</text>
</g>
</svg>

**Interpretation**

- **The hold sets the thermal size.** The 1.00 s hold contributes 98.6 % of the $T^2 t$ integral. With the hold removed by a self-locking stage or brake, $T_{rms}$ falls from 46.27 mN·m to 5.45 mN·m, a factor of 8.5. That assumes the grip force can be maintained mechanically after a brief force-build transient.
- **Motion torque is cheap here.** Of the 22.57 mN·m acceleration torque, 17.64 mN·m (78 %) accelerates the rotor, coupling, and screw rather than the 0.5 kg jaw mass. The non-rotor inertia is only 0.23 times the rotor inertia, so there is no inertia-matching problem and no gearhead is needed.
- **Peak versus continuous.** The hold torque (79.58 mN·m) is above the 60 mN·m continuous rating but only 44 % of the peak rating. It is acceptable because the hold is intermittent. RMS torque is the governing check.
- **Thermal margin is moderate.** RMS utilization is 85.3 % of the derated allowance at 40 °C ambient (the catalog 60 mN·m rating assumes 25 °C), and the winding settles near 97 °C, 28 K below the 125 °C limit. If the screw efficiency were 20 % lower than assumed (0.64), hold torque would rise to about 99 mN·m and $T_{rms}$ to about 58 mN·m, above the 54.24 mN·m allowance. Hold torque scales as $1/\eta$, so efficiency uncertainty is a major sizing risk.
- **Averaging validity.** Using $T_{rms}$ assumes the 3 s cycle is far shorter than the thermal time constant of the motor and its mounting [Inference: typical for a motor of this size, so confirm from the datasheet or a thermal test]. The 1 s hold is also assumed to be short relative to the winding time constant.
- **Voltage headroom is ample.** The motor needs 11.08 V at the end of acceleration against a 24 V bus. A winding with a higher $K_t$ would lower the current and heat at the cost of higher back-EMF, which this headroom could absorb.
- **Regeneration is small.** About 0.12 J per stop is returned to the bus, which bus capacitance can normally absorb.
- **Rotary example.** For a wrist axis with load inertia $1.2\times10^{-4}$ kg·m² on this rotor, the inertia-optimal gear ratio is about 5.5.

### Procedure for Stepper-Driven Actuators

Stepper sizing follows the same load analysis but uses different limits:

1. Compute load torque and acceleration torque at the motor shaft, exactly as above.
2. Read the **pull-out torque** at the required speed from the torque-speed curve for the actual supply voltage and driver current. Do not use holding torque for dynamic checks.
3. Apply a margin of roughly 1.5 to 2 between required torque and pull-out torque in open-loop operation, because missed steps are not detected [Inference].
4. Check resonance speed ranges and use microstepping or damping where needed.
5. Check thermal limits using the driver's RMS current setting. Many drivers reduce current at standstill, which directly reduces hold heat. Verify that the reduced hold current still resists the load.
6. Closed-loop stepper systems can use smaller margins because current adapts to load and position errors are detected.

### Verification and Testing

- Log **drive current** over several cycles. Compare measured RMS current with the model.
- Measure **winding or housing temperature** to steady state at the worst-case ambient, either with a thermocouple or from winding resistance rise (compute temperature from $R(T)$).
- Measure **gripping force** with a load cell during hold, and compare it with the commanded current-derived force.
- Check **stall and release**: command a hard stop and a release from a loaded lock to verify peak and release torques.
- Test at **cold start** (high friction) and at **maximum ambient**.
- Run a **life test** at the intended duty to confirm temperature and wear trends. Behavior varies with load, lubrication, and mounting.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Motor overheats during holds | Hold torque too high or hold too long | Reduce hold current, add self-locking stage or brake, increase ratio or $K_m$ |
| Grip force drops over time | Heating raises resistance and lowers $K_t$ under current control | Use force feedback, lower thermal load, derate for temperature |
| Stall during acceleration | Peak torque or voltage limit exceeded at speed | Lower acceleration, increase bus voltage, change ratio or winding |
| Lost steps (stepper) | Torque margin too low or resonance | Larger motor, slower profile, closed-loop drive, microstepping |
| Drive faults on deceleration | Regenerated energy raises bus voltage | Add braking resistor or bus capacitance, slow the deceleration |
| Gearhead noise or early wear | Peak or emergency-stop torque above rating | Larger gearhead, add torque limiter or compliance |
| Position error after reversal | Backlash or compliance | Preload, one-direction approach, load-side feedback |
| Brake slips under load | Holding torque insufficient or contaminated friction surface | Larger brake, margin on holding torque, protect from lubricant |
| Cannot release a clamp | Self-locking stage needs assist torque | Size for release torque, use a controlled release profile |
| Tool body gets hot | Motor heat has no path to ambient | Add conduction path or heat-sinking, lower duty |

### Design Best Practices

- Write the full cycle as a table before choosing a motor. Include holds and idle current.
- Size from **RMS torque**, check peak torque, and verify both at the actual ambient temperature.
- Use **conservative efficiency** for torque and **optimistic efficiency** for holding and back-drive checks.
- Treat the hold phase as a design variable (reduced current, lock, brake), not a fixed cost.
- Check voltage at peak speed using hot resistance.
- Confirm that the cycle is short compared to thermal time constants before relying on RMS averaging. Otherwise simulate the thermal transient.
- Verify drive ratings (continuous and peak current) and the robot flange power budget.
- Include gearhead peak and emergency-stop torque in the checks.
- Do not rely on self-locking alone for safety-relevant holding. Apply the relevant safety standards and validate the function.
- Validate on hardware. Datasheet values, friction, and thermal paths seldom match field conditions exactly.

**Conclusion**

Motor sizing for end effectors comes down to building an accurate torque-versus-time picture at the motor shaft and testing it against three envelopes: the torque-speed envelope (peak torque, speed, voltage), the thermal envelope (RMS torque, winding temperature, drive current), and the system envelope (mass, power budget, regeneration). In short-cycle tools such as grippers, the hold phase usually dominates heating because heat grows with the square of torque even when nothing moves. That makes hold-reduction strategies (reduced hold current, self-locking stages, brakes) and efficiency uncertainty the most influential design choices. A disciplined workflow of requirements, profile, transmission, torque table, RMS and peak extraction, thermal check, voltage check, and hardware validation produces a motor that is neither undersized nor wastefully heavy.

**Related Topics**

- Motor technologies for end effectors: stepper, brushless DC, brushed DC, and voice coil
- Torque-speed curves, motor constants, and datasheet interpretation
- Thermal modeling of motors and tool bodies (multi-node networks)
- Gearhead types: planetary, harmonic, cycloidal, and worm stages
- Lead screws, ball screws, and rack and pinion drives
- Brakes, self-locking stages, and fail-safe holding
- Motor drives and current control for grippers (force control, current limiting)
- Regeneration, bus capacitance, and braking resistors
- Torque limiters and compliance for collision protection
- Power and signal budgeting at the robot tool flange
- Functional safety for gripper holding functions (ISO 13849, ISO 10218)