## DC to DC Converters and Power Supply Design


### Role in Cyber-Physical Systems and Industry 4.0

A DC-DC converter transforms one DC voltage level into another with regulated output. In CPS and Industry 4.0 equipment, almost every electronic subsystem sits behind one or more converters:

- **Industrial 24 V bus** feeding PLCs, I/O modules, sensors, HMIs, and drive control boards. Industrial 24 V DC systems commonly tolerate a wide input window (often cited around 19.2–28.8 V for IEC 61131-2 class equipment, with wider ranges for transients). Check the standard edition and the device datasheet for exact limits.
- **Battery-powered mobile platforms** (AGVs, AMRs, cobots, handheld instruments) with 12 V, 24 V, 36 V, or 48 V packs whose voltage sags with state of charge.
- **Motor-drive auxiliary supplies**: gate-driver rails (for example +15 V/−5 V for IGBTs, or +18 V/−3 V to −5 V for SiC MOSFETs), current-sense front ends, and control logic isolated from the high-voltage DC bus.
- **Edge compute and communications** (SoC cores at 0.8–1.2 V, DDR rails, Ethernet PHYs, industrial wireless modules).
- **Analog and sensing chains** (ADC references, strain-gauge excitation, 4–20 mA loop supplies) that are sensitive to converter ripple and noise.

A converter is not just an energy-conversion block. Its efficiency, ripple, transient response, EMI, thermal behavior, and fault handling determine whether the surrounding CPS is accurate, available, and compliant.

**Key Points**

- The power stage topology sets the voltage relationship, isolation capability, and stresses on components.
- The control loop sets regulation accuracy, transient response, and stability.
- The input stage (protection, filtering, hold-up) determines survivability in a real industrial environment.
- Layout and EMI decisions are as important as component values.

### Linear vs Switching Regulation

| Property | Linear regulator (LDO) | Switching converter |
| --- | --- | --- |
| Conversion | Step-down only | Step-down, step-up, inverting, isolated |
| Efficiency | $\eta \approx V_{out}/V_{in}$ (at light quiescent current) | Typically 85–97 % depending on topology and load |
| Dissipation | $P_{d} = (V_{in} - V_{out})\,I_{out}$ | Dominated by conduction, switching, and magnetic losses |
| Noise | Very low, high PSRR at low frequency | Ripple and switching harmonics at $f_{sw}$ |
| Size and cost | Few components | Inductor/transformer, capacitors, controller |
| Typical CPS use | Analog rails, ADC references, post-regulation | Main rails, wide-range inputs, battery systems, isolated supplies |

A common design pattern is a switching pre-regulator followed by an LDO for noise-critical analog rails. The LDO's power-supply rejection ratio (PSRR) falls with frequency, so it attenuates 500 kHz ripple much less than 1 kHz ripple. Add an LC or ferrite-bead filter ahead of the LDO when the switching frequency lies in the region where PSRR has degraded.

### Switching Converter Fundamentals

A switching converter alternates a transistor between fully on and fully off, so ideally the switch dissipates little power. An inductor and capacitor smooth the pulsed energy into a nearly constant output.

#### Duty Cycle

The duty cycle $D$ is the fraction of each switching period $T_{sw} = 1/f_{sw}$ during which the main switch is on:

$$D = \frac{t_{on}}{T_{sw}}$$

#### Volt-Second Balance and Charge Balance

In steady state, two conservation principles give the ideal transfer functions:

- **Inductor volt-second balance:** the average voltage across an inductor over one period is zero, so the volt-seconds applied while the switch is on equal those applied while it is off.
- **Capacitor charge balance:** the average current through an output capacitor over one period is zero.

#### Conduction Modes

| Mode | Definition | Consequence |
| --- | --- | --- |
| CCM (continuous conduction mode) | Inductor current never reaches zero | Simple transfer function, $V_{out}$ independent of load |
| DCM (discontinuous conduction mode) | Inductor current returns to zero each cycle | $V_{out}$ depends on load, lower conduction loss at light load, different control dynamics |
| BCM / critical mode | Operation at the CCM/DCM boundary | Variable frequency, valley switching possible |

Synchronous converters can keep conducting negative inductor current (forced PWM), which makes them CCM at all loads, at the cost of light-load efficiency.

### Buck Converter (Step-Down)

