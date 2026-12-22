## Brushed and Brushless DC Motors


### Introduction and Scope

Electric end effectors use small DC motors as their prime movers, in parallel and angular electric grippers, rotary wrists, tool changers, screwdriving and nutrunning spindles, linear slides, and compact vacuum pumps. Two motor families dominate:

- **Brushed DC (BDC) motors** commutate mechanically. Carbon or metal brushes slide on a segmented commutator and switch the current in the rotor windings.
- **Brushless DC (BLDC) motors** commutate electronically. A permanent-magnet rotor turns inside stator windings that an inverter switches according to rotor position. When the winding is driven with sinusoidal currents, the same machine is often called a permanent magnet synchronous motor (PMSM).

Both share the same first-order torque, speed, and voltage relationships. They differ in cost, lifetime, electrical noise, efficiency, controllability, and the electronics needed to run them. In an end effector those differences show up as:

- **Holding and stall behavior.** Grippers spend much of their time stalled against a part while holding force.
- **Mass and volume at the robot wrist.** Every gram adds payload and inertia.
- **Supply constraints.** Tool-flange power is limited (commonly a 24 V or 48 V supply with modest current, though this varies by robot and should be checked).
- **EMI sensitivity.** Sensors and fieldbus communication sit centimeters from the motor.
- **Cleanliness and lifetime.** Brush dust and wear matter in cleanroom, food, and high-cycle applications.

Numeric values below are typical or illustrative. Real motors vary by manufacturer, winding, temperature, and drive, so verify against datasheets and measure the installed system.

### Electromechanical Fundamentals

#### Motor Model

