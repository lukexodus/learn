## Temperature Sensors: Thermocouples, RTDs, Thermistors, and Infrared


### Overview

Temperature is among the most frequently measured variables in Cyber-Physical Systems (CPS) and Industry 4.0 plants. It governs process quality (furnaces, extruders, reactors), asset health (motor windings, bearings, transformers), and safety (over-temperature trips). A **temperature sensor** is a transducer, a device that converts one physical quantity into another (here, temperature into a voltage, resistance, or radiant-energy signal). That signal is then conditioned, digitized by an Analog-to-Digital Converter (ADC), and published to a controller, PLC, or edge gateway.

Four families dominate:

| Family | Transduction principle | Output | Typical range |
| --- | --- | --- | --- |
| Thermocouple (TC) | Seebeck effect at a junction of dissimilar metals | Voltage (µV–mV) | -270 to +1800 °C (type dependent) |
| RTD (Resistance Temperature Detector) | Metal resistance rises with temperature | Resistance (Ω) | -200 to +850 °C (Pt) |
| Thermistor | Semiconductor (ceramic) resistance changes strongly with temperature | Resistance (Ω–MΩ) | -50 to +150 °C (typ.), up to about 300 °C (special) |
| Infrared (IR) | Detects thermal radiation emitted by a surface | Voltage / digital value | -70 to +3000 °C (device dependent) |

**Key Points**

- Contact sensors (TC, RTD, thermistor) measure their own temperature, so thermal contact and immersion quality determine accuracy.
- Non-contact IR sensors measure surface radiance, which depends on emissivity, reflections, and the atmosphere.
- Thermocouples are rugged, cheap, and wide-range but low accuracy and need cold-junction compensation.
- RTDs are the accuracy and stability standard for industrial use up to about 600 °C.
- Thermistors are the most sensitive but nonlinear and range-limited.

### Selection Criteria

| Criterion | Thermocouple | RTD (Pt100/Pt1000) | NTC Thermistor | IR Sensor |
| --- | --- | --- | --- | --- |
| Accuracy | ±0.5 to ±2.2 °C (typ. standard grade) | ±0.1 to ±0.6 °C at 0 °C (IEC 60751 classes) | ±0.05 to ±1 °C over narrow span | ±1 to ±2 °C or ±1 to 2 % of reading (typ.) |
| Sensitivity | 6–70 µV/°C | ~0.385 Ω/°C (Pt100) | −3 to −6 %/°C | Signal ∝ T⁴ (in-band) |
| Linearity | Moderate, needs polynomial | Good (slightly curved) | Poor (exponential) | Poor, needs calibration |
| Response time | Fast (exposed junction: ms) | Slow to moderate (0.5–10 s) | Fast (small beads: <1 s) | Very fast (ms) |
| Long-term stability | Drifts (thermoelectric inhomogeneity) | Excellent (<0.05 °C/yr typ.) | Good if glass-encapsulated | Depends on optics contamination |
| Cost | Low | Medium | Very low | Medium to high |
| Excitation | None (self-generating) | Yes (constant current) | Yes (divider/bias) | Powered electronics |
| Main weakness | Cold-junction compensation, noise | Self-heating, lead resistance | Range, interchangeability | Emissivity, reflections |

Values are typical and vary by manufacturer and grade; consult the datasheet.

```mermaid
flowchart TD
    A[Need temperature measurement] --> B{Contact allowed?}
    B -- No: moving, hazardous, or very hot surface --> IR[Infrared sensor]
    B -- Yes --> C{Above about 600 C?}
    C -- Yes --> TC[Thermocouple: K, N, R, S, B]
    C -- No --> D{Need high accuracy and stability?}
    D -- Yes --> RTD[RTD: Pt100 / Pt1000]
    D -- No --> E{Narrow span, small size, low cost?}
    E -- Yes --> NTC[NTC thermistor]
    E -- No --> TC2[Thermocouple: T, J, K]
```

### Thermocouples

#### Principle: The Seebeck Effect

When two dissimilar conductors A and B are joined at two junctions held at different temperatures, a net electromotive force (EMF) appears in the loop. For a small temperature difference:

$$V = S_{AB}\,(T_{hot} - T_{ref})$$

