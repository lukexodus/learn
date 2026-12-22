## Reactive Oxygen Species


### Definition and Scope

**Reactive oxygen species (ROS)** are chemically reactive molecules derived from molecular oxygen ($\mathrm{O_2}$) by partial reduction or by excitation. They include free radicals (species with an unpaired electron, such as superoxide and the hydroxyl radical) and non-radical oxidants (such as hydrogen peroxide and singlet oxygen). ROS are unavoidable by-products of aerobic metabolism, and they are also produced deliberately by enzymes for defense and signaling.

Two related classes are often discussed together with ROS:

- **Reactive nitrogen species (RNS):** nitric oxide ($\mathrm{NO^{\bullet}}$), peroxynitrite ($\mathrm{ONOO^-}$), nitrogen dioxide ($\mathrm{NO_2^{\bullet}}$).
- **Reactive chlorine and sulfur species:** hypochlorous acid (HOCl), thiyl radicals, and others.

**Oxidative stress** is an imbalance between oxidants and antioxidants in favor of oxidants, leading to disruption of redox signaling and control and/or molecular damage. The modern framework distinguishes two regimes:

- **Oxidative eustress:** low, controlled, spatially restricted ROS that act as signals.
- **Oxidative distress:** supraphysiological ROS that damage macromolecules.

**Key Points**

- ROS are both damaging agents and signaling messengers, and the dose, species, location, and timing decide which role dominates.
- Most intracellular ROS originate from one-electron leaks to $\mathrm{O_2}$, from mitochondrial electron transport, and from dedicated oxidase enzymes.
- Cells maintain steady-state ROS at very low levels (for example, $\mathrm{H_2O_2}$ in the low nanomolar range) through fast enzymatic scavenging.

### Chemistry of Oxygen Reduction

Ground-state molecular oxygen is a **triplet** (two unpaired electrons with parallel spins). The spin restriction makes it reluctant to accept an electron pair directly from most organic molecules, so $\mathrm{O_2}$ is reduced one electron at a time, which generates reactive intermediates:

$$\begin{aligned}
\mathrm{O_2 + e^-} &\rightarrow \mathrm{O_2^{\bullet-}} \quad \text{(superoxide)}\\
\mathrm{O_2^{\bullet-} + e^- + 2H^+} &\rightarrow \mathrm{H_2O_2} \quad \text{(hydrogen peroxide)}\\
\mathrm{H_2O_2 + e^- + H^+} &\rightarrow \mathrm{{}^{\bullet}OH + H_2O} \quad \text{(hydroxyl radical)}\\
\mathrm{{}^{\bullet}OH + e^- + H^+} &\rightarrow \mathrm{H_2O}
\end{aligned}$$

Cytochrome c oxidase (Complex IV) avoids releasing these intermediates by holding $\mathrm{O_2}$ at a binuclear heme–copper center until four electrons have been delivered, converting $\mathrm{O_2}$ directly to two $\mathrm{H_2O}$.

**Approximate reduction potentials (pH 7, versus the standard hydrogen electrode):**

| Couple | $E^{\circ\prime}$ (V) | Interpretation |
| --- | --- | --- |
| $\mathrm{O_2 / O_2^{\bullet-}}$ | −0.33 (1 atm $\mathrm{O_2}$); −0.16 (1 M $\mathrm{O_2}$) | Only strongly reducing centers donate electrons to $\mathrm{O_2}$ |
| $\mathrm{O_2^{\bullet-}, 2H^+ / H_2O_2}$ | +0.94 | Superoxide is a good oxidant of some targets, e.g. Fe–S clusters |
| $\mathrm{H_2O_2, H^+ / {}^{\bullet}OH, H_2O}$ | +0.32 | $\mathrm{H_2O_2}$ is kinetically restrained; it needs a metal catalyst to form $\mathrm{{}^{\bullet}OH}$ |
| $\mathrm{{}^{\bullet}OH, H^+ / H_2O}$ | +2.31 | $\mathrm{{}^{\bullet}OH}$ is among the strongest biological oxidants |

**Key reactions of ROS chemistry**

- **Dismutation of superoxide:**

$$2\,\mathrm{O_2^{\bullet-}} + 2\,\mathrm{H^+} \rightarrow \mathrm{H_2O_2} + \mathrm{O_2}$$

The uncatalyzed rate constant at pH 7 is on the order of $10^5\ \mathrm{M^{-1}s^{-1}}$. Superoxide dismutase accelerates it to approximately $2\times10^{9}\ \mathrm{M^{-1}s^{-1}}$.

- **Fenton reaction** (transition-metal-catalyzed formation of $\mathrm{{}^{\bullet}OH}$):

$$\mathrm{Fe^{2+} + H_2O_2 \rightarrow Fe^{3+} + {}^{\bullet}OH + OH^-}$$

- **Iron-catalyzed Haber–Weiss reaction** (net):

$$\mathrm{O_2^{\bullet-} + H_2O_2 \rightarrow O_2 + {}^{\bullet}OH + OH^-}$$

Superoxide re-reduces $\mathrm{Fe^{3+}}$ to $\mathrm{Fe^{2+}}$, sustaining the Fenton cycle.

- **Superoxide with nitric oxide** (diffusion-limited, $k \approx 10^{10}\ \mathrm{M^{-1}s^{-1}}$):

