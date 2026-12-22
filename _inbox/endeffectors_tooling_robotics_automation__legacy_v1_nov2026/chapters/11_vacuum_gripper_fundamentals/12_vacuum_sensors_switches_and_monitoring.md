## Vacuum Sensors, Switches, and Monitoring


Vacuum gripping is invisible. A cup can look sealed and still be leaking, and a part can be on the gripper one moment and gone the next. **Vacuum sensors** (devices that output a continuous or digital signal proportional to pressure), **vacuum switches** (devices that change a binary electrical state at a set pressure), and **monitoring logic** (software that interprets those signals) are what make a vacuum gripper observable, safe, and diagnosable. This reference covers measurement physics, sensor and switch technologies, placement, signal conditioning, interfaces, control logic, diagnostics, calibration, and failure modes for vacuum monitoring in robotic end-effectors.

---

### Role of Vacuum Monitoring in End-Effectors

| Function | What is measured | Typical use |
| --- | --- | --- |
| Part-presence detection | Vacuum level at cups after contact | Confirms that a part is gripped before the robot moves |
| Grip integrity during motion | Vacuum level over time | Detects leakage or part slip while the robot transports |
| Generator control | Vacuum level in the circuit or tank | Hysteresis switching of the ejector or pump for energy saving |
| Safety interlock | Vacuum above a minimum threshold | Permits motion only when holding is assured |
| Diagnostics | Evacuation time, leak rate, filter pressure drop | Predictive maintenance and fault localization |
| Process quality | Vacuum signature per pick | Detects wrong part, damaged part, or cup wear |
| Release confirmation | Return of pressure toward atmosphere | Confirms that the part is free before retraction |

**Key Points**

- A vacuum signal is an indirect measure of grip. It reports pressure in the circuit, not force on the part.
- The same sensor can serve control, presence detection, and diagnostics if sampling and logic are designed for all three.
- Where a dropped part is hazardous, vacuum monitoring should be combined with mechanical retention and assessed under applicable functional safety standards.

---

### Terminology and Units

Pressure can be stated against several references. Gas-law and flow calculations require **absolute** pressure.

| Term | Meaning |
| --- | --- |
| Absolute pressure | Pressure referenced to a perfect vacuum, $p_{abs}$ |
| Gauge pressure | Pressure referenced to local atmosphere; vacuum values are negative |
| Differential pressure | Difference between two measured points |
| Vacuum level (depth) | Magnitude below atmosphere, $p_{vac} = p_{atm} - p_{abs}$ |
| Hysteresis (switch) | Difference between switching-on and switching-off points |
| Full scale (FS) | Maximum span of the sensor range |
| Proof pressure | Maximum pressure the sensor survives without shifting calibration |
| Burst pressure | Pressure at which the sensing element may rupture |

$$p_{abs} = p_{atm} + p_{gauge}$$

| Conversion | Value |
| --- | --- |
| 1 atm | 101.325 kPa = 1013.25 mbar = 760 Torr |
| −60 kPa gauge | ≈ 41.3 kPa abs |
| −80 kPa gauge | ≈ 21.3 kPa abs |
| −90 kPa gauge | ≈ 11.3 kPa abs |
| 1 kPa | 10 mbar ≈ 7.5 Torr ≈ 0.2953 inHg |

Vendors also use "% vacuum," which is a vendor-dependent convention. Always read the unit and reference on the data sheet before comparing sensors.

---

### Measurement Fundamentals

#### Sensor Reference Types

| Reference type | Behavior | Implication for grippers |
| --- | --- | --- |
| Gauge (vented) | Reference port open to ambient | Reads vacuum relative to local atmosphere; most common in grippers; automatically tracks weather and altitude |
| Absolute (sealed reference) | Reference chamber sealed at a fixed pressure | Reading is independent of weather, but vacuum depth relative to local atmosphere shifts with ambient pressure |
| Differential | Two ports | Used across filters, orifices, or between two zones |

Holding force depends on the **difference** between atmosphere and cup pressure. A gauge sensor reports this difference directly, which makes it the natural choice for hold-force-related thresholds. [Inference] An absolute sensor requires a separate atmospheric reference if thresholds are expressed as vacuum depth.

#### Accuracy, Range, and Resolution

For a sensor with accuracy specified as a percentage of full scale, the absolute error is constant across the range:

$$e_{abs} = \frac{\%FS}{100}\cdot FS$$

The relative error grows as the reading approaches zero:

$$e_{rel} = \frac{e_{abs}}{|p_{reading}|}$$

**Example**

A sensor has range −100 to 0 kPa and ±1.0 %FS accuracy. Then $e_{abs} = 1.0$ kPa. At −80 kPa the relative error is 1.25 %. At −10 kPa the relative error is 10 %. A sensor used for a low-vacuum threshold near −10 kPa should have a tighter span or better accuracy than one used near −80 kPa.

**Range selection guidance**

