## Analog versus Digital Signaling


Every industrial communication link ultimately carries information as a physical signal: a voltage, a current, a light intensity, or a radio-frequency waveform. **Analog signaling** represents information as a continuously variable physical quantity, where the instantaneous value of the signal is proportional to the value of the measured variable. **Digital signaling** represents information as a sequence of discrete symbols, most commonly binary values, which are interpreted against thresholds and recovered exactly if noise stays within margin. Industrial networks use both. Understanding their physical behavior, error characteristics, and conversion mechanisms is the foundation for every protocol and wiring decision in an automation system.

### Fundamental Definitions

A **signal** is a time-varying physical quantity that conveys information. Two independent properties classify it:

- **Amplitude domain**: continuous (any value within a range) or discrete (only specific values).
- **Time domain**: continuous (defined at every instant) or discrete (defined only at sampling instants).

| Signal Type | Amplitude | Time | Industrial Example |
| --- | --- | --- | --- |
| Analog (continuous-time) | Continuous | Continuous | 4–20 mA loop, 0–10 V sensor output |
| Sampled | Continuous | Discrete | Sample-and-hold stage inside an ADC |
| Quantized | Discrete | Continuous | Idealized multilevel logic |
| Digital | Discrete | Discrete | RS-485 bits, Ethernet frames, fieldbus telegrams |

Information in an analog signal is carried in the signal's *magnitude*. Information in a digital signal is carried in the *sequence of symbols*, so small magnitude errors do not change the meaning as long as each symbol is still decoded correctly.

### Analog Signaling

#### Common Industrial Analog Standards

| Standard | Range | Live Zero | Typical Use |
| --- | --- | --- | --- |
| 4–20 mA current loop | 4 to 20 mA | Yes (4 mA = 0 %) | Process transmitters, valve positioners |
| 0–20 mA current loop | 0 to 20 mA | No | Older equipment, some drives |
| 0–10 V | 0 to 10 V | No | Short-run sensors, drive speed references |
| ±10 V | −10 to +10 V | No | Bipolar servo and motion references |
| 1–5 V | 1 to 5 V | Yes | Derived from 4–20 mA across a 250 Ω resistor |
| Thermocouple / RTD | mV or Ω | Varies | Direct temperature sensing |

**Live zero** means the lower range value is represented by a non-zero signal (4 mA rather than 0 mA). This lets the receiver distinguish a legitimate 0 % reading from a broken wire or failed transmitter, since a loop current of 0 mA indicates a fault.

#### Scaling a 4–20 mA Signal

The measured process value is a linear function of loop current. For an instrument with engineering range from $PV_{min}$ to $PV_{max}$:

$$PV = PV_{min} + \frac{I - 4}{16}\,(PV_{max} - PV_{min})$$

where $I$ is the loop current in mA.

**Example:** A pressure transmitter is ranged 0 to 10 bar. The loop reads 12 mA.

$$PV = 0 + \frac{12 - 4}{16}(10 - 0) = 5 \text{ bar}$$

Converting current to a voltage for an input card uses Ohm's law. A 250 Ω sense resistor turns 4–20 mA into 1–5 V:

$$V = I \times R = 0.020 \times 250 = 5 \text{ V}$$

#### Voltage versus Current Signaling

| Property | Voltage Signaling | Current Signaling |
| --- | --- | --- |
| Effect of wire resistance | Voltage drops along the cable, causing error | Series current is the same everywhere in the loop, so wire resistance does not change the reading (within compliance limits) |
| Noise susceptibility | Higher, especially with high-impedance inputs | Lower, since the receiver has low impedance and interference couples less effectively |
| Practical distance | Short runs | Long runs, commonly hundreds of meters or more |
| Fault detection | Difficult for 0–10 V | Easy with live zero |
| Multiple receivers | Connected in parallel | Connected in series (adds burden) |

The transmitter can drive its current only up to a maximum **loop compliance voltage**. The total series resistance (sense resistors, cable, barriers) must satisfy:

$$V_{supply} \geq I_{max}\,(R_{load} + R_{cable}) + V_{transmitter,min}$$

If this is violated, the transmitter cannot reach 20 mA and the reading saturates below full scale.

#### Analog Error Sources

Analog signals accumulate errors that cannot be distinguished from the true signal at the receiver:

- **Noise pickup**: electromagnetic interference from motors, drives, and power cabling adds directly to the signal.
- **Ground loops**: differences in ground potential between endpoints create circulating currents and offset errors.
- **Drift**: component aging and temperature change gain and offset.
- **Non-linearity and calibration error** in the transmitter and input electronics.
- **Attenuation and leakage** over long cables, especially for voltage signals.

