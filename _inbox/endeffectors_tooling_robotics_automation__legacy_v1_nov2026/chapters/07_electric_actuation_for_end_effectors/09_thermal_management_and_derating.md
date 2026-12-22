## Thermal Management and Derating


### Overview

Every electric end effector (servo gripper, electric finger, force-controlled tool, screwdriver, spindle, dispenser drive) converts some electrical input into heat. In a compact, often sealed tool mounted at a robot wrist, that heat has few paths out. The winding, magnets, insulation, lubricant, electronics and structure each have a maximum temperature, so the usable continuous output of an actuator is set by thermal limits, not by its peak mechanical capability.

**Thermal management** is the set of design and control measures that reduce heat generation, improve heat removal and monitor temperature. **Derating** is the deliberate reduction of allowed current, torque, force or duty cycle when conditions make the nominal rating unsafe: high ambient temperature, poor mounting, altitude, sealed enclosures, long hold times or high switching frequency.

**Key Points**

- Copper loss scales with the square of current, so holding a grip force at standstill is often the dominant heat source in grippers.
- Continuous ratings are only valid for the datasheet's stated ambient temperature, mounting and cooling conditions.
- Use RMS current over the real duty cycle, not peak current or average current, to judge thermal loading.
- Winding resistance rises with temperature and magnet flux falls, so a hot actuator produces less force per ampere and dissipates more heat for the same current.
- Temperature sensors on a housing or PCB lag and underestimate winding hot-spot temperature, so use a thermal model together with the sensor.
- The cheapest thermal measures are mechanical: self-locking mechanisms, reduced hold current, good thermal mounting and appropriate gear ratio.

### Heat Sources in Electric End Effectors

#### Copper (Winding) Loss

For a DC-equivalent current $I$ and winding resistance $R$:

$$P_{cu} = I^2 R$$

For a three-phase machine with RMS phase current $I_{rms}$ and per-phase resistance $R_{ph}$:

$$P_{cu} = 3 I_{rms}^2 R_{ph} = \tfrac{3}{2} I_{pk}^2 R_{ph} = \tfrac{3}{4} I_{pk}^2 R_{LL}$$

The last form uses the wye-connected line-to-line resistance $R_{LL} = 2R_{ph}$ and peak sinusoidal phase current $I_{pk}$. Datasheets differ on whether they quote phase or line-to-line resistance and RMS or peak current, so check the definition before computing loss.

Since torque is $\tau = K_t I$, copper loss can be written in terms of output torque using the motor constant $K_m = K_t/\sqrt{R}$ (units N·m/√W):

$$P_{cu} = \frac{\tau^2}{K_m^2}$$

Copper loss grows with the square of torque. Doubling the grip force current quadruples the heat.

Copper resistance rises with temperature. Using the IEC 60034-1 constant $k = 234.5$ for copper:

$$R(T) = R_{25}\,\frac{234.5 + T}{234.5 + 25}$$

This is about +0.39 %/°C near room temperature, so a winding at 130 °C has roughly 1.4 times its 25 °C resistance.

#### Gear Ratio Effect

For a given output torque $\tau_{out}$ through a gearbox of ratio $N$ and efficiency $\eta$, the motor torque is $\tau_m = \tau_{out}/(N\eta)$. Therefore:

$$P_{cu} \propto \frac{1}{(N\eta)^2}$$

A higher ratio reduces copper loss for the same output force, at the cost of lower speed, more friction and backlash, and possible loss of back-drivability. In grippers, where force matters more than speed, a high ratio or a screw drive is often the best thermal decision.

#### Other Loss Mechanisms

| Source | Typical expression | Significance in end effectors |
| --- | --- | --- |
| Iron loss (hysteresis and eddy current) | $P_{fe} \approx k_h f B^{\alpha} + k_e f^2 B^2$ | Small at gripper speeds; significant in high-speed spindles |
| Friction and windage | $P_{mech} = \tau_f \omega$ | Bearings, seals, lubricant shear; rises at low temperature (viscous grease) |
| Gear and screw losses | $P_{gear} = P_{in}(1-\eta)$ | Heat is generated away from the winding, in the gearbox or screw nut |
| Driver conduction loss | $\approx 3 I_{rms}^2 R_{DS(on)}$ for a three-phase FOC bridge (approximation, ignores dead time and diode conduction) | Often the largest heat source inside integrated smart actuators |
| Driver switching loss | $P_{sw} \approx \tfrac{1}{2} V_{bus} I (t_r + t_f) f_{sw}$ per switch | Rises with PWM frequency and bus voltage |
| Brake or solenoid coil | $P = V^2/R$ | Continuous while energized; reduced by pull-in and hold PWM ("economizer") |
| Control electronics, sensors, fieldbus | Typically 1–5 W in smart actuators | Constant background heat even at idle |
| Stepper holding current | $I_{hold}^2 R$ at standstill | Open-loop steppers heat at standstill unless idle current reduction is used |

#### Heat from Holding Force

A gripper that must maintain a clamping force while stationary dissipates $I_{hold}^2 R$ for the whole hold time and delivers no mechanical work. Two ways to eliminate this heat:

1. **Self-locking mechanism.** A lead screw or worm drive is statically self-locking when the lead angle $\lambda = \arctan\!\left(\frac{l}{\pi d_m}\right)$ satisfies $\tan\lambda < \mu$, where $l$ is the lead, $d_m$ the mean thread diameter and $\mu$ the friction coefficient. A forward efficiency below roughly 50 % is a common indicator of self-locking. Vibration can still back-drive a marginally self-locking screw, so verify on the real mechanism.
2. **Power-off brake or bistable mechanism.** The actuator closes the fingers, a brake or latch engages, and the motor current drops to zero.

