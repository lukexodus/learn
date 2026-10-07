## Water and Wastewater Systems


### Overview and Scope

Water and wastewater utilities treat and move water for drinking supply, collect used water, and return it to the environment safely. Their automation differs from other industrial sectors in six ways:

- **Geographic dispersion**: pump stations, wells, tanks, valves, and meters are spread across hundreds of square kilometers, so wide-area telemetry carries most of the supervisory traffic.
- **Slow process dynamics**: levels, flows, and chemical residuals change over minutes to hours. A scan period of 1 to 10 s is usually enough, so deterministic hard-real-time networking matters less than reliability, security, and bandwidth economy.
- **Public-health and environmental consequence**: dosing errors, loss of disinfection, overflows, and loss of pressure have direct health and regulatory impacts.
- **Remote, resource-limited sites**: solar/battery power, lightning exposure, flooding, corrosion, and hazardous (explosive/toxic gas) classified areas such as wet wells.
- **Mixed-vintage assets**: 30 to 50 year infrastructure with serial Modbus RTUs next to modern IP-based PLCs.
- **Small teams**: many utilities have little dedicated OT security or network staff, which shapes the threat landscape.

**Key Points**

- Most water SCADA systems combine field instrumentation (4–20 mA/HART, Modbus RTU), site PLCs on industrial Ethernet, and a wide-area link (licensed or ISM-band radio, cellular, fiber, satellite) to a central SCADA and historian.
- Report-by-exception protocols (DNP3, MQTT Sparkplug B, IEC 60870-5-104) reduce radio and cellular load compared to continuous polling.
- Remote sites must run **autonomously** when communications fail. Safe local fallback logic and independent hardwired protection are core design requirements.
- Process math (mass balance, hydraulics, disinfection kinetics, link budgets) directly drives communication design, for example polling rate, deadbands, and radio coverage.
- Internet-exposed HMIs/PLCs, default credentials, and always-on remote desktop are the dominant real-world attack paths.

### System Architecture

#### Drinking Water Supply Chain

1. **Source**: surface water (rivers, reservoirs), groundwater (wells), or desalination.
2. **Intake and raw water pumping**: screens, intake pumps (often VFD-driven), raw water quality monitoring.
3. **Treatment**: coagulation, flocculation, sedimentation or dissolved air flotation, filtration, disinfection (chlorine, chloramine, UV, ozone), and pH/corrosion control.
4. **Clearwell and high-service pumping**: storage for contact time and pumping into the network.
5. **Transmission and distribution**: mains, booster stations, pressure-reducing valves (PRVs), elevated and ground tanks, pressure zones, and district metered areas (DMAs).
6. **Customers**: meters (increasingly AMI) and service connections.

#### Wastewater Chain

1. **Collection**: gravity sewers, force mains, lift (pump) stations, combined sewer overflow (CSO) structures.
2. **Preliminary treatment (headworks)**: screening, grit removal, flow measurement.
3. **Primary treatment**: settling of solids.
4. **Secondary treatment**: biological treatment (commonly activated sludge) with aeration and clarification.
5. **Tertiary/advanced treatment**: nutrient removal, filtration.
6. **Disinfection and discharge/reuse**: UV or chlorination (with dechlorination), effluent compliance monitoring.
7. **Solids handling**: thickening, anaerobic digestion (biogas, often combined heat and power), dewatering, disposal.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 445" width="100%" role="img" aria-labelledby="wws-title wws-desc" font-family="sans-serif" font-size="12">
<title id="wws-title">Water and Wastewater Process Chains and Communication Layers (svg_diagram)</title>
<desc id="wws-desc">Two process chains, drinking water and wastewater, with field, site, and wide-area communication layers feeding a central SCADA and historian, plus a security overlay.</desc>
<text x="460" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Water and Wastewater Process Chains and Communication Layers (svg_diagram)</text>
<text x="20" y="48" font-weight="bold" fill="currentColor">Drinking water supply chain</text>
<rect x="20" y="56" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="100" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Source and Intake</text>
<text x="100" y="102" text-anchor="middle" font-size="11" fill="currentColor">Wells, rivers, reservoirs</text>
<rect x="200" y="56" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="280" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Treatment Plant</text>
<text x="280" y="102" text-anchor="middle" font-size="11" fill="currentColor">Coagulation to disinfection</text>
<rect x="380" y="56" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="460" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Storage and Pumping</text>
<text x="460" y="102" text-anchor="middle" font-size="11" fill="currentColor">Clearwell, high-service</text>
<rect x="560" y="56" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="640" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Distribution Network</text>
<text x="640" y="102" text-anchor="middle" font-size="11" fill="currentColor">Mains, PRVs, tanks</text>
<rect x="740" y="56" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="820" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Customers</text>
<text x="820" y="102" text-anchor="middle" font-size="11" fill="currentColor">Meters, AMI</text>
<line x1="180" y1="88" x2="198" y2="88" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="360" y1="88" x2="378" y2="88" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="540" y1="88" x2="558" y2="88" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="720" y1="88" x2="738" y2="88" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<text x="20" y="146" font-weight="bold" fill="currentColor">Wastewater chain</text>
<rect x="20" y="154" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="100" y="180" text-anchor="middle" font-weight="bold" fill="currentColor">Collection</text>
<text x="100" y="200" text-anchor="middle" font-size="11" fill="currentColor">Sewers, lift stations, CSO</text>
<rect x="200" y="154" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="280" y="180" text-anchor="middle" font-weight="bold" fill="currentColor">Headworks</text>
<text x="280" y="200" text-anchor="middle" font-size="11" fill="currentColor">Screening, grit, flow</text>
<rect x="380" y="154" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="460" y="180" text-anchor="middle" font-weight="bold" fill="currentColor">Biological Treatment</text>
<text x="460" y="200" text-anchor="middle" font-size="11" fill="currentColor">Aeration, DO control</text>
<rect x="560" y="154" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="640" y="180" text-anchor="middle" font-weight="bold" fill="currentColor">Disinfection, Discharge</text>
<text x="640" y="200" text-anchor="middle" font-size="11" fill="currentColor">UV or chlorine, permit data</text>
<rect x="740" y="154" width="160" height="64" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="820" y="180" text-anchor="middle" font-weight="bold" fill="currentColor">Solids Handling</text>
<text x="820" y="200" text-anchor="middle" font-size="11" fill="currentColor">Digesters, biogas, dewatering</text>
<line x1="180" y1="186" x2="198" y2="186" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="360" y1="186" x2="378" y2="186" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="540" y1="186" x2="558" y2="186" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<line x1="720" y1="186" x2="738" y2="186" stroke="currentColor" stroke-width="2" marker-end="url(#wws-arr)" />
<rect x="20" y="240" width="280" height="90" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="160" y="260" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Field level</text>
<text x="160" y="280" text-anchor="middle" font-size="11" fill="currentColor">4-20 mA / HART, Modbus RTU (RS-485)</text>
<text x="160" y="298" text-anchor="middle" font-size="11" fill="currentColor">SDI-12, PROFIBUS PA, pulse outputs</text>
<text x="160" y="316" text-anchor="middle" font-size="11" fill="currentColor">WirelessHART, ISA100.11a</text>
<rect x="320" y="240" width="280" height="90" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="460" y="260" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Site networks</text>
<text x="460" y="280" text-anchor="middle" font-size="11" fill="currentColor">EtherNet/IP, PROFINET, Modbus TCP</text>
<text x="460" y="298" text-anchor="middle" font-size="11" fill="currentColor">Ring redundancy: MRP, DLR, RSTP, PRP</text>
<text x="460" y="316" text-anchor="middle" font-size="11" fill="currentColor">OPC UA to plant historian</text>
<rect x="620" y="240" width="280" height="90" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="760" y="260" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Wide-area telemetry</text>
<text x="760" y="280" text-anchor="middle" font-size="11" fill="currentColor">Licensed and ISM radio, LTE / LTE-M / NB-IoT</text>
<text x="760" y="298" text-anchor="middle" font-size="11" fill="currentColor">LoRaWAN, fiber, microwave, satellite</text>
<text x="760" y="316" text-anchor="middle" font-size="11" fill="currentColor">DNP3, Modbus, MQTT Sparkplug B</text>
<line x1="160" y1="330" x2="160" y2="348" stroke="currentColor" marker-start="url(#wws-arr)" marker-end="url(#wws-arr)" />
<line x1="460" y1="330" x2="460" y2="348" stroke="currentColor" marker-start="url(#wws-arr)" marker-end="url(#wws-arr)" />
<line x1="760" y1="330" x2="760" y2="348" stroke="currentColor" marker-start="url(#wws-arr)" marker-end="url(#wws-arr)" />
<rect x="20" y="348" width="880" height="40" rx="6" fill="currentColor" fill-opacity="0.14" stroke="currentColor" />
<text x="460" y="373" text-anchor="middle" font-weight="bold" fill="currentColor">Central SCADA, historian, and compliance reporting (DNP3, Modbus, OPC UA, MQTT)</text>
<rect x="20" y="398" width="880" height="32" rx="6" fill="none" stroke="currentColor" stroke-dasharray="2 3" />
<text x="460" y="419" text-anchor="middle" fill="currentColor">Security overlay: IEC 62443 zones and conduits, VPN with MFA, segmentation, offline PLC backups</text>
</svg>