Because the receiver has no means to separate the added error from the intended value, analog accuracy is fundamentally limited by the cumulative quality of the entire signal path. Typical practical accuracy for industrial analog loops is on the order of 0.1 to 1 percent of span, though it varies by device and installation.

### Digital Signaling

#### Binary Symbols and Thresholds

A digital receiver compares the incoming level against a decision threshold. Any received value on the correct side of the threshold decodes to the correct bit, so noise that does not cross the threshold is eliminated at the receiver rather than accumulated.

For a two-level scheme with logic levels $V_{high}$ and $V_{low}$, the **noise margin** is the maximum noise amplitude that can be tolerated without a decoding error:

$$NM_H = V_{OH,min} - V_{IH,min} \qquad NM_L = V_{IL,max} - V_{OL,max}$$

where $V_{OH,min}$ is the minimum output-high voltage of the driver, $V_{IH,min}$ is the minimum input voltage the receiver accepts as high, $V_{IL,max}$ is the maximum input voltage accepted as low, and $V_{OL,max}$ is the maximum output-low voltage of the driver.

#### Common Digital Physical Layers in Industry

| Physical Layer | Signaling | Typical Levels / Method | Typical Use |
| --- | --- | --- | --- |
| RS-232 | Single-ended, bipolar | approx. ±3 to ±15 V | Short point-to-point serial links |
| RS-422 | Differential, one driver, multiple receivers | approx. ±2 to ±6 V differential | Longer point-to-point or multi-receiver |
| RS-485 | Differential, multidrop | approx. ±1.5 V minimum differential at driver | Modbus RTU, PROFIBUS DP |
| CAN | Differential, dominant/recessive | approx. 2 V differential dominant | CANopen, DeviceNet |
| 10/100BASE-TX | Differential pairs, transformer coupled | MLT-3 (100BASE-TX), Manchester (10BASE-T) | Industrial Ethernet |
| 1000BASE-T | Four pairs, PAM-5 | Multilevel | Gigabit Ethernet |
| Fiber optic | Light on/off or modulated | Intensity presence/absence | Noisy or long-distance links |
| 24 V DC discrete I/O | Single-ended | Commonly high approx. 11–30 V, low approx. −3 to +5 V (IEC 61131-2 Type 1) | Sensors and actuators on/off |

Exact thresholds depend on the standard revision and device type, so verify against the relevant standard and datasheet.

#### Differential Signaling

Differential signaling transmits the same information as opposite-polarity voltages on a twisted pair. The receiver responds only to the *difference* between the two wires:

$$V_{diff} = V_A - V_B$$

Interference that couples equally onto both conductors (common-mode noise) is rejected because it cancels in the subtraction. The receiver's ability to do this is quantified by the **common-mode rejection ratio (CMRR)**:

$$CMRR = 20 \log_{10}\!\left(\frac{A_d}{A_{cm}}\right) \text{ dB}$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain. Higher CMRR means better rejection of common-mode noise. This mechanism is why RS-485, CAN, and Ethernet are robust in electrically noisy plants.

#### Line Coding

Digital bits must be mapped to physical waveforms. This mapping is called **line coding**. It determines clock recovery, DC balance, and bandwidth use.

| Encoding | Description | Notes |
| --- | --- | --- |
| NRZ (Non-Return-to-Zero) | Level represents bit value for the full bit time | Simple, but long runs of identical bits lose timing information |
| NRZI | Transition represents a specific bit value | Used in USB, with bit stuffing to force transitions |
| Manchester | Transition in the middle of every bit | Self-clocking, uses twice the bandwidth of NRZ, used in 10BASE-T |
| MLT-3 | Three-level cycling | Reduces signal frequency, used in 100BASE-TX |
| 4B/5B, 8B/10B | Block codes that guarantee transitions | Provide clock recovery and DC balance |
| PAM-n | Multiple amplitude levels per symbol | Higher bits per symbol at the cost of noise margin |

**Example:** Manchester encoding of the bit sequence `1 0 1 1 0` (using the IEEE 802.3 convention, where a 0 is a high-to-low transition and a 1 is a low-to-high transition):

```plaintext
Bit:      1     0     1     1     0
Signal:  _|‾   ‾|_   _|‾   _|‾   ‾|_
```

Every bit period contains a mid-bit transition, so the receiver can recover the clock from the data itself.

#### Data Rate versus Symbol Rate

