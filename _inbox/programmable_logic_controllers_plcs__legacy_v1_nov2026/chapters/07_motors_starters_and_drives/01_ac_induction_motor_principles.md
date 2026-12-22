## AC Induction Motor Principles


The AC induction motor is the most widely used electric motor in industry. It converts three-phase (or single-phase) alternating-current electrical power into mechanical rotation without any electrical connection to the rotor. Current in the stator windings creates a rotating magnetic field. That field induces current in the rotor conductors, and the interaction between the induced rotor current and the stator field produces torque. Because the rotor must turn slower than the rotating field for induction to occur, the motor is also called an asynchronous motor. For PLC practitioners, understanding these principles explains starting current, torque behavior, speed control limits, overload protection, and the way starters and variable frequency drives (VFDs) interact with the motor.

**Key Points**

- A three-phase stator winding fed with balanced three-phase current produces a rotating magnetic field whose speed is set by supply frequency and number of poles.
- The rotor turns slower than the field. The speed difference, called slip, is what allows current to be induced in the rotor and torque to be produced.
- Squirrel-cage rotors are robust, inexpensive, and nearly maintenance-free. Wound-rotor motors give access to the rotor circuit for external resistance.
- Locked-rotor (starting) current is commonly several times full-load current, while starting torque and breakdown torque are fixed by motor design and vary with the square of applied voltage.
- Speed is nearly constant with load on a fixed-frequency supply. Practical speed control is achieved by changing frequency, usually with a VFD.
- Torque and speed behavior, thermal limits, and insulation class determine how the motor is protected and applied.
- Nameplate data are the primary reference for selecting starters, overload relays, and drive settings.

### Construction

An induction motor has two main electromagnetic parts separated by a small air gap.

| Component | Description | Function |
| --- | --- | --- |
| Stator frame | Cast iron, steel, or aluminum housing | Supports the core and bearings, dissipates heat |
| Stator core | Stack of thin insulated silicon-steel laminations with slots | Carries magnetic flux while limiting eddy-current loss |
| Stator winding | Insulated copper (or aluminum) coils placed in the slots | Produces the rotating magnetic field when energized |
| Rotor core | Laminated steel on the shaft | Carries flux and supports rotor conductors |
| Rotor winding | Squirrel cage (bars and end rings) or wound phase winding | Carries induced current that creates torque |
| Shaft and bearings | Steel shaft on ball or roller bearings | Transmits torque and supports the rotor |
| Fan and enclosure | Shaft-mounted fan and housing (for example, TEFC) | Cooling and environmental protection |
| Terminal box | Connection point for supply and winding leads | Allows star or delta connection and, with six or more leads, reconnection |

#### Squirrel-Cage Rotor

A squirrel-cage rotor consists of conductive bars (aluminum die-cast or copper) set in rotor slots and shorted at both ends by end rings. There are no brushes, slip rings, or external connections. The bar shape and depth are designed to control starting current and torque. Deep-bar and double-cage designs use the skin effect so that rotor resistance is higher at standstill (when rotor frequency is high) and lower at running speed.

#### Wound-Rotor (Slip-Ring) Rotor

