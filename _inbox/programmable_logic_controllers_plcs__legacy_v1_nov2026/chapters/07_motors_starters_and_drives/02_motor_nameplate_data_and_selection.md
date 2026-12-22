## Motor Nameplate Data and Selection


The motor nameplate is a permanent plate attached to the motor frame that records the manufacturer's rated operating conditions and identifying information. It is the primary reference for selecting and sizing the supply conductors, short-circuit protection, starter or drive, and overload protection, and for configuring a variable frequency drive (VFD) or soft starter. Motor selection is the complementary process of choosing a motor whose rated characteristics (power, speed, torque, duty, enclosure, efficiency, and construction) match the load and environment. For PLC practitioners, nameplate data feed directly into overload settings, drive parameters, scaling of motor current and speed signals, and diagnostics. This reference covers nameplate fields under both NEMA (North American) and IEC conventions, how to interpret and use each field, and a structured method for selecting a motor.

**Key Points**

- The nameplate records rated values, not measured or maximum values. Always read it from the actual motor, because replacement or rewound motors may differ from drawings and spare-parts lists.
- Full-load current (FLA, rated current) on the nameplate, not the horsepower or kilowatt rating, is the basis for overload relay and drive settings. Conductor and short-circuit protection sizing in North America typically uses code tables rather than nameplate current alone.
- A motor wired for the wrong voltage or connection can overheat or be damaged. Dual-voltage motors must be connected exactly as the nameplate diagram shows.
- Service factor, insulation class, ambient temperature, altitude, and duty type define how much thermal margin exists and under what conditions the rating applies.
- NEMA and IEC nameplates use different conventions, and some quantities (for example, efficiency test methods and frame sizes) are not directly comparable. Verify against the applicable standard.
- Selection requires matching the load's torque-speed demand, duty cycle, starting method, supply, environment, and efficiency requirements, then verifying thermal and starting performance.

### Purpose of the Nameplate

A nameplate serves several uses across the motor's life:

| Use | How the Nameplate Supports It |
| --- | --- |
| Installation | Confirms supply voltage, frequency, phase, and connection |
| Protection setup | Provides full-load current and service factor for overload relays |
| Starter and drive selection | Provides power, voltage, current, and code letter or design letter |
| Maintenance | Provides bearing, frame, and lubrication details and model identification |
| Replacement | Provides frame size, mounting, shaft, and ratings for like-for-like substitution |
| Compliance | Records efficiency class, enclosure, hazardous-area markings, and certifications |
| Troubleshooting | Provides rated speed and current to compare with measured values |

### Nameplate Fields

#### Identification Fields

| Field | Meaning | Notes |
| --- | --- | --- |
| Manufacturer and model/type | Maker and product designation | Used to obtain drawings and datasheets |
| Serial number | Unique unit identification | Needed for warranty and parts lookup |
| Catalog or specification number | Ordering code | May encode options |
| Date of manufacture | Year or date code | Informs age and insulation life expectations |
| Country of origin and certifications | Marks such as UL, CSA, CE, UKCA, ATEX, or IECEx | Indicate compliance, not suitability for a given application |

#### Electrical Rating Fields

| Field | Typical Abbreviations | Meaning | Use |
| --- | --- | --- | --- |
| Rated output power | HP (NEMA), kW (IEC) | Mechanical shaft output at rated conditions | Sizing of starter, drive, and load matching |
| Rated voltage | V, VOLTS | Line-to-line voltage for which the winding is designed (may list multiple voltages) | Selecting supply and connection |
| Rated current | A, AMPS, FLA, FLC, In | Line current at rated voltage, frequency, and output | Overload relay and drive current setting |
| Rated frequency | Hz | Supply frequency for the rating | VFD base frequency |
| Phases | PH, 3~ | Number of supply phases | Starter selection |
| Rated speed | RPM, min⁻¹ | Full-load shaft speed | Slip calculation and drive setup |
| Power factor | PF, cos φ | Ratio of real to apparent power at rated load | Supply and capacitor design |
| Efficiency | EFF, η, IE class, NEMA nominal efficiency | Output power divided by input power at rated load | Energy evaluation |
| Locked-rotor code letter | KVA CODE | Letter classifying locked-rotor kVA per horsepower (NEMA) | Estimating starting inrush |
| NEMA design letter | DESIGN A, B, C, D | Starting torque and current class | Load matching |
| Service factor | SF | Permissible continuous overload multiplier | Overload relay adjustment |
| Duty | DUTY, S1 to S10 | Continuous or intermittent rating | Verifying suitability for cycling loads |

#### Thermal and Mechanical Fields