- Choose a range that places the working and alarm thresholds in the middle region of the span.
- A range of about −100 to 0 kPa suits most ejector and pump grippers. Low-vacuum grippers (blowers, high-flow foam grippers) operate at shallow vacuum and benefit from narrower ranges such as −20 to 0 kPa. [Inference: typical ranges; confirm per product]
- Observe the proof and burst ratings. A sensor on a circuit that also receives a blow-off pulse can be exposed to positive pressure and must be rated for it.

#### Response Time

The sensor's electrical response time is typically milliseconds or less. The **effective** response time of the measurement is often set by the pneumatic path: the tubing volume, fitting restrictions, and filter between the cup and the sensing port.

For a sensing port volume $V_{tap}$ connected to the cup through a conductance $C_{tap}$:

$$\tau_{tap} = \frac{V_{tap}}{C_{tap}}$$

[Inference] To observe fast vacuum transients, such as the moment of seal at contact, the sensor should be mounted close to the cups with a short, wide tap line. The model is simplified, since gas flow at large pressure ratios is not purely exponential.

---

### Sensing Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Piezoresistive silicon (MEMS) | Diaphragm strain changes the resistance of a bridge | Compact, low cost, fast, good accuracy; dominant in gripper sensors | Media compatibility limits; temperature compensation needed |
| Ceramic capacitive or thick-film | Ceramic diaphragm deflection changes capacitance or strain-gauge resistance | Robust, good media resistance, stable | Larger, usually higher cost |
| Stainless steel diaphragm with thin-film strain gauges | Metal diaphragm with deposited gauges | High overpressure rating, good media isolation | Larger and costlier; unusual for compact grippers |
| Thermal conductivity (Pirani) | Heat loss of a heated filament depends on gas density | Suited to lower pressures (rough and medium vacuum) | Gas-type dependent; not used for typical gripper ranges |
| Mechanical diaphragm switch | Diaphragm moves against a spring to actuate a micro-switch | No power needed for sensing; simple | Limited accuracy and adjustability; contact wear |
| Flow-based sensing (indirect) | Detects airflow into the generator or through a cup | Reveals cup-open or leaking states that pressure alone can miss | Needs a flow sensor; adds series resistance |

**Typical gripper vacuum sensors**

[Inference: typical, vendor-dependent] Compact piezoresistive sensors with 0 to 10 V, 4 to 20 mA, or digital outputs, with push-in or small threaded ports (such as M5 or G1/8), are the most common in robotic grippers. Integrated sensors inside intelligent ejectors reduce wiring and tubing.

---

### Vacuum Switches

A vacuum switch converts a pressure threshold into an electrical state change. Modern switches are electronic sensors with adjustable setpoints; legacy switches are mechanical.

| Type | Mechanism | Setpoint adjustment | Typical output |
| --- | --- | --- | --- |
| Mechanical (diaphragm and spring) | Diaphragm force versus spring preload | Screw or dial | Dry contact (NO/NC/changeover) |
| Electronic with digital display | Piezoresistive sensor plus comparator | Buttons or teach-in | PNP/NPN transistor output |
| Electronic with analog and switch outputs | Sensor with both | Buttons or software | Analog plus PNP/NPN |
| IO-Link switch/sensor | Sensor with digital communication | Configured via master | IO-Link plus SIO-mode switching output |

#### Switch Parameters

| Parameter | Meaning |
| --- | --- |
| Setpoint $p_{SP}$ | Pressure at which the output changes state |
| Reset point $p_{RP}$ | Pressure at which the output changes back |
| Hysteresis | $\left|p_{SP} - p_{RP}\right|$; prevents chatter around the threshold |
| Output function | Hysteresis mode (single setpoint) or window mode (two setpoints) |
| Switching delay or debounce time | Delay before the output changes, to ignore short transients |
| Output logic | Normally open or closed; PNP (sourcing) or NPN (sinking) |
| Repeatability | Spread of the switching point over repeated cycles |

#### Hysteresis and Window Modes

**Hysteresis mode** gives one threshold with a deadband. For vacuum, the output is typically ON when the vacuum is deeper than $p_{SP}$ and OFF when it falls shallower than $p_{RP}$.

**Window mode** gives two thresholds and the output is ON when the pressure lies between them. Window mode is useful for detecting that a vacuum is inside a plausible range for a *correct* part. A vacuum too shallow suggests a leak or no part; a vacuum too deep may suggest a blocked cup or a wrong part.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Vacuum Switch Hysteresis and Window Modes (svg_diagram)</title>

<rect width="900" height="380" fill="`#ffffff`" />

<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Vacuum Switch Hysteresis and Window Modes (svg_diagram)</text>

<text x="230" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">Hysteresis mode</text>

<line x1="60" y1="70" x2="60" y2="230" stroke="`#222222`" stroke-width="2" />

<line x1="60" y1="230" x2="400" y2="230" stroke="`#222222`" stroke-width="2" />

<line x1="60" y1="110" x2="400" y2="110" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="396" y="104" text-anchor="end" fill="`#c0392b`">p_SP (switch ON)</text>

<line x1="60" y1="150" x2="400" y2="150" stroke="`#1e8449`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="396" y="168" text-anchor="end" fill="`#1e8449`">p_RP (switch OFF)</text>