#### SCADA Reference Architecture

```mermaid
flowchart LR
    SENS["Field instruments: level, flow, pressure, analyzers"] --> PLC["Site PLC or RTU"]
    PLC -->|"Ethernet or serial"| COMM["Site communications gateway or radio / cellular modem"]
    COMM -->|"DNP3, Modbus, MQTT Sparkplug B over VPN"| FEP["Front-end processor / SCADA server"]
    FEP --> HMI["Operator HMI clients"]
    FEP --> HIST["Historian"]
    HIST --> LIMS["LIMS and compliance reporting"]
    HIST --> ANALYTICS["Analytics, hydraulic model calibration"]
    PLC --> LOCALHMI["Local HMI and independent hardwired interlocks"]
```

### Process Instrumentation and Control Points

#### Drinking Water Treatment

| Stage | Typical measurements | Actuators / equipment | Typical interfaces |
| --- | --- | --- | --- |
| Intake / raw water | Level, flow, turbidity, pH, conductivity | VFD raw water pumps, screens, gates | 4–20 mA, Modbus RTU, DNP3 to central SCADA |
| Coagulation / flocculation | Coagulant flow, pH, streaming current or turbidity, mixer speed | Chemical metering pumps, mixers | 4–20 mA, Modbus |
| Sedimentation / flotation | Sludge blanket level, turbidity, flow | Scrapers, sludge pumps | 4–20 mA, discrete I/O |
| Filtration | Filter head loss, effluent turbidity (per filter), flow, particle counts | Filter valves, backwash pumps, air scour blowers | PLC sequences, EtherNet/IP or PROFINET I/O |
| Disinfection | Free/total chlorine residual, pH, temperature, flow, UV intensity and transmittance | Hypochlorite pumps, chlorinators, UV reactors, ozone generators | Analyzers on Modbus or 4–20 mA |
| Clearwell / high-service | Level, discharge pressure, flow, motor current | VFD pumps, valves | PLC, Modbus TCP, DNP3 |
| Distribution | Pressure, flow, tank level, chlorine residual, valve position | PRVs, booster pumps, tank inlet/outlet valves | DNP3, Modbus over radio or cellular |

#### Wastewater Collection and Treatment

| Stage | Typical measurements | Actuators / equipment |
| --- | --- | --- |
| Lift stations | Wet well level, pump run/fail, discharge flow, power status, intrusion, H₂S | Submersible pumps (often VFD), isolation valves |
| Headworks | Channel level, flow (flume or meter), screen differential level | Bar screens, grit removal, conveyors |
| Primary | Sludge blanket level, flow | Clarifier drives, sludge pumps |
| Secondary (activated sludge) | Dissolved oxygen (DO), ammonium, nitrate, ORP, MLSS, airflow, RAS/WAS flow | Blowers, air valves, mixers, RAS/WAS pumps |
| Tertiary / filtration | Turbidity, head loss, phosphorus | Filters, chemical feed |
| Disinfection | UV intensity/transmittance or chlorine residual plus dechlorination, flow | UV banks, chemical feed |
| Solids | Digester temperature, pH, gas flow, level, polymer dose | Thickeners, digesters, centrifuges, CHP engines |

#### Instrument Signal Types

