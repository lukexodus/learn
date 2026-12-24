## Photoinitiators, Absorbers and Cure Depth


### Introduction and Scope

Vat photopolymerization (VPP) includes stereolithography (SLA), digital light processing (DLP), masked or LCD stereolithography (MSLA), and continuous liquid interface production (CLIP). In each, patterned light solidifies a liquid photopolymer resin. A vat resin is a designed optical system as well as a chemical one. Four components control how deep and how sharply light cures the resin:

- **Photoinitiator (PI):** absorbs light and generates the reactive species (radicals, or acid in cationic systems) that start polymerization.
- **Light absorber (light blocker):** absorbs light without initiating polymerization, which shortens the penetration depth and confines curing to the intended layer.
- **Inhibitor:** scavenges reactive species and raises the dose needed before gelation begins.
- **Monomers and oligomers:** the polymerizable matrix, which contributes its own small absorbance and scattering.

Three coupled quantities link these components to print behavior:

- **Penetration depth** $D_p$: the depth at which irradiance falls to $1/e$ of its surface value.
- **Critical exposure dose** $E_c$: the surface dose at which the resin just reaches its gel point.
- **Cure depth** $C_d$: the thickness of resin that gels for a given dose.

A refresher on the chemistry: a **Type I** photoinitiator cleaves into radicals on absorbing a photon, a **Type II** photoinitiator abstracts a hydrogen atom or an electron from a co-initiator (usually an amine) to make radicals, and a **photoacid generator (PAG)** releases a strong Brønsted acid that opens epoxide or oxetane rings in cationic systems.

**Key Points**

- The initiator must absorb at the emission wavelength of the light source. A PI with no absorption at the source wavelength generates nothing.
- $D_p$ is set by the total absorption of all species, while $E_c$ is set mainly by how efficiently photons at the surface become initiating species and by what consumes them (oxygen, inhibitors).
- Adding an absorber shortens $D_p$ and leaves $E_c$ nearly unchanged to first order. It improves resolution and prevents print-through, and the cost is a longer exposure.
- Every dose needed to cure one extra $D_p$ of depth is larger by a factor of $e\approx2.72$, so cure depth grows only logarithmically with dose.
- Numerical values in this reference (absorptivities, quantum yields, loadings) are typical or illustrative starting points. Verify against supplier spectra and measured working curves.

### Photoinitiator Fundamentals

#### Photon Absorption and Initiation Efficiency

A photon of wavelength $\lambda$ carries $E_{photon}=hc/\lambda$. At 405 nm this is about $4.90\times10^{-19}$ J (3.06 eV). Absorbance of a species with molar absorptivity $\varepsilon$ (L·mol⁻¹·cm⁻¹, base-10) at concentration $c$ (mol/L) over a path length $l$ (cm) is:

$$A=\varepsilon\,c\,l$$

The Napierian attenuation coefficient used in light-penetration models is:

$$\alpha=\ln(10)\,\varepsilon\,c\quad[\text{cm}^{-1}]$$

The **quantum yield** $\Phi$ is the number of events per photon absorbed. For initiation, the effective quantum yield $\Phi_i$ is the fraction of absorbed photons that produce radicals able to start a chain, after cage recombination and excited-state quenching are subtracted. For a Type I initiator the radical generation rate per unit volume at local irradiance is:

$$R_i=2\,\Phi_i\,\alpha_{PI}\,\phi_{ph}$$

where $\alpha_{PI}$ is the attenuation coefficient of the initiator alone and $\phi_{ph}$ is the local photon flux (einstein·cm⁻²·s⁻¹, with a factor of 1000 to convert cm³ to L when working in mol/L). The factor 2 reflects two radicals per cleavage and falls toward 1 if only one fragment initiates efficiently.

#### Selection Criteria

| Criterion | Why It Matters |
| --- | --- |
| Absorption overlap with source | Determines how many photons are used at all |
| Molar absorptivity $\varepsilon$ at the source wavelength | Sets $D_p$ contribution and the loading needed |
| Quantum yield of radical (or acid) formation | Sets initiation efficiency per absorbed photon |
| Reactivity of the radicals toward monomer | Phosphinoyl and benzoyl radicals add to acrylates rapidly, while some radicals mostly terminate or abstract hydrogen |
| Photobleaching | Photoproducts that absorb less open the resin to deeper cure during exposure |
| Solubility and crystallinity | Poorly soluble powders (BAPO) limit loading and cause haze |
| Color of initiator and photoproducts | Yellowing of green and finished parts |
| Toxicity, regulatory status, extractables | Critical for biomedical, dental, and consumer parts |
| Compatibility | Amines and basic additives destroy photoacids, and oxygen suppresses radical initiation |

