## Power Supply Modules and Sizing


### Overview

The power supply is the foundation of a Programmable Logic Controller (PLC) system. It converts incoming mains or plant DC power into the regulated, low-voltage DC rails that the CPU, backplane, I/O modules, and communication modules require. A correctly selected and sized power supply gives stable operation, clean startup and shutdown behavior, and tolerance of normal supply disturbances. An undersized, poorly specified, or poorly protected supply is a common root cause of intermittent CPU faults, module dropouts, corrupted retentive data, and nuisance restarts.

This reference covers power architecture, supply module types, key electrical specifications, load budgeting for backplane and field circuits, sizing calculations with worked examples, inrush and hold-up behavior, redundancy, protection and grounding, derating, diagnostics, and best practices.

[Inference] Voltages, current ratings, budgeting methods, and module limits in this reference are representative of common industry practice. Actual values and rules vary by vendor, model, and firmware, so always use the manufacturer's current datasheets and power budget tools for the specific hardware.

### Power Architecture of a PLC System

A PLC installation usually has three distinct power domains, and each must be sized separately.

| Power Domain | Purpose | Typical Source |
| --- | --- | --- |
| Controller (backplane/system) power | Powers the CPU, internal logic, and module electronics through the backplane | Rack power supply module or integrated supply in a compact PLC |
| Field (I/O) power | Powers sensors, actuators, solenoids, indicator lamps, and output loads | External 24 V DC supply, or AC for AC output modules |
| Auxiliary and communication power | Powers HMIs, switches, remote I/O adapters, and fieldbus devices | Separate 24 V DC supply or shared supply with protection |

#### Power Distribution Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>PLC Power Distribution Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">PLC Power Distribution Architecture (svg_diagram)</text>
<rect x="30" y="170" width="110" height="70" fill="#e0e0e0" stroke="#333333" stroke-width="2" />
<text x="85" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Mains Input</text>
<text x="85" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">120/230 V AC</text>
<rect x="180" y="170" width="110" height="70" fill="#ffe0b8" stroke="#a15c00" stroke-width="2" />
<text x="235" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Protection</text>
<text x="235" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Breaker / Fuse</text>
<line x1="140" y1="205" x2="180" y2="205" stroke="#333333" stroke-width="2" />
<rect x="330" y="80" width="130" height="70" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="395" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC Rack Supply</text>
<text x="395" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Backplane 5 V / 3.3 V</text>
<rect x="330" y="270" width="130" height="70" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="2" />
<text x="395" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">24 V DC Supply</text>
<text x="395" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Field / Auxiliary</text>
<line x1="290" y1="205" x2="310" y2="205" stroke="#333333" stroke-width="2" />
<line x1="310" y1="115" x2="310" y2="305" stroke="#333333" stroke-width="2" />
<line x1="310" y1="115" x2="330" y2="115" stroke="#333333" stroke-width="2" />
<line x1="310" y1="305" x2="330" y2="305" stroke="#333333" stroke-width="2" />
<rect x="520" y="60" width="120" height="50" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="580" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPU Module</text>
<rect x="520" y="120" width="120" height="50" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="580" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O Modules</text>
<line x1="460" y1="115" x2="500" y2="115" stroke="#333333" stroke-width="2" />
<line x1="500" y1="85" x2="500" y2="145" stroke="#333333" stroke-width="2" />
<line x1="500" y1="85" x2="520" y2="85" stroke="#333333" stroke-width="2" />
<line x1="500" y1="145" x2="520" y2="145" stroke="#333333" stroke-width="2" />
<rect x="520" y="250" width="120" height="45" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="1.5" />
<text x="580" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensors / Actuators</text>
<rect x="520" y="305" width="120" height="45" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="580" y="333" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI / Network</text>
<line x1="460" y1="305" x2="500" y2="305" stroke="#333333" stroke-width="2" />
<line x1="500" y1="272" x2="500" y2="328" stroke="#333333" stroke-width="2" />
<line x1="500" y1="272" x2="520" y2="272" stroke="#333333" stroke-width="2" />
<line x1="500" y1="328" x2="520" y2="328" stroke="#333333" stroke-width="2" />
<text x="400" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simplified functional view; actual topology varies by vendor and design.</text>
</svg>

### Types of Power Supply Modules

#### Integrated Supplies (Compact PLCs)

