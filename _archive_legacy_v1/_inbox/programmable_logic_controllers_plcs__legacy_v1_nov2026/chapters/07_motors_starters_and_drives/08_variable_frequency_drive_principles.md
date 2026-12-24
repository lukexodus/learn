## Variable Frequency Drive Principles


### Purpose and Scope

A **variable frequency drive (VFD)**, also called an adjustable frequency drive (AFD), adjustable speed drive (ASD), or inverter, converts fixed-voltage, fixed-frequency AC supply power into AC power of variable voltage and variable frequency. This lets the speed and torque of an AC induction motor be controlled continuously. The drive rectifies the supply to DC, stores energy on a DC bus, and synthesises a three-phase output with an inverter using pulse-width modulation (PWM).

This reference covers induction motor speed fundamentals, drive architecture, PWM synthesis, control methods (V/Hz, sensorless vector, closed-loop vector, direct torque control), torque and power regions, fan and pump energy savings, braking and regeneration, line-side and motor-side effects, sizing, wiring and EMC, control interfaces, PLC integration (including a Structured Text function block), safety functions, commissioning, and troubleshooting.

**Key Points**

- Induction motor speed is set mainly by supply frequency. Magnetic flux is set by the ratio of voltage to frequency, so the drive must change voltage and frequency together to keep flux, and therefore torque capability, roughly constant.
- Below base speed the motor operates in a constant-torque region (constant V/Hz). Above base speed the drive output voltage is limited, so flux weakens and torque falls roughly in proportion to $1/\text{speed}$ (constant-power region).
- For centrifugal fans and pumps, power varies roughly with the cube of speed, so modest speed reductions give large energy savings.
- A standard diode-rectifier drive cannot return energy to the supply. Decelerating a high-inertia load raises the DC bus voltage, so it needs a braking chopper and resistor, a regenerative front end, or a controlled (extended) deceleration time.
- The PWM output produces high dv/dt, harmonics, common-mode voltage, and possible reflected-wave overvoltage at the motor. Cable, motor insulation, bearing, and EMC practices must account for this.
- Safety stop functions (STO, SS1) must come from certified drive safety features or external safety devices. Ordinary stop commands from a PLC are not safety functions.
- Parameter names, defaults, terminals, and behaviours differ between manufacturers and firmware versions. Always verify against the drive manual and the applicable electrical code edition.

---

### Induction Motor Fundamentals

#### Synchronous Speed and Slip

The stator winding creates a rotating magnetic field with synchronous speed:

$$n_s = \frac{120\,f}{P}$$

where $n_s$ is in rpm, $f$ is the supply frequency in Hz, and $P$ is the number of poles. The rotor turns slightly slower than the field, and the difference is the slip:

$$s = \frac{n_s - n}{n_s}, \qquad n = n_s(1 - s)$$

| Poles | Synchronous speed at 60 Hz (rpm) | Synchronous speed at 50 Hz (rpm) |
| --- | --- | --- |
| 2 | 3600 | 3000 |
| 4 | 1800 | 1500 |
| 6 | 1200 | 1000 |
| 8 | 900 | 750 |

Changing $f$ with the drive shifts $n_s$ proportionally. The actual shaft speed is $n_s$ minus the slip speed, and the slip speed depends mainly on load torque.

#### Flux, Voltage, and Frequency

The stator voltage of an induction motor is approximately proportional to frequency and air-gap flux:

$$V \approx 4.44\, f\, N\, \Phi$$

where $N$ is the number of effective turns and $\Phi$ is the air-gap flux per pole. Rearranging gives $\Phi \propto V/f$. Holding $V/f$ constant keeps flux constant, which keeps the torque capability roughly constant. If voltage is not reduced with frequency, the iron saturates and the motor draws excessive magnetising current. If voltage is reduced too much, flux falls and so does available torque.

#### Torque and Power Relationships

$$T = \frac{P}{\omega} = 9550\,\frac{P_{kW}}{n_{rpm}}\ \text{N·m}$$

**Example**

A 37 kW, 4-pole, 400 V, 50 Hz motor has a nameplate speed of 1480 rpm.

- Rated slip: $(1500 - 1480)/1500 = 1.33\%$.
- Rated torque: $9550 \times 37 / 1480 \approx 238.8$ N·m.
- Volts per hertz: $400 / 50 = 8.0$ V/Hz.
- At 25 Hz with constant V/Hz, the drive supplies $25 \times 8.0 = 200$ V. Synchronous speed is 750 rpm. At rated torque the slip speed is about 20 rpm, so shaft speed is about 730 rpm.
- Shaft power at 25 Hz and rated torque: $238.8 \times 730 / 9550 \approx 18.3$ kW, about half of rated power.

[Inference: the constant slip-speed approximation holds for a fixed torque while V/Hz is constant. Actual values depend on motor design and drive control mode.]

---

### Drive Architecture

A general-purpose low-voltage VFD is a **voltage source inverter (VSI)** with three power stages:

1. **Rectifier (converter):** converts AC to DC. Most drives use a six-diode three-phase bridge.
2. **DC bus (link):** smooths the DC with capacitors, often with a DC choke, and acts as the energy reservoir.
3. **Inverter:** six IGBTs (or MOSFETs or other power semiconductors in some ratings) switch the DC bus onto the motor terminals to build the output waveform.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="sans-serif" font-size="12">
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">VFD Power Conversion Stages (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<rect x="20" y="90" width="100" height="70" />
<rect x="160" y="90" width="110" height="70" />
<rect x="310" y="90" width="130" height="70" />
<rect x="480" y="90" width="110" height="70" />
<rect x="630" y="90" width="110" height="70" />
<rect x="310" y="210" width="130" height="50" />
<rect x="150" y="210" width="110" height="50" />
<rect x="150" y="285" width="440" height="40" stroke-dasharray="6,4" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="120" y1="125" x2="158" y2="125" marker-end="url(#vfdArrow)" />
<line x1="270" y1="125" x2="308" y2="125" marker-end="url(#vfdArrow)" />
<line x1="440" y1="125" x2="478" y2="125" marker-end="url(#vfdArrow)" />
<line x1="590" y1="125" x2="628" y2="125" marker-end="url(#vfdArrow)" />
<line x1="375" y1="160" x2="375" y2="208" marker-end="url(#vfdArrow)" />
<line x1="310" y1="235" x2="262" y2="235" marker-end="url(#vfdArrow)" />
<line x1="535" y1="285" x2="535" y2="162" stroke-dasharray="5,4" marker-end="url(#vfdArrow)" />
<polyline points="685,160 685,305 592,305" stroke-dasharray="5,4" marker-end="url(#vfdArrow)" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="70" y="120">3-phase AC</text>
<text x="70" y="138">fixed V and f</text>
<text x="215" y="120">Rectifier</text>
<text x="215" y="138">AC to DC</text>
<text x="375" y="115">DC bus</text>
<text x="375" y="133">choke + capacitors</text>
<text x="375" y="150" font-size="11">about 1.35 x line voltage</text>
<text x="535" y="120">Inverter</text>
<text x="535" y="138">IGBT PWM</text>
<text x="685" y="120">Motor</text>
<text x="685" y="138">variable V and f</text>
<text x="375" y="240">Brake chopper</text>
<text x="205" y="240">Brake resistor</text>
<text x="370" y="309">Control: PWM, V/Hz or vector, protection, I/O, fieldbus</text>
</g>
<g fill="currentColor" font-size="11">
<text x="543" y="250">gate signals</text>
<text x="693" y="240">current feedback</text>
</g>
</svg>