#### Common Photoinitiators for Vat Photopolymerization

| Initiator | Class | Approximate Absorption Useful for VPP | Absorption at 405 nm | Notes |
| --- | --- | --- | --- | --- |
| TPO (diphenyl(2,4,6-trimethylbenzoyl)phosphine oxide) | I | About 350–420 nm, peak near 380 nm | Weak to moderate (tail) | Photobleaches, widely used at 385–405 nm |
| TPO-L (ethyl ester analogue) | I | To about 410 nm | Weak | Liquid, easier to dissolve |
| BAPO (Irgacure 819) | I | To about 450 nm | Moderate to strong | Two acylphosphinoyl groups, strong bleaching, limited solubility |
| LAP (lithium phenyl-2,4,6-trimethylbenzoylphosphinate) | I | To about 420 nm | Weak, on the order of tens of L·mol⁻¹·cm⁻¹ | Water soluble, standard for hydrogels |
| Irgacure 184 | I | Below about 360 nm | Negligible | Suitable only for 355–365 nm sources |
| DMPA (Irgacure 651) | I | Up to about 390 nm | Negligible | Common for 365 nm |
| Irgacure 2959 | I | Peak near 274 nm, very weak above 330 nm | Negligible | Water compatible, low-dose bioresins with UV |
| Acylgermanes (e.g., dibenzoyl germanium derivatives) | I | To about 450 nm | Strong | Visible-light initiators with strong bleaching, cost is higher |
| Camphorquinone + amine | II | Peak near 468 nm | Weak | Blue-light cure, dental resins |
| ITX + amine | II | To about 400 nm | Moderate | Also used as a sensitizer for onium salts |
| Sulfonium or iodonium PAG + sensitizer | Cationic | Below about 350 nm unsensitized | Requires sensitizer or radical promotion | Used in epoxide and oxetane hybrid resins |

Absorption ranges are approximate and depend on solvent and concentration. Check the supplier's absorption spectrum for the exact wavelength of your source.

#### Typical Loadings

Practical PI loadings are in the range of about 0.1–3 wt%, with VPP resins at 365–405 nm often in the lower part of that range. High loading is counterproductive past an optimum because the surface layer absorbs light that would otherwise reach deeper (the **inner filter effect**).

#### Photobleaching

Many acylphosphine oxide and acylgermane initiators produce photoproducts that absorb less than the parent compound. As the PI is consumed near the surface, the resin becomes more transparent and the effective penetration depth increases during exposure. In the optically thin limit the local PI depletion rate is:

$$\frac{\partial [PI]}{\partial t}=-\Phi_{PI}\,\ln(10)\,\varepsilon_{PI}\,[PI]\,\phi_{ph}\times1000$$

where the factor of 1000 converts the units when $\varepsilon$ is in L·mol⁻¹·cm⁻¹ and $\phi_{ph}$ in einstein·cm⁻²·s⁻¹. The characteristic bleaching time at the surface is:

$$t_b=\frac{1}{1000\,\Phi_{PI}\,\ln(10)\,\varepsilon_{PI}\,\phi_{ph}}$$

**Example**

Take $\varepsilon_{PI}=1000$ L·mol⁻¹·cm⁻¹, $\Phi_{PI}=0.5$, and an irradiance of 100 mW/cm² at 405 nm. The photon flux is $\phi_{ph}=0.1/(4.905\times10^{-19}\times6.022\times10^{23})\approx3.39\times10^{-7}$ einstein·cm⁻²·s⁻¹, so:

$$t_b=\frac{1}{1000\times0.5\times2.3026\times1000\times3.39\times10^{-7}}\approx2.6\ \text{s}$$

**Output**

The surface PI is depleted on a timescale of a few seconds, comparable to a typical layer exposure. Bleaching is therefore significant for high-absorptivity initiators at high irradiance. For a low-absorptivity initiator ($\varepsilon\approx100$) at 10 mW/cm², $t_b$ is of order 260 s and bleaching is negligible within one layer exposure. Values are illustrative.

### Light Absorbers

#### Purpose and Mechanism

An absorber competes with the PI for photons without generating initiating species. Its purpose is optical control:

- **Shorten $D_p$** so that curing stays within the intended layer and does not print through into unexposed regions.
- **Sharpen lateral resolution** by absorbing scattered and stray light that would cure regions outside the pattern (light bleed).
- **Widen the usable exposure window** by making $C_d$ less sensitive to dose, since a smaller $D_p$ means a given dose error changes $C_d$ by less in absolute terms.