where $S_{AB} = S_A - S_B$ is the Seebeck coefficient difference (µV/°C). Because $S_{AB}$ varies with temperature, real conversions use higher-order polynomials, such as those in the ITS-90 (International Temperature Scale of 1990) reference tables.

The voltage develops along the wires where a temperature gradient exists, not at the junction itself. This is why the homogeneity of the wire matters.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<title>Thermocouple Measurement Circuit (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold">Thermocouple Measurement Circuit (svg_diagram)</text>
<circle cx="90" cy="130" r="9" fill="#d9534f" stroke="#333" />
<text x="90" y="165" text-anchor="middle">Measuring junction</text>
<text x="90" y="182" text-anchor="middle">T_hot</text>
<line x1="99" y1="126" x2="300" y2="70" stroke="#c0392b" stroke-width="3" />
<line x1="99" y1="134" x2="300" y2="190" stroke="#2c3e50" stroke-width="3" />
<text x="200" y="88" fill="#c0392b">Metal A (e.g., Chromel, +)</text>
<text x="200" y="215" fill="#2c3e50">Metal B (e.g., Alumel, -)</text>
<rect x="300" y="50" width="120" height="40" fill="#f4f4f4" stroke="#333" />
<text x="360" y="75" text-anchor="middle">Ref. junction</text>
<rect x="300" y="170" width="120" height="40" fill="#f4f4f4" stroke="#333" />
<text x="360" y="195" text-anchor="middle">Ref. junction</text>
<line x1="420" y1="70" x2="500" y2="70" stroke="#c0392b" stroke-width="3" />
<line x1="420" y1="190" x2="500" y2="190" stroke="#c0392b" stroke-width="3" />
<rect x="500" y="60" width="110" height="140" fill="#e8f1fb" stroke="#333" />
<text x="555" y="115" text-anchor="middle">Voltmeter /</text>
<text x="555" y="133" text-anchor="middle">ADC +</text>
<text x="555" y="151" text-anchor="middle">CJC sensor</text>
<text x="360" y="245" text-anchor="middle">V_meas = S(T_hot - T_ref); CJC adds the reference-temperature term</text>
</svg>

#### Governing Laws

1. **Law of homogeneous circuits:** A thermoelectric current cannot be sustained in a circuit of a single homogeneous material by heat alone. The EMF depends only on the two materials and the junction temperatures, not on the wire's path or gradient (if wire is homogeneous).
2. **Law of intermediate metals:** Inserting a third metal into the circuit does not change the EMF, provided both new junctions are at the same temperature. This permits soldered or connector joints, and voltmeter terminals.
3. **Law of intermediate temperatures:** $E(T_1,T_3) = E(T_1,T_2) + E(T_2,T_3)$. This is the basis of cold-junction compensation.

#### Standard Types (IEC 60584 / ASTM E230)

| Type | Positive / Negative leg | Approx. sensitivity | Typical range | Notes |
| --- | --- | --- | --- | --- |
| K | Chromel / Alumel | ~41 µV/°C | -200 to 1260 °C | General purpose, most common; magnetic Alumel drift (K-state hysteresis near 300–600 °C) |
| J | Iron / Constantan | ~52 µV/°C | -40 to 750 °C | Iron oxidizes; not for wet/oxidizing environments |
| T | Copper / Constantan | ~43 µV/°C | -200 to 350 °C | Good for cryogenic and food/pharma |
| E | Chromel / Constantan | ~68 µV/°C | -200 to 900 °C | Highest sensitivity among standard base-metal types |
| N | Nicrosil / Nisil | ~39 µV/°C | -200 to 1300 °C | Better stability than K at high temperature |
| R / S | Pt-13%Rh / Pt, Pt-10%Rh / Pt | ~6–10 µV/°C | 0 to 1600 °C | Noble metal, low signal, high cost |
| B | Pt-30%Rh / Pt-6%Rh | ~1–10 µV/°C | 600 to 1700 °C | Near-zero output below ~50 °C, so CJC is largely unneeded |

Sensitivities are approximate averages and change with temperature.

#### Junction Constructions

- **Grounded:** Junction welded to the sheath. Fastest response, but susceptible to ground loops and noise.
- **Ungrounded (isolated):** Junction insulated from the sheath. Slower, but electrically isolated, which is preferred in industrial systems.
- **Exposed:** Junction protrudes, so it responds fastest but is fragile and vulnerable to contamination (gas streams, low-mass use).

#### Cold-Junction Compensation (CJC)

The reference (cold) junction is formed where the thermocouple wires meet copper terminals at the measurement device. Its temperature $T_{CJ}$ is measured (typically with an RTD, thermistor, or IC sensor placed at the terminal block), and the equivalent EMF is added:

$$E(T_{hot},0) = E_{meas} + E(T_{CJ},0)$$

The result is converted to temperature using the inverse ITS-90 polynomial.

**Example**

A Type K thermocouple in a furnace measures $E_{meas} = 7.138\,mV$ with the terminal block at $T_{CJ} = 25\,°C$. The reference EMF of Type K at 25 °C is about 1.000 mV.

$$E(T_{hot},0) = 7.138 + 1.000 = 8.138\,mV$$

Type K reference tables give 8.138 mV at 200 °C, so $T_{hot} \approx 200\,°C$. Without CJC, the reading would be interpreted as 7.138 mV (about 175.6 °C), a 24 °C error.

```python
# Type K thermocouple conversion with software cold-junction compensation.
# Polynomial coefficients follow NIST ITS-90 (Type K). Verify against the
# current NIST tables before production use.

# Forward: temperature (C) -> EMF (mV), valid 0..1372 C
_C = [-1.7600413686e-2, 3.8921204975e-2, 1.8558770032e-5, -9.9457592874e-8,
      3.1840945719e-10, -5.6072844889e-13, 5.6075059059e-16,
      -3.2020720003e-19, 9.7151147152e-23, -1.2104721275e-26]
_A0, _A1, _A2 = 1.185976e-1, -1.183432e-4, 126.9686

import math

def k_c_to_mv(t_c: float) -> float:
    e = sum(c * t_c**i for i, c in enumerate(_C))
    e += _A0 * math.exp(_A1 * (t_c - _A2) ** 2)
    return e

# Inverse: EMF (mV) -> temperature (C), valid 0..20.644 mV (0..500 C)
_D = [0.0, 25.08355, 7.860106e-2, -2.503131e-1, 8.315270e-2,
      -1.228034e-2, 9.804036e-4, -4.413030e-5, 1.057734e-6, -1.052755e-8]

def k_mv_to_c(mv: float) -> float:
    return sum(d * mv**i for i, d in enumerate(_D))

def k_temperature(v_meas_mv: float, t_cold_c: float) -> float:
    """Return hot-junction temperature in C."""
    total_mv = v_meas_mv + k_c_to_mv(t_cold_c)
    return k_mv_to_c(total_mv)

if __name__ == "__main__":
    print(f"{k_temperature(7.138, 25.0):.1f} C")
```

**Output**



```
200.0 C
```

Output is approximate to the polynomial's accuracy (a fraction of a degree in this range).

#### Practical Concerns

- **Extension and compensating cables:** Use matched thermocouple extension wire (same alloy) up to the measurement device. Using copper mid-run introduces a second, uncontrolled junction.
- **Noise:** Signals are in the µV–mV range, so use twisted, shielded pairs, differential amplification, and mains-frequency (50/60 Hz) rejection filters, for example an integrating (sigma-delta) ADC with notch filtering.
- **Open-circuit (burnout) detection:** Apply a small bias current or a pull-up so a broken junction drives the reading to a full-scale fault value rather than an erroneous plausible one.
- **Aging and inhomogeneity:** Drift accumulates when wire is thermally cycled or contaminated, particularly in gradient zones. Insertion depth changes can change readings.
- **Integrated interface ICs:** Devices such as the AD8495 (analog, K-type, built-in CJC), MAX31855, and MAX31856 (SPI digital, built-in CJC and linearization) reduce design effort. Behavior and accuracy vary by part and configuration.

### RTDs (Resistance Temperature Detectors)

#### Principle

Pure metals exhibit a positive, nearly linear temperature coefficient of resistance. Platinum is the standard because of its chemical inertness, stability, and reproducibility. The dominant sensor is the **Pt100** (100 Ω at 0 °C), with the **Pt1000** (1000 Ω at 0 °C) preferred when lead resistance must be minimized in relative terms. The standard temperature coefficient is $\alpha = 0.00385\,\Omega/\Omega/°C$ (IEC 60751).

#### Callendar–Van Dusen Equation

For $T \ge 0\,°C$:

$$R(T) = R_0\left(1 + A T + B T^2\right)$$

For $T < 0\,°C$:

$$R(T) = R_0\left[1 + A T + B T^2 + C (T - 100) T^3\right]$$

with $A = 3.9083\times10^{-3}\,°C^{-1}$, $B = -5.775\times10^{-7}\,°C^{-2}$, $C = -4.183\times10^{-12}\,°C^{-4}$.

The closed-form inverse for $T \ge 0\,°C$ is:

$$T = \frac{-A + \sqrt{A^2 - 4B\left(1 - \frac{R}{R_0}\right)}}{2B}$$

**Example**

A Pt100 reads $R = 119.40\,\Omega$.

$$1 - \frac{R}{R_0} = 1 - 1.194 = -0.194$$



$$T = \frac{-3.9083\times10^{-3} + \sqrt{(3.9083\times10^{-3})^2 - 4(-5.775\times10^{-7})(-0.194)}}{2(-5.775\times10^{-7})} \approx 50.0\,°C$$

```python
import math

A, B, C = 3.9083e-3, -5.775e-7, -4.183e-12

def pt_resistance(t_c: float, r0: float = 100.0) -> float:
    if t_c >= 0:
        return r0 * (1 + A*t_c + B*t_c**2)
    return r0 * (1 + A*t_c + B*t_c**2 + C*(t_c - 100)*t_c**3)

def pt_temperature(r_ohm: float, r0: float = 100.0) -> float:
    """Valid for T >= 0 C (closed form)."""
    disc = A*A - 4*B*(1 - r_ohm/r0)
    return (-A + math.sqrt(disc)) / (2*B)

print(f"{pt_temperature(119.40):.2f} C")
print(f"{pt_resistance(100):.2f} ohm")
```

**Output**



```
50.00 C
138.51 ohm
```

#### IEC 60751 Tolerance Classes

| Class | Tolerance (°C) | Notes |
| --- | --- | --- |
| AA (1/3 DIN) | ±(0.1 + 0.0017 |t|) | Wire-wound, limited range |
| A | ±(0.15 + 0.002 |t|) | Wire-wound; thin-film limited to about 450 °C |
| B | ±(0.3 + 0.005 |t|) | Common industrial grade |
| C | ±(0.6 + 0.01 |t|) | Wide tolerance |

#### Element Construction

- **Wire-wound:** Platinum wire in a ceramic or glass body. Best stability and range, more vibration sensitive.
- **Thin-film:** Platinum deposited on ceramic substrate and laser-trimmed. Compact, cheap, good vibration resistance, and typically narrower range.

#### Wiring Configurations

- **2-wire:** Lead resistance adds directly to the measurement. Acceptable only for short runs or low-accuracy needs.
- **3-wire:** Assumes the two lead resistances are equal; a bridge or current-source arrangement cancels most of the lead error. It is the industrial default.
- **4-wire (Kelvin):** Separate current-carrying and voltage-sensing pairs eliminate lead resistance error. It is the highest-accuracy option.

**Example (2-wire lead error):** Two leads of 0.5 Ω each add 1.0 Ω. For a Pt100 with sensitivity of about 0.385 Ω/°C:

$$\Delta T \approx \frac{1.0}{0.385} \approx 2.6\,°C$$

#### Self-Heating

Excitation current dissipates power $P = I^2 R$ in the element, raising its temperature above the medium by:

$$\Delta T_{SH} = \frac{P}{\delta}$$

where $\delta$ is the dissipation constant (mW/°C), which depends on the medium and mounting (moving water gives a high $\delta$; still air a low one). A typical excitation of 0.1–1 mA for Pt100 keeps self-heating small. Choose current so $\Delta T_{SH}$ is well under the accuracy target.

#### Signal Conditioning

A precision current source drives the RTD, and a high-resolution ADC measures the voltage across it, often ratiometrically against a reference resistor so that current drift cancels. Integrated RTD-to-digital converters (for example, the MAX31865) implement 2/3/4-wire support, fault detection, and SPI output. Specific features vary by device.

### Thermistors

#### Principle

A **thermistor** is a thermally sensitive resistor made from metal-oxide ceramics.

- **NTC (Negative Temperature Coefficient):** Resistance falls as temperature rises. This is by far the most common type, used for temperature measurement and compensation.
- **PTC (Positive Temperature Coefficient):** Resistance rises sharply above a switching temperature. It is used mainly for overcurrent protection, self-regulating heaters, and motor winding protection rather than for precision measurement.

#### Beta (β) Model

Simple two-point model:

$$R(T) = R_0 \exp\left[\beta\left(\frac{1}{T} - \frac{1}{T_0}\right)\right]$$

where $T$ and $T_0$ are in kelvin, $R_0$ is the resistance at reference temperature $T_0$ (usually 298.15 K = 25 °C), and $\beta$ is the material constant (commonly 3000–4500 K). The inverse is:

$$\frac{1}{T} = \frac{1}{T_0} + \frac{1}{\beta}\ln\frac{R}{R_0}$$

#### Steinhart–Hart Equation

A more accurate three-coefficient model over a wider range:

$$\frac{1}{T} = A + B\ln R + C(\ln R)^3$$

Coefficients $A$, $B$, $C$ are obtained by calibrating at three temperatures, or taken from the datasheet.

**Example**

A 10 kΩ NTC with $\beta = 3950\,K$ reads $R = 5\,k\Omega$.

$$\frac{1}{T} = \frac{1}{298.15} + \frac{1}{3950}\ln\frac{5}{10} = 0.003354 - 0.0001755 = 0.0031785$$



$$T \approx 314.6\,K \approx 41.5\,°C$$

#### Voltage Divider Interface

A common circuit places the thermistor in a divider with a fixed resistor $R_{fix}$ and reads the midpoint with an ADC. With the thermistor on the low side:

$$V_{out} = V_{ref}\,\frac{R_{NTC}}{R_{NTC} + R_{fix}}$$



$$R_{NTC} = R_{fix}\,\frac{V_{out}}{V_{ref} - V_{out}}$$

Setting $R_{fix}$ near the thermistor's resistance at the mid-point of the range maximizes sensitivity there.

```python
import math

def adc_to_temp_c(adc: int, adc_max: int = 4095,
                  r_fix: float = 10_000.0,
                  r0: float = 10_000.0, t0_c: float = 25.0,
                  beta: float = 3950.0) -> float:
    """NTC on low side of divider, ratiometric ADC (Vref = ADC reference)."""
    if adc <= 0 or adc >= adc_max:
        raise ValueError("ADC reading at rail: open or shorted sensor")
    r_ntc = r_fix * adc / (adc_max - adc)
    inv_t = 1.0 / (t0_c + 273.15) + math.log(r_ntc / r0) / beta
    return 1.0 / inv_t - 273.15

print(f"{adc_to_temp_c(2048):.2f} C")   # mid-scale, R_ntc ~= 10 kOhm
print(f"{adc_to_temp_c(1365):.2f} C")   # R_ntc ~= 5 kOhm
```

**Output**



```
25.02 C
41.47 C
```

The first value is near 25 °C because mid-scale corresponds to $R_{NTC} \approx R_{fix}$ (the small offset comes from ADC quantization).

#### Characteristics and Limits

- **Sensitivity:** About −3 to −6 %/°C at 25 °C, an order of magnitude more than a Pt100 in relative terms, so even simple circuits resolve millikelvin changes over narrow spans.
- **Nonlinearity and tolerance:** Interchangeability is typically ±1 to ±5 % in R0 for cheap parts; precision parts reach ±0.1 to ±0.2 °C over limited ranges.
- **Self-heating:** Because of high resistance and small mass, self-heating can be significant. Keep excitation power low.
- **Stability:** Epoxy-coated types drift more than glass-encapsulated ones, especially at high temperature or humidity.
- **Applications in CPS:** Battery pack monitoring, motor and power-electronics thermal protection, HVAC, medical devices, and cold-junction sensing for thermocouples.

### Infrared Sensors

#### Radiometric Principles

Every object above absolute zero emits electromagnetic radiation. The total radiant exitance of a blackbody follows the Stefan–Boltzmann law:

$$M = \sigma T^4$$

with $\sigma = 5.670\times10^{-8}\,W\,m^{-2}K^{-4}$. Real surfaces emit a fraction $\varepsilon$ (emissivity, $0 \le \varepsilon \le 1$):

$$M = \varepsilon\,\sigma T^4$$

Wien's displacement law gives the wavelength of peak emission:

$$\lambda_{max} = \frac{2898\,\mu m\cdot K}{T}$$

At 300 K, $\lambda_{max} \approx 9.7\,\mu m$, which is why most industrial and building-temperature IR sensors work in the long-wave infrared (LWIR) band of about 8–14 µm, where atmospheric transmission is high. Hot metal and glass measurements often use shorter bands (for example, ~1 µm or 5 µm) to reduce emissivity errors or see through specific materials.

#### Energy Balance at the Detector

Radiation reaching the sensor comes from three sources, and the object's own emission is only one:

$$W_{meas} = \varepsilon\,\tau_{atm}\,W_{obj} + (1-\varepsilon)\,\tau_{atm}\,W_{refl} + (1-\tau_{atm})\,W_{atm}$$

- $W_{obj}$: blackbody radiance at object temperature.
- $W_{refl}$: radiance of the reflected surroundings (assuming opaque object so $\rho = 1 - \varepsilon$).
- $\tau_{atm}$: atmospheric transmittance along the path.
- $W_{atm}$: radiance of the intervening atmosphere.

Instruments allow the user to enter emissivity, reflected apparent temperature, distance, and humidity so the sensor can invert this relation.

#### Emissivity

Emissivity depends on material, surface finish, oxidation, wavelength, and temperature. Approximate typical values in the LWIR band (vary widely):

| Surface | Approx. ε |
| --- | --- |
| Polished aluminum / stainless | 0.03–0.15 |
| Oxidized steel | 0.7–0.9 |
| Painted surfaces, most organic materials | 0.90–0.97 |
| Human skin | ~0.98 |
| Water | ~0.96 |
| Matte black tape | ~0.95 |

Shiny metals are the classic failure case: low ε means the sensor mostly sees reflected surroundings. Practical countermeasures include applying matte tape or paint of known emissivity, using a contact reference to calibrate ε, or using two-color (ratio) pyrometry, where the ratio of radiance at two wavelengths is nominally independent of ε if the surface is a graybody.

#### Detector Types

| Detector | Mechanism | Notes |
| --- | --- | --- |
| Thermopile | Series of thermocouple junctions on a membrane absorbing IR; output voltage ∝ absorbed power | Uncooled, stable, low cost; used in spot pyrometers and modules such as the MLX90614 |
| Microbolometer array | Resistance of an IR-absorbing membrane changes with temperature | Basis of uncooled thermal cameras (Focal Plane Arrays) |
| Pyroelectric | Charge generated by temperature change | Responds to change only (motion, presence detection) |
| Photon (quantum) | Photons excite carriers (InSb, HgCdTe, InGaAs) | Very fast and sensitive; often cooled; used in high-end cameras and high-temperature pyrometers |

#### Optics and Field of View

The **distance-to-spot ratio (D:S)** specifies the measured spot diameter at a given distance, for example 12:1 means a 1 m distance gives a spot of about 83 mm. If the target is smaller than the spot, background radiation biases the reading. Lens material must pass the sensor's band (germanium or ZnSe for LWIR; ordinary glass blocks LWIR, so a sensor cannot see through a glass window).

#### Digital IR Module Example

The MLX90614 is a thermopile sensor with an I2C (SMBus) interface. Its RAM holds ambient ($T_a$) at address 0x06 and object ($T_{obj1}$) at 0x07, each as a 16-bit value with resolution 0.02 K:

$$T(°C) = 0.02\times raw - 273.15$$

```python
# Requires: pip install smbus2   (Linux SBC such as Raspberry Pi)
from smbus2 import SMBus

MLX_ADDR = 0x5A
REG_TA, REG_TOBJ1 = 0x06, 0x07

def read_temp_c(bus: SMBus, reg: int) -> float:
    data = bus.read_i2c_block_data(MLX_ADDR, reg, 3)  # LSB, MSB, PEC
    raw = data[0] | (data[1] << 8)
    return raw * 0.02 - 273.15

with SMBus(1) as bus:
    print(f"Ambient: {read_temp_c(bus, REG_TA):.2f} C")
    print(f"Object : {read_temp_c(bus, REG_TOBJ1):.2f} C")
```

This assumes the device's factory-default emissivity setting (1.0). For other surfaces, the emissivity register can be reprogrammed or the result corrected in software; consult the datasheet for the procedure and limits. Bus behavior may vary by platform.

### Signal Chain in Industrial and CPS Deployments

**Typical chain:** Sensor → wiring (shielded twisted pair) → signal conditioning (excitation, CJC, filtering, amplification) → ADC → linearization → engineering units → communication interface.

- **Head-mounted transmitters** convert TC or RTD signals to a 4–20 mA loop (optionally with HART digital overlay), which is robust against noise and long cable runs. The 4 mA "live zero" allows broken-loop detection.
- **IO-Link and fieldbus sensors** provide digitized temperature with diagnostics and parameter storage, enabling plug-and-play replacement.
- **Edge and IIoT integration:** Values are published via protocols such as OPC UA or MQTT to edge gateways and cloud platforms for trending, predictive maintenance, and digital-twin model calibration.
- **Sampling and filtering:** Thermal processes are slow, so 1–10 Hz sampling is often sufficient. Apply digital filtering (moving average, exponential filter) to reduce noise, but note that filtering adds lag that affects closed-loop control.
- **Sensor response time:** For a first-order sensor, the time constant $\tau$ is the time to reach 63.2 % of a step change:



  $$T(t) = T_{final} + (T_{initial} - T_{final})\,e^{-t/\tau}$$

  Thermowells, sheaths, and poor thermal contact increase $\tau$ substantially.
- **Installation errors:** Insufficient immersion depth (heat conducts away along the stem), radiation, and stem conduction bias contact sensors. A common rule of thumb is to immerse to at least 10–15 times the probe diameter, though the required depth depends on the sensor and medium.
- **Calibration:** Options include fixed-point references (ice point at 0 °C), dry-block calibrators, stirred liquid baths, and comparison against a reference standard. IR sensors use blackbody calibrators. Recalibration intervals depend on process criticality and drift history.
- **Functional safety:** Where over-temperature trips are safety functions, sensor choice, diagnostics (open/short detection, cross-checking two independent sensors), and proof-test intervals should be evaluated against IEC 61508 / IEC 61511 requirements.

### Common Error Sources

| Error source | Affected sensors | Mitigation |
| --- | --- | --- |
| Cold-junction error | Thermocouple | Accurate CJC sensor at terminals, isothermal block |
| Lead-wire resistance | RTD (2-wire) | Use 3- or 4-wire connection |
| Self-heating | RTD, thermistor | Lower excitation, better thermal coupling |
| Electromagnetic noise | Thermocouple mostly | Shielding, twisted pair, differential input, notch filter |
| Wire inhomogeneity / aging | Thermocouple | Replace periodically, avoid gradient zones at damage points |
| Wrong emissivity, reflections | IR | Set ε, use matte target, shield from hot surroundings |
| Dirty optics, steam, dust | IR | Air purge, protective windows, periodic cleaning |
| Insufficient immersion | Contact sensors | Follow depth guidelines, use thermowell properly |
| Thermal lag | All contact | Smaller sensor mass, thermal paste, exposed junction |

### Conclusion

Thermocouples deliver ruggedness and extreme range, RTDs deliver accuracy and stability, thermistors deliver sensitivity and low cost over narrow spans, and infrared sensors deliver non-contact, fast measurement of surfaces at the price of emissivity dependence. Sound design pairs the right transduction principle with appropriate wiring, signal conditioning, calibration, and diagnostics. Accuracy in the field is usually limited by installation and interface effects (cold junction, lead resistance, self-heating, emissivity) more than by the sensing element itself. Specific accuracy, range, and drift figures vary by manufacturer and construction, so verify against datasheets and calibration certificates.

### Related Topics

- Signal conditioning: instrumentation amplifiers, Wheatstone bridges, sigma-delta ADCs
- 4–20 mA current loops and HART temperature transmitters
- IO-Link and IIoT temperature sensor integration (OPC UA, MQTT)
- Thermal imaging cameras and microbolometer focal plane arrays
- Sensor calibration, traceability, and uncertainty budgets (ITS-90, GUM)
- Fiber-optic temperature sensing (fiber Bragg grating, distributed temperature sensing)
- PID control of thermal processes and sensor lag compensation
- Predictive maintenance using thermal signatures
- Functional safety for temperature monitoring (IEC 61508 / 61511)