$$\mathrm{O_2^{\bullet-} + NO^{\bullet} \rightarrow ONOO^-}$$

- **Protonation:** $\mathrm{O_2^{\bullet-}}$ is in equilibrium with the hydroperoxyl radical $\mathrm{HO_2^{\bullet}}$ ($\mathrm{p}K_a \approx 4.8$). At physiological pH, more than 99% is the anion, which crosses lipid membranes poorly. The small protonated fraction can permeate membranes and attack lipids.
- **Myeloperoxidase reaction** in neutrophils:

$$\mathrm{H_2O_2 + Cl^- + H^+ \rightarrow HOCl + H_2O}$$

### Principal ROS and Related Species

| Species | Class | Reactivity and lifetime (approximate) | Notable properties |
| --- | --- | --- | --- |
| Superoxide, $\mathrm{O_2^{\bullet-}}$ | Radical | Moderate; short-lived in cells because of SOD | Oxidizes Fe–S clusters (e.g., aconitase); reacts with NO; membrane-impermeable as an anion |
| Hydrogen peroxide, $\mathrm{H_2O_2}$ | Non-radical | Poorly reactive with most biomolecules; selective for low-p$K_a$ thiolates; lifetime in cells is short because of peroxiredoxins | Signaling messenger; crosses membranes partly via aquaporins (e.g., AQP3, AQP8, AQP9) |
| Hydroxyl radical, $\mathrm{{}^{\bullet}OH}$ | Radical | Diffusion-limited ($10^9$–$10^{10}\ \mathrm{M^{-1}s^{-1}}$); lifetime about 1 ns | Reacts within a few nanometers of formation; no enzymatic scavenger exists |
| Singlet oxygen, $\mathrm{^1O_2}$ | Excited state | Lifetime of a few microseconds in water | Produced by photosensitization (e.g., chloroplast PSII, photodynamic therapy) |
| Hydroperoxyl radical, $\mathrm{HO_2^{\bullet}}$ | Radical | Reactive toward lipids | Protonated superoxide |
| Peroxyl radical, $\mathrm{ROO^{\bullet}}$ | Radical | Lifetime of seconds | Propagates lipid peroxidation chains |
| Alkoxyl radical, $\mathrm{RO^{\bullet}}$ | Radical | Highly reactive | Formed from hydroperoxide decomposition |
| Organic hydroperoxides, ROOH | Non-radical | Stable until metal-catalyzed breakdown | Phospholipid hydroperoxides reduced by GPx4 |
| Hypochlorous acid, HOCl | Non-radical | Strong oxidant and chlorinating agent | Neutrophil microbicidal oxidant |
| Peroxynitrite, $\mathrm{ONOO^-}$ | RNS | Strongly oxidizing and nitrating | Nitrates tyrosine residues |

### Cellular Sources

#### Mitochondrial Sources

The **electron transport chain (ETC)** is a series of membrane protein complexes in the inner mitochondrial membrane that pass electrons from NADH and $\mathrm{FADH_2}$-linked substrates to $\mathrm{O_2}$ while pumping protons to build the **proton-motive force**. Several redox centers in the ETC and in matrix dehydrogenases can donate a single electron to $\mathrm{O_2}$, producing superoxide.

Historical estimates held that 1–2% of consumed $\mathrm{O_2}$ becomes superoxide. More recent measurements in many systems suggest lower fractions, which vary with tissue, substrate, and metabolic state.

**Principal sites of mitochondrial superoxide/H₂O₂ production** (site nomenclature follows the scheme used for the 11 characterized sites):

| Site | Enzyme/center | Notes |
| --- | --- | --- |
| IF | Complex I, flavin (FMN) | Forward electron flow when NADH/NAD⁺ is high; released to the matrix |
| IQ | Complex I, ubiquinone-binding site | Dominant source during **reverse electron transport (RET)**; matrix side |
| IIF | Complex II, flavin | Typically minor under normal substrate supply; matrix side |
| IIIQo | Complex III, outer quinol-binding site | Unstable semiquinone reacts with $\mathrm{O_2}$; released to both the matrix and the intermembrane space |
| GQ | Mitochondrial glycerol-3-phosphate dehydrogenase | Important in brown fat, brain, and other tissues; released to both sides |
| OF, PF, BF | 2-oxoglutarate, pyruvate, and branched-chain 2-oxoacid dehydrogenase flavin/lipoate centers | Can be major sources in some tissues |
| DQ | Dihydroorotate dehydrogenase | Pyrimidine synthesis; outer face of the inner membrane |
| EF, QF | Electron-transferring flavoprotein and ETF:ubiquinone oxidoreductase | Linked to fatty acid β-oxidation |

