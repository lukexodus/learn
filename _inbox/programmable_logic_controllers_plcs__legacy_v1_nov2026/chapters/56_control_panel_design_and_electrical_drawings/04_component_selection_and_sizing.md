## Component Selection and Sizing


### Overview and Objectives

Component selection and sizing is the engineering process of choosing every device in a PLC control panel and verifying that each one is rated for the electrical, thermal, mechanical, and regulatory conditions it will see. The main groups are:

- Incoming power devices (disconnects, fuses, circuit breakers, surge protection)
- Motor control devices (contactors, overload relays, soft starters, variable frequency drives)
- Control power devices (control transformers, 24 VDC power supplies, DC protection)
- The PLC platform (CPU, I/O modules, communication modules, safety controllers)
- Operator and control devices (pushbuttons, selector switches, pilot lights, relays)
- Wiring hardware (conductors, terminal blocks, wire duct, cable glands)
- The enclosure and its thermal management

Each choice must satisfy four tests:

1. **Functional:** the device does the required job (voltage, current, signal type, duty).
2. **Protective:** the device and its upstream protection survive faults and overloads.
3. **Environmental:** the device tolerates temperature, humidity, dust, vibration, and altitude.
4. **Compliance:** the device and the assembled panel meet the applicable standards (for example UL 508A, NFPA 79, NEC in North America; IEC 60204-1 and IEC 61439 internationally).

[Inference] Which code editions and rules apply depends on jurisdiction, customer specification, and end use. The calculations here are simplified engineering illustrations and must be verified against the adopted codes and manufacturer data sheets.

### Selection and Sizing Workflow

```mermaid
flowchart TD
    A[Gather requirements: voltage, loads, I/O, environment, standards] --> B[Build load list and I/O list]
    B --> C[Define power architecture]
    C --> D[Size disconnect, feeder and branch protection]
    D --> E[Select motor control: starters, drives, overloads]
    E --> F[Size control transformer and 24 VDC supplies]
    F --> G[Select PLC, I/O modules, safety devices]
    G --> H[Select wiring, terminals, accessories]
    H --> I[Calculate heat load and select enclosure and cooling]
    I --> J{SCCR and compliance checks pass?}
    J -->|No| D
    J -->|Yes| K[Finalize BOM and selection records]
```

The workflow runs from the outside in, starting with the incoming supply and ending with the enclosure. Heat load and short-circuit rating are both results of earlier choices, so they are checked at the end and can force changes upstream.

### Design Inputs

Before any device is chosen, collect these inputs. Missing data is the most common cause of resizing late in a project.

| Input | Why it matters |
| --- | --- |
| Supply voltage, phases, frequency, grounding system | Determines device voltage ratings, transformer needs, and protection type |
| Available fault current at the panel | Sets the minimum short-circuit current rating (SCCR) and interrupting ratings |
| Motor list (nameplate voltage, FLA, power, service factor, duty) | Sizes starters, overloads, drives, feeders |
| Other loads (heaters, solenoids, lighting, instruments) | Adds to feeder and control power sizing |
| I/O list (type, voltage, count, signal range) | Sizes PLC modules, power supplies, terminals |
| Environmental data (ambient range, altitude, humidity, contaminants, washdown, hazardous area) | Drives enclosure type, derating, and device approvals |
| Standards and customer specification | Defines mandatory brands, symbols, colors, labeling, approvals |
| Future expansion allowance | Sets spare I/O, spare capacity, and spare space |
| Space and installation constraints | Limits enclosure size, mounting method, cable entry |

### Power Distribution Chain