The cost is that more dose is needed for the same $C_d$, as quantified in the working-curve model below.

#### Types of Absorbers

| Type | Examples | Approximate Behavior | Notes |
| --- | --- | --- | --- |
| Hydroxyphenyl benzotriazole UV absorbers | Tinuvin 326, 327, 328 and related | Strong absorption in UV-A, falling off near 380–400 nm | Good for 365 nm, weak at 405 nm. Photostable and also protect cured parts from weathering |
| Hydroxyphenyl triazine UV absorbers | Tinuvin 400, 479 and related | Strong UV-A with extended tail | Higher photostability |
| Benzoxazole-thiophene optical brighteners | 2,5-thiophenediylbis(5-tert-butylbenzoxazole) | Strong absorption in 340–400 nm region with a tail toward 405 nm | Commonly used as 385–405 nm absorber. Fluoresces blue, so some absorbed energy is re-emitted at longer wavelength [Inference: this re-emission may add a small diffuse light contribution] |
| Azo and other organic dyes | Sudan-type azo dyes, yellow and orange dyes | Broad absorption across violet and blue | Some azo dyes are toxic or restricted, so check the SDS. May photobleach, which changes $D_p$ during exposure |
| Food and cosmetic dyes | Tartrazine and related | Absorption in the violet-blue (peak near 425 nm for tartrazine) | Used in water-based hydrogel resins where biocompatibility matters |
| Pigments and carbon black | Carbon black, titanium dioxide, colored pigments | Broadband absorption and scattering | Strong shortening of $D_p$, scattering also widens the light distribution, so used for colored or opaque resins |

#### Absorber Selection Rules

- **Overlap** with the source spectrum, especially at the wavelength of peak irradiance.
- **Photostability:** a photobleaching absorber lets $D_p$ drift during the exposure.
- **No initiating or inhibiting side reactions:** some dyes quench radicals or excited states and shift $E_c$.
- **Compatibility with cationic cure:** basic or amine-containing absorbers, and hindered amine light stabilizers (HALS), neutralize photoacid and can stop cationic polymerization.
- **Color:** the absorber stays in the cured part and tints it.
- **Migration and extractables:** low-molecular-weight dyes can leach, which matters for biomedical, dental, and food-contact parts.

#### Absorbers Versus Inhibitors

Absorbers and inhibitors both improve resolution but act differently:

| Property | Absorber | Inhibitor |
| --- | --- | --- |
| Effect on $D_p$ | Shortens it | None |
| Effect on $E_c$ | Little change to first order | Raises it |
| Effect on $C_d$ at fixed dose | Reduces it by shortening $D_p$ | Reduces it by raising $E_c$ |
| Spatial effect | Cuts off light at depth | Creates a dose threshold that suppresses low-dose scattered light |
| Typical species | Dyes, benzotriazoles, brighteners | Phenolics (MEHQ, BHT), phenothiazine, nitroxides, dissolved oxygen |

A combination is common. An absorber controls depth, and a small amount of inhibitor provides a sharper dose threshold and improves shelf stability.

### Cure Depth Theory

#### Attenuation in a Multi-Component Resin

When several species absorb at the source wavelength, their attenuation coefficients add:

$$\alpha_{tot}=\ln(10)\sum_i\varepsilon_i\,c_i+\mu_{eff}$$

where $\mu_{eff}$ is an effective attenuation from scattering (filled resins) and the sum runs over the PI, absorber, dyes, and any absorbing monomers. The penetration depth is the inverse:

$$D_p=\frac{1}{\alpha_{tot}}$$

Irradiance then decays by Beer-Lambert attenuation:

$$I(z)=I_0\,e^{-z/D_p}$$

For a resin of unknown composition, $D_p$ can be measured from the transmittance $T$ of a thin film of known thickness $l$:

$$D_p=\frac{l}{\ln(1/T)}=\frac{l}{\ln(10)\,A}$$

#### The Jacobs Working Curve

The dose at depth $z$ for a total surface dose $E_0=I_0\,t$ is $E(z)=E_0\,e^{-z/D_p}$. The resin gels where $E(z)$ reaches the critical dose $E_c$. Setting $E(C_d)=E_c$ and solving gives the **Jacobs working curve**:

$$C_d=D_p\,\ln\!\left(\frac{E_0}{E_c}\right)$$

Plotting $C_d$ against $\ln E_0$ gives a straight line with slope $D_p$ and an x-intercept at $\ln E_c$ (where $C_d=0$). The required dose for a target depth is:

$$E_0=E_c\,\exp\!\left(\frac{C_d}{D_p}\right)$$

The exposure time at irradiance $I_0$ is then $t=E_0/I_0$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img">
<title>Jacobs Working Curve (svg_diagram)</title>
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Jacobs Working Curve (svg_diagram)</text>
<line x1="80" y1="360" x2="600" y2="360" stroke="#333333" stroke-width="2" marker-end="url(#arrowGrey)" />
<line x1="80" y1="360" x2="80" y2="50" stroke="#333333" stroke-width="2" marker-end="url(#arrowGrey)" />
<line x1="80" y1="355" x2="80" y2="365" stroke="#333333" stroke-width="1.5" />
<line x1="246.7" y1="355" x2="246.7" y2="365" stroke="#333333" stroke-width="1.5" />
<line x1="413.3" y1="355" x2="413.3" y2="365" stroke="#333333" stroke-width="1.5" />
<line x1="580" y1="355" x2="580" y2="365" stroke="#333333" stroke-width="1.5" />
<text x="80" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">1</text>
<text x="246.7" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">10</text>
<text x="413.3" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">100</text>
<text x="580" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">1000</text>
<text x="330" y="406" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Surface dose E0 (mJ/cm2, log scale)</text>
<text x="70" y="364" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0</text>
<text x="70" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">100</text>
<text x="70" y="244" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">200</text>
<text x="70" y="184" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">300</text>
<text x="70" y="124" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">400</text>
<text x="70" y="64" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">500</text>
<text x="22" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 22 205)">Cure depth Cd (um)</text>
<line x1="230.5" y1="360" x2="580" y2="70.8" stroke="#7a3fd1" stroke-width="2.5" />
<circle cx="246.7" cy="348" r="4" fill="#7a3fd1" />
<circle cx="296.8" cy="303" r="4" fill="#7a3fd1" />
<circle cx="363.2" cy="253" r="4" fill="#7a3fd1" />
<circle cx="463.5" cy="164" r="4" fill="#7a3fd1" />
<circle cx="529.8" cy="114" r="4" fill="#7a3fd1" />
<circle cx="230.5" cy="360" r="5" fill="#ffffff" stroke="#c0392b" stroke-width="2" />
<text x="232" y="344" font-family="sans-serif" font-size="12" fill="#c0392b">Ec (Cd = 0)</text>
<line x1="80" y1="270" x2="339.1" y2="270" stroke="#2a7f62" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="339.1" y1="270" x2="339.1" y2="360" stroke="#2a7f62" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="339.1" cy="270" r="4" fill="#2a7f62" />
<text x="90" y="262" font-family="sans-serif" font-size="11" fill="#2a7f62">target Cd (layer + overcure)</text>
<text x="344" y="350" font-family="sans-serif" font-size="11" fill="#2a7f62">required E0</text>
<text x="500" y="196" font-family="sans-serif" font-size="12" fill="#7a3fd1">slope = Dp</text>
<text x="500" y="212" font-family="sans-serif" font-size="11" fill="#7a3fd1">(per ln unit of dose)</text>
</svg>

#### Optimum Photoinitiator Concentration

If only the PI absorbs, both $D_p$ and $E_c$ depend on its concentration $c$. Using the scaling model:

$$D_p=\frac{1}{a\,c},\quad a=\ln(10)\,\varepsilon_{PI}$$



$$E_c=\frac{K}{c}$$

where $K=E_c\,c$ is a constant that lumps the quantum yield, inhibitor demand, and conversion needed at the gel point (an assumption of this simplified model: the surface dose for gelation scales inversely with the PI absorption rate). The cure depth at fixed dose $E_0$ becomes:

$$C_d(c)=\frac{1}{a\,c}\,\ln\!\left(\frac{E_0\,c}{K}\right)$$

Setting $dC_d/dc=0$ gives $\ln(E_0\,c/K)=1$, so:

$$c_{opt}=\frac{e\,K}{E_0},\qquad C_{d,max}=D_p(c_{opt})=\frac{E_0}{e\,a\,K}$$

At the optimum, $E_0/E_c=e$ and $C_d=D_p$. Loading the PI beyond $c_{opt}$ shortens $D_p$ faster than it lowers $E_c$, so cure depth falls even though initiation is faster. This is the quantitative basis of the inner filter effect.

#### Effect of an Absorber on the Working Curve