(svg_diagram) Overview of the principal ETC sites of superoxide release and the first-line mitochondrial defenses:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Mitochondrial ROS production sites (svg_diagram)">
<title>Mitochondrial ROS Production Sites (svg_diagram)</title>
<rect x="1" y="1" width="758" height="438" rx="10" fill="#ffffff" stroke="#bbbbbb" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Mitochondrial ROS Production Sites (svg_diagram)</text>
<text x="20" y="72" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#555555">Intermembrane</text>
<text x="20" y="88" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#555555">space</text>
<rect x="330" y="48" width="400" height="44" rx="6" fill="#fdecea" stroke="#c0392b" />
<text x="530" y="67" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">SOD1: 2 O₂•⁻ + 2 H⁺ → H₂O₂ + O₂</text>
<text x="530" y="83" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">H₂O₂ diffuses to cytosol (Prx, GPx, catalase)</text>
<rect x="20" y="150" width="720" height="90" fill="#f5e9d0" stroke="#b08d57" />
<text x="26" y="188" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#6b4f1d">Inner</text>
<text x="26" y="204" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#6b4f1d">membrane</text>
<rect x="110" y="135" width="110" height="120" rx="8" fill="#cfe3f7" stroke="#2c6aa0" />
<text x="165" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Complex I</text>
<text x="165" y="187" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">NADH-Q</text>
<text x="165" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">IF, IQ sites</text>
<text x="165" y="221" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">(RET from QH₂)</text>
<rect x="240" y="135" width="90" height="120" rx="8" fill="#d9f0d9" stroke="#3c8d3c" />
<text x="285" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Complex II</text>
<text x="285" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Succinate-Q</text>
<text x="285" y="209" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">IIF (minor)</text>
<ellipse cx="355" cy="195" rx="20" ry="14" fill="#fff6cc" stroke="#b59b00" />
<text x="355" y="199" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Q</text>
<rect x="380" y="135" width="100" height="120" rx="8" fill="#e6d9f5" stroke="#7a4fb0" />
<text x="430" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Complex III</text>
<text x="430" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Qo site</text>
<text x="430" y="209" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">(IIIQo)</text>
<rect x="500" y="135" width="90" height="120" rx="8" fill="#fbe3c4" stroke="#c27a1b" />
<text x="545" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Complex IV</text>
<text x="545" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">4 e⁻ to O₂</text>
<text x="545" y="209" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">minimal ROS</text>
<rect x="620" y="135" width="100" height="120" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="670" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">ATP synthase</text>
<text x="670" y="207" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">(F₀F₁)</text>
<text x="26" y="268" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#555555">Matrix</text>
<line x1="165" y1="255" x2="165" y2="334" stroke="#c0392b" stroke-width="2.5" marker-end="url(#ros-arrow)" />
<text x="175" y="298" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#c0392b">O₂•⁻ (matrix)</text>
<line x1="285" y1="255" x2="285" y2="334" stroke="#c0392b" stroke-width="2.5" marker-end="url(#ros-arrow)" />
<text x="293" y="298" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#c0392b">O₂•⁻</text>
<line x1="410" y1="255" x2="410" y2="334" stroke="#c0392b" stroke-width="2.5" marker-end="url(#ros-arrow)" />
<text x="418" y="298" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#c0392b">O₂•⁻ (matrix)</text>
<line x1="450" y1="135" x2="450" y2="96" stroke="#c0392b" stroke-width="2.5" marker-end="url(#ros-arrow)" />
<text x="458" y="122" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#c0392b">O₂•⁻ (IMS)</text>
<rect x="110" y="338" width="610" height="62" rx="6" fill="#e8f4ea" stroke="#3c8d3c" />
<text x="415" y="357" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">SOD2 (MnSOD): 2 O₂•⁻ + 2 H⁺ → H₂O₂ + O₂</text>
<text x="415" y="374" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Prx3 · GPx1 · GPx4 · Trx2/TrxR2 · GSH/GR → H₂O</text>
<text x="415" y="391" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">NADPH supply: NNT, IDH2, pentose phosphate pathway (via cytosolic exchange)</text>
<text x="380" y="424" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#444444">Red arrows: superoxide release. High ΔΨm and a reduced Q pool favor ROS formation.</text>
</svg>

#### Mechanistic Determinants of Mitochondrial ROS

The rate of superoxide formation at a given site follows second-order kinetics between the reduced electron donor and $\mathrm{O_2}$:

$$v_{\mathrm{O_2^{\bullet-}}} = k \cdot [\mathrm{O_2}] \cdot [\text{donor}_{\text{reduced}}]$$

Experimentally relevant determinants include:

1. **Reduction state of the donor.** A highly reduced Q pool (high QH₂/Q) or high NADH/NAD⁺ keeps the flavin and quinone sites populated by reduced species.
2. **Proton-motive force.** The total proton-motive force is

$$\Delta p = \Delta\Psi_m - \frac{2.303\,RT}{F}\,\Delta\mathrm{pH}$$

A high $\Delta\Psi_m$ (for example, in the absence of ATP demand, State 4 respiration) slows electron flow and increases ROS at Complex I and Complex III.

3. **Reverse electron transport (RET).** With a highly reduced Q pool and large $\Delta p$ (for example, during succinate oxidation without ADP), electrons flow backward from QH₂ into Complex I and reduce its flavin or quinone site, generating large amounts of superoxide. RET is blocked by rotenone and is dissipated by mild uncoupling. [Inference] The quantitative contribution of RET to ROS under physiological (non-ischemic) conditions in vivo remains debated.
4. **Complex III semiquinone stabilization.** Blocking the Qi site with antimycin A traps the semiquinone at Qo and greatly increases superoxide production. Myxothiazol, which blocks the Qo site, prevents it.
5. **Oxygen tension.** Rates are approximately proportional to $[\mathrm{O_2}]$ in the physiological range.
6. **Uncoupling.** Mild uncoupling by uncoupling proteins (UCP1–3) or adenine nucleotide translocase leak lowers $\Delta p$ and decreases ROS (the "uncoupling to survive" concept).
7. **Alternative oxidase (AOX)** in plants and some fungi and protists branches electron flow to $\mathrm{O_2}$ without proton pumping and limits over-reduction of the Q pool. Mammals lack AOX, although it has been expressed experimentally.

