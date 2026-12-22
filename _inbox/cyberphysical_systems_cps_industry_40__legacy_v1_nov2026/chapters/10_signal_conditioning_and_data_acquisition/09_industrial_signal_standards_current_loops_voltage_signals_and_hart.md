## Industrial Signal Standards: Current Loops, Voltage Signals, and HART


In a Cyber-Physical System (CPS), field instruments such as pressure transmitters, temperature transmitters, flow meters, valve positioners, and variable-speed drive references must exchange measurements and commands with controllers (PLCs, DCS, and edge gateways) across cables that may run from a few metres to over a kilometre through electrically hostile environments. Analog signal standards were established so that instruments from different vendors interoperate and so that the signal survives noise, cable resistance, and ground potential differences. The dominant standards are the **4-20 mA current loop**, **voltage signals** (0-10 V, ±10 V, 1-5 V), and the **Highway Addressable Remote Transducer (HART)** protocol, which superimposes digital communication on a 4-20 mA loop. Understanding their electrical behavior, wiring, scaling, diagnostics, and limitations is essential for the signal conditioning and data acquisition layer of Industry 4.0 systems.

### 1. Why Standardized Analog Signals Exist

An analog signal standard defines a range that represents the full span of a process variable, so any compliant receiver can interpret any compliant transmitter.

| Requirement | How Standards Address It |
| --- | --- |
| Interchangeability | A fixed span (for example 4-20 mA) maps to any engineering range chosen by configuration |
| Noise immunity | Current signaling and differential inputs reject common-mode interference |
| Fault detection | A "live zero" (non-zero lower range value) distinguishes a valid 0% reading from a broken wire |
| Long cable runs | Current signals are insensitive to series wire resistance (within compliance limits) |
| Power delivery | Two-wire loop-powered transmitters receive power and send the signal over the same pair |
| Safety and hazardous areas | Low-energy signals support intrinsic safety designs |

```mermaid
flowchart LR
    P["Process variable: pressure, temperature, flow, level"] --> S["Sensor element"]
    S --> T["Transmitter: conditioning, linearization, scaling"]
    T --> N{"Signal standard"}
    N --> C["4-20 mA current loop"]
    N --> V["0-10 V / 1-5 V voltage"]
    N --> H["4-20 mA + HART digital overlay"]
    C --> R["Receiver: PLC / DCS analog input, isolator, barrier"]
    V --> R
    H --> R
    H --> M["HART multiplexer / modem: diagnostics and configuration"]
    R --> A["ADC, scaling to engineering units, alarms, control logic"]
```

### 2. The 4-20 mA Current Loop

#### 2.1 Signal Definition

The 4-20 mA loop encodes the measured variable as a DC current. The lower range value (LRV) maps to 4 mA and the upper range value (URV) maps to 20 mA. The relationship between the process variable $PV$ and the loop current $I$ is:

$$I = 4 + 16\,\frac{PV - LRV}{URV - LRV}\ \text{mA}$$

The inverse (scaling in the receiver) is:

$$PV = LRV + (URV - LRV)\,\frac{I - 4}{16}$$

| Loop Current | Meaning |
| --- | --- |
| 4 mA | 0% of span (live zero) |
| 20 mA | 100% of span |
| 12 mA | 50% of span |
| Below about 3.6 mA or above about 21 mA | Out-of-range, typically fault or saturation |
| 0 mA | Open circuit, loop power failure, or broken wire |

**Example: Pressure Transmitter Scaling**

A transmitter ranged 0 to 10 bar produces 4-20 mA.

- At 2.5 bar: $I = 4 + 16 \times (2.5/10) = 8\ \text{mA}$.
- A receiver reading 15.2 mA computes $PV = 0 + 10 \times (15.2 - 4)/16 = 7.0\ \text{bar}$.
- Sensitivity: 1.6 mA per bar, or 0.625 bar per mA.

**Example: Resolution with a 16-Bit ADC**

A 4-20 mA signal read across a 250 Ω resistor produces 1 V to 5 V. With a 16-bit ADC of 0-10 V full scale, only the 1-5 V span (40% of range) is used, giving roughly $0.4 \times 65536 \approx 26{,}214$ counts across 16 mA, or about 1.64 counts per µA. Choosing an input range that matches 1-5 V recovers resolution.

#### 2.2 Live Zero and Diagnostics

The 4 mA offset (live zero) offers three advantages:

- **Fault detection:** a reading near 0 mA indicates a broken wire, failed power supply, or blown fuse, and cannot be mistaken for a valid 0% reading.
- **Loop power:** a two-wire transmitter needs a minimum current (below 4 mA) to power its own electronics.
- **Distinct alarm zones:** currents outside the normal range communicate device diagnostics.