| Interface | Characteristics | Typical use |
| --- | --- | --- |
| 4–20 mA analog (with HART overlay) | Two-wire loop-powered, live zero, long cable runs | Pressure, level, flow transmitters, analyzers |
| Modbus RTU over RS-485 | Multidrop serial, up to 247 addresses (practical limits lower) | Analyzers, magmeters, VFDs, power meters |
| SDI-12 | Low-power 1200 baud serial for environmental sensors | Remote hydrological and groundwater sensors |
| PROFIBUS PA / Foundation Fieldbus H1 | Digital, intrinsically safe-capable, bus-powered | Treatment plant process instrumentation |
| WirelessHART (IEC 62591) / ISA100.11a (IEC 62734) | Self-organizing wireless mesh | Retrofit monitoring where cabling is impractical |
| Pulse outputs | Count per volume, e.g., 1 pulse per m³ | Meters, totalizers |

The 4–20 mA scaling is linear with a live zero at 4 mA, which allows broken-wire detection:

$$x = x_{min} + \frac{I - 4}{16}\,(x_{max} - x_{min})$$

The NAMUR NE43 convention treats roughly 3.8 to 20.5 mA as a valid measurement range, and signals at or below about 3.6 mA, or at or above about 21 mA, as instrument failure indications. Configure alarm limits accordingly.

#### Flow Measurement Notes

- **Electromagnetic flowmeters** need a full, conductive pipe and are common for treated water and force mains.
- **Ultrasonic transit-time meters** (clamp-on or inline) suit retrofits and large pipes.
- **Differential pressure** devices (Venturi, orifice) are used for air and some water applications.
- **Open channel flow** (wastewater headworks, effluent) is calculated from level using a primary element such as a Parshall flume, with a typical form $Q = k\,h^n$, where the coefficients depend on flume geometry.

### Control Strategies

#### Fundamental Loop: PID

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right)$$

Water processes often have large **transport delays** (dead time). Chemical injected at a plant inlet reaches an analyzer only after the pipe fill time:

$$\theta = \frac{V_{pipe}}{Q}$$

Long dead time limits achievable feedback gain, so conservative tuning, feedforward, or a Smith predictor are common.

#### Disinfection Dosing

Chlorine feed is usually **flow-paced** (feedforward) with **residual trim** (feedback):

$$\dot{m}_{Cl} = Q \cdot D, \qquad D = D_{demand} + C_{residual}$$

For a flow $Q$ in m³/h and a dose $D$ in g/m³ (equivalent to mg/L), the feed rate in g/h is $Q \cdot D$. A residual analyzer corrects the dose multiplier slowly, because of the transport delay.

Disinfection effectiveness for chemical disinfectants is commonly expressed as the CT value:

$$CT = C \cdot T_{10}, \qquad T_{10} = BF \cdot \frac{V}{Q}$$

Here $C$ is the residual concentration (mg/L), $T_{10}$ is the time (min) for the fastest 10% of the water to pass through the contactor, $BF$ is the baffling factor (hydraulic efficiency), $V$ is the contactor volume, and $Q$ is the flow. The required CT depends on the target organism, temperature, and pH, and is set by regulation.

For UV disinfection, the delivered dose is the product of intensity and exposure time:

$$D_{UV} = I \cdot t \quad (\text{mJ/cm}^2)$$

Kinetics models such as Chick–Watson describe log inactivation as $\log_{10}\frac{N_0}{N}$ with $\ln\frac{N}{N_0} = -k\,C^n\,t$.

**Note**: these are simplified models. Regulatory compliance uses jurisdiction-specific methods and tables.

#### Pump Station Control

Lift stations and booster stations typically implement:

- **Level-based staging**: start lead pump at a lead-on level, lag pump at a higher level, stop at a low level.
- **Lead/lag/standby alternation** to equalize wear.
- **VFD level control**: PID on wet well level or discharge pressure to avoid frequent starts.
- **Limits**: minimum run time, maximum starts per hour, anti-rag/cleaning cycles for wastewater pumps.
- **Interlocks**: low suction pressure, high motor temperature, seal leak, high discharge pressure.
- **Independent high-level float** hardwired to start a pump (or alarm) even if the PLC or level transmitter fails.
- **Energy-aware scheduling**: shifting pumping into lower-tariff periods while respecting storage limits.

Tank and wet well mass balance, which drives staging and telemetry design:

$$A\frac{dh}{dt} = Q_{in} - Q_{out}$$

The rate of level change gives the available time-to-overflow, which determines how fast an alarm must reach an operator. For example, a wet well of area $A = 12\,\text{m}^2$ with a net inflow of $0.05\,\text{m}^3/\text{s}$ rises at $dh/dt = 0.05/12 \approx 4.2\,\text{mm/s}$, or about 15 m/h.

Pump affinity laws (for VFD speed $N$ changes, ideal conditions):

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

Hydraulic and shaft power:

$$P_{hyd} = \rho g Q H, \qquad P_{shaft} = \frac{\rho g Q H}{\eta}$$

#### Aeration Control

Aeration commonly accounts for roughly 40 to 60% of a conventional activated sludge plant's electricity use, though the share varies widely by plant. Typical control architectures:

- **DO cascade**: a DO controller sets an airflow setpoint, and an airflow controller manipulates the valve or blower.
- **Most-open-valve logic**: blower discharge pressure is lowered until the most-open air valve is nearly fully open, minimizing throttling losses.
- **Ammonia-based aeration control (ABAC)**: DO setpoints are adjusted by effluent or in-basin ammonium measurements.

Solids retention time, a key process parameter, is:

$$\theta_c = \frac{V X}{Q_w X_w + Q_e X_e}$$

where $V$ is the reactor volume, $X$ is the mixed liquor suspended solids concentration, $Q_w X_w$ is the wasted solids mass flow, and $Q_e X_e$ is the solids lost in effluent.

#### Filter Backwash Sequencing

Filter backwashes are PLC-driven state machines, triggered by head loss, effluent turbidity, or run time.

```mermaid
stateDiagram-v2
    [*] --> Filtering
    Filtering --> BackwashRequest: head loss, turbidity, or run time limit reached
    BackwashRequest --> Drain: backwash pump and blower available
    Drain --> AirScour: water level lowered to setpoint
    AirScour --> WaterWash: air scour time elapsed
    WaterWash --> Settle: wash volume or time reached
    Settle --> FilterToWaste: rest time elapsed
    FilterToWaste --> Filtering: effluent turbidity below limit
    BackwashRequest --> Filtering: request cancelled
```

#### Pressure Management in Distribution

- **PRV control**: fixed outlet setpoint, flow-modulated, or time-modulated, to reduce pressure (and leakage) during low demand.
- **Pump speed control to an index point**: hold the pressure at a critical node by adjusting booster speed.
- **Tank turnover management**: control fill and draw cycles to limit **water age**, which affects disinfectant residual and quality.

