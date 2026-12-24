## Simple and Facilitated Diffusion


### Overview

**Passive transport** is the movement of a solute across a membrane down its electrochemical gradient without direct input of metabolic energy. Two forms are distinguished:

- **Simple diffusion**: a solute dissolves in the lipid bilayer and crosses by random thermal motion, with no protein involvement.
- **Facilitated diffusion**: a solute crosses through a membrane protein (a **channel** or a **carrier/uniporter**) that provides a specific pathway, still driven only by the electrochemical gradient.

Both processes move solute toward thermodynamic equilibrium and dissipate free energy stored in a gradient. Neither can accumulate a solute above its equilibrium distribution. The distinction lies in the pathway, the kinetics (linear versus saturable), and the selectivity.

**Key Points**

- Simple diffusion has a rate proportional to the driving force, shows no saturation, and is not stereospecific.
- Facilitated diffusion is protein-mediated, shows saturation (for carriers), specificity, competitive inhibition, and sensitivity to inhibitors, yet remains passive.
- Channels are typically much faster than carriers, with turnover of $10^6$ to $10^8$ ions per second compared with roughly $10^2$ to $10^4$ s⁻¹ for many carriers (approximate and protein-dependent).
- The direction of net flux is set by the electrochemical potential difference, not by concentration alone.

---

### Thermodynamic Basis

#### Chemical and Electrochemical Potential

The chemical potential of a solute $S$ is:

$$\mu_S = \mu_S^0 + RT\ln a_S$$

where $a_S$ is the activity (approximated by concentration $[S]$ in dilute solution). For a charged solute with valence $z$ in a region at electrical potential $\psi$, the **electrochemical potential** is:

$$\tilde{\mu}_S = \mu_S^0 + RT\ln[S] + zF\psi$$

The free energy change for moving one mole of solute from side 1 to side 2 is:

$$\Delta G = RT\ln\frac{[S]_2}{[S]_1} + zF\left(\psi_2 - \psi_1\right)$$

Passive transport occurs spontaneously only when $\Delta G < 0$. At equilibrium, $\Delta G = 0$, which yields the **Nernst equation**:

$$E_S = \frac{RT}{zF}\ln\frac{[S]_{out}}{[S]_{in}}$$

For uncharged solutes ($z = 0$), equilibrium means equal concentrations on both sides.

**Example: Free energy of glucose entry**

If extracellular glucose is 5 mM and intracellular free glucose is 1 mM at 310 K, glucose entry through a uniporter has:

$$\Delta G = RT\ln\frac{1}{5} = (8.314)(310)\ln(0.2) \approx -4.15\ \text{kJ/mol}$$

The value is negative, so facilitated entry is spontaneous. If intracellular glucose rose to 5 mM, $\Delta G = 0$ and net flux would stop.

---

### Simple Diffusion

#### Mechanism

A solute crossing by simple diffusion must (1) shed water of hydration at the interface, (2) partition into the hydrophobic core, (3) diffuse across the core, and (4) exit and rehydrate on the other side. The first step carries the largest energy cost for polar and charged species.

#### Fick's Laws

**Fick's first law** relates flux to the concentration gradient in a homogeneous medium:

$$J = -D\frac{dC}{dx}$$

where $J$ is flux (mol·cm⁻²·s⁻¹) and $D$ is the diffusion coefficient. **Fick's second law** describes time-dependent concentration change:

$$\frac{\partial C}{\partial t} = D\frac{\partial^2 C}{\partial x^2}$$

The **Stokes–Einstein relation** estimates $D$ for a spherical solute of radius $r$ in a medium of viscosity $\eta$:

$$D = \frac{k_BT}{6\pi\eta r}$$

Within a bilayer, the effective $D_m$ is lower and depends strongly on solute size, because the lipid chains behave as a viscous, structured medium.

#### Solubility–Diffusion Model

For a solute crossing a membrane of thickness $d$, the permeability coefficient is:

$$P = \frac{K\,D_m}{d}$$

where $K = [S]_{membrane}/[S]_{water}$ is the membrane/water partition coefficient. The net flux for an uncharged solute is:

$$J = P\left(C_{out} - C_{in}\right)$$

This is a linear relationship: doubling the concentration difference doubles the flux, with no plateau.

**Overton's rule** observes that permeability correlates with lipid solubility, so more lipophilic molecules cross faster. Within a homologous series, a plot of $\log P$ against $\log K$ is approximately linear, with size dependence causing deviations for larger molecules.

#### Charged Solutes: Goldman–Hodgkin–Katz Flux

In the presence of a membrane potential $\Delta\psi = \psi_{in} - \psi_{out}$, the flux of an ion through a membrane of constant field is:

$$J = P\,\frac{zF\Delta\psi}{RT}\cdot\frac{C_{in} - C_{out}\,e^{-zF\Delta\psi/RT}}{1 - e^{-zF\Delta\psi/RT}}$$

This applies when ions move independently and the electric field in the membrane is uniform. It is a standard approximation.

#### Typical Permeabilities in Protein-Free Bilayers

| Solute class | Examples | Approx. $P$ (cm/s) | Comment |
| --- | --- | --- | --- |
| Gases | $\text{O}_2$, $\text{CO}_2$, NO | $10^{-1}$ to $10^{1}$ | Often limited by unstirred layers |
| Small hydrophobic molecules | Steroids, benzene | High | Fast partitioning |
| Water | $\text{H}_2\text{O}$ | $\sim10^{-3}$ to $10^{-2}$ | Moderate through bilayer; much faster with aquaporins |
| Small polar uncharged | Urea, glycerol, ethanol | $10^{-6}$ to $10^{-4}$ | Increases with lipophilicity |
| Large polar uncharged | Glucose | $\sim10^{-8}$ to $10^{-10}$ | Requires carriers |
| Ions | $\text{Na}^+$, $\text{K}^+$, $\text{Cl}^-$ | $\sim10^{-12}$ to $10^{-14}$ | Require channels or transporters |

These ranges are approximate and depend on lipid composition, temperature, and method.

---

### Facilitated Diffusion

Facilitated diffusion lowers the activation barrier for crossing by providing a path that is energetically favorable for a specific solute. The protein does not change the equilibrium, only the rate at which equilibrium is approached.

```mermaid
flowchart TD
    A["Passive transport"] --> B["Simple diffusion"]
    A --> C["Facilitated diffusion"]
    B --> B1["Through lipid bilayer"]
    B --> B2["Linear in gradient; not saturable"]
    C --> D["Channel-mediated"]
    C --> E["Carrier-mediated (uniporter)"]
    D --> D1["Aqueous pore; gated or leak"]
    D --> D2["Very high rates; weak saturation"]
    E --> E1["Alternating-access conformational cycle"]
    E --> E2["Saturable; stereospecific; competitive inhibition"]
```

#### Comparison of Pathways

| Feature | Simple diffusion | Channel-mediated | Carrier-mediated |
| --- | --- | --- | --- |
| Protein required | No | Yes | Yes |
| Driving force | Electrochemical gradient | Electrochemical gradient | Electrochemical gradient |
| Kinetics | Linear, no saturation | Near-linear at low concentration; weak saturation at high concentration | Saturable (hyperbolic) |
| Specificity | Low (lipophilicity, size) | High (size, charge, dehydration) | Very high (stereospecific) |
| Competitive inhibition | No | Pore blockers | Yes |
| Gating | Not applicable | Often (voltage, ligand, force) | Not typically gated as such, but regulated |
| Typical turnover | Not defined | $10^6$ to $10^8$ s⁻¹ | $10^2$ to $10^4$ s⁻¹ |
| Temperature sensitivity ($Q_{10}$) | Often about 1.2 to 1.5 for aqueous diffusion | Low to moderate | Often 2 to 3 (conformational change) |
| Energy input | None | None | None |

#### Channels

Channels form a continuous aqueous pore. Solutes move through in single file or as a hydrated cluster, depending on pore width.

