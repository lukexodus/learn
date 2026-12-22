## Redox Potential

### Definition and Scope

**Redox potential** (reduction potential, $E$) is a measure of the tendency of a chemical species to acquire electrons and become reduced. It is expressed in volts (V) relative to a reference half-cell, conventionally the Standard Hydrogen Electrode (SHE). In biochemistry, redox potentials quantify the thermodynamic driving force for electron transfer between biological molecules such as NADH, quinones, cytochromes, iron-sulfur clusters, and oxygen. They connect directly to the free energy available for ATP synthesis, biosynthesis, and redox signaling.

**Refresher on Gibbs free energy:** The Gibbs free energy change ($\Delta G$) of a reaction is the maximum non-expansion work obtainable at constant temperature and pressure. A negative $\Delta G$ indicates a spontaneous reaction under the stated conditions. Redox potential is the electrical expression of this quantity for electron-transfer reactions.

**Key Points**

- A **more negative** $E$ means a stronger electron donor (reductant); a **more positive** $E$ means a stronger electron acceptor (oxidant).
- Electrons flow spontaneously from a couple with a lower $E$ to a couple with a higher $E$.
- The free energy change of a redox reaction is $\Delta G = -nF\Delta E$.
- The biochemical standard potential $E^{\circ\prime}$ is defined at pH 7, unlike the chemical standard $E^{\circ}$ at pH 0.
- Actual potentials inside cells depend on concentration ratios, pH, temperature, and protein environment, and they differ from tabulated standard values.

---

### Fundamental Concepts

#### Half-Reactions and Redox Couples

Every redox reaction can be split into two half-reactions: an oxidation (loss of electrons) and a reduction (gain of electrons). A **redox couple** is an oxidized/reduced pair written as a reduction:

$$\text{Ox} + n\,e^- \rightarrow \text{Red}$$

Biological examples include:

- $\text{NAD}^+ + \text{H}^+ + 2e^- \rightarrow \text{NADH}$
- $\text{Fumarate} + 2\text{H}^+ + 2e^- \rightarrow \text{Succinate}$
- $\text{Cyt } c\,(\text{Fe}^{3+}) + e^- \rightarrow \text{Cyt } c\,(\text{Fe}^{2+})$
- $\tfrac{1}{2}\text{O}_2 + 2\text{H}^+ + 2e^- \rightarrow \text{H}_2\text{O}$

#### Sign Convention and Reference Electrode

Under the IUPAC convention, all potentials are reported as **reduction potentials**. The SHE (platinum electrode, 1 atm $\text{H}_2$, unit activity of $\text{H}^+$) is assigned $E^{\circ} = 0.000$ V at all temperatures. A measured value is always relative to a reference electrode, so values must be converted when different references are used (Ag/AgCl with 3 M KCl is approximately +0.21 V versus SHE at 25 °C; saturated calomel is approximately +0.24 V).

#### Standard Potential $E^{\circ}$ Versus Biochemical Standard Potential $E^{\circ\prime}$

| Quantity | Symbol | Standard conditions |
| --- | --- | --- |
| Chemical standard potential | $E^{\circ}$ | All species at unit activity, including $[\text{H}^+] = 1$ M (pH 0) |
| Biochemical standard potential | $E^{\circ\prime}$ | All species at 1 M except $[\text{H}^+] = 10^{-7}$ M (pH 7) |
| Midpoint potential at pH 7 | $E_{m,7}$ | Experimentally measured potential at which [Ox] = [Red] at pH 7 |
| Actual (in vivo) potential | $E$ or $E_h$ | Real concentrations, pH, and temperature |

For the hydrogen couple, $E^{\circ} = 0$ V but $E^{\circ\prime} = -0.414$ V, because lowering $[\text{H}^+]$ makes protons a weaker oxidant.

---

### Thermodynamic Foundations

#### Relationship to Free Energy

For a reaction transferring $n$ moles of electrons per mole of reaction:

$$\Delta G = -nF\Delta E$$



$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$



$$\Delta E = E_{\text{acceptor}} - E_{\text{donor}}$$

where $F$ is the Faraday constant (96.485 kJ·V⁻¹·mol⁻¹, equivalent to 96,485 C·mol⁻¹) and $E_{\text{acceptor}}$ and $E_{\text{donor}}$ are the potentials of the couples that accept and donate electrons, respectively. A positive $\Delta E$ corresponds to a negative $\Delta G$ and a spontaneous reaction.

#### Relationship to the Equilibrium Constant

At equilibrium, $\Delta E = 0$ and $\Delta G = 0$, so:

$$\Delta E^{\circ\prime} = \frac{RT}{nF}\ln K'_{eq}$$