### Communication Architecture

#### Layered View

| Layer | Examples | Typical protocols and media |
| --- | --- | --- |
| Field | Transmitters, analyzers, actuators | 4–20 mA/HART, Modbus RTU, SDI-12, PROFIBUS PA, WirelessHART |
| Control | PLCs, RTUs, drives | EtherNet/IP (CIP), PROFINET, Modbus TCP, vendor I/O buses |
| Site network | Plant switches, HMI, local historian | Industrial Ethernet rings (MRP, DLR, RSTP), OPC UA |
| Wide-area | Remote sites to central SCADA | DNP3, Modbus, IEC 60870-5-104, MQTT Sparkplug B over radio, cellular, fiber |
| Enterprise | Historian, LIMS, CMMS, GIS, hydraulic models | OPC UA, OPC HDA, SQL, REST, MQTT |

Ring redundancy protocols refresher:

- **MRP** (Media Redundancy Protocol, IEC 62439-2) is used with PROFINET. Default recovery is about 200 ms, with optional profiles near 500, 30, and 10 ms.
- **DLR** (Device Level Ring) is the EtherNet/IP ring protocol.
- **RSTP** (IEEE 802.1D-2004) is the general-purpose option, with convergence from hundreds of milliseconds to seconds.
- **PRP** (Parallel Redundancy Protocol, IEC 62439-3) uses two independent networks with zero recovery time.

#### Protocol Overview

| Protocol | Default port | Strengths | Typical water use |
| --- | --- | --- | --- |
| Modbus RTU | Serial | Simple, ubiquitous, low overhead | Analyzers, flowmeters, VFDs, RTUs over radio |
| Modbus TCP | 502/TCP | Same register model over IP | PLC-to-instrument, plant SCADA links |
| DNP3 (IEEE 1815) | 20000 | Report-by-exception, time-stamped events, unsolicited responses, secure authentication option | Remote lift stations, tanks, pressure sites |
| IEC 60870-5-104 | 2404/TCP | Event-driven, time-tagged | Utilities using IEC ecosystems (common outside North America) |
| EtherNet/IP (CIP) | 44818 (explicit), 2222/UDP (implicit I/O) | Real-time I/O, device profiles | Plant I/O, drives |
| PROFINET | Layer 2 RT | Deterministic I/O, diagnostics | Plant I/O, motor control centers |
| OPC UA | 4840 | Information modeling, security, historical access | Plant-to-enterprise integration |
| MQTT / Sparkplug B | 1883, 8883 (TLS) | Lightweight pub/sub, birth/death state, outbound-only connections | Cellular remote sites, IIoT, cloud integration |
| LoRaWAN, NB-IoT, LTE-M | Carrier or private network | Low power, wide area | Metering, level sensors, non-critical monitoring |

#### Modbus RTU Essentials

A Modbus RTU frame is: address (1 byte), function code (1 byte), data, and CRC-16 (2 bytes, low byte first). Frames are delimited by a silent interval of at least 3.5 character times (for baud rates up to 19200).

- **Common function codes**: 01 read coils, 02 read discrete inputs, 03 read holding registers, 04 read input registers, 05 write single coil, 06 write single register, 15 write multiple coils, 16 write multiple registers.
- **Exception response**: the function code with 0x80 added, followed by an exception code (01 illegal function, 02 illegal data address, 03 illegal data value, 04 slave device failure, 06 slave device busy).
- **Addressing pitfalls**: documentation uses 1-based "4xxxx" register notation, while the wire protocol uses a 0-based offset. Registers hold 16 bits, so 32-bit floats and totalizers span two registers, and **word order** (ABCD, CDAB, and so on) varies by vendor.
- **Totalizers** should be 32-bit or 64-bit unsigned. Rollover handling must be explicit in the SCADA logic.

#### DNP3 for Remote Water Sites

DNP3 is an event-oriented SCADA protocol with three key mechanisms:

- **Data classes**: Class 0 is static current values, and Classes 1, 2, and 3 are prioritized event buffers. An **integrity poll** reads Class 0, and **event polls** read Classes 1 to 3.
- **Unsolicited responses**: an outstation sends events without waiting for a poll, subject to master confirmation. This reduces latency and bandwidth.
- **Time-stamped events** preserve the order of occurrences (for example power loss, then pump trip, then high level) even if communications were interrupted.

Design guidance for radio networks:

- **Multidrop polled** networks are deterministic but slow as the number of sites grows.
- **Unsolicited reporting** is efficient but can cause collisions when many sites report at once (for example after a regional power outage). Use randomized back-off, staggered retry timers, or tiered radio repeaters.
- Set **deadbands** and **time-based reporting** for analogs so that noise does not consume bandwidth: report when $|x - x_{last}| > \delta$, or at a maximum interval.

```mermaid
sequenceDiagram
    participant RTU as Lift Station RTU (Outstation)
    participant RAD as Radio Network
    participant M as SCADA Master
    participant OP as Operator HMI
    RTU->>RTU: Wet well level crosses high-high setpoint
    RTU->>RAD: Unsolicited response (Class 1 event, time-stamped)
    RAD->>M: Deliver event
    M-->>RTU: Application confirm
    M->>OP: Raise alarm with source timestamp
    M->>RTU: Event poll (read Class 1, 2, 3)
    RTU-->>M: Remaining buffered events (pump start, power status)
    OP->>M: Acknowledge alarm and command pump run
    M->>RTU: Select-before-operate or direct operate
    RTU-->>M: Control status response
```

#### MQTT Sparkplug B for IIoT Telemetry

Sparkplug B (an Eclipse Foundation specification) defines an MQTT topic namespace, a Protocol Buffers payload format, and session state management for industrial data. Its birth and death certificates let the SCADA host know which nodes and devices are online and what metrics they publish.

Topic structure: `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`

| Message type | Meaning |
| --- | --- |
| `NBIRTH` / `NDEATH` | Edge node connects / disconnects (death sent as the MQTT last will) |
| `DBIRTH` / `DDEATH` | Device under an edge node comes online / offline |
| `NDATA` / `DDATA` | Metric changes (report-by-exception) |
| `NCMD` / `DCMD` | Commands to a node or device |
| `STATE` | SCADA host application online state (topic `spBv1.0/STATE/<host_id>`) |

**Example**