<polyline fill="none" stroke="`#1f4e9c`" stroke-width="2.5" points="70,220 120,180 170,128 200,100 240,116 280,134 310,158 340,184 380,212" />

<text x="65" y="62" fill="`#111111`">Vacuum depth</text>

<text x="230" y="256" text-anchor="middle" fill="`#111111`">Time</text>

<text x="230" y="276" text-anchor="middle" fill="`#111111`">Output ON above p_SP, OFF below p_RP</text>

<text x="670" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">Window mode</text>

<line x1="500" y1="70" x2="500" y2="230" stroke="`#222222`" stroke-width="2" />

<line x1="500" y1="230" x2="840" y2="230" stroke="`#222222`" stroke-width="2" />

<rect x="500" y="100" width="340" height="60" fill="`#d5f5e3`" opacity="0.7" />

<text x="836" y="94" text-anchor="end" fill="`#1e8449`">upper limit</text>

<text x="836" y="176" text-anchor="end" fill="`#1e8449`">lower limit</text>

<text x="670" y="135" text-anchor="middle" fill="`#111111`">OK window: output ON</text>

<polyline fill="none" stroke="`#1f4e9c`" stroke-width="2.5" points="510,220 560,190 610,140 660,122 720,126 770,118 800,150 830,210" />

<text x="505" y="62" fill="`#111111`">Vacuum depth</text>

<text x="670" y="256" text-anchor="middle" fill="`#111111`">Time</text>

<text x="670" y="276" text-anchor="middle" fill="`#111111`">Output ON only inside the window</text>

<text x="450" y="330" text-anchor="middle" fill="`#111111`">Hysteresis suppresses chatter. Window mode screens both too little and too much vacuum.</text>

</svg>

#### Electrical Output Types

| Output | Description | Notes |
| --- | --- | --- |
| PNP (sourcing) | Output pulls the signal line to the supply positive when active | Common in Europe; match PLC input type |
| NPN (sinking) | Output pulls the signal line to ground when active | Common in some Asian markets |
| Push-pull | Can both source and sink | Flexible, sometimes configurable |
| Relay or dry contact | Mechanical contact closure | Slow, good for isolation; limited cycle life |
| Analog voltage (0 to 10 V, 1 to 5 V) | Proportional to pressure | Susceptible to noise over long cables |
| Analog current (4 to 20 mA) | Proportional to pressure | Robust against noise and cable resistance; live zero allows wire-break detection |
| IO-Link | Digital point-to-point communication | Carries process data, parameters, and diagnostics |

---

### Signal Interfaces and Scaling

#### Analog Scaling

For a linear 4 to 20 mA output over a span from $p_{min}$ to $p_{max}$:

$$p = p_{min} + \frac{I - 4}{16}\,(p_{max} - p_{min})$$

For a linear 0 to 10 V output:

$$p = p_{min} + \frac{U}{10}\,(p_{max} - p_{min})$$

**Example**

A sensor spans −100 to 0 kPa on 4 to 20 mA. A reading of 8 mA gives:

$$p = -100 + \frac{8-4}{16}\cdot 100 = -75\ \text{kPa}$$

An analog input card digitizes the signal with a resolution set by its bit depth. For an $N$-bit converter over a span, the quantization step is:

$$\Delta p_{q} = \frac{p_{max}-p_{min}}{2^{N}}$$

For a 12-bit input over 100 kPa, $\Delta p_q \approx 0.024$ kPa. Input noise, filtering, and the sensor's own accuracy normally dominate over quantization.

#### Live Zero and Fault Detection

A 4 to 20 mA signal below about 3.6 mA typically indicates a broken wire or sensor failure. [Inference] The exact fault thresholds follow NAMUR NE 43 for some devices, but vary among vendors. Voltage outputs from 0 V cannot distinguish between zero pressure and a broken wire, whereas 1 to 5 V outputs have a live zero.

#### Interface Comparison

| Interface | Wiring | Noise immunity | Diagnostics | Cost | Best use |
| --- | --- | --- | --- | --- | --- |
| PNP/NPN switch output | 3-wire | High (digital) | None | Low | Simple presence checks |
| 0 to 10 V analog | 3-wire | Moderate | Limited | Low | Short cable runs, simple trending |
| 4 to 20 mA analog | 2- or 3-wire | High | Wire-break detection | Low to moderate | Longer cables, noisy environments |
| IO-Link | 3- or 5-wire standard M12/M8 | High | Rich: parameters, events, process data | Moderate | Multi-sensor tools; condition monitoring |
| Fieldbus-integrated (EtherCAT, PROFINET, etc.) | Bus cable | High | Rich | Higher | Tool-changer-based grippers with integrated electronics |

**Tool changer consideration.** Each signal that crosses a robot tool changer consumes a contact. IO-Link or an on-tool fieldbus node reduces the number of electrical contacts required for multiple sensors, which is advantageous for quick-change end-effectors.

---

### Sensor Placement and Pneumatic Design

