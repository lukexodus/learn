## Temperature Control with PID


### Overview and Learning Objectives

A PID (Proportional-Integral-Derivative) controller computes a corrective output from the difference between a setpoint and a measured process value. Temperature loops are one of the most common PID applications in PLC work, found in ovens, furnaces, extruders, heated tanks, plastic-molding barrels, and environmental chambers. A temperature loop is also a good capstone project because it combines analog scaling, sensor validation, discrete-time algorithm design, actuator modulation, mode management, tuning, alarms, and safety layers.

This reference builds a complete electric-oven temperature controller: a Pt100 RTD sensor, a solid-state relay driving a resistive heater, and a PLC running a custom PID function block. It covers the thermal model, PID theory and discrete implementation, anti-windup and bumpless transfer, process identification, several tuning methods (including relay auto-tuning), full IEC 61131-3 Structured Text code, a simulated plant, test cases, commissioning, and troubleshooting.

After working through this material you should be able to:

- Model a thermal process as a first-order-plus-dead-time (FOPDT) system and extract its parameters from a step test.
- Implement a robust discrete PID block with derivative filtering, setpoint weighting, anti-windup, and bumpless manual/auto transfer.
- Drive a heater through time-proportioning without losing duty-cycle resolution.
- Tune a loop by several methods and choose between them for a heating-only process.
- Add ramp limiting, deviation alarms, sensor-failure handling, and independent over-temperature protection.
- Validate the controller on a simulated plant before commissioning real hardware.

**Key Points**

- A PID loop is only as good as its measurement, actuator, and sample timing. Fix those before tuning.
- Heating-only processes cannot actively cool, so overshoot is costly. Tune for a smooth, non-overshooting approach.
- Derivative action on the measurement (not the error) avoids "derivative kick" on setpoint changes.
- Integrator anti-windup and bumpless transfer are mandatory features of a production-quality PID block.
- The PLC PID loop is a basic control layer. Over-temperature protection must also exist as an independent hardwired device.

---

### Project Description

The project is a single-zone laboratory oven with these equipment items:

| Tag | Equipment | Function |
| --- | --- | --- |
| TT-201 | Pt100 RTD with 4–20 mA transmitter (0–200 °C) | Measures chamber air temperature |
| E-201 | 4 kW resistive heater bank | Supplies heat |
| SSR-201 | Zero-cross solid-state relay | Switches heater power on and off rapidly |
| K-201 | Main power contactor | Disconnects the heater circuit (series with the SSR) |
| TSH-201 | Hardwired high-limit thermostat (manual reset) | Independent over-temperature protection |
| ES-201 | Emergency stop circuit | Removes heater power through the safety chain |
| HB-201 | Alarm beacon | Signals faults and deviation alarms |

The oven can only heat actively. Cooling happens passively through heat loss, which makes the process asymmetric. This asymmetry drives several design choices below.

---

### Control Narrative

1. **Off.** All outputs are de-energized. The controller waits for an operator mode request.
2. **Manual.** The operator sets the heater output directly (0–100 %). The PID block tracks this output so that a later switch to Auto does not bump the heater power.
3. **Auto.** The setpoint ramp generator starts at the current temperature and moves toward the target at the configured ramp rate (°C/min). The PID block computes the heater duty. A time-proportioning block converts duty into SSR on/off pulses.
4. **Auto-tune.** A relay-feedback test oscillates the temperature around the setpoint, measures the oscillation amplitude and period, and proposes PID parameters. The operator reviews and applies them. They are never applied automatically.
5. **Deviation alarm.** After the ramp reaches its target, an alarm is raised if the temperature stays outside the allowed band for the configured delay.
6. **Fault.** Sensor failure, E-stop, high-limit thermostat trip, or software over-temperature drives all outputs off and latches a fault. A deliberate operator reset is required after the cause clears.

---

### Control Loop Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>PID temperature control loop (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">PID Temperature Control Loop (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="60" y="110" width="90" height="50" />
<circle cx="190" cy="135" r="14" />
<rect x="230" y="110" width="90" height="50" />
<rect x="350" y="110" width="100" height="50" />
<rect x="480" y="110" width="100" height="50" />
<rect x="610" y="110" width="100" height="50" />
<rect x="330" y="215" width="160" height="50" />
<line x1="10" y1="135" x2="58" y2="135" marker-end="url(#arr)" />
<line x1="150" y1="135" x2="174" y2="135" marker-end="url(#arr)" />
<line x1="204" y1="135" x2="228" y2="135" marker-end="url(#arr)" />
<line x1="320" y1="135" x2="348" y2="135" marker-end="url(#arr)" />
<line x1="450" y1="135" x2="478" y2="135" marker-end="url(#arr)" />
<line x1="580" y1="135" x2="608" y2="135" marker-end="url(#arr)" />
<line x1="710" y1="135" x2="780" y2="135" marker-end="url(#arr)" />
<polyline points="745,135 745,240 492,240" marker-end="url(#arr)" />
<polyline points="328,240 190,240 190,151" marker-end="url(#arr)" />
<line x1="660" y1="50" x2="660" y2="108" marker-end="url(#arr)" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="105" y="131">SP Ramp</text>
<text x="105" y="147" font-size="10">°C/min limit</text>
<text x="275" y="131">PID</text>
<text x="275" y="147" font-size="10">anti-windup</text>
<text x="400" y="131">Time</text>
<text x="400" y="147">Proportioning</text>
<text x="530" y="131">SSR + Heater</text>
<text x="530" y="147" font-size="10">4 kW</text>
<text x="660" y="131">Oven</text>
<text x="660" y="147" font-size="10">thermal process</text>
<text x="410" y="236">Pt100 + Filter</text>
<text x="410" y="252" font-size="10">scaling, validation</text>
<text x="30" y="125" font-size="11">SP</text>
<text x="212" y="124" font-size="11">e</text>
<text x="334" y="124" font-size="11">u</text>
<text x="464" y="124" font-size="10">duty</text>
<text x="594" y="124" font-size="10">kW</text>
<text x="755" y="125" font-size="11">T</text>
<text x="660" y="42">Disturbance: ambient, door, load</text>
<text x="172" y="125" font-size="14">+</text>
<text x="200" y="168" font-size="14">-</text>
<text x="745" y="260" font-size="10">PV feedback</text>
</g>
</svg>

---

### Thermal Process Fundamentals

#### Physical Model

A well-mixed thermal mass with a heater and heat loss to ambient follows a first-order energy balance:

$$C_{th}\frac{dT}{dt} = P_{max}\frac{u}{100} - G_{loss}\,(T - T_{amb})$$

Here $C_{th}$ is the heat capacity (J/K), $P_{max}$ the full heater power (W), $u$ the controller output (%), $G_{loss}$ the heat-loss conductance (W/K), and $T_{amb}$ the ambient temperature. Setting $dT/dt = 0$ gives the steady-state temperature:

$$T_{ss} = T_{amb} + \frac{P_{max}}{100\,G_{loss}}\,u$$

Comparing this with the standard first-order model gives the process gain and time constant:

$$K = \frac{P_{max}}{100\,G_{loss}} \quad [\text{°C per \% output}] \qquad \tau = \frac{C_{th}}{G_{loss}} \quad [\text{s}]$$

#### FOPDT Model

Real thermal systems also include transport and sensing delay (heater element lag, air circulation, thermowell lag). The industry-standard approximation is the *first-order-plus-dead-time* (FOPDT) model, a first-order lag with a pure time delay $\theta$:

