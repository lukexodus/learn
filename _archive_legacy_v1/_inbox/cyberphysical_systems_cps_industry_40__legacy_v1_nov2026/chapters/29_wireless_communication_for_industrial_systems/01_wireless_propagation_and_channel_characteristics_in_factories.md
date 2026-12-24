## Wireless Propagation and Channel Characteristics in Factories


### Introduction and Scope

Industrial wireless links serve closed-loop control, condition monitoring, mobile robotics, and augmented-reality assistance in Cyber-Physical Systems (CPS) and Industry 4.0 deployments. Their performance is bounded by the **radio channel**, the physical medium that transforms a transmitted signal through attenuation, delay, distortion, and interference before it reaches the receiver.

Factory floors are among the harshest indoor radio environments. They combine large metallic reflectors, dense clutter, moving scatterers (AGVs, forklifts, cranes, people), and strong electromagnetic interference (EMI). Typical targets are:

- **Reliability:** often $10^{-5}$ to $10^{-9}$ packet error probability, depending on the application class.
- **Latency:** often 1 to 10 ms end to end, with sub-millisecond cycle times for some motion-control cases.

3GPP TS 22.104 documents such service requirements; check the current release for exact figures.

**Key Points**

- The channel is described at two scales: **large-scale** (path loss, shadowing) and **small-scale** (multipath fading, delay spread, Doppler).
- Factories are rich in multipath and non-stationary, since scatterers move and blockage appears and disappears.
- Reliability is dominated by the **tail** of the fading distribution, not the mean. Planning for average SNR is insufficient.
- Mitigation (diversity, frequency hopping, redundancy, placement) must be matched to measured or modeled channel parameters.

```mermaid
flowchart TD
    A["Factory environment: metal machinery, layout, moving objects"] --> B["Propagation mechanisms: reflection, diffraction, scattering, penetration"]
    B --> C["Large-scale effects: path loss and shadowing"]
    B --> D["Small-scale effects: multipath fading, delay spread, Doppler"]
    E["Interference and impulsive noise"] --> F
    C --> F["Link budget and SINR distribution"]
    D --> F
    F --> G["Design decisions: band, bandwidth, diversity, hopping, antenna placement"]
    G --> H["Reliability and latency targets"]
```

### Factory Environment as a Radio Channel

| Feature | Radio consequence |
| --- | --- |
| Metal machinery, racks, steel walls | Strong specular reflections, rich multipath, deep shadowing behind obstacles |
| High ceilings with trusses and ducts | Ceiling and overhead-equipment reflections and scattering; long-range guided propagation in aisles |
| Dense clutter (conveyors, pallets, cabinets) | Frequent LOS blockage, high path loss exponent in NLOS |
| Moving objects (AGVs, forklifts, cranes, people) | Time-varying shadowing, Doppler spread even with static endpoints, non-stationary statistics |
| Motors, drives, welders, switching supplies | Broadband and impulsive noise, harmonics |
| Shared ISM bands (Wi-Fi, Bluetooth, IEEE 802.15.4) | Co-channel and adjacent-channel interference |

### Propagation Mechanisms

Four mechanisms shape a factory link:

- **Reflection:** specular reflection from large smooth surfaces such as metal panels, floors, and ceilings. Metal reflects nearly all incident power.
- **Diffraction:** bending around edges (machine corners, pillars). It is the main path into shadowed regions at sub-6 GHz, and weaker at higher frequencies.
- **Scattering:** diffuse redirection by rough or small objects (cable trays, grilles, small equipment).
- **Transmission (penetration):** passing through walls and equipment, with material-dependent loss.

A fifth effect, **waveguiding**, occurs in long corridors and between parallel metallic surfaces. Paths add coherently and can give an effective path loss exponent below 2.

#### Free-Space Path Loss

The Friis equation gives the received power for an unobstructed link:

$$P_r = P_t G_t G_r \left(\frac{\lambda}{4\pi d}\right)^2$$

In logarithmic form, with $d$ in meters and $f$ in Hz:

$$PL_{FS}(d) = 20\log_{10}(d) + 20\log_{10}(f) - 147.55 \ \text{dB}$$

**Example**

At 2.4 GHz and $d = 10$ m, $PL_{FS} = 20 + 187.60 - 147.55 \approx 60.05$ dB. At 28 GHz and the same distance it is about 81.4 dB, a 21.3 dB penalty from $20\log_{10}(28/2.4)$ alone.

#### Knife-Edge Diffraction and Fresnel Zones

The first Fresnel zone radius at a point between transmitter and receiver, with distances $d_1$ and $d_2$ to the endpoints, is:

$$r_1 = \sqrt{\frac{\lambda d_1 d_2}{d_1 + d_2}}$$

Obstructions inside roughly 60% of $r_1$ noticeably degrade a link. For a single edge protruding a height $h$ above the line of sight, the Fresnel-Kirchhoff parameter is:

$$\nu = h\sqrt{\frac{2(d_1+d_2)}{\lambda d_1 d_2}}$$

The ITU-R P.526 approximation for the diffraction loss, valid for $\nu > -0.78$, is:

$$J(\nu) \approx 6.9 + 20\log_{10}\left(\sqrt{(\nu-0.1)^2+1}+\nu-0.1\right) \ \text{dB}$$

**Example**

A machine edge protrudes $h = 1$ m above the direct path, with $d_1 = d_2 = 10$ m.

- At 2.4 GHz ($\lambda = 0.125$ m): $r_1 \approx 0.79$ m, $\nu \approx 1.79$, $J \approx 18.2$ dB.
- At 28 GHz ($\lambda \approx 0.0107$ m): $\nu \approx 6.11$, $J \approx 28.6$ dB.

The same obstruction costs about 10 dB more at the higher frequency, which is why mmWave links are much more sensitive to blockage.

#### Material Penetration Loss

| Obstacle | Typical loss at 2.4 to 5 GHz |
| --- | --- |
| Plasterboard partition | 2 to 5 dB |
| Wooden door | 3 to 6 dB |
| Standard glass window | 2 to 6 dB |
| Brick wall | 5 to 10 dB |
| Concrete wall (about 20 cm) | 10 to 25 dB |
| Metal sheet, steel door, machine housing | 20 to 30+ dB |
| Human body | 3 to 6 dB |

[Unverified] These are order-of-magnitude values compiled from commonly reported measurement ranges. Actual loss depends strongly on thickness, composition, reinforcement, moisture, and frequency, and generally rises with frequency. At mmWave, body blockage commonly reaches tens of dB.

(svg_diagram) below illustrates how several of these mechanisms coexist in one link.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Factory Multipath Propagation Geometry (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Factory Multipath Propagation Geometry (svg_diagram)</text>
<g transform="translate(0,30)" font-family="sans-serif" font-size="11">
<line x1="20" y1="20" x2="620" y2="20" stroke="#555555" stroke-width="3" />
<text x="600" y="12" text-anchor="end" fill="#333333">Metal roof and ceiling</text>
<line x1="20" y1="260" x2="620" y2="260" stroke="#555555" stroke-width="3" />
<text x="30" y="276" fill="#333333">Concrete floor</text>
<line x1="60" y1="20" x2="60" y2="44" stroke="#555555" stroke-width="2" />
<circle cx="60" cy="50" r="6" fill="#1f4e9c" />
<text x="60" y="72" text-anchor="middle" fill="#1f4e9c">AP (Tx)</text>
<rect x="280" y="110" width="30" height="150" fill="#9a9a9a" stroke="#444444" />
<text transform="translate(300,200) rotate(-90)" text-anchor="middle" fill="#ffffff">Metal machinery</text>
<rect x="400" y="60" width="60" height="20" fill="#b08850" stroke="#6b4e1f" />
<text x="430" y="54" text-anchor="middle" fill="#6b4e1f">Overhead crane</text>
<rect x="555" y="235" width="50" height="25" fill="#3a7d5a" stroke="#1d4a33" />
<text x="580" y="252" text-anchor="middle" fill="#ffffff">AGV</text>
<line x1="580" y1="235" x2="580" y2="225" stroke="#1d4a33" stroke-width="2" />
<circle cx="580" cy="225" r="4" fill="#1d4a33" />
<text x="580" y="215" text-anchor="middle" fill="#1d4a33">Rx</text>
<line x1="60" y1="50" x2="580" y2="225" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" />
<polyline points="60,50 126,20 580,225" fill="none" stroke="#1f77b4" stroke-width="2" />
<polyline points="60,50 310,110 580,225" fill="none" stroke="#ff7f0e" stroke-width="2" />
<polyline points="60,50 430,70 580,225" fill="none" stroke="#2ca02c" stroke-width="2" />
<line x1="40" y1="294" x2="80" y2="294" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" />
<text x="90" y="298" fill="#333333">Direct path, obstructed by machinery (attenuated)</text>
<line x1="40" y1="312" x2="80" y2="312" stroke="#1f77b4" stroke-width="2" />
<text x="90" y="316" fill="#333333">Ceiling reflection</text>
<line x1="40" y1="330" x2="80" y2="330" stroke="#ff7f0e" stroke-width="2" />
<text x="90" y="334" fill="#333333">Diffraction over machine edge</text>
<line x1="40" y1="348" x2="80" y2="348" stroke="#2ca02c" stroke-width="2" />
<text x="90" y="352" fill="#333333">Scattering from overhead crane</text>
</g>
</svg>

### Large-Scale Channel Behavior

#### Log-Distance Path Loss with Shadowing

Large-scale loss at distance $d$ is commonly modeled relative to a reference distance $d_0$:

$$PL(d) = PL(d_0) + 10\,n\log_{10}\left(\frac{d}{d_0}\right) + X_\sigma$$

Here $n$ is the **path loss exponent** and $X_\sigma$ is a zero-mean Gaussian random variable in dB with standard deviation $\sigma$ (**log-normal shadowing**). Measurement campaigns generally report:

- $n \approx 1.6$ to $2.2$ for LOS conditions (values below 2 are attributed to waveguiding by reflective surfaces).
- $n \approx 2.5$ to $4$ or more for obstructed or dense-clutter NLOS conditions.
- $\sigma$ of roughly 3 to 8 dB, depending on clutter density.

These ranges are environment-specific. Treat them as starting points and calibrate with measurements.

#### 3GPP Indoor Factory (InF) Model

3GPP TR 38.901 defines Indoor Factory (InF) scenarios for 0.5 to 100 GHz. They are parameterized by clutter density and base-station height:

| Scenario | Clutter | Base-station height |
| --- | --- | --- |
| InF-SL | Sparse | Low (below clutter) |
| InF-DL | Dense | Low |
| InF-SH | Sparse | High (above clutter) |
| InF-DH | Dense | High |

With $d_{3D}$ in meters and $f_c$ in GHz, the LOS path loss is:

$$PL_{InF,LOS} = 31.84 + 21.50\log_{10}(d_{3D}) + 19.00\log_{10}(f_c), \quad \sigma = 4.3 \ \text{dB}$$

The NLOS path loss is $PL = \max(PL_{LOS}, PL')$, where $PL'$ depends on the scenario. For example, for InF-SL:

$$PL'_{InF-SL} = 33 + 25.5\log_{10}(d_{3D}) + 20\log_{10}(f_c), \quad \sigma = 5.7 \ \text{dB}$$

[Unverified] The coefficients above are recalled from TR 38.901 and are release-dependent. Verify them against the release in use before relying on them for planning.

For the low-base-station scenarios, the LOS probability depends on the clutter density $r$ and clutter size $d_{clutter}$:

$$P_{LOS}(d_{2D}) = \exp\left(-\frac{d_{2D}}{k_{subsce}}\right), \quad k_{subsce} = \frac{-d_{clutter}}{\ln(1-r)}$$

The high-base-station scenarios additionally scale $k_{subsce}$ with antenna and clutter heights.

**Example**

- **Dense clutter** ($r = 0.6$, $d_{clutter} = 2$ m): $k_{subsce} \approx 2.18$ m, so $P_{LOS}(10\ \text{m}) \approx 0.01$. The link is almost always NLOS.
- **Sparse clutter** ($r = 0.2$, $d_{clutter} = 10$ m): $k_{subsce} \approx 44.8$ m, so $P_{LOS}(20\ \text{m}) \approx 0.64$.

#### Worked Path Loss Example

An InF-SL link at 2.4 GHz with $d_{3D} = 40$ m:

- LOS: $31.84 + 21.5(1.602) + 19(0.380) \approx 73.5$ dB.
- NLOS candidate: $33 + 25.5(1.602) + 20(0.380) \approx 81.5$ dB.
- The model selects the maximum, so $PL \approx 81.5$ dB in the NLOS state.

### Small-Scale Channel Behavior

#### Multipath Channel Impulse Response

A time-varying multipath channel is represented as a sum of $L$ discrete paths:

$$h(t,\tau) = \sum_{k=1}^{L} a_k(t)\,e^{j\phi_k(t)}\,\delta(\tau-\tau_k(t))$$

Here $a_k$, $\phi_k$, and $\tau_k$ are the amplitude, phase, and delay of path $k$. Paths with similar delays combine constructively or destructively within one resolvable delay bin, producing **small-scale fading**.

#### Power Delay Profile and Delay Spread

The **power delay profile (PDP)** $P(\tau)$ is the average power as a function of excess delay. Its moments are:

$$\bar{\tau} = \frac{\sum_k P_k \tau_k}{\sum_k P_k}, \qquad \tau_{rms} = \sqrt{\frac{\sum_k P_k \tau_k^2}{\sum_k P_k} - \bar{\tau}^2}$$

The **RMS delay spread** $\tau_{rms}$ measures how far the channel energy is smeared in time and sets how frequency-selective the channel is. The **coherence bandwidth** $B_c$ is the frequency range over which the channel response stays strongly correlated. Common rules of thumb are:

$$B_c \approx \frac{1}{5\tau_{rms}} \ (\text{correlation} \geq 0.5), \qquad B_c \approx \frac{1}{50\tau_{rms}} \ (\text{correlation} \geq 0.9)$$

**Example**

The illustrative profile below has 7 taps:

| Delay (ns) | 0 | 40 | 90 | 150 | 230 | 320 | 430 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Relative power (dB) | 0 | -5 | -8 | -12 | -16 | -21 | -26 |
| Linear power | 1 | 0.316 | 0.158 | 0.0631 | 0.0251 | 0.00794 | 0.00251 |

- Total power: $\sum P_k \approx 1.573$.
- Mean excess delay: $\bar{\tau} \approx 45.72/1.573 \approx 29.1$ ns.
- Second moment: $\sum P_k\tau_k^2 / \sum P_k \approx 3695\ \text{ns}^2$.
- RMS delay spread: $\tau_{rms} = \sqrt{3695 - 29.1^2} \approx 53.4$ ns.
- Coherence bandwidth (0.5 correlation): $B_c \approx 1/(5 \times 53.4\ \text{ns}) \approx 3.7$ MHz.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Illustrative Power Delay Profile (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Illustrative Power Delay Profile (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="230" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="230" x2="560" y2="230" stroke="#333333" stroke-width="1.5" />
<line x1="56" y1="50" x2="60" y2="50" stroke="#333333" />
<text x="52" y="54" text-anchor="end">0</text>
<line x1="56" y1="110" x2="60" y2="110" stroke="#333333" />
<text x="52" y="114" text-anchor="end">-10</text>
<line x1="56" y1="170" x2="60" y2="170" stroke="#333333" />
<text x="52" y="174" text-anchor="end">-20</text>
<line x1="56" y1="230" x2="60" y2="230" stroke="#333333" />
<text x="52" y="234" text-anchor="end">-30</text>
<line x1="60" y1="230" x2="60" y2="234" stroke="#333333" />
<text x="60" y="246" text-anchor="middle">0</text>
<line x1="160" y1="230" x2="160" y2="234" stroke="#333333" />
<text x="160" y="246" text-anchor="middle">100</text>
<line x1="260" y1="230" x2="260" y2="234" stroke="#333333" />
<text x="260" y="246" text-anchor="middle">200</text>
<line x1="360" y1="230" x2="360" y2="234" stroke="#333333" />
<text x="360" y="246" text-anchor="middle">300</text>
<line x1="460" y1="230" x2="460" y2="234" stroke="#333333" />
<text x="460" y="246" text-anchor="middle">400</text>
<line x1="560" y1="230" x2="560" y2="234" stroke="#333333" />
<text x="560" y="246" text-anchor="middle">500</text>
<line x1="60" y1="230" x2="60" y2="50" stroke="#1f77b4" stroke-width="3" />
<line x1="100" y1="230" x2="100" y2="80" stroke="#1f77b4" stroke-width="3" />
<line x1="150" y1="230" x2="150" y2="98" stroke="#1f77b4" stroke-width="3" />
<line x1="210" y1="230" x2="210" y2="122" stroke="#1f77b4" stroke-width="3" />
<line x1="290" y1="230" x2="290" y2="146" stroke="#1f77b4" stroke-width="3" />
<line x1="380" y1="230" x2="380" y2="176" stroke="#1f77b4" stroke-width="3" />
<line x1="490" y1="230" x2="490" y2="206" stroke="#1f77b4" stroke-width="3" />
<line x1="89" y1="50" x2="89" y2="230" stroke="#d62728" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="95" y="62" fill="#d62728">mean excess delay</text>
<text x="310" y="264" text-anchor="middle">Excess delay (ns)</text>
<text transform="translate(16,140) rotate(-90)" text-anchor="middle">Relative power (dB)</text>
<text x="320" y="288" text-anchor="middle">Mean excess delay about 29 ns, RMS delay spread about 53 ns (illustrative profile, not measured)</text>
</g>
</svg>

#### Delay Spread in Factories

Reported RMS delay spreads in industrial halls span from tens of nanoseconds to a few hundred nanoseconds. Large, open, highly reflective halls sit at the upper end. Compact cells with dense clutter often sit lower because paths are strongly attenuated. [Inference] Values above roughly 500 ns are measurable in very large metal-clad halls but are uncommon in typical cells.

The 3GPP InF model gives the log-normal delay spread median in terms of the hall volume $V$ and total surface area $S$. The LOS and NLOS forms are:

$$\mu_{lgDS,LOS} = \log_{10}\left(26\frac{V}{S}+14\right) - 9.35, \qquad \mu_{lgDS,NLOS} = \log_{10}\left(30\frac{V}{S}+32\right) - 9.44$$

[Unverified] Coefficients are recalled from TR 38.901. Verify against the release in use.

**Example**

A hall of 100 m by 40 m by 10 m has $V = 40000\ \text{m}^3$ and $S = 10800\ \text{m}^2$, so $V/S \approx 3.70$. The LOS median is $10^{-7.31} \approx 49$ ns, and the NLOS median is $10^{-7.28} \approx 52$ ns.

#### Amplitude Statistics of Fading

- **Rayleigh:** no dominant path (NLOS). The envelope PDF is $f(r) = \frac{r}{\sigma^2}e^{-r^2/(2\sigma^2)}$.
- **Rician:** a dominant LOS component plus diffuse multipath. The **K-factor** $K = s^2/(2\sigma^2)$ is the ratio of dominant to diffuse power, where $s$ is the LOS amplitude and $\sigma^2$ the diffuse variance per quadrature component:

$$f(r) = \frac{r}{\sigma^2}\exp\left(-\frac{r^2+s^2}{2\sigma^2}\right)I_0\left(\frac{rs}{\sigma^2}\right)$$

- **Nakagami-$m$:** a flexible fit with $m = 1$ equal to Rayleigh and larger $m$ meaning milder fading.

Factory measurements often show K-factors that change rapidly with LOS and NLOS transitions. A single static distribution may therefore understate the fade tail.

#### Doppler Spread and Coherence Time

For relative speed $v$ and carrier frequency $f_c$, the maximum Doppler shift is $f_D = v f_c / c$. The coherence time is approximately $T_c \approx 0.423/f_D$.

**Example**

For an AGV at 2 m/s:

| Carrier | $f_D$ | $T_c$ |
| --- | --- | --- |
| 2.4 GHz | 16 Hz | about 26 ms |
| 3.5 GHz | 23.3 Hz | about 18 ms |
| 28 GHz | 186.7 Hz | about 2.3 ms |

Even with fixed endpoints, moving scatterers (robot arms, vehicles, people) create a small non-zero Doppler spread of a few Hz.

#### Fading Classification

| Condition | Meaning | Typical industrial case |
| --- | --- | --- |
| Flat fading | Signal bandwidth much smaller than $B_c$ | 2 MHz IEEE 802.15.4 channels with small delay spread |
| Frequency-selective fading | Signal bandwidth comparable to or larger than $B_c$ | 20 MHz and wider OFDM carriers in large halls |
| Slow fading | Symbol and packet time much smaller than $T_c$ | Static sensors |
| Fast fading | Packet time comparable to or larger than $T_c$ | mmWave links on moving AGVs |

### Time-Varying and Non-Stationary Behavior

Classical models assume a **wide-sense stationary uncorrelated scattering (WSSUS)** channel, meaning second-order statistics do not change with time and different delay bins are uncorrelated. Factories frequently violate this because shadowing and the LOS/NLOS state change as equipment moves. [Inference] Long-term statistics collected over several minutes may therefore hide short, severe fades that dominate error bursts.

#### Two-State Blockage Model

A **Gilbert-Elliott** style Markov chain captures LOS and NLOS blockage states with per-slot transition probabilities:

```mermaid
stateDiagram-v2
    [*] --> LOS
    LOS --> LOS: 1 - p
    LOS --> NLOS: p
    NLOS --> NLOS: 1 - q
    NLOS --> LOS: q
```

- The steady-state probability of NLOS is $\pi_{NLOS} = p/(p+q)$.
- The mean blockage duration is $1/q$ slots.
- Packet errors cluster during blockage, so independent-error assumptions underestimate burst loss.

#### Level Crossing Rate and Average Fade Duration

For Rayleigh fading, define $\rho = R/R_{rms}$, the threshold envelope normalized to the RMS envelope. The **level crossing rate** (LCR) and **average fade duration** (AFD) are:

$$LCR = \sqrt{2\pi}\,f_D\,\rho\,e^{-\rho^2}, \qquad AFD = \frac{e^{\rho^2}-1}{\rho\,f_D\sqrt{2\pi}}$$

**Example**

For $f_D = 16$ Hz and $\rho = 0.1$ (a fade 20 dB below RMS), $LCR \approx 3.97$ crossings per second and $AFD \approx 2.5$ ms. If the control cycle is 1 ms, a single fade can span multiple cycles. Retransmissions on the same frequency within the fade will then fail, which motivates diversity and channel hopping.

### Interference and Noise

| Source | Characteristic | Impact |
| --- | --- | --- |
| Wi-Fi, Bluetooth, IEEE 802.15.4 in shared ISM bands | Bursty, in-band | Collisions, SINR drops |
| Microwave ovens and ISM heating equipment | Strong, wideband around 2.45 GHz | Packet loss on 2.4 GHz channels |
| Arc welders, motors, variable-frequency drives, switching supplies | Impulsive, broadband | Burst errors |
| Neighboring private networks | Adjacent-channel and co-channel | Capacity loss |

Impulsive noise is often modeled by **Middleton Class A**, a Poisson mixture of Gaussians:

$$p(z) = e^{-A}\sum_{m=0}^{\infty}\frac{A^m}{m!}\frac{1}{\sqrt{2\pi\sigma_m^2}}\exp\left(-\frac{z^2}{2\sigma_m^2}\right), \qquad \sigma_m^2 = \sigma^2\frac{m/A+\Gamma}{1+\Gamma}$$

Here $A$ is the impulsive index (small $A$ means highly impulsive) and $\Gamma$ is the Gaussian-to-impulsive power ratio. Other common models are Bernoulli-Gaussian, Gaussian mixtures, and symmetric alpha-stable. The Gaussian noise floor assumption $N = -174\ \text{dBm/Hz} + 10\log_{10}(B) + NF$ underestimates the true floor in environments with strong impulsive sources.

### Frequency Band Considerations

| Band | Propagation traits | Typical use |
| --- | --- | --- |
| Sub-GHz (868/915 MHz) | Lower path loss, better diffraction, narrow bandwidth | Long-range low-rate sensing |
| 2.4 GHz ISM | Crowded, moderate penetration | Wi-Fi, Bluetooth, IEEE 802.15.4 (WirelessHART, ISA100.11a) |
| 5 GHz and 6 GHz (where permitted) | Higher loss and wider channels | Wi-Fi 5, 6, 6E, 7 |
| 3.3 to 4.2 GHz (for example n77/n78) | Good compromise of coverage and bandwidth | Private 5G |
| mmWave 24 to 52 GHz (FR2) | High loss, strong blockage, narrow beams | High-capacity local links, AR/VR |

Spectrum availability and licensing vary by country, so verify local regulation before planning.

### Link Budget, Fade Margin, and Diversity

#### Link Budget

$$P_r\ (\text{dBm}) = P_t + G_t + G_r - PL - L_{other}, \qquad SNR = P_r - (N_0 + 10\log_{10}B + NF)$$

#### Reliability and Fade Margin

For Rayleigh fading with average SNR $\bar{\gamma}$ and threshold $\gamma_{th}$:

$$P_{out} = 1 - e^{-\gamma_{th}/\bar{\gamma}} \approx \frac{\gamma_{th}}{\bar{\gamma}}$$

The approximation holds for small $\gamma_{th}/\bar{\gamma}$. Required margin grows by 10 dB per decade of reliability, so a single antenna branch needs a very large margin for high reliability. With $L$ independent Rayleigh branches combined by maximal ratio combining (MRC), $P_{out} \approx x^L/L!$ with $x = \gamma_{th}/\bar{\gamma}$. This steepens the slope dramatically.

| Target $P_{out}$ | $L=1$ | $L=2$ | $L=4$ |
| --- | --- | --- | --- |
| $10^{-3}$ | 30 dB | about 13.5 dB | about 6.5 dB |
| $10^{-5}$ | 50 dB | about 23.5 dB | about 9 dB |

Values follow from $x \approx (L!\,P_{out})^{1/L}$ and assume ideal independent branches. Correlation in real arrays reduces the benefit.

**Example**

Take the 40 m InF-SL NLOS link from before: 2.4 GHz, 20 MHz bandwidth, $P_t = 20$ dBm, 3 dBi antennas at both ends, $NF = 7$ dB.

- $P_r = 20 + 3 + 3 - 81.5 \approx -55.5$ dBm.
- Noise floor: $-174 + 73 + 7 = -94$ dBm, so nominal $SNR \approx 38.5$ dB.
- Subtract a shadowing margin of $2\sigma = 11.4$ dB, leaving $\bar{\gamma} \approx 27.1$ dB.
- With a decoding threshold $\gamma_{th} = 3$ dB, $P_{out} \approx 10^{-(27.1-3)/10} \approx 3.9\times10^{-3}$.

That is about 99.6% reliability with a single antenna and no diversity, far below industrial URLLC targets. Further diversity or lower-rate coding is required.

### Channel Modeling Approaches

| Approach | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Empirical (log-distance fits) | Regression on measurements | Simple, site-calibrated | Poor transfer to other sites |
| Deterministic (ray tracing, FDTD) | Solves geometry and material physics | Site-specific, spatially consistent | Needs accurate 3D and material data; compute-heavy |
| Stochastic tapped-delay-line | Random taps with a PDP and fading law | Fast link-level simulation | Limited spatial realism |
| Geometry-based stochastic (3GPP TR 38.901 clusters) | Clusters with angles and delays | Supports MIMO and beamforming, standardized InF | Parameter fidelity depends on release |
| Measurement-driven replay | Trace-based playback of recorded channels | Realistic dynamics | Expensive, site-specific |

Classic measurement literature includes Rappaport's UHF factory-building studies (IEEE Transactions on Antennas and Propagation, 1989) and later multi-band industrial indoor campaigns at 900, 2400, and 5200 MHz. Check the original papers for exact figures.

### Measurement and Characterization

#### Channel Sounding

- **Frequency-domain sounding:** a vector network analyzer (VNA) measures $H(f)$ over a swept band, and an inverse transform gives the impulse response.
- **Time-domain sounding:** a correlative sounder transmits a pseudo-noise sequence and correlates at the receiver to get the PDP.
- **MIMO sounders:** measure spatial structure for multi-antenna and beamforming studies.

The delay resolution and the maximum unambiguous delay are set by the measured bandwidth $B$ and frequency spacing $\Delta f$:

$$h(\tau) = \mathcal{F}^{-1}\{H(f)\}, \qquad \Delta\tau = \frac{1}{B}, \qquad \tau_{max} = \frac{1}{\Delta f}$$

For example, $B = 200$ MHz gives 5 ns resolution (about 1.5 m path difference).

#### Practical Procedure

1. Define measurement routes, covering LOS and NLOS cells, aisles, and AGV paths.
2. Record with the factory in normal operation, and also with it idle for a baseline.
3. Apply windowing, and discard taps below a threshold relative to the peak or noise floor, to avoid inflated delay spread.
4. Estimate path loss, shadowing, PDP, $\tau_{rms}$, K-factor, and temporal statistics.
5. Capture spectrum occupancy and impulsive noise with a spectrum analyzer over long durations.
6. Validate by comparing predicted and measured packet error rates on the target radio.

Common field metrics are RSSI, RSRP, SINR, packet error rate, and channel state information (CSI) from the radio itself. Site-survey tools provide quick coverage heatmaps but do not replace sounding for delay and Doppler properties.

### Simulating a Factory Channel in Python

The script below builds a tapped-delay-line channel with an exponential PDP, a Rician first tap, and Doppler-faded diffuse taps. It then estimates the coherence bandwidth from the simulated frequency response.

```python
import numpy as np

rng = np.random.default_rng(7)

def exponential_pdp(tau_rms, ts, span=8):
    n = int(np.ceil(span * tau_rms / ts))
    tau = np.arange(n) * ts
    p = np.exp(-tau / tau_rms)
    return tau, p / p.sum()

def rms_delay_spread(tau, p):
    p = p / p.sum()
    mean = (p * tau).sum()
    return np.sqrt((p * (tau - mean) ** 2).sum())

def jakes_fading(n_t, dt, fd, n_osc=64):
    t = np.arange(n_t) * dt
    alpha = rng.uniform(0, 2 * np.pi, n_osc)
    phi = rng.uniform(0, 2 * np.pi, n_osc)
    phase = 2 * np.pi * fd * np.outer(t, np.cos(alpha)) + phi
    return np.exp(1j * phase).sum(axis=1) / np.sqrt(n_osc)

def tdl_channel(tau, p, K_dB, fd, n_t, dt):
    K = 10 ** (K_dB / 10)
    taps = np.empty((n_t, len(tau)), dtype=complex)
    t = np.arange(n_t) * dt
    for k, pk in enumerate(p):
        diffuse = jakes_fading(n_t, dt, fd)
        if k == 0:
            los = np.exp(1j * 2 * np.pi * fd * np.cos(0.6) * t)
            taps[:, k] = np.sqrt(pk) * (np.sqrt(K / (K + 1)) * los
                                        + np.sqrt(1 / (K + 1)) * diffuse)
        else:
            taps[:, k] = np.sqrt(pk) * diffuse
    return taps

def coherence_bandwidth(H, df, level=0.5):
    r0 = np.mean(np.abs(H) ** 2)
    for lag in range(1, H.shape[1] // 2):
        r = np.mean(H[:, :-lag] * np.conj(H[:, lag:]))
        if abs(r) / r0 < level:
            return lag * df
    return None

ts, n_fft = 10e-9, 256
tau, p = exponential_pdp(100e-9, ts)
print(f"taps={len(tau)}, RMS delay spread = {rms_delay_spread(tau, p)*1e9:.1f} ns")

taps = tdl_channel(tau, p, K_dB=6, fd=16.0, n_t=2000, dt=1e-3)
H = np.fft.fft(taps, n=n_fft, axis=1)
df = 1 / (n_fft * ts)
Bc = coherence_bandwidth(H, df)
print(f"Bc(0.5) ~ {Bc/1e6:.2f} MHz, rule of thumb 1/(5*tau_rms) = {1/(5*100e-9)/1e6:.2f} MHz")
```

**Output**

Representative values. Exact $B_c$ varies with the random seed and platform:

```text
taps=80, RMS delay spread = 99.9 ns
Bc(0.5) ~ 3.13 MHz, rule of thumb 1/(5*tau_rms) = 2.00 MHz
```

For an exponential PDP, the theoretical 0.5-correlation bandwidth is $\sqrt{3}/(2\pi\tau_{rms}) \approx 0.276/\tau_{rms} \approx 2.76$ MHz. The result is consistent with this value, and rules of thumb differ between sources.

### Design Implications for Industrial Protocols

| Channel property | Implication | Typical countermeasure |
| --- | --- | --- |
| Deep fades longer than a cycle time | Single-link retransmissions fail | Frequency hopping, spatial diversity, packet duplication |
| Delay spread of tens to hundreds of ns | Fits inside OFDM cyclic prefixes | Standard OFDM suffices; narrowband links see flat fading |
| Blockage by AGVs and people | Bursty loss, LOS/NLOS switching | Multi-point reception, distributed antennas, dual connectivity |
| Narrow coherence time at high frequency | Fast channel variation | Short slots, frequent channel estimation, robust beam tracking |
| Impulsive noise | Bursty errors | Interleaving, strong coding, time-domain impulse mitigation |
| Shared ISM interference | Collisions | Channel blacklisting, scheduled access (TDMA or TSCH) |

- **Cyclic prefix:** Wi-Fi guard intervals of 0.8, 1.6, or 3.2 µs and 5G NR normal cyclic prefixes (about 4.7 µs at 15 kHz subcarrier spacing and about 0.59 µs at 120 kHz) exceed typical factory delay spreads, so inter-symbol interference is rarely the limiting factor. Fading depth and blockage matter more.
- **Narrowband links:** IEEE 802.15.4 channels (about 2 MHz wide) can sit inside a single deep fade. Time-slotted channel hopping across the 2.4 GHz band, as in WirelessHART, spreads each packet over uncorrelated frequencies.
- **Deployment:** ceiling-mounted access points above machinery clutter raise LOS probability. Multiple distributed antennas provide macro-diversity. Polarization diversity helps in scatter-rich areas. Antenna placement should avoid metallic shadows.
- **mmWave:** beamforming and reflection planning can recover coverage, but blockage margins of tens of dB must be budgeted. [Inference] Reconfigurable intelligent surfaces are an active research option for improving factory coverage, but practical deployments remain limited.

### Common Pitfalls

- Planning to mean RSSI or mean SNR instead of fade-tail statistics.
- Applying free-space or generic office models to metallic halls without calibration.
- Treating packet errors as independent when they are bursty.
- Ignoring the factory's operating state during measurement, since machinery and moving objects change the channel.
- Using one measurement spot to represent a whole hall.
- Neglecting impulsive noise when only measuring received signal power.

**Conclusion**

Factory radio channels combine strong multipath, severe and time-varying blockage, and impulsive interference. Reliable CPS links therefore depend on characterizing the channel at both scales, budgeting for the fade tail, and choosing diversity, hopping, and placement strategies accordingly. Standardized models such as the 3GPP InF scenarios are a good starting point, but site measurements under real operating conditions remain essential. Behavior varies between sites, bands, and equipment, so all parameter ranges here should be validated locally.

**Related Topics**

- Industrial Wi-Fi (Wi-Fi 6/6E/7) planning and TWT scheduling
- Private 5G and URLLC (numerology, multi-TRP, configured grant)
- IEEE 802.15.4 TSCH, WirelessHART, ISA100.11a, and IO-Link Wireless
- Millimeter-wave and sub-THz communication for factories
- Channel sounding hardware and measurement campaign design
- Ray-tracing tools and digital twins of radio coverage
- Coexistence and interference management in ISM bands
- Wireless time synchronization for TSN
- Reconfigurable intelligent surfaces and distributed/cell-free MIMO
- Industrial radio security, jamming resilience, and spectrum monitoring