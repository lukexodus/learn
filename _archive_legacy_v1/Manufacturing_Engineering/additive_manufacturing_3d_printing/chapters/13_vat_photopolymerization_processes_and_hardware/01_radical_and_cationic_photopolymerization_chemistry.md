## Radical and Cationic Photopolymerization Chemistry


### Introduction and Scope

Vat photopolymerization (VPP) covers stereolithography (SLA), digital light processing (DLP), masked or LCD stereolithography (MSLA), continuous liquid interface production (CLIP), and related processes. All of them solidify a liquid photopolymer resin with patterned light. Hardening is a **chain-growth polymerization**: light creates a reactive species, and that species adds many monomer units in rapid succession. Two reactive-species families dominate:

- **Radical photopolymerization:** carbon-centered radicals add across carbon-carbon double bonds (acrylates, methacrylates, acrylamides, and similar). It is very fast and has the widest monomer selection.
- **Cationic photopolymerization:** a photogenerated strong Brønsted acid opens strained rings (epoxides, oxetanes) or adds to electron-rich double bonds (vinyl ethers). It is insensitive to oxygen, has low shrinkage, and continues after the light is off.

**Key Points**

- The two mechanisms differ in initiation chemistry, sensitivity to contaminants, termination behavior, shrinkage, and dark-cure behavior. These differences drive formulation choices for printing accuracy and mechanical properties.
- Radical systems stop reacting almost immediately when the light goes off. Cationic systems keep reacting because their active centers are long-lived.
- Oxygen is the main inhibitor for radical systems. Water and basic species (amines, amides, basic fillers or pigments) are the main inhibitors for cationic systems.
- Many commercial stereolithography resins are acrylate-epoxide hybrids that combine fast shape fixation with low shrinkage and high toughness.
- All numerical rate constants, absorptivities, and formulation values in this reference are typical or illustrative starting points. Real behavior depends on formulation, temperature, and light source.

### Photochemical Foundations

#### Photon Energy and Absorption

A photon of wavelength $\lambda$ carries energy:

$$E_{photon} = \frac{hc}{\lambda}$$

At 365 nm this is about $5.44\times10^{-19}$ J (3.40 eV, roughly 328 kJ per mole of photons). At 405 nm it is about $4.90\times10^{-19}$ J (3.06 eV, roughly 295 kJ per mole of photons).

The **Stark-Einstein law** states that each absorbed photon activates at most one molecule in the primary photochemical step. The efficiency of a given downstream event is the **quantum yield**:

$$\Phi = \frac{\text{number of events}}{\text{number of photons absorbed}}$$

The **Beer-Lambert law** describes absorbance $A$ for a species of molar absorptivity $\varepsilon$ (L·mol⁻¹·cm⁻¹) at concentration $c$ (mol/L) over path length $l$ (cm):

$$A = \varepsilon\,c\,l$$

The fraction of light absorbed is $1-10^{-A}$. In an optically thin layer ($A\ll1$), the volumetric rate of photon absorption is approximately:

$$I_a = \ln(10)\,\varepsilon\,[PI]\,\phi_{ph}$$

where $\phi_{ph}$ is the incident photon flux in einstein·cm⁻²·s⁻¹ (moles of photons per area per time), obtained from irradiance $I$ as $\phi_{ph} = I\lambda/(hcN_A)$.

#### Excited-State Pathways

After absorption, the photoinitiator reaches an excited singlet state $S_1$. It can fluoresce, relax by internal conversion, or cross to the triplet state $T_1$ by intersystem crossing (ISC). Bond cleavage or electron or hydrogen transfer usually happens from $S_1$ or $T_1$. Quenchers (oxygen, monomers, additives) compete by deactivating excited states.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 400" width="680" height="400" role="img">
<title>Photoinitiation Pathway of a Type I Radical Photoinitiator (svg_diagram)</title>
<rect width="680" height="400" fill="#ffffff" />
<text x="340" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Photoinitiation Pathway of a Type I Radical Photoinitiator (svg_diagram)</text>
<line x1="50" y1="370" x2="50" y2="60" stroke="#555555" stroke-width="2" marker-end="url(#arGrey)" />
<text x="28" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 28 215)">Energy</text>
<line x1="100" y1="330" x2="240" y2="330" stroke="#222222" stroke-width="3" />
<text x="100" y="350" font-family="sans-serif" font-size="12" fill="#222222">S0 (ground state)</text>
<line x1="100" y1="120" x2="240" y2="120" stroke="#222222" stroke-width="3" />
<text x="100" y="110" font-family="sans-serif" font-size="12" fill="#222222">S1 (excited singlet)</text>
<line x1="300" y1="190" x2="440" y2="190" stroke="#222222" stroke-width="3" />
<text x="300" y="210" font-family="sans-serif" font-size="12" fill="#222222">T1 (triplet)</text>
<line x1="125" y1="326" x2="125" y2="126" stroke="#7a3fd1" stroke-width="2.5" marker-end="url(#arViolet)" />
<text x="132" y="232" font-family="sans-serif" font-size="11" fill="#7a3fd1">hν absorption</text>
<text x="132" y="246" font-family="sans-serif" font-size="11" fill="#7a3fd1">(365–405 nm)</text>
<line x1="205" y1="126" x2="205" y2="326" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arGrey)" />
<text x="212" y="285" font-family="sans-serif" font-size="11" fill="#444444">fluorescence /</text>
<text x="212" y="299" font-family="sans-serif" font-size="11" fill="#444444">internal conversion</text>
<line x1="242" y1="122" x2="298" y2="188" stroke="#444444" stroke-width="2" marker-end="url(#arGrey)" />
<text x="300" y="160" font-family="sans-serif" font-size="11" fill="#444444">ISC</text>
<line x1="400" y1="196" x2="400" y2="326" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arRed)" />
<text x="408" y="270" font-family="sans-serif" font-size="11" fill="#c0392b">quenching by O₂ or</text>
<text x="408" y="284" font-family="sans-serif" font-size="11" fill="#c0392b">monomer (inhibition)</text>
<line x1="442" y1="190" x2="503" y2="190" stroke="#2a7f62" stroke-width="2.5" marker-end="url(#arGreen)" />
<text x="472" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2a7f62">α-cleavage</text>
<rect x="505" y="160" width="150" height="60" rx="6" fill="#e6f4ee" stroke="#2a7f62" stroke-width="2" />
<text x="580" y="186" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">R1• + R2•</text>
<text x="580" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">primary radicals</text>
<line x1="580" y1="222" x2="580" y2="272" stroke="#2a7f62" stroke-width="2" marker-end="url(#arGreen)" />
<text x="580" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2a7f62">initiate chain growth</text>
<line x1="380" y1="184" x2="380" y2="100" stroke="#8a6d2f" stroke-width="1.5" marker-end="url(#arGrey)" />
<text x="380" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#8a6d2f">Type II route: T1 + co-initiator (e.g., amine) → radicals</text>
</svg>

