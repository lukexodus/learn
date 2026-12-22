## Encoders and Feedback Devices


### Overview

A feedback device converts a physical quantity of the actuator into an electrical signal that the controller can use. In an electric end effector (servo gripper, electric finger, force-controlled tool, screwdriving head), the most important quantities are:

- **Rotor angle and position:** for commutation, speed control and position control.
- **Speed:** derived from position, or measured directly.
- **Current:** for torque and force control and for protection.
- **Force and torque:** for grip force control, part handling and process monitoring.
- **Temperature, limit and presence signals:** for protection, homing and process logic.

The word "encoder" normally means a rotary or linear position sensor that outputs a digital or analog signal representing displacement. Quality, placement and interface of this feedback determine the achievable accuracy, bandwidth, noise level, start-up behavior and safety level of the whole axis.

**Key Points**

- Resolution is not accuracy. Resolution is the smallest increment reported, while accuracy is the error against true position.
- An incremental encoder reports changes and needs a reference (homing) after power-up. An absolute encoder reports position directly.
- Motor-side sensing cannot see backlash, compliance or screw errors. Load-side sensing sees them but is harder to stabilize.
- Velocity from position is quantized. The estimation method (counting, timing, observer) affects noise and latency.
- Sin/cos analog encoders gain large effective resolution by interpolation, but offset, gain and phase errors set the accuracy.
- Serial absolute interfaces (SSI, BiSS-C, EnDat, HIPERFACE) add diagnostics and, in some variants, functional safety.
- Encoders are often the temperature-limiting and contamination-limiting component in compact actuators.

### Roles of Feedback in an Electric End Effector

| Quantity | Typical sensor | Used for |
| --- | --- | --- |
| Rotor electrical angle | Hall sensors, absolute encoder, resolver, incremental encoder with alignment | Commutation of brushless motors (including field-oriented control) |
| Motor shaft angle and speed | Incremental or absolute encoder | Speed and position loops |
| Jaw or finger position | Motor-side encoder with a known transmission, or load-side linear sensor | Position control, part width measurement, stroke limits |
| Phase and bus current | Shunt resistor, Hall or fluxgate sensor | Torque control, current limit, force estimate, protection |
| Gripping force or torque | Strain-gauge load cell, force-sensing element, series elastic spring with position sensors | Force control, force verification |
| Temperature | NTC, PTC or silicon sensor | Thermal protection and derating |
| End-of-travel, part present | Limit switch, Hall or inductive proximity switch, optical interrupter | Homing, safety, process confirmation |

### Sensing Location and Architecture