- **Leak (background) channels** are constitutively open, such as $\text{K}_{2P}$ channels contributing to the resting potential.
- **Gated channels** open in response to a stimulus:
  - **Voltage-gated** ($\text{Na}_V$, $\text{K}_V$, $\text{Ca}_V$)
  - **Ligand-gated** (nicotinic acetylcholine receptor, GABA$_A$ receptor, NMDA receptor)
  - **Mechanosensitive** (Piezo1/2, MscL, MscS)
  - **Temperature- or lipid-gated** (TRP family, Kir channels regulated by PI(4,5)P₂)
- **Aquaporins** are water channels that also exclude protons. Each monomer passes on the order of $10^9$ water molecules per second.
- **Bacterial porins** form β-barrel pores in outer membranes and allow passage of hydrophilic solutes below roughly 600 Da.

Selectivity mechanisms in channels include size exclusion, charge selection by rings of charged residues, and coordination of dehydrated ions. In the $\text{K}^+$ channel selectivity filter (signature sequence TVGYG), backbone carbonyl oxygens mimic the hydration shell of $\text{K}^+$ and give approximately 1000-fold selectivity for $\text{K}^+$ over $\text{Na}^+$ (channel-dependent).

#### Carriers (Uniporters)

A uniporter transports one solute species at a time without coupling to another solute or energy source. The **alternating-access mechanism** proposes that the binding site is exposed alternately to opposite sides of the membrane:

```mermaid
flowchart LR
    A["Outward-open, empty (E_o)"] -->|"S binds outside"| B["Outward-open, S bound (E_o·S)"]
    B -->|"Conformational change"| C["Inward-open, S bound (E_i·S)"]
    C -->|"S released inside"| D["Inward-open, empty (E_i)"]
    D -->|"Return conformational change"| A
```

Because the cycle is reversible, net flux follows the gradient. The carrier increases the unidirectional rate in both directions equally for a symmetric carrier, so the net direction is set by the gradient.

Representative uniporters:

| Transporter | Substrate | Location | Notes |
| --- | --- | --- | --- |
| GLUT1 | Glucose | Red blood cells, blood–brain barrier, many tissues | $K_m \approx$ 1–7 mM for glucose, depending on conditions |
| GLUT2 | Glucose, fructose, galactose | Liver, pancreatic β-cells, kidney, intestine (basolateral) | High $K_m$ (around 15–20 mM), a glucose sensor role |
| GLUT3 | Glucose | Neurons | Low $K_m$, high affinity |
| GLUT4 | Glucose | Muscle, adipose | Insulin-regulated insertion into the plasma membrane |
| GLUT5 | Fructose | Intestine | Fructose-specific |
| Nucleoside transporters (ENT) | Nucleosides | Many cells | Equilibrative |
| Mitochondrial pyruvate carrier | Pyruvate | Inner mitochondrial membrane | Requires proton gradient context in some descriptions, so classification depends on conditions [Inference] |
| Band 3 (AE1) | $\text{Cl}^-/\text{HCO}_3^-$ exchange | Red blood cells | An exchanger, not a uniporter, and listed here only for contrast |

---

### Kinetics

#### Michaelis–Menten Kinetics of Carrier-Mediated Transport

For a carrier with a single binding site and substrate concentration $[S]$ on the cis side (trans side initially empty), the initial rate is:

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

where $V_{max} = k_{cat}[T]_{total}$ and $[T]_{total}$ is the total carrier concentration. At low $[S]$, the rate is approximately linear ($v \approx V_{max}[S]/K_m$), resembling simple diffusion. At high $[S]$, the rate plateaus at $V_{max}$.

The **Lineweaver–Burk** (double-reciprocal) form is:

$$\frac{1}{v} = \frac{K_m}{V_{max}}\cdot\frac{1}{[S]} + \frac{1}{V_{max}}$$

#### Bidirectional (Equilibrium Exchange) Kinetics

Because facilitated diffusion is reversible, the net flux depends on substrate concentrations on both sides. For a symmetric carrier with equal affinity and rate constants for both faces:

$$v_{net} = \frac{V_{max}\left([S]_{out} - [S]_{in}\right)}{K_m + [S]_{out} + [S]_{in} + \dfrac{[S]_{out}[S]_{in}}{K_m}\cdot\alpha}$$

where $\alpha$ is a parameter related to the relative mobility of loaded versus empty carrier. In the simplest symmetric limit, a common approximation is:

$$v_{net} = V_{max}\frac{[S]_{out} - [S]_{in}}{K_m + [S]_{out} + [S]_{in}}$$

Detailed treatments identify **zero-trans**, **equilibrium exchange**, **infinite-trans**, and **infinite-cis** experimental protocols, whose different apparent $K_m$ and $V_{max}$ values distinguish carrier mechanisms. Some carriers display **asymmetry** (the inward and outward $K_m$ values differ) and **trans-acceleration** (flux increases when substrate is present on the trans side), which is evidence of a mobile carrier cycle in which loaded carriers reorient faster than empty ones. GLUT1 in erythrocytes is a classic example of asymmetry.

#### Competitive and Noncompetitive Inhibition

- **Competitive inhibitors** bind the same site and raise the apparent $K_m$ without changing $V_{max}$:

$$K_m^{app} = K_m\left(1 + \frac{[I]}{K_i}\right)$$

For GLUT1, 3-O-methylglucose and D-galactose compete with glucose. **Cytochalasin B** binds the cytoplasmic face and inhibits glucose transport in a manner that behaves as noncompetitive with respect to external glucose in many experimental protocols.

- **Stereospecificity**: D-glucose is transported by GLUT1 at orders of magnitude higher rates than L-glucose, which is essentially not transported.

#### Channel Kinetics and Saturation

For a single-ion pore with a high-affinity binding site, flux saturates with concentration, described by an Eyring rate-theory model with multiple barriers and wells. Experimentally, the single-channel current $i$ often depends nonlinearly on ion concentration, plateauing at several tens to hundreds of mM for selective channels. The single-channel conductance is:

$$\gamma = \frac{i}{V_m - E_{rev}}$$

and the number of ions passing per second is:

$$\text{Ions per second} = \frac{i}{ze}$$

Gating adds a probability factor to the macroscopic current:

$$I = N\,i\,P_o$$

where $N$ is the number of channels and $P_o$ is the open probability.

#### Distinguishing Simple from Facilitated Diffusion Experimentally