#### Matching Source and Initiator

The initiator must absorb at the emission wavelength of the light source, or no radicals or acid form.

| Light Source | Typical Wavelength | Commonly Matched Initiators |
| --- | --- | --- |
| Solid-state laser (industrial SLA) | about 355 nm | Hydroxy-ketones, TPO, BAPO, sensitized onium salts |
| UV LED | 365 nm | TPO, BAPO, DMPA, thioxanthone-sensitized onium salts |
| UV-A LED | 385–395 nm | TPO, BAPO, thioxanthones |
| Violet LED, laser diode, LCD backlight | 405 nm | TPO (absorption tail), BAPO, LAP (hydrogels) |
| Blue LED | 450–470 nm | Camphorquinone with amine, dye-based systems |

### Radical Photopolymerization

#### Mechanism

Radical photopolymerization has four elementary stages.

1. **Initiation:** the photoinitiator (PI) absorbs a photon and generates primary radicals $R^\bullet$, which add to a monomer double bond:

$$PI \xrightarrow{h\nu} 2R^\bullet, \qquad R^\bullet + M \rightarrow RM^\bullet$$

2. **Propagation:** the radical chain end adds monomer repeatedly:

$$P_n^\bullet + M \xrightarrow{k_p} P_{n+1}^\bullet$$

3. **Termination:** two radicals combine or disproportionate:

$$P_n^\bullet + P_m^\bullet \xrightarrow{k_t} \text{dead polymer}$$

4. **Chain transfer and inhibition:** the radical abstracts an atom from another species ($P^\bullet + XH \rightarrow PH + X^\bullet$), or reacts with oxygen to form a poorly reactive peroxyl radical ($P^\bullet + O_2 \rightarrow POO^\bullet$).

#### Kinetics

For homogeneous, low-conversion conditions, the initiation rate for a Type I initiator is:

$$R_i = 2\Phi_i I_a$$

where $\Phi_i$ is the effective quantum yield of cleavage events that generate initiating radicals (after cage recombination and quenching losses), and the factor 2 reflects two radicals per cleavage. If only one of the two radicals initiates efficiently, the factor falls toward 1.

Under the steady-state approximation for radicals, $R_i = 2k_t[M^\bullet]^2$, so:

$$[M^\bullet] = \sqrt{\frac{R_i}{2k_t}}$$

The propagation rate is:

$$R_p = k_p[M][M^\bullet] = k_p[M]\sqrt{\frac{\Phi_i I_a}{k_t}}$$

The **kinetic chain length** (monomer units added per initiating radical) is:

$$\nu = \frac{R_p}{R_i}$$

Practical consequences:

- In the ideal case, $R_p\propto I^{1/2}$, so quadrupling the irradiance only doubles the rate.
- In crosslinking multifunctional acrylates, termination becomes diffusion-limited as the network forms. Mobility drops sharply, $k_t$ falls by orders of magnitude, radicals accumulate, and the rate rises (autoacceleration, or the gel effect). The experimentally observed intensity exponent often lies between 0.5 and 1 and is formulation dependent.
- Later, propagation itself becomes diffusion-limited as the glass transition temperature rises toward the cure temperature (vitrification), and the rate falls (autodeceleration). Conversion then stalls well below 100%, and residual unreacted double bonds remain.
- Gelation in multifunctional monomers happens at very low double-bond conversion (often a few percent or less, depending on functionality and cyclization). The network is heterogeneous, with densely crosslinked microgel regions in a loosely crosslinked matrix.

#### Radical Photoinitiators

**Type I (unimolecular cleavage)** initiators fragment directly from an excited state into two radicals. **Type II (bimolecular)** initiators abstract a hydrogen atom or accept an electron from a co-initiator (usually a tertiary amine) and generate radicals from that exchange.