An absorber that does not itself initiate or inhibit changes $\alpha_{tot}$ but not the surface initiation rate. At $z=0$ the local irradiance is $I_0$ regardless of absorber, so $E_c$ is unchanged to first order. The dose to reach a target depth rises as:

$$\frac{E_0^{(abs)}}{E_0^{(no\ abs)}}=\exp\!\left[C_d\left(\frac{1}{D_p^{(abs)}}-\frac{1}{D_p^{(no\ abs)}}\right)\right]$$

For a 150 µm target with $D_p$ reduced from about 2750 µm to 100 µm, the dose penalty is about 4.2 times.

#### Lateral Cure Width for a Scanned Laser

For a Gaussian laser beam of $1/e^2$ radius $W_0$ scanned at speed $v_s$, the peak exposure at the line center is $E_{max}=\sqrt{2/\pi}\,P_L/(W_0\,v_s)$. The exposure falls off laterally as $E(y)=E_{max}\,e^{-2y^2/W_0^2}$, so the cured line half-width at the surface satisfies $E(y_0)=E_c$, giving:

$$L_w=B\,\sqrt{\frac{C_d}{2\,D_p}},\qquad B=2W_0$$

where $C_d=D_p\ln(E_{max}/E_c)$ is the cure depth at the beam center. A smaller $D_p$ at fixed $C_d$ means a wider relative line, which is why high-absorber resins give fine depth control but need attention to line width.

**Example**

With $B=150\ \mu\text{m}$, $D_p=100\ \mu\text{m}$, and $C_d=250\ \mu\text{m}$:

$$L_w=150\sqrt{\frac{250}{200}}\approx168\ \mu\text{m}$$

**Output**

The cured line is about 168 µm wide, slightly wider than the 150 µm beam diameter, because the surface dose exceeds $E_c$ over a region wider than $B$. This is typical of overcure in laser SLA.

### Beyond the Ideal Working Curve

#### Reciprocity and Intensity Dependence

The working curve assumes the response depends only on dose $E_0=I_0\,t$ (reciprocity). For radical systems this is approximate. The polymerization rate scales as $R_p\propto I^{n}$ with an exponent between about 0.5 and 1 for crosslinking acrylates. Oxygen resupply during long, low-irradiance exposures raises the effective $E_c$ compared with short, high-irradiance exposures. Measure the working curve at the irradiance and exposure times used in printing, and re-measure when the source irradiance changes.

#### Oxygen and Inhibitors

Dissolved oxygen scavenges radicals at near diffusion-controlled rates, which creates an induction dose before gelation starts. This contributes directly to $E_c$ and is larger in thin layers and near the resin-air interface. Exposure through an oxygen-permeable window (as in CLIP) keeps a liquid **dead zone** next to the window. Inhibitors such as MEHQ or BHT, added for storage stability, add to the inhibitor demand in $K$.

#### Photobleaching

When the PI bleaches, $\alpha_{tot}$ falls during exposure and the real cure depth exceeds the Beer-Lambert prediction at long exposures. The working curve then curves upward on the semilog plot instead of staying straight. Fit only the dose range used in printing, or fit a bleaching-aware model.

#### Polychromatic Sources

LEDs have a spectral bandwidth of order 10–20 nm, and PI absorption often falls steeply across it. The irradiance profile is then a sum of exponentials:

$$I(z)=\int S(\lambda)\,e^{-\alpha(\lambda)\,z}\,d\lambda$$

with $S(\lambda)$ the normalized source spectrum. Wavelengths with lower $\alpha$ penetrate deeper, so the effective $D_p$ grows with depth and a single exponential fit is only valid over a limited range. Source peak wavelength also drifts with LED temperature, which shifts the absorbed fraction.

#### Scattering in Filled Resins

Ceramic and other particle-filled resins scatter light, which shortens the effective penetration depth and widens the cured region laterally. The Griffith-Halloran model relates $D_p$ to particle size, loading, and refractive index contrast:

$$D_p\approx\frac{2\,d_{50}}{3\,Q\,\phi}\,\frac{n_0^2}{\Delta n^2}$$

where $d_{50}$ is the median particle diameter, $Q$ is a scattering efficiency factor (order unity, size and wavelength dependent), $\phi$ is the solids volume fraction, $n_0$ is the resin refractive index, and $\Delta n$ is the particle-resin index difference.

**Example**

For alumina ($n\approx1.77$) in an acrylate resin ($n_0\approx1.50$, so $\Delta n\approx0.27$) with $d_{50}=0.5\ \mu\text{m}$, $\phi=0.40$, and an assumed $Q=1$:

$$D_p\approx\frac{2\times0.5}{3\times1\times0.40}\times\frac{1.50^2}{0.27^2}\approx25.7\ \mu\text{m}$$

**Output**

Scattering alone limits $D_p$ to tens of micrometers, so filled resins need much higher doses, thinner layers, and refractive-index-matched or fine particles. The value of $Q$ is an assumption in this example.

#### Cationic and Hybrid Resins

Cationic polymerization continues after the light is off (dark cure), because the active chain ends are long-lived. The measured $C_d$ therefore depends on the hold time before measurement. Report the delay between exposure and thickness measurement. Basic additives, amine-containing absorbers, HALS, and humidity raise the effective $E_c$ by neutralizing photoacid or terminating chains.

### Layer Strategy and Resolution

#### Choosing Penetration Depth and Dose

For a bottom-up process, each layer must cure to thickness $h$ plus enough **overcure** $O_c$ to bond to the layer below, so the target is:

$$C_d=h+O_c$$

The exposure ratio then follows from the working curve:

$$\frac{E_0}{E_c}=\exp\!\left(\frac{h+O_c}{D_p}\right)$$

As a practical rule of thumb, exposure ratios of about 3–10 are typical. A very large ratio drives overcure and light bleed, and a ratio near 1 leaves the layer sensitive to small dose errors. Typical commercial vat resins have $D_p$ of tens to a few hundred micrometers and $E_c$ of a few to a few tens of mJ/cm², though values vary widely by resin.

| Goal | Adjustment |
| --- | --- |
| Finer Z resolution | Reduce $D_p$ with absorber, reduce layer height |
| Deeper cure in thick layers | Reduce absorber, lower PI loading toward $c_{opt}$, use a longer wavelength |
| Reduce print-through | Shorten $D_p$, reduce dose |
| Shorter exposure | Increase PI efficiency at the source wavelength, reduce absorber, increase irradiance |
| Reduce lateral light bleed | Add absorber, add a small amount of inhibitor, reduce overcure |
| Faster print | Use a more efficient PI at the source wavelength, increase irradiance, reduce inhibitor load |

#### Lateral Resolution in Projection Systems

In DLP and LCD systems the lateral feature size is limited by pixel pitch, optical blur, light scattering in the resin, and overcure. A shorter $D_p$ reduces the depth over which scattered light accumulates dose, and the dose threshold $E_c$ turns a blurred light distribution into a sharper cured edge. Inhibitor and oxygen add to the effective threshold. Printing small isolated features usually needs a dose lower than that used for large areas.

### Characterization and Measurement

#### Working Curve Procedure

1. Place a thin pool of resin on a glass slide or in a shallow well.
2. Expose single spots or squares at a series of known doses, with irradiance measured by a calibrated radiometer at the source wavelength.
3. Remove uncured resin with a solvent (typically isopropanol) and dry gently.
4. Measure the cured thickness with a micrometer, profilometer, or optical method.
5. Fit $C_d$ against $\ln E_0$ and extract $D_p$ and $E_c$.

```python
import numpy as np

# Illustrative measurements: dose (mJ/cm^2) and cured thickness (um)
E0 = np.array([10, 20, 40, 80, 160], dtype=float)
Cd = np.array([12, 85, 155, 228, 301], dtype=float)

slope, intercept = np.polyfit(np.log(E0), Cd, 1)
Dp = slope                          # um
Ec = np.exp(-intercept / slope)     # mJ/cm^2

pred = intercept + slope * np.log(E0)
r2 = 1 - np.sum((Cd - pred) ** 2) / np.sum((Cd - Cd.mean()) ** 2)

target_Cd = 150.0                   # um
irradiance = 20.0                   # mW/cm^2
E_req = Ec * np.exp(target_Cd / Dp)

print(f"Dp  = {Dp:.1f} um")
print(f"Ec  = {Ec:.2f} mJ/cm^2")
print(f"R^2 = {r2:.4f}")
print(f"Dose for Cd = {target_Cd:.0f} um: {E_req:.1f} mJ/cm^2")
print(f"Exposure time at {irradiance:.0f} mW/cm^2: {E_req / irradiance:.2f} s")
```

**Output**

```text
Dp  = 104.0 um
Ec  = 8.91 mJ/cm^2
R^2 = 0.9999
Dose for Cd = 150 um: 37.7 mJ/cm^2
Exposure time at 20 mW/cm^2: 1.88 s
```

The data are illustrative. The fit shows the typical output: a penetration depth near 100 µm, a critical dose of about 9 mJ/cm², and an exposure time of about 2 s for a 150 µm cure at 20 mW/cm².