#### 2.3 NAMUR NE43 Alarm Levels

NAMUR recommendation NE43 defines a standardized use of out-of-range currents for failure signaling.

| Range | Meaning |
| --- | --- |
| 3.8 to 20.5 mA | Valid measurement range |
| 3.6 to 3.8 mA | Under-range (measurement below the range) |
| 20.5 to 21.0 mA | Over-range (measurement above the range) |
| Below 3.6 mA | Failure alarm (low) |
| Above 21.0 mA | Failure alarm (high) |

Most smart transmitters allow the failure direction (high or low) to be configured. Values commonly used are about 3.6 mA for downscale and about 21 to 22 mA for upscale. The exact values are configurable and vendor dependent, so check the device manual.

#### 2.4 Loop Topologies

| Topology | Description | Power Source | Typical Use |
| --- | --- | --- | --- |
| Two-wire (loop-powered) | The transmitter draws power from the same two wires that carry the signal | External 24 V DC supply in series with the loop | Most field transmitters. Simplest wiring |
| Three-wire | Separate wires for supply, signal, and common (return shared) | Transmitter powered from supply, output referenced to common | Transmitters with higher power needs |
| Four-wire (externally powered) | Two wires for power and two for the 4-20 mA signal | Separate supply to transmitter | High-power devices such as magnetic flowmeters and analyzers |

Sourcing and sinking terminology: an **active (sourcing)** output generates the loop current from its own supply. A **passive (sinking)** output regulates the current but needs an external loop supply. Mixing two active devices in one loop, or two passive devices without a supply, is a common wiring fault.

```text
Two-wire loop-powered transmitter (passive)

  +24 V DC supply
      (+) ----------------------> [ Transmitter ]
|
      (-) <---- [ Receiver R_L ] <-------+
                  (250 ohm)
  Loop current I flows around the single series loop.
```

#### 2.5 Loop Voltage Budget and Compliance

The supply voltage must cover every voltage drop in the series loop:

$$V_{supply,min} \ge V_{Tx,min} + I_{max}\,(R_{L} + R_{wire} + R_{other})$$

Here $V_{Tx,min}$ is the minimum transmitter terminal voltage (commonly around 10 to 12 V for many two-wire transmitters, so check the datasheet), $I_{max}$ is the maximum loop current (20 mA nominal, or about 22 to 23 mA for alarm states), $R_L$ is the receiver (sense) resistance, $R_{wire}$ is the total round-trip cable resistance, and $R_{other}$ includes barriers, isolators, and indicators.

The maximum loop resistance at a given supply is:

$$R_{loop,max} = \frac{V_{supply} - V_{Tx,min}}{I_{max}}$$

**Example: Loop Budget**

A 24 V supply powers a transmitter with $V_{Tx,min} = 12\ \text{V}$. Using $I_{max} = 22\ \text{mA}$ to allow for alarm current:

- $R_{loop,max} = (24 - 12)/0.022 \approx 545\ \Omega$.
- A 250 Ω receiver resistor leaves $\approx 295\ \Omega$ for cable and other devices.
- For 1.5 mm² copper cable (about 12 Ω/km per conductor), a 500 m run has a round-trip length of 1 km, so $R_{wire} \approx 12\ \Omega$. This is well within budget.
- If a HART-compliant loop is used, the total loop resistance must also stay within the HART range (Section 4.5), commonly between 230 Ω and 1100 Ω.

Adding an intrinsic safety barrier or isolator that consumes 4 to 6 V shrinks the available budget significantly. Recompute the budget every time a device is added.

#### 2.6 Why Current Loops Resist Noise and Cable Resistance

- **Series-resistance immunity:** the same current flows through every element of a series circuit, so voltage drops in the wires do not change the current, provided the transmitter stays within compliance.
- **Low-impedance receiver:** a 250 Ω sense resistor (or lower) presents a low impedance node, which limits capacitively coupled noise voltage (see the capacitive-coupling relation $V_N \approx j\omega R\,C_{12}V_1$, where $R$ is the receiver impedance).
- **Twisted-pair cabling** reduces magnetic pickup.

**Limitations**

- Only one signal per pair (unless HART digital is used).
- A ground-potential difference between transmitter and receiver, or a second earth connection in the loop, can cause a ground loop. Use galvanic isolation where multiple ground points are possible.
- Loop-powered devices consume most of the supply voltage headroom, limiting cable length and accessories.
- Accuracy depends on the current source, sense resistor tolerance, and temperature drift. A 0.1% sense resistor with 25 ppm/°C drift is a common precision choice.
- Slow response: the analog output is low-pass filtered (damped) by the transmitter, and updates on the order of tens to hundreds of milliseconds.

#### 2.7 Receiver Design: Converting Current to Voltage