| Initiator | Type | Approximate Useful Absorption | Notes |
| --- | --- | --- | --- |
| 1-Hydroxycyclohexyl phenyl ketone (Irgacure 184) | I | up to about 360 nm | Low yellowing, little absorption above about 380 nm, so unsuited to 405 nm sources |
| 2,2-Dimethoxy-2-phenylacetophenone (DMPA, Irgacure 651) | I | up to about 390 nm | Common for 365 nm work, can discolor |
| Irgacure 2959 | I | weak above 330 nm, peak near 274 nm | Water compatible, used at low doses for cell-laden hydrogels |
| TPO (diphenyl(2,4,6-trimethylbenzoyl)phosphine oxide) | I | tail to about 420 nm | Common for 385–405 nm, photobleaches |
| TPO-L (ethyl ester analogue) | I | tail to about 410 nm | Liquid, easier to dissolve |
| BAPO (phenylbis(2,4,6-trimethylbenzoyl)phosphine oxide, Irgacure 819) | I | to about 450 nm | Efficient at 405 nm, more radicals per molecule, strong photobleaching |
| LAP (lithium phenyl-2,4,6-trimethylbenzoylphosphinate) | I | to about 420 nm | Water soluble, used in bioresins and hydrogels |
| Camphorquinone + amine | II | peak near 468 nm | Visible-light curing, dental resins |
| Isopropylthioxanthone (ITX) + amine | II | to about 400 nm | Also used as a sensitizer for onium salts |
| Benzophenone + amine | II | up to about 380 nm | Surface curing, tends toward yellowing |

Absorption ranges are approximate and depend on solvent and concentration. Verify against the supplier's spectrum.

Practical points:

- Typical loadings are about 0.1–3 wt%. Too much initiator absorbs light near the surface (the **inner filter effect**) and reduces cure depth.
- **Photobleaching:** the photoproducts of acylphosphine oxides absorb less than the parent compound, so penetration depth increases during exposure. In the optically thin limit, initiator depletion follows $\frac{d[PI]}{dt} = -\Phi_{PI}\ln(10)\,\varepsilon\,[PI]\,\phi_{ph}$.
- [Unverified] Some acylphosphine oxides (TPO in particular) have faced regulatory restrictions under European chemical classification, which has driven interest in substitutes. Check current regulations before specifying an initiator for consumer, cosmetic, or biomedical products.

#### Monomers and Oligomers

| Class | Examples | Role | Notes |
| --- | --- | --- | --- |
| Monofunctional acrylates | Isobornyl acrylate (IBOA), tetrahydrofurfuryl acrylate | Reactive diluent | Lower viscosity, IBOA raises $T_g$ |
| Difunctional acrylates | Hexanediol diacrylate (HDDA), tripropylene glycol diacrylate (TPGDA), PEG diacrylate (PEGDA) | Crosslinker and diluent | PEGDA is common in hydrogels |
| Multifunctional acrylates | Trimethylolpropane triacrylate (TMPTA), pentaerythritol tetraacrylate, dipentaerythritol hexaacrylate | High crosslink density | Fast and stiff, but brittle and high shrinkage stress |
| Urethane acrylate oligomers | Aliphatic and aromatic urethane (meth)acrylates | Backbone | Toughness, elasticity, abrasion resistance |
| Epoxy acrylate oligomers | Bisphenol A epoxy diacrylate | Backbone | High strength and stiffness, tends toward yellowing |
| Polyester and silicone acrylates | Specialty oligomers | Backbone | Flexibility, lower surface energy |
| Methacrylates | HEMA, TEGDMA, UDMA, Bis-GMA | Monomer or crosslinker | Lower reactivity and lower shrinkage stress than acrylates, common in dental resins |
| Acrylamides | Dimethylacrylamide, acryloylmorpholine | Monomer | Generally more hydrolytically stable than acrylate esters, used in hydrogels |
| Thiol-ene pairs | Multifunctional thiol with allyl or vinyl ene | Step-growth radical network | Reduced oxygen inhibition and lower shrinkage stress, odor and storage-stability concerns |

Reactivity ordering by propagation rate constant is typically acrylate > methacrylate, with acrylate propagation roughly one to two orders of magnitude faster per double bond. Oligomer choice sets most of the final mechanical properties. Reactive diluents tune viscosity, which is a printability constraint for vat processes.

#### Oxygen Inhibition

Ground-state oxygen is a diradical and reacts with carbon-centered radicals at near diffusion-controlled rates (rate constant on the order of $10^9$ L·mol⁻¹·s⁻¹). The resulting peroxyl radicals add monomer very slowly, so chains effectively stop. Consequences:

- An **induction period** appears while dissolved oxygen is consumed before polymerization starts.
- Surfaces exposed to air remain **tacky**, because oxygen resupplied from the atmosphere keeps terminating chains.
- Thin layers and low-irradiance exposures are affected most.
- Acylphosphine oxides cleave from very short-lived excited states, so direct quenching of the excited state is usually less important than scavenging of radicals.

Oxygen diffusion into a layer of thickness $L$ takes about $t\sim L^2/D_{O_2}$. For $D_{O_2}\approx5\times10^{-6}$ cm²/s (low-viscosity acrylate, typical order of magnitude) and $L = 50\ \mu\text{m}$:

$$t\sim\frac{(5\times10^{-3}\ \text{cm})^2}{5\times10^{-6}\ \text{cm}^2/\text{s}} = 5\ \text{s}$$

This is comparable to typical exposure times. Oxygen diffusion is also strongly reduced once the network forms.

**Mitigation:**

- Higher irradiance or initiator loading to consume oxygen faster.
- Nitrogen or inert-gas blanket, or exposure through a barrier film.
- Amine co-initiators or phosphines, which consume peroxyl radicals and oxygen (avoid in cationic hybrids).
- Thiol-ene chemistry, where thiyl radical regeneration lowers oxygen sensitivity.
- Deliberate use: in CLIP, an oxygen-permeable window sustains a liquid **dead zone** (tens of micrometers thick) that prevents adhesion to the window and allows continuous printing.

