## Electrical Power Quality and Supply for Tools


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. Beyond fluid utilities, most tools depend on electrical power: solenoid valves, electric grippers, servo and stepper axes, spindle and deburring motors, vacuum pumps, vision lighting and cameras, force-torque sensors, tool-changer lock sensors, heaters for dispensing hose, and fieldbus nodes. Each load imposes a different demand on the supply, and each is vulnerable to a different kind of disturbance.

**Electrical supply for tools** covers the path from the plant distribution to the tool: voltage level, conductor sizing, protection, grounding, shielding, connectors, and power conversion. **Power quality** describes how closely the delivered voltage and current match the ideal: stable magnitude, steady frequency, sinusoidal waveform, balanced phases, and freedom from transients and noise. A tool on a moving robot adds constraints that fixed machinery rarely faces: flexing cables, limited conductor cross-section through the wrist, tool-changer contact reliability, and tight coupling between power conductors and sensitive signal wiring.

**Key Points**

- Most EOAT loads run on **24 V DC** from a regulated supply. Voltage drop on long, thin dress-pack conductors is often the limiting factor, not source capacity.
- Voltage drop follows $\Delta V = I\,R_{loop}$, with loop resistance counting both supply and return conductors. Inrush and stall currents, not nominal currents, set the worst-case drop.
- Inductive loads (solenoids, brakes, relays, motors) generate voltage spikes on turn-off. Suppress them at the load.
- Switching power electronics (servo drives, VFDs, switched-mode supplies) produce high-frequency noise that couples into signal cables. Separation, shielding, and correct grounding control it.
- Protective devices must be coordinated for the available fault current and the conductor's thermal limit. Fuses and breakers protect cable, not the load.
- Safety-related power functions (safe torque off, brake release, valve de-energization on e-stop) follow functional safety standards, not just power-quality practice.
- Voltage limits, tolerances, and test levels vary by standard, region, and equipment class. The values below are representative. Verify against the applicable standards and component datasheets.

### Electrical Loads on a Typical EOAT

| Load | Typical Supply | Current Behavior | Power-Quality Sensitivity |
| --- | --- | --- | --- |
| Solenoid valve | 24 V DC (also 12 V, 48 V, 110/230 V AC variants) | Inrush then lower holding current. Inductive turn-off spike | Low sensitivity to supply ripple. Generates spikes |
| Electric gripper (servo or stepper) | 24 V DC, sometimes 48 V | Peak current during acceleration and grip, low hold current in some designs | Moderate. Brownout during peak causes faults |
| Brushless spindle or deburring motor | 48 V DC or three-phase AC from a drive | High starting and load current | Drive-generated noise. Sensitive to undervoltage |
| Vacuum pump (electric) | 24 V DC or AC | High inrush, steady running | Moderate |
| Proximity and position sensors | 10–30 V DC (24 V nominal) | Milliamps | Sensitive to noise on the signal line and to supply dips |
| Vision camera and strobe lighting | 12/24 V DC, PoE | Strobe pulses cause high short peaks | Strobe peaks sag the supply. Camera sensitive to noise |
| Force-torque sensor | 12–24 V DC | Low current | High. Analog signal path is noise-sensitive |
| Tool-changer lock sensors and coupling modules | 24 V DC | Low | Contact resistance matters |
| Fieldbus node (IO-Link, EtherCAT, PROFINET, CAN) | 24 V DC | Low | Link errors if supply dips or noise is high |
| Heaters (adhesive hose, dispensing) | 24 V DC or AC | Continuous, resistive | Low |

### Supply Architectures

| Architecture | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Power from the robot controller | Robot supplies 24 V through the arm connector | Simple, no extra cabling | Limited current, shared with other functions, and capacity set by the controller |
| Dedicated 24 V supply in the cabinet | Separate regulated supply through the dress pack | Higher capacity, independent of the robot | Long cable run, drop and EMC concerns |
| Local converter on the arm or tool | Higher voltage (48 V DC or AC) carried through the arm, then converted near the load | Lower current for the same power, so less drop and thinner conductors | Added mass, heat, and a noise source near sensors |
| Battery or supercapacitor buffer at the tool | Local energy storage supplies peaks | Rides through short dips, reduces peak on the supply | Charging, lifetime, safety management |
| Wireless power and data | Inductive or contactless transfer across a tool changer | No contact wear | Lower power, efficiency, alignment requirements |
| Power through tool changer contacts | Pass-through modules for power and signal | Standard approach for swappable tools | Contact resistance, current rating, wear |

Distributing at a higher voltage and converting at the tool reduces $I^2R$ loss, because for a fixed power $P$, current is $I = P/V$ and conductor loss scales with $I^2$.

### Voltage Drop and Conductor Sizing

#### Resistance and Drop

Conductor resistance:

$$R = \rho\,\frac{L}{A}$$

where $\rho$ is resistivity (copper about $1.72\times10^{-8}\ \Omega\cdot\text{m}$ at 20 °C), $L$ is conductor length, and $A$ is cross-sectional area. Copper resistance rises about 0.39% per kelvin:

