## Thermal Sensing, Thermistors, Thermocouples and PID Tuning


### Overview

Temperature is the most safety-critical and quality-critical variable in a material extrusion (FFF/FDM) printer. The hotend must hold the melt at a setpoint within a few degrees to control viscosity and bead consistency, and the heated bed (and optionally a heated chamber) must maintain adhesion and limit warping. Each heated element is controlled by a **closed feedback loop**:

1. A **sensor** converts temperature into an electrical signal.
2. An **analog front end** (voltage divider, amplifier, or dedicated converter) and an **ADC** digitize that signal.
3. Firmware converts the reading into a temperature estimate.
4. A **controller** (most commonly PID or bang-bang) computes heater power from the error between setpoint and measurement.
5. A **power stage** (MOSFET or solid-state relay) switches current to the heater, usually by PWM.
6. **Protection logic** (thermal runaway, min/max temperature, and heater-fault detection) cuts power when behavior is abnormal.

The quality of the loop depends on sensor accuracy and placement, signal conditioning, thermal dynamics of the heated mass, and controller tuning.

**Key Points**

- Thermistors are the dominant printer sensor because they are cheap and sensitive near 25 to 300 °C; thermocouples and platinum RTDs serve higher temperatures or higher accuracy needs but need dedicated electronics.
- A sensor reports its own temperature, not the melt temperature; thermal lag and contact resistance create offset and delay.
- PID tuning is specific to a thermal system and must be repeated whenever heater power, thermal mass, airflow, or insulation changes.
- Thermal runaway protection is a safety function and must remain enabled; fires from unprotected heater faults are a documented hazard.
- Numerical values in this reference are typical or illustrative; actual specifications must be taken from component datasheets, and behavior varies by hardware and firmware.

### Temperature Control Loop

```mermaid
flowchart LR
    A[Setpoint temperature] --> B((Error))
    B --> C[Controller: PID or bang-bang]
    C --> D[PWM output]
    D --> E[Power stage: MOSFET or SSR]
    E --> F[Heater]
    F --> G[Thermal mass: block, bed, chamber]
    G --> H[Temperature sensor]
    H --> I[Signal conditioning and ADC]
    I --> J[Conversion to temperature]
    J --> B
    J --> K[Safety monitor: runaway, min and max limits]
    K -.cut power.-> E
```

### Sensor Technologies

#### Comparison

| Sensor | Principle | Typical Range in Printers | Accuracy | Electronics Needed | Common Use |
| --- | --- | --- | --- | --- | --- |
| NTC thermistor | Resistance decreases with temperature | About 0 to 300 °C (sensor-dependent) | Moderate; depends on tolerance and table | Voltage divider and ADC | Hotends, beds, chambers |
| PTC thermistor | Resistance increases with temperature | Limited use | Moderate | Divider and ADC | Self-regulating heaters and protection |
| Platinum RTD (PT100, PT1000) | Resistance rises nearly linearly with temperature | About -50 to 500 °C or more | High | Precision amplifier or dedicated converter | High-temperature hotends, precision control |
| Thermocouple (type K, others) | Seebeck voltage between dissimilar metals | About 0 to 1000 °C or more | Moderate; cold-junction compensation required | Thermocouple amplifier with ADC | High-temperature hotends, industrial machines |
| Digital sensors (for example, I²C or one-wire ICs) | On-chip sensing with digital output | About -55 to 125 °C | Good in range | Digital bus | Electronics, enclosure, ambient monitoring |
| Infrared sensor | Non-contact radiation measurement | Application-specific | Emissivity-dependent | Specialized | Bed surface or part monitoring |

#### Thermistors

**Principle and Models**

An NTC (negative temperature coefficient) thermistor is a ceramic semiconductor whose resistance falls as temperature rises. A common two-parameter model is the **Beta equation**:

$$R(T) = R_0\,\exp\left[\beta\left(\frac{1}{T} - \frac{1}{T_0}\right)\right]$$

