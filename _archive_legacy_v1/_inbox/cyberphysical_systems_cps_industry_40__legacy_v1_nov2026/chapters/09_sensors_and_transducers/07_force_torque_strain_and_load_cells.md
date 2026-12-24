## Force, Torque, Strain, and Load Cells


### Overview

Force, torque, and strain measurements quantify mechanical loading in machines, structures, and processes. In Cyber-Physical Systems (CPS) and Industry 4.0 they support weighing and batching, press and assembly monitoring, robotic grippers and force-controlled joints, torque-controlled fastening, structural health monitoring, and condition monitoring of drivetrains.

A **transducer** converts one physical quantity into another. Most devices here share one architecture: a **spring element** (a precisely machined elastic body) deforms under load, and a **strain-sensing stage** converts that deformation into an electrical signal. The load is therefore measured indirectly, through strain in the spring element.

**Key Points**

- Strain is the fractional change in length; force and torque are inferred from strain via the spring element's geometry and material properties.
- Bonded metallic foil strain gauges in a Wheatstone bridge are the dominant transduction method; semiconductor, capacitive, piezoelectric, and vibrating-wire types serve niches.
- A load cell is a packaged force transducer; its performance depends on mechanical design, temperature compensation, and mounting as much as on the gauge itself.
- Signal levels are millivolt-scale, so excitation, shielding, amplification, and high-resolution ADCs are central design concerns.
- Figures below are typical; they vary by manufacturer, capacity, and installation, so verify against datasheets.

```mermaid
flowchart LR
    F[Applied force or torque] --> SE[Spring element deforms]
    SE --> SG[Strain gauges bonded to element]
    SG --> WB[Wheatstone bridge, millivolt output]
    WB --> AMP[Instrumentation amplifier and filter]
    AMP --> ADC[ADC and digital compensation]
    ADC --> OUT[Output: analog, RS-485, Ethernet, IO-Link]
    OUT --> PLC[PLC / Edge gateway / IIoT]
```

### Fundamentals: Stress, Strain, and Elasticity

**Force** $F$ (newton, N) is the interaction that accelerates a mass: $F = m a$. Weighing converts force to mass using local gravity: $F = m g$.

**Stress** is force per unit area, $\sigma = F/A$ (Pa). **Strain** is dimensionless deformation:

$$\varepsilon = \frac{\Delta L}{L}$$

It is often quoted in microstrain ($\mu\varepsilon = 10^{-6}$). In the elastic region, Hooke's law links them through Young's modulus $E$:

$$\sigma = E\,\varepsilon$$

**Poisson's ratio** $\nu$ relates transverse to axial strain: $\varepsilon_{trans} = -\nu\,\varepsilon_{axial}$ (about 0.3 for steel).

**Example**

A steel column ($E = 200\,GPa$) with cross-section $A = 5\times10^{-4}\,m^2$ carries a compressive load of 50 kN.

$$\sigma = \frac{50000}{5\times10^{-4}} = 100\,MPa, \qquad \varepsilon = \frac{100\times10^{6}}{200\times10^{9}} = 500\,\mu\varepsilon$$

The strain is only 0.05 %, which is why strain sensing needs a sensitive electrical readout.

**Torque** $\tau$ (N·m) is a twisting moment: $\tau = F\,r$ (force times perpendicular lever arm). For a solid circular shaft of diameter $d$, the maximum shear stress at the surface is:

$$\tau_{shear} = \frac{16\,T}{\pi d^3}$$

and the shear strain is $\gamma = \tau_{shear}/G$, where $G$ is the shear modulus. Principal strains occur at ±45° to the shaft axis, which dictates gauge orientation in torque sensors.

### Strain Gauges

#### Principle

A **metallic foil strain gauge** is a thin resistive grid bonded to the specimen. Stretching lengthens and narrows the conductor, increasing resistance. The **gauge factor** relates the two:

$$GF = \frac{\Delta R / R}{\varepsilon}$$

Metallic foil gauges (constantan or Karma alloys) have $GF \approx 2$. Semiconductor (piezoresistive) gauges reach $GF$ of roughly 50–150 or more but are strongly temperature dependent and less linear.

**Example**

A 350 Ω gauge with $GF = 2.0$ under 500 µε:

$$\frac{\Delta R}{R} = 2.0 \times 500\times10^{-6} = 1.0\times10^{-3}, \qquad \Delta R = 0.35\,\Omega$$