$$R_T = R_{20}\left[1 + 0.00393\,(T - 20)\right]$$

For a DC supply with supply and return conductors of equal length, loop resistance counts both:

$$\Delta V = I\,\frac{2\rho L}{A}$$

**Example**

A tool draws 6 A at 24 V through a 5 m dress-pack cable with 0.75 mm² conductors, run at 40 °C inside a warm cable carrier.

- $R_{20}$ per conductor: $\frac{1.72\times10^{-8} \times 5}{0.75\times10^{-6}} = 0.1147\ \Omega$
- Temperature correction at 40 °C: $0.1147 \times [1 + 0.00393 \times 20] = 0.1237\ \Omega$
- Loop resistance: $2 \times 0.1237 = 0.2474\ \Omega$
- $\Delta V = 6 \times 0.2474 = 1.48\ \text{V}$, which is 6.2% of 24 V

**Output**

A 1.5 V drop leaves 22.5 V at the tool. Many 24 V devices tolerate −15% (20.4 V) or −20% (19.2 V), but a motor drive or strobe peak current will sag further. Stranded flexible cable has somewhat higher effective resistance than solid-copper calculations suggest, and a 1.5 mm² conductor would halve the drop. Use manufacturer data for the actual conductor.

#### Peak Versus Average Current

Size for the peak the supply must deliver, not only the average. A solenoid valve manifold energizing several valves at once, a gripper accelerating, or a strobe firing draws a short peak. The instantaneous voltage at the load is:

$$V_{load}(t) = V_{supply} - I(t)\,R_{loop} - L_{loop}\frac{dI}{dt}$$

The inductive term matters for fast current steps on long cables.

**Example**

A strobe light draws 12 A for 1 ms every 20 ms from a 24 V supply through 0.2474 Ω of loop resistance.

- Peak drop: $12 \times 0.2474 = 2.97\ \text{V}$
- Average current: $12 \times \frac{1}{20} = 0.6\ \text{A}$

**Output**

The load sees about 21 V during the pulse, although the average current alone would predict a drop under 0.2 V. A local capacitor at the strobe, sized by the relation below, supplies the pulse and flattens the supply current.

#### Local Capacitor Sizing for Pulsed Loads

A capacitor supplying a pulse current $I_p$ for time $t_p$ with allowable voltage sag $\Delta V_{cap}$ needs:

$$C \ge \frac{I_p\,t_p}{\Delta V_{cap}}$$

**Example**

A 12 A pulse of 1 ms with an allowed sag of 0.5 V at the strobe:

$$C \ge \frac{12 \times 0.001}{0.5} = 0.024\ \text{F} = 24{,}000\ \mu\text{F}$$

**Output**

About 24,000 µF is needed if the capacitor alone supplies the whole pulse. In practice the supply contributes some current during the pulse, so a smaller value suffices. Account for capacitor ESR, which adds an immediate step of $I_p \times ESR$, and for inrush when the capacitor charges.

#### Ampacity and Thermal Limits

Conductors heat as $P_{loss} = I^2 R$. Allowable continuous current depends on insulation temperature rating, bundle size, ambient temperature, and airflow, so a conductor in a closed dress pack carries less than the free-air table value. Derating factors for bundled conductors and elevated ambient temperature come from the applicable wiring standard (for example IEC 60364-5-52, IEC 60204-1 Table of current-carrying capacity, or NFPA 79 and NEC tables). Verify the applicable table.

| Conductor (mm², stranded copper) | Typical Rated Continuous Current, Free Air Reference (A)* |
| --- | --- |
| 0.25 | About 3–4 |
| 0.5 | About 6–8 |
| 0.75 | About 9–10 |
| 1.0 | About 11–13 |
| 1.5 | About 15–17 |
| 2.5 | About 21–24 |

*Representative figures only. Bundled, enclosed, and warm-environment conductors must be derated. Use the cable manufacturer's rating and the governing wiring standard.

### Inductive Loads and Transient Suppression

#### Turn-Off Spike

An inductive load stores energy $E = \tfrac{1}{2}LI^2$. When its switch opens, the current cannot change instantly, and the voltage across the inductor rises:

$$v_L = L\,\frac{di}{dt}$$

Without a path for current, voltage rises until something breaks down, such as the switch contacts, a transistor output, or the insulation. Spikes of hundreds of volts can occur from a 24 V coil.

#### Suppression Methods

| Method | Circuit | Effect | Trade-off |
| --- | --- | --- | --- |
| Flyback (freewheel) diode | Diode across the coil, cathode to positive | Clamps spike to about one diode drop above supply | Slows release (current decays slowly), which delays valve drop-out and brake engagement |
| Diode with series Zener | Zener in series with the diode | Faster decay, clamped to the Zener voltage | Higher clamp voltage, power rating needed |
| RC snubber | Resistor and capacitor in series across the coil or contact | Works on AC and DC, limits dv/dt | Capacitor and resistor sizing, leakage current in AC |
| Varistor (MOV) | Across the coil | Clamps to a defined voltage, works on AC and DC | Ages with repeated surges, adds leakage |
| TVS diode | Across the coil, bidirectional or unidirectional | Fast, precise clamp | Cost, power rating |
| Active or built-in suppression | Driver IC or valve connector with built-in suppression | No external parts | Check the datasheet for the drop-out time |