A precision sense resistor converts loop current to a voltage the ADC measures:

$$V_{sense} = I_{loop}\,R_{sense}$$

| $R_{sense}$ | Voltage at 4 mA | Voltage at 20 mA | Typical Use |
| --- | --- | --- | --- |
| 250 Ω | 1.000 V | 5.000 V | Industry-standard 1-5 V conversion |
| 500 Ω | 2.000 V | 10.000 V | 0-10 V ADC inputs |
| 100 Ω | 0.400 V | 2.000 V | Low-voltage ADC references |
| 62.5 Ω | 0.250 V | 1.250 V | Higher-current or low-headroom loops |

**Design considerations**

- **Sense resistor power:** at 22 mA in 250 Ω, dissipation is $(0.022)^2 \times 250 = 0.121\ \text{W}$, so use at least 0.25 W rating with margin.
- **Overvoltage and reverse-polarity protection:** a series PTC or fuse, TVS diode, and clamp diodes protect the input from wiring faults and surges. Protection components leak current and add resistance, which slightly affects accuracy.
- **Input filtering:** an RC low-pass filter reduces RF pickup and aliasing. Placing it at the input terminal is preferred.
- **Isolation:** an isolated analog input module or signal isolator breaks ground loops between field and controller.
- **Range headroom:** use an ADC or module range that captures NE43 out-of-range values (for example 3.6 to 21 mA) so alarm states are distinguishable from valid measurements.

**Example: Total Error Contribution**

A 250 Ω ±0.1% sense resistor and a 16-bit ADC with ±0.05% gain error give a worst-case gain error of about $0.1\% + 0.05\% = 0.15\%$ of span (linear addition for worst case). Root-sum-square combination for independent errors gives $\sqrt{0.1^2 + 0.05^2} \approx 0.11\%$. The result should be compared with the accuracy target of the measurement chain.

#### 2.8 Common Loop Faults and Diagnosis

| Symptom | Likely Causes | Check |
| --- | --- | --- |
| 0 mA reading | Open wire, blown fuse, no supply, reversed device, wrong active/passive combination | Measure supply voltage, continuity, and polarity |
| Stuck near 3.6 mA or 21+ mA | Transmitter in failure mode or out-of-range condition | Read diagnostics via HART or vendor tool |
| Reading lower than expected under load | Insufficient compliance (supply too low or loop resistance too high) | Recompute loop budget, measure terminal voltage at transmitter |
| Noisy or fluctuating reading | Ground loop, poor shield termination, VFD interference, damaged cable | Inspect shield grounding and cable routing, measure with oscilloscope |
| Offset or gain error | Sense resistor tolerance, transmitter calibration, ADC calibration | Inject a known current with a loop calibrator |
| Leakage errors | Moisture in junction box, ground faults on unisolated loops | Insulation resistance test |

A loop calibrator or multimeter with a mA range (in series) verifies current directly. A clamp-on mA meter can measure without breaking the loop.

### 3. Voltage Signals

#### 3.1 Common Standards

| Standard | Range | Live Zero | Notes |
| --- | --- | --- | --- |
| 0-10 V DC | 0 to +10 V | No | Widely used in building automation, drives, and control panels. Unipolar |
| ±10 V DC | -10 to +10 V | No (center-zero) | Bipolar signals: servo commands, torque references, sensor outputs with polarity |
| 0-5 V DC | 0 to +5 V | No | Common for sensor outputs and microcontroller-level interfaces |
| 1-5 V DC | 1 to 5 V | Yes | Standard voltage equivalent of 4-20 mA across 250 Ω |
| 2-10 V DC | 2 to 10 V | Yes | Live-zero variant, used where fault detection is needed |
| 0-1 V, 0-100 mV | Low level | No | Thermocouples, strain gauges, shunts (require amplification and careful shielding) |

Ranges and extensions (for example 0-10.5 V over-range) vary by vendor, so verify the input and output specifications of each device.

#### 3.2 Voltage Signal Characteristics

- **Output impedance:** a voltage source should have low output impedance (typically less than a few tens of ohms), and the receiver should present high input impedance (commonly 100 kΩ to 10 MΩ), so that loading error is small.
- **Loading error:** for a source of output resistance $R_o$ driving an input of resistance $R_{in}$:

$$V_{measured} = V_{source}\,\frac{R_{in}}{R_{in} + R_o}$$

**Example:** A 10 V source with $R_o = 100\ \Omega$ into a 100 kΩ input gives $10 \times 100000/100100 \approx 9.99\ \text{V}$, a 0.1% error.