| Field | Meaning | Notes |
| --- | --- | --- |
| Insulation class | Winding insulation thermal class (for example B, F, H) | Sets the maximum permitted winding temperature |
| Ambient temperature | Rated ambient (commonly 40 °C) | Rating assumes operation at or below this value |
| Temperature rise | Rated rise over ambient | Often stated with insulation class |
| Altitude | Rated altitude (commonly 1000 m or 3300 ft) | Rating decreases above this altitude due to reduced cooling |
| Enclosure | ODP, TEFC, TENV, TEAO, WPI, XP; IP code (for example IP55) | Protection against ingress and cooling method |
| Frame size | NEMA frame (for example 256T) or IEC frame (for example 160M) | Mounting dimensions and shaft height |
| Mounting and shaft | Foot, flange, shaft dimensions | Mechanical compatibility |
| Bearings | Drive-end and non-drive-end bearing types | Maintenance and lubrication |
| Weight | Motor mass | Handling and mounting |
| Cooling method | IC code (IEC) such as IC411 | Defines how the motor is cooled |
| Rotation | CW, CCW, or reversible | Mechanical or fan direction limits |
| Thermal protection | Thermistor, thermostat, or RTD notation | Embedded winding protection |

### Interpreting Key Fields

#### Rated Power

Rated output power is mechanical power at the shaft, not electrical input power. Electrical input is higher by the losses:

$$P_{in} = \frac{P_{out}}{\eta}$$

Conversion between units:

$$1\ \text{HP} \approx 0.746\ \text{kW}$$

Note that in some regions the mechanical horsepower and the metric horsepower differ slightly. The nameplate kW value is the reference for IEC motors.

#### Rated Voltage and Voltage Tolerance

A nameplate may list one voltage (for example, 460 V), two voltages (for example, 230/460 V), or voltages for different connections (for example, Δ 400 V / Y 690 V). Standards allow operation within a tolerance of the rated voltage, but performance (current, temperature, torque) varies with deviations. IEC 60034-1 defines zone A and zone B tolerance concepts, and NEMA MG 1 states a plus or minus 10% voltage tolerance for rated frequency operation. [Inference] The specific allowable deviations, and the resulting performance, depend on the standard edition and the motor design, so verify against the applicable standard and the manufacturer's data.

Nameplate voltage is often a nominal motor value (for example, 460 V), while the supply nominal voltage may be different (for example, 480 V). Motors rated 460 V are commonly applied on nominal 480 V systems under North American practice, which accounts for system voltage drop. Confirm against the applicable standard and local practice.

#### Rated Current

Nameplate current is the line current at rated voltage, frequency, and output. For a three-phase motor, current is related to power by:

$$I = \frac{P_{out}}{\sqrt{3}\, V_L\, \eta\, \cos\varphi}$$

where $P_{out}$ is in watts, $V_L$ is line-to-line voltage, $\eta$ is efficiency as a fraction, and $\cos\varphi$ is power factor.

**Example**

A 15 kW, 400 V, 50 Hz motor has an efficiency of 0.92 and a power factor of 0.85:

$$I = \frac{15000}{\sqrt{3} \times 400 \times 0.92 \times 0.85} = \frac{15000}{541.8} \approx 27.7\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Computed rated current | About 27.7 A |
| Nameplate value (if listed) | Use the nameplate value, which is authoritative |

The computed value is an estimate for checking. The measured nameplate value takes precedence because it reflects the actual design.

Dual-voltage motors draw proportionally less current at the higher voltage:

$$I_{high} = I_{low}\cdot\frac{V_{low}}{V_{high}}$$

A motor rated 40 A at 230 V draws about 20 A at 460 V.

#### Rated Speed and Slip

Rated speed is the full-load shaft speed. Synchronous speed follows from frequency and pole count:

$$N_s = \frac{120\, f}{P}$$

Slip at rated load is:

$$s = \frac{N_s - N_r}{N_s}$$

**Example**

A 4-pole, 60 Hz motor with a nameplate speed of 1770 rpm:

$$N_s = 1800\ \text{rpm} \qquad s = \frac{1800 - 1770}{1800} = 0.0167 \approx 1.7\%$$

The nameplate speed identifies the pole count: 1770 rpm at 60 Hz implies a 4-pole motor, while 3550 rpm implies 2 poles, and 1170 rpm implies 6 poles.

| Nameplate Speed (60 Hz) | Poles | Synchronous Speed |
| --- | --- | --- |
| About 3500 to 3560 rpm | 2 | 3600 rpm |
| About 1750 to 1785 rpm | 4 | 1800 rpm |
| About 1150 to 1190 rpm | 6 | 1200 rpm |
| About 850 to 890 rpm | 8 | 900 rpm |