Compact and micro PLCs commonly contain an internal supply. The user connects mains AC or 24 V DC to the controller, and the unit generates internal rails. Many also provide a small auxiliary 24 V DC output for sensors, with a strict current limit.

- **Advantages:** Fewer components, lower cost, and a simple installation.
- **Limitations:** Internal capacity is fixed, expansion modules draw from the same supply, and the sensor supply output is small.

#### Rack-Mounted (Backplane) Power Supply Modules

Modular PLCs use a power supply module installed in the rack or on the backplane. It supplies the backplane rails to the CPU and all modules in that rack.

- **Advantages:** Capacity can be selected to the load, and supplies can be replaced independently.
- **Limitations:** The total backplane current of all modules must stay within the module rating, and each rack or segment needs its own supply.

#### Standalone DIN-Rail 24 V DC Power Supplies

External switch-mode supplies feed 24 V DC to PLC power inputs, field devices, and auxiliary equipment.

- **Advantages:** Flexible capacity, high efficiency, and a wide choice of ratings and features.
- **Limitations:** Quality and protection features vary, and the installer must coordinate protection and selectivity.

#### Remote I/O Station Supplies

Remote I/O racks and distributed I/O stations need their own power. Some adapters take 24 V DC and generate their backplane rails internally, while others need a dedicated supply module.

#### Redundant and Hot-Swap Supplies

Higher-availability systems use two supply modules in parallel or a redundancy module that combines two independent supplies. Failure of one supply does not interrupt the load, and the failed unit can often be replaced while the system runs.

### Linear and Switch-Mode Supplies

| Characteristic | Linear Supply | Switch-Mode Supply (SMPS) |
| --- | --- | --- |
| Method | Transformer, rectifier, and linear regulator | High-frequency switching converter |
| Efficiency | Typically lower (often 40 to 60 percent) | Typically higher (commonly 85 to 95 percent) |
| Size and weight | Larger and heavier | Smaller and lighter |
| Output noise | Low | Higher switching ripple, requires filtering |
| Heat dissipation | Higher | Lower |
| Typical industrial use | Rare today | Dominant choice |

[Inference] Efficiency figures vary by load level, topology, and model, and they are typical ranges, not guarantees.

### Key Electrical Specifications

| Specification | Meaning | Why It Matters |
| --- | --- | --- |
| Input voltage range | Allowed supply voltage, such as 100 to 240 V AC or 18 to 30 V DC | Must cover normal variation and the local standard |
| Input frequency | Typically 47 to 63 Hz for AC input | Must match the mains |
| Input current and inrush | Steady and peak current at switch-on | Affects breaker and fuse selection |
| Output voltage and tolerance | Nominal rail and allowed deviation (for example 24 V DC, 22.8 to 26.4 V) | Loads must tolerate the full range |
| Rated output current | Maximum continuous current | Defines capacity |
| Output power | Voltage times current | Cross-check against load power |
| Efficiency | Output power divided by input power | Determines heat and energy loss |
| Ripple and noise | AC component on the DC output | Excess ripple can cause analog errors and logic faults |
| Line and load regulation | Output stability under input or load changes | Affects analog accuracy |
| Hold-up time | Time the output stays valid after input loss | Allows the CPU to save data and ride through short dips |
| Overload behavior | Constant current, hiccup, or shutdown | Determines behavior during faults and load starts |
| Isolation | Galvanic separation between input and output | Safety and noise immunity |
| Operating temperature and derating | Ambient range and reduced output at high temperature | Determines usable capacity in the enclosure |
| Approvals | UL, CE, IEC 61010 or IEC 62368, hazardous-area and marine approvals | Compliance requirement for the installation |

[Inference] Specific limits and approvals depend on the product. Confirm them in the datasheet.

### Protection and Safety Features

- **Short-circuit protection:** Limits current or shuts down on a short. Some supplies hiccup (periodically retry), while others latch off until reset.
- **Overload protection:** Limits output current. Constant-current limiting allows a stable fault current, while a fold-back limit reduces current as voltage drops.
- **Overvoltage protection (OVP):** Prevents output voltage from exceeding a safe limit and damaging loads.
- **Over-temperature protection:** Reduces output or shuts down when the internal temperature is too high.
- **Input fusing and surge protection:** Internal fuses, varistors, and filters protect against disturbances.
- **Reverse polarity protection:** Prevents damage from incorrect DC input wiring.
- **Power-OK / DC-OK signal:** A relay or transistor output signals that the output voltage is in range, so the PLC can monitor power health.

