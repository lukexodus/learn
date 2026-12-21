## Working Curve and Exposure Modeling


### Introduction and Scope

Vat photopolymerization (VPP) includes stereolithography (SLA, a scanned laser), digital light processing (DLP, a projected image), and masked or LCD stereolithography (MSLA, an LCD mask over a light panel). In each, patterned light turns a liquid photopolymer resin into a gel. The thickness of resin that gels in response to a given light dose is the **cure depth** $C_d$. The **working curve** is the empirical relationship between dose and cure depth. **Exposure modeling** uses that relationship, plus beam or pixel geometry, to compute exposure settings (scan speed, exposure time, gray level) and to predict dimensional outcomes.

The model has two resin parameters:

- **Penetration depth** $D_p$: the depth at which irradiance falls to $1/e$ (about 37%) of its surface value.
- **Critical exposure** $E_c$: the surface dose at which the resin just reaches its gel point at the surface.

**Key Points**

- The ideal working curve is $C_d=D_p\ln(E_0/E_c)$. Cure depth grows only logarithmically with dose, so each additional $D_p$ of depth costs a factor of $e\approx2.72$ more dose.
- Slope on a plot of $C_d$ versus $\ln E_0$ gives $D_p$, and the intercept at $C_d=0$ gives $E_c$.
- Exposure planning requires a target $C_d$ equal to the layer thickness plus an **overcure** margin that bonds the layer to the one before it.
- Lateral feature size follows the same threshold logic: the cured edge sits where the local dose equals $E_c$, so dose controls feature size as well as depth.
- The ideal model assumes a single wavelength, constant optical properties, no intensity dependence, and no scattering. Photobleaching, oxygen inhibition, reciprocity failure, filler scattering, and dark cure each break one of these assumptions.
- Numerical values in this reference are illustrative starting points. Always measure $D_p$ and $E_c$ at your own source, irradiance, temperature, and resin batch.

### Optical and Dose Fundamentals

#### Attenuation of Light in Resin

A resin that absorbs light attenuates it exponentially with depth (the Beer-Lambert law). The Napierian attenuation coefficient is:

$$\alpha=\ln(10)\,\varepsilon\,c\quad[\text{cm}^{-1}]$$

where $\varepsilon$ is the molar absorptivity (L·mol⁻¹·cm⁻¹, base 10) and $c$ is concentration (mol/L). When several species absorb (initiator, light absorber, dye, scattering particles), their contributions add:

$$\alpha_{tot}=\ln(10)\sum_i\varepsilon_i\,c_i+\mu_{s}$$

where $\mu_s$ is an effective scattering coefficient. The penetration depth is $D_p=1/\alpha_{tot}$ and irradiance follows:

$$I(z)=I_0\,e^{-z/D_p}$$

For a thin film of thickness $l$ with measured transmittance $T$ (reflection losses at the interfaces ignored):

$$D_p=\frac{l}{\ln(1/T)}$$

A 100 µm film with $T=0.45$ gives $D_p=100/\ln(1/0.45)\approx125\ \mu\text{m}$.

#### Dose, Irradiance, and Units

**Dose** (exposure) is the energy delivered per unit area. For a constant irradiance $I_0$ over time $t$:

$$E_0=I_0\,t$$

Irradiance is usually quoted in mW/cm² and dose in mJ/cm², and 1 mW·s = 1 mJ. Photon flux and photon energy relate to irradiance by $\phi_{ph}=I\lambda/(hcN_A)$ in einstein·cm⁻²·s⁻¹. At 405 nm one photon carries about $4.9\times10^{-19}$ J, so 10 mW/cm² corresponds to roughly $3.4\times10^{-8}$ einstein·cm⁻²·s⁻¹.

#### Threshold Concept

Gelation is a threshold event. Below a critical amount of reactive species (and monomer conversion, typically a few percent for multifunctional monomers), the resin stays liquid and washes away. Above it, a connected network forms and the material survives development. The working-curve model replaces the full kinetics with a single threshold dose $E_c$ at each point.

| Symbol | Meaning | Typical Unit |
| --- | --- | --- |
| $E_0$ | Surface dose (energy per area at the top of the exposed layer) | mJ/cm² |
| $E_c$ | Critical dose to gel at the surface | mJ/cm² |
| $D_p$ | Penetration depth, $1/\alpha_{tot}$ | µm |
| $C_d$ | Cure depth (thickness gelled) | µm |
| $h$ | Layer thickness | µm |
| $I_0$ | Surface irradiance | mW/cm² |
| $t_c$ | Critical exposure time, $E_c/I_0$ | s |

### The Jacobs Working Curve

#### Derivation

At depth $z$ the dose is:

$$E(z)=E_0\,e^{-z/D_p}$$

The resin gels where $E(z)\ge E_c$. The gel front sits at $z=C_d$, where $E(C_d)=E_c$:

$$E_0\,e^{-C_d/D_p}=E_c\;\Rightarrow\;C_d=D_p\ln\!\left(\frac{E_0}{E_c}\right)$$