```mermaid
flowchart LR
    CUPS["Suction cups"] --> LIM["Flow limiters"]
    LIM --> MAN["Manifold"]
    MAN --> S1(("Sensor A: cup side"))
    MAN --> FIL["Filter"]
    FIL --> VAL["Vacuum valve"]
    VAL --> S2(("Sensor B: generator side"))
    VAL --> TANK["Tank"]
    TANK --> S3(("Sensor C: tank"))
    TANK --> CHK["Check valve"]
    CHK --> GEN["Generator"]
```

| Tap location | Reads | Use case | Caution |
| --- | --- | --- | --- |
| At the cup manifold (cup side) | True cup vacuum, including leakage effects | Part presence, grip integrity, release confirmation | Exposed to contaminants unless filtered; use a short tap line |
| Downstream of the filter | Clean-side vacuum | Protecting sensor from contamination | A clogged filter makes this read deeper than the true cup vacuum |
| In the vacuum tank | Stored vacuum level | Hysteresis control of generator | Does not reflect cup condition if a valve isolates the tank |
| At the generator inlet | Generator operating point | Generator health, energy monitoring | Not representative of cup state |
| Per zone | Zone-specific vacuum | Multi-zone grippers; partial-coverage picks | Needs more sensors and ports |
| Across the filter (differential) | Filter pressure drop | Predictive filter replacement | Requires two taps or a differential sensor |

**Design guidance**

- Mount the sensor at a point that represents the quantity of interest. A tank sensor is not a part-presence sensor.
- Keep the tap line short and wide. A long, narrow tap adds delay and low-pass filtering to the measured signal.
- Minimize dead volume at the sensor. Dead volume must be evacuated and vented at every cycle.
- Protect the sensing port from liquids and particles with a small filter or hydrophobic element where the application demands it.
- Orient the port so that condensate does not collect on the sensing diaphragm.
- Where a blow-off pulse is used, confirm the sensor is rated for positive pressure, or isolate it during the pulse.

---

### Monitoring Strategies

#### Cycle Phases and Typical Signatures

A single pick generates a recognizable pressure profile.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 370" width="900" height="370" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Cup Vacuum Signature over One Pick Cycle (svg_diagram)</title>

<rect width="900" height="370" fill="`#ffffff`" />

<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Cup Vacuum Signature over One Pick Cycle (svg_diagram)</text>

<line x1="80" y1="45" x2="80" y2="290" stroke="`#222222`" stroke-width="2" />

<line x1="80" y1="290" x2="870" y2="290" stroke="`#222222`" stroke-width="2" />

<text x="30" y="170" text-anchor="middle" transform="rotate(-90 30 170)" fill="`#111111`">Vacuum depth</text>

<text x="475" y="332" text-anchor="middle" fill="`#111111`">Time</text>

<line x1="80" y1="105" x2="870" y2="105" stroke="`#1e8449`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="866" y="99" text-anchor="end" fill="`#1e8449`">hold threshold</text>

<line x1="80" y1="180" x2="870" y2="180" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="866" y="198" text-anchor="end" fill="`#c0392b`">presence threshold</text>

<polyline fill="none" stroke="`#1f4e9c`" stroke-width="2.5" points="90,288 200,288 230,260 260,200 290,150 330,115 380,100 560,98 640,110 700,150 730,230 760,280 840,288" />

<line x1="200" y1="45" x2="200" y2="290" stroke="`#888888`" stroke-width="1" stroke-dasharray="3,4" />

<text x="200" y="58" text-anchor="middle" fill="`#111111`">1 contact</text>

<line x1="330" y1="45" x2="330" y2="290" stroke="`#888888`" stroke-width="1" stroke-dasharray="3,4" />

<text x="330" y="58" text-anchor="middle" fill="`#111111`">2 seal</text>

<line x1="470" y1="45" x2="470" y2="290" stroke="`#888888`" stroke-width="1" stroke-dasharray="3,4" />

<text x="470" y="58" text-anchor="middle" fill="`#111111`">3 transport</text>

<line x1="680" y1="45" x2="680" y2="290" stroke="`#888888`" stroke-width="1" stroke-dasharray="3,4" />

<text x="680" y="58" text-anchor="middle" fill="`#111111`">4 release</text>

<text x="475" y="354" text-anchor="middle" fill="`#111111`">Evacuation slope, plateau level, and release decay together form a per-pick signature.</text>

</svg>

| Phase | Expected signal | What deviations indicate |
| --- | --- | --- |
| Idle | Near 0 kPa gauge | Offset drift if reading is not near zero when vented |
| Contact and evacuation | Rapid fall toward working vacuum | Slow slope: leak, clogged filter, weak generator, porous part |
| Seal confirmed | Plateau at or beyond presence threshold | Plateau too shallow: partial seal; too deep: wrong part or blocked cup |
| Transport | Stable plateau | Downward drift: leak or part slip; spikes: vibration or flexing |
| Release | Rapid rise toward atmosphere | Slow rise: blocked blow-off, valve fault, or sticky seal |
| Post-release | Return to baseline | Residual vacuum: venting fault |