$$G_p(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

**Example**

An oven has $P_{max} = 4000$ W, $G_{loss} = 50$ W/K, $C_{th} = 15000$ J/K, and a measured dead time $\theta = 20$ s:

- $K = 4000 / (100 \times 50) = 0.8$ °C/%
- $\tau = 15000 / 50 = 300$ s
- At full power from 25 °C, the ambient-limited steady state would be $25 + 80 = 105$ °C.

This oven is used as the running example for tuning and simulation below.

#### Maximum Heating Rate

The achievable heating rate falls as temperature rises, because losses grow:

$$\left.\frac{dT}{dt}\right|_{max} = \frac{P_{max} - G_{loss}(T - T_{amb})}{C_{th}}$$

For the example oven, at 25 °C this is $4000/15000 = 0.267$ °C/s (about 16 °C/min). At 60 °C it is $(4000 - 1750)/15000 = 0.15$ °C/s (about 9 °C/min). A setpoint ramp rate above the achievable rate cannot be followed, so the heater saturates and the loop falls behind.

#### Controllability Ratio

The ratio $\theta/\tau$ indicates how hard the loop is to control. As a common rule of thumb, a ratio below roughly 0.1 is lag-dominant (easy, PI usually suffices), a ratio between about 0.1 and 1 is balanced, and a ratio above 1 is dead-time dominant (hard, needs detuning or a predictor). The example oven has $\theta/\tau = 20/300 = 0.067$, so it is lag-dominant.

#### Real-World Nonidealities

- **Nonlinearity:** heat loss grows with temperature (radiation scales with $T^4$), so $K$ and $\tau$ differ at different setpoints. Tune near the normal operating temperature.
- **Asymmetry:** heating is active, cooling is passive and slower.
- **Disturbances:** door openings, load insertion, and ambient swings act as load disturbances.
- **Sensor dynamics:** a thermowell or sheathed probe adds lag, and poor placement adds dead time.
- **Heater lag:** the element has its own thermal mass between electrical power and air heating.

---

### PID Control Theory

#### The Three Terms

With error $e(t) = SP(t) - PV(t)$, the standard (ideal) PID law is:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\xi)\,d\xi + T_d\frac{de(t)}{dt}\right] + u_0$$

- **Proportional** ($K_p$): output proportional to the present error. It gives a fast response but leaves a steady-state offset if used alone.
- **Integral** ($T_i$, the integral time in seconds): accumulates error over time and removes steady-state offset. Smaller $T_i$ means stronger integral action.
- **Derivative** ($T_d$, the derivative time in seconds): reacts to the rate of change and adds damping, but it amplifies noise.

In the Laplace domain, with a derivative filter of ratio $N$:

$$C(s) = K_p\left(1 + \frac{1}{T_i s} + \frac{T_d s}{1 + T_d s/N}\right)$$

The *parallel* (independent) form uses $K_i = K_p/T_i$ and $K_d = K_p T_d$ instead. Vendors differ on which form they use, so always check the form and units before copying parameters between systems.

#### Direct and Reverse Action

A *reverse-acting* loop increases its output when the PV falls below the SP. Heating loops are reverse-acting: with $e = SP - PV$ and positive $K_p$, a cold oven produces positive error and more heat. A *direct-acting* loop (such as cooling) increases output when PV rises. Some PLC blocks expose a "reverse" flag, and others expect a negative gain.

#### Effect of Increasing Each Parameter

| Increasing... | Rise time | Overshoot | Settling time | Steady-state error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| Integral action (smaller $T_i$) | Decreases | Increases | Increases | Eliminated | Degrades |
| $T_d$ | Small change | Decreases | Decreases | No effect | Improves if small, degrades with noise |

#### Discrete-Time Algorithm

A PLC executes the algorithm once every sample period $T_s$. The implementation below uses these equations.

Proportional term with setpoint weight $b$ (0 to 1):

$$P_k = K_p\,(b\,SP_k - PV_k)$$

Derivative on measurement with a first-order filter $T_f = T_d/N$ (backward-Euler discretization):

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_p T_d}{T_f + T_s}\,(PV_k - PV_{k-1})$$

Integral with back-calculation anti-windup, where $v_k$ is the unsaturated output, $u_k$ the saturated output, and $T_t$ the tracking time constant:

$$I_{k+1} = I_k + \frac{K_p T_s}{T_i}\,e_k + \frac{T_s}{T_t}\,(u_k - v_k)$$

Output:

$$v_k = P_k + I_k + D_k + u_{bias} \qquad u_k = \text{clamp}(v_k,\ u_{min},\ u_{max})$$

An alternative is the *velocity (incremental) form*, where each scan computes the change in output:

$$\Delta u_k = K_p(e_k - e_{k-1}) + \frac{K_p T_s}{T_i}e_k + \frac{K_p T_d}{T_s}(e_k - 2e_{k-1} + e_{k-2})$$

It handles bumpless transfer naturally, but anti-windup and derivative filtering are more awkward, so this project uses the positional form.

**Example**

Given $K_p = 9.4$, $T_i = 160$ s, $T_d = 0$, $T_s = 1$ s, $SP = 60$ °C, $PV = 58$ °C, $b = 1$, and a stored integral $I_k = 20$ %:

- $e = 2$ °C, $P = 9.4 \times 2 = 18.8$ %
- $v = 18.8 + 20 = 38.8$ %, within limits, so $u = 38.8$ %
- Integral update: $I_{k+1} = 20 + (9.4 \times 1 / 160) \times 2 = 20.1175$ %

If instead $I_k = 90$ %, then $v = 108.8$ % and $u = 100$ %. With $T_t = 20$ s, the back-calculation term is $(1/20)(100 - 108.8) = -0.44$, so $I_{k+1} = 90 + 0.1175 - 0.44 = 89.6775$ %. The integrator is pulled back instead of continuing to grow.

#### Derivative Kick and Setpoint Weighting

If the derivative acted on the error, a setpoint step would create a huge one-sample derivative spike. Using the PV only (derivative on measurement) removes it. Setpoint weighting $b < 1$ (for example 0.5 to 0.8) additionally softens the proportional response to setpoint changes without weakening disturbance rejection, which helps a heating-only process avoid overshoot.

#### Integrator Windup and Anti-Windup

When the output saturates (for example, 100 % heater during a large warm-up), a plain integrator keeps accumulating error. When the PV finally reaches the setpoint, the oversized integral term forces a large overshoot that a heater-only oven cannot remove. Common countermeasures:

| Method | Principle | Notes |
| --- | --- | --- |
| Conditional integration (clamping) | Stop integrating while saturated and the error pushes further into saturation | Simple and widely supported |
| Back-calculation | Feed the difference between saturated and unsaturated output back into the integrator | Smooth, used in this project |
| Setpoint ramping | Avoid saturating by limiting how fast the setpoint moves | Complements either method above |

The tracking time constant is commonly chosen near $T_i$ for PI control and near $\sqrt{T_i T_d}$ for PID, and a shorter value unwinds faster. Check recovery behavior on the real loop [Inference].

#### Bumpless Transfer

When the operator switches from Manual to Auto, the output should continue smoothly. During Manual, the block forces the integrator so that $P + I + D + u_{bias}$ equals the manual output. At the instant of switching, the controller output is already correct, so there is no bump.

#### Parameter Units and Conversion

Controllers express gain differently. This project uses $K_p$ in % of output per °C of error. Other forms:

- **Normalized gain:** $K_{p,norm} = K_p \times \text{span}/100$ (dimensionless, when error is a % of PV span).
- **Proportional band:** $PB_{\%} = 100/K_{p,norm}$, and in engineering units $PB = 100/K_p$ °C.
- **Integral rate:** repeats per minute $= 60/T_i$.

**Example**

For $K_p = 9.4$ %/°C and a 0–200 °C span:

- $K_{p,norm} = 9.4 \times 200/100 = 18.8$
- $PB_{\%} = 100/18.8 = 5.3$ % of span, which is $100/9.4 = 10.6$ °C
- $T_i = 160$ s corresponds to $60/160 = 0.375$ repeats per minute

#### Choosing the Sample Time

Sample fast enough to capture the process dynamics but not so fast that the derivative term amplifies quantization noise. A common guideline is $T_s \approx 0.1\,\theta$ or smaller [Inference]. For $\theta = 20$ s, a $T_s$ of 1 s (0.05 $\theta$) is comfortable. The PID must run from a fixed periodic task or timed trigger, because a free-running scan time breaks the discrete-time assumptions.

---

### Sensors and Signal Conditioning

#### RTD Basics