```mermaid
flowchart TD
    A["Measure initial uptake rate vs. substrate concentration"] --> B{"Rate saturates at high concentration?"}
    B -->|"No, linear"| C["Consistent with simple diffusion"]
    B -->|"Yes, hyperbolic"| D["Consistent with carrier-mediated facilitated diffusion"]
    D --> E{"Inhibited by structural analogs, stereospecific, sensitive to specific inhibitors?"}
    E -->|"Yes"| F["Carrier mediation supported"]
    E -->|"No"| G["Reconsider: possible nonspecific or mixed pathways"]
    C --> H{"Rate correlates with lipophilicity and is unaffected by inhibitors?"}
    H -->|"Yes"| I["Simple diffusion supported"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Transport Rate vs Solute Concentration (svg_diagram)</title>
<text x="320" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Transport Rate vs Solute Concentration (svg_diagram)</text>
<line x1="80" y1="320" x2="590" y2="320" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="50" stroke="currentColor" stroke-width="2" />
<polyline points="590,320 578,314 578,326" fill="currentColor" stroke="currentColor" />
<polyline points="80,50 74,62 86,62" fill="currentColor" stroke="currentColor" />
<text x="335" y="352" font-size="13" text-anchor="middle" fill="currentColor">Solute concentration difference</text>
<text x="28" y="185" font-size="13" text-anchor="middle" fill="currentColor" transform="rotate(-90 28 185)">Initial transport rate</text>
<line x1="80" y1="290" x2="560" y2="150" stroke="#c62828" stroke-width="3" />
<path d="M80 320 C130 150 230 95 330 82 C430 72 500 68 560 66" stroke="#1565c0" stroke-width="3" fill="none" />
<line x1="80" y1="66" x2="560" y2="66" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="590" y="62" font-size="12" fill="currentColor">Vmax</text>
<line x1="215" y1="320" x2="215" y2="192" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="80" y1="192" x2="215" y2="192" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="215" y="338" font-size="12" text-anchor="middle" fill="currentColor">Km</text>
<text x="60" y="196" font-size="12" text-anchor="end" fill="currentColor">Vmax/2</text>
<text x="400" y="55" font-size="12" fill="#1565c0">Facilitated (carrier): saturable</text>
<text x="400" y="188" font-size="12" fill="#c62828">Simple diffusion: linear</text>
</svg>

---

### Factors Affecting Passive Transport

| Factor | Simple diffusion | Facilitated diffusion |
| --- | --- | --- |
| Concentration gradient | Flux increases linearly | Increases then saturates (carriers) |
| Membrane potential | Affects charged solutes via the GHK relation | Affects charged solutes and can gate voltage-dependent channels |
| Temperature | Modest increase (diffusion and partitioning) | Larger increase for carriers because conformational steps are temperature sensitive |
| Solute lipophilicity | Strongly increases permeability | Relatively unimportant, replaced by binding specificity |
| Solute size | Larger solutes diffuse more slowly in the bilayer | Defined by pore or binding-site dimensions |
| Membrane lipid composition | Chain length, unsaturation, and cholesterol alter $K$ and $D_m$ | Lipids modulate protein conformational equilibria and gating |
| Membrane surface area | Flux scales with area | Flux scales with number of functional transporters |
| Regulators | None specific | Insertion and trafficking (GLUT4), phosphorylation, ligand binding, inhibitors |

#### Regulation of Facilitated Diffusion

- **Insulin-regulated GLUT4 trafficking.** In muscle and adipocytes, insulin binding to its receptor activates PI3K and Akt signaling, which triggers translocation of GLUT4-containing vesicles to the plasma membrane and raises glucose uptake several-fold. Muscle contraction also promotes GLUT4 translocation by an insulin-independent route.
- **AQP2 trafficking.** Vasopressin in the renal collecting duct raises cAMP, activates PKA, and drives insertion of aquaporin-2 vesicles into the apical membrane.
- **Channel gating.** Voltage, ligands, mechanical force, and temperature modulate open probability.
- **Expression control.** Hypoxia-inducible factor upregulates GLUT1 in many hypoxic or tumor cells.

---

### Special Cases

#### Osmosis as Passive Water Diffusion

Water moves down its chemical potential gradient, which depends on solute concentration (water potential). Net water flow across a semipermeable membrane is:

$$J_v = L_p\left(\Delta P - \sigma\,\Delta\Pi\right)$$

where $L_p$ is the hydraulic conductivity, $\Delta\Pi$ is the osmotic pressure difference, $\sigma$ is the reflection coefficient, and $\Pi = iCRT$. Water traverses both the bilayer (simple diffusion) and aquaporins (facilitated diffusion). The activation energy for water transport helps distinguish routes: roughly 10–15 kcal/mol for the bilayer versus about 4–5 kcal/mol for aquaporin-mediated flow [Inference: values vary with the system].

#### Respiratory Gases

$\text{O}_2$ and $\text{CO}_2$ cross by simple diffusion through lipid bilayers. Some cells also express gas-permeable channels (for example, certain aquaporins and Rh proteins have been reported to conduct $\text{CO}_2$ or $\text{NH}_3$), and the extent of their physiological role is debated [Inference]. In the lungs, gas exchange across the alveolar–capillary barrier follows Fick's law, scaled by area, thickness, and solubility:

$$\dot{V}_{gas} = \frac{A}{d}\,D\,\left(P_1 - P_2\right)$$

where $P_1 - P_2$ is the partial pressure difference.

#### Weak Acids and Bases

Weak electrolytes cross mainly in the neutral form. For a weak acid HA:

$$f_{neutral} = \frac{1}{1 + 10^{\,\text{pH}-\text{p}K_a}}$$

and for a weak base B:

$$f_{neutral} = \frac{1}{1 + 10^{\,\text{p}K_a-\text{pH}}}$$

This gives rise to **ion trapping**: at equilibrium, the neutral species concentrations are equal on both sides, but total concentrations differ by the ionization ratio, so weak bases accumulate in acidic compartments.

#### Facilitated Diffusion Across Epithelia

In the small intestine, glucose is taken up apically by the secondary active transporter SGLT1 (which concentrates glucose inside the cell) and exits across the basolateral membrane through GLUT2 by facilitated diffusion. The overall transepithelial flux is therefore a combination of active and passive steps, and the passive step is an essential component of net absorption.

---

### Worked Examples

**Example: Simple diffusion flux of a lipophilic solute**

A solute has $K = 50$, $D_m = 1\times10^{-7}\ \text{cm}^2/\text{s}$ in the membrane, and the membrane thickness is $d = 4\times10^{-7}\ \text{cm}$ (4 nm). The permeability is:

$$P = \frac{K D_m}{d} = \frac{50\times10^{-7}}{4\times10^{-7}} = 12.5\ \text{cm/s}$$

This value is at the very high end and would likely be limited in practice by the unstirred aqueous layers next to the membrane, which cap the measurable permeability at roughly $10^{-2}$ to $10^{-1}$ cm/s for typical unstirred layer thicknesses. With $C_{out} - C_{in} = 1\ \text{mM} = 10^{-6}\ \text{mol/cm}^3$, the idealized flux is $J = 12.5\times10^{-6}\ \text{mol·cm}^{-2}\text{s}^{-1}$, and the real flux would be limited by the unstirred layer.

**Example: Fitting carrier kinetics**

Glucose uptake into erythrocytes at 0 °C (zero-trans) gives:

| $[S]$ (mM) | $v$ (arbitrary units) |
| --- | --- |
| 1 | 0.33 |
| 2 | 0.50 |
| 5 | 0.71 |
| 10 | 0.83 |
| 20 | 0.91 |

Using a Michaelis–Menten model, $V_{max} = 1.0$ and $K_m = 2$ mM fit the data:

- At $[S] = 1$: $v = (1)(1)/(2+1) = 0.33$
- At $[S] = 2$: $v = 2/4 = 0.50$
- At $[S] = 5$: $v = 5/7 = 0.71$
- At $[S] = 10$: $v = 10/12 = 0.83$
- At $[S] = 20$: $v = 20/22 = 0.91$

The hyperbolic increase is characteristic of facilitated diffusion by a carrier. A purely simple diffusion mechanism would produce a straight line.

**Example: Competitive inhibition**

With $K_m = 2$ mM and an inhibitor at $[I] = 4$ mM with $K_i = 2$ mM:

$$K_m^{app} = 2\left(1 + \frac{4}{2}\right) = 6\ \text{mM}$$

At $[S] = 6$ mM, the rate falls from $v = 6/8 = 0.75\,V_{max}$ (uninhibited) to $v = 6/12 = 0.50\,V_{max}$ (inhibited).

**Example: Ions through a channel**

A channel with unitary conductance 20 pS held at 60 mV driving force passes:

$$i = \gamma\,(V_m - E_{rev}) = (20\times10^{-12}\ \text{S})(0.060\ \text{V}) = 1.2\times10^{-12}\ \text{A} = 1.2\ \text{pA}$$



$$\text{Ions per second} = \frac{1.2\times10^{-12}}{1.602\times10^{-19}} \approx 7.5\times10^{6}\ \text{ions/s}$$

With open probability $P_o = 0.1$ and $N = 1000$ channels, the macroscopic current is:

$$I = N\,i\,P_o = (1000)(1.2\ \text{pA})(0.1) = 120\ \text{pA}$$

**Example: Python fit of Michaelis–Menten parameters and comparison with simple diffusion**

```python
import numpy as np
from scipy.optimize import curve_fit

