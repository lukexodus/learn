## Fiber Optic Fundamentals: Multimode and Single Mode


Optical fiber carries data as pulses of light guided through a thin strand of glass, usually silica. Industrial networks use it where copper struggles: electrically noisy environments (variable frequency drives, welders, switchgear), long distances between buildings or process areas, links between points at different ground potentials, and installations exposed to lightning or hazardous atmospheres.

The two glass fiber families differ in how many light paths, called **modes**, the core can support:

- **Multimode fiber (MMF):** a large core (50 µm or 62.5 µm) supports hundreds of modes. It pairs with low-cost 850 nm and 1300 nm sources and suits short to medium reach (up to a few hundred meters at high speed, up to 2 km at 100 Mb/s).
- **Single-mode fiber (SMF):** a tiny core (about 9 µm) supports one mode. It pairs with 1310 nm and 1550 nm lasers and suits long reach (kilometers to hundreds of kilometers).

### Why Fiber Is Used in Industrial Networks

| Property | Industrial Benefit |
| --- | --- |
| Dielectric (no metal in the glass path) | Immune to EMI/RFI, crosstalk, and induced surge energy; no spark path in the glass |
| Galvanic isolation | Eliminates ground loops and equalizing currents between cabinets or buildings |
| Low attenuation | Links of hundreds of meters (MMF) to tens of kilometers (SMF) without repeaters |
| High bandwidth | Headroom for upgrades from 100 Mb/s to 10, 25, 100 Gb/s and beyond |
| Small, light cable | Dense routing in cable trays, drag chains, and conduit |
| No radiated emissions | Security and compliance advantages |

Trade-offs include higher cost for optics and termination tools, no power delivery over the fiber, sensitivity to contamination and tight bends, and the need for fiber-specific test equipment.

### Principles of Light Guidance

#### Refraction and Total Internal Reflection

Light bends at a boundary between materials of different **refractive index** $n$ (the ratio of the speed of light in vacuum to its speed in the material). **Snell's law** relates the angles:

$$n_1\sin\theta_1 = n_2\sin\theta_2$$

When light travels from a higher-index core ($n_1$) toward a lower-index cladding ($n_2$) at a steep enough angle, it is completely reflected. This is **total internal reflection (TIR)**. The **critical angle**, measured from the normal to the core-cladding boundary, is:

$$\theta_c = \arcsin\left(\frac{n_2}{n_1}\right)$$

Rays striking the boundary at angles greater than $\theta_c$ stay trapped in the core.

#### Numerical Aperture and Acceptance Angle

The **numerical aperture (NA)** measures the fiber's light-gathering ability:

$$NA = \sqrt{n_1^2 - n_2^2} \approx n_1\sqrt{2\Delta}, \qquad \Delta = \frac{n_1 - n_2}{n_1}$$

The maximum angle from the fiber axis at which light can enter and still be guided (the **acceptance half-angle**) in a medium of index $n_0$ (air $\approx 1$) is:

$$\theta_a = \arcsin\left(\frac{NA}{n_0}\right)$$

#### Normalized Frequency and Mode Count

The **V-number** (normalized frequency) for a fiber with core radius $a$ at wavelength $\lambda$ is:

$$V = \frac{2\pi a}{\lambda}\,NA$$

- A step-index fiber guides **only one mode** when $V < 2.405$ (the first zero of the Bessel function $J_0$).
- The **cutoff wavelength** is the shortest wavelength at which the fiber stays single-mode:

$$\lambda_c = \frac{2\pi a\,NA}{2.405}$$

- For large $V$, the approximate number of guided modes is:

$$M \approx \frac{V^2}{2}\ \text{(step-index)}, \qquad M \approx \frac{\alpha}{\alpha+2}\cdot\frac{V^2}{2}\ \text{(power-law graded-index)}$$

where $\alpha = 2$ (parabolic) gives $M \approx V^2/4$.

#### Mode Field Diameter

In single-mode fiber the light is not confined strictly to the core. It forms a roughly Gaussian intensity distribution that extends into the cladding. The **mode field diameter (MFD)** describes that width, typically about 9.2 µm at 1310 nm and about 10.4 µm at 1550 nm for standard fiber. MFD, not the geometric core size, governs splice and connector loss in single-mode systems.

**Key Points**

- TIR requires $n_{core} > n_{cladding}$, which is why the core is doped (commonly with germania) or the cladding is down-doped.
- A larger NA collects more light and supports more modes but increases modal dispersion and bend sensitivity trade-offs.
- Single-mode operation depends on core size, index step, and wavelength together.

### Fiber Construction and Dimensions

| Layer | Typical Material | Function |
| --- | --- | --- |
| Core | Doped silica glass | Guides the light |
| Cladding | Silica (125 µm nominal OD for standard telecom and datacom fiber) | Lower index, confines light by TIR |
| Primary coating | UV-cured acrylate, about 242–250 µm OD | Mechanical protection, microbend resistance |
| Buffer | Tight-buffer (900 µm) or loose-tube (gel-filled or dry) | Isolates fiber from stress and moisture |
| Strength member | Aramid yarn, fiberglass rods, steel | Carries pulling tension |
| Jacket | PVC, LSZH, PE, PUR, FEP | Environmental, flame, chemical, and abrasion protection |

| Fiber | Core (µm) | Cladding (µm) | Typical NA | Typical Wavelengths | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Single-mode (SMF) | about 8–9 (MFD about 9.2) | 125 | about 0.12–0.14 | 1310, 1550 nm | Backbones, long links, WDM |
| Multimode 50/125 | 50 | 125 | 0.200 | 850, 1300 nm | Modern building and plant links |
| Multimode 62.5/125 | 62.5 | 125 | 0.275 | 850, 1300 nm | Legacy installations |
| Plastic optical fiber (POF) | 980 | 1000 | about 0.5 | 650 nm | Very short, low-cost links |
| Plastic-clad / hard-clad silica (PCF/HCS) | 200 | 230 | about 0.37 | 650–850 nm | Short rugged links |