Equivalent forms:

$$C_d=2.303\,D_p\log_{10}\!\left(\frac{E_0}{E_c}\right),\qquad C_d=D_p\ln\!\left(\frac{t}{t_c}\right)\ \text{(constant irradiance)}$$

Solving for the dose needed for a target depth:

$$E_0=E_c\,\exp\!\left(\frac{C_d}{D_p}\right),\qquad t=\frac{E_0}{I_0}$$

The working curve is a straight line on semilog axes, with slope $D_p$ and an x-intercept at $\ln E_c$. No gel forms for $E_0<E_c$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img">
<title>Dose Attenuation and Cure Depth (svg_diagram)</title>
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Dose Attenuation and Cure Depth (svg_diagram)</text>
<line x1="80" y1="340" x2="605" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#arrowAx)" />
<line x1="80" y1="340" x2="80" y2="44" stroke="#333333" stroke-width="2" marker-end="url(#arrowAx)" />
<line x1="80" y1="335" x2="80" y2="345" stroke="#333333" stroke-width="1.5" />
<line x1="205" y1="335" x2="205" y2="345" stroke="#333333" stroke-width="1.5" />
<line x1="330" y1="335" x2="330" y2="345" stroke="#333333" stroke-width="1.5" />
<line x1="455" y1="335" x2="455" y2="345" stroke="#333333" stroke-width="1.5" />
<line x1="580" y1="335" x2="580" y2="345" stroke="#333333" stroke-width="1.5" />
<text x="80" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0</text>
<text x="205" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">100</text>
<text x="330" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">200</text>
<text x="455" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">300</text>
<text x="580" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">400</text>
<text x="330" y="408" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Depth z below the surface (um)</text>
<text x="72" y="344" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0</text>
<text x="72" y="297" text-anchor="end" font-family="sans-serif" font-size="11" fill="#c0392b">Ec</text>
<text x="72" y="204" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">3 Ec</text>
<text x="72" y="64" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">6 Ec</text>
<text x="26" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 26 195)">Dose E(z)</text>
<polyline fill="none" stroke="#2a7f62" stroke-width="2.5" points="80,60 111.25,121.9 142.5,170.2 173.75,207.7 205,237 236.25,259.8 267.5,277.5 298.75,291.3 330,302.1 392.5,317 455,326.1 517.5,331.5 580,334.9" />
<polyline fill="none" stroke="#7a3fd1" stroke-width="2.5" points="80,200 111.25,231 142.5,255.1 173.75,273.9 205,288.5 236.25,299.9 267.5,308.8 330,321.1 392.5,328.5 455,333 517.5,335.8 580,337.4" />
<line x1="80" y1="293.3" x2="580" y2="293.3" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="217.3" y1="293.3" x2="217.3" y2="340" stroke="#7a3fd1" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="304" y1="293.3" x2="304" y2="340" stroke="#2a7f62" stroke-width="1.5" stroke-dasharray="4,3" />
<circle cx="217.3" cy="293.3" r="4.5" fill="#7a3fd1" />
<circle cx="304" cy="293.3" r="4.5" fill="#2a7f62" />
<text x="217" y="378" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7a3fd1">Cd = 110</text>
<text x="304" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2a7f62">Cd = 179</text>
<line x1="400" y1="86" x2="425" y2="86" stroke="#2a7f62" stroke-width="2.5" />
<text x="432" y="90" font-family="sans-serif" font-size="12" fill="#222222">E0 = 6 Ec</text>
<line x1="400" y1="108" x2="425" y2="108" stroke="#7a3fd1" stroke-width="2.5" />
<text x="432" y="112" font-family="sans-serif" font-size="12" fill="#222222">E0 = 3 Ec</text>
<line x1="400" y1="130" x2="425" y2="130" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="432" y="134" font-family="sans-serif" font-size="12" fill="#222222">gel threshold Ec</text>
<text x="400" y="162" font-family="sans-serif" font-size="11" fill="#444444">Dp = 100 um (illustrative)</text>
</svg>

The figure shows $E(z)=E_0e^{-z/D_p}$ for two surface doses. The gel front sits where each curve crosses the threshold $E_c$. Doubling the dose from $3E_c$ to $6E_c$ adds $D_p\ln2\approx69\ \mu\text{m}$ of depth.

#### Typical Parameter Ranges

| Resin Type | $D_p$ (typical order of magnitude) | $E_c$ (typical order of magnitude) |
| --- | --- | --- |
| Clear or lightly tinted acrylate resin with absorber | Tens to a few hundred µm | A few to a few tens of mJ/cm² |
| Unabsorbed, initiator-only resin | Several hundred µm to millimeters | Low (a few mJ/cm²) |
| Ceramic or metal-filled slurry | Tens of µm (scattering-limited) | Often higher, tens to hundreds of mJ/cm² |
| Hydrogel or bioresin with visible-light initiator | Hundreds of µm to millimeters | Varies widely with initiator and dose limits |

These ranges are indicative only. Values depend on wavelength, formulation, and measurement method.