def michaelis_menten(S, vmax, km):
    return vmax * S / (km + S)

def simple_diffusion(S, p):
    return p * S

S = np.array([1.0, 2.0, 5.0, 10.0, 20.0])
v = np.array([0.33, 0.50, 0.71, 0.83, 0.91])

popt_mm, _ = curve_fit(michaelis_menten, S, v, p0=[1.0, 1.0])
popt_sd, _ = curve_fit(simple_diffusion, S, v, p0=[0.1])

def sse(f, popt):
    return np.sum((v - f(S, *popt)) ** 2)

print(f"Michaelis-Menten fit: Vmax = {popt_mm[0]:.2f}, Km = {popt_mm[1]:.2f} mM")
print(f"Simple diffusion fit: P = {popt_sd[0]:.3f}")
print(f"SSE (MM)     = {sse(michaelis_menten, popt_mm):.4f}")
print(f"SSE (linear) = {sse(simple_diffusion, popt_sd):.4f}")

# Competitive inhibition
km, ki, I = 2.0, 2.0, 4.0
km_app = km * (1 + I / ki)
print(f"Apparent Km with inhibitor = {km_app:.1f} mM")
print(f"Rate at S=6 uninhibited = {6/(km+6):.2f} Vmax; inhibited = {6/(km_app+6):.2f} Vmax")