A permanent-magnet DC motor, brushed or brushless in its idealized commutated form, is described by an electrical equation and a mechanical equation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" aria-labelledby="dcm-title">
<title id="dcm-title">DC Motor Equivalent Circuit and Mechanical Model (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DC Motor Equivalent Circuit and Mechanical Model (svg_diagram)</text>
<path d="M80 100 H140 M220 100 H260 M340 100 H460 M460 100 V122 M460 178 V200 H80 V178 M80 122 V100" stroke="#111111" stroke-width="2" fill="none" />
<circle cx="80" cy="150" r="28" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="80" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">V</text>
<rect x="140" y="85" width="80" height="30" fill="#fed7aa" stroke="#9a3412" stroke-width="2" />
<text x="180" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">R</text>
<rect x="260" y="85" width="80" height="30" fill="#bfdbfe" stroke="#1e40af" stroke-width="2" />
<text x="300" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">L</text>
<circle cx="460" cy="150" r="28" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="460" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">e = Ke·ω</text>
<text x="460" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(back-EMF)</text>
<text x="200" y="72" font-family="Arial, sans-serif" font-size="12" fill="#111111">armature current i</text>
<line x1="150" y1="64" x2="230" y2="64" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="490" y1="150" x2="560" y2="150" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<text x="525" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T = Kt·i</text>
<rect x="560" y="105" width="160" height="90" fill="#e9d5ff" stroke="#6b21a8" stroke-width="2" />
<text x="640" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Rotor and load</text>
<text x="640" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">inertia J, viscous B</text>
<text x="20" y="245" font-family="Arial, sans-serif" font-size="12" fill="#111111">Electrical: V = R·i + L·di/dt + Ke·ω</text>
<text x="20" y="266" font-family="Arial, sans-serif" font-size="12" fill="#111111">Mechanical: J·dω/dt = Kt·i − B·ω − T_friction − T_load</text>
</svg>

$$V = R\,i + L\frac{di}{dt} + K_e\,\omega$$



$$J\frac{d\omega}{dt} = K_t\,i - B\,\omega - T_{fric} - T_{load}$$

Here $V$ is the terminal voltage, $R$ the terminal resistance, $L$ the inductance, $K_e$ the back-EMF constant, $\omega$ the angular speed, $K_t$ the torque constant, $J$ the total inertia, $B$ the viscous damping coefficient, $T_{fric}$ the Coulomb friction torque, and $T_{load}$ the external load torque.

In SI units the two constants are numerically equal, so $K_t = K_e$ (N·m/A equals V·s/rad). This equality is a consistency check on datasheet values. Datasheets often quote $K_e$ in V/krpm or $K_t$ in mN·m/A, so convert units first.

For a brushless motor the same equations hold in a simplified, per-conduction-interval form. Datasheet parameters are usually defined as line-to-line quantities, so the "terminal resistance" is the resistance of two phases in series. Back-EMF constants may be quoted as peak or RMS, and phase or line-to-line, so confirm the definition before using them in calculations.

#### Steady-State Characteristics

Setting the derivatives to zero gives the speed-torque relationship:

$$\omega = \frac{V}{K_e} - \frac{R}{K_e K_t}\,T$$

Key operating points:

$$\omega_{nl} \approx \frac{V - I_0 R}{K_e}, \qquad T_{stall} = \frac{K_t V}{R}, \qquad I_{stall} = \frac{V}{R}$$

where $I_0$ is the no-load current (the friction and iron-loss current). The speed-torque line falls linearly from no-load speed to stall torque, and current is nearly proportional to torque:

$$i \approx \frac{T_{shaft}}{K_t} + I_0$$

Mechanical output power peaks at half the stall torque:

$$P_{mech,max} \approx \frac{\omega_{nl}\,T_{stall}}{4}$$

This peak is not where the motor should normally run. Efficiency there is low, and heating is substantial. Peak efficiency occurs at a much lower torque, near:

$$I_{\eta,max} \approx \sqrt{I_0\,I_{stall}}$$

The speed constant is the reciprocal of $K_e$. Speed at a given voltage rises linearly with $V$, which is why voltage (PWM duty) controls speed, and current controls torque.

#### Dynamic Behavior

Two time constants characterize the response:

$$\tau_e = \frac{L}{R}, \qquad \tau_m = \frac{J\,R}{K_t K_e} = \frac{J\,R}{K_t^2}$$

- The **electrical time constant** is usually in the range of fractions of a millisecond to a few milliseconds for small motors, so current loops can run at several kHz.
- The **mechanical time constant** (no-load, step in voltage) ranges from milliseconds for coreless motors to tens of milliseconds for iron-core types.
- The motor constant $K_m = K_t/\sqrt{R}$ (N·m/√W) measures how much torque a motor produces for a given copper loss. It is the best single figure for comparing motors of similar size when thermal limits dominate, as they do in holding applications.
- A low-inertia rotor (coreless brushed, slotless brushless) gives fast acceleration. Maximum acceleration with no load is approximately $\alpha_{max} = T_{peak}/J_{rotor}$.

#### Losses, Efficiency, and Motor Constant

Loss components:

| Loss | Origin | Behavior |
| --- | --- | --- |
| Copper loss | $I^2R$ in the windings | Dominant at high torque and at stall. Rises with temperature |
| Iron loss | Hysteresis and eddy currents in laminations | Rises with speed and frequency, is small in coreless and slotless designs |
| Friction | Bearings, brushes (brushed motors), seals, windage | Brush friction is an extra term for brushed motors |
| Commutation losses | Brush contact voltage drop (brushed), switching and conduction in the drive (brushless) | Brush drop is roughly constant (about 0.5 to 2 V total depending on brush material [Unverified, datasheet-dependent]) |

Efficiency is:

$$\eta = \frac{T\,\omega}{V\,i}$$

Small brushed motors typically reach peak efficiencies around 60 to 85%, and small brushless motors often reach higher values, although the numbers depend heavily on size and design.

#### Thermal Behavior

Winding temperature is the main limit on continuous torque. Copper resistance rises with temperature:

$$R(\vartheta) = R_{25}\left[1 + \alpha_{Cu}\,(\vartheta - 25)\right], \qquad \alpha_{Cu} \approx 0.0039\ \text{K}^{-1}$$

Hot-winding resistance is roughly 30 to 40% higher than at 25 °C for a 100 K rise, so torque per unit voltage falls as the motor heats. Magnet strength also falls with temperature (a loss of about 0.1 %/K is common for neodymium magnets, and higher for ferrite [Unverified, grade-dependent]), which reduces $K_t$ and $K_e$ slightly.

A first-order thermal model:

$$\vartheta_w - \vartheta_{amb} = R_{th}\,P_{loss}$$

where $R_{th}$ is the thermal resistance from winding to ambient (K/W). Datasheets usually give $R_{th}$ for the winding-to-housing and housing-to-ambient paths and a winding thermal time constant. The thermal time constant of the winding is short (seconds), and that of the housing is much longer (minutes). Short peaks above the continuous rating are permitted if the winding stays below its limit.

Continuous stall torque is where the motor holds a load indefinitely without exceeding the temperature limit:

$$I_{cont} = \sqrt{\frac{\vartheta_{w,max} - \vartheta_{amb}}{R_{th}\,R(\vartheta_{w,max})}}, \qquad T_{cont} = K_t\,I_{cont}$$

Insulation classes per IEC 60085 (for example, class B at 130 °C, F at 155 °C, H at 180 °C) set the maximum winding temperature, but the motor manufacturer's rated limit governs.

### Brushed DC Motors

#### Construction and Types

A brushed motor has permanent magnets (or a field winding in larger machines) on the stator and a wound armature on the rotor. A commutator of copper segments is fixed to the rotor shaft. Spring-loaded brushes press against it and feed current to the windings in sequence, so the torque-producing field stays aligned as the rotor turns.

| Type | Construction | Characteristics | End-effector use |
| --- | --- | --- | --- |
| Slotted-core (iron-core) | Laminated rotor with slots, windings in the slots | Higher inertia, low cost, strong cogging at low speed | Low-cost grippers, pumps, simple actuators |
| Skewed-slot core | Slots skewed to reduce cogging | Smoother torque | General motion with moderate smoothness needs |
| Coreless (ironless, moving-coil) | Self-supporting skew-wound or honeycomb coil, no iron in the rotor | Very low inertia, very low inductance, no cogging, low iron loss, fast response | Compact precision grippers, fast small actuators |
| Disc or pancake | Flat armature | Short axial length, low inertia | Space-limited wrists and flat actuators |
| Wound-field / series / shunt | Field coils instead of magnets | Different speed-torque shapes | Rare in small end effectors |

Brush materials differ in friction and contact behavior:

- **Carbon and graphite brushes** are robust and used for higher current. They produce carbon dust and need a thicker commutator layer.
- **Precious-metal brushes** (in small coreless motors) suit low current and low noise, and are less suited to high current or frequent reversals under load.

#### Commutation and Brush Behavior

- Commutation is automatic and positionally locked to the rotor, so the simplest drive is a DC voltage. Reversing polarity reverses direction.
- Each commutator segment transition shorts a coil momentarily. The coil's inductance resists current reversal, which causes **sparking** and electrical noise. Brush position, interpoles in larger machines, and suppression networks reduce it.
- The brush-commutator contact has a voltage drop that is nearly constant and slightly sensitive to current and speed.
- **Brush and commutator wear** is the main lifetime limit. Wear products can contaminate the motor and surroundings. Life depends strongly on current, speed, duty cycle, temperature, humidity, and brush material, and typically ranges from hundreds to several thousand hours for carbon-brush motors under load. Many small precious-metal-brush motors are rated differently, so always use the manufacturer's life data for the actual operating conditions [Unverified].
- Brush life shortens with high peak currents, frequent reversals, stalls, and dry or very humid atmospheres. Many grippers stall repeatedly by design, so peak and stall current limits matter.
- Brushed motors are more tolerant of drive faults and simple supplies, because there is no need to know rotor position.

#### Drive and Control

- A **single-sided switch** or MOSFET with PWM controls one direction. An **H-bridge** provides both directions and braking. Integrated brushed-motor driver ICs combine the bridge, current sensing, and protection.
- **Speed control:** vary the average voltage by PWM duty cycle. **Torque control:** limit or regulate armature current using a shunt resistor and current loop.
- **PWM frequency:** low-inductance motors need high switching frequency (commonly 20 kHz or higher) to keep current ripple down and the switching tone above the audible range. With low inductance, ripple current can be large relative to the average current, which raises heating without producing torque. Added series inductance can substitute for higher frequency.
- **Braking:** shorting the terminals (dynamic braking) brakes the rotor by dissipating energy in the winding resistance. **Regenerative braking** returns energy to the supply, which can raise the bus voltage and needs a path (capacitor, regenerative supply, or braking resistor) or a drive that limits deceleration.
- **Stall detection** is simple, because current rises toward $V/R$. This makes current thresholds a common way to detect gripper contact and to detect jams, although friction and supply variation should be accounted for.
- **Position and speed feedback:** an encoder on the motor or output shaft is typical. Back-EMF-based speed estimation is possible but weak at low speed.
- **Inrush and stall current** can be many times the rated current. A tool-flange supply with limited current can brown out, so apply current limiting and ramped starts.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Simple, inexpensive drive electronics | Brush and commutator wear limits lifetime |
| Good torque at low speed, easy direction reversal | Brush dust, sparking, EMI |
| Low cost at small sizes, widely available | Lower continuous power density at equal size |
| Works from a plain DC supply without position sensing | Heat is generated in the rotor, which is harder to cool |
| Coreless types offer very low inertia and no cogging | Brush friction adds to losses and noise |
| Tolerant of faults in simple systems | Less suitable for cleanroom, vacuum, or very high duty applications |

### Brushless DC Motors

#### Construction and Types

A brushless motor places permanent magnets on the rotor and the three-phase windings on the stator, which makes heat easy to conduct to the housing. An inverter switches the phases in synchrony with rotor position. No brushes or commutator are present, so wear is limited mainly to bearings.

| Variation | Description | Effect |
| --- | --- | --- |
| Inner rotor | Magnet rotor inside the stator | Low inertia, good heat path, common in actuators and grippers |
| Outer rotor | Magnet rotor outside the stator | Higher torque at low speed for a given diameter, higher inertia, common in fans and direct-drive wrists |
| Slotted stator | Windings in slots of laminated iron | Higher torque density, noticeable cogging |
| Slotless stator | Windings in the airgap, no teeth | No cogging, low inductance, lower torque density per volume, needs higher PWM frequency |
| Frameless (kit) motor | Rotor and stator supplied without housing or bearings | Compact integration in robot joints and wrists |
| Pole count | Commonly 2 to 14 poles in small motors | Higher pole count gives more torque at low speed and a higher electrical frequency |
| Hall sensors | Three digital sensors, 120 electrical degrees apart | Cheap six-step commutation and low-resolution position |
| Integrated drive | Motor, drive electronics, and often a fieldbus interface in one housing | Common in electric grippers |

The relationship between electrical and mechanical quantities, with $p$ pole pairs:

$$\theta_e = p\,\theta_m, \qquad \omega_e = p\,\omega_m, \qquad f_e = \frac{p\,n}{60}$$

where $n$ is speed in rpm.

#### Commutation Methods

**Six-step (trapezoidal) commutation.** Two of the three phases conduct at any time, with 120° electrical conduction, giving six commutation steps per electrical revolution. Hall sensors indicate the sector. It is simple and needs a low-cost microcontroller, but it produces torque ripple at each commutation step. A representative energizing sequence is shown below. The mapping between Hall codes and sectors depends on motor winding and sensor placement, so follow the datasheet.

| Sector | High side on | Low side on | Floating phase |
| --- | --- | --- | --- |
| 1 | A | B | C |
| 2 | A | C | B |
| 3 | B | C | A |
| 4 | B | A | C |
| 5 | C | A | B |
| 6 | C | B | A |

In six-step operation, the torque relationship uses the line-to-line constants and the DC bus current:

$$T \approx K_t\,I_{dc}, \qquad \omega \approx \frac{V - R_{LL}\,I_{dc}}{K_e}$$

where $R_{LL}$ is the line-to-line resistance (two phases in series for a wye winding) and $K_e$ is the line-to-line back-EMF constant. [Inference] These relations are accurate in the plateau regions of an ideal trapezoidal motor and lose precision with strong commutation transients or phase advance.

**Sinusoidal commutation.** Three phase currents follow sine waves aligned with the rotor angle, which needs a position sensor with fine resolution (encoder, resolver, or interpolated magnetic sensor). It gives smoother torque than six-step.

**Field-oriented control (FOC, vector control).** The three phase currents are transformed into a rotating frame aligned with the rotor flux, so that torque and flux are controlled by two independent DC-like current components.

Clarke transform (amplitude-invariant form):

$$i_\alpha = i_a, \qquad i_\beta = \frac{i_a + 2\,i_b}{\sqrt{3}}$$

Park transform:

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e, \qquad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

For a surface-mounted permanent magnet motor, torque is proportional to the quadrature current:

$$T = \tfrac{3}{2}\,p\,\lambda_m\,i_q$$

where $\lambda_m$ is the permanent-magnet flux linkage (peak, per phase). The usual strategy sets $i_d = 0$ for surface-mount magnets, and $i_d < 0$ (field weakening) extends speed range above the base speed at the cost of efficiency and demagnetization margin. The maximum linear phase-voltage amplitude with space-vector modulation is approximately $V_{dc}/\sqrt{3}$.

Relationship between constants [Inference, for sinusoidal back-EMF]: the peak phase back-EMF is $p\,\lambda_m\,\omega_m$, the line-to-line peak is $\sqrt{3}\,p\,\lambda_m\,\omega_m$, and the torque constant referenced to the peak phase current is $\tfrac{3}{2}\,p\,\lambda_m$. Datasheet conventions (peak or RMS, phase or line-to-line, per krpm or per rad/s) vary, so verify before mixing parameters from different sources.

#### Position Sensing

| Sensor | Resolution | Strengths | Limitations |
| --- | --- | --- | --- |
| Hall sensors | 6 states per electrical revolution | Cheap, robust, adequate for six-step | Coarse, poor low-speed velocity estimate, not enough for smooth sinusoidal drive alone |
| Incremental encoder (optical or magnetic) | Hundreds to thousands of counts per revolution | Fine resolution, standard for servo control | Needs index or homing, adds size and cost |
| Absolute encoder (magnetic or optical, single or multi-turn) | Typically 12 to 19 bits or more | Position known at power-up, no homing | Cost, communication interface |
| Resolver | Analog, high resolution after conversion | Very robust to temperature, shock, and contamination | Needs a resolver-to-digital converter, larger |
| Sensorless (back-EMF zero-crossing or observer) | Depends on speed | No sensors, reduces cost and wiring | Fails or degrades at low speed and standstill, which makes it unsuitable for grippers that stall and hold |

For end effectors that hold force at standstill, a sensored motor is normally required. Sensorless methods rely on measurable back-EMF, which vanishes at zero speed, so startup and holding need special handling [Inference: some injection-based methods work at standstill but add complexity].

#### Torque Ripple and Cogging

- **Cogging torque** arises from the interaction of rotor magnets with stator slot openings. It causes position-dependent detent torque even with no current. Slotless and skewed designs reduce it.
- **Commutation ripple** in six-step operation appears as torque dips at each switching step, with fundamental frequency at $6 f_e$.
- **Harmonic ripple** comes from non-ideal back-EMF waveform and current distortion.
- In grippers, ripple causes uneven closing speed and force fluctuations at low speed. In precision handling, choose slotless or sinusoidal/FOC control, or use sufficient gear reduction so ripple is filtered by inertia.

#### Drive Electronics

- A **three-phase inverter** (six MOSFETs or IGBTs with gate drivers) is fed from the DC bus. Gate drivers need dead-time to avoid shoot-through, and bootstrap or isolated supplies for high-side switches.
- **Current sensing:** low-side shunts, in-line shunts, or Hall sensors. Fast, well-filtered current measurement is central to FOC.
- **Bus protection:** undervoltage and overvoltage lockout, overcurrent and short-circuit protection, over-temperature, and a braking resistor or clamp for regenerative energy.
- **Integrated motor drives** combine control, inverter, and fieldbus (such as CANopen, EtherCAT, Modbus, IO-Link in grippers) inside the motor housing, reducing wiring on the robot arm.
- **Functional safety:** where required, a safe torque off (STO) function per IEC 61800-5-2, with a performance level established per ISO 13849-1. Check the product's declared safety ratings, as this varies by manufacturer.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| No brush wear, long life (typically bearing-limited) | More complex and more costly drive electronics |
| High efficiency and power density | Needs rotor position information |
| Heat generated in the stator, conducted to the housing | Sensorless modes weak at standstill |
| Low electrical noise at the motor (noise moves to the inverter) | Inverter PWM can be an EMI source on cables |
| Suitable for high speed and long duty | Magnet demagnetization risk at high temperature or overcurrent |
| Clean, suitable for cleanroom and vacuum with the right design | Commutation errors or loss of sensor signal can cause stall or uncontrolled behavior |

### Comparison

| Attribute | Brushed DC | Brushless DC |
| --- | --- | --- |
| Commutation | Mechanical brushes and commutator | Electronic inverter and rotor position sensing |
| Lifetime limit | Brushes and commutator | Bearings (and electronics) |
| Drive complexity | Low (H-bridge, simple supply) | Higher (three-phase inverter, sensors) |
| Cost at small sizes | Low | Higher overall, shrinking with integrated modules |
| Power density and efficiency | Moderate | Higher |
| Heat path | Rotor heat is harder to remove | Stator heat flows to the housing |
| Low-speed smoothness | Good (coreless excellent), slotted types show cogging | Depends on slotless vs slotted and on FOC vs six-step |
| EMI | Brush noise at the motor | PWM noise from the inverter and cables |
| Holding torque at standstill | Straightforward, full control through current | Requires sensors and proper control, sensorless fails |
| Cleanroom suitability | Brush dust is a concern | Good |
| Typical end-effector role | Low-cost or compact grippers, light duty | High-duty grippers, wrist drives, spindles, precision force control |

### Motor Selection for End Effectors

```mermaid
flowchart TD
    A["Define task: force, speed, stroke, duty cycle, holding time"] --> B["Choose transmission: lead screw, rack and pinion, cam, gear train, direct drive"]
    B --> C["Compute required output torque or force and speed at the load"]
    C --> D["Select gear ratio and reflect torque, speed, and inertia to the motor shaft"]
    D --> E["Check peak and RMS torque, peak current, and stall holding torque"]
    E --> F{"Within motor continuous and peak limits and thermal margin?"}
    F -->|"No"| G["Increase motor size, change ratio, reduce duty, or add self-locking transmission"]
    G --> D
    F -->|"Yes"| H["Check supply voltage, speed margin, and tool-flange current limit"]
    H --> I{"Duty, lifetime, cleanliness, and cost favor brushless?"}
    I -->|"Yes"| J["Select BLDC with sensors, drive, and thermal protection"]
    I -->|"No"| K["Select brushed motor with current-limited H-bridge and encoder if needed"]
    J --> L["Verify by measurement: current, temperature, force, and cycle time"]
    K --> L
```

#### Transmission and Force Conversion

Most electric end effectors place a gear reduction between the motor and the output, because small motors produce low torque at high speed.

- **Reflected inertia** at the motor shaft is the load inertia divided by the square of the ratio $N$:

$$J_{ref} = \frac{J_{load}}{N^2}$$

- **Inertia matching** for maximum acceleration of a pure inertia load occurs when:

$$N_{opt} = \sqrt{\frac{J_{load}}{J_{motor}}}$$

- **Lead screw** conversion of torque to linear force (lead $L$ in meters per revolution, efficiency $\eta$):

$$F = \frac{2\pi\,\eta\,T}{L}$$

- **Self-locking:** a screw does not back-drive under axial load when its reverse efficiency is zero or negative. A common approximation is:

$$\eta_{reverse} \approx 2 - \frac{1}{\eta}$$

so $\eta < 0.5$ tends to be self-locking (friction-dependent, and vibration can still cause creep [Inference]). Self-locking lets the gripper hold force without motor current, which saves heat and gives a safe state on power loss, but limits back-drivability and efficiency.

- **Gear types:** spur and planetary gears (efficient, back-drivable at low ratios), harmonic and cycloidal (high ratio, compact, low backlash), worm gears (self-locking, lower efficiency). Backlash affects positioning and impact loading.
- **Axial load on bearings:** motor bearings are rated for limited axial load. The thrust from a lead screw should be carried by dedicated thrust bearings on the screw, not by the motor shaft.

#### Duty Cycle and RMS Torque

Continuous heating follows the RMS torque (current) over the duty cycle:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^2\,t_i}{\sum_i t_i}}$$