where $T$ and $T_0$ are absolute temperatures (kelvin), $R_0$ is the resistance at the reference temperature $T_0$ (typically 25 °C = 298.15 K), and $\beta$ is a material constant (commonly about 3950 K for printer thermistors, though values vary by part and temperature range). Inverting gives:

$$T = \frac{1}{\dfrac{1}{T_0} + \dfrac{1}{\beta}\ln\dfrac{R}{R_0}}$$

The Beta model is accurate over a narrow temperature range. For higher accuracy over wide ranges, the **Steinhart-Hart equation** is used:

$$\frac{1}{T} = A + B\ln R + C(\ln R)^3$$

with coefficients $A$, $B$, $C$ fitted to calibration data for the specific thermistor. Firmware commonly uses lookup tables or Steinhart-Hart coefficients associated with a named sensor type, and a wrong selection yields incorrect temperatures even though the firmware reports a plausible value.

**Sensitivity**

The temperature coefficient of resistance for the Beta model is:

$$\alpha = \frac{1}{R}\frac{dR}{dT} = -\frac{\beta}{T^2}$$

At 25 °C with $\beta = 3950$ K, $\alpha \approx -3950 / (298.15)^2 \approx -0.044\ \text{K}^{-1}$ (about -4.4 percent per kelvin), but at 250 °C (523 K), $|\alpha| \approx 3950 / 523^2 \approx 0.0144\ \text{K}^{-1}$ (about 1.4 percent per kelvin). Sensitivity falls at high temperature, and the resistance at 250 °C is only a few hundred ohms for a 100 kΩ thermistor, which affects resolution of the divider and ADC.

**Typical Printer Thermistors**

| Type | Notes |
| --- | --- |
| 100 kΩ NTC glass-bead (for example, Semitec 104GT-2 / ATC Semitec 104NT-4-R025H42G) | Common in hotends, with specific firmware table entries; can read to roughly 300 °C depending on construction |
| 100 kΩ epoxy-coated NTC (for example, generic 3950) | Common on beds, lower temperature limit due to epoxy |
| 100 kΩ NTC in a metal cartridge or screw-in housing | Mechanical protection; slower response than a bare bead |
| 10 kΩ NTC variants | Used by some printers and bed sensors |

Epoxy-encapsulated thermistors have limited maximum temperature, and glass-encapsulated types are used for hotends. Using an epoxy thermistor in a hotend can produce drift or failure.

**Pull-Up Divider and ADC Reading**

A thermistor is typically read as the lower leg of a voltage divider with a fixed pull-up resistor $R_p$ to supply voltage $V_{ref}$:

$$V_{adc} = V_{ref}\,\frac{R_t}{R_t + R_p}$$

Solving for the thermistor resistance:

$$R_t = R_p\,\frac{V_{adc}}{V_{ref} - V_{adc}}$$

For a 12-bit ADC with count $N$ (range 0 to 4095):

$$R_t = R_p\,\frac{N}{4095 - N}$$

The pull-up value is chosen close to the thermistor resistance in the operating range of interest to maximize sensitivity there. A 4.7 kΩ pull-up is common on printer boards for 100 kΩ thermistors, which makes ADC resolution coarse at very low temperature (where the thermistor resistance is high) and fine near printing temperatures.

**Resolution Estimate**

The temperature change per ADC count near the operating point is:

$$\frac{dT}{dN} = \frac{dT}{dR_t}\cdot\frac{dR_t}{dN}$$

Because sensitivity falls with temperature and the divider is nonlinear, temperature quantization may be on the order of a fraction of a degree to about a degree at high temperature on low-resolution ADCs. Oversampling and filtering improve effective resolution. Illustrative only.

**Self-Heating and Lead Effects**

Current through the thermistor dissipates $P = I^2 R$, causing self-heating that biases readings. In printer circuits the current is small (microamps to a few hundred microamps), so self-heating is typically negligible. Wire resistance matters little for 100 kΩ sensors but is significant for low-resistance sensors such as PT100.

**Python Conversion Example**