# Channel throughput
gamma, drive = 20e-12, 0.060
i = gamma * drive
e = 1.602e-19
print(f"Single-channel current = {i*1e12:.2f} pA; ions/s = {i/e:.2e}")
```

**Output**

```plaintext
Michaelis-Menten fit: Vmax = 1.00, Km = 2.00 mM
Simple diffusion fit: P = 0.0xx
SSE (MM)     = 0.0000
SSE (linear) = large relative to MM
Apparent Km with inhibitor = 6.0 mM
Rate at S=6 uninhibited = 0.75 Vmax; inhibited = 0.50 Vmax
Single-channel current = 1.20 pA; ions/s = 7.49e+06
```

The simple diffusion fit and SSE values are shown qualitatively, because the exact fitted slope and error depend on the fitting routine. The key point is that the hyperbolic model fits the data far better than the linear model.

---

### Comparison with Other Transport Modes

| Property | Simple diffusion | Facilitated diffusion | Primary active transport | Secondary active transport |
| --- | --- | --- | --- | --- |
| Protein needed | No | Yes | Yes | Yes |
| Energy source | Gradient only | Gradient only | ATP, light, redox | Ion gradient from another process |
| Direction | Down gradient | Down gradient | Up gradient possible | Up gradient possible for one solute |
| Saturable | No | Carriers yes; channels weakly | Yes | Yes |
| Specificity | Low | High | High | High |
| Can accumulate solute above equilibrium | No | No | Yes | Yes |
| Examples | $\text{O}_2$, $\text{CO}_2$, steroids | GLUT1, $\text{K}^+$ channels, aquaporins | $\text{Na}^+/\text{K}^+$-ATPase, SERCA | SGLT1, $\text{Na}^+/\text{Ca}^{2+}$ exchanger |

---

### Experimental Approaches

| Method | Application |
| --- | --- |
| Radiolabeled or fluorescent uptake assays | Measure initial rates as a function of concentration to extract $K_m$ and $V_{max}$ |
| Proteoliposome reconstitution | Purified transporter inserted into liposomes to isolate protein-specific activity from other pathways |
| Patch-clamp electrophysiology | Direct measurement of channel currents, gating, and selectivity |
| Planar lipid bilayers | Single-channel recordings of reconstituted proteins |
| Stopped-flow light scattering | Osmotic water permeability of vesicles and cells ($P_f$) |
| Cytochalasin B or phloretin inhibitor studies | Identify GLUT-mediated uptake |
| Knockout or knockdown | Test dependence on specific transporter genes |
| Structure determination (X-ray, cryo-EM) | Reveal pore architecture and alternating-access states |
| Molecular dynamics and free-energy calculations | Estimate permeation barriers and transport pathways |
| Isothermal titration and radioligand binding | Measure substrate affinity independent of transport |

---

### Biological and Clinical Significance

| Context | Role |
| --- | --- |
| Respiration | $\text{O}_2$ and $\text{CO}_2$ exchange by simple diffusion across alveolar membranes |
| Glucose homeostasis | GLUT4 translocation in muscle and fat after insulin signaling regulates postprandial glucose clearance, and impaired translocation contributes to insulin resistance |
| Brain energy supply | GLUT1 at the blood–brain barrier supplies glucose, and GLUT1 deficiency syndrome causes seizures and developmental delay |
| Renal water handling | AQP2 trafficking controls urine concentration, and defects cause nephrogenic diabetes insipidus |
| Nerve and muscle function | Gated channels convert electrochemical gradients into electrical signals |
| Cystic fibrosis | CFTR is a regulated anion channel, and its defects alter epithelial fluid transport |
| Pharmacology | Passive permeability determines oral absorption of many drugs, and uptake carriers or efflux pumps modify it |
| Toxicology | Lipophilic toxins cross membranes readily by simple diffusion and accumulate in fat |
| Oncology | Many tumors upregulate GLUT1, which is exploited in FDG-PET imaging where fluorodeoxyglucose enters by GLUT-mediated transport |
| Pathogenesis | Pore-forming toxins and viral channels (viroporins) bypass normal selectivity |

---

### Common Misconceptions

- **"Facilitated diffusion uses energy."** It does not. The gradient provides the free energy, and the protein only provides a pathway.
- **"Facilitated diffusion can move a solute against its gradient."** It cannot. Net flux stops at equilibrium.
- **"Carriers and channels are the same."** Channels form open pores and are fast, whereas carriers undergo conformational cycles and are slower and saturable.
- **"Channels never saturate."** Selective channels show saturation at high concentrations because of binding in the pore, although this occurs at higher concentrations than for most carriers.
- **"Simple diffusion is the same as osmosis."** Osmosis is the net diffusion of water across a selectively permeable membrane in response to a solute gradient. It is one special case of passive transport.
- **"Charged solutes follow only the concentration gradient."** Their direction is set by the electrochemical gradient, which includes the membrane potential.
- **"Aquaporins are required for water to cross membranes."** Water crosses lipid bilayers by simple diffusion at measurable rates, and aquaporins increase the rate substantially.
- **"Faster transport means a larger driving force."** Rate also depends on permeability, the number of transporters, and open probability.

---

**Key Points**

- Both simple and facilitated diffusion are passive and obey the direction set by $\Delta\tilde{\mu}$, with equilibrium at $\Delta G = 0$.
- Simple diffusion follows Fick's law and the solubility–diffusion model, $P = K D_m/d$, with flux linear in the gradient.
- Facilitated diffusion uses channels or carriers, giving selectivity, saturation (carriers), inhibition, and regulation by gating and trafficking.
- Carrier kinetics are described by $v = V_{max}[S]/(K_m + [S])$, and competitive inhibition raises the apparent $K_m$.
- Charged-solute flux and resting potentials arise from the combined effects of concentration gradients and membrane potential, as captured by the Nernst and GHK relations.

**Conclusion**

Simple and facilitated diffusion are the two passive routes by which solutes cross biological membranes. Simple diffusion relies on partitioning into and diffusion across the lipid core, and it is fast for small, nonpolar solutes and extremely slow for ions and large polar molecules. Facilitated diffusion overcomes the bilayer barrier for specific solutes by providing a protein pathway, with channels delivering very high throughput and carriers providing stereospecific, saturable transport through alternating-access cycles. Because both modes are driven solely by the electrochemical gradient, they are the mechanisms through which cells use gradients established by active transport, and they are fundamental to nutrient uptake, gas exchange, osmoregulation, and electrical signaling.

**Related Topics**

- Selective permeability and the solubility–diffusion model
- Ion channels: gating, selectivity, and patch-clamp electrophysiology
- Aquaporins and water transport
- Glucose transporters (GLUT and SGLT families)
- Primary and secondary active transport
- Membrane potential, the Nernst equation, and the GHK equation
- Osmosis, tonicity, and cell volume regulation
- Enzyme-like kinetics of transporters and inhibitor analysis
- Alternating-access mechanisms and transporter structural biology
- Drug permeability and the role of passive diffusion in pharmacokinetics