### Load Budgeting

#### Backplane (System) Current Budget

Each module draws current from the backplane rails, and the sum must stay under the supply module rating for each rail. Many platforms list per-module current for each rail, such as 5 V and 24 V backplane rails.

$$I_{rail} = \sum_{k=1}^{n} I_{k,rail} \le I_{rated,rail} \cdot (1 - m)$$

where $I_{k,rail}$ is the current draw of module $k$ on that rail, $I_{rated,rail}$ is the supply module's rated current for that rail, and $m$ is the design margin (commonly 0.1 to 0.25). [Inference] A 10 to 25 percent margin is a common engineering practice, not a formal standard.

**Example**

A rack has a supply rated at 3.0 A on the 5 V rail. The loads are:

| Module | Quantity | 5 V Current Each (A) | Subtotal (A) |
| --- | --- | --- | --- |
| CPU | 1 | 0.80 | 0.80 |
| 32-point digital input | 2 | 0.12 | 0.24 |
| 32-point digital output | 2 | 0.20 | 0.40 |
| 8-channel analog input | 2 | 0.15 | 0.30 |
| 4-channel analog output | 1 | 0.18 | 0.18 |
| Ethernet module | 1 | 0.45 | 0.45 |

$$I_{5V} = 0.80 + 0.24 + 0.40 + 0.30 + 0.18 + 0.45 = 2.37\text{ A}$$

With a 20 percent margin:

$$I_{allowed} = 3.0 \times (1 - 0.20) = 2.4\text{ A}$$

**Output**

The load of 2.37 A is just below the 2.4 A allowance, so the supply is acceptable but has almost no growth room. Planning for added modules would justify a larger supply or a second rack with its own supply. [Inference] The module currents above are illustrative and do not describe a specific product.

#### Field Power (24 V DC) Budget

Field power covers input sensors, output loads, and ancillary devices.

$$I_{24V} = I_{sensors} + I_{outputs} + I_{aux}$$

Output loads should be counted at their realistic simultaneous maximum, not just the sum of every channel at its maximum rating. Use a diversity factor only when the process justifies it.

$$I_{outputs} = \sum_{j} I_{load,j} \cdot d_j$$

where $d_j$ is a diversity factor between 0 and 1 for load $j$ (1.0 when the load can be on at the same time as all others).

**Example**

A machine has:

| Load | Quantity | Current Each (A) | Simultaneity | Contribution (A) |
| --- | --- | --- | --- | --- |
| Proximity sensors (3-wire) | 40 | 0.015 | 1.0 | 0.60 |
| Photoelectric sensors | 12 | 0.030 | 1.0 | 0.36 |
| Solenoid valves | 20 | 0.250 | 0.6 | 3.00 |
| Contactor coils | 10 | 0.150 | 0.8 | 1.20 |
| Indicator lamps (LED) | 25 | 0.020 | 1.0 | 0.50 |
| HMI | 1 | 0.800 | 1.0 | 0.80 |
| Remote I/O adapter | 1 | 0.500 | 1.0 | 0.50 |

$$I_{24V} = 0.60 + 0.36 + 3.00 + 1.20 + 0.50 + 0.80 + 0.50 = 6.96\text{ A}$$

Applying a 25 percent growth and derating margin:

$$I_{required} = \frac{6.96}{1 - 0.25} \approx 9.28\text{ A}$$

**Output**

A 10 A, 24 V DC supply is the next standard size above 9.28 A. [Inference] Standard ratings such as 5, 10, 20, and 40 A are common, and the available choices vary by manufacturer.

### Sizing Procedure

```mermaid
flowchart TD
    A["List all loads by power domain"] --> B["Sum backplane current per rail"]
    B --> C["Sum field and auxiliary 24 V DC current"]
    C --> D["Apply diversity and inrush considerations"]
    D --> E["Add growth and design margin"]
    E --> F["Apply temperature and altitude derating"]
    F --> G["Select supply with rating at or above result"]
    G --> H["Check input protection and selectivity"]
    H --> I["Check hold-up, redundancy, and monitoring needs"]
    I --> J["Document the power budget"]
```