The check list is: $T_{rms} \le T_{cont}$ (with margin), peak torque within the motor's peak rating and the drive's peak current, and holding torque times holding time within the thermal limit (stall holding counts at full copper loss).

#### Holding, Force Control, and Safety

- **Holding at stall:** a brushed motor at stall dissipates $I^2R$ with no cooling from rotation. Fan-cooled and rotor-ventilated designs lose this airflow at standstill. A self-locking transmission or a brake allows the current to drop to zero while force is retained.
- **Force control:** motor current is proportional to torque and therefore to grip force. Open-loop current control gives an estimate of force, but friction, gearing efficiency (which differs between closing and opening), temperature, and magnet changes introduce errors. Load cells or strain gauges in the fingers give a more accurate closed loop where precision matters.
- **Loss of power:** decide whether the gripper should hold or release. Use a power-off brake, self-locking transmission, or spring element so that the safe state is defined by design rather than by the electronics.
- **Collaborative applications:** current limiting can restrict force, but a current-based limit is not a safety-rated function unless implemented and validated accordingly (see ISO 10218 and ISO/TS 15066 for current guidance, and ISO 13849-1 for safety-related control parts).
- **Mass at the wrist:** compare motor, gearbox, and drive mass against the robot's payload budget. Motor-plus-gearbox modules often dominate the gripper mass.