#### Cure Shrinkage and Heat of Polymerization

Conversion of van der Waals contacts into covalent bonds contracts the volume by roughly 20–25 cm³ per mole of reacted C=C bonds. Volumetric shrinkage is approximately:

$$\frac{\Delta V}{V_0}\approx\Delta V_{mol}\,[C{=}C]_0\,X$$

where $[C{=}C]_0$ is the initial double-bond concentration (mol/cm³) and $X$ is double-bond conversion. For HDDA (molar mass 226.3 g/mol, density about 1.01 g/cm³, two C=C per molecule), $[C{=}C]_0\approx8.9\times10^{-3}$ mol/cm³. At $X=0.8$ and $\Delta V_{mol}=22.5$ cm³/mol, shrinkage is about 16%. Neat multifunctional acrylates commonly show 5–20% volumetric shrinkage, which causes stress, curl, and warping in printed parts.

Polymerization is exothermic (roughly 78 kJ/mol per acrylate double bond, lower for methacrylates). A neat difunctional acrylate with $c_p\approx2$ J/(g·K) would show an adiabatic temperature rise of the order of hundreds of kelvin at high conversion. Thin printed layers lose heat quickly, but thick cured sections can overheat. Oligomer-rich resins have fewer double bonds per gram and lower exotherms.

#### Worked Example: Initial Rate and Oxygen Induction Time

**Example**

The script below estimates the idealized initial polymerization rate, kinetic chain length, oxygen scavenging competition, and shrinkage for an acrylate resin with 1 wt% TPO exposed to a 405 nm LED at 10 mW/cm². All parameter values are illustrative and not measured for any specific resin.

```python
import math

h, c, N_A, e = 6.626e-34, 2.998e8, 6.022e23, 1.602e-19

# Illustrative inputs
wavelength = 405e-9      # m
irradiance = 10e-3       # W/cm^2 (10 mW/cm^2)
eps = 100.0              # L/(mol*cm), illustrative PI absorptivity at 405 nm
pi_wt, rho, M_pi = 0.01, 1.1, 348.4   # 1 wt% TPO, g/cm^3, g/mol
phi_i = 0.5              # effective initiation quantum yield
k_p, k_t = 1.0e4, 1.0e6  # L/(mol*s), early-conversion estimates
k_O2 = 5.0e8             # L/(mol*s)
M0 = 8.93                # mol/L of C=C (HDDA-like)
O2 = 1.5e-3              # mol/L, air-saturated resin
dV_mol, X = 22.5, 0.8    # cm^3/mol, conversion for shrinkage estimate

E_ph = h * c / wavelength
flux = irradiance / E_ph / N_A                 # einstein/(cm^2*s)
c_pi = pi_wt * rho * 1000.0 / M_pi             # mol/L
alpha = math.log(10) * eps * c_pi              # 1/cm (optically thin)
I_a = alpha * flux * 1000.0                    # einstein/(L*s)
R_i = 2.0 * phi_i * I_a                        # mol/(L*s)
M_rad = math.sqrt(R_i / (2.0 * k_t))           # mol/L
R_p = k_p * M0 * M_rad                         # mol/(L*s)
nu = R_p / R_i
ratio_O2 = (k_O2 * O2) / (k_p * M0)
t_ind = O2 / R_i
CC_per_cm3 = 2 * 1.01 / 226.27                 # mol/cm^3 for HDDA
shrink = CC_per_cm3 * dV_mol * X * 100.0

print(f"Photon energy at 405 nm: {E_ph:.3e} J ({E_ph/e:.2f} eV)")
print(f"PI concentration:        {c_pi:.4f} mol/L")
print(f"Absorption coeff alpha:  {alpha:.2f} 1/cm")
print(f"Absorbed rate I_a:       {I_a:.2e} einstein/(L s)")
print(f"R_i:                     {R_i:.2e} mol/(L s)")
print(f"[M.] steady state:       {M_rad:.2e} mol/L")
print(f"R_p:                     {R_p:.3f} mol/(L s) ({100*R_p/M0:.1f} %/s of C=C)")
print(f"Kinetic chain length:    {nu:.0f}")
print(f"O2 scavenging / propagation per radical: {ratio_O2:.1f}")
print(f"O2 depletion time (no resupply): {t_ind:.1f} s")
print(f"Shrinkage at X=0.8 (HDDA-like): {shrink:.1f} %")
```

**Output**

```text
Photon energy at 405 nm: 4.905e-19 J (3.06 eV)
PI concentration:        0.0316 mol/L
Absorption coeff alpha:  7.27 1/cm
Absorbed rate I_a:       2.46e-04 einstein/(L s)
R_i:                     2.46e-04 mol/(L s)
[M.] steady state:       1.11e-05 mol/L
R_p:                     0.991 mol/(L s) (11.1 %/s of C=C)
Kinetic chain length:    4025
O2 scavenging / propagation per radical: 8.4
O2 depletion time (no resupply): 6.1 s
Shrinkage at X=0.8 (HDDA-like): 16.1 %
```

Under these assumptions, every radical is about eight times more likely to react with oxygen than with monomer while oxygen is present, and roughly 6 s of exposure is needed just to deplete the dissolved oxygen. The rate is an early-conversion, diffusion-free estimate. Real rates fall as the network forms and $k_t$ and $k_p$ change.

#### Kinetic Model with Oxygen and Diffusion Limitation