### Sizing Calculations

#### Power from Voltage and Current

$$P = V \cdot I$$

#### Input Power and Input Current

For a supply delivering $P_{out}$ with efficiency $\eta$:

$$P_{in} = \frac{P_{out}}{\eta}$$

For an AC input, the apparent power depends on power factor $PF$, and the input current is:

$$I_{in} = \frac{P_{in}}{V_{in} \cdot PF}$$

**Example**

A 24 V DC supply delivers 10 A at 90 percent efficiency from a 230 V AC input with $PF = 0.95$.

$$P_{out} = 24 \times 10 = 240\text{ W}$$



$$P_{in} = \frac{240}{0.90} \approx 266.7\text{ W}$$



$$I_{in} = \frac{266.7}{230 \times 0.95} \approx 1.22\text{ A}$$

**Output**

The supply draws about 1.22 A from the 230 V AC line at full load, and dissipates about 26.7 W as heat. The dissipation is:

$$P_{loss} = P_{in} - P_{out} = 266.7 - 240 = 26.7\text{ W}$$

This heat contributes to the enclosure thermal load.

#### Temperature Derating

Many supplies reduce their allowed output above a specified ambient temperature. A simple linear model is:

$$I_{allowed} = I_{rated} \cdot \left(1 - k \cdot \max(0,\; T_{amb} - T_{derate})\right)$$

where $k$ is the derating slope per degree (for example 0.025 per °C for 2.5 percent per °C), $T_{amb}$ is the ambient temperature at the supply, and $T_{derate}$ is the temperature where derating starts.

**Example**

A 10 A supply starts derating at 60 °C at 2.5 percent per °C. The enclosure ambient near the supply reaches 70 °C.

$$I_{allowed} = 10 \times \left(1 - 0.025 \times (70 - 60)\right) = 10 \times 0.75 = 7.5\text{ A}$$

**Output**

At 70 °C, the usable current drops to 7.5 A. A 9.28 A requirement would need a larger supply or better cooling. [Inference] Derating curves may be nonlinear, and altitude derating may also apply, so use the datasheet curve.

#### Selecting the Supply Rating

The selection condition combines the effects:

$$I_{rated} \ge \frac{I_{load}}{(1 - m) \cdot f_{temp}}$$

where $m$ is the design margin and $f_{temp}$ is the temperature derating factor (1.0 when no derating applies).

**Example**

With $I_{load} = 6.96$ A, $m = 0.20$, and $f_{temp} = 0.85$:

$$I_{rated} \ge \frac{6.96}{0.80 \times 0.85} = \frac{6.96}{0.68} \approx 10.24\text{ A}$$

**Output**

A 10 A supply is marginal, so a 20 A supply or a 10 A supply in a cooler location would be the safer choice.

### Inrush Current and Startup Loads

#### Supply Inrush

When switched on, AC-input supplies draw a short high-current pulse as input capacitors charge. This inrush can trip a breaker that is sized only for the steady-state current. Supply datasheets list inrush peak current and often its duration. Use a breaker with an appropriate trip characteristic, such as a type C or D curve in IEC miniature breakers. [Inference] Selection depends on the datasheet inrush and the number of supplies sharing a breaker.

#### Load Inrush on the 24 V DC Side

Some loads draw much more current at turn-on than at steady state:

- Solenoid valves and relay coils (brief peaks)
- DC motors and fans
- Capacitive loads such as other power supplies and large LED arrays
- Incandescent lamps (cold filament current can be many times the steady value)

A supply with only a hard current limit may fall out of regulation during starts. Supplies with a **power boost** or short-term overload capability (commonly 150 percent for several seconds) handle such starts better.

#### Staged Startup

Where large loads are involved, stagger the switch-on of output groups so that peak demand does not occur at the same moment. Program a startup delay between groups, or use separate protected supply branches.

### Hold-Up Time and Power Loss Behavior

Hold-up time is how long the supply keeps its output within tolerance after the input fails.

- **Ride-through:** A 20 ms hold-up covers a one-cycle dropout at 50 Hz, and a brief mains dip should not reset the PLC.
- **Orderly shutdown:** The CPU uses hold-up energy to save retentive data and put outputs in a safe state.

An approximate relation for the energy stored in the bulk capacitor is:

$$t_{hold} = \frac{C \cdot (V_1^2 - V_2^2)}{2 \cdot P}$$

where $C$ is the effective bulk capacitance, $V_1$ is the capacitor voltage at the start of the dropout, $V_2$ is the minimum voltage at which the converter still regulates, and $P$ is the power drawn.

**Example**

A supply has $C = 470\,\mu F$ effective, $V_1 = 320$ V, $V_2 = 200$ V, delivering $P = 240$ W at the input side:

$$t_{hold} = \frac{470 \times 10^{-6} \times (320^2 - 200^2)}{2 \times 240} = \frac{470 \times 10^{-6} \times (102400 - 40000)}{480}$$



$$t_{hold} = \frac{470 \times 10^{-6} \times 62400}{480} = \frac{29.33}{480} \approx 0.061\text{ s}$$

**Output**

The estimated hold-up time is about 61 ms. [Inference] This is an idealized estimate. Real designs have losses and a datasheet hold-up time at specific load and input conditions, which should be used instead.

#### Extending Ride-Through

- **Buffer modules:** DC buffer modules with capacitors or batteries supply the load during mains loss.
- **UPS (uninterruptible power supply):** Supplies the AC input or the DC bus for longer outages, with orderly shutdown and recovery.
- **DC-OK monitoring:** The PLC senses the DC-OK signal and starts a controlled shutdown before power is lost completely.

### Redundancy and High Availability

#### Redundancy Approaches

| Approach | Description | Notes |
| --- | --- | --- |
| N+1 with redundancy module | Two supplies feed a diode- or MOSFET-based redundancy module that combines their outputs | Each supply must be able to carry the full load alone |
| Parallel supplies with sharing | Supplies share current actively | Needs supplies designed for parallel operation |
| Redundant rack supplies | Two supply modules in one rack, either one carrying the load | Common in higher-end modular systems |
| Dual feed from independent sources | Supplies fed from different mains lines, a UPS, or a generator | Protects against upstream failures |

#### Redundant Supply Sizing

For a 1+1 redundant configuration, each supply must independently support the full load:

$$I_{rated,each} \ge \frac{I_{load}}{(1 - m) \cdot f_{temp}}$$

This differs from a capacity-expansion parallel setup, where two supplies share the load to reach a higher total. Use parallel capacity expansion only when the supply datasheet allows it, and do not expect it to provide redundancy.

#### Redundancy Topology Illustration

```mermaid
flowchart LR
    A["Mains Feed A"] --> B["Supply 1"]
    C["Mains Feed B or UPS"] --> D["Supply 2"]
    B --> E["Redundancy Module"]
    D --> E
    E --> F["24 V DC Distribution"]
    F --> G["PLC and Field Loads"]
    E --> H["DC-OK and Fault Signal"]
    H --> I["PLC Diagnostic Input"]
```

#### Monitoring Redundant Supplies

Wire the alarm contacts or fault outputs of each supply and of the redundancy module to PLC inputs. A failed supply in a redundant pair would otherwise go unnoticed until the second one also fails.

### Distribution, Protection, and Selectivity

#### Branch Protection

Divide the 24 V DC distribution into protected branches so that one fault does not take down the whole system.

- **Electronic circuit protectors:** Limit current per channel and report faults. Useful for controlled isolation of faulty branches.
- **Miniature circuit breakers (DC-rated):** Must be rated for DC and for the supply's short-circuit current behavior.
- **Fuses:** Selected for the load and available fault current.

#### Short-Circuit Selectivity

A branch protection device must trip before the supply goes into overload shutdown. Supplies with limited fault current may not trip a conventional breaker quickly. The following condition checks that the supply can force the breaker to trip:

$$I_{sc,supply} \ge k_{trip} \cdot I_{n,breaker}$$

where $I_{sc,supply}$ is the supply's short-circuit current, $I_n$ is the breaker rated current, and $k_{trip}$ is the multiple of rated current needed for a fast magnetic trip (for example about 5 for a type B and 10 for a type C characteristic).

**Example**

A supply has $I_{sc} = 30$ A. A 4 A type B breaker needs about $5 \times 4 = 20$ A to trip magnetically.

**Output**