### Sensitivity and Exposure Latitude

#### Depth Error from Dose Error

Differentiating the working curve gives:

$$\frac{dC_d}{d(\ln E_0)}=D_p\;\Rightarrow\;\Delta C_d\approx D_p\ln(1+\epsilon)$$

for a fractional dose error $\epsilon$. A resin with small $D_p$ is less sensitive to dose error, because a given percentage error produces a smaller absolute change in $C_d$.

#### Exposure Window

Define a minimum cure depth $C_{d,min}=h+\delta$ that ensures layer bonding (with $\delta$ a small overcure) and a maximum $C_{d,max}$ set by the tolerance on print-through or feature growth. The ratio of maximum to minimum allowed dose is:

$$\frac{E_{max}}{E_{min}}=\exp\!\left(\frac{C_{d,max}-C_{d,min}}{D_p}\right)$$

A smaller $D_p$ gives a wider dose window for a fixed depth tolerance.

#### Exposure Ratio

The ratio $E_0/E_c$ is a convenient design variable. A ratio near 1 leaves cure depth close to zero and very sensitive to small errors. A very large ratio causes overcure, light bleed, and feature growth. Practical ratios are usually a few times $E_c$ [Inference: commonly about 2 to 10, depending on layer height and $D_p$].

### Photoinitiator Concentration and Cure Depth

A **photoinitiator** (PI) absorbs the light and generates the radicals that start polymerization. Raising its concentration increases initiation rate but also increases $\alpha_{tot}$, which shortens $D_p$ (the inner filter effect). Consider a simplified resin where only the PI absorbs. Then:

$$D_p=\frac{1}{a\,c},\quad a=\ln(10)\,\varepsilon_{PI},\qquad E_c=\frac{K}{c}$$

Here $c$ is PI concentration and $K$ is a constant lumping quantum yield, inhibitor demand, and the radical amount needed at the gel point. This scaling assumes surface gelation requires a fixed number of initiation events and that initiation rate is proportional to $c$. The cure depth at a fixed dose $E_0$ becomes:

$$C_d(c)=\frac{1}{a\,c}\ln\!\left(\frac{E_0\,c}{K}\right)$$

Setting $dC_d/dc=0$ gives the optimum:

$$c_{opt}=\frac{e\,K}{E_0},\qquad C_{d,max}=D_p(c_{opt})=\frac{E_0}{e\,a\,K}$$

At the optimum $E_0/E_c=e$ and $C_d=D_p$. Loading PI above $c_{opt}$ reduces cure depth even though initiation is faster. When an absorber (a species that absorbs light without initiating) is added, $D_p$ shrinks while $E_c$ stays nearly unchanged to first order, because the surface irradiance is unaffected. The dose needed for a fixed depth then rises by:

$$\frac{E_0^{(abs)}}{E_0^{(no\ abs)}}=\exp\!\left[C_d\left(\frac{1}{D_p^{(abs)}}-\frac{1}{D_p^{(no\ abs)}}\right)\right]$$

### Relating the Critical Dose to Conversion and Inhibition

The threshold $E_c$ summarizes a kinetic process. A simple empirical dose-response model for monomer conversion $X$ with an inhibition induction dose $E_{ind}$ is:

$$X(E)=\begin{cases}0 & E\le E_{ind}\\X_\infty\left[1-e^{-(E-E_{ind})/E_k}\right] & E>E_{ind}\end{cases}$$

where $X_\infty$ is the final conversion and $E_k$ is a characteristic dose of the reaction. This is an empirical form, not a mechanistic one [Inference: real conversion curves are sigmoidal and intensity dependent]. Setting $X(E_c)=X_{gel}$:

$$E_c=E_{ind}-E_k\ln\!\left(1-\frac{X_{gel}}{X_\infty}\right)$$

The induction dose $E_{ind}$ represents the dose spent consuming oxygen and added inhibitors. Anything that raises $E_{ind}$ raises $E_c$ and therefore the dose needed for a given $C_d$.

**Example**

With $E_{ind}=4$ mJ/cm², $E_k=20$ mJ/cm², $X_{gel}=0.05$, and $X_\infty=0.8$:

$$E_c=4-20\ln(1-0.0625)=4+20(0.0645)\approx5.3\ \text{mJ/cm}^2$$

**Output**

About 4 of the 5.3 mJ/cm² critical dose goes to the inhibition induction period and only about 1.3 mJ/cm² to building the gel. Reducing dissolved oxygen or inhibitor content would lower $E_c$ substantially in this example, which is illustrative only.

### Laser Scanning Exposure Model (SLA)

#### Single Line

A laser spot with Gaussian irradiance profile of $1/e^2$ radius $W_0$ and power $P_L$ has peak irradiance $2P_L/(\pi W_0^2)$. Scanning at speed $v_s$ integrates the irradiance along the scan direction. The dose profile across the line (coordinate $y$ perpendicular to the scan) is:

$$E(y)=E_{max}\,e^{-2y^2/W_0^2},\qquad E_{max}=\sqrt{\frac{2}{\pi}}\,\frac{P_L}{W_0\,v_s}$$

Combining the lateral profile with Beer-Lambert attenuation, the local dose at $(y,z)$ is $E_{max}\,e^{-2y^2/W_0^2}e^{-z/D_p}$. Setting it equal to $E_c$ gives:

$$\frac{2y^2}{W_0^2}+\frac{z}{D_p}=\ln\!\left(\frac{E_{max}}{E_c}\right)=\frac{C_d}{D_p}$$

with $C_d=D_p\ln(E_{max}/E_c)$ the cure depth at the beam center. The cured cross-section is therefore a parabola. The half-width at depth $z$ is $y(z)=W_0\sqrt{(C_d-z)/(2D_p)}$, and the full cured line width at the surface is:

$$L_w=2W_0\sqrt{\frac{C_d}{2D_p}}$$

For a given $W_0$, deeper cure ($C_d$ large relative to $D_p$) means a wider line. The maximum scan speed that still gels the resin at the line center is $v_{max}=\sqrt{2/\pi}\,P_L/(W_0E_c)$.

#### Hatched Areas

To fill an area, the laser scans parallel lines at hatch spacing $s$. The mean areal dose is the total energy per unit length divided by the spacing:

$$E_0=\frac{P_L}{v_s\,s}$$

The line profile is a Gaussian with standard deviation $\sigma=W_0/2$. Summing Gaussians spaced by $s$ (Poisson summation) shows the residual relative dose ripple from hatching is approximately:

$$\frac{\Delta E}{E_0}\approx2\exp\!\left(-\frac{2\pi^2\sigma^2}{s^2}\right)$$

Hatch spacing of $s\le W_0$ gives ripple of about 1.4% or less. The required scan speed for a target areal dose follows directly: $v_s=P_L/(s\,E_0)$.

**Example**

```python
import math

# Illustrative laser parameters
P = 0.100        # W
W0 = 75e-4       # cm, 1/e^2 beam radius
v = 500.0        # cm/s (5 m/s), single-line scan speed
Dp, Ec = 120.0, 9.0   # um, mJ/cm^2

Emax = math.sqrt(2.0 / math.pi) * P / (W0 * v) * 1e3   # mJ/cm^2
Cd = Dp * math.log(Emax / Ec)
Lw = 2.0 * (W0 * 1e4) * math.sqrt(Cd / (2.0 * Dp))
v_max = math.sqrt(2.0 / math.pi) * P / (W0 * Ec * 1e-3) / 100.0

print(f"Peak line dose Emax = {Emax:.2f} mJ/cm^2")
print(f"Cure depth at beam center = {Cd:.1f} um")
print(f"Cured line width at surface = {Lw:.1f} um")
print(f"Maximum gelling scan speed = {v_max:.2f} m/s")

# Hatched fill for a target areal dose
s = 50e-4        # cm hatch spacing
E0 = 31.41e-3    # J/cm^2 target areal dose
sigma = W0 / 2.0
v_hatch = P / (s * E0)
ripple = 2.0 * math.exp(-2.0 * math.pi**2 * sigma**2 / s**2)
print(f"Scan speed for E0 = {E0 * 1e3:.1f} mJ/cm^2: {v_hatch / 100:.2f} m/s")
print(f"Relative dose ripple from hatching: {ripple * 100:.4f} %")
```

**Output**

```text
Peak line dose Emax = 21.28 mJ/cm^2
Cure depth at beam center = 103.2 um
Cured line width at surface = 98.4 um
Maximum gelling scan speed = 11.82 m/s
Scan speed for E0 = 31.4 mJ/cm^2: 6.37 m/s
Relative dose ripple from hatching: 0.0030 %
```

A single line cures about 103 µm deep and 98 µm wide, narrower than the 150 µm beam diameter because the threshold truncates the Gaussian tails. The hatched fill at 50 µm spacing is essentially uniform. Values are illustrative.

### Projection Exposure Model (DLP and LCD)

#### Dose Map

In projection systems the whole layer image is exposed at once. The surface dose map is the product of the irradiance map and the exposure time, with the binary or gray-level mask $M(x,y)$ blurred by the optical and scattering point spread function (PSF):

$$E_0(x,y)=t\,I(x,y)\,\big(M\circledast\text{PSF}\big)(x,y)$$

In three dimensions, the dose at depth $z$ is $E(x,y,z)=E_0(x,y)\,e^{-z/D_p}$, and the cured region is where $E(x,y,z)\ge E_c$. Cure depth varies across the layer through $C_d(x,y)=D_p\ln(E_0(x,y)/E_c)$.

#### Exposure Time for a Layer

For a layer of thickness $h$ with overcure $O_c$ at irradiance $I_0$:

$$C_d=h+O_c,\qquad E_0=E_c\exp\!\left(\frac{h+O_c}{D_p}\right),\qquad t=\frac{E_0}{I_0}$$

#### Irradiance Non-Uniformity