A 0.35 Ω change on 350 Ω is too small to measure directly with a simple divider, which motivates the bridge.

#### Gauge Patterns and Materials

| Pattern | Use |
| --- | --- |
| Uniaxial | Single known strain direction (tension/compression bars) |
| Two-element (tee) rosette | Bending and axial separation |
| 45° rosette (rectangular, three elements) | Unknown principal strain directions |
| Shear (chevron / 90° V) pattern | Torque shafts, shear-beam load cells |
| Diaphragm / rosette-type | Pressure transducers |

Adhesive, gauge backing, and protective coating determine creep, hysteresis, and environmental life. Gauges must be temperature-matched to the spring-element material (self-temperature-compensated gauges) to limit apparent strain from thermal expansion.

### Wheatstone Bridge Signal Conditioning

A **Wheatstone bridge** converts small resistance changes into a differential voltage and cancels common-mode effects. With excitation $V_{ex}$, the general output for four arms $R_1..R_4$ is:

$$V_{out} = V_{ex}\left(\frac{R_3}{R_3+R_4} - \frac{R_2}{R_1+R_2}\right)$$

For small changes with all arms nominally equal to $R$:

| Configuration | Active gauges | Output |
| --- | --- | --- |
| Quarter bridge | 1 | $V_{out} \approx \dfrac{V_{ex}\,GF\,\varepsilon}{4}$ |
| Half bridge (bending, Poisson) | 2 | $V_{out} \approx \dfrac{V_{ex}\,GF\,\varepsilon}{2}$ (bending) |
| Full bridge | 4 | $V_{out} = V_{ex}\,GF\,\varepsilon$ (bending/axial with proper placement) |

Full bridges give the highest sensitivity, self-cancel temperature and unwanted loads (for example, bending in an axial load cell), and are standard in load cells.

**Example**

A full-bridge load cell with a rated output of 2.0 mV/V and $V_{ex} = 5\,V$ produces 10 mV at full capacity. At 30 % of capacity, the output is 3.0 mV.

```mermaid
flowchart TD
    VEX[Excitation +] --> R1[Gauge 1: tension]
    VEX --> R3[Gauge 3: tension]
    R1 --> OUTP[Signal +]
    R2[Gauge 2: compression] --> OUTP
    R3 --> OUTN[Signal -]
    R4[Gauge 4: compression] --> OUTN
    R2 --> GND[Excitation -]
    R4 --> GND
```

#### Practical Conditioning Issues

- **Lead wire resistance:** In a quarter bridge, lead resistance adds error and temperature sensitivity. Use 3-wire quarter-bridge connections. Load cells use **6-wire** connection with **sense lines** that measure the actual excitation at the cell so cable resistance drift is removed.
- **Shunt calibration:** A known resistor is switched across one arm to simulate a known strain, verifying the whole chain. For a shunt resistor $R_c$ across a gauge $R_g$, the simulated strain is approximately:

$$\varepsilon_{sim} \approx \frac{R_g}{GF\,(R_g + R_c)}$$

- **Amplification:** Instrumentation amplifiers with low offset and drift; 24-bit sigma-delta ADCs (with 50/60 Hz notch filtering) are common.
- **Ratiometric measurement:** Use the excitation as the ADC reference so excitation drift cancels.
- **AC excitation (carrier frequency):** Reduces thermal EMF and drift errors in high-precision systems.
- **Noise:** Twisted shielded cable, proper shield termination, and short runs; avoid ground loops.

### Load Cells

A **load cell** is a force transducer, typically a strain-gauge bridge on a precisely machined spring element, with temperature compensation and a calibrated rated output.

#### Types by Spring Element

| Type | Loading | Typical use |
| --- | --- | --- |
| Bending beam (single/double-ended) | Bending | Platform scales, tank weighing |
| Shear beam | Shear | Industrial scales, hoppers, vessels |
| Compression canister / column | Compression | Truck scales, silos, presses |
| S-type (Z-beam) | Tension or compression | Hanging scales, crane scales, material testing |
| Single-point (parallelogram) | Off-center platform loads | Retail and bench scales |
| Pancake / low-profile | Compression (and tension) | Presses, robotic and test fixtures |
| Ring-torsion | Compression | High-capacity, compact tanks |
| Multi-axis (force/torque sensors) | 3 to 6 components | Robotics, biomechanics, assembly |