Place the suppressor **at the coil**, not at the controller end of the cable. A suppressor at the controller end leaves the long cable carrying the spike and radiating it.

**Example (flyback diode and release time)**

A valve coil has $L = 0.3\ \text{H}$ and $R = 60\ \Omega$ (24 V, 0.4 A holding current). With a flyback diode, the current decays through the coil resistance:

$$i(t) = I_0\,e^{-t/\tau}, \qquad \tau = \frac{L}{R} = \frac{0.3}{60} = 5\ \text{ms}$$

If the valve releases at about 20% of holding current:

$$t = -\tau \ln(0.2) = 5\times10^{-3} \times 1.609 = 8.0\ \text{ms}$$

**Output**

The diode delays release by roughly 8 ms beyond the switching instant. With a diode and 24 V Zener in series (total clamp about 48 V), the decay is faster. Check the actual release current from the valve datasheet. For fast-cycling valves or safety-related brakes, the extra delay affects response time and must be included in timing and stopping-distance calculations.

#### Inrush and Coil Behavior

An energized solenoid coil draws current limited by $R$ and the rising inductance as the plunger closes. DC solenoids draw steady current set by $V/R$. AC solenoids draw high inrush until the plunger seats, and can burn out if the plunger jams. Peak-and-hold drivers apply high voltage briefly, then reduce to a lower hold current to cut heat and power.

### Power Supplies and Power Conversion

#### 24 V DC Supply Selection

| Parameter | Consideration |
| --- | --- |
| Output voltage tolerance | Typically ±1–2% for regulated switched-mode supplies. Adjustable range lets you compensate for cable drop |
| Output current and peak capability | Many supplies offer a boost of 150% or more for short periods. Verify the duration and conditions in the datasheet |
| Efficiency | Typically 88–95% for modern units. Heat dissipation matters in sealed cabinets |
| Hold-up time | Time the output stays in regulation after input loss, commonly 10–30 ms or more. Rides through brief mains dips |
| Ripple and noise | Output ripple, in mV peak to peak, affects sensitive analog circuits |
| Input range | Wide input range tolerates sag and different regions |
| Protection | Short-circuit, overload, overvoltage, and thermal protection. Hiccup mode versus constant current limiting affects restart with capacitive loads |
| Redundancy | Diode or redundancy modules for critical functions |
| Output isolation class | SELV or PELV for touch safety |
| Derating | Output capacity reduces at higher ambient temperature |

#### Protective Extra-Low Voltage

Supplies for control circuits are specified as **SELV** (safety extra-low voltage) or **PELV** (protective extra-low voltage), which limit voltage under fault conditions and keep the output isolated from mains hazards. Typical DC limits for dry locations are 60 V DC (some standards specify 120 V ripple-free DC for specified conditions). Use a certified supply and follow the applicable machinery electrical standard (IEC 60204-1, NFPA 79). Verify the allowed limits for the location and equipment class.

#### Selective Protection with Electronic Circuit Breakers

Electronic circuit breakers and current-limiting modules provide fast, selective shutdown of a single branch without collapsing the whole 24 V supply. They suit tools because a short in a tool cable should trip its branch while the controller and safety circuit stay powered.

| Device | Behavior | Notes |
| --- | --- | --- |
| Thermal-magnetic breaker (DC-rated) | Trips on overload or short circuit | Trip current at 24 V from a switched-mode supply may be too low for the magnetic element, because the supply limits current before the breaker trips |
| Electronic breaker | Current limit, adjustable trip, remote reset | Fast and selective, suits SMPS supplies |
| Fuse (DC-rated) | One-time protection | Verify DC voltage rating and breaking capacity |
| PTC resettable fuse | Resistance rises with temperature | Small loads only. Slow, and the trip current drifts with temperature |

A switched-mode supply limits its output current to typically 1.1–1.5 times its rating. A long, thin cable can have enough resistance that a short at the far end draws less current than the breaker needs to trip, so the short persists. Check that the prospective short-circuit current at the far end exceeds the breaker trip threshold.

**Example**

A 24 V supply is limited to 10 A. A short at the end of 10 m of 0.5 mm² cable has loop resistance:

$$R_{loop} = 2 \times \frac{1.72\times10^{-8} \times 10}{0.5\times10^{-6}} = 0.688\ \Omega$$



$$I_{short} = \frac{24}{0.688} = 34.9\ \text{A (limited by the supply to 10 A)}$$

If the cable were 30 m (3× longer, $R_{loop} = 2.06\ \Omega$), the short-circuit current would be $24/2.06 = 11.6\ \text{A}$, still limited to about 10 A by the supply.

**Output**

The supply limits current to about 10 A in both cases. A protective device rated for 6 A trips, while a 16 A magnetic breaker would not. For small cables, the conductor's thermal limit is the real constraint: a 0.5 mm² conductor at 10 A for long periods overheats, so a fuse or electronic breaker matched to the conductor (for example 4–6 A) is needed.