#### Rectifier Stage

A six-pulse diode bridge on a line-to-line RMS voltage $V_{LL}$ produces an average DC output of:

$$V_{dc} \approx 1.35\,V_{LL}$$

and a peak of about $\sqrt{2}\,V_{LL} \approx 1.414\,V_{LL}$. With a lightly loaded capacitor bank the bus approaches the peak value.

| Supply (line-to-line) | Approximate DC bus (average) | Approximate DC bus (no-load peak) |
| --- | --- | --- |
| 230 V | 311 V | 325 V |
| 400 V | 540 V | 566 V |
| 480 V | 648 V | 679 V |

Typical features of the input stage:

- **Precharge circuit:** a resistor or thyristor circuit limits the capacitor charging current at power-up. Frequent switching of the input contactor can wear this circuit, so follow the manufacturer's limit on power cycles (many drives specify a minimum interval between power-ups [vendor-specific]).
- **DC choke and/or AC line reactor:** reduce harmonic current and limit inrush and surge stress.
- **Controlled rectifiers:** drives with thyristor or IGBT front ends can regulate the DC bus and, with an active front end, return energy to the supply.

#### DC Bus

The capacitors hold the bus voltage steady against the pulsating rectifier output and the switching demand of the inverter. The bus is also the monitoring point for **undervoltage** (supply sag, phase loss) and **overvoltage** (regeneration, supply surges) protection. The bus holds hazardous voltage after the supply is removed, so allow the time stated on the drive label and confirm that the voltage is gone before servicing.

#### Inverter Stage

The inverter has three phase legs, each with an upper and lower switch. A leg connects its output to the positive or negative DC rail, and the two switches in a leg must never conduct simultaneously (shoot-through). A short **dead time** between turn-off of one switch and turn-on of the other prevents this. Dead time causes small voltage errors, which are especially visible at low speed, and most drives apply dead-time compensation.

---

### PWM Voltage Synthesis

#### Sine-Triangle PWM

A sinusoidal reference at the desired output frequency is compared with a high-frequency triangular carrier. When the reference exceeds the carrier, the upper switch of that phase turns on. The result is a train of constant-amplitude pulses whose width varies sinusoidally. The motor winding inductance smooths the current, so the motor current is nearly sinusoidal although the voltage is a pulse train.

The **modulation index** is $m = \hat V_{ref} / \hat V_{carrier}$. In the linear range ($m \le 1$) the fundamental phase voltage peak and line-to-line RMS are:

$$\hat V_{ph} = m\,\frac{V_{dc}}{2}, \qquad V_{LL,rms} = \frac{\sqrt{3}}{2\sqrt{2}}\,m\,V_{dc} \approx 0.612\,m\,V_{dc}$$

#### Space Vector PWM (SVPWM)

Space vector modulation treats the three-phase voltages as a rotating vector and selects switching states to approximate it. It extends the linear range to $m = 2/\sqrt{3} \approx 1.155$, which gives a maximum fundamental of:

$$V_{LL,max} \approx 0.707\,V_{dc}$$

With $V_{dc} \approx 1.35\,V_{LL,in}$, the maximum output is about $0.955\,V_{LL,in}$, so a drive typically cannot deliver full input voltage to the motor. [Inference: actual output is slightly lower after semiconductor and filter voltage drops, and depends on the bus voltage under load.]

#### Carrier (Switching) Frequency

| Carrier frequency | Effect |
| --- | --- |
| Lower (for example 2 to 4 kHz) | Lower switching losses and heat, lower EMI, audible motor noise, higher current ripple |
| Higher (for example 8 to 16 kHz) | Quieter motor, smoother current, higher drive losses (so output current derating), higher EMI, more switching events per second in the cable |

Default carrier frequency and derating curves depend on drive power class and model. Check the manual.

#### Output Waveform Characteristics

- The output voltage is a pulse train with steep edges (dv/dt, often kilovolts per microsecond at the drive terminals).
- Motor current is nearly sinusoidal with high-frequency ripple.
- The sum of the three phase voltages is not zero, which creates **common-mode voltage** (discussed under motor-side effects).

---

### Control Methods

| Method | Principle | Typical speed range and accuracy [typical, vendor-specific] | Typical uses |
| --- | --- | --- | --- |
| **Scalar V/Hz (V/f)** | Voltage proportional to frequency, no current-based torque loop | About 10:1 speed range, speed regulation set by slip (about 1 to 3%) unless slip compensation is used | Fans, pumps, conveyors, multi-motor operation from one drive |
| **Sensorless (open-loop) vector** | Motor model estimates flux and torque current from measured currents and voltages | About 50:1 to 200:1, regulation about 0.5% or better, torque control possible | General industrial machinery, mixers, extruders, conveyors |
| **Closed-loop (flux) vector** | Encoder or resolver provides speed feedback to a field-oriented controller | 1000:1 or more, full torque at zero speed, regulation under 0.1% | Hoists, winders, machine tools, precise speed or torque |
| **Direct torque control (DTC)** | Direct selection of switching states from torque and flux error | Fast torque response, with or without encoder | High-dynamic applications [vendor-specific implementation] |

#### Scalar V/Hz Control

The controller commands voltage according to a V/f profile and does not directly control torque.

- **Linear profile:** constant torque loads.
- **Square-law (quadratic) profile:** voltage proportional to $f^2$, which reduces flux at lower speeds and saves energy for centrifugal loads whose torque falls with speed squared.
- **Custom multi-point profiles:** manual voltage points at selected frequencies.
- **Voltage boost:** adds voltage at low frequency to compensate for stator resistance drop, which otherwise reduces flux and torque at low speed. Excess boost causes overcurrent, overheating, and noise.
- **Slip compensation:** raises output frequency as load current rises to reduce load-dependent speed droop.
- **Skip frequencies:** bands that the drive passes through quickly to avoid mechanical resonance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="11">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Typical V/Hz Output Profile (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="60" x2="620" y2="60" />
<line x1="70" y1="180" x2="620" y2="180" />
<line x1="161.7" y1="60" x2="161.7" y2="300" />
<line x1="253.3" y1="60" x2="253.3" y2="300" />
<line x1="436.7" y1="60" x2="436.7" y2="300" />
<line x1="620" y1="60" x2="620" y2="300" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="70" y1="300" x2="620" y2="300" />
<line x1="70" y1="300" x2="70" y2="60" />
</g>
<line x1="70" y1="300" x2="436.7" y2="60" stroke="currentColor" stroke-opacity="0.6" stroke-width="1.5" stroke-dasharray="6,4" />
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="70,276 161.7,240 436.7,60 620,60" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="318">0</text>
<text x="161.7" y="318">15</text>
<text x="253.3" y="318">30</text>
<text x="436.7" y="318">60 (base)</text>
<text x="620" y="318">90</text>
<text x="345" y="345">Output frequency (Hz)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="304">0</text>
<text x="62" y="184">50%</text>
<text x="62" y="64">100%</text>
</g>
<text x="16" y="180" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 180)">Output voltage (% of rated)</text>
<text x="90" y="110" fill="currentColor">Constant torque region (constant V/Hz)</text>
<text x="445" y="85" fill="currentColor">Field weakening (constant power)</text>
<text x="180" y="272" fill="currentColor">Low-speed voltage boost</text>
<line x1="470" y1="240" x2="500" y2="240" stroke="#1565c0" stroke-width="2.5" />
<text x="506" y="244" fill="currentColor">Actual output profile</text>
<line x1="470" y1="262" x2="500" y2="262" stroke="currentColor" stroke-opacity="0.6" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="506" y="266" fill="currentColor">Ideal constant V/Hz line</text>
</svg>