#### Other Transduction Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Strain-gauge (metal foil) | Bridge resistance change | Accuracy, cost, versatility | Needs conditioning, creep |
| Piezoelectric (quartz) | Charge generated by dynamic force | High stiffness, kHz to MHz response, impact and press monitoring | Cannot hold static load (charge leakage) |
| Capacitive | Gap change alters capacitance | Low drift, low power | Sensitive to EMI and humidity |
| Vibrating wire / resonant | Frequency shift of a tensioned wire | Excellent long-term stability, long cable runs (geotechnical) | Slow dynamic response |
| Hydraulic / pneumatic | Fluid pressure in a diaphragm | No electrical power in hazardous areas | Temperature sensitivity, complexity |
| Magnetoelastic | Permeability changes with stress | Robust, contactless on shafts | Calibration complexity |

#### Key Specifications

- **Rated capacity** and **safe overload** (commonly 150 % of capacity) and **ultimate overload** (often 300 %). Choose capacity with margin for dynamic loads and shocks.
- **Rated output (sensitivity)**, in mV/V (typical 1–3 mV/V).
- **Nonlinearity, hysteresis, repeatability, creep**, and **temperature effect on zero and span**. Typical combined error for industrial cells is about 0.02 % to 0.05 % of rated output; precision cells are better.
- **Zero balance** (initial output at no load) and **input/output resistance** (commonly 350 Ω or 1000 Ω bridges).
- **Ingress protection (IP)**, materials (alloy steel, stainless steel, aluminum), sealing (hermetic vs. potted), and hazardous-area approvals where applicable.
- **OIML R60 / NTEP classes** for legal-for-trade weighing (for example C3 with 3000 divisions).

Values are typical and vary by manufacturer.

#### Weighing System Design

A multi-cell weighing system (for example, a tank on three or four cells) sums the outputs through a junction box or digitally.

$$W_{total} = \sum_{i=1}^{n} k_i\,(S_i - S_{0,i})$$

where $S_i$ is the reading of cell $i$, $S_{0,i}$ its zero, and $k_i$ its span factor. Corner (shift) adjustment in an analog junction box, or per-cell calibration in digital systems, equalizes response across load positions.

Design points:

- **Mounting hardware:** Load buttons, swivel feet, or flexure mounts allow thermal expansion and reject side loads. Rigid connections and pipe stresses introduce force shunts.
- **Check rods and stops** limit lateral movement and uplift in tanks exposed to wind or seismic loads.
- **Piping and cables** should be flexible connections that don't share load.
- **Dead load subtraction (tare)** is handled by zeroing; the load cell must have the range to carry dead load plus live load.
- **Environment:** Wind, vibration, temperature gradients, and electromagnetic interference affect readings.

#### Digital Weighing Example

```python
from dataclasses import dataclass

@dataclass
class LoadCellChannel:
    zero_counts: float          # ADC counts at no load (tare reference)
    span_counts: float          # ADC counts at calibration weight
    cal_weight_kg: float        # known calibration weight

    def kg(self, counts: float) -> float:
        return (counts - self.zero_counts) * self.cal_weight_kg / (self.span_counts - self.zero_counts)

def total_weight(channels, readings):
    return sum(ch.kg(c) for ch, c in zip(channels, readings))

# Calibration data for a 4-cell tank (each cell calibrated on its own)
chs = [LoadCellChannel(8000, 108000, 1000.0) for _ in range(4)]
counts = [58000, 60500, 57500, 59000]   # live readings

print(f"Gross weight: {total_weight(chs, counts):.1f} kg")
```

**Output**



```
Gross weight: 2000.0 kg
```

Each cell contributes (counts − 8000)/100 kg: 500 + 525 + 495 + 510 = 2030 kg is not the result here, since the sums must be checked: (58000−8000)/100 = 500.0, (60500−8000)/100 = 525.0, (57500−8000)/100 = 495.0, (59000−8000)/100 = 510.0, giving a total of **2030.0 kg**. The correct printed output for these inputs is therefore:



```
Gross weight: 2030.0 kg
```

#### Filtering and Stability

Weighing signals contain vibration and process noise. Common approaches:

- **Moving-average or exponential filter:**

$$y_k = \alpha\,x_k + (1-\alpha)\,y_{k-1}, \qquad 0<\alpha\le1$$

- **Notch filters** at known mechanical or mains frequencies.
- **Motion detection** flags unstable readings, which is required for legal-for-trade weighing.