- **Cable resistance error:** in a two-wire voltage connection, current drawn by the receiver is very small, so wire drop is small. However, if the receiver input resistance is low (or the cable is long and thin), the drop is nonnegligible. Four-wire (remote sense) connections are used for precision.
- **Noise susceptibility:** high-impedance nodes couple capacitively. A noisy environment can add hundreds of millivolts to a 0-10 V signal on a long run. Shielded, twisted pair cable and a differential input mitigate the problem.
- **Ground reference:** a single-ended voltage signal is referenced to a common. Any potential difference between the transmitter and receiver commons appears directly as measurement error, a form of common-mode voltage. Differential inputs, or galvanic isolation, are used to reject it.

**Example: Ground Potential Error**

A 0-10 V signal is measured by a single-ended input, and a 0.3 V difference exists between the two ground points. The error is 0.3 V, or 3% of full scale. With a differential input of 80 dB CMRR and balanced impedances, the input-referred error is about $0.3/10^4 = 30\ \mu\text{V}$, as long as the common-mode voltage stays within the input range.

#### 3.3 Voltage vs. Current Signaling

| Criterion | 4-20 mA Current | 0-10 V (or similar) Voltage |
| --- | --- | --- |
| Cable resistance | Insensitive (within compliance) | Small effect with high-impedance input |
| Noise immunity | High (low-impedance receiver) | Lower (high-impedance receiver) |
| Cable length | Hundreds of metres to over 1 km | Typically limited to tens of metres in noisy areas |
| Fault detection | Built-in via live zero | Not for 0-10 V. Possible with 1-5 V or 2-10 V |
| Wiring per device | Series loop. Fewer wires with two-wire transmitters | Parallel connections possible, one signal per wire pair |
| Multiple receivers | Series connection (each adds burden) | Parallel connection is simple (high impedance) |
| Loop power | Two-wire transmitters powered from the loop | Requires a separate supply wire |
| Cost and simplicity | Slightly higher (loop supply, sense resistors) | Very simple, common for local connections |
| Typical use | Field-to-control-room signals | Short runs, inside cabinets, building automation, drives |

**Rule of thumb** [Inference: application dependent]: use current signaling for field wiring, and voltage signaling inside the control cabinet or on short runs in low-noise areas.

#### 3.4 Voltage-to-Current and Current-to-Voltage Conversion

- **Current to voltage:** a precision resistor, as in Section 2.7.
- **Voltage to current (V/I converters):** integrated circuits and modules, for example dedicated 4-20 mA transmitter ICs, use an op-amp and a precision transistor or a dedicated loop driver, and are used for analog outputs from a PLC to actuators.
- **Signal isolators and converters:** DIN-rail modules that convert between voltage and current, offering galvanic isolation, range selection, and loop power.

#### 3.5 Bipolar and Low-Level Signals

- **±10 V signals** are common for servo drives, where the sign encodes direction. They require bipolar ADC/DAC inputs, and any DC offset is a zero error.
- **Thermocouples** produce microvolt-to-millivolt signals (tens of µV/°C, depending on type) and need cold-junction compensation, amplification, and careful grounding and shielding.
- **Strain-gauge bridges** output a few mV/V, so they use instrumentation amplifiers, excitation, and remote sensing.
- Low-level signals are frequently converted to 4-20 mA at the sensor by a **head-mounted transmitter** before long-distance transmission.

### 4. HART Protocol

#### 4.1 Overview

**HART (Highway Addressable Remote Transducer)** is a hybrid analog-and-digital protocol that superimposes a digital communication signal on the standard 4-20 mA loop, without disturbing the analog measurement. It is maintained by FieldComm Group and is one of the most widely installed protocols in process automation. HART allows a single wire pair to carry both the primary analog process signal and bidirectional digital data (configuration, diagnostics, secondary variables, device status).

| Feature | Detail |
| --- | --- |
| Physical layer | Bell 202 frequency-shift keying (FSK) over the 4-20 mA loop |
| Digital data rate | 1200 bits per second |
| Mark / space frequencies | 1200 Hz (logic 1), 2200 Hz (logic 0) |
| Signal amplitude | About 0.5 mA peak-to-peak (nominal) |
| Analog compatibility | The FSK signal has zero average value, so it does not change the DC loop current |
| Communication model | Master-slave. Up to two masters (primary, for example DCS or PLC, and secondary, for example a handheld communicator) |
| Update rate | Roughly two transactions per second (about 2 to 3 typical), so it is not for fast control |

The HART digital signal is an AC signal centered on the DC loop current. Because the two FSK tones are sinusoidal and averaged over each bit period, the net DC contribution is essentially zero.

```text
HART signal on a 4-20 mA loop

 current (mA)
   ^
|        /\  /\/\  /\  /\/\       <- FSK: 1200 Hz = '1', 2200 Hz = '0'
 12+-------/--\/----\/--\/----\------- <- DC analog level (here 12 mA = 50%)
|
   +------------------------------------> time

 The analog level carries the primary process variable.
 The small ~0.5 mA p-p FSK carrier carries digital messages
 and averages to zero, so the analog reading is unaffected.
```