#### Motor-Side Versus Load-Side Feedback

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" role="img" aria-label="Motor-side and load-side feedback (svg_diagram)">
<title>Motor-Side and Load-Side Feedback (svg_diagram)</title>
<rect width="900" height="310" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Motor-Side and Load-Side Feedback (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="#ffffff">
<rect x="40" y="140" width="110" height="60" />
<rect x="190" y="140" width="140" height="60" />
<rect x="370" y="140" width="100" height="60" />
<rect x="510" y="140" width="90" height="60" />
<rect x="45" y="230" width="100" height="30" />
<rect x="375" y="230" width="90" height="30" />
<rect x="680" y="140" width="180" height="60" />
</g>
<g stroke="#222222" stroke-width="2" fill="none" marker-end="url(#ah2)">
<line x1="150" y1="170" x2="190" y2="170" />
<line x1="330" y1="170" x2="370" y2="170" />
<line x1="470" y1="170" x2="510" y2="170" />
<line x1="95" y1="230" x2="95" y2="200" marker-end="none" />
<line x1="420" y1="230" x2="420" y2="200" marker-end="none" />
<polyline points="770,140 770,100 95,100 95,140" />
<polyline points="95,260 95,292 810,292 810,200" />
<polyline points="420,260 420,272 770,272 770,200" />
</g>
<g stroke="#222222" stroke-width="2" fill="none" marker-start="url(#ah2)" marker-end="url(#ah2)">
<line x1="150" y1="125" x2="370" y2="125" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="95" y="166">Motor</text><text x="95" y="182">(rotor, magnets)</text>
<text x="260" y="166">Screw or gear train</text><text x="260" y="182">(lead l, ratio)</text>
<text x="420" y="166">Finger</text><text x="420" y="182">or jaw</text>
<text x="555" y="166">Object</text><text x="555" y="182">(stiffness k_e)</text>
<text x="95" y="250">Encoder 1</text>
<text x="420" y="250">Sensor 2</text>
<text x="770" y="166">Drive or</text><text x="770" y="182">controller</text>
<text x="260" y="118" font-size="11">Backlash, compliance, screw error (invisible to Encoder 1)</text>
<text x="430" y="92">Torque or current command</text>
<text x="95" y="278" font-size="11" text-anchor="start" transform="translate(-85,0)">motor-side: angle, speed, commutation</text>
<text x="420" y="304" font-size="11">load-side: finger position</text>
</g>
</svg>

| Architecture | What it sees | Advantages | Limitations |
| --- | --- | --- | --- |
| Motor-side only (most common) | Motor angle | Compact, stable (sensor and actuator are rigidly coupled), commutation angle available | Position at the finger is inferred from the transmission model, so backlash, compliance, lead error and thermal growth are invisible |
| Load-side only | Finger position | Direct position of the working member | Possible instability with compliance or backlash between motor and sensor; commutation needs separate sensing |
| Dual loop (motor-side for speed and commutation, load-side for position) | Both | Good dynamics and good position accuracy | More sensors, wiring and tuning effort |
| Motor-side plus load-side monitoring | Both | Detects slip, breakage, wear, stalled transmission | Second sensor cost; plausibility logic needed |

#### Single-Turn, Multi-Turn and Stroke

A rotary sensor reports an angle within one revolution (single-turn). A lead-screw gripper typically has a finger stroke covering several motor revolutions. With a 4 mm lead and a 20 mm stroke, the motor makes 5 turns, so:

- A **single-turn absolute** encoder alone cannot distinguish the turn number.
- A **multi-turn absolute** encoder keeps count, using a battery-backed counter, a geared multi-turn stage, or an energy-harvesting scheme.
- An **incremental** encoder keeps no absolute reference and needs homing at power-up.
- A **load-side absolute** linear sensor reports finger position directly.

### Performance Specifications and Definitions

| Term | Definition |
| --- | --- |
| Resolution | Smallest change the sensor reports (counts per revolution, bits, or µm) |
| Accuracy | Maximum deviation of reported position from true position over the range (often given in arc-seconds, arc-minutes or degrees) |
| Repeatability | Spread of repeated readings at the same true position |
| Linearity and interpolation error | Deviation within one signal period caused by imperfect analog signals |
| Hysteresis | Reading difference when approaching the same point from opposite directions |
| Noise or jitter | Random variation of the reading at standstill |
| Latency | Delay between mechanical position and its availability in the controller |
| Maximum speed and frequency | Highest rotational speed or signal frequency the sensor and interface support |
| Index (reference) pulse | Once-per-revolution signal marking a mechanical reference |

#### Key Relations

For an incremental encoder with $N_{lines}$ lines (pulses) per revolution and quadrature (4×) decoding:

$$N_{cpr} = 4\,N_{lines}$$

For an absolute encoder with $N$ bits per revolution:

$$N_{cpr} = 2^N, \qquad \Delta\theta = \frac{360^\circ}{N_{cpr}}$$

| Bits | Counts per revolution | Angular resolution |
| --- | --- | --- |
| 12 | 4096 | 0.0879° |
| 14 | 16384 | 0.0220° |
| 16 | 65536 | 0.0055° (about 20 arc-seconds) |

For a screw with lead $l$ and a reduction ratio $N_g$ between the sensor shaft and the screw, the linear resolution at the finger is:

$$\Delta x = \frac{l}{N_g\,N_{cpr}}$$

A position accuracy of $\Delta\theta_{acc}$ at the sensor translates to a linear accuracy of:

$$\Delta x_{acc} = \frac{l}{360^\circ}\,\Delta\theta_{acc}\ \text{(for } N_g = 1\text{)}$$

For a shaft speed of $n$ revolutions per second, the line frequency and count rate are:

$$f_{line} = N_{lines}\,n, \qquad f_{count} = 4 f_{line}$$

For example, 4096 lines at 6000 rpm (100 rev/s) gives $f_{line} = 409.6$ kHz and a 4× count rate of 1.64 MHz, which the counter and its input filter must handle.

### Position Sensing Technologies

#### Incremental Optical Encoder

A light source (LED) shines through a patterned disc onto photodetectors. Rotation produces two sinusoidal or square signals, A and B, in quadrature (90° apart), plus an index pulse Z once per revolution.

- Typical outputs: square waves through line drivers (RS-422) or analog 1 Vpp sin/cos signals.
- Resolution: from hundreds to many thousands of lines per revolution, with high counts after interpolation.
- Advantages: high resolution and good accuracy at moderate cost, simple interface.
- Limitations: loses absolute position at power-down, sensitive to dust, oil mist and condensation on the disc and reading head, and its electronics and LED limit the temperature range (often around 85–100 °C).

#### Incremental Magnetic Encoder

A multi-pole magnetic ring or strip and a Hall or magnetoresistive reading head produce A/B signals. These are compact and tolerant of contamination, but accuracy is generally lower than optical (pole spacing and magnetization errors).

#### Absolute Optical Encoder

Several code tracks (binary, Gray code or a pseudo-random sequence) on the disc, read by a photodetector array, give the angle directly at power-up. Multi-turn versions add a geared or electronic turn counter. High-end optical absolute encoders offer 20+ bits and high accuracy, and need a clean, temperature-limited environment.

#### Absolute Magnetic Encoder (Magnet and Sensor IC)

A diametrically magnetized magnet on the shaft end faces a sensor IC (Hall, anisotropic or giant magnetoresistive, or a combination) that measures the field direction.

- Single-turn resolutions of 12–15 bits are common in sensor ICs, with absolute accuracy typically of the order of 0.1°–1° depending on device, calibration and installation.
- Very compact, robust against dust and oil, and tolerant of wide temperature ranges (often up to about 125 °C or more).
- Accuracy is sensitive to the air gap, magnet centering and tilt, magnet field strength, and external or motor stray fields. Installation tolerances should be taken from the device documentation.
- Widely used in compact grippers because it fits at the end of a small motor shaft.

#### Resolver

A resolver is a rotary transformer with one excitation winding on the rotor and two stator windings in quadrature. With excitation $V_{ref} = V_0\sin(\omega_c t)$ (typically a few kHz), the output voltages are:

$$V_{sin} = k V_0 \sin(\omega_c t)\sin\theta, \qquad V_{cos} = k V_0 \sin(\omega_c t)\cos\theta$$

where $k$ is the transformation ratio. A resolver-to-digital converter (RDC) demodulates these signals with a tracking loop and outputs the angle. Resolvers have no electronics or optics on the rotating part, so they tolerate high temperature, shock and contamination. Typical accuracy is in the range of arc-minutes to tens of arc-minutes, and they are bigger and heavier than a magnetic IC, with analog cabling and an RDC.

#### Inductive Encoder

A printed-circuit-board coil excited at high frequency and a patterned rotor target (a metal or coupler element) give position-dependent coupling. These sensors are compact and robust, with good immunity to magnetic fields, and are used in compact absolute encoders.

#### Hall Sensors for Commutation

Three Hall sensors, spaced 120° electrical apart, provide six valid states per electrical revolution (for example 001, 011, 010, 110, 100, 101 in sequence). The states 000 and 111 cannot occur in normal operation and indicate a fault. The electrical angle is related to the mechanical angle by the number of pole pairs $p$:

$$\theta_e = p\,\theta_m \pmod{2\pi}$$

Hall sensors give only 60° electrical resolution. They are enough for six-step commutation and for startup of field-oriented control, and a higher-resolution encoder or angle interpolation is used for smooth torque and servo performance.

#### Potentiometers

A resistive track and wiper give an analog voltage proportional to position. They are cheap and simple, and are used in low-cost grippers for coarse position. Limitations include wear (finite life), noise, limited resolution and limited accuracy.

#### Comparison

| Sensor | Absolute? | Typical resolution | Accuracy class | Environment | Size and cost |
| --- | --- | --- | --- | --- | --- |
| Optical incremental | No | High (thousands of lines, interpolated) | High | Clean, limited temperature | Moderate |
| Magnetic incremental | No | Medium | Medium | Robust | Small, low cost |
| Optical absolute | Yes | High (up to 20+ bits) | High | Clean | Moderate to high |
| Magnetic absolute (IC) | Yes (single-turn) | 12–15 bits typical | Medium | Robust, higher temperature | Very small, low cost |
| Resolver | Yes (single-turn) | RDC dependent (10–16 bit) | Medium | Very robust, high temperature | Larger |
| Inductive absolute | Yes | Medium to high | Medium to high | Robust | Small to moderate |
| Hall (commutation) | Coarse | 60° electrical | Low | Robust | Very low |
| Potentiometer | Yes (analog) | Low to medium | Low | Wear limited | Very low |

### Linear and Load-Side Position Sensing

| Sensor | Principle | Typical use |
| --- | --- | --- |
| Linear magnetic sensor (magnet on carriage, Hall or magnetoresistive array) | Field position along a strip | Jaw position in compact grippers |
| Magnetic linear scale | Pole-patterned strip with reading head | Medium accuracy, robust |
| Optical linear scale | Glass or steel scale with reading head | High accuracy, clean environments |
| LVDT | Differential transformer with moving core | Contactless, robust, analog |
| Linear potentiometer | Resistive track | Low cost, limited life |
| Capacitive or inductive position sensor | Field coupling to a moving target | Short strokes, compact |
| Optical distance (time-of-flight, triangulation) | Light reflection | Part presence, width measurement |

### Signal Formats and Interfaces

| Interface | Signals | Characteristics |
| --- | --- | --- |
| Incremental TTL or RS-422 differential | A, /A, B, /B, Z, /Z | Digital, differential, long cables, relative position, high count rate; termination (about 120 Ω) at the receiver |
| Open-collector or HTL (10–30 V) | A, B, Z single-ended | Industrial noise margin, shorter cable runs |
| Analog 1 Vpp sin/cos | Differential sin and cos around an offset | High interpolation possible; needs ADC and calibration |
| Resolver | Excitation plus two analog outputs | Needs RDC or direct ADC processing |
| SSI (Synchronous Serial Interface) | Clock and data (RS-422) | Absolute position, unidirectional, Gray or binary code; clock typically up to about 2 MHz depending on cable length |
| BiSS-C | Clock and data, bidirectional | Absolute position with CRC, register access and diagnostics; clock up to 10 MHz |
| EnDat 2.2 | Clock and data, bidirectional | Absolute position, diagnostics, additional data; variants support functional safety |
| HIPERFACE and HIPERFACE DSL | Analog sin/cos with RS-485 channel, or digital two-wire (DSL) | DSL integrates feedback into the motor power cable ("one-cable" technology) |
| SPI, I2C, UART, PWM, analog voltage | Board-level or short cable | Magnetic encoder ICs and low-cost sensors; limited noise immunity |
| Fieldbus or IO-Link sensors | Network | Parametrization and diagnostics through the network |

Interface capabilities, clock rates and safety support are vendor and version specific, so confirm them in the datasheet.

**Practical guidelines**

- Use shielded twisted-pair cable with differential signaling for any cable longer than a few centimeters, and ground the shield correctly.
- Account for supply-voltage drop on the cable, and use sense lines or regulate at the encoder when the supply tolerance is tight.
- Keep encoder cables away from motor phase cables and switching power wiring.
- For robot-mounted tools, use continuous-flex rated cables and connectors suitable for the dress pack and the motion.

### Quadrature Decoding

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-label="Quadrature signals with 4x decoding (svg_diagram)">
<title>Quadrature Signals with 4x Decoding (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Quadrature Signals with 4x Decoding (svg_diagram)</text>
<g stroke="#bbbbbb" stroke-width="1" stroke-dasharray="3 3">
<line x1="120" y1="50" x2="120" y2="268" /><line x1="160" y1="50" x2="160" y2="268" /><line x1="200" y1="50" x2="200" y2="268" /><line x1="240" y1="50" x2="240" y2="268" />
<line x1="280" y1="50" x2="280" y2="268" /><line x1="320" y1="50" x2="320" y2="268" /><line x1="360" y1="50" x2="360" y2="268" /><line x1="400" y1="50" x2="400" y2="268" />
<line x1="440" y1="50" x2="440" y2="268" /><line x1="480" y1="50" x2="480" y2="268" /><line x1="520" y1="50" x2="520" y2="268" /><line x1="560" y1="50" x2="560" y2="268" />
<line x1="600" y1="50" x2="600" y2="268" /><line x1="640" y1="50" x2="640" y2="268" /><line x1="680" y1="50" x2="680" y2="268" />
</g>
<g fill="none" stroke-width="2.5">
<polyline stroke="#1a73e8" points="80,60 160,60 160,100 240,100 240,60 320,60 320,100 400,100 400,60 480,60 480,100 560,100 560,60 640,60 640,100 720,100" />
<polyline stroke="#d93025" points="80,180 120,180 120,140 200,140 200,180 280,180 280,140 360,140 360,180 440,180 440,140 520,140 520,180 600,180 600,140 680,140 680,180 720,180" />
<polyline stroke="#34a853" points="80,260 440,260 440,230 480,230 480,260 720,260" />
</g>
<line x1="240" y1="38" x2="400" y2="38" stroke="#222222" stroke-width="2" marker-start="url(#ah3)" marker-end="url(#ah3)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="70" y="84" text-anchor="end">A</text>
<text x="70" y="164" text-anchor="end">B</text>
<text x="70" y="250" text-anchor="end">Z</text>
<text x="320" y="34" text-anchor="middle">1 line period = 4 counts</text>
<text x="100" y="208" text-anchor="middle" font-size="11">10</text>
<text x="140" y="208" text-anchor="middle" font-size="11">11</text>
<text x="180" y="208" text-anchor="middle" font-size="11">01</text>
<text x="220" y="208" text-anchor="middle" font-size="11">00</text>
<text x="400" y="288" text-anchor="middle">A leads B for forward motion; one count at every A or B edge (state shown as AB)</text>
</g>
</svg>

#### Decoding Logic

With quadrature signals, each of the four state changes per line period produces one count. For forward motion (A leading B), the state sequence $AB$ is $10 \to 11 \to 01 \to 00 \to 10$. For reverse motion, the sequence runs backward.

| Previous state | New state | Count change |
| --- | --- | --- |
| 00 | 10 | +1 |
| 10 | 11 | +1 |
| 11 | 01 | +1 |
| 01 | 00 | +1 |
| 00 | 01 | −1 |
| 01 | 11 | −1 |
| 11 | 10 | −1 |
| 10 | 00 | −1 |
| 00↔11 or 01↔10 | (both inputs changed) | illegal, flag an error |

A small lookup table indexed by the previous and new state makes decoding fast and detects illegal transitions:

```c
/* state = (A << 1) | B ; index = (prev << 2) | state ; A leads B for +direction */
static const int8_t lut[16] = {
     0, -1, +1,  0,
    +1,  0,  0, -1,
    -1,  0,  0, +1,
     0, +1, -1,  0
};
/* illegal (both channels changed): indices 3, 6, 9, 12 -> raise encoder fault */

void on_edge(uint8_t a, uint8_t b) {
    static uint8_t prev = 0;
    uint8_t s = (a << 1) | b;
    uint8_t idx = (prev << 2) | s;
    if (idx == 3 || idx == 6 || idx == 9 || idx == 12) fault_count++;
    position += lut[idx];
    prev = s;
}
```

Most microcontrollers and drives provide a hardware quadrature counter, which handles this without software interrupts. Check the maximum input frequency and the digital input filter setting. A filter that is too long drops real edges at high speed, and one that is too short passes noise.

**Index pulse.** The Z pulse marks one position per revolution. It is used for homing (finding the first Z after a limit or home switch) and as a repeatable reference. With a gear train or screw, the index may repeat once per motor revolution, so use a home switch together with the index to select one reference point in the stroke.

### Analog Sin/Cos Signals and Interpolation

A sin/cos encoder outputs two analog signals in quadrature for each signal period:

$$A = V_0 + a\cos\theta_e, \qquad B = V_0 + b\sin\theta_e$$

The electrical angle within a period is computed with a four-quadrant arctangent after subtracting the offset:

$$\theta_e = \operatorname{atan2}(B - V_0,\; A - V_0)$$

and the period counter provides the coarse position. Resolution per revolution then equals the number of periods times the interpolation factor, for example 1024 periods × 4096 sub-steps = $2^{22}$ counts per revolution.

#### Error Sources and First-Order Effects

With normalized signals, small errors produce angle errors (in radians of electrical angle) of:

| Error | Effect | Pattern per signal period |
| --- | --- | --- |
| Offset $o$ on one channel | $\Delta\theta \approx o\,\sin(\theta_e + \phi_0)$ | Once per period (1×) |
| Amplitude mismatch $\delta = (b/a) - 1$ | $\Delta\theta \approx \tfrac{\delta}{2}\sin 2\theta_e$ | Twice per period (2×) |
| Quadrature phase error $\varphi$ | $\Delta\theta \approx \varphi\cos^2\theta_e = \tfrac{\varphi}{2}(1+\cos 2\theta_e)$ | Constant plus 2× |
| ADC quantization and noise | Random error | Depends on ADC bits and amplitude |

The error in mechanical units is the electrical error divided by the number of periods per revolution. For example, a 1 % amplitude mismatch gives a peak-to-peak electrical error of about 0.57°, which for 1024 periods per revolution is about 2 arc-seconds peak-to-peak.

**Calibration and monitoring.** Offsets, gains and phase can be estimated from the signals (by tracking min/max values or by fitting the Lissajous ellipse) and corrected in firmware, a practice often called Heydemann correction. Monitoring the signal radius $\sqrt{(A-V_0)^2 + (B-V_0)^2}$ detects contamination, a damaged scale, a broken wire or a low amplitude, and is used as a diagnostic.

### Absolute Encoders, Commutation and Rotor Alignment

For a permanent-magnet synchronous (brushless) motor with $p$ pole pairs, field-oriented control needs the electrical rotor angle $\theta_e = p\theta_m + \theta_{offset}$. The offset between the encoder zero and the rotor magnetic axis must be known:

| Sensor | Start-up angle |
| --- | --- |
| Absolute encoder | Directly available; the offset is calibrated once (by aligning the rotor with a known current vector and storing the reading) |
| Incremental encoder with Hall sensors | Start in six-step mode from the Hall state, then switch to the encoder angle after the first index or Hall transition |
| Incremental encoder without Hall sensors | Align the rotor by applying a current vector (the rotor moves to a known position), or use a saliency-based or other start-up estimation method |
| Resolver | Absolute within one electrical or mechanical revolution; offset calibrated once |

Parameters stored during calibration (offset, pole-pair count, direction) must be associated with the motor and encoder, and a replaced encoder or a re-mounted magnet requires a new calibration.

### Velocity Estimation from Position Feedback

#### Counting (M-Method)

The velocity is estimated from the number of counts in a fixed sample period $T_s$:

$$\hat\omega = \frac{2\pi\,\Delta N}{N_{cpr}\,T_s}, \qquad \Delta\omega = \frac{2\pi}{N_{cpr}\,T_s}$$

This works well at high speed and poorly at low speed, since a single count is a large fraction of the total.

#### Period Measurement (T-Method)

The time between consecutive edges $\Delta t$, measured with a timer at clock frequency $f_{clk}$, gives:

$$\hat\omega = \frac{2\pi}{N_{cpr}\,\Delta t}, \qquad \Delta\omega \approx \frac{\omega^2 N_{cpr}}{2\pi f_{clk}}$$

This is accurate at low speed, but the timer-quantization error grows with the square of the speed.

#### M/T Method

The M/T method counts whole edges inside a window and measures the exact time between the first and last edge using the timer. This gives low quantization error at both low and high speed, with an update that is not strictly at a fixed time.

#### Observers and Tracking Loops

A tracking loop (a phase-locked loop on the angle, or a state observer with a mechanical model) estimates both position and velocity, reduces noise, compensates part of the delay, and allows higher control bandwidths. Filters reduce noise but add lag, and the lag reduces the phase margin of the speed loop.

#### Latency

A sensor with latency $t_d$ adds phase lag at a loop crossover frequency $\omega_c$:

$$\Delta\phi = \omega_c\, t_d$$

For example, an SSI transfer of about 30 µs at a 100 Hz crossover (628 rad/s) costs about 1.1° of phase, while a 10 MHz BiSS-C transfer of a few µs costs much less. Position data should be sampled at a fixed, known time within the control cycle.

### Accuracy Error Sources

| Source | Applies to | Effect |
| --- | --- | --- |
| Disc or magnet eccentricity | Rotary encoders | Once-per-revolution error; for a single reading head at radius $r$ with eccentricity $e$, $\Delta\theta \approx (e/r)\sin(\theta-\theta_0)$ rad. Two reading heads 180° apart cancel it to first order |
| Shaft coupling and mount misalignment | Rotary encoders on a coupling | Once and twice per revolution errors, torsional error |
| Interpolation error | Sin/cos signals | Periodic within a signal period |
| Signal noise and quantization | All | Jitter and resolution limit |
| Air gap and magnet position | Magnetic encoders | Amplitude change, angle error from off-axis or tilted magnet |
| Stray magnetic fields | Magnetic encoders | Angle error near motor magnets, brakes or ferromagnetic parts |
| Temperature | All | Drift of offset and gain, thermal expansion of scale or mount |
| Backlash, compliance, screw lead error | Motor-side sensing | Position error at the finger, invisible to the sensor |
| Cable and EMC | All | Glitches, miscounts, lost frames |
| Time skew between channels | Dual sensors | Apparent error during motion |

As an example of eccentricity: a 10 mm radius reading position with 10 µm eccentricity produces a peak error of $10\,\mu\text{m}/10\,\text{mm} = 10^{-3}$ rad, or about 206 arc-seconds. Mounting the sensor with a precision shaft fit or using a two-head arrangement matters for accuracy.

### Environment and Reliability

| Factor | Consideration |
| --- | --- |
| Temperature | Optical encoders are often limited to roughly 85–100 °C, magnetic ICs commonly to about 125 °C or more, resolvers to higher temperatures. In compact actuators the encoder is often the first component to reach its temperature limit as the motor heats |
| Contamination | Dust, oil mist and coolant degrade optical discs and scales. Magnetic, inductive and resolver sensors are more tolerant. Seal and purge when needed |
| Shock and vibration | Robot-mounted tools see high acceleration. Check the encoder's shock rating and coupling stiffness, and avoid resonance of the encoder mount |
| Magnetic fields | Place magnetic encoders away from strong motor and brake fields, or use shielding and a differential sensor |
| Ingress protection | Wash-down and outdoor environments need appropriate sealing of the sensor and connectors |
| Cable and connector life | Continuous flexing needs flex-rated cable with a suitable bend radius, and strain relief |
| EMC | Differential signaling, shielding, grounding and filtered power supply |
| Supply | Check supply voltage tolerance and current at the encoder, including cable drop |

### Functional Safety and Diagnostics

For safety functions such as safe speed, safe position or safe limited force, the feedback signal must be trustworthy. Typical measures are:

- **Self-diagnostics:** signal amplitude (radius) monitoring for sin/cos, CRC and error flags for serial protocols, supply and temperature monitoring.
- **Redundancy and plausibility:** two independent sensors (for example, an encoder plus Hall sensors or a load-side sensor) compared by the controller, or a dual-channel encoder with independent evaluation.
- **Safety-rated encoders:** encoders and interfaces designed for safety integrity levels, with protocols that add safety data and diagnostics (for example, safety variants of EnDat, BiSS and HIPERFACE DSL).
- **Applicable standards:** IEC 61800-5-2 (safety functions of power drive systems), ISO 13849-1 (safety-related parts of control systems) and IEC 61508 (functional safety). The achievable level depends on architecture, diagnostic coverage and the validated device, so follow the manufacturer's safety manual.

For collaborative end effectors, force and position monitoring are part of the protective measures, so the feedback path should be included in the risk assessment.

### Current, Force, and Torque Feedback

#### Current Sensing

| Method | Characteristics |
| --- | --- |
| Shunt resistor (low-side or in-line phase) | Low cost, wide bandwidth, needs an amplifier and offset calibration. Voltage $V = I R_{sh}$ and loss $P = I^2 R_{sh}$; for example 10 mΩ at 4 A gives 40 mV and 160 mW |
| Hall-effect current sensor | Galvanic isolation, medium bandwidth, offset and temperature drift |
| Fluxgate or other precision sensor | High accuracy and isolation, higher cost |

Sampling should be synchronized to the PWM waveform (typically at the center of the switching period) to avoid switching noise. Current offset and gain errors translate directly into torque and force errors, so the offset should be calibrated at start-up, with zero-current conditions, and the gain verified.

#### Force and Torque Sensing

A strain-gauge load cell converts strain of a spring element into a bridge voltage. For a quarter bridge with gauge factor $GF$ and strain $\varepsilon$, and for a full bridge with four active gauges arranged for maximum sensitivity:

$$\frac{V_{out}}{V_{ex}} \approx \frac{GF\,\varepsilon}{4}\ \text{(quarter bridge)}, \qquad \frac{V_{out}}{V_{ex}} \approx GF\,\varepsilon\ \text{(full bridge)}$$

The output is in the millivolt-per-volt range, so it needs a low-noise instrumentation amplifier or a dedicated bridge ADC, temperature compensation, and care with wiring and shielding. Alternatives include piezoresistive, capacitive and optical force sensors, force-sensing resistors (cheap but of lower accuracy and repeatability) and tactile arrays on fingertips.

A **series elastic element** between motor and load converts force into a deflection that an encoder can measure:

$$F = k_s\,(x_{motor} - x_{load})$$

where $k_s$ is the spring stiffness. This gives force sensing with position sensors, at the cost of a compliant mechanism and the need for two position measurements.

**Estimating force from current** gives a low-cost force estimate $F \approx (\eta K_t/r)\,i$, with torque constant $K_t$, screw radius equivalent $r = l/(2\pi)$ and efficiency $\eta$. Its accuracy is limited by friction, efficiency and temperature, so it is a useful first estimate and not a measured force.

### Calibration, Alignment and Homing

| Task | Method |
| --- | --- |
| Homing, incremental encoders | Move to a limit switch or home sensor, then find the next index pulse; or drive into a hard stop at low current and low speed, and set the reference there |
| Absolute encoder zero | Store an offset after moving to a mechanical reference; store the multi-turn count safely if the encoder is multi-turn |
| Commutation offset | Align the rotor with a current vector, or measure back-EMF, and store the electrical offset |
| Sin/cos calibration | Estimate offset, gain and phase and correct them in firmware |
| Magnetic encoder installation | Set the air gap, center and align the magnet, and verify the field amplitude; check for stray fields |
| Position verification | Compare against a calibrated length standard, gauge or reference sensor over the stroke, in both directions, and at hot and cold temperatures |
| Transmission model | Calibrate lead, ratio and offset, and check backlash and thermal growth |

### Selection Guide

```mermaid
flowchart TD
    A["Define requirements: accuracy, resolution, stroke, speed, environment, safety"] --> B{"Position known at power-up required?"}
    B -- "Yes" --> C{"Stroke exceeds one motor turn?"}
    B -- "No" --> D["Incremental encoder or Hall sensors plus homing"]
    C -- "Yes" --> E["Multi-turn absolute encoder, or load-side absolute sensor"]
    C -- "No" --> F["Single-turn absolute encoder"]
    D --> G{"Very compact or low cost?"}
    G -- "Yes" --> H["Magnetic incremental or Hall sensors"]
    G -- "No" --> I["Optical incremental with RS-422 quadrature"]
    E --> J{"Harsh environment or high temperature?"}
    F --> J
    J -- "Yes" --> K["Magnetic, inductive or resolver"]
    J -- "No" --> L["Optical or magnetic absolute"]
    K --> M{"Functional safety required?"}
    L --> M
    H --> M
    I --> M
    M -- "Yes" --> N["Safety-rated encoder with diagnostics, or redundant sensors"]
    M -- "No" --> O["Standard encoder with signal monitoring"]
```

#### Sizing Example

A gripper has a lead screw with a 4 mm lead and drives each finger over a 20 mm stroke. The finger must be positioned to about 5 µm accuracy at speeds up to 100 mm/s.

1. **Turns per stroke:** $20/4 = 5$ turns, so single-turn absolute alone is not enough. Use a multi-turn sensor, a load-side absolute sensor, or an incremental encoder with homing.
2. **Resolution target:** choose a sensor resolution at least 4–10 times finer than the accuracy target, so about 0.5–1.25 µm. With $\Delta x = l/N_{cpr}$ this needs $N_{cpr} \ge 4\,\text{mm}/1.25\,\mu\text{m} = 3200$ counts per revolution. A 14-bit sensor (16384 counts) gives 0.244 µm.
3. **Accuracy check:** with $\Delta x_{acc} = (l/360^\circ)\Delta\theta_{acc}$, a magnetic encoder with 0.5° accuracy gives $(4\,\text{mm}/360^\circ)\times 0.5^\circ = 5.6\,\mu\text{m}$. Accuracy, not resolution, becomes the limiting factor, so a calibrated or higher-accuracy sensor (or a load-side sensor) is needed to meet 5 µm.
4. **Speed and count rate:** 100 mm/s with a 4 mm lead is 25 rev/s, and 16384 counts per revolution gives a count rate of 410 kHz, which is well within typical counter limits.
5. **Velocity estimation:** with a 4 kHz speed loop and 16384 counts, one count corresponds to $2\pi/(16384 \times 0.25\,\text{ms}) = 1.53$ rad/s, which corresponds to about 1 mm/s at the finger with this lead. Use filtering or an observer.
6. **Transmission error:** motor-side sensing does not see screw lead error, backlash or compliance. If these exceed the allowed error, add load-side sensing.

### Worked Example

The following Python script verifies the quadrature decoding table, the sin/cos interpolation error formulas, and the quantization behavior of three velocity estimation methods. It uses illustrative parameters.

```python
import math, random

# ---------- Part A: quadrature decoding (A leads B for positive direction)
LUT = [0,-1,+1,0,  +1,0,0,-1,  -1,0,0,+1,  0,+1,-1,0]
ILLEGAL = {3,6,9,12}
def ab(p):
    f = p % 1.0
    A = 1 if f < 0.5 else 0
    B = 1 if ((f - 0.25) % 1.0) < 0.5 else 0
    return A, B

def run_decode(lines=1024, glitch=False):
    profile = [(+0.5, 5000), (-0.2, 2000)]        # (revolutions, steps)
    p = 0.0
    A, B = ab(p); prev = (A << 1) | B
    count = errors = k = 0
    for rev, steps in profile:
        dp = rev * lines / steps
        for _ in range(steps):
            p += dp; k += 1
            A, B = ab(p); s = (A << 1) | B
            if glitch and k == 3000:
                s = prev ^ 3                       # skipped state: both channels flip
            idx = (prev << 2) | s
            if idx in ILLEGAL: errors += 1
            count += LUT[idx]; prev = s
    return count, 4 * lines * (0.5 - 0.2), errors

c, e, er = run_decode()
print(f"decode clean: counts={c}, expected={e:.1f}, illegal={er}")
c, e, er = run_decode(glitch=True)
print(f"decode with skipped state: counts={c}, expected={e:.1f}, illegal={er}")

# ---------- Part B: sin/cos interpolation error (peak-to-peak, electrical degrees)
def angle_err(offx=0, offy=0, k=1.0, phi=0.0, adc_bits=None, amp=0.9, n=20000):
    errs = []
    for i in range(n):
        th = 2 * math.pi * i / n
        x = amp * math.cos(th) + offx * amp
        y = amp * k * math.sin(th + phi) + offy * amp
        if adc_bits:
            q = 2.0 / (2 ** adc_bits)
            x = round(x / q) * q; y = round(y / q) * q
        e = (math.atan2(y, x) - th + math.pi) % (2 * math.pi) - math.pi
        errs.append(e)
    return max(errs) - min(errs)

deg = 180 / math.pi
print("sin/cos peak-to-peak error (electrical deg):")
print(f"  ideal:                 {angle_err()*deg:.4f}")
print(f"  offset 1% on one ch:   {angle_err(offx=0.01)*deg:.3f}  (theory {2*0.01*deg:.3f})")
print(f"  amplitude mismatch 1%: {angle_err(k=1.01)*deg:.3f}  (theory {0.01*deg:.3f})")
print(f"  phase error 1 deg:     {angle_err(phi=math.radians(1))*deg:.3f}  (theory 1.000)")
print(f"  12-bit ADC only:       {angle_err(adc_bits=12)*deg:.4f}")
print(f"  14-bit ADC only:       {angle_err(adc_bits=14)*deg:.4f}")
print(f"  all (1%,1%,1deg,12b):  {angle_err(offx=0.01,offy=0.01,k=1.01,phi=math.radians(1),adc_bits=12)*deg:.3f}")
pp = angle_err(k=1.01) * deg
print(f"  1% amplitude mismatch at 1024 periods/rev -> {pp/1024*3600:.2f} arcsec p-p mechanical")

# ---------- Part C: velocity estimation quantization
CPR = 16384; dth = 2 * math.pi / CPR
TS = 0.25e-3; FCLK = 10e6
def est_errors(w, trials=2000, seed=3):
    rnd = random.Random(seed)
    mm = tm = mtm = 0.0
    edge_dt = dth / w
    for _ in range(trials):
        ph = rnd.random() * edge_dt                # first edge after window start
        n = int((TS - ph) / edge_dt) + 1 if TS >= ph else 0   # M method
        mm = max(mm, abs(n * dth / TS - w) / w)
        t1 = round(ph * FCLK); t2 = round((ph + edge_dt) * FCLK)   # T method
        tm = max(tm, abs(dth / ((t2 - t1) / FCLK) - w) / w)
        times, t = [], ph                          # M/T method
        while t <= TS:
            times.append(round(t * FCLK)); t += edge_dt
        if len(times) >= 2:
            wmt = (len(times) - 1) * dth / ((times[-1] - times[0]) / FCLK)
            mtm = max(mtm, abs(wmt - w) / w)
        else:
            mtm = 1.0
    return mm * 100, tm * 100, mtm * 100

print(f"velocity estimators, CPR={CPR}, Ts={TS*1e3:.2f} ms, timer {FCLK/1e6:.0f} MHz: max error %")
for w in (5.0, 100.0, 500.0):
    m, t, mt = est_errors(w)
    print(f"  w={w:5.0f} rad/s: M={m:6.2f}  T={t:6.2f}  M/T={mt:6.3f}")
print(f"M-method resolution: {2*math.pi/(CPR*TS):.2f} rad/s")
```

**Output**



```
decode clean: counts=1228, expected=1228.8, illegal=0
decode with skipped state: counts=1226, expected=1228.8, illegal=1
sin/cos peak-to-peak error (electrical deg):
  ideal:                 0.0000
  offset 1% on one ch:   1.146  (theory 1.146)
  amplitude mismatch 1%: 0.570  (theory 0.573)
  phase error 1 deg:     1.000  (theory 1.000)
  12-bit ADC only:       0.0420
  14-bit ADC only:       0.0107
  all (1%,1%,1deg,12b):  2.395
  1% amplitude mismatch at 1024 periods/rev -> 2.00 arcsec p-p mechanical
velocity estimators, CPR=16384, Ts=0.25 ms, timer 10 MHz: max error %
  w=    5 rad/s: M= 22.72  T=  0.13  M/T= 0.064
  w=  100 rad/s: M=  1.24  T=  1.67  M/T= 0.029
  w=  500 rad/s: M=  0.29  T=  9.57  M/T= 0.038
M-method resolution: 1.53 rad/s
```

(The printed expected count for the decoder is 1228.8, and the decoder counts whole edges, so it reports 1228. The first line of output above was reformatted to show the expected value with one decimal place.)

Interpretation:

- The decoding table counts forward and reverse motion correctly, and a skipped state (both channels changing at once) is flagged as an illegal transition. The decoder loses the two counts of the skipped state, which is why the fault must trigger a recovery action (for example, flag the position as unreliable).
- The measured sin/cos errors match the first-order formulas: offset gives a once-per-period error, amplitude mismatch gives about $\delta$ peak-to-peak (2× pattern), and a 1° phase error gives 1° peak-to-peak. The combined case is about 2.4° electrical, which is much larger than the contribution of a 12-bit ADC alone (0.04°), so analog signal quality and calibration dominate over ADC resolution in this example.
- The M-method is poor at low speed (22.7 % at 5 rad/s), the T-method is poor at high speed (9.6 % in the sampled worst case at 500 rad/s, and the bound from $\omega^2 N_{cpr}/(2\pi f_{clk})$ is about 13 %), and the M/T method stays below about 0.07 % across the range, at the price of a more complex timer implementation.
- Results depend on the assumed parameters and the simple models used, so measure the real device.

### Common Pitfalls

- Confusing resolution with accuracy, and choosing a high-resolution but inaccurate sensor.
- Using a single-turn absolute encoder on a multi-turn stroke without a turn counter or load-side reference.
- Relying on motor-side feedback for a finger position target that is smaller than the backlash, compliance or screw error.
- Mounting a magnetic encoder with the wrong air gap, with an off-center magnet, or close to a motor or brake magnet.
- Using long single-ended encoder cables, unshielded or routed along motor cables.
- Setting the counter input filter too long, so edges are missed at high speed, or too short, so noise is counted.
- Ignoring encoder latency in the speed-loop phase margin.
- Computing velocity by differencing counts without filtering, producing noise and heating.
- Forgetting to recalibrate commutation offset after replacing the encoder or motor.
- Not monitoring signal amplitude or serial error flags, so a degraded sensor goes unnoticed.
- Exceeding the temperature rating of an optical encoder next to a hot motor.
- Mounting force sensors without temperature compensation and then reading drift as force.

### Design Checklist

1. List requirements: accuracy, resolution, stroke, speed, power-up behavior, environment, safety level and cost.
2. Choose the sensing location (motor-side, load-side or both), and verify the effect of backlash, compliance and screw error.
3. Choose the sensor type: optical, magnetic, inductive or resolver; incremental or absolute; single-turn or multi-turn.
4. Check resolution against accuracy, and check the accuracy specification at the finger using the transmission.
5. Choose the interface (RS-422 incremental, sin/cos, SSI, BiSS-C, EnDat, HIPERFACE, SPI or other), and confirm cable length, clock rate and latency.
6. Select a velocity estimation method matched to the speed range and control rate.
7. Define the start-up sequence: absolute read-out, homing, commutation alignment.
8. Plan calibration (commutation offset, sin/cos correction, zero position) and its storage.
9. Define diagnostics and fault responses (signal monitoring, CRC, plausibility checks, redundancy).
10. Verify temperature, vibration, contamination and EMC conditions at the installed location, and test accuracy over the full stroke at hot and cold temperatures.

**Conclusion**

Feedback devices connect the control loops to the physical axis, so their placement, accuracy, resolution, latency and robustness set the performance limits of an electric end effector. Compact grippers often use a magnetic absolute encoder or an incremental encoder with Hall sensors on the motor shaft, with load-side sensing added where finger position accuracy or part verification requires it. Good designs separate resolution from accuracy, account for the transmission between sensor and finger, pick an interface and velocity-estimation method suited to the dynamics, calibrate commutation and analog signals, and include diagnostics (and redundancy where safety requires). Force and current feedback complete the picture for force-controlled grasping. The simulated numbers here use illustrative parameters, and real products and installations will differ and should be verified against datasheets and measurements.

**Related Topics**

- Position, speed and force control loops and their bandwidth requirements
- Field-oriented control and commutation of brushless motors
- Force and tactile sensing for grippers
- Current sensing and ADC synchronization in motor drives
- Observers and state estimation for velocity and disturbance
- Functional safety and safe feedback (IEC 61800-5-2, ISO 13849-1)
- Thermal management and derating of electric actuators
- Transmission mechanisms: lead screws, gear trains, backlash and compliance
- Fieldbus, EtherCAT and IO-Link integration of grippers and sensors
- EMC, cabling and connectors for robot-mounted tools