Since $30 \ge 20$, the breaker should trip quickly on a short circuit. A 4 A type C breaker would need about 40 A, which the supply cannot deliver, so the breaker would trip slowly or not at all. [Inference] Trip multiples vary by breaker standard and manufacturer, so verify them against the device datasheet.

#### Separate Supplies for Controller and Field Loads

Powering the CPU from its own supply, apart from noisy field loads, improves immunity. A short-circuited solenoid circuit then does not pull down the controller supply. Use separate supplies or electronically protected branches for:

- Controller and communication equipment
- Field input power
- Output loads, especially inductive loads
- Motor drives and heavy auxiliary equipment

### Wiring, Grounding, and Noise

- **Conductor sizing:** Size conductors for current and voltage drop. Voltage drop on long 24 V runs can push loads below their minimum voltage.

$$\Delta V = 2 \cdot I \cdot R_{wire} \cdot L$$

where $I$ is the load current, $R_{wire}$ is the conductor resistance per unit length, and $L$ is the one-way length. The factor of 2 accounts for the supply and return conductors.

**Example**

A 3 A load sits 40 m from the supply using a conductor with $R_{wire} = 0.0133\,\Omega/\text{m}$ (about 1.5 mm² copper at 20 °C):

$$\Delta V = 2 \times 3 \times 0.0133 \times 40 = 3.19\text{ V}$$

**Output**

A drop of about 3.2 V brings a 24.0 V supply to around 20.8 V at the load, which is below the 22.8 V lower limit in a typical ±5 percent tolerance. A larger conductor or a nearer supply is needed.

- **Grounding of the DC return:** Follow the manufacturer's recommendation and the applicable standards. Common choices are grounded negative, floating (with ground-fault monitoring), or protective extra-low voltage (PELV) arrangements.
- **Protective earth:** Connect the supply's protective earth terminal as the manual specifies.
- **Segregation:** Separate DC power wiring from AC power and motor cables, and cross them at right angles where unavoidable.
- **Surge and EMC:** Apply surge protection on mains input where lightning or switching surges are expected, and use suppression on inductive loads (flyback diodes on DC coils, RC snubbers or varistors on AC coils).
- **Safety extra-low voltage:** Use supplies rated for SELV or PELV where the application requires protection against electric shock.

### Environmental and Installation Considerations

| Factor | Consideration |
| --- | --- |
| Ambient temperature | Mount the supply where air can circulate, and use the temperature derating curve |
| Mounting position | Many supplies need vertical mounting and clearance above and below for convection |
| Enclosure heat | Add the supply's power loss to the enclosure thermal calculation |
| Altitude | Derating may apply above a specified altitude (commonly around 2000 m) |
| Humidity and contamination | Use conformal coating or sealed enclosures where required |
| Vibration and shock | Check vibration ratings and use secure mounting |
| Hazardous areas | Use approved supplies and intrinsically safe barriers where required |
| Service life | Electrolytic capacitors dominate lifetime, and higher temperature shortens life |

[Inference] A common rule of thumb is that electrolytic capacitor life roughly halves for every 10 °C rise in temperature. The effect depends on the specific capacitor.

### AC Supply Considerations

- **Voltage and frequency:** Confirm the supply accepts the local mains range, including expected sags and swells.
- **Power quality:** Voltage dips, harmonics, and transients can disturb the supply. Isolation transformers, line conditioners, or UPS units can help.
- **Phase and neutral:** In three-phase systems, a supply fed from one phase and neutral is affected by phase loss. Some installations use phase-to-phase input.
- **Isolation transformers:** Provide galvanic isolation and noise reduction for the control power circuit.
- **Control transformers:** Common for 24 V AC or 120 V AC control circuits. Size them for the load and the inrush of contactor coils.

#### Control Transformer Sizing

$$S = V \cdot I \quad [\text{VA}]$$

The transformer VA rating must cover the steady VA of all loads plus the inrush VA of coils that energize together.

**Example**

A 24 V AC control circuit has 6 contactor coils with a sealed (holding) VA of 8 VA each and an inrush VA of 80 VA each. The worst case is that all six energize at the same moment.

$$S_{hold} = 6 \times 8 = 48\text{ VA}$$



$$S_{inrush} = 6 \times 80 = 480\text{ VA}$$

**Output**