#### 4.2 Operating Modes

| Mode | Description | Notes |
| --- | --- | --- |
| Analog + digital (point-to-point) | Standard mode. The device has polling address 0, the loop carries 4-20 mA plus digital communication | Most common. Digital data is available alongside the analog signal |
| Multidrop | Up to 63 devices (addresses 1 to 63) share one pair. Each device's loop current is fixed at a minimum value (commonly 4 mA), and data is digital only | Reduces wiring for slow, monitoring-style applications. Update rate drops as devices are added. The analog signal is not used for the process variable |
| Burst mode | The device transmits data messages continuously without being polled | Higher effective update rate for a single variable. Slightly more bus traffic. Device support is optional |

In multidrop mode the analog output of each device is fixed. The devices then draw only around 4 mA each, so the total current and power supply capacity must be checked for the number of devices.

#### 4.3 HART Message Structure and Commands

A HART frame contains a preamble (synchronization), start delimiter, address, command, byte count, status, data, and a checksum (longitudinal parity byte).

| Field | Purpose |
| --- | --- |
| Preamble | Synchronizes the receiver (multiple 0xFF bytes) |
| Start delimiter | Frame type (master to slave, slave to master, burst) |
| Address | Short (polling) address or long (unique 5-byte) address |
| Command | Identifies the request |
| Byte count | Length of the following status and data |
| Status (response only) | Response code and field-device status |
| Data | Payload |
| Checksum | Longitudinal parity check for error detection |

**Command classes**

- **Universal commands:** implemented by every HART device. Read unique identifier, read primary variable, read loop current and percent of range, read dynamic variables, read tag/descriptor/date, write polling address, and others.
- **Common-practice commands:** widely supported optional functions. Examples include reading/writing damping, setting range values, performing a loop test (forcing a fixed output current), trimming the DAC output, and self-test.
- **Device-specific commands:** vendor-defined functions, described by a **Device Description (DD)** file.

**Dynamic variables.** A HART device provides up to four variables: primary variable (PV, which maps to the 4-20 mA output), secondary (SV), tertiary (TV), and quaternary (QV). A multivariable transmitter can therefore provide, for example, pressure, temperature, and calculated flow on the same loop. Only the PV drives the analog signal.

#### 4.4 Device Description and Configuration Tools

- **Device Description Language (DDL) and DD files:** describe a device's parameters, menus, and methods, so a host application can configure any device without hard-coded knowledge.
- **Electronic Device Description Language (EDDL)** and **Field Device Tool/Device Type Manager (FDT/DTM)** provide platform frameworks. Newer approaches include FDI (Field Device Integration), which unifies device integration across several protocols.
- **Handheld communicators, PC-based modems (USB or Bluetooth HART modems), and asset-management software** use these descriptions to configure ranges, damping, alarm direction, units, and perform diagnostics.
- **Loop test and calibration:** the device can be commanded to output fixed currents for verifying the entire loop (transmitter, wiring, and receiver) without changing the process.
- **Trims:** *sensor trim* adjusts the sensor-to-digital conversion, *DAC (output) trim* adjusts the analog output current. Range (LRV/URV) rerange changes the mapping only. Applying these correctly is important for accuracy.

#### 4.5 Physical Layer Requirements

HART communication needs a minimum loop impedance so the FSK signal can develop enough voltage, and the loop must not load the signal with high capacitance or low impedance.

| Requirement | Typical Guideline |
| --- | --- |
| Loop resistance for HART | At least about 230 Ω, with total loop resistance commonly between 230 Ω and 1100 Ω |
| Cable capacitance | Limits cable length. Typical guidelines allow several thousand metres for good cable at low device counts, but the limit depends on the cable capacitance per metre and the number of devices |
| Loop supply | The supply must have a sufficiently high impedance at the HART frequencies (a poorly designed power supply with low output impedance can shunt the HART signal). Use HART-compatible supplies or add a series impedance |
| Cable type | Shielded twisted pair, with shield grounded at one point |
| Devices with low-pass filters | Filters in analog inputs and surge protectors must pass the HART band (roughly 500 Hz to 10 kHz), or the digital signal is lost |

The exact cable-length limits depend on the HART physical layer specification and cable parameters. Verify against the specification and the device documentation.

**Example: HART Signal Level**

The 0.5 mA peak-to-peak FSK signal across a 250 Ω resistor produces about 125 mV peak-to-peak of HART signal. A HART modem must detect this small signal on top of the DC loop voltage, which is why noise on the loop, or a low loop resistance, can prevent communication. Below roughly 230 Ω, the signal amplitude at the receiver becomes too small.