```python
import numpy as np
from scipy.integrate import solve_ivp

# Illustrative parameters (not fitted to any specific resin)
Ri_on  = 2.5e-4   # mol/(L s), radical generation rate while light is on
kp0    = 1.0e4    # L/(mol s)
kt0    = 1.0e6    # L/(mol s)
A_kt   = 10.0     # decay of segmental termination with conversion
R_rd   = 1.0      # reaction-diffusion termination factor
X_vit  = 0.80     # conversion where propagation becomes diffusion limited
w_vit  = 0.03     # sharpness of vitrification
kO2    = 5.0e8    # L/(mol s)
O2_sat = 1.5e-3   # mol/L, air-saturated resin
k_diff = 0.05     # 1/s, effective O2 resupply rate
M0     = 8.93     # mol/L reactive C=C

def rhs(t, y, t_off):
    M, R, O2 = y
    X = 1.0 - M / M0
    Ri = Ri_on if t < t_off else 0.0
    kp = kp0 / (1.0 + np.exp((X - X_vit) / w_vit))
    kt = kt0 * np.exp(-A_kt * X) + R_rd * kp * M
    dM  = -kp * M * R
    dR  = Ri - 2.0 * kt * R**2 - kO2 * O2 * R
    dO2 = -kO2 * O2 * R + k_diff * (O2_sat - O2)
    return [dM, dR, dO2]

sol = solve_ivp(rhs, [0, 120], [M0, 0.0, O2_sat], args=(60.0,),
                method="Radau", rtol=1e-8, atol=1e-14,
                dense_output=True, max_step=0.5)

for t in (2, 5, 10, 20, 40, 60, 90, 120):
    M, R, O2 = sol.sol(t)
    print(f"t={t:4d} s  X={1 - M / M0:6.3f}  [O2]={O2:.2e} mol/L")
```

**Output**

The exact numbers depend on the parameters, but the qualitative behavior is: conversion stays near zero while dissolved oxygen is consumed (an induction period of several seconds), then rises rapidly, then plateaus below full conversion as vitrification slows propagation. After the light switches off at 60 s, conversion stops changing, because this model contains no mechanism for dark cure. This is characteristic of radical photopolymerization.

### Cationic Photopolymerization

#### Mechanism

Cationic photopolymerization is initiated by a **photoacid generator (PAG)** that releases a strong Brønsted acid on irradiation. The acid protonates a monomer to form a reactive cationic center (typically a cyclic oxonium ion for epoxides and oxetanes, or a carbocation for vinyl ethers). The chain then grows by repeated ring-opening or addition steps. Active centers are long-lived, termination is slow, and polymerization continues after the light is switched off (**dark cure**).

For a diaryliodonium salt, a simplified photolysis scheme is:

$$Ar_2I^+X^- \xrightarrow{h\nu} [Ar_2I^+X^-]^* \rightarrow ArI^{\bullet+}X^- + Ar^\bullet$$



$$ArI^{\bullet+}X^- + RH \rightarrow ArI + R^\bullet + H^+X^-$$

Here $RH$ is a hydrogen donor (monomer, solvent, or additive). The product $H^+X^-$ is a superacid whose strength depends on the counter-anion.

#### Photoacid Generators

| PAG Class | Examples | Typical Absorption | Notes |
| --- | --- | --- | --- |
| Diaryliodonium salts | Diphenyliodonium hexafluorophosphate, alkylphenyl iodonium salts with $SbF_6^-$ or borate anions | Below about 300 nm | Need sensitization or radical promotion for 365–405 nm, lower thermal stability than sulfonium salts |
| Triarylsulfonium salts | Mixed triarylsulfonium hexafluoroantimonate or hexafluorophosphate | Below about 350 nm (tail) | Higher thermal stability, widely used in commercial SLA resins |
| Sulfonium salts with extended chromophores | Thioxanthone- or naphthalene-based sulfonium salts | Extend into 365 nm and beyond | Direct absorption at longer wavelengths |
| Ferrocenium salts | Cyclopentadienyl-iron-arene salts | Visible | Absorb visible light, limited by stability and color |

The **counter-anion** controls how freely the cationic chain end can propagate. Weakly nucleophilic anions leave the chain end more reactive, and activity follows the order:

$$BF_4^- < PF_6^- < AsF_6^- < SbF_6^-$$

Fluorinated borates such as $B(C_6F_5)_4^-$ and fluoroalkyl phosphates are also used, in part to avoid antimony. A trade-off exists: $SbF_6^-$ gives the highest reactivity but raises toxicity and handling concerns.

#### Sensitization and Radical-Promoted Initiation

Most PAGs do not absorb well at 365–405 nm. Two strategies extend the spectral range.

1. **Photosensitization by electron transfer:** a sensitizer (anthracene derivatives, thioxanthones, perylene, camphorquinone) absorbs the light and transfers an electron to the onium salt:

$$PS^* + Ar_2I^+ \rightarrow PS^{\bullet+} + Ar_2I^\bullet \rightarrow PS^{\bullet+} + ArI + Ar^\bullet$$

2. **Free-radical-promoted cationic polymerization:** a radical photoinitiator generates radicals that are oxidized by the onium salt into cations that initiate polymerization:

$$R^\bullet + Ar_2I^+ \rightarrow R^+ + ArI + Ar^\bullet$$

α-Hydroxyalkyl, α-alkoxyalkyl, and phosphinoyl radicals are commonly used for this route. This strategy lets a visible-light radical photoinitiator such as an acylphosphine oxide drive cationic ring-opening at 385–405 nm.

#### Monomers