[Inference] Typical rated speeds vary with motor size, design, and efficiency class. Use the nameplate value.

#### Rated Torque

Rated shaft torque follows from power and speed:

$$T\ (\text{N·m}) = \frac{9549\, P\ (\text{kW})}{N\ (\text{rpm})}$$

**Example**

A 15 kW motor at 1470 rpm:

$$T = \frac{9549 \times 15}{1470} = 97.4\ \text{N·m}$$

Torque matters for load matching and drive selection, because a drive and motor are limited by torque as well as by power.

#### Service Factor

Service factor multiplies the rated power to give the permissible continuous load under rated voltage, frequency, and ambient conditions:

$$P_{max,cont} = SF \times P_{rated}$$

A motor with a service factor of 1.15 may run continuously at 115% of rated power, but operation in the service-factor region reduces insulation life, raises temperature, and typically reduces efficiency and power factor. A service factor of 1.0 means no overload margin. Service factor often does not apply on VFD supply, and many manufacturers give reduced or no service factor for inverter operation. [Inference] The treatment varies by manufacturer, so consult the motor datasheet.

#### Locked-Rotor kVA Code Letter

The NEMA code letter classifies locked-rotor apparent power per horsepower:

| Code Letter | kVA per HP (approximate range) |
| --- | --- |
| A | 0 to 3.14 |
| B | 3.15 to 3.54 |
| C | 3.55 to 3.99 |
| D | 4.0 to 4.49 |
| E | 4.5 to 4.99 |
| F | 5.0 to 5.59 |
| G | 5.6 to 6.29 |
| H | 6.3 to 7.09 |
| J | 7.1 to 7.99 |
| K | 8.0 to 8.99 |
| L | 9.0 to 9.99 |
| M | 10.0 to 11.19 |

Verify the ranges against the current NEMA MG 1 edition. Locked-rotor current is estimated from the code letter for a three-phase motor:

$$I_{LR} = \frac{1000 \times kVA_{/HP} \times HP}{\sqrt{3}\, V_L}$$

**Example**

A 25 HP, 460 V motor with code letter G (use the midpoint of the 5.6 to 6.29 range, about 5.95 kVA/HP):

$$I_{LR} \approx \frac{1000 \times 5.95 \times 25}{\sqrt{3} \times 460} = \frac{148750}{796.7} \approx 187\ \text{A}$$

This is an estimate for upper-bound inrush. The actual value is on the manufacturer's data sheet.

IEC nameplates may instead give the ratio $I_{LR}/I_N$ (locked-rotor current to rated current) directly, often in the range of about 5 to 8 times, depending on design and efficiency class.

#### NEMA Design Letter and IEC Design

NEMA design letters (A, B, C, D) describe the starting torque, locked-rotor current, and slip characteristics. Design B is the general-purpose standard. IEC 60034-12 defines starting design categories such as N and H. Verify the details in the current standards.

| NEMA Design | Starting Torque | Starting Current | Typical Slip | Typical Loads |
| --- | --- | --- | --- | --- |
| A | Normal | Higher | Low | Fans, pumps, machine tools |
| B | Normal | Lower than A | Low | General purpose |
| C | High | Lower | Moderate | Loaded conveyors, compressors |
| D | Very high | Low | High | High-inertia loads, punch presses |

[Inference] The qualitative comparison is typical. Obtain exact values from the motor manufacturer.

#### Efficiency Classes

Efficiency is stated as a nominal value, a minimum value, or an IE class (IEC 60034-30-1: IE1 standard, IE2 high, IE3 premium, IE4 super premium). North American practice uses NEMA Premium and regulated minimum efficiency. Efficiency test methods differ between standards (for example IEEE 112 versus IEC 60034-2-1), so values from different standards are not strictly comparable. Minimum efficiency regulations vary by region and change over time, so verify the current rules for the installation location.

#### Insulation Class and Temperature Rise

| Insulation Class | Typical Maximum Winding Temperature |
| --- | --- |
| A | 105 °C |
| B | 130 °C |
| F | 155 °C |
| H | 180 °C |

A common design practice is to use a motor with a higher insulation class than the temperature rise requires, giving thermal margin. For example, many motors are rated for class B temperature rise with class F insulation. Verify exact values against the applicable standard (IEC 60085, IEC 60034-1, NEMA MG 1).

A widely cited rule of thumb is that insulation life roughly halves for each 10 °C of additional winding temperature. [Inference] This rule is approximate, and actual life depends on the insulation system and operating conditions.