At 25 °C, this simplifies to:

$$\log_{10} K'_{eq} = \frac{n\,\Delta E^{\circ\prime}}{0.05916\ \text{V}}$$

Every $59.16/n$ mV of $\Delta E^{\circ\prime}$ corresponds to a tenfold change in $K'_{eq}$.

| $\Delta E^{\circ\prime}$ (V), $n=2$ | $\Delta G^{\circ\prime}$ (kJ/mol) | $K'_{eq}$ (25 °C) |
| --- | --- | --- |
| 0.03 | −5.8 | ≈ 10 |
| 0.06 | −11.6 | ≈ $1.1\times10^{2}$ |
| 0.10 | −19.3 | ≈ $2.4\times10^{3}$ |
| 0.20 | −38.6 | ≈ $5.8\times10^{6}$ |
| 0.50 | −96.5 | ≈ $8.0\times10^{16}$ |
| 1.00 | −193.0 | ≈ $6.4\times10^{33}$ |

#### The Nernst Equation

The potential of a couple under non-standard concentrations is given by the Nernst equation:

$$E = E^{\circ} - \frac{RT}{nF}\ln\frac{[\text{Red}]}{[\text{Ox}]} = E^{\circ} + \frac{RT}{nF}\ln\frac{[\text{Ox}]}{[\text{Red}]}$$

At 25 °C, $\frac{2.303RT}{F} = 59.16$ mV. At 37 °C, it is 61.54 mV. For a two-electron couple at 37 °C, each tenfold change in the [Ox]/[Red] ratio shifts $E$ by about 30.8 mV.

**Important property:** $E$ is an *intensive* quantity. It is not multiplied by stoichiometric coefficients when a half-reaction is scaled. $\Delta G$, in contrast, is *extensive*. When half-reactions are summed to make a new half-reaction with a different electron count, the $nE$ products (that is, the free energies) are added, not the potentials.

#### pH Dependence (Proton-Coupled Electron Transfer)

If $m$ protons are consumed per $n$ electrons:

$$\text{Ox} + m\text{H}^+ + n e^- \rightarrow \text{Red}$$



$$E = E^{\circ} + \frac{RT}{nF}\ln\frac{[\text{Ox}][\text{H}^+]^m}{[\text{Red}]}$$

Rearranged at 25 °C:

$$E = E^{\circ} - 0.05916\,\frac{m}{n}\,\text{pH} + \frac{0.05916}{n}\log_{10}\frac{[\text{Ox}]}{[\text{Red}]}$$

The midpoint potential therefore changes by $-59.2\,(m/n)$ mV per pH unit. For a $2\text{H}^+/2e^-$ quinone couple, this slope is −59 mV per pH unit. For a pure electron-transfer center with no proton coupling ($m = 0$), such as a typical heme iron, the slope is zero within the pH range where no protonation event occurs. Where a nearby ionizable group changes protonation state upon redox change, a **redox-Bohr effect** produces a smaller, pH-dependent slope.

#### Temperature Dependence

Because $E$ depends on $RT/nF$ and on the entropy of the half-reaction, the temperature coefficient $dE^{\circ}/dT = \Delta S^{\circ}/nF$ reports the reaction entropy. Many tabulated values assume 25 °C, while mammalian physiology is near 37 °C.

---

### Biological Redox Couples

**Example:** Approximate biochemical standard potentials ($E^{\circ\prime}$, pH 7, 25 °C). Values vary slightly between literature sources and experimental conditions.

| Couple | $n$ | $E^{\circ\prime}$ (V) |
| --- | --- | --- |
| $\text{H}^+/\text{H}_2$ | 2 | −0.414 |
| Ferredoxin (plant-type, ox/red) | 1 | ≈ −0.43 |
| $\text{NADP}^+/\text{NADPH}$ | 2 | −0.324 |
| $\text{NAD}^+/\text{NADH}$ | 2 | −0.320 |
| Acetoacetate / β-hydroxybutyrate | 2 | −0.346 |
| Lipoate (ox/red) | 2 | −0.29 |
| Thioredoxin (ox/red, *E. coli* Trx1) | 2 | ≈ −0.27 |
| GSSG / 2 GSH | 2 | ≈ −0.24 (reported range −0.23 to −0.26) |
| FAD/FADH₂ (free in solution) | 2 | −0.219 |
| Acetaldehyde / ethanol | 2 | −0.197 |
| Pyruvate / lactate | 2 | −0.185 |
| Oxaloacetate / malate | 2 | −0.166 |
| Fumarate / succinate | 2 | +0.031 |
| Ubiquinone / ubiquinol | 2 | +0.045 |
| Cytochrome $b$ (mitochondrial, $b_H$-type) | 1 | ≈ +0.077 |
| Cytochrome $c_1$ | 1 | ≈ +0.22 |
| Cytochrome $c$ | 1 | +0.254 |
| Cytochrome $a_3$ | 1 | ≈ +0.35 |
| $\tfrac{1}{2}\text{O}_2/\text{H}_2\text{O}$ | 2 | +0.816 |