| Monomer Class | Examples | Features |
| --- | --- | --- |
| Cycloaliphatic epoxides | 3,4-Epoxycyclohexylmethyl 3',4'-epoxycyclohexanecarboxylate (ECC) | High reactivity, rigid, high $T_g$ and stiffness |
| Glycidyl ethers | Bisphenol A diglycidyl ether, butanediol diglycidyl ether | Lower photoreactivity, often need heat or hydroxyl groups, improved toughness |
| Oxetanes | 3-Ethyl-3-hydroxymethyloxetane, 3-ethyl-3-(phenoxymethyl)oxetane, bis-oxetane ethers | Induction period but high final conversion, lower viscosity |
| Vinyl ethers | Triethylene glycol divinyl ether, cyclohexanedimethanol divinyl ether | Very fast, low viscosity |
| Polyols | Polycaprolactone triol, polytetrahydrofuran diol | Chain-transfer agents that toughen and speed cure |

Ring strain drives ring-opening. Approximate strain energies are about 27 kcal/mol for epoxides, about 25 kcal/mol for oxetanes, and only about 5–6 kcal/mol for tetrahydrofuran. Oxetanes are more basic than epoxides and protonate readily, but the resulting oxonium ion is stable and slow to open, which explains the induction period. Mixing oxetanes with epoxides or polyols, or adding heat, shortens it.

#### Propagation: Activated Chain End and Activated Monomer

```text
Activated chain end (ACE):
  The growing chain end is a cyclic oxonium ion. The oxygen of a free monomer
  attacks a carbon of that ring, opening it and creating a new oxonium ion at the
  end of the chain. The chain end stays cationic throughout.

Activated monomer (AM):
  Acid protonates a monomer. A hydroxyl group (R'OH) attacks the protonated
  monomer, opening the ring and forming an ether linkage with a new hydroxyl
  group. The proton is released and re-protonates another monomer.
```

When hydroxyl groups are present (polyols, hydroxyl-bearing monomers, water), the AM pathway competes with ACE. Hydroxyl groups act as chain-transfer agents, which lowers crosslink density, lowers brittleness, and typically raises the polymerization rate, but excess hydroxyl content can reduce final $T_g$ and increase water uptake.

#### Kinetics, Dark Cure, and Inhibition

To a first approximation, the cationic propagation rate scales with the concentration of active acid:

$$R_p\approx k_p[M][H^+]_{eff}$$

Acid generation by first-order PAG photolysis (optically thin, no screening) follows:

$$[H^+](t) = [PAG]_0\left(1 - e^{-k_{ph}t}\right), \qquad k_{ph} = \Phi_{acid}\,\ln(10)\,\varepsilon_{PAG}\,\phi_{ph}$$

If a basic impurity at concentration $[B]$ neutralizes acid, propagation starts only after acid generation exceeds $[B]$. The threshold time is:

$$t_{th} = -\frac{1}{k_{ph}}\ln\!\left(1 - \frac{[B]}{[PAG]_0}\right)$$

Features that set cationic behavior apart:

- **Dark cure:** active centers survive for minutes to hours, so conversion continues after exposure. Parts can still shrink or become stiffer for hours, which affects dimensional accuracy and storage stability.
- **Temperature sensitivity:** activation energies are tens of kJ/mol, so rates depend strongly on temperature. A warm vat or post-cure oven markedly increases conversion.
- **Oxygen insensitivity:** oxygen does not quench carbocations or oxonium ions.
- **Sensitivity to bases and water:** amines, amides, ammonia, basic pigments and fillers neutralize the acid. Water acts as a chain-transfer agent and can terminate chains, which lowers conversion and molecular weight. Humid conditions reduce cure.
- **Ring-opening shrinkage:** much less volume is lost than in vinyl addition. Epoxide and oxetane shrinkage is typically in the low single-digit percent range (commonly cited as about 2–6%, formulation dependent), which reduces stress and curl.

**Example**

The following calculation estimates the exposure time at which acid generation exceeds a basic impurity level for $[PAG]_0 = 0.05$ mol/L, $[B] = 0.002$ mol/L, and $k_{ph} = 0.10$ s⁻¹. These values are illustrative.

```python
import math

PAG0, B, k_ph = 0.05, 0.002, 0.10   # mol/L, mol/L, 1/s
t_th = -math.log(1 - B / PAG0) / k_ph
print(f"Acid threshold time: {t_th:.2f} s")
```

**Output**

```text
Acid threshold time: 0.41 s
```

About 0.41 s of exposure is consumed neutralizing the base before any acid is available for propagation. Higher impurity levels raise this threshold, which is why trace amine contamination markedly raises the critical exposure dose.

### Comparison

```mermaid
flowchart TD
    L["Light absorbed (365-405 nm)"] --> R1["Radical photoinitiator (Type I or II)"]
    L --> C1["Photoacid generator (with sensitizer if needed)"]
    R1 --> R2["Primary radicals"]
    R2 --> R3["Chain propagation through C=C bonds"]
    R3 --> R4["Termination: combination, disproportionation, O2 scavenging"]
    R4 --> R5["Crosslinked acrylate network"]
    C1 --> C2["Brønsted superacid H+ X-"]
    C2 --> C3["Protonated epoxide or oxetane"]
    C3 --> C4["Ring-opening propagation (ACE or AM)"]
    C4 --> C5["Dark cure, very slow termination"]
    C5 --> C6["Crosslinked polyether network"]
```