#### Ambient Temperature and Altitude

The rating assumes a maximum ambient (commonly 40 °C) and maximum altitude (commonly 1000 m). Above these limits, cooling is reduced, so the motor must be derated or a larger frame selected. [Inference] Derating factors depend on the standard and manufacturer, so consult their derating tables.

#### Enclosure and IP Rating

| Enclosure | Description | Typical Use |
| --- | --- | --- |
| ODP (open drip-proof) | Ventilated, protected against dripping liquids | Clean, dry indoor locations |
| WPI / WPII | Weather-protected | Outdoor, protected from direct weather |
| TEFC (totally enclosed fan-cooled) | Sealed frame with external shaft-mounted fan | Dusty, damp, or outdoor environments |
| TENV (totally enclosed non-ventilated) | Sealed, no external fan | Small motors, low-heat applications |
| TEAO (totally enclosed air-over) | Sealed, cooled by airflow from driven equipment | Fan applications |
| XP (explosion-proof) | Built to contain internal ignition | Hazardous (classified) locations |

IEC IP codes describe ingress protection. For example, IP55 denotes protection against dust ingress (limited) and water jets, and IP65 provides dust-tight protection. Hazardous-area suitability is shown by separate certifications (for example, ATEX, IECEx, or NEC class/division markings), not by the enclosure type alone.

#### Duty Type

| Duty | Description |
| --- | --- |
| S1 | Continuous running at constant load |
| S2 | Short-time duty followed by rest |
| S3 | Intermittent periodic duty |
| S4 | Intermittent with starting effects |
| S5 to S10 | Intermittent with braking or variable loads and speeds |

A motor rated S1 may be unsuitable for cyclic or frequent-start applications unless verified. Frequent starting raises temperature due to high inrush current and acceleration losses.

#### Frame Size