A Pt100 RTD has a resistance of 100 Ω at 0 °C. Above 0 °C, the Callendar–Van Dusen relation (IEC 60751) simplifies to:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right), \quad A = 3.9083\times10^{-3},\ B = -5.775\times10^{-7}$$

At 100 °C, this gives $R = 138.51$ Ω, and at 200 °C it gives 175.86 Ω. The sensitivity is only about 0.385 Ω/°C, so wiring matters:

- **2-wire** connection adds lead resistance to the reading. One ohm of total lead resistance reads about 2.6 °C high.
- **3-wire** (the usual industrial choice) compensates for lead resistance if both leads match.
- **4-wire** eliminates the lead effect and is used for high accuracy.

This project assumes a head-mounted transmitter that linearizes the RTD to 4–20 mA over 0–200 °C. A PLC RTD input module is an alternative and performs the linearization internally.

#### Analog Scaling

The linear scaling equation maps raw counts to engineering units:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\,(EU_{max} - EU_{min})$$

Many Siemens-style analog modules use about 5530 counts for 4 mA and 27648 counts for 20 mA. The counts differ by vendor and module configuration, so confirm them in the module datasheet.

**Example**

With $raw = 16589$:

$$EU = 0 + \frac{16589 - 5530}{27648 - 5530}\times 200 = \frac{11059}{22118}\times 200 = 100\ \text{°C}$$

#### Signal Validation

Treat raw values far outside 4–20 mA as a sensor fault. A NAMUR NE43-style convention flags currents below 3.6 mA or above 21 mA, which corresponds to about 4977 and 29030 counts in the scaling above. Without this check, a broken loop reads as a plausible low temperature, so the PID drives the heater to full power.

#### Measurement Filtering

A first-order low-pass filter reduces noise before the PID:

$$PV_f[k] = PV_f[k-1] + \frac{T_s}{T_f + T_s}\,\big(PV[k] - PV_f[k-1]\big)$$

The filter adds lag, which acts like extra dead time. As a rule of thumb, keep $T_f$ at or below roughly 10 % of the process dead time [Inference]. For this project, $T_f = 2$ s with $\theta = 20$ s. Tune with the same filter active, so the filter dynamics are included in the identified process.

---

### Actuation and Time Proportioning

#### Output Device Options

| Device | Switching speed | Typical use | Notes |
| --- | --- | --- | --- |
| Mechanical contactor | Slow (seconds, finite life) | Disconnect, or slow cycling with 10–30 s periods | Wear limits how often it can switch |
| Zero-cross SSR | Fast (cycle-by-cycle) | Time-proportioned resistive heaters | Usually fails shorted, so add a series contactor |
| SCR / thyristor power controller | Very fast, phase-angle or burst-fire | Fine power control, 4–20 mA command | Higher cost, may create harmonics |

#### Time Proportioning

A PLC digital output is on or off, so the PID duty (0–100 %) is converted into pulses within a fixed period. A duty of 40 % with a 2 s period means the output is on for 0.8 s and off for 1.2 s in each period. For an SSR, a period of 1–5 s is typical. For a contactor, use at least 10–30 s to limit wear.

#### Duty Resolution Trap

If the scan time is $T_{scan}$ and the period is $T_{per}$, naive time proportioning can only produce duty values in steps of $T_{scan}/T_{per}$.

**Example**

With a 100 ms scan and a 2 s period, the resolution is $0.1/2 = 5$ %. Because $K = 0.8$ °C/%, one 5 % step equals 4 °C of steady-state change. The loop then cannot settle precisely and may hunt around the setpoint.

The solution used in this project is *error-accumulating time proportioning*. The fractional number of scans that cannot be turned on in one period is carried into the next period (a first-order sigma-delta approach), so the long-term average duty is exact. Alternatively, use a faster task or a longer period.

---

### Process Identification

#### Open-Loop Step Test Procedure

1. Verify sensor scaling, safety limits, and that the thermostat trips at a safe temperature.
2. In Manual, hold the output at a value that settles at a temperature near the intended operating range (for example 20 %). Wait until the PV is steady.
3. Apply a step in the output (for example +10 %, from 20 % to 30 %). Keep the step small enough to stay within the intended operating range yet large enough to rise clearly above noise.
4. Log PV and output at a fixed interval (1 s or faster) until the PV settles again.
5. Extract the parameters (below).

#### Parameter Extraction (Two-Point Method)

Measure the times at which the PV change reaches 28.3 % and 63.2 % of its final change:

$$K = \frac{\Delta PV_{final}}{\Delta u}, \qquad \tau = 1.5\,(t_{63.2} - t_{28.3}), \qquad \theta = t_{63.2} - \tau$$

Times are measured from the moment of the output step.

**Example**

An output step from 20 % to 30 % ($\Delta u = 10$ %) raises the temperature from 40 °C to 48 °C ($\Delta PV = 8$ °C). The PV reaches 28.3 % of the change at $t_{28.3} \approx 120$ s and 63.2 % at $t_{63.2} = 320$ s:

- $K = 8/10 = 0.8$ °C/%
- $\tau = 1.5 \times (320 - 120) = 300$ s
- $\theta = 320 - 300 = 20$ s

---

### Tuning Methods

#### Ziegler–Nichols Open-Loop (Reaction Curve)

Using the FOPDT parameters:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\tau/(K\theta)$ | – | – |
| PI | $0.9\,\tau/(K\theta)$ | $3.33\,\theta$ | – |
| PID | $1.2\,\tau/(K\theta)$ | $2\,\theta$ | $0.5\,\theta$ |

For the example oven, PID gives $K_p = 1.2 \times 300/(0.8 \times 20) = 22.5$ %/°C, $T_i = 40$ s, $T_d = 10$ s. Ziegler–Nichols rules target a quarter-amplitude-decay response and are commonly aggressive, with noticeable overshoot. That is a poor fit for a heating-only process.

#### Ziegler–Nichols Closed-Loop (Ultimate Gain)

Raise the proportional gain with integral and derivative disabled until the PV oscillates with constant amplitude. Record the ultimate gain $K_u$ and ultimate period $P_u$:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ | – | – |
| PI | $0.45\,K_u$ | $P_u/1.2$ | – |
| PID | $0.6\,K_u$ | $P_u/2$ | $P_u/8$ |

Driving an oven into sustained oscillation is risky and can overheat the load, so the relay method below is generally preferred.

#### Tyreus–Luyben

This is a more conservative alternative using the same $K_u$ and $P_u$:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| PI | $K_u/3.2$ | $2.2\,P_u$ | – |
| PID | $K_u/2.2$ | $2.2\,P_u$ | $P_u/6.3$ |

#### SIMC and Lambda (IMC) Tuning

Model-based tuning lets you choose the desired closed-loop speed through a single parameter. The SIMC rule for a FOPDT model with desired closed-loop time constant $\tau_c$ is:

$$K_p = \frac{\tau}{K(\tau_c + \theta)}, \qquad T_i = \min\big(\tau,\ 4(\tau_c + \theta)\big)$$

A common starting choice is $\tau_c = \theta$, and a larger $\tau_c$ gives a more robust, slower loop. The classic lambda-tuning variant for a lag-dominant process sets $T_i = \tau$ and $K_p = \tau/(K(\lambda + \theta))$.

**Example**

For $K = 0.8$, $\tau = 300$ s, $\theta = 20$ s:

| Method | $K_p$ (%/°C) | $T_i$ (s) | $T_d$ (s) |
| --- | --- | --- | --- |
| ZN open-loop PID | 22.5 | 40 | 10 |
| SIMC, $\tau_c = \theta = 20$ s | $300/(0.8 \times 40) = 9.4$ | $\min(300, 160) = 160$ | 0 |
| Lambda, $\lambda = 3\theta = 60$ s | $300/(0.8 \times 80) = 4.7$ | 300 | 0 |

For this lag-dominant heater, a PI controller from SIMC or lambda tuning is a good first choice. The derivative term adds little when $\theta/\tau$ is small and mainly amplifies noise.

#### Relay Feedback Auto-Tuning