```python
import math

def adc_to_resistance(adc, adc_max=4095, r_pullup=4700.0):
    # Divider with thermistor on the low side
    if adc <= 0 or adc >= adc_max:
        raise ValueError("ADC reading out of range (open or short circuit)")
    return r_pullup * adc / (adc_max - adc)

def beta_to_temp_c(r_ohm, r0=100_000.0, t0_c=25.0, beta=3950.0):
    t0_k = t0_c + 273.15
    inv_t = 1.0 / t0_k + math.log(r_ohm / r0) / beta
    return 1.0 / inv_t - 273.15

adc_reading = 140
r = adc_to_resistance(adc_reading)
print(round(beta_to_temp_c(r), 1))
```

**Output**

The script prints an estimated temperature in degrees Celsius for the sample ADC value. The result depends on the assumed $\beta$ and divider; a vendor table or Steinhart-Hart fit is more accurate than the Beta model across a wide range.

**Fault Detection**

A thermistor circuit fails in characteristic ways, which firmware should detect:

| Fault | Reading Behavior | Firmware Response |
| --- | --- | --- |
| Open circuit (broken wire, loose connector) | ADC reads near the pull-up extreme, temperature appears very low or invalid | Min-temperature error, heater disabled |
| Short circuit | Resistance near zero, temperature appears extremely high | Max-temperature error, heater disabled |
| Detached sensor (loose in block) | Temperature rises slowly or reads low compared with actual | Thermal runaway protection engages if heating behavior is inconsistent |
| Electrical noise | Jitter in readings | Filtering, shielding, better wiring |

A detached thermistor is dangerous: the controller sees little temperature rise and keeps heating at full power. Thermal runaway protection is designed for this case.

#### Platinum RTDs (PT100 and PT1000)

Platinum resistance temperature detectors have a nearly linear, stable, and repeatable relationship between resistance and temperature, described by the **Callendar-Van Dusen equation**. For temperatures above 0 °C:

$$R(T) = R_0\left(1 + A T + B T^2\right)$$

with standard coefficients $A \approx 3.9083\times10^{-3}\ \text{°C}^{-1}$ and $B \approx -5.775\times10^{-7}\ \text{°C}^{-2}$ (IEC 60751), where $R_0$ is 100 Ω for PT100 and 1000 Ω for PT1000. Approximate sensitivity near 0 °C is $0.385\ \Omega/\text{°C}$ for PT100, so the signal is small and requires precision amplification or a dedicated converter chip (for example, a MAX31865-type device). Lead wire resistance corrupts 2-wire measurements, so 3-wire or 4-wire connections are used for accuracy.

| Aspect | Detail |
| --- | --- |
| Advantages | High accuracy, stability, wide range, good repeatability |
| Limitations | Higher cost, needs dedicated electronics, small signal, wiring sensitivity |
| Typical use | High-temperature hotends and chambers, industrial and research printers |

#### Thermocouples

A thermocouple produces a voltage because of the **Seebeck effect** at the junction of two dissimilar metals. The output voltage depends on the temperature difference between the measurement (hot) junction and the reference (cold) junction:

$$V \approx S\,(T_{hot} - T_{cold})$$

where $S$ is the Seebeck coefficient (about $41\ \mu\text{V/°C}$ for type K near room temperature; it varies with temperature). Since the output is only tens of microvolts per degree, the voltage requires a high-gain, low-noise amplifier, and the cold junction temperature must be measured and compensated:

$$T_{hot} = f^{-1}\!\left(V_{meas} + V_{cj}(T_{cold})\right)$$

Dedicated thermocouple amplifier chips (for example, MAX31855 or MAX31856 families) perform cold-junction compensation and linearization, outputting digital readings over SPI.

| Type | Materials | Approximate Range | Notes |
| --- | --- | --- | --- |
| K | Chromel/alumel | about -200 to 1250 °C | Most common, general purpose |
| J | Iron/constantan | about -40 to 750 °C | Lower range |
| N | Nicrosil/nisil | about -200 to 1300 °C | Better stability than K at high temperature |
| T | Copper/constantan | about -200 to 350 °C | Good accuracy at low temperature |
| S, R, B | Platinum/rhodium | Higher temperature | Specialized, expensive |

