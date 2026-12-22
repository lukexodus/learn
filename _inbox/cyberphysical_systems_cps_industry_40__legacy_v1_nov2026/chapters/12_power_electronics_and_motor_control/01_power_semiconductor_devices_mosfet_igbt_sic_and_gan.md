## Power Semiconductor Devices: MOSFET, IGBT, SiC, and GaN


Power semiconductor switches are the actuators of the electrical domain. In a Cyber-Physical System (CPS), a controller's digital command becomes a PWM (pulse-width modulation) gate signal, and a gate driver turns it into a switched voltage. That voltage forces current through motor windings or converter inductors and finally produces torque, heat, or regulated power. The device technology sets the achievable switching frequency, efficiency, power density, EMI, thermal load, fault robustness, and health-monitoring options. In Industry 4.0 plants these devices are also data sources: junction temperature, on-state voltage, and fault flags feed condition monitoring and digital twins.

Numerical ranges in this material are representative. Values vary by manufacturer, generation, package, and operating conditions, so always confirm against the current datasheet.

### Device Families and Application Map

**Device families covered**

- **Si power MOSFET:** majority-carrier, voltage-controlled, fast, dominant below about 200 V, with superjunction variants up to about 900 V.
- **Si IGBT:** bipolar conduction with MOS gate control, dominant in 600 V to 6.5 kV motor drives and traction.
- **SiC MOSFET:** wide-bandgap unipolar device for 650 V to 3.3 kV with low switching loss and high temperature capability.
- **GaN HEMT:** wide-bandgap lateral device with a two-dimensional electron gas, for 15 V to 650 V classes at very high switching frequency.

Other power devices exist but are outside the main scope: thyristors/SCRs, GTOs, IGCTs (for medium-voltage, very high power), Schottky and PiN diodes, and SiC JFETs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 335" width="720" height="335" role="img">
<title>Indicative Device Operating Regions (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Indicative Device Operating Regions (svg_diagram)</text>
<line x1="80" y1="280" x2="680" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="40" x2="80" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="200" x2="680" y2="200" stroke="currentColor" stroke-width="0.5" stroke-opacity="0.3" />
<line x1="80" y1="120" x2="680" y2="120" stroke="currentColor" stroke-width="0.5" stroke-opacity="0.3" />
<line x1="230" y1="40" x2="230" y2="280" stroke="currentColor" stroke-width="0.5" stroke-opacity="0.3" />
<line x1="380" y1="40" x2="380" y2="280" stroke="currentColor" stroke-width="0.5" stroke-opacity="0.3" />
<line x1="530" y1="40" x2="530" y2="280" stroke="currentColor" stroke-width="0.5" stroke-opacity="0.3" />
<rect x="80" y="55" width="222" height="83" fill="currentColor" fill-opacity="0.10" stroke="currentColor" stroke-width="2" />
<rect x="230" y="78" width="255" height="57" fill="currentColor" fill-opacity="0.10" stroke="currentColor" stroke-width="2" stroke-dasharray="6 3" />
<rect x="230" y="124" width="300" height="132" fill="currentColor" fill-opacity="0.06" stroke="currentColor" stroke-width="2" stroke-dasharray="2 3" />
<rect x="335" y="135" width="345" height="107" fill="currentColor" fill-opacity="0.10" stroke="currentColor" stroke-width="2" stroke-dasharray="10 3 2 3" />
<text x="90" y="72" font-family="sans-serif" font-size="12" fill="currentColor">Si IGBT</text>
<text x="320" y="98" font-family="sans-serif" font-size="12" fill="currentColor">SiC MOSFET</text>
<text x="240" y="248" font-family="sans-serif" font-size="12" fill="currentColor">Si MOSFET</text>
<text x="560" y="195" font-family="sans-serif" font-size="12" fill="currentColor">GaN HEMT</text>
<text x="80" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">1 kHz</text>
<text x="230" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">10 kHz</text>
<text x="380" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">100 kHz</text>
<text x="530" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">1 MHz</text>
<text x="680" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">10 MHz</text>
<text x="74" y="284" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">10 V</text>
<text x="74" y="204" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">100 V</text>
<text x="74" y="124" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">1 kV</text>
<text x="74" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">10 kV</text>
<text x="380" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Switching frequency in typical hard-switched power stages</text>
<text x="20" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 20 160)">Blocking voltage class</text>
<text x="380" y="330" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Indicative only: regions overlap and shift with each product generation</text>
</svg>

```mermaid
flowchart TD
    A["Define DC bus voltage, power, switching frequency, efficiency, cost, cooling"] --> B{"DC bus voltage class"}
    B -->|"below about 200 V"| C{"Frequency and density priority"}
    C -->|"up to about 200 kHz, cost-sensitive"| D["Si trench MOSFET"]
    C -->|"high frequency or compact magnetics"| E["GaN HEMT, 40 to 100 V class"]
    B -->|"200 to 700 V"| F{"Switching frequency"}
    F -->|"below about 20 kHz, cost first"| G["Si IGBT 650 V or Si superjunction MOSFET"]
    F -->|"20 kHz and above"| H["GaN 650 V, SiC MOSFET 650 V, or Si superjunction MOSFET"]
    B -->|"700 V to 1.7 kV"| I{"Efficiency and size priority"}
    I -->|"cost first, up to about 16 kHz"| J["Si IGBT 1200 V or 1700 V"]
    I -->|"efficiency, high frequency, small filters"| K["SiC MOSFET 1200 V or 1700 V"]
    B -->|"above about 1.7 kV"| L["Si IGBT 3.3 to 6.5 kV, SiC 3.3 kV, IGCT or thyristor at highest power"]
```

### Semiconductor Physics That Sets Device Limits

#### Breakdown field, drift region, and specific on-resistance

A high-voltage unipolar device blocks voltage across a lightly doped **drift region**. For a one-sided abrupt junction with critical electric field $E_c$ and breakdown voltage $V_{BR}$, the ideal drift thickness and doping are:

$$W_D=\frac{2V_{BR}}{E_c}\qquad\qquad N_D=\frac{\varepsilon_s E_c^2}{2qV_{BR}}$$

The ideal specific on-resistance of the drift region (resistance times area) is then:

$$R_{on,sp}=\frac{W_D}{q\mu_nN_D}=\frac{4V_{BR}^2}{\varepsilon_s\,\mu_n\,E_c^3}$$