#### Vector Control

Vector (field-oriented) control resolves the stator current into two components. The **flux-producing** component (d-axis) sets magnetic flux, and the **torque-producing** component (q-axis) sets torque. Controlling these independently gives the dynamic behaviour of a separately excited DC motor. The controller needs accurate motor parameters, so an **autotune** routine (stationary or rotating) measures stator resistance, leakage inductance, and magnetising inductance. A rotating autotune normally requires the motor uncoupled from the load. Poor motor data is the most common reason for unstable or inaccurate vector control.

Closed-loop vector control adds an encoder, which allows full torque at zero speed and precise speed regulation. Sensorless vector control works well above a few hertz, but it loses accuracy near zero speed. [Inference: low-speed limits depend on motor and drive model.]

---

### Torque, Power, and Speed Regions

Below base frequency the drive keeps $V/f$ constant, so flux and available torque stay roughly constant (**constant-torque region**) and power rises linearly with speed. At base frequency the output voltage reaches its maximum. Above base frequency the drive raises frequency at a fixed voltage, so flux falls as $1/f$ (**field weakening**). Available torque then falls roughly as $1/\text{speed}$ while power stays about constant (**constant-power region**).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="11">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Available Torque and Power versus Speed (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="100" x2="620" y2="100" />
<line x1="70" y1="200" x2="620" y2="200" />
<line x1="253.3" y1="60" x2="253.3" y2="300" />
<line x1="620" y1="60" x2="620" y2="300" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="70" y1="300" x2="620" y2="300" />
<line x1="70" y1="300" x2="70" y2="60" />
</g>
<line x1="436.7" y1="60" x2="436.7" y2="300" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="6,4" />
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="70,100 436.7,100 473.4,118.2 528.3,140 620,166.7" />
<polyline fill="none" stroke="#2e7d32" stroke-width="2.5" points="70,300 436.7,100 620,100" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="318">0</text>
<text x="253.3" y="318">50</text>
<text x="436.7" y="318">100 (base)</text>
<text x="620" y="318">150</text>
<text x="345" y="345">Motor speed (% of base speed)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="304">0</text>
<text x="62" y="204">50%</text>
<text x="62" y="104">100%</text>
</g>
<text x="16" y="180" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 180)">Torque or power (% of rated)</text>
<text x="100" y="85" fill="currentColor">Constant torque</text>
<text x="445" y="85" fill="currentColor">Constant power (field weakening)</text>
<line x1="100" y1="240" x2="130" y2="240" stroke="#1565c0" stroke-width="2.5" />
<text x="136" y="244" fill="currentColor">Available torque</text>
<line x1="100" y1="262" x2="130" y2="262" stroke="#2e7d32" stroke-width="2.5" />
<text x="136" y="266" fill="currentColor">Available power</text>
</svg>

**Example (continuing the 37 kW, 400 V, 50 Hz motor)**

At 75 Hz (1.5 times base frequency) the drive output voltage is limited to about 400 V, so $V/f = 5.33$ V/Hz, which is 67% of the rated flux.

- Approximate available torque: $238.8 / 1.5 \approx 159$ N·m.
- Approximate speed: $\approx 2250 - 20 = 2230$ rpm.
- The motor breakdown torque falls roughly with the square of frequency in field weakening, so at 1.5 times base frequency it is about 44% of its base-frequency value. With a typical breakdown torque of 2 to 3 times rated torque, a margin remains, but it shrinks quickly at higher speed. Standard motors are often limited to roughly 1.5 to 2 times base speed in constant-power operation [Inference: confirm with the motor manufacturer].
- Check the motor's maximum mechanical speed (bearings, rotor balance, fan) before running above base speed.

**Cooling at low speed**