The frame designation encodes mounting dimensions. In NEMA frames, digits give shaft height in units of one-quarter inch (for example, frame 256 has shaft height 256/16 = 16 in/... verify by the NEMA table), and letters provide further construction details, such as T for the standardized T-frame. IEC frames state shaft height in millimetres (for example, 160 is 160 mm) with letters for body length (S, M, L). Consult NEMA MG 1 and IEC 60072 for the dimension tables.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-label="Annotated motor nameplate layout (svg_diagram)">
<title>Annotated Motor Nameplate Layout (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Annotated Motor Nameplate Layout (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="40" y="50" width="420" height="340" rx="10" />
<line x1="40" y1="90" x2="460" y2="90" />
<line x1="40" y1="130" x2="460" y2="130" />
<line x1="40" y1="170" x2="460" y2="170" />
<line x1="40" y1="210" x2="460" y2="210" />
<line x1="40" y1="250" x2="460" y2="250" />
<line x1="40" y1="290" x2="460" y2="290" />
<line x1="40" y1="330" x2="460" y2="330" />
<line x1="250" y1="90" x2="250" y2="330" />
<line x1="460" y1="110" x2="500" y2="110" />
<line x1="460" y1="150" x2="500" y2="150" />
<line x1="460" y1="190" x2="500" y2="190" />
<line x1="460" y1="230" x2="500" y2="230" />
<line x1="460" y1="270" x2="500" y2="270" />
<line x1="460" y1="310" x2="500" y2="310" />
<line x1="460" y1="360" x2="500" y2="360" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12">
<text x="250" y="75" text-anchor="middle" font-weight="bold">EXAMPLE MOTOR CO. (illustrative)</text>
<text x="55" y="115">3 PH 25 HP</text>
<text x="265" y="115">460 V 31.0 A</text>
<text x="55" y="155">60 Hz 1770 RPM</text>
<text x="265" y="155">SF 1.15 DESIGN B</text>
<text x="55" y="195">CODE G INS CL F</text>
<text x="265" y="195">40 C AMB DUTY CONT</text>
<text x="55" y="235">FRAME 284T TEFC</text>
<text x="265" y="235">EFF 93.6% PF 0.84</text>
<text x="55" y="275">DE BRG NDE BRG</text>
<text x="265" y="275">SER NO DATE CODE</text>
<text x="55" y="315">WIRING DIAGRAM 230/460 V</text>
<text x="265" y="315">THERMAL PROTECTION</text>
<text x="55" y="360">Values are illustrative only, not from a real product.</text>
<text x="510" y="114">Power, voltage, and current</text>
<text x="510" y="154">Frequency, speed, service factor</text>
<text x="510" y="194">Code letter, insulation, ambient</text>
<text x="510" y="234">Frame, enclosure, efficiency</text>
<text x="510" y="274">Bearings, serial, date</text>
<text x="510" y="314">Connection and protection details</text>
<text x="510" y="364">Fields vary by manufacturer and standard</text>
</g>
</svg>

### Connection Diagrams

#### Dual-Voltage Wye and Delta Connections

Motors with nine leads (T1 to T9) allow wye or delta connection with series or parallel winding groups. The nameplate shows which leads to connect for each supply voltage. In both voltage connections, each winding group sees the same voltage, so performance is the same.

| Supply Voltage | Winding Group Connection | Line Current |
| --- | --- | --- |
| Lower voltage (for example 230 V) | Parallel | Higher |
| Higher voltage (for example 460 V) | Series | Lower (half of low-voltage value) |

Motors with six leads can be wired for two voltages in a delta/star scheme. A motor labeled Δ 400 V / Y 690 V runs in delta on a 400 V line. Using that motor for star-delta starting on a 400 V supply is possible, because the delta rating matches the line voltage. Using it on a 690 V line requires direct wye connection and does not allow star-delta starting.

Always follow the nameplate wiring diagram. Connecting a motor for the wrong voltage can cause overheating, nuisance trips, or winding damage. Lock out and verify absence of voltage before opening the terminal box.

```mermaid
flowchart TD
    A["Read nameplate voltage and connection diagram"] --> B{"Supply voltage matches a listed voltage?"}
    B -- "No" --> C["Do not connect: select a different motor or supply"]
    B -- "Yes" --> D{"Dual-voltage or six-lead motor?"}
    D -- "No" --> E["Connect as single-voltage motor"]
    D -- "Yes" --> F["Wire leads per diagram for the supply voltage"]
    F --> G["Verify connection, then check rotation direction"]
    E --> G
```

### Using Nameplate Data for Control and Protection Settings

#### Overload Relay Setting

The overload relay is set from nameplate full-load current and service factor, following the applicable code and manufacturer's instructions. In North American practice, the NEC (NFPA 70, Article 430) addresses overload sizing: commonly, a motor with a service factor of 1.15 or greater, or a marked temperature rise of 40 °C or less, is permitted a higher overload trip setting than other motors. The general form is:

$$I_{OL,set} = k \times I_{FLA,nameplate}$$

where $k$ is selected from the applicable code rule (commonly 1.15 or 1.25, with allowed adjustments). [Inference] The correct factor depends on the code edition, motor type, and protection method, so verify the requirement in the current code and the overload relay's documentation.

For star-delta starters with overload relays inside the delta loop, the relay current is $I_{FLA}/\sqrt{3}$:

$$I_{set,winding} = \frac{I_{FLA}}{\sqrt{3}} \approx 0.58\, I_{FLA}$$

Trip class (Class 10, 20, 30) is chosen from the motor's starting time and thermal withstand time.

#### Short-Circuit and Conductor Sizing

In North America, branch-circuit conductor ampacity and short-circuit protective device ratings are generally determined from code tables based on motor horsepower and voltage (for example NEC tables for full-load current), not from nameplate current directly. In IEC practice, sizing is usually based on rated current with coordination to starting current and the type of coordination required. Always consult the applicable electrical code and the starter manufacturer's coordination tables.

#### VFD Parameter Entry

A VFD requires motor data to operate correctly, especially for vector control:

| VFD Parameter | Source on Nameplate |
| --- | --- |
| Rated motor power | HP or kW |
| Rated motor voltage | Voltage for the connection in use |
| Rated motor current | FLA (for the connection in use) |
| Rated frequency (base frequency) | Hz |
| Rated motor speed | RPM |
| Number of poles | Derived from speed and frequency |
| Power factor (for some drives) | PF or cos φ |
| Service factor and thermal data | For electronic overload model |

Many drives offer an auto-tune routine that measures stator resistance and other parameters. Auto-tune should follow the drive manual, since some tests rotate the motor and require the load to be uncoupled.

#### Soft Starter Settings

Soft starters use rated current to set current limit and the electronic overload. A soft starter in a motor-winding (inside-delta) connection sees $I_{FLA}/\sqrt{3}$, and settings follow the manufacturer's manual.

#### PLC Scaling and Monitoring

A PLC reading motor current from a drive or a current transducer can normalize it against nameplate current to give a load percentage:

$$\text{Load}\,(\%) = \frac{I_{measured}}{I_{FLA}} \times 100$$

```iecst
(* I_MEAS : measured motor current (A)
   I_FLA  : nameplate full-load current (A), stored as a configuration constant *)

IF I_FLA > 0.0 THEN
    LOAD_PCT := (I_MEAS / I_FLA) * 100.0;
ELSE
    LOAD_PCT := 0.0;
END_IF;

HIGH_LOAD := LOAD_PCT > 105.0;
HL_TMR(IN := HIGH_LOAD, PT := T#30s);      (* TON *)
ALARM_HIGH_LOAD := HL_TMR.Q;
```

**Important Note:** The 105% threshold and 30 s delay are illustrative. Alarm limits should be chosen from the motor's thermal capacity and the process. PLC alarms supplement, and do not replace, hardwired or dedicated overload protection. Instruction syntax and timer behavior vary by platform.

### Motor Selection Process

#### Selection Workflow

```mermaid
flowchart TD
    A["Define load: torque-speed curve, inertia, duty cycle"] --> B["Define supply: voltage, frequency, phases, capacity"]
    B --> C["Define environment: ambient, altitude, enclosure, hazardous area"]
    C --> D["Choose control method: DOL, star-delta, soft starter, VFD"]
    D --> E["Calculate required power and torque"]
    E --> F["Select frame, poles, design, efficiency class"]
    F --> G["Check starting torque margin and acceleration time"]
    G --> H["Check thermal limits: starts per hour, duty, service factor"]
    H --> I{"All checks pass?"}
    I -- "No" --> F
    I -- "Yes" --> J["Confirm protection, cabling, and documentation"]
```

#### Step 1: Characterize the Load

Determine the load's torque requirement across the speed range, including breakaway torque, running torque, and peak torque. Also establish moment of inertia, duty cycle, speed range, and whether the load can drive the motor (overhauling).

Required shaft power for a rotating load:

$$P = \frac{T\, N}{9549} \quad (P\ \text{in kW},\ T\ \text{in N·m},\ N\ \text{in rpm})$$

For a centrifugal pump, the hydraulic power relation is:

$$P_{shaft} = \frac{\rho\, g\, Q\, H}{\eta_{pump}}$$

where $\rho$ is fluid density (kg/m³), $g$ is gravitational acceleration (9.81 m/s²), $Q$ is flow (m³/s), $H$ is head (m), and $\eta_{pump}$ is pump efficiency. The result is in watts.

**Example**

A pump delivers $Q = 0.03\ \text{m}^3/\text{s}$ of water ($\rho = 1000\ \text{kg/m}^3$) at $H = 30\ \text{m}$ with pump efficiency 0.75:

$$P_{shaft} = \frac{1000 \times 9.81 \times 0.03 \times 30}{0.75} = \frac{8829}{0.75} = 11{,}772\ \text{W} \approx 11.8\ \text{kW}$$

**Output**

| Quantity | Value |
| --- | --- |
| Required shaft power | About 11.8 kW |
| Next standard IEC rating above | 15 kW (with margin of about 27%) |
| Next standard NEMA rating above | 20 HP (about 14.9 kW) |

Standard ratings are product-dependent. Choose the rating after checking duty, margin policy, and available frame sizes, and consider that excess margin reduces power factor and part-load efficiency.

#### Step 2: Select Pole Count and Speed

Pole count sets the synchronous speed, and the driven equipment's speed requirement (directly coupled or through a gearbox or belt) drives the choice. For a given power, lower-speed (higher-pole) motors are larger, heavier, and typically have lower power factor and efficiency than 4-pole motors of the same rating. For a gear or belt drive, the output speed is:

$$N_{out} = N_{motor}\cdot\frac{1}{i}$$

where $i$ is the reduction ratio. The motor's torque at the shaft is multiplied by $i$ (less losses) at the gearbox output.

#### Step 3: Check Starting Torque and Acceleration

The motor's speed-torque curve must exceed the load's curve at every speed, with margin, under the minimum expected supply voltage. Since torque varies with voltage squared, check the worst case:

$$T_{motor}(\omega)\cdot\left(\frac{V_{min}}{V_{rated}}\right)^{2} > T_{load}(\omega) \quad \text{for all } \omega$$

A common design practice is to keep a margin of roughly 10 to 20% or more between motor and load torque across the acceleration range. [Inference] The appropriate margin depends on the application and the confidence in load data.

Acceleration time:

$$t_{acc} \approx \frac{J_{total}\,\omega}{T_{acc,avg}}$$

where $J_{total}$ includes motor, coupling, and load inertia referred to the motor shaft. For a load connected through a gearbox, reflect the load inertia to the motor shaft:

$$J_{ref} = \frac{J_{load}}{i^{2}}$$

Compare acceleration time with the motor's permissible locked-rotor (stall) time, and with the overload trip class.

#### Step 4: Check Thermal Duty and Starts per Hour

For frequent starting, the heating of each start is related to the energy dissipated in the rotor during acceleration. For a no-load-torque acceleration, the rotor losses during start approximately equal the kinetic energy given to the rotating mass:

$$E_{rotor} \approx \frac{1}{2}\,J_{total}\,\omega_{final}^{2}$$

With a load torque present, losses are higher. [Inference] Manufacturers publish maximum starts per hour and the maximum load inertia for each motor, and these values take precedence. Verify with the manufacturer.

#### Step 5: Select the Control and Starting Method

| Method | Typical Selection Reason |
| --- | --- |
| Direct-on-line | Small or moderate motors on a stiff supply, simple and low-cost |
| Star-delta | Reduce inrush on light-start loads, motor with six leads and delta rating at the line voltage |
| Autotransformer | Higher-torque reduced-voltage start with adjustable taps |
| Soft starter | Smooth start and stop, current limiting, pump and conveyor control |
| VFD | Speed control, energy savings on variable torque loads, precise acceleration |

Inverter-fed motors need additional checks: insulation system suitability for fast-rising voltage pulses, bearing current mitigation (insulated bearings, shaft grounding), reduced cooling at low speed for shaft-fan motors, and cable length limits or output filters. Look for an "inverter duty" or equivalent designation, and consult IEC 60034-25 (guidance on converter-fed motors) or NEMA MG 1 Part 31 for the applicable requirements. [Inference] The suitability of a standard motor for VFD use depends on supply voltage, cable length, drive switching frequency, and motor design, so confirm with the motor and drive manufacturers.

#### Step 6: Choose Enclosure and Environmental Protection

Match enclosure to the environment: dust, moisture, washdown, corrosive atmospheres, and hazardous areas each have specific requirements. In hazardous locations, the motor must carry the certification marking appropriate for the classified area (for example, NEC class/division or zone, or ATEX/IECEx), and the protection method must be compatible with the area classification, the gas or dust group, and the temperature class. Do not substitute a motor without verifying the certification.

#### Step 7: Consider Efficiency and Life-Cycle Cost

For continuously running motors, the energy cost over the motor's life far exceeds its purchase price. A higher-efficiency motor often pays back quickly for continuous duty. Annual energy cost:

$$C_{energy} = \frac{P_{out}}{\eta}\cdot t_{hours}\cdot c_{kWh}\cdot LF$$

where $LF$ is the average load factor, $t_{hours}$ is annual operating hours, and $c_{kWh}$ is the electricity price per kWh.

**Example**

Compare two 15 kW motors operating at full load 6000 hours per year at $0.12 per kWh. Motor A has $\eta = 0.90$ and motor B has $\eta = 0.94$:

$$C_A = \frac{15}{0.90}\times 6000 \times 0.12 = 16.67 \times 720 = \$12{,}000$$



$$C_B = \frac{15}{0.94}\times 6000 \times 0.12 = 15.96 \times 720 = \$11{,}489$$

**Output**

| Motor | Efficiency | Annual Energy Cost |
| --- | --- | --- |
| A | 90% | About $12,000 |
| B | 94% | About $11,489 |
| Difference |  | About $511 per year |

The efficiency premium is repaid when the price difference divided by the annual savings is acceptable. [Inference] The figures are illustrative, and the result depends on local electricity price, load factor, and operating hours.

#### Step 7a: Oversizing Considerations

An oversized motor gives margin but typically operates at lower efficiency and power factor, and draws higher starting current in absolute terms. Undersizing causes overheating and shortened life. Size the motor for the actual load with a justified margin rather than a blanket rule.

#### Step 8: Verify Mechanical and Mounting Details

Confirm the frame size, mounting arrangement (foot, flange, face), shaft dimensions, bearing type and load capacity (belt or gear loading), and vibration and balance class. Check the direction of rotation and fan restrictions, since some fans cool effectively in only one direction.

### Replacing a Motor

When replacing an existing motor, compare the following with the old and new nameplates:

| Check | Why It Matters |
| --- | --- |
| Frame size and mounting | Physical fit and alignment |
| Shaft height, diameter, key | Coupling compatibility |
| Power, speed (poles), and voltage | Load and supply match |
| Full-load current | Overload and starter compatibility |
| Efficiency class | Regulatory and energy goals |
| Starting characteristics (design, code letter) | Starter and supply compatibility, and starting torque margin |
| Rated speed | A higher-efficiency replacement may run at slightly higher speed, which raises the load on pumps and fans (power varies with the cube of speed) |
| Enclosure and cooling | Environment suitability |
| Thermal protection | Control wiring and relay compatibility |
| Rotation | Match existing driven equipment |

**Important Note:** A higher-efficiency motor typically has lower slip and therefore a slightly higher speed. For centrifugal loads, power scales with the cube of speed, so a small speed rise can cancel some of the efficiency saving. Where this matters, consider speed adjustment through a drive.

### Troubleshooting Using the Nameplate

| Observation | Nameplate Comparison | Possible Cause |
| --- | --- | --- |
| Running current above nameplate FLA | Compare measured current with FLA | Overload, low voltage, voltage imbalance, mechanical drag |
| Running current far below FLA | Compare with FLA | Lightly loaded or oversized motor |
| Speed well below rated speed | Compare measured speed with nameplate rpm | High slip from overload, low voltage, or rotor problems |
| Hot casing | Compare temperature with insulation class and ambient | Overload, blocked cooling, high ambient, frequent starts, voltage issues |
| Overload trips at start | Compare relay setting and class with starting time | Setting too low, class too fast, long acceleration, voltage dip |
| Motor hums but does not start | Compare supply voltage and connection with nameplate | Single-phasing, wrong connection, low voltage, load jam |
| Unusual noise or vibration | Compare bearing and mounting details | Misalignment, bearing wear, imbalance, loose mounting |
| Drive faults on VFD start | Compare drive parameters with nameplate data | Incorrect rated current, base frequency, or speed entered |

### Safety and Practical Considerations

- **Lockout/tagout:** Before opening a terminal box, changing connections, or inspecting a motor, isolate and lock out the supply and verify the absence of voltage. A PLC output, stop button, or software interlock is not an energy-isolating device.
- **Stored energy:** VFD DC bus capacitors can hold dangerous voltage after power removal. A motor can also generate voltage while coasting.
- **Hot surfaces:** Motor casings can be hot at rated load.
- **Rotating parts:** Keep guards in place. Confirm that no one can start the equipment during mechanical work.
- **Hazardous areas:** Use only motors and enclosures certified for the classified area, and follow the applicable installation rules.
- **Qualified persons:** Selection, installation, and commissioning should be done by qualified personnel following the manufacturer's instructions and the applicable codes and standards.

### Common Mistakes

- Selecting or setting protection from horsepower alone instead of the actual nameplate current and the applicable code requirements.
- Connecting a dual-voltage motor for the wrong voltage, or ignoring the nameplate wiring diagram.
- Setting an overload relay from the breaker size or a guess rather than nameplate FLA and service factor.
- Forgetting that nameplate current differs for each voltage connection of a dual-voltage motor.
- Using the nameplate synchronous-speed assumption instead of the rated (full-load) speed when computing slip or entering VFD parameters.
- Assuming the service factor applies on VFD supply.
- Applying a reduced-voltage starter or a Design A or B motor to a load needing high breakaway torque.
- Ignoring starts per hour and load inertia limits on frequently started or high-inertia loads.
- Selecting an ODP motor for a dusty, wet, or corrosive location, or an enclosure that is not certified for a hazardous area.
- Overlooking altitude and ambient temperature derating.
- Replacing a motor with a higher-efficiency unit on a centrifugal load without checking the increase in speed and power.
- Entering motor data in a drive from the wrong connection (for example, delta values when wired in star).
- Treating computed values (current from power, torque from power and speed) as a substitute for the nameplate, which is the authoritative source.

**Conclusion**

The motor nameplate condenses the rated operating conditions of a motor into a few lines: output power, voltage, current, frequency, speed, service factor, duty, insulation class, ambient and altitude limits, enclosure, frame, efficiency, and starting characteristics. Each field has a practical use, from setting the overload relay and entering VFD parameters to checking supply compatibility, verifying thermal margin, and diagnosing abnormal operation. Motor selection builds on these quantities by matching the load's torque, speed, inertia, and duty cycle to the motor's torque-speed capability, thermal capacity, starting method, environment, and efficiency, then verifying starting torque margin, acceleration time, and starts-per-hour limits. Because standards, codes, and manufacturers differ, nameplate values and manufacturer data take precedence over estimates. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- AC induction motor principles and the torque-speed curve
- Direct-on-line and reversing motor starters
- Star-delta and reduced voltage starting
- Soft starters: ramp, current limit, and bypass operation
- Variable frequency drive setup, V/Hz and vector control
- Motor overload protection, trip classes, and thermal models
- NEMA MG 1, IEC 60034, and IEC 60072 motor standards
- Efficiency regulations and IE and NEMA Premium classes
- Inverter-duty motors, bearing currents, and output filters
- Hazardous-area motors and certification markings
- Motor insulation testing and predictive maintenance
- Motor load calculations for pumps, fans, and conveyors