Stronger filtering improves stability but adds delay, which limits control-loop speed and batching accuracy.

### Torque Sensors

#### Measurement Principles

| Technology | Principle | Notes |
| --- | --- | --- |
| Strain-gauge shaft (rotary) | Full bridge on shaft, gauges at ±45° sense shear | Most common; signal transfer via slip rings, rotary transformer, or wireless telemetry |
| Reaction torque sensor (static) | Sensor is fixed and measures reaction of the housing | No rotating electronics; suits test benches, fastening |
| Magnetoelastic | Shaft's magnetic permeability changes with stress | Contactless, robust, common in automotive |
| Surface acoustic wave (SAW) | Resonator frequency shifts with strain | Passive wireless, small |
| Optical / phase-shift | Angular twist between two toothed wheels measured as time or phase difference | Contactless, high speed |
| Motor-current estimation | Torque approximated from current in servo/AC drives | No extra sensor; accuracy limited by motor model, temperature, and friction |

For a strain-gauge torque shaft with gauges at ±45° in a full bridge, the bridge output is:

$$V_{out} \approx \frac{V_{ex}\,GF\,\gamma}{2}, \qquad \gamma = \frac{\tau_{shear}}{G}$$

where $\gamma$ is the shear strain (equal to twice the 45° principal strain magnitude). This yields a signal proportional to torque with rejection of axial and bending loads.

**Example**

A solid steel shaft with $d = 20\,mm$ carries $T = 100\,N\cdot m$.

$$\tau_{shear} = \frac{16 \times 100}{\pi (0.02)^3} = \frac{1600}{2.513\times10^{-5}} \approx 63.7\,MPa$$

With $G \approx 79\,GPa$: $\gamma \approx 8.06\times10^{-4}$ (806 µε shear). This is the strain the bridge must resolve.

#### Rotary vs. Reaction, and Mechanical Power

- **Rotary torque sensors** are inline between drive and load; they also commonly measure speed with an encoder.
- **Mechanical power** follows from torque and angular speed:

$$P = \tau\,\omega = \tau\,\frac{2\pi n}{60}$$

where $n$ is speed in rpm. Torque and speed measured together give shaft power and drivetrain efficiency.

**Example**

$T = 100\,N\cdot m$ at $n = 1500\,rpm$: $\omega = 157.08\,rad/s$, so $P = 15.71\,kW$.

#### Installation Considerations

- Use **flexible couplings** (for example, double-flex or bellows) to avoid parasitic bending and axial loads that cause crosstalk and damage.
- Respect **torsional stiffness** and **inertia** of the sensor; they alter drivetrain dynamics in test benches.
- Mind **critical speed**, balance quality, and **overload/limit torque**. Shock loads at startup or crash events can exceed rated torque.
- For **torque wrenches and fastening tools**, torque-angle monitoring detects cross-threading and joint faults better than torque alone.

### Force and Torque in Robotics and Automation

- **Six-axis force/torque (F/T) sensors** at a robot wrist measure $F_x, F_y, F_z, M_x, M_y, M_z$ for assembly, polishing, hand guiding, and collision detection. A calibration matrix $C$ maps raw bridge outputs $\mathbf{v}$ to the wrench $\mathbf{w}$:

$$\mathbf{w} = C\,\mathbf{v}$$

- **Gravity and tool compensation:** The tool's weight contributes a pose-dependent force at the sensor. Compensate using the tool's mass, center of mass, and orientation.
- **Force-controlled tasks:** Impedance or admittance control uses force feedback to regulate contact. Sensor bandwidth, filtering delay, and compliance in the loop determine stability.
- **Collaborative safety:** Force and torque limits for human-robot collaboration are defined in standards such as ISO/TS 15066 (now incorporated in ISO 10218 revisions); consult the current standard for allowable values.
- **Joint torque sensing** in collaborative robots supports precise contact detection and gravity compensation.

```mermaid
flowchart LR
    W[Robot wrist F/T sensor] --> RAW[Raw bridge signals]
    RAW --> CAL[Calibration matrix]
    CAL --> GC[Gravity and tool compensation]
    GC --> FLT[Low-pass filter]
    FLT --> CTRL[Admittance / impedance controller]
    CTRL --> ROBOT[Robot motion command]
    ROBOT --> W
```

### Industrial Interfaces and Integration