### The Redox Tower

The "redox tower" arranges couples from the most negative (top) to the most positive (bottom). Electrons "fall" from a reduced member of a higher couple to the oxidized member of a lower couple, releasing free energy proportional to the vertical distance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 540" width="720" height="540" role="img" aria-label="Biological Redox Tower (svg_diagram)">
<title>Biological Redox Tower (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">Biological Redox Tower at pH 7 (svg_diagram)</text>
<text x="260" y="50" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Stronger reductants (more negative E°')</text>
<line x1="260" y1="60" x2="260" y2="492" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="260" cy="80" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="85" font-size="13" fill="currentColor" font-family="sans-serif">Ferredoxin (ox/red)</text>
<text x="640" y="85" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">−0.43 V</text>
<circle cx="260" cy="118" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="123" font-size="13" fill="currentColor" font-family="sans-serif">NAD⁺ / NADH</text>
<text x="640" y="123" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">−0.320 V</text>
<circle cx="260" cy="156" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="161" font-size="13" fill="currentColor" font-family="sans-serif">FAD / FADH₂ (free)</text>
<text x="640" y="161" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">−0.219 V</text>
<circle cx="260" cy="194" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="199" font-size="13" fill="currentColor" font-family="sans-serif">Pyruvate / lactate</text>
<text x="640" y="199" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">−0.185 V</text>
<circle cx="260" cy="232" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="237" font-size="13" fill="currentColor" font-family="sans-serif">Fumarate / succinate</text>
<text x="640" y="237" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.031 V</text>
<circle cx="260" cy="270" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="275" font-size="13" fill="currentColor" font-family="sans-serif">Ubiquinone / ubiquinol</text>
<text x="640" y="275" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.045 V</text>
<circle cx="260" cy="308" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="313" font-size="13" fill="currentColor" font-family="sans-serif">Cytochrome b (Fe³⁺/Fe²⁺)</text>
<text x="640" y="313" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.077 V</text>
<circle cx="260" cy="346" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="351" font-size="13" fill="currentColor" font-family="sans-serif">Cytochrome c₁</text>
<text x="640" y="351" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.22 V</text>
<circle cx="260" cy="384" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="389" font-size="13" fill="currentColor" font-family="sans-serif">Cytochrome c</text>
<text x="640" y="389" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.254 V</text>
<circle cx="260" cy="422" r="6" fill="#4a90d9" stroke="currentColor" />
<text x="285" y="427" font-size="13" fill="currentColor" font-family="sans-serif">Cytochrome a₃</text>
<text x="640" y="427" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.35 V</text>
<circle cx="260" cy="460" r="6" fill="#e07b39" stroke="currentColor" />
<text x="285" y="465" font-size="13" fill="currentColor" font-family="sans-serif">O₂ / H₂O</text>
<text x="640" y="465" text-anchor="end" font-size="13" fill="currentColor" font-family="sans-serif">+0.816 V</text>
<path d="M 240 118 L 230 118 L 230 460 L 240 460" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="222" y="285" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">NADH → O₂</text>
<text x="222" y="302" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">ΔE°' = 1.136 V</text>
<text x="260" y="512" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Stronger oxidants (more positive E°')</text>
<text x="360" y="532" text-anchor="middle" font-size="11" fill="currentColor" font-family="sans-serif">Spacing is schematic; values are approximate and condition-dependent</text>
</svg>

---

### Redox Cofactors and Their Potentials

#### Pyridine Nucleotides (NAD(H) and NADP(H))

NAD⁺/NADH and NADP⁺/NADPH transfer a hydride ion ($\text{H}^-$, equivalent to $2e^- + \text{H}^+$) in a single two-electron step. Their standard potentials are nearly identical (about −0.32 V), but cells maintain the two pools at very different redox states, which assigns them different roles:

- **NAD⁺/NADH** is kept largely oxidized (free cytosolic NAD⁺/NADH on the order of several hundred), which favors catabolic oxidations that *produce* NADH.
- **NADP⁺/NADPH** is kept largely reduced (NADPH/NADP⁺ on the order of 100 in many cells), which favors reductive biosynthesis and antioxidant defense that *consume* NADPH.

Values of these ratios vary between cell types, compartments, and measurement methods.

#### Flavins (FAD and FMN)

Flavins can accept one or two electrons through three redox states: oxidized quinone (Fl), semiquinone radical (FlH• or Fl•⁻), and fully reduced hydroquinone (FlH₂ or FlH⁻). Free flavin has a two-electron potential of about −0.22 V. In flavoproteins, the potential ranges widely, approximately from −0.45 V to +0.15 V, depending on the protein environment. Because flavins can stabilize the semiquinone, they act as converters between two-electron donors (such as NADH) and one-electron acceptors (such as iron-sulfur clusters, hemes, and quinones).

#### Quinones (Ubiquinone, Menaquinone, Plastoquinone)

Quinones are lipid-soluble, proton-coupled carriers that move electrons and protons within membranes. For ubiquinone:

- $\text{Q} + e^- \rightarrow \text{Q}^{\bullet-}$ has $E_1 \approx -0.16$ V (free in aqueous solution).
- $\text{Q}^{\bullet-} + 2\text{H}^+ + e^- \rightarrow \text{QH}_2$ has $E_2 \approx +0.28$ V.
- The overall two-electron potential is the average of the two one-electron steps: $E_{2e} = (E_1 + E_2)/2 \approx +0.045$ V.

Because $E_1 \ll E_2$, the free semiquinone is thermodynamically unstable and has a very low steady-state concentration. This feature enables mechanisms in which a semiquinone is stabilized only at specific protein sites, as in the Q cycle.

**Semiquinone stability** is quantified by the comproportionation constant for $\text{Ox} + \text{Red} \rightleftharpoons 2\,\text{SQ}$:

$$K_{s} = \frac{[\text{SQ}]^2}{[\text{Ox}][\text{Red}]} = 10^{(E_1 - E_2)/0.05916}$$

#### Hemes and Cytochromes

Heme iron cycles between Fe³⁺ and Fe²⁺ in a one-electron step. The potential is set by the axial ligands, the surrounding protein, and the heme type (a, b, c, d). Representative values are approximate:

| Protein / heme environment | Axial ligands | Approximate $E_m$ (V) |
| --- | --- | --- |
| Cytochrome P450 (substrate-free) | Cys / H₂O | ≈ −0.3 |
| Myoglobin (Fe³⁺/Fe²⁺) | His / H₂O | ≈ +0.05 |
| Cytochrome $b_5$ | His / His | ≈ 0.0 |
| Cytochrome $c$ (mitochondrial) | His / Met | ≈ +0.25 |

Thiolate (Cys) ligation strongly stabilizes Fe³⁺ and gives a very negative potential, while His/Met ligation favors Fe²⁺ and gives a positive potential.

#### Iron-Sulfur Clusters

Iron-sulfur clusters have a wide range of potentials, from about −0.7 V to above +0.3 V:

- **Rubredoxin** (single Fe, Cys₄): approximately −0.06 to 0 V.
- **[2Fe-2S] plant-type ferredoxin:** approximately −0.42 V.
- **[4Fe-4S]²⁺/¹⁺ bacterial ferredoxins:** approximately −0.4 V.
- **High-potential iron protein (HiPIP), [4Fe-4S]³⁺/²⁺:** approximately +0.35 V.
- **Rieske [2Fe-2S] (His₂Cys₂ ligation):** approximately +0.15 to +0.38 V, depending on source.

The histidine ligation of the Rieske cluster raises the potential relative to the all-cysteine [2Fe-2S] ferredoxin.

#### Copper Proteins

Type 1 (blue) copper proteins, such as plastocyanin (≈ +0.37 V) and azurin (≈ +0.31 V), have potentials much higher than aqueous Cu²⁺/Cu⁺ (≈ +0.15 V). The protein enforces a geometry that favors Cu⁺, an example of the *entatic state* (or *rack-induced bonding*) concept.

#### Thiol/Disulfide Couples

Thiol/disulfide pairs form the cellular redox buffer. Glutathione (GSH/GSSG) is the most abundant, and its half-cell potential depends on the square of the GSH concentration:

$$E_{\text{GSH}} = E^{\circ\prime}_{\text{GSSG/2GSH}} - \frac{RT}{2F}\ln\frac{[\text{GSH}]^2}{[\text{GSSG}]}$$

Thioredoxin and glutaredoxin systems relay electrons from NADPH to protein disulfides, and their potentials fall in a similar, tuned range.

---

### Tuning Redox Potential in Proteins

Proteins can set the potential of a bound cofactor over a range of one volt or more. The main determinants are:

- **Ligand identity and geometry.** Cys thiolate ligands lower potential, while His, Met, or water ligands raise it. Geometric strain can stabilize one oxidation state (the entatic state in blue copper).
- **Electrostatics.** Nearby positive charges and helix dipoles stabilize the reduced (more electron-rich) form and raise potential, while negative charges lower it.
- **Hydrogen bonding.** N–H···S hydrogen bonds to cluster sulfur atoms or cysteine ligands stabilize the more reduced state and raise the potential.
- **Solvent exposure and dielectric environment.** Burying a cofactor in a nonpolar pocket generally disfavors the more highly charged state. For a metal center where reduction lowers the charge, this raises the potential. The effect is partially offset by loss of solvation stabilization for the reduced form.
- **Proton-coupled effects.** Ionizable residues near the cofactor produce a pH-dependent midpoint potential (redox-Bohr effect).
- **Partner-protein or substrate binding.** In cytochrome P450, substrate binding displaces an axial water, shifts the iron toward high spin, and raises the potential by more than 100 mV, thereby gating electron delivery to when substrate is present.

---

### Thermodynamics Versus Kinetics

Redox potential determines whether electron transfer is *favorable*, not how *fast* it is. The rate of non-adiabatic electron transfer between two fixed sites is described by **Marcus theory**, where the rate depends on:

1. The driving force $-\Delta G$,
2. The reorganization energy $\lambda$ (energy required to rearrange nuclei and solvent without transferring the electron),
3. The electronic coupling, which decays roughly exponentially with edge-to-edge distance $R$.

The Moser–Dutton empirical relation for protein electron transfer is:

$$\log_{10} k_{et} = 15 - 0.6R - 3.1\,\frac{(\Delta G + \lambda)^2}{\lambda}$$

where $k_{et}$ is in s⁻¹, $R$ in Å, and $\Delta G$ and $\lambda$ in eV. This is an empirical correlation for proteins, not an exact law. At optimal driving force ($-\Delta G = \lambda$), the last term vanishes, so $\log_{10}k_{et} = 15 - 0.6R$. For $R = 10$ Å, $k_{et}\approx10^{9}$ s⁻¹. For $R = 14$ Å, $k_{et}\approx4\times10^{6}$ s⁻¹.

**Implication:** Redox centers in biological electron-transfer chains are typically placed within about 14 Å of one another so that tunneling is fast enough for physiological turnover. Potentials are then tuned so that each step carries a modest driving force, often tens to a few hundred millivolts, which limits energy loss while keeping the overall flux directional.

---

### Applications in Bioenergetics

#### Respiratory Electron Transport

**Refresher on proton-motive force (pmf):** The proton-motive force ($\Delta p$) is the electrochemical gradient of protons across an energy-transducing membrane. It combines an electrical component ($\Delta\psi$) and a pH component, and it drives ATP synthase and other energy-requiring processes.

In the mitochondrial respiratory chain, electrons from NADH (−0.320 V) and succinate (+0.031 V) flow through a series of carriers with progressively more positive potentials until they reach $\text{O}_2$ (+0.816 V). Large potential drops at specific steps are coupled to proton translocation.

```mermaid
flowchart LR
    NADH["NADH<br/>E°' = -0.320 V"] --> CI["Complex I<br/>FMN and Fe-S clusters<br/>(N2 approx. -0.15 V)"]
    CI --> Q["Ubiquinone pool<br/>E°' approx. +0.045 V"]
    SUC["Succinate<br/>fumarate/succinate +0.031 V"] --> CII["Complex II<br/>FAD and Fe-S clusters"]
    CII --> Q
    Q --> CIII["Complex III<br/>Rieske approx. +0.28 V<br/>cyt c1 approx. +0.22 V"]
    CIII --> CYTC["Cytochrome c<br/>+0.254 V"]
    CYTC --> CIV["Complex IV<br/>CuA, heme a, heme a3-CuB"]
    CIV --> O2["O2 to H2O<br/>E°' = +0.816 V"]
```

**Example:** Free energy released along the respiratory chain.

For $\text{NADH} + \tfrac{1}{2}\text{O}_2 + \text{H}^+ \rightarrow \text{NAD}^+ + \text{H}_2\text{O}$:

$$\Delta E^{\circ\prime} = 0.816 - (-0.320) = 1.136\ \text{V}$$



$$\Delta G^{\circ\prime} = -2(96.485)(1.136) = -219.2\ \text{kJ/mol}$$

For succinate oxidation to fumarate with electrons delivered to ubiquinone:

$$\Delta E^{\circ\prime} = 0.045 - 0.031 = 0.014\ \text{V}$$



$$\Delta G^{\circ\prime} = -2(96.485)(0.014) \approx -2.7\ \text{kJ/mol}$$

The reaction at Complex II is nearly isoenergetic, which is consistent with Complex II not pumping protons. By comparison, the mammalian Complex I–III–IV path is commonly described as translocating about 10 protons per NADH (4, 4, and 2 at the three complexes), though stoichiometry varies with organism and model. With an assumed $\Delta p$ of 0.18 V, pumping 10 protons stores about $10 \times 96.485 \times 0.18 \approx 174$ kJ per mole of NADH, which is roughly 79% of the standard-state redox energy. This is an illustrative estimate, and actual values depend on in vivo conditions.

#### Photosynthetic Electron Transport (Z-Scheme)

In oxygenic photosynthesis, light energy raises electrons from a high-potential state to a very low-potential state. The excited-state potential of a photosensitizer can be estimated as:

$$E(P^{*}/P^{\bullet+}) \approx E(P^{\bullet+}/P) - E_{0,0}$$

where $E_{0,0}$ is the excitation energy in eV (about 1.82 eV for 680 nm and 1.77 eV for 700 nm light).

| Component | Approximate $E_m$ (V) |
| --- | --- |
| P680•⁺/P680 (ground state) | ≈ +1.2 |
| P680*/P680•⁺ (excited) | ≈ −0.6 to −0.7 |
| Pheophytin | ≈ −0.5 to −0.6 |
| $Q_A$ (plastoquinone) | ≈ −0.1 |
| PQ/PQH₂ pool | ≈ +0.1 |
| Cytochrome $b_6f$ (Rieske) | ≈ +0.3 |
| Plastocyanin | ≈ +0.37 |
| P700•⁺/P700 (ground state) | ≈ +0.45 |
| P700*/P700•⁺ (excited) | ≈ −1.3 |
| $A_0$ (chlorophyll *a*) | ≈ −1.0 |
| $A_1$ (phylloquinone) | ≈ −0.8 |
| $F_X$ | ≈ −0.7 |
| $F_A/F_B$ | ≈ −0.55 |
| Ferredoxin | ≈ −0.42 |
| NADP⁺/NADPH | −0.324 |

[Inference] Values for photosystem cofactors are especially method- and species-dependent and should be treated as approximate.

#### Anaerobic Respiration and Environmental Redox Ladders

Microbes can use terminal electron acceptors other than $\text{O}_2$. The sequence in which they are used generally follows the energy yield predicted by their potentials, with acceptors of higher $E^{\circ\prime}$ typically used first when available.

| Acceptor couple | Approximate $E^{\circ\prime}$ (V) |
| --- | --- |
| $\text{O}_2/\text{H}_2\text{O}$ | +0.82 |
| $\text{NO}_3^-/\text{N}_2$ | +0.75 |
| $\text{NO}_3^-/\text{NO}_2^-$ | +0.43 |
| $\text{NO}_2^-/\text{NH}_4^+$ | +0.34 |
| DMSO/DMS | +0.16 |
| TMAO/TMA | +0.13 |
| Fumarate/succinate | +0.03 |
| $\text{SO}_4^{2-}/\text{H}_2\text{S}$ | ≈ −0.22 |
| $\text{S}^0/\text{H}_2\text{S}$ | ≈ −0.27 |
| $\text{CO}_2/\text{CH}_3\text{COO}^-$ | ≈ −0.29 |
| $\text{CO}_2/\text{CH}_4$ | ≈ −0.24 |

Fe(III)/Fe(II) and Mn(IV)/Mn(II) couples have potentials that depend strongly on the mineral phase and solution chemistry, so no single value applies. Environmental scientists often express potentials as $E_h$ or as $pe = E/0.05916$ (at 25 °C), a dimensionless analog of pH.

#### Redox Buffering, Metabolic Control, and Signaling

- **Near-equilibrium pools.** Reactions such as lactate dehydrogenase operate near equilibrium in many tissues. The ratio of lactate to pyruvate can therefore be used to infer the free cytosolic NAD⁺/NADH ratio.
- **Redox couples that are not at equilibrium.** NAD(H), NADP(H), glutathione, and thioredoxin pools are each maintained at distinct potentials by separate enzymes. A single "cellular redox potential" is therefore not physically meaningful.
- **Compartmental potentials.** Genetically encoded redox sensors, such as roGFP variants, report approximately −320 mV (cytosol), −360 mV (mitochondrial matrix), and −200 mV (endoplasmic reticulum lumen) for the glutathione couple. These values are approximate and vary by cell type and method. The oxidizing ER environment supports disulfide bond formation in secreted proteins.
- **Signaling.** Reversible oxidation of cysteine thiols in regulatory proteins converts changes in redox balance into functional changes.

---

### Measurement Techniques

| Technique | Principle | Typical use |
| --- | --- | --- |
| Potentiometric (redox) titration | Poise the solution potential with a Pt electrode and redox mediators, then monitor the protein oxidation state by UV-Vis, EPR, or fluorescence | Midpoint potentials of purified proteins and membranes |
| Cyclic voltammetry | Sweep the electrode potential and record current | Small molecules, cofactors, electroactive proteins |
| Protein film voltammetry | Adsorb the protein on an electrode and analyze the electrochemical response | Redox enzymes, including catalytic currents |
| Spectroelectrochemistry | Combine electrochemical control with spectroscopy | Mechanistic and equilibrium studies |
| Genetically encoded sensors (roGFP, Grx1-roGFP2) | Ratiometric fluorescence that equilibrates with the GSH/GSSG pool | Live-cell, compartment-specific measurements |
| Equilibrium with a reference couple | Allow protein and a reference couple (e.g., dye) to equilibrate, then analyze ratios | Cases where direct electrochemistry is difficult |

Redox mediators shuttle electrons between the electrode and the protein. They should have midpoint potentials within about 100 mV of the potential being poised. Approximate $E_{m,7}$ values include:

| Mediator | Approximate $E_{m,7}$ (V) |
| --- | --- |
| Methyl viologen | −0.446 |
| Benzyl viologen | −0.358 |
| Safranin O | −0.289 |
| Anthraquinone-2-sulfonate | −0.225 |
| Methylene blue | +0.011 |
| Phenazine methosulfate | +0.080 |
| 2,6-Dichlorophenolindophenol (DCPIP) | +0.217 |
| Ferricyanide/ferrocyanide | +0.36 |

Every measurement should be corrected to a common pH (normally pH 7) and referenced to the SHE.

---

### Computational Example

**Example:** The following Python script applies the Nernst equation, free energy relation, equilibrium constant, and pH correction.

```python
import math

F = 96.485      # kJ/(V*mol)
R = 8.314e-3    # kJ/(mol*K)

def nernst(e0, n, ox_over_red, temp_k=310.15):
    """Half-cell potential (V) from E0' and the ratio [Ox]/[Red]."""
    return e0 + (R * temp_k / (n * F)) * math.log(ox_over_red)

def delta_g(n, delta_e):
    """Gibbs free energy change (kJ/mol) from a potential difference (V)."""
    return -n * F * delta_e

def keq(n, delta_e0, temp_k=298.15):
    """Equilibrium constant from the standard potential difference."""
    return math.exp(n * F * delta_e0 / (R * temp_k))

def ph_shift(e_ref, m, n, ph, ph_ref=7.0, temp_k=298.15):
    """Shift a midpoint potential from ph_ref to ph (m protons, n electrons)."""
    slope = math.log(10) * R * temp_k / F
    return e_ref - (m / n) * slope * (ph - ph_ref)

# 1) Actual potential of NAD+/NADH at 37 C in two compartments
print(f"E(NAD+/NADH), cytosol (NAD+/NADH = 700): {nernst(-0.320, 2, 700):.4f} V")
print(f"E(NAD+/NADH), matrix  (NAD+/NADH = 8):   {nernst(-0.320, 2, 8):.4f} V")

# 2) Standard free energies of selected reactions (n = 2)
reactions = {
    "NADH -> O2": 0.816 - (-0.320),
    "Succinate -> Q": 0.045 - 0.031,
    "Pyruvate + NADH -> lactate": -0.185 - (-0.320),
}
for name, de in reactions.items():
    print(f"{name}: dE0'={de:.3f} V, dG0'={delta_g(2, de):.1f} kJ/mol")

# 3) Equilibrium constant for lactate dehydrogenase at 25 C
print(f"K'eq (LDH, 25 C): {keq(2, 0.135):.2e}")

# 4) Glutathione half-cell potential (5 mM GSH, 5 uM GSSG, 25 C)
gsh, gssg = 5e-3, 5e-6
e_gsh = -0.240 - (R * 298.15 / (2 * F)) * math.log(gsh**2 / gssg)
print(f"E_GSH: {e_gsh:.4f} V")

# 5) Ubiquinone midpoint potential at pH 8 (2 H+, 2 e-)
print(f"E(Q/QH2) at pH 8: {ph_shift(0.045, 2, 2, 8.0):.4f} V")
```

**Output**



```
E(NAD+/NADH), cytosol (NAD+/NADH = 700): -0.2325 V
E(NAD+/NADH), matrix  (NAD+/NADH = 8):   -0.2922 V
NADH -> O2: dE0'=1.136 V, dG0'=-219.2 kJ/mol
Succinate -> Q: dE0'=0.014 V, dG0'=-2.7 kJ/mol
Pyruvate + NADH -> lactate: dE0'=0.135 V, dG0'=-26.1 kJ/mol
K'eq (LDH, 25 C): 3.67e+04
E_GSH: -0.2607 V
E(Q/QH2) at pH 8: -0.0142 V
```

Results may differ slightly depending on constants and rounding. Literature values for the lactate dehydrogenase reaction ($\Delta G^{\circ\prime}$ about −25 kJ/mol) differ slightly from the value computed from rounded tabulated potentials.

---

### Predicting the Direction of Electron Flow

```mermaid
flowchart TD
    A["Identify the two half-reactions<br/>written as reductions"] --> B["Look up E°' for each couple<br/>at the same pH and temperature"]
    B --> C["Correct each E°' for actual concentrations<br/>with the Nernst equation"]
    C --> D{"Is E(acceptor) greater than E(donor)?"}
    D -- Yes --> E["ΔE > 0, so ΔG < 0<br/>Electron transfer is spontaneous"]
    D -- No --> F["ΔE < 0, so ΔG > 0<br/>Transfer needs energy input or coupling"]
    E --> G["Compute ΔG = -nFΔE"]
    F --> G
```

---

### Common Pitfalls and Misconceptions

- **Mixing $E^{\circ}$ and $E^{\circ\prime}$.** Using pH 0 values for biological problems introduces errors of 0.41 V or more for couples that consume protons.
- **Reversing the sign.** Potentials are tabulated for reduction. The oxidation potential is the negative of the tabulated value.
- **Scaling potentials by stoichiometry.** $E$ is intensive; it does not change when a half-reaction is multiplied. $\Delta G$ scales with $n$.
- **Equating a favorable potential with fast reaction.** A positive $\Delta E$ does not predict rate. Electron transfer kinetics depend on distance, reorganization energy, and coupling.
- **Ignoring concentrations.** Standard-state values describe 1 M reactants. Real ratios shift $E$ and can change the sign of $\Delta G$ for reactions close to equilibrium.
- **Applying one-electron and two-electron potentials interchangeably.** The stepwise potentials $E_1$ and $E_2$ can differ greatly from the two-electron average, which matters for semiquinone intermediates.
- **Assuming a single "cellular redox potential."** Different redox pools are maintained out of equilibrium with one another.
- **Neglecting the reference electrode.** Potentials quoted against Ag/AgCl or calomel must be converted to the SHE scale before comparison.

---

**Key Points**

- Redox potential quantifies an electron acceptor's affinity for electrons, and its difference between two couples sets the free energy of electron transfer: $\Delta G = -nF\Delta E$.
- The Nernst equation adjusts $E$ for concentration ratios, and for proton-coupled couples adds a pH dependence of $-59\,(m/n)$ mV per pH unit at 25 °C.
- Biological potentials span from about −0.45 V (ferredoxin, hydrogenase-type donors) to about +0.82 V ($\text{O}_2/\text{H}_2\text{O}$), and the proteins that carry the cofactors tune these values using ligand identity, electrostatics, hydrogen bonding, and solvent exposure.
- Electron transport chains in respiration and photosynthesis are sequences of carriers arranged so that electrons move stepwise toward more positive potentials, with the released energy coupled to proton translocation.
- Thermodynamics (potential) and kinetics (Marcus theory) are separate considerations, and both shape the design of biological electron-transfer systems.
- Cellular redox pools (NAD(H), NADP(H), GSH/GSSG, thioredoxin) are maintained at distinct, compartment-specific potentials rather than at a single common equilibrium.

**Conclusion**

Redox potential is the quantitative link between electron-transfer chemistry and bioenergetics. Mastery requires fluency with the sign conventions, the distinction between $E^{\circ}$ and $E^{\circ\prime}$, the Nernst equation with proton coupling, and the free-energy relation $\Delta G = -nF\Delta E$. With these tools, one can predict the direction and energy yield of electron transfer, interpret the organization of respiratory and photosynthetic chains, and understand how cells regulate metabolism and signaling through redox state.

**Related Topics**

- Gibbs free energy and coupled reactions
- Electron transport chain complexes and the Q cycle
- Chemiosmotic theory and proton-motive force
- Photosynthetic Z-scheme and photosystem energetics
- Marcus theory of biological electron transfer
- NAD(P)H pools and metabolic redox balance
- Glutathione and thioredoxin redox buffering
- Reactive oxygen species and oxidative stress
- Anaerobic respiration and microbial redox ecology
- Extracellular electron transfer and electromicrobiology
- Cyclic voltammetry and protein film electrochemistry