### Power Quality Phenomena

#### Disturbance Categories

| Phenomenon | Description | Typical Cause | Effect on Tools |
| --- | --- | --- | --- |
| Voltage sag (dip) | Short drop in RMS voltage (0.5 cycle to a few seconds) | Motor starts, faults on the grid, large load switching | Controller reset, contactor drop-out, drive undervoltage trip |
| Voltage swell | Short rise in RMS voltage | Load shedding, switching capacitor banks | Stress on supplies and electronics |
| Interruption | Voltage near zero | Grid fault, breaker operation | Loss of control, brake and valve default states |
| Undervoltage / overvoltage | Sustained deviation | Heavy loading, tap settings | Heating, malfunction, nuisance trips |
| Transient (surge) | Microsecond to millisecond spike, kV scale | Lightning, switching, inductive loads | Insulation and semiconductor damage |
| Harmonics | Voltage or current components at multiples of line frequency | Rectifiers, VFDs, switched-mode supplies | Heating of transformers and neutral conductors, distortion |
| Flicker | Repeated small voltage fluctuation | Arc furnaces, welders, cycling loads | Lighting flicker, vision lighting problems |
| Phase imbalance | Unequal voltages or angles in three-phase supply | Uneven single-phase loading | Motor heating, drive trips |
| Frequency deviation | Departure from 50 or 60 Hz | Generator or grid stress | Rarely a problem on grid supply, relevant on weak or generator supply |
| Electrical noise (EMI) | High-frequency interference, conducted and radiated | Drives, switching supplies, welding, relays | Sensor errors, communication faults |
| Ground potential differences | Voltage between ground points | Return currents in ground paths | Signal errors, communication loss, shock hazard |

#### Voltage Sag Ride-Through

Sag tolerance is described by voltage-tolerance curves (such as SEMI F47 for semiconductor equipment, or the ITIC/CBEMA curve for information technology equipment). SEMI F47 specifies, for example, that equipment should ride through a sag to 50% of nominal voltage for 200 ms, 70% for 0.5 s, and 80% for 1 s [Unverified: confirm exact values and applicability against the current edition of the standard].

Hold-up time of a 24 V supply is set by the energy in its input capacitor:

$$t_{hold} = \frac{C_{in}\,(V_1^2 - V_2^2)}{2\,P_{in}}$$

where $V_1$ is the capacitor voltage at the loss of input, $V_2$ is the minimum voltage at which the converter still regulates, and $P_{in}$ is input power.

**Example**

A supply has an input bulk capacitor of 470 µF at 325 V (rectified 230 V AC) and holds regulation down to 200 V, delivering 100 W output at 90% efficiency (input power 111 W).

$$t_{hold} = \frac{470\times10^{-6}\,(325^2 - 200^2)}{2 \times 111} = \frac{470\times10^{-6} \times 65{,}625}{222} = 0.139\ \text{s}$$

**Output**

Theoretical hold-up is about 139 ms at 100 W [Inference: real units have lower figures because of ripple, minimum-voltage assumptions, and derating, so the datasheet value governs]. Longer interruptions require a UPS, a DC UPS module with batteries or capacitors, or a buffer module on the 24 V side.

#### Harmonics

Nonlinear loads draw current at integer multiples of the line frequency. Total harmonic distortion of current:

$$THD_I = \frac{\sqrt{\sum_{h=2}^{\infty} I_h^2}}{I_1}\times 100\%$$

Single-phase switched-mode supplies draw peaky current rich in odd harmonics, and the triplen harmonics (3rd, 9th, 15th) add in the neutral of a three-phase four-wire system, so neutral current can approach or exceed phase current in cabinets full of single-phase supplies. Mitigation includes power-factor correction in supplies (standard in most modern units), line reactors on drives, and oversized neutral conductors. Limits for equipment emissions follow IEC 61000-3-2 and -3-12, and system-level limits follow IEEE 519 or local grid rules. Verify the applicable limits.

**Power factor** relates real and apparent power:

$$PF = \frac{P}{S} = \frac{P}{V_{rms}\,I_{rms}} = \frac{\cos\phi}{\sqrt{1 + THD_I^2}}$$

for a sinusoidal voltage, where $\phi$ is the displacement angle and $THD_I$ is expressed as a fraction.

**Example**

A drive has displacement factor 0.98 and current THD of 40% (0.40).

$$PF = \frac{0.98}{\sqrt{1 + 0.16}} = \frac{0.98}{1.077} = 0.91$$

**Output**

The true power factor is about 0.91, lower than the displacement factor alone suggests. A line reactor or active front end reduces THD and raises PF.

#### Transients and Surge Protection

Surge protective devices (SPDs) divert transient energy. Stages:

| Stage | Location | Typical Device |
| --- | --- | --- |
| Primary | Service entrance | Type 1 / Class I SPD |
| Secondary | Distribution panel | Type 2 / Class II SPD |
| Tertiary | Near sensitive equipment | Type 3 / Class III SPD, or plug-in protection |
| Signal and data lines | At cabinet entry | Data-line SPDs, TVS arrays |