### Control Architecture

```mermaid
flowchart LR
    CMD["Command: position, velocity, or force setpoint"] --> POS["Position loop (PI or PID with feedforward)"]
    POS --> VEL["Velocity loop (PI)"]
    VEL --> CUR["Current / torque loop (fast PI, FOC for brushless)"]
    CUR --> PWM["PWM generation and inverter or H-bridge"]
    PWM --> MOT["Motor"]
    MOT --> LOAD["Transmission and gripper jaws"]
    MOT --> SENS["Feedback: Hall, encoder, current sense"]
    LOAD --> FORCE["Optional force or contact sensor"]
    SENS --> CUR
    SENS --> VEL
    SENS --> POS
    FORCE --> POS
    LIM["Limits: current, thermal model, voltage, stroke"] -.-> CUR
    LIM -.-> VEL
```

- A **cascaded structure** with the current loop innermost and fastest, then velocity, then position, is standard. Each outer loop's bandwidth should be well below the inner loop's.
- **Current limits** protect the motor and supply and implement force limits, and **anti-windup** is needed when limits are active.
- A **thermal model** (estimated winding temperature from measured current and a thermal network) can derate current and prevent overheating without a temperature sensor [Inference: accuracy depends on model fit and ambient].
- For grippers, a typical sequence is approach at speed, detect contact (position error, current rise, or force sensor), switch to force control, hold, then release.