| Aspect | Detail |
| --- | --- |
| Advantages | Very wide range, robust, fast response when exposed junction, high-temperature capable |
| Limitations | Small signal, noise sensitivity, requires cold-junction compensation, drift with aging, accuracy modest unless calibrated |
| Wiring | Must use thermocouple extension wire and matching connectors to avoid introducing extra junctions; polarity matters |
| Typical use | High-temperature hotends (for example, for PEEK and PEI), heated chambers, industrial equipment |

Ungrounded, grounded, and exposed junction constructions trade response speed against noise immunity and isolation. Electrical noise from heater PWM and stepper drivers can couple into thermocouple wiring, so shielding, twisted pairs, and filtering matter.

### Sensor Placement and Thermal Lag

The sensor measures its own temperature, which differs from the temperature of the melt or the part surface because of finite thermal resistance and heat capacity between the sensor and the point of interest.

| Location | Characteristic |
| --- | --- |
| Embedded in the heater block | Common; reads block temperature, with the melt temperature lower under flow because the melt absorbs heat |
| Threaded or clamped to the block | Contact quality matters; a loose sensor reads low or lags |
| In the nozzle (rare) | Closer to the melt, but difficult to package |
| Under the bed surface | Reads bed heater plate temperature; the print surface is cooler through the plate and build surface |
| Bed surface or part surface (IR) | Closer to the true surface temperature but emissivity-dependent |
| Chamber air | Lag due to air mass; location and airflow influence readings |

A first-order lag model with time constant $\tau_s$ describes sensor response:

$$\tau_s\frac{dT_{meas}}{dt} + T_{meas} = T_{true}$$

A large sensor in poor contact has a large $\tau_s$, which adds phase lag and reduces achievable control bandwidth, often producing oscillations when aggressive gains are used.

**Offset and Calibration**

| Method | Procedure |
| --- | --- |
| Ice-water bath (0 °C) and boiling water (about 100 °C at sea level, pressure-dependent) | Check sensor reading at known fixed points for low-temperature calibration |
| Reference thermometer or calibrated probe | Compare against a trusted instrument at several temperatures |
| Melting point of known materials | Rough check at higher temperatures (for example, specific alloys) |
| Temperature offset in firmware | Apply a constant offset after calibration, understanding that offsets vary with temperature |

Do not calibrate by trusting the printed material behavior alone; a temperature tower reveals differences from nominal but does not isolate sensor error from other causes.

### Control Theory for Heaters

#### Thermal System Model

A heater block or bed can be approximated as a first-order system with dead time:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

where $K$ is the steady-state gain (°C per unit power), $\tau$ is the thermal time constant, and $\theta$ is the transport delay (due to sensor lag, thermal contact, and heater-to-sensor distance). The energy balance for a lumped body:

$$C_{th}\frac{dT}{dt} = P_{in} - \frac{T - T_{amb}}{R_{th}}$$

where $C_{th}$ is heat capacity and $R_{th}$ is thermal resistance to ambient. The time constant is $\tau = R_{th}C_{th}$ and steady-state temperature rise is $\Delta T = P_{in}R_{th}$.

Because the dead time-to-time-constant ratio $\theta/\tau$ controls how hard the system is to regulate, systems with large $\theta/\tau$ (for example, a loose sensor) tolerate less aggressive gains.

#### Controller Types

| Controller | Behavior | Typical Use |
| --- | --- | --- |
| Bang-bang (hysteresis, on-off) | Heater fully on below setpoint minus hysteresis, off above setpoint | Simple beds and chamber heaters; produces oscillation around the setpoint |
| PID | Proportional, integral, and derivative action | Hotends and many beds |
| PID with feedforward | Adds a model-based power term (for example, steady-state power at the target) | Better disturbance response |
| Model predictive control (MPC) | Uses a thermal model to predict and compensate | Available in some firmware; handles fan and flow disturbances |
| Cascade or multi-zone control | Separate loops for different zones | Industrial machines |

**Bang-bang with hysteresis**

$$u = \begin{cases} 1 & T < T_{set} - h \\ 0 & T > T_{set} + h \\ u_{prev} & \text{otherwise}\end{cases}$$