Pharmacological tools used to dissect sites include rotenone, antimycin A, myxothiazol, and the S1QEL and S3QEL suppressors, which reduce superoxide at Complex I (site IQ) and Complex III (site IIIQo) without blocking electron flow.

#### Non-Mitochondrial Sources

| Source | Reaction/mechanism | Primary ROS | Context |
| --- | --- | --- | --- |
| NADPH oxidases (NOX1–5, DUOX1–2) | $\mathrm{NADPH + 2O_2 \rightarrow NADP^+ + 2O_2^{\bullet-} + H^+}$ | $\mathrm{O_2^{\bullet-}}$, $\mathrm{H_2O_2}$ | Phagocyte respiratory burst (NOX2), signaling, thyroid hormone synthesis (DUOX) |
| Xanthine oxidase | Oxidizes hypoxanthine/xanthine to urate, transferring electrons to $\mathrm{O_2}$ | $\mathrm{O_2^{\bullet-}}$, $\mathrm{H_2O_2}$ | Ischemia–reperfusion, purine catabolism |
| Peroxisomal oxidases | e.g., acyl-CoA oxidase: acyl-CoA + $\mathrm{O_2}$ → enoyl-CoA + $\mathrm{H_2O_2}$ | $\mathrm{H_2O_2}$ | Very-long-chain fatty acid oxidation; catalase is abundant here |
| Endoplasmic reticulum (Ero1, PDI cycle) | Oxidative protein folding transfers electrons to $\mathrm{O_2}$ | $\mathrm{H_2O_2}$ (about one per disulfide formed) | Secretory protein folding |
| Cytochrome P450 enzymes | Uncoupled catalytic cycles | $\mathrm{O_2^{\bullet-}}$, $\mathrm{H_2O_2}$ | Xenobiotic metabolism |
| Monoamine oxidases (outer mitochondrial membrane) | Oxidative deamination of amines | $\mathrm{H_2O_2}$ | Neurotransmitter catabolism |
| Lipoxygenases and cyclooxygenases | Fatty acid oxygenation | Lipid hydroperoxides, radicals | Eicosanoid synthesis |
| Myeloperoxidase | $\mathrm{H_2O_2 + Cl^-}$ → HOCl | HOCl | Neutrophil defense |
| Chloroplast photosystems | Mehler reaction at PSI (reduces $\mathrm{O_2}$ to $\mathrm{O_2^{\bullet-}}$); $\mathrm{^1O_2}$ from PSII | $\mathrm{O_2^{\bullet-}}$, $\mathrm{^1O_2}$ | Photosynthetic organisms |
| Exogenous | Ionizing radiation, UV, redox cyclers (paraquat, menadione), hyperoxia, pollutants | Various | Environmental or experimental stress |

**Key Points**

- Mitochondria, NOX enzymes, peroxisomes, and the endoplasmic reticulum together account for most cellular ROS; their relative contributions vary by cell type and condition.
- Dedicated ROS producers (NOX, DUOX, MPO) serve signaling and host defense, whereas mitochondrial ROS are largely by-products that nonetheless have signaling roles.

### Antioxidant Defense Systems

Cells control ROS through enzymatic and small-molecule systems organized in compartment-specific networks.