### Integration Considerations

#### Electrical Noise and Wiring

- Brush noise: add capacitors across the motor terminals and from each terminal to the housing, and possibly a small series inductor or ferrite, following the motor manufacturer's recommendation.
- Brushless drives: keep motor cables short, use shielded twisted-pair cable with the shield terminated correctly, and separate motor power cables from encoder and fieldbus cables.
- Route cables with a bend radius and flex rating suited to robot motion. Cable fatigue is a common failure mode.
- Ground and shield according to the drive manual, and consider common-mode chokes. The cause of EMI problems is often at the cable and layout level rather than the motor itself.
- Add a bulk capacitor and, if needed, a transient suppressor at the drive supply input, and plan for regenerative energy and supply sag at tool-flange connections.

#### Environment and Reliability

- **Ingress protection** (IP codes per IEC 60529) for dust, coolant, and washdown. Rotor seals add friction.
- **Temperature:** ambient near hot processes lowers continuous torque. Cold increases friction and grease viscosity.
- **Magnets:** neodymium magnets can be partially demagnetized by combined high temperature and high current, and samarium-cobalt magnets tolerate higher temperatures at higher cost. Follow the manufacturer's maximum current and temperature limits.
- **Bearings:** life depends on radial and axial load, speed, temperature, and contamination. Preload and axial loads from lead screws can shorten life if bearings are not designed for them.
- **Cleanroom and vacuum:** brushless is preferred. Consider outgassing of lubricants, adhesives, and brush material.
- **Vibration and shock** from robot motion and collisions can damage encoders, magnets, and gear teeth. Check shock ratings.
- **Thermal protection:** use a winding temperature sensor (NTC or PTC) or a thermal model, and design the drive to cut or reduce current on over-temperature.