#### Part-Presence Logic

A simple presence check compares the cup vacuum to a threshold after a settling time:

$$\text{present} = \left(p_{vac}(t) \ge p_{pres}\right)\ \text{held for}\ t_{debounce}$$

A **two-threshold** scheme separates a coarse *presence* threshold from a deeper *hold* threshold. The presence threshold confirms that the cups have sealed enough to start lifting. The hold threshold, derived from the holding-force calculation, confirms that the vacuum is deep enough for safe transport.

#### Setting Thresholds from Holding Force

The minimum vacuum required for a vertical lift with suction-force-only holding is:

$$\Delta p_{req} = \frac{SF\cdot m\,(g+a)}{n\cdot A_{eff}}$$

where $SF$ is the safety factor, $m$ the part mass, $g$ gravitational acceleration, $a$ peak acceleration, $n$ the number of cups, and $A_{eff}$ the effective area per cup.

**Example**

For $m = 4$ kg, $a = 6$ m/s², $SF = 2$, $n = 4$, and cup diameter 40 mm ($A \approx 1.257\times10^{-3}$ m²):

$$\Delta p_{req} = \frac{2\cdot 4\cdot (9.81+6)}{4\cdot 1.257\times10^{-3}} \approx 25.2\ \text{kPa}$$

The physical minimum is about −25 kPa gauge. The monitoring threshold should be set deeper than this value to include margin for cup wear, surface variation, sensor tolerance, and dynamic loads. A value such as −40 kPa gauge would leave margin in this example. [Inference: margin sizing is application-specific]

**Sensor tolerance in threshold margin.** If the sensor has ±1 kPa error and the alarm is set at −40 kPa, the true vacuum at alarm can range from −39 to −41 kPa. The margin to the −25 kPa requirement remains substantial in this case. Where the margin is thin, tighter sensors or deeper thresholds are needed.

#### Leak Rate Estimation During Hold

After the generator is isolated by a check valve or the vacuum valve closes, the pressure drift gives a leak estimate. For a circuit volume $V$ with measured pressure rise $\Delta p$ over time $\Delta t$:

$$Q_L \approx \frac{V\,\Delta p}{\Delta t}$$

This yields a throughput in pressure × volume per time. The estimate assumes isothermal gas and a constant leak.

**Example**

A 0.3 L gripper circuit rises from 20 kPa abs to 26 kPa abs in 12 s:

$$Q_L \approx \frac{0.3\cdot 6}{12} = 0.15\ \text{kPa·L/s} = 9\ \text{kPa·L/min}$$

This corresponds to roughly $9/101.3 \approx 0.089$ L/min of free air. Trending $Q_L$ per cycle reveals gradual cup wear.

#### Evacuation Time Monitoring

For a generator with approximately constant effective speed $S_{eff}$, the time to evacuate volume $V$ from $p_i$ to $p_f$ is:

$$t = \frac{V}{S_{eff}}\ln\frac{p_i}{p_f}$$

Manufacturer evacuation-time data and measured baselines are more reliable than this idealized formula. In monitoring, the key quantity is the **ratio** of the measured evacuation time to the baseline recorded for a healthy system. A ratio that creeps upward over weeks signals filter loading, cup wear, or generator degradation.

#### Monitoring Logic Overview

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Evacuating: pick command
    Evacuating --> Holding: vacuum above presence threshold within timeout
    Evacuating --> Fault_NoPart: timeout expired
    Holding --> Transporting: vacuum above hold threshold
    Transporting --> Fault_Drop: vacuum below hold threshold
    Transporting --> Releasing: place command
    Releasing --> Idle: vacuum near zero
    Releasing --> Fault_Release: release timeout expired
    Fault_NoPart --> Idle: reset
    Fault_Drop --> Idle: reset
    Fault_Release --> Idle: reset
```

---

### Condition Monitoring and Diagnostics

| Metric | How obtained | Indicates |
| --- | --- | --- |
| Evacuation time | Time from valve open to presence threshold | Filter loading, leaks, generator health |
| Plateau vacuum | Average during transport | Cup seal quality, part porosity |
| Leak rate during hold | Pressure drift after isolation | Cup wear, fitting leaks, check-valve leakage |
| Release time | Time from vent command to pressure near zero | Blow-off or vent restriction |
| Filter pressure drop | Differential or dual sensor | Filter loading |
| Cycle count per cup | Counter | Remaining cup life |
| Generator duty cycle | Fraction of time the generator is on | Leakage growth, energy use |
| Air consumption (with flow sensor) | Integrated flow meter | Energy use and efficiency |
| Sensor zero offset when vented | Reading with ports open | Sensor drift or contamination |

#### Statistical Baselines and Drift Detection

A simple approach is to track each metric against a rolling baseline. With a running mean $\mu$ and standard deviation $\sigma$ from healthy operation, flag a sample $x$ as abnormal if:

$$\left|x - \mu\right| > k\,\sigma$$

with $k$ typically between 3 and 4 in industrial monitoring. [Inference: appropriate $k$ depends on the process distribution and acceptable false-alarm rate]

An exponentially weighted moving average (EWMA) is useful for slow drifts:

$$z_t = \lambda\,x_t + (1-\lambda)\,z_{t-1}$$

with smoothing factor $0 < \lambda \le 1$. Smaller $\lambda$ gives stronger smoothing and slower response.

#### Python Monitoring Example

```python
import math
from dataclasses import dataclass, field
from collections import deque

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def leak_rate_kpa_l_min(volume_l, p_start_abs, p_end_abs, dt_s):
    return volume_l * (p_end_abs - p_start_abs) / dt_s * 60.0