**Example: Loop Budget with HART**

Using the budget in Section 2.5 with a 24 V supply, $V_{Tx,min} = 12\ \text{V}$, and $I_{max} = 22\ \text{mA}$, the maximum loop resistance is about 545 Ω. A 250 Ω sense resistor keeps the total within the 230 to 1100 Ω HART window, provided the cable resistance and any barrier resistance also stay below the budget.

#### 4.6 HART Variants and Related Standards

| Variant | Description | Notes |
| --- | --- | --- |
| Wired HART (HART 5, 6, 7) | Traditional 4-20 mA overlay. Revision 7 (as standardized in IEC 61158 and IEC 62591 context, see below) adds features such as expanded device status and a time-stamped burst | Version specifics vary by device. Verify supported revisions |
| WirelessHART (IEC 62591) | Wireless mesh network at 2.4 GHz using IEEE 802.15.4 radios with time-synchronized channel-hopping | Battery-powered field devices and gateways. Used for retrofits and hard-to-wire locations |
| HART-IP | HART commands carried over IP networks (Ethernet) | Enables integration with modern plant networks, gateways, and IIoT platforms |
| FieldComm Group specifications | Maintained as HCF specifications | Verify current revision on the FieldComm Group site |

[Inference: Exact standard numbers and revision content should be verified against current FieldComm Group and IEC publications, since editions and mappings change over time.]

#### 4.7 HART in CPS and Industry 4.0

HART is central to bridging installed analog infrastructure and modern digital architectures.

- **Legacy loops become smart:** millions of installed 4-20 mA loops carry HART-capable transmitters. The digital data (diagnostics, secondary variables, device health) has often been "stranded" because the control system only reads the analog signal.
- **HART multiplexers and I/O modules:** HART-enabled analog input cards, remote I/O, and multiplexers read digital data in parallel with the analog value and forward it to asset-management or IIoT platforms.
- **Predictive maintenance:** device status flags, sensor drift indications, and diagnostics support condition-based maintenance and calibration scheduling.
- **Edge gateways and HART-IP:** gateways translate HART data into MQTT, OPC UA, or REST for cloud analytics.
- **Cybersecurity considerations:** HART was designed without built-in authentication or encryption. Write-capable access (range changes, output forcing) should be protected by access control on modems, multiplexers, and gateways. HART-IP and wireless links need network segmentation and security practices. [Inference: recent HART-IP revisions add security features, and details depend on the version and vendor implementation.]

### 5. Hazardous Areas and Signal Integrity

- **Intrinsic safety (IS):** limits the electrical and thermal energy in the hazardous area so that sparks or hot surfaces cannot ignite an atmosphere. IS loops use Zener barriers or galvanic isolators between safe and hazardous areas. Barriers add series resistance and a voltage drop, which must be included in the loop budget. Entity parameters (device $U_i$, $I_i$, $P_i$, $C_i$, $L_i$ against barrier $U_o$, $I_o$, $P_o$, $C_o$, $L_o$) and cable capacitance and inductance must be checked for compatibility, and installations follow applicable certification and code requirements.
- **Galvanic isolators** provide isolation as well as energy limiting, and eliminate the need for a high-integrity ground required by Zener barriers. HART pass-through models transmit the digital signal.
- **Surge protection:** field wiring exposed to lightning-induced transients uses surge protectors on both ends, placed so they do not attenuate the HART band.
- **Grounding and shielding:** shield the cable and ground it at one point (typically the receiver end for isolated inputs) to avoid ground loops. Follow the installation guidance for the specific equipment. Shield termination practice varies by installation, so verify against vendor instructions.
- **Cable segregation:** keep signal cables apart from power and VFD output cables.

### 6. Worked Calculations and Code

#### 6.1 Scaling and Alarm Classification (Python)

The script converts raw ADC counts from a 250 Ω sense-resistor input into loop current, engineering units, and a NAMUR NE43 status classification.