The Åström–Hägglund relay method replaces the controller with a relay that switches the output between $u_{bias} + d$ and $u_{bias} - d$ whenever the PV crosses the setpoint (with a small hysteresis $\epsilon$ to ignore noise). For most processes, the loop settles into a stable limit cycle near the ultimate frequency, so no uncontrolled runaway occurs.

The describing-function approximation gives the ultimate gain from the measured oscillation amplitude $a$ (half peak-to-peak, in °C) and relay amplitude $d$ (in % output):

$$K_u \approx \frac{4d}{\pi\sqrt{a^2 - \epsilon^2}}, \qquad P_u = \text{measured oscillation period}$$

Without hysteresis this reduces to $K_u = 4d/(\pi a)$. The estimate is approximate, typically within about 10–20 % of the true value [Inference], so treat the result as a starting point.

**Example**

With $d = 20$ %, $\epsilon = 0.2$ °C, measured $a = 0.85$ °C, and $P_u = 78$ s:

K_u = \frac{4 \times 20}{\pi\sqrt{0.85^2 - 0.2^2}} = \frac{80}{\pi \times 0.826} \approx 30.8\ \text{%/°C}

- ZN PID: $K_p = 18.5$, $T_i = 39$ s, $T_d = 9.8$ s
- Tyreus–Luyben PID: $K_p = 14.0$, $T_i = 172$ s, $T_d = 12.4$ s

These are consistent with the model-based values above. For the FOPDT model of the example oven, the exact ultimate gain from frequency-response analysis is approximately 30 %/°C at roughly 78 s period.

**Relay test requirements**

- The steady-state output needed to hold the setpoint must lie between $u_{bias} - d$ and $u_{bias} + d$. Otherwise the PV never crosses the setpoint, and the test fails.
- Choose $d$ large enough that the oscillation amplitude is several times the sensor noise, but small enough to stay within safe limits.
- Start the test from a settled process, and set $\epsilon$ above the noise band.
- Heating-only processes oscillate asymmetrically, which makes the estimate less accurate.

#### Manual Tuning Procedure

1. Disable integral and derivative action and set a low $K_p$.
2. Raise $K_p$ until the response is brisk with at most slight overshoot on a setpoint step.
3. Introduce integral action by lowering $T_i$ until offset is removed in an acceptable time without sustained oscillation.
4. Add derivative action only if needed to reduce overshoot, and verify that output noise stays acceptable.
5. Test setpoint steps, ramps, and a load disturbance (such as briefly opening the door).

#### Performance Metrics

- **Overshoot:** peak excursion beyond setpoint, as a percentage of the setpoint change.
- **Rise time and settling time:** time to first reach, and to stay within, a band (such as ±2 %) of the setpoint.
- **IAE (integrated absolute error):** $IAE = \int_0^\infty |e(t)|\,dt$, a common single-number measure of overall tracking quality.
- **Output activity:** how much the heater output moves, since excessive movement indicates noise amplification.

#### Ramp and Disturbance Performance

For a PI controller on a type-0 plant, the loop is type 1 with velocity constant $K_v = K_p K / T_i$. During a constant setpoint ramp of rate $R$ (in °C/s), the steady tracking error is:

$$e_{ramp} = \frac{R}{K_v} = \frac{R\,T_i}{K_p K}$$

**Example**

With $R = 5$ °C/min ($0.0833$ °C/s), $K_p = 9.4$, $T_i = 160$ s, $K = 0.8$:

$$e_{ramp} = \frac{0.0833 \times 160}{9.4 \times 0.8} \approx 1.8\ \text{°C}$$

The PV lags about 1.8 °C behind the moving setpoint during the ramp. The deviation alarm must therefore be inhibited while ramping.

For a step load disturbance of size $d_{load}$ (in % of controller output), the integrated error with a PI controller is:

$$\int e\,dt = \frac{d_{load}\,T_i}{K_p}$$

For a 5 % disturbance with $T_i = 160$ s and $K_p = 9.4$, this is about $85$ °C·s.

#### Tuning Workflow

```mermaid
flowchart TD
    A["Verify sensor, scaling, safety limits"] --> B["Hold output manually at steady state"]
    B --> C["Apply open-loop step to output"]
    C --> D["Fit K, tau, theta"]
    D --> E{"theta over tau below 1?"}
    E -- Yes --> F["PI or PID via SIMC or lambda"]
    E -- No --> G["Detune strongly, consider Smith predictor"]
    F --> H["Closed-loop setpoint step test"]
    G --> H
    H --> I{"Overshoot, settling, noise acceptable?"}
    I -- No --> J["Lower Kp or raise Ti, retest"]
    J --> H
    I -- Yes --> K["Test ramp, disturbance, saturation recovery"]
    K --> L["Document final parameters"]
```

---

### I/O List

#### Digital Inputs

| Tag | Description | Convention |
| --- | --- | --- |
| `I_EStopOK` | Emergency stop chain feedback | TRUE = healthy |
| `I_HiLimitOK` | Hardwired high-limit thermostat status | TRUE = within limit |

#### Analog Inputs

| Tag | Description | Signal | Range |
| --- | --- | --- | --- |
| `I_TT_Raw` | Pt100 transmitter | 4–20 mA | 0–200 °C |

#### Digital Outputs

| Tag | Description |
| --- | --- |
| `Q_Contactor` | Main heater contactor K-201 |
| `Q_HeaterSSR` | SSR-201 command (time-proportioned) |
| `Q_Beacon` | Fault and alarm beacon |

#### Tuning Parameters and Limits

| Parameter | Value | Meaning |
| --- | --- | --- |
| Task cycle | 100 ms | Periodic scan |
| PID sample time | 1 s | Controller update interval |
| PV filter time constant | 2 s | Measurement filter |
| Maximum setpoint | 100 °C | Operator limit |
| Software over-temperature trip | 120 °C | Fault threshold |
| Deviation band / delay | 3 °C / 120 s | Warning after ramp completes |
| Time-proportioning period | 2 s | SSR cycle |

---

### Implementation in Structured Text

The code below is portable IEC 61131-3 Structured Text. Enumeration syntax, the return type of `TRUNC`, and retentive-variable declarations vary by platform. Adjust as needed for your target.

#### Mode Enumeration and Global I/O

```iecst
TYPE E_OvenMode :
(
    OFF      := 0,
    MANUAL   := 1,
    AUTO     := 2,
    AUTOTUNE := 3,
    FAULT    := 9
);
END_TYPE
```

```iecst
VAR_GLOBAL
    I_TT_Raw      : INT;
    I_HiLimitOK   : BOOL;
    I_EStopOK     : BOOL;
    Q_Contactor   : BOOL;
    Q_HeaterSSR   : BOOL;
    Q_Beacon      : BOOL;
END_VAR
```

(Assume this list is declared as the global variable list `GVL_IO`.)

#### Scaling Function

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT;
    iRawMax : INT;
    rEuMin  : REAL;
    rEuMax  : REAL;
END_VAR

F_Scale := rEuMin + (INT_TO_REAL(iRaw - iRawMin)
           / INT_TO_REAL(iRawMax - iRawMin)) * (rEuMax - rEuMin);