If the irradiance varies across the build area, one exposure time applies to the whole layer. Setting it from the dimmest region guarantees minimum bonding everywhere but overexposes brighter regions. The cure-depth spread between the brightest and dimmest regions is:

$$\Delta C_d=D_p\ln\!\left(\frac{I_{max}}{I_{min}}\right)$$

For $D_p=120\ \mu\text{m}$ and a 15% irradiance deficit ($I_{min}/I_{max}=0.85$), the spread is $120\ln(1/0.85)\approx19.5\ \mu\text{m}$. Compensation scales each pixel's gray level by $I_{min}/I(x,y)$, which equalizes dose at the cost of reducing the usable peak irradiance to $I_{min}$. Whether the pixel gray level maps linearly to dose depends on the panel and light engine [Unverified: linearity should be measured with a radiometer, not assumed].

#### Edge Placement Model

Consider the edge of a large exposed region (mask equal to 1 for $x<0$) blurred by a Gaussian PSF of standard deviation $\sigma$. The dose profile is $E_0\,\Phi(-x/\sigma)$, where $\Phi$ is the standard normal cumulative distribution. The cured edge sits where this equals $E_c$:

$$x_e=\sigma\,\Phi^{-1}\!\left(1-\frac{E_c}{E_0}\right)$$

A positive $x_e$ means the cured region grows outward past the nominal edge. At $E_0=2E_c$ the edge lands on the nominal position. Higher doses push edges outward and lower doses pull them inward. The formula applies to features much wider than $\sigma$. For narrow features, the PSF reduces peak dose and the full convolution must be evaluated.

```python
from scipy.stats import norm

sigma = 30.0  # um, combined optical blur and scattering (illustrative)
for ratio in (1.5, 2.0, 3.0, 4.0, 5.0):
    shift = sigma * norm.ppf(1.0 - 1.0 / ratio)
    print(f"E0/Ec = {ratio:3.1f}: edge shift = {shift:+6.2f} um per edge")
```

**Output**

```text
E0/Ec = 1.5: edge shift = -12.92 um per edge
E0/Ec = 2.0: edge shift =  +0.00 um per edge
E0/Ec = 3.0: edge shift = +12.92 um per edge
E0/Ec = 4.0: edge shift = +20.23 um per edge
E0/Ec = 5.0: edge shift = +25.25 um per edge
```

At $E_0/E_c=4$ a wide line grows by about 40 µm (two edges). This is why XY dimensional compensation and exposure ratio must be set together.

#### Layer Exposure Calculator

```python
import math

# Illustrative resin and printer values
Dp, Ec = 120.0, 9.0        # um, mJ/cm^2
h, overcure = 100.0, 50.0  # um
I0 = 5.0                   # mW/cm^2

Cd = h + overcure
E0 = Ec * math.exp(Cd / Dp)          # mJ/cm^2
t = E0 / I0                          # s
accum = 1.0 / (1.0 - math.exp(-h / Dp))
up = Dp * math.log(1.10)
down = Dp * math.log(0.90)

print(f"Target cure depth: {Cd:.1f} um")
print(f"Required dose: {E0:.1f} mJ/cm^2 (E0/Ec = {E0 / Ec:.2f})")
print(f"Exposure time at {I0:.0f} mW/cm^2: {t:.2f} s")
print(f"Accumulated-dose factor from later layers: {accum:.2f}")
print(f"Cd change for +10% dose: {up:+.1f} um")
print(f"Cd change for -10% dose: {down:+.1f} um")
```

**Output**

```text
Target cure depth: 150.0 um
Required dose: 31.4 mJ/cm^2 (E0/Ec = 3.49)
Exposure time at 5 mW/cm^2: 6.28 s
Accumulated-dose factor from later layers: 1.77
Cd change for +10% dose: +11.4 um
Cd change for -10% dose: -12.6 um
```

### Layer Accumulation and Print-Through

#### Accumulated Dose

Material that has already gelled keeps receiving light whenever later layers expose the same footprint, because the light must pass through newer layers to reach older ones. An element at depth $d$ below the surface of the layer being exposed will lie at depths $d+h$, $d+2h$, and so on during subsequent layers. If the intervening material attenuates light like the liquid resin (an assumption: [Inference] cured polymer absorbance may differ), the total dose it receives from an unlimited stack of same-footprint layers is a geometric series:

$$D(d)=E_0\,e^{-d/D_p}\sum_{j=0}^{\infty}e^{-jh/D_p}=\frac{E_0\,e^{-d/D_p}}{1-e^{-h/D_p}}$$

For $h=100\ \mu\text{m}$ and $D_p=120\ \mu\text{m}$ the factor is about 1.77. For thin layers ($h\ll D_p$) the factor is approximately $D_p/h$, so accumulated dose becomes much larger than a single exposure. Accumulation improves interlayer bonding and is part of why post-cure conversion is higher in the interior of solid regions.

#### Print-Through

When $C_d>h$, cure extends beyond the intended layer in the direction light travels. Where that region contains liquid resin, unwanted gelation appears:

- In **top-down** (laser SLA) printing, light enters from the top, so excess cure appears below downward-facing surfaces (overhangs).
- In **bottom-up** printing, light enters through the window and excess cure appears in liquid-filled cavities or channels lying beyond the current layer.

Print-through is controlled by shortening $D_p$ with an absorber, limiting dose, and, where fine internal features are required, using thinner layers.

### Deviations from the Ideal Model

The ideal working curve is a first-order description. Each effect below changes the shape of the measured curve or the interpretation of its parameters.

| Effect | Cause | Consequence for the Working Curve |
| --- | --- | --- |
| Photobleaching | Initiator photoproducts absorb less than the initiator | $D_p$ grows during exposure and the semilog curve bends upward at long exposures |
| Reciprocity failure | Rate depends on irradiance, not only dose | $E_c$ and apparent slope depend on irradiance and exposure time |
| Oxygen inhibition | Dissolved oxygen consumes radicals | Adds an induction dose to $E_c$, larger for thin layers and low irradiance |
| Polychromatic source | LED bandwidth spans a range of absorptivities | Attenuation is a sum of exponentials, so $D_p$ increases with depth |
| Scattering (filled resins) | Particles scatter light | Shorter $D_p$ and wider lateral spread |
| Temperature | Reaction rates and viscosity change | $E_c$ drifts with operating temperature |
| Dark cure (cationic or hybrid resins) | Long-lived active centers keep reacting | Measured $C_d$ depends on the delay before measurement |

#### Reciprocity and Intensity Dependence

For crosslinking acrylates, polymerization rate often scales as $I^{\beta}$ with an exponent between about 0.5 and 1 [Inference: the exponent is formulation dependent and must be measured]. Suppose gelation occurs at a threshold of an effective dose $G=I^{\beta}t$ equal to $G_c$. Local irradiance at depth is $I(z)=I_0e^{-z/D_p}$, so gelation at $z=C_d$ gives:

$$C_d=\frac{D_p}{\beta}\ln\!\left(\frac{I_0^{\beta}\,t}{G_c}\right)$$

Two experiments therefore yield different slopes:

- Varying **irradiance** at fixed exposure time gives slope $D_p$ per unit $\ln I_0$.
- Varying **exposure time** at fixed irradiance gives slope $D_p/\beta$ per unit $\ln t$, which exceeds $D_p$ when $\beta<1$.

Measure the working curve using the same irradiance and exposure times that the printer will use.

#### Photobleaching

If initiator consumption has quantum yield $\Phi_b$, the local initiator concentration $c_{PI}$ and photoproduct concentration $c_{pp}$ evolve as:

$$\frac{\partial c_{PI}}{\partial t}=-\Phi_b\,\ln(10)\,\varepsilon_{PI}\,c_{PI}\,\phi_{ph}(z,t)\times1000,\qquad \alpha(z,t)=\ln(10)\left[\varepsilon_{PI}c_{PI}+\varepsilon_{pp}c_{pp}\right]$$