### Thermal Fundamentals

#### Heat Transfer Modes

| Mode | Relation | Thermal resistance |
| --- | --- | --- |
| Conduction | $q = kA\,\Delta T/L$ | $R_{th} = \dfrac{L}{kA}$ |
| Convection | $q = hA\,\Delta T$ | $R_{th} = \dfrac{1}{hA}$ |
| Radiation | $q = \epsilon\sigma A (T_s^4 - T_{surr}^4)$ | Linearized: $h_r \approx 4\epsilon\sigma T_m^3$ |

Here $\sigma = 5.670\times10^{-8}$ W/(m²·K⁴) and $T_m$ is the mean absolute temperature in kelvin.

Typical order-of-magnitude values (values vary with geometry and conditions):

| Medium | Heat transfer coefficient $h$ (W/m²·K) |
| --- | --- |
| Natural convection, air | 2–25 |
| Forced convection, air | 25–250 |
| Forced convection, liquid | 100–10000 or more |

Typical thermal conductivities:

| Material | $k$ (W/m·K) |
| --- | --- |
| Copper | ~385–400 |
| Aluminum alloy 6061 | ~167 |
| Carbon steel | ~45–50 |
| Stainless steel | ~15 |
| Thermal interface gap pad | ~1–6 |
| FR-4 (through-plane) | ~0.3 |
| PEEK | ~0.25 |
| Air | ~0.026 |

A plastic housing or an air gap acts as a thermal break. An aluminum body or bracket acts as a heat spreader.

#### Thermal Network Analogy

| Thermal quantity | Electrical analog |
| --- | --- |
| Temperature $T$ (K or °C) | Voltage |
| Heat flow $P$ (W) | Current |
| Thermal resistance $R_{th}$ (K/W) | Resistance |
| Thermal capacitance $C_{th}$ (J/K) | Capacitance |
| Ambient temperature | Ground reference |

#### Single-Node (Lumped) Model

$$C_{th}\frac{dT}{dt} = P - \frac{T - T_{amb}}{R_{th}}$$

Steady state and step response:

$$T_{ss} = T_{amb} + P R_{th}, \qquad T(t) = T_{amb} + P R_{th}\left(1 - e^{-t/\tau_{th}}\right), \qquad \tau_{th} = R_{th} C_{th}$$

After about $3\tau_{th}$ the temperature reaches 95 % of its final rise, and after $5\tau_{th}$ about 99 %.

#### Two-Node Model

A better representation of a motor separates the fast winding node from the slow housing and mount node:

$$C_w \frac{dT_w}{dt} = P - \frac{T_w - T_h}{R_{wc}}$$



$$C_h \frac{dT_h}{dt} = \frac{T_w - T_h}{R_{wc}} - \frac{T_h - T_{amb}}{R_{ca}}$$