```

#### PID Function Block

Features: setpoint weighting, filtered derivative on measurement, back-calculation anti-windup, bias input, integrator hold, and bumpless manual tracking.

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    rSP      : REAL;
    rPV      : REAL;
    bAuto    : BOOL;              // TRUE = automatic, FALSE = manual/tracking
    rManOut  : REAL;              // manual output, %
    rKp      : REAL := 5.0;       // %/engineering unit (reverse acting for heating)
    rTi_s    : REAL := 300.0;     // integral time, s (0 = integral disabled)
    rTd_s    : REAL := 0.0;       // derivative time, s (0 = disabled)
    rN       : REAL := 10.0;      // derivative filter ratio, Tf = Td / N
    rB       : REAL := 1.0;       // setpoint weight (0..1)
    rTt_s    : REAL := 0.0;       // tracking time constant (0 = automatic)
    rBias    : REAL := 0.0;       // output bias, %
    rOutMin  : REAL := 0.0;
    rOutMax  : REAL := 100.0;
    rTs_s    : REAL := 1.0;       // sample period, s
    bHold    : BOOL;              // freeze the integrator
    bReinit  : BOOL;              // reinitialize internal states
END_VAR
VAR_OUTPUT
    rOut     : REAL;
    rP, rI, rD, rErr : REAL;
    bSat     : BOOL;
    bCfgErr  : BOOL;
END_VAR
VAR
    rDeriv, rPVPrev, rTf, rTt, rUnsat : REAL;
    bInit    : BOOL := TRUE;
END_VAR

bCfgErr := (rTs_s <= 0.0) OR (rOutMax <= rOutMin);
IF bCfgErr THEN
    rOut := rOutMin;
    RETURN;
END_IF

rErr := rSP - rPV;

IF bInit OR bReinit THEN
    rPVPrev := rPV;
    rDeriv  := 0.0;
    rI      := 0.0;
    bInit   := FALSE;
END_IF

// Proportional term (setpoint weighted)
rP := rKp * (rB * rSP - rPV);

// Derivative on measurement, first-order filtered
IF rTd_s > 0.0 THEN
    rTf    := rTd_s / MAX(rN, 1.0);
    rDeriv := (rTf * rDeriv - rKp * rTd_s * (rPV - rPVPrev)) / (rTf + rTs_s);
ELSE
    rDeriv := 0.0;
END_IF
rPVPrev := rPV;
rD := rDeriv;

// Tracking time constant for anti-windup
IF rTt_s > 0.0 THEN
    rTt := rTt_s;
ELSIF (rTd_s > 0.0) AND (rTi_s > 0.0) THEN
    rTt := SQRT(rTi_s * rTd_s);
ELSE
    rTt := MAX(rTi_s, rTs_s);
END_IF

IF bAuto THEN
    rUnsat := rP + rI + rD + rBias;
    rOut   := LIMIT(rOutMin, rUnsat, rOutMax);
    bSat   := (rOut <> rUnsat);
    IF (rTi_s > 0.0) AND (NOT bHold) THEN
        rI := rI + rKp * rTs_s / rTi_s * rErr
                 + rTs_s / rTt * (rOut - rUnsat);
    END_IF
ELSE
    // Manual: force the integrator so P + I + D + bias equals the output
    rOut := LIMIT(rOutMin, rManOut, rOutMax);
    rI   := rOut - rP - rD - rBias;
    bSat := FALSE;
END_IF
```

**Behavior notes** (behavior may vary by platform): with `rTi_s = 0` the block acts as a P(D) controller, and the integrator state stays at its last tracked value, which acts like a manual-reset bias. Changing `rKp` or `rTi_s` while in Auto produces a step only in the proportional and derivative terms, because the integral accumulates the gain-scaled error each scan.

#### Time-Proportioning Block

```iecst
FUNCTION_BLOCK FB_TimeProp
VAR_INPUT
    rDuty_pct : REAL;
    rPeriod_s : REAL := 2.0;
    rTs_s     : REAL := 0.1;     // scan period of the calling task
    bEnable   : BOOL;
END_VAR
VAR_OUTPUT
    bOut      : BOOL;
END_VAR
VAR
    iPeriodScans, iPos, iOnScans : DINT;
    rAcc : REAL;
END_VAR

IF (NOT bEnable) OR (rTs_s <= 0.0) THEN
    bOut := FALSE;
    iPos := 0;
    rAcc := 0.0;
    RETURN;
END_IF

iPeriodScans := MAX(1, REAL_TO_DINT(rPeriod_s / rTs_s));

IF iPos >= iPeriodScans THEN
    iPos := 0;
END_IF

IF iPos = 0 THEN
    // Carry the fractional scan remainder into the next period
    rAcc     := rAcc + LIMIT(0.0, rDuty_pct, 100.0) / 100.0
                       * DINT_TO_REAL(iPeriodScans);
    iOnScans := MIN(TRUNC(rAcc), iPeriodScans);
    rAcc     := rAcc - DINT_TO_REAL(iOnScans);
END_IF

bOut := (iPos < iOnScans);
iPos := iPos + 1;
```

**Example**

A duty of 43.75 % with a 2 s period and 100 ms scan means 8.75 on-scans per 20-scan period. The block alternates 8, 9, 9, 9 on-scans per period, and the long-term average is exactly 8.75 scans.

#### Setpoint Ramp Block

```iecst
FUNCTION_BLOCK FB_SPRamp
VAR_INPUT
    bEnable       : BOOL;     // TRUE = ramp active; FALSE = track rInit
    rInit         : REAL;     // start value (current PV)
    rTarget       : REAL;
    rRate_per_min : REAL;     // 0 = immediate step
    rTs_s         : REAL;
END_VAR
VAR_OUTPUT
    rSPOut        : REAL;
    bAtTarget     : BOOL;
END_VAR
VAR
    rStep : REAL;
END_VAR

IF NOT bEnable THEN
    rSPOut    := rInit;
    bAtTarget := FALSE;
    RETURN;
END_IF

IF rRate_per_min <= 0.0 THEN
    rSPOut := rTarget;
ELSE
    rStep := rRate_per_min / 60.0 * rTs_s;
    IF rSPOut < rTarget THEN
        rSPOut := MIN(rSPOut + rStep, rTarget);
    ELSIF rSPOut > rTarget THEN
        rSPOut := MAX(rSPOut - rStep, rTarget);
    END_IF
END_IF
bAtTarget := (rSPOut = rTarget);
```

A heating-only oven cannot cool faster than natural heat loss allows, so downward ramps faster than the cool-down rate cannot be followed.

#### Relay Auto-Tune Block

```iecst
FUNCTION_BLOCK FB_RelayTune
VAR_INPUT
    bStart      : BOOL;
    bAbort      : BOOL;
    rSP         : REAL;
    rPV         : REAL;
    rBias_pct   : REAL := 40.0;   // should approximate the hold output
    rD_pct      : REAL := 20.0;   // relay amplitude (+/-)
    rHyst       : REAL := 0.2;    // hysteresis, above the noise band
    rTs_s       : REAL := 1.0;
    iCyclesReq  : INT  := 4;
    rTimeout_s  : REAL := 7200.0;
END_VAR
VAR_OUTPUT
    rOut_pct    : REAL;
    bActive, bDone, bFailed : BOOL;
    rKu, rPu_s, rAmp : REAL;
    rKp_ZN, rTi_ZN_s, rTd_ZN_s : REAL;
    rKp_TL, rTi_TL_s, rTd_TL_s : REAL;
END_VAR
VAR
    iStep       : INT;
    bRelayOn    : BOOL;
    rElapsed_s, rCycle_s : REAL;
    rMax, rMin, rPuPrev, rAmpPrev, rEff : REAL;
    iBoundaries : INT;
END_VAR

IF (NOT bStart) OR bAbort THEN
    iStep    := 0;
    bActive  := FALSE;
    rOut_pct := 0.0;
    RETURN;
END_IF

CASE iStep OF

0:  // Initialize
    bRelayOn    := (rPV < rSP);
    rElapsed_s  := 0.0;
    rCycle_s    := 0.0;
    rMax        := rPV;
    rMin        := rPV;
    rPuPrev     := 0.0;
    rAmpPrev    := 0.0;
    iBoundaries := 0;
    bDone       := FALSE;
    bFailed     := FALSE;
    bActive     := TRUE;
    iStep       := 10;

10: // Relay oscillation
    rElapsed_s := rElapsed_s + rTs_s;
    rCycle_s   := rCycle_s + rTs_s;
    rMax := MAX(rMax, rPV);
    rMin := MIN(rMin, rPV);

    IF bRelayOn AND (rPV > rSP + rHyst) THEN
        bRelayOn := FALSE;
    ELSIF (NOT bRelayOn) AND (rPV < rSP - rHyst) THEN
        bRelayOn    := TRUE;                  // OFF-to-ON edge closes one cycle
        iBoundaries := iBoundaries + 1;
        IF iBoundaries >= 2 THEN              // first edge only opens the window
            rPu_s := rCycle_s;
            rAmp  := (rMax - rMin) / 2.0;
            IF ((iBoundaries - 1) >= iCyclesReq)
               AND (rPuPrev > 0.0)
               AND (ABS(rPu_s - rPuPrev) <= 0.1 * rPu_s)
               AND (ABS(rAmp - rAmpPrev) <= 0.1 * rAmp) THEN
                iStep := 20;                  // consecutive cycles agree
            END_IF
            rPuPrev  := rPu_s;
            rAmpPrev := rAmp;
        END_IF
        rCycle_s := 0.0;
        rMax     := rPV;
        rMin     := rPV;
    END_IF

    IF (iStep = 10)
       AND ((rElapsed_s > rTimeout_s) OR (iBoundaries > iCyclesReq + 10)) THEN
        iStep := 90;                          // no convergence
    END_IF

    IF iStep = 10 THEN
        rOut_pct := LIMIT(0.0, rBias_pct + SEL(bRelayOn, -rD_pct, rD_pct), 100.0);
    ELSE
        rOut_pct := 0.0;
    END_IF

20: // Compute results
    rOut_pct := 0.0;
    IF rAmp > rHyst THEN
        rEff     := SQRT(rAmp * rAmp - rHyst * rHyst);
        rKu      := 4.0 * rD_pct / (3.14159265 * rEff);
        rKp_ZN   := 0.6 * rKu;
        rTi_ZN_s := 0.5 * rPu_s;
        rTd_ZN_s := 0.125 * rPu_s;
        rKp_TL   := rKu / 2.2;
        rTi_TL_s := 2.2 * rPu_s;
        rTd_TL_s := rPu_s / 6.3;
        bDone    := TRUE;
        bActive  := FALSE;
        iStep    := 80;
    ELSE
        iStep := 90;                          // amplitude within noise band
    END_IF

80: // Finished successfully
    rOut_pct := 0.0;

90: // Failed
    rOut_pct := 0.0;
    bFailed  := TRUE;
    bActive  := FALSE;

END_CASE
```