where $\phi_{ph}$ is the local photon flux (einstein·cm⁻²·s⁻¹), the factor 1000 converts cm³ to L, and $\phi_{ph}(z,t)=\phi_0\exp\!\big(-\int_0^z\alpha\,dz'\big)$. Radical generation per unit volume is $2\Phi_i\ln(10)\varepsilon_{PI}c_{PI}\phi_{ph}\times1000$, and the resin gels where the accumulated radical generation reaches a threshold $G_{gel}$. The following script integrates this model numerically.

```python
import numpy as np

LN10 = np.log(10.0)
H, C_LIGHT, N_A = 6.626e-34, 2.998e8, 6.022e23

# Illustrative parameters (not measured for any specific resin)
lam = 405e-9
irr = 20e-3                     # W/cm^2
eps_pi, eps_pp = 1500.0, 150.0  # L/(mol cm): initiator and photoproduct at 405 nm
c0 = 0.02                       # mol/L initial initiator
phi_bleach = 0.3                # initiator consumption quantum yield
phi_init = 0.5                  # effective initiation quantum yield
G_gel = 1.0e-3                  # mol/L radicals generated at the gel point
dz, nz, dt = 5e-4, 300, 0.05    # cm, cells, s

flux0 = irr / (H * C_LIGHT / lam) / N_A      # einstein/(cm^2 s)
z = (np.arange(nz) + 0.5) * dz               # cm

def cure_depth_vs_time(times, bleaching=True):
    c = np.full(nz, c0)
    G = np.zeros(nz)
    t, out = 0.0, []
    for t_end in sorted(times):
        while t < t_end - 1e-12:
            alpha = LN10 * (eps_pi * c + eps_pp * (c0 - c))      # 1/cm
            tau = np.cumsum(alpha * dz) - 0.5 * alpha * dz
            flux = flux0 * np.exp(-tau)
            absorb_pi = LN10 * eps_pi * c * flux * 1000.0        # mol/(L s)
            G += 2.0 * phi_init * absorb_pi * dt
            if bleaching:
                c = np.maximum(c - phi_bleach * absorb_pi * dt, 0.0)
            t += dt
        cured = np.nonzero(G >= G_gel)[0]
        out.append(z[cured.max()] * 1e4 if cured.size else 0.0)  # um
    return out

times = [0.5, 1, 2, 5, 10, 20, 30]
cd_b = cure_depth_vs_time(times, True)
cd_n = cure_depth_vs_time(times, False)
for t, a, b in zip(times, cd_b, cd_n):
    print(f"t={t:5.1f} s  Cd(bleaching)={a:6.0f} um  Cd(no bleaching)={b:6.0f} um")
```

**Output**

Exact numbers depend on the illustrative parameters, so none are quoted here. The qualitative result is that without bleaching, $C_d$ rises by a constant increment per doubling of exposure time (a straight line on a semilog plot, with slope equal to the Beer-Lambert $D_p$ of the starting resin). With bleaching, the two curves coincide at short times, then the bleaching curve rises above the other and its semilog slope increases, because a bleached zone behind a moving front becomes more transparent and the front advances roughly linearly in time once the surface initiator is depleted. The explicit time step must stay small relative to the surface bleaching time, and the depth grid limits resolution to the cell size (5 µm here).

#### Polychromatic Sources

An LED has a spectral bandwidth of order 10 to 20 nm, and initiator absorption can fall steeply across that range. With normalized source spectrum $S(\lambda)$:

$$I(z)=I_0\int S(\lambda)\,e^{-\alpha(\lambda)z}\,d\lambda$$

Wavelengths with lower $\alpha$ penetrate deeper, so the local penetration depth, $-\left(\frac{d\ln I}{dz}\right)^{-1}$, increases with depth and a single exponential describes only a limited depth range. LED peak wavelength also drifts with junction temperature, shifting the fraction of light absorbed [Unverified: magnitude depends on the specific LED and cooling].

#### Scattering in Filled Resins

Ceramic and other particle-filled resins scatter light, so the effective $D_p$ is much shorter and the cured region spreads laterally. The Griffith-Halloran model gives:

$$D_p\approx\frac{2\,d_{50}}{3\,Q\,\phi}\,\frac{n_0^2}{\Delta n^2}$$

where $d_{50}$ is median particle diameter, $\phi$ is solids volume fraction, $n_0$ is the resin refractive index, $\Delta n$ is the particle-resin index difference, and $Q$ is a scattering efficiency factor of order unity that is size and wavelength dependent (usually fitted). For alumina ($n\approx1.77$) in an acrylate ($n_0\approx1.50$), $d_{50}=0.5\ \mu\text{m}$, $\phi=0.40$, and an assumed $Q=1$, the estimate is $D_p\approx26\ \mu\text{m}$. The result is only as reliable as the assumed $Q$. Index matching or smaller loading increases $D_p$.

### Calibration and Fitting

#### Measurement Procedure

1. Measure the source irradiance at the resin surface plane with a calibrated radiometer. Map it across the build area for projection systems.
2. Place a thin layer of resin on a transparent substrate, or use a shallow vat.
3. Expose a series of areas at known doses spanning below to well above the expected printing dose (a geometric series such as doubling is efficient on a semilog plot).
4. Remove uncured resin with solvent (typically isopropanol) and dry gently without damaging soft gel.
5. Measure the cured thickness with a micrometer, profilometer, or optical method.
6. Fit $C_d$ against $\ln E_0$, then extract $D_p$ (slope) and $E_c$ (intercept).

```python
import numpy as np

# Dose series (mJ/cm^2) and measured cured thickness (um); illustrative values
E0 = np.array([10, 20, 40, 80, 160], dtype=float)
Cd = np.array([12.6, 95.8, 179.0, 262.2, 345.4])

x = np.log(E0)
slope, intercept = np.polyfit(x, Cd, 1)
Dp = slope
Ec = np.exp(-intercept / slope)
pred = slope * x + intercept
r2 = 1 - np.sum((Cd - pred) ** 2) / np.sum((Cd - Cd.mean()) ** 2)

print(f"Dp = {Dp:.0f} um")
print(f"Ec = {Ec:.1f} mJ/cm^2")
print(f"R^2 = {r2:.4f}")
```

**Output**

```text
Dp = 120 um
Ec = 9.0 mJ/cm^2
R^2 = 1.0000
```

#### Sources of Error

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Soft, partially gelled material compressed by the thickness gauge | Underestimates $C_d$ | Use non-contact measurement, or post-cure gently before measuring |
| Incomplete washing | Overestimates $C_d$ | Standardize wash time and solvent |
| Definition of "cured" (gel point versus handleable) | Shifts $E_c$ | Define the criterion and keep it constant |
| Irradiance miscalibration | Scales every dose, shifting $E_c$ but not $D_p$ | Calibrate the radiometer at the source wavelength |
| Oxygen resupply in shallow, open films | Raises apparent $E_c$ | Match the oxygen environment of the real process |
| Fitting outside the printing dose range | Biased by bleaching or saturation | Fit only the range used in printing |
| Resin aging, temperature drift | Parameters shift between sessions | Re-measure regularly, record temperature |
| Dark cure delay | Changes measured thickness | Report and fix the delay before measurement |

#### Complementary Techniques

| Technique | Measures | Use |
| --- | --- | --- |
| UV-vis spectroscopy | $\varepsilon(\lambda)$ and $D_p$ from transmittance | Prediction of $D_p$, tracking bleaching |
| Calibrated radiometer | Irradiance and uniformity | Dose calculation and uniformity compensation |
| Photorheology | Storage and loss moduli during exposure | Gel dose $E_c$ independent of washing |
| Real-time FTIR or photo-DSC | Conversion and heat release | Kinetics behind $E_c$, reciprocity checks |
| Resolution and dimensional test prints | Feature growth and bonding | Final validation of exposure and XY compensation |

### Workflow

```mermaid
flowchart TD
    A["Measure irradiance and spectrum of the source"] --> B["Measure transmittance for a Dp estimate"]
    A --> C["Expose a dose series on thin resin layers"]
    C --> D["Measure cured thickness Cd"]
    D --> E["Fit Cd versus ln E0: slope Dp, intercept Ec"]
    B --> E
    E --> F{"Fit linear over the printing dose range?"}
    F -->|"No"| G["Use extended model: bleaching, reciprocity, scattering"]
    F -->|"Yes"| H["Compute exposure: E0 = Ec exp((h + overcure) / Dp)"]
    G --> H
    H --> I["Apply uniformity, edge and accumulation corrections"]
    I --> J["Print calibration targets"]
    J --> K{"Dimensions and bonding within tolerance?"}
    K -->|"No"| C
    K -->|"Yes"| L["Lock exposure profile and monitor drift"]
```

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Layers delaminate or peel apart | $C_d$ below $h$ plus overcure | Increase dose, check irradiance, re-measure $E_c$ |
| Internal channels or cavities fill with cured resin | $D_p$ too long, dose too high | Add absorber, reduce dose, use thinner layers |
| Fine features swollen or merged | High $E_0/E_c$, light scattering | Lower exposure ratio, add absorber, apply XY compensation |
| Dimensions shrink at low dose | $E_0/E_c$ below about 2 for wide features | Raise dose until edges land on nominal |
| Cure depth shallower than predicted | Wavelength mismatch, PI above optimum, oxygen inhibition | Check source spectrum against PI absorption, reduce PI, reduce oxygen |
| Cure deeper than predicted at long exposure | Photobleaching | Fit the working curve over the printing dose range |
| Uneven cure across the build plate | Irradiance non-uniformity | Map irradiance, apply per-pixel gray compensation |
| Working curve changes between sessions | Source drift, resin aging, temperature | Recalibrate irradiance, store resin dark and cool, re-measure |
| Different $D_p$ from time and intensity sweeps | Reciprocity failure | Calibrate at the operating irradiance and exposure times |
| Parts keep changing size after printing (cationic or hybrid resin) | Dark cure | Control post-cure and wait before measuring |

### Safety Considerations

- **Optical radiation:** UV-A and violet (405 nm) light can injure eyes and skin, and high-intensity violet and blue sources can damage the retina. Use enclosures, interlocks, and rated eye protection during radiometry and exposure testing.
- **Lasers:** scanned laser systems are typically hazardous classes of laser. Follow the manufacturer's interlocks and applicable laser-safety standards.
- **Resins:** acrylate monomers are skin sensitizers, and thin nitrile gloves are permeated quickly, so change gloves after contact.
- **Waste:** fully cure waste resin and test samples under a light source before disposal where regulations allow.
- **Solvents:** isopropanol and other wash solvents are flammable, so keep ignition sources away and ventilate.

**Conclusion**

The Jacobs working curve $C_d=D_p\ln(E_0/E_c)$ connects resin optics ($D_p$) and chemistry ($E_c$) to practical exposure settings. In laser SLA, $E_0=P_L/(v_s s)$ for hatched areas and the Gaussian profile predicts line width. In DLP and LCD printing, exposure time follows from $E_c$, $D_p$, layer height, and overcure, while dose uniformity and the edge-placement relation control XY accuracy. Real resins deviate from the ideal curve through photobleaching, reciprocity failure, oxygen inhibition, spectral bandwidth, scattering, temperature, and dark cure, so reliable exposure modeling relies on measuring the curve under actual printing conditions and validating with test prints.

**Related Topics**

- Photoinitiator selection and absorption matching to light sources
- Light absorber and inhibitor design for resolution control
- Radical and cationic photopolymerization kinetics
- Photorheology and gel point determination
- Light engine design, LED spectra, and irradiance uniformity mapping
- Gray-scale and anti-aliasing exposure strategies in DLP and LCD printers
- XY dimensional compensation and calibration artifacts
- Oxygen-permeable windows and dead-zone thickness in continuous processes
- Ceramic and metal slurry photopolymerization (scattering and index matching)
- Post-cure kinetics and dark-cure management