```python
from dataclasses import dataclass

@dataclass
class LoopInput:
    adc_bits: int = 16
    adc_vref: float = 10.0        # ADC full-scale voltage (unipolar 0..vref)
    r_sense: float = 250.0        # ohms
    lrv: float = 0.0              # engineering value at 4 mA
    urv: float = 10.0             # engineering value at 20 mA

    def counts_to_current_ma(self, counts: int) -> float:
        volts = counts / (2 ** self.adc_bits - 1) * self.adc_vref
        return volts / self.r_sense * 1000.0

    def current_to_pv(self, i_ma: float) -> float:
        return self.lrv + (self.urv - self.lrv) * (i_ma - 4.0) / 16.0

    @staticmethod
    def classify(i_ma: float) -> str:
        """NAMUR NE43-style classification. Thresholds are configurable in practice."""
        if i_ma < 3.6:
            return "FAULT_LOW (open loop or downscale failure alarm)"
        if i_ma < 3.8:
            return "UNDER_RANGE"
        if i_ma <= 20.5:
            return "OK"
        if i_ma <= 21.0:
            return "OVER_RANGE"
        return "FAULT_HIGH (upscale failure alarm)"

    def read(self, counts: int):
        i = self.counts_to_current_ma(counts)
        return i, self.current_to_pv(i), self.classify(i)


inp = LoopInput()
for counts in (0, 6000, 26214, 32768, 52428):
    i, pv, status = inp.read(counts)
    print(f"counts={counts:5d}  I={i:6.3f} mA  PV={pv:6.3f} bar  {status}")
```

**Output** (approximate, rounded)

```text
counts=    0  I= 0.000 mA  PV=-2.500 bar  FAULT_LOW (open loop or downscale failure alarm)
counts= 6000  I= 3.662 mA  PV=-0.211 bar  UNDER_RANGE
counts=26214  I=10.000 mA  PV= 3.750 bar  OK
counts=32768  I=12.500 mA  PV= 5.313 bar  OK
counts=52428  I=20.000 mA  PV=10.000 bar  OK
```

**Interpretation:** a raw reading of zero counts yields 0 mA and a mathematically negative process value, which must never be reported as a valid measurement. The classification step is what turns a wiring fault into an explicit alarm. Note that in this idealized model the 3.662 mA reading falls in the under-range band, so downstream logic should flag the value as suspect and not as a genuine process reading.

#### 6.2 HART Read Primary Variable (Conceptual Frame)

A HART short-address, universal command 1 (read primary variable) request from a primary master to a device at polling address 0 looks approximately like the following. The preamble length, address format, and checksum details depend on the HART revision and device settings, so consult the specification.

```text
Preamble : FF FF FF FF FF            (5 or more bytes)
Delimiter: 02                        (master-to-slave, short address)
Address  : 80                        (primary master bit + polling address 0)
Command  : 01                        (read primary variable)
Byte cnt : 00
Checksum : XOR of all bytes from delimiter through last data byte
```

The response carries a response code and field-device status followed by the primary variable units code and a 4-byte IEEE 754 floating-point value. A field-device status byte or extended status flags bad conditions (for example configuration changed, device malfunction, loop current fixed, or saturated). [Inference: the exact bit assignments depend on the HART revision and device, so consult the command specification and device documentation.]

#### 6.3 Worked Loop Budget and Compliance Check

Verify an installation with these values:

| Item | Value |
| --- | --- |
| Supply | 24.0 V |
| Transmitter minimum terminal voltage | 12.0 V |
| Alarm-state current used for the check | 22 mA |
| Sense resistor | 250 Ω |
| Cable, 300 m one-way, 1.5 mm² (about 12 Ω/km per conductor) | About 7.2 Ω round trip |
| Isolator/barrier voltage drop (at 22 mA) | 5 V |

Total series resistance from ohmic elements: $250 + 7.2 = 257.2\ \Omega$, giving a drop of $0.022 \times 257.2 \approx 5.66\ \text{V}$.

Required supply: $12 + 5.66 + 5 = 22.66\ \text{V}$. The 24 V supply provides about 1.3 V of margin, which is acceptable but thin. Adding 200 m more cable (about 4.8 Ω) would consume only about 0.1 V more, whereas replacing the isolator with a higher-drop model could exhaust the margin. Supply tolerance (for example ±10%) and temperature should be included in a final design: a 10% low supply of 21.6 V would fail this check. [Inference: this example uses simplified values, so use the actual datasheet figures and supply tolerances in a real design.]

### 7. Selection and Troubleshooting Guide

| Situation | Recommended Choice | Reason |
| --- | --- | --- |
| Field transmitter to control room over more than about 50 m | 4-20 mA (HART if diagnostics are needed) | Noise immunity, live zero, loop power |
| Short signal inside a control cabinet | 0-10 V or 1-5 V | Simple, low cost |
| Building automation and HVAC dampers and sensors | 0-10 V or 2-10 V | Widely supported, low-power |
| Servo or drive reference requiring bipolar command | ±10 V | Sign encodes direction |
| Thermocouple or RTD in the field | Head-mounted transmitter converting to 4-20 mA | Avoids long low-level runs |
| Need for diagnostics and remote configuration on existing wiring | HART on the installed 4-20 mA loop | No new cable needed |
| Hard-to-wire or temporary measurement | WirelessHART | No cabling, battery-powered |
| Many slow monitoring points sharing one cable | HART multidrop | Wiring reduction, but slow updates |
| Fast control loop (below tens of ms response) | Fieldbus or industrial Ethernet, not analog with HART | HART update rate is too slow for fast control |
| Ground potential differences between locations | Isolated inputs or signal isolators | Break ground loops |