Topics for a lift station and an illustrative payload (JSON shown for readability, since the real encoding is Protobuf):

```text
spBv1.0/WaterUtility/NBIRTH/LiftStation_12
spBv1.0/WaterUtility/DBIRTH/LiftStation_12/WetWellRTU
spBv1.0/WaterUtility/DDATA/LiftStation_12/WetWellRTU
spBv1.0/WaterUtility/DCMD/LiftStation_12/WetWellRTU
spBv1.0/WaterUtility/NDEATH/LiftStation_12
spBv1.0/STATE/ScadaHost01
```

```json
{
  "timestamp": 1790000000000,
  "seq": 42,
  "metrics": [
    {"name": "WetWell/Level_m", "datatype": "Float", "value": 1.37, "timestamp": 1789999999000},
    {"name": "Pumps/P1/Run", "datatype": "Boolean", "value": true},
    {"name": "Pumps/P1/Current_A", "datatype": "Float", "value": 18.4},
    {"name": "Power/Utility_OK", "datatype": "Boolean", "value": true}
  ]
}
```

Practical considerations:

- Edge nodes connect **outbound** to a broker, which avoids inbound firewall rules on cellular links.
- Use TLS (port 8883) with client certificates, and consider QoS 1 for important data.
- Edge nodes buffer data during outages and publish with source timestamps. Define buffer depth and replay behavior in the design.

#### Time Synchronization and Event Order

Accurate source timestamps matter for event correlation (for example distinguishing a power failure from a communications failure) and for regulatory records. Common approaches are SNTP/NTP for plant networks, DNP3 time-sync commands for outstations, and GNSS receivers at major sites. Remote RTUs should timestamp events locally and send those timestamps, rather than relying on the arrival time at the master.

### Remote Telemetry Design

#### RTU and PLC Site Design

- **Power**: solar plus battery systems sized for worst-case autonomy. Low-power modes extend battery life, with daily energy $E_{day} = P_{avg} \times 24\,\text{h}$ and battery capacity sized for the required days of autonomy with depth-of-discharge limits.
- **Protection**: surge arrestors on power, antenna, and instrument lines, with careful grounding and bonding. Lightning is a leading cause of remote site failures.
- **Environment**: NEMA 4X / IP66 enclosures where corrosive or wet, and intrinsically safe barriers or approved equipment for classified areas (wet wells can contain methane and hydrogen sulfide).
- **Autonomy**: local control logic that continues safely on loss of communications, with a defined fail-safe state and a communications-loss alarm raised at the master via heartbeat timeout.
- **Local data logging**: store-and-forward buffers for events and trends.
- **Watchdogs**: hardware watchdogs and automatic recovery after power loss, with controlled restart sequencing to avoid simultaneous pump starts across sites.

#### Radio Link Engineering

Free-space path loss (distance $d$ in km, frequency $f$ in MHz):

$$FSPL = 20\log_{10}(d) + 20\log_{10}(f) + 32.44 \quad (\text{dB})$$

Received signal level and fade margin:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{cable} - FSPL, \qquad M_{fade} = P_{rx} - S_{rx}$$

where $S_{rx}$ is receiver sensitivity at the chosen data rate. A fade margin of 20 to 30 dB is a common design target for reliability, depending on terrain, climate, and availability goals.

The first Fresnel zone radius at a point along the path (distances $d_1$, $d_2$ in km from the ends, $D = d_1 + d_2$, frequency $f$ in GHz):

$$r_1 = 17.32\sqrt{\frac{d_1 d_2}{f\,D}} \quad (\text{m})$$

A design rule of thumb keeps at least 60% of the first Fresnel zone clear of obstructions.

**Example**

For a 15 km link at 900 MHz with 30 dBm transmit power, 9 dBi antennas at each end, 3 dB total cable/connector loss, and −100 dBm receiver sensitivity:

- $FSPL \approx 115.0$ dB
- $P_{rx} \approx 30 + 9 + 9 - 3 - 115.0 = -70.0$ dBm
- $M_{fade} \approx 30$ dB
- First Fresnel radius at the midpoint ($d_1 = d_2 = 7.5$ km, $f = 0.9$ GHz) is about 35.4 m, so 60% clearance needs about 21.2 m.

These values are idealized and exclude terrain, vegetation, rain, and interference. Real designs use path profiles and field surveys.

#### Polling Cycle Budget

For serial Modbus RTU over a 9600 baud link (11 bits per character), a read of 10 holding registers needs an 8-byte request and a 25-byte response. With inter-frame gaps (3.5 character times) and a radio key-up and turnaround delay per direction, the time for one RTU is:

$$t_{RTU} = (N_{req} + N_{resp})\,t_{char} + 2(3.5\,t_{char}) + 2\,t_{keyup}$$

With $t_{char} = 11/9600 \approx 1.146$ ms and an assumed $t_{keyup} = 30$ ms (radio-dependent), $t_{RTU} \approx 105.8$ ms. Polling 30 RTUs sequentially takes about 3.2 s per cycle, before retries. If a cycle must fit in a target time, then either reduce registers per poll, increase baud rate, split into multiple radio channels, or move to report-by-exception.

#### Cellular and LPWAN

| Technology | Strengths | Limits |
| --- | --- | --- |
| LTE (Cat-1/Cat-4) | Throughput, mature coverage | Power draw, carrier dependence, network sunset risks |
| LTE-M / NB-IoT | Low power, deep coverage, power-saving modes (PSM, eDRX) | Higher latency, limited throughput, carrier support varies |
| LoRaWAN | Long range, very low power, private network option | Low data rate, duty-cycle limits, typically unsuited to closed-loop control |
| Satellite | Coverage for remote sources | Latency, recurring cost, antenna requirements |

Operational practices for cellular sites: private APN or VPN (for example IPsec), no public IP exposure, outbound-only sessions where possible (MQTT), SIM and data-plan management, and a secondary path for critical sites. **[Inference]**: the suitability of any LPWAN technology for alarm-critical telemetry depends on the delivery guarantees and coverage engineering of the specific deployment, so validate it with field testing.

### Water Distribution Networks

#### Hydraulics Relevant to Telemetry

Head loss in pipes (Hazen–Williams, SI units, $Q$ in m³/s, $D$ in m, $L$ in m, $C$ the roughness coefficient):

$$h_f = 10.67\,\frac{L\,Q^{1.852}}{C^{1.852}\,D^{4.8704}}$$

