## Air Consumption Calculation and Energy Efficiency

Compressed air is one of the most expensive energy carriers in a factory. A pneumatic end effector (gripper cylinder, suction cup with vacuum ejector, blow-off nozzle, tool changer lock) draws air from a network where each normal cubic meter costs electrical energy to compress, dry, filter and distribute. Calculating consumption per cycle makes the running cost of a tool visible at design time and shows where the largest savings are.

### Fundamental Concepts

#### Why Consumption Is Expressed in Free Air

Air in a cylinder is compressed, so its geometric volume says little about how much air the compressor had to deliver. Consumption is therefore expressed as **free air delivery (FAD)**: the volume the same mass of air would occupy at a reference atmospheric condition.

| Term | Meaning |
| --- | --- |
| Nl, Nl/min | Normal liters, liters of free air referred to a standard state |
| ANR | *Atmosphère Normale de Référence*: 20 °C, 100 kPa (1 bar) absolute, 65 % relative humidity (ISO 8778) |
| Nm³ (normal) | Often referred to 0 °C and 101.325 kPa, so it is not identical to an ANR volume |
| SCFM / SCFH | US customary standard cubic feet per minute or hour (reference conditions vary by vendor) |
| Gauge pressure $p_g$ | Pressure above atmosphere |
| Absolute pressure $p_{abs}$ | $p_g + p_{atm}$ |

Because the temperature and pressure references differ, 1 m³ at ANR is not 1 Nm³ at 0 °C. The same air mass occupies about

$$\frac{V_{ANR}}{V_{N}} = \frac{293.15}{273.15}\cdot\frac{101.325}{100} \approx 1.087$$

times more volume at ANR, so about 9 % more. Always check which reference a datasheet uses before comparing figures.

Useful conversions: $1\ \text{Nl/min} = 0.06\ \text{m}^3/\text{h}$ and $1\ \text{SCFM} \approx 28.3\ \text{Nl/min}$ (approximate, because reference conditions differ).

#### Compression Ratio

The factor that turns geometric volume into free air is the **compression ratio**:

$$CR = \frac{p_g + p_{atm}}{p_{atm}}$$

With $p_{atm} \approx 1\ \text{bar}$ (consistent with ANR), an end effector at 6 bar gauge has $CR = 7$. Consumption scales with the *absolute* supply pressure, not the gauge pressure.

**Key Points**

- Consumption is the free-air volume the compressor must supply, not the physical volume of the actuator.
- Every cycle includes the swept volume, the tubing volume and the dead (clearance) volume.
- Consumption scales linearly with absolute pressure, and also with cycle rate.
- Average consumption sizes the compressor. Peak flow sizes valves, tubing and local buffer tanks.

### Consumption Calculation Methods

#### Double-Acting Cylinders

For bore $D$, rod diameter $d$, stroke $s$, each cycle (extend plus retract) fills the piston-side chamber once and the rod-side (annular) chamber once.

Piston area and annular area:

$$A_p = \frac{\pi}{4}D^2 \qquad A_{ann} = \frac{\pi}{4}\left(D^2 - d^2\right)$$

Free air per cycle, ignoring tubing and dead volume:

$$V_{cycle} = \left(A_p + A_{ann}\right)\, s \cdot CR = \frac{\pi}{4}\left(2D^2 - d^2\right) s \cdot CR$$

If the extend and retract pressures differ ($p_{ext}$, $p_{ret}$):

$$V_{cycle} = A_p\, s\, CR_{ext} + A_{ann}\, s\, CR_{ret}$$

#### Single-Acting Cylinders

A spring returns the piston, so only one chamber is pressurized:

$$V_{cycle} = A_p\, s\, CR$$

The spring consumes part of the force, so a single-acting cylinder needs a larger bore for the same output force. Check that the saving in air outweighs the larger bore.

#### Tubing and Dead Volume

Air in the tube between the valve and the cylinder is pressurized and exhausted every cycle:

$$V_{tube} = \frac{\pi}{4}d_i^2\, L$$