| Criterion | Radical (Acrylate) | Cationic (Epoxide, Oxetane) |
| --- | --- | --- |
| Active species | Carbon-centered radical | Oxonium ion or carbocation |
| Typical initiators | TPO, BAPO, DMPA, camphorquinone + amine | Iodonium or sulfonium salts, often sensitized or radical-promoted |
| Cure speed | Very fast (seconds or less) | Slower, induction period for oxetanes |
| Oxygen sensitivity | Strong inhibition, tacky surfaces | None |
| Moisture and base sensitivity | Low | High (water, amines, basic fillers) |
| Termination | Bimolecular, fast | Minimal, long-lived active centers |
| Dark cure | Negligible after light off | Significant, continues for minutes to hours |
| Volumetric shrinkage | High (5–20% for neat acrylates) | Low (about 2–6% typical) |
| Heat of polymerization | About 78 kJ/mol per acrylate C=C (approx.) | About 90–100 kJ/mol per epoxide ring (approx.) |
| Final conversion | Often 50–90%, limited by vitrification | Often high with heat or post-cure |
| Typical network | Brittle to elastomeric depending on oligomer | Tough, dimensionally stable, higher $T_g$ |
| Main VPP use | Fast resins, flexible and elastomeric parts, hydrogels | High-accuracy, rigid, tough parts, low-shrinkage resins |

### Hybrid Formulations

Hybrid resins pair a radical-curing acrylate component with a cationic-curing epoxide or oxetane component and include both a radical photoinitiator and a PAG. Benefits:

- The acrylate network forms in milliseconds to seconds, giving immediate shape fixation (green strength) and high build speed.
- The epoxide or oxetane network forms more slowly and adds low-shrinkage, tough, dimensionally stable character, often with continued dark cure.
- The two networks form an **interpenetrating polymer network (IPN)** or a partially co-continuous structure. Net shrinkage and stress, and therefore curl and warpage, fall relative to pure acrylate.

**Design rules:**

- Avoid amine co-initiators and basic additives in any formulation containing a PAG, since amines neutralize the photoacid.
- Keep water content low and storage sealed.
- Ensure the radical initiator, sensitizer, and PAG all overlap with the source spectrum. A radical initiator such as TPO or BAPO can also promote cationic cure through radical oxidation by iodonium salt.
- Include hydroxyl-functional polyols to speed epoxide propagation (AM mechanism) and improve toughness. Excess polyol reduces $T_g$ and chemical resistance.
- Tune the acrylate-to-epoxide ratio to balance green strength and dimensional accuracy.

**Illustrative hybrid formulation** (weight percent, starting point only):

| Component | Role | wt% |
| --- | --- | --- |
| Cycloaliphatic epoxide (ECC-type) | Cationic backbone | 40 |
| Oxetane (e.g., bis-oxetane ether) | Cationic diluent, high final conversion | 10 |
| Polycaprolactone triol | Chain transfer, toughener | 10 |
| Acrylate oligomers and monomers (urethane acrylate, TMPTA, IBOA) | Radical network, green strength | 35 |
| Sulfonium PAG | Photoacid source | 2.5 |
| TPO or BAPO | Radical initiator, also promotes cationic cure | 2.0 |
| Sensitizer (e.g., thioxanthone) | Extends PAG response to 365–405 nm | 0.5 |

### Cure Depth and Exposure Dose

In VPP, the layer must cure deep enough to bond to the previous layer without curing through to unwanted regions. The **Jacobs working curve** relates cured depth $C_d$ to the surface exposure dose $E_0$ (energy per unit area, mJ/cm²):

$$C_d = D_p\ln\!\left(\frac{E_0}{E_c}\right)$$

where $D_p$ is the resin's **penetration depth** (the depth at which irradiance falls to $1/e$ of its surface value under Beer-Lambert attenuation, $I(z)=I_0e^{-z/D_p}$) and $E_c$ is the **critical exposure dose** needed to reach the gel point at the surface. Plotting $C_d$ against $\ln E_0$ gives a straight line with slope $D_p$ and intercept at $\ln E_c$.

Chemical influences on the working curve:

- **Radical systems:** $E_c$ includes the dose consumed by oxygen and other inhibitors. Higher oxygen or inhibitor content raises $E_c$.
- **Cationic systems:** $E_c$ includes the dose needed to generate acid beyond the basic-impurity threshold, and humidity and impurities shift it.
- **Light absorbers and blockers** (UV absorbers such as benzotriazoles, dyes such as Sudan I, optical brighteners) shorten $D_p$ deliberately to limit overcure and light bleed, improving feature resolution at the cost of longer exposures.
- **Fillers and scattering particles** shorten effective $D_p$.
- **Photobleaching** of initiators such as BAPO lengthens $D_p$ during exposure, so the effective cure depth exceeds a naive Beer-Lambert estimate.

**Example**

For a resin with $D_p = 150\ \mu\text{m}$ and $E_c = 12\ \text{mJ/cm}^2$ (illustrative), a 100 µm layer with 50 µm of overcure (so that the layer bonds to the one beneath) needs $C_d = 150\ \mu\text{m}$.

```python
import math

Dp, Ec = 150.0, 12.0     # um, mJ/cm^2
target_Cd = 150.0        # um (100 um layer + 50 um overcure)
E0 = Ec * math.exp(target_Cd / Dp)
t_exp = E0 / 10.0        # s at 10 mW/cm^2
print(f"Required dose: {E0:.1f} mJ/cm^2, exposure: {t_exp:.2f} s")
```

**Output**

```text
Required dose: 32.6 mJ/cm^2, exposure: 3.26 s
```

Each additional $D_p$ of cure depth requires about $e\approx2.7$ times more dose, so overcure is expensive in both time and lateral resolution.

