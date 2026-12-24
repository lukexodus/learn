## Synchronous Motors


A synchronous motor is an AC machine whose rotor turns at exactly the speed of the stator's rotating magnetic field, with no slip in steady state. The rotor carries its own magnetic field, produced by a DC-excited field winding, by permanent magnets, or by the rotor's magnetic saliency (reluctance), and that field locks in step with the rotating stator field. Speed is therefore fixed by supply frequency and pole count alone, independent of load, until the load exceeds the motor's pull-out torque. Synchronous motors are used where constant speed, high efficiency, power-factor control, or precise speed and position control are valuable: large compressors, mill drives, pumps, fans, and, in their permanent-magnet form, servo axes and variable-speed drives. For PLC practitioners, these machines appear as large medium-voltage drives with excitation systems and synchronizing controls, as permanent-magnet motors behind VFDs and servo drives, and as clock and timing motors in small equipment.

**Key Points**

- In steady state, rotor speed equals synchronous speed $N_s = 120f/P$. Load changes the rotor's angular position relative to the field (the load angle), not its speed.
- A synchronous motor produces no net starting torque on its own when connected directly to a fixed-frequency supply. Large line-started machines use a damper (amortisseur) winding to start as an induction motor, then pull into synchronism when excitation is applied. VFD-fed and permanent-magnet machines start under drive control.
- Field excitation controls power factor. An over-excited motor draws leading current and can supply reactive power to the system, while an under-excited motor draws lagging current.
- Pull-out torque is the maximum torque before the motor loses synchronism. Exceeding it causes the motor to stall or "slip poles," producing large current and torque oscillations, so protection against loss of synchronism is required.
- Permanent-magnet synchronous motors (PMSMs) and synchronous reluctance motors (SynRMs) have no rotor winding and no slip rings, and they are driven by inverters with rotor-position feedback or estimation.
- Efficiency is generally high, because there are no rotor copper losses from induced current in the steady-state excited machine.
- Protection and control must be verified against the motor and drive manufacturer's documentation and applicable standards, because excitation, starting, and synchronizing practices vary by design.

### Operating Principle

#### Rotating Field and Locking

A three-phase stator winding fed with balanced current produces a field rotating at synchronous speed:

$$N_s = \frac{120\,f}{P}$$

where $N_s$ is in rpm, $f$ is supply frequency in Hz, and $P$ is the number of poles. The rotor field (the poles) is a magnet of fixed polarity attached to the shaft. Opposite poles attract, so the rotor poles lock onto the rotating stator poles and are dragged around at the same speed.

| Poles | 50 Hz Speed (rpm) | 60 Hz Speed (rpm) |
| --- | --- | --- |
| 2 | 3000 | 3600 |
| 4 | 1500 | 1800 |
| 6 | 1000 | 1200 |
| 8 | 750 | 900 |
| 12 | 500 | 600 |
| 24 | 250 | 300 |

Low-speed, high-pole-count synchronous motors are practical for direct drive of slow, heavy loads (for example, reciprocating compressors and ball mills), because their speed does not droop with load.

#### Load Angle

Under no load, the rotor poles align almost exactly with the stator field poles. When shaft load is applied, the rotor poles lag the stator field by an angle $\delta$, called the load angle (or torque angle). The tangential magnetic pull on the displaced rotor produces torque. Increasing load increases $\delta$ and increases torque, up to a maximum near $\delta = 90°$ for a cylindrical-rotor machine.

```mermaid
flowchart LR
    A["No load: load angle near 0"] --> B["Load increases: rotor lags stator field, angle grows"]
    B --> C["Torque rises with sin of load angle"]
    C --> D["Maximum torque near 90 degrees: pull-out"]
    D --> E["Beyond pull-out: synchronism lost, motor stalls or slips poles"]
```

### Construction

#### Main Components

| Component | Description | Function |
| --- | --- | --- |
| Stator frame and core | Laminated steel core with slots, in a frame | Carries flux and supports the winding |
| Stator winding | Three-phase winding (low or medium voltage) | Produces the rotating field |
| Rotor core and poles | Salient-pole or cylindrical rotor | Carries the field winding or magnets |
| Field winding (wound-field motor) | DC-excited coils on the poles | Creates the rotor magnetic field |
| Damper (amortisseur) winding | Copper or brass bars shorted at both ends, embedded in pole faces | Provides starting torque and damps oscillations |
| Exciter | DC supply: static rectifier, brushless exciter, or legacy DC generator | Supplies field current |
| Slip rings and brushes (if used) | Carry DC to the rotating field | Absent in brushless-excitation designs |
| Bearings and cooling system | Sleeve or rolling bearings, air or water cooling | Support and thermal management |