#### Relevant Standards

The following standards commonly apply. Check the current edition and local requirements.

| Standard | Relevance |
| --- | --- |
| IEC 60034 series | Rotating electrical machines: ratings, thermal classification, efficiency, testing |
| IEC 61800 series | Adjustable speed electrical power drive systems, including EMC (61800-3) and functional safety (61800-5-2) |
| IEC 60204-1 | Electrical equipment of machines |
| IEC 60529 | Ingress protection ratings |
| IEC 60085 | Electrical insulation thermal classes |
| ISO 13849-1 | Safety-related parts of control systems |
| ISO 10218-1 and -2 | Robot and robot system safety, including end effectors |

### Worked Calculations

**Example**

*Operating point of a small brushed motor.*

Given: $V = 24$ V, $R = 4.0\ \Omega$, $K_t = K_e = 0.020$ N·m/A, $I_0 = 0.05$ A, load torque $T = 0.030$ N·m.

1. Stall torque: $T_{stall} = K_t V/R = 0.020 \times 24 / 4.0 = 0.12$ N·m, with stall current $I_{stall} = 24/4.0 = 6.0$ A.
2. No-load speed: $\omega_{nl} = (24 - 0.05 \times 4.0)/0.020 = 1190$ rad/s, which is about 11 364 rpm.
3. Armature current at load: $i = 0.030/0.020 + 0.05 = 1.55$ A.
4. Speed at load: $\omega = (24 - 1.55 \times 4.0)/0.020 = 890$ rad/s, about 8 499 rpm.
5. Output power: $P_{out} = 0.030 \times 890 = 26.7$ W. Input power: $P_{in} = 24 \times 1.55 = 37.2$ W.
6. Efficiency: $\eta = 26.7/37.2 \approx 0.72$. Copper loss: $I^2R = 1.55^2 \times 4.0 = 9.6$ W.

**Output**

| Quantity | Value |
| --- | --- |
| Stall torque / current | 0.12 N·m / 6.0 A |
| No-load speed | about 11 360 rpm |
| Current at 0.030 N·m | 1.55 A |
| Speed at 0.030 N·m | about 8 500 rpm |
| Output / input power | 26.7 W / 37.2 W |
| Efficiency | about 72% |
| Copper loss | about 9.6 W |

The stall current of 6 A is much larger than the working current, so a tool-flange supply with a few amps of capacity requires current limiting in the drive.

**Example**

*Sizing a lead-screw gripper motor.*

Given: required grip force 40 N per jaw, with two jaws on opposite-hand threads of one screw (so axial force in each thread equals jaw force), lead $L = 2$ mm/rev, screw efficiency $\eta_s = 0.40$, planetary gearhead ratio $N = 5$ with efficiency $\eta_g = 0.85$, closing speed 40 mm/s per jaw, motor from the previous example ($K_t = 0.020$ N·m/A, $R = 4.0\ \Omega$, $I_0 = 0.05$ A), supply 24 V.

1. Screw torque: $T_s = \dfrac{F\,L}{2\pi\,\eta_s} = \dfrac{40 \times 0.002}{2\pi \times 0.40} \approx 0.0318$ N·m.
2. Motor torque: $T_m = \dfrac{T_s}{N\,\eta_g} = \dfrac{0.0318}{5 \times 0.85} \approx 0.00748$ N·m.
3. Motor current at hold: $i = T_m/K_t + I_0 = 0.00748/0.020 + 0.05 \approx 0.42$ A.
4. Copper loss while holding at stall: $I^2R = 0.42^2 \times 4.0 \approx 0.70$ W.
5. Screw speed: $0.040/0.002 = 20$ rev/s = 1 200 rpm. Motor speed: $1200 \times 5 = 6000$ rpm $\approx 628$ rad/s.
6. Required voltage: $V \approx K_e\,\omega + i\,R = 0.020 \times 628 + 0.42 \times 4.0 \approx 12.6 + 1.7 = 14.2$ V.
7. Self-locking check: $\eta_{reverse} \approx 2 - 1/0.40 = -0.5 < 0$, so the screw is expected to hold the force without current [Inference, since friction varies and vibration can cause creep].

**Output**

| Quantity | Value |
| --- | --- |
| Screw torque | about 0.032 N·m |
| Motor torque / current for 40 N | about 7.5 mN·m / 0.42 A |
| Copper loss while holding | about 0.7 W |
| Motor speed at 40 mm/s | about 6 000 rpm |
| Required terminal voltage | about 14.2 V (supply 24 V, margin about 1.7×) |