Each tube is filled once per cycle at its chamber's pressure. Add the clearance volume at the end of the stroke and in the ports ($V_{dead}$, from the cylinder datasheet).

Full per-cycle model:

$$V_{cycle} = \left(A_p s + V_{dead,1} + V_{tube,1}\right) CR_{ext} + \left(A_{ann} s + V_{dead,2} + V_{tube,2}\right) CR_{ret}$$

Mounting the valve close to the cylinder, or directly on the end effector, shortens $V_{tube}$. On a robot the tooling is often fed from the arm base, so tube volume can be a large share of the total for small grippers.

#### Average Flow

$$Q_{avg} = V_{cycle} \cdot n$$

where $n$ is the number of cycles per minute. For several actuators with different duty:

$$Q_{avg} = \left(\sum_i V_{cycle,i}\, n_i\right)\left(1 + k_{leak}\right)$$

$k_{leak}$ is the leakage allowance. Design practice commonly allows roughly 10–20 % for leakage plus future expansion, but a well-maintained system should do much better.

#### Peak Flow

Peak flow is the extend (or retract) volume divided by the stroke time:

$$Q_{peak} = \frac{A_p\, s\, CR}{t_{stroke}}$$

Valves, fittings and tubing must be sized for this peak, even though the average is much lower.

#### Vacuum Ejectors

A single-stage or multi-stage ejector converts compressed air into vacuum and **consumes air for as long as it is supplied**. It is typically the largest and most overlooked air consumer on a vacuum end effector.

The nozzle usually runs choked (sonic) because the supply pressure ratio exceeds about 1.89. The choked mass flow is:

$$\dot{m} = C_d\, A\, p_0 \sqrt{\frac{\gamma}{R\,T_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

For air ($\gamma = 1.4$, $R = 287\ \text{J/(kg·K)}$) this reduces to $\dot{m} \approx 0.0404\, C_d\, A\, p_0/\sqrt{T_0}$ in SI units. The free-air volumetric flow is $\dot{m}$ divided by the ANR density, $\rho_{ANR} = p_{ref}/(R\,T_{ref}) \approx 1.19\ \text{kg/m}^3$.

Ejector consumption versus nozzle diameter, from the equation above ($C_d = 0.97$, 5 bar gauge, 20 °C):

| Nozzle diameter | Approx. consumption (Nl/min) |
| --- | --- |
| 0.5 mm | 14 |
| 0.7 mm | 27 |
| 1.0 mm | 55 |
| 1.5 mm | 123 |
| 2.0 mm | 218 |

Flow scales with the square of the diameter and linearly with absolute supply pressure. Real ejectors are usually specified for an optimum supply pressure (commonly around 4–5 bar), and raising the pressure beyond that may waste air without improving vacuum. Check the manufacturer's data for the model used.

#### Blow-Off and Release Pulses

Part-release blow-off nozzles follow the same orifice-flow equation. Use a short, timed pulse rather than a continuous blow, and size the nozzle to the minimum that reliably releases the part.

#### Leakage

Leaks follow the same orifice relation, with a lower discharge coefficient (about 0.6–0.8 for sharp-edged leaks):

$$Q_{leak} \propto C_d\, d^2\, p_{abs}$$

A 0.5 mm leak at 6 bar gauge ($C_d = 0.8$) loses about 13 Nl/min, which runs continuously, including when production is stopped.

### Calculation Workflow

```mermaid
flowchart TD
    A[List all pneumatic consumers on the end effector] --> B{Type of consumer}
    B -->|Cylinder / gripper| C[Compute swept + tube + dead volume per cycle]
    B -->|Vacuum ejector| D[Take nozzle flow from datasheet or choked-flow equation]
    B -->|Blow-off nozzle| E[Compute nozzle flow x pulse time]
    C --> F[Multiply by compression ratio CR]
    D --> G[Multiply by supply-on time per cycle]
    E --> G
    F --> H[Sum free-air volume per cycle]
    G --> H
    H --> I[Multiply by cycles per minute -> Q_avg]
    I --> J[Add leakage allowance]
    J --> K[Convert to energy: Q x specific energy]
    K --> L[Annual cost and specific consumption KPI]
    H --> M[Divide stroke volume by stroke time -> Q_peak]
    M --> N[Size valves, tubing, buffer tank]
```

### Worked Examples

#### Example 1: Double-Acting Gripper Cylinder

**Example**

Given: bore $D = 32\ \text{mm}$, rod $d = 12\ \text{mm}$, stroke $s = 100\ \text{mm}$, supply 6 bar gauge ($CR = 7$), two tubes of 4 mm inner diameter and 1 m length, dead volume 3 cm³ per chamber, 20 cycles/min.

Step 1: Areas.

$$A_p = \frac{\pi}{4}(32)^2 = 804.25\ \text{mm}^2 \qquad A_{ann} = \frac{\pi}{4}(32^2 - 12^2) = 691.15\ \text{mm}^2$$

Step 2: Swept volumes.

$$V_{ext} = 804.25 \times 100 = 80{,}425\ \text{mm}^3 = 0.0804\ \text{L}$$



$$V_{ret} = 691.15 \times 100 = 69{,}115\ \text{mm}^3 = 0.0691\ \text{L}$$

Step 3: Tubing and dead volume.

$$V_{tube} = \frac{\pi}{4}(4)^2(1000) = 12{,}566\ \text{mm}^3 = 0.0126\ \text{L per tube}$$

Two tubes give 0.0251 L, and two dead volumes give 0.006 L.

Step 4: Total geometric volume per cycle.

$$0.0804 + 0.0691 + 0.0251 + 0.0060 = 0.1806\ \text{L}$$

Step 5: Free air per cycle.

$$V_{cycle} = 0.1806 \times 7 = 1.265\ \text{Nl}$$

Of this, the swept volume alone is $0.1495 \times 7 = 1.047\ \text{Nl}$, so tubing and dead volume add about 21 %.

Step 6: Average flow and annual figures (6,000 operating hours per year).

$$Q_{avg} = 1.265 \times 20 = 25.3\ \text{Nl/min} = 1.52\ \text{Nm}^3/\text{h}$$



$$V_{year} = 1.52 \times 6000 \approx 9{,}100\ \text{Nm}^3$$

Step 7: Peak flow. If the extend stroke takes 0.3 s:

$$Q_{peak} = \frac{0.0804 \times 7}{0.3} = 1.88\ \text{Nl/s} \approx 113\ \text{Nl/min}$$

The peak is about 4.5 times the average, so valve and tubing sizing must follow the peak figure.

**Output**

| Quantity | Value |
| --- | --- |
| Free air per cycle | ≈ 1.27 Nl |
| Average consumption | ≈ 25.3 Nl/min |
| Peak flow (0.3 s stroke) | ≈ 113 Nl/min |
| Annual consumption (6,000 h) | ≈ 9,100 Nm³ |

#### Example 2: Vacuum Ejector With and Without Air-Saving

**Example**

Given: a 1.0 mm nozzle ejector at 5 bar gauge consumes about 55 Nl/min whenever it is supplied. The pick-and-place cycle is 6 s, and the part must be held for 3.5 s.

| Strategy | Supply-on time per cycle | Free air per cycle |
| --- | --- | --- |
| Ejector always on | 6.0 s | $55/60 \times 6 = 5.5\ \text{Nl}$ |
| Ejector on only during hold | 3.5 s | $55/60 \times 3.5 = 3.2\ \text{Nl}$ |
| Air-saving (vacuum switch cuts supply once the threshold is reached, with short recharge pulses, about 1.0 s total) | 1.0 s | $55/60 \times 1.0 = 0.92\ \text{Nl}$ |

An always-on ejector uses about 83 % more air than the air-saving version in this scenario. The continuous cost of the always-on ejector is $3.3\ \text{Nm}^3/\text{h}$, which is about 2,200 kWh over 6,000 h at 0.11 kWh/Nm³. The result depends on the leak tightness of the cups and the part surface. A porous or leaky load needs more recharge pulses, so the saving shrinks.

**Output**

Switching from always-on to a vacuum-switch-controlled supply cuts the ejector's air consumption by roughly 80 % in this scenario. On this end effector the ejector (5.5 Nl per cycle) uses more air than the gripper cylinder (1.27 Nl per cycle), so it is the first place to optimize.

#### Example 3: Cost of a Small Leak

**Example**

Given: a 0.5 mm equivalent leak at 6 bar gauge ($C_d = 0.8$, $p_{abs} = 7\ \text{bar}$).

$$A = \frac{\pi}{4}(0.5\times10^{-3})^2 = 1.96\times10^{-7}\ \text{m}^2$$



$$\dot{m} = 0.8 \times 1.96\times10^{-7} \times 7\times10^{5} \times 2.36\times10^{-3} \approx 2.6\times10^{-4}\ \text{kg/s}$$



$$Q = \frac{2.6\times10^{-4}}{1.19} \approx 2.18\times10^{-4}\ \text{m}^3/\text{s} \approx 13\ \text{Nl/min}$$

Running 8,760 h per year (a leak runs around the clock): $13.1 \times 60 \times 8760 \approx 6{,}900\ \text{Nm}^3$.

**Output**

At 0.11 kWh/Nm³ and an assumed electricity price of $0.12/kWh, this single pinhole wastes about 760 kWh and about $91 per year. It also consumes half as much air as the whole gripper cylinder in Example 1.

### Energy and Efficiency

#### Energy Cost of Compressed Air

Electrical energy per volume of delivered air is the **specific energy** (specific power, in kW per m³/min). Typical values for a plant compressor system at about 7 bar gauge are roughly 0.10–0.12 kWh/Nm³ (about 6–7 kW per m³/min). This varies with compressor type, load control, dryer type, ambient conditions and maintenance.

$$E = V_{air} \cdot SEC \qquad C = E \cdot c_{el}$$

where $SEC$ is the specific energy consumption and $c_{el}$ is the electricity price.

As a sanity check, the ideal isothermal compression work from 100 kPa to 700 kPa absolute for 1 m³ of free air is:

$$W_{iso} = p_1 V_1 \ln\frac{p_2}{p_1} = 100{,}000 \times 1 \times \ln 7 \approx 194.6\ \text{kJ} \approx 0.054\ \text{kWh}$$

The real figure of about 0.11 kWh/Nm³ means the compression stage reaches roughly 50 % of the isothermal ideal, and most of the rest leaves as heat.

#### Wall-to-Work Efficiency

Overall pneumatic system efficiency, from electricity to useful mechanical work at the actuator, is commonly cited at only about 10–15 % for well-run systems and can be much lower for lightly loaded actuators.

**Example**

For the gripper cylinder in Example 1, moving a 150 N load through 100 mm on the extend stroke:

$$W_{useful} = 150 \times 0.1 = 15\ \text{J}$$



$$E_{in} = 1.265\times10^{-3}\ \text{Nm}^3 \times 0.11\ \text{kWh/Nm}^3 \times 3.6\times10^{6}\ \text{J/kWh} \approx 501\ \text{J}$$



$$\eta = \frac{15}{501} \approx 3\ \%$$

The retract stroke is assumed unloaded, so this is an illustrative figure for one operating point. It shows why compressed air suits short, low-energy actuation poorly in terms of efficiency, even though it is simple and reliable.

(svg_diagram) The diagram below shows the energy chain with the main loss mechanism at each stage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Compressed Air Energy Chain (svg_diagram)</title>

<rect x="0" y="0" width="900" height="360" fill="`#ffffff`" />

<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold">Compressed Air Energy Chain (svg_diagram)</text>

<rect x="20" y="70" width="120" height="70" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="80" y="100" text-anchor="middle" font-weight="bold">Electric</text>

<text x="80" y="118" text-anchor="middle" font-weight="bold">input</text>

<rect x="180" y="70" width="120" height="70" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="240" y="100" text-anchor="middle" font-weight="bold">Compressor</text>

<text x="240" y="118" text-anchor="middle">+ motor</text>

<rect x="340" y="70" width="120" height="70" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="400" y="100" text-anchor="middle" font-weight="bold">Dryer,</text>

<text x="400" y="118" text-anchor="middle" font-weight="bold">filters, tank</text>

<rect x="500" y="70" width="120" height="70" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="560" y="100" text-anchor="middle" font-weight="bold">Distribution</text>

<text x="560" y="118" text-anchor="middle">piping</text>

<rect x="660" y="70" width="110" height="70" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="715" y="100" text-anchor="middle" font-weight="bold">Valves,</text>

<text x="715" y="118" text-anchor="middle" font-weight="bold">tubing</text>

<rect x="790" y="70" width="95" height="70" rx="8" fill="`#dcfce7`" stroke="`#166534`" />

<text x="837" y="100" text-anchor="middle" font-weight="bold">End</text>

<text x="837" y="118" text-anchor="middle" font-weight="bold">effector</text>

<line x1="140" y1="105" x2="178" y2="105" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="300" y1="105" x2="338" y2="105" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="460" y1="105" x2="498" y2="105" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="620" y1="105" x2="658" y2="105" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="770" y1="105" x2="788" y2="105" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="240" y1="140" x2="240" y2="190" stroke="`#b91c1c`" stroke-width="2" marker-end="url(#arrow)" />

<text x="240" y="208" text-anchor="middle" fill="`#b91c1c`">Heat of compression,</text>

<text x="240" y="224" text-anchor="middle" fill="`#b91c1c`">motor losses</text>

<line x1="400" y1="140" x2="400" y2="190" stroke="`#b91c1c`" stroke-width="2" marker-end="url(#arrow)" />

<text x="400" y="208" text-anchor="middle" fill="`#b91c1c`">Pressure drop,</text>

<text x="400" y="224" text-anchor="middle" fill="`#b91c1c`">purge air</text>

<line x1="560" y1="140" x2="560" y2="190" stroke="`#b91c1c`" stroke-width="2" marker-end="url(#arrow)" />

<text x="560" y="208" text-anchor="middle" fill="`#b91c1c`">Leaks, pressure</text>

<text x="560" y="224" text-anchor="middle" fill="`#b91c1c`">drop</text>

<line x1="715" y1="140" x2="715" y2="190" stroke="`#b91c1c`" stroke-width="2" marker-end="url(#arrow)" />

<text x="715" y="208" text-anchor="middle" fill="`#b91c1c`">Dead volume,</text>

<text x="715" y="224" text-anchor="middle" fill="`#b91c1c`">oversized tubing</text>

<line x1="837" y1="140" x2="837" y2="190" stroke="`#b91c1c`" stroke-width="2" marker-end="url(#arrow)" />

<text x="837" y="208" text-anchor="middle" fill="`#b91c1c`">Exhaust of</text>

<text x="837" y="224" text-anchor="middle" fill="`#b91c1c`">stored energy</text>

<rect x="20" y="270" width="865" height="60" rx="8" fill="`#f3f4f6`" stroke="`#6b7280`" />

<text x="452" y="296" text-anchor="middle" font-weight="bold">Overall wall-to-work efficiency: commonly cited around 10-15 % (varies widely by system)</text>

<text x="452" y="316" text-anchor="middle">Most input energy leaves as heat or is wasted before any mechanical work is done</text>

</svg>

### Strategies for Reducing Consumption

The following table lists the main levers for end effectors. The percentage effects are illustrative and depend on the application [Inference].

| Lever | How it works | Typical effect |
| --- | --- | --- |
| Lower supply pressure | Consumption scales with $p_{abs}$, and compressor power drops too. A commonly cited rule is about 1 % power per 14 kPa (2 psi) of reduced discharge pressure. | In Example 1, 6 → 4.5 bar gauge cuts air use by about 21 % ($CR$ 7 → 5.5) |
| Correct bore size | Choose the smallest bore that delivers the required force with a margin for friction and acceleration | Volume scales with $D^2$ |
| Shorter stroke | Match the stroke to the real gripping or travel distance | Linear in stroke |
| Reduced pressure on return stroke | Use a pressure regulator on the retract line when the return is unloaded | In Example 1, 6 → 2.5 bar gauge on the retract side saves about 0.24 Nl per cycle |
| Valve near the actuator | Shorter tubes reduce $V_{tube}$ | Tubing volume near zero |
| Right-sized tubing | Tubing large enough for peak flow, but not oversized | Avoids wasted dead volume |
| Single-acting vs double-acting | Pressurize one chamber only when the spring force suffices | Up to about half of cylinder air |
| Air-saving ejector control | Supply cut by a vacuum switch or on-demand valve | Often a large cut in ejector air use (Example 2) |
| Multi-stage or low-consumption ejector | Higher vacuum flow per liter of air | Model dependent |
| Timed blow-off pulses | Short pulse instead of continuous release | Proportional to pulse time |
| Shut-off valve on idle tooling | Supply isolated when the robot stops | Eliminates idle leakage |
| Leak detection and repair | Ultrasonic leak survey, replacing worn seals and fittings | Example 3: about 13 Nl/min per 0.5 mm leak |
| Electric or servo alternatives | Electric grippers draw power mostly while moving or gripping | Application dependent |

**Force check when lowering pressure.** Always verify that the reduced pressure still gives sufficient force. For the 32 mm cylinder at 4.5 bar gauge:

$$F_{ext} = p\,A_p = 0.45\ \text{MPa} \times 804.25\ \text{mm}^2 \approx 362\ \text{N}$$



$$F_{ret} = p\,A_{ann} = 0.45 \times 691.15 \approx 311\ \text{N}$$

These are theoretical values. Friction and efficiency losses reduce the usable force, so the real load should be kept well below them. Follow the manufacturer's recommended load factor.

### Measurement and Monitoring

Calculation gives a design estimate, but measurement confirms real consumption.

- **Flow meters** (thermal mass or differential-pressure) installed at the cell inlet measure the average consumption. Record the reading at the ANR reference condition.
- **Leak baseline**: measure the cell's flow during a non-production period. Any flow then is leakage, and the value can be compared across weeks.
- **Cycle KPIs**: track Nl per cycle and Nl per part produced. A rising value signals seal wear, leaks or a changed setpoint.
- **Pressure monitoring** at the tool detects the pressure drop between the regulator and the end effector.
- **Energy audit standards**: ISO 11011 describes assessment of compressed air systems, and ISO 50001 covers energy management. Compressed air quality classes are defined in ISO 8573.

Measurement behavior varies with sensor type, installation position and gas conditions, so follow the instrument manufacturer's guidance.

### Python Calculation Script

```python
import math

R = 287.05          # J/(kg K)
GAMMA = 1.4
T_REF = 293.15      # K (ANR temperature)
P_ATM = 1.0         # bar, ANR reference


def compression_ratio(p_gauge_bar, p_atm_bar=P_ATM):
    return (p_gauge_bar + p_atm_bar) / p_atm_bar


def double_acting_cycle_nl(D_mm, d_mm, stroke_mm, p_ext_bar, p_ret_bar,
                           tube_id_mm=0.0, tube_len_mm=0.0, dead_cm3_total=0.0):
    """Free air (Nl) per extend+retract cycle."""
    a_p = math.pi / 4 * D_mm ** 2
    a_ann = a_p - math.pi / 4 * d_mm ** 2
    to_l = 1e-6                                  # mm^3 -> L
    v_ext = a_p * stroke_mm * to_l
    v_ret = a_ann * stroke_mm * to_l
    v_tube = math.pi / 4 * tube_id_mm ** 2 * tube_len_mm * to_l
    v_dead = dead_cm3_total / 1000.0 / 2         # L per chamber
    cr_e = compression_ratio(p_ext_bar)
    cr_r = compression_ratio(p_ret_bar)
    return (v_ext + v_tube + v_dead) * cr_e + (v_ret + v_tube + v_dead) * cr_r


def choked_flow_nl_min(d_mm, p_gauge_bar, cd=0.97, T0=T_REF):
    """Free-air flow (Nl/min) through a choked nozzle or leak."""
    area = math.pi / 4 * (d_mm / 1000.0) ** 2
    p0 = (p_gauge_bar + P_ATM) * 1e5
    k = GAMMA
    mdot = (cd * area * p0 * math.sqrt(k / (R * T0))
            * (2 / (k + 1)) ** ((k + 1) / (2 * (k - 1))))
    rho_anr = P_ATM * 1e5 / (R * T_REF)
    return mdot / rho_anr * 1000.0 * 60.0


def annual_cost(q_nl_min, hours, sec_kwh_per_nm3=0.11, price_per_kwh=0.12):
    nm3 = q_nl_min * 60.0 * hours / 1000.0
    kwh = nm3 * sec_kwh_per_nm3
    return nm3, kwh, kwh * price_per_kwh


v = double_acting_cycle_nl(32, 12, 100, 6, 6,
                           tube_id_mm=4, tube_len_mm=1000, dead_cm3_total=6)
q = v * 20
nm3, kwh, cost = annual_cost(q, 6000)
print(f"Cylinder: {v:.3f} Nl/cycle, {q:.1f} Nl/min")
print(f"Annual: {nm3:,.0f} Nm3, {kwh:,.0f} kWh, {cost:,.1f} USD")
print(f"Ejector 1.0 mm @5 bar: {choked_flow_nl_min(1.0, 5):.1f} Nl/min")
print(f"Leak 0.5 mm @6 bar:    {choked_flow_nl_min(0.5, 6, cd=0.8):.1f} Nl/min")
```

**Output**



```
Cylinder: 1.265 Nl/cycle, 25.3 Nl/min
Annual: 9,106 Nm3, 1,002 kWh, 120.2 USD
Ejector 1.0 mm @5 bar: 54.6 Nl/min
Leak 0.5 mm @6 bar:    13.1 Nl/min
```

Results depend on the constants chosen (discharge coefficient, specific energy, electricity price) and are estimates. Compare them with manufacturer datasheet values for the specific components.

### Design Checklist

1. List every pneumatic consumer on the tool: cylinders, ejectors, blow-offs, tool-changer locks.
2. Convert all consumption to free air at a single stated reference condition (ANR).
3. Calculate swept, tubing and dead volume per cycle, then multiply by $CR$.
4. Calculate ejector and blow-off consumption from supply-on time, not from cycle time.
5. Determine average flow for compressor load and peak flow for valve and tube sizing.
6. Add a realistic leakage figure and plan for periodic leak surveys.
7. Apply reduction levers in order of impact: ejector control, operating pressure, bore and stroke, tubing length.
8. Convert to energy and cost, and define a baseline Nl per cycle or Nl per part for monitoring.

**Conclusion**

Air consumption for an end effector is the sum of swept, tubing and dead volumes multiplied by the compression ratio, plus the continuous nozzle flow of any ejector or blow-off. Because compressed air has a low wall-to-work efficiency, small design decisions have a large effect on energy cost: ejector supply control, minimal operating pressure, right-sized actuators, short tubing and rigorous leak control. Measuring consumption per cycle and per part turns these decisions into a tracked, improvable figure.

**Related Topics**

- Pneumatic cylinder force calculation and bore selection
- Vacuum generator (ejector) selection and sizing for suction grippers
- Air-saving and on-demand vacuum control circuits
- Flow control and valve sizing ($C_v$, $K_v$, sonic conductance $C$ and $b$)
- Pressure regulation and dual-pressure circuits
- Leak detection methods and ultrasonic surveys
- Compressed air quality (ISO 8573) and its effect on seal life
- Comparison of pneumatic, electric and hybrid gripper energy use
- Compressor control strategies and specific power measurement
- Local buffer tanks and accumulators for peak flow