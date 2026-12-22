## Power Quality and UPS Systems


### Overview

**Power quality** describes how closely the voltage and current delivered to equipment match the ideal: a stable-magnitude, stable-frequency, undistorted sinusoid. **Power quality disturbances** are any deviation from that ideal. They are one of the most common root causes of unexplained PLC resets, corrupted memory, communication dropouts, nuisance drive trips, and shortened component life.

PLC systems are sensitive to power quality because:

- Switch-mode power supplies (SMPS) feeding the CPU and I/O have finite **hold-up time**, typically on the order of 10–20 ms at full load for many 24 V DC supplies, although values vary by product.
- Microprocessors, memory, and communication interfaces require tight supply tolerances.
- Industrial plants contain large nonlinear and inductive loads (VFDs, welders, motors, arc furnaces) that degrade the voltage seen by neighboring equipment.
- Control systems run continuously, so a brief disturbance can stop an entire process or batch.

An **Uninterruptible Power Supply (UPS)** is a power conditioning device that uses stored energy (usually batteries) to maintain output when the utility input fails or falls outside tolerance, and, depending on topology, also conditions the voltage and isolates the load from line disturbances.

**Key Points**

- Power quality problems come from both the utility *and* inside the plant. A UPS addresses many, but not all, of them.
- Selection of mitigation depends on the disturbance type, its duration, and the load's tolerance, and cannot be reduced to "install a UPS."
- Ratings, hold-up times, and tolerance curves vary by manufacturer and model. Always verify against datasheets.

### Power Quality Disturbance Classification

#### Disturbance Types

| Disturbance | Definition (typical) | Duration | Common Causes | Typical PLC Symptom |
| --- | --- | --- | --- | --- |
| Interruption | Voltage < 10% of nominal | Momentary to sustained | Faults, breaker trips, outages | CPU stops, process halts |
| Voltage sag (dip) | RMS voltage drops to 10–90% of nominal | ~0.5 cycle to 1 min | Remote faults, motor starting, large load energization | CPU reset, contactor drop-out, output chatter |
| Voltage swell | RMS voltage rises to 110–180% of nominal | ~0.5 cycle to 1 min | Load shedding, single-phase faults on a three-phase system | Overvoltage trips, component stress |
| Undervoltage / brownout | Sustained voltage below nominal | > 1 min | Overloaded feeders, utility voltage reduction | Power-supply dropout, motor overheating |
| Overvoltage | Sustained voltage above nominal | > 1 min | Light load, regulator misadjustment | Premature failure of components |
| Transient / surge | Fast, high-amplitude impulse | ns to ms | Lightning, switching, inductive loads | Damage, corrupted logic, communication errors |
| Harmonic distortion | Non-fundamental frequency content (multiples of line frequency) | Continuous | VFDs, rectifiers, SMPS, arc devices | Overheating of transformers and neutrals, nuisance trips |
| Interharmonics / flicker | Fluctuation of voltage amplitude | Continuous | Arc furnaces, welders, cycling loads | Lighting flicker, measurement errors |
| Voltage imbalance | Unequal phase magnitudes or angles | Continuous | Unbalanced loads, blown capacitor fuse | Motor heating, VFD faults |
| Frequency deviation | Frequency outside tolerance | Seconds to minutes | Generator-based or weak grid supply | Timing errors, motor speed deviation |
| Electrical noise | High-frequency unwanted signals | Continuous or bursts | Switching devices, radio emitters | Analog errors, communication faults |

The definitions above follow the general structure of IEEE 1159 and IEC 61000-2-8 / EN 50160. Exact thresholds and category names vary between standards and editions.

#### Sag Severity Notation

A sag is characterized by its **residual voltage** (depth) and **duration**:

$$\text{Sag depth (\%)} = \frac{V_{nominal}-V_{residual}}{V_{nominal}}\times100$$

For example, a drop from 230 V to 161 V is a 30% sag, with residual voltage 70%.

**Key Points**

- Voltage sags are generally the most frequent cause of disturbance-related process interruptions in industrial plants. [Inference: the relative frequency varies by site and utility.]
- Sags rarely last longer than a few cycles to a second, which is exactly the range where PLC power-supply hold-up and UPS transfer behavior matter most.

### Sources of Power Quality Problems