### Characterization

| Technique | Measures | Used For |
| --- | --- | --- |
| Real-time FTIR (RT-FTIR) | Functional group conversion vs time | Radical and cationic conversion kinetics |
| Photo-DSC | Heat release under illumination | Rate, total enthalpy, exotherm |
| Photorheology | $G'$ and $G''$ during exposure | Gel time and gel dose |
| Raman spectroscopy | Bond-specific conversion | Thick or turbid samples, in-situ monitoring |
| UV-vis spectroscopy | Initiator absorption and bleaching | Selecting initiator and concentration |
| Working-curve measurement | $C_d$ vs $E_0$ | Extracting $D_p$ and $E_c$ |
| Dynamic mechanical analysis (DMA) | $T_g$, modulus, crosslink density | Final thermomechanical performance |
| Solvent extraction (gel fraction) | Insoluble network fraction | Crosslinking completeness |
| EPR spectroscopy | Radical identity and concentration | Trapped radicals and radical-based kinetics |
| Headspace GC | Residual monomer | Biomedical and consumer compliance |

Degree of conversion from FTIR, using an internal reference band that does not change during reaction:

$$X = 1 - \frac{A_t/A_{ref,t}}{A_0/A_{ref,0}}$$

Typical monitored bands (approximate positions, system dependent): acrylate C=C stretch near 1635 cm⁻¹ and =CH₂ twist near 810 cm⁻¹, cycloaliphatic epoxide near 790 cm⁻¹, glycidyl ether epoxide near 910–915 cm⁻¹, and oxetane ring near 980 cm⁻¹.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Surface remains tacky | Oxygen inhibition (radical) | Nitrogen blanket, higher irradiance or initiator, thiol-ene or hybrid chemistry, post-cure under inert atmosphere or in a liquid medium |
| Cure depth too shallow | Short $D_p$, strong absorption or scattering | Reduce initiator or absorber content, longer wavelength, increase dose |
| Overcure, loss of fine features | Long $D_p$, light scattering | Add UV absorber or dye, reduce dose, use thinner layers |
| Cationic resin will not cure | Basic contamination or moisture | Remove amines or basic fillers, dry the resin, avoid humid storage |
| Cationic resin continues to shrink or warp after printing | Dark cure | Control post-cure temperature and time, stabilize parts before measuring |
| Parts warp or curl | High shrinkage stress | Add cationic component, lower acrylate functionality, reduce layer exposure |
| Parts are brittle | High crosslink density, multifunctional acrylate excess | Add urethane acrylate or polyol, reduce multifunctional monomer |
| Parts yellow | Initiator photoproducts, amines, oxidation | Switch initiator, avoid amine synergists, use aliphatic oligomers, add stabilizers |
| Resin gels in the vat | Stray light, dark reaction, unstable cationic hybrid | Shield from light, store cool, use inhibitors for radical systems, add acid scavengers carefully |
| Weak layer adhesion | Under-cure of the bonding region | Increase overcure, check $E_c$, review oxygen or moisture effects |

### Safety Considerations

- **Acrylate monomers** are skin sensitizers and irritants. Thin nitrile gloves can be permeated quickly, so change gloves promptly after contact and avoid skin exposure to uncured resin.
- **Photoinitiators** (some acylphosphine oxides in particular) face regulatory restrictions in certain applications. Verify current requirements.
- **Optical radiation hazards:** UV-A and violet (405 nm) light can injure eyes and skin, including retinal damage from high-intensity blue-violet sources. Use enclosures, interlocks, and rated eye protection.
- **Onium salts and photoacids:** hexafluoroantimonate and hexafluorophosphate salts can generate corrosive and toxic products (including hydrogen fluoride) under hydrolysis or decomposition. Handle with appropriate gloves, ventilation, and waste practices.
- **Thermal hazards:** bulk uncured resin with a high exotherm can overheat during cure. Keep uncured waste volumes small and fully cure waste before disposal where regulations permit.
- **Dark-cure and heat:** cationic resins left to cure in closed containers can warm. Do not store large volumes of partially cured material.

**Conclusion**

Radical and cationic photopolymerization are the two chain-growth chemistries behind vat photopolymerization. **Radical** systems offer very fast cure and a very broad monomer palette, but they suffer from oxygen inhibition, high shrinkage, and incomplete conversion at vitrification. **Cationic** systems are oxygen-insensitive and low-shrinkage and show useful dark cure, but they are slower, are poisoned by bases and moisture, and need sensitization to work at 365–405 nm. Hybrid resins combine the two to balance build speed, green strength, dimensional accuracy, and toughness. Quantitative design relies on matching initiator absorption to the light source, controlling inhibitors, and verifying conversion by spectroscopy, calorimetry, and working-curve measurements.

**Related Topics**

- Jacobs working curve measurement and resin calibration
- Photoinitiator photophysics (triplet lifetimes, cleavage quantum yields, bleaching)
- Thiol-ene, thiol-yne, and thiol-epoxy photopolymerization
- Controlled radical photopolymerization (photoiniferter and photo-RAFT resin research)
- Two-photon polymerization and nonlinear absorption initiators
- Oxygen-permeable window design for continuous liquid interface processes
- Light blockers, absorbers, and resolution control in resin design
- Post-processing: washing, thermal and UV post-cure, and dark-cure management
- Ceramic- and metal-filled photopolymer slurries (scattering, refractive index matching)
- Hydrogel and bioresin photochemistry (LAP, PEGDA, GelMA, cytocompatibility)
- Polymerization-induced shrinkage stress and distortion modeling