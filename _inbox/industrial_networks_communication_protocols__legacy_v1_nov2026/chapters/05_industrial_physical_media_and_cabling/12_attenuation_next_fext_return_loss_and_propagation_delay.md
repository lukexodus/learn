## Attenuation, NEXT, FEXT, Return Loss, and Propagation Delay


### Introduction

Copper cabling channels used for industrial Ethernet (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK) are characterized by a set of transmission parameters that determine whether a link can sustain a given data rate with an acceptable bit error rate. This topic covers five of the most important parameters:

- **Attenuation (insertion loss):** the reduction in signal power or amplitude as a signal travels through the cable and connectors.
- **NEXT (Near-End Crosstalk):** unwanted signal coupled from one pair into another pair, measured at the same end as the disturbing transmitter.
- **FEXT (Far-End Crosstalk):** unwanted coupled signal measured at the far end from the disturbing transmitter, usually normalized as ELFEXT or ACR-F.
- **Return Loss (RL):** the ratio of transmitted power to power reflected from impedance discontinuities.
- **Propagation Delay (and delay skew):** the time a signal takes to traverse the channel, and the difference in that time between pairs.

**Key Points**

- All parameters are frequency dependent and are specified across a frequency range (for example 1 MHz to 100 MHz for Cat5e, 1 MHz to 250 MHz for Cat6, and 1 MHz to 500 MHz for Cat6A).
- Loss and coupling quantities are expressed in decibels (dB). By the usual convention, a larger positive dB value for NEXT, FEXT, and return loss means better performance (less coupling or reflection), whereas a larger value for attenuation means worse performance.
- Limits are defined by standards (ISO/IEC 11801 series, TIA-568.2, IEC 61156 for cables, IEC 61918 and IEC 61784-5 for industrial installation). The exact limit formulas and test configurations depend on the edition and category. Verify against the standard edition in use.
- These parameters interact. High attenuation lowers the received signal while crosstalk and reflections add noise, so the signal-to-noise ratio (SNR) and bit error rate degrade together.

---

### Core Concepts

#### Decibel Fundamentals

Power ratios are expressed in decibels:

$$\text{dB}=10\log_{10}\left(\frac{P_2}{P_1}\right)$$

For voltage (or amplitude) ratios across the same impedance:

$$\text{dB}=20\log_{10}\left(\frac{V_2}{V_1}\right)$$

Useful reference points:

| Power ratio | dB | Amplitude ratio |
| --- | --- | --- |
| 1 | 0 | 1 |
| 0.5 | -3.0 | 0.707 |
| 0.1 | -10 | 0.316 |
| 0.01 | -20 | 0.1 |
| 0.001 | -30 | 0.0316 |
| 0.0001 | -40 | 0.01 |

#### Frequency Dependence of Cable Loss

Signal attenuation in twisted-pair copper arises mainly from two mechanisms:

- **Conductor (skin-effect) loss:** at higher frequencies current concentrates near the conductor surface, increasing effective resistance in proportion to $\sqrt{f}$.
- **Dielectric loss:** energy dissipated in the insulation, proportional to $f$.

A commonly used empirical model for cable attenuation per unit length is:

$$\alpha(f)=k_1\sqrt{f}+k_2 f+\frac{k_3}{\sqrt{f}}$$

where $f$ is frequency in MHz and $k_1$, $k_2$, $k_3$ are constants fitted to the cable. Standards express limits in the same form, with the third term (and often a fixed offset) added to account for connectors.

#### Structure of a Channel

A **channel** is the complete end-to-end path between two active devices, including the patch cords, the permanent link (horizontal cable), and all connecting hardware. A **permanent link** excludes the patch cords at both ends. Each connector pair in a channel contributes loss, crosstalk, and reflection, which is why the limits for a channel are looser than for the cable alone.

---

### Attenuation (Insertion Loss)

#### Definition

Attenuation, called insertion loss (IL) in the standards, is the loss of signal power between the sending end and the receiving end of a pair:

$$\text{IL}_{dB}=10\log_{10}\left(\frac{P_{in}}{P_{out}}\right)$$

Its value is positive when the output is lower than the input. A related quantity, the cable's attenuation coefficient $\alpha$, is given in dB per 100 m at a stated frequency and temperature.

#### Contributing Factors