Hydraulic models (for example EPA's EPANET) are calibrated against SCADA pressure, flow, and tank level measurements. Telemetry quality (sensor accuracy, timestamps, elevation data) strongly affects calibration quality.

**Water hammer** from fast valve closures or pump trips follows the Joukowsky relation:

$$\Delta p = \rho\,a\,\Delta v$$

where $a$ is the pressure wave speed (roughly a few hundred m/s in plastic pipes up to over 1000 m/s in steel or ductile iron) and $\Delta v$ is the sudden velocity change. The wave speed depends on fluid bulk modulus $K$, pipe wall properties, and constraints:

$$a = \sqrt{\frac{K/\rho}{1 + \frac{K}{E}\frac{D}{e}c_1}}$$

with $E$ the pipe material modulus, $e$ the wall thickness, and $c_1$ a pipe-support constant. Transient events last milliseconds to seconds, so routine SCADA scans miss them. Dedicated high-speed pressure loggers (sampling rates in the tens to thousands of samples per second, device-dependent) and event-triggered capture are used.

#### Distribution Monitoring and Leak Management

- **District metered areas (DMAs)**: inlet flow meters and pressure sensors reveal losses through the **minimum night flow** method, where night-time flow in a DMA is mostly leakage.
- **Mass balance**: compare supplied volume to billed consumption to estimate non-revenue water.
- **Acoustic leak loggers and correlators**: bring in noise signatures for pinpointing, using fixed or drive-by networks.
- **Pressure management**: reducing excess pressure typically reduces both leak flow and burst frequency.
- **Chlorine residual and water age**: online analyzers at critical nodes inform tank operations and booster chlorination.

#### Metering and AMI

| Technology | Notes |
| --- | --- |
| AMR drive-by / walk-by | One-way RF reads collected by vehicle or handheld |
| Fixed-network AMI (RF mesh or star) | Utility-owned base stations, frequent reads |
| Wireless M-Bus (EN 13757-4) and OMS | Common in Europe, interoperable metering profile |
| LoRaWAN / NB-IoT / LTE-M meter endpoints | Public or private network, battery-powered endpoints |
| DLMS/COSEM (IEC 62056) | Standardized object model for metering, in use for water and multi-utility meters |

Typical design parameters: battery life targets of 10 to 20 years, hourly interval reads for consumption analytics, AES-128 encryption of endpoint traffic, and event flags for reverse flow, leak, tamper, and burst. **[Inference]**: read interval, battery life, and bandwidth interact strongly, so validate the combination in a pilot.

### Wastewater Collection and Treatment

#### Lift Station Telemetry Point List

| Point | Type | Notes |
| --- | --- | --- |
| Wet well level | Analog in | Redundant (ultrasonic or pressure transducer plus floats) |
| High-high level float | Discrete in | Independent hardwired, not PLC-dependent |
| Pump run / fail / auto status | Discrete in | Per pump |
| Pump start/stop command | Discrete out | Local control authority with remote override |
| Pump motor current / VFD speed | Analog in | Condition monitoring, run-dry detection |
| Discharge flow / pressure | Analog in | Efficiency, force main monitoring |
| Utility power status / generator | Discrete in | Distinguish power failure from comms failure |
| Intrusion / door open | Discrete in | Security and safety |
| H₂S / gas | Analog or discrete | Safety and corrosion management |
| Heartbeat | Counter or discrete | Master-side comms-loss detection |

#### CSO and Smart Sewer Control

CSO and stormwater control combines rain-gauge data, level sensors, and flow meters. **Real-time control (RTC)** uses gates, inflatable dams, and pump set-points to make fuller use of in-line storage and reduce overflow volume. Event reporting and regulatory records require reliable timestamps and defined data-quality flags.

#### Treatment Plant Automation

- **Plant control**: redundant PLC/DCS controllers with SCADA historian, typically using EtherNet/IP or PROFINET to motor control centers and drives.
- **Instrument data**: online analyzers (DO, ammonium, nitrate, TSS, turbidity, UV transmittance) with Modbus or 4–20 mA, and routine calibration/cleaning logs.
- **Energy optimization**: blower control, pumping schedules, and CHP integration with biogas production.
- **Compliance**: effluent permit parameters recorded with audit trails, data-quality flags (for example OPC UA status codes), and LIMS integration for lab results.
- **Standards for engineering**: ISA-5.1 tag naming (for example `LIT-101` for level indicating transmitter, `FIT-201` for flow, `AIT-301` for analyzer), IEC 61131-3 PLC programming, ISA-101 HMI design, and ISA-18.2 / EEMUA 191 alarm management. A commonly cited guideline is an average steady-state alarm rate of about one alarm per 10 minutes per operator. Actual targets are a site decision.

For drinking water compliance in the US, individual filter effluent turbidity is typically recorded at least every 15 minutes. Requirements vary by jurisdiction and rule, so verify the applicable regulation.

### Cybersecurity and Resilience

#### Threat Landscape

Water and wastewater systems are frequently targeted because they are critical, often under-resourced, and commonly use remote access and internet-connected HMIs or PLCs. IEC 62443 is a series of OT security standards that defines zones (asset groups with shared security requirements), conduits (controlled communication paths), and security levels.

| Weakness | Typical control |
| --- | --- |
| Internet-exposed HMI, PLC, or remote desktop | Remove public exposure, use VPN with multi-factor authentication, jump hosts, time-bound vendor access |
| Default or shared credentials | Unique credentials, password vaulting, role-based access |
| Flat networks | Segmentation into IEC 62443 zones with firewalls between plant, SCADA, and enterprise |
| Unencrypted legacy protocols | Protocol gateways, TLS or VPN tunnels, DNP3 Secure Authentication where supported |
| Unsupported operating systems | Isolation, application whitelisting, compensating controls, lifecycle planning |
| Unauthorized setpoint changes | Hard limits in PLC logic and independent hardwired protection, operator confirmation for critical setpoints |
| Lost or corrupted PLC programs | Offline, versioned backups of programs and configurations, tested restoration |
| Limited visibility | Passive network monitoring, asset inventory, log collection |

Relevant frameworks and regulations include IEC 62443, NIST SP 800-82 (Guide to Operational Technology Security), AWWA G430 (security practices for water utility operation and management) and J100 (risk and resilience methodology), the US America's Water Infrastructure Act of 2018 (risk and resilience assessments and emergency response plans for community water systems above a size threshold), and the EU NIS2 Directive (which lists drinking water and wastewater as sectors in scope). Obligations vary by country, so confirm the current requirements for the jurisdiction.

#### Safe-State Engineering

- Design **independent engineering controls** that do not rely on SCADA correctness: mechanical pressure relief, hardwired high/low limits, chemical feed maximum-rate limiters, and chemical containment.
- Provide **manual operation** for critical equipment, and rehearse it.
- Place **plausibility checks** in PLC logic (for example reject a sodium hydroxide dosing setpoint outside a defined range).
- Keep **downstream monitoring** (online pH, chlorine, turbidity) with alarms that are independent of the compromised control path.

### Case Studies

#### Case Study 1: Maroochy Shire Sewage Spill (Australia, 2000)

A former contractor with knowledge of the sewage SCADA system used a stolen computer and radio equipment to issue commands over the radio telemetry network to pumping stations. Roughly 800,000 liters of raw sewage were released into local waterways and grounds over a period of weeks.

**Lessons**:

- Radio telemetry links need authentication and integrity protection, not only obscurity.
- Insider and ex-insider risks require credential and equipment control, and monitoring of unusual command traffic.
- Alarm and log review should detect unexplained pump behavior and unknown radio sources.

#### Case Study 2: Oldsmar Water Treatment Plant (Florida, 2021)

In February 2021, an intruder accessed an operator HMI through remote desktop software and attempted to raise the sodium hydroxide dosing setpoint from about 100 ppm to roughly 11,100 ppm. An operator saw the cursor moving and the change in progress and reverted it. Contributing factors reported publicly included always-on remote access and weak credential practices on an outdated operating system.

**Lessons**:

- Remove or tightly control persistent remote access, and require multi-factor authentication.
- Enforce setpoint range limits in the PLC, not only in the HMI.
- Independent downstream pH monitoring and alarms provide a second line of defense, and operator vigilance helped in this case.

#### Case Study 3: Aliquippa Water Authority (Pennsylvania, 2023)

In November 2023, attackers compromised an internet-exposed programmable logic controller with integrated HMI at a booster station operated by the Municipal Water Authority of Aliquippa. Public reporting indicated that the devices were reachable from the internet with a default password. The station was switched to manual operation, and the authority reported no impact on the water supply.

**Lessons**:

- Inventory and remove internet exposure of OT devices.
- Change default credentials on all devices.
- Manual operating capability reduced the consequence.

#### Case Study 4: Remote Lift Station Network Upgrade (Reference Scenario)

This is a generic design scenario, not a specific project.

- **Context**: 60 lift stations on a legacy 9600 baud licensed radio network with sequential Modbus RTU polling, cycle time over 10 s, with missed events during storms.
- **Redesign**: migrate the radio network to IP-capable radios, convert the RTUs to DNP3 with unsolicited reporting and time-stamped events, and add a local PLC fallback with an independent high-level float.
- **Additions**: deadbands on analogs, staggered power-restoration reporting to avoid collisions, and a cellular backup path through a private APN for the 10 highest-risk stations.
- **Outcome targets**: sub-5 s alarm delivery for high-high level events, no loss of event ordering during outages, and defined comms-loss behavior at each site.
- **Challenges**: legacy RTU firmware, spectrum licensing, radio coverage gaps, and staff training.

### Implementation Examples

#### Structured Text: Analog Scaling with Fault Detection

```pascal
FUNCTION_BLOCK FB_Scale420
VAR_INPUT
    Current_mA : REAL;
    EngLow     : REAL;
    EngHigh    : REAL;
END_VAR
VAR_OUTPUT
    Value : REAL;   // Holds last good value while faulted
    Fault : BOOL;
END_VAR

Fault := (Current_mA < 3.6) OR (Current_mA > 21.0);
IF NOT Fault THEN
    Value := EngLow + (LIMIT(4.0, Current_mA, 20.0) - 4.0) / 16.0 * (EngHigh - EngLow);
END_IF;
```

#### Structured Text: Three-Pump Lead/Lag Station

```pascal
FUNCTION_BLOCK FB_LiftStation
VAR_INPUT
    Level_m    : REAL;
    LevelFault : BOOL;
    HighFloat  : BOOL;                 // Independent hardwired float
    Avail      : ARRAY[1..3] OF BOOL;  // In AUTO and not faulted
    LeadOn_m   : REAL := 1.20;
    LagOn_m    : REAL := 1.60;
    Off_m      : REAL := 0.60;
END_VAR
VAR_OUTPUT
    Run : ARRAY[1..3] OF BOOL;
END_VAR
VAR
    LeadIdx    : INT := 1;
    LagIdx     : INT := 2;
    LeadActive : BOOL;
    LagActive  : BOOL;
    i          : INT;
    tFallback  : TOF;
END_VAR

// Select lead and lag pumps while the station is idle
IF NOT LeadActive THEN
    FOR i := 1 TO 3 DO
        IF NOT Avail[LeadIdx] THEN
            LeadIdx := (LeadIdx MOD 3) + 1;
        END_IF;
    END_FOR;
    LagIdx := (LeadIdx MOD 3) + 1;
    IF NOT Avail[LagIdx] THEN
        LagIdx := (LagIdx MOD 3) + 1;
    END_IF;
END_IF;

tFallback(IN := HighFloat, PT := T#5m);

IF NOT LevelFault THEN
    IF Level_m >= LeadOn_m THEN LeadActive := TRUE; END_IF;
    IF Level_m >= LagOn_m  THEN LagActive  := TRUE; END_IF;
    IF Level_m <= Off_m THEN
        LeadActive := FALSE;
        LagActive  := FALSE;
        LeadIdx := (LeadIdx MOD 3) + 1;   // Alternate for even wear
    END_IF;
ELSE
    // Level transmitter failed: run lead pump on the independent float
    LeadActive := tFallback.Q;
    LagActive  := FALSE;
END_IF;

FOR i := 1 TO 3 DO
    Run[i] := FALSE;
END_FOR;
IF LeadActive AND Avail[LeadIdx] THEN
    Run[LeadIdx] := TRUE;
END_IF;
IF LagActive AND Avail[LagIdx] AND (LagIdx <> LeadIdx) THEN
    Run[LagIdx] := TRUE;
END_IF;
```

**Note**: this is a teaching skeleton. Production logic also needs minimum run time, maximum starts per hour, soft start or staggered start after power restoration, alarm generation, and hand/off/auto handling, following the utility's standards and the PLC vendor's runtime behavior.

#### Python: Modbus RTU Request, CRC, and Float Decoding

```python
import struct

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def build_read_holding(unit: int, start: int, count: int) -> bytes:
    body = struct.pack(">BBHH", unit, 0x03, start, count)
    return body + struct.pack("<H", crc16_modbus(body))   # CRC low byte first

def parse_read_response(frame: bytes) -> bytes:
    body, rx_crc = frame[:-2], struct.unpack("<H", frame[-2:])[0]
    if crc16_modbus(body) != rx_crc:
        raise ValueError("CRC mismatch")
    if body[1] & 0x80:
        raise ValueError(f"Modbus exception code {body[2]}")
    return body[3:3 + body[2]]

def regs_to_float(data: bytes, word_swap: bool = False) -> float:
    if word_swap:                       # CDAB order used by some vendors
        data = data[2:4] + data[0:2]
    return struct.unpack(">f", data)[0]

request = build_read_holding(unit=1, start=0, count=2)
print(" ".join(f"{b:02X}" for b in request))

# Simulated response: unit 1, FC 03, 4 data bytes holding 10.0 as a big-endian float
resp_body = bytes([0x01, 0x03, 0x04]) + struct.pack(">f", 10.0)
response = resp_body + struct.pack("<H", crc16_modbus(resp_body))
print(regs_to_float(parse_read_response(response)))
```

**Output**

```text
01 03 00 00 00 02 C4 0B
10.0
```

#### Python: Link Budget and Polling Cycle

```python
import math

def fspl_db(d_km: float, f_mhz: float) -> float:
    return 20 * math.log10(d_km) + 20 * math.log10(f_mhz) + 32.44

def fresnel_radius_m(d1_km: float, d2_km: float, f_ghz: float) -> float:
    return 17.32 * math.sqrt((d1_km * d2_km) / (f_ghz * (d1_km + d2_km)))

def poll_time_per_rtu(baud=9600, bits_per_char=11, n_regs=10, keyup_s=0.030) -> float:
    t_char = bits_per_char / baud
    req, resp = 8, 5 + 2 * n_regs
    return (req + resp) * t_char + 2 * (3.5 * t_char) + 2 * keyup_s

loss = fspl_db(15, 900)
prx = 30 + 9 + 9 - 3 - loss
r1 = fresnel_radius_m(7.5, 7.5, 0.9)
t_rtu = poll_time_per_rtu()

print(f"FSPL: {loss:.1f} dB")
print(f"Rx level: {prx:.1f} dBm, fade margin: {prx + 100:.1f} dB")
print(f"Fresnel r1 at midpoint: {r1:.1f} m (60%: {0.6 * r1:.1f} m)")
print(f"Per-RTU poll: {t_rtu * 1000:.1f} ms, 30 RTUs: {30 * t_rtu:.1f} s")
```

**Output**

```text
FSPL: 115.0 dB
Rx level: -70.0 dBm, fade margin: 30.0 dB
Fresnel r1 at midpoint: 35.4 m (60%: 21.2 m)
Per-RTU poll: 105.8 ms, 30 RTUs: 3.2 s
```

### Common Pitfalls

- **Register map errors**: 0-based versus 1-based addressing, word order for floats, scale factors, and signed versus unsigned totalizers.
- **Comms-loss ambiguity**: not distinguishing a communications failure from a site power failure without a power-status point and heartbeat.
- **Mass restart storms**: all stations starting pumps or reporting at once after power restoration, overloading generators or radio channels.
- **Single instrument dependency**: control based on one level transmitter with no independent float.
- **Alarm floods**: duplicated alarms from every comms or instrument fault, which hide real overflow or dosing alarms.
- **Analyzer drift**: online analyzers without calibration tracking drive controllers into error, so use quality flags and validation limits.
- **Timestamp misuse**: using master receive time instead of source time, which corrupts event sequence and compliance records.
- **Radio interference and unlicensed band congestion** degrade polling over time, so monitor radio signal strength and retry statistics.
- **Cellular sunset and SIM management**: network technology retirements and unmanaged data plans can strand remote sites.
- **Unreviewed vendor remote access**: persistent connections left in place after commissioning.

### Emerging Trends

- **Edge computing and Sparkplug-based architectures** for remote sites, with local buffering and outbound-only secure connections.
- **Digital twins and online hydraulic models** calibrated by SCADA and AMI data for leak detection and operational optimization. **[Inference]**: model accuracy depends on data quality and ongoing calibration effort, which varies by utility.
- **Predictive maintenance** using vibration, motor current, and VFD data for pumps and blowers.
- **Advanced process control**: model predictive control for aeration, chemical dosing, and pumping energy.
- **Private LTE and 5G** for large plants and campuses. **[Speculation]**: wider adoption for distribution telemetry depends on spectrum availability, coverage economics, and utility ownership models.
- **Secure-by-design OT**: device identity, certificate-based authentication, and zero-trust remote access replacing shared VPN accounts.
- **Online water quality sensor networks** in distribution systems for early contamination detection.

**Conclusion**

Water and wastewater automation is defined by dispersed assets, slow but consequential processes, resource-limited remote sites, and strong public-health and environmental obligations. Effective designs combine robust field instrumentation, autonomous local control with independent hardwired protection, and communication links chosen by quantitative engineering (link budgets, polling or exception-reporting budgets, and deadband strategy). Protocols such as Modbus, DNP3, and MQTT Sparkplug B each fit particular parts of the architecture. Security practices that remove internet exposure, enforce strong authentication, segment networks, and keep manual operating capability address the weaknesses exploited in the documented incidents.

**Related Topics**

- Radio network planning (path profiling, repeater design, spectrum licensing, interference management)
- DNP3 outstation configuration, unsolicited reporting tuning, and Secure Authentication
- Modbus device integration patterns and register map management
- MQTT Sparkplug B edge node design, store-and-forward, and broker architecture
- LoRaWAN, NB-IoT, and LTE-M design for metering and level monitoring
- Hydraulic modeling (EPANET), calibration, and transient analysis
- Process control tuning for dead-time dominated loops (Smith predictor, feedforward)
- Activated sludge control (DO, ammonia-based aeration, nutrient removal)
- ISA-18.2 alarm management and ISA-101 HMI design for water utilities
- IEC 62443 zone and conduit design for water treatment plants
- NIST SP 800-82, AWWA G430, and regulatory compliance (AWIA, NIS2)
- AMI and smart metering communication design (Wireless M-Bus, DLMS/COSEM)