The transformer needs adequate capacity at inrush, not just 48 VA. In practice, the transformer's regulation under inrush must keep coil voltage within its pickup range, and manufacturers publish inrush-capable ratings. Sequencing the coils so they do not energize together reduces the peak demand. [Inference] Selection under inrush depends on the transformer's regulation characteristics, so consult the transformer data.

### Programming and Diagnostic Integration

#### Power Monitoring in the Program

Wire the DC-OK, battery-low, and redundancy fault signals to digital inputs and handle them in the program.

**Example**

A Structured Text routine monitors the supply health signals. Variable names are generic placeholders for mapped inputs:

```pascal
PROGRAM PowerMonitor
VAR
    DcOk_Supply1    : BOOL;   // Input: TRUE when supply 1 output is OK
    DcOk_Supply2    : BOOL;   // Input: TRUE when supply 2 output is OK
    BatteryLow      : BOOL;   // Input: TRUE when UPS or buffer battery is low
    OnBattery       : BOOL;   // Input: TRUE when UPS is running from battery
    FaultDelay      : TON;
    SupplyFault     : BOOL;
    RedundancyLost  : BOOL;
    PowerWarning    : BOOL;
END_VAR

// Redundancy lost if either supply reports not OK
RedundancyLost := NOT DcOk_Supply1 OR NOT DcOk_Supply2;

// Debounce to avoid nuisance alarms from brief signal glitches
FaultDelay(IN := RedundancyLost, PT := T#2s);
SupplyFault := FaultDelay.Q;

// Warning conditions that do not yet stop the process
PowerWarning := BatteryLow OR OnBattery;
END_PROGRAM
```

**Output**

`SupplyFault` becomes TRUE when either supply has reported a loss for more than 2 seconds, and `PowerWarning` indicates a UPS-related condition. The outputs can drive alarms on the HMI so maintenance can replace a failed supply before the second one fails.

#### Monitoring Targets

- DC-OK status from each supply
- Redundancy module status
- UPS state (mains OK, on battery, battery low)
- Backplane or CPU power-related diagnostics
- Output voltage and current when the supply provides analog or network telemetry [Inference] Available on higher-end smart supplies, not all models

### Common Troubleshooting Scenarios

| Symptom | Likely Cause | Typical Response |
| --- | --- | --- |
| CPU restarts randomly | Supply undersized, voltage dips, poor connection | Measure the 24 V under load, check the connections, review the power budget |
| Supply hiccups or cycles | Overload or short-circuit on the output | Disconnect branches one at a time to find the fault |
| Breaker trips at power-up | Inrush exceeds breaker curve | Use a breaker with a suitable trip curve, or stagger the supply start |
| Analog readings noisy or unstable | Ripple, ground loops, shared noisy supply | Use a separate supply for analog and sensors, improve grounding, add filtering |
| Output modules drop out under load | Voltage drop on field wiring or an overloaded supply | Measure voltage at the load terminals, upsize conductors, add capacity |
| Modules not recognized in a rack | Backplane current budget exceeded | Recalculate the rail budget, add a supply module or a second rack |
| Supply overheats | Poor ventilation, high ambient temperature, overload | Improve airflow, move the supply, derate the load |
| Retentive data lost after outage | Insufficient hold-up, dead battery | Check the battery, add a buffer module or UPS, verify hold-up |
| Redundancy fails to carry the load | Each supply sized only for half of the load | Re-size each supply for the full load |

#### Measurement Practices

1. Measure the 24 V DC at the PLC terminals while the machine is running at its worst case, not only idle.
2. Use an oscilloscope to check ripple and spikes when analog or communication faults appear.
3. Record the supply current with a clamp meter (DC-capable) or a supply with built-in monitoring.
4. Check connection tightness and conductor condition at terminals.
5. Compare the measured load to the documented power budget and update the document.

### Design and Selection Guidance

| Factor | Consideration |
| --- | --- |
| Total load current per domain | Sum loads for backplane, field, and auxiliary supplies separately |
| Margin and growth | Allow typically 20 to 30 percent for expansion and derating |
| Input range | Cover the plant's mains tolerance and any generator or UPS source |
| Output quality | Verify ripple and regulation suit the analog and communication loads |
| Hold-up and ride-through | Match the process tolerance for dips and outages |
| Redundancy | Use a redundant configuration for critical processes, sized for full load each |
| Protection and selectivity | Plan branch protection and check short-circuit trip behavior |
| Environment | Use temperature, altitude, and enclosure thermal calculations |
| Monitoring | Use DC-OK signals and diagnostics wired into the PLC |
| Approvals and standards | Confirm the required safety, EMC, marine, or hazardous-area approvals |
| Lifecycle | Check the long-term availability and replacement path |