#### Rotor Types

| Rotor Type | Description | Typical Use |
| --- | --- | --- |
| Salient pole | Projecting poles on a large-diameter, short-axial-length rotor | Low and medium speed, many poles: compressors, mills, pumps |
| Cylindrical (round) rotor | Smooth rotor with slotted windings | High speed, 2 or 4 poles: turbo-generators, high-speed drives |
| Permanent-magnet (surface or interior) | Magnets on or inside the rotor core | Servo, traction, high-efficiency drives |
| Reluctance | Rotor with magnetic saliency, no winding or magnets | Efficient, low-cost drives behind inverters |
| Hysteresis | Rotor of magnetically hard material | Small timing devices and clocks |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" aria-label="Salient-pole synchronous motor concept (svg_diagram)">
<title>Salient-Pole Synchronous Motor Concept (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Salient-Pole Synchronous Motor Concept (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<circle cx="190" cy="195" r="140" />
<circle cx="190" cy="195" r="105" />
<circle cx="190" cy="195" r="22" />
<rect x="165" y="100" width="50" height="45" rx="4" />
<rect x="235" y="170" width="45" height="50" rx="4" />
<rect x="165" y="245" width="50" height="45" rx="4" />
<rect x="100" y="170" width="45" height="50" rx="4" />
<path d="M190 145 L190 173 M190 217 L190 245" />
<path d="M145 195 L168 195 M212 195 L235 195" />
<path d="M180 112 H200 M180 125 H200 M180 138 H200" stroke-dasharray="2 3" />
<path d="M246 182 V208 M259 182 V208 M272 182 V208" stroke-dasharray="2 3" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12">
<text x="430" y="90" font-weight="bold">Labels</text>
<text x="430" y="120">Outer ring: stator laminations with three-phase winding</text>
<text x="430" y="145">Gap between rings: air gap</text>
<text x="430" y="170">Four rectangles: salient rotor poles with field coils</text>
<text x="430" y="195">Dotted lines in pole faces: damper bars</text>
<text x="430" y="220">Center circle: shaft</text>
<text x="430" y="245">DC field current via slip rings or brushless exciter</text>
<text x="430" y="285">Simplified, not to scale. Pole count is illustrative.</text>
</g>
</svg>

### Equivalent Circuit and Phasor Relationships

#### Per-Phase Model

A cylindrical-rotor synchronous machine is modeled per phase by an internally generated voltage $E_f$ (the excitation or back-EMF voltage, proportional to field current and speed), in series with the synchronous reactance $X_s$ and the armature resistance $R_a$, connected to the terminal voltage $V_t$:

$$\vec{V_t} = \vec{E_f} + \vec{I_a}\,(R_a + jX_s)$$

for motor-convention current direction (current flowing into the machine). Neglecting $R_a$, which is small for large machines:

$$\vec{E_f} = \vec{V_t} - j X_s\,\vec{I_a}$$

The synchronous reactance $X_s$ combines armature-reaction reactance and stator leakage reactance.

#### Power and Torque

Neglecting resistance, the per-phase electrical power converted by a cylindrical-rotor machine is:

$$P_{ph} = \frac{V_t\,E_f}{X_s}\,\sin\delta$$

The three-phase total is three times this, using phase quantities. Developed torque follows from power and synchronous angular speed:

$$T = \frac{P}{\omega_s} \qquad \omega_s = \frac{2\pi N_s}{60}$$

so torque varies with $\sin\delta$, reaching its maximum (the pull-out torque) at $\delta = 90°$:

$$T_{max} = \frac{3}{\omega_s}\cdot\frac{V_t\,E_f}{X_s}$$

**Example**

A three-phase, 4-kV (line-to-line), star-connected, 6-pole, 50 Hz cylindrical-rotor motor has $X_s = 8\ \Omega$ per phase, and the excitation voltage is $E_f = 2500\ \text{V}$ per phase. Neglect resistance.

Phase voltage:

$$V_t = \frac{4000}{\sqrt{3}} = 2309\ \text{V}$$

Synchronous speed and angular speed:

$$N_s = \frac{120 \times 50}{6} = 1000\ \text{rpm} \qquad \omega_s = \frac{2\pi \times 1000}{60} = 104.7\ \text{rad/s}$$

Maximum three-phase power:

$$P_{max} = 3 \times \frac{2309 \times 2500}{8} = 3 \times 721{,}563 \approx 2{,}164{,}700\ \text{W} \approx 2.16\ \text{MW}$$

Maximum torque:

$$T_{max} = \frac{2{,}164{,}700}{104.7} \approx 20{,}675\ \text{N·m}$$

**Output**

| Quantity | Value |
| --- | --- |
| Synchronous speed | 1000 rpm |
| Maximum (pull-out) power | About 2.16 MW |
| Maximum (pull-out) torque | About 20.7 kN·m |

The motor's rated power is a fraction of this, which provides the stability margin below pull-out.

#### Salient-Pole Machines and Reluctance Torque

A salient-pole rotor has different reactances along the pole axis ($X_d$, direct axis) and between poles ($X_q$, quadrature axis), with $X_d > X_q$ for a wound-field machine. Neglecting resistance, the power per phase becomes:

$$P_{ph} = \frac{V_t\,E_f}{X_d}\sin\delta + \frac{V_t^{2}}{2}\left(\frac{1}{X_q} - \frac{1}{X_d}\right)\sin 2\delta$$

The first term is the excitation torque component and the second is the reluctance torque component, which exists even with zero field current. Because of the reluctance term, the maximum torque of a salient-pole machine occurs at a load angle below $90°$, and the machine retains some torque capability if excitation is lost. [Inference] This is why some salient-pole motors can continue partial operation as reluctance motors briefly if field current is lost. Behavior depends on the design, so the manufacturer's data governs.

### Power Factor Control and V-Curves

#### Excitation and Reactive Power

With constant terminal voltage and constant shaft load, changing field current changes the stator current's magnitude and power factor.

| Excitation State | Field Current | Power Factor | Reactive Power |
| --- | --- | --- | --- |
| Under-excited | Low | Lagging | Motor absorbs reactive power, like an induction motor |
| Normally excited | Intermediate | Near unity | Minimum stator current for the load |
| Over-excited | High | Leading | Motor supplies reactive power to the system |

A synchronous motor operated at leading power factor behaves as a power-factor correction device for the plant, in addition to delivering shaft power. A synchronous machine running without mechanical load purely to supply reactive power is called a synchronous condenser (or synchronous compensator).

#### V-Curves

A plot of stator current against field current at constant shaft load is shaped like the letter V, with the minimum at unity power factor. A family of such curves for different loads is called the V-curves. The inverted curves for power factor (called the inverted V-curves) peak at unity.

```mermaid
flowchart TD
    A["Constant shaft load and terminal voltage"] --> B["Raise field current from low value"]
    B --> C["Under-excited region: lagging current, falling as excitation rises"]
    C --> D["Unity power factor: minimum stator current"]
    D --> E["Over-excited region: leading current, rising with excitation"]
    E --> F["Limit: field heating, stator heating, or stability"]
```

Increasing load shifts the V-curves up, since stator current at unity power factor is higher, and moves the minimum to a higher field current. At low excitation and high load, the motor can reach its stability limit before unity power factor is reached, which is the "stability limit" boundary on the curves.

**Example**

A plant has a 2 MW (shaft) synchronous motor operating at 0.9 leading power factor with efficiency 0.96. Estimate the reactive power it supplies.

Input real power:

$$P_{in} = \frac{2000}{0.96} = 2083\ \text{kW}$$

Apparent power and reactive power:

$$S = \frac{P_{in}}{\cos\varphi} = \frac{2083}{0.9} = 2315\ \text{kVA} \qquad Q = \sqrt{S^{2} - P_{in}^{2}} = \sqrt{2315^{2} - 2083^{2}} \approx 1009\ \text{kvar}$$

**Output**

| Quantity | Value |
| --- | --- |
| Real input power | About 2083 kW |
| Apparent power | About 2315 kVA |
| Reactive power supplied (leading) | About 1009 kvar |

This leading kvar offsets lagging reactive demand elsewhere on the plant bus, which can reduce utility power-factor penalties. [Inference] The leading-kvar capability is limited by field heating and the motor's capability curve, and it varies with load and terminal voltage.

### Starting Methods

A synchronous motor connected directly to a fixed-frequency supply develops no average torque at standstill. The stator field rotates at synchronous speed, while the stationary rotor sees the field alternately attracting and repelling its poles, so the average torque is zero. Practical starting methods address this.

| Method | Principle | Typical Application |
| --- | --- | --- |
| Damper-winding (induction) start | Damper bars act as a squirrel cage and accelerate the rotor to near-synchronous speed, then the field is applied | Large line-started industrial motors |
| Variable frequency drive | Frequency and voltage ramped from zero, the rotor is always locked to the field | VFD-fed wound-field, PM, and reluctance motors |
| Pony motor | A small auxiliary motor accelerates the main motor | Legacy installations and special loads |
| Load-commutated inverter (LCI) | Thyristor inverter ramps frequency, using machine back-EMF for commutation | Very large medium-voltage machines |
| Auxiliary reduced-voltage start | Autotransformer, reactor, or soft starter limits inrush during the induction-start phase | Large motors on weak supplies |

#### Damper-Winding Starting Sequence

During the induction-start phase, the field winding is not connected to the DC source. It is shorted through a discharge resistor to prevent dangerously high voltage from being induced in the many-turn field winding by the stator's rotating field. If the field winding were left open, the induced voltage could damage its insulation, and if it were shorted directly, the motor could develop single-phase braking effects that hinder acceleration.

```mermaid
flowchart TD
    A["Field winding connected to discharge resistor"] --> B["Apply stator voltage: motor accelerates as induction motor via damper bars"]
    B --> C["Speed reaches about 95% or more of synchronous"]
    C --> D["Controller removes discharge resistor and applies DC field excitation"]
    D --> E["Rotor pulls into synchronism"]
    E --> F["Set excitation for desired power factor"]
    F --> G["Run synchronized"]
```

The point at which excitation is applied matters. If applied when the rotor is too far below synchronous speed, the motor may fail to pull in. [Inference] Applying excitation when slip has fallen to a small value (commonly a few percent) and at a favorable rotor angle improves the chance of a smooth pull-in. Many modern excitation controllers use slip-frequency detection and apply the field at an appropriate moment. Exact criteria depend on the motor, load inertia, and controller design.

#### Pull-In and Pull-Out Torque

| Term | Meaning |
| --- | --- |
| Starting (locked-rotor) torque | Torque during the induction-start phase at standstill |
| Pull-up torque | Minimum torque during induction acceleration |
| Pull-in torque | Maximum load torque with which the motor can pull into synchronism once excitation is applied from near-synchronous speed |
| Pull-out torque | Maximum load torque the synchronized motor can carry before losing synchronism |

The pull-in torque depends on the load inertia as well as the motor, because the rotor must be accelerated through the final slip with limited torque. High-inertia loads can fail to synchronize even if starting torque is adequate.

### Excitation Systems

| Excitation System | Description | Notes |
| --- | --- | --- |
| Static (thyristor) exciter with slip rings | Controlled rectifier supplies DC to the field through slip rings and brushes | Fast response, brush maintenance required |
| Brushless exciter | An AC exciter on the shaft feeds a rotating rectifier that supplies the field | No slip rings or brushes, reduced maintenance |
| Legacy DC exciter | DC generator on the shaft or a separate set | Found in older installations |
| Permanent magnet (no excitation system) | Magnets supply the field | No excitation control, power factor controlled by drive current |

A brushless exciter design places rotating diodes on the shaft, so the field winding's current cannot be directly measured by a stationary controller, and the control system regulates the exciter's own stationary field instead. [Inference] Field-current feedback and some protective functions, such as direct field-circuit monitoring, are therefore implemented differently from slip-ring machines, and they depend on the manufacturer.

#### Excitation Control Modes

| Mode | Regulated Quantity | Typical Use |
| --- | --- | --- |
| Constant field current | Field current | Simple, fixed operating point |
| Constant power factor | Stator power factor | Power-factor correction and utility compliance |
| Constant reactive power (var) | Reactive power | Reactive support for the plant bus |
| Constant terminal voltage | Terminal or bus voltage | Voltage support (more common for generators and condensers) |

A controller must observe limits: maximum field current (field heating), minimum field current (loss-of-field and stability limit), stator current limit, and the capability curve of the machine.

### Permanent-Magnet and Reluctance Synchronous Motors

#### Permanent-Magnet Synchronous Motors (PMSMs)

A PMSM replaces the field winding with permanent magnets, either on the rotor surface (surface PM) or buried in the rotor core (interior PM, or IPM). It requires an inverter, and often position feedback, to start and run. Rotation is synchronized to the inverter's output frequency.

| Feature | Surface PM (SPM) | Interior PM (IPM) |
| --- | --- | --- |
| Saliency | Nearly none ($L_d \approx L_q$) | Significant ($L_q > L_d$) |
| Torque | Magnet torque only | Magnet plus reluctance torque |
| Field weakening range | Limited | Wider |
| Mechanical robustness at high speed | Needs magnet retention sleeve | Magnets are retained by the core |
| Typical use | Servo motors, precision drives | Traction, compressors, high-efficiency drives |

In the rotating $d$-$q$ reference frame used in field-oriented control, the torque of a PM synchronous motor is:

$$T = \frac{3}{2}\,p\,\left[\lambda_m\,I_q + (L_d - L_q)\,I_d\,I_q\right]$$

where $p$ is pole pairs, $\lambda_m$ is permanent-magnet flux linkage, $I_d$ and $I_q$ are the direct and quadrature axis currents, and $L_d$, $L_q$ are the axis inductances. For a surface PM motor ($L_d \approx L_q$), the reluctance term vanishes, and setting $I_d = 0$ gives maximum torque per ampere. For an IPM motor, a negative $I_d$ adds reluctance torque.

The electrical speed relationship is:

$$\omega_e = p\,\omega_m \qquad f_e = \frac{p\,N}{60}$$

**Important Note:** A PM motor generates voltage proportional to speed whenever its shaft turns, even when the drive is off. The open-circuit voltage at maximum possible shaft speed (including overhauling-load conditions) must be compared with the drive and insulation ratings, and the terminals can be hazardous at the shaft's rotation. Never assume terminals are de-energized while the shaft can turn.

#### Field Weakening

Above base speed, the inverter output voltage reaches its limit. The drive injects negative $I_d$ to oppose the magnet flux and extend the speed range, at the cost of stator current and available torque. In a PM machine the achievable range depends on the ratio of magnet flux to the product of inductance and current limit. [Inference] Some surface PM designs have very limited field-weakening capability, and the available constant-power speed range depends on the motor design and drive. Consult the datasheet.

#### Uncontrolled Generator Operation Risk

In a PM motor at high speed with field weakening or when the inverter loses control, the back-EMF can exceed the DC bus voltage, driving current through the inverter's antiparallel diodes into the bus and producing braking torque and bus overvoltage. Protection strategies include voltage limits on the maximum speed, active short circuit, and dedicated protective hardware. These behaviors are design-specific, and the manufacturer's guidance applies.

#### Synchronous Reluctance Motors (SynRMs)

A synchronous reluctance motor has a rotor with magnetic saliency only, using flux barriers to make $L_d \gg L_q$ (the axis naming conventions vary). It produces torque from the reluctance effect:

$$T = \frac{3}{2}\,p\,(L_d - L_q)\,I_d\,I_q$$

SynRMs have no rotor windings or magnets, so rotor losses are very low, they have good efficiency and no rare-earth magnets, and they are inverter-fed. Their power factor is typically lower than that of PM machines. [Inference] Efficiency and power factor depend on design, and relative merits against induction and PM motors differ by size and manufacturer.

#### Line-Start Permanent-Magnet Motors

A line-start PM motor combines a squirrel cage (for induction starting) with rotor magnets (for synchronous running). It starts across the line and synchronizes automatically at full speed, offering higher efficiency than an induction motor in the same frame. Limitations include limits on load inertia that it can synchronize, and sensitivity to voltage dips that can cause loss of synchronism. [Inference] Suitability is application-specific and depends on the manufacturer's inertia and torque limits.

#### Hysteresis and Small Synchronous Motors

Small synchronous motors, used in timers, clocks, and instrument drives, may use hysteresis rotors or magnetized rotors with shaded-pole or capacitor-based stators. They run at a speed set by the mains frequency, and are self-starting by design. Their torque is small, and they pull out of synchronism if the load or voltage dips too much.

### Comparison with Induction Motors

| Criterion | Synchronous Motor | Induction Motor |
| --- | --- | --- |
| Speed | Exactly $N_s$ in steady state | Slightly below $N_s$ (slip) |
| Excitation | Separate (DC field or magnets) or reluctance | None (induced in the rotor) |
| Power factor | Adjustable, can be leading | Lagging |
| Efficiency | Typically higher, especially at low speed | Good, rotor losses from slip |
| Starting | Needs damper winding, drive, or auxiliary means | Self-starting |
| Pull-out behavior | Sudden loss of synchronism | Gradual speed drop to breakdown |
| Complexity and cost | Higher (excitation, control, synchronizing) | Lower |
| Air gap | Often larger for large machines, supporting mechanical tolerance | Small |
| Typical size range | Large (MW) line-started machines, and all sizes behind drives | All sizes, dominant overall |

[Inference] Synchronous motors are usually economical mainly where the motor is large, the speed is low, or the power-factor or efficiency benefit has high value. For most small and medium line-started applications, induction motors dominate.

### Protection

Synchronous motors require all the protections of a comparable induction motor, plus functions specific to the field and synchronism.

| Protection | Purpose | Notes |
| --- | --- | --- |
| Overcurrent and short-circuit | Fault protection | Instantaneous and time-overcurrent elements |
| Thermal overload | Stator heating | Thermal model, RTDs in the stator |
| Differential (for larger machines) | Internal stator faults | High-speed protection |
| Ground fault | Stator insulation failure | Grounding scheme dictates method |
| Loss of excitation (loss of field) | Detects field failure | Motor draws high lagging reactive current and may lose synchronism |
| Out-of-step (loss of synchronism) / pull-out | Detects pole slipping | Power-factor or reactive-power based relays, or current pulsation detection |
| Field overcurrent and ground | Protects rotor field circuit | Field-ground detection on slip-ring machines |
| Incomplete-sequence / failure to synchronize | Detects stalled or failed start | Starting-time supervision |
| Under- and over-voltage | Supply abnormalities | Voltage dips can cause pull-out |
| Unbalance and phase reversal | Negative-sequence heating and wrong rotation | Negative-sequence overcurrent |
| Vibration and bearing temperature | Mechanical condition | Common on large machines |
| Excitation overvoltage and discharge resistor monitoring | Protects the field during starting | Field must not be open-circuited while the stator is energized and the rotor is below synchronous speed |

Protection function numbers appear in ANSI/IEEE C37.2 (for example, device 40 for loss of field, device 55 for power factor, device 78 for out-of-step, device 87 for differential, and device 49 for thermal). Verify numbers against the current standard.

**Important Note:** Voltage dips and short supply interruptions can cause a synchronous motor to lose synchronism, or the plant to stress the motor during reclosure and bus transfer. Residual voltage from a rotating, excited motor after a supply loss can be out of phase with the restored supply, so fast bus-transfer schemes need synchronism checks and settings from the protection study.

### Speed Control and Drives

Speed on a fixed-frequency supply cannot be varied, so variable-speed operation requires variable frequency.

| Drive Type | Description | Typical Use |
| --- | --- | --- |
| Voltage-source inverter (VSI) with PWM | Rectifier, DC bus, and PWM inverter with V/f or vector control | PMSM, SynRM, wound-field machines up to medium voltage |
| Load-commutated inverter (LCI) | Current-source thyristor inverter; commutation uses machine back-EMF | Very large (multi-MW) wound-field motors, compressors, and pumps |
| Cycloconverter | Direct AC-to-AC conversion, low output frequency | Very low-speed, high-power, such as gearless mill drives |
| Servo drive | Compact inverter with encoder or resolver feedback | PM servo motors in motion control |

For a wound-field motor on a drive, the drive also controls the exciter, and the excitation setpoint can be adjusted for torque capability or efficiency. For PM motors, rotor position is needed for correct current orientation, supplied by an encoder, resolver, or sensorless estimation. Sensorless methods rely on back-EMF at moderate and high speeds, and signal-injection methods are used at low speed and standstill. [Inference] The speed range and accuracy depend on the motor's saliency and the drive's algorithm, so verify with the drive manufacturer.

### Interfacing with a PLC

#### Typical Signals

| Signal | Direction | Purpose |
| --- | --- | --- |
| Start/stop and enable | PLC to starter, drive, or excitation controller | Control sequence |
| Excitation enable and setpoint | PLC to exciter | Field on/off, power-factor or var setpoint |
| Synchronized/"in sync" status | Controller to PLC | Confirms pull-in completed |
| Loss-of-field and out-of-step alarms | Protection relay to PLC | Trip or alarm |
| Field current and voltage | Exciter to PLC | Monitoring |
| Stator current, power factor, kW, kvar | Meter or relay to PLC | Load and power-factor monitoring |
| Winding and bearing temperatures | RTD module to PLC | Thermal monitoring |
| Vibration | Sensor to PLC or monitor | Condition monitoring |
| Breaker and contactor status | Switchgear to PLC | Interlocking |

#### Start Sequence Logic

A PLC sequence for a line-started synchronous motor usually supervises permissives, the start, the excitation application, and synchronization, with timeouts for each stage. The excitation controller normally decides the exact moment to apply the field, and the PLC coordinates and monitors.

```iecst
(* Inputs (BOOL, TRUE = condition true):
   STOP_OK, PROT_OK     : NC-wired or healthy-high signals
   PB_START             : start pushbutton
   BRK_CLOSED           : stator breaker closed feedback
   EXC_ON               : excitation applied feedback
   IN_SYNC              : synchronization-complete feedback from exciter controller
   Outputs: Q_BRK_CLOSE, Q_EXC_ENABLE, Q_FAULT *)

START_REQ := (PB_START OR START_REQ) AND STOP_OK AND PROT_OK AND NOT SEQ_FAULT;

Q_BRK_CLOSE := START_REQ;                         (* close stator breaker *)

(* Excitation controller applies the field itself; PLC only enables it
   once the breaker is closed *)
Q_EXC_ENABLE := START_REQ AND BRK_CLOSED;

(* Supervise failure to synchronize within the allowed time *)
SYNC_TMR(IN := BRK_CLOSED AND NOT IN_SYNC, PT := T#30s);   (* TON *)
SEQ_FAULT := SYNC_TMR.Q;
Q_FAULT   := SEQ_FAULT;
```

**Important Note:** The 30 s synchronization timeout is illustrative. Set limits from the motor's permissible starting time and the exciter manufacturer's data. PLC logic supervises and sequences the start, but protective functions such as loss-of-field, out-of-step, and starting-time limits belong in dedicated protection relays and the exciter controller, and software must not be the only protection. Instruction syntax, retentive behavior, and scan timing vary by PLC platform.

#### Power-Factor Monitoring

Reading power factor and reactive power from a meter allows a PLC to monitor, alarm, or adjust a setpoint to the exciter. For a three-phase system:

$$\cos\varphi = \frac{P}{\sqrt{P^{2} + Q^{2}}} \qquad Q = \sqrt{3}\,V_L I_L \sin\varphi$$

Take care with sign conventions. Leading and lagging reactive power may be reported with opposite signs by different meters, so confirm the convention before using it in control logic.

### Applications

| Application | Typical Synchronous Motor Type | Reason |
| --- | --- | --- |
| Large reciprocating and centrifugal compressors | Wound-field, damper-started, line or LCI drive | High efficiency, constant speed, power-factor correction |
| Ball and SAG mills (gearless) | Wound-field with cycloconverter | Low speed, very high torque, direct drive |
| Large pumps and fans, steel-mill drives | Wound-field with VFD or line start | Efficiency and speed control |
| Synchronous condensers | Wound-field, no shaft load | Reactive-power and voltage support |
| Servo axes, robotics, machine tools | PM synchronous with inverter | High torque density, precision |
| Electric vehicles, traction | IPM synchronous with inverter | High power density and efficiency |
| HVAC compressors, appliances | PM or SynRM with inverter | Efficiency and variable speed |
| Timers, clocks, instrument drives | Small hysteresis or PM synchronous | Fixed speed tied to mains frequency |

### Commissioning and Maintenance

1. **Lock out and tag out** the stator supply, excitation supply, and any auxiliary power, and verify absence of voltage. A PLC output, stop button, or software interlock is not an energy-isolating device.
2. **Account for stored and generated energy.** A rotating excited or PM motor generates voltage at the stator terminals. Exciter circuits and drive DC bus capacitors can hold charge.
3. **Review nameplate and datasheet:** rated power, voltage, current, power factor, speed, excitation current and voltage, insulation class, starting data, and inertia limits.
4. **Insulation resistance and polarization index** tests on stator and field windings, following the manufacturer's and applicable standard's procedures, with electronics isolated first.
5. **Winding resistance** and, for wound-field machines, field-winding resistance checks.
6. **Verify the exciter and slip rings or brushless components**, including diode and fuse checks on rotating rectifiers where applicable.
7. **Check rotation direction and phase sequence** with the load uncoupled where reversed rotation could cause damage.
8. **Set and test protection**, including loss-of-field, out-of-step, thermal, differential, and field-ground functions.
9. **Test the start sequence**, record starting current and time, the slip at which excitation is applied, and the pull-in behavior.
10. **Establish V-curves or power-factor operating points** at representative loads and record baseline vibration, temperatures, and currents.
11. **Perform periodic maintenance:** brush and slip-ring inspection (if fitted), bearing lubrication and inspection, insulation testing, cleaning of cooling paths, and checks of damper-winding connections.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Motor accelerates but fails to pull into synchronism | Excitation applied too early or too late, low field current, load torque or inertia too high, low supply voltage | Review exciter settings, supply voltage, load at start, and pull-in capability |
| Motor trips on loss of field | Exciter failure, open field circuit, brush or slip-ring problems, rotating-rectifier fault | Check field current and voltage, brushes, exciter status |
| Motor falls out of step during operation | Voltage dip, sudden load increase, low excitation, supply disturbance | Review event records, excitation and voltage limits, load changes |
| Excessive stator current at the same load | Wrong power-factor setpoint, low or high excitation, voltage imbalance | Compare against V-curves and check excitation setpoint |
| Hunting (periodic speed or current oscillation) | Insufficient damping, supply-frequency or load oscillation, resonance with the load | Check damper winding, load pulsation (for example reciprocating loads), excitation response |
| Overheating of damper bars or rotor during start | Prolonged or repeated starts, high inertia | Review start duration and starts-per-hour limits |
| High field temperature | Over-excitation, high ambient, cooling problems | Check field current against rating and cooling |
| Brush sparking or wear (slip-ring machines) | Contamination, wrong brush grade, ring surface problems | Inspect brushes and rings |
| Drive fault or poor control of PM motor | Wrong motor parameters, incorrect position-sensor offset, wrong phase sequence | Verify motor data, encoder alignment, and phase wiring |
| Overvoltage or braking effects on PM motor when drive is disabled | Back-EMF driving current into the drive | Check speed limits and the drive's PM overspeed protection |
| Unexpected trip after supply interruption or transfer | Residual voltage out of phase with the restored supply | Review bus-transfer logic and synchronism-check settings |

### Safety Considerations

- **Generated voltage:** A turning PM or excited synchronous motor produces voltage at its terminals regardless of the supply state. Treat terminals as live while the shaft can rotate.
- **Medium-voltage hazards:** Large synchronous motors operate at medium voltage and require qualified personnel, appropriate PPE, and verified isolation and grounding under the applicable electrical safety standards.
- **Field circuit hazards:** Open-circuiting a field winding that carries current, or switching it abruptly, can cause very high induced voltages. Follow the manufacturer's procedures and discharge-resistor arrangements.
- **Unexpected motion:** An enabled drive or an energized motor can move unexpectedly. Use proper lockout/tagout and, for drives, certified safety functions such as Safe Torque Off where required.
- **Magnet hazards:** Strong permanent magnets can cause pinching injuries and affect pacemakers and sensitive devices. Handle and disassemble PM motors per the manufacturer's procedure.
- **Rotating parts and hot surfaces:** Keep guards in place and allow cooling before service.
- **Qualified persons:** Installation, protection settings, and commissioning should be done by qualified personnel under the applicable codes, standards, and regulations.

### Common Mistakes

- Expecting a synchronous motor to start from a fixed-frequency supply without a damper winding, drive, or other starting method.
- Leaving the field winding open-circuited during the induction-start phase, or shorting it directly instead of through the specified discharge resistor.
- Applying excitation too early, causing failure to pull in, or relying on a fixed time delay instead of the slip-based method specified for the exciter.
- Ignoring pull-in torque limits and load inertia when sizing for high-inertia loads.
- Omitting loss-of-field and out-of-step protection.
- Over-exciting the motor beyond field heating limits to chase power-factor targets.
- Assuming a synchronous motor slows gradually under overload, when it can instead lose synchronism suddenly.
- Forgetting that voltage dips and bus transfers can cause pull-out or out-of-phase reclosing.
- Treating PM motor terminals as de-energized while the shaft can turn.
- Entering incorrect motor parameters or encoder offsets in a drive, causing poor torque or instability.
- Mixing up leading and lagging sign conventions in power-factor and reactive-power signals.
- Assuming synchronous speed applies on a variable frequency supply without adjusting the drive's frequency to the desired speed.
- Putting protective functions only in PLC software instead of in dedicated protection relays and the excitation controller.

**Conclusion**

A synchronous motor runs at exactly the speed set by supply frequency and pole count, because its rotor field locks to the stator's rotating field. Load is carried by the load angle between them, up to a pull-out torque beyond which synchronism is lost. Excitation provides a power-factor control capability unique to this machine, with V-curves describing how stator current and power factor respond to field current. Because it produces no average torque at standstill on a fixed-frequency supply, it needs a damper winding, a variable frequency drive, or other starting means, and the field must be applied correctly to pull into synchronism. Wound-field machines dominate large, low-speed, and power-factor-sensitive applications, while permanent-magnet and reluctance machines dominate inverter-fed servo, traction, and high-efficiency drives. Reliable use depends on correct starting and excitation control, dedicated protection for loss of field and loss of synchronism, awareness of voltage-dip and bus-transfer effects, and attention to the hazards of generated voltage and stored energy. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- AC induction motor principles and the torque-speed curve
- Motor nameplate data and selection
- DC motors and brushless DC motors
- Permanent-magnet synchronous motors and field-oriented control
- Excitation systems: static, brushless, and automatic voltage or power-factor regulators
- Synchronous condensers and reactive power compensation
- Load-commutated inverters and medium-voltage drives
- Servo drives, feedback devices, and position-sensor alignment
- Motor protection relays and ANSI/IEEE device numbers
- Bus transfer and motor reacceleration after voltage dips
- Power factor correction and utility reactive-power billing
- Motor insulation testing and predictive maintenance