The **symbol rate** (baud) is the number of signal changes per second, and the **bit rate** is the number of bits per second. They are related by the number of bits carried per symbol:

$$R_b = R_s \log_2 M$$

where $R_b$ is bit rate in bit/s, $R_s$ is symbol rate in baud, and $M$ is the number of distinct symbol levels.

**Example:** 1000BASE-T uses PAM-5 across four pairs at 125 Mbaud per pair. Using effectively 4 bits of data per symbol per pair after coding overhead, four pairs give:

$$R_b = 4 \text{ pairs} \times 125 \times 10^6 \text{ baud} \times 2 \text{ bits/symbol} = 1 \text{ Gbit/s}$$

Here 2 bits of net data per symbol per pair are effectively delivered, since PAM-5 has five levels (about 2.32 bits of raw capacity) and part of that capacity is used for error correction coding. [Inference] The exact split between data and coding overhead follows IEEE 802.3ab and is summarized here at a conceptual level.

#### Error Detection in Digital Links

A key advantage of digital signaling is that redundancy can be added so errors are detected, and in some schemes corrected. Common mechanisms include:

- **Parity bit**: detects any odd number of bit errors.
- **Checksum / LRC**: sum-based check, used in Modbus ASCII.
- **CRC (Cyclic Redundancy Check)**: polynomial-based check with very high detection probability for burst errors, used in Modbus RTU (CRC-16), Ethernet (CRC-32), and CAN (CRC-15).
- **Forward error correction (FEC)**: adds enough redundancy that the receiver can correct limited errors without retransmission.

The probability of an undetected error for a well-designed CRC of $n$ bits against random corruption is approximately $2^{-n}$, so a 32-bit CRC gives roughly $2.3 \times 10^{-10}$. Real detection capability depends on the polynomial, frame length, and error pattern.

### Signal Conversion

Industrial systems constantly bridge the analog and digital domains. Sensors produce analog quantities that controllers process digitally, and controllers command analog actuators.

```mermaid
flowchart LR
    A[Physical Process<br/>Temp, Pressure, Flow] --> B[Sensor / Transducer]
    B --> C[Signal Conditioning<br/>Filter, Amplify, Isolate]
    C --> D[ADC<br/>Sample and Quantize]
    D --> E[Digital Processing<br/>PLC / Controller]
    E --> F[DAC<br/>Reconstruct Analog]
    F --> G[Actuator Driver]
    G --> H[Final Control Element<br/>Valve, Drive, Heater]
    E --> I[Fieldbus / Ethernet<br/>Digital Network]
```

#### Analog-to-Digital Conversion (ADC)

ADC involves three steps: **sampling** (measure at discrete times), **quantization** (map each sample to one of a finite number of levels), and **encoding** (represent the level as a binary code).

The number of quantization levels for an $N$-bit converter is:

$$L = 2^N$$

The **quantization step** (least significant bit, LSB) for a full-scale range $V_{FS}$ is:

$$Q = \frac{V_{FS}}{2^N}$$

The maximum quantization error is $\pm Q/2$.

**Example:** A 12-bit ADC with a 10 V full-scale range.

$$Q = \frac{10}{2^{12}} = \frac{10}{4096} \approx 2.44 \text{ mV}$$

So the resolution is about 2.44 mV per count, with a maximum quantization error of about ±1.22 mV.

The theoretical **signal-to-quantization-noise ratio** for a full-scale sine wave is:

$$SQNR = 6.02\,N + 1.76 \text{ dB}$$

For a 12-bit converter, $SQNR \approx 74$ dB. Real converters achieve a lower **effective number of bits (ENOB)** because of thermal noise, non-linearity, and clock jitter.

#### The Nyquist Sampling Theorem

To reconstruct a band-limited signal without loss, the sampling frequency must exceed twice the highest frequency component:

$$f_s > 2 f_{max}$$

If violated, **aliasing** occurs: high-frequency components fold into lower frequencies and appear as false low-frequency signals that cannot be removed afterward. Industrial input cards therefore include an **anti-aliasing low-pass filter** before the ADC to remove frequencies above $f_s / 2$.

**Example:** A vibration sensor signal contains content up to 5 kHz. The minimum sampling rate is above 10 kHz. In practice, engineers sample at a substantially higher rate, often 2.5 to 10 times $f_{max}$, to relax filter requirements.

#### Digital-to-Analog Conversion (DAC)

A DAC produces an output level proportional to a digital code. For a unipolar $N$-bit DAC with reference $V_{ref}$ and input code $D$:

$$V_{out} = V_{ref} \cdot \frac{D}{2^N}$$