#### Main Program

```iecst
PROGRAM PRG_OvenPID
VAR CONSTANT
    c_ScanTs_s      : REAL := 0.1;     // task period
    c_ScansPerSamp  : INT  := 10;      // PID runs every 10 scans = 1 s
    c_PIDTs_s       : REAL := 1.0;
    c_PVFilt_s      : REAL := 2.0;
    c_SPMax_C       : REAL := 100.0;
    c_OverTemp_C    : REAL := 120.0;
    c_DevBand_C     : REAL := 3.0;
END_VAR
VAR
    // ---- Operator interface (HMI tags) ----
    bReqOff, bReqManual, bReqAuto, bReqTune, bReqReset : BOOL;
    rSPTarget_C     : REAL := 60.0;
    rRamp_C_per_min : REAL := 5.0;
    rManOut_pct     : REAL := 0.0;
    rTuneBias_pct   : REAL := 40.0;
    rTuneAmp_pct    : REAL := 20.0;
END_VAR
VAR RETAIN
    rSetKp   : REAL := 9.4;      // %/°C
    rSetTi_s : REAL := 160.0;
    rSetTd_s : REAL := 0.0;
    rSetN    : REAL := 10.0;
    rSetB    : REAL := 1.0;
END_VAR
VAR
    eMode : E_OvenMode := E_OvenMode.OFF;
    bFirstScan : BOOL := TRUE;
    iScanCnt : INT;
    bSample, bSensorOK, bHeatEnable, bDevAlarm : BOOL;
    rTemp_C, rPVFilt_C, rSPActive_C, rDuty_pct, rManCmd_pct : REAL;
    wFaultNow, wFaultLatched : WORD;
    rtOff, rtMan, rtAuto, rtTune, rtReset, rtTuneEnd : R_TRIG;
    fbRamp : FB_SPRamp;
    fbPID  : FB_PID;
    fbTune : FB_RelayTune;
    fbTP   : FB_TimeProp;
    fbDev  : TON;
END_VAR

//============ 1. INPUT CONDITIONING (every scan) ============
rTemp_C   := F_Scale(iRaw := GVL_IO.I_TT_Raw, iRawMin := 5530,
                     iRawMax := 27648, rEuMin := 0.0, rEuMax := 200.0);
bSensorOK := (GVL_IO.I_TT_Raw > 4977) AND (GVL_IO.I_TT_Raw < 29030);

IF bFirstScan THEN
    rPVFilt_C  := rTemp_C;
    bFirstScan := FALSE;
ELSE
    rPVFilt_C := rPVFilt_C + c_ScanTs_s / (c_PVFilt_s + c_ScanTs_s)
                           * (rTemp_C - rPVFilt_C);
END_IF

iScanCnt := iScanCnt + 1;
bSample  := (iScanCnt >= c_ScansPerSamp);
IF bSample THEN
    iScanCnt := 0;
END_IF

//============ 2. FAULT DETECTION AND MODE LOGIC ============
rtOff(CLK := bReqOff);
rtMan(CLK := bReqManual);
rtAuto(CLK := bReqAuto);
rtTune(CLK := bReqTune);
rtReset(CLK := bReqReset);
rtTuneEnd(CLK := fbTune.bDone OR fbTune.bFailed);

wFaultNow := 16#0000;
IF NOT bSensorOK              THEN wFaultNow := wFaultNow OR 16#0001; END_IF
IF NOT GVL_IO.I_HiLimitOK     THEN wFaultNow := wFaultNow OR 16#0002; END_IF
IF NOT GVL_IO.I_EStopOK       THEN wFaultNow := wFaultNow OR 16#0004; END_IF
IF rTemp_C > c_OverTemp_C     THEN wFaultNow := wFaultNow OR 16#0008; END_IF

IF (eMode <> E_OvenMode.FAULT) AND (wFaultNow <> 16#0000) THEN
    wFaultLatched := wFaultLatched OR wFaultNow;
    eMode := E_OvenMode.FAULT;
END_IF

CASE eMode OF
E_OvenMode.OFF:
    IF rtMan.Q THEN
        eMode := E_OvenMode.MANUAL;
    ELSIF rtAuto.Q THEN
        eMode := E_OvenMode.AUTO;
    ELSIF rtTune.Q THEN
        eMode := E_OvenMode.AUTOTUNE;
    END_IF

E_OvenMode.MANUAL:
    IF rtOff.Q THEN
        eMode := E_OvenMode.OFF;
    ELSIF rtAuto.Q THEN
        eMode := E_OvenMode.AUTO;
    END_IF

E_OvenMode.AUTO:
    IF rtOff.Q THEN
        eMode := E_OvenMode.OFF;
    ELSIF rtMan.Q THEN
        eMode := E_OvenMode.MANUAL;
    END_IF

E_OvenMode.AUTOTUNE:
    IF rtOff.Q OR rtTuneEnd.Q THEN
        eMode := E_OvenMode.OFF;
    END_IF

E_OvenMode.FAULT:
    IF rtReset.Q AND (wFaultNow = 16#0000) THEN
        wFaultLatched := 16#0000;
        eMode := E_OvenMode.OFF;
    END_IF
END_CASE

//============ 3. CONTROL (every PID sample) ============
IF bSample THEN
    fbRamp(bEnable := (eMode = E_OvenMode.AUTO),
           rInit := rPVFilt_C,
           rTarget := LIMIT(0.0, rSPTarget_C, c_SPMax_C),
           rRate_per_min := rRamp_C_per_min,
           rTs_s := c_PIDTs_s);
    rSPActive_C := fbRamp.rSPOut;

    fbTune(bStart := (eMode = E_OvenMode.AUTOTUNE), bAbort := FALSE,
           rSP := LIMIT(0.0, rSPTarget_C, c_SPMax_C), rPV := rPVFilt_C,
           rBias_pct := rTuneBias_pct, rD_pct := rTuneAmp_pct,
           rHyst := 0.2, rTs_s := c_PIDTs_s);

    CASE eMode OF
        E_OvenMode.MANUAL:   rManCmd_pct := rManOut_pct;
        E_OvenMode.AUTOTUNE: rManCmd_pct := fbTune.rOut_pct;
        ELSE                 rManCmd_pct := 0.0;
    END_CASE

    fbPID(rSP := rSPActive_C, rPV := rPVFilt_C,
          bAuto := (eMode = E_OvenMode.AUTO), rManOut := rManCmd_pct,
          rKp := rSetKp, rTi_s := rSetTi_s, rTd_s := rSetTd_s,
          rN := rSetN, rB := rSetB, rTs_s := c_PIDTs_s);
    rDuty_pct := fbPID.rOut;
END_IF

//============ 4. ALARMS ============
fbDev(IN := (eMode = E_OvenMode.AUTO) AND fbRamp.bAtTarget
            AND (ABS(rSPActive_C - rPVFilt_C) > c_DevBand_C),
      PT := T#120S);
bDevAlarm := fbDev.Q;

//============ 5. OUTPUT MAPPING (every scan) ============
bHeatEnable := (eMode = E_OvenMode.MANUAL) OR (eMode = E_OvenMode.AUTO)
            OR (eMode = E_OvenMode.AUTOTUNE);

fbTP(rDuty_pct := rDuty_pct, rPeriod_s := 2.0,
     rTs_s := c_ScanTs_s, bEnable := bHeatEnable);

GVL_IO.Q_Contactor := bHeatEnable AND GVL_IO.I_EStopOK AND GVL_IO.I_HiLimitOK;
GVL_IO.Q_HeaterSSR := fbTP.bOut AND GVL_IO.Q_Contactor;
GVL_IO.Q_Beacon    := (eMode = E_OvenMode.FAULT) OR bDevAlarm;
```