```mermaid
flowchart TD
    A["Power Quality Disturbances"] --> B["Utility-side sources"]
    A --> C["Plant-side sources"]
    B --> B1["Faults and reclosing"]
    B --> B2["Capacitor bank switching"]
    B --> B3["Lightning"]
    B --> B4["Weak grid or long feeders"]
    C --> C1["Motor starting"]
    C --> C2["VFDs and rectifiers: harmonics"]
    C --> C3["Welders and arc loads: flicker"]
    C --> C4["Poor wiring and grounding"]
    C --> C5["Generator transfer"]
```

#### Plant-Side Considerations

- **Motor starting:** inrush current of 5–8 times rated current (typical for direct-on-line starting) causes voltage dips on shared feeders.
- **Nonlinear loads:** rectifier front-ends draw current in pulses, injecting harmonic currents that distort voltage across source impedance.
- **Neutral overloading:** triplen harmonics (3rd, 9th, 15th) add arithmetically in the neutral of a three-phase four-wire system.
- **Grounding and bonding defects:** loose connections and shared neutrals produce noise and voltage drops that mimic utility problems.

### Harmonics and Distortion Metrics

Total harmonic distortion of voltage is defined as:

$$THD_V = \frac{\sqrt{\sum_{h=2}^{\infty}V_h^2}}{V_1}\times100\%$$

where $V_1$ is the fundamental RMS voltage and $V_h$ the RMS voltage of the $h$-th harmonic. Total harmonic distortion of current ($THD_I$) is defined analogously. The IEEE 519 standard also uses **Total Demand Distortion (TDD)**, which normalizes harmonic current to the maximum demand current rather than the instantaneous fundamental.

The **crest factor** of a load current describes its peakiness:

$$CF = \frac{I_{peak}}{I_{RMS}}$$

A pure sinusoid has $CF = \sqrt{2}\approx1.414$. Computer-type and SMPS loads commonly show crest factors from about 2 to 3, which is why UPS units specify an allowable load crest factor (often around 3:1).

#### Power Factor with Distortion

For a nonlinear load, total power factor is the product of displacement and distortion components:

$$PF = \frac{P}{S} = \cos\varphi_1 \cdot \frac{1}{\sqrt{1+THD_I^2}}$$

where $THD_I$ is expressed as a ratio (not percent) and $\cos\varphi_1$ is the displacement power factor of the fundamental.

**Example**

A rectifier-fed load has $\cos\varphi_1 = 0.98$ and $THD_I = 80\%$ ($0.8$):

$$PF = 0.98\times\frac{1}{\sqrt{1+0.64}} = 0.98\times0.781 \approx 0.77$$

Even with near-unity displacement power factor, the high distortion yields a total power factor of about 0.77. Sizing upstream equipment on kVA instead of kW therefore matters.

### Power Quality Standards and Tolerance Curves

| Standard / Document | Purpose |
| --- | --- |
| IEEE 1159 | Monitoring electric power quality and defining disturbance categories |
| IEEE 519 | Harmonic limits at the point of common coupling |
| IEC 61000-2-2 / 2-4 | Compatibility levels for low-voltage public and industrial networks |
| IEC 61000-4-30 | Power quality measurement methods and instrument classes (A, S, B) |
| IEC 61000-4-11 / 4-34 | Immunity to voltage dips, short interruptions, variations (equipment testing) |
| EN 50160 | Voltage characteristics of public distribution systems |
| IEC 62040-1 / -2 / -3 | UPS safety, EMC, and performance/test requirements |
| IEC 61131-2 | PLC requirements, including voltage ranges and interruption immunity |
| SEMI F47 | Voltage sag immunity for semiconductor equipment (a common reference for sag ride-through in industrial automation) |

Immunity ratings for sags and interruptions (such as IEC 61000-4-11) include **performance criteria** (A, B, C) describing whether the equipment must continue normal operation, may temporarily degrade and self-recover, or may require operator intervention.

#### Voltage Tolerance Curves