The buck converter has a switch in series with the input, a freewheel path (diode or low-side MOSFET) from the switch node to ground, an inductor in series with the output, and an output capacitor.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Buck Converter Power Stage (svg_diagram)</text>
<line x1="60" y1="100" x2="130" y2="100" stroke="currentColor" stroke-width="2" />
<rect x="130" y="85" width="70" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="165" y="105" text-anchor="middle" fill="currentColor">Q1</text>
<line x1="200" y1="100" x2="300" y2="100" stroke="currentColor" stroke-width="2" />
<circle cx="250" cy="100" r="4" fill="currentColor" />
<text x="250" y="78" text-anchor="middle" fill="currentColor">SW</text>
<rect x="300" y="85" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="105" text-anchor="middle" fill="currentColor">L</text>
<line x1="380" y1="100" x2="560" y2="100" stroke="currentColor" stroke-width="2" />
<circle cx="450" cy="100" r="4" fill="currentColor" />
<text x="450" y="78" text-anchor="middle" fill="currentColor">Vout</text>
<line x1="450" y1="100" x2="450" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="150" x2="465" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="160" x2="465" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="450" y1="160" x2="450" y2="220" stroke="currentColor" stroke-width="2" />
<text x="475" y="158" fill="currentColor">Cout</text>
<line x1="550" y1="100" x2="550" y2="130" stroke="currentColor" stroke-width="2" />
<rect x="535" y="130" width="30" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="575" y="158" fill="currentColor">Load</text>
<line x1="550" y1="180" x2="550" y2="220" stroke="currentColor" stroke-width="2" />
<line x1="250" y1="100" x2="250" y2="145" stroke="currentColor" stroke-width="2" />
<line x1="238" y1="145" x2="262" y2="145" stroke="currentColor" stroke-width="2" />
<polygon points="238,170 262,170 250,147" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="250" y1="170" x2="250" y2="220" stroke="currentColor" stroke-width="2" />
<text x="270" y="162" fill="currentColor">D or Q2 (freewheel)</text>
<line x1="60" y1="100" x2="60" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="45" y1="140" x2="75" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="52" y1="150" x2="68" y2="150" stroke="currentColor" stroke-width="4" />
<line x1="60" y1="150" x2="60" y2="220" stroke="currentColor" stroke-width="2" />
<text x="35" y="150" text-anchor="end" fill="currentColor">Vin</text>
<line x1="60" y1="220" x2="560" y2="220" stroke="currentColor" stroke-width="2" />
<text x="310" y="242" text-anchor="middle" fill="currentColor">GND</text>
<text x="340" y="78" text-anchor="middle" fill="currentColor">iL</text>
<text x="320" y="275" text-anchor="middle" fill="currentColor">Q1 on: SW = Vin. Q1 off: SW is near 0 V (freewheel path conducts).</text>
</svg>

#### Ideal Relationships (CCM)

$$V_{out} = D\,V_{in} \quad\Rightarrow\quad D = \frac{V_{out}}{V_{in}}$$

Inductor ripple current (peak-to-peak):

$$\Delta I_L = \frac{V_{out}(1-D)}{L\,f_{sw}}$$

Minimum inductance for a target ripple ratio $r = \Delta I_L / I_{out}$:

$$L = \frac{V_{out}(1-D)}{f_{sw}\,r\,I_{out}}$$

Peak inductor current (sets saturation-current rating):

$$I_{L,pk} = I_{out} + \frac{\Delta I_L}{2}$$

Output voltage ripple (capacitive component, ideal capacitor):

$$\Delta V_{out} \approx \frac{\Delta I_L}{8\,f_{sw}\,C_{out}}$$

The ESR component adds approximately $\Delta I_L \cdot ESR$. For ceramic capacitors ESR is small, so the capacitive term dominates. For electrolytic or polymer capacitors, ESR often dominates.

RMS current in the output capacitor:

$$I_{C,rms} = \frac{\Delta I_L}{2\sqrt{3}}$$

The input capacitor sees pulsed current. Its RMS value is approximately:

$$I_{Cin,rms} \approx I_{out}\sqrt{D(1-D)}$$