#### Design Rationale

- **Fixed sample trigger.** The PID block runs every 10 scans from a deterministic scan counter, while time proportioning runs every scan.
- **Single output section.** All physical outputs are written once at the end of the scan, and each is ANDed with the safety permissives (E-stop and high-limit status). This guarantees the safe state wins.
- **Always-tracking PID.** In every mode except Auto, the block tracks the commanded manual output (zero in Off and Fault), which provides bumpless transfer and a clean return to zero.
- **Edge-triggered requests.** Mode requests use rising edges, so a held HMI button cannot cause an automatic restart after a fault reset.
- **Review before apply.** Auto-tune results appear in the tuner outputs, and the operator copies accepted values into the `rSet*` parameters.
- **Contactor sequencing.** In real installations, add a short delay so the contactor closes before the SSR is enabled and opens after it is disabled, to avoid switching load current with the contactor.

#### Mode State Machine

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> MANUAL: Manual request
    OFF --> AUTO: Auto request
    OFF --> AUTOTUNE: Tune request
    MANUAL --> AUTO: Auto request, bumpless
    AUTO --> MANUAL: Manual request, bumpless
    MANUAL --> OFF: Off request
    AUTO --> OFF: Off request
    AUTOTUNE --> OFF: Tune done, failed, or off request
    OFF --> FAULT: Fault
    MANUAL --> FAULT: Fault
    AUTO --> FAULT: Fault
    AUTOTUNE --> FAULT: Fault
    FAULT --> OFF: Reset with cause cleared
```

---

### Safety and Alarms

#### Independent Protection Layers

The PLC PID program is a basic control layer. It must not be the only protection against fire, equipment damage, or injury.

- **Hardwired high-limit thermostat (TSH-201):** wired in series with the contactor coil or heater supply, with manual reset. It acts regardless of PLC state.
- **Emergency stop:** wired through a safety relay that removes heater power. The PLC input only reports the state.
- **SSR failure mode:** SSRs commonly fail shorted, so the series contactor is the means of isolation, and it should be opened by a safety function.
- **Sensor failure handling:** a failed or detached sensor can read low, so the PID demands full power. Use validity checks, a separate high-limit sensor, and loop-break detection.
- **Standards:** requirements for ovens and electric heating equipment come from standards such as NFPA 86 (industrial ovens and furnaces) and the IEC/EN 60519 electroheat series, depending on jurisdiction. A documented risk assessment sets the required safety measures.

#### Fault and Alarm Table

| Code | Condition | Action |
| --- | --- | --- |
| 0x0001 | Sensor signal outside valid range | Fault, outputs off |
| 0x0002 | High-limit thermostat open | Fault, outputs off |
| 0x0004 | E-stop | Fault, outputs off |
| 0x0008 | Software over-temperature (above 120 °C) | Fault, outputs off |
| Warning | Deviation beyond band after ramp, longer than delay | Beacon on, loop continues |

#### Loop-Break and Heater-Failure Detection

These are not implemented in the example program but are standard additions. A loop-break alarm triggers when the output remains saturated near 100 % for a configurable time (on the order of the process time constant [Inference]) while the PV changes by less than a small threshold. Possible causes include a failed heater element, blown fuse, open contactor, or detached sensor. A current transformer on the heater circuit provides direct element-failure detection.

---

### HMI Design

#### Faceplate Contents

| Element | Purpose |
| --- | --- |
| PV, active SP, target SP, output % | Core loop status |
| Mode selector (Off, Manual, Auto, Tune) | Operator command with confirmation for changes |
| Ramp rate field | Setpoint ramp configuration |
| Manual output field | Enabled only in Manual |
| Gains $K_p$, $T_i$, $T_d$ | Visible to all, editable only by authorized users |
| Auto-tune results panel | Shows proposed values and a deliberate "Apply" action |
| Alarm banner | Fault code, deviation warning, timestamps |
| Trend | PV, SP, and output on shared time axis |

#### Guidelines

- Show the trend of PV, SP, and output together, because tuning problems are usually visible there at a glance.
- Display saturation (output at limit) clearly so the operator understands why the PV is not following.
- Restrict tuning-parameter changes by user level and log them.
- Never place safety functions behind an HMI-only control.
- Follow an alarm-management practice such as ISA-18.2, and apply ISA-101 principles for restrained, consistent display design.

---

### Simulation and Testing

#### Simulated Plant

This program models the example oven as FOPDT with dead time. It reads the SSR output and writes the analog input. Remove it before connecting real I/O.

```iecst
PROGRAM PRG_ThermalSim
VAR
    rTs_s      : REAL := 0.1;       // set to the actual task period
    rK_CperPct : REAL := 0.8;
    rTau_s     : REAL := 300.0;
    rTheta_s   : REAL := 20.0;
    rAmbient_C : REAL := 25.0;
    aDelay     : ARRAY[0..999] OF REAL;
    iWr, iDelay, iRd : DINT;
    rTemp_C    : REAL := 25.0;
    rPowerPct  : REAL;
END_VAR

iDelay    := LIMIT(0, REAL_TO_DINT(rTheta_s / rTs_s), 999);
rPowerPct := SEL(GVL_IO.Q_HeaterSSR, 0.0, 100.0);

aDelay[iWr] := rPowerPct;
iRd := (iWr - iDelay + 1000) MOD 1000;

rTemp_C := rTemp_C + rTs_s / rTau_s
         * (rAmbient_C + rK_CperPct * aDelay[iRd] - rTemp_C);

iWr := (iWr + 1) MOD 1000;