def required_vacuum_kpa(mass_kg, accel, safety, n_cups, cup_d_m, g=9.81):
    area = math.pi * (cup_d_m / 2.0) ** 2
    return safety * mass_kg * (g + accel) / (n_cups * area) / 1000.0


def scale_4_20(i_ma, p_min, p_max):
    if i_ma < 3.6:
        raise ValueError("signal below live-zero: wire break or sensor fault")
    return p_min + (i_ma - 4.0) / 16.0 * (p_max - p_min)


@dataclass
class Ewma:
    lam: float = 0.1
    value: float = None

    def update(self, x):
        self.value = x if self.value is None else self.lam * x + (1 - self.lam) * self.value
        return self.value


@dataclass
class Baseline:
    window: int = 200
    data: deque = field(default_factory=deque)

    def add(self, x):
        self.data.append(x)
        if len(self.data) > self.window:
            self.data.popleft()

    def is_outlier(self, x, k=3.5):
        if len(self.data) < 30:
            return False
        mu = sum(self.data) / len(self.data)
        var = sum((d - mu) ** 2 for d in self.data) / (len(self.data) - 1)
        sd = math.sqrt(var)
        return sd > 0 and abs(x - mu) > k * sd


if __name__ == "__main__":
    p = scale_4_20(8.0, -100.0, 0.0)
    print(f"Scaled pressure: {p:.1f} kPa gauge")

    req = required_vacuum_kpa(4.0, 6.0, 2.0, 4, 0.040)
    print(f"Required vacuum: {req:.1f} kPa")

    q = leak_rate_kpa_l_min(0.3, to_abs(-81.3), to_abs(-75.3), 12.0)
    print(f"Leak throughput: {q:.1f} kPa*L/min")

    base = Baseline()
    for t in [0.40, 0.41, 0.39, 0.42, 0.40] * 8:
        base.add(t)
    print("Normal sample outlier:", base.is_outlier(0.41))
    print("Slow sample outlier:", base.is_outlier(0.60))

    ew = Ewma(lam=0.2)
    for v in [0.40, 0.42, 0.45, 0.50]:
        z = ew.update(v)
    print(f"EWMA after drift: {z:.3f}")
```

**Output**

```text
Scaled pressure: -75.0 kPa gauge
Required vacuum: 25.2 kPa
Leak throughput: 6.0 kPa*L/min
Normal sample outlier: False
Slow sample outlier: True
EWMA after drift: 0.419
```

#### IEC 61131-3 Structured Text: Pick Monitoring with Debounce and Drop Detection

```text
VAR_INPUT
    vac_kpa       : REAL;   (* gauge, negative = vacuum *)
    pick_cmd      : BOOL;
    release_cmd   : BOOL;
END_VAR
VAR_OUTPUT
    part_present  : BOOL;
    grip_ok       : BOOL;
    fault_no_part : BOOL;
    fault_drop    : BOOL;
    fault_release : BOOL;
END_VAR
VAR CONSTANT
    P_PRESENT_KPA : REAL := -40.0;   (* presence threshold *)
    P_HOLD_KPA    : REAL := -45.0;   (* hold threshold, from holding-force calculation plus margin *)
    P_VENTED_KPA  : REAL := -5.0;    (* considered released above this *)
END_VAR
VAR
    tPresent      : TON;
    tNoPart       : TON;
    tDrop         : TON;
    tRelease      : TON;
END_VAR