| System | Reaction | Location | Notes |
| --- | --- | --- | --- |
| SOD1 (Cu/Zn-SOD) | $\mathrm{2O_2^{\bullet-} + 2H^+ \rightarrow H_2O_2 + O_2}$ | Cytosol, intermembrane space, nucleus | Mutations cause some familial ALS through toxic gain of function |
| SOD2 (MnSOD) | Same | Mitochondrial matrix | Essential; knockout is lethal in mice |
| SOD3 (extracellular Cu/Zn-SOD) | Same | Extracellular matrix | Binds heparan sulfate |
| Catalase | $\mathrm{2H_2O_2 \rightarrow 2H_2O + O_2}$ | Peroxisomes (and some cells' cytosol) | Very high turnover ($k_{\mathrm{cat}}$ on the order of $10^{7}\ \mathrm{s^{-1}}$); low affinity at nanomolar $\mathrm{H_2O_2}$ |
| Glutathione peroxidases (GPx1–8) | $\mathrm{H_2O_2 + 2GSH \rightarrow 2H_2O + GSSG}$ | Cytosol, mitochondria, extracellular | Selenocysteine-containing (GPx1–4, 6); GPx4 reduces phospholipid hydroperoxides |
| Peroxiredoxins (Prx1–6) | Cysteine-based peroxide reduction; regenerated by thioredoxin | Cytosol (Prx1, 2), mitochondria (Prx3, 5), ER (Prx4), others | Very abundant; rate constants for $\mathrm{H_2O_2}$ about $10^7\ \mathrm{M^{-1}s^{-1}}$; also redox sensors |
| Thioredoxin/thioredoxin reductase | Trx-(SH)₂ regeneration with NADPH | Cytosol (Trx1), mitochondria (Trx2) | Selenoenzyme TrxR |
| Glutathione reductase | $\mathrm{GSSG + NADPH + H^+ \rightarrow 2GSH + NADP^+}$ | Cytosol, mitochondria | Maintains high GSH/GSSG |
| Sulfiredoxin | Reduces hyperoxidized Prx (sulfinic form) | Cytosol, mitochondria | ATP-dependent |

Non-enzymatic antioxidants:

- **Glutathione (GSH):** millimolar concentrations (about 1–10 mM); direct reaction with $\mathrm{H_2O_2}$ is slow (about $1\ \mathrm{M^{-1}s^{-1}}$), so it acts mainly as a cofactor for GPx and glutaredoxins and for conjugation.
- **Ascorbate (vitamin C):** water-soluble; regenerates tocopherol.
- **α-Tocopherol (vitamin E):** lipid-soluble chain-breaking antioxidant that donates a hydrogen atom to peroxyl radicals.
- **Ubiquinol (reduced coenzyme Q):** membrane antioxidant; recycles tocopherol; central to the FSP1 anti-ferroptosis pathway.
- **Urate, carotenoids, flavonoids:** additional scavengers, with variable in vivo relevance.
- **Metal sequestration:** ferritin, transferrin, and ceruloplasmin limit free iron and copper, preventing Fenton chemistry.

**NADPH supply** is the reducing currency for most antioxidant regeneration. Sources include the oxidative pentose phosphate pathway (glucose-6-phosphate dehydrogenase), isocitrate dehydrogenases (IDH1 in cytosol, IDH2 in mitochondria), malic enzymes, and **nicotinamide nucleotide transhydrogenase (NNT)** in the inner mitochondrial membrane, which uses the proton-motive force to make NADPH from NADH.

### Quantitative Treatment of Redox Balance

#### Glutathione Redox Potential

The reduction potential of the GSSG/2GSH couple integrates both the GSH concentration and the oxidized fraction, as described by the Nernst equation:

$$E_h = E_0' - \frac{RT}{2F}\ln\frac{[\mathrm{GSH}]^2}{[\mathrm{GSSG}]}$$

Here $E_0'$ is approximately −240 mV at pH 7.0 (pH-dependent), $R$ is the gas constant, $T$ is absolute temperature, and $F$ is the Faraday constant. Approximate physiological ranges reported for different compartments and states (values vary by method and cell type):

| State/compartment | Approximate $E_h$ (mV) |
| --- | --- |
| Cytosol, proliferating cells | about −260 to −240 |
| Differentiating cells | about −200 |
| Apoptotic or heavily stressed cells | about −170 or higher |
| Mitochondrial matrix | about −300 to −280 |
| Endoplasmic reticulum lumen | about −180 to −150 |

#### Steady-State H₂O₂

For a source producing $\mathrm{H_2O_2}$ at a constant rate $R_{\text{prod}}$ and a first-order scavenging system with effective rate constant $k_{\text{eff}}$:

$$[\mathrm{H_2O_2}]_{ss} = \frac{R_{\text{prod}}}{k_{\text{eff}}}, \qquad k_{\text{eff}} = k_{\text{Prx}}\,[\mathrm{Prx}]$$

**Example**

Compute an illustrative redox potential and steady-state $\mathrm{H_2O_2}$ concentration. All input values are hypothetical, chosen for demonstration.

```python
import math

R = 8.314462618      # J/(mol K)
F = 96485.33212      # C/mol
T = 310.15           # K (37 °C)

def eh_gsh(gsh_M, gssg_M, e0_mV=-240.0):
    """Half-cell reduction potential of the GSSG/2GSH couple (mV)."""
    return e0_mV + (R * T / (2 * F)) * math.log(gssg_M / gsh_M**2) * 1000

def h2o2_steady_state(prod_rate_M_per_s, k_M_per_s, conc_M):
    """First-order steady-state [H2O2] (M) for a scavenger of concentration conc_M."""
    return prod_rate_M_per_s / (k_M_per_s * conc_M)

# GSH 5 mM, GSSG 5 µM (GSH:GSSG = 1000:1)
print(f"Eh = {eh_gsh(5e-3, 5e-6):.1f} mV")

# Production 0.5 µM/s, Prx k = 1e7 M^-1 s^-1, [Prx] = 20 µM
ss = h2o2_steady_state(0.5e-6, 1e7, 20e-6)
print(f"[H2O2]ss = {ss*1e9:.1f} nM")
```

**Output**



```
Eh = -261.5 mV
[H2O2]ss = 2.5 nM
```

The result shows how a high GSH:GSSG ratio gives a strongly reducing potential, and how abundant, fast peroxiredoxins hold $\mathrm{H_2O_2}$ at nanomolar concentrations even with a sizeable production rate. Actual values depend on cell type, compartment, and measurement method.

### Macromolecular Damage

#### Lipid Peroxidation

Polyunsaturated fatty acids contain weakly bound bis-allylic hydrogens and undergo radical chain reactions:

$$\begin{aligned}
\text{Initiation:}\quad & \mathrm{LH + {}^{\bullet}OH \rightarrow L^{\bullet} + H_2O}\\
\text{Propagation:}\quad & \mathrm{L^{\bullet} + O_2 \rightarrow LOO^{\bullet}}\\
& \mathrm{LOO^{\bullet} + LH \rightarrow LOOH + L^{\bullet}}\\
\text{Termination:}\quad & \mathrm{LOO^{\bullet} + \alpha\text{-TocOH} \rightarrow LOOH + \alpha\text{-TocO}^{\bullet}}
\end{aligned}$$

Breakdown products include reactive aldehydes (malondialdehyde, 4-hydroxynonenal) that form adducts with proteins and DNA, and F₂-isoprostanes (non-enzymatic arachidonate peroxidation products used as biomarkers).

**Ferroptosis** is an iron-dependent form of regulated cell death driven by unchecked phospholipid peroxidation. It is restrained by GPx4 (using GSH), by the cystine/glutamate antiporter system xc⁻ (supplies cysteine for GSH synthesis), and by the FSP1–ubiquinol axis. Erastin inhibits system xc⁻ and RSL3 inhibits GPx4; both are used experimentally to induce ferroptosis.

#### Protein Oxidation

- **Cysteine oxidation** proceeds in stages. The thiolate reacts with $\mathrm{H_2O_2}$ to form sulfenic acid (Cys–SOH), which can form disulfides or mixed disulfides with glutathione (S-glutathionylation), or be further oxidized to sulfinic acid (Cys–SO₂H) and irreversibly to sulfonic acid (Cys–SO₃H).
- **Methionine oxidation** to methionine sulfoxide is reversed by methionine sulfoxide reductases.
- **Carbonylation** of lysine, arginine, proline, and threonine side chains is a largely irreversible marker of metal-catalyzed oxidation.
- **Fe–S cluster inactivation:** superoxide oxidizes the [4Fe–4S] cluster of aconitase, releasing iron and inactivating the enzyme, which links ROS to both citric acid cycle function and further iron-dependent damage.
- **Tyrosine nitration** is characteristic of peroxynitrite.

#### Nucleic Acid Damage

- **8-oxoguanine (8-oxo-dG)** is the most studied oxidized base. It mispairs with adenine, causing G:C → T:A transversions if unrepaired.
- Hydroxyl radicals also cause strand breaks and base-modified products such as thymine glycol and formamidopyrimidines.
- **Repair:** base excision repair, initiated by glycosylases such as OGG1 (removes 8-oxoguanine) and MUTYH (removes adenine mispaired with 8-oxoguanine).
- **Mitochondrial DNA** lacks histones and lies near the ETC, making it relatively susceptible, although it has its own repair capacity.

**Key Points**

- $\mathrm{{}^{\bullet}OH}$ is so reactive that damage occurs very near its site of formation; this is why metal-binding sites on DNA and membrane lipids are vulnerable.
- Damage is not purely random; selective targets (Fe–S proteins, low-p$K_a$ cysteines, PUFAs) determine physiological consequences.

### Redox Signaling

At low concentrations, $\mathrm{H_2O_2}$ acts as a second messenger through **reversible oxidation of specific cysteine thiolates**. Most protein cysteines (p$K_a$ about 8.5) are protonated and unreactive at physiological pH, whereas cysteines in particular microenvironments have low p$K_a$ values (about 3–6) and exist as reactive thiolates.

Representative targets and pathways:

- **Protein tyrosine phosphatases (PTP1B, SHP2) and PTEN:** oxidation of the catalytic cysteine inactivates the phosphatase, prolonging growth factor receptor signaling. NOX-derived $\mathrm{H_2O_2}$ participates in receptor tyrosine kinase signaling.
- **Keap1–Nrf2 pathway:** Keap1 is a cullin-3 ubiquitin ligase adaptor that targets the transcription factor Nrf2 for degradation. Oxidation or electrophilic modification of Keap1 cysteines stabilizes Nrf2.
- **Peroxiredoxin relays and the "floodgate" model:** peroxiredoxins can transmit oxidation to other proteins (for example, transcription factors via thiol-disulfide exchange), and hyperoxidation of Prx under higher $\mathrm{H_2O_2}$ may permit local $\mathrm{H_2O_2}$ accumulation and signaling.
- **Other regulated factors:** NF-κB, HIF-1α (stabilization by mitochondrial ROS during hypoxia has been proposed; [Inference] the extent of mitochondrial-ROS involvement is debated), AMPK, p53, FOXO, and ATM kinase.
- **Immune function:** NOX2 respiratory burst kills ingested microbes; ROS contribute to NLRP3 inflammasome activation and neutrophil extracellular trap formation.
- **Plants:** respiratory burst oxidase homologs (RBOH) generate extracellular superoxide/$\mathrm{H_2O_2}$ that propagate systemic "ROS waves" and mediate stomatal closure and pathogen responses.

Mitohormesis is the concept that mild mitochondrial ROS elevation induces adaptive antioxidant and stress-response programs that extend health or lifespan in some model organisms (for example, in *C. elegans* under glucose restriction). Results are model- and context-dependent.

```mermaid
flowchart LR
    A["↑ H₂O₂ or electrophiles"] --> B["Keap1 cysteine modification"]
    B --> C["Nrf2 escapes Cul3-mediated ubiquitination"]
    C --> D["Nrf2 accumulates and enters nucleus"]
    D --> E["Dimerizes with small Maf and binds ARE"]
    E --> F["Transcription: GCLC, GCLM, NQO1, HMOX1, TXNRD1, PRDX1, G6PD"]
    F --> G["↑ GSH, NADPH, Prx and Trx capacity"]
    G -->|"negative feedback"| A
```

### Fate of Superoxide and Hydrogen Peroxide

```mermaid
flowchart TD
    O2["O₂"] -->|"+ e⁻ (leak)"| SO["Superoxide O₂•⁻"]
    SO -->|"SOD1, SOD2, SOD3"| H2O2["Hydrogen peroxide H₂O₂"]
    SO -->|"+ NO•"| PN["Peroxynitrite ONOO⁻"]
    SO -->|"Fe–S cluster oxidation"| FE["Free Fe²⁺ released"]
    H2O2 -->|"Prx, GPx, catalase"| W["H₂O (detoxified)"]
    H2O2 -->|"Fenton reaction"| OH["Hydroxyl radical •OH"]
    FE -->|"catalyzes Fenton"| OH
    H2O2 -->|"Myeloperoxidase + Cl⁻"| HOCl["Hypochlorous acid HOCl"]
    H2O2 -->|"Reversible Cys oxidation"| SIG["Redox signaling"]
    OH --> DMG["Oxidative damage: lipids, proteins, DNA"]
    PN --> DMG
    HOCl --> DMG
```

### Pathophysiological Roles

- **Ischemia–reperfusion injury:** during ischemia, succinate accumulates; on reperfusion, rapid succinate oxidation by Complex II with a high $\Delta p$ drives RET and a burst of superoxide at Complex I, contributing to tissue damage. Inhibiting succinate accumulation or oxidation reduced injury in animal models.
- **Neurodegeneration:** Parkinson's disease is associated with Complex I deficiency and mutations in genes affecting mitochondrial quality control (PINK1, Parkin, DJ-1); ALS-causing SOD1 mutations act mainly through toxic gain of function rather than loss of dismutase activity; oxidative damage is also prominent in Alzheimer's disease.
- **Cardiovascular disease:** oxidized LDL and NOX-derived ROS promote endothelial dysfunction and atherosclerosis; superoxide scavenges NO, impairing vasodilation.
- **Metabolic disease:** excess nutrient supply, insulin resistance, and diabetic complications involve elevated mitochondrial and NOX-derived ROS.
- **Cancer:** ROS have dual roles. Moderate levels promote mutation and proliferative signaling; excessive levels trigger cell death. Many tumors upregulate NRF2 signaling and NADPH production, and some therapies (radiation, anthracyclines, platinum drugs) partly rely on ROS generation.
- **Immunodeficiency:** chronic granulomatous disease results from defective NOX2, causing recurrent severe infections and dysregulated inflammation.
- **Aging:** Harman's free radical theory proposed that cumulative oxidative damage drives aging. Current evidence is mixed: mitochondrial catalase overexpression extended lifespan in mice, but many antioxidant interventions have not, and some longevity models show elevated ROS. The theory is considered incomplete, and ROS are viewed as one contributor among several.
- **Antioxidant supplementation:** large randomized trials (for example, β-carotene in smokers in the CARET and ATBC studies) found no benefit and, in some cases, increased lung cancer incidence. Findings for vitamins C and E and exercise adaptation are mixed.

### Measurement Methods

| Target | Method | Strengths | Pitfalls |
| --- | --- | --- | --- |
| $\mathrm{H_2O_2}$ release | Amplex Red/HRP fluorescence | Sensitive, quantitative with standards | Interference from reductants, light, and peroxidase-like activity; superoxide must be converted to $\mathrm{H_2O_2}$ (add SOD) |
| Intracellular oxidant | DCFH-DA | Simple screening | Not specific; oxidized by many oxidants and heme proteins; artifact-prone |
| Mitochondrial superoxide | MitoSOX (hydroethidine derivative) | Mitochondria-targeted | Non-specific oxidation products; HPLC of 2-hydroxy-mito-ethidium is needed for specificity |
| $\mathrm{H_2O_2}$ in live cells | Genetically encoded sensors: HyPer variants, roGFP2-Orp1 | Compartment-targeted, ratiometric | pH sensitivity (HyPer); calibration needed |
| Glutathione redox potential | roGFP2-Grx1 | Dynamic $E_{\mathrm{GSH}}$ in compartments | Needs calibration (DTT/diamide) |
| Radical species | EPR spin trapping (DMPO) and spin probes | Direct radical evidence | Instrumentation; spin adduct decay |
| Lipid peroxidation | TBARS (MDA), C11-BODIPY⁵⁸¹/⁵⁹¹, F₂-isoprostane LC-MS | Complementary readouts | TBARS is non-specific; isoprostane LC-MS is the gold standard |
| DNA oxidation | 8-oxo-dG by LC-MS/MS | Quantitative | Artifactual oxidation during sample prep |
| Protein oxidation | DNPH carbonyl assay; biotin-switch, OxICAT, dimedone probes | Redox proteomics possible | Probe specificity; reduction/alkylation artifacts |
| Mitochondrial function | Oxygen consumption and membrane potential measurements | Links ROS to bioenergetics | Indirect |

**Example**

A common protocol to measure $\mathrm{H_2O_2}$ release from isolated mitochondria (concentrations are typical starting points and require optimization):

1. Prepare respiration buffer containing Amplex Red (about 5–10 µM), horseradish peroxidase (about 1–5 U/mL), and SOD (about 20–25 U/mL) to convert extramitochondrial superoxide to $\mathrm{H_2O_2}$.
2. Add isolated mitochondria (about 0.1–0.5 mg protein/mL) and record baseline fluorescence (excitation about 560 nm, emission about 590 nm).
3. Add substrate: succinate (about 5 mM) to drive RET, or glutamate plus malate (about 5 mM each) for NADH-linked respiration.
4. Add inhibitors in separate runs (rotenone, antimycin A, or an uncoupler such as FCCP) and measure rates.
5. Calibrate using $\mathrm{H_2O_2}$ standards (about 0–2 µM) in the same buffer.
6. Include controls: no mitochondria, catalase added, and no substrate.

**Output**

Expected qualitative pattern (varies by tissue, species, and preparation):

| Condition | Relative $\mathrm{H_2O_2}$ release | Interpretation |
| --- | --- | --- |
| Succinate alone (State 4) | High | RET at Complex I |
| Succinate + rotenone | Strongly decreased | RET-dependent ROS blocked at Complex I |
| Succinate + FCCP (uncoupler) | Decreased | Lower $\Delta p$ abolishes RET |
| Glutamate/malate alone | Low to moderate | Forward-direction ROS |
| Glutamate/malate + rotenone | Increased | Flavin site (IF) is over-reduced |
| Glutamate/malate + antimycin A | Strongly increased | Qo semiquinone stabilization at Complex III |

### Experimental Modulation of ROS

- **Mitochondria-targeted antioxidants:** MitoQ, SkQ1, and MitoTEMPO accumulate in the matrix via a triphenylphosphonium cation driven by $\Delta\Psi_m$. Effects can include off-target membrane perturbation at high doses.
- **Enzyme overexpression:** SOD2, catalase (including mitochondria-targeted catalase), and Prx overexpression or knockdown test specific species.
- **SOD mimetics:** e.g., MnTBAP and related metalloporphyrins; specificity is limited.
- **GSH precursors:** N-acetylcysteine (NAC) increases cysteine availability but also has direct and indirect effects beyond ROS scavenging.
- **ROS generators:** paraquat and menadione (redox cyclers), antimycin A, glucose oxidase (steady $\mathrm{H_2O_2}$ flux), or bolus $\mathrm{H_2O_2}$ addition; a bolus delivers a very different exposure than endogenous production.
- **Genetic models:** NOX2-deficient mice, SOD1 and SOD2 knockouts, and mutants of antioxidant genes in model organisms such as *C. elegans*, *Drosophila*, and yeast.

**Key Points**

- No single probe or scavenger is fully specific; conclusions are strongest when multiple orthogonal methods agree.
- Bolus exogenous $\mathrm{H_2O_2}$ is often orders of magnitude above physiological levels; interpret accordingly.

### Defense Against ROS in Other Organisms

- **Bacteria:** OxyR senses $\mathrm{H_2O_2}$ via cysteine oxidation and induces catalase and alkyl hydroperoxide reductase; SoxR/SoxS responds to superoxide and redox-cycling agents.
- **Yeast:** Yap1 transcription factor responds to $\mathrm{H_2O_2}$ via peroxiredoxin-mediated oxidation (Gpx3–Yap1 relay).
- **Plants:** ascorbate–glutathione (Foyer–Halliwell–Asada) cycle in chloroplasts, with ascorbate peroxidase, monodehydroascorbate reductase, dehydroascorbate reductase, and glutathione reductase; carotenoids quench $\mathrm{^1O_2}$.

**Conclusion**

Reactive oxygen species arise from the one-electron chemistry of molecular oxygen. They are produced chiefly at electron-transport-chain redox centers, by NADPH oxidases and other oxidases, and in peroxisomes and the endoplasmic reticulum. Their chemistry is governed by reduction potentials, the presence of catalytic metals, and the speed of enzymatic scavenging. Superoxide is rapidly dismutated to hydrogen peroxide, which is selectively reactive with thiolates and is the main signaling species. Hydroxyl radicals form when iron is available and cause local, non-selective damage. Cells maintain redox balance through SOD, catalase, peroxiredoxin, glutathione, and thioredoxin systems that depend on NADPH. The physiological outcome ranges from adaptive signaling (eustress) to lipid, protein, and DNA damage and regulated cell death (distress). Experimental work requires careful, multi-method measurement, and the quantitative and causal roles of ROS in aging and disease are still active areas of investigation.

**Related Topics**

- Electron transport chain complexes and proton-motive force
- Reverse electron transport and succinate metabolism
- Uncoupling proteins and mitochondrial proton leak
- NADPH oxidase structure and regulation
- Glutathione, thioredoxin, and peroxiredoxin systems
- Keap1–Nrf2 antioxidant response pathway
- Ferroptosis and phospholipid peroxidation
- Mitochondrial DNA damage and repair
- Mitochondrial quality control (mitophagy, PINK1/Parkin)
- Oxidative stress in aging, neurodegeneration, and cancer
- Genetically encoded redox biosensors and redox proteomics
- Photosynthetic ROS and plant antioxidant networks