**Example:** A 16-bit DAC driving a 4–20 mA output. The controller writes a raw count between 0 and 65535, and the output stage maps the code range to 4–20 mA:

$$I_{out} = 4 + 16 \cdot \frac{D}{65535} \text{ mA}$$

A code of 32768 gives approximately 12.0 mA.

#### Code Example: Converting Raw ADC Counts to Engineering Units

```python
def counts_to_engineering(raw_counts: int,
                          adc_bits: int,
                          i_min_ma: float = 4.0,
                          i_max_ma: float = 20.0,
                          pv_min: float = 0.0,
                          pv_max: float = 10.0) -> dict:
    """Convert raw ADC counts from a 4-20 mA input to a process value."""
    full_scale_counts = (1 << adc_bits) - 1
    # Assume the ADC maps 0..full_scale_counts across 0..20 mA
    current_ma = (raw_counts / full_scale_counts) * 20.0

    # Live-zero fault detection (with small margin for tolerance)
    if current_ma < 3.6:
        return {"status": "FAULT_LOW", "current_ma": current_ma, "pv": None}
    if current_ma > 21.0:
        return {"status": "FAULT_HIGH", "current_ma": current_ma, "pv": None}

    span_fraction = (current_ma - i_min_ma) / (i_max_ma - i_min_ma)
    span_fraction = min(max(span_fraction, 0.0), 1.0)
    pv = pv_min + span_fraction * (pv_max - pv_min)
    return {"status": "OK", "current_ma": current_ma, "pv": pv}

# 16-bit input, mid-scale reading
print(counts_to_engineering(26214, adc_bits=16))
```

**Output:**

```plaintext
{'status': 'OK', 'current_ma': 7.99969..., 'pv': 2.49981...}
```

The input of 26214 counts corresponds to about 8 mA, which equals roughly 2.5 bar on a 0 to 10 bar range. The 3.6 mA and 21 mA fault limits are illustrative thresholds, so real systems should use the limits specified by NAMUR NE 43 or the device documentation. Behavior varies by input module and firmware.

### Digital Signaling over Analog Media

Even "digital" links physically transmit analog waveforms. Bit values are recovered by the receiver's threshold decisions, and the quality of that recovery depends on analog properties such as bandwidth, attenuation, reflections, and jitter.

**Channel capacity** sets the theoretical maximum data rate of a noisy channel. The Shannon–Hartley theorem states:

$$C = B \log_2\!\left(1 + \frac{S}{N}\right)$$

where $C$ is capacity in bit/s, $B$ is channel bandwidth in Hz, and $S/N$ is the linear signal-to-noise power ratio.

**Example:** A channel with 1 MHz bandwidth and 30 dB SNR. Since 30 dB corresponds to $S/N = 1000$:

$$C = 10^6 \times \log_2(1 + 1000) \approx 10^6 \times 9.97 \approx 9.97 \text{ Mbit/s}$$

Practical systems operate below this limit.

**Eye diagrams** are used to visualize digital signal quality. The opening of the eye indicates the noise margin and timing margin. A closing eye signals increased jitter, attenuation, or inter-symbol interference, and predicts rising bit error rates.

**Bit error rate (BER)** is the ratio of erroneous bits to total bits transmitted:

$$BER = \frac{N_{errors}}{N_{total}}$$

Industrial links commonly target BERs on the order of $10^{-9}$ to $10^{-12}$ or better, though specific requirements depend on the protocol and application.

### Hybrid Approaches

Some industrial technologies combine analog and digital signaling on the same conductors.

**HART (Highway Addressable Remote Transducer)** superimposes a digital signal on a 4–20 mA analog loop using **frequency-shift keying (FSK)**. A 1200 Hz tone represents a logical 1 and a 2200 Hz tone represents a logical 0, at 1200 bit/s. The FSK signal has zero average value, so it does not disturb the analog current reading.

```mermaid
flowchart TD
    A[4-20 mA Loop Current] --> B[Analog process value<br/>read by DC average]
    A --> C[Superimposed FSK signal<br/>1200 Hz = 1, 2200 Hz = 0]
    C --> D[Digital device data<br/>configuration, diagnostics, secondary variables]
    B --> E[Controller analog input]
    D --> F[Handheld communicator / asset management]
```

This lets a plant keep existing analog wiring and control-system inputs while gaining digital diagnostics and configuration. It is a common migration step.

**IO-Link** uses a standard 3-wire sensor connection that operates either in standard digital I/O (SIO) mode or in a point-to-point digital communication mode with cyclic process data and acyclic parameter data. It bridges simple sensors and digital networks.