where $\varepsilon_s$ is permittivity, $\mu_n$ is electron mobility, and $q$ is the elementary charge. The quantity $\varepsilon_s\mu_nE_c^3$ is the **Baliga figure of merit (BFOM)** for unipolar conduction loss. Because $E_c$ appears cubed, wide-bandgap materials with about 8 to 10 times the critical field of silicon reduce the ideal drift resistance by orders of magnitude. Alternatively, they allow the same resistance at a much higher voltage.

| Property (approximate, literature varies) | Si | 4H-SiC | GaN |
| --- | --- | --- | --- |
| Bandgap (eV) | 1.12 | 3.26 | 3.4 |
| Critical field (MV/cm) | ~0.3 | ~2 to 3 | ~3.3 |
| Electron mobility (cm²/V·s) | ~1400 | ~800 to 1000 | ~1000 to 2000 (2DEG up to ~2000) |
| Saturation velocity (10⁷ cm/s) | ~1.0 | ~2.0 | ~2.5 |
| Thermal conductivity (W/cm·K) | ~1.5 | ~3.7 to 4.9 | ~1.3 to 2.3 (substrate dependent) |
| Relative permittivity | 11.7 | 9.7 | 9.0 |

The bandgap sets the intrinsic carrier concentration, so wide-bandgap devices keep low leakage at high temperature. SiC has about three times the thermal conductivity of Si, which helps heat removal.

**Example**

The script evaluates the ideal drift region of a 1200 V unipolar device for each material, using mid-range values from the table.

```python
Q = 1.602e-19
EPS0 = 8.854e-14   # F/cm

materials = {           # eps_r, mu_n [cm2/Vs], Ec [V/cm]  (mid-range illustrative values)
    "Si":      (11.7, 1400.0, 0.30e6),
    "4H-SiC":  (9.7,   900.0, 2.50e6),
    "GaN":     (9.0,  1500.0, 3.30e6),
}

def drift(vbr, eps_r, mu, ec):
    eps = eps_r * EPS0
    w = 2 * vbr / ec                              # drift thickness [cm]
    nd = eps * ec**2 / (2 * Q * vbr)              # doping [cm^-3]
    rsp = 4 * vbr**2 / (eps * mu * ec**3)         # ideal specific Ron [ohm*cm^2]
    return w, nd, rsp

vbr = 1200.0
print(f"Ideal unipolar drift region, V_BR = {vbr:.0f} V")
print("material   W [um]   N_D [cm^-3]   Rsp [mOhm*cm^2]   BFOM vs Si")
ref = None
for name, (e, mu, ec) in materials.items():
    w, nd, rsp = drift(vbr, e, mu, ec)
    if ref is None:
        ref = rsp
    print(f"{name:8s} {w*1e4:8.1f} {nd:12.2e} {rsp*1e3:16.3f} {ref/rsp:11.0f}")
```

**Output**

```text
Ideal unipolar drift region, V_BR = 1200 V
material   W [um]   N_D [cm^-3]   Rsp [mOhm*cm^2]   BFOM vs Si
Si          80.0     2.42e+14          147.098           1
4H-SiC       9.6     1.40e+16            0.477         308
GaN          7.3     2.26e+16            0.134        1097
```

The SiC drift layer is roughly one eighth the thickness of silicon and about 60 times more heavily doped, which is why an equal-voltage SiC die can be far smaller. These are theoretical drift-region limits. Real devices add channel, substrate, contact, and cell-pitch resistance. SiC channel resistance is significant at 650 to 1200 V because of the SiC/SiO₂ interface mobility. Lateral GaN HEMTs are not vertical drift-limited devices, so the GaN row indicates the material potential only.

#### Unipolar versus bipolar conduction

- **Unipolar (MOSFET, HEMT, SiC MOSFET):** only majority carriers conduct. No stored minority charge exists, so turn-off is fast and switching loss is low. On-state resistance rises steeply with blocking voltage (approximately $V_{BR}^{2}$ or more in conventional Si), which limits Si MOSFETs at high voltage.
- **Bipolar (IGBT):** a p+ injecting layer floods the drift region with electron-hole plasma (**conductivity modulation**), giving a low on-state voltage at high voltage ratings. The stored charge must be removed at turn-off, causing the **current tail** and turn-off loss.

### Silicon Power MOSFET

#### Structure and operation

A vertical power MOSFET (double-diffused planar DMOS or trench gate) has a source contact and n+ source, a p-body containing the channel, a lightly doped n- drift region, and an n+ drain on the substrate. A positive gate-source voltage above the threshold $V_{th}$ inverts the p-body surface and forms a channel. Current flows from drain to source through the channel and drift region. The intrinsic p-body/n-drift junction forms a **body diode** that conducts reverse current.

The total on-resistance is a series sum:

$$R_{DS(on)}=R_{source}+R_{ch}+R_{acc}+R_{JFET}+R_{drift}+R_{sub}$$

At low voltage (below about 100 V), channel and metallization dominate. At high voltage, the drift resistance dominates. Superjunction (SJ) devices (alternating p and n columns in the drift region) charge-compensate the drift region, allowing higher doping and giving $R_{on,sp}$ closer to linear in $V_{BR}$ rather than a strong power law.

#### Key characteristics

- **Positive temperature coefficient of $R_{DS(on)}$:** on-resistance rises with temperature (often 1.6 to 2 times higher at 150 °C for high-voltage Si), which supports current sharing in paralleled devices. Approximate model: $R_{DS(on)}(T)\approx R_{DS(on),25}\,[1+\alpha(T-25)]$.
- **Threshold voltage:** typically 2 to 4 V for standard-level devices, decreasing with temperature.
- **Capacitances:** $C_{iss}=C_{gs}+C_{gd}$, $C_{oss}=C_{ds}+C_{gd}$, $C_{rss}=C_{gd}$. $C_{oss}$ and $C_{rss}$ are strongly nonlinear in $V_{DS}$, particularly for superjunction devices.
- **Body diode:** forward drop of roughly 0.7 to 1 V for Si. Reverse-recovery charge $Q_{rr}$ can be large in high-voltage and superjunction devices, causing loss, current spikes, and EMI in hard-switched half bridges. Fast-recovery (FREDFET-type) variants reduce $Q_{rr}$.
- **Ruggedness:** rated single-pulse avalanche energy $E_{AS}$. Linear-mode (partially on) operation risks thermal runaway in some low-voltage trench designs, which matters in hot-swap and current-limit applications.

**Typical uses in CPS:** 12 to 100 V BLDC and servo drives for AGVs/AMRs and robot joints, battery management switches, synchronous rectifiers, switched-mode supplies, and 400 V-class PFC (with superjunction devices).

### Insulated-Gate Bipolar Transistor (IGBT)

#### Structure and operation