where $h$ is the hysteresis half-width. Smaller $h$ increases switching frequency and relay wear (for mechanical relays), and larger $h$ increases temperature ripple.

#### PID Control

The PID law:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

with $e(t) = T_{set} - T_{meas}$. Parallel and ideal (standard) forms differ in how gains are defined:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int e\,d\tau + T_d\frac{de}{dt}\right], \qquad K_i = \frac{K_p}{T_i},\ \ K_d = K_p T_d$$

Firmware conventions vary (Marlin, Klipper, and Duet differ in whether $K_i$ and $K_d$ are per-second values, in how derivative is computed, and in scaling), so gains from one firmware cannot be used in another without conversion.

| Term | Role | Excessive Value Causes |
| --- | --- | --- |
| Proportional $K_p$ | Responds to present error | Oscillation, overshoot |
| Integral $K_i$ | Removes steady-state error, compensates for constant heat loss | Overshoot, windup, slow oscillation |
| Derivative $K_d$ | Damps rapid changes, anticipates trends | Noise amplification, jitter |

**Discrete Implementation**

```python
class HeaterPID:
    def __init__(self, kp, ki, kd, dt, umin=0.0, umax=1.0, tau_d=0.5):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.dt = dt
        self.umin, self.umax = umin, umax
        self.integral = 0.0
        self.prev_meas = None
        self.d_filt = 0.0
        self.alpha = dt / (tau_d + dt)   # derivative low-pass factor

    def update(self, setpoint, meas):
        error = setpoint - meas
        # derivative on measurement avoids kick on setpoint change
        if self.prev_meas is None:
            self.prev_meas = meas
        d_raw = -(meas - self.prev_meas) / self.dt
        self.d_filt += self.alpha * (d_raw - self.d_filt)
        self.prev_meas = meas

        p = self.kp * error
        d = self.kd * self.d_filt

        # conditional integration (anti-windup)
        i_candidate = self.integral + self.ki * error * self.dt
        u_unsat = p + i_candidate + d
        u = min(max(u_unsat, self.umin), self.umax)
        if u == u_unsat or (u_unsat > self.umax and error < 0) or (u_unsat < self.umin and error > 0):
            self.integral = i_candidate
        return u
```

Practical details embedded in the implementation:

- **Derivative on measurement** avoids a large derivative spike when the setpoint changes.
- **Derivative filtering** limits noise amplification.
- **Anti-windup** prevents the integral term from accumulating while the output is saturated, which otherwise causes large overshoot after heat-up.
- **Output clamping** limits duty cycle to the feasible range.

#### PWM and Power Stage Considerations

| Consideration | Detail |
| --- | --- |
| Duty cycle resolution | Low resolution limits fine control; software PWM at low frequency creates temperature ripple |
| PWM frequency | Slow PWM (a few Hz) suits thermally slow loads; faster frequencies reduce ripple but add switching loss in MOSFETs |
| Mains-powered beds | Often use solid-state relays with zero-cross switching and slow PWM (for example, on the order of seconds) to limit electromagnetic interference and relay wear |
| Heater voltage | 24 V cartridges deliver more power for a given current than 12 V cartridges, improving heat-up speed |
| MOSFET and wiring ratings | Connector and wire heating can fail at high current, so check ratings; this is a known failure mode on bed heater connectors |

### PID Tuning

#### Why Tuning Is Needed

PID gains depend on the plant's gain, time constant, and delay, all of which change with heater power, block mass, fan speed, insulation, filament flow, ambient temperature, and target temperature. A hotend with a silicone sock, a different part cooling fan setting, or a different cartridge has different dynamics, so untuned or stale gains produce overshoot, sustained oscillation, or sluggish response.

#### Relay Auto-Tuning (Åström-Hägglund)

Most firmware auto-tune routines (Marlin `M303`, Klipper `PID_CALIBRATE`) use a relay method:

1. Apply full power until the temperature crosses the target, then switch off.
2. Switch on again when the temperature crosses below the target.
3. Repeat for several cycles, measuring oscillation amplitude $a$ and period $T_u$.
4. Estimate the ultimate gain from the relay amplitude $d$ (half the relay output swing) and the temperature oscillation amplitude $a$:

$$K_u = \frac{4d}{\pi a}$$

5. Compute PID gains from $K_u$ and $T_u$ using a tuning rule.

**Ziegler-Nichols Closed-Loop Rules (Classic PID)**

$$K_p = 0.6\,K_u, \qquad T_i = 0.5\,T_u, \qquad T_d = 0.125\,T_u$$

Equivalent parallel gains:

$$K_i = \frac{K_p}{T_i}, \qquad K_d = K_p\,T_d$$

Classic Ziegler-Nichols tuning is aggressive and often produces overshoot, so variants such as Tyreus-Luyben, "some overshoot," or "no overshoot" rules use more conservative factors. Firmware selects its own rule, so the resulting gains reflect that choice.

**Worked Example**

Suppose a relay test gives $K_u = 30$ (in duty per °C units suited to the firmware) and $T_u = 25$ s. Classic Ziegler-Nichols PID:

- $K_p = 0.6 \times 30 = 18$
- $T_i = 0.5 \times 25 = 12.5$ s, so $K_i = 18 / 12.5 = 1.44$
- $T_d = 0.125 \times 25 = 3.125$ s, so $K_d = 18 \times 3.125 = 56.25$

The numbers are illustrative; real values follow from the machine, and firmware may scale them differently.

#### Firmware Procedures

**Marlin**

```gcode
M303 E0 S215 C8 U1   ; autotune hotend 0 at 215 C, 8 cycles, apply result
M500                 ; save settings to EEPROM
M303 E-1 S60 C8 U1   ; autotune bed at 60 C
M500
```

Parameters: `E` selects the heater (`-1` for the bed), `S` is the target temperature, `C` the number of cycles, and `U1` applies the result immediately. Command syntax and options vary by Marlin version, so verify against the installed version.

**Klipper**

```gcode
PID_CALIBRATE HEATER=extruder TARGET=215
SAVE_CONFIG
PID_CALIBRATE HEATER=heater_bed TARGET=60
SAVE_CONFIG
```

```ini
[extruder]
control: pid
pid_Kp: 22.2
pid_Ki: 1.08
pid_Kd: 114
```

Klipper's PID values are produced by calibration and written to the configuration by `SAVE_CONFIG`; the shown values are illustrative. Klipper also supports `control: watermark` (bang-bang) and, in recent versions, MPC-style control for heaters. [Unverified] MPC availability depends on the Klipper version in use.

**Duet / RepRapFirmware**

Tuning uses `M307` for heater model parameters and `M303` for the tuning procedure, with modeled gain, time constant, and dead time stored instead of raw PID gains. Verify syntax with current documentation.

#### Procedure for Reliable Tuning

1. Verify the thermistor type and wiring first; correct firmware sensor table, secure sensor mounting, and thermal runaway protection active.
2. Set the fan and enclosure state to match normal printing conditions (for example, hotend fan on, part cooling fan at a representative speed, doors closed if printing enclosed).
3. Tune at the temperature used most often (hotend: for example, 200 to 250 °C; bed: a typical bed temperature).
4. Run the auto-tune with enough cycles to converge (commonly 5 to 10).
5. Save the results, then test with a step response and with a print-like disturbance (for example, start part cooling fan and extrude).
6. Inspect temperature logs for overshoot, ripple, and settling time.
7. Re-tune after hardware changes (heater, sensor, block, sock, nozzle type, fan changes).

**Evaluating Tuning Quality**

| Metric | Definition | Typical Goal |
| --- | --- | --- |
| Overshoot | Peak above setpoint after a step | Small (a few degrees at most for a hotend) |
| Rise time | Time to reach near setpoint | Short, subject to overshoot limits |
| Settling time | Time to stay within a tolerance band | Short |
| Steady-state ripple | Peak-to-peak fluctuation while holding | Within a degree or two for a hotend |
| Disturbance recovery | Response to fan activation or filament flow | Quick return, small dip |