### Best Practices

- Create and maintain a written power budget for every rack, supply, and branch.
- Size each power domain separately, and keep the controller supply separate from noisy field loads.
- Apply a design margin, temperature derating, and a realistic simultaneity factor.
- Check inrush for both the supply input and the 24 V DC loads.
- Select branch protection that trips reliably under the supply's actual short-circuit current.
- Use redundant supplies with a redundancy module for critical systems, and size each for the full load.
- Wire DC-OK and fault signals into the PLC and alarm on them.
- Control voltage drop with correct conductor sizes and short runs.
- Mount supplies with the clearances the manufacturer specifies, and include their heat loss in the enclosure design.
- Verify hold-up behavior and retentive data protection during commissioning by testing power loss.
- Replace aging supplies proactively based on the manufacturer's service life guidance.
- Keep spare supply modules and fuses for critical systems.

### Common Pitfalls

- **Sizing to the exact load:** No margin leaves no room for expansion, temperature derating, or aging.
- **Ignoring the backplane budget:** The rack supply may be exceeded even when the field supply is sized correctly.
- **Using one supply for everything:** A short in a field load can reset the CPU.
- **Sizing redundant supplies for half the load each:** Failure of one supply then overloads the other.
- **Forgetting inrush:** Breakers and supplies trip at power-up.
- **Wrong breaker characteristics:** A DC supply with limited short-circuit current may never trip a high-multiple breaker.
- **Neglecting voltage drop:** Long 24 V runs starve remote loads.
- **Ignoring temperature:** A supply that is adequate at 25 °C may be overloaded at enclosure temperature.
- **Not monitoring supplies:** A failed half of a redundant pair stays unnoticed.
- **Ignoring power-loss behavior:** Short dips cause restarts, and data may be lost without adequate hold-up.
- **Mixing AC and DC breaker ratings:** Breakers must carry the correct DC rating.

**Key Points**

- A PLC system has separate power domains (controller/backplane, field I/O, and auxiliary/communication), and each must be sized on its own.
- Modern PLC systems commonly use switch-mode supplies for high efficiency, with rack-mounted, integrated, or standalone DIN-rail forms.
- Backplane budgets require the sum of module currents on each rail to stay within the supply rating after a design margin.
- Field supply sizing uses realistic simultaneity, adds growth and temperature derating, and then rounds up to a standard rating.
- Input power, efficiency, and heat loss follow $P_{in} = P_{out}/\eta$ and contribute to the enclosure thermal load.
- Inrush at the supply input and in the 24 V DC loads affects breaker selection and supply overload behavior.
- Hold-up time determines ride-through of dips and the ability to save retentive data on power loss.
- Redundant supplies must each carry the full load, and monitoring signals must be wired to the PLC.
- Protection, selectivity, wiring, voltage drop, and grounding are as important as the supply capacity.
- Always confirm ratings, curves, and requirements in the manufacturer's documentation.

**Conclusion**

Power supply modules and sizing determine whether a PLC system starts reliably, rides through disturbances, and keeps running when something fails. A systematic approach is to separate the power domains, budget each one from real module and load data, apply margin and derating, and then verify inrush, hold-up, protection, and voltage drop. Redundancy, monitoring, and tested power-loss behavior add resilience for critical processes. Because supply ratings, backplane budgets, derating curves, and protection behavior differ between products, validate each calculation against the manufacturer's current datasheets and power-budget tools.

**Related Topics**

- Backplanes, Racks, and Expansion Chassis
- 24 V DC Distribution and Circuit Protection
- Redundancy Modules and Parallel Operation of Supplies
- UPS Systems and DC Buffer Modules
- Battery Backup and Hold-Up Circuits
- Memory Types and Retention
- Grounding, Shielding, and EMC in Control Panels
- Enclosure Thermal Management and Heat Load Calculation
- Surge Protection and Power Quality
- Digital and Analog I/O Module Power Requirements
- Remote and Distributed I/O Power Design
- Power Supply Diagnostics and Troubleshooting