Because the screw self-locks, holding current can be reduced to zero after clamping, which removes the heating and also provides a defined behavior on power loss. The tradeoff is that opening requires driving against friction and the force cannot be released simply by cutting the supply.

**Example**

*Continuous stall torque of a brushless motor from thermal limits.*

Given: terminal resistance at 25 °C of 0.80 Ω, torque constant $K_t = 0.050$ N·m/A, winding-to-ambient thermal resistance $R_{th} = 6.0$ K/W, maximum winding temperature 125 °C, ambient 40 °C.

1. Allowed loss: $P = (125 - 40)/6.0 \approx 14.2$ W.
2. Hot resistance: $R(125) = 0.80\,[1 + 0.0039 \times 100] \approx 1.11\ \Omega$.
3. Continuous current: $I_{cont} = \sqrt{14.2/1.11} \approx 3.57$ A.
4. Continuous stall torque: $T_{cont} = 0.050 \times 3.57 \approx 0.178$ N·m.

**Output**

| Quantity | Value |
| --- | --- |
| Allowed copper loss | about 14.2 W |
| Hot resistance | about 1.11 Ω |
| Continuous current | about 3.6 A |
| Continuous stall torque | about 0.18 N·m |

A hotter ambient lowers the allowed loss. At 60 °C ambient, the same calculation gives $P = 65/6.0 \approx 10.8$ W and a current of about 3.1 A, a drop of roughly 13% in continuous torque. Magnet strength reduction at temperature lowers $K_t$ slightly, so [Inference] the real figure may be somewhat lower, and a measurement is the final check.

**Example**

*RMS torque over a duty cycle.*

Given: a 2.0 s cycle with 0.10 s acceleration at 0.15 N·m, 0.50 s travel at 0.05 N·m, 1.00 s clamping hold at 0.08 N·m, and 0.40 s idle at 0 N·m.

$$T_{rms} = \sqrt{\frac{0.15^2(0.10) + 0.05^2(0.50) + 0.08^2(1.00) + 0}{2.0}} = \sqrt{\frac{0.00225 + 0.00125 + 0.0064}{2.0}} \approx 0.070\ \text{N·m}$$

**Output**

| Phase | Torque (N·m) | Duration (s) | Contribution to $\sum T^2 t$ |
| --- | --- | --- | --- |
| Acceleration | 0.15 | 0.10 | 0.00225 |
| Travel | 0.05 | 0.50 | 0.00125 |
| Clamp hold | 0.08 | 1.00 | 0.00640 |
| Idle | 0 | 0.40 | 0 |
| Total |  | 2.00 | 0.00990 |

$T_{rms} \approx 0.070$ N·m. The clamp hold contributes about 65% of the heating even though its torque is the second highest, which shows why self-locking or a brake pays off in grippers with long holding times. Choose a motor whose continuous torque, at the real ambient and mounting conditions, exceeds this value with margin.

**Example**

*PWM current ripple in a low-inductance motor.*

Given: a coreless motor with $L = 0.1$ mH on a 24 V bus, single-ended chopper estimate with duty $D = 0.5$ (worst case). The peak-to-peak ripple is approximately:

$$\Delta I_{pp} \approx \frac{V\,D\,(1-D)}{L\,f_{sw}}$$

1. At $f_{sw} = 20$ kHz: $\Delta I_{pp} \approx \dfrac{24 \times 0.25}{10^{-4} \times 2\times10^{4}} = 3.0$ A.
2. At $f_{sw} = 100$ kHz: $\Delta I_{pp} \approx 0.6$ A.
3. At $f_{sw} = 20$ kHz with an added 1 mH series choke ($L_{total} = 1.1$ mH): $\Delta I_{pp} \approx \dfrac{6}{1.1\times10^{-3} \times 2\times10^{4}} \approx 0.27$ A.

**Output**

| Configuration | Approximate ripple (peak to peak) |
| --- | --- |
| 0.1 mH, 20 kHz | about 3.0 A |
| 0.1 mH, 100 kHz | about 0.6 A |
| 1.1 mH total, 20 kHz | about 0.27 A |

A motor drawing an average of 0.4 A would see ripple larger than its average current in the first case, which adds heating without producing torque and can saturate the current measurement. [Inference] The exact ripple depends on the switching scheme (for example, bipolar vs unipolar H-bridge modulation) and the drive topology, so use the drive manufacturer's recommendations for minimum inductance.

**Example**

*Electrical frequency and commutation timing for a brushless motor.*

Given: an 8-pole motor ($p = 4$ pole pairs) at 6 000 rpm with a 20 kHz PWM frequency and three Hall sensors.

1. Electrical frequency: $f_e = p\,n/60 = 4 \times 6000/60 = 400$ Hz.
2. Commutation steps per second in six-step mode: $6 \times 400 = 2400$, so one step lasts about $0.417$ ms.
3. PWM periods per step: $0.417\ \text{ms}/50\ \mu\text{s} \approx 8.3$.
4. Hall resolution: 6 states per electrical revolution gives $6p = 24$ states per mechanical revolution, which is 15° of mechanical angle per state.

**Output**

| Quantity | Value |
| --- | --- |
| Electrical frequency | 400 Hz |
| Commutation rate | 2 400 steps/s |
| Step duration | about 0.417 ms |
| PWM periods per step | about 8 |
| Hall position resolution | 15° mechanical |

With only about eight PWM periods per commutation step, current-loop bandwidth and the timing of the commutation update have a visible effect on torque ripple, and Hall resolution of 15° mechanical is too coarse for smooth position control at low speed. This is why high-resolution encoders and FOC are used when precise force or position control is required.

### Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Motor runs but gripper force is low | Efficiency lower than assumed, current limit set too low, supply sag, thermal derating, gear wear | Measure current and voltage at the motor, check limits, check temperature, inspect transmission |
| Motor overheats while holding | Holding current too high, no self-locking or brake, hot ambient | Add self-locking transmission or brake, reduce holding current after clamping, improve heat path |
| Brushed motor loses performance over time | Brush and commutator wear, contamination, increased contact resistance | Replace motor, check duty, reduce stall events and peak current |
| Excess electrical noise on sensors or fieldbus | Brush sparking, PWM cable emission, poor grounding or shielding | Add suppression capacitors or filters, shield and separate cables, check ground and shield termination |
| Brushless motor jerks or fails to start | Wrong Hall wiring or sector mapping, encoder offset error, sensorless start failure | Verify Hall sequence against the datasheet, recalibrate electrical angle offset, use sensored start |
| Brushless motor vibrates or is noisy | Poor current loop tuning, low PWM frequency, cogging, encoder noise | Retune loops, raise PWM frequency, filter feedback, use FOC, consider slotless motor |
| Drive trips on overcurrent at start | Stall inrush, short ramp, too-low current limit with high peak demand | Ramp command, increase peak limit within motor rating, check wiring and phase shorts |
| Bus voltage rises during deceleration | Regenerative energy with no absorption path | Add capacitor, braking resistor, or reduce deceleration rate |
| Position drift after power loss | Back-driving of non-locking transmission | Add brake or self-locking element, use absolute encoder |
| Force reading inconsistent between closing and opening | Different efficiency in each direction, friction, temperature | Calibrate per direction, add direct force sensing |
| Short motor life at high cycle rate | Frequent reversals, brush wear, bearing overload from axial thrust | Switch to brushless, carry thrust in dedicated bearings, reduce duty |
| Torque falls as motor warms | Rising winding resistance, magnet temperature coefficient | Derate for hot conditions, improve cooling, use thermal model in control |

### Common Pitfalls

- Sizing the motor from peak power while ignoring continuous stall torque and heating during holding.
- Treating datasheet constants as interchangeable between peak and RMS, phase and line-to-line, or different unit systems.
- Neglecting the stall current of a brushed motor and overloading the tool-flange supply.
- Choosing a sensorless brushless drive for a gripper that must start under load and hold at standstill.
- Estimating grip force from current alone and assuming accuracy across temperature, direction, and wear.
- Running low-inductance motors at low PWM frequency, which wastes power as ripple current.
- Passing lead-screw thrust through the motor bearings.
- Assuming that a self-locking transmission can never creep, so ignoring vibration and shock.
- Leaving out suppression and cable shielding, then chasing intermittent sensor errors.
- Overlooking regenerative energy on a small bus supply.
- Applying current limits as a safety function without validation.
- Selecting by cost alone for high-duty applications, then paying through brush replacement and downtime.

**Key Points**

- Both motor types share the first-order relationships $T = K_t i$, $V = Ri + K_e\omega$, with $K_t = K_e$ in SI units. Speed follows voltage and torque follows current.
- Stall torque $K_t V/R$ is far larger than what the motor can sustain, so continuous torque is set by winding temperature, and holding at stall generates full $I^2R$ heat.
- The motor constant $K_m = K_t/\sqrt{R}$ compares motors on torque per square root of copper loss.
- Brushed motors are simple and inexpensive, with brush wear, noise, and rotor heating as limits. Coreless types give very low inertia and smooth torque.
- Brushless motors offer long life, high efficiency, and a good thermal path, at the cost of drive complexity and the need for rotor position sensing.
- Six-step commutation is simple but ripples. FOC with an encoder gives smooth torque and precise force control.
- Sensorless brushless control is unsuitable when the motor must start under load or hold at standstill.
- Self-locking transmissions or brakes remove holding current, reduce heat, and define the behavior on power loss.
- RMS torque over the duty cycle, peak torque, supply voltage margin, and thermal margin all need to be checked, along with inertia reflected through the gear ratio.
- Datasheet conventions vary and behavior depends on installation. Verify with measurements of current, temperature, force, and cycle time.

**Conclusion**

Brushed and brushless DC motors give end effectors compact, controllable electric actuation, and the choice between them is mostly a tradeoff between drive simplicity and long-term performance. A brushed motor with a current-limited H-bridge is a sound choice for light-duty and cost-sensitive grippers, particularly with coreless construction where fast response matters. A brushless motor with position feedback suits high-duty, clean, or precision applications and supports smooth torque, good efficiency, and long life. In both cases, successful design starts from the load: convert required force and speed through the transmission, check RMS and peak torque against thermal limits, confirm voltage and supply current, decide how the tool behaves on power loss, and then choose the motor and drive that meet those needs. Measuring real current, temperature, and force on the finished tool remains the final check on every estimate.

**Related Topics**

- Gearheads and transmissions for grippers: planetary, harmonic, worm, and lead screw efficiency and backlash
- Stepper motors and hybrid steppers for light-duty end effectors
- Voice coil actuators and linear motors for fast, short-stroke grippers
- Servo drive tuning: current, velocity, and position loops with feedforward
- Field-oriented control implementation, observers, and field weakening
- Encoders, resolvers, and magnetic position sensors for compact actuators
- Force and torque sensing, and current-based force estimation
- Motor thermal modeling and derating
- Brakes, self-locking mechanisms, and fail-safe holding
- EMC design for motor drives and cabling on robot arms
- Functional safety of electric end effectors (safe torque off, force limiting)
- Fieldbus and IO-Link interfaces for electric grippers
- Tool-flange power budgeting and supply protection