### Comparison Summary

| Attribute | Analog Signaling | Digital Signaling |
| --- | --- | --- |
| Information carrier | Signal magnitude | Symbol sequence |
| Noise behavior | Noise adds directly to the value | Noise rejected if within margin |
| Error detection | Not inherent (live zero detects gross faults) | CRC, parity, checksums, FEC |
| Accuracy | Limited by the whole signal path | Determined by ADC resolution, then exact in transmission |
| Multiplexing | One signal per wire pair | Many devices share one medium |
| Wiring | Dedicated pair per signal | Bus, ring, or star with many nodes |
| Diagnostics | Minimal | Rich device diagnostics and configuration |
| Latency | Effectively instantaneous | Depends on cycle time and protocol |
| Determinism | Inherent, continuous | Depends on protocol scheduling |
| Bandwidth | Limited by cable and electronics | High, scales with medium and coding |
| Cost per point | Low for few points, rises with count | Lower per point at scale |
| Legacy compatibility | Universal | Requires compatible devices and tools |

### Selection Guidance

Choose analog signaling when:

- Devices are simple and few in number, and the installed base uses 4–20 mA.
- A deterministic, continuous, protocol-free connection is preferred for a single critical loop.
- Interoperability with existing transmitters and valves without gateways is required.
- Intrinsic safety with well-understood barrier solutions is needed.

Choose digital signaling when:

- Many devices must share cabling, reducing installation cost.
- Diagnostics, remote configuration, and asset management are needed.
- Multiple variables per device are required, such as process value, temperature, and status.
- Integration with higher-level networks and information systems is a goal.

### Practical Considerations

- **Shielding and grounding**: Ground analog cable shields at one end (commonly the control-system end) to avoid ground loops, while high-frequency digital links may require both-end bonding depending on the standard. Follow the specific installation guide for the protocol.
- **Galvanic isolation**: Use isolated input modules or signal isolators to break ground loops and protect equipment from surges.
- **Termination**: Differential buses such as RS-485 and CAN require termination resistors at the two ends of the trunk (commonly 120 Ω for typical twisted pair) to prevent reflections. Behavior varies with cable impedance and baud rate.
- **Cable segregation**: Separate signal cables from power cables to reduce coupling. Cross power cables at right angles when crossing is unavoidable.
- **Surge protection**: Long field cables can pick up induced transients, so install surge protective devices at building entries.
- **Resolution matching**: An ADC resolution beyond the sensor's inherent accuracy adds cost without improving real measurement quality.
- **Update-rate awareness**: Digital acquisition adds sampling and network delay. For control loops, ensure the total delay is compatible with loop dynamics.

### Key Points

- Analog signals carry information in magnitude and accumulate noise that cannot be removed. Digital signals carry information in discrete symbols and reject noise below the threshold margin.
- The 4–20 mA loop with live zero remains a dominant industrial analog standard because current signaling is robust and gross faults are detectable.
- Differential signaling and line coding underpin robust digital links such as RS-485, CAN, and Ethernet.
- ADC and DAC stages connect the analog world to digital control. Resolution ($2^N$ levels), sampling rate (Nyquist criterion), and anti-aliasing filtering determine fidelity.
- Shannon–Hartley capacity limits any channel, and BER and eye diagrams quantify real link quality.
- Hybrid technologies such as HART and IO-Link allow gradual migration from analog to digital.

### Conclusion

Analog and digital signaling are complementary rather than competing. Analog signaling offers simplicity, continuity, and compatibility with a vast installed base, while digital signaling offers noise immunity, error detection, multi-device sharing, and rich diagnostics. Modern industrial systems combine them, using analog at the sensor edge, conversion stages at the interface, and digital networks for transport and integration. Sound engineering judgment requires understanding the physical behavior, error mechanisms, and conversion limits of each so that the right signaling method is applied at each point in the system.

### Related Topics

- Serial communication standards (RS-232, RS-422, RS-485) and their electrical characteristics
- Modulation techniques (ASK, FSK, PSK, QAM) and baseband versus broadband transmission
- Sampling, aliasing, and anti-aliasing filter design
- Transmission line effects, termination, and signal reflections
- Grounding, shielding, and EMC practices for industrial installations
- HART, WirelessHART, and IO-Link in depth
- NAMUR NE 43 fault signaling levels for analog transmitters
- Error detection and correction codes (CRC, Hamming, Reed–Solomon)
- Bit error rate testing and eye diagram analysis
- Ethernet-APL and two-wire digital process instrumentation