Voltage-tolerance (ride-through) curves such as the CBEMA/ITIC curve plot the allowed voltage magnitude against disturbance duration. Equipment that lies inside the envelope is expected to continue operating. A disturbance outside the envelope may cause malfunction. [Inference: the ITIC curve was developed for information technology equipment, and a specific PLC's real tolerance should come from its manufacturer data or testing.]

### PLC Power Supply Behavior

#### Hold-Up Time

A DC power supply's internal bulk capacitor stores energy that keeps the output within tolerance during a brief input dropout. The usable energy is:

$$E_{usable} = \frac{1}{2}C\left(V_{start}^2 - V_{min}^2\right)$$

The hold-up time at output power $P_{out}$ and efficiency $\eta$ is approximately:

$$t_{hold}\approx\frac{\eta\cdot\tfrac{1}{2}C\left(V_{start}^2 - V_{min}^2\right)}{P_{out}}$$

**Example**

A power-supply bulk capacitor of 470 µF is charged to a rectified peak of 325 V and the converter stops regulating at 200 V. The output load is 100 W and efficiency is 90%.

$$E_{usable} = \tfrac{1}{2}(470\times10^{-6})\left(325^2-200^2\right)=\tfrac{1}{2}(470\times10^{-6})(65{,}625)\approx15.4\,\text{J}$$



$$t_{hold}\approx\frac{0.9\times15.4}{100}\approx0.139\,\text{s}$$

This calculation is an idealized estimate. Real supplies specify hold-up at stated input voltage and load, and much lower hold-up occurs at reduced input voltage or at full load. Manufacturer datasheets rule.

#### Operating Range and Interruption Immunity

- AC-input PLC power supplies often accept a wide range (for example, 85–264 V AC) and ride through interruptions of roughly 10–20 ms, but this varies. Check the datasheet.
- IEC 61131-2 defines **power interruption classes** (for example, PS1 for short interruptions of up to 10 ms and PS2 for up to 1 ms in AC/DC cases, depending on supply type). Confirm class definitions against the current edition.
- A PLC CPU commonly detects a power-fail condition to save retentive data and enter a safe state before power is lost. Battery-backed or non-volatile memory protects program and retained values.

#### DC Distribution Considerations

For a 24 V DC control system, the 24 V rail's own hold-up can be extended with:

- **Buffer modules** (capacitor-based) that bridge dropouts of tens of milliseconds to a few seconds.
- **DC UPS modules** with battery or supercapacitor storage that keep critical loads alive for minutes.
- **Redundancy modules** (diode or MOSFET-based) allowing two supplies to feed a single rail.

### UPS Fundamentals

A UPS consists of several functional blocks:

```mermaid
flowchart LR
    IN["AC Input"] --> RECT["Rectifier / Charger"]
    RECT --> DCBUS["DC Bus"]
    BATT["Battery"] <--> DCBUS
    DCBUS --> INV["Inverter"]
    INV --> STS["Output / Transfer Switch"]
    IN -->|"Bypass path"| BYP["Static or Maintenance Bypass"]
    BYP --> STS
    STS --> LOAD["Critical Load: PLC, I/O, HMI, Network"]
```

- **Rectifier/charger:** converts AC to DC, charges the battery, and feeds the inverter.
- **Battery:** stores energy for outages. Chemistry is typically valve-regulated lead-acid (VRLA) or lithium-ion.
- **Inverter:** produces AC output from the DC bus.
- **Static transfer switch / bypass:** routes the load directly to the mains if the UPS fails or is overloaded, or for maintenance.
- **Control and monitoring logic:** measures input quality, manages transfer, and reports status.

### UPS Topologies (IEC 62040-3 Classification)

IEC 62040-3 classifies UPS performance with a three-part code: **VFD** (output dependent on voltage and frequency), **VI** (output dependent on voltage), or **VFI** (output independent of voltage and frequency), along with dynamic performance classes.

#### Offline / Standby (VFD)

The load is normally fed from the mains through a basic filter or surge suppressor. When the input fails or leaves tolerance, the inverter starts and a switch transfers the load to battery power.

- **Advantages:** low cost, high efficiency, small size.
- **Limitations:** transfer time typically in the range of several milliseconds, limited conditioning in normal mode, and the inverter often produces a stepped or simulated sine wave on cheaper models.

#### Line-Interactive (VI)

The inverter is connected in parallel with the load through a boost/buck autotransformer or tap-changing circuit, giving **automatic voltage regulation (AVR)** without using the battery.

- **Advantages:** corrects undervoltage and overvoltage without battery use, longer battery life, moderate cost.
- **Limitations:** no full isolation from frequency variations or fast transients, and transfer time is typically a few milliseconds.

#### Online Double-Conversion (VFI)

The load is always supplied by the inverter, which draws from the rectifier and the DC bus with the battery floating on the bus. Input disturbances never reach the load, and loss of the input produces **no transfer interruption** because the battery already feeds the DC bus.

- **Advantages:** zero-transfer-time on input failure, full voltage and frequency regulation, isolation from most input disturbances, ability to act as a frequency converter.
- **Limitations:** higher cost, lower efficiency than offline units (although "eco" or high-efficiency modes improve this), more heat, and a larger footprint.

#### Delta-Conversion

A proprietary variant of online topology in which a delta converter manages the difference between input and output voltage, improving efficiency over classic double conversion. [Unverified: detailed efficiency claims vary by vendor and are not consistent across sources.]

#### Comparison

| Attribute | Offline / Standby | Line-Interactive | Online Double-Conversion |
| --- | --- | --- | --- |
| IEC 62040-3 class | VFD | VI | VFI |
| Normal-mode conditioning | Minimal | Voltage regulation (AVR) | Full voltage and frequency regulation |
| Transfer time on outage | A few ms (typical) | A few ms (typical) | 0 ms |
| Efficiency in normal mode | Highest | High | Lower (improved in eco modes) |
| Isolation from line disturbances | Poor | Moderate | Excellent |
| Cost | Lowest | Moderate | Highest |
| Typical use in PLC systems | Non-critical, small panels | Small to medium panels, moderate quality grids | Critical processes, poor power quality, sensitive instrumentation |

**Key Points**

- A PLC with a wide-range AC power supply and typical 10–20 ms hold-up may tolerate a transfer time of a few ms, but marginal designs (heavy loading, low line voltage, additional capacitive/inductive load) may not. Verify with testing.
- Online double-conversion is generally recommended where tight regulation or zero transfer time is required, or where the grid is unreliable.

### Output Waveform Considerations

| Waveform | Description | PLC Suitability |
| --- | --- | --- |
| Pure (true) sine wave | Low-distortion sinusoid | Suitable for all loads |
| Simulated / stepped sine | Quasi-square approximation | May cause heating, noise, or malfunction with inductive loads, transformers, and some power-factor-corrected supplies |
| Square wave | Crude on/off waveform | Not appropriate for sensitive electronics |

Verify that PLC power supplies and any connected active-PFC supplies are compatible with the UPS output waveform, especially during battery operation. Many industrial specifications require a pure sine wave.

### UPS Sizing

#### Load Assessment

1. List all loads to be protected (PLC rack, I/O, HMI, switches, network gear, 24 V supplies, instrumentation).
2. Record real power ($W$) and apparent power ($VA$) for each load, using nameplate data or measurement. Prefer measurement because nameplates generally overstate typical consumption.
3. Compute totals and apply a growth margin.

#### Power Rating

A UPS has both a VA rating and a watt rating. The load must satisfy both:

$$S_{load} = \sum VA_i \leq S_{UPS}$$



$$P_{load} = \sum W_i \leq P_{UPS}$$

The conversion between real and apparent power is:

$$P = S\cdot PF$$

Recommended sizing practice includes a design margin so the UPS does not run at its limit, commonly loading to around 70–80% of rated capacity, plus allowance for future expansion (often 20–25%).

$$S_{UPS,min}=\frac{S_{load}\times(1+g)}{L_{max}}$$

where $g$ is the growth allowance and $L_{max}$ is the maximum planned load fraction (for example, 0.8).

#### Battery Runtime Estimate

The required battery energy is:

$$E_{batt}=\frac{P_{load}\cdot t_{runtime}}{\eta_{inv}\cdot DoD}$$

where $t_{runtime}$ is the desired backup time (hours), $\eta_{inv}$ is inverter efficiency, and $DoD$ is the usable depth of discharge. Battery capacity in ampere-hours at DC bus voltage $V_{DC}$ is:

$$C_{Ah}=\frac{E_{batt}}{V_{DC}}$$

Battery aging, temperature, and discharge rate reduce effective capacity. Lead-acid capacity decreases at high discharge rates (Peukert effect), and end-of-life is typically defined at 80% of rated capacity. A derating allowance is therefore necessary:

$$C_{design}=\frac{C_{Ah}}{K_{aging}\cdot K_{temp}}$$

where $K_{aging}$ (commonly 0.8) and $K_{temp}$ are derating factors. Manufacturers' discharge tables are preferred over simplified formulas.

#### Worked Example: PLC Panel UPS

**Loads**

| Load | Real Power (W) | Apparent Power (VA) |
| --- | --- | --- |
| PLC rack with 24 V supply input | 180 | 220 |
| Remote I/O 24 V supply input | 90 | 110 |
| HMI | 60 | 75 |
| Managed Ethernet switch | 30 | 40 |
| Industrial router | 20 | 25 |
| **Total** | **380** | **470** |

**Step 1: Apply growth and loading margins.** Use $g=0.25$ and $L_{max}=0.8$.

$$S_{UPS,min}=\frac{470\times1.25}{0.8}=734\,\text{VA}$$



$$P_{UPS,min}=\frac{380\times1.25}{0.8}=594\,\text{W}$$

A 1000 VA / 800 W online UPS satisfies both requirements. A model rated 1000 VA but only 600 W would be marginal and should be rejected.

**Step 2: Battery energy for 30 minutes of runtime.** Use $\eta_{inv}=0.9$ and $DoD=0.8$ (typical for VRLA, which is better kept shallower to preserve life), using only the actual load of 380 W without margin, since the growth allowance is for future capacity:

$$E_{batt}=\frac{380\times0.5}{0.9\times0.8}=\frac{190}{0.72}\approx264\,\text{Wh}$$

**Step 3: Battery capacity at 24 V DC bus.**

$$C_{Ah}=\frac{264}{24}=11\,\text{Ah}$$

**Step 4: Aging and temperature derating.** With $K_{aging}=0.8$ and $K_{temp}=1.0$ (room temperature):

$$C_{design}=\frac{11}{0.8\times1.0}\approx13.8\,\text{Ah}$$

**Result:** an online UPS rated 1000 VA / 800 W with a battery bank providing about 14 Ah at 24 V (or an extended battery cabinet if the standard unit has less). This is a first-pass estimate, and the final selection should use manufacturer runtime curves at the actual load.

**Note:** Runtime estimates from simplified formulas assume an idealized constant-power discharge. Actual runtime varies with load, temperature, battery age, and chemistry.

### Battery Technologies

| Chemistry | Typical Design Life | Advantages | Considerations |
| --- | --- | --- | --- |
| VRLA (AGM/Gel) | 3–5 years (5-year "design life" common; 10-year designs exist) | Low cost, proven, widely available | Temperature-sensitive life (life roughly halves for every ~8–10 °C above 25 °C, a common rule of thumb), heavy, shorter life |
| Lithium-ion (LFP and others) | 8–15 years (varies) | Higher energy density, longer life, wider temperature tolerance, lighter | Higher initial cost, requires battery management system (BMS), regulatory transport requirements |
| Nickel-cadmium | 15–20+ years | Wide temperature range, long life | Cost, environmental handling |
| Supercapacitors | Very long cycle life | Instant power, no chemical degradation | Very low energy density, suitable only for seconds to a minute of ride-through |

[Inference: the stated design lives are typical figures. Actual life depends strongly on temperature, cycling, and float conditions.]

#### Battery Management Practices

- Maintain ambient temperature near 20–25 °C for VRLA where possible.
- Use temperature-compensated charging.
- Test batteries periodically (impedance/conductance tests or controlled discharge tests).
- Replace on a schedule or when testing shows capacity drop below the threshold, commonly 80% of rated.
- Follow ventilation, spill, and fire-safety requirements for the chosen chemistry.

### DC UPS and 24 V Backup Systems

Many PLC systems operate from a 24 V DC bus, making a **DC UPS** an efficient alternative to an AC UPS:

- It avoids AC-DC-AC-DC conversion losses.
- It is typically compact, DIN-rail-mounted, and installed right next to the 24 V power supply.
- Its battery module may use lead-acid, lithium, or supercapacitor storage.

```mermaid
flowchart LR
    AC["AC Mains"] --> PSU["24 V DC Power Supply"]
    PSU --> DCUPS["DC UPS Module with Battery"]
    DCUPS --> DIST["24 V Distribution"]
    BATT["Battery Module"] <--> DCUPS
    DIST --> CPU["PLC CPU and I/O"]
    DIST --> NET["Network Switches"]
    DIST --> FLD["Field Instruments"]
    DCUPS -->|"Status contact / serial"| CPU
```

#### Sizing a DC UPS

For a 24 V load drawing $I_{load}$ for a required runtime $t$:

$$C_{Ah}=\frac{I_{load}\cdot t}{DoD\cdot\eta_{conv}\cdot K_{aging}}$$

**Example**

A DC load of 6 A needs 20 minutes ($0.333$ h) of runtime. Assume $DoD=0.8$, $\eta_{conv}=0.95$, $K_{aging}=0.8$:

$$C_{Ah}=\frac{6\times0.333}{0.8\times0.95\times0.8}=\frac{2.0}{0.608}\approx3.3\,\text{Ah}$$

A battery module of about 3.4 Ah or larger is required, and a standard 5 Ah module would offer margin.

**Key Points**

- A DC UPS must be sized for the load's *peak* current, including capacitive inrush from downstream devices, not only the average.
- The DC UPS or its battery should be separated from the load by appropriate overcurrent protection, and the DC bus must be selectively fused.
- Allow the DC UPS to signal "on battery", "low battery", and "replace battery" states to the PLC.

### Power Conditioning Alternatives

| Device | What It Addresses | Limitations |
| --- | --- | --- |
| Isolation transformer | Common-mode noise, galvanic isolation, creation of a new neutral-ground bond | No protection against sags or outages |
| Shielded isolation transformer | Better common-mode noise attenuation through electrostatic shield | Does not regulate voltage |
| Constant-voltage (ferroresonant) transformer | Regulates voltage within a range, ride-through of short sags | Sensitive to load and frequency, wasteful, can resonate with some loads |
| Line voltage regulator / AVR | Corrects sustained under- or over-voltage | Slow response to fast events |
| Capacitor buffer module (24 V) | Bridges very short dropouts | Duration limited to ms or seconds |
| Dynamic voltage restorer (DVR) | Injects voltage to correct sags for large loads | Cost and complexity, typically for large facilities |
| Active harmonic filter | Compensates harmonic currents | Cost, sizing complexity |
| Line reactor / DC-link choke | Reduces harmonic current and some transient severity at VFD input | Small voltage drop; does not address outages |
| Standby generator with ATS | Long-duration backup | Transfer gap; typically combined with a UPS to bridge startup time |

### Integration with Generators and Upstream Systems

A UPS often bridges the interval between a mains failure and generator readiness (typically 10–30 seconds) and then conditions the generator output.

- **Generator sizing:** a generator feeding a UPS with a conventional rectifier sees a nonlinear load and needs derating, commonly sized at 1.5 to 2 times the UPS kVA for six-pulse rectifiers without input filters, and closer to 1.25 to 1.5 for UPS units with low-distortion (IGBT or active) front ends. [Inference: values vary by generator manufacturer and regulator design.]
- **Walk-in / soft-start:** many UPS rectifiers ramp up input power gradually over 5–30 seconds when mains or generator power returns, to avoid overloading the generator.
- **Input frequency tolerance:** the UPS must accept the generator frequency variation, which is wider than the grid.
- **Bypass behavior:** when the UPS is fed from a generator, a transfer to bypass may occur if the inverter and bypass are not synchronized, so verify frequency windows.

### Installation, Grounding, and Wiring

Good power quality equipment still requires correct installation.

1. **Input protection:** install the overcurrent device specified by the UPS manufacturer. Observe the UPS inrush current when sizing breakers (use time-delay or appropriate curve characteristics).
2. **Neutral and grounding:** follow the manufacturer's instructions for neutral handling. For double-conversion units, a separate source for the bypass must have the same neutral reference as the main input. A UPS or isolation transformer that creates a **separately derived system** requires a neutral-to-ground bond at the new source, while a non-isolated UPS output does not (local code governs). Keep a single neutral-to-ground bond point in the downstream system to avoid ground loops and circulating currents.
3. **Maintenance bypass:** include a make-before-break maintenance bypass switch that allows UPS servicing without interrupting the load.
4. **Emergency power off (EPO):** wire according to safety requirements, and ensure that an unintended EPO activation cannot easily be triggered.
5. **Cable sizing:** account for the input current at low battery voltage and for the DC cable run from external battery cabinets (high currents, short and heavy cables).
6. **Segregation:** route UPS output cabling separately from sensitive signal wiring, and bond the UPS enclosure to the equipotential bonding system.
7. **Ventilation and temperature:** keep UPS and batteries within their rated ambient range, with free airflow and appropriate clearances.
8. **Surge protection:** install a surge protective device upstream of the UPS and where appropriate on bypass lines. Even an online UPS requires a surge-rated front end, and it does not replace an SPD.

### Selective Protection and Load Management

- **Backup only critical loads.** Motors, heaters, and other non-critical loads should not be on the UPS. Large inductive loads can cause inrush overload.
- **Use dedicated UPS output distribution** with branch overcurrent protection, selected so a downstream fault trips the branch device instead of causing the UPS to transfer to bypass or shut down. UPS short-circuit current capability is limited, and often below what is required to clear a standard breaker quickly. [Inference: verify the specific UPS fault-current capability and coordinate with fast-acting fuses or miniature breakers.]
- **Stagger startup** of loads after a power return to avoid cumulative inrush.
- **Consider redundancy** (N+1 parallel UPS) for processes where UPS failure cannot be tolerated.

### PLC-Based Monitoring and Control of Power Quality

#### Typical Signals

| Signal | Source | Use |
| --- | --- | --- |
| UPS on-battery | Dry contact or serial/Ethernet | Start graceful procedures, alarm |
| Low-battery warning | Dry contact or serial/Ethernet | Initiate controlled shutdown |
| UPS fault / bypass active | Dry contact or serial/Ethernet | Alarm, maintenance request |
| Remaining runtime / load % | SNMP, Modbus, or vendor protocol | Trending, predictive maintenance |
| Input voltage / frequency | Power meter or UPS interface | Event correlation |
| SPD status | Remote signaling contact | Replacement alert |

#### Controlled Shutdown Logic Example

The IEC 61131-3 Structured Text below handles a loss of mains: after a delay it starts an orderly shutdown, and it shuts down immediately on a low-battery signal.

```iecst
PROGRAM UPS_Supervision
VAR
    UPS_OnBattery      : BOOL;     // Dry contact: TRUE when running on battery
    UPS_LowBattery     : BOOL;     // Dry contact: TRUE when battery low
    UPS_Fault          : BOOL;     // Dry contact: TRUE when UPS in fault (NC wiring recommended)
    tonOutage          : TON;
    OutageDelayElapsed : BOOL;
    ShutdownRequest    : BOOL;
    Alarm_OnBattery    : BOOL;
    Alarm_LowBattery   : BOOL;
    Alarm_UPSFault     : BOOL;
    Mains_Restored     : BOOL;
    ReturnTimer        : TON;
    Auto_Restart_OK    : BOOL;
END_VAR

// Alarm outputs
Alarm_OnBattery  := UPS_OnBattery;
Alarm_LowBattery := UPS_LowBattery;
Alarm_UPSFault   := UPS_Fault;

// Ignore short sags: wait 30 s on battery before initiating shutdown
tonOutage(IN := UPS_OnBattery, PT := T#30S);
OutageDelayElapsed := tonOutage.Q;

// Shutdown on prolonged outage or low battery; latch until reset
IF OutageDelayElapsed OR UPS_LowBattery THEN
    ShutdownRequest := TRUE;
END_IF;

// Restart permissive: mains stable for 60 s
Mains_Restored := NOT UPS_OnBattery;
ReturnTimer(IN := Mains_Restored AND ShutdownRequest, PT := T#60S);
Auto_Restart_OK := ReturnTimer.Q;

// Clear request only after stable mains; process restart still needs an operator or sequence permissive
IF Auto_Restart_OK THEN
    ShutdownRequest := FALSE;
END_IF;
END_PROGRAM
```

**Note:** The 30 s and 60 s values are examples and must be chosen from the process, the UPS runtime, and the safe-state requirements. Restart behavior should respect machine safety rules and may require manual confirmation.

#### Data Retention and Safe Shutdown

- Use **retentive memory** for critical process variables and verify behavior during power loss and return.
- Use the PLC's **power-fail interrupt/organization block** (where supported) to write final states before the supply collapses.
- Keep **battery or capacitor backup** for the PLC's real-time clock and RAM, and monitor its state (many CPUs provide a battery-low diagnostic).
- For PC-based or industrial-PC controllers, a UPS signaling interface (USB, serial, SNMP) triggers an operating-system shutdown to protect the file system.

### Power Quality Monitoring and Diagnosis

Intermittent PLC faults often need measurement. A structured approach:

1. **Correlate events:** compare PLC fault timestamps with utility events, switching events, and load starts.
2. **Measure at the right place:** monitor at the PLC panel's supply input, not only at the service entrance, since local wiring and loads shape the voltage.
3. **Use a recording power quality analyzer** (IEC 61000-4-30 Class A for compliance-grade measurements, Class S for surveys) with sag, swell, transient, harmonic, and flicker capture.
4. **Capture waveforms** of voltage and current during events to separate source-side from load-side causes. A sag with current *rising* usually indicates a downstream (load-side) cause such as a motor start. A sag with current *falling* or normal points toward an upstream cause.
5. **Measure ground and neutral** currents and voltage between neutral and ground at the PLC.
6. **Check the DC rail** with an oscilloscope or recording meter, because ripple, droop, and brief dropouts on 24 V often explain resets better than AC-side readings.

#### Typical Findings and Remedies

| Finding | Probable Cause | Remedy |
| --- | --- | --- |
| Brief 24 V rail drops, CPU resets | Insufficient hold-up, overloaded supply, long sags | Buffer module or DC UPS, supply sizing, UPS |
| Sags correlate with motor start | Shared feeder, high source impedance | Soft starters, separate feeders, UPS for control power |
| High neutral current, hot neutral | Triplen harmonics | Oversized or K-rated neutral, harmonic mitigation |
| High neutral-to-ground voltage | Shared neutrals, bad connections, UPS or transformer bonding errors | Correct bonding, repair connections |
| Frequent transient events | Switching of nearby loads or capacitors | SPDs, isolation transformer, suppression at the source |
| High voltage THD | Large rectifier loads, weak supply | Line reactors, active filters, upstream improvements |

### UPS Maintenance and Lifecycle

- **Preventive maintenance:** follow the manufacturer's schedule, including cleaning, tightening of terminals, and checking fans and capacitors.
- **Aging components:** electrolytic capacitors in the rectifier and inverter, and cooling fans, typically need replacement on a multi-year interval. [Inference: typical intervals are roughly 5–7 years for fans and 7–10 years for capacitors, subject to temperature.]
- **Battery testing:** schedule periodic runtime tests and compare to design values, and replace at the end-of-life threshold.
- **Firmware and event logs:** review logs for repeated bypass transfers, overloads, and battery tests.
- **Spare strategy:** keep spare battery modules and critical spares for fast restoration.
- **Documentation:** record load, runtime, installation date, and maintenance in a lifecycle register.
- **Safety:** battery strings and DC buses carry high energy even when the UPS is switched off, so follow lockout/tagout and manufacturer procedures.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Sizing by VA only | Watt limit exceeded; UPS overloaded | Check both VA and W ratings |
| Using a simulated-sine UPS for PLC power supplies with active PFC | Overheating, shutdown, or malfunction on battery | Specify a pure sine wave output |
| Putting motors and heaters on the UPS | Inrush overload, short runtime | Back up only critical control loads |
| Ignoring battery aging and temperature | Runtime much shorter than expected | Apply derating, replace on schedule, control ambient |
| No maintenance bypass | Load outage for every service event | Install a make-before-break bypass |
| Assuming a UPS replaces surge protection | Surges and lightning damage the UPS or load | Install SPDs upstream and on exposed lines |
| Multiple neutral-ground bonds downstream of the UPS | Ground loops, noise, safety issues | Bond at a single point as required by code |
| No status signaling to the PLC | Silent battery or UPS failure | Wire alarms and runtime data to the PLC |
| Starting multiple UPS-backed loads simultaneously | Inrush trips overload | Stagger starts and verify inrush limits |
| Testing only the UPS, not the whole chain | Latent faults in transfer, wiring, or settings | Perform periodic end-to-end power-fail tests |

### Selection Checklist

1. Quantify the disturbance profile: sags, interruptions, harmonics, transients (from measurement where possible).
2. Determine the PLC and I/O power-supply tolerance (hold-up time, voltage range, waveform compatibility).
3. Decide AC UPS versus DC UPS versus buffer module, based on runtime requirement and load type.
4. Choose topology: offline, line-interactive, or online double-conversion, per criticality.
5. Size VA, watts, and battery runtime with growth, loading, and aging margins.
6. Select battery chemistry and verify operating temperature and maintenance capability.
7. Check compatibility with the generator (if present), input harmonic limits, and bypass behavior.
8. Provide upstream SPD, maintenance bypass, selective downstream protection, and correct neutral/ground handling.
9. Integrate status and runtime signaling to the PLC and implement controlled shutdown and restart logic.
10. Plan testing, maintenance, battery replacement, and documentation for the lifecycle.

**Conclusion**

Power quality and UPS systems protect PLC installations against the most common causes of unexplained control-system outages: voltage sags, short interruptions, undervoltage, harmonics, and noise. The most reliable approach is layered: understand the real disturbance profile through measurement, match the mitigation (power-supply hold-up, buffer modules, DC UPS, AC UPS topology) to the disturbance and the load's tolerance, size for both power and battery runtime with realistic margins, and install with correct grounding, bypass, and surge protection. Integrating UPS and power-quality status into the PLC enables controlled shutdowns and predictive maintenance. Specific ratings, hold-up times, topologies, and standards details vary by product and standard edition, so always verify against current manufacturer data and applicable regulations.

**Related Topics**

- Surge protection and transient suppression (SPD coordination and installation)
- Equipotential bonding and grounding of control systems
- Harmonic analysis and mitigation for VFD installations (IEEE 519)
- Generator and ATS integration for control systems
- Redundant 24 V DC power supply design and selectivity
- Battery management systems and battery maintenance programs
- Power quality monitoring with Modbus/SNMP meters and PLC integration
- Voltage sag ride-through testing (IEC 61000-4-11, SEMI F47)
- Safe-state design and power-fail handling in PLC programs
- Energy efficiency and eco-mode operation of UPS systems