A step-response log (for example, temperature versus time exported from the firmware's temperature graph) can be analyzed offline:

```python
import numpy as np

def step_metrics(t, y, setpoint, band=0.02):
    t = np.asarray(t); y = np.asarray(y)
    overshoot = max(0.0, (y.max() - setpoint))
    # time to first reach 90 percent of the step
    y0 = y[0]
    target90 = y0 + 0.9 * (setpoint - y0)
    rise_idx = np.argmax(y >= target90)
    rise_time = t[rise_idx] - t[0]
    # settling: last time outside the band around setpoint
    outside = np.where(np.abs(y - setpoint) > band * abs(setpoint))[0]
    settle_time = (t[outside[-1]] - t[0]) if len(outside) else 0.0
    return overshoot, rise_time, settle_time
```

**Output**

The function returns overshoot (in temperature units), rise time (to 90 percent), and settling time (within a 2 percent band) for a logged step response.

#### Common Tuning Problems

| Symptom | Likely Cause |
| --- | --- |
| Sustained oscillation of several degrees | Gains too high, sensor loosely mounted, large dead time |
| Large overshoot at heat-up | Integral windup, aggressive tuning, tuning performed at a different temperature or fan state |
| Temperature droops when the part cooling fan turns on | Insufficient disturbance rejection; add insulation or shielding, re-tune with fan on, consider feedforward or MPC |
| Noisy duty cycle with jitter | Excess derivative gain, noisy sensor wiring |
| Slow approach to setpoint | Gains too low or heater underpowered |
| Different behavior at different temperatures | Nonlinear plant (loss increases with temperature); tune at the operating temperature |
| Auto-tune fails or aborts | Heater cannot reach target in time, sensor fault, protection limits tripping, insufficient power |

#### Heated Bed Considerations

Beds have large thermal mass, slow dynamics (time constants of minutes), and often mains-powered heaters, so they typically tolerate simple control, though PID reduces ripple and overshoot. Tuning with the print surface installed and at the typical bed temperature is advisable. Bed ripple is less critical than hotend ripple for most materials, but warping-sensitive materials benefit from steady temperatures and an enclosure.

### Safety and Protection

#### Thermal Runaway Protection

Thermal runaway occurs when the heater remains powered while the sensor fails to show the expected response, which could result from a detached sensor, failed sensor, heater wiring fault, or failed power stage (for example, MOSFET shorted on). Firmware protection typically implements:

| Check | Description |
| --- | --- |
| Heating verification | After commanding heating, the temperature must rise by a minimum amount within a time window; otherwise the printer halts |
| Hold verification | When at setpoint, the temperature must not deviate beyond a tolerance for longer than a set time |
| Max temperature limit | Hard cutoff above a configured limit |
| Min temperature limit | Open-circuit sensor detection |
| Watch period and hysteresis | Parameters controlling sensitivity |

```ini
[verify_heater extruder]
max_error: 120
check_gain_time: 20
hysteresis: 5
heating_gain: 2
```

These Klipper settings are illustrative defaults; protections in Marlin are enabled with `THERMAL_PROTECTION_HOTENDS`, `THERMAL_PROTECTION_BED`, and related macros. Disabling thermal protection is unsafe. Firmware protection cannot catch a shorted power MOSFET that keeps the heater on regardless of firmware commands, so hardware-level safety (for example, a thermal fuse on the heater block or bed, an appropriately rated power supply, and attentive wiring practices) adds a layer that firmware cannot provide.

**Safety Practices**

1. Never disable thermal runaway protection or raise max-temperature limits beyond the hardware's ratings.
2. Secure thermistor and heater cartridge so they cannot slide out of the block; many fires begin with a displaced sensor.
3. Use properly rated connectors and wire gauge for bed and heater current; inspect for discoloration and loose terminals.
4. Add a thermal fuse or independent thermal cutoff where design permits.
5. Avoid leaving the printer unattended for long prints without protection and consider a smoke detector near the printer.
6. After firmware changes, verify protection with a controlled test (for example, a safe simulated sensor fault procedure documented by the firmware project).
7. Keep wiring away from hot surfaces, and inspect for insulation damage.

### Signal Integrity and Wiring

| Issue | Mitigation |
| --- | --- |
| Electrical noise from stepper drivers and PWM heaters | Twisted pair or shielded sensor wiring, routed away from motor and heater leads |
| Ground loops | Single-point grounding, shield grounded at one end |
| ADC noise | Oversampling, filtering capacitors across the sensor input, averaging in firmware |
| Connector resistance | Quality connectors; corrosion or loose contacts shift readings |
| Thermocouple extension | Use matching thermocouple wire and connectors to preserve the junction behavior |
| Long cables | Prefer digital converter chips near the sensor for thermocouples and RTDs |

A common thermistor input filter is an RC low-pass with cutoff:

$$f_c = \frac{1}{2\pi R_f C_f}$$

The cutoff must be well above the thermal dynamics (a fraction of a hertz) and well below electrical noise frequencies.

### Selection Workflow

```mermaid
flowchart TD
    A[Define max temperature, accuracy, and electronics available] --> B{Max temperature above about 300 C?}
    B -- Yes --> C{Need high accuracy and stability?}
    C -- Yes --> D[PT100 or PT1000 with dedicated converter]
    C -- No --> E[Type K thermocouple with amplifier chip]
    B -- No --> F[Glass-bead NTC thermistor, 100 kOhm]
    D --> G[Mount sensor with firm thermal contact]
    E --> G
    F --> G
    G --> H[Select correct firmware sensor type and verify readings]
    H --> I[Enable thermal runaway protection and limits]
    I --> J[Run PID auto-tune under normal operating conditions]
    J --> K[Validate step response and disturbance recovery]
    K --> L{Acceptable overshoot and ripple?}
    L -- No --> M[Check sensor mounting, power, insulation, retune or adjust gains]
    M --> J
    L -- Yes --> N[Save settings and document tuned conditions]
```

### Troubleshooting Summary

| Symptom | Likely Cause |
| --- | --- |
| Temperature reads implausibly low (for example, near 0 or negative) | Open sensor circuit, wrong sensor type, loose connector |
| Temperature reads implausibly high or max-temperature error | Short circuit, wrong sensor type, damaged wiring |
| Reading drifts during a print | Loose sensor, connector heating, thermal expansion, damaged thermistor |
| Printed temperature behavior does not match setpoint | Sensor offset or wrong table; verify with a calibrated reference |
| Heater cycles on and off rapidly | Hysteresis too small in bang-bang mode, PID derivative noise, noisy sensor signal |
| Heater never reaches setpoint | Insufficient heater power, heat loss, wrong voltage, failed heater, protection limit |
| Thermal runaway error during heating | Sensor detached, heater failure, ambient cold air blowing on the block, thresholds too strict |
| Temperature spikes when the part cooling fan starts | Disturbance; re-tune with the fan on, insulate block, consider feedforward or MPC |
| Autotune result differs between runs | Changing ambient conditions, loose sensor, insufficient cycles |

**Conclusion**

Reliable thermal control in a material extrusion printer depends on a chain of elements: a sensor appropriate to the temperature range, correct electrical interfacing and firmware conversion, secure mechanical mounting, a controller tuned to the specific thermal system, and protection logic that cuts power when behavior departs from the expected. Thermistors serve most printers economically, while RTDs and thermocouples extend range and accuracy at the cost of dedicated electronics. PID tuning, usually through relay-based auto-tune, must be redone whenever the thermal system changes, and safety features such as thermal runaway protection are mandatory because heater faults can become fire hazards.

**Related Topics**

- Hotend anatomy: heater block, heat break, and nozzle thermal behavior
- Heated bed and chamber design and thermal management
- Model predictive control and feedforward control for heaters
- Firmware safety features and hardware thermal fuses
- Analog front-end design: ADCs, filtering, and noise mitigation
- Power electronics for heaters: MOSFETs, solid-state relays, and PWM strategies
- Thermal modeling of printers: lumped parameter and finite element approaches
- Temperature tower and thermal calibration prints
- Polymer processing windows and temperature selection
- Data logging and diagnostics of temperature control loops