#### Other Measurement Techniques

| Technique | Measures | Used For |
| --- | --- | --- |
| UV-vis spectroscopy (diluted or thin film) | $\varepsilon(\lambda)$, $D_p$ | Selecting PI and absorber, checking bleaching |
| Calibrated radiometer | Irradiance $I_0$ and uniformity | Dose calculation, DLP uniformity maps |
| Photorheology | $G'$ and $G''$ vs exposure | Gel dose $E_c$ |
| Real-time FTIR | Double-bond conversion vs time | Conversion at gel, kinetics |
| Photo-DSC | Heat release under illumination | Rate and total enthalpy |
| Profilometry or optical microscopy | Cured thickness and line width | Working curve and lateral cure width |
| Test prints (resolution targets) | Feature fidelity, overcure | Final validation |

### Formulation Design Example

The script below sizes an absorber loading to bring $D_p$ to a target value, computes the dose cost, and finds the PI-only optimum for a fixed dose. All inputs are illustrative.

```python
import math

LN10 = math.log(10)

# Illustrative inputs for a 405 nm source
rho = 1100.0                                  # resin density, g/L
w_pi, M_pi, eps_pi = 0.005, 348.4, 100.0      # PI: weight fraction, g/mol, L/(mol cm)
M_abs, eps_abs = 430.0, 10000.0               # absorber: g/mol, L/(mol cm)
Ec_ref = 10.0                                 # mJ/cm^2 at the 0.5 wt% PI loading
layer_h, overcure = 100.0, 50.0               # um
irradiance = 20.0                             # mW/cm^2
target_Dp = 100.0                             # um

c_pi = w_pi * rho / M_pi                      # mol/L
alpha_pi = LN10 * eps_pi * c_pi               # 1/cm
Dp_pi = 1e4 / alpha_pi                        # um
K = Ec_ref * c_pi                             # Ec = K / c_pi

alpha_target = 1e4 / target_Dp                # 1/cm
c_abs = (alpha_target - alpha_pi) / (LN10 * eps_abs)
w_abs = c_abs * M_abs / rho * 100.0           # wt%

Cd_target = layer_h + overcure
E_req = Ec_ref * math.exp(Cd_target / target_Dp)
E_req_noabs = Ec_ref * math.exp(Cd_target / Dp_pi)
Cd_noabs = Dp_pi * math.log(E_req / Ec_ref)

# PI-only optimum at fixed dose E0
E0 = 100.0
a = LN10 * eps_pi
c_opt = math.e * K / E0
w_opt = c_opt * M_pi / rho * 100.0
Dp_opt = 1e4 / (a * c_opt)

print(f"PI concentration:               {c_pi:.5f} mol/L")
print(f"Dp with PI only:                {Dp_pi:.0f} um")
print(f"Absorber needed for Dp=100 um:  {c_abs:.6f} mol/L ({w_abs:.3f} wt%)")
print(f"PI share of absorbed photons:   {100 * alpha_pi / alpha_target:.1f} %")
print(f"Dose for Cd=150 um (Dp=100 um): {E_req:.1f} mJ/cm^2 -> {E_req / irradiance:.2f} s at 20 mW/cm^2")
print(f"Dose for same Cd, PI only:      {E_req_noabs:.1f} mJ/cm^2 (dose penalty {E_req / E_req_noabs:.2f}x)")
print(f"Cd at {E_req:.1f} mJ/cm^2 without absorber: {Cd_noabs:.0f} um")
print(f"PI-only optimum at E0=100 mJ/cm^2: {w_opt:.3f} wt%, Dp = Cd = {Dp_opt:.0f} um")
```

**Output**

```text
PI concentration:               0.01579 mol/L
Dp with PI only:                2751 um
Absorber needed for Dp=100 um:  0.004185 mol/L (0.164 wt%)
PI share of absorbed photons:   3.6 %
Dose for Cd=150 um (Dp=100 um): 44.8 mJ/cm^2 -> 2.24 s at 20 mW/cm^2
Dose for same Cd, PI only:      10.6 mJ/cm^2 (dose penalty 4.24x)
Cd at 44.8 mJ/cm^2 without absorber: 4127 um
PI-only optimum at E0=100 mJ/cm^2: 0.136 wt%, Dp = Cd = 10121 um
```

Without an absorber, the 44.8 mJ/cm² dose would cure about 4.1 mm deep, which is enough to print through many layers. About 0.16 wt% of the illustrative absorber confines cure to the layer, at the cost of a roughly 4.2 times larger dose.

### Formulation Workflow