with a worst case of $I_{out}/2$ at $D = 0.5$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Inductor Current in CCM (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="40" x2="60" y2="240" stroke="currentColor" stroke-width="2" />
<text x="60" y="34" text-anchor="middle" fill="currentColor">iL (A)</text>
<text x="590" y="232" text-anchor="end" fill="currentColor">time</text>
<polyline points="80,180 160,110 280,180 360,110 480,180" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="60" y1="145" x2="500" y2="145" stroke="currentColor" stroke-width="1" stroke-dasharray="6,4" />
<text x="505" y="149" fill="currentColor">Iout (average)</text>
<line x1="160" y1="110" x2="540" y2="110" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<line x1="280" y1="180" x2="540" y2="180" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<line x1="535" y1="110" x2="535" y2="180" stroke="currentColor" stroke-width="2" />
<text x="545" y="148" fill="currentColor">ΔIL</text>
<text x="110" y="98" text-anchor="middle" fill="currentColor">+(Vin-Vout)/L</text>
<text x="235" y="130" fill="currentColor">-Vout/L</text>
<line x1="80" y1="252" x2="160" y2="252" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="252" x2="280" y2="252" stroke="currentColor" stroke-width="2" stroke-dasharray="6,3" />
<text x="120" y="272" text-anchor="middle" fill="currentColor">Ton = D·T</text>
<text x="220" y="272" text-anchor="middle" fill="currentColor">Toff = (1-D)·T</text>
</svg>

**Example**

Design target: 24 V input to 5 V output, 3 A load, $f_{sw} = 500$ kHz, 30 % inductor ripple, 20 mV peak-to-peak output ripple budget.

1. $D = 5/24 = 0.2083$ (ideal, before losses).
2. Target ripple: $\Delta I_L = 0.3 \times 3 = 0.9$ A.
3. $L_{min} = \dfrac{5 \times 0.7917}{500\text{k} \times 0.9} \approx 8.80\ \mu\text{H}$. Choose a standard 10 µH inductor.
4. Actual ripple with 10 µH: $\Delta I_L = \dfrac{3.958}{500\text{k} \times 10\ \mu} = 0.792$ A. Peak current is $3.396$ A, so select an inductor with saturation current rated well above this (commonly 20–40 % margin, and above the converter's current-limit threshold).
5. Output capacitance: $C_{out} \ge \dfrac{0.792}{8 \times 500\text{k} \times 0.020} \approx 9.9\ \mu\text{F}$ effective capacitance. Because ceramic capacitance falls under DC bias, use for example 2 × 22 µF (rated 10 V or higher) and verify effective capacitance from the manufacturer's DC-bias curve.
6. Load-release overshoot (approximation from inductor energy dumped into the capacitor, $\tfrac12 L \Delta I^2 = \tfrac12 C\,[(V_{out}+\Delta V)^2 - V_{out}^2]$):



   $$C \approx \frac{L\,\Delta I_{step}^2}{2\,V_{out}\,\Delta V_{overshoot}}$$
7. Feedback divider with a 0.8 V reference: $V_{out} = V_{ref}(1 + R_1/R_2)$. With $R_2 = 10\ \text{k}\Omega$, $R_1 = 10\text{k}(5/0.8 - 1) = 52.5\ \text{k}\Omega$. The nearest E96 value, 52.3 kΩ, gives $V_{out} = 0.8 \times 6.23 = 4.984$ V.

**Python design helper**

```python
from dataclasses import dataclass
from math import sqrt, pi

@dataclass
class BuckSpec:
    vin: float = 24.0
    vout: float = 5.0
    iout: float = 3.0
    fsw: float = 500e3
    ripple_ratio: float = 0.30   # delta_iL / iout
    vripple: float = 0.020       # allowed output ripple (V, peak-to-peak)

def design_buck(s: BuckSpec, l_std: float, c_eff: float):
    d = s.vout / s.vin                              # ideal duty cycle
    l_min = s.vout * (1 - d) / (s.fsw * s.ripple_ratio * s.iout)
    dil = s.vout * (1 - d) / (s.fsw * l_std)        # actual ripple with chosen L
    return {
        "duty": d,
        "L_min_uH": l_min * 1e6,
        "dIL_A": dil,
        "IL_peak_A": s.iout + dil / 2,
        "Icout_rms_A": dil / (2 * sqrt(3)),
        "Cout_min_uF": dil / (8 * s.fsw * s.vripple) * 1e6,
        "f_LC_Hz": 1 / (2 * pi * sqrt(l_std * c_eff)),
    }

if __name__ == "__main__":
    for k, v in design_buck(BuckSpec(), l_std=10e-6, c_eff=44e-6).items():
        print(f"{k:>12}: {v:.4f}")
```

**Output** (values computed from the ideal equations above; rounded)

```text
        duty: 0.2083
    L_min_uH: 8.7963
       dIL_A: 0.7917
   IL_peak_A: 3.3958
 Icout_rms_A: 0.2285
 Cout_min_uF: 9.8958
    f_LC_Hz: 7587.0000
```

### Synchronous Rectification and Dead Time

Replacing the freewheel diode with a low-side MOSFET (Q2) removes the diode's forward-voltage loss ($V_f I_{out}(1-D)$) and lets the converter operate with lower conduction loss. The gate driver inserts **dead time** between turning one FET off and the other on to prevent shoot-through (both FETs conducting, short-circuiting the input).

During dead time, the inductor current flows through the low-side FET's body diode (or an optional Schottky), which causes a small loss approximated by:

$$P_{dt} \approx 2\,V_{f}\,I_{out}\,t_{dead}\,f_{sw}$$

Practical consequences:

- Excessive dead time wastes energy and increases reverse-recovery effects in the body diode.
- Insufficient dead time risks shoot-through and thermal runaway.
- Light-load behavior depends on mode choice: **PFM/burst/diode emulation** gives better efficiency, while **forced PWM** gives constant frequency and predictable noise spectrum (useful when synchronizing to ADC sampling or avoiding specific frequency bands).

### Boost Converter (Step-Up)

The boost converter places the inductor in series with the input and the switch to ground, with the diode (or synchronous FET) delivering energy to the output when the switch turns off.

$$V_{out} = \frac{V_{in}}{1-D}$$



$$I_{L,avg} = \frac{I_{out}}{1-D}, \qquad L = \frac{V_{in}\,D}{f_{sw}\,\Delta I_L}, \qquad C_{out} \ge \frac{I_{out}\,D}{f_{sw}\,\Delta V_{out}}$$

A key dynamic feature is the **right-half-plane (RHP) zero** in CCM. A load increase first causes the inductor to charge longer, momentarily reducing delivered current. Its frequency is:

$$f_{RHPZ} = \frac{R_{load}(1-D)^2}{2\pi L}$$

Rule of thumb: place the loop crossover frequency at no more than roughly one-third to one-fifth of $f_{RHPZ}$ at the worst-case (lowest input voltage, highest load) operating point.

**Example**

Design target: 12 V to 24 V, 2 A output (48 W), $f_{sw} = 300$ kHz, 30 % ripple, 100 mV output ripple.

1. $D = 1 - 12/24 = 0.5$ (ideal). Average input current is $2/(1-0.5) = 4$ A.
2. Target ripple: $\Delta I_L = 0.3 \times 4 = 1.2$ A, so $L = \dfrac{12 \times 0.5}{300\text{k} \times 1.2} = 16.7\ \mu\text{H}$. Choose 22 µH, which gives $\Delta I_L = 0.909$ A.
3. Peak inductor current is $4 + 0.4545 = 4.45$ A. Choose an inductor rated above this, plus margin for low-line efficiency losses and current-limit tolerance.
4. $C_{out} \ge \dfrac{2 \times 0.5}{300\text{k} \times 0.1} = 33.3\ \mu\text{F}$ effective capacitance.
5. $R_{load} = 24/2 = 12\ \Omega$, so $f_{RHPZ} = \dfrac{12 \times 0.25}{2\pi \times 22\ \mu} \approx 21.7$ kHz. Crossover should be placed at roughly 4–7 kHz.

A boost converter has no inherent short-circuit protection: when the switch is off, the input is connected to the output through the inductor and diode. Add input fuses, a load switch, or a controller with true output disconnect if short-circuit survival matters.

### Buck-Boost, Inverting, SEPIC, and Ćuk Converters

When the input voltage range straddles the output voltage (for example, an 18–36 V bus feeding a regulated 24 V rail, or a discharging battery feeding a fixed rail), or a negative rail is required, other topologies apply.

| Topology | Ideal CCM $V_{out}/V_{in}$ | Isolation | Typical use |
| --- | --- | --- | --- |
| Buck | $D$ | No | Main rails from 12/24/48 V |
| Boost | $1/(1-D)$ | No | Battery to 24 V, sensor bias |
| Inverting buck-boost | $-D/(1-D)$ | No | Negative analog rails |
| SEPIC | $D/(1-D)$ | No | Input range crosses output, input-output DC isolation by coupling capacitor |
| Ćuk | $-D/(1-D)$ | No | Negative rail with continuous input and output current |
| Four-switch buck-boost | Buck, boost, or mixed mode | No | Wide-range battery and USB-PD style inputs |

SEPIC and Ćuk use a coupling capacitor that carries significant ripple current; select it by RMS current rating. They need two inductors or a coupled inductor.

### Isolated Topologies

Isolation is used for safety (separating hazardous or earth-referenced circuits from user-accessible ones), for breaking ground loops, and for level-shifting gate drivers and fieldbus transceivers. Isolation requirements (creepage, clearance, working voltage, reinforced vs basic insulation) are defined by product safety standards such as IEC 62368-1 and IEC 61010-1, and the applicable clause depends on the product category.

| Topology | Output relation (CCM, ideal) | Typical power | Notes |
| --- | --- | --- | --- |
| Flyback | $V_{out} = V_{in}\dfrac{N_s}{N_p}\dfrac{D}{1-D}$ | Up to roughly 100–150 W | Simplest isolated topology; the transformer is a coupled inductor that stores energy; auxiliary rails, isolated I/O |
| Forward (single-switch) | $V_{out} = V_{in}\dfrac{N_s}{N_p}D$ | Roughly 100–500 W | Needs a core-reset mechanism (reset winding, active clamp); output LC filter |
| Push-pull | $V_{out} = 2D\,V_{in}\dfrac{N_s}{N_p}$ (turns per half-winding, $D$ per switch) | Low to medium | Prone to transformer flux imbalance; popular in small transformer-driver isolated bias supplies |
| Half-bridge | $\approx D\,V_{in}\dfrac{N_s}{N_p}$ (center-tapped secondary) | Medium | Switches see only $V_{in}$; capacitor split provides flux balancing |
| Full-bridge (phase-shift) | Set by effective duty and turns ratio | Higher | Zero-voltage switching possible; used in higher-power telecom and industrial supplies |
| LLC resonant | Frequency-controlled gain | Roughly 100 W to several kW | Soft switching, high efficiency, narrow input range usually preferred |

Definitions of $D$ and turns-ratio conventions vary between references, so verify against the controller datasheet being used.

**Flyback design notes**

- Reflected voltage: $V_{OR} = (V_{out} + V_{f})\dfrac{N_p}{N_s}$.
- In CCM at minimum input voltage, $D_{max} = \dfrac{V_{OR}}{V_{in,min} + V_{OR}}$.
- Primary FET stress is approximately $V_{in,max} + V_{OR} + V_{spike}$, where $V_{spike}$ comes from leakage inductance and is limited by an RCD clamp or a TVS clamp. Leakage inductance is a primary driver of efficiency loss and EMI in flybacks.
- Output feedback across the isolation barrier uses an optocoupler with shunt regulator, or primary-side regulation (sensing the auxiliary winding) with looser load regulation.

**LLC resonant frequency**

$$f_r = \frac{1}{2\pi\sqrt{L_r C_r}}$$

Gain is modulated by operating above or below $f_r$. Using first-harmonic approximation (FHA) is the standard first-pass design technique, and it should be validated by simulation and measurement.

### Control Methods

#### Voltage-Mode Control

An error amplifier compares a divided output voltage with a reference, and its output is compared with a fixed ramp to produce the PWM duty cycle.

- Simple, with good noise immunity at the cost of slow line-transient response.
- The LC output filter produces a double pole near $f_0 = 1/(2\pi\sqrt{LC})$, which causes up to 180° of phase drop. A **Type III compensator** (two zeros, two poles, and an integrator) is typically required.

#### Peak Current-Mode Control

An inner loop compares inductor (switch) current with the error-amplifier output. The inductor behaves approximately as a current source, so the plant reduces to roughly a single dominant pole, which allows a simpler **Type II compensator**.

- Provides cycle-by-cycle current limiting and easy paralleling.
- For duty cycles above 50 %, the inner loop is prone to subharmonic oscillation. **Slope compensation** is added with an external ramp whose slope should exceed half of the inductor current down-slope referred to the sense input (for a buck, the down-slope is $V_{out}/L$).

#### Constant On-Time (COT) and Hysteretic Control

- Very fast transient response and simple compensation.
- Switching frequency varies with line and load (some devices include frequency-stabilizing circuitry). Noise-sensitive systems may require care in selecting this control scheme.
- Ripple injection circuits are often needed with low-ESR ceramic output capacitors to give the comparator a usable ripple signal.

#### Digital Control

Microcontroller or digital-power-IC control enables adaptive compensation, programmable limits, configurable soft-start and sequencing, and detailed telemetry, at the cost of ADC/PWM resolution limits, computation delay in the loop, and firmware verification effort.

#### Small-Signal Behavior and Compensation

For an ideal buck converter, the control-to-output transfer function is:

$$G_{vd}(s) = V_{in}\,\frac{Z_o(s)}{sL + Z_o(s)}, \qquad Z_o(s) = R_{load}\,\Big\|\,\Big(ESR + \frac{1}{sC}\Big)$$

where $\|$ denotes the parallel combination. This expression neglects inductor DCR and switch resistance (which add damping), and the PWM modulator gain $1/V_{ramp}$ must be applied to obtain the full loop gain.

Design guidelines (typical, adjust based on design requirements):

- Crossover frequency $f_c$ typically between $f_{sw}/20$ and $f_{sw}/5$ (lower for converters with an RHP zero or noise-prone sensing).
- Phase margin at least 45°, preferably 60° over component tolerances and temperature.
- Gain margin at least 6–10 dB.
- Place the two Type III zeros near the LC double pole, one pole at the ESR zero or the RHP zero, and the second pole near $f_{sw}/2$ to attenuate switching ripple.

```python
import numpy as np

# Ideal buck power-stage control-to-output response (no DCR, no modulator gain)
vin, L, C, esr, rload = 24.0, 10e-6, 44e-6, 3e-3, 5.0 / 3.0
f = np.logspace(2, 6, 600)          # 100 Hz to 1 MHz
s = 2j * np.pi * f

zc = esr + 1.0 / (s * C)
zo = (rload * zc) / (rload + zc)    # load in parallel with output capacitor
gvd = vin * zo / (s * L + zo)

mag_db = 20 * np.log10(np.abs(gvd))
phase_deg = np.angle(gvd, deg=True)

i_peak = np.argmax(mag_db)
print(f"Resonant peak near {f[i_peak]:.0f} Hz, magnitude {mag_db[i_peak]:.1f} dB")
```

Run this with realistic values (including DCR) and validate against a bench frequency-response analyzer measurement, because capacitor DC-bias derating shifts the double pole.

### Loss Budget and Efficiency

$$\eta = \frac{P_{out}}{P_{out} + P_{loss}}$$

| Loss mechanism | Approximation |
| --- | --- |
| High-side conduction | $I_{out}^2 R_{DS(on),HS}\,D$ |
| Low-side conduction | $I_{out}^2 R_{DS(on),LS}\,(1-D)$ |
| Switching overlap | $\tfrac12 V_{in} I_{out}(t_r + t_f) f_{sw}$ |
| Gate drive | $Q_g V_{drv} f_{sw}$ per FET |
| Dead-time diode conduction | $2 V_f I_{out} t_{dead} f_{sw}$ |
| Inductor copper | $I_{L,rms}^2\,DCR$ |
| Inductor core | Manufacturer-supplied curves or loss estimators; depends on flux swing and frequency |
| Controller quiescent | $V_{in} I_Q$ |

**Example** (24 V to 5 V, 3 A, 500 kHz, illustrative assumptions: $R_{DS(on)} = 20\ \text{m}\Omega$ both FETs, $t_r = t_f = 10$ ns, $Q_g = 5$ nC at 5 V drive, $V_f = 0.7$ V, $t_{dead} = 10$ ns, DCR = 15 mΩ)

| Loss item | Power (W) |
| --- | --- |
| High-side conduction | 0.0375 |
| Low-side conduction | 0.1425 |
| Switching overlap | 0.360 |
| Gate drive (both FETs) | 0.025 |
| Dead-time diode | 0.021 |
| Inductor DCR | 0.135 |
| Core loss [Inference: assumed estimate] | 0.050 |
| **Total** | **≈ 0.771** |

Efficiency: $\eta = 15/(15 + 0.771) \approx 95.1\ \%$. Switching overlap dominates at high input voltage, so reducing $f_{sw}$ or using faster-edge FETs improves efficiency, while a larger inductor reduces ripple but raises DCR loss. Measured values vary with layout parasitics, temperature, and device lot.

### Component Selection

**Inductors**

- Choose by inductance, **saturation current** (inductance drops, often defined at a 20–30 % reduction), **thermal (RMS) current**, DCR, and shielding. Unshielded types radiate more, which matters for EMI and for placement near sensors.
- Powdered iron and composite cores saturate softly; ferrite cores saturate abruptly, so a short-circuit current spike can be damaging.

**Capacitors**

- **Ceramic (MLCC):** low ESR and ESL, but capacitance drops substantially with DC bias (dependent on dielectric, case size, and voltage rating), and some types are microphonic. Derate voltage (often 50 % or more of rating for high-value X5R/X7R) and verify with manufacturer bias curves.
- **Polymer and aluminum electrolytic:** useful for bulk capacitance and damping of input filter resonances. Electrolytic lifetime follows an Arrhenius-type temperature dependence, commonly approximated by the rule of thumb that life roughly doubles for every 10 °C decrease in core temperature [Inference: rule of thumb, use the manufacturer's lifetime model].
- Use the input capacitor's ripple current rating, and check it against $I_{out}\sqrt{D(1-D)}$.

**Power MOSFETs**

- Balance $R_{DS(on)}$ against gate charge $Q_g$ and output charge $Q_{oss}$ (figure of merit $R_{DS(on)} \times Q_g$). Choose a voltage rating with margin above the worst-case input plus ringing and transient events (for a 24 V industrial bus, 40 V or 60 V parts are common choices).
- Wide-bandgap devices (GaN HEMTs, SiC MOSFETs) allow higher $f_{sw}$ and lower switching loss, but demand tighter layout control, gate-drive voltage limits, and attention to dv/dt-induced EMI.

**Controller ICs vs. modules**

- Controller ICs with external FETs give flexibility and power scaling.
- Integrated-FET converters reduce layout risk and board area.
- Power modules (integrated inductor) simplify EMI and layout at some cost in flexibility and price. Isolated DC-DC modules are common for fieldbus and analog I/O isolation.

### Input Stage: Protection, Inrush, and Hold-Up

Industrial 24 V buses are subject to reverse connection, long-cable inductive transients, load dumps, brownouts, and surges. Typical input protection chain:

1. Fuse or resettable fuse (PTC or electronic).
2. Reverse-polarity protection (P-channel MOSFET, ideal-diode controller, or series diode with drop penalty).
3. Surge and transient suppression (TVS diode sized above the maximum operating voltage and below the converter's absolute maximum rating).
4. Common-mode and differential-mode EMI filter.
5. Hot-swap or inrush limiting.
6. Undervoltage lockout (UVLO) with hysteresis so the converter does not chatter on a sagging bus or a weak battery.

Relevant immunity tests for industrial equipment are defined in the IEC 61000-4 series (for example electrostatic discharge, electrical fast transients, surge, and conducted RF), with applicable levels set by the product standard.

**Inrush current** into an input capacitance $C$ charged over a controlled time $t$:

$$I_{inrush} = C\,\frac{\Delta V}{\Delta t}$$

For 1000 µF charged to 24 V in 10 ms, $I_{inrush} = 1\ \text{mF} \times 24\ \text{V} / 10\ \text{ms} = 2.4$ A.

**Hold-up (ride-through) capacitance** for a brief loss of input power:

$$C = \frac{2\,P_{in}\,t_{hold}}{V_{start}^2 - V_{min}^2}$$

For 48 W input power, 20 ms hold-up, falling from 24 V to 18 V: $C = \dfrac{2 \times 48 \times 0.02}{576 - 324} \approx 7.6$ mF. Because this is large, designs often store energy at a higher voltage using a boost stage, or use a dedicated buffer module.

**Redundant supplies:** N+1 power supply configurations feed a shared 24 V bus through ORing diodes or ideal-diode controllers so that a failed supply does not back-feed or collapse the bus.

### Power Architecture

Systems usually use an **intermediate bus architecture**: a front-end supply produces a bus (such as 24 V), and **point-of-load (PoL) converters** generate each local rail close to the load to minimize distribution loss and noise.

```mermaid
flowchart LR
    AC["AC mains supply"] --> PSU["AC-DC supply with PFC"]
    PSU --> B24["24 V DC industrial bus"]
    BAT["Battery pack 24 V or 48 V"] --> B24
    B24 --> PROT["Input protection: reverse polarity, TVS, hot-swap"]
    PROT --> BUCK12["Buck converter to 12 V"]
    PROT --> BUCK5["Buck converter to 5 V"]
    PROT --> ISO["Isolated DC-DC for fieldbus and gate drivers"]
    BUCK5 --> BUCK33["Buck converter to 3.3 V"]
    BUCK33 --> BUCK1["Buck converter to 1.0 V core rail"]
    BUCK33 --> LDO["LDO for analog and ADC reference"]
    BUCK12 --> MOTOR["Motor drive control and gate-driver supplies"]
    ISO --> FIELD["Isolated RS-485, CAN, analog I/O"]
    LDO --> SENS["Sensor front end"]
    BUCK1 --> SOC["Edge compute SoC"]
```

**Power sequencing:** SoCs, FPGAs, and mixed-signal ICs often require ordered rail ramp-up and ramp-down. Enable and power-good pins, sequencer ICs, or digital power managers coordinate this. Use soft-start to control ramp slew and limit inrush into output capacitance.

**Noise-critical rails:** use an LC or ferrite filter, then an LDO. Where possible, synchronize the converter to a frequency whose harmonics fall outside the sensor's measurement band, or use forced-PWM mode to keep the noise spectrum predictable.

### Stability with Source Impedance (Middlebrook Criterion)

A tightly regulated converter behaves like a constant-power load, so its incremental input impedance is negative at frequencies within the loop bandwidth:

$$Z_{in} \approx -\frac{V_{in}^2}{P_{in}}$$

For a 48 W load on 24 V: $|Z_{in}| = 576/48 = 12\ \Omega$. An input filter or long cable with a resonant output impedance peak can destabilize the system if that peak approaches $|Z_{in}|$. A common guideline is to keep the filter's output impedance at least 6–10 dB below $|Z_{in}|$ across frequency, and to add a **damping branch** (a series resistor with a bulk capacitor several times larger than the filter capacitor) across the filter capacitor. Long cable runs in industrial installations add inductance that must be included in this analysis.

### Layout, EMI, and EMC

**Layout rules**

- Minimize the **hot loop**: the loop formed by the input capacitor, high-side FET, and low-side FET (or diode). Its inductance causes switch-node ringing and radiated emission. Place the high-frequency input ceramic capacitors directly at the converter's input and ground pins.
- Keep the switch-node copper area small, because it is a high-dv/dt radiator, but large enough to meet thermal needs.
- Route the feedback trace away from the switch node and inductor, and take it from the point of regulation (output capacitor), with the divider close to the feedback pin.
- Use a solid ground plane with a quiet analog reference; separate power ground and analog ground, then join at a single point, only if the controller datasheet recommends it.
- Use thermal vias under exposed pads, with copper area sized for the loss budget.

**EMI mitigation**

- Slow the edges (gate resistor or integrated slew control), add a snubber (RC across the low-side FET) for ringing, or use a boot resistor in series with the bootstrap capacitor.
- Use spread-spectrum frequency dithering where available. It lowers measured peak emission but does not reduce total energy.
- Add a common-mode choke and X/Y capacitors in isolated designs (Y capacitors across the isolation barrier must respect leakage-current limits).
- Industrial emission limits are product-standard dependent, commonly referencing EN 61000-6-4 and CISPR-based limits. Pre-compliance testing during development reduces late-stage redesign risk.

### Thermal Design and Reliability

Junction temperature:

$$T_J = T_A + P_{loss}\,\theta_{JA}$$

Manufacturer $\theta_{JA}$ values are measured on standardized boards, so real values depend on copper area, airflow, enclosure, and neighboring heat sources. Industrial cabinets often operate at elevated ambient temperatures, so derate output power and verify at the highest ambient temperature.

Reliability practices:

- Derate components on voltage, current, and temperature.
- Prefer long-life capacitor technologies in hot or sealed enclosures.
- Include thermal shutdown, cycle-by-cycle current limit, and hiccup or latch-off short-circuit behavior appropriate to the application.
- Evaluate the startup, brownout, and fault-recovery sequence on the bench, not just steady state.

### Digital Power and Telemetry in Industry 4.0

Digital power ICs and modules expose measurements and configuration through **PMBus** (a command protocol layered on SMBus/I²C). Common commands include `READ_VIN`, `READ_VOUT`, `READ_IOUT`, `READ_TEMPERATURE_1`, and `STATUS_WORD`. These values can be forwarded to a gateway and published through industrial protocols (for example OPC UA or MQTT) for condition monitoring and predictive maintenance:

- Rising ripple or a shifting efficiency trend can indicate capacitor aging.
- Rising converter temperature at constant load can indicate fouled airflow or degraded thermal interface.
- Input-current signatures can reveal downstream load faults.

```python
def decode_linear11(word: int) -> float:
    """Decode a PMBus LINEAR11 value: 5-bit signed exponent, 11-bit signed mantissa."""
    exponent = (word >> 11) & 0x1F
    if exponent > 15:
        exponent -= 32
    mantissa = word & 0x7FF
    if mantissa > 1023:
        mantissa -= 2048
    return mantissa * (2 ** exponent)

# Example: exponent = -1 (0b11111), mantissa = 200  ->  200 * 2**-1 = 100.0
assert decode_linear11(0xF8C8) == 100.0
```

Output voltage readings (`READ_VOUT`) typically use the LINEAR16 format, where the exponent comes from the `VOUT_MODE` register. Device behavior and supported commands vary by vendor, so verify against the datasheet.

Other trends: wide-bandgap devices (GaN, SiC) raising switching frequency and power density, bidirectional DC-DC converters for regenerative energy recovery and battery storage in AGVs and motor drives, and 48 V distribution to reduce I²R loss in larger machines.

### Design Workflow

```mermaid
flowchart TD
    A["Define specs: Vin range, Vout, Iout, ripple, efficiency, isolation, EMC, temperature"] --> B["Select topology"]
    B --> C["Choose switching frequency and control method"]
    C --> D["Size inductor and capacitors"]
    D --> E["Select FETs, diodes, controller"]
    E --> F["Design compensation and verify stability"]
    F --> G["Add protection: UVLO, OCP, OVP, thermal, soft-start"]
    G --> H["Simulate: SPICE, loss model, thermal estimate"]
    H --> I["Layout and EMI filter design"]
    I --> J["Prototype: efficiency, ripple, transient, Bode, thermal"]
    J --> K{"Meets specs and pre-compliance?"}
    K -->|"No"| C
    K -->|"Yes"| L["Design verification and production release"]
```

### Verification and Bench Measurements

| Measurement | Method | What it reveals |
| --- | --- | --- |
| Output ripple | Scope with short ground spring, 20 MHz bandwidth limit noted, or tip-and-barrel | Ripple and noise; long ground leads add false spikes |
| Switch-node waveform | Differential or high-bandwidth probe | Ringing, overshoot, dead time |
| Load step | Electronic load with programmable slew | Transient droop, overshoot, settling |
| Loop gain (Bode) | Injection resistor with frequency-response analyzer | Crossover, phase margin, gain margin |
| Efficiency | Precision input and output power measurement across load and line | Loss distribution |
| Thermal | Thermocouples or infrared camera at worst ambient | Hotspots, derating |
| Startup, shutdown, fault | Scope on enable, power-good, input current | Inrush, sequencing, short-circuit response |
| Conducted/radiated emissions | LISN and pre-compliance scan | EMC risk |

### Common Pitfalls

- Choosing inductor current rating from $I_{out}$ rather than peak current, causing saturation during transients or current-limit events.
- Assuming nominal ceramic capacitance, ignoring DC-bias derating, which shifts the LC double pole and reduces stability margin.
- Ignoring the RHP zero in boost and buck-boost designs, then setting too high a crossover.
- Skipping slope compensation in peak current-mode converters running above 50 % duty.
- Using a TVS or input filter without checking the interaction with the converter's negative input impedance.
- Long feedback traces or noisy ground references causing jitter and apparent instability.
- Measuring ripple with a long ground lead and chasing noise that is a probe artifact.
- Omitting UVLO hysteresis on batteries, causing repeated brownout cycling.

**Conclusion**

DC-DC converter design is a multidisciplinary exercise combining power-stage topology selection, magnetic and capacitor sizing, feedback compensation, protection, layout, and thermal management. In CPS and Industry 4.0 equipment, the converter must also tolerate harsh power quality, satisfy EMC and safety standards, coexist with sensitive analog measurement, and increasingly report its own health through digital telemetry. A disciplined workflow (specify, select, size, compensate, protect, layout, measure) with analytical estimates validated by simulation and bench data gives predictable results. Datasheet values, standards editions, and component behavior vary, so verify critical parameters for each design.

**Related Topics**

- Bidirectional DC-DC converters and regenerative energy recovery
- Gate-driver design and isolated gate-driver power supplies
- Resonant converters and soft-switching techniques (ZVS, ZCS)
- Multiphase and interleaved converters
- Power factor correction and AC-DC front ends
- EMI filter design and EMC compliance testing
- Battery management systems and charger topologies (CC-CV)
- Digital power control, PMBus, and condition monitoring integration
- Wide-bandgap (GaN and SiC) power devices
- SPICE modeling and averaged-model simulation of converters
- Functional safety of power supplies and redundant power architectures