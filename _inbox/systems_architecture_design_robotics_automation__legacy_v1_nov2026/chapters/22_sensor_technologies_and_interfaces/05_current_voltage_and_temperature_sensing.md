## Current, Voltage and Temperature Sensing


### Scope and Conventions

This reference covers the three electrical and thermal quantities that every robotic or automated power system must measure for control, protection, and diagnostics. It spans transducer physics, analog signal conditioning, ADC integration, calibration, fault detection, and system-level architecture.

Part numbers and numeric figures are typical datasheet-class values. Actual behavior varies by manufacturer, silicon revision, layout, and operating conditions, so validate against current datasheets and bench measurements.

**Key Points**

- Current sensing closes the torque loop of motors and actuators and drives overcurrent protection.
- Voltage sensing supervises DC buses and batteries and underpins state-of-charge (SoC) estimation, regenerative-braking control, and brownout handling.
- Temperature sensing protects power stages, motors, and batteries, and enables thermal derating and predictive maintenance.
- All three share one signal chain: transducer, conditioning, digitization, processing, action. Errors accumulate at every stage.

### Sensing Signal Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="100%" role="img" aria-label="Sensing signal chain from physical quantity to action">
<title>Sensing Signal Chain (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Sensing Signal Chain (svg_diagram)</text>
<g font-family="sans-serif" fill="currentColor" text-anchor="middle">
<rect x="15" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="75" y="76" font-size="13" font-weight="bold">Quantity</text>
<text x="75" y="100" font-size="11">Current, Voltage</text>
<text x="75" y="120" font-size="11">Temperature</text>
<rect x="165" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="225" y="76" font-size="13" font-weight="bold">Transducer</text>
<text x="225" y="100" font-size="11">Shunt, Hall, Divider</text>
<text x="225" y="120" font-size="11">NTC, RTD, TC, IC</text>
<rect x="315" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="375" y="76" font-size="13" font-weight="bold">Conditioning</text>
<text x="375" y="100" font-size="11">Amplify, Filter</text>
<text x="375" y="120" font-size="11">Isolate, Level-shift</text>
<rect x="465" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="525" y="76" font-size="13" font-weight="bold">Digitization</text>
<text x="525" y="100" font-size="11">SAR / Delta-Sigma</text>
<text x="525" y="120" font-size="11">Vref, S/H timing</text>
<rect x="615" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="675" y="76" font-size="13" font-weight="bold">Processing</text>
<text x="675" y="100" font-size="11">Calibrate, Filter</text>
<text x="675" y="120" font-size="11">Plausibility checks</text>
<rect x="765" y="50" width="120" height="90" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="825" y="76" font-size="13" font-weight="bold">Action</text>
<text x="825" y="100" font-size="11">Control, Protect</text>
<text x="825" y="120" font-size="11">Log, Report</text>
<rect x="15" y="165" width="870" height="48" rx="8" fill="none" stroke="#888" stroke-width="1" stroke-dasharray="6 4" />
<text x="450" y="194" font-size="12">Error sources: gain/offset drift, self-heating, PWM-edge EMI, quantization, reference noise</text>
</g>
<g stroke="#888" stroke-width="1.5" marker-end="url(#arrow)">
<line x1="135" y1="95" x2="163" y2="95" />
<line x1="285" y1="95" x2="313" y2="95" />
<line x1="435" y1="95" x2="463" y2="95" />
<line x1="585" y1="95" x2="613" y2="95" />
<line x1="735" y1="95" x2="763" y2="95" />
</g>
</svg>

### Part 1: Current Sensing

#### Why Current Is the Primary Measurement

In motor drives, torque is proportional to phase current. Field-oriented control (FOC) regulates the direct and quadrature current components at 10-40 kHz, so current-sensor bandwidth, offset, and sampling timing directly set torque ripple and dynamic response. Current is also the primary overload and short-circuit indicator, and its integral over time gives battery charge (coulomb counting).

#### Shunt Resistor Sensing

A shunt places a known low resistance in the current path and measures the voltage drop (Ohm's law):

$$V_{sense} = I \cdot R_{shunt}$$



$$P_{shunt} = I^2 \cdot R_{shunt}$$

Selection trades signal amplitude against dissipation. A larger $R_{shunt}$ improves signal-to-noise ratio and resolution but wastes power and adds heat. Typical power-stage shunts are 0.5-10 mΩ, with full-scale sense voltages of 50-250 mV.

**Shunt Design Considerations**

| Parameter | Concern | Mitigation |
| --- | --- | --- |
| Tolerance | Direct gain error | 0.5-1% parts, or gain calibration in firmware |
| TCR (temperature coefficient) | Drift as the shunt self-heats | Low-TCR alloys (manganin-class), derate power |
| Parasitic inductance (ESL) | Distorts the signal on fast PWM edges; time constant $\tau = L/R$ (5 nH / 2 mΩ = 2.5 µs) | Low-inductance metal-strip or reverse-geometry parts |
| Kelvin (4-wire) connection | Solder and trace resistance corrupts a 2-wire measurement at milliohm levels | Separate sense traces tapped directly at the shunt pads |
| Thermal EMF | Dissimilar-metal junctions create microvolt offsets | Symmetric layout, matched pads |
| Power rating | Overheating shifts resistance and risks failure | Derate to about 50% of rated power; add copper area |

#### Shunt Placement in Motor Drives

| Topology | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Low-side (leg) shunt | Shunt between each low-side FET source and ground | Ground-referenced amplifier, inexpensive | Valid only while the low-side FET conducts; ground bounce; requires careful ADC trigger timing |
| Inline (phase) shunt | Shunt in series with each motor phase | Continuous measurement, highest accuracy | Large common-mode swing with high dV/dt; needs an amplifier with high CMRR and PWM rejection, or isolation |
| DC-link (single) shunt | One shunt in the DC bus return | Lowest cost | Phase currents are reconstructed from PWM vector timing; blind zones at low modulation index and sector boundaries; needs minimum-pulse-width enforcement |

For a three-phase machine with an isolated neutral, Kirchhoff's current law gives:

$$i_a + i_b + i_c = 0 \quad\Rightarrow\quad i_c = -i_a - i_b$$

Two phase sensors therefore suffice. The third measurement is retained in many designs as a redundancy and plausibility check.

#### Current-Sense Amplifiers (CSAs)

A CSA is a precision difference amplifier built to reject large common-mode voltages while amplifying the small shunt voltage.

| Feature | Detail |
| --- | --- |
| Common-mode range | Often extends well above supply (for example −4 V to 80 V on some devices) so it can sit on high-side or inline shunts |
| Fixed gain options | Commonly 20, 50, 100, 200 V/V and above |
| Bidirectional operation | Output referenced to a mid-scale voltage (for example Vref/2) so negative current maps below the reference |
| PWM rejection | Specialized parts reject large common-mode steps from inverter switching and recover quickly |
| Digital power monitors | I²C/SPI parts (INA226-class) integrate ADC, accumulate bus voltage, current, and power |

Gain selection for bidirectional sensing with a mid-supply reference:

$$G = \frac{V_{ADC,span}/2}{I_{max} \cdot R_{shunt}}$$

**Example**

Measure ±30 A with a 2 mΩ shunt, 20 V/V CSA gain, and a 3.3 V, 12-bit ADC with the CSA output centered at 1.65 V:

$$V_{sense,max} = 30 \cdot 0.002 = 60\ \text{mV}$$



$$V_{CSA,peak} = 60\ \text{mV} \cdot 20 = 1.2\ \text{V} \Rightarrow \text{output range } 0.45\ \text{V to } 2.85\ \text{V}$$



$$\text{Sensitivity} = G \cdot R_{shunt} = 20 \cdot 0.002 = 40\ \text{mV/A}$$



$$\text{LSB} = \frac{3.3}{4096} = 0.806\ \text{mV} \Rightarrow \frac{0.806\ \text{mV}}{40\ \text{mV/A}} \approx 20\ \text{mA per count}$$



$$P_{shunt,peak} = 30^2 \cdot 0.002 = 1.8\ \text{W}$$

**Output**

- Output span: 0.45-2.85 V for ±30 A, with headroom to both rails.
- Resolution: about 20 mA/LSB. An input-referred amplifier offset of 25 µV (illustrative) corresponds to 25 µV / 2 mΩ = 12.5 mA of error, which is why firmware offset calibration matters.

#### Hall-Effect Sensors

A Hall sensor measures the magnetic field produced by current flowing through a conductor or busbar. The conductor is separate from the sensing circuit, which gives inherent galvanic isolation and no insertion-loss heat from a shunt.

| Type | Principle | Notes |
| --- | --- | --- |
| Integrated (ACS712/ACS723-class) | On-chip Hall element and conditioning in a package carrying the current path | Ratiometric output around Vcc/2; for example the 5 A, 20 A, 30 A variants of the ACS712 specify 185, 100, 66 mV/A at 5 V supply; bandwidth around 80 kHz on common parts |
| Open-loop | Hall element in a magnetic-core gap | Cheap, moderate accuracy, offset and gain drift with temperature |
| Closed-loop (flux-null) | Secondary winding cancels the core flux; the compensation current is the measurement | High accuracy and linearity, wide bandwidth, higher cost and power |

#### Other Current-Sensing Technologies

| Technology | Use | Limitation |
| --- | --- | --- |
| Rogowski coil | Large AC currents, non-intrusive; output $v = M\,di/dt$ requires an integrator | No DC response |
| Current transformer (CT) | AC mains and high-power AC | No DC; core saturates under DC bias |
| Fluxgate | Laboratory-grade precision, DC to kHz | Cost, size, power |
| Magnetoresistive (GMR/TMR) | Compact, sensitive, wide bandwidth | Needs temperature and hysteresis compensation |
| Isolated delta-sigma modulator (AMC130x-class) | Shunt voltage digitized on the high-voltage side; isolated bitstream decoded by a sinc filter in the MCU (DFSDM/SDFM peripherals) | Needs MCU filter hardware; group delay from filter order |

#### Method Comparison

| Method | Accuracy | Bandwidth | Isolation | Cost | Typical Robotics Use |
| --- | --- | --- | --- | --- | --- |
| Shunt + CSA | High (with calibration) | High | None (unless isolated amp) | Low | Servo drives, BLDC controllers |
| Open-loop Hall | Moderate | Tens to hundreds of kHz | Yes | Low-moderate | Mobile robot motor drivers, general monitoring |
| Closed-loop Hall | High | High | Yes | High | Industrial drives, high-power inverters |
| Isolated delta-sigma | High | Filter-dependent | Yes | Moderate | High-voltage drives |
| Digital power monitor | Moderate-high | Low (ms-scale averaging) | None | Low | Battery rails, board-level monitoring |

#### ADC Synchronization with PWM

Inverter switching injects large transients into the shunt signal. Sample only when the signal has settled.

- Use center-aligned PWM and trigger the ADC at the counter valley or peak, the middle of the low-side on-time for leg shunts.
- Allow for dead-time, ringing settle time, and amplifier recovery. Provide a minimum on-time before sampling.
- Sample all phase currents simultaneously (or hardware-triggered together). Sampling skew $\Delta t$ introduces an apparent phase error of:

$$\Delta\phi = \omega_e \cdot \Delta t$$

At 1 kHz electrical frequency and 1 µs skew, $\Delta\phi = 2\pi \cdot 1000 \cdot 10^{-6} \approx 6.3$ mrad.

- Rule of thumb [Inference: common design heuristic, not a standard]: sensor and filter bandwidth should be several times the current-loop bandwidth.

#### Hardware Overcurrent Protection

Firmware loops are too slow for short-circuit events. Route the amplified current signal to a fast comparator (or MCU window comparator) with a programmable threshold that disables the gate driver directly. Typical practice is cycle-by-cycle current limiting or a latched fault. Keep the software overcurrent check as a secondary layer with debounce counters.

#### Firmware Example: Current Channel with Offset Calibration

```c
#include <stdint.h>
#include <stdbool.h>
#include <math.h>

#define ADC_MAX_COUNTS   4095.0f
#define ADC_VREF_V       3.3f
#define R_SHUNT_OHM      0.002f
#define CSA_GAIN_VPV     20.0f
#define CAL_SAMPLES      1024U
#define OC_TRIP_A        35.0f
#define OC_DEBOUNCE      3U

typedef struct {
    float    offset_counts;   /* zero-current ADC code, nominally mid-scale */
    float    amps_per_count;
    float    i_filt_a;
    float    alpha;           /* IIR coefficient */
    uint32_t cal_acc;
    uint16_t cal_n;
    uint8_t  oc_count;
    bool     calibrated;
} CurrentChannel;

void current_init(CurrentChannel *c, float fs_hz, float fc_hz)
{
    const float tau = 1.0f / (2.0f * 3.14159265f * fc_hz);
    const float dt  = 1.0f / fs_hz;
    c->amps_per_count = (ADC_VREF_V / ADC_MAX_COUNTS) / (CSA_GAIN_VPV * R_SHUNT_OHM);
    c->alpha          = dt / (tau + dt);
    c->offset_counts  = ADC_MAX_COUNTS / 2.0f;
    c->i_filt_a = 0.0f;
    c->cal_acc = 0; c->cal_n = 0; c->oc_count = 0;
    c->calibrated = false;
}

/* Call from the ADC ISR while gate drivers are disabled (zero true current). */
void current_calibrate_step(CurrentChannel *c, uint16_t raw)
{
    if (c->calibrated) return;
    c->cal_acc += raw;
    if (++c->cal_n >= CAL_SAMPLES) {
        c->offset_counts = (float)c->cal_acc / (float)CAL_SAMPLES;
        c->calibrated = true;
    }
}

/* Call from the PWM-synchronized ADC ISR. Returns true on overcurrent trip. */
bool current_update(CurrentChannel *c, uint16_t raw, float *i_inst_a)
{
    const float i = ((float)raw - c->offset_counts) * c->amps_per_count;
    *i_inst_a = i;
    c->i_filt_a += c->alpha * (i - c->i_filt_a);   /* first-order IIR */

    if (fabsf(i) > OC_TRIP_A) {
        if (++c->oc_count >= OC_DEBOUNCE) return true;
    } else {
        c->oc_count = 0;
    }
    return false;
}
```

The unfiltered instantaneous value feeds the current loop and the protection check. The filtered value suits telemetry and thermal models.

#### Digital Power Monitor Example (INA226-Class over I²C)

```python
import time
from smbus2 import SMBus

ADDR           = 0x40
REG_CONFIG     = 0x00
REG_SHUNT_V    = 0x01   # LSB = 2.5 uV, signed
REG_BUS_V      = 0x02   # LSB = 1.25 mV
REG_POWER      = 0x03   # LSB = 25 * current_lsb
REG_CURRENT    = 0x04   # LSB = current_lsb, signed
REG_CALIBRATION= 0x05

R_SHUNT     = 0.002      # ohms
CURRENT_LSB = 0.001      # amps per count (chosen: >= Imax / 2^15)

def write16(bus, reg, val):
    bus.write_i2c_block_data(ADDR, reg, [(val >> 8) & 0xFF, val & 0xFF])

def read16(bus, reg):
    d = bus.read_i2c_block_data(ADDR, reg, 2)
    return (d[0] << 8) | d[1]

def signed16(v):
    return v - 65536 if v & 0x8000 else v

with SMBus(1) as bus:
    # 0x4527: AVG=16 samples, VBUSCT=1.1 ms, VSHCT=1.1 ms, continuous shunt+bus
    write16(bus, REG_CONFIG, 0x4527)
    cal = int(round(0.00512 / (CURRENT_LSB * R_SHUNT)))   # = 2560 for these values
    write16(bus, REG_CALIBRATION, cal)

    while True:
        vbus = read16(bus, REG_BUS_V) * 1.25e-3
        curr = signed16(read16(bus, REG_CURRENT)) * CURRENT_LSB
        pwr  = read16(bus, REG_POWER) * 25 * CURRENT_LSB
        print(f"{vbus:6.2f} V  {curr:7.3f} A  {pwr:7.2f} W")
        time.sleep(0.1)
```

With a 1 mA current LSB, the full-scale current register range is about ±32.8 A. The ±81.92 mV shunt-voltage input range on a 2 mΩ shunt corresponds to about ±41 A, so the current register is the tighter limit here.

### Part 2: Voltage Sensing

#### Resistive Divider

The simplest DC voltage sensor scales a high voltage into the ADC range:

$$V_{out} = V_{in} \cdot \frac{R_2}{R_1 + R_2}$$

The Thevenin source impedance seen by the ADC is $R_1 \parallel R_2$. A SAR ADC's sample-and-hold capacitor must charge through this impedance within the acquisition time. High source impedance causes settling error, so either:

- keep the divider low impedance (costing standing current and power), or
- place a capacitor (typically 10-100 nF) at the ADC node as a charge reservoir, or
- buffer the divider with an op-amp.

**Example**

Scale a 48 V nominal battery bus (peak 60 V) to a 3.3 V, 12-bit ADC using R1 = 180 kΩ and R2 = 10 kΩ:

$$k = \frac{R_2}{R_1+R_2} = \frac{10}{190} = 0.05263$$



$$V_{ADC}(60\ \text{V}) = 60 \cdot 0.05263 = 3.158\ \text{V} \quad (95.7\%\ \text{of full scale})$$



$$I_{div} = \frac{60}{190\ \text{k}\Omega} = 316\ \mu\text{A},\qquad P_{R1} = I_{div}^2 R_1 \approx 18\ \text{mW}$$



$$R_{th} = R_1 \parallel R_2 = 9.47\ \text{k}\Omega$$



$$\text{Bus resolution} = \frac{0.806\ \text{mV}}{0.05263} \approx 15.3\ \text{mV per count}$$

**Output**

- The divider keeps the ADC input under 3.3 V with 4% headroom at 60 V.
- A 100 nF capacitor at the ADC pin plus the 9.47 kΩ source impedance forms a low-pass filter with corner $f_c = 1/(2\pi \cdot 9470 \cdot 100\text{ nF}) \approx 168$ Hz, adequate for bus monitoring but too slow for fast transient capture. Choose the capacitor to match the required bandwidth.
- Resistor tolerance sets gain error. With 0.1% resistors, the ratio error can approach roughly 0.2% worst case.

#### Divider Design Rules

| Concern | Guidance |
| --- | --- |
| Resistor voltage rating | Per-resistor voltage and power limits; split R1 into a series chain for high bus voltages |
| Leakage and bias current | The ADC pin leakage and amplifier bias current create offset across high-impedance dividers |
| Input protection | Clamp diodes or a TVS plus a series resistor at the ADC node to survive transients and miswiring |
| Temperature coefficient | Match TCR across R1 and R2 so the ratio tracks even if absolute values drift |
| Creepage/clearance | High-voltage nets need spacing per applicable standards (for example IEC 60664-1, IEC 61800-5-1); consult the relevant standard for the exact distances |

#### Isolated Voltage Sensing

When the measured bus is not safely referenced to the logic ground, use isolation.

| Method | Principle | Notes |
| --- | --- | --- |
| Isolated delta-sigma/isolation amplifier | Divider output (for example ±250 mV) is digitized or amplified across a capacitive or magnetic barrier | Common in drives; reinforced-isolation variants available |
| Optocoupler amplifier | LED/photodiode pair with feedback | Older approach; ageing and temperature effects |
| Differential amplifier | Resistor-network difference amplifier referenced to local ground | Not isolating; suits non-hazardous levels or level shifting |

Isolated parts specify common-mode transient immunity (CMTI) in kV/µs. Select parts that exceed the inverter's dV/dt, and check the rated working voltage and isolation class.

#### Battery and Cell-Level Voltage Monitoring

A series battery stack cannot be measured with a single ground-referenced ADC because each cell sits at a different potential. Dedicated battery-monitor ICs (BQ769xx-class, LTC681x-class) contain level-shifting multiplexers and high-accuracy ADCs. Typical goals are millivolt-level accuracy per cell, simultaneous sampling, and balancing control. Daisy-chain interfaces (isoSPI or similar) connect multiple devices in large packs.

Voltage and current together feed SoC estimation. Coulomb counting integrates current:

$$\text{SoC}(t) = \text{SoC}(0) - \frac{1}{Q_{nom}} \int_0^t \eta\, I(\tau)\, d\tau$$

A constant 10 mA current-sensing offset integrates to 0.01 A × 24 h = 0.24 Ah of error per day. This is why long-duration SoC estimates need offset calibration and periodic correction from open-circuit voltage.

#### Other Voltage-Sensing Roles in Robotics

| Role | Description |
| --- | --- |
| DC-bus overvoltage | Detect regenerative energy pumping up the bus; trigger a brake chopper |
| Undervoltage lockout / brownout | Comparator or supervisor IC holds the system in reset below a threshold |
| Phase-voltage / back-EMF sensing | Divider and filter on motor terminals for sensorless commutation |
| Power-rail monitoring | Verify logic and sensor supplies before enabling actuators |

#### Calibration

Use a two-point linear calibration:

$$V_{true} = G_{cal}\,(\text{raw} - \text{offset})\,\cdot\,k_{nominal}$$

Measure the real gain with a precision reference at two known input voltages, then store coefficients in non-volatile memory with a checksum.

#### Firmware Example: Bus Voltage Scaling and NTC Conversion

```c
#include <stdint.h>
#include <math.h>

#define ADC_MAX   4095.0f
#define VREF_V    3.3f
#define DIV_R1    180000.0f
#define DIV_R2    10000.0f

float bus_voltage_v(uint16_t raw, float gain_cal, float offset_v)
{
    const float v_adc = ((float)raw / ADC_MAX) * VREF_V;
    return (v_adc * (DIV_R1 + DIV_R2) / DIV_R2) * gain_cal + offset_v;
}

/* NTC to ground, fixed pull-up to the ADC reference (ratiometric) */
#define NTC_R0     10000.0f
#define NTC_T0_K   298.15f
#define NTC_BETA   3950.0f
#define NTC_RPU    10000.0f

typedef enum { TEMP_OK = 0, TEMP_SHORT, TEMP_OPEN } TempStatus;

TempStatus ntc_temp_c(uint16_t raw, float *t_c)
{
    if (raw < 20u)   return TEMP_SHORT;   /* sensor or wiring shorted to ground */
    if (raw > 4075u) return TEMP_OPEN;    /* sensor open or disconnected */

    const float r_ntc = NTC_RPU * (float)raw / (ADC_MAX - (float)raw);
    const float inv_t = (1.0f / NTC_T0_K) + logf(r_ntc / NTC_R0) / NTC_BETA;
    *t_c = (1.0f / inv_t) - 273.15f;
    return TEMP_OK;
}
```

Because the NTC divider shares the ADC reference, reference variation cancels in the ratio. This ratiometric arrangement is preferred over absolute-voltage measurement.

### Part 3: Temperature Sensing

#### Sensor Families

| Sensor | Principle | Sensitivity | Range (typical) | Strengths | Weaknesses |
| --- | --- | --- | --- | --- | --- |
| NTC thermistor | Resistance falls with temperature | about −4.4%/°C at 25 °C for β = 3950 | −40 to +150 °C (types vary) | High sensitivity, low cost, small | Strongly nonlinear, self-heating, tolerance and β spread |
| PTC thermistor/silistor | Resistance rises | Varies | Limited | Switching protection, overtemperature trip | Non-uniform curves |
| RTD (Pt100/Pt1000) | Platinum resistance rises | about 0.385 Ω/°C (Pt100), 3.85 Ω/°C (Pt1000) | −200 to +850 °C (class dependent) | Accuracy, stability, interchangeability | Cost, low signal, lead resistance, slow response |
| Thermocouple | Seebeck voltage between dissimilar metals | about 41 µV/°C (type K near room temperature) | Up to well over 1000 °C | Wide range, rugged, fast | Needs cold-junction compensation, microvolt signals, noise pickup |
| Silicon IC (analog) | Bandgap or PTAT voltage | LM35: 10 mV/°C; TMP36: 10 mV/°C with 500 mV offset at 0 °C | About −40 to +125 °C | Linear, easy | Limited range, moderate accuracy |
| Silicon IC (digital) | On-chip sensor plus ADC | TMP117-class: 16-bit, 0.0078125 °C LSB, ±0.1 °C accuracy over a limited range | About −55 to +150 °C | Calibrated, digital bus | Needs bus routing, limited hot-spot access |
| DS18B20-class | 1-Wire digital | 9-12 bit | −55 to +125 °C | Multi-drop on one wire, parasitic power | Conversion time up to about 750 ms at 12-bit |
| IR thermopile (MLX90614-class, arrays) | Non-contact infrared radiation | Varies | Wide | Non-contact, array thermal imaging | Emissivity dependence, field of view |
| On-die/integrated | MCU, MOSFET driver, motor driver diode sensor | Varies | Junction | No extra part, direct junction proxy | Coarser accuracy, calibration needed |

#### NTC Thermistor Mathematics

Beta (two-point) model:

$$R(T) = R_0 \exp\!\left[\beta\left(\frac{1}{T} - \frac{1}{T_0}\right)\right] \quad\Rightarrow\quad T = \frac{1}{\dfrac{1}{T_0} + \dfrac{1}{\beta}\ln\dfrac{R}{R_0}}$$

with temperatures in kelvin. The fractional sensitivity is:

$$\alpha = \frac{1}{R}\frac{dR}{dT} = -\frac{\beta}{T^2}$$

At 25 °C and β = 3950: $\alpha = -3950/298.15^2 \approx -4.4\%/\text{K}$.

Steinhart-Hart (three-point, more accurate over wide ranges):

$$\frac{1}{T} = A + B\ln R + C(\ln R)^3$$

The beta model is adequate near the reference temperature, and its error grows away from $T_0$. Use Steinhart-Hart or a datasheet lookup table with interpolation for wide-range or high-accuracy work.

#### NTC Divider Design

**Example**

A 10 kΩ NTC (β = 3950) is paired with a 10 kΩ pull-up to 3.3 V, and the NTC is on the ground side. Evaluate at 50 °C (323.15 K):

$$R_{NTC} = 10\text{k}\cdot\exp\!\left[3950\left(\frac{1}{323.15}-\frac{1}{298.15}\right)\right] = 10\text{k}\cdot e^{-1.025} \approx 3.59\ \text{k}\Omega$$



$$V_{ADC} = 3.3\cdot\frac{3.59}{10+3.59} \approx 0.872\ \text{V} \Rightarrow \text{code} \approx 1082\ (12\text{-bit})$$

At 25 °C the divider sensitivity is:

$$\frac{dV}{dT} = V_{cc}\frac{R_p}{(R_p+R)^2}\cdot\frac{dR}{dT} = 3.3\cdot\frac{10\text{k}}{(20\text{k})^2}\cdot(-444\ \Omega/\text{K}) \approx -36.7\ \text{mV/K}$$

**Output**

- At 50 °C the ADC reads about 0.872 V (code about 1082).
- Sensitivity at 25 °C is about −36.7 mV/K, so one 12-bit count (0.806 mV) corresponds to about 0.02 °C of quantization, ignoring noise and sensor tolerance.
- Choose the pull-up near the NTC resistance at the temperature of greatest interest to maximize sensitivity there.

**Self-heating:** The NTC dissipates $P = I^2 R$. At 25 °C with 3.3 V across 20 kΩ, $I = 165\ \mu\text{A}$ and $P \approx 0.27$ mW. With a typical dissipation constant of 1-2 mW/°C in still air (varies by part and mounting), self-heating adds roughly 0.1-0.3 °C:

$$\Delta T_{self} = \frac{P}{\delta}$$

Reduce it with a larger pull-up, lower excitation voltage, or pulsed excitation.

#### Python: Fitting Steinhart-Hart Coefficients

```python
import numpy as np

def fit_steinhart_hart(points):
    """points: iterable of three (temp_c, resistance_ohm) pairs from the datasheet."""
    M, y = [], []
    for t_c, r in points:
        L = np.log(r)
        M.append([1.0, L, L**3])
        y.append(1.0 / (t_c + 273.15))
    return np.linalg.solve(np.array(M), np.array(y))   # A, B, C

def sh_temp_c(r_ohm, A, B, C):
    L = np.log(r_ohm)
    return 1.0 / (A + B * L + C * L**3) - 273.15

# Demonstration data synthesized from a beta model (replace with datasheet points).
def beta_r(t_c, r0=10_000.0, beta=3950.0, t0_k=298.15):
    return r0 * np.exp(beta * (1.0 / (t_c + 273.15) - 1.0 / t0_k))

pts = [(0.0, beta_r(0.0)), (25.0, beta_r(25.0)), (100.0, beta_r(100.0))]
A, B, C = fit_steinhart_hart(pts)
print(A, B, C)                  # magnitudes typical of 10 kOhm NTCs: A ~1e-3, B ~2e-4, C ~1e-7
print(sh_temp_c(3588.0, A, B, C))   # about 50 C
```

Use three well-spaced datasheet points that bracket the operating range, such as the cold, nominal, and hot ends.

#### RTD Measurement

The Callendar-Van Dusen equation for $T \ge 0\ °\text{C}$:

$$R(T) = R_0\left(1 + AT + BT^2\right),\quad A = 3.9083\times10^{-3},\ B = -5.775\times10^{-7}$$

Inverting the quadratic:

$$T = \frac{-A + \sqrt{A^2 - 4B\left(1 - R/R_0\right)}}{2B}$$

Below 0 °C, an additional $C(T-100)T^3$ term (with $C = -4.183\times10^{-12}$) applies to the standard curve.

| Wiring | Lead-Resistance Handling |
| --- | --- |
| 2-wire | Lead resistance adds directly. A 0.5 Ω total lead resistance on a Pt100 causes about 0.5/0.385 ≈ 1.3 °C error |
| 3-wire | Compensates under the assumption of matched leads, widely used in industrial settings |
| 4-wire | Separate force and sense pairs eliminate lead error; best accuracy |

Use a stable excitation current (often about 1 mA, or less for small-element parts) or a ratiometric measurement against a precision reference resistor. Self-heating at 1 mA on 100 Ω is $I^2R = 100\ \mu\text{W}$. RTD-to-digital converters (MAX31865-class) handle excitation, reference, and 2/3/4-wire configurations, delivering 15-bit results over SPI.

#### Thermocouple Measurement

The Seebeck effect produces a voltage proportional to the temperature difference between the measurement (hot) junction and the reference (cold) junction:

$$V_{TC} = S_{AB}\,(T_{hot} - T_{cj})$$

The cold-junction temperature must be measured (typically with an IC or thermistor at the connector) and compensated. In practice, add the thermocouple EMF corresponding to $T_{cj}$ to the measured voltage, then convert using the standard polynomial tables for the thermocouple type:

$$E(T_{hot}) = V_{measured} + E(T_{cj})$$

A linear shortcut ($T_{hot} \approx T_{cj} + V/S$) is only valid over narrow ranges. Thermocouple-to-digital converters (MAX31855: 14-bit, 0.25 °C steps; MAX31856: 19-bit, 0.0078125 °C steps) integrate cold-junction compensation and linearization for specific types. Key practices:

- Use shielded or twisted thermocouple wire, and keep it away from switching conductors.
- Use thermocouple-grade extension wire and connectors to avoid introducing additional junctions.
- Add open-circuit detection (most dedicated converters report it).

#### Silicon and Digital Sensors

Analog IC sensors (LM35, TMP36) are ratiometric to supply and trivial to use. Digital sensors (TMP117, DS18B20, and similar) are pre-calibrated and avoid analog routing problems, but they require a bus and are limited to the package location. Consider bus capacitance, address conflicts, polling rate, and conversion time. Alert/threshold outputs on many digital sensors enable hardware interrupts on overtemperature.

#### Thermal Placement and Dynamics

The sensor measures its own temperature, not the temperature of the target.

- Thermal resistance between the sensor and the target (junction to case to heatsink to sensor) creates a lag and a steady-state offset under load.
- Place sensors close to the heat source, thermally coupled with paste or pad, and thermally isolated from unrelated heat.
- The sensor's thermal time constant (small bead NTC: seconds; potted probe: tens of seconds) must be shorter than the dynamics of the event being protected against.
- On a MOSFET or IGBT module, the junction can heat in milliseconds while a board-mounted sensor responds in seconds. Protect fast transients with current limits and I²t models, and use temperature for slow thermal limits. On-die sensors (module NTC, driver diode sensor) track faster than board sensors.

#### Motor Winding Temperature Estimation

Copper resistance rises with temperature:

$$R_{hot} = R_{cold}\left[1 + \alpha_{Cu}(T_{hot} - T_{cold})\right],\quad \alpha_{Cu} \approx 0.0039\ \text{to}\ 0.0040\ /^\circ\text{C}$$

**Example**

Winding resistance measured at 0.200 Ω at 25 °C rises to 0.240 Ω in operation (using $\alpha = 0.00393$):

$$\Delta T = \frac{0.240/0.200 - 1}{0.00393} = \frac{0.2}{0.00393} \approx 50.9\ ^\circ\text{C} \Rightarrow T_{hot} \approx 75.9\ ^\circ\text{C}$$

In practice, resistance is estimated from the ratio $V/I$ measured by the drive (often with a small injected DC component), or derived from a model.

A lumped single-node thermal model supports sensorless estimation and prediction:

$$C_{th}\frac{dT}{dt} = P_{loss} - \frac{T - T_{amb}}{R_{th}},\qquad P_{loss} \approx I^2 R(T) + P_{iron}$$

Steady-state rise is $\Delta T = P_{loss} R_{th}$, and the time constant is $\tau = R_{th}C_{th}$. With $R_{th} = 2\ \text{K/W}$ and $C_{th} = 150\ \text{J/K}$, $\tau = 300$ s, and a 40 W loss gives an 80 K rise (illustrative values). Discretized update:

```python
def thermal_step(T, p_loss_w, t_amb, r_th, c_th, dt):
    """Single-node lumped thermal model, explicit Euler. Keep dt << r_th * c_th."""
    return T + (dt / c_th) * (p_loss_w - (T - t_amb) / r_th)
```

Model parameters (R_th, C_th) must be identified experimentally for each machine and mounting. Treat model-based estimates as a complement to measured temperatures, not a replacement, unless validated across operating conditions.

An I²t overload accumulator is a common simpler protection:

$$E[k+1] = \max\!\left(0,\ E[k] + \left(I^2 - I_{rated}^2\right)\Delta t\right),\quad \text{trip when } E > E_{limit}$$

#### Thermal Management Firmware: Derating with Hysteresis

```c
#include <stdbool.h>

typedef enum { THERM_NORMAL, THERM_DERATING, THERM_SHUTDOWN } ThermState;

typedef struct {
    float t_derate_start_c;   /* begin reducing current limit */
    float t_derate_end_c;     /* minimum current scale reached here */
    float t_shutdown_c;       /* latch off at or above */
    float t_resume_c;         /* must cool below this to leave shutdown */
    float min_scale;          /* floor during derating, e.g. 0.2 */
    ThermState state;
} ThermalMgr;

/* Returns a multiplier (0..1) to apply to the current limit. */
float thermal_scale(ThermalMgr *m, float t_c)
{
    if (t_c >= m->t_shutdown_c) { m->state = THERM_SHUTDOWN; return 0.0f; }

    if (m->state == THERM_SHUTDOWN) {
        if (t_c > m->t_resume_c) return 0.0f;     /* hysteresis: stay off */
        m->state = THERM_NORMAL;
    }

    if (t_c <= m->t_derate_start_c) { m->state = THERM_NORMAL; return 1.0f; }

    m->state = THERM_DERATING;
    float s = (m->t_derate_end_c - t_c) / (m->t_derate_end_c - m->t_derate_start_c);
    if (s < m->min_scale) s = m->min_scale;
    if (s > 1.0f)         s = 1.0f;
    return s;
}
```

Example thresholds: derate from 85 °C, floor at 105 °C, shutdown at 110 °C, resume at 90 °C. Real values come from component absolute-maximum ratings and manufacturer derating curves.

### Part 4: Signal Conditioning and Digitization

#### ADC Fundamentals

$$\text{LSB} = \frac{V_{ref}}{2^N},\qquad \text{SNR}_{ideal} = 6.02N + 1.76\ \text{dB}$$

Effective resolution (ENOB) is lower than nominal bits because of noise, reference quality, and layout.

| ADC Type | Strengths | Typical Use |
| --- | --- | --- |
| SAR | Fast, simple multiplexing, low latency | Motor-control current loops, supervisory channels |
| Delta-sigma | High resolution, built-in filtering, strong noise rejection | Temperature (RTD/thermocouple), precision DC, isolated shunt modulators |
| Simultaneous-sampling SAR | Matched sampling instant across channels | Three-phase current sensing |

#### Anti-Aliasing and Filtering

An RC low-pass at the ADC input has cutoff $f_c = 1/(2\pi RC)$. Place it above the signal bandwidth but well below half the sampling rate, accounting for the group delay it adds in the control loop. Combine with oversampling and digital filtering for slow channels such as temperature. A first-order IIR filter in firmware:

$$y[n] = y[n-1] + \alpha\,(x[n] - y[n-1]),\qquad \alpha = \frac{\Delta t}{\tau + \Delta t},\ \tau = \frac{1}{2\pi f_c}$$

#### Reference and Ratiometric Design

Use a stable reference, or make the measurement ratiometric so that reference error cancels, as with NTC dividers and Hall sensors that scale with supply. Do not mix a ratiometric sensor with an absolute-reference ADC unless the reference variation is acceptable.

#### Layout and Noise Practices

- Route sense pairs as tightly coupled differential traces from the shunt Kelvin pads to the amplifier, away from switching nodes.
- Keep analog ground quiet. Connect analog and power grounds at a controlled point, and keep high-current return paths out of the sensing ground.
- Place filter capacitors at the amplifier and ADC pins, not far from them.
- Shield or twist cables for remote temperature sensors, and ground shields at one end as appropriate.
- Specify CMTI and creepage for isolated parts, and keep isolation barriers clear of copper.

#### Error Budget

Combine independent error sources by root-sum-square (RSS) for a statistical estimate, or sum them for worst case.

| Error Source (illustrative current channel) | Contribution |
| --- | --- |
| Shunt tolerance | 0.50% |
| Shunt drift (50 ppm/°C × 60 K) | 0.30% |
| CSA gain error | 0.20% |
| Offset (after calibration) | 0.05% of FS |
| ADC gain/INL | 0.10% |
| Reference | 0.10% |

$$\varepsilon_{RSS} = \sqrt{0.5^2 + 0.3^2 + 0.2^2 + 0.05^2 + 0.1^2 + 0.1^2} \approx 0.63\%$$

Firmware gain calibration removes most of the shunt tolerance term. Temperature compensation reduces the drift term.

#### Calibration Strategy

1. **Offset:** Average many samples with zero input (drives disabled), at startup and optionally periodically.
2. **Gain:** Apply a known reference (precision current source, reference voltage, ice-point or reference thermometer) and compute the correction factor.
3. **Temperature compensation:** Characterize drift across temperature and apply a lookup table or polynomial.
4. **Persistence:** Store coefficients with a CRC and version, and validate at boot.

### Part 5: System Architecture and Safety

#### Multi-Rate Architecture

```mermaid
flowchart LR
    subgraph SENS["Transducers"]
        I["Current: shunt / Hall"]
        V["Voltage: divider / isolated amp"]
        T["Temperature: NTC / RTD / TC / IC"]
    end
    subgraph COND["Conditioning"]
        CSA["Current-sense amp + filter"]
        DIV["Buffer + RC filter"]
        EXC["Excitation + bridge / divider"]
    end
    subgraph FAST["Hardware protection path"]
        CMP["Fast comparator / window"]
        GD["Gate driver disable"]
    end
    subgraph DIGI["Digital domain"]
        ADC["ADC (PWM-synchronized)"]
        FIL["Calibration + digital filter"]
        CTRL["Current loop / FOC"]
        MON["Voltage and thermal supervision"]
        SAFE["Fault manager + derating"]
    end
    BUS["CAN / EtherCAT / UART to supervisory controller"]
    I --> CSA --> ADC
    CSA --> CMP --> GD
    V --> DIV --> ADC
    T --> EXC --> ADC
    ADC --> FIL --> CTRL
    FIL --> MON --> SAFE
    SAFE --> CTRL
    SAFE --> GD
    SAFE --> BUS
```

#### Typical Rates and Requirements

| Quantity | Typical Sampling Rate | Latency Need | Notes |
| --- | --- | --- | --- |
| Phase current (control) | 10-40 kHz, PWM-synchronized | Microseconds | Simultaneous sampling; minimal filter delay |
| Overcurrent trip | Analog/comparator, continuous | Under a few µs | Hardware path independent of firmware |
| DC-bus voltage | 1-10 kHz | Sub-millisecond to milliseconds | Needed for FOC modulation compensation and overvoltage trips |
| Cell voltages | 10-1000 Hz | Tens of ms | Dedicated monitor IC |
| Winding/heatsink temperature | 1-100 Hz | Seconds | Heavy filtering; slow thermal dynamics |
| Junction temperature (on-die) | 100-1000 Hz | Tens of ms | Faster than board sensors |

#### Plausibility and Fault Detection

| Check | Method | Detects |
| --- | --- | --- |
| Phase current sum | $|i_a + i_b + i_c| >$ threshold | Sensor failure, offset drift, ground fault (isolated-neutral systems) |
| Range check | ADC code near rail | Open/short sensor wiring, saturation |
| Rate-of-change limit | $|dT/dt|$ bound | Thermal sensor disconnection, stuck values |
| Cross-sensor comparison | Board NTC vs on-die sensor; model vs measurement | Drift, sensor misplacement |
| Stuck-at / noise floor | Variance check over a window | Frozen sensor, ADC fault |
| Energy balance | $V \cdot I$ vs mechanical + loss estimate | Calibration errors, gross sensor faults |
| Reference monitoring | Measure internal bandgap | Reference drift affecting all channels |

For safety-related functions, relevant standards include IEC 61508 (generic functional safety), ISO 13849 and IEC 62061 (machinery), IEC 61800-5-2 (safety of adjustable-speed drives), ISO 10218 (industrial robots), and ISO 26262 (automotive). Sensor diagnostic coverage, redundancy, and proof-test intervals depend on the target safety integrity level, so consult the applicable standard and a qualified assessor.

#### Troubleshooting Guide

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Current reading has torque-ripple at the PWM or electrical frequency | Sampling during switching ringing; gain mismatch between phases; offset error | Retime ADC trigger; add blanking; recalibrate per-phase offset and gain |
| Phase current offset drifts with temperature | Amplifier offset drift, reference drift | Periodic zero-current recalibration; better reference |
| Spurious overcurrent trips | Comparator threshold near noise floor; dV/dt coupling; ground bounce | Add filtering and blanking time; improve layout; add debounce |
| Bus voltage reading noisy | High-impedance divider without ADC reservoir capacitor | Add capacitor or buffer; lower divider impedance |
| NTC reads high or low consistently | Wrong β or R0, pull-up tolerance, ADC reference mismatch | Verify parameters; use ratiometric reference; calibrate at known temperature |
| Thermocouple reads erratic | Noise pickup, missing cold-junction compensation, ground loops | Shielded twisted pair; converter with CJC; isolate the thermocouple input |
| Temperature lags real hot-spot | Poor thermal coupling or location | Move sensor closer; improve thermal path; use model-based prediction for fast transients |
| Battery SoC drifts | Current-sense offset integrating over time | Calibrate offset; correct with resting OCV |

**Key Points**

- Match the sensor to the quantity, range, bandwidth, isolation need, and cost. Shunt plus CSA dominates cost-sensitive drives, Hall and isolated delta-sigma suit isolation requirements, and temperature sensor choice is driven by range and accuracy.
- Synchronize current sampling with the PWM waveform, and sample phases simultaneously.
- Combine a hardware overcurrent path with software supervision. Neither alone is adequate.
- Use ratiometric measurement where possible, calibrate offset and gain, and budget errors including drift and self-heating.
- Build in plausibility checks for every measurement, since an undetected sensor fault becomes a control or safety fault.

**Conclusion**

Current, voltage, and temperature sensing form the electrical and thermal perception layer of a robotic power system. Effective designs treat each measurement as a chain whose accuracy is set by its weakest link, from transducer physics and conditioning through timing, calibration, and fault diagnostics. Layering fast hardware protection under slower, smarter firmware supervision yields systems that are both high-performing and safe.

**Related Topics**

- Motor control feedback: encoders, resolvers, and Hall commutation sensors
- Field-oriented control and current-loop tuning
- Battery management systems: cell balancing, SoC and SoH estimation
- Gate-driver design, desaturation detection, and short-circuit protection
- Delta-sigma modulation and sinc filter design
- ADC front-end design: driver amplifiers, reference buffers, and anti-alias filters
- Sensor fusion and Kalman filtering for state estimation
- Functional safety for sensors: diagnostic coverage and redundancy architectures
- Industrial fieldbus and sensor networks: CAN, EtherCAT, IO-Link
- EMC and PCB layout for mixed-signal power electronics
- Predictive maintenance using current and thermal signatures