A totally enclosed fan-cooled (TEFC) motor has a shaft-mounted fan, so airflow drops with speed. Continuous constant-torque operation at low speed can overheat the motor even at or below rated current. Options include an oversized motor, a separate constant-speed blower (TEBC), or a motor designed for wide constant-torque speed range. Direct temperature sensing (PTC or Pt100) is strongly recommended. [Inference: the safe low-speed torque depends on motor design, so use the motor manufacturer's derating curve.]

---

### Fans and Pumps: Affinity Laws and Energy

For centrifugal fans and pumps (speed $N$, flow $Q$, head or pressure $H$, power $P$), the affinity laws give:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

**Example**

A 22 kW pump needs 80% of rated flow.

- At 80% speed the power is $22 \times 0.8^3 = 22 \times 0.512 \approx 11.3$ kW (shaft power).
- Head at 80% speed is $0.8^2 = 64\%$ of full-speed head.
- Throttling with a valve at full speed would use considerably more power than the speed-controlled case, so the saving is the difference. For 6000 operating hours a year, a reduction of about 10 kW at the shaft equals roughly 60,000 kWh per year before drive losses (a few percent).

[Inference: the cube law applies to systems with predominantly friction head. For systems with high static head, the achievable saving is lower and a minimum speed is needed to overcome static head. Real savings depend on the system curve, motor and drive efficiency, and operating profile.]

---

### Acceleration, Deceleration, Braking, and Regeneration

#### Ramps

The drive limits the rate of change of its output frequency using **acceleration and deceleration ramp times** (the time to go from zero to maximum frequency, or between two defined frequencies). A linear ramp is the default. **S-curve** ramps round the start and end of each ramp to reduce jerk on the mechanics.

- If the acceleration ramp is too short, the motor needs more current than the drive can supply, and the drive can trip on overcurrent or, with a current limit function, will extend the ramp.
- If the deceleration ramp is too short, the load returns energy to the DC bus, and the drive can trip on **DC bus overvoltage**.

#### Where the Energy Goes

When the motor is driven above synchronous speed (deceleration, overhauling loads), it acts as a generator and pushes energy into the DC bus. A diode-rectifier front end cannot return that energy to the supply, so the bus voltage rises. The options are:

| Method | Description | Notes |
| --- | --- | --- |
| Extend deceleration time | Slows the energy return | Cheapest, but increases stopping time |
| Overvoltage controller (bus voltage regulation) | Drive automatically stretches the deceleration or raises frequency to hold the bus below its limit | Common drive feature, name varies by vendor |
| Flux braking (increased flux or overexcitation) | Increases motor losses to absorb energy | Heats the motor, limited braking torque |
| DC injection braking | Injects DC current into the stator to create a stationary field | Stops at low speed, high motor heating |
| Braking chopper and resistor | A switch (the chopper) connects a resistor across the bus when voltage exceeds a threshold, which dissipates the energy as heat | Common for cyclic, high-inertia, or overhauling loads |
| Common DC bus | Several drives share a DC bus so that one motor's regenerated energy is used by another | Needs engineering of fusing and precharge |
| Regenerative front end (active front end, AFE) or regenerative unit | Returns energy to the supply | Higher cost, lower harmonics with an AFE, best for continuous regeneration |

#### Braking Resistor Sizing

The kinetic energy of a rotating system is:

$$E = \tfrac{1}{2} J \omega^2, \qquad \omega = \frac{2\pi n}{60}$$

For a linear deceleration to zero speed in time $t_d$, the average braking power is $E / t_d$ and the peak power at the start of deceleration is about twice that. The resistor value for a desired peak power at the chopper's on-threshold voltage $V_{brk}$ is:

$$R \approx \frac{V_{brk}^2}{P_{peak}}$$

**Example**

A 15 kW motor with total inertia $J = 0.5$ kg·m² (motor plus load) decelerates from 1480 rpm to standstill in 5 s.

- $\omega = 2\pi \times 1480 / 60 \approx 155$ rad/s.
- $E = 0.5 \times 0.5 \times 155^2 \approx 6.0$ kJ.
- Average braking power $\approx 6000 / 5 = 1.2$ kW. Peak power $\approx 2.4$ kW.
- With $V_{brk} \approx 780$ V (typical of some 400 V class drives [drive-specific]): $R \approx 780^2 / 2400 \approx 253\ \Omega$. Peak resistor current is $780 / 253 \approx 3.1$ A.
- If this stop happens once per minute, the average resistor power is $6000 / 60 = 100$ W.

Confirm the result against the drive's minimum allowed resistance, the chopper's current rating, and the resistor's energy (pulse) rating. Mechanical losses and motor losses absorb part of the energy, so this is a conservative estimate. Fit a thermal protection contact or relay on the resistor, since a failed chopper in the on state can overheat it.

---

### Line-Side Effects

#### Harmonics

A six-pulse diode rectifier draws non-sinusoidal current in pulses near the voltage peaks. The characteristic harmonic orders are:

$$h = 6k \pm 1 \quad (k = 1, 2, 3, \ldots) \;\Rightarrow\; 5, 7, 11, 13, 17, 19, \ldots$$

| Mitigation | Typical effect on current distortion (THDi) [typical, installation-dependent] |
| --- | --- |
| No reactor | Often very high (tens of percent) on stiff supplies |
| 3% to 5% AC line reactor or DC choke | Commonly cuts THDi roughly in half |
| 12-pulse (phase-shifting transformer, two rectifiers) | Roughly 10% to 15% |
| 18-pulse | Roughly 5% |
| Active front end or active harmonic filter | Under 5% |
| Passive harmonic filter | Depends on design and load |

Harmonic limits at the point of common coupling (PCC) are defined by standards such as IEEE 519 (see Standards). Compliance depends on the total harmonic load at the PCC and the supply short-circuit capacity, not on one drive alone.

#### Power Factor

A drive with a DC bus capacitor has a **displacement power factor** near unity (often about 0.95 to 0.98), because the rectifier draws current in phase with the voltage. The true power factor is lower because of harmonic distortion. Power factor correction capacitors on the drive input are generally not needed and can resonate with the harmonics. [Verify with the manufacturer before installing capacitors near drives.]

#### Supply Disturbances

- **Voltage unbalance** causes uneven rectifier current and may overheat the diodes and capacitors.
- **Phase loss** reduces DC bus ripple capability. Many drives detect it.
- **Voltage sags and dips** lower the DC bus. Many drives offer **ride-through** (kinetic buffering using regenerated energy) or restart after a dip.
- **Supply short-circuit capacity (stiffness):** a very stiff supply (large transformer relative to drive rating) produces high inrush and surge stress, so a reactor is recommended. A very weak supply (generator) can be distorted by the drive current.
- **Leakage currents:** the EMC filter capacitors and cable capacitance produce touch current, which can exceed 3.5 mA, so protective earth requirements are stricter. Where a residual current device (RCD) is used, it typically must be suitable for drives with DC components (Type B or equivalent). [Verify against the drive manual and local code.]

---

### Motor-Side Effects

#### Reflected-Wave Voltage and Insulation Stress

The fast PWM edges travel down the motor cable. A cable behaves like a transmission line, and the impedance mismatch at the motor reflects the wave back, which can raise the peak voltage at the motor terminals up to about twice the DC bus voltage (about 1300 to 1400 V peak on a 480 V class system). The effect increases with:

- cable length (beyond a critical length that depends on the drive edge rise time),
- shorter rise time (faster IGBTs),
- shorter motor-to-drive spacing in multi-motor arrangements being less affected, but higher carrier frequencies repeating the stress more often.

Mitigations include inverter-duty (inverter-rated) motors with reinforced insulation, output (load) reactors, dv/dt filters, and sine-wave filters. NEMA MG 1 Part 31 specifies insulation capability for definite-purpose inverter-fed motors, for example withstanding peaks up to 1600 V with rise times of 0.1 µs or longer for 600 V and lower ratings. [Verify against the current edition.]

#### Bearing Currents

High-frequency common-mode voltage can couple through the motor to the rotor and discharge through the bearings, which causes pitting and fluting (electrical discharge machining damage). Mitigations include:

- shaft grounding rings or brushes,
- insulated bearings (typically on the non-drive end),
- properly bonded, low-impedance grounding and symmetrical shielded cable,
- common-mode chokes or filters.

#### Motor Heating and Derating

The harmonic content of the PWM current adds losses, and low-speed cooling is reduced (see Torque, Power, and Speed Regions). Use inverter-duty motors, or derate standard motors, and fit temperature sensors in the motor winding. NEMA MG 1 Part 30 and IEC 60034-25 give application guidance.

#### Audible Noise and Resonance

Carrier-frequency noise can be reduced by raising the carrier frequency (at the cost of derating) or by random-PWM options. Mechanical resonance within the operating range can be avoided with skip frequencies.

---

### Drive Topologies and Classes

| Type | Description | Typical use |
| --- | --- | --- |
| **Voltage source inverter (VSI), PWM** | Diode (or controlled) rectifier, capacitor DC bus, IGBT inverter | The dominant low-voltage drive |
| **Current source inverter (CSI)** | Inductor DC link, thyristor or SGCT inverter, nearly sinusoidal current | Large medium-voltage motors, inherently regenerative |
| **Multilevel inverters (neutral-point-clamped, cascaded H-bridge, flying capacitor)** | Several voltage levels at the output to lower dv/dt and harmonics | Medium-voltage drives (typically 2.3 to 13.8 kV) |
| **Cycloconverter** | Direct AC-to-AC conversion using thyristors | Very large, low-speed drives (mills, ship propulsion) |
| **Matrix converter** | Direct AC-to-AC, no DC bus, bidirectional | Applications needing low harmonics and regeneration |
| **Active front end drive** | IGBT rectifier replaces diode bridge | Regeneration and low harmonics |

**Duty ratings:** many drives are rated for **normal duty** (light overload, for example 110% of rated current for 60 s, for fans and pumps) and **heavy duty** (higher overload, for example 150% for 60 s, for conveyors, compressors, and extruders). The same hardware usually carries a larger kW rating in normal duty. [Typical values only. Verify the drive datasheet and IEC 61800-2 definitions.]

---

### Key Parameters

| Parameter group | Typical parameters | Notes |
| --- | --- | --- |
| Motor data | Rated voltage, current (FLA), frequency, speed, power, power factor, number of poles | Enter from the motor nameplate. Required for vector control, overload, and slip compensation. |
| Control mode | V/Hz, sensorless vector, closed-loop vector | Choose by speed range, torque demand, and accuracy. |
| Frequency limits | Minimum frequency, maximum frequency, base frequency | Match to motor and mechanical limits and cooling at low speed. |
| Ramps | Acceleration time, deceleration time, S-curve, stop mode (ramp, coast) | Tune with the load inertia and the braking option. |
| V/Hz shaping | Boost, custom curve points, slip compensation | Scalar mode only (vector modes use motor model). |
| Current limits | Current limit, torque limit | Protects the drive and mechanics. |
| Motor overload | Thermal I²t model, trip class or curve, low-speed derating | Set from motor FLA. See the note on thermal protection below. |
| Carrier frequency | PWM switching frequency | Trade noise against heating and EMI. |
| Skip frequencies | Center and bandwidth | Avoid resonances. |
| Braking | Chopper enable, brake resistor value and power, overvoltage controller | Match the resistor. |
| Restart behaviour | Restart after power loss, auto-reset attempts, flying start (catch a spinning load) | Consider hazards from automatic restart. |
| References and I/O | Reference source (local, analog, fieldbus, preset speeds), analog scaling, digital input functions, relay outputs | Set Local/Remote carefully. |
| Protection | Phase loss, ground fault, undervoltage, overvoltage, PTC or RTD input, stall | Enable and tune per application. |
| Communications | Protocol, address, baud rate, process data mapping, watchdog time and action | Define the failure behaviour. |

**Motor thermal protection:** a drive's electronic overload models heat from the measured current, often with speed-dependent derating. This does not detect blocked ventilation or high ambient temperature, so use PTC or RTD sensors for critical motors. NEC 430.126 addresses overtemperature protection for adjustable-speed-drive systems. [Verify the code edition.]

---

### Sizing and Selection

1. **Motor full-load current, not horsepower:** the drive's continuous output current at the operating conditions must meet or exceed the motor current (nameplate FLA). Motors differ in efficiency, power factor, and design, so kW or hp alone is not reliable.
2. **Duty and overload:** match normal or heavy duty to the load profile. Check the overload current and time for starting and for peaks.
3. **Supply voltage and frequency:** drive voltage class must cover the supply (including tolerance).
4. **Derating for ambient temperature, altitude, and carrier frequency:** typical manufacturer guidance reduces current above about 40 °C ambient and above about 1000 m altitude, for example about 1% per 100 m. [Typical only. Use the datasheet.]
5. **Cable length:** check the maximum motor cable length and whether output filters are required.
6. **Braking requirement:** determine whether a chopper and resistor or regenerative unit is needed.
7. **Control mode and feedback:** encoder options, fieldbus options, and safety options.
8. **Enclosure and cooling:** IP rating, heat loss to be removed from the panel, and air flow. Drive losses are typically in the range of a few percent of rated power. [Inference: confirm with datasheet heat loss values.]
9. **Short-circuit protection and coordination:** the drive manufacturer specifies the upstream fuse or breaker type and the maximum short-circuit current rating (SCCR). NEC 430.122 requires input conductors to be sized for at least 125% of the drive's rated input current for power conversion equipment. [Verify the code edition.]

**Example**

A 400 V, 55 kW (nameplate current 98 A) motor on a conveyor with a 150% start torque requirement for 5 s.

- Choose a drive rated for heavy duty with continuous current of at least 98 A, and 150% (147 A) for at least 60 s overload capability.
- At 45 °C panel ambient with a 40 °C rating threshold, apply the manufacturer's derating, for example 2% per °C [vendor-specific], so $5 \times 2\% = 10\%$ derating. The drive must provide at least $98 / 0.90 \approx 109$ A rated heavy-duty current.
- Confirm the motor cable length (for example 60 m) against the drive limit for the selected carrier frequency.

---

### Wiring, Grounding, and EMC

- **Power cable:** use symmetrical, shielded cable designed for VFD service (three phase conductors, three symmetric earth conductors, and an overall shield), or armoured cable, for the motor connection. Terminate the shield at 360 degrees at both ends with proper glands or clamps.
- **Separate cables:** keep motor cables apart from control, analog, and fieldbus cables. Cross at right angles where unavoidable. Do not run several drives' motor cables in the same bundle with sensitive signals.
- **Grounding:** make a low-impedance, high-frequency connection between the drive, motor, panel, and protective earth. Use short, wide bonding straps and follow the manufacturer's earthing diagram.
- **EMC filters:** an internal or external RFI filter reduces conducted emissions. IEC 61800-3 defines environments (first or second) and categories (C1, C2, C3, C4), so select the filter category for the installation. Internal filter capacitors increase leakage current, and on certain supply systems (IT, corner-grounded delta) the manufacturer may require disconnecting the filter or varistors. [Follow the manual.]
- **Output contactors and disconnects:** switching between drive and motor while the drive is running can damage the inverter. If an output contactor is required (for example for motor selection), interlock it so that it only opens when the drive output is disabled, or use a drive that supports it.
- **Line contactor:** can provide isolation, but should not be used for routine start and stop because of precharge limits. Use the drive's run command for normal start and stop.
- **Terminal torque:** tighten power and control terminals to the specified torque.
- **Analog signals:** use shielded twisted pairs, ground the shield at one end (the drive or PLC end per the manufacturer's guidance), and keep them away from power cables.

---

### Control Interfaces

| Interface | Typical use |
| --- | --- |
| Digital inputs | Run forward, run reverse, stop, reset, preset speed select, jog, external fault, enable, parameter set select |
| Analog inputs | Speed reference (0 to 10 V or 4 to 20 mA), process feedback (PID), torque limit |
| Analog outputs | Output frequency, motor current, torque, power (0 to 10 V or 4 to 20 mA) |
| Relay and transistor outputs | Ready, running, fault, at speed, brake control, warning |
| Pulse or encoder input | Speed feedback for closed-loop vector, or frequency reference |
| Safety inputs | Safe Torque Off (STO) channels and possibly SS1 or other functions |
| Motor sensor inputs | PTC or Pt100 |
| Fieldbus | PROFINET, EtherNet/IP, Modbus TCP or RTU, PROFIBUS DP, CANopen, EtherCAT, BACnet, and others via built-in port or option module |
| Built-in PID | The drive closes a process loop (pressure, flow, level) locally |

#### Control Source and Local/Remote

Most drives distinguish between **Local** (keypad) and **Remote** (terminals or fieldbus) control. Parameter settings select the source of the run command and the speed reference separately. A frequently encountered commissioning problem is the drive receiving a reference from a different source than the one intended.

#### Two-Wire and Three-Wire Start

- **Two-wire:** a maintained signal (switch or PLC output) holds run. The drive may restart automatically when power returns or a fault clears if the signal is still present, which can be a hazard.
- **Three-wire:** a momentary start with a stop in series and a seal-in, so that a new start action is needed after an interruption.

Restart behaviour is governed by machine safety standards (for example NFPA 79 and IEC 60204-1). [Verify the applicable clauses and editions.]

---

### PLC Integration

#### Integration Options

| Method | Description | Typical data |
| --- | --- | --- |
| Hardwired I/O | Digital outputs for run and reset, analog output for speed reference, digital inputs for ready, running, fault | Basic control and status |
| Fieldbus (cyclic process data) | Control word and speed reference from the PLC, status word and actual speed from the drive | Control, status, speed, current, torque, fault code, and more |
| Fieldbus (acyclic parameter access) | Read and write drive parameters | Commissioning, recipes, diagnostics |
| Hybrid | Fieldbus for speed and data, hardwired for STO and emergency stop | Common in critical applications |

Standardised drive profiles include **PROFIdrive** (for PROFIBUS and PROFINET) and **CiA 402** (for CANopen and EtherCAT), and IEC 61800-7 defines a generic interface for profiles. In PROFIdrive the standard speed setpoint is normalised so that hexadecimal 4000 (decimal 16384) corresponds to 100% of the reference speed. Other product families use different scalings. [Verify the scaling and control word bit layout in the drive manual or profile document.]

#### Generic Control and Status Word Pattern

Bit assignments are profile- and manufacturer-specific. The functional pattern is:

| Direction | Typical function |
| --- | --- |
| PLC to drive | Run (enable), stop, reverse, reset fault, enable operation, quick stop or coast, jog, parameter set select, remote control request |
| PLC to drive | Speed reference (normalised integer or engineering units), optional torque limit or ramp override |
| Drive to PLC | Ready, running, fault, warning, at speed (setpoint reached), remote mode active, STO active |
| Drive to PLC | Actual speed or frequency, output current, torque, power, DC bus voltage, drive temperature, last fault code, energy counters |

#### Drive State Behaviour

```mermaid
stateDiagram-v2
    [*] --> NotReady
    NotReady --> Ready: Supply OK, no fault, STO healthy
    Ready --> Accelerating: Run command with reference
    Accelerating --> AtSpeed: Reference reached
    AtSpeed --> Accelerating: Reference increased
    AtSpeed --> Decelerating: Reference decreased
    Decelerating --> AtSpeed: Reference reached
    Accelerating --> Decelerating: Stop command with ramp stop
    AtSpeed --> Decelerating: Stop command with ramp stop
    Decelerating --> Stopped: Output frequency reaches zero
    Stopped --> Ready: Restart delay elapsed
    Accelerating --> Fault: Overcurrent, overload, bus fault
    AtSpeed --> Fault: Overload, ground fault, overtemperature
    Decelerating --> Fault: DC bus overvoltage
    Fault --> Ready: Reset and cause cleared
    Ready --> NotReady: STO active or supply lost
```

#### Control Decision Flow

```mermaid
flowchart TD
    A["Select VFD control method"] --> B{"Load needs high torque near zero speed or precise speed?"}
    B -- "Yes" --> C{"Is an encoder practical?"}
    C -- "Yes" --> D["Closed-loop vector control"]
    C -- "No" --> E["Sensorless vector with good autotune"]
    B -- "No" --> F{"Several motors on one drive or unknown motor data?"}
    F -- "Yes" --> G["Scalar V/Hz control"]
    F -- "No" --> H{"Centrifugal fan or pump?"}
    H -- "Yes" --> I["V/Hz with square-law curve or vector with energy optimisation"]
    H -- "No" --> J["V/Hz with slip compensation or sensorless vector"]
```

#### Structured Text Function Block

The following IEC 61131-3 function block supervises a drive controlled over fieldbus or hardwired I/O. It conditions the speed reference, scales it to the drive's raw reference format, sequences start, latches faults (drive fault, communications loss, no-run feedback, speed deviation), enforces a restart delay, and requires a fresh run request after any fault. It is a supervisory layer. The drive's own protections and the hardwired safety circuit (STO, emergency stop) remain the primary protections.

```iecst
FUNCTION_BLOCK FB_VfdControl
VAR_INPUT
    i_xRunReq          : BOOL;            // Run request, level (TRUE = run requested)
    i_xReverseReq      : BOOL;            // Direction request (sampled at start only)
    i_xFaultReset      : BOOL;            // Operator reset (rising edge)
    i_rSpeedSP_Hz      : REAL;            // Frequency setpoint (Hz)
    i_rMinHz           : REAL := 10.0;    // Minimum frequency while running (Hz)
    i_rMaxHz           : REAL := 50.0;    // Maximum frequency (Hz)
    i_rFullScaleHz     : REAL := 60.0;    // Frequency that the drive maps to 100 percent reference
    i_iRawFullScale    : INT  := 16384;   // Raw reference value for 100 percent (profile-specific)
    i_xDriveReady      : BOOL;            // Drive ready status
    i_xDriveFaultOK    : BOOL;            // TRUE = no drive fault (healthy-is-TRUE)
    i_xDriveRunning    : BOOL;            // Drive running status
    i_rActualHz        : REAL;            // Actual output frequency (Hz)
    i_xSTO_OK          : BOOL;            // Safety circuit healthy (from safety relay or drive STO status)
    i_xCommsOK         : BOOL;            // Fieldbus connection healthy
    i_rAtSpeedBand_Hz  : REAL := 1.0;     // Band for the at-speed signal (Hz)
    i_tAtSpeedFilter   : TIME := T#500MS; // Filter time for the at-speed signal
    i_tSpeedDevTimeout : TIME := T#90S;   // Longer than the drive ramp time
    i_tRunFeedbackTime : TIME := T#3S;    // Time allowed for the drive to report running
    i_tCommsTimeout    : TIME := T#2S;    // Communications loss time
    i_tRestartDelay    : TIME := T#10S;   // Minimum off time between runs
END_VAR

VAR_OUTPUT
    o_xRunCmd          : BOOL;    // To the drive run input or control word
    o_xReverseCmd      : BOOL;    // Direction command (latched at start)
    o_xResetCmd        : BOOL;    // Reset pulse to the drive
    o_rSpeedRef_Pct    : REAL;    // Reference in percent of full scale
    o_iSpeedRefRaw     : INT;     // Reference in raw drive units
    o_xStartPermit     : BOOL;
    o_xRunning         : BOOL;
    o_xAtSpeed         : BOOL;
    o_xFaultDrive      : BOOL;    // Drive fault (latched)
    o_xFaultComms      : BOOL;    // Communications loss (latched)
    o_xFaultNoRun      : BOOL;    // Drive did not report running (latched)
    o_xFaultSpeedDev   : BOOL;    // Speed did not reach reference in time (latched)
    o_xAnyFault        : BOOL;
END_VAR

VAR
    xCmd               : BOOL;
    xRev               : BOOL;
    rRefHz             : REAL;
    rRefPct            : REAL;
    xInBand            : BOOL;
    fbRunReq           : R_TRIG;
    fbReset            : R_TRIG;
    tonComms           : TON;
    tonRunFB           : TON;
    tonSpeedDev        : TON;
    tonAtSpeed         : TON;
    tonRestart         : TON;
    tpReset            : TP;
    tofIgnore          : TOF;
END_VAR

// 1. Reference conditioning
rRefHz := LIMIT(i_rMinHz, i_rSpeedSP_Hz, i_rMaxHz);
IF i_rFullScaleHz > 0.0 THEN
    rRefPct := 100.0 * rRefHz / i_rFullScaleHz;
ELSE
    rRefPct := 0.0;
END_IF;
rRefPct := LIMIT(0.0, rRefPct, 100.0);
xInBand := ABS(i_rActualHz - rRefHz) <= i_rAtSpeedBand_Hz;

// 2. Supervision timers
tonComms(IN := NOT i_xCommsOK, PT := i_tCommsTimeout);
tonRunFB(IN := xCmd AND NOT i_xDriveRunning, PT := i_tRunFeedbackTime);
tonSpeedDev(IN := xCmd AND i_xDriveRunning AND NOT xInBand, PT := i_tSpeedDevTimeout);
tonAtSpeed(IN := xCmd AND i_xDriveRunning AND xInBand, PT := i_tAtSpeedFilter);
tonRestart(IN := NOT xCmd, PT := i_tRestartDelay);

// 3. Reset handling (rising edge, only when no run request is present)
fbReset(CLK := i_xFaultReset);
tpReset(IN := fbReset.Q AND NOT i_xRunReq, PT := T#500MS);   // Pulse to the drive reset input
tofIgnore(IN := tpReset.Q, PT := T#1500MS);                  // Ignore the drive fault flag while it clears

IF fbReset.Q AND (NOT i_xRunReq) THEN
    o_xFaultDrive    := FALSE;
    o_xFaultComms    := FALSE;
    o_xFaultNoRun    := FALSE;
    o_xFaultSpeedDev := FALSE;
END_IF;

// 4. Fault latching (a fault that persists after reset latches again)
IF (NOT i_xDriveFaultOK) AND (NOT tofIgnore.Q) THEN o_xFaultDrive    := TRUE; END_IF;
IF tonComms.Q                                  THEN o_xFaultComms    := TRUE; END_IF;
IF tonRunFB.Q                                  THEN o_xFaultNoRun    := TRUE; END_IF;
IF tonSpeedDev.Q                               THEN o_xFaultSpeedDev := TRUE; END_IF;
o_xAnyFault := o_xFaultDrive OR o_xFaultComms OR o_xFaultNoRun OR o_xFaultSpeedDev;

// 5. Start permission
o_xStartPermit := (NOT o_xAnyFault)
                  AND i_xDriveReady
                  AND i_xDriveFaultOK
                  AND i_xSTO_OK
                  AND i_xCommsOK
                  AND tonRestart.Q;

// 6. Run command (edge-triggered start, no automatic restart after a fault or stop)
fbRunReq(CLK := i_xRunReq);
IF (NOT i_xRunReq) OR o_xAnyFault OR (NOT i_xSTO_OK) THEN
    xCmd := FALSE;
ELSIF fbRunReq.Q AND o_xStartPermit THEN
    xCmd := TRUE;
    xRev := i_xReverseReq;      // Direction is captured at start only
END_IF;

// 7. Outputs
o_xRunCmd     := xCmd;
o_xReverseCmd := xRev;
o_xResetCmd   := tpReset.Q;
o_xRunning    := xCmd AND i_xDriveRunning;
o_xAtSpeed    := tonAtSpeed.Q;

IF xCmd THEN
    o_rSpeedRef_Pct := rRefPct;
ELSE
    o_rSpeedRef_Pct := 0.0;
END_IF;
o_iSpeedRefRaw := REAL_TO_INT(o_rSpeedRef_Pct * INT_TO_REAL(i_iRawFullScale) / 100.0);
END_FUNCTION_BLOCK
```

**Example**

Instantiation in a 100 ms periodic task for a fan drive on a fieldbus:

```iecst
VAR
    fbFan01       : FB_VfdControl;
    xHmiRun       : BOOL;
    xHmiReset     : BOOL;
    rHmiSpeed_Hz  : REAL;
    xBus_Ready    : BOOL;   // from drive status word
    xBus_FaultOK  : BOOL;   // TRUE = no fault, from drive status word
    xBus_Running  : BOOL;   // from drive status word
    rBus_ActHz    : REAL;   // scaled actual frequency
    xSafetyOK     : BOOL;   // from safety relay status contact
    xBusOK        : BOOL;   // fieldbus device status
    xBus_Run      : BOOL;   // to drive control word (run bit)
    xBus_Rev      : BOOL;   // to drive control word (reverse bit)
    xBus_Reset    : BOOL;   // to drive control word (reset bit)
    iBus_SpeedRef : INT;    // to drive reference word
END_VAR

fbFan01(
    i_xRunReq       := xHmiRun,
    i_xFaultReset   := xHmiReset,
    i_rSpeedSP_Hz   := rHmiSpeed_Hz,
    i_rMinHz        := 20.0,
    i_rMaxHz        := 50.0,
    i_rFullScaleHz  := 50.0,
    i_xDriveReady   := xBus_Ready,
    i_xDriveFaultOK := xBus_FaultOK,
    i_xDriveRunning := xBus_Running,
    i_rActualHz     := rBus_ActHz,
    i_xSTO_OK       := xSafetyOK,
    i_xCommsOK      := xBusOK,
    i_tSpeedDevTimeout := T#60S
);

xBus_Run      := fbFan01.o_xRunCmd;
xBus_Rev      := fbFan01.o_xReverseCmd;
xBus_Reset    := fbFan01.o_xResetCmd;
iBus_SpeedRef := fbFan01.o_iSpeedRefRaw;
```

**Design notes**

- Ramps are executed inside the drive. The PLC reference can step, and the drive ramps to it. The speed-deviation timeout must be longer than the longest configured ramp, or the PLC raises a false fault.
- If the drive uses a different reference scale (for example a hardware analog output with module counts), set `i_iRawFullScale` accordingly. The value 16384 is only a common normalised scale for some profiles.
- The block assumes `i_rMinHz <= i_rMaxHz`. Add input validation if the values come from an HMI.
- The communications watchdog in the drive (communications loss time and action) must be configured too, so the drive reacts safely if the PLC or network fails. The PLC block does not replace it.
- The stop path (removing the run command) leads to the drive's configured stop mode (ramp or coast). Emergency stop and safe stop functions must use STO or SS1 through certified safety hardware. The `i_xSTO_OK` input only monitors the safety status.
- The reset pulse is generated only when no run request is present, which prevents a reset from restarting the motor.

#### Data to Expose on HMI/SCADA

- State (ready, running, at speed, fault, warning), fault code and history, Local/Remote status.
- Output frequency, motor speed, motor current, torque, output power and energy.
- DC bus voltage, drive heatsink temperature, motor thermal state, and motor winding temperature (if available).
- Run hours, start count, and braking resistor load or temperature.

---

### Safety Functions

Drives can include integrated safety functions defined in IEC 61800-5-2:

| Function | Meaning |
| --- | --- |
| **STO (Safe Torque Off)** | Removes the energy that can produce motor torque (the gate drive signals are disabled). Corresponds to stop category 0 (uncontrolled stop). The motor coasts. |
| **SS1 (Safe Stop 1)** | Controlled deceleration, then STO. Corresponds to stop category 1. |
| **SS2 (Safe Stop 2)** | Controlled deceleration, then safe operating stop. Corresponds to stop category 2. |
| **SLS (Safely Limited Speed)** | Monitors that speed stays below a limit |
| **SOS, SDI, SBC, SLT, and others** | Safe operating stop, safe direction, safe brake control, safe limited torque |

Points to observe:

- STO is not a substitute for electrical isolation. The drive's power stage and DC bus can still hold hazardous voltage, so isolate and verify before servicing.
- Use certified drive safety functions with a suitable safety relay or safety PLC, and verify the achieved performance level or SIL for the complete safety function (IEC 62061 or ISO 13849-1).
- A standard drive stop, fieldbus stop bit, or PLC output is not a safety function.
- With STO active on a suspended or overhauling load, the motor cannot hold the load, so mechanical brakes are needed.
- Function test STO channels at commissioning and periodically per the safety manual (some drives require proof tests). [Follow the product safety manual.]
- Do not disconnect the motor under power or bypass protective devices for convenience.

Servicing safety: wait for the DC bus capacitors to discharge for the time marked on the drive and confirm the absence of voltage with a suitable meter before working on the drive or motor cables. Follow lockout/tagout and the site's electrical safety procedures.

---

### Commissioning and Maintenance

1. **Verify the installation:** nameplate data of motor and drive, supply voltage, correct earthing, shielded cable terminations, and torque on terminals.
2. **Check the safety circuit:** STO wiring, emergency stop operation, and any output contactor interlock, before enabling the drive.
3. **Power up and enter motor data** from the nameplate. Set the control mode.
4. **Run autotune** (stationary, or rotating if the motor can be uncoupled) for vector control.
5. **Check direction of rotation** with a short jog at low speed, and correct by swapping two motor leads or using the drive's phase sequence parameter.
6. **Set limits and ramps:** minimum and maximum frequency, acceleration and deceleration, current limit, and stop mode.
7. **Configure braking:** enable the chopper, set resistor data, or enable the overvoltage controller.
8. **Configure the protection:** motor overload, PTC/RTD, phase loss, and stall.
9. **Configure references and I/O:** scale the analog reference and feedback, set the Local/Remote source, and map the fieldbus process data. Set the communications watchdog action.
10. **Test under load:** measure motor current, DC bus voltage during deceleration, drive temperature, and noise or resonance. Add skip frequencies where needed.
11. **Test failure modes:** loss of reference, loss of communications, emergency stop, and power-loss restart behaviour.
12. **Record and back up parameters,** and keep a revision-controlled copy. Re-verify after firmware updates or drive replacement.

**Maintenance items:** clean heatsinks and filters, check cooling fans (replace on the manufacturer's schedule), check terminal tightness, check DC bus capacitor condition (age, ratings, reforming of stored spares per the manufacturer), log drive temperature trends, and review fault history. Perform live testing only under the site's electrical safety procedures.

---

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Overcurrent trip during acceleration | Ramp too short, excessive boost, wrong motor data, locked or heavy load, short circuit | Lengthen ramp, reduce boost, verify motor data and autotune, uncouple and test, megger cables and motor |
| Overcurrent at constant speed | Load change, mechanical jam, ground fault, motor winding fault, damaged IGBT module | Measure current, inspect the mechanics, insulation test, check drive output with the motor disconnected |
| DC bus overvoltage on deceleration | Deceleration too short, high inertia, overhauling load, no brake resistor, supply overvoltage | Lengthen deceleration, enable the overvoltage controller, add or size the resistor, check the chopper |
| DC bus undervoltage | Supply sag, phase loss, loose connection, precharge failure, weak transformer | Measure supply voltage under load, check fuses and terminals, review ride-through settings |
| Drive overtemperature | High ambient, blocked heatsink or filter, fan failure, high carrier frequency, overload | Clean, verify airflow, reduce carrier frequency, derate, replace fans |
| Motor overload trip | Wrong rated current parameter, real overload, low-speed overheating, unbalance | Verify the parameter against the nameplate, measure current, check cooling and temperature sensors |
| Ground fault trip | Damaged cable insulation, moisture, motor winding fault, long cable capacitance | Insulation test, inspect junction boxes, review cable length and filters |
| Output phase loss | Loose lug, open output contactor, damaged cable | Check the connections and contactor, measure output current on each phase |
| Motor hunts or oscillates | V/Hz instability at light load, wrong motor data, resonance, poorly tuned gains, noisy feedback | Run autotune, adjust slip compensation and gains, add skip frequency, inspect the encoder or feedback |
| Speed does not match reference | Scaling mismatch, analog offset, min/max limits, wrong reference source, slip not compensated | Check Local/Remote, scale parameters, measure the analog signal, review limits |
| Drive ready but will not run | Run source wrong, enable input open, STO active, interlock, reference at zero | Check status word bits, parameter sources, safety circuit, and terminal states |
| Nuisance RCD trips | Leakage from the EMC filter and cable capacitance | Use a suitable RCD type, reduce the filter capacitance if allowed, shorten the cable |
| Premature bearing failure or noise | Common-mode bearing currents | Fit a shaft grounding ring or insulated bearing, improve earthing and shield termination |
| Motor noise at carrier frequency or resonance | Low carrier, mechanical resonance | Adjust the carrier frequency within derating limits, set skip frequencies |
| Communications loss fault | Cable or connector fault, termination, address conflict, PLC stopped | Check the network status LEDs, termination, configuration, and watchdog settings |
| Interference with other equipment | Poor cable segregation, shield termination, no filter | Improve shielding and earthing, add the required EMC filter, separate cables |

---

### Best Practices and Common Mistakes

**Key Points**

- Enter motor nameplate data accurately and run autotune for vector control, since inaccurate motor data is a leading cause of poor performance.
- Size the drive by motor current and duty (normal or heavy), not by horsepower alone, and apply ambient, altitude, and carrier frequency derating.
- Do not run a TEFC motor continuously at low speed and high torque without checking thermal limits. Fit direct temperature sensors for critical applications.
- Plan for regeneration. Decide between longer ramps, an overvoltage controller, a braking resistor, or a regenerative drive early in the design.
- Use shielded, symmetrical cable with 360 degree terminations, separate power and signal wiring, and a proper earthing system.
- For long cables or older motors, use output reactors, dv/dt filters, or inverter-duty motors, and consider bearing protection.
- Keep emergency stop and safety functions hardwired through certified safety devices and use STO or SS1 where required.
- Configure the fieldbus watchdog action so that loss of communication leaves the process in a safe state.
- Do not use the input contactor for routine starting and stopping. Use the drive's run command.
- Do not open an output contactor under load unless the drive supports it.
- Do not rely on a minimum frequency parameter to stop the motor. Use the run command.
- Define automatic restart behaviour deliberately, and avoid automatic restart where it creates a hazard.
- Document parameter settings, store backups, and verify after any firmware or hardware change.

---

### Standards and Reference Documents

- IEC 61800-2: adjustable speed electrical power drive systems, general requirements and rating specifications for low-voltage AC drives.
- IEC 61800-3: EMC requirements and specific test methods (environments and categories C1 to C4).
- IEC 61800-5-1: safety requirements, electrical, thermal, and energy.
- IEC 61800-5-2: functional safety requirements (STO, SS1, SS2, SLS, and related functions).
- IEC 61800-7: generic interface and use of profiles for power drive systems.
- IEC 61800-9: ecodesign requirements and energy efficiency classification of drives and drive systems.
- IEC 60034-25: guidance for the design and performance of AC motors specifically designed for converter supply.
- NEMA MG 1 Part 30 and Part 31: application considerations for general-purpose motors on adjustable-frequency controls, and definite-purpose inverter-fed motors.
- NFPA 70 (NEC) Article 430, including Part X on adjustable-speed drive systems.
- NFPA 79 and IEC 60204-1: electrical equipment of industrial machinery.
- UL 61800-5-1 and related UL standards for adjustable speed drives.
- IEEE 519: harmonic control in electric power systems.
- ISO 13849-1 and IEC 62061: safety-related control system design.
- IEC 61131-3: PLC programming languages, referenced for the function block above.

Editions, local amendments, and the authority having jurisdiction determine binding requirements for a given installation.

---

**Conclusion**

A variable frequency drive controls an AC induction motor by rectifying the supply, buffering energy on a DC bus, and synthesising a variable-voltage, variable-frequency output with PWM. Keeping the voltage-to-frequency ratio matched preserves motor flux, which gives constant-torque operation below base speed and constant-power operation above it. The drive's control method (V/Hz, sensorless vector, or closed-loop vector) sets how well it holds speed and torque. In turn, the application determines the right choice of drive duty, braking method, filters, cables, and protections. Good results depend on accurate motor data, thermal and insulation awareness, proper EMC and earthing practice, and well-defined stop, restart, and fault behaviour. In PLC-based systems the drive's internal protections and the hardwired safety functions remain primary, while the PLC supplies references, sequencing, supervision, and diagnostics.

**Related Topics**

- Motor Protection and Thermal Overloads
- Soft Starters
- VFD Parameter Configuration and Autotuning
- Vector Control and Field-Oriented Control Theory
- Braking Resistors, Regenerative Drives, and Common DC Bus Systems
- Harmonics Mitigation and IEEE 519 Compliance
- Motor Insulation, dv/dt Filters, and Reflected-Wave Phenomena
- Bearing Currents and Shaft Grounding
- Fieldbus Drive Profiles (PROFIdrive, CiA 402, EtherNet/IP Drive Profile)
- Safe Torque Off and Safety Functions for Drives
- Servo Drives and Motion Control
- VFD Energy Efficiency and Fan/Pump System Optimisation