(* Presence: vacuum deeper than threshold for 80 ms *)
tPresent(IN := pick_cmd AND (vac_kpa <= P_PRESENT_KPA), PT := T#80MS);
part_present := tPresent.Q;

(* No-part fault: presence not reached within 1.5 s of pick *)
tNoPart(IN := pick_cmd AND NOT part_present, PT := T#1500MS);
fault_no_part := tNoPart.Q;

(* Grip OK: deeper than hold threshold *)
grip_ok := part_present AND (vac_kpa <= P_HOLD_KPA);

(* Drop fault: vacuum shallower than hold threshold for 50 ms while holding *)
tDrop(IN := part_present AND pick_cmd AND NOT release_cmd AND (vac_kpa > P_HOLD_KPA), PT := T#50MS);
fault_drop := tDrop.Q;

(* Release fault: not vented within 1 s of release command *)
tRelease(IN := release_cmd AND (vac_kpa < P_VENTED_KPA), PT := T#1000MS);
fault_release := tRelease.Q;
```

The timers act as debounce filters so that vibration spikes do not cause nuisance faults. Threshold and timer values are placeholders and must be calibrated against the real gripper.

---

### IO-Link Integration

IO-Link is a point-to-point digital communication standard (IEC 61131-9) that runs over standard unshielded cables up to 20 m. A sensor connects to an **IO-Link master**, which bridges to the PLC or fieldbus.

| Data type | Content | Use in vacuum monitoring |
| --- | --- | --- |
| Process data | Cyclic measured value and switching states | Real-time vacuum value, switch status |
| Parameter data (ISDU) | Acyclic read and write of configuration | Setpoints, hysteresis, units, filter time, teach values |
| Events | Acyclic diagnostic messages | Wire break, over-range, internal fault |
| Device identification | Vendor, product, serial number | Asset tracking and automatic device replacement |

**Benefits for end-effectors**

- Parameters are stored in the master and can be downloaded automatically to a replacement sensor, which supports fast changeover.
- Process data carries the full analog value without analog noise or scaling errors.
- A single M12 or M8 connection can carry both measured value and switch states.
- Events and diagnostic data enable condition monitoring without extra wiring.

**Limitations**

- Cycle time is bounded by the IO-Link transmission rate (COM1, COM2, or COM3) and the number of process data bytes. [Inference] Transport-phase monitoring at several milliseconds is typical, but very fast transients may be better captured by a local switching output.
- Many sensors offer both IO-Link and a switching output (SIO mode). A local switch output can serve a hard-wired safety or fast-response path while IO-Link serves diagnostics.

---

### Safety and Standards Considerations

- A vacuum sensor or switch used to prevent robot motion without secure holding performs a **safety-related control function** whenever a dropped part creates a hazard. Such functions should be assessed under ISO 13849-1 or IEC 62061, with an appropriate performance level or SIL target, diagnostic coverage, and architecture (for example, redundant channels). A standard industrial vacuum switch is generally not certified for safety functions unless the manufacturer states so. [Inference: verify certification per product]
- Common hardware practices for higher assurance include two independent sensors, comparing channels for plausibility, and verifying zero offset when the gripper is vented.
- Pneumatic fluid power systems are covered by ISO 4414, and graphical symbols for pressure sensors and switches are in ISO 1219-1.
- Robot safety requirements for industrial robots are in ISO 10218-1 and -2, and collaborative applications are further treated in ISO/TS 15066. Vacuum gripping hazards, including part drop and unexpected release, should be part of the application risk assessment.
- Vacuum is not a fail-safe holding mechanism. Loss of air supply or power can lead to loss of vacuum. Check valves and tanks extend the hold time but do not guarantee holding. Mechanical retention should be considered where part drop is hazardous.
- Vent or isolate the system before maintenance, because residual vacuum remains in tanks and lines.

---

### Calibration, Installation, and Maintenance

#### Installation Practices

| Item | Guidance |
| --- | --- |
| Port connection | Use the correct thread and seal type; avoid excessive torque on small plastic ports |
| Orientation | Mount so condensate drains away from the sensing diaphragm |
| Vibration | Mount rigidly or use damping; avoid cable strain on the connector |
| Cable routing | Route away from motor and valve power cables; use shielded cable for analog signals where recommended |
| Tool changer | Allocate contacts for sensor power and signals; consider IO-Link to reduce contacts |
| Temperature | Keep within the sensor's rated range; consider heat from nearby actuators |
| Media compatibility | Verify wetted materials for oils, coolants, and cleaning chemicals |

#### Zero and Span Verification

1. Vent the sensor to atmosphere (open the port or disconnect the tubing).
2. Read the output. A gauge sensor should read approximately zero. Record the offset.
3. Compare the reading against a calibrated reference gauge at one or more vacuum points.
4. Adjust zero (many sensors offer a zero-offset or auto-zero function) or record a correction.
5. Document the results and the next calibration due date.

**Example of offset impact**

If a sensor with range −100 to 0 kPa reads +1.5 kPa when vented, the offset error is 1.5 kPa. Without correction, a threshold set at −40 kPa would trigger at an actual vacuum of about −41.5 kPa.

#### Maintenance Schedule

| Task | Interval [Inference: application-dependent] | Notes |
| --- | --- | --- |
| Zero-offset check when vented | Per shift, per day, or at every power-up (automated) | Detects drift and contamination |
| Inspect port filter or tap line | Periodic; shorter in dusty or wet settings | Clogged taps slow response and distort readings |
| Functional test of switch outputs | Periodic, and after any change | Confirm setpoints and logic |
| Calibration against a reference | Per manufacturer or quality system | Required for regulated or quality-critical processes |
| Cable and connector inspection | Periodic | Flexing at the robot wrist is a common failure point |
| Review of trend data | Weekly or monthly | Catch gradual degradation early |

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Presence signal flickers | Threshold too close to plateau; vibration; no debounce | Increase hysteresis; add debounce time; move threshold; check cup condition |
| False "no part" on porous parts | Leakage keeps vacuum shallow | Adjust threshold; use window logic; check generator flow capacity |
| Sensor reads stable while cups are weak | Sensor tap downstream of a clogged filter or at the tank | Move tap to cup side; add a second sensor |
| Reading does not return to zero when vented | Zero drift; blocked vent; contaminated diaphragm | Verify vent path; zero-adjust; clean or replace the sensor |
| Slow detected response at contact | Long or narrow tap line; large dead volume | Shorten tap; use a wider line; relocate sensor |
| Nuisance drop faults during fast motion | Transient vacuum dips from acceleration or vibration | Add debounce; filter the signal; recheck the threshold margin |
| Analog value noisy | Cable near power lines; ground loop; unshielded cable | Reroute; shield; use 4 to 20 mA or IO-Link |
| Signal below 3.6 mA (4 to 20 mA) | Wire break, connector fault, sensor failure | Inspect cable and connector; replace sensor |
| Sensor damaged after blow-off | Positive pressure exceeded the rating | Isolate the sensor during blow-off or select a sensor rated for it |
| Threshold behavior changes with weather or altitude | Absolute sensor used where gauge vacuum is intended | Use a gauge-type sensor or compensate with atmospheric reference |
| Good readings but part still drops | Vacuum depth alone does not reflect shear or dynamic loading | Reevaluate the force calculation; add friction or mechanical retention |
| Readings disagree between redundant sensors | Drift, blocked tap, or sensor failure | Run plausibility check; vent and compare; replace the faulty channel |

**Disclaimer.** The formulas and numerical examples assume idealized conditions: isothermal gas, constant pumping speed, constant leakage throughput, linear sensor response, and negligible tap-line dynamics. Actual behavior varies with temperature, sensor technology, tap geometry, supply pressure, contamination, and the flow regime. Typical ranges and interval suggestions are approximate and vendor- or application-dependent. Validate thresholds and logic with pressure-versus-time measurements on the real hardware, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Monitoring purposes defined: presence, hold integrity, control, safety, diagnostics
- [ ] Sensor reference type chosen (gauge for hold-force-related thresholds)
- [ ] Range selected so thresholds sit in the middle of the span
- [ ] Accuracy checked against the threshold margin
- [ ] Sensor placed where it represents the quantity of interest
- [ ] Tap line short and wide; dead volume minimized
- [ ] Contamination and liquid protection provided at the port
- [ ] Sensor rated for any positive pressure from blow-off, or isolated during the pulse
- [ ] Output type and interface chosen (PNP/NPN, 4 to 20 mA, IO-Link)
- [ ] Tool changer contact count considered
- [ ] Presence and hold thresholds derived from the holding-force calculation with margin
- [ ] Debounce and timeout values set and validated
- [ ] Fault states defined: no part, drop, release failure, sensor fault
- [ ] Baseline metrics recorded (evacuation time, plateau, leak rate, release time)
- [ ] Zero-offset check scheduled or automated
- [ ] Safety function assessed under ISO 13849-1 or IEC 62061 where part drop is hazardous
- [ ] Mechanical retention considered where hazard persists

---

**Key Points**

- Vacuum monitoring turns an invisible holding mechanism into an observable one, and the same sensor can serve control, presence detection, and diagnostics.
- A sensor reports pressure at its tap, so its location determines what it actually tells you about the grip.
- Sensor accuracy as a percentage of full scale gives a constant absolute error, which matters most for low-vacuum thresholds.
- Hysteresis, window logic, and debounce keep thresholds stable against vibration and transients.
- Evacuation time, plateau level, leak rate, and release time form a per-pick signature that supports predictive maintenance.
- Vacuum-based part-presence signals do not by themselves constitute a safety function, and part-drop hazards require appropriate safety assessment and mechanical retention.

**Conclusion**

Vacuum sensors, switches, and monitoring logic give a vacuum gripper the feedback needed for reliable picking, energy-efficient generator control, and early fault detection. Good results come from choosing a gauge sensor with adequate accuracy, placing it where it measures the relevant quantity, deriving thresholds from the holding-force requirement with margin, and filtering transients with hysteresis and debounce. Recording baselines and trending evacuation time, plateau vacuum, and leak rate converts the signal into a maintenance tool. Where a dropped part is hazardous, the monitoring chain must be assessed as a safety function and supplemented with mechanical retention.

**Related Topics**

- Vacuum holding force calculation and safety factors
- Vacuum ejectors with integrated sensors and energy-saving control
- Vacuum accumulators and tanks: hysteresis control and fill timeouts
- Vacuum filters, check valves, and flow limiters
- Zone-controlled and multi-zone vacuum grippers with per-zone sensing
- IO-Link device integration and parameter management for tooling
- Tool changer electrical and pneumatic interfaces
- Flow sensors and air-consumption monitoring for ejectors
- Functional safety for end-effectors: ISO 13849-1 and IEC 62061
- Predictive maintenance and machine-learning-based anomaly detection
- Blow-off and fast-release strategies
- Suction cup wear detection and replacement scheduling