```mermaid
flowchart TD
    A["Define source wavelength and irradiance"] --> B["Select photoinitiator that absorbs at the source wavelength"]
    B --> C["Measure absorption spectrum and set PI loading"]
    C --> D["Measure working curve: Dp and Ec"]
    D --> E{"Dp suitable for layer height?"}
    E -->|"Dp too long"| F["Add absorber or adjust PI loading"]
    E -->|"Dp too short"| G["Reduce absorber or move toward optimum PI loading"]
    F --> D
    G --> D
    E -->|"Dp suitable"| H["Set exposure from Ec, Dp and target Cd"]
    H --> I["Print resolution and dimensional test targets"]
    I --> J{"Features accurate, no print-through?"}
    J -->|"No"| K["Adjust dose, inhibitor or absorber"]
    K --> D
    J -->|"Yes"| L["Fix post-cure and validate mechanical properties"]
```

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Layers do not bond, parts delaminate | $C_d$ below layer height plus overcure | Increase dose, reduce absorber, check source irradiance |
| Print-through, loss of internal channels | $D_p$ too long | Add absorber, reduce dose, use thinner layers |
| Fine features swollen or merged | Overcure and light bleed | Add absorber or inhibitor, reduce dose |
| Cure depth shallower than predicted | PI loaded above optimum, or source wavelength off PI absorption band | Reduce PI toward $c_{opt}$, match PI to source |
| Cure depth deeper than predicted at long exposures | Photobleaching | Fit the working curve over the printing dose range |
| Resin does not cure at the source wavelength | PI does not absorb at the wavelength | Choose a PI with overlap, or add a sensitizer |
| Cationic or hybrid resin will not cure | Basic absorber, HALS, amine, or moisture | Remove basic components, dry resin |
| Working curve changes between batches | Source drift, resin aging, temperature | Recalibrate irradiance, store resin dark and cool, re-measure |
| Yellow parts | PI or absorber residue, photoproducts | Choose a bleaching PI, lower loading, check dye choice |
| Haze or specks | Poorly dissolved PI (e.g., BAPO) | Pre-dissolve in a monomer, use TPO-L, warm gently, filter |

### Safety Considerations

- **Optical radiation:** UV-A and violet (405 nm) light can injure eyes and skin, and high-intensity blue-violet sources can damage the retina. Use enclosures, interlocks, and rated eye protection.
- **Photoinitiators:** powders such as TPO and BAPO can be hazardous by inhalation. Handle with ventilation and gloves. Some acylphosphine oxides, TPO in particular, have been classified or restricted in some jurisdictions (e.g., toxic for reproduction under EU chemical classification) [Unverified: confirm current status] before use in consumer, cosmetic, or biomedical products.
- **Dyes and absorbers:** some azo dyes are toxic or restricted. Check the SDS for every dye and brightener.
- **Monomers:** acrylates are skin sensitizers. Thin nitrile gloves are permeated quickly, so change gloves after contact.
- **Onium salts and photoacids:** hexafluoroantimonate and hexafluorophosphate salts can release corrosive and toxic species, including hydrogen fluoride, on hydrolysis or decomposition.
- **Waste:** cure waste resin fully under a light source before disposal where regulations allow.

**Conclusion**

Photoinitiators, absorbers, and cure depth form one linked design problem. The photoinitiator must absorb at the source wavelength and sets the initiation efficiency that determines the critical dose $E_c$. Absorbers set the penetration depth $D_p$ and trade exposure time for depth and resolution. The Jacobs working curve $C_d=D_p\ln(E_0/E_c)$ links the two to practical exposure settings, and its deviations, such as photobleaching, reciprocity failure, oxygen inhibition, polychromatic sources, scattering, and dark cure, explain most real-world discrepancies. Robust formulation relies on matching the initiator to the source, controlling $D_p$ with absorbers, measuring the working curve at actual print conditions, and validating with test prints.

**Related Topics**

- Radical and cationic photopolymerization kinetics (oxygen inhibition, gelation, vitrification)
- Photobleaching-aware cure depth models and numerical simulation
- Light source characterization (LED spectra, irradiance uniformity, radiometry)
- Photorheology and gel point determination
- Dose calibration and exposure compensation in DLP and LCD printers
- Ceramic and metal slurry photopolymerization (scattering, refractive index matching)
- Hydrogel and bioresin photochemistry (LAP, tartrazine, cytocompatibility)
- Dual-wavelength and photoinhibition approaches for resolution control
- Oxygen-permeable window design and dead-zone thickness
- Post-cure and residual photoinitiator management