A wound rotor carries a three-phase winding brought out to slip rings. External resistors can be inserted in the rotor circuit to raise starting torque and reduce starting current, then shorted out as the motor accelerates. Wound-rotor motors are less common today because VFDs and soft starters provide similar benefits, but they appear in legacy installations and some heavy-duty applications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" aria-label="Induction motor cross-section concept (svg_diagram)">
<title>Induction Motor Cross-Section Concept (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Induction Motor Cross-Section Concept (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<circle cx="200" cy="190" r="140" />
<circle cx="200" cy="190" r="100" />
<circle cx="200" cy="190" r="92" stroke-dasharray="4 4" />
<circle cx="200" cy="190" r="20" />
<circle cx="200" cy="110" r="9" />
<circle cx="256" cy="134" r="9" />
<circle cx="280" cy="190" r="9" />
<circle cx="256" cy="246" r="9" />
<circle cx="200" cy="270" r="9" />
<circle cx="144" cy="246" r="9" />
<circle cx="120" cy="190" r="9" />
<circle cx="144" cy="134" r="9" />
<line x1="200" y1="50" x2="200" y2="90" />
<line x1="299" y1="91" x2="271" y2="119" />
<line x1="340" y1="190" x2="300" y2="190" />
<line x1="299" y1="289" x2="271" y2="261" />
<line x1="200" y1="330" x2="200" y2="290" />
<line x1="101" y1="289" x2="129" y2="261" />
<line x1="60" y1="190" x2="100" y2="190" />
<line x1="101" y1="91" x2="129" y2="119" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12">
<text x="440" y="90" font-weight="bold">Labels</text>
<text x="440" y="120">Outer circle: stator frame and laminated core</text>
<text x="440" y="145">Slots on inner stator surface: stator winding</text>
<text x="440" y="170">Dashed circle: air gap</text>
<text x="440" y="195">Small circles: rotor bars (squirrel cage)</text>
<text x="440" y="220">Center circle: shaft</text>
<text x="440" y="260">Simplified, not to scale. Slot and bar counts are illustrative.</text>
</g>
</svg>

### The Rotating Magnetic Field

#### How the Field Is Produced

A three-phase stator has three windings spaced 120 electrical degrees apart. When balanced three-phase currents flow, each phase produces a pulsating magnetic field along its own axis. The three pulsating fields combine into a single field of constant magnitude that rotates around the air gap.

For phase currents:

$$i_a = I_m \sin(\omega t) \qquad i_b = I_m \sin(\omega t - 120^\circ) \qquad i_c = I_m \sin(\omega t - 240^\circ)$$

the resultant field has magnitude $1.5\,\Phi_m$ (where $\Phi_m$ is the peak flux of one phase) and rotates at synchronous speed.

#### Synchronous Speed

The speed of the rotating field depends on the supply frequency $f$ (in Hz) and the number of poles $P$:

$$N_s = \frac{120\, f}{P}$$

where $N_s$ is in revolutions per minute (rpm).

| Poles | 50 Hz Synchronous Speed (rpm) | 60 Hz Synchronous Speed (rpm) |
| --- | --- | --- |
| 2 | 3000 | 3600 |
| 4 | 1500 | 1800 |
| 6 | 1000 | 1200 |
| 8 | 750 | 900 |
| 10 | 600 | 720 |
| 12 | 500 | 600 |

**Example**

Find the synchronous speed of a 4-pole motor on a 60 Hz supply:

$$N_s = \frac{120 \times 60}{4} = 1800\ \text{rpm}$$

#### Reversing the Direction

The rotation direction follows the phase sequence of the supply. Swapping any two of the three supply leads reverses the phase sequence and therefore reverses the direction of the rotating field and the motor. This is the basis of reversing contactor starters and of the forward/reverse command on a VFD.

### Principle of Torque Production

The torque mechanism proceeds as follows:

1. The rotating stator field sweeps past the rotor conductors.
2. By Faraday's law, the relative motion induces a voltage in the rotor conductors.
3. The rotor circuit is closed (shorted), so the induced voltage drives current in the rotor.
4. By the Lorentz force law, current-carrying conductors in a magnetic field experience a force.
5. The forces on the rotor conductors produce a torque that drags the rotor in the direction of field rotation.

If the rotor ran at synchronous speed, there would be no relative motion between field and rotor, no induced voltage, no rotor current, and no torque. The rotor therefore always runs slightly slower than the field under load.

```mermaid
flowchart TD
    A["Three-phase supply energizes stator windings"] --> B["Rotating magnetic field at synchronous speed Ns"]
    B --> C["Field cuts rotor conductors"]
    C --> D["Voltage induced in rotor (Faraday's law)"]
    D --> E["Rotor current flows in shorted rotor circuit"]
    E --> F["Force on rotor conductors in the field (Lorentz force)"]
    F --> G["Torque turns rotor in the field direction"]
    G --> H{"Rotor speed equals Ns?"}
    H -- "No (rotor slower)" --> C
    H -- "Yes" --> I["No relative motion: no induced current, no torque"]
```

### Slip

Slip is the fractional speed difference between the rotating field and the rotor:

$$s = \frac{N_s - N_r}{N_s}$$

where $N_r$ is rotor speed. Rotor speed in terms of slip is:

$$N_r = N_s\,(1 - s)$$

Slip is often expressed as a percentage. Typical full-load slip for standard NEMA design motors is on the order of 1 to 5 percent, with smaller values for larger, more efficient motors. [Inference] Exact full-load slip varies by motor design, size, and efficiency class, so use the nameplate speed.

| Operating Condition | Rotor Speed | Slip $s$ |
| --- | --- | --- |
| Locked rotor (standstill) | 0 | 1 |
| Full load | Slightly below $N_s$ | About 0.01 to 0.05 |
| No load | Very close to $N_s$ | Near 0 |
| At synchronous speed | $N_s$ | 0 (no torque) |

**Example**

A 4-pole, 60 Hz motor has a nameplate full-load speed of 1750 rpm.

$$s = \frac{1800 - 1750}{1800} = 0.0278 \approx 2.8\%$$

#### Rotor Frequency

The frequency of the voltage and current in the rotor is proportional to slip:

$$f_r = s\, f$$

At standstill ($s = 1$), the rotor frequency equals the supply frequency. At full load with $s = 0.03$ on a 60 Hz supply, the rotor frequency is only 1.8 Hz. This is why rotor iron losses are small at running speed and why the rotor reactance falls as the motor accelerates.

### Equivalent Circuit and Power Flow

#### Per-Phase Equivalent Circuit

An induction motor behaves like a transformer with a rotating secondary. The per-phase equivalent circuit, referred to the stator, contains:

| Parameter | Meaning |
| --- | --- |
| $R_1$ | Stator winding resistance |
| $X_1$ | Stator leakage reactance |
| $R_c$ | Core-loss resistance (shunt) |
| $X_m$ | Magnetizing reactance (shunt) |
| $X_2'$ | Rotor leakage reactance referred to stator |
| $R_2'$ | Rotor resistance referred to stator |
| $R_2'(1-s)/s$ | Load-equivalent resistance representing mechanical power |

The rotor-branch resistance can be split into the actual rotor resistance and a variable load resistance:

$$\frac{R_2'}{s} = R_2' + R_2'\,\frac{1-s}{s}$$

The term $R_2'\,\dfrac{1-s}{s}$ represents the power converted to mechanical output.

#### Power Flow and Losses

Electrical input power flows through the motor as follows:

$$P_{in} = \sqrt{3}\, V_L I_L \cos\varphi$$

| Stage | Symbol | Description |
| --- | --- | --- |
| Input | $P_{in}$ | Electrical power drawn from the supply |
| Stator copper loss | $P_{scl}$ | $I^2R$ loss in stator winding |
| Core loss | $P_{core}$ | Hysteresis and eddy-current loss in the stator iron |
| Air-gap power | $P_{ag}$ | Power transferred across the air gap to the rotor |
| Rotor copper loss | $P_{rcl}$ | $I^2R$ loss in the rotor |
| Developed (internal) mechanical power | $P_{dev}$ | Power converted to mechanical form |
| Friction and windage loss | $P_{fw}$ | Bearing friction and cooling-fan loss |
| Output | $P_{out}$ | Shaft mechanical power |

The key relationships:

$$P_{rcl} = s\, P_{ag} \qquad P_{dev} = (1 - s)\, P_{ag}$$



$$P_{out} = P_{dev} - P_{fw}$$



$$\eta = \frac{P_{out}}{P_{in}}$$

The first relationship shows why a motor running at high slip is inefficient: the fraction $s$ of the air-gap power is lost as rotor heat.

### Torque and the Torque-Speed Curve

#### Torque Expression

Using the approximate (Thevenin) equivalent circuit, the developed torque is:

$$T = \frac{3}{\omega_s}\cdot\frac{V_{th}^{2}\,\dfrac{R_2'}{s}}{\left(R_{th} + \dfrac{R_2'}{s}\right)^{2} + \left(X_{th} + X_2'\right)^{2}}$$

where $\omega_s = 2\pi N_s / 60$ is the synchronous angular speed in rad/s, and $V_{th}$, $R_{th}$, and $X_{th}$ are the Thevenin equivalent of the stator side as seen from the rotor branch.

Mechanical power and torque are related by:

$$P = T\,\omega \qquad T\,(\text{N·m}) = \frac{9.5493\, P\,(\text{W})}{N\,(\text{rpm})} = \frac{9549\, P\,(\text{kW})}{N\,(\text{rpm})}$$

**Example**

Rated torque of a 15 kW, 4-pole motor running at 1470 rpm (50 Hz supply):

$$T = \frac{9549 \times 15}{1470} = 97.4\ \text{N·m}$$

#### Key Points on the Torque-Speed Curve

```mermaid
flowchart LR
    A["Locked rotor: s = 1, starting torque T_LR, high current"] --> B["Pull-up: minimum torque during acceleration"]
    B --> C["Breakdown: maximum torque T_max at slip s_max"]
    C --> D["Rated load: s about 0.01 to 0.05, rated torque"]
    D --> E["Synchronous speed: s = 0, zero torque"]
```

| Point | Speed | Description |
| --- | --- | --- |
| Locked-rotor (starting) torque | 0 | Torque at standstill with full voltage |
| Pull-up torque | Low to mid speed | Minimum torque encountered while accelerating |
| Breakdown (pull-out) torque | About 70 to 90% of synchronous (varies) | Maximum torque the motor can deliver |
| Full-load torque | Near rated speed | Torque at rated output |
| No-load torque | Near synchronous | Small torque covering friction and windage |

The motor accelerates only where motor torque exceeds load torque. The excess torque produces acceleration:

$$J\frac{d\omega}{dt} = T_{motor}(\omega) - T_{load}(\omega)$$

where $J$ is the total moment of inertia of the motor and load. The curve between zero speed and the breakdown point is the unstable region. The motor operates stably on the portion between breakdown torque and synchronous speed, where torque rises with slip. In that stable region, the motor behaves like a nearly constant-speed device: an increase in load slows the rotor slightly, raises slip, and raises torque until it balances the load.

#### Breakdown Slip and Rotor Resistance

The slip at maximum torque is approximately:

$$s_{max} \approx \frac{R_2'}{\sqrt{R_{th}^{2} + (X_{th} + X_2')^{2}}}$$

The maximum torque itself is independent of rotor resistance, but the slip at which it occurs rises with rotor resistance. This is why external rotor resistance in a wound-rotor motor shifts the curve and raises starting torque.

#### Effect of Supply Voltage

For a fixed frequency, torque varies approximately with the square of the stator voltage:

$$T \propto V^{2}$$

A 10% voltage drop reduces torque by about 19% ($0.9^2 = 0.81$). A motor with marginal torque margin can stall or fail to start if the supply voltage sags.

**Example**

A motor has a locked-rotor torque of 150% of full-load torque at rated voltage. At 85% voltage:

$$T_{LR} \approx 1.5 \times 0.85^{2} = 1.5 \times 0.7225 \approx 1.08\ \text{of full-load torque}$$

The motor retains only a thin margin to overcome a load needing 100% torque at standstill.

### Starting Current and Inrush

At standstill the slip is 1, so the equivalent circuit's rotor branch has a low impedance and the motor behaves like a short-circuited transformer. The resulting locked-rotor current is commonly 5 to 8 times full-load current, though it varies by design letter and efficiency class. The current falls as the motor accelerates and the rotor back-EMF rises.

NEMA and IEC code letters, and NEMA design classes, categorize starting behavior:

| NEMA Design | Starting Torque | Starting Current | Slip | Typical Applications |
| --- | --- | --- | --- | --- |
| A | Normal | Higher | Low | Machine tools, fans, pumps |
| B | Normal | Lower than A | Low | General purpose (most common) |
| C | High | Lower | Moderate | Loaded conveyors, compressors, crushers |
| D | Very high | Low | High (5 to 13%) | High-inertia loads, punch presses, hoists |

[Inference] The qualitative comparison above is typical. Verify the exact values for each design in the current NEMA MG 1 standard and the motor manufacturer's data. IEC motors use design letters N, H, and others under IEC 60034-12; verify the current edition.

**Key Points**

- Inrush current is mostly reactive and decays over a short time, but it is large enough to trip instantaneous protection if the protective device is sized too tightly.
- Starting method (direct-on-line, star-delta, autotransformer, soft starter, or VFD) is chosen to manage this inrush and the resulting voltage dip.
- Repeated starts raise winding temperature, so the number of starts per hour is limited by the motor's thermal capacity.

### Efficiency, Power Factor, and Loading

#### Efficiency

Efficiency is usually highest between about 50 and 100% of rated load. Premium-efficiency designs (for example, IE3 and IE4 classes under IEC 60034-30-1, NEMA Premium) reduce stator and rotor copper loss, core loss, and friction through more material and better design. Verify applicable minimum efficiency regulations for the region.

#### Power Factor

The stator current has a large magnetizing (reactive) component that is almost independent of load. At light load the real-power component is small, so power factor is low. As load rises the real component grows and power factor improves, typically peaking near rated load.

| Load | Typical Power Factor Behavior |
| --- | --- |
| No load | Low (large share of current is magnetizing) |
| Part load | Moderate |
| Rated load | Highest, often in the range of 0.8 to 0.9 for typical industrial motors |

[Inference] The values vary with motor size, pole count, and design. Smaller and low-speed (high pole count) motors tend to have lower power factor.

#### Oversizing

An oversized motor operates at light load with reduced efficiency and power factor. The efficiency penalty is generally moderate at moderate under-loading, but the power factor penalty can be more pronounced.

### Speed Control Principles

On a fixed-frequency supply the motor speed is nearly constant. The speed expression shows the parameters available for control:

$$N_r = \frac{120\, f}{P}\,(1 - s)$$

| Method | Parameter Changed | Characteristics |
| --- | --- | --- |
| Frequency control (VFD) | $f$ | Wide range, efficient, the dominant method |
| Pole changing | $P$ | Discrete speeds (for example, Dahlander windings, two-speed motors) |
| Voltage control | $s$ (via voltage) | Limited range, high slip losses, mainly for fan-type loads |
| Rotor resistance (wound rotor) | $s$ | Wide range but dissipates power in the rotor resistors |
| Slip-energy recovery | $s$ | Recovers rotor power, used in specialized drives |

#### Constant Volts per Hertz Operation

To keep the air-gap flux constant while varying frequency, a VFD varies voltage in proportion to frequency (V/Hz control):

$$\frac{V}{f} = \text{constant}$$

Below base (rated) speed, constant flux gives approximately constant available torque (constant-torque region). Above base speed, the drive cannot raise voltage beyond its supply, so flux decreases, and available torque falls approximately as $1/f$ while power stays roughly constant (constant-power or field-weakening region). At low frequencies, stator resistance drop becomes significant, so drives add voltage boost or use vector control to maintain torque.

| Region | Frequency | Voltage | Flux | Available Torque | Power |
| --- | --- | --- | --- | --- | --- |
| Constant torque | Below base | Proportional to $f$ | Constant | About constant | Rises with speed |
| Constant power | Above base | Constant | Falls | Falls about as $1/f$ | About constant |

### Single-Phase Induction Motors

A single-phase stator winding produces a pulsating field, not a rotating field, so it has no starting torque by itself. It can be considered as two counter-rotating fields of equal magnitude. Once the rotor is turning in either direction, one field dominates and produces net torque. Single-phase motors therefore need a starting method:

| Type | Starting Method | Notes |
| --- | --- | --- |
| Split-phase | Auxiliary winding with centrifugal switch | Moderate starting torque, fans and small pumps |
| Capacitor-start | Start capacitor in series with auxiliary winding | High starting torque, compressors |
| Capacitor-start, capacitor-run | Start and run capacitors | High torque and better running performance |
| Permanent-split capacitor (PSC) | Run capacitor stays in circuit | Low starting torque, fans |
| Shaded-pole | Shading coil on pole piece | Very small motors, low efficiency |

Three-phase motors are generally preferred wherever three-phase power is available because they are simpler, smaller for a given rating, and self-starting.

### Nameplate Data

The nameplate is the starting point for selecting overload relays, starters, and VFD parameters.

| Nameplate Field | Meaning | Use in Control Design |
| --- | --- | --- |
| Rated power (kW or HP) | Rated shaft output | Sizing the starter and drive |
| Voltage | Rated line voltage (may list dual voltage, for example 230/460 V) | Selecting connection and supply |
| Full-load current (FLA, FLC) | Rated line current at rated load | Overload relay setting, cable and protection sizing |
| Frequency | Rated supply frequency | VFD base frequency |
| Speed (rpm) | Rated full-load speed | Slip calculation, drive setup |
| Number of phases | Single or three | Starter selection |
| Service factor (SF) | Permissible continuous overload multiplier | Overload relay adjustment |
| Insulation class | Maximum winding temperature class (for example, B, F, H) | Thermal capacity |
| Enclosure | Protection (for example, ODP, TEFC, IP55) | Environment suitability |
| NEMA design letter, code letter | Starting characteristic | Starting method selection |
| Efficiency, power factor | Performance at rated load | Energy and sizing evaluation |
| Connection diagram | Terminal wiring for each voltage | Star/delta or series/parallel connection |
| Duty (S1 and others) | Continuous or intermittent duty | Starting-frequency limits |

#### Connection: Star and Delta

A three-phase motor with six accessible terminals can be wired in star or delta. A motor nameplate written "Δ 400 V / Y 690 V" is rated to run in delta on a 400 V line and in star on a 690 V line. In both connections each winding sees its rated phase voltage:

$$V_{ph,\Delta} = V_L \qquad V_{ph,Y} = \frac{V_L}{\sqrt{3}}$$

#### Dual-Voltage Motors

A motor labeled 230/460 V has two winding groups per phase. They are connected in parallel for the lower voltage and in series for the higher voltage, so each group sees the same voltage in both cases. The motor draws half the line current at 460 V as at 230 V for the same power. Always confirm the connection against the nameplate diagram, because a wrong connection can overheat or damage the winding.

### Thermal Behavior and Protection

#### Heating and Insulation

Motor life is limited mainly by winding insulation temperature. A widely cited rule of thumb is that insulation life roughly halves for each 10 °C rise above the rated temperature. [Inference] This rule of thumb is approximate, and actual life depends on insulation system, moisture, vibration, and voltage stress.

| Insulation Class | Typical Maximum Winding Temperature |
| --- | --- |
| A | 105 °C |
| B | 130 °C |
| F | 155 °C |
| H | 180 °C |

Verify values against the applicable standard (for example, IEC 60085 or NEMA MG 1), as temperature rise definitions and allowances vary.

#### Service Factor

A service factor above 1.0 permits operation above nameplate power for continuous service, for example SF 1.15 allows 115% of rated load. Operating in the service-factor region shortens insulation life and raises temperature, so it should be an exception, not a design basis.

#### Common Protection Elements

| Protection | Protects Against | Notes |
| --- | --- | --- |
| Short-circuit protection (fuses, motor-circuit breakers) | Faults and short circuits | Sized to allow starting inrush |
| Overload relay (thermal or electronic) | Sustained overcurrent | Set from nameplate FLA and service factor |
| Phase-loss and phase-imbalance protection | Single-phasing, unbalanced supply | Unbalanced voltage causes disproportionate current imbalance |
| Phase-reversal protection | Wrong rotation | Important for pumps and compressors |
| Under- and over-voltage protection | Low or high supply voltage | Prevents stalling and insulation stress |
| Thermistor (PTC) or RTD | Direct winding temperature | Protects against high ambient temperature, blocked ventilation, frequent starts |
| Ground-fault protection | Insulation failure to earth | Equipment and personnel protection |

Overload relays use trip classes (for example Class 10, 20, 30) that indicate the maximum time for tripping at 6 times the set current. [Inference] Choose the class to match the motor's starting time and thermal withstand, and verify against the manufacturer's trip curves.

#### Effect of Voltage Imbalance

A small voltage imbalance produces a much larger current imbalance, because the negative-sequence impedance of the motor is low. Negative-sequence currents produce a counter-rotating field that adds heat without producing useful torque. [Inference] Standards such as NEMA MG 1 provide derating guidance for voltage imbalance, and many references advise limiting imbalance to a low single-digit percentage. Consult the applicable standard and the motor manufacturer.

#### Single-Phasing

If one supply phase is lost while the motor is running, the motor can often continue to run on the remaining two phases, with higher currents in the remaining windings and rapid overheating. A motor that is stopped will typically not start on a single phase and will hum. Phase-loss protection and properly set overload relays detect this condition.

### Motor Operating Regions: Motoring, Generating, and Braking

| Mode | Slip | Rotor Speed | Description |
| --- | --- | --- | --- |
| Motoring | $0 < s < 1$ | Below $N_s$, same direction | Electrical power in, mechanical power out |
| Generating | $s < 0$ | Above $N_s$ | Rotor driven above synchronous speed, power returned to supply |
| Plugging (braking) | $s > 1$ | Opposite to field | Field direction reversed while rotor still turns; high current and heat |

Overhauling loads and deceleration of high-inertia loads can drive the motor into the generating region. In VFD systems, regenerated energy goes to the DC bus, where it must be absorbed by a braking resistor, returned to the supply by a regenerative front end, or shared among drives.

### Matching Motors to Loads

| Load Type | Torque Characteristic | Example | Consideration |
| --- | --- | --- | --- |
| Constant torque | Torque roughly independent of speed | Conveyors, positive-displacement pumps, hoists | High breakaway torque may exceed reduced-voltage capability |
| Variable torque | Torque roughly $\propto N^2$, power $\propto N^3$ | Centrifugal fans and pumps | Large energy savings with speed reduction; low starting torque |
| Constant power | Torque $\propto 1/N$ | Winders, machine-tool spindles | Needs field weakening above base speed |
| High-inertia | Long acceleration time | Large fans, centrifuges, flywheels | Thermal stress during start; starts-per-hour limits |

The acceleration time of a load with total inertia $J$ from zero to speed $\omega$ at an average accelerating torque $T_{acc}$ is approximately:

$$t_{acc} \approx \frac{J\,\omega}{T_{acc}}$$

**Example**

A motor and load with total inertia $J = 2\ \text{kg·m}^2$ accelerate to 150 rad/s (about 1432 rpm) with an average accelerating torque of 60 N·m:

$$t_{acc} \approx \frac{2 \times 150}{60} = 5\ \text{s}$$

This acceleration time informs the overload trip class, soft starter ramp time, and starts-per-hour limit. [Inference] The average accelerating torque is a simplification, since torque varies with speed.

### Relationship to PLC and Control Systems

Induction motors interface with PLCs through starters and drives. The following signals are commonly exchanged:

| Signal | Direction | Purpose |
| --- | --- | --- |
| Run/stop command | PLC to starter or drive | Start and stop the motor |
| Direction command | PLC to starter or drive | Forward or reverse |
| Speed reference | PLC to drive | Frequency or speed setpoint (analog or fieldbus) |
| Running feedback | Starter or drive to PLC | Confirms the contactor or drive is running |
| Fault status | Starter or drive to PLC | Overload, phase loss, drive fault |
| Motor current | Starter or drive to PLC | Load monitoring, predictive maintenance |
| Winding temperature | Sensor to PLC | PTC or RTD input |

A basic motor-control rung with proper fail-safe wiring uses NC-wired stop and overload inputs, which read TRUE when healthy:

```iecst
(* STOP_OK, OL_OK : NC-wired inputs, TRUE = healthy
   PB_START       : NO start pushbutton
   K1_FB          : contactor auxiliary feedback, TRUE = closed *)

MOTOR_RUN := (PB_START OR MOTOR_RUN) AND STOP_OK AND OL_OK;
Q_K1      := MOTOR_RUN;

FB_TMR(IN := Q_K1 XOR K1_FB, PT := T#500ms);   (* TON *)
FB_FAULT := FB_TMR.Q;
```

**Important Note:** The code is a simplified illustration. Instruction syntax, retentive behavior, and scan timing vary by PLC platform, and software logic does not replace hardwired overload, short-circuit, and emergency-stop protection.

### Common Fault Modes

| Fault | Cause | Typical Symptoms |
| --- | --- | --- |
| Overload | Excess load, jammed driven equipment, low voltage | High current, heating, overload trip |
| Single-phasing | Blown fuse, open contact, loose termination | Humming, high current on remaining phases, overheating |
| Voltage imbalance | Unbalanced supply or loads | High current imbalance, extra heating, vibration |
| Bearing failure | Wear, misalignment, lubrication problems, shaft currents on VFDs | Noise, vibration, heat |
| Insulation breakdown | Heat, moisture, contamination, voltage spikes | Ground fault trips, low insulation resistance |
| Broken rotor bars | Repeated hard starts, thermal stress | Reduced torque, vibration, speed oscillation, sidebands in current spectrum |
| Stalled rotor | Load torque exceeds breakdown torque | Very high current, hum, rapid heating |
| Frequent starting overheating | Exceeding starts-per-hour | Winding temperature rise, thermal trip |
| Cooling failure | Blocked vents, failed fan, high ambient | Elevated temperature, trips on thermal protection |

### Testing and Commissioning

1. **Lock out and tag out** the supply before inspecting or connecting any motor. A PLC output, stop button, or software interlock is not an energy-isolating device. Verify the absence of voltage with a rated tester.
2. **Record nameplate data** and confirm it against the specification and the connected supply.
3. **Insulation resistance test** (megohmmeter) between windings and to ground. Follow the manufacturer's or applicable standard's recommended test voltage and minimum values, and discharge windings after testing. Disconnect or isolate VFD and electronic equipment before applying test voltage.
4. **Winding resistance** between phases to check balance.
5. **Verify connection** (star, delta, series, or parallel) against the nameplate diagram and the supply voltage.
6. **Check rotation** with the load uncoupled where reversed rotation could cause damage (for example, pumps, fans with directional impellers, gearboxes).
7. **No-load run.** Measure line currents on each phase, confirm balance, check noise and vibration.
8. **Load test.** Compare running current with nameplate FLA and verify temperature rise is acceptable.
9. **Set overload protection** from the nameplate FLA and service factor, and test trip functions.
10. **Test protective and interlock functions**, including phase-loss detection, thermistor trip, and emergency stop.

### Common Mistakes

- Connecting a dual-voltage or six-lead motor incorrectly for the supply voltage.
- Setting the overload relay from the breaker size or a guessed value instead of nameplate full-load current and service factor.
- Using the same overload setting for line and winding placement in a star-delta starter without adjusting for the $1/\sqrt{3}$ factor.
- Applying a reduced-voltage starter to a load that needs high breakaway torque.
- Ignoring the starts-per-hour limit and thermal capacity on high-inertia loads.
- Expecting a VFD-fed standard motor to dissipate heat as well at low speed when it relies on a shaft-mounted fan.
- Neglecting bearing-current and insulation-stress issues on inverter-fed motors.
- Running a motor significantly oversized and accepting poor power factor and efficiency.
- Overlooking voltage imbalance and single-phasing as a cause of repeated overload trips.
- Confusing synchronous speed with rated speed when computing slip or setting drive parameters.

**Conclusion**

An AC induction motor produces torque through electromagnetic induction. The stator's three-phase winding creates a rotating field at synchronous speed $N_s = 120f/P$. The rotor, turning slightly slower, has current induced in it, and the interaction of that current with the field produces torque. Slip links speed, rotor current, torque, and rotor losses. The torque-speed curve, which varies with the square of voltage, determines whether a motor can start and accelerate a load, while locked-rotor current, thermal limits, and starts-per-hour determine the starting method and protection scheme. Since speed is essentially fixed by frequency and pole count, practical speed control relies on VFDs. A solid grasp of these principles supports correct motor selection, starter and drive configuration, protective settings, and PLC interfacing. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- Direct-on-line and reversing motor starters
- Star-delta and reduced voltage starting
- Soft starters: ramp, kick start, and bypass operation
- Variable frequency drive fundamentals and V/Hz control
- Vector control and sensorless vector drives
- Motor overload protection, trip classes, and thermal models
- NEMA MG 1 and IEC 60034 motor standards
- Motor nameplate interpretation and service factor
- Synchronous motors and permanent-magnet motors
- Inverter-duty motors, bearing currents, and dV/dt filters
- Motor insulation testing and predictive maintenance
- PLC interfacing with starters and drives over discrete I/O and fieldbus