An IGBT combines a MOS gate structure with a bipolar injecting collector (p+). Applying gate voltage above threshold forms a channel that supplies base current to the internal PNP transistor. The injected holes modulate the conductivity of the n- drift region. To first order:

$$I_C=\frac{I_{MOS}}{1-\alpha_{pnp}}$$

where $\alpha_{pnp}$ is the PNP common-base current gain. Modern structures include non-punch-through (NPT), field-stop (FS), and trench field-stop designs, which trade off on-state voltage, switching loss, and short-circuit capability.

#### Characteristics

- **On-state:** the collector-emitter voltage has a knee, modeled as:

$$V_{CE}(I)\approx V_{0}+r_{CE}\,I$$

where $V_0$ is the threshold-like offset (often around 0.7 to 1.2 V) and $r_{CE}$ is the differential resistance. The temperature coefficient is typically negative at low current and positive at high current, so paralleling is manageable at rated currents.

- **Turn-off tail:** after the channel closes, stored minority carriers decay by recombination, leaving a tail current under full bus voltage. This dominates $E_{off}$ and limits practical switching frequency, with a fundamental trade-off between $V_{CE(sat)}$ and $E_{off}$ set by carrier lifetime.
- **No reverse conduction:** the IGBT cannot conduct reverse current, so an antiparallel fast-recovery diode (FWD) is co-packaged. Reverse-conducting IGBTs (RC-IGBT) integrate the diode.
- **Latch-up:** the parasitic n-p-n-p thyristor can latch on if the hole current is excessive. Modern designs suppress latch-up within the rated **reverse-bias safe operating area (RBSOA)**.
- **Short-circuit behavior:** the saturation current is limited (several times rated current), and 1200 V devices are commonly specified to survive a short circuit for a few to about 10 µs if gate drive and protection meet datasheet conditions.
- **Ratings:** 600/650/750 V, 1200/1700 V, and 2.5 to 6.5 kV, with modules to kA-class currents. Motor drives commonly switch at about 2 to 20 kHz (higher for fast 650 V parts).
- **Gate:** typically +15 V on and 0 to −8 V off, with a large input capacitance $C_{ies}$.

**Typical uses in CPS:** servo drives and inverters on 200 to 480 V AC lines, welding, HVAC, elevators, traction, wind and solar inverters, and medium-voltage drives.

### Silicon Carbide (SiC) MOSFET

#### Structure and behavior

SiC MOSFETs use 4H-SiC in planar DMOS or trench structures and are majority-carrier devices. The high critical field yields a thin, highly doped drift region, so a 1200 V SiC device can have about the same or lower resistance than a much larger Si device and far lower switching loss.

Key points:

- **Channel mobility and gate voltage:** interface traps at the SiC/SiO₂ boundary reduce inversion-channel mobility, so channel resistance is a significant share of $R_{DS(on)}$ at 650 to 1200 V. Consequently, higher gate-drive voltages (about +15 to +20 V) are recommended to minimize $R_{DS(on)}$, and $R_{DS(on)}$ decreases as $V_{GS}$ rises.
- **Temperature dependence:** $R_{DS(on)}$ increases with temperature (positive coefficient), typically by less than a factor of about 2 at 150 to 175 °C, device dependent. The threshold voltage decreases with temperature, so hot $V_{th}$ can drop to about 1.5 to 2 V.
- **Threshold-voltage instability:** gate-bias stress and temperature can cause $V_{th}$ drift and hysteresis. Threshold measurements must follow the manufacturer's or a standardized procedure, and the drive design should retain margin against $V_{th}$ shift.
- **Body diode:** the intrinsic PiN diode has a high forward drop (about 3 V or more at 0 V gate bias) but negligible $Q_{rr}$ compared to Si. Early generations raised concerns about bipolar degradation (stacking-fault growth); current products are screened and qualified for it, but check the datasheet limits on body-diode conduction. Many designs conduct reverse current through the turned-on channel (synchronous rectification) or use co-packaged SiC Schottky diodes.
- **Switching:** no tail current and very low $Q_{rr}$, so hard-switching loss can be 3 to 10 times lower than a comparable Si IGBT. Achievable $dv/dt$ is tens of V/ns, so gate drivers need high common-mode transient immunity (CMTI).
- **Short-circuit robustness:** typically shorter than IGBTs (on the order of 2 to 5 µs; device specific), so protection must react faster.
- **Ratings:** 650 V, 1200 V, 1700 V, and 3.3 kV commercially, with higher voltages in development [Inference: availability and maturity change with each product generation]. Maximum $T_j$ is commonly 175 °C (some 200 °C).

**Typical uses in CPS:** high-efficiency and high-frequency motor drives, on-board chargers, EV traction inverters, solar and storage inverters, industrial power supplies, and any application where cooling or filter size is at a premium.

### Gallium Nitride (GaN) HEMT

#### Structure and behavior

A GaN **high-electron-mobility transistor (HEMT)** exploits polarization at the AlGaN/GaN heterojunction to form a **two-dimensional electron gas (2DEG)** with high density and mobility without intentional doping. Devices are lateral, typically grown on silicon substrates for power electronics at up to about 650 V (also SiC or sapphire substrates for some products).

Important properties:

- **Normally-on nature:** the 2DEG exists at zero gate bias. Enhancement-mode (normally-off) operation is achieved by:
  - a **p-GaN gate** (the most common e-mode approach),
  - a recessed-gate MIS structure, or
  - a **cascode** (depletion-mode GaN in series with a low-voltage Si MOSFET), which provides a standard ±20 V gate drive but adds a Si body diode.
- **No minority-carrier body diode:** reverse current flows through the channel when the gate is off, with a "source-drain" voltage of approximately:

$$V_{SD}\approx V_{th}+|V_{GS,off}|+I\,R_{DS(on)}$$

so a more negative off-state gate bias increases third-quadrant conduction loss during dead time. There is no reverse-recovery charge ($Q_{rr}\approx0$).