where $T_w$ is the winding temperature, $T_h$ the housing temperature, $R_{wc}$ the winding-to-case resistance and $R_{ca}$ the case-to-ambient resistance (including the effect of the mount).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" aria-label="Two-node motor thermal network (svg_diagram)">
<title>Two-Node Motor Thermal Network (svg_diagram)</title>
<rect width="720" height="330" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Two-Node Motor Thermal Network (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="none">
<line x1="80" y1="120" x2="80" y2="136" />
<circle cx="80" cy="160" r="24" />
<line x1="80" y1="172" x2="80" y2="148" />
<line x1="80" y1="184" x2="80" y2="250" />
<line x1="80" y1="120" x2="240" y2="120" />
<polyline points="240,120 250,104 262,136 274,104 286,136 298,104 310,136 320,120" />
<line x1="320" y1="120" x2="480" y2="120" />
<polyline points="480,120 490,104 502,136 514,104 526,136 538,104 550,136 560,120" />
<line x1="560" y1="120" x2="640" y2="120" />
<line x1="640" y1="120" x2="640" y2="250" />
<line x1="160" y1="120" x2="160" y2="180" />
<line x1="144" y1="180" x2="176" y2="180" />
<line x1="144" y1="192" x2="176" y2="192" />
<line x1="160" y1="192" x2="160" y2="250" />
<line x1="400" y1="120" x2="400" y2="180" />
<line x1="384" y1="180" x2="416" y2="180" />
<line x1="384" y1="192" x2="416" y2="192" />
<line x1="400" y1="192" x2="400" y2="250" />
<line x1="80" y1="250" x2="640" y2="250" />
</g>
<polygon points="80,140 74,152 86,152" fill="#222222" />
<circle cx="160" cy="120" r="4" fill="#222222" />
<circle cx="400" cy="120" r="4" fill="#222222" />
<circle cx="640" cy="120" r="4" fill="#222222" />
<g font-family="Arial, sans-serif" font-size="14" fill="#222222">
<text x="50" y="164" text-anchor="end">P_loss</text>
<text x="160" y="100" text-anchor="middle">T_w (winding)</text>
<text x="400" y="100" text-anchor="middle">T_h (housing)</text>
<text x="280" y="92" text-anchor="middle">R_wc</text>
<text x="520" y="92" text-anchor="middle">R_ca</text>
<text x="186" y="190">C_w</text>
<text x="426" y="190">C_h</text>
<text x="640" y="274" text-anchor="end">T_amb (reference)</text>
</g>
<text x="360" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Fast mode: winding (seconds to tens of seconds). Slow mode: housing and mount (minutes).</text>
</svg>

#### Heat Path Through an End Effector

```mermaid
flowchart LR
    W["Winding copper"] -->|"conduction R_wc"| S["Stator core and motor housing"]
    S -->|"interface resistance"| B["Gripper body or mounting bracket"]
    D["Driver MOSFETs and PCB"] -->|"thermal pad and PCB copper"| B
    G["Gearbox and screw losses"] --> B
    B -->|"convection and radiation R_ca"| A["Ambient air"]
    B -->|"conduction through tool changer"| F["Robot flange and wrist"]
```

#### Temperature-Dependent Resistance and Thermal Runaway

Because $R$ rises with temperature, the real steady-state temperature is higher than a constant-resistance estimate. With a single-node model, $P = I^2 R_{25}\frac{234.5+T}{259.5}$. Define the dimensionless factor $a = \dfrac{I^2 R_{25} R_{th}}{259.5}$. Then:

$$T_{w,ss} = \frac{T_{amb} + 234.5\,a}{1 - a}, \qquad a < 1$$

If $a \ge 1$ the linear model has no steady state (thermal runaway). Real actuators are usually thermally limited long before this, but the formula shows that hot operation is disproportionately worse than a constant-resistance estimate suggests.

### Temperature Limits of Components

#### Winding Insulation (IEC 60085 Thermal Classes)

| Class | Maximum temperature |
| --- | --- |
| A (105) | 105 °C |
| E (120) | 120 °C |
| B (130) | 130 °C |
| F (155) | 155 °C |
| H (180) | 180 °C |
| N (200) | 200 °C |
| R (220) | 220 °C |

Small servo motors for grippers commonly use Class B, F or H. Datasheets may specify a lower "maximum winding temperature" than the class limit to leave margin for hot-spot gradients. A widely used rule of thumb (Arrhenius-based, approximate) is that insulation life roughly halves for every 10 °C of sustained operation above the rated temperature.

#### Permanent Magnets

| Magnet type | Typical maximum operating temperature | Reversible flux change |
| --- | --- | --- |
| NdFeB, N grade | ~80 °C | about −0.09 to −0.12 %/°C |
| NdFeB, M / H | ~100 / ~120 °C | similar |
| NdFeB, SH / UH / EH | ~150 / ~180 / ~200 °C | similar |
| SmCo | ~250–350 °C | about −0.03 to −0.04 %/°C |

Values depend on magnet geometry and operating point and should be taken from the magnet supplier. Two effects matter:

- **Reversible loss.** The torque constant falls as magnets warm: $K_t(T_m) \approx K_{t,25}\left[1 + \alpha_B (T_m - 25)\right]$ with $\alpha_B$ about −0.001/°C for NdFeB. At 130 °C the torque per ampere can be roughly 10 % lower than at 25 °C. A gripper commanded by current alone therefore applies less force when hot.
- **Irreversible demagnetization.** Heat combined with high peak current (strong opposing field) can permanently weaken magnets. Peak current limits are often lower at high magnet temperature.

#### Other Components

| Component | Typical limit | Notes |
| --- | --- | --- |
| Silicon MOSFET junction | 150–175 °C absolute max; design for 100–125 °C | Check $R_{DS(on)}$ rise (positive tempco) |
| Electrolytic capacitors | 85–125 °C rated | Life roughly halves per 10 °C rise (rule of thumb) |
| Microcontrollers (AEC-Q100) | Grade 3: 85 °C, Grade 2: 105 °C, Grade 1: 125 °C, Grade 0: 150 °C | Industrial parts commonly 85 °C |
| Optical encoders | ~85–100 °C | Often the first limiting component |
| Magnetic encoders and Hall sensors | ~125 °C | Offset drift with temperature |
| Bearing grease | ~100–130 °C continuous (grease dependent) | Life falls sharply above rating |
| Plastic gears and fingers | POM ~80–100 °C; PLA softens near 55–60 °C | Creep under grip load accelerates when warm |
| Elastomer finger pads | Material dependent | Hardness and friction change with temperature |
| Lithium-ion battery (mobile tools) | Discharge roughly −20 to 60 °C | Charge window is narrower |

### Rating Definitions and Datasheet Parameters

| Parameter | Meaning |
| --- | --- |
| Continuous stall torque / current | Output at zero speed that brings the winding to maximum temperature at the stated ambient and mounting |
| Rated (nominal) torque and speed | Operating point for continuous duty at rated speed |
| Peak torque / peak current | Short-time limit set by saturation, demagnetization or the driver; thermally allowed only for seconds |
| Thermal resistance $R_{th}$ | Winding-to-ambient (or winding-to-case) in K/W, with the heat-sink condition specified |
| Thermal time constant $\tau_{th}$ | Typically winding time constant (tens of seconds) and housing time constant (minutes to tens of minutes) |
| Maximum winding temperature | The reference for the continuous rating |
| Ambient range | Operating and storage temperature range |

**Duty types (IEC 60034-1)**

| Type | Description |
| --- | --- |
| S1 | Continuous running at constant load until thermal equilibrium |
| S2 | Short-time duty at constant load, followed by a rest long enough to cool to ambient |
| S3 | Intermittent periodic duty with a cyclic duration factor; the standard cycle period is 10 minutes unless otherwise stated |

Gripper cycles of a few seconds do not match the S3 standard period, so evaluate them with the RMS method and, where the cycle is not short relative to the winding time constant, a transient simulation.

### Derating

#### Reference Motor Used in the Worked Examples

A small gripper motor with illustrative parameters (modeled values for demonstration, not those of any specific product):

| Parameter | Value |
| --- | --- |
| Continuous current at 25 °C ambient, free air | 1.8 A |
| Maximum winding temperature $T_{max}$ | 130 °C |
| Resistance at 25 °C ($R_{25}$) | 1.424 Ω |
| Resistance at 130 °C | 2.00 Ω |
| $R_{wc}$ (winding to case) | 4.5 K/W |
| $R_{ca}$, free air | 11.7 K/W (total $R_{th} = 16.2$ K/W) |
| $R_{ca}$, mounted on aluminum bracket | 6.0 K/W (total $R_{th} = 10.5$ K/W) |
| $C_w$ (winding) | 4 J/K |
| $C_h$ (housing) | 60 J/K |

#### Ambient Temperature Derating

The continuous current is the current whose dissipation brings the winding exactly to $T_{max}$:

$$I_c = \sqrt{\frac{T_{max} - T_{amb}}{R_{th}\,R_{hot}}}$$

where $R_{hot}$ is the resistance at $T_{max}$. Scaling from the datasheet ambient $T_{a0}$ to a higher ambient $T_a$:

$$I_c(T_a) = I_c(T_{a0})\sqrt{\frac{T_{max} - T_a}{T_{max} - T_{a0}}}$$

This assumes a constant $R_{th}$, the datasheet current being defined with resistance at $T_{max}$, and no other temperature-sensitive loss terms. It is an approximation, and datasheet footnotes should be checked.

For the reference motor in free air:

| Ambient | $I_c$ |
| --- | --- |
| 25 °C | 1.80 A |
| 45 °C | 1.62 A |
| 60 °C | 1.47 A |
| 80 °C | 1.24 A |

Since torque is $\tau = K_t(T_m) I$ and $K_t$ falls with magnet temperature, the continuous torque derates somewhat more than the current does.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Continuous current derating versus ambient temperature (svg_diagram)">
<title>Continuous Current Derating vs. Ambient Temperature (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Continuous Current Derating vs. Ambient Temperature (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="none">
<line x1="80" y1="300" x2="600" y2="300" />
<line x1="80" y1="60" x2="80" y2="300" />
</g>
<g stroke="#222222" stroke-width="1">
<line x1="80" y1="300" x2="80" y2="306" />
<line x1="180" y1="300" x2="180" y2="306" />
<line x1="280" y1="300" x2="280" y2="306" />
<line x1="380" y1="300" x2="380" y2="306" />
<line x1="480" y1="300" x2="480" y2="306" />
<line x1="600" y1="300" x2="600" y2="306" />
<line x1="74" y1="300" x2="80" y2="300" />
<line x1="74" y1="180" x2="80" y2="180" />
<line x1="74" y1="60" x2="80" y2="60" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="80" y="320" text-anchor="middle">0</text>
<text x="180" y="320" text-anchor="middle">25</text>
<text x="280" y="320" text-anchor="middle">50</text>
<text x="380" y="320" text-anchor="middle">75</text>
<text x="480" y="320" text-anchor="middle">100</text>
<text x="600" y="320" text-anchor="middle">130</text>
<text x="70" y="304" text-anchor="end">0</text>
<text x="70" y="184" text-anchor="end">50</text>
<text x="70" y="64" text-anchor="end">100</text>
<text x="340" y="346" text-anchor="middle" font-size="13">Ambient temperature (°C)</text>
<text x="22" y="180" text-anchor="middle" font-size="13" transform="rotate(-90 22 180)">Continuous current (% of 25 °C rating)</text>
</g>
<polyline points="80,60 180,60 240,77.8 320,104 400,134.4 480,171.7 560,225.9 600,300" fill="none" stroke="#1a73e8" stroke-width="3" />
<line x1="180" y1="60" x2="600" y2="300" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" />
<line x1="80" y1="95" x2="294" y2="95" stroke="#d93025" stroke-width="2" stroke-dasharray="5 4" />
<line x1="294" y1="95" x2="294" y2="300" stroke="#d93025" stroke-width="2" stroke-dasharray="5 4" />
<g font-family="Arial, sans-serif" font-size="12" fill="#d93025">
<text x="310" y="84">Load I_rms / I_c(25 °C) = 0.85</text>
<text x="302" y="288">about 53 °C max ambient</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<line x1="400" y1="56" x2="430" y2="56" stroke="#1a73e8" stroke-width="3" />
<text x="436" y="60">Square-root model (T_max = 130 °C)</text>
<line x1="400" y1="76" x2="430" y2="76" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" />
<text x="436" y="80">Linear (conservative)</text>
</g>
</svg>

Some datasheets and drive manuals publish a piecewise-linear derating curve instead, with a knee temperature $T_{knee}$ (start of derating) and a cutoff temperature $T_{cut}$ (zero output):

$$I_{lim}(T) = I_c \cdot \min\!\left(1,\; \max\!\left(0,\; \frac{T_{cut} - T}{T_{cut} - T_{knee}}\right)\right)$$

#### Derating Factors Summary

| Factor | Mechanism | How to apply |
| --- | --- | --- |
| Ambient temperature | Smaller temperature rise budget | Square-root or manufacturer curve |
| Mounting and heat sinking | Changes $R_{th}$ | Use datasheet heat-sink condition; derate if the real mount is worse |
| Enclosure, IP rating, sealing | Removes airflow and adds trapped air | Increase $R_{ca}$ in the thermal model |
| Altitude | Lower air density lowers convective $h$ | Vendors commonly specify a derate above about 1000 m [Unverified: percentage varies by vendor, check the datasheet] |
| Duty cycle and hold time | Higher RMS current | Use RMS over the full cycle |
| Magnet temperature | Lower $K_t$ at high temperature | Raise commanded current for the same force, or use force sensing |
| PWM frequency | Higher switching loss in the driver | Use the driver's current vs. $f_{sw}$ derating chart |
| Bus voltage | Switching loss and ripple | Follow driver derating curve |
| Vacuum or sealed cleanroom | No convection | Rely on conduction to the mount and radiation |
| Solar or radiant heat load | Raises effective ambient | Add the heat load to the ambient estimate |
| Neighbouring heat sources | Heated process or adjacent actuators | Use local ambient, not room ambient |

### Duty Cycle Analysis for Grippers

For a cycle with current segments $I_k$ of duration $t_k$:

$$I_{rms} = \sqrt{\frac{\sum_k I_k^2 t_k}{\sum_k t_k}}$$

This approximates the thermal load when the cycle period is short relative to the thermal time constant of the winding. As a rule of thumb, a period below roughly 0.1–0.2 of the winding time constant gives small temperature ripple. For longer cycles, check the peak temperature with a transient simulation.

**Example**

A 10 s pick-and-place cycle on the reference motor:

| Segment | Duration | Current | $I^2 t$ |
| --- | --- | --- | --- |
| Close | 0.4 s | 4.0 A | 6.40 |
| Hold | 6.0 s | 1.5 A | 13.50 |
| Open | 0.4 s | 3.0 A | 3.60 |
| Idle | 3.2 s | 0.2 A | 0.128 |
| Total | 10.0 s |  | 23.628 |

$$I_{rms} = \sqrt{\frac{23.628}{10}} = 1.537\ \text{A}$$

Evaluation:

- At 25 °C ambient the continuous rating is 1.80 A, so the duty cycle is acceptable.
- At 60 °C ambient the derated continuous current is 1.47 A, and $1.537 > 1.47$ A, so the design is thermally overloaded.
- The single-node estimate with temperature-dependent resistance (free air, $R_{th} = 16.2$ K/W) gives $a = 0.210$ and $T_{w,ss} \approx 138$ °C at 60 °C ambient, above the 130 °C limit.

Corrective options and their estimated effect at 60 °C ambient:

| Option | Result |
| --- | --- |
| Reduce hold current from 1.5 A to 1.2 A (20 % less hold force) | $I_{rms} = 1.37$ A, below the 1.47 A derated limit |
| Mount the motor on an aluminum bracket ($R_{th} = 10.5$ K/W) | Derated continuous current rises to 1.83 A; single-node estimate $T_w \approx 106$ °C with 1.5 A hold |
| Use a self-locking screw or brake | Hold current approaches zero |
| Shorten hold time or increase idle time | Lower RMS current |

### Transient Overload Capability

Short peaks above the continuous rating are allowed while the winding temperature stays below its limit. For a first-order winding node heated by a power step $P_{over}$ from an initial temperature $T_0$, with the housing temperature $T_h$ treated as approximately constant during the short pulse:

$$T_{ss} = T_h + P_{over} R_{wc}, \qquad t_{max} = \tau_w \ln\!\left(\frac{T_{ss} - T_0}{T_{ss} - T_{max}}\right), \qquad \tau_w = R_{wc} C_w$$

**Example**

For the reference motor, $\tau_w = 4.5 \times 4 = 18$ s. Take a 4 A overload with hot resistance (32 W, which is conservative), housing at 50 °C and winding starting at 60 °C:

$$T_{ss} = 50 + 32 \times 4.5 = 194\ \text{°C}, \qquad t_{max} = 18 \ln\!\left(\frac{194 - 60}{194 - 130}\right) \approx 13.3\ \text{s}$$

A 0.4 s grasp pulse is therefore thermally safe in isolation. Repeated pulses accumulate, which is why the RMS and transient checks both matter. Drives implement a similar idea with a normalized "I²t" accumulator.

$$\tau_{th}\,\dot{\theta} = \left(\frac{I}{I_c}\right)^2 - \theta, \qquad \text{fault or foldback as } \theta \to 1$$

Here $\theta$ is the normalized thermal state, with $\theta = 1$ meaning the winding is at its limit for continuous operation.

### Driver and Power Electronics

In integrated smart grippers the driver sits next to the motor and shares the same housing, so its losses add to the heat that must leave through the same surface.

- **MOSFET junction temperature:** $T_j = T_{case} + P\,R_{\theta JC}$ or $T_j = T_a + P\,R_{\theta JA}$. Design for a junction margin below the absolute maximum, since reliability falls with temperature.
- **$R_{DS(on)}$ rises with temperature,** often by 50–100 % between 25 °C and 125 °C depending on the device, increasing conduction loss as the driver warms.
- **PCB as heat spreader:** copper pours, thermal vias under power devices, and a thermal pad to the housing can lower $R_\theta$ substantially.
- **Driver foldback:** most drives reduce output current or shut down when an internal temperature threshold is reached. The driver's temperature limit is often reached before the motor winding limit in compact actuators.
- **Regeneration and braking:** energy returned during deceleration can heat the bus or a braking resistor. Gripper energy levels are small, but check high-inertia tools.

Actuators that expose internal temperature registers (for example, smart servos with a "present temperature" and "temperature limit" register, where the default limit is commonly around 80 °C [version and model dependent]) typically measure a board or housing location, not the winding.

### Sensing and Estimating Temperature

| Sensor | Characteristics | Use |
| --- | --- | --- |
| NTC thermistor | Cheap, strongly nonlinear, ±1–5 °C typical | Built into many motors and drives |
| PTC thermistor (switch type) | Resistance jumps sharply at a trip temperature | Hardware over-temperature trip |
| Silicon PTC (KTY type) | Smooth, near-linear, wide range | Continuous winding temperature monitoring |
| Pt1000 / RTD | Accurate and linear | Precision monitoring and test |
| Thermocouple | Wide range, fast | Test and characterization |
| Bimetal thermostat | Opens contact at fixed temperature | Last-resort cutout |
| Infrared sensor or camera | Non-contact | Validation; emissivity errors on shiny metal |

**Sensor placement matters.** A thermistor embedded in the winding tracks winding heating quickly. A sensor on the PCB or housing lags the winding and, during overload, the winding can be tens of kelvin hotter than the housing reading [varies with design].

#### Resistance Method (Winding Average Temperature)

Measure the cold resistance $R_1$ at known temperature $T_1$ and the hot resistance $R_2$, then:

$$T_2 = \frac{R_2}{R_1}\left(234.5 + T_1\right) - 234.5$$

**Example**

With $R_1 = 1.424\ \Omega$ at $T_1 = 25$ °C and $R_2 = 1.80\ \Omega$:

$$T_2 = \frac{1.80}{1.424}(259.5) - 234.5 \approx 93.5\ \text{°C}$$

This gives the average winding temperature, not the hot-spot temperature, so allow a margin for the gradient.

#### Model-Based Estimation

A thermal observer runs the two-node model in firmware using measured current and a housing or board temperature sensor. It estimates the winding temperature and can include resistance correction, $K_t$ compensation and prediction of time to limit. Parameters ($R_{wc}$, $R_{ca}$, $C_w$, $C_h$) should be identified from test data, because the mounting condition changes $R_{ca}$ significantly.

### Thermal Management Techniques

#### Reduce Heat Generation

| Technique | Effect | Trade-off |
| --- | --- | --- |
| Self-locking screw, worm, or brake | Zero hold current | Lower efficiency and back-drivability; verify under vibration |
| Two-stage grip (high force to secure, lower force to hold) | Large $I^2$ saving during hold | Requires friction and payload margin |
| Higher gear ratio | Copper loss falls as $1/N^2$ | Slower motion, more friction and backlash |
| Larger or lower-resistance motor | Lower $I^2 R$ at the same torque | Mass and size at the wrist |
| Idle current reduction (steppers) | Lower standstill heat | Reduced holding torque |
| Brake or solenoid economizer (pull-in then PWM hold) | Large reduction in coil heating | Needs correct pull-in and hold levels |
| Lower PWM frequency | Reduced switching loss | More audible noise and current ripple |
| Motion planning | Smoother, lower peak-current profiles | Longer cycle time |

#### Improve Heat Removal

| Technique | Notes |
| --- | --- |
| Mount to a metal bracket or the gripper body with a thermal interface material | Lower $R_{ca}$; clean flat surfaces, controlled pressure |
| Thermally conductive potting | Improves winding-to-case conduction and PCB heat spreading |
| Aluminum housing instead of plastic | Housing spreads heat and conducts to the mount |
| Fins or increased surface area | Raises $hA$; matters most in natural convection |
| Conduction to the robot flange | Reduces tool temperature but adds heat to the wrist; check the robot's payload and wrist temperature limits |
| PCB copper pours and thermal vias | Reduces driver junction temperature |

#### Active Cooling

| Method | Sizing relation | Comments |
| --- | --- | --- |
| Forced air (fan) | $\dot{V} = \dfrac{P}{\rho c_p \Delta T_{air}}$ | For 20 W and a 10 K air rise: about 1.7 L/s (about 3.5 CFM). Filters and dust sealing needed. |
| Compressed-air jet or vortex cooler | Uses plant air | Common in factories; consumes air and needs dry, clean supply |
| Liquid cooling (cold plate or jacket) | $\dot{m} = \dfrac{P}{c_p \Delta T_{liq}}$ | For 200 W and a 5 K water rise: about 0.57 L/min. Used for high-power spindles; adds hoses and leak risk |
| Thermoelectric (Peltier) | Adds extra heat to reject | Rarely used for grippers |

#### System-Level Strategies

- Schedule heavy tasks so that high-load cycles are alternated with low-load cycles.
- Use temperature-aware task planning: slow the cycle rate when the tool reports high temperature.
- Place thermal breaks (low-conductivity spacers, standoffs, heat shields) between hot processes and actuators.
- For hot environments (foundries, ovens, welding cells), derate the ambient rating and consider shielding, air purge or isolation.
- For cold environments, account for increased grease viscosity (higher friction and start-up current) and condensation risk when moving between temperature zones.

### Software Thermal Protection Architecture

A layered scheme protects both the actuator and the process:

1. Estimate temperature with a model plus sensor fusion.
2. Warn the cell controller before limits are reached.
3. Fold back the current limit gradually toward the derated continuous rating.
4. Trip and latch only when a hard limit is exceeded or sensor data are invalid.

```mermaid
flowchart TD
    A["Sample housing temperature, board temperature and phase current"] --> B["Update two-node thermal model and I2t state"]
    B --> C{"Sensor fault or implausible reading?"}
    C -- "Yes" --> D["Limit current to conservative value and raise warning"]
    C -- "No" --> E{"Estimated winding temperature below warning threshold?"}
    E -- "Yes" --> F["Allow full peak current"]
    E -- "No" --> G{"Below cutoff threshold?"}
    G -- "Yes" --> H["Fold back current limit toward derated continuous rating"]
    G -- "No" --> I["Disable torque and latch over-temperature fault"]
    D --> J["Report derating status to cell controller"]
    H --> J
    F --> K["Apply limit to current loop"]
    J --> K
    I --> K
```

**Foldback and process safety.** Foldback reduces available force or torque. For a gripper this can mean a lower clamping force and a risk of dropping the payload. The cell controller should receive a derating flag so it can stop, slow down or re-grasp before the force falls below the required margin.

**Hysteresis.** Use separate thresholds for entering and leaving a derated state so the limit does not oscillate around a single temperature.

**Example**

The following Python script simulates the two-node model of the reference motor over the 10 s duty cycle, compares hold currents and ambient temperatures, and tests a thermal foldback on the hold current. Parameters are illustrative.

```python
import math

K_CU = 234.5

class MotorThermal:
    def __init__(self, r25=1.4238, r_wc=4.5, r_ca=11.7,
                 c_w=4.0, c_h=60.0, t_amb=25.0):
        self.r25, self.r_wc, self.r_ca = r25, r_wc, r_ca
        self.c_w, self.c_h, self.t_amb = c_w, c_h, t_amb
        self.t_w = t_amb   # winding temperature
        self.t_h = t_amb   # housing temperature

    def resistance(self, t_w):
        return self.r25 * (K_CU + t_w) / (K_CU + 25.0)

    def step(self, i, dt):
        p = i * i * self.resistance(self.t_w)
        q_wc = (self.t_w - self.t_h) / self.r_wc
        q_ca = (self.t_h - self.t_amb) / self.r_ca
        self.t_w += dt * (p - q_wc) / self.c_w
        self.t_h += dt * (q_wc - q_ca) / self.c_h
        return p

def foldback(t_w, t_knee=110.0, t_cut=130.0):
    return max(0.0, min(1.0, (t_cut - t_w) / (t_cut - t_knee)))

def cycle_current(t, hold_a):
    tc = t % 10.0
    if tc < 0.4:
        return 4.0        # close
    if tc < 6.4:
        return hold_a     # hold
    if tc < 6.8:
        return 3.0        # open
    return 0.2            # idle

def simulate(hold_a, t_amb, use_foldback=False, duration=7200.0, dt=0.01):
    m = MotorThermal(t_amb=t_amb)
    peak = 0.0
    for k in range(int(duration / dt)):
        t = k * dt
        i = cycle_current(t, hold_a)
        if use_foldback:
            i *= foldback(m.t_w)
        m.step(i, dt)
        if t > duration - 20.0:
            peak = max(peak, m.t_w)
    return peak, m.t_h

for hold, amb, fb in [(1.5, 25, False), (1.5, 60, False),
                      (1.2, 60, False), (1.5, 60, True)]:
    pk, th = simulate(hold, amb, fb)
    print(f"hold={hold} A amb={amb} C foldback={fb}: "
          f"peak Tw={pk:.1f} C, Th={th:.1f} C")

# Short-overload time with the winding node (housing assumed 50 C)
tau = 4.5 * 4.0
t_ss = 50 + 32 * 4.5
print(f"overload t = {tau * math.log((t_ss - 60) / (t_ss - 130)):.1f} s")
```

**Output**



```
hold=1.5 A amb=25 C foldback=False: peak Tw=95.2 C, Th=74.8 C
hold=1.5 A amb=60 C foldback=False: peak Tw=139.7 C, Th=116.5 C
hold=1.2 A amb=60 C foldback=False: peak Tw=119.9 C, Th=102.6 C
hold=1.5 A amb=60 C foldback=True: peak Tw=113.8 C, Th=98.2 C
overload t = 13.3 s
```

Interpretation:

- At 25 °C ambient the design is thermally comfortable, but the housing at about 75 °C is too hot to touch comfortably. Surface temperature can be a separate limit from winding temperature.
- At 60 °C ambient with 1.5 A hold, the winding exceeds 130 °C, matching the RMS-based prediction.
- Reducing hold current to 1.2 A brings the winding to about 120 °C.
- Foldback holds the winding near the knee temperature, at the price of reduced hold force during hot operation.

Results depend on the assumed parameters and the simple Euler integration. Real devices differ, so identify parameters from measurements.

**Embedded-style normalized I²t limiter (C)**

```c
typedef struct {
    float theta;    /* normalized thermal state, 1.0 = limit at continuous rating */
    float tau_s;    /* winding thermal time constant [s] */
    float dt_s;     /* update period [s] */
} I2tState;

/* i_cont: continuous current already derated for ambient temperature */
float i2t_update(I2tState *s, float i_meas, float i_cont)
{
    float x = (i_meas * i_meas) / (i_cont * i_cont);
    s->theta += (s->dt_s / s->tau_s) * (x - s->theta);
    return s->theta;
}

float current_limit(const I2tState *s, float i_peak, float i_cont)
{
    const float knee = 0.85f, cut = 1.0f;
    float k = (cut - s->theta) / (cut - knee);
    if (k > 1.0f) k = 1.0f;
    if (k < 0.0f) k = 0.0f;
    /* fold back toward the derated continuous rating, not to zero */
    return i_cont + k * (i_peak - i_cont);
}

float i_cont_derated(float i_c25, float t_max, float t_amb)
{
    float num = t_max - t_amb;
    return (num <= 0.0f) ? 0.0f : i_c25 * sqrtf(num / (t_max - 25.0f));
}
```

Folding back toward the derated continuous current, rather than to zero, keeps the tool functional and keeps the long-term thermal state bounded, provided the derated continuous current is correct for the actual mounting.

### Application-Specific Considerations

- **Cobot and human-collaborative grippers.** Exposed surface temperature can be limited by touch-safety considerations (ISO 13732-1 gives contact temperature thresholds depending on material and contact time), so the housing temperature may need to be limited well below the winding limit.
- **Precision and metrology tasks.** Thermal expansion changes finger positions. For aluminum, with a coefficient of expansion near 23 µm/(m·K), a 100 mm finger heated by 50 K grows about 0.115 mm. Use temperature compensation or allow warm-up and thermal equilibrium before precision tasks.
- **Vacuum and cleanroom tools.** Without air, heat leaves only by conduction through the mount and radiation, so design a deliberate conductive path and avoid assuming convective cooling.
- **Washdown and food-grade tools.** Sealed stainless housings have lower conductivity than aluminum and no airflow; use conservative derating.
- **High-power rotating tools (spindles, deburring, screwdriving).** Continuous power is high, iron and bearing losses matter, and liquid cooling or air cooling is common.
- **Shape-memory alloy and other thermally driven actuators.** Heat is the actuation mechanism, so cooling time limits the cycle rate directly.
- **Battery-powered mobile end effectors.** Cell temperature limits both discharge current and charging, and cold operation reduces available power.
- **Multi-finger hands.** Dense packing of small actuators in a closed palm gives low surface area per watt; a small power per joint can still heat the structure.

### Testing and Validation

1. **Instrument the unit.** Place thermocouples or thermistors on the winding (or use the resistance method), the housing, the mount, the driver board and the ambient air.
2. **Identify thermal parameters.** Apply a constant current step (a stall or hold test) and record temperature until steady state. Estimate $\tau_{th}$ as the time to reach 63.2 % of the final rise, and $R_{th} = \Delta T_{ss}/P$. Fit the two-node model to the full curve for better accuracy.
3. **Soak under the real duty cycle.** Run the actual cycle until the temperature is stable (typically at least $5\tau$ of the slowest mode) at the worst-case ambient and the real mounting.
4. **Include the worst case.** Combine maximum ambient, longest hold time, highest payload, lowest bus voltage and worst-case cable and enclosure conditions.
5. **Verify protection.** Confirm that warning, foldback and trip thresholds act as designed, that recovery works with hysteresis, and that the cell controller receives the derating flag.
6. **Check surface temperature and thermal imaging.** Use a calibrated emissivity setting or a matte coating on shiny metal, since infrared readings of bare aluminum are unreliable.
7. **Check force repeatability when hot.** Measure grip force against current at cold and hot conditions to quantify the $K_t$ drift.
8. **Age and cycle.** For lifetime claims, run accelerated thermal cycling and long-term hot soak per applicable environmental test practices (for example the IEC 60068-2 family).

### Relevant Standards

| Standard | Topic |
| --- | --- |
| IEC 60034-1 | Rotating electrical machines, rating and performance, duty types, temperature rise |
| IEC 60034-11 | Built-in thermal protection for rotating machines |
| IEC 60085 | Thermal evaluation and classification of electrical insulation |
| IEC 61800-5-1 | Safety requirements for adjustable-speed power drive systems, including thermal requirements |
| IEC 60204-1 | Electrical equipment of machines |
| IEC 60529 | IP enclosure ratings (sealing affects cooling) |
| IEC 60068-2 series | Environmental testing (temperature tests) |
| ISO 13732-1 | Contact with hot surfaces, burn thresholds |
| ISO 10218 and ISO/TS 15066 | Robot and collaborative robot safety (thermal hazards must be considered within the risk assessment) |

Applicable requirements depend on the product, region and certification route, so confirm with the relevant standard and certification body.

### Common Pitfalls

- Using the peak current or the grasp current alone to size the actuator, ignoring the long hold phase.
- Comparing the continuous rating at 25 °C with a real ambient of 50 °C or more without derating.
- Mounting a motor on an insulating plastic bracket when the datasheet rating assumes an aluminum heat sink.
- Trusting a housing or PCB temperature reading as the winding temperature.
- Ignoring the drop in $K_t$ when hot, so grip force silently falls as the gripper warms.
- Ignoring increased resistance when hot, which underestimates heating.
- Using foldback without informing the controller, so the gripper loses force without any process-level reaction.
- Neglecting the heat conducted into the robot wrist or tool changer.
- Neglecting the combined effect of a sealed enclosure and high ambient temperature.
- Assuming a self-locking screw holds permanently under vibration without checking.

### Design Checklist

1. Compute the RMS current (or power) over the true duty cycle, including hold, idle and worst-case payload.
2. Determine the worst-case ambient temperature at the tool, including nearby heat sources.
3. Derate the continuous rating for ambient temperature, mounting, enclosure, altitude and switching frequency.
4. Verify the winding, magnet, driver, encoder, lubricant and plastic limits against the predicted temperatures.
5. Eliminate holding current where possible with a self-locking mechanism, brake or reduced hold force.
6. Define the thermal path: interface material, bracket, housing material and surface area.
7. Add temperature sensing and a model-based estimator; define warning, foldback and trip thresholds with hysteresis.
8. Compensate or monitor force drift due to $K_t$ and resistance changes.
9. Verify touch-temperature limits where humans may contact the tool.
10. Validate by measurement at worst-case conditions and document the thermal parameters and derating curve.

**Conclusion**

Thermal limits, not peak torque, usually decide whether an electric end effector survives continuous production. Heat is generated mainly by copper loss that grows with the square of current, and the compact tool has little cooling capacity. A sound design combines accurate duty-cycle analysis (RMS current and transient checks), a derating strategy tied to ambient temperature and mounting, loss-reduction measures such as self-locking mechanisms and reduced hold force, effective heat paths, and protective firmware that uses a thermal model rather than a single housing sensor. Validation on the real mounting at worst-case ambient closes the loop. Results in this reference are based on illustrative parameters, and real devices and installations may behave differently.

**Related Topics**

- Torque constant, motor constant and motor sizing for grippers
- Continuous and peak torque specification for servo and stepper actuators
- Self-locking and non-back-drivable drive mechanisms for grippers
- Force and torque control with current-based and sensor-based feedback
- Brake and holding mechanisms in electric end effectors
- Motor drive electronics, PWM and current-loop control
- Thermal interface materials and heat sink design
- Sealing, IP ratings and environmental protection for tooling
- Thermal expansion and its effect on tool accuracy
- Condition monitoring and predictive maintenance for end effectors