GVL_IO.I_TT_Raw    := REAL_TO_INT(5530.0 + rTemp_C / 200.0 * 22118.0);
GVL_IO.I_HiLimitOK := (rTemp_C < 130.0);
GVL_IO.I_EStopOK   := TRUE;
```

The model can be extended with sensor noise, a changing ambient temperature, or a changing gain to emulate a door opening.

#### Test Case Matrix

| ID | Scenario | Expected result |
| --- | --- | --- |
| TC-01 | Open-loop step, output 20 % to 30 % | Fitted $K \approx 0.8$, $\tau \approx 300$ s, $\theta \approx 20$ s |
| TC-02 | Setpoint step 25 to 60 °C with ramp disabled | Output saturates at 100 % initially, comes off before PV reaches SP, small overshoot |
| TC-03 | Ramp at 5 °C/min | PV trails SP by roughly the predicted 1.8 °C during the ramp, no deviation alarm |
| TC-04 | Load disturbance (increase simulated loss) | PV dips and recovers with no steady-state offset |
| TC-05 | Manual to Auto switch at steady state | Output changes by no more than a small amount at the switch (bumpless) |
| TC-06 | Sensor wire break (raw count to 0) | Fault 0x0001 and SSR off within one scan |
| TC-07 | Raise simulated gain to force over-temperature | Fault 0x0008 at 120 °C |
| TC-08 | Thermostat input opens | Contactor and SSR drop immediately, fault 0x0002 |
| TC-09 | Auto-tune from ambient, SP 60 °C, bias 40 %, amplitude 20 % | Completes with $K_u$ near 30 %/°C and $P_u$ near 80 s (within estimate error) |
| TC-10 | Auto-tune with bias that does not bracket hold output (bias 10 %, amplitude 5 %) | Fails after timeout, outputs off |
| TC-11 | E-stop during Auto | Outputs off, fault latched, reset blocked until E-stop is healthy |
| TC-12 | Edit $K_p$ online in Auto | Output steps only by the proportional change, integral term unaffected |
| TC-13 | Power cycle | Tuning parameters retained, mode returns to Off |

**Output**

A passing TC-02 trace shows the output at 100 % during the initial ramp-up, then dropping smoothly before the setpoint is reached. A failing (wound-up) trace shows the output staying at 100 % until the PV crosses the setpoint, followed by a large overshoot.

---

### Commissioning Procedure

1. **Safety verification:** confirm the hardwired thermostat trips at its rated temperature, the E-stop removes heater power independently of the PLC, and the series contactor opens when commanded.
2. **Sensor verification:** check the RTD against a reference thermometer or dry-block calibrator at low, mid, and high points, and confirm the wiring (3-wire) and scaling.
3. **I/O checkout:** test the contactor and SSR commands in Manual at low duty, confirming heater current and no unexpected heating.
4. **Open-loop step test:** hold a steady output, apply a step, and fit $K$, $\tau$, and $\theta$.
5. **Initial tuning:** compute gains by the chosen method (a PI from SIMC is a conservative start).
6. **Closed-loop validation:** run setpoint steps and ramps, observing overshoot, settling, and output activity.
7. **Saturation check:** perform a large setpoint step and confirm anti-windup behavior.
8. **Disturbance check:** open the door briefly or insert a load and watch recovery.
9. **Fault tests:** execute TC-06 through TC-11 on the real equipment where safe.
10. **Documentation:** archive the final parameters, calibration records, and trend captures.

---

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Sustained oscillation | Gain too high, integral too strong, excessive dead time, sensor lag | Lower $K_p$, raise $T_i$, check sensor placement and filter |
| Slow approach, long settling | Gain too low or integral too weak | Raise $K_p$ or lower $T_i$ gradually |
| Large overshoot after warm-up | Integrator windup, setpoint step too large | Anti-windup active, use ramp or $b < 1$ |
| Persistent offset | Integral disabled, saturation, undersized heater | $T_i$ setting, output at limit, heater power budget |
| Noisy, twitchy output | Derivative too high, no filtering, noisy sensor | Reduce $T_d$, raise filter time, check wiring and shielding |
| Output stuck at 100 % | Heater undersized, ramp too fast, failed sensor, open heater circuit | Loop-break check, heater current, sensor reading |
| Output hunting at steady state | Coarse duty resolution, SSR period too long | Time-proportioning resolution, period and scan time |
| PV jumps or drifts | Loose RTD terminal, ground loop, lead resistance | Raw counts at idle, wiring type, shield grounding |
| Bump when switching to Auto | Integrator not tracking | Verify tracking logic, same limits used in both modes |
| Auto-tune fails | Bias does not bracket hold output, hysteresis below noise, test started unsettled | Bias, amplitude, hysteresis, starting condition |

---

### Advanced Techniques

- **Feedforward:** add a model-based output term $u_{ff} = (SP - T_{amb})/K$ so the PID only trims the remaining error. It speeds up setpoint response and reduces the integrator workload.
- **Split-range heat/cool:** run the PID with limits of −100 % to +100 %. Positive output drives heating, and negative output drives cooling (a fan or valve), with scaling to compensate for different actuator gains and a small deadband to avoid switching between them.
- **Cascade control:** an outer loop controls product temperature and sets the setpoint of a fast inner loop on heater-element temperature. This improves disturbance rejection when the heater is far faster than the product.
- **Dead-time compensation (Smith predictor):** useful when $\theta/\tau$ is large, with the caveat that it depends on an accurate model [Inference].
- **Gain scheduling:** store different gains for different temperature ranges to handle nonlinearity.
- **Multi-zone control:** several loops with coupled thermal zones may need decoupling or staggered start-up to limit peak current.
- **Auto-tune variants:** step-response and adaptive tuning methods exist in many vendor packages, and results should always be validated.
- **Model predictive control:** an option for strongly interacting or constrained thermal systems.

---

### Vendor Implementations

Most PLC platforms provide built-in PID functions. Names and parameter semantics vary by version, so verify against the vendor documentation.

| Platform | Typical blocks (verify per version) |
| --- | --- |
| Siemens S7-1200/1500 | `PID_Compact` (with pretuning and fine tuning), `PID_Temp` for heating/cooling |
| Rockwell Studio 5000 | `PIDE` (enhanced PID function block), legacy `PID` instruction, with an auto-tune tool |
| CODESYS-based controllers | PID blocks in the Util library |
| Omron | `PIDAT` (PID with auto-tuning) |

Before reusing parameters between systems, confirm the algorithm form (parallel or ideal), the units of $T_i$ (seconds, minutes, or repeats per minute), whether gain is in engineering units or normalized, whether derivative acts on error or PV, and whether the block is reverse-acting by flag or by negative gain. Dedicated temperature-controller modules and stand-alone controllers are a separate option when the PLC scan time or integration effort is a concern.

---

### Common Pitfalls

- Tuning before verifying sensor scaling, filtering, and actuator behavior.
- Using derivative on error, which produces output spikes on every setpoint change.
- Omitting anti-windup in a heating-only process, causing large overshoot after warm-up.
- Running the PID from a variable scan time, so $T_s$ in the equations is wrong.
- Neglecting duty-cycle resolution in time proportioning, which causes hunting around the setpoint.
- Treating a lost or broken sensor signal as a valid low reading.
- Relying on the PLC program alone for over-temperature protection.
- Ramping the setpoint faster than the heater can follow, so the output saturates and the loop falls behind.
- Applying auto-tune results without review, or running the relay test with a bias that cannot bracket the hold output.
- Using a deviation alarm during setpoint ramps, causing nuisance alarms from normal tracking lag.
- Copying PID parameters between platforms with different algorithm forms or units.

---

**Conclusion**

Temperature control with PID is a compact case study in practical control engineering. A good result depends on a validated measurement, a well-understood thermal process, an actuator with enough resolution, and a PID implementation that handles saturation and mode changes gracefully. Identifying the FOPDT parameters from a step test gives tuning values that can be derived and justified, and relay auto-tuning provides a confirming estimate. Layering a setpoint ramp, loop and deviation alarms, and independent hardware protection around the PID loop turns the basic algorithm into a controller that is safe and maintainable. Validating on a simulated plant first, then commissioning with calibrated instruments, gives a repeatable path from design to a working installation.

**Related Topics**

- Cascade, ratio, and split-range control strategies
- Smith predictor and dead-time compensation
- Cohen–Coon, IMC, and frequency-domain (gain/phase margin) tuning
- Feedforward and disturbance-observer techniques
- Thermocouple measurement, cold-junction compensation, and RTD wiring
- SCR power controllers and phase-angle/burst-fire firing
- Alarm management (ISA-18.2) and HMI design (ISA-101)
- Safety instrumented functions for heating equipment (NFPA 86, IEC 61511, ISO 13849)
- Multi-zone thermal control and decoupling
- Data logging, trend analysis, and loop performance monitoring