- **Very low charges and capacitances:** small $Q_g$, $Q_{oss}$, and $E_{oss}$ enable switching frequencies from hundreds of kHz to MHz, and efficient soft-switching (ZVS) topologies.
- **Dynamic $R_{DS(on)}$:** charge trapping can raise on-resistance after high-voltage off-state stress. Manufacturers specify this under defined conditions, and JEDEC guidance (JEP173) covers test methods.
- **Gate window:** e-mode p-GaN gates are typically driven at about 5 to 6 V with an absolute maximum only slightly higher (commonly about 6 to 7 V). The p-GaN gate conducts a small DC current when on, so the driver must supply it. Threshold voltages are low (around 1.5 V), so fast $dv/dt$ can cause false turn-on unless the off path is low-impedance or negatively biased.
- **Overvoltage and short-circuit:** most GaN HEMTs lack avalanche capability and are specified with transient-overvoltage margins rather than avalanche energy. Short-circuit withstand is typically very short or unspecified, so fast protection (sub-µs) or integrated protection is needed.
- **Ratings:** about 15 to 200 V for point-of-load, 48 V, and BLDC applications, and 650 V for PFC, on-board chargers, and inverters. Higher-voltage lateral parts and vertical GaN devices are emerging [Unverified: check current product availability]. Monolithic integration of the driver, protection, and half-bridge into GaN power ICs is increasingly common.

**Typical uses in CPS:** 24 to 48 V servo and robot-joint drives, AGV/AMR drive wheels, compact chargers and adapters, telecom and server power, LiDAR drivers, and motor drives that use low-inductance motors and need very high PWM frequency.

### Comparison of Device Technologies

| Attribute | Si MOSFET | Si IGBT | SiC MOSFET | GaN HEMT |
| --- | --- | --- | --- | --- |
| Practical voltage classes | 12 to 900 V | 600 V to 6.5 kV | 650 V to 3.3 kV | 15 to 650 V (higher emerging) |
| Conduction model | $R_{DS(on)}\,I$ | $V_0+r\,I$ | $R_{DS(on)}\,I$ | $R_{DS(on)}\,I$ |
| Carrier type | Unipolar | Bipolar | Unipolar | Unipolar (2DEG) |
| Typical hard-switching range | 20 kHz to 1 MHz | 2 to 20 kHz (to ~50 kHz) | 20 to 200 kHz | 100 kHz to several MHz |
| Turn-off tail | None | Yes | None | None |
| Reverse conduction | Body diode (notable $Q_{rr}$) | Separate FWD diode | Body diode (low $Q_{rr}$) or channel | Channel, no $Q_{rr}$ |
| Typical gate drive (on / off) | +10 to +12 V / 0 V | +15 V / 0 to −8 V | +15 to +20 V / 0 to −5 V | +5 to +6 V / 0 to −3 V (e-mode) |
| Short-circuit withstand | Generally not specified | About 5 to 10 µs (1200 V class) | About 2 to 5 µs | Very short or unspecified |
| Max junction temperature | 150 to 175 °C | 150 to 175 °C | 175 °C (some 200 °C) | 150 °C (some 175 °C) |
| Avalanche rating | Yes (specified) | Limited (RBSOA/clamp) | Often specified | Generally none |
| Relative cost | Low | Low to medium | Medium to high | Medium |

#### Conduction crossover between MOSFET-like and IGBT-like devices

A resistive device ($V=R_{on}I$) and a knee device ($V=V_0+rI$) have equal conduction voltage at:

$$I_x=\frac{V_0}{R_{on}-r}\qquad (R_{on}>r)$$

Below $I_x$ the MOSFET-type device has the lower voltage drop and conduction loss, above it the IGBT does. For example, with $V_0=0.95$ V, $r=22$ mΩ, and a hot SiC on-resistance of 62 mΩ, $I_x\approx0.95/0.040\approx24$ A. Because motor drives spend most of their time at partial load, resistive devices often gain a further efficiency advantage in real duty cycles.

### Switching Behavior and Loss Mechanisms

#### Gate charge and the turn-on sequence

Turn-on of a hard-switched MOSFET-like device (with inductive load current $I_L$ freewheeling in the complementary device) passes through four phases:

1. **Delay:** $V_{GS}$ rises from its off level to $V_{th}$ as $C_{iss}$ charges.
2. **Current rise:** $V_{GS}$ rises from $V_{th}$ to the plateau voltage; drain current rises to $I_L$ (plus the complementary diode's reverse-recovery current).
3. **Voltage fall (Miller plateau):** $V_{GS}$ stays near the plateau while gate current charges $C_{gd}$ and $V_{DS}$ falls.
4. **Enhancement:** $V_{GS}$ rises to the drive voltage and $R_{DS(on)}$ reaches its final value.

First-order estimates, with total gate loop resistance $R_g$ (external plus internal plus driver output), drive voltage $V_{drv}$, and transconductance $g_{fs}$:

$$V_{pl}\approx V_{th}+\frac{I_L}{g_{fs}}\qquad t_{ri}\approx R_gC_{iss}\ln\frac{V_{drv}-V_{th}}{V_{drv}-V_{pl}}\qquad t_{fv}\approx\frac{Q_{gd}\,R_g}{V_{drv}-V_{pl}}$$



$$\frac{dv}{dt}\approx\frac{V_{DC}}{t_{fv}}\qquad\qquad \frac{di}{dt}\approx\frac{I_L}{t_{ri}}$$

The overlap of voltage and current gives the dominant part of hard-switching loss. A triangular-waveform approximation is:

$$E_{on,overlap}\approx\frac{1}{2}V_{DC}\,I_L\,(t_{ri}+t_{fv})$$

#### Loss components

| Loss | Expression (approximate) | Notes |
| --- | --- | --- |
| Conduction, MOSFET-type | $P_c=R_{DS(on)}\,I_{rms}^2$ | Use hot $R_{DS(on)}$ |
| Conduction, IGBT | $P_c=V_0\,I_{avg}+r\,I_{rms}^2$ | Separate terms for transistor and diode |
| Switching (hard) | $P_{sw}=(E_{on}+E_{off}+E_{rr})\,f_{sw}$ | Scale energies with bus voltage and current |
| Output-capacitance loss | $E_{oss}=\int_0^{V_{DC}}v\,C_{oss}(v)\,dv$ | Order-of-magnitude dissipation per hard turn-on; recovered in ZVS |
| Reverse recovery | $E_{rr}\approx Q_{rr}\,V_{DC}$ (order of magnitude) | Zero for GaN, small for SiC |
| Gate drive | $P_g=Q_g\,(V_{on}-V_{off})\,f_{sw}$ | Dissipated in the driver and gate resistors |
| Dead-time conduction | Body-diode or reverse-channel loss | Larger for SiC body diode and GaN third quadrant |

Datasheet switching energies are measured at reference voltage $V_{ref}$, current $I_{ref}$, temperature, and gate resistance. Scaling to other operating points commonly uses:

$$E_{sw}\approx E_{ref}\left(\frac{V_{DC}}{V_{ref}}\right)^{k_v}\left(\frac{I}{I_{ref}}\right)^{k_i}$$

with $k_v\approx1$ to $1.4$ and $k_i\approx1$ to $1.3$ depending on the device (fit from datasheet curves rather than assumed).

#### Loss of a PWM inverter leg

For a two-level three-phase inverter with sinusoidal PWM, modulation index $m$, displacement angle $\varphi$, peak phase current $I_p$, and $k=m\cos\varphi$, the average and squared-RMS currents of one transistor and its antiparallel diode are:

$$I_{avg,T}=I_p\left(\frac{1}{2\pi}+\frac{k}{8}\right)\qquad I_{rms,T}^2=I_p^2\left(\frac{1}{8}+\frac{k}{3\pi}\right)$$



$$I_{avg,D}=I_p\left(\frac{1}{2\pi}-\frac{k}{8}\right)\qquad I_{rms,D}^2=I_p^2\left(\frac{1}{8}-\frac{k}{3\pi}\right)$$

Assuming energies scale linearly with current and voltage, the average switching loss per position is:

$$P_{sw}=\frac{1}{\pi}\,f_{sw}\,(E_{on}+E_{off}+E_{rr})\,\frac{V_{DC}}{V_{ref}}\frac{I_p}{I_{ref}}$$

The factor $1/\pi$ is the average of $|\sin|$ over the current half-cycle. For a MOSFET-type device with synchronous (channel) reverse conduction, the transistor plus its reverse path carry $I_{rms}^2=I_p^2/4$ regardless of $m$ and $\varphi$, so $P_c=R_{DS(on)}\,I_p^2/4$ (neglecting dead-time diode conduction).

**Example**

A 10 kW-class inverter (600 V bus, 30 A peak, $m=0.9$, $\cos\varphi=0.85$) is compared using illustrative device parameters (not from any datasheet). The SiC case includes an electro-thermal fixed-point iteration because $R_{DS(on)}$ rises with $T_j$.

```python
import math

# Operating point: 3-phase two-level inverter, sinusoidal PWM (illustrative)
VDC, IP, M, COSPHI, T_HS = 600.0, 30.0, 0.9, 0.85, 80.0
P_OUT = 1.5 * (M * VDC / 2) * IP * COSPHI          # W
V_REF = 600.0

# Illustrative parameters (NOT from a datasheet)
IGBT = dict(V0=0.95, r=0.022, Eon=2.6e-3, Eoff=2.4e-3, VD0=1.0, rD=0.015,
            Err=1.6e-3, I_ref=50.0, Rth=0.60)
SIC  = dict(R25=0.040, alpha=0.0045, Esw=(0.35e-3 + 0.12e-3), I_ref=30.0, Rth=0.75)

def igbt_position(fsw):
    """Loss (W) of one switch position = IGBT + its antiparallel diode."""
    k = M * COSPHI
    i_avg_t = IP * (1 / (2 * math.pi) + k / 8)
    i_rms2_t = IP**2 * (1 / 8 + k / (3 * math.pi))
    i_avg_d = IP * (1 / (2 * math.pi) - k / 8)
    i_rms2_d = IP**2 * (1 / 8 - k / (3 * math.pi))
    p = IGBT
    pc = p["V0"] * i_avg_t + p["r"] * i_rms2_t + p["VD0"] * i_avg_d + p["rD"] * i_rms2_d
    scale = (VDC / V_REF) * (IP / p["I_ref"]) / math.pi
    ps = fsw * (p["Eon"] + p["Eoff"] + p["Err"]) * scale
    tj = T_HS + (pc + ps) * p["Rth"]
    return pc, ps, tj

def sic_position(fsw):
    """SiC MOSFET with synchronous (channel) reverse conduction; dead-time diode loss neglected."""
    p = SIC
    ps = fsw * p["Esw"] * (VDC / V_REF) * (IP / p["I_ref"]) / math.pi
    tj = T_HS
    for _ in range(30):                              # electro-thermal fixed point
        ron = p["R25"] * (1 + p["alpha"] * (tj - 25))
        pc = ron * IP**2 / 4
        tj = T_HS + (pc + ps) * p["Rth"]
    return pc, ps, tj

print(f"Output power: {P_OUT/1e3:.2f} kW")
print("device   fsw[kHz]  Pcond/pos  Psw/pos   Ploss(6 pos)  eff[%]   Tj[C]")
for name, fn, freqs in (("Si IGBT", igbt_position, (8e3, 16e3)),
                        ("SiC MOS", sic_position, (16e3, 32e3, 64e3))):
    for f in freqs:
        pc, ps, tj = fn(f)
        loss = 6 * (pc + ps)
        eff = 100 * P_OUT / (P_OUT + loss)
        print(f"{name}  {f/1e3:8.0f}  {pc:9.1f}  {ps:8.1f}  {loss:12.1f}  {eff:7.2f}  {tj:6.1f}")
```

**Output**

```text
Output power: 10.33 kW
device   fsw[kHz]  Pcond/pos  Psw/pos   Ploss(6 pos)  eff[%]   Tj[C]
Si IGBT         8       13.8      10.1         143.6    98.63    94.4
Si IGBT        16       13.8      20.2         204.1    98.06   100.4
SiC MOS        16       11.7       2.4          84.3    99.19    90.5
SiC MOS        32       11.7       4.8          99.1    99.05    92.4
SiC MOS        64       11.9       9.6         128.7    98.77    96.1
```

Interpretation: the SiC device at 64 kHz produces lower total loss than the IGBT at 16 kHz while switching four times faster. Faster switching reduces motor current ripple (ripple $\Delta I_{pp}\approx V_{DC}/(4Lf_{sw})$ at worst case for a half-bridge into an inductive load) and shrinks filters. The model excludes gate-drive loss, dead-time conduction, DC-link and magnetics loss, temperature dependence of switching energy, and package differences, so the absolute values are illustrative rather than predictive.

### Gate Drive Requirements

| Requirement | Si MOSFET | IGBT | SiC MOSFET | GaN HEMT (e-mode) |
| --- | --- | --- | --- | --- |
| On-state gate voltage | +10 to +12 V | +15 V | +15 to +20 V | +5 to +6 V |
| Off-state gate voltage | 0 V (−5 V for fast SJ) | 0 to −8 V | 0 to −5 V | 0 to −3 V |
| Absolute maximum margin | Wide (±20 V) | Wide (±20 V) | Device dependent, check negative limit | Narrow (about +6 to +7 V) |
| Driver CMTI needed | Moderate | Moderate | High (commonly above 100 V/ns) | Very high |
| DC gate current in on-state | None | None | None | Yes (p-GaN, mA range) |

Values vary by manufacturer and generation. Use the datasheet's recommended and absolute limits, including the negative-voltage limit for SiC.

#### Miller-induced false turn-on

When the complementary device turns on, the drain of the off device sees a steep $dv/dt$. The displacement current $C_{gd}\,dv/dt$ flows through the off-state gate loop and raises the gate voltage. A first-order upper-bound estimate is:

$$V_{GS,ind}\approx\min\!\left(R_{g,off}\,C_{gd}\,\frac{dv}{dt},\ V_{DC}\frac{C_{gd}}{C_{gd}+C_{gs}}\right)$$

If this plus the off-state gate bias approaches $V_{th}$ (worst case: hot, tolerance-low), spurious turn-on causes shoot-through. Countermeasures:

- Negative off-state gate bias.
- Low-impedance turn-off path (separate turn-off resistor or diode bypass).
- Active Miller clamp.
- Kelvin-source connection (removes common-source inductance from the gate loop).
- Slower turn-on $dv/dt$ via gate resistance or active gate drive.

**Example**

The script tabulates the trade-off between gate resistance, slew rates, overlap energy, and false-turn-on margin for an illustrative 1200 V SiC MOSFET.

```python
import math

# Illustrative 1200 V SiC MOSFET gate-drive estimate (NOT from a datasheet)
VDC, IL = 600.0, 30.0
V_ON, V_OFF = 18.0, -4.0          # gate driver rails [V]
VTH, VPL = 3.0, 6.5               # threshold and Miller plateau voltage [V]
QGD = 12e-9                       # gate-drain charge [C]
CISS = 1.7e-9                     # effective input capacitance, constant approximation [F]
CGS = 1.7e-9                      # gate-source capacitance [F]
CGD_HV = 10e-12                   # reverse-transfer capacitance at high drain voltage [F]
RG_INT, R_DRV = 2.5, 1.0          # internal gate resistance, driver output resistance [ohm]
RG_OFF = 3.0                      # total resistance in the turn-off (hold-off) path [ohm]
VTH_MIN = 1.8                     # worst-case threshold (hot) [V]

hdr = "Rg_ext Rg_tot t_ri[ns] t_fv[ns] di/dt[A/ns] dv/dt[V/ns] Eon_ovl[uJ] Vind[V] margin@0V margin@-4V"
print(hdr)
for rg_ext in (5, 10, 20, 40):
    rg = rg_ext + RG_INT + R_DRV
    t_ri = rg * CISS * math.log((V_ON - VTH) / (V_ON - VPL))
    t_fv = QGD * rg / (V_ON - VPL)
    didt, dvdt = IL / t_ri, VDC / t_fv
    e_ovl = 0.5 * VDC * IL * (t_ri + t_fv)
    v_ind = min(RG_OFF * CGD_HV * dvdt, VDC * CGD_HV / (CGD_HV + CGS))
    m0, m4 = VTH_MIN - v_ind, VTH_MIN - (V_OFF + v_ind)
    print(f"{rg_ext:6d} {rg:6.1f} {t_ri*1e9:8.1f} {t_fv*1e9:8.1f} {didt/1e9:12.2f} {dvdt/1e9:12.1f} "
          f"{e_ovl*1e6:11.0f} {v_ind:7.2f} {m0:9.2f} {m4:10.2f}")
```

**Output**

```text
Rg_ext Rg_tot t_ri[ns] t_fv[ns] di/dt[A/ns] dv/dt[V/ns] Eon_ovl[uJ] Vind[V] margin@0V margin@-4V
     5    8.5      3.8      8.9         7.81         67.6         114    2.03     -0.23       3.77
    10   13.5      6.1     14.1         4.92         42.6         182    1.28      0.52       4.52
    20   23.5     10.6     24.5         2.83         24.5         316    0.73      1.07       5.07
    40   43.5     19.6     45.4         1.53         13.2         585    0.40      1.40       5.40
```

Interpretation: raising the external gate resistor from 5 to 40 Ω cuts $dv/dt$ from about 68 to 13 V/ns and $di/dt$ from about 7.8 to 1.5 A/ns, but the overlap energy grows about fivefold. With 0 V off-state bias and the fastest edge, the estimated induced gate voltage (2.03 V) exceeds the assumed worst-case threshold of 1.8 V, so false turn-on is possible. A −4 V off-state bias restores several volts of margin. The model ignores common-source inductance, nonlinear capacitances, stray inductance ringing, $Q_{rr}$, and $E_{oss}$, so use it only for design direction and confirm by double-pulse testing.

### Protection and Fault Handling

- **Short-circuit detection:** desaturation (DESAT) monitoring of $V_{CE}$ or $V_{DS}$ during on-state, shunt or Rogowski current sensing, and $di/dt$ sensing. Detection plus turn-off must complete within the device's short-circuit withstand time. IGBTs allow microseconds; SiC allows shorter times, and GaN typically requires sub-microsecond protection or integrated protection.
- **Soft turn-off:** after a fault, turn off at reduced $di/dt$ (two-level or resistor-limited turn-off) to limit overvoltage: $V_{peak}=V_{DC}+L_\sigma\,di/dt$, where $L_\sigma$ is the total stray loop inductance.
- **Overvoltage control:** low-inductance busbar and module design, DC-link decoupling close to the switches, RC/RCD snubbers, active clamps, and reduced turn-off speed.
- **Dead time:** shoot-through prevention requires dead time longer than turn-off delay plus fall time plus margin. Dead time distorts output voltage by approximately $\Delta V\approx V_{DC}\,t_d\,f_{sw}$ (sign depends on current polarity). For 600 V, 500 ns, and 16 kHz, that is about 4.8 V (0.8% of the bus voltage), whereas GaN with tens of ns dead time reduces this by an order of magnitude.
- **Undervoltage lockout (UVLO):** hold gate drive off while driver supply is insufficient, since a partially enhanced device dissipates high power.
- **Overtemperature:** module NTC or on-chip sensing triggers derating or shutdown.
- **Galvanic isolation:** isolated gate drivers (optocoupler, magnetic, or capacitive) with rated creepage/clearance and high CMTI, particularly for SiC and GaN.

Protection features in a drive are performance and equipment-protection measures. They are not safety functions unless designed and validated as such. Safety-related functions such as Safe Torque Off (STO) are specified in IEC 61800-5-2, and the drive's STO path should be independent of the PWM firmware.

### Thermal Design and Packaging

#### Steady-state and transient thermal model

Junction temperature is estimated with a thermal resistance chain:

$$T_j=T_{hs}+P\,(R_{th,jc}+R_{th,ch})\qquad\text{or}\qquad T_j=T_a+P\,(R_{th,jc}+R_{th,ch}+R_{th,ha})$$

where $T_{hs}$ is heatsink temperature, $R_{th,jc}$ is junction-to-case, $R_{th,ch}$ is the case-to-heatsink interface (thermal paste), and $R_{th,ha}$ is heatsink-to-ambient. Short pulses use transient thermal impedance, commonly represented by a Foster network:

$$Z_{th}(t)=\sum_{k}R_k\left(1-e^{-t/\tau_k}\right)\qquad\Delta T_j(t)=P\,Z_{th}(t)$$

At low output frequency in a motor drive (start-up, stall, low-speed high torque), the phase current is nearly DC, so a single switch can carry peak current for long durations and its temperature ripple is large. This is a classic thermal stress point for inverters.

#### Packaging

| Package class | Examples | Use |
| --- | --- | --- |
| Through-hole discrete | TO-220, TO-247 | Low to medium power |
| Surface-mount discrete | D2PAK, DFN, PQFN, top-side-cooled | Compact drives, AGV/robot joints, GaN |
| Power modules | Half-bridge, six-pack, EconoDUAL-class, 62 mm | 10 kW to MW inverters |
| Intelligent power modules (IPM) | Module with drivers and protection | Compact industrial drives, appliances |
| Press-pack | Disc devices | Very high power, HVDC |

Modules use direct-bonded-copper (DBC) substrates (Al₂O₃, AlN, or Si₃N₄ ceramics), baseplates or direct liquid cooling, and interconnects such as wire bonds, ribbons, sintered silver, or copper clips. Low-inductance internal layout is critical for SiC and GaN, where package inductance is often a limiting factor on achievable switching speed and overshoot.

### System Effects of Fast Switching in Motor Drives

- **$dv/dt$ at the motor:** fast edges stress motor insulation, particularly at the first turns of the winding.
- **Reflected wave:** on long cables, edges reflect at the motor terminals and can raise peak terminal voltage up to about twice the DC-bus voltage. The critical cable length beyond which full reflection occurs is approximately $l_{crit}\approx t_r\,v_p/2$, with $t_r$ the rise time and $v_p$ the propagation velocity (roughly 150 to 200 m/µs, cable dependent). For a 600 V edge at 50 V/ns ($t_r\approx12$ ns), $l_{crit}\approx1$ m, so SiC and GaN drives can need output dv/dt or sine filters, or slower edges, even at short cable lengths.
- **Common-mode currents and bearing damage:** common-mode voltage steps drive current $i\approx C_{cm}\,dv/dt$ through parasitic capacitances, including the motor bearings. Mitigation includes common-mode chokes, shielded cables, insulated or ceramic bearings, shaft grounding, and controlled slew rate.
- **EMI:** higher $dv/dt$ and $di/dt$ raise radiated and conducted emissions. Compliance is assessed per drive EMC standards such as IEC 61800-3.
- **Benefits for control:** higher PWM frequency reduces current ripple, permits higher current-loop bandwidth, lowers audible noise, and supports low-inductance and high-speed motors. Ripple estimate: $\Delta I_{pp}\approx V_{DC}/(4Lf_{sw})$.

### Reliability, Condition Monitoring, and Digital Twins

#### Failure modes

| Failure mode | Mechanism | Typical precursor or indicator |
| --- | --- | --- |
| Bond-wire lift-off | Thermo-mechanical fatigue from power cycling | Rising on-state voltage $V_{CE(sat)}$ or $R_{DS(on)}$ |
| Solder or sinter degradation | Thermal cycling, CTE mismatch | Rising $R_{th,jc}$, higher $T_j$ at same power |
| Gate-oxide degradation | Electric-field stress, especially SiC | Gate leakage increase, $V_{th}$ shift |
| Short-circuit or overcurrent failure | Fault energy exceeds withstand | Desaturation event history |
| Overvoltage or avalanche failure | Switching overshoot, DC-link surge | Clamp/UVLO event logs |
| Cosmic-ray-induced burnout | Single-event effect, voltage dependent | Random, not predictable; manage by DC-link voltage derating |
| Dynamic $R_{DS(on)}$ growth (GaN) | Charge trapping | Increased loss after high-voltage stress |
| $V_{th}$ drift (SiC) | Bias-temperature stress | Shift in threshold or leakage |
| Latch-up (IGBT) | Parasitic thyristor turn-on | Loss of turn-off control, fault |

Lifetime under power cycling is commonly modeled empirically, for example with a Coffin-Manson-like form:

$$N_f=A\,\Delta T_j^{-n}\exp\!\left(\frac{E_a}{k_BT_{jm}}\right)$$

where $\Delta T_j$ is the temperature swing, $T_{jm}$ is mean junction temperature, and $A$, $n$, $E_a$ are fitted from tests. More detailed models (for example, the CIPS 2008 model of Bayerer et al.) add pulse duration, current, and voltage terms. Coefficients are specific to a package technology, so they must be fitted or provided by the manufacturer.

#### Monitoring methods

- **Temperature-sensitive electrical parameters (TSEPs):** $V_{CE}$ at low sense current, threshold voltage, body-diode forward voltage, and $R_{DS(on)}$ provide in-situ $T_j$ estimates. Each needs calibration and careful handling of aging effects.
- **Health indicators:** normalized $V_{CE(sat)}$ or $R_{DS(on)}$ trend (bond-wire and metallization health), thermal-impedance trend (solder/sinter health), gate-leakage trend, and switching-time trend.
- **Drive-level data:** phase current, DC-link voltage, heatsink and NTC temperature, fault/limit flags, and operating-point histograms. Drive profiles such as CiA 402 and PROFIdrive and the IEC 61800-7 generic interface expose drive states, while OPC UA (IEC 62541) or MQTT through an edge gateway carries data to historians and analytics.

#### Digital-twin use

A power-stage twin combines an electro-thermal loss model (as in the example above), a thermal network ($Z_{th}$), and the recorded load profile. The mission profile is reduced by rainflow counting to temperature-swing cycles, and cumulative damage is estimated with Miner's rule $D=\sum_k n_k/N_k$. Predictions of remaining useful life carry substantial uncertainty (parameter scatter, unmeasured transients, cooling changes), so results should be reported with confidence bounds and validated against periodic health-indicator measurements.

### Selection Guidelines for CPS Applications

| Application | Bus / power | Typical device choice | Rationale |
| --- | --- | --- | --- |
| Robot joint, cobot, small servo | 24 to 48 V, 100 W to few kW | GaN 100 V or Si trench MOSFET | High PWM frequency, low ripple in low-inductance motors, compact |
| AGV/AMR drive wheels | 24 to 96 V, 0.2 to 5 kW | Si trench MOSFET, GaN in dense designs | Cost, efficiency, battery life |
| Industrial servo/inverter, 400 V AC line | ~600 to 800 V DC, 0.4 to 200 kW | Si IGBT (cost), SiC MOSFET (efficiency, size) | Ratings and robustness; SiC where efficiency, density, or high speed matter |
| PFC, on-board charger, DC-DC | 400 to 800 V | SiC or GaN with soft switching | High frequency, small magnetics |
| Photovoltaic and storage inverters | 600 V to 1.5 kV | SiC, IGBT, multilevel topologies | Efficiency and cooling |
| Traction and EV | 400 to 800 V | IGBT or SiC | Range, thermal, power density |
| Medium-voltage drives, grid | 3.3 to 6.5 kV | IGBT modules, IGCT, multilevel | Voltage rating, ruggedness |

Practical selection steps:

1. Fix bus voltage with margin (a common guideline is device voltage rating well above bus plus overshoot, and lower cosmic-ray-related stress at reduced DC-link voltage; follow the manufacturer's derating curves).
2. Set target switching frequency from current-ripple, acoustic, control-bandwidth, and filter requirements.
3. Estimate losses across the mission profile, not only at rated load, and check the thermal design at worst-case ambient and low-speed high-torque points.
4. Choose the gate-drive concept (voltages, CMTI, negative bias, protection speed) to match the device.
5. Evaluate EMI, cable length, and motor insulation with the chosen $dv/dt$.
6. Validate by double-pulse testing, short-circuit tests, and thermal/power-cycling tests.

### Standards and Safety Notes

- **Device standards:** IEC 60747-8 (field-effect transistors) and IEC 60747-9 (IGBTs).
- **Qualification:** AEC-Q101 (discrete automotive) and AQG 324 (automotive power modules), plus JEDEC JC-70 wide-bandgap guidelines (for example JEP173 for GaN dynamic $R_{ON}$ testing, JEP180 for GaN switching reliability). Confirm current revisions.
- **Drive systems:** IEC 61800-5-1 (electrical, thermal, and energy safety), IEC 61800-3 (EMC), IEC 61800-5-2 (functional safety), and IEC 60664-1 (insulation coordination).
- **Hazards:** DC-link capacitors retain lethal energy after power-off, and hot heatsinks and fault energy can cause burns or fire. Follow lockout and discharge procedures.
- Behavior of specific devices (thresholds, short-circuit time, dynamic $R_{DS(on)}$, degradation) varies with vendor, lot, and operating conditions. Use datasheet limits, not typical values, for design margins.

### Common Pitfalls

- Using 25 °C $R_{DS(on)}$ or $V_{CE(sat)}$ for loss and thermal calculations instead of hot values.
- Driving SiC MOSFETs at IGBT-style gate voltages, which raises $R_{DS(on)}$ and reduces efficiency, or exceeding the negative gate limit.
- Ignoring false turn-on from Miller current when moving from Si IGBT to SiC or GaN, particularly with 0 V off-state bias.
- Overstressing GaN gates with ringing above the absolute maximum, and neglecting their DC gate current.
- Using a desaturation delay tuned for IGBTs (µs) on SiC or GaN, where withstand time is shorter.
- Underestimating stray loop inductance: overshoot scales with $L_\sigma\,di/dt$, and faster devices magnify layout effects.
- Setting excessive dead time in fast devices, which increases reverse-conduction loss and voltage distortion.
- Assuming lower device loss means lower system loss: motor iron loss, cable effects, and filter loss can offset gains if edges and ripple are not managed.
- Treating drive protection as safety functions without a validated safety concept.
- Extrapolating lifetime from a single accelerated test without the mission profile and device-specific coefficients.

**Key Points**

- Wide-bandgap materials have a much higher critical field, so the ideal drift-region resistance falls roughly with $1/(\varepsilon\mu E_c^3)$, giving SiC and GaN far lower resistance at a given voltage than Si.
- Si MOSFETs dominate low-voltage drives, IGBTs dominate 600 V to 6.5 kV where conduction loss at high current matters, SiC MOSFETs extend efficient hard switching in the 650 V to 3.3 kV range, and GaN HEMTs enable very high frequency at up to about 650 V.
- Unipolar devices (MOSFET, SiC, GaN) conduct resistively and have no tail current; IGBTs conduct with a knee voltage and suffer a turn-off tail, with a conduction crossover current $I_x=V_0/(R_{on}-r)$.
- Switching speed is set by gate charge, gate resistance, and stray inductance; faster edges lower loss but raise $dv/dt$, overshoot, EMI, cable and bearing stress, and false-turn-on risk.
- Each technology has its own gate-drive window, protection timing, and reverse-conduction behavior, so drivers and protection must be matched to the device.
- Thermal cycling drives wear-out; on-state voltage, thermal impedance, and gate-leakage trends provide health indicators that feed condition monitoring and digital twins.

**Conclusion**

Power semiconductor selection is a system-level decision that links voltage class, conduction and switching loss, thermal design, gate drive, EMI, motor stress, safety, and lifetime. Silicon MOSFETs and IGBTs remain the cost-effective foundation of industrial drives, while SiC and GaN shift the trade-off toward higher switching frequency, smaller passives, and higher efficiency, provided that gate drive, layout, protection, and motor-side effects are engineered accordingly. In Industry 4.0 systems the power stage is both a controlled actuator and a monitored asset: electro-thermal models predict loss and temperature, drive telemetry exposes health indicators, and digital twins convert mission profiles into lifetime estimates that support predictive maintenance.

**Related Topics**

- Gate driver design: isolation, CMTI, active gate drive, and Miller clamps
- Double-pulse testing and switching-loss characterization
- PWM strategies: SPWM, space-vector modulation, discontinuous PWM, and dead-time compensation
- Multilevel converters (NPC, T-type, flying capacitor) and device voltage sharing
- Soft-switching and resonant topologies (ZVS, LLC, phase-shift) for GaN and SiC
- Power module thermal design, cooling methods, and thermal-impedance measurement
- Motor-side filtering: dv/dt filters, sine filters, common-mode chokes, and bearing-current mitigation
- EMC design and compliance for adjustable-speed drives
- Power-cycling lifetime models and mission-profile-based reliability
- Condition monitoring using TSEPs and health indicators
- Functional safety of drive systems: STO, SBC, and SIL/PL assessment
- Emerging devices: vertical GaN, gallium oxide, higher-voltage SiC, bidirectional switches, and GaN power ICs