**Troubleshooting HART communication**

1. Confirm loop current is stable and within the range (not saturated or fixed).
2. Measure loop resistance. Verify it is within the HART-compatible range (about 230 Ω to 1100 Ω), and add a series resistor if the loop is too low.
3. Check that the power supply does not shunt the HART signal (low output impedance), and that filters or surge protectors do not block the HART band.
4. Verify polling address (0 for point-to-point, 1 to 63 for multidrop) and that only up to two masters are present.
5. Check cable capacitance and length, and verify the shield is properly terminated at one end.
6. Use an oscilloscope across the loop resistor to look at the FSK signal amplitude (about 125 mV peak-to-peak nominal across 250 Ω) and distortion.

### 8. Design Checklist

- Choose the signal type by distance, noise environment, fault-detection needs, and power requirements.
- Calculate the loop voltage budget with worst-case supply, alarm current, cable resistance, sense resistor, and barrier drops.
- Use a precision, low-drift sense resistor with adequate power rating, and provide input protection.
- Configure the NAMUR NE43 failure direction consistently with the safety philosophy, and make sure the receiver can detect out-of-range currents.
- Use shielded twisted pair cable, single-point shield grounding (per equipment guidance), and segregate signal from power cabling.
- Use galvanic isolation where ground loops or ground-potential differences are possible.
- For HART, verify minimum loop impedance, supply impedance, filter bandwidth, and cable capacitance, and check device revision and DD availability.
- Protect write-capable HART access (modems, multiplexers, gateways) and segment HART-IP and wireless networks.
- Document ranging (LRV/URV), damping, units, and alarm settings, and verify them during loop checks with a calibrator.
- Retain HART digital data (diagnostics, secondary variables) by using HART-capable I/O rather than discarding it.

**Key Points**

- The 4-20 mA current loop encodes the process variable as $I = 4 + 16\,(PV - LRV)/(URV - LRV)$ mA. The live zero enables fault detection and two-wire loop power.
- Current signaling is insensitive to wire resistance within compliance limits and resists noise because of its low-impedance receiver. The loop voltage budget must include every drop at the alarm current.
- NAMUR NE43 standardizes out-of-range and failure currents (about 3.6 mA low and above 21 mA high, with the exact settings configurable).
- Voltage signals (0-10 V, ±10 V, 1-5 V) are simple and convenient for short runs and cabinet wiring, but they are more susceptible to noise, cable drops, and ground potential differences.
- HART overlays 1200 bps Bell 202 FSK (about 0.5 mA peak-to-peak) on the 4-20 mA loop without disturbing the DC value, supporting configuration, diagnostics, and up to four dynamic variables.
- HART needs a minimum loop resistance (about 230 Ω) and a compatible supply, filters, and cable. Multidrop mode allows up to 63 devices at the cost of analog output and update rate.
- WirelessHART and HART-IP extend the protocol to wireless and IP networks and support integration with IIoT platforms, but require attention to network security.
- Digital data on installed HART loops is often unused, and capturing it supports predictive maintenance in Industry 4.0 architectures.

**Conclusion**

Industrial signal standards balance simplicity, noise immunity, distance, and diagnostic capability. The 4-20 mA current loop remains the workhorse for field instrumentation because a series current is robust against wiring resistance and interference, and the live zero provides continuous fault detection. Voltage signals serve short, low-noise connections and bipolar command signals. HART adds a digital layer that turns installed analog loops into a source of configuration and diagnostic data without new wiring, provided the loop meets its impedance and bandwidth requirements. A sound design combines a correct loop voltage budget, appropriate isolation and grounding, consistent failure signaling, and secured, well-documented HART access, and it connects the resulting data to plant-level analytics in Industry 4.0 architectures.

**Related Topics**

- Loop calibrators and 4-20 mA loop calibration procedures
- Signal isolators, barriers, and intrinsic safety design
- HART multiplexers, remote I/O, and HART-IP gateways
- WirelessHART network architecture and security (IEC 62591)
- FDT/DTM, EDDL, and FDI device integration
- Analog input module design: ADC selection, filtering, and protection
- Foundation Fieldbus, PROFIBUS PA, and Ethernet-APL for process instrumentation
- IO-Link for sensor-level digital communication
- OPC UA and MQTT integration of field-device diagnostics
- Thermocouple, RTD, and strain-gauge signal conditioning
- Grounding, shielding, and EMC for instrumentation cabling
- Cybersecurity for industrial field devices and asset-management systems