| Factor | Effect on attenuation |
| --- | --- |
| Frequency | Increases roughly with $\sqrt{f}$ at lower frequencies and approaches $f$ dependence at higher frequencies |
| Cable length | Increases in direct proportion to length |
| Conductor size (AWG) | Thinner conductors (for example 26 AWG) have higher loss than thicker ones (for example 22 AWG) |
| Temperature | Increases with temperature because conductor resistance rises. Many specifications quote a correction of the order of a few tenths of a percent per °C, and a higher figure for some cable constructions (confirm in the cable datasheet) |
| Conductor type | Stranded conductors have higher loss than solid conductors of the same gauge, which is why patch and flexible cables carry a derating |
| Connectors and terminations | Each mated pair adds a small additional loss |
| Cable construction | Insulation material (foamed PE, FEP, PVC) and twist design affect dielectric loss |

#### Temperature Compensation

Attenuation scales with temperature. A first-order model is:

$$\alpha_T=\alpha_{20}\left[1+\kappa\,(T-20)\right]$$

where $\alpha_{20}$ is the attenuation at 20 °C, $T$ is the temperature in °C, and $\kappa$ is a temperature coefficient (a value of roughly 0.002 to 0.004 per °C is typical for common solid-conductor Cat5e/Cat6 cables, while higher values apply to some jacket materials and to stranded constructions). The coefficient is vendor and cable dependent, so use the datasheet value where available.

**Example**

```python
import math

def attenuation_model(f_mhz, k1, k2, k3):
    return k1 * math.sqrt(f_mhz) + k2 * f_mhz + k3 / math.sqrt(f_mhz)

def temp_corrected(alpha_20, temp_c, kappa):
    return alpha_20 * (1 + kappa * (temp_c - 20))

# Illustrative coefficients for a hypothetical Cat5e-like cable, per 100 m
k1, k2, k3 = 1.9, 0.02, 0.2
length_m = 90.0

print("f (MHz)  alpha/100m @20C  alpha(90m)@20C  alpha(90m)@60C")
for f in (1, 10, 31.25, 62.5, 100):
    a100 = attenuation_model(f, k1, k2, k3)
    a_len = a100 * length_m / 100.0
    a_hot = temp_corrected(a_len, 60, 0.0030)
    print(f"{f:7.2f}  {a100:15.2f}  {a_len:14.2f}  {a_hot:14.2f}")
```

**Output**

```plaintext
f (MHz)  alpha/100m @20C  alpha(90m)@20C  alpha(90m)@60C
   1.00             2.12            1.91            2.14
  10.00             2.27            2.04            2.29
  31.25             4.04            3.63            4.07
  62.50             6.50            5.85            6.55
 100.00            11.10            9.99           11.19
```

The coefficients above are illustrative only and are not taken from any standard. Real limits come from the applicable standard and the manufacturer's datasheet.

#### Impact on Industrial Networks

- Long drop cables to remote I/O in a plant often approach the 100 m channel limit, so attenuation margin is small.
- High ambient temperatures in cabinets or near furnaces raise attenuation, so the effective maximum length may be shorter than 100 m.
- Stranded flexible cables for moving machinery (drag chains, robots) have higher attenuation than solid cable, so a de-rated length applies in many installations. Industrial standards and manufacturers publish the derating, and 100BASE-TX PROFINET installations commonly quote a shorter maximum length for flexible cable (confirm in the specific cable and standard).

---

### Near-End Crosstalk (NEXT)

#### Definition

NEXT measures the signal coupled from a disturbing pair at one end of the cable into an adjacent pair measured at the **same end**:

$$\text{NEXT}_{dB}=20\log_{10}\left(\frac{V_{disturber}}{V_{coupled}}\right)$$

A higher NEXT value in dB means less coupling, and therefore better performance. Because the disturbing transmitter is strongest at the near end, and the victim receiver is least able to tolerate noise where the incoming signal is weakest, NEXT is often the dominant noise source on 10/100BASE-T and 1000BASE-T links.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Definition of NEXT and FEXT between two pairs in a link">
<title>NEXT and FEXT Measurement Geometry (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">NEXT and FEXT Measurement Geometry (svg_diagram)</text>

<rect x="40" y="70" width="110" height="170" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="95" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Near end</text>
<rect x="610" y="70" width="110" height="170" fill="#d9f2d9" stroke="#2e6b2e" stroke-width="2" />
<text x="665" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Far end</text>

<line x1="150" y1="120" x2="610" y2="120" stroke="#1f4e79" stroke-width="3" />
<text x="380" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pair A: disturbing pair (transmitter at near end)</text>

<line x1="150" y1="190" x2="610" y2="190" stroke="#8a5a00" stroke-width="3" />
<text x="380" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pair B: victim pair</text>

<text x="95" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">TX A</text>
<text x="95" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Measure B</text>
<text x="665" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Measure B</text>

<line x1="175" y1="128" x2="175" y2="182" stroke="#b00020" stroke-width="2" marker-end="url(#arrowRed)" />
<text x="215" y="160" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#b00020">NEXT</text>
<line x1="570" y1="128" x2="570" y2="182" stroke="#b00020" stroke-width="2" marker-end="url(#arrowRed)" />
<text x="520" y="160" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#b00020">FEXT</text>

<line x1="200" y1="270" x2="560" y2="270" stroke="#111111" stroke-width="2" marker-end="url(#arrow)" />
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Direction of disturbing signal</text>
<text x="380" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Schematic only. Coupling occurs distributed along the whole length of the pair.</text>
</svg>

#### Pair Combinations and Limits

A four-pair cable has six pair-to-pair combinations (1-2, 1-3, 1-4, 2-3, 2-4, 3-4). NEXT is measured for all combinations and at both ends of the link, giving twelve measurements. Standards define the limit as the **worst-case pair** across the frequency range.

Limits in the standards take the general form of a logarithmic function of frequency (the higher the frequency, the less NEXT margin remains). The exact formula depends on the category, link type (channel or permanent link), and edition of the standard. **Look up the formula in the applicable standard instead of relying on remembered values.**

#### Power Sum NEXT (PSNEXT)

On links that use all four pairs simultaneously (1000BASE-T, 10GBASE-T), each pair is disturbed by the three other pairs at once. The combined crosstalk is described by power-sum NEXT:

$$\text{PSNEXT}_i=-10\log_{10}\left(\sum_{j\ne i}10^{-\text{NEXT}_{ij}/10}\right)$$

PSNEXT is always lower (worse) than the worst individual NEXT value for that pair. For three equal disturbers, it is about 4.8 dB lower than a single pair's NEXT.

**Example**

```python
import math

def psnext(next_values_db):
    total = sum(10 ** (-n / 10.0) for n in next_values_db)
    return -10.0 * math.log10(total)

# NEXT from three disturbing pairs into one victim pair at one frequency
next_db = [48.0, 50.0, 52.0]
print(f"Individual NEXT : {next_db} dB")
print(f"PSNEXT          : {psnext(next_db):.2f} dB")

# Three equal disturbers
equal = [50.0, 50.0, 50.0]
print(f"Equal NEXT 50 dB, PSNEXT : {psnext(equal):.2f} dB")
print(f"Degradation vs single    : {50.0 - psnext(equal):.2f} dB")
```

**Output**

```plaintext
Individual NEXT : [48.0, 50.0, 52.0] dB
PSNEXT          : 44.50 dB
Equal NEXT 50 dB, PSNEXT : 45.23 dB
Degradation vs single    : 4.77 dB
```

#### NEXT Mitigation Mechanisms

- **Twist rate variation:** each pair has a different twist length so that the electromagnetic coupling between pairs does not accumulate coherently.
- **Pair separators (cross-filler or spline):** a physical barrier that increases the distance between pairs, common in Cat6 and above.
- **Pair shielding (foil):** individual foil around each pair, used in Cat7 and in some industrial constructions.
- **Connector design:** compensation networks in the jack and plug introduce deliberate opposite-polarity coupling to cancel the unavoidable coupling in the plug.
- **Termination practice:** keeping the twist as close to the termination point as possible. Untwisting more than the permitted amount (commonly about 13 mm for Cat5e and less for higher categories, confirm in the connector instructions) greatly increases NEXT.

---

### Far-End Crosstalk (FEXT, ELFEXT, ACR-F)

#### Definition

FEXT is the coupled signal measured at the **far end** of the victim pair, when the disturbing pair is transmitting from the near end. Because the coupled signal travels along with the disturbing signal and both are attenuated by the cable, the raw FEXT value is not a good measure on its own. It is normalized to give the equal-level quantity:

$$\text{ELFEXT}_{dB}=\text{FEXT}_{dB}-\text{IL}_{dB}$$

In newer standards the same quantity is named **ACR-F** (attenuation to crosstalk ratio, far end). Its power-sum form is PS ACR-F:

$$\text{PS ACR-F}_i=-10\log_{10}\left(\sum_{j\ne i}10^{-\text{ACR-F}_{ij}/10}\right)$$

Both ELFEXT and ACR-F compare the crosstalk to the attenuated useful signal, so they directly express a signal-to-crosstalk ratio at the receiver.

#### Why FEXT Is Normally Smaller Than NEXT

Near-end crosstalk is not attenuated by the cable, but far-end crosstalk has to traverse the full cable length and is reduced by the attenuation. At low frequencies and long cables, the FEXT component at the far end can be very small. It becomes significant at high frequencies and on full-duplex four-pair systems (1000BASE-T, 10GBASE-T) where all pairs transmit in both directions at once.

#### Attenuation to Crosstalk Ratio (ACR-N)

ACR-N (earlier simply called ACR) is the difference between NEXT and attenuation on the same pair:

$$\text{ACR-N}_{dB}=\text{NEXT}_{dB}-\text{IL}_{dB}$$

ACR-N expresses the signal-to-noise ratio contributed by NEXT, and its power-sum version (PS ACR-N) is used for four-pair links.

**Example**

```python
def acr_n(next_db, il_db):
    return next_db - il_db

def acr_f(fext_db, il_db):
    return fext_db - il_db

# Illustrative values at 100 MHz for a short channel (not from a standard)
il_db = 20.0
next_db = 35.0
fext_db = 38.0

print(f"ACR-N at 100 MHz : {acr_n(next_db, il_db):.1f} dB")
print(f"ACR-F at 100 MHz : {acr_f(fext_db, il_db):.1f} dB")
```

**Output**

```plaintext
ACR-N at 100 MHz : 15.0 dB
ACR-F at 100 MHz : 18.0 dB
```

The numbers above are illustrative and are not taken from a standard or a measurement.

#### Alien Crosstalk

Alien crosstalk is coupling between **different cables** in a bundle or tray, rather than between pairs of the same cable. It is a concern for 10GBASE-T and for tightly bundled cabling. It cannot be reduced by compensation inside a single cable and is mitigated through cable construction (larger diameter, shielding, F/UTP or U/FTP) and through installation practice (spacing, avoiding long parallel runs in tight bundles). Measurements use PS ANEXT and PS AACR-F averaged across disturbers.

---

### Return Loss

#### Definition

Return loss measures how much of the transmitted power is reflected back toward the source because of impedance mismatch. For incident power $P_i$ and reflected power $P_r$:

$$\text{RL}_{dB}=10\log_{10}\left(\frac{P_i}{P_r}\right)=-20\log_{10}\left|\Gamma\right|$$

where $\Gamma$ is the reflection coefficient. A higher return loss in dB means less reflection and a better match.

The reflection coefficient relates the load impedance $Z_L$ to the characteristic impedance $Z_0$:

$$\Gamma=\frac{Z_L-Z_0}{Z_L+Z_0}$$

For balanced twisted-pair Ethernet cabling, the nominal characteristic impedance is 100 Ω (differential). Industrial cable types designed for PROFINET are also specified at 100 Ω.

**Example**

```python
import math

def gamma(z_load, z0=100.0):
    return abs((z_load - z0) / (z_load + z0))

def return_loss_db(z_load, z0=100.0):
    g = gamma(z_load, z0)
    return float("inf") if g == 0 else -20.0 * math.log10(g)

def vswr(z_load, z0=100.0):
    g = gamma(z_load, z0)
    return (1 + g) / (1 - g)

print("Z_load (ohm)  |Gamma|   RL (dB)   VSWR")
for z in (100, 95, 90, 85, 80, 70):
    g = gamma(z)
    rl = return_loss_db(z)
    rl_txt = "  inf" if math.isinf(rl) else f"{rl:6.1f}"
    print(f"{z:12d}  {g:6.4f}  {rl_txt}   {vswr(z):5.2f}")
```

**Output**

```plaintext
Z_load (ohm)  |Gamma|   RL (dB)   VSWR
         100  0.0000    inf    1.00
          95  0.0256    31.8    1.05
          90  0.0526    25.6    1.11
          85  0.0811    21.8    1.18
          80  0.1111    19.1    1.25
          70  0.1765    15.1    1.43
```

A cable or connector impedance only 15 % below nominal (85 Ω) already reduces return loss to about 22 dB.

#### Sources of Reflections

| Source | Mechanism |
| --- | --- |
| Cable manufacturing variation | Variation in conductor spacing, insulation thickness, and twist produces a distributed impedance variation (structural return loss, SRL) |
| Connector pairs | Mismatched impedance in the plug and jack contact geometry |
| Poor termination | Excess untwist, kinks, tight bends |
| Cable damage | Crushing, kinking, stapling, or tight cable ties |
| Mixed cable types | Joining 100 Ω cable with cable of a different impedance (for example 120 Ω, or an unspecified patch cord) |
| Terminations at the end devices | Poorly matched transformer or magnetics at the port |

#### Impact on Communication

- **Echo:** in full-duplex systems that transmit and receive simultaneously on the same pair (1000BASE-T, 10GBASE-T), reflected signals appear as echo at the local receiver. The PHY uses an echo canceller to remove the expected portion, and a poor return loss exceeds the canceller's ability.
- **Intersymbol interference:** multiple reflections smear the pulse shape.
- **Power loss:** reflected energy is not delivered to the receiver.

The fraction of power lost is:

$$\frac{P_r}{P_i}=10^{-\text{RL}/10}$$

For RL = 20 dB, one percent of the power is reflected. For RL = 10 dB, ten percent is reflected.

#### Return Loss and Frequency

Return loss limits are specified as a function of frequency. As frequency increases, the permitted return loss decreases (a lower dB value is allowed at high frequency because the wavelength becomes comparable to connector dimensions). Verify the formula and limit in the standard that applies.

---

### Propagation Delay and Delay Skew

#### Propagation Delay

Propagation delay is the time a signal takes to travel from one end of a pair to the other. It depends on the velocity of propagation, expressed as the **nominal velocity of propagation (NVP)**, a fraction of the speed of light $c$:

$$t_p=\frac{L}{v},\qquad v=\text{NVP}\times c$$

With $c = 3\times10^{8}\ \text{m/s}$ and NVP of roughly 0.64 to 0.72 for common twisted-pair insulations, the delay per metre is of the order of 4.6 to 5.2 ns. A 100 m run therefore has a propagation delay of around 460 to 520 ns before connectors are included. The standards limit the channel to an upper value (the commonly quoted channel limit is 555 ns at 10 MHz for Cat5e and higher, and permanent-link limits are lower; confirm with the specific standard).

Note that propagation delay is slightly frequency-dependent. Standards quote a maximum value at a specific frequency or give a formula over the frequency range.

#### Delay Skew

Different pairs in a cable have different twist rates and therefore slightly different physical lengths, giving different propagation delays. **Delay skew** is the difference between the longest and shortest delay among the pairs:

$$\Delta t_{skew}=t_{p,max}-t_{p,min}$$

Skew matters on systems that send a single data stream across multiple pairs in parallel (1000BASE-T and 10GBASE-T). The PHY receiver realigns the pairs, but only up to a limited skew. The commonly cited channel limit for delay skew is 50 ns (and the permanent link limit is smaller, for example 44 ns). Confirm in the applicable standard.

**Example**

```python
C = 299_792_458.0  # m/s

def prop_delay_ns(length_m, nvp):
    return length_m / (nvp * C) * 1e9

# Pair lengths differ slightly because of different twist rates
nvp = 0.68
physical_length_m = 90.0
pair_length_factor = {
    "pair 1": 1.012,
    "pair 2": 1.020,
    "pair 3": 1.026,
    "pair 4": 1.034,
}

delays = {}
for name, factor in pair_length_factor.items():
    delays[name] = prop_delay_ns(physical_length_m * factor, nvp)

for name, d in delays.items():
    print(f"{name}: {d:7.2f} ns")

skew = max(delays.values()) - min(delays.values())
print(f"Delay skew : {skew:.2f} ns")
print(f"Delay of straight 90 m at NVP {nvp}: {prop_delay_ns(90.0, nvp):.2f} ns")
```

**Output**

```plaintext
pair 1:  447.31 ns
pair 2:  450.23 ns
pair 3:  452.42 ns
pair 4:  456.28 ns
Delay skew : 8.97 ns
Delay of straight 90 m at NVP 0.68: 441.94 ns
```

The pair length factors and NVP are illustrative.

#### Propagation Delay and Industrial Real-Time Protocols

For motion control, real-time Ethernet systems (PROFINET IRT, EtherCAT, SERCOS III, POWERLINK) include the cable propagation delay in their timing budget:

- **Synchronization:** protocols that use hardware timestamping (IEEE 1588 PTP and related profiles such as IEEE 802.1AS) measure the link delay and compensate for it. The accuracy depends on **delay symmetry** between the two directions of the link. Asymmetry is typically small on copper, but any difference between the transmit and receive pair delays appears directly as a time-offset error of half the asymmetry.
- **Daisy-chain topologies:** with EtherCAT and PROFINET line topologies, each hop adds cable delay plus device (PHY and forwarding) delay, so the cumulative latency over a long line must be included in the cycle-time calculation.
- **Collision domain (legacy half-duplex):** in half-duplex 10/100 Mbit/s Ethernet, the round-trip propagation delay limits network diameter. This is now rare in industrial installations because switched full-duplex links are standard.

**Example**

```python
C = 299_792_458.0

def link_delay_ns(length_m, nvp=0.65):
    return length_m / (nvp * C) * 1e9

# EtherCAT-style line of 40 devices with 20 m between devices
n_links = 39
length_each = 20.0
phy_delay_ns = 400.0  # example per-device forwarding/PHY delay, device dependent

cable_ns = n_links * link_delay_ns(length_each)
device_ns = n_links * phy_delay_ns
one_way_us = (cable_ns + device_ns) / 1000.0

print(f"Per-link cable delay   : {link_delay_ns(length_each):.1f} ns")
print(f"Total cable delay      : {cable_ns/1000.0:.2f} us")
print(f"Total device delay     : {device_ns/1000.0:.2f} us")
print(f"One-way line latency   : {one_way_us:.2f} us")
print(f"Round trip (approx)    : {2*one_way_us:.2f} us")
```

**Output**

```plaintext
Per-link cable delay   : 102.6 ns
Total cable delay      : 4.00 us
Total device delay     : 15.60 us
One-way line latency   : 19.60 us
Round trip (approx)    : 39.20 us
```

The 400 ns device delay is an assumed placeholder. Actual per-device delays are given by each device's data sheet.

---

### Relationships Between the Parameters

```mermaid
flowchart TD
    A["Transmitted signal"] --> B["Attenuation reduces signal level"]
    A --> C["NEXT couples noise at near end"]
    A --> D["FEXT couples noise at far end"]
    A --> E["Impedance mismatch reflects signal"]
    B --> F["Received signal level"]
    C --> G["Noise at receiver"]
    D --> G
    E --> H["Echo and ISI"]
    H --> G
    F --> I["SNR at receiver"]
    G --> I
    J["Propagation delay and skew"] --> K["Pair alignment and timing budget"]
    I --> L["Bit error rate"]
    K --> L
```

The signal-to-noise ratio at the receiver can be approximated by treating the noise contributions as independent and adding their powers:

$$\text{SNR}_{dB}\approx P_{rx}-10\log_{10}\left(N_{NEXT}+N_{FEXT}+N_{echo}+N_{alien}+N_{ext}\right)$$

where each $N$ term is a linear noise power. In practice, vendors specify performance as a margin over the standards limits and rely on PHY design (equalization, echo and crosstalk cancellation) to operate within the available SNR.

**Key Points**

- Attenuation reduces the signal. NEXT, FEXT, and reflections add noise. Both effects reduce the SNR.
- Higher-speed PHYs (1000BASE-T, 10GBASE-T) use crosstalk and echo cancellation to tolerate more coupling, but they cannot cancel alien crosstalk or very high reflection, so cabling margins are still required.
- Industrial 100 Mbit/s protocols commonly use only two pairs, so only the relevant pair combinations matter for operation. The parameters are still verified across the full link by the certification tester for forward-compatibility.

---

### Parameter Summary Table

| Parameter | Symbol or name | Quantity measured | Good direction | Dominant dependence | Typical test frequency range |
| --- | --- | --- | --- | --- | --- |
| Attenuation | IL | Signal loss along the pair | Lower | Length, frequency, temperature, conductor | 1 MHz up to the category maximum |
| NEXT | NEXT, PSNEXT | Coupling at the same end as the disturber | Higher | Twist, separator, connector compensation, termination | 1 MHz up to the category maximum |
| FEXT | ELFEXT, ACR-F, PS ACR-F | Coupling at the opposite end, normalized by attenuation | Higher | Length, twist, shielding | 1 MHz up to the category maximum |
| Return loss | RL | Reflection from impedance mismatch | Higher | Impedance uniformity, connectors, termination | 1 MHz up to the category maximum |
| Propagation delay | $t_p$ | Transit time | Lower (within limit) | Length, NVP | Specified at a reference frequency |
| Delay skew | $\Delta t_{skew}$ | Difference of delay between pairs | Lower | Twist rate variation, pair length | Specified over the link |
| ACR-N | ACR-N | NEXT minus attenuation | Higher | Combined effect | 1 MHz up to the category maximum |

---

### Category and Standard Overview

| Category | Maximum characterized frequency | Typical Ethernet use | Notes |
| --- | --- | --- | --- |
| Cat5e | 100 MHz | 100BASE-TX, 1000BASE-T | Common for PROFINET and EtherNet/IP cabling |
| Cat6 | 250 MHz | 1000BASE-T, limited 10GBASE-T over short distances | Better NEXT and return loss margin |
| Cat6A | 500 MHz | 10GBASE-T to 100 m | Alien crosstalk is specified and often controlled with shielding |
| Cat7 / Class F | 600 MHz | Shielded, 10GBASE-T and higher | Uses individually shielded pairs (S/FTP) |
| Cat7A / Class FA | 1000 MHz | Shielded, high-frequency applications | Defined in ISO/IEC 11801 |
| Cat8 | 2000 MHz | 25GBASE-T and 40GBASE-T over short channels (30 m) | Data center focus |

The category names above follow ISO/IEC and TIA naming, which differ slightly (for example Class E versus Cat6 in ISO/IEC terms). Industrial installations also reference IEC 61918 and IEC 61784-5 installation profiles, which add environmental and mechanical requirements to the transmission-parameter requirements.

---

### Measurement and Certification

#### Test Configurations

| Configuration | Includes | Used for |
| --- | --- | --- |
| Permanent link | Horizontal cable and the connectors at each end | Acceptance testing of installed cabling |
| Channel | Permanent link plus the patch cords at both ends | End-to-end verification, including patch cords |
| Cable-only test | Cable on a reel | Manufacturing and incoming inspection |

#### Test Accuracy Levels

Field testers are classified by accuracy level in IEC 61935-1 and TIA-1152 (levels such as IIe, III, IIIe, IV, V and VI). A higher accuracy level is required for higher categories, because the measurement uncertainty must be small compared with the limits. For Cat6A and above, the tester should meet the accuracy level specified by the standard in use.

#### Measurement Workflow

```mermaid
flowchart LR
    A["Select standard and test limit"] --> B["Set reference and calibrate"]
    B --> C["Choose permanent link or channel adapters"]
    C --> D["Run automatic test"]
    D --> E{"Pass?"}
    E -- "Yes" --> F["Save and export report"]
    E -- "No" --> G["Inspect plot, locate fault"]
    G --> H["Re-terminate or replace component"]
    H --> D
```

#### Locating Faults

Modern testers display fault location using time-domain or frequency-domain analysis:

- **TDR (time-domain reflectometry):** sends a pulse and measures the reflections to locate impedance discontinuities and cable length. The distance to a fault is found from the round-trip time:

$$d=\frac{v\,t_{rt}}{2}=\frac{\text{NVP}\cdot c\cdot t_{rt}}{2}$$

- **HDTDR and HDTDX (high-definition TDR and TDX):** frequency-domain-derived analysis used to locate return loss and crosstalk sources, such as a poorly terminated connector or a crushed cable.

**Example**

```python
C = 299_792_458.0

def fault_distance_m(round_trip_ns, nvp):
    return (nvp * C * round_trip_ns * 1e-9) / 2.0

for rt_ns in (100.0, 300.0, 600.0):
    print(f"Round trip {rt_ns:6.1f} ns -> fault at {fault_distance_m(rt_ns, 0.68):6.2f} m")
```

**Output**

```plaintext
Round trip  100.0 ns -> fault at   10.19 m
Round trip  300.0 ns -> fault at   30.58 m
Round trip  600.0 ns -> fault at   61.17 m
```

The NVP setting on the tester must match the cable under test. An incorrect NVP produces a proportional error in the length and fault distance.

---

### Installation Practices That Protect These Parameters

| Practice | Parameter protected | Reason |
| --- | --- | --- |
| Maintain the minimum bend radius (commonly four times the cable diameter for UTP in installation, and larger for shielded and industrial cables, confirm in the datasheet) | Return loss, NEXT | Kinks and tight bends deform the pair geometry |
| Do not exceed the pulling tension (commonly 110 N for 4-pair UTP, confirm per cable) | Return loss, NEXT, attenuation | Stretching alters the pair spacing and twist |
| Keep cable ties and clamps snug but not compressing | Return loss, NEXT | Crushing changes the conductor spacing |
| Limit untwist at termination | NEXT, return loss | The twist cancels coupling. Untwisted lengths act as coupling antennas |
| Terminate with the correct pair order and the specified tool | NEXT, FEXT | Split pairs produce very poor crosstalk even though the wire map looks like a pass in some basic testers, which is why an advanced tester is used |
| Observe the channel length limit and the number of connections | Attenuation, return loss | Every connector adds loss and reflection |
| Use cable and components rated to the same category | All | A single low-grade component limits the channel |
| Bundle separation and avoiding long parallel runs | Alien crosstalk | Bundled cable couples to its neighbours |
| Protect shielded cable terminations (360° contact, correct grounding) | NEXT, alien crosstalk, EMC | Shield continuity maintains the shielding effectiveness |
| Keep cables away from high-temperature areas or use a derating | Attenuation | The cable loss rises with temperature |

---

### Common Faults and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Fails attenuation (insertion loss) at high frequency | Link too long, high temperature, stranded or thin conductor, poor connection | Shorten the link, reduce the number of connectors, use a lower-loss cable, check the temperature |
| Fails NEXT near a termination | Excess untwist, split pair, poor connector, damaged plug | Re-terminate with minimum untwist, check the pair order |
| Fails NEXT at all frequencies at the far end | Damaged cable, crushed bundle | Replace the section |
| Fails return loss at a single distance | Local impedance discontinuity (kink, staple, bend, bad connector) | Use the TDR or HDTDR plot to find the position and repair it |
| Fails return loss on the whole link | Mixed cable types, low-quality patch cords, marginal cable impedance | Replace the patch cords and check the impedance |
| Passes at 100 Mbit/s, fails or flaps at 1 Gbit/s | Marginal NEXT, return loss, or ELFEXT, or an open on one pair | Certify the cabling and repair the failing parameter |
| Delay skew failure | Mixed cable types, one pair of different length or construction | Use cable of one type, replace a mismatched patch cord |
| Alien crosstalk failure | Dense bundling, unshielded Cat6A, parallel runs | Increase spacing, move to F/UTP or U/FTP, and re-route |
| Intermittent errors under flexing | Conductor or shield fatigue in flexible cable | Use cable rated for continuous flexing, check the drag-chain radius |
| Tester shows wrong length | NVP setting incorrect | Set the NVP from the cable datasheet or calibrate on a known length |

---

### Design Margin and Practical Guidance

- **Use the standard's pass/fail limit as the minimum.** A passing result with a margin of several dB across the parameters provides tolerance for aging, temperature, and future re-termination.
- **Consider the worst parameter, not the average.** The link is limited by the worst margin value (for example the worst NEXT or return loss) across all pairs and frequencies.
- **Choose cable construction for the environment.** In electrically noisy plants, shielded cable (F/UTP, S/FTP) improves immunity and alien crosstalk and relies on correct shield bonding.
- **Plan for temperature.** Attenuation increases with temperature, and installations near heat sources may require a shorter channel or a cable with better thermal performance.
- **Keep the number of connection points small.** Each pair of connectors adds attenuation, return loss, and crosstalk contributions, and consolidation points and extra patch panels use up the margin.
- **Retain test records.** Stored certification reports (with plots) allow later comparison when troubleshooting an intermittent fault.
- **Verify protocol-specific rules.** PROFINET, EtherNet/IP, and EtherCAT publish installation guidelines that set cable types, maximum lengths, and the number of connectors for their Conformance Classes, and they can be stricter than the general standards.

**Conclusion**

Attenuation, NEXT, FEXT, return loss, and propagation delay jointly describe how a copper industrial Ethernet channel degrades a signal. Attenuation lowers the useful signal, NEXT and FEXT (normalized as ACR-N and ACR-F) add coupled noise, return loss measures reflections that create echo and distortion, and propagation delay and skew influence pair alignment and timing in real-time protocols. All of these depend on frequency, length, temperature, cable construction, and connector quality, and the limits that apply depend on the cabling category, the test configuration, and the standard edition. Reliable operation comes from selecting cable and components of the correct grade, protecting the twist and geometry at terminations, observing length and temperature limits, and certifying the installation with an appropriately accurate tester.

---

**Related Topics**

- Cable categories and classes (Cat5e, Cat6, Cat6A, Cat7, Cat8) and ISO/IEC 11801 versus TIA-568 naming
- Alien crosstalk (PS ANEXT, PS AACR-F) and shielding constructions (F/UTP, S/FTP)
- Characteristic impedance, structural return loss, and transmission line theory
- Skin effect, dielectric loss, and cable attenuation modeling
- Industrial Ethernet cable types (PROFINET Type A, B, and C, drag-chain and fixed installation)
- Copper cable testing, certification accuracy levels, and TDR and HDTDR analysis
- Common-mode rejection, TCL, TCTL, and balance of twisted pairs
- Grounding, shielding, and EMC for industrial cabling
- Precision time protocols (IEEE 1588 and IEEE 802.1AS) and link delay asymmetry
- Bit error rate, signal-to-noise ratio, and PHY equalization and cancellation