The following diagram shows the typical hierarchy of devices that must be sized from the incoming supply down to field devices.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="pdTitle">
<title id="pdTitle">Panel Power Distribution Chain (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Panel Power Distribution Chain (svg_diagram)</text>
<rect x="280" y="40" width="200" height="40" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="65" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Incoming Supply</text>
<rect x="240" y="100" width="280" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Main Disconnect + Feeder Protection</text>
<text x="380" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">ampacity, interrupting rating, SCCR</text>
<line x1="380" y1="80" x2="380" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<line x1="380" y1="144" x2="380" y2="175" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="175" x2="650" y2="175" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="175" x2="110" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<line x1="380" y1="175" x2="380" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<line x1="650" y1="175" x2="650" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<rect x="20" y="200" width="180" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="110" y="224" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Motor Branch</text>
<text x="110" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">protection, contactor, OL</text>
<rect x="290" y="200" width="180" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="224" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">VFD Branch</text>
<text x="380" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">fuses, reactor, drive</text>
<rect x="560" y="200" width="180" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="650" y="224" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Control Transformer</text>
<text x="650" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">VA, inrush, protection</text>
<line x1="650" y1="260" x2="650" y2="290" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<rect x="560" y="290" width="180" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="650" y="312" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">24 VDC Power Supply</text>
<text x="650" y="328" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">current, margin, derating</text>
<line x1="560" y1="315" x2="470" y2="315" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<rect x="290" y="290" width="180" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="312" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">24 V Distribution</text>
<text x="380" y="328" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">DC breakers or fuses</text>
<line x1="290" y1="315" x2="200" y2="315" stroke="currentColor" stroke-width="2" marker-end="url(#pdArr)" />
<rect x="20" y="290" width="180" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="110" y="312" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">PLC, I/O, Field Devices</text>
<text x="110" y="328" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">modules, sensors, valves</text>
</svg>

### Disconnects and Overcurrent Protection

#### Terminology

- **Disconnecting means (main disconnect):** a device that isolates the whole panel from the supply so it can be serviced safely. It is typically lockable and operable from outside the closed door.
- **Feeder protection:** overcurrent protection for the conductors supplying the panel's internal circuits.
- **Branch circuit protection:** overcurrent protection for an individual load circuit, such as one motor or one control circuit.
- **Interrupting rating (AIC):** the maximum fault current a protective device can safely interrupt.
- **Short-circuit current rating (SCCR):** the maximum prospective fault current a device or an entire assembly can withstand when protected by specified upstream devices.

#### Protective Device Types

| Device | Characteristics | Typical use |
| --- | --- | --- |
| Current-limiting fuses (for example Class J, CC, RK1 in North America; gG/gL, aM in IEC systems) | High interrupting rating, fast clearing, current-limiting | Feeders, branch protection, high-SCCR designs |
| Thermal-magnetic molded-case breakers | Inverse-time and instantaneous trip, resettable | Feeders, general branch circuits |
| Motor circuit protectors (MCP, instantaneous-only breakers) | Short-circuit protection only; overload handled by a separate relay | Motor branch circuits |
| Manual motor starters / motor protection circuit breakers | Combined short-circuit and adjustable thermal overload | Small motors |
| Miniature circuit breakers (MCB) and supplementary protectors | Trip curves B, C, D (IEC); lower interrupting rating | Control circuits and small loads |
| Electronic DC circuit breakers | Active current limiting, selective tripping | 24 VDC branch protection |

**Key sizing rules**

- A breaker used on DC circuits must be rated for the DC voltage. An AC-only breaker is not interchangeable.
- Interrupting rating must be at least the available fault current at the device's location.
- Time-delay fuses and slow-curve breakers are used where inrush occurs (transformers, motors, capacitive loads).

#### Worked Example: Motor Feeder Sizing (Simplified)

The method below follows the common North American approach for a feeder serving several motors and other loads. Full-load current (FLC) for sizing uses the code table value for a three-phase induction motor, not the nameplate, while overload relays use the nameplate. [Inference] Percentages and rounding rules differ by code edition and by whether UL 508A or NEC rules govern; verify before use.

**Example**

Panel supply: 480 V, 3-phase. Loads:

| Load | Rating | Table FLC |
| --- | --- | --- |
| M1 | 10 hp | 14 A |
| M2 | 5 hp | 7.6 A |
| M3 | 2 hp | 3.4 A |
| Control transformer | 500 VA, 480 V primary | 500/480 = 1.04 A |

Feeder conductor ampacity (125% of the largest motor, plus other motors, plus 125% of continuous non-motor load):

$$I_{feeder} = 1.25(14) + 7.6 + 3.4 + 1.25(1.04) \approx 29.8\ \text{A}$$

A 10 AWG copper conductor with a 75 °C termination column ampacity of 35 A satisfies this.

Maximum feeder overcurrent device (largest branch device rating plus the other loads' currents). With an inverse-time breaker as the largest branch device, its maximum is 250% of the largest motor FLC:

$$I_{branch,max} = 2.5 \times 14 = 35\ \text{A}$$



$$I_{feeder,OCPD,max} = 35 + 7.6 + 3.4 + 1.04 = 47.04\ \text{A}$$

The largest standard size not exceeding 47.04 A is 45 A.

Disconnect rating (at least 115% of the sum of the simultaneous load currents):

$$I_{disc} \geq 1.15 \times (14 + 7.6 + 3.4 + 1.04) = 1.15 \times 26.04 \approx 29.9\ \text{A}$$

A 30 A switch meets the current criterion alone, but a 60 A fusible disconnect is selected so that it can accept 45 A fuses. Its horsepower rating must also cover the locked-rotor current of the motors.

### Short-Circuit Current Rating (SCCR)

SCCR is the maximum fault current an assembly can safely tolerate. In general, the SCCR of an industrial control panel is limited by its lowest-rated power component, unless that component is protected by upstream current-limiting devices tested in combination (the UL 508A SCCR evaluation method defines the allowed rules). The panel SCCR must be at least the available fault current at the point of installation:

$$SCCR_{panel} \geq I_{sc,available}$$

#### Estimating Fault Current at a Transformer Secondary

For a three-phase transformer with an infinite upstream source, the maximum available secondary fault current is:

$$I_{sc} = \frac{S \times 1000}{\sqrt{3}\, V_{LL}\, Z_{pu}}$$

where $S$ is the transformer rating in kVA, $V_{LL}$ is the line-to-line secondary voltage in volts, and $Z_{pu}$ is the per-unit impedance.

**Example**

A 150 kVA, 480 V transformer with 3.5% impedance:

$$I_{FLA} = \frac{150000}{\sqrt{3} \times 480} \approx 180.4\ \text{A}$$



$$I_{sc} = \frac{180.4}{0.035} \approx 5.2\ \text{kA}$$

Conductor impedance between the transformer and the panel reduces this value, so a formal study gives a lower, more accurate number. Using the infinite-bus value is conservative.

#### Illustrative SCCR Table

| Component | Example SCCR | Note |
| --- | --- | --- |
| Fusible disconnect with current-limiting fuses | 100 kA | Higher value requires the specified fuse class |
| Motor starter (contactor + overload) | 5 kA | Standalone rating; higher in tested combinations |
| 24 VDC power supply | 10 kA | Data-sheet value |
| Terminal blocks | 10 kA | Depends on type |
| Small VFD | 5 kA | Depends on fuse type |

These values are illustrative. Real ratings come from manufacturer data and tested combinations. In this example the lowest rating is 5 kA, which is below the 5.2 kA available. Remedies include selecting components with higher SCCR, adding current-limiting fuses upstream of the weakest component (where the data permits), or reducing the available fault current with a higher-impedance transformer.

### Motor Control Components

#### Motor Full-Load Current

- In North American practice, power circuits are sized from code tables of FLC by horsepower and voltage, while overload relays are set from the nameplate current.
- In IEC practice, the nameplate rated current is normally used.
- Motor current can be estimated from power data as:

$$I = \frac{P_{kW} \times 1000}{\sqrt{3}\, V\, \eta \cos\varphi}$$

where $\eta$ is efficiency and $\cos\varphi$ is power factor. Use nameplate data wherever available.

#### Contactors

A contactor is an electrically operated switch for repeated switching of power loads. Selection depends on:

| Parameter | Guidance |
| --- | --- |
| Utilization category (IEC 60947-4-1) | AC-1 for resistive loads, AC-3 for squirrel-cage motor starting and stopping while running, AC-4 for plugging and jogging |
| Rated operational current | Must be at least the load current at the operating voltage |
| Coil voltage and type | Match control voltage; AC coils have higher inrush than DC coils |
| Auxiliary contacts | Count and type for feedback to PLC inputs and interlocks |
| Electrical life | Switching frequency and load type shorten contact life |
| Ambient temperature | Contactors are derated above their rated ambient |

Typical NEMA size ratings at 460 V (three-phase) are:

| NEMA size | Continuous current | Maximum motor (460 V) |
| --- | --- | --- |
| 00 | 9 A | 2 hp |
| 0 | 18 A | 5 hp |
| 1 | 27 A | 10 hp |
| 2 | 45 A | 25 hp |
| 3 | 90 A | 50 hp |
| 4 | 135 A | 100 hp |
| 5 | 270 A | 200 hp |

Typical IEC AC-3 contactor ratings at 400 V are 9 A (about 4 kW), 12 A (5.5 kW), 18 A (7.5 kW), 25 A (11 kW), and 32 A (15 kW). Manufacturer ratings vary, so confirm them from the data sheet.

#### Overload Relays

- Overload relays protect the motor from sustained overcurrent. They are normally set near the nameplate full-load current.
- Under common North American rules, the maximum trip setting is typically 125% of nameplate current for motors with a service factor of 1.15 or more (or a temperature rise of 40 °C or less), and 115% for other motors. [Inference] Verify the current rule for the applicable code edition.
- **Trip class** (10, 20, 30) is the maximum time to trip at 600% of the set current. Class 10 is common for general motors, and class 20 or 30 for high-inertia loads that have long starting times.
- Electronic overload relays add phase-loss, ground-fault, and jam protection, and communicate status to a PLC.

#### Motor Short-Circuit Protection and Coordination

- **Inverse-time circuit breakers** have a code maximum of 250% of FLC for branch-circuit short-circuit and ground-fault protection.
- **Instantaneous-trip breakers (MCPs)** are typically limited to 800% of FLC (up to 1300% for some energy-efficient designs), and they must be adjusted above the motor's inrush to prevent nuisance tripping.
- **Coordination type (IEC 60947-4-1):** Type 1 allows damage to the starter after a short circuit provided there is no danger to persons or the installation. Type 2 allows only light, easily separated contact welding, and the starter remains usable. Specify the coordination type when downtime matters.

#### Choosing a Starting Method

```mermaid
flowchart TD
    A[Motor load] --> B{Speed or process control needed?}
    B -->|Yes| C[Variable frequency drive]
    B -->|No| D{Can the supply tolerate across-the-line starting current?}
    D -->|Yes| E[Direct-on-line starter: protection, contactor, overload]
    D -->|No| F[Soft starter with bypass contactor or reduced-voltage starter]
```

Across-the-line starting current is commonly several times (often around 6 to 8 times) the full-load current, which causes voltage dips on weak supplies and mechanical shock.

#### Variable Frequency Drive (VFD) Sizing

- **Current rating:** The drive's continuous output current must be at least the motor's full-load current for the duty. Do not size from power alone, because motors with low power factor or high efficiency classes can draw different currents.
- **Duty class:** Normal duty (typically 110% overload for 60 s) suits fans and pumps. Heavy duty (typically 150% for 60 s) suits conveyors and hoists. Ratings differ by vendor.
- **Derating:** Drives are derated for ambient temperature, switching frequency, and altitude. A common vendor guideline is about 1% per 100 m above 1000 m [Unverified]; check the drive manual.
- **Input side:** Use the drive manufacturer's fuse or breaker recommendation, and add line reactors or DC chokes where supply impedance is low or harmonics matter.
- **Output side:** Cable length limits, output reactors, and dv/dt or sine filters protect motors with long cables.
- **Braking:** Add a braking resistor or regenerative unit for high-inertia or overhauling loads.
- **Heat:** Drive losses are commonly a few percent of rated power [Unverified]. Use the data-sheet value in the enclosure thermal calculation.

**Example**

A motor has a nameplate current of 21 A. The drive will be installed at 2000 m altitude, where the assumed derating is 10% (derating factor 0.9):

$$I_{drive} \geq \frac{I_{motor}}{k_{alt}} = \frac{21}{0.9} \approx 23.3\ \text{A}$$

The next standard drive size with at least 23.3 A continuous output current is selected. The actual derating curve comes from the drive manual.

### Control Power: Transformers and 24 VDC Supplies

#### Control Transformer Sizing

A control transformer steps the line voltage down to a control voltage (commonly 120 VAC). It must supply the sustained (sealed) load at all times and also the momentary inrush of coils pulling in, without letting the secondary voltage sag so far that coils fail to pick up.

For loads in VA:

$$VA_{sealed} = \sum_i n_i \, VA_{sealed,i}$$



$$VA_{worst} = VA_{sealed} + \max_i \left(VA_{inrush,i} - VA_{sealed,i}\right)$$

The transformer rating is chosen at or above both $1.25 \times VA_{sealed}$ (growth margin) and $VA_{worst}$, then verified against the manufacturer's inrush and regulation data. Standard transformers commonly state the VA available while holding a minimum secondary voltage during inrush. Overcurrent protection of control transformers follows the applicable code, such as NEC Article 430 Part VI and Article 450 in the United States, or IEC 60204-1 in IEC systems.

**Example**

| Load | Qty | Sealed VA | Inrush VA |
| --- | --- | --- | --- |
| 24 VDC power supply input (10 A supply) | 1 | 271 | 271 |
| Contactor coils | 3 | 15 | 150 |
| Pilot lights | 4 | 3 | 3 |

$$VA_{sealed} = 271 + 3(15) + 4(3) = 328\ \text{VA}$$



$$VA_{worst} = 328 + (150 - 15) = 463\ \text{VA}$$



$$\max(1.25 \times 328,\ 463) = \max(410,\ 463) = 463\ \text{VA}$$

A 500 VA transformer is the next standard size. A power supply's input power is treated as a continuous load. In practice, switch-mode supplies have their own inrush current that also needs checking.

#### 24 VDC Power Supply Sizing

The 24 VDC supply feeds the PLC rack, I/O field devices, HMI, network switches, and interposing relays. The supply output current rating should satisfy:

$$I_{PS} \geq \frac{(1 + m)\sum_i I_i}{k_{T}}$$

where $m$ is the growth margin (commonly 0.2 to 0.25) and $k_T$ is the temperature derating factor from the data sheet (1.0 when no derating applies). Use realistic simultaneous currents, not nameplate maximums, but keep conservative values for loads that can all be on together.

**Example**

| Load | Current |
| --- | --- |
| PLC CPU and backplane | 1.20 A |
| 32 PNP sensors at 20 mA | 0.64 A |
| 8 solenoid valves (3 W each) | 1.00 A |
| 8 interposing relay coils | 0.17 A |
| HMI | 0.80 A |
| Ethernet switch | 0.40 A |
| 4 analog transmitters at 20 mA | 0.08 A |
| **Total** | **4.29 A** |

With $m = 0.25$ and $k_T = 0.9$:

$$I_{PS} \geq \frac{1.25 \times 4.29}{0.9} \approx 5.96\ \text{A}$$

A 10 A supply is selected, because a 5 A model is insufficient and a 10 A model also leaves growth capacity.

**Additional power supply considerations**

- **Input current:** For supply output power $P_{out}$, efficiency $\eta$, input voltage $V_{in}$, and power factor $PF$:

$$I_{in} = \frac{P_{out}}{\eta\, V_{in}\, PF}$$

For a 10 A, 24 V (240 W) supply at 93% efficiency, 120 V input, and PF 0.95, $I_{in} \approx 2.26$ A. Size the upstream breaker for the supply's inrush, using a curve that tolerates it (C or D curve for MCBs).

- **Heat loss:** $P_{loss} = P_{out}\left(\frac{1}{\eta} - 1\right)$, which is about 18 W at 240 W output and 93% efficiency.
- **Hold-up time:** The time the output remains in regulation after input loss is a data-sheet parameter. Confirm it against the PLC's tolerance for power interruptions.
- **Redundancy:** For critical systems, use two supplies with a redundancy module and separate input feeds.
- **Separation of loads:** Isolate PLC logic power from noisy inductive loads (valves, brakes) with separate supplies or protected branches.
- **Mounting:** Respect clearance, orientation, and spacing rules for convection cooling.

#### 24 VDC Branch Protection

A power supply's fault current is limited, which affects what protective devices will trip. The loop resistance of a two-wire run is:

$$R_{loop} = \frac{2\rho L}{A}$$

**Example**

A 20 m run of 1.5 mm² copper has $R_{loop} = \frac{2 \times 0.0175 \times 20}{1.5} \approx 0.47\ \Omega$. A dead short could theoretically draw $24/0.47 \approx 51$ A, but a 10 A supply in boost mode might deliver only about 15 A. A 6 A C-curve breaker has a magnetic trip of about 60 A, so it will not trip magnetically. The supply output may collapse instead, dropping the PLC. Electronic DC protection modules, or lower-rated breakers matched to the supply's real short-circuit capability, solve this.

For voltage drop on 24 V runs, use:

$$\Delta V = \frac{2 \rho L I}{A}$$

For a 0.25 A solenoid at 40 m of 1 mm² conductor, $\Delta V = \frac{2 \times 0.0175 \times 40 \times 0.25}{1} = 0.35\ \text{V}$, which is acceptable for most 24 V loads (check the load's minimum voltage).

### PLC and I/O Selection

#### CPU and System Selection Criteria

| Criterion | Considerations |
| --- | --- |
| Performance | Scan time, instruction speed, motion and process control capability |
| Memory | Program and data memory with headroom (commonly 30% to 50% free after commissioning) [Inference] |
| I/O capacity | Local and remote I/O count, rack or slot limits |
| Communications | Industrial Ethernet protocols (EtherNet/IP, PROFINET, Modbus TCP, OPC UA), serial ports, fieldbus scanners |
| Functional extras | Integrated safety, motion, web server, data logging, cybersecurity features |
| Environment | Operating temperature range, vibration, conformal coating |
| Power | Supply voltage tolerance (commonly 24 VDC with a wide tolerance band) and current draw |
| Ecosystem | Programming software licensing, training, spares, vendor support |
| Lifecycle | Product availability horizon and migration path |

A rough scan-time budget is:

$$T_{scan} \approx T_{input} + T_{program} + T_{output} + T_{comm}$$

#### Digital Input Considerations

- **Sinking vs sourcing:** A *sinking* input accepts current flowing into its terminal from the field device and pairs with **PNP** (sourcing) sensors. A *sourcing* input supplies current to the field device and pairs with **NPN** (sinking) sensors. Mismatching the two causes an input that never turns on.
- **Voltage:** Match the module to the field voltage (24 VDC, 120 VAC, 230 VAC).
- **Filtering:** Input filter times affect noise immunity and response speed.
- **Leakage:** Two-wire sensors and long cables on AC inputs can leave residual current. Bleeder resistors or a lower-leakage sensor fix false ON states.

#### Digital Output Types

| Type | Switched load | Typical per-point current | Characteristics |
| --- | --- | --- | --- |
| Relay | AC or DC, wide voltage | About 2 A | Isolated, slow, finite mechanical life, good for mixed voltages |
| Transistor (sourcing or sinking) | DC | About 0.5 A | Fast, unlimited switching life, needs flyback protection on inductive loads |
| Triac | AC | Varies | AC-only, residual leakage, minimum load current |

Typical values are indicative. Always check per-point, per-common (group), and per-module current limits in the data sheet. Add diodes, RC snubbers, or varistors across inductive loads to protect outputs and reduce noise. For heavy loads, or where isolation is required, use interposing relays or contactors.

#### Analog I/O Considerations

- **Signal types:** 4–20 mA (preferred in noisy environments), 0–10 V, thermocouple, RTD, and strain-gauge inputs.
- **Resolution:** The smallest detectable change, in terms of the bit depth $n$, is:

$$\text{LSB} = \frac{\text{span}}{2^n}$$

For a 4–20 mA signal (16 mA span) and a 12-bit converter, $\text{LSB} = \frac{16}{4096} \approx 3.9\ \mu\text{A}$.

- **Loop compliance:** For a current loop, the supply voltage must satisfy:

$$V_{supply} \geq V_{min,xmtr} + I_{max}\left(R_{load} + R_{wire}\right)$$

For a transmitter requiring at least 12 V, a 250 Ω input, and 20 mA at full scale, $12 + 0.02 \times 250 = 17\ \text{V}$ plus wire drop, which a 24 V loop supply satisfies.

- **Isolation and shielding:** Select isolated channels where loops share grounds, and use shielded twisted-pair cable grounded at one end per the module's guidance.

#### Spare Capacity and Module Count

Counting I/O points with spare allowance:

$$N_{design} = \left\lceil N_{required}(1 + s) \right\rceil$$

where $s$ is the spare fraction (commonly 0.15 to 0.25). The module count is then $\lceil N_{design} / n_{module} \rceil$.

**Example**

| Type | Required | With 20% spare | Module size | Modules | Channels installed |
| --- | --- | --- | --- | --- | --- |
| Digital input | 60 | 72 | 32 | 3 | 96 |
| Digital output | 38 | 46 | 16 | 3 | 48 |
| Analog input | 12 | 15 | 8 | 2 | 16 |
| Analog output | 4 | 5 | 4 | 2 | 8 |

Module granularity can give extra spare channels beyond the target. Leave spare rack slots, spare terminals, and spare PLC memory for future additions.

#### Backplane and Power Budget

Each rack module draws current from the backplane, so the sum of module currents must not exceed the rack power supply rating on each rail:

$$\sum_i I_{backplane,i} \leq I_{PSU,rated}$$

Check every voltage rail separately where the platform has more than one.

#### Safety Components

When the application has safety functions (emergency stop, guards, light curtains), selection follows a risk assessment and the safety standards ISO 13849-1 (performance level) or IEC 62061 (SIL):

- Use safety-rated devices (E-stop with positive-opening contacts, safety relays, or a safety PLC) matched to the required performance level or SIL.
- The achieved performance level depends on the architecture category, diagnostic coverage, component reliability (MTTF or PFH values), and common-cause failure measures.
- Emergency stop devices are typically latching, red mushroom-head on a yellow background (ISO 13850).

### Control Devices and Relays

| Device | Selection points |
| --- | --- |
| Pushbuttons, selectors, pilot lights | Operator diameter (22.5 mm common), enclosure rating of the device, contact block type, LED voltage, color coding per applicable standard |
| Control relays | Coil voltage and type, number of poles, contact rating by load category (for example AC-15 for electromagnetic loads, DC-13 for DC electromagnets) |
| Interposing relays | Used to isolate and amplify PLC outputs; check coil current against the output's rating |
| Solid-state relays | Fast and silent; check leakage current, heat sinking, and zero-cross behavior |
| Timers and monitoring relays | Phase monitor, voltage monitor, thermistor relay as required |
| Sensors and field devices | Supply voltage, output type (PNP/NPN, analog), sensing range, enclosure rating, cable or connector type |

For small logic-level signals, contacts with low-current ratings (for example gold-plated or dedicated logic-level contact blocks) avoid unreliable switching.

### Wiring and Terminals

#### Conductor Sizing

Conductor size depends on current, insulation temperature rating, bundling, ambient temperature, and voltage drop. Typical copper conductor ampacities from the North American general-purpose table are:

| AWG | 60 °C | 75 °C | 90 °C |
| --- | --- | --- | --- |
| 14 | 15 A | 20 A | 25 A |
| 12 | 20 A | 25 A | 30 A |
| 10 | 30 A | 35 A | 40 A |
| 8 | 40 A | 50 A | 55 A |
| 6 | 55 A | 65 A | 75 A |
| 4 | 70 A | 85 A | 95 A |

- The termination's temperature rating (often 60 °C or 75 °C) limits the usable ampacity, even if the insulation is rated 90 °C.
- Panel wiring in UL 508A assemblies uses its own tabulated ampacities for internal conductors; verify against the standard.
- In IEC systems, size conductors in mm² according to IEC 60204-1 and apply the reference method and grouping factors.
- Control wiring commonly uses 16 to 18 AWG (about 0.75 to 1 mm²), and a minimum size may be mandated by the specification.
- Use finely stranded conductors (class 5 or equivalent) with ferrules for screw and spring terminals where required.

#### Wire Color Conventions

Color conventions vary by standard and edition. A commonly cited North American (NFPA 79) practice is black for line and load power conductors, red for AC control, blue for DC control, white or gray for grounded AC conductors, and green or green/yellow for protective earth. [Inference] Verify the convention required by the applicable standard and customer specification.

#### Terminal Blocks

| Parameter | Selection guidance |
| --- | --- |
| Voltage and current rating | Must exceed circuit values, including at the conductor size used |
| Wire range | Must accept the conductor size and ferrule |
| Connection technology | Screw, spring-clamp, or push-in; push-in is faster to wire and vibration-tolerant |
| Special types | Fused terminals, disconnect (knife) terminals for analog loops, ground terminals, multi-level terminals |
| Marking and accessories | End plates, jumpers, partition plates, marker strips |
| Spare capacity | Commonly 15% to 20% spare terminals [Inference] |
| SCCR | Terminal blocks used in power circuits carry their own short-circuit rating |

#### Wire Duct

Wire duct is sized by the fill ratio of conductors, with typical practice keeping fill moderate (often around 40% to 50%) so wiring remains serviceable and cooling is not blocked. [Inference] Check the specific limit in the applicable standard or duct manufacturer data.

### Enclosure Selection and Thermal Sizing

#### Enclosure Type

| Environment | North American type | IEC IP code (approximate) |
| --- | --- | --- |
| Clean indoor | NEMA Type 1 | IP20 to IP30 |
| Indoor with dust and dripping | NEMA Type 12 | IP54 |
| Indoor or outdoor, hose-directed water | NEMA Type 4 | IP65/IP66 |
| Corrosive washdown | NEMA Type 4X (stainless steel or non-metallic) | IP66 |

NEMA types and IP codes are not exact equivalents, so use the specification's requirement. Choose the material (painted steel, stainless steel, polycarbonate, fiberglass) based on corrosion, UV exposure, and cleaning chemicals.

#### Physical Sizing

- Allocate mounting plate area for all devices, wire duct, and required clearances for ventilation, wire bending radius, and service access.
- Reserve spare mounting space for future expansion (commonly 20% to 30%) [Inference].
- Verify door swing, disconnect handle interlock, and depth for deep devices (drives, power supplies, door-mounted devices).
- Keep high-power and high-noise components (drives, transformers) separated from sensitive analog and communication wiring.

#### Thermal Calculation

The cooling power required to hold the internal temperature $T_i$ above the ambient temperature $T_a$ is:

$$Q_e = P_v - k\, A\, \Delta T$$

where $P_v$ is the total heat dissipation of components in W, $k$ is the heat transmission coefficient of the enclosure material (about 5.5 W/(m²·K) is commonly quoted for painted sheet steel), $A$ is the effective heat-radiating surface in m², and $\Delta T = T_i - T_a$ in K. If $Q_e \le 0$, passive cooling suffices, and a positive $Q_e$ indicates that active cooling is needed. This simplified model applies only when $T_i > T_a$. When the ambient exceeds the allowed internal temperature, a cooling unit (air conditioner or heat exchanger) is required, not a fan.

For a wall-mounted enclosure of height $H$, width $W$, and depth $D$ (all in m), a commonly used effective-area approximation based on IEC 60890 practice is:

$$A = 1.4\,W\,(H + D) + 1.8\,D\,H$$

[Unverified] The exact formula depends on the installation arrangement (free-standing, wall-mounted, side-by-side); consult IEC 60890 or the enclosure manufacturer.

For a filter fan, the required volume flow rate in m³/h is approximately:

$$V = \frac{f\,\left(P_v - k\,A\,\Delta T\right)}{\Delta T}$$

with $f \approx 3.1$ at sea level (a factor that rises with altitude). Real filter-fan selection must also include the pressure drop of the filter and outlet, which reduces effective airflow.

**Example**

Enclosure 800 mm × 600 mm × 300 mm (H × W × D), wall-mounted, $P_v = 150$ W, $T_i = 35$ °C, $T_a = 25$ °C so $\Delta T = 10$ K:

$$A = 1.4(0.6)(0.8 + 0.3) + 1.8(0.3)(0.8) = 0.924 + 0.432 = 1.356\ \text{m}^2$$



$$Q_e = 150 - 5.5 \times 1.356 \times 10 \approx 75.4\ \text{W}$$



$$V \approx \frac{3.1 \times 75.4}{10} \approx 23.4\ \text{m}^3/\text{h}$$

A filter fan with a comfortably higher effective airflow, or a cooling unit of at least 75 W net capacity, would be selected. The result ignores solar load, stratification, and altitude.

#### Estimating Heat Dissipation

| Source | Estimate |
| --- | --- |
| Power supplies | $P_{out}(1/\eta - 1)$ |
| VFDs | A few percent of rated power; use the data sheet |
| Contactors and relays | Coil power plus contact losses; use the data sheet |
| PLC modules | Per-module dissipation in the data sheet |
| Transformers | No-load plus load losses; use the data sheet |
| Terminals and conductors | Usually small except at high currents |

[Inference] Device loss figures vary widely by product and load, so replace any rule-of-thumb value with data-sheet numbers before final enclosure and cooler selection.

**Cold and humid environments:** Add anti-condensation heaters with thermostats or hygrostats where the panel will see low temperatures or condensation, and select components rated for the minimum ambient temperature.

### Environment, Approvals, and Lifecycle

- **Ambient and altitude:** Check the operating temperature range, and derate power devices for altitude and elevated temperature.
- **Vibration and shock:** Use components rated for the application (for example on mobile equipment or near presses) and mount them securely.
- **Contaminants:** Apply conformal-coated modules or filtered enclosures in corrosive or dusty atmospheres.
- **Hazardous areas:** Panels or devices in classified locations (for example Class I Division 2, or ATEX/IECEx zones) require appropriately certified equipment and installation methods.
- **Approvals:** Confirm that components carry the required marks (UL Listed or Recognized, cULus, CE, UKCA, CSA, and so on). UL 508A panels generally require listed or recognized components used within their ratings.
- **Surge and power quality:** Consider surge protective devices at the incoming supply, line filters, and the risk of voltage sags, and size accordingly.
- **Availability and lifecycle:** Check lead times, product lifecycle status, standardization with existing plant equipment, spare parts strategy, and local support.
- **Total cost:** Include installation effort, spares, training, and downtime risk, not only purchase price.

### Worked Calculation Script

The following Python helper reproduces the sizing calculations used in the examples above. It is a documentation aid and does not replace manufacturer tools or code review.

```python
import math

def size_power_supply(loads_a, margin=0.25, derate=1.0,
                      standard=(2.5, 5, 10, 20, 40)):
    total = sum(loads_a.values())
    required = total * (1 + margin) / derate
    chosen = next(s for s in standard if s >= required)
    return total, required, chosen

def size_control_transformer(items, margin=0.25,
                             standard=(100, 150, 250, 300, 500, 750, 1000, 1500)):
    # items: list of (name, qty, sealed_va, inrush_va)
    sealed = sum(q * s for _, q, s, _ in items)
    worst = sealed + max(i - s for _, _, s, i in items)
    required = max(sealed * (1 + margin), worst)
    chosen = next(t for t in standard if t >= required)
    return sealed, worst, chosen

def enclosure_area_wall(h, w, d):
    return 1.4 * w * (h + d) + 1.8 * d * h

def cooling_requirement(pv, area, t_in, t_amb, k=5.5, f=3.1):
    dt = t_in - t_amb
    qe = pv - k * area * dt
    fan_flow = f * qe / dt if qe > 0 else 0.0
    return qe, fan_flow

def io_modules(required, spare, module_size):
    design = math.ceil(round(required * (1 + spare), 6))
    modules = math.ceil(design / module_size)
    return design, modules, modules * module_size

if __name__ == "__main__":
    loads = {
        "plc_rack": 1.20, "di_sensors": 0.64, "solenoids": 1.00,
        "interposing_relays": 0.17, "hmi": 0.80,
        "ethernet_switch": 0.40, "analog_transmitters": 0.08,
    }
    total, req, chosen = size_power_supply(loads, derate=0.9)
    print(f"24 VDC load total    : {total:.2f} A")
    print(f"Required rating      : {req:.2f} A")
    print(f"Selected supply      : {chosen} A")

    items = [
        ("24V PSU", 1, 271, 271),
        ("Contactor coils", 3, 15, 150),
        ("Pilot lights", 4, 3, 3),
    ]
    sealed, worst, tx = size_control_transformer(items)
    print(f"Sealed load          : {sealed} VA")
    print(f"Worst-case inrush    : {worst} VA")
    print(f"Selected transformer : {tx} VA")

    area = enclosure_area_wall(0.8, 0.6, 0.3)
    qe, flow = cooling_requirement(150, area, 35, 25)
    print(f"Enclosure area       : {area:.2f} m2")
    print(f"Required cooling     : {qe:.1f} W")
    print(f"Fan airflow          : {flow:.1f} m3/h")

    for name, req_pts, size in [("DI", 60, 32), ("DO", 38, 16),
                                ("AI", 12, 8), ("AO", 4, 4)]:
        d, m, ch = io_modules(req_pts, 0.20, size)
        print(f"{name}: required {req_pts}, with spare {d}, "
              f"{m} x {size}-ch modules ({ch} channels)")
```

**Output**

```text
24 VDC load total    : 4.29 A
Required rating      : 5.96 A
Selected supply      : 10 A
Sealed load          : 328 VA
Worst-case inrush    : 463 VA
Selected transformer : 500 VA
Enclosure area       : 1.36 m2
Required cooling     : 75.4 W
Fan airflow          : 23.4 m3/h
DI: required 60, with spare 72, 3 x 32-ch modules (96 channels)
DO: required 38, with spare 46, 3 x 16-ch modules (48 channels)
AI: required 12, with spare 15, 2 x 8-ch modules (16 channels)
AO: required 4, with spare 5, 2 x 4-ch modules (8 channels)
```

### Selection Records and Verification Checklist

Keep a calculation record and a verification checklist for every panel so that design reviews and future modifications can trace why each part was chosen.

| Check | Verified against |
| --- | --- |
| Disconnect and feeder protection sized for load and code | Load schedule, applicable electrical code |
| Interrupting ratings and panel SCCR at or above available fault current | Fault current data, component SCCR data |
| Motor starters, overloads, and drives matched to motor nameplates | Motor list, manufacturer selection tables |
| Control transformer VA includes inrush | Coil data, transformer regulation data |
| 24 VDC supply current includes margin and derating | Load table, power supply data sheet |
| DC branch protection will trip on a short circuit | Supply short-circuit capability, loop resistance |
| PLC I/O count includes spare capacity | I/O list, module sizes |
| Backplane current within rack supply capacity | Module data sheets |
| Voltage drop acceptable on long runs | Cable lengths, load minimum voltage |
| Enclosure rating and size match environment and layout | Environmental requirements, 3D or 2D layout |
| Heat load handled by passive or active cooling | Component loss data, thermal calculation |
| Approvals and markings present | Specification, component certificates |
| Parts available with acceptable lead time and lifecycle status | Supplier data |

### Common Pitfalls

- Sizing from nameplate power ratings without checking actual currents, inrush, and duty
- Using AC-rated breakers or contactors on DC circuits
- Forgetting that panel SCCR is limited by the weakest component
- Ignoring transformer or power supply inrush and starting transients
- Choosing 24 VDC branch protection that the power supply cannot trip
- Mismatching sinking and sourcing I/O with PNP and NPN sensors
- Omitting spare I/O, spare terminals, and spare space for expansion
- Overloading a PLC output beyond its per-point or per-common limit
- Ignoring heat dissipation until the enclosure is already purchased
- Applying derating for altitude and temperature to the wrong device (or not at all)
- Selecting components with no approvals, or a mix of incompatible approvals, for the target market
- Relying on single-source parts with long lead times or approaching end of life

**Key Points**

- Selection follows the power path: incoming supply, protection, motor control, control power, PLC and I/O, wiring, then enclosure and thermal.
- Protective device ratings, interrupting ratings, and the panel SCCR must be verified against the available fault current.
- Motor circuits use table or nameplate current as the code requires, and starters, overloads, and drives are sized from that current with the correct duty, derating, and coordination type.
- Control transformers are sized for both sealed load and inrush, and 24 VDC supplies are sized for load, growth margin, and temperature derating.
- PLC selection balances performance, memory, communication, I/O counts with spare capacity, and compatibility of sinking/sourcing and signal types.
- Thermal sizing needs a heat-loss total from data sheets, and a cooling solution is selected only after checking the temperature difference and enclosure area.
- Documentation of calculations and data-sheet values supports review, compliance, and later modification.

**Conclusion**

Component selection and sizing converts the electrical requirements of a machine or process into a defensible bill of materials. The work is iterative: protective ratings affect component choices, component losses affect enclosure cooling, and short-circuit ratings can force a return to earlier decisions. A disciplined process uses complete design inputs, conservative but realistic calculations, data-sheet verification, spare capacity, and records of every assumption. The calculations here are simplified, and the final design must be validated against the applicable codes, standards, and manufacturer documentation for the specific equipment and jurisdiction.

**Related Topics**

- Short-circuit and arc-flash studies for control panels
- UL 508A panel certification and SCCR evaluation methods
- NFPA 79 and IEC 60204-1 requirements for machine electrical equipment
- Motor starting methods, soft starters, and VFD application engineering
- Harmonics, line reactors, and EMC practices for drive installations
- PLC I/O addressing, sinking and sourcing wiring, and analog signal conditioning
- Functional safety architecture and safety component selection (ISO 13849-1, IEC 62061)
- Enclosure thermal management, cooling unit selection, and IEC 60890
- Wire and cable selection, grounding, shielding, and labeling practices
- Component lifecycle management, standardization, and spare parts strategy