- **Analog outputs:** 4–20 mA, 0–10 V, or raw mV/V from the cell into a transmitter or indicator.
- **Digital load cells and transmitters:** RS-485 (Modbus RTU), CANopen, PROFIBUS, PROFINET, EtherNet/IP, EtherCAT, and IO-Link, with on-board ADC, linearization, and diagnostics.
- **Data pipeline:** Sensor → PLC/controller → edge gateway (OPC UA, MQTT) → historian/cloud. Time-stamp values and carry quality flags.
- **Diagnostics:** Bridge imbalance, excitation monitoring, overload counters, and drift trends support predictive maintenance.
- **Structural health monitoring (SHM):** Networks of strain gauges or fiber Bragg gratings detect fatigue, cracks, and overload in bridges, cranes, wind-turbine blades, and machine frames. Fiber Bragg grating strain follows $\Delta\lambda_B/\lambda_B \approx (1-p_e)\,\varepsilon$ (with photoelastic constant $p_e \approx 0.22$ for silica), plus temperature terms.
- **Functional safety:** Overload protection, overweight interlocks, and safe force limits may be safety functions requiring evaluation against IEC 61508, ISO 13849, or applicable machinery standards.

### Calibration and Traceability

- **Deadweight machines** apply known forces via calibrated masses, corrected for local gravity and air buoyancy. They are the primary standard for force.
- **Reference (transfer standard) load cells** in a comparison machine cover higher capacities.
- **Calibration data** include zero, span, linearity points (ascending and descending for hysteresis), and temperature effects.
- Use **ISO 376** (force-proving instruments), **OIML R60**, and related standards as references; consult current versions.
- **Recalibration intervals** depend on use, shock history, and regulatory requirements (legal-for-trade systems are periodically verified by authorities).

$$W_{true} = m\,g_{local}\left(1 - \frac{\rho_{air}}{\rho_{mass}}\right)$$

The buoyancy factor is small but matters in high-accuracy calibration.

### Common Error Sources and Mitigations

| Error source | Affects | Mitigation |
| --- | --- | --- |
| Temperature gradients and thermal drift | All strain-gauge systems | Compensated cells, thermal shielding, temperature correction |
| Off-axis loads, side forces, and moments | Load cells, torque sensors | Proper mounts, flexible couplings, multi-axis correction |
| Creep and hysteresis | Strain-gauge cells | High-quality spring elements and bonding, characterize and correct |
| Force shunts (pipes, hoses, cables) | Weighing systems | Flexible connections, isolate from structure |
| Cable resistance and moisture | Bridge signals | 6-wire sense lines, sealed connectors, dry cable entries |
| Electrical noise and ground loops | mV-level signals | Shielding, isolation, differential input, notch filtering |
| Vibration and dynamic loads | Weighing, batching | Filtering, mechanical damping, motion detection |
| Overload and shock damage | All | Overload stops, sized capacity, shock logging |
| Gauge adhesive degradation | Bonded gauges | Proper installation, protective coatings, periodic checks |
| Tilt and levelness | Weighing | Level mounts, tilt compensation |
| Local gravity variation | Mass measurement | Calibrate at site or apply gravity correction |

### Conclusion

Force, torque, and strain sensing rests on a common chain: a spring element converts load to strain, a strain gauge or alternative transducer converts strain to an electrical signal, and a bridge, amplifier, and ADC turn that signal into calibrated data. Load cells package this chain for weighing and force measurement, torque sensors adapt it to rotating and reaction shafts, and multi-axis sensors extend it to robotics. Real-world accuracy depends on mechanical installation, temperature effects, cabling, and calibration at least as much as on the sensing element. Modern digital transmitters add filtering, diagnostics, and industrial communication that feed control and analytics in Industry 4.0 systems. Performance values vary by manufacturer and conditions, so confirm with datasheets and site calibration.

### Related Topics

- Strain gauge installation, surface preparation, and adhesive selection
- Instrumentation amplifiers, sigma-delta ADCs, and bridge excitation design
- Fiber Bragg grating and distributed fiber-optic strain sensing
- Six-axis force/torque sensors and force-controlled robot manipulation
- Legal-for-trade weighing (OIML R60, NTEP) and multi-cell scale design
- Piezoelectric force sensing for press and impact monitoring
- Torque-angle fastening strategies and joint quality monitoring
- Structural health monitoring and fatigue life estimation
- Motor-current-based torque estimation in servo drives
- IO-Link and digital load cell integration with OPC UA and MQTT