Place SPDs with short, direct connections to the protected bus and the ground reference. Long leads add inductance and reduce clamping effectiveness, since $v = L\,di/dt$ across the lead appears in series with the clamp voltage. Use SPDs rated for the system voltage and available fault current.

### Grounding, Bonding, and Shielding

#### Concepts

- **Protective earth (PE)** connects exposed conductive parts to earth so fault current trips protective devices and touch voltage stays low. This is a safety function.
- **Functional earth / signal reference** gives noise currents a low-impedance path and sets a reference for electronics.
- **Equipotential bonding** keeps conductive parts at the same potential, so no dangerous voltage appears between them and noise currents do not flow in signal shields.
- **Shield termination** controls how cable shields reduce coupling. Low-frequency noise is typically best handled by single-point grounding, and high-frequency noise needs 360° termination at both ends with a low-impedance connection. Practice depends on frequency, cable length, and system layout, so follow the bus or drive manufacturer's guidance.

#### Ground Loops

A ground loop forms when two ground connections create a closed path, so stray currents flow through a signal reference or shield and induce error voltages. In a robot cell, the robot base, the tool, the conveyor, and the controller may all have separate ground paths with a potential difference between them.

$$V_{noise} = I_{loop}\,Z_{ground}$$

Mitigation:

- Equipotential bonding with heavy, short conductors between robot, tool, and fixture frames.
- Galvanic isolation (isolated sensors, digital isolators, fiber, or isolated fieldbus couplers) on long signal runs between different ground references.
- Differential signaling (RS-485, CAN, Ethernet, 4–20 mA loops) instead of single-ended analog.
- Avoid routing signal returns through the robot structure.

#### Tool-Specific Grounding Considerations

- The **tool changer** passes PE through its mechanical interface and contact pins. Contact resistance and paint or anodize layers can degrade the connection, so include a dedicated bonding strap or a verified conductive path.
- **Welding tools** can inject large currents through unintended paths such as the robot arm, bearings, and encoder cables. Provide a dedicated, low-impedance welding return and insulate the tool from the arm where the process requires it.
- **Insulation breaks** (isolating flanges) on the robot wrist protect arm bearings and electronics in welding and some spindle applications. Bridge them only with intended conductors.
- **Electrostatic discharge (ESD)** from plastic parts handling or vacuum cups can damage electronics. Use conductive or dissipative materials and grounding paths when handling sensitive parts.

### EMC: Noise Sources, Coupling, and Cable Practice

#### Coupling Mechanisms

| Mechanism | Path | Mitigation |
| --- | --- | --- |
| Conductive | Shared impedance (common ground or supply) | Separate return paths, star distribution, local decoupling |
| Capacitive (electric field) | Parasitic capacitance between conductors | Shielding, distance, lower dv/dt |
| Inductive (magnetic field) | Mutual inductance between loops | Twisted pairs, small loop area, distance, shielding for magnetic fields |
| Radiated | Antenna behavior of cables and traces | Shielded cable, filtering, ferrites, enclosure |

Induced voltage in a signal loop from a magnetic field changing at rate $dB/dt$:

$$v = A_{loop}\,\frac{dB}{dt}$$

so reducing loop area (twisting conductors, running supply and return together) cuts the coupling directly.

#### Cable and Layout Rules

| Rule | Reason |
| --- | --- |
| Separate power and signal cables, or use shielded cable where they must share a path | Reduces capacitive and inductive coupling |
| Cross power and signal cables at 90° | Minimizes mutual coupling |
| Twist supply and return, and run them together | Minimizes loop area |
| Use shielded, twisted-pair cable for encoders, analog signals, and fieldbus | Reduces noise pickup |
| Use shielded motor cable between the drive and a motor, and terminate the shield 360° at both ends | Reduces radiated emissions |
| Keep drive output cables short and away from signal cables | Fast dv/dt edges radiate |
| Use flexible, torsion-rated cable designed for continuous flexing in dress packs | Standard cable fatigues and develops intermittent faults |
| Add ferrites or common-mode chokes where specified | Attenuates common-mode noise |
| Filter at the entry of a cabinet or tool housing | Prevents noise from entering or leaving |
| Use differential, isolated interfaces for long runs | Rejects common-mode noise |

#### VFD and Servo Drive Effects

Drives switch at kilohertz rates with fast edges. Effects on a tool motor and cabling:

- **Common-mode voltage and bearing currents** can pit motor bearings, and shaft grounding rings or insulated bearings mitigate this.
- **Reflected-wave overvoltage** on long motor cables can exceed the motor insulation rating. Output filters or shorter cables help, and the effect is significant for long cables and fast-switching drives [Inference: threshold lengths depend on the drive and cable, so follow the drive manufacturer's data].
- **Conducted emissions** on the supply are reduced by an input EMC filter and line reactor.
- Use only the cable type and maximum length the drive manufacturer specifies.

#### Immunity and Emissions Standards

| Standard | Subject |
| --- | --- |
| IEC 61000-6-2 | Generic immunity, industrial environments |
| IEC 61000-6-4 | Generic emissions, industrial environments |
| IEC 61000-4-2 | Electrostatic discharge immunity test |
| IEC 61000-4-4 | Electrical fast transient / burst immunity |
| IEC 61000-4-5 | Surge immunity |
| IEC 61000-4-6 | Immunity to conducted disturbances from RF fields |
| IEC 61000-4-11 | Voltage dips, short interruptions, and variations immunity |
| IEC 61800-3 | EMC for adjustable speed electrical power drive systems |
| IEC 61000-3-2, -3-12 | Harmonic current emission limits |

Verify current editions and applicability, since test levels vary by equipment class.

### Tool-Changer Electrical Interface

Power and signal pass through a tool changer by pin contacts or modules.

| Concern | Detail |
| --- | --- |
| Contact resistance | Adds $I^2R$ loss and voltage drop, and rises with wear and contamination |
| Current rating | Rated per pin, derated in bundles, and limited by temperature rise |
| Mating cycles | Contact life is rated in cycles, so plan inspection and replacement |
| Arcing on hot-plug | Disconnecting a powered, inductive or capacitive load arcs and erodes contacts. Sequence power off before decoupling |
| Pin sequencing | Longer ground (PE) pins that mate first and break last protect people and electronics |
| Signal integrity | Contact bounce and noise on analog and fieldbus lines. Use dedicated shielded pins for high-speed buses |
| Contamination | Coolant, dust, and weld spatter foul contacts. Use sealed modules, covers, or purge air |
| Identification | Tool ID pins or RFID let the controller verify tool presence before enabling power |
| Interlock | Do not enable tool power until the lock sensors confirm a secure coupling |

**Example (voltage drop through contacts)**

A 24 V tool draws 8 A through one power pin pair with a contact resistance of 20 mΩ per contact (worn).

- Two contacts per conductor, two conductors (supply and return): total contact resistance $= 4 \times 0.020 = 0.080\ \Omega$
- $\Delta V = 8 \times 0.080 = 0.64\ \text{V}$
- Heat in the contacts: $P = 8^2 \times 0.080 = 5.1\ \text{W}$

**Output**

The contacts drop 0.64 V and dissipate about 5 W in a small module, which can overheat the pins. Paralleling several pins per conductor and monitoring contact temperature or voltage drop reduces risk.

### Safety-Related Electrical Functions

#### Safe States on Power Loss and E-Stop

Define the **safe state** for each load when power is removed:

| Load | Typical Safe State | Implementation |
| --- | --- | --- |
| Gripper (clamping) | Hold the part (fail-closed) or release (fail-open), per the risk assessment | Spring-closed grippers, locking mechanisms, normally-closed or normally-open valve |
| Vacuum cup | Hold vacuum on loss of supply where dropping is the hazard | Check valve, vacuum reservoir |
| Brake (motor) | Applied when de-energized (spring-applied, power-released) | Spring-applied brake |
| Spindle | Coast or controlled stop, per the risk assessment | Safe torque off, braking resistor |
| Valve | Defined default position | Single-solenoid spring return or double-solenoid with memory, chosen on safe-state analysis |
| Heater | Off | De-energize on loss of control |

#### Functional Safety Elements

- **Safe torque off (STO)** removes torque-producing power from a motor through a safety-rated circuit (IEC 61800-5-2).
- **Safe stop functions** (SS1, SS2, SLS, and others) are provided by safety-rated drives or controllers.
- **Safety-rated relays or controllers** monitor e-stop, guard, and enabling devices.
- **Dual-channel circuits** with cross-monitoring detect single faults.
- **Performance level (PL) and safety integrity level (SIL)** quantify the reliability of safety functions per ISO 13849-1 and IEC 62061. The required level comes from the risk assessment.
- **Diagnostic coverage and proof testing** keep the safety function working over its life.

Safety functions must not depend on a non-safety power supply or sensor. Power-quality events (sags, noise) must drive the system to a safe state rather than an undefined one, so use undervoltage monitoring on the safety circuit. Safety circuits fall under ISO 13849-1, IEC 62061, IEC 60204-1, and ISO 10218-1/-2. Verify current revisions and the requirements of the machine.

#### Electrical Hazards

- Determine the voltage class: SELV and PELV circuits (typically ≤ 60 V DC) limit shock risk. Mains-powered tools (230/400 V AC) need protective earth, insulation monitoring, and suitable disconnects.
- Provide a means of **isolation and lockout** (LOTO) for the tool supply, and verify de-energized state.
- Stored energy in capacitors (drives, supplies) remains after disconnect. Wait the discharge time stated by the manufacturer and verify zero voltage.
- **Residual-current devices (RCDs/GFCIs)** protect against earth-fault shock on AC circuits, and need a type matched to the load (drives and DC components can blind type AC devices).
- **Arc flash** hazards apply to higher-power distribution equipment, and follow NFPA 70E or local rules.
- Hot-swapping or connecting tool cables under power creates arcs and can damage electronics and injure people. Follow a defined sequence.

### Monitoring and Diagnostics

| Quantity | Sensor or Method | Use |
| --- | --- | --- |
| 24 V rail voltage at the tool | Analog input or intelligent power module | Detect drop, sag, and supply degradation |
| Branch current | Electronic breaker with current readout | Detect failing loads and short circuits, trend wear |
| Supply temperature | Thermistor or built-in sensor | Prevent thermal shutdown |
| Contact resistance or voltage drop across the tool changer | Four-wire measurement or monitored voltage | Predict contact failure |
| Ripple and noise | Oscilloscope during commissioning | Verify supply quality at the load |
| Power consumption | Energy meter | Efficiency, trend, and sizing check |
| Insulation resistance | Insulation tester (offline) | Detect cable and motor insulation degradation |
| Fieldbus error counters | Bus diagnostics | Early sign of noise and connector faults |
| Event logging | Controller log | Correlate faults with sags and trips |

Measure at the **load**, under worst-case dynamic conditions, with the oscilloscope probe grounded using a short ground spring to avoid adding noise to the measurement.

### Design Workflow

```mermaid
flowchart TD
    A["List all tool loads: voltage, average and peak current, duty"] --> B["Choose supply voltage and architecture"]
    B --> C["Size conductors for ampacity and voltage drop at peak current"]
    C --> D{"Drop and heating acceptable?"}
    D -- No --> E["Increase conductor size, raise voltage, or convert at the tool"]
    E --> C
    D -- Yes --> F["Select supply: tolerance, peak capability, hold-up time"]
    F --> G["Add protection: electronic breakers, fuses sized to the conductor"]
    G --> H["Suppress inductive loads at the coil"]
    H --> I["Plan grounding, bonding, shielding, and cable separation"]
    I --> J["Design tool-changer interface: contacts, sequencing, interlocks"]
    J --> K["Define safe states and safety functions"]
    K --> L["Measure at the load: voltage, ripple, transients, noise"]
    L --> M["Document, monitor, and schedule maintenance"]
```

### Power Path to the Tool

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 340" width="880" height="340" role="img" aria-labelledby="svgE1">
<title id="svgE1">Electrical Supply Path to the Tool (svg_diagram)</title>
<rect x="0" y="0" width="880" height="340" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Electrical Supply Path to the Tool (svg_diagram)</text>
<rect x="15" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="62" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Mains +</text>
<text x="62" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">SPD</text>
<rect x="130" y="70" width="95" height="60" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="177" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">EMC filter</text>
<text x="177" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">+ reactor</text>
<rect x="245" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="292" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">24 V PELV</text>
<text x="292" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">supply</text>
<rect x="360" y="70" width="95" height="60" rx="6" fill="#fdecea" stroke="#b03a2e" stroke-width="2" />
<text x="407" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Electronic</text>
<text x="407" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">breaker</text>
<rect x="475" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="522" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Dress pack</text>
<text x="522" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">cable</text>
<rect x="590" y="70" width="95" height="60" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="637" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tool changer</text>
<text x="637" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">contacts</text>
<rect x="705" y="70" width="95" height="60" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="752" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Local caps +</text>
<text x="752" y="113" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">loads</text>
<line x1="110" y1="100" x2="128" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<line x1="225" y1="100" x2="243" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<line x1="340" y1="100" x2="358" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<line x1="455" y1="100" x2="473" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<line x1="570" y1="100" x2="588" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<line x1="685" y1="100" x2="703" y2="100" stroke="#1a4d8f" stroke-width="2" marker-end="url(#ae)" />
<text x="62" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Surge diverted</text>
<text x="177" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Noise and</text>
<text x="177" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">harmonics</text>
<text x="292" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Hold-up time,</text>
<text x="292" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">regulation</text>
<text x="407" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Selective trip</text>
<text x="522" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Voltage drop,</text>
<text x="522" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">flex life</text>
<text x="637" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Contact R,</text>
<text x="637" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">PE first</text>
<text x="752" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Pulse supply,</text>
<text x="752" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">suppress coils</text>
<rect x="40" y="200" width="760" height="40" rx="6" fill="#f5f5f5" stroke="#999999" stroke-width="1" />
<text x="420" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Equipotential bonding and PE run alongside the whole path (svg_diagram)</text>
<text x="440" y="285" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Measure voltage and noise at the load under worst-case dynamic conditions.</text>
</svg>

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Tool resets or controller faults during motion | Voltage sag from peak current, cable drop, supply current limit | Measure voltage at the load under peak. Upsize cable, add local capacitance, raise supply voltage or convert at the tool |
| Intermittent sensor or bus errors | Noise coupling, poor shield termination, ground loop | Re-terminate shields 360°, separate cables, check bonding, add isolation |
| Valve or brake slow to release | Flyback diode delaying decay | Use Zener or TVS in series, confirm release time in the datasheet |
| Output driver or relay contact failure | Unsuppressed inductive spike, inrush onto capacitive load | Add suppression at the coil, add inrush limiting |
| Supply trips on a short that never clears the breaker | Prospective short-circuit current too low at the far end | Use electronic breaker with adjustable trip, shorten cable, increase conductor size |
| Cable fails after months of motion | Non-flex-rated cable, twist, small bend radius | Use torsion-rated flex cable, add strain relief, increase radius |
| Tool-changer contacts overheat or pit | Hot-plugging, high contact resistance, contamination | Sequence power off before decoupling, clean or replace pins, parallel pins |
| Drive trips on overvoltage or undervoltage | Sag, swell, or regenerative energy | Check supply quality, add braking resistor or regeneration, add reactor |
| Motor bearing damage | Common-mode bearing currents | Insulated bearings or shaft grounding ring, shielded cable, correct grounding |
| Nuisance RCD trips | Leakage current from EMC filters and drives | Use an RCD type and rating suited to drives, split the circuits |
| Vision lighting flicker or image noise | Strobe peak sagging supply, ground noise | Local capacitance, dedicated supply, separate grounds |
| Welder interference or damage to electronics | Weld current through unintended paths, EMI | Dedicated weld return, isolation of the tool, filtering, shielded cable |
| Overheating enclosure or supply | High ambient, insufficient derating, blocked airflow | Derate, add ventilation, relocate |
| Neutral overheating | Triplen harmonics from many single-phase supplies | Oversize or add neutral, use harmonic mitigation |
| Brownout of safety circuit | Shared non-safety supply, no undervoltage monitoring | Safety-rated monitoring, dedicated supply, defined safe state |

Behavior varies with component design, installation, and environment, so treat the table as a diagnostic starting point.

### Commissioning Checklist

1. Verify supply voltage, polarity, and PE continuity before connecting loads.
2. Confirm protection ratings against conductor ampacity and the available fault current.
3. Measure voltage at the tool under idle, typical, and worst-case peak load. Record minimum voltage and ripple.
4. Check suppression is fitted at every inductive load, and verify release times where timing matters.
5. Check shield terminations, cable separation, and equipotential bonding.
6. Check tool-changer contact condition, mating sequence, and interlock between lock sensors and power enable.
7. Verify safe-state behavior on e-stop, power loss, brownout, and tool disconnect.
8. Test fieldbus error counters under motion and with drives running.
9. Run a worst-case duty cycle and monitor temperature of cables, contacts, and supplies.
10. Record settings, measured values, and dates, and set inspection intervals.

### Maintenance

| Item | Typical Practice |
| --- | --- |
| Dress-pack cable | Inspect for jacket wear, kinks, and broken shield. Replace on a cycle-count or time basis, since flex life is finite |
| Connectors | Check for corrosion, bent pins, and tightness. Re-seat, clean, and replace as needed |
| Tool-changer contacts | Inspect and clean at a defined cycle count, and replace on wear or high resistance |
| Supply units | Check fans, ambient temperature, and output voltage. Replace electrolytic-capacitor units before end of rated life |
| Surge protectors | Check status indicators and replace after surge events |
| Grounding and bonding | Test continuity periodically and after maintenance |
| Insulation | Periodic insulation tests on motor and cable |
| Shield terminations | Verify after any cable work |
| Records | Keep measured voltages, current baselines, and incident logs to trend degradation |

### Applicable Standards

Verify current revisions and applicability.

| Standard | Subject |
| --- | --- |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines |
| IEC 60364 series / NEC (NFPA 70) | Low-voltage electrical installations and wiring |
| ISO 10218-1, -2 | Industrial robot safety |
| ISO 13849-1 / IEC 62061 | Safety-related control systems |
| IEC 61800-5-2 | Safe torque off and safe drive functions |
| IEC 61000 series | Electromagnetic compatibility (immunity, emissions, harmonics, dips) |
| IEC 61800-3 | EMC for adjustable speed drives |
| IEC 61140 | Protection against electric shock |
| IEC 60529 | IP ingress protection ratings |
| SEMI F47 | Voltage sag immunity (semiconductor equipment context) |
| IEEE 519 | Harmonic control in power systems |
| IEC 61643 series | Surge protective devices |
| IEC 60079 series / ATEX | Equipment for explosive atmospheres |

### Related Topics

- Tool changers and utility pass-through modules
- Dress pack design and cable-carrier routing
- Electric grippers: drives, motors, and control
- Fieldbus and IO-Link for tooling
- Functional safety for end-of-arm tooling
- Grounding and EMC in robotic welding cells
- Solenoid valve selection and drive electronics
- Energy monitoring and condition-based maintenance of tooling
- Servo and spindle drive integration on robot tools
- Battery, supercapacitor, and wireless power for mobile tooling

**Conclusion**

Electrical supply to a tool is a design problem of conductor drop, peak current, protection, noise, and safe behavior. Size conductors and supply for the peak current at the load, not the average, and distribute at higher voltage with local conversion where drop is limiting. Suppress inductive spikes at the coil, protect branches so a short trips the right device within the conductor's thermal limit, and control noise through separation, shielding, bonding, and filtering. Treat the tool-changer interface as a wear item with defined mating sequences and interlocks. Define safe states for loss of power and sags, and verify all of it by measuring voltage, ripple, and noise at the load under worst-case dynamic conditions.