Values are representative. Vendor datasheets govern for each product.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>Fiber Types: Index Profiles and Ray Paths (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fiber Types: Index Profiles and Ray Paths (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<text x="200" y="62" font-weight="bold">Step-index multimode: many modes, large modal dispersion</text>
<text x="80" y="64" text-anchor="middle">n(r)</text>
<text x="808" y="84">Cladding</text>
<text x="808" y="124">Core</text>
<text x="200" y="212" font-weight="bold">Graded-index multimode: modes refocus, low modal dispersion</text>
<text x="80" y="214" text-anchor="middle">n(r)</text>
<text x="808" y="237">Cladding</text>
<text x="808" y="274">Core</text>
<text x="200" y="362" font-weight="bold">Single-mode: one propagating mode, no modal dispersion</text>
<text x="80" y="364" text-anchor="middle">n(r)</text>
<text x="808" y="395">Cladding</text>
<text x="808" y="424">Core</text>
<text x="808" y="407">Mode field</text>
<text x="200" y="492">Core/cladding: SM about 9/125 µm, MM 50/125 µm, MM 62.5/125 µm (coating 250 µm)</text>
<text x="200" y="510">Colored lines: ray paths. Orange band: single-mode field extending into the cladding.</text>
</g>
<rect x="200" y="70" width="600" height="100" fill="#d9dde2" stroke="#8a9099" />
<rect x="200" y="95" width="600" height="50" fill="#bfe0f5" stroke="#4a90c2" />
<line x1="200" y1="120" x2="800" y2="120" stroke="#c0392b" stroke-width="2" />
<polyline points="200,120 250,145 350,95 450,145 550,95 650,145 750,95 800,120" fill="none" stroke="#2e7d32" stroke-width="2" />
<polyline points="200,120 230,145 290,95 350,145 410,95 470,145 530,95 590,145 650,95 710,145 770,95 800,120" fill="none" stroke="#8e44ad" stroke-width="2" />
<path d="M60,70 L60,95 L100,95 L100,145 L60,145 L60,170" fill="none" stroke="#111111" stroke-width="2" />
<rect x="200" y="220" width="600" height="100" fill="#d9dde2" stroke="#8a9099" />
<rect x="200" y="245" width="600" height="50" fill="#bfe0f5" stroke="#4a90c2" />
<line x1="200" y1="270" x2="800" y2="270" stroke="#c0392b" stroke-width="2" />
<path d="M200,270 Q260,235 320,270 T440,270 T560,270 T680,270 T800,270" fill="none" stroke="#2e7d32" stroke-width="2" />
<path d="M200,270 Q230,252 260,270 T320,270 T380,270 T440,270 T500,270 T560,270 T620,270 T680,270 T740,270 T800,270" fill="none" stroke="#8e44ad" stroke-width="2" />
<path d="M60,220 L60,245 Q140,270 60,295 L60,320" fill="none" stroke="#111111" stroke-width="2" />
<rect x="200" y="370" width="600" height="100" fill="#d9dde2" stroke="#8a9099" />
<rect x="200" y="405" width="600" height="30" fill="#f5b041" fill-opacity="0.35" />
<rect x="200" y="416" width="600" height="8" fill="#bfe0f5" stroke="#4a90c2" />
<line x1="200" y1="420" x2="800" y2="420" stroke="#c0392b" stroke-width="2" />
<path d="M60,370 L60,416 L100,416 L100,424 L60,424 L60,470" fill="none" stroke="#111111" stroke-width="2" />
</svg>

### Index Profiles and Propagation Modes

| Profile | Index Behavior | Modes | Modal Dispersion |
| --- | --- | --- | --- |
| Step-index multimode | Abrupt drop from core to cladding | Hundreds | Large; rays on longer zigzag paths arrive later |
| Graded-index multimode | Index falls smoothly from the core center to the edge (near-parabolic) | Tens to hundreds | Strongly reduced; off-axis rays travel faster through lower-index glass and re-synchronize with axial rays |
| Single-mode step-index | Small core, small index step | 1 (two polarizations) | None |

The graded-index profile is commonly described by a power law:

$$n(r) = n_1\sqrt{1 - 2\Delta\left(\frac{r}{a}\right)^{\alpha}},\quad r < a$$

Modal pulse spreading per unit length, in the idealized case:

$$\frac{\Delta\tau_{step}}{L} \approx \frac{n_1\Delta}{c}, \qquad \frac{\Delta\tau_{graded,\ \alpha=2}}{L} \approx \frac{n_1\Delta^2}{8c}$$

For $\Delta = 0.01$, the graded profile is about $8/\Delta = 800$ times better in theory. Real fibers fall short of the ideal because of profile imperfections, so manufacturers specify measured bandwidth.

### Multimode Fiber

#### Modal Bandwidth and Launch Conditions

Multimode bandwidth is specified as a **bandwidth-distance product** in MHz·km, so a fiber rated at 500 MHz·km offers roughly 500 MHz over 1 km or 1000 MHz over 500 m. Two measurement definitions matter:

- **Overfilled launch (OFL) bandwidth:** measured with a source that excites all modes (as an LED does).
- **Effective modal bandwidth (EMB):** a calculated figure for laser (VCSEL) launch, derived from **differential mode delay (DMD)** testing, in which a narrow spot is scanned across the core to characterize each radial zone's delay.

Lasers excite fewer modes than LEDs. Fibers optimized for laser launch (OM3, OM4, OM5) are manufactured with tighter profile control and are specified with EMB.

#### Multimode Grades (OM1–OM5)

| Grade | Core/Cladding (µm) | OFL BW at 850 nm (MHz·km) | EMB at 850 nm (MHz·km) | OFL BW at 1300 nm (MHz·km) | Common Jacket Color |
| --- | --- | --- | --- | --- | --- |
| OM1 | 62.5/125 | 200 | n/a | 500 | Orange |
| OM2 | 50/125 | 500 | n/a | 500 | Orange |
| OM3 | 50/125 | 1500 | 2000 | 500 | Aqua |
| OM4 | 50/125 | 3500 | 4700 | 500 | Aqua (violet is also common) |
| OM5 (wideband) | 50/125 | 3500 | 4700 (also 2470 at 953 nm) | 500 | Lime green |

Standards such as ISO/IEC 11801 and TIA-568.3 give maximum cabled attenuation of about 3.5 dB/km at 850 nm and 1.5 dB/km at 1300 nm for multimode fiber. OM5 is specified over 850–953 nm to support **short wavelength division multiplexing (SWDM)**, which carries multiple wavelengths over one fiber pair.

#### Practical Multimode Considerations

- **Source:** 850 nm VCSELs dominate modern multimode links. 1300 nm LEDs remain in 100BASE-FX and legacy industrial equipment.
- **Core mismatch:** coupling a 62.5 µm fiber into a 50 µm fiber loses light because the receiving core is smaller and has a lower NA. A geometric estimate for a fully overfilled launch is $10\log_{10}\left[(50/62.5)^2 (0.200/0.275)^2\right] \approx 4.7$ dB [Inference]. Real loss depends on the launch condition and is usually lower with a laser source. Never mix core sizes in a link.
- **Mode conditioning:** some 1000BASE-LX transceivers used on multimode fiber require an offset-launch mode-conditioning patch cord to avoid center-of-core modal anomalies with laser sources.
- **Reach is a link-model result:** standards derive reach from bandwidth, loss, and dispersion penalties together. A simple bandwidth-distance division does not reproduce published reaches reliably.

### Single-Mode Fiber

#### Single-Mode Categories

| Designation | Description | Key Properties |
| --- | --- | --- |
| OS1 (ISO/IEC 11801) | Tight-buffered indoor cable class | Maximum about 1.0 dB/km at 1310 and 1550 nm |
| OS2 (ISO/IEC 11801) | Loose-tube, outside plant or long indoor-outdoor | Maximum about 0.4 dB/km at 1310, 1383, and 1550 nm |
| ITU-T G.652.D | Standard low-water-peak SMF | Zero-dispersion near 1310 nm; about 17–18 ps/(nm·km) at 1550 nm; PMD link design value up to 0.2 ps/√km |
| ITU-T G.657.A1/A2 | Bend-insensitive, backward-compatible with G.652.D | Minimum bend radius about 10 mm (A1) and 7.5 mm (A2) |
| ITU-T G.657.B3 | Extreme bend-insensitive, for in-building and drop use | Minimum bend radius about 5 mm; verify interoperability with the splice and test plan |
| ITU-T G.655 | Non-zero dispersion-shifted fiber | Low but nonzero dispersion in C-band, intended for DWDM |

Bend-insensitive fiber is valuable in industrial enclosures, patch panels, and tight cable routing because of the reduced macrobend loss.

#### Single-Mode Operating Characteristics

- **Mode field diameter:** about 9.2 µm at 1310 nm. MFD mismatch causes splice loss; for Gaussian fields with mode-field radii $w_1$ and $w_2$:

$$L_{MFD} = -10\log_{10}\left[\left(\frac{2w_1w_2}{w_1^2+w_2^2}\right)^2\right]\ \text{dB}$$

- **Lateral offset loss** (small offset $d$, mode-field radius $w$):

$$L_{offset} \approx 4.343\left(\frac{d}{w}\right)^2\ \text{dB}$$

A 1 µm offset on a fiber with $w = 4.6$ µm costs about 0.2 dB, which is why single-mode ferrule tolerances are tight.

- **Cable cutoff wavelength:** G.652 requires cabled cutoff $\le 1260$ nm so the fiber is single-mode across the O-band and above.
- **Wavelength choice:** 1310 nm sits near zero chromatic dispersion; 1550 nm has the lowest attenuation.

### Attenuation and Spectral Windows

**Attenuation** is the loss of optical power per unit length:

$$\alpha = \frac{10}{L}\log_{10}\left(\frac{P_{in}}{P_{out}}\right)\ \text{dB/km}$$

Contributors:

- **Rayleigh scattering:** microscopic density fluctuations scatter light, with loss proportional to $\lambda^{-4}$. Scattering is about 11 times stronger at 850 nm than at 1550 nm, which is one reason long links use longer wavelengths.
- **Material absorption:** ultraviolet absorption at short wavelengths and infrared (lattice) absorption rising beyond about 1600 nm.
- **OH- (water) absorption:** a peak near 1383 nm, largely suppressed in low-water-peak fiber (G.652.C/D, OS2).
- **Bending loss:** macrobends (radius too small) leak light out of the core; microbends (small lateral pressure, such as overtightened cable ties) couple light into the cladding.
- **Connector, splice, and coupling losses:** discrete losses at junctions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img">
<title>Optical Attenuation Windows, Schematic (svg_diagram)</title>
<rect width="900" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Optical Attenuation Windows, Schematic (svg_diagram)</text>
<g stroke="#999999" stroke-width="1" fill="none">
<line x1="80" y1="60" x2="80" y2="300" />
<line x1="80" y1="300" x2="820" y2="300" />
<line x1="75" y1="231" x2="80" y2="231" />
<line x1="75" y1="163" x2="80" y2="163" />
<line x1="75" y1="94" x2="80" y2="94" />
</g>
<g stroke="#bbbbbb" stroke-width="1" stroke-dasharray="4 4" fill="none">
<line x1="121" y1="104" x2="121" y2="300" />
<line x1="499" y1="104" x2="499" y2="300" />
<line x1="697" y1="104" x2="697" y2="300" />
</g>
<polyline points="80,129 121,163 162,191 244,229 326,251 409,266 460,274 499,277 530,273 545,262 559,245 573,262 590,273 640,282 697,287 758,285 820,279" fill="none" stroke="#c0392b" stroke-width="2.5" stroke-linejoin="round" />
<g>
<rect x="458" y="306" width="82" height="22" fill="#d6eaf8" stroke="#5b8db8" />
<rect x="540" y="306" width="83" height="22" fill="#d5f5e3" stroke="#58a06f" />
<rect x="623" y="306" width="57" height="22" fill="#fcf3cf" stroke="#b9a23a" />
<rect x="680" y="306" width="29" height="22" fill="#fadbd8" stroke="#b9645c" />
<rect x="709" y="306" width="49" height="22" fill="#e8daef" stroke="#8a62a0" />
<rect x="758" y="306" width="41" height="22" fill="#eaecee" stroke="#7f8c8d" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<text x="70" y="304" text-anchor="end">0</text>
<text x="70" y="235" text-anchor="end">1</text>
<text x="70" y="167" text-anchor="end">2</text>
<text x="70" y="98" text-anchor="end">3</text>
<text x="22" y="180" text-anchor="middle" transform="rotate(-90 22 180)">Attenuation (dB/km)</text>
<text x="95" y="80" font-weight="bold">850 nm</text>
<text x="95" y="96">Multimode</text>
<text x="499" y="80" text-anchor="middle" font-weight="bold">1310 nm</text>
<text x="499" y="96" text-anchor="middle">Near-zero dispersion</text>
<text x="697" y="80" text-anchor="middle" font-weight="bold">1550 nm</text>
<text x="697" y="96" text-anchor="middle">Lowest loss</text>
<text x="210" y="190">Rayleigh scattering (about 1/λ⁴)</text>
<text x="572" y="222">OH peak (about 1383 nm)</text>
<text x="818" y="262" text-anchor="end">IR absorption rise</text>
<text x="499" y="322" text-anchor="middle">O</text>
<text x="581" y="322" text-anchor="middle">E</text>
<text x="651" y="322" text-anchor="middle">S</text>
<text x="694" y="322" text-anchor="middle">C</text>
<text x="733" y="322" text-anchor="middle">L</text>
<text x="778" y="322" text-anchor="middle">U</text>
<text x="80" y="346" text-anchor="middle">800</text>
<text x="162" y="346" text-anchor="middle">900</text>
<text x="244" y="346" text-anchor="middle">1000</text>
<text x="327" y="346" text-anchor="middle">1100</text>
<text x="409" y="346" text-anchor="middle">1200</text>
<text x="491" y="346" text-anchor="middle">1300</text>
<text x="573" y="346" text-anchor="middle">1400</text>
<text x="656" y="346" text-anchor="middle">1500</text>
<text x="738" y="346" text-anchor="middle">1600</text>
<text x="820" y="346" text-anchor="middle">1700</text>
<text x="450" y="366" text-anchor="middle">Wavelength (nm)</text>
<text x="450" y="388" text-anchor="middle">O 1260–1360 | E 1360–1460 | S 1460–1530 | C 1530–1565 | L 1565–1625 | U 1625–1675 nm</text>
<text x="450" y="408" text-anchor="middle">Illustrative curve for conventional silica fiber; actual loss varies by grade and manufacturer</text>
</g>
</svg>

| Window | Fiber | Typical Fiber Attenuation | Notes |
| --- | --- | --- | --- |
| 850 nm | Multimode | about 2.4–3.0 dB/km (standard maximum 3.5) | VCSEL sources, lowest-cost optics |
| 1300 nm | Multimode | about 0.6–0.8 dB/km (standard maximum 1.5) | LED sources, 100BASE-FX |
| 1310 nm | Single-mode | about 0.32–0.35 dB/km | Near-zero dispersion, 10 km class optics |
| 1383 nm | Single-mode | Higher in conventional fiber; reduced in low-water-peak grades | CWDM channel in some systems |
| 1550 nm | Single-mode | about 0.18–0.22 dB/km | Lowest loss, 40 km and longer, DWDM |

Standards use higher, worst-case cabled maxima than these typical values.

### Dispersion and Bandwidth

**Dispersion** spreads each pulse in time, causing inter-symbol interference, limiting data rate and distance. Three mechanisms apply:

1. **Modal dispersion** (multimode only): different modes travel at different group velocities. Graded-index profiles minimize it.
2. **Chromatic dispersion** (both types): different wavelengths in the source spectrum travel at different speeds. It is the sum of material dispersion and waveguide dispersion. Pulse broadening is:

$$\Delta\tau_{chrom} = D\,L\,\Delta\lambda$$

where $D$ is in ps/(nm·km), $L$ in km, and $\Delta\lambda$ is source spectral width in nm. For G.652 fiber, a standard model between 1200 and 1625 nm is:

$$D(\lambda) \approx \frac{S_0}{4}\left(\lambda - \frac{\lambda_0^4}{\lambda^3}\right)$$

with zero-dispersion wavelength $\lambda_0$ (about 1300–1324 nm) and slope $S_0 \lesssim 0.092$ ps/(nm²·km).

3. **Polarization mode dispersion (PMD)** (single-mode): small birefringence causes the two polarizations to travel at slightly different speeds. PMD grows with $\sqrt{L}$ and becomes relevant at high rates over long links.

Approximate system-level relationships:

$$t_{sys} = \sqrt{t_{tx}^2 + t_{modal}^2 + t_{chrom}^2 + t_{rx}^2}, \qquad B_{NRZ} \lesssim \frac{1}{2\,\Delta\tau}$$

**Key Points**

- Multimode links are limited mainly by modal dispersion and attenuation; single-mode links by attenuation and, at high rates, chromatic dispersion and PMD.
- A narrow-linewidth laser (DFB) reduces chromatic broadening dramatically compared with a Fabry-Perot laser or LED.
- Short single-mode links at 1310 nm are effectively dispersion-free, so attenuation sets the limit.

### Optical Sources and Detectors

| Source | Wavelength | Spectral Width | Fiber | Typical Application |
| --- | --- | --- | --- | --- |
| LED | 850 or 1300 nm | Wide (tens of nm) | Multimode | 100 Mb/s-class links, legacy industrial gear |
| VCSEL | 850 nm (also 940 nm for SWDM) | Narrow (about 1 nm or less) | Multimode | 1–100+ Gb/s short-reach |
| Fabry-Perot laser | 1310 nm | Several nm | Single-mode | Low-cost links up to a few km at modest rates |
| DFB laser | 1310 / 1550 nm | Very narrow (single longitudinal mode) | Single-mode | 10 Gb/s and up, long reach, WDM |
| EML (electro-absorption modulated laser) | 1310 / 1550 nm | Narrow | Single-mode | 10–40 km links, high-rate |

| Detector | Characteristics |
| --- | --- |
| PIN photodiode (Si for 850 nm, InGaAs for 1310/1550 nm) | Simple, low voltage, moderate sensitivity |
| Avalanche photodiode (APD) | Internal gain, higher sensitivity, higher bias voltage and cost; used on long links |

Transceivers (SFP, SFP+, SFP28, QSFP) integrate the source, detector, and electronics. Most support **digital diagnostic monitoring** (SFF-8472 for SFP-class modules), reporting transmit power, receive power, bias current, temperature, and supply voltage. These readings are valuable for proactive maintenance of industrial links.

### Multimode vs Single-Mode Comparison

| Attribute | Multimode | Single-Mode |
| --- | --- | --- |
| Core size | 50 or 62.5 µm | about 9 µm |
| Modes | Hundreds | One |
| Wavelengths | 850, 1300 nm (850–953 for OM5) | 1310, 1550 nm (and CWDM/DWDM grids) |
| Source | LED, VCSEL | Laser (FP, DFB, EML) |
| Dominant limit | Modal dispersion, attenuation | Attenuation, chromatic dispersion/PMD |
| Typical reach | 33 m–550 m at 1–10 Gb/s class; 2 km at 100 Mb/s | 2 km to 80 km and beyond |
| Transceiver cost | Lower | Higher (improving) |
| Connector tolerance | Looser | Tighter, APC common |
| Upgrade path | Limited by reach at higher rates | Essentially unlimited by the fiber |
| Industrial sweet spot | Within buildings, machines, cabinets | Plant backbones, campus, utilities, ring topologies |

### Ethernet Reach on Optical Fiber

Representative IEEE 802.3 reaches follow. Exact reach depends on the fiber grade, the optics, and the standard revision, and vendor modules can differ.

| PHY | Wavelength | Fiber | Reach |
| --- | --- | --- | --- |
| 100BASE-FX | 1300 nm | Multimode | 2 km full duplex |
| 100BASE-LX10 | 1310 nm | Single-mode | 10 km |
| 1000BASE-SX | 850 nm | 50/125 (500 MHz·km) / 62.5/125 (200 MHz·km) | 550 m / 275 m |
| 1000BASE-LX | 1310 nm | Multimode (mode-conditioned) / single-mode | 550 m / 5 km |
| 1000BASE-LX10 | 1310 nm | Single-mode | 10 km |
| 10GBASE-SR | 850 nm | OM1 / OM2 / OM3 / OM4 | 33 / 82 / 300 / 400 m |
| 10GBASE-LR | 1310 nm | Single-mode | 10 km |
| 10GBASE-ER | 1550 nm | Single-mode | 40 km |
| 25GBASE-SR | 850 nm | OM3 / OM4 | 70 / 100 m |
| 40GBASE-SR4 | 850 nm, 4 lanes | OM3 / OM4 | 100 / 150 m |
| 100GBASE-SR4 | 850 nm, 4 lanes | OM3 / OM4 | 70 / 100 m |
| 100GBASE-LR4 | 4 wavelengths near 1310 nm | Single-mode | 10 km |

**Wavelength multiplexing options:**

- **BiDi (single-fiber bidirectional, e.g., 1000BASE-BX10):** two wavelengths (such as 1310 and 1490 nm) share one fiber in opposite directions.
- **CWDM:** up to 18 channels from 1271 to 1611 nm on a 20 nm grid.
- **DWDM:** dense channels on a 100 GHz or 50 GHz grid in the C-band.

### Fiber in Industrial Protocols

Industrial Ethernet protocols run on top of standard IEEE 802.3 optical PHYs, so fiber links carry traffic without protocol changes.

| Application | Typical Fiber Usage |
| --- | --- |
| PROFINET | 100BASE-FX or 1000BASE-SX/LX; also POF and PCF for very short links. Commonly cited limits are POF about 50 m, PCF about 100 m, multimode glass about 2 km, single-mode glass about 14 km [Unverified]; confirm in the current installation guideline |
| EtherNet/IP | Standard optical PHYs through fiber-capable switches and media converters |
| Modbus TCP, OPC UA | Transparent over any optical Ethernet link |
| IEC 61850 substation networks | Multimode 1300 nm 100BASE-FX is common inside substations, often with ST or LC connectors |
| Sercos III and ring protocols (MRP, DLR, RSTP-based rings) | Fiber ring segments for redundancy and distance |
| Legacy serial fieldbuses (e.g., PROFIBUS DP) | Optical link modules over POF, PCF, or glass |

Typical design patterns include fiber uplinks from machine-level switches to a plant core, redundant rings over single-mode, and media converters for devices with copper ports only.

### Connectors, Polish, and Color Codes

| Connector | Coupling | Ferrule | Typical Use |
| --- | --- | --- | --- |
| LC | Push-pull latch | 1.25 mm | SFP transceivers, high-density panels |
| SC | Push-pull | 2.5 mm | Patch panels, older switches |
| ST | Bayonet twist | 2.5 mm | Legacy industrial and campus multimode |
| FC | Threaded | 2.5 mm | Vibration-prone gear, test equipment |
| MTP/MPO | Push-pull, multi-fiber | 12, 16, or 24 fibers | 40/100G parallel optics, high-density trunks |
| E-2000 | Push-pull with shutter | 2.5 mm | Laser-safe shuttered connections |
| Sealed industrial variants | Screw or bayonet housings, IP67 and above | LC or SC inside | Field devices, washdown, outdoor |

**Polish types:**

- **PC/UPC** (physical contact / ultra physical contact): a slightly domed ferrule face. Return loss is typically 40–50 dB or better for UPC.
- **APC** (angled physical contact): an 8° angled face. Reflected light is deflected into the cladding, giving return loss typically 60 dB or better. APC is used for single-mode links that are sensitive to back-reflection (analog, high-rate, and PON systems). APC connectors are conventionally green.

Never mate APC with UPC; the angled and flat faces do not make contact correctly and cause high loss and potential damage.

**Why contact quality matters:** a glass-to-air interface reflects about 3.6% of incident light because of the index step (Fresnel reflection). Without physical contact or index-matching, each connector would add reflections and roughly 0.3 dB of loss from the air gap.

**Common color conventions (TIA-598 and industry practice):** single-mode (OS1/OS2) cable jackets yellow; multimode OM1/OM2 orange; OM3/OM4 aqua (violet also used for OM4); OM5 lime green. Inside multi-fiber cables, the 12-color fiber sequence is blue, orange, green, brown, slate, white, red, black, yellow, violet, rose, aqua. Connector body colors (beige, blue, green) often indicate UPC or APC rather than fiber type, so check labels.

### Cable Constructions for Industrial Use

| Construction | Description | Typical Use |
| --- | --- | --- |
| Tight-buffered (simplex/zipcord/distribution) | 900 µm buffered fibers inside a jacket | Indoor, patching, cabinet wiring |
| Breakout | Individually jacketed sub-units | Direct termination, rugged indoor |
| Loose-tube | Fibers floating in gel-filled or dry water-blocked tubes | Outdoor, conduits, temperature swings |
| Ribbon | Fibers bonded in flat arrays | High-count backbones, mass fusion splicing |
| Armored (steel tape or interlocking) | Metallic armor under the jacket | Rodent protection, crush resistance, direct burial (armor must be bonded and grounded) |
| High-flex, drag-chain | Special strength members and jacket | Robots, moving machinery |
| Hybrid | Fiber plus copper conductors | Remote powered devices |

Jacket selection factors include oil and chemical resistance (PUR, TPE), UV resistance (PE), flame and smoke ratings (OFNR, OFNP, LSZH per IEC 60332 and related), operating temperature range, and halogen content in enclosed spaces.

### Link Loss Budget

A **link loss budget** verifies that the receiver gets enough, but not too much, optical power.

$$IL = \alpha L + N_c\,\ell_c + N_s\,\ell_s, \qquad P_{budget} = P_{tx,min} - P_{rx,sens}, \qquad M = P_{budget} - IL$$

where $N_c$ is the number of mated connector pairs with loss $\ell_c$ each, $N_s$ is the number of splices with loss $\ell_s$ each, and $M$ is the remaining headroom.

Planning values (typical; standards give maximum allowances):

| Element | Typical | Common Standard Maximum |
| --- | --- | --- |
| Mated connector pair | 0.2–0.3 dB (good factory terminations) | 0.75 dB |
| Fusion splice | 0.05–0.1 dB | 0.3 dB |
| Mechanical splice | 0.2–0.3 dB | Vendor-specified |

Power in dBm relates to milliwatts by:

$$P_{dBm} = 10\log_{10}\left(\frac{P}{1\ \text{mW}}\right)$$

Design rules:

- Keep a design margin (commonly 3 dB or more) for aging, connector re-mating, cable repair splices, and temperature.
- Check the **maximum** received power as well. Short links with high-power transmitters can exceed the receiver overload point and need an optical attenuator: $P_{tx,max} - IL_{min} \le P_{overload}$.
- Evaluate chromatic dispersion or modal bandwidth limits in addition to the loss budget on high-rate links.

```mermaid
flowchart LR
    TX["Transmitter: laser or LED"] --> C1["Connector pair"]
    C1 --> F1["Fiber span"]
    F1 --> S1["Splice"]
    S1 --> F2["Fiber span"]
    F2 --> C2["Connector pair"]
    C2 --> RX["Receiver: PIN or APD"]
```

### Installation Practices

- **Inspect and clean every connector:** contamination is the leading cause of fiber link problems. Inspect the end face with a fiber scope, clean with a dry cleaner or lint-free wipe and approved solvent as the procedure requires, then re-inspect before mating. End-face acceptance criteria are defined in IEC 61300-3-35.
- **Keep dust caps on** until the moment of connection. Cap unused transceiver ports and patch cord ends.
- **Respect bend radius:** a common rule is at least 10 times the cable outer diameter when installed and 20 times under pulling tension; use the datasheet value. Bend-insensitive fiber (G.657) tolerates much smaller bends at the fiber level, but the cable's own limit still applies.
- **Respect pulling tension and crush limits** from the cable datasheet. Use pulling eyes attached to the strength members, not the fibers.
- **Avoid overtightening cable ties or hook-and-loop straps,** which causes microbend loss.
- **Choose splice or connector method deliberately:** fusion splicing gives the lowest loss and reflectance; pre-terminated assemblies save labor; field-terminable connectors suit short repairs.
- **Maintain polarity:** duplex links must connect transmit at one end to receive at the other. MPO trunks have defined polarity methods (Types A, B, C); verify the method end to end.
- **Plan slack and storage:** leave service loops and use fiber trays or splice enclosures; protect fibers from vibration and moisture.
- **Route separately or protected** from sharp edges, heat sources, and mechanical traffic. Metallic armor or strength members in the cable must be bonded and grounded per local codes.
- **Label both ends** and record fiber IDs, polarity, and test results.
- **Seal outdoor and washdown connections** with the appropriate IP-rated housings and gland fittings.

### Testing and Inspection

| Test | Tool | Purpose |
| --- | --- | --- |
| Visual continuity and polarity | Visual fault locator (red laser) | Identify breaks, bends, and fiber mapping on short links |
| End-face inspection | Fiber inspection scope | Verify cleanliness and damage before mating |
| Optical power | Optical power meter | Measure transmitter output and received level |
| Insertion loss (Tier 1) | Optical loss test set (OLTS: source plus meter) | Certify total link loss against budget |
| Event analysis (Tier 2) | Optical time-domain reflectometer (OTDR) | Locate faults, splices, connectors; measure per-event loss and reflectance |
| Transceiver diagnostics | Digital diagnostic monitoring (DDM/DOM) | Live Tx/Rx power and temperature |

**OLTS notes:** test multimode at 850 and 1300 nm, single-mode at 1310 and 1550 nm, using the reference method required by the applicable standard. For multimode, the launch condition should meet the encircled-flux requirements in the standard (IEC 61280-4-1 and TIA-526-14) so results are repeatable.

**OTDR notes:** an OTDR sends light pulses and measures backscatter (Rayleigh scattering) and reflections. Distance to an event follows from the round-trip time and the fiber's group index $n_g$ (about 1.468 for typical single-mode fiber):

$$d = \frac{c\,t}{2\,n_g}$$

Use launch and tail cables so the first and last connectors are measurable, and account for **dead zones** (short distances after a strong reflection in which the OTDR cannot resolve events).

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No link on a new run | Tx/Rx swapped, wrong fiber type, wrong wavelength, mismatched optics | Check polarity, confirm MM vs SM, check transceiver wavelengths on both ends |
| Link up, many errors | Dirty connector, excess loss, marginal power | Inspect and clean, measure received power against sensitivity |
| Link works then fails after bends or handling | Macrobend or broken fiber | Use VFL to locate the bend or break; re-route or replace |
| Receiver reports overload or saturation | Short single-mode link with a high-power transmitter | Add an inline attenuator or use lower-power optics |
| High reflections, unstable laser | APC/UPC mating mismatch, damaged connector | Verify polish type, inspect and replace connector |
| Loss higher than budget | Too many connectors, bad splice, core mismatch | OTDR to find the event; shorten or re-terminate |
| Intermittent failures with temperature | Contamination expanding, marginal margin, transceiver outside temperature rating | Review margin, use industrial-temperature optics |
| Link works only one way | Single fiber broken or one connector unmated | Check each fiber with a VFL or power meter |

### Laser Safety and Hazardous Locations

- Most fiber optic transceivers are **Class 1** under IEC 60825-1, but the output at 1310 and 1550 nm is invisible. Never look into a live fiber end or port. **Class 1M** sources can be hazardous when viewed with magnifying optics, including fiber inspection scopes, so verify the link is dark before inspecting.
- Fiber is dielectric and has no spark path in the glass, but high optical power at a connector or broken fiber can still be an ignition concern in explosive atmospheres. **IEC 60079-28** classifies optical radiation protection methods (inherently safe, protected, interlocked) for hazardous areas. Metal armor or hardware must still be bonded and grounded.
- Fiber scraps are sharp glass shards. Use proper disposal containers and avoid skin contact and ingestion.

### Worked Calculation Script

**Example**

```python
import math

C0 = 299_792_458.0  # speed of light in vacuum, m/s

def critical_angle_deg(n1, n2):
    return math.degrees(math.asin(n2 / n1))

def numerical_aperture(n1, n2):
    return math.sqrt(n1**2 - n2**2)

def acceptance_half_angle_deg(na, n0=1.0):
    return math.degrees(math.asin(na / n0))

def v_number(radius_um, wavelength_nm, na):
    return 2 * math.pi * radius_um * na / (wavelength_nm / 1000.0)

def cutoff_wavelength_nm(radius_um, na):
    return 2 * math.pi * radius_um * na / 2.405 * 1000.0

def modes_graded_parabolic(v):
    return v**2 / 4.0

def modal_dispersion_step_ps_per_km(n1, delta):
    return n1 * delta / C0 * 1e15

def modal_dispersion_graded_ps_per_km(n1, delta):
    return n1 * delta**2 / (8 * C0) * 1e15

def chromatic_broadening_ps(d_ps_nm_km, linewidth_nm, length_km):
    return d_ps_nm_km * linewidth_nm * length_km

def fresnel_reflectance(n_glass, n_air=1.0):
    return ((n_glass - n_air) / (n_glass + n_air)) ** 2

def link_loss_db(length_km, atten_db_km, n_conn, conn_db, n_splice, splice_db):
    return length_km * atten_db_km + n_conn * conn_db + n_splice * splice_db

def power_budget_db(tx_min_dbm, rx_sens_dbm):
    return tx_min_dbm - rx_sens_dbm

def dbm(power_w):
    return 10 * math.log10(power_w / 1e-3)

def freq_thz(wavelength_nm):
    return C0 / (wavelength_nm * 1e-9) / 1e12

def otdr_distance_m(round_trip_s, group_index):
    return C0 * round_trip_s / (2 * group_index)

# Step-index multimode example
n1, n2 = 1.48, 1.46
na_si = numerical_aperture(n1, n2)
print(f"Step-index MM: critical angle {critical_angle_deg(n1, n2):.2f} deg, "
      f"NA {na_si:.4f}, acceptance half-angle {acceptance_half_angle_deg(na_si):.2f} deg")

# Graded-index 50/125 multimode
print(f"Graded 50/125 (NA 0.200): acceptance half-angle {acceptance_half_angle_deg(0.200):.2f} deg")
v_mm = v_number(25.0, 850, 0.200)
print(f"Graded 50/125 at 850 nm: V = {v_mm:.2f}, approx modes = {modes_graded_parabolic(v_mm):.0f}")

# Single-mode example (illustrative geometry)
print(f"SM (a = 4.0 um, NA 0.12): cutoff {cutoff_wavelength_nm(4.0, 0.12):.1f} nm")
print("SM V-number: " + ", ".join(
    f"{w} nm = {v_number(4.0, w, 0.12):.3f}" for w in (850, 1310, 1550)))

# Modal dispersion
step = modal_dispersion_step_ps_per_km(1.48, 0.01)
graded = modal_dispersion_graded_ps_per_km(1.48, 0.01)
print(f"Step-index modal dispersion: {step / 1000:.1f} ns/km, "
      f"NRZ limit at 1 km ~ {1e6 / (2 * step):.1f} Mb/s")
print(f"Graded-index (alpha = 2) modal dispersion: {graded:.1f} ps/km ({step / graded:.0f}x lower)")

# Chromatic dispersion
print("Chromatic broadening, 10 km at 1550 nm, DFB (0.1 nm): "
      f"{chromatic_broadening_ps(17, 0.1, 10):.1f} ps")
print("Chromatic broadening, 10 km at 1550 nm, FP (3 nm): "
      f"{chromatic_broadening_ps(17, 3, 10):.1f} ps")

# Rayleigh scattering ratio and optical frequency
print(f"Rayleigh scattering ratio, 850 nm vs 1550 nm: {(1550 / 850) ** 4:.2f}x")
print(f"Optical frequency: 1310 nm = {freq_thz(1310):.2f} THz, "
      f"1550 nm = {freq_thz(1550):.2f} THz")

# Fresnel reflection at a glass-air interface
r = fresnel_reflectance(1.468)
print(f"Fresnel reflection (glass to air, n = 1.468): {r * 100:.1f}% per surface, "
      f"return loss {-10 * math.log10(r):.2f} dB, "
      f"air-gap loss {-10 * math.log10((1 - r) ** 2):.2f} dB")

print(f"100 uW = {dbm(100e-6):.1f} dBm")

# Link budgets (illustrative transceiver values)
loss_sm = link_loss_db(8, 0.4, 2, 0.3, 4, 0.1)
bud_sm = power_budget_db(-8, -23)
print(f"SM link: loss {loss_sm:.1f} dB, power budget {bud_sm:.1f} dB, "
      f"headroom {bud_sm - loss_sm:.1f} dB")

loss_mm = link_loss_db(2.0, 1.5, 2, 0.5, 0, 0.1)
bud_mm = power_budget_db(-20, -31)
print(f"MM 100BASE-FX link: loss {loss_mm:.1f} dB, power budget {bud_mm:.1f} dB, "
      f"headroom {bud_mm - loss_mm:.1f} dB")

# OTDR event distance
print(f"OTDR echo of 80 us at group index 1.468: {otdr_distance_m(80e-6, 1.468):.1f} m")
```

**Output**



```
Step-index MM: critical angle 80.57 deg, NA 0.2425, acceptance half-angle 14.03 deg
Graded 50/125 (NA 0.200): acceptance half-angle 11.54 deg
Graded 50/125 at 850 nm: V = 36.96, approx modes = 342
SM (a = 4.0 um, NA 0.12): cutoff 1254.0 nm
SM V-number: 850 nm = 3.548, 1310 nm = 2.302, 1550 nm = 1.946
Step-index modal dispersion: 49.4 ns/km, NRZ limit at 1 km ~ 10.1 Mb/s
Graded-index (alpha = 2) modal dispersion: 61.7 ps/km (800x lower)
Chromatic broadening, 10 km at 1550 nm, DFB (0.1 nm): 17.0 ps
Chromatic broadening, 10 km at 1550 nm, FP (3 nm): 510.0 ps
Rayleigh scattering ratio, 850 nm vs 1550 nm: 11.06x
Optical frequency: 1310 nm = 228.85 THz, 1550 nm = 193.41 THz
Fresnel reflection (glass to air, n = 1.468): 3.6% per surface, return loss 14.44 dB, air-gap loss 0.32 dB
100 uW = -10.0 dBm
SM link: loss 4.2 dB, power budget 15.0 dB, headroom 10.8 dB
MM 100BASE-FX link: loss 4.0 dB, power budget 11.0 dB, headroom 7.0 dB
OTDR echo of 80 us at group index 1.468: 8168.7 m
```

The single-mode geometry (core radius 4.0 µm, NA 0.12) is illustrative and gives a cutoff below 1260 nm, so the fiber is single-mode at 1310 and 1550 nm but supports a few modes at 850 nm. The mode count is an approximation. The graded-index dispersion figure is the idealized theoretical value. Real fibers have profile imperfections, so published bandwidth values govern. The transceiver power levels are illustrative and not tied to a specific product.

### Selection Guidance

```mermaid
flowchart TD
    A["Define link: distance, data rate, environment"] --> B{"Reach beyond multimode limits, or WDM, or 40 km and longer?"}
    B -- Yes --> SM["Single-mode OS2 with LX, LR or ER class optics"]
    B -- No --> C{"Existing installed fiber plant?"}
    C -- Yes --> D["Match the installed fiber type and core size; never mix 50 and 62.5"]
    C -- No --> E{"Short link inside a building, cabinet, or machine line?"}
    E -- Yes --> MM["Multimode OM3 or OM4 with 850 nm VCSEL optics"]
    E -- No --> SM2["Single-mode OS2 as the default for new backbones"]
```

**Guidelines:**

- Choose **single-mode** for new plant backbones, links between buildings, rings, and anywhere future rate upgrades or reach growth is likely. Transceiver prices are close to multimode for many 1G and 10G parts.
- Choose **multimode OM3/OM4** for short, cost-sensitive links where 850 nm VCSEL optics and within-reach lengths apply.
- Choose **POF/PCF** only for very short links in electrically harsh machine areas where simple field termination is valued.
- Pair connector and polish type to the optics and use APC where return loss matters.
- Specify the cable construction for the environment (armor, high-flex, LSZH, outdoor-rated).

### Standards and References

- **IEC 60793-2-10:** multimode fiber product specifications (categories A1a, A1b)
- **IEC 60793-2-50:** single-mode fiber product specifications (B1.x, B6)
- **ITU-T G.651.1:** 50/125 multimode fiber for access networks
- **ITU-T G.652, G.655, G.657:** single-mode fiber families
- **IEC 60794 series:** optical fiber cables
- **IEC 61754 series and IEC 61300 series:** connector interfaces, tests, and end-face inspection
- **IEC 61280-4-1 and -4-2:** installed cable plant attenuation and OTDR measurement
- **TIA-568.3 and TIA-598:** optical fiber cabling components and color coding
- **TIA-526-14 and TIA-526-7:** multimode and single-mode installed-plant loss testing
- **ISO/IEC 11801 series and IEC 61918:** premises and industrial cabling classes (OM and OS grades)
- **IEEE 802.3:** Ethernet optical PHYs
- **SFF-8472 and related SFF specifications:** transceiver diagnostics and form factors
- **IEC 60825-1:** laser product safety; **IEC 60079-28:** optical radiation in explosive atmospheres

**Conclusion**

Optical fiber guides light in a silica core by total internal reflection. Multimode fiber, with a large core supporting many modes, favors low-cost 850 nm and 1300 nm optics for short links, while single-mode fiber, with one mode and negligible modal dispersion, serves long distances and high rates at 1310 nm and 1550 nm. Reach and reliability depend on attenuation, dispersion, correct fiber and optics matching, connector cleanliness and polish, and an adequate loss budget with margin. In industrial networks, fiber's immunity to electrical noise, galvanic isolation, and distance capability make it the preferred medium for backbones, rings, and electrically hostile areas. Specific reach and loss figures vary by fiber grade, optic vendor, and standard revision, so datasheets and current standards should govern designs.

**Related Topics**

- Fiber Optic Connectors, Splicing, and Termination Methods
- Optical Transceivers, SFP Form Factors, and Media Converters
- Plastic Optical Fiber and PCF in Industrial Applications
- Optical Link Budgets and OTDR Analysis
- CWDM, DWDM, and BiDi Wavelength Multiplexing
- Industrial Ethernet Ring Redundancy over Fiber
- Optical Fiber in Hazardous Areas and Intrinsic Safety
- Fiber Cable Types, Armoring, and Environmental Ratings
- Coaxial and Twinaxial Cable Alternatives for Short Links
- Structured Cabling Standards for Industrial Premises