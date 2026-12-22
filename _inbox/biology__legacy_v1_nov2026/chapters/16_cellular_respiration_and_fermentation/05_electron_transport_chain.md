## Electron Transport Chain


### Overview

The electron transport chain (ETC, also called the respiratory chain) is a series of membrane-bound protein complexes and mobile electron carriers. It passes electrons from reduced cofactors (NADH and FADH₂-linked substrates) to molecular oxygen, the terminal electron acceptor. The exergonic electron flow is coupled to the pumping of protons across a membrane, which builds an electrochemical proton gradient called the **proton motive force** (pmf, $\Delta p$). ATP synthase later uses this gradient to make ATP. The coupled process is called **oxidative phosphorylation (OXPHOS)**.

- **Location (eukaryotes):** inner mitochondrial membrane (IMM), concentrated in the folds called cristae.
- **Location (bacteria and archaea):** plasma membrane. Photosynthetic organisms have a separate, light-driven chain in thylakoid membranes.
- **Oxygen requirement:** oxygen is the final electron acceptor in aerobic respiration. Without it, electron flow stops and reduced carriers accumulate.
- **Energy conversion:** the redox energy of electron transfer becomes an electrical potential ($\Delta\psi$) plus a pH difference ($\Delta pH$) across the IMM.
- **Quantitative importance:** mitochondria account for the large majority of cellular oxygen consumption in most tissues (commonly estimated at about 90%). Most ATP from glucose oxidation is made by OXPHOS.

**Overall reaction (per NADH):**

$$NADH + H^+ + \tfrac{1}{2}O_2 \rightarrow NAD^+ + H_2O$$

The standard free energy change is approximately $\Delta G^{\circ\prime} \approx -219\ kJ/mol$.

Values in this reference are approximate textbook figures. Actual numbers vary with species, tissue, temperature, pH, and experimental conditions.

### Prerequisite Concepts (Refreshers)

- **Redox potential ($E^{\circ\prime}$):** the tendency of a redox couple to accept electrons, measured in volts at pH 7. Electrons flow spontaneously from couples with more negative $E^{\circ\prime}$ to couples with more positive $E^{\circ\prime}$.
- **Free energy of electron transfer:** $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$, where $n$ is the number of electrons and $F = 96.485\ kJ\,V^{-1}mol^{-1}$ is the Faraday constant.
- **NADH and FADH₂:** reduced electron carriers produced by glycolysis, pyruvate oxidation, the citric acid cycle (a cyclic pathway that oxidizes acetyl-CoA to $CO_2$), and fatty acid β-oxidation. NADH carries two electrons as a hydride ion ($H^-$).
- **Mitochondrial compartments:** the outer membrane is permeable to small molecules, the intermembrane space (IMS) lies between the membranes, the inner membrane is impermeable to ions and carries the ETC, and the matrix holds the citric acid cycle enzymes. The IMS side is called the **P side** (positive), and the matrix side the **N side** (negative).
- **Proton motive force:** the combined electrical and chemical potential of protons across a membrane (defined with the chemiosmotic theory below).
- **ATP synthase (Complex V):** a rotary enzyme (F₁Fₒ) that makes ATP from ADP and inorganic phosphate ($P_i$) as protons flow through its Fₒ portion down their gradient.
- **Iron–sulfur (Fe–S) clusters, heme groups, flavins, and copper centers:** protein-bound redox cofactors. Fe–S clusters, hemes, and copper ions carry one electron at a time. Flavins (FMN, FAD) can carry one or two.
- **Cytochromes:** heme proteins that transfer one electron through the $Fe^{3+}/Fe^{2+}$ couple. Types $a$, $b$, and $c$ differ in heme structure and are distinguished by their absorption spectra.

### Chemiosmotic Framework

Peter Mitchell proposed the chemiosmotic hypothesis in 1961 (Nobel Prize in Chemistry, 1978). It states that electron transport and ATP synthesis are coupled by a proton gradient across an intact, ion-impermeable membrane and not by a high-energy chemical intermediate.

$$\Delta p = \Delta\psi - \frac{2.303\,RT}{F}\Delta pH$$

Here $\Delta\psi$ is the membrane potential (matrix side negative) and $\Delta pH = pH_{matrix} - pH_{IMS}$. At 310 K, $2.303RT/F \approx 61.5\ mV$ per pH unit.

- **Typical magnitudes in actively respiring mitochondria:** $\Delta\psi \approx 150$–$180\ mV$ and $\Delta pH \approx 0.5$–$1$ unit, so $\Delta p \approx 180$–$220\ mV$. The electrical term dominates in mitochondria. In chloroplast thylakoids the $\Delta pH$ term is relatively larger.
- **Supporting evidence:**
  - The acid-bath experiment (Jagendorf): chloroplast thylakoids equilibrated at pH 4 and then moved to pH 8 with ADP and $P_i$ made ATP in the dark.
  - Reconstituted liposomes containing light-driven proton-pumping bacteriorhodopsin and ATP synthase made ATP when illuminated (Racker and Stoeckenius).
  - Uncouplers that collapse the gradient abolish ATP synthesis while electron transport continues or speeds up.

### Architecture Diagram (Raw SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 480" width="880" height="480" font-family="Arial, Helvetica, sans-serif">
<rect width="880" height="480" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Mitochondrial Electron Transport Chain (svg_diagram)</text>
<rect x="20" y="40" width="840" height="120" fill="#fff7ec" />
<rect x="20" y="160" width="840" height="120" fill="#f3f4f6" />
<rect x="20" y="280" width="840" height="150" fill="#eef5fc" />
<line x1="20" y1="160" x2="860" y2="160" stroke="#a0aec0" stroke-dasharray="4 3" />
<line x1="20" y1="280" x2="860" y2="280" stroke="#a0aec0" stroke-dasharray="4 3" />
<text x="30" y="58" font-size="12" fill="#1a202c">Intermembrane space: high H⁺ (P side, positive)</text>
<text transform="translate(38,220) rotate(-90)" text-anchor="middle" font-size="11" fill="#4a5568">Inner mitochondrial membrane</text>
<text x="30" y="420" font-size="12" fill="#1a202c">Matrix: low H⁺ (N side, negative)</text>
<rect x="60" y="145" width="120" height="150" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<text x="120" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">Complex I</text>
<text x="120" y="222" text-anchor="middle" font-size="11" fill="#1a202c">NADH–Q</text>
<text x="120" y="238" text-anchor="middle" font-size="11" fill="#1a202c">oxidoreductase</text>
<rect x="205" y="190" width="90" height="80" rx="10" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="250" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">Complex II</text>
<text x="250" y="240" text-anchor="middle" font-size="11" fill="#1a202c">Succinate DH</text>
<ellipse cx="345" cy="222" rx="32" ry="18" fill="#fffbea" stroke="#b7791f" stroke-width="1.5" />
<text x="345" y="226" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a202c">Q / QH₂</text>
<rect x="400" y="145" width="130" height="150" rx="10" fill="#e6f4ea" stroke="#2f855a" stroke-width="1.5" />
<text x="465" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">Complex III</text>
<text x="465" y="222" text-anchor="middle" font-size="11" fill="#1a202c">Cytochrome bc₁</text>
<text x="465" y="238" text-anchor="middle" font-size="11" fill="#1a202c">(Q cycle)</text>
<ellipse cx="575" cy="108" rx="36" ry="16" fill="#fff5f5" stroke="#c53030" stroke-width="1.5" />
<text x="575" y="112" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a202c">Cyt c</text>
<rect x="620" y="145" width="110" height="150" rx="10" fill="#f1ebfa" stroke="#6b46c1" stroke-width="1.5" />
<text x="675" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">Complex IV</text>
<text x="675" y="222" text-anchor="middle" font-size="11" fill="#1a202c">Cytochrome c</text>
<text x="675" y="238" text-anchor="middle" font-size="11" fill="#1a202c">oxidase</text>
<rect x="790" y="170" width="50" height="100" rx="8" fill="#e6fffa" stroke="#319795" stroke-width="1.5" />
<text x="815" y="225" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">Fₒ</text>
<line x1="815" y1="270" x2="815" y2="277" stroke="#319795" stroke-width="2" />
<circle cx="815" cy="305" r="28" fill="#e6fffa" stroke="#319795" stroke-width="1.5" />
<text x="815" y="310" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">F₁</text>
<text x="815" y="352" text-anchor="middle" font-size="12" fill="#1a202c">ATP synthase</text>
<text x="815" y="368" text-anchor="middle" font-size="11" fill="#1a202c">ADP + Pᵢ → ATP</text>
<path d="M180,175 C230,150 300,150 332,206" fill="none" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<line x1="295" y1="232" x2="314" y2="226" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<line x1="377" y1="222" x2="398" y2="222" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<line x1="530" y1="152" x2="547" y2="122" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<line x1="604" y1="121" x2="626" y2="147" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<line x1="100" y1="148" x2="100" y2="102" stroke="#c05621" stroke-width="2" marker-end="url(#etcp)" />
<text x="100" y="94" text-anchor="middle" font-size="12" fill="#c05621">4 H⁺</text>
<line x1="440" y1="148" x2="440" y2="102" stroke="#c05621" stroke-width="2" marker-end="url(#etcp)" />
<text x="440" y="94" text-anchor="middle" font-size="12" fill="#c05621">4 H⁺</text>
<line x1="680" y1="148" x2="680" y2="102" stroke="#c05621" stroke-width="2" marker-end="url(#etcp)" />
<text x="680" y="94" text-anchor="middle" font-size="12" fill="#c05621">2 H⁺</text>
<line x1="815" y1="100" x2="815" y2="168" stroke="#c05621" stroke-width="2" marker-end="url(#etcp)" />
<text x="815" y="92" text-anchor="middle" font-size="12" fill="#c05621">H⁺ return</text>
<line x1="85" y1="335" x2="85" y2="297" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<text x="60" y="350" font-size="11" fill="#6b46c1">NADH + H⁺</text>
<line x1="155" y1="297" x2="155" y2="335" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<text x="140" y="350" font-size="11" fill="#6b46c1">NAD⁺</text>
<line x1="230" y1="335" x2="230" y2="272" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<text x="200" y="350" font-size="11" fill="#1a202c">Succinate</text>
<line x1="270" y1="272" x2="270" y2="335" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<text x="250" y="366" font-size="11" fill="#1a202c">Fumarate</text>
<line x1="675" y1="335" x2="675" y2="297" stroke="#4a5568" stroke-width="1.5" marker-end="url(#etce)" />
<text x="675" y="350" text-anchor="middle" font-size="11" fill="#1a202c">½ O₂ + 2 H⁺ → H₂O</text>
<text x="30" y="452" font-size="11" fill="#1a202c">Electron path: NADH → I → Q → III → cytochrome c → IV → O₂; succinate → II → Q.</text>
<text x="30" y="468" font-size="11" fill="#1a202c">Orange arrows: H⁺ moved to the intermembrane space (per 2 e⁻); ATP synthase lets H⁺ flow back into the matrix.</text>
</svg>

### Components of the Chain

| Component | Common name | Redox centers | Electron path | H⁺ moved to IMS per 2 e⁻ |
| --- | --- | --- | --- | --- |
| Complex I | NADH:ubiquinone oxidoreductase (NADH dehydrogenase) | FMN, Fe–S clusters | NADH → Q | 4 |
| Complex II | Succinate dehydrogenase (succinate:ubiquinone oxidoreductase) | FAD, 3 Fe–S clusters, heme *b* | Succinate → Q | 0 |
| Ubiquinone pool | Coenzyme Q (CoQ10 in humans) | Quinone ring | Carries electrons between complexes | n/a |
| Complex III | Cytochrome *bc*₁ (ubiquinol:cytochrome *c* oxidoreductase) | Heme $b_L$, heme $b_H$, heme $c_1$, Rieske [2Fe–2S] | QH₂ → cytochrome *c* | 4 (counting convention below) |
| Cytochrome *c* | Soluble IMS electron carrier | Heme *c* | Complex III → Complex IV | n/a |
| Complex IV | Cytochrome *c* oxidase | $Cu_A$, heme *a*, heme $a_3$–$Cu_B$ | Cytochrome *c* → $O_2$ | 2 |

#### Complex I: NADH:Ubiquinone Oxidoreductase

- **Reaction:** $NADH + H^+ + Q + 4H^+_N \rightarrow NAD^+ + QH_2 + 4H^+_P$, where the subscripts $N$ and $P$ denote the matrix and intermembrane space.
- **Structure:** the largest respiratory complex, about 1 MDa with roughly 45 subunits in mammals. It has an L-shaped architecture with a hydrophilic arm in the matrix (electron transfer) and a hydrophobic arm in the membrane (proton pumping).
- **Core subunits:** 14 subunits conserved from bacteria, of which 7 are encoded by mitochondrial DNA (ND1, ND2, ND3, ND4, ND4L, ND5, ND6) and 7 by nuclear genes. The remaining roughly 30 are supernumerary (accessory) subunits.
- **Redox centers:** one FMN and eight Fe–S clusters in mammals. Electrons move from NADH to FMN, then along a chain of Fe–S clusters ending at cluster N2, and finally to ubiquinone in a long quinone-binding channel.
- **Proton pumping:** four protons per two electrons through antiporter-like membrane subunits (ND2, ND4, ND5). [Inference] The precise coupling mechanism between quinone reduction and proton translocation is still debated.
- **Variants:** *Saccharomyces cerevisiae* lacks a proton-pumping Complex I and uses a single-subunit NADH dehydrogenase (Ndi1) instead.

#### Complex II: Succinate Dehydrogenase

- **Reaction:** $\text{Succinate} + Q \rightarrow \text{Fumarate} + QH_2$.
- **Structure:** four nuclear-encoded subunits: SDHA (flavoprotein with covalently bound FAD), SDHB (three Fe–S clusters), and SDHC and SDHD (membrane anchor with heme *b* and the quinone-binding site).
- **No proton pumping:** the free energy change between the succinate/fumarate couple and the Q pool is very small (about zero), too little to drive proton translocation.
- **Dual role:** it is a citric acid cycle enzyme and a respiratory chain complex.
- **Reduced FAD stays on the enzyme:** FADH₂ never diffuses away. Electrons pass from FADH₂ through the Fe–S clusters to ubiquinone.

#### Other Quinone-Reducing Enzymes

These enzymes feed electrons into the ubiquinone pool without pumping protons:

| Enzyme | Source of electrons |
| --- | --- |
| Electron-transferring flavoprotein:ubiquinone oxidoreductase (ETF-QO) | Fatty acid β-oxidation and some amino acid catabolism |
| Mitochondrial glycerol 3-phosphate dehydrogenase (GPD2) | Glycerol 3-phosphate shuttle (carries cytosolic NADH reducing equivalents) |
| Dihydroorotate dehydrogenase (DHODH) | Pyrimidine biosynthesis |
| Choline dehydrogenase, sulfide:quinone oxidoreductase | Choline oxidation, sulfide detoxification |

#### Ubiquinone (Coenzyme Q)

- **Structure:** a quinone ring with a long hydrophobic isoprenoid tail (ten isoprene units in humans, CoQ10). It diffuses freely in the lipid bilayer.
- **Redox states:** fully oxidized quinone (Q), one-electron-reduced semiquinone ($QH\cdot$ or $Q^{\cdot-}$), and fully reduced quinol ($QH_2$). It can accept two electrons and two protons, so it couples electron transfer to proton transfer.
- **Role:** collects electrons from Complexes I and II (and the other dehydrogenases above) and delivers them to Complex III. It is present in molar excess over the complexes and functions as a "pool."
- **Additional functions:** a lipid-soluble antioxidant in its reduced form.

#### Complex III: Cytochrome bc₁ and the Q Cycle

- **Structure:** a dimer with about 11 subunits per monomer in mammals. Three subunits carry redox centers: cytochrome *b* (mtDNA-encoded, with hemes $b_L$ and $b_H$), cytochrome $c_1$, and the Rieske iron–sulfur protein. The Rieske head domain is mobile.
- **Two quinone sites:** the **Qo** (quinol oxidation) site near the P side and the **Qi** (quinone reduction) site near the N side.
- **The Q cycle:** oxidation of a two-electron donor (QH₂) must feed a one-electron acceptor (cytochrome *c*). The Q cycle resolves this mismatch by splitting the two electrons of QH₂ between two paths.

$$QH_2 + 2\,\text{cyt } c^{3+} + 2H^+_N \rightarrow Q + 2\,\text{cyt } c^{2+} + 4H^+_P$$

```mermaid
flowchart TD
    A["First QH2 binds at Qo site"] --> B["Releases 2 H+ to intermembrane space"]
    A --> C["Electron 1 to Rieske Fe-S"]
    C --> D["Cytochrome c1"]
    D --> E["Cytochrome c, reduced"]
    A --> F["Electron 2 to heme bL"]
    F --> G["Heme bH"]
    G --> H["Reduces Q at Qi site to semiquinone"]
    H --> I["Second QH2 binds at Qo site"]
    I --> J["Same split: 2 H+ released, one electron to cytochrome c"]
    J --> K["Second electron via bL and bH reduces semiquinone"]
    K --> L["Takes 2 H+ from matrix and regenerates QH2"]
```

- **Proton accounting:** per QH₂ that is net-oxidized, four protons are released on the P side and two are taken up from the N side. Sources differ on how to count these. The commonly quoted figure of 4 H⁺ per 2 e⁻ for Complex III counts all protons released to the IMS. Charge-based accounting assigns 2 to Complex III and 4 to Complex IV, and the sum for the whole chain (about 10 per NADH) is the same either way.
- **Inhibitors:** antimycin A (Qi site), and myxothiazol, stigmatellin, and strobilurin-type compounds such as azoxystrobin (Qo site).

#### Cytochrome c

- **Structure:** a small (about 12 kDa, roughly 104 residues) soluble protein bound loosely to the outer face of the IMM. Heme *c* is covalently attached through two thioether bonds to cysteines in a CXXCH motif.
- **Function:** carries one electron at a time from Complex III to Complex IV through the $Fe^{3+}/Fe^{2+}$ couple. Positively charged lysines guide docking to the complexes.
- **Second role:** release of cytochrome *c* into the cytosol triggers the intrinsic apoptosis pathway by assembling the apoptosome with Apaf-1.

#### Complex IV: Cytochrome c Oxidase

- **Reaction:** $4\,\text{cyt } c^{2+} + O_2 + 8H^+_N \rightarrow 4\,\text{cyt } c^{3+} + 2H_2O + 4H^+_P$. Four of the eight matrix protons are used to make water (chemical protons), and four are pumped.
- **Structure:** 13 subunits in the classically described mammalian enzyme, of which 3 are mtDNA-encoded (MT-CO1, MT-CO2, MT-CO3). NDUFA4 is now often reported as a 14th subunit.
- **Redox centers:** the binuclear $Cu_A$ center (subunit II) receives electrons from cytochrome *c*, then heme *a*, then the **binuclear center** (heme $a_3$ and $Cu_B$ in subunit I), where oxygen binds and is reduced.
- **Oxygen chemistry:** four electrons are delivered before oxygen is fully reduced to two water molecules. The enzyme holds partially reduced intermediates (peroxy and ferryl states) tightly, so normally little superoxide or peroxide escapes.
- **Oxygen affinity:** very high. The apparent $K_m$ for $O_2$ is in the low-micromolar range or below, so the enzyme keeps running at low oxygen tension.
- **Inhibitors:** cyanide (binds the oxidized heme $a_3$ iron), azide, carbon monoxide (binds the reduced heme $a_3$ iron), hydrogen sulfide, and nitric oxide (competes with oxygen).

#### Supercomplexes (Respirasomes)

- Complexes I, III, and IV can assemble into higher-order **supercomplexes**. A common form is $I_1III_2IV_1$ (the respirasome), which has been resolved by cryo-electron microscopy. Complex II is generally not part of these assemblies.
- [Inference] Proposed benefits include substrate channeling of ubiquinone and cytochrome *c*, stabilization of Complex I, and reduced reactive oxygen species. Whether free quinone diffusion or channeling dominates, and how much function the supercomplexes add, remains debated.
- Cardiolipin, a phospholipid abundant in the IMM, supports supercomplex assembly and the activity of several complexes.

### Redox Potentials and Energetics

Approximate standard redox potentials ($E^{\circ\prime}$ at pH 7) of the main couples and centers are listed below. Reported values for individual centers vary between sources and depend on the protein environment.

| Couple or center | $E^{\circ\prime}$ (V, approximate) |
| --- | --- |
| $NAD^+/NADH$ | −0.320 |
| Complex I Fe–S clusters (for example N2) | about −0.25 to −0.05 |
| Succinate/fumarate couple (fumarate/succinate) | +0.031 |
| Q/QH₂ (pool) | +0.045 |
| Heme $b_L$ / $b_H$ (Complex III) | about −0.09 / +0.05 |
| Rieske Fe–S | about +0.28 |
| Cytochrome $c_1$ | about +0.22 |
| Cytochrome *c* | +0.254 |
| $Cu_A$, heme *a* | about +0.25 to +0.29 |
| Heme $a_3$–$Cu_B$ | about +0.35 to +0.55 (state dependent) |
| $\tfrac{1}{2}O_2/H_2O$ | +0.816 |

**Key Points**

- Electrons "fall" through a potential span of about 1.14 V from NADH to oxygen, but never in a single step. Many small steps let the complexes capture energy by pumping protons instead of losing it as heat.
- Three segments have a large enough free energy drop to drive proton pumping: Complex I, Complex III, and Complex IV. Complex II does not.
- Electron transfers between redox centers occur by quantum tunneling. Edge-to-edge distances of roughly 14 Å or less allow physiologically fast rates (the Page–Moser–Dutton rule), which explains the close packing of cofactors within each complex.

### Proton Stoichiometry and ATP Yield

| Electron entry | Protons moved to IMS per 2 e⁻ (convention) | Contributing complexes |
| --- | --- | --- |
| NADH | 10 | I (4) + III (4) + IV (2) |
| Succinate or other $FADH_2$-linked substrates entering at the Q pool | 6 | III (4) + IV (2) |

**ATP synthase coupling:** the number of protons needed per ATP depends on the number of c subunits ($c$) in the Fₒ ring. One full rotation makes 3 ATP and moves $c$ protons, giving $c/3$ protons per ATP. Mammalian (bovine) mitochondria have $c = 8$, while yeast and *E. coli* have $c = 10$. Moving ATP out of the matrix and phosphate in costs about one more proton in total, giving roughly 3.7 H⁺/ATP ($c=8$) or 4.3 H⁺/ATP ($c=10$).

$$P/O = \frac{H^+ \text{ pumped per 2 } e^-}{H^+ \text{ per ATP}}$$

The common textbook values of about 2.5 ATP per NADH and 1.5 ATP per succinate correspond to 4 H⁺/ATP. Experimental P/O ratios and the exact stoichiometry vary with tissue, proton leak, and assumptions about the c-ring.

### Electron Flow Diagram

```mermaid
flowchart LR
    NADH["NADH"] --> CI["Complex I"]
    CI --> Q["Ubiquinone pool, Q and QH2"]
    Succ["Succinate"] --> CII["Complex II"]
    CII --> Q
    Other["Glycerol 3-phosphate, ETF, DHODH"] --> Q
    Q --> CIII["Complex III"]
    CIII --> Cyt["Cytochrome c"]
    Cyt --> CIV["Complex IV"]
    CIV --> O2["O2 reduced to 2 H2O"]
    CI -.->|"4 H+"| Grad["Proton gradient across inner membrane"]
    CIII -.->|"4 H+"| Grad
    CIV -.->|"2 H+"| Grad
    Grad --> ATPS["ATP synthase"]
    ATPS --> ATP["ATP"]
```

### Worked Examples

**Example 1: Free energy released in each segment of the chain**

Using $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$ with $n = 2$ and the tabulated potentials:

```python
F = 96.485  # kJ per volt per mole of electrons

E0 = {
    "NAD+/NADH": -0.320,
    "Q/QH2": 0.045,
    "cyt c (ox/red)": 0.254,
    "O2/H2O": 0.816,
    "fumarate/succinate": 0.031,
}

def dG(n, e_acceptor, e_donor):
    return -n * F * (e_acceptor - e_donor)

segments = {
    "Complex I   (NADH -> Q)": dG(2, E0["Q/QH2"], E0["NAD+/NADH"]),
    "Complex III (QH2 -> cyt c)": dG(2, E0["cyt c (ox/red)"], E0["Q/QH2"]),
    "Complex IV  (cyt c -> O2)": dG(2, E0["O2/H2O"], E0["cyt c (ox/red)"]),
}
for name, value in segments.items():
    print(f"{name}: {value:7.1f} kJ/mol")

print(f"NADH -> O2: {dG(2, E0['O2/H2O'], E0['NAD+/NADH']):.1f} kJ/mol")
print(f"Succinate -> O2: {dG(2, E0['O2/H2O'], E0['fumarate/succinate']):.1f} kJ/mol")
```

**Output**



```
Complex I   (NADH -> Q):   -70.4 kJ/mol
Complex III (QH2 -> cyt c):   -40.3 kJ/mol
Complex IV  (cyt c -> O2):  -108.4 kJ/mol
NADH -> O2: -219.2 kJ/mol
Succinate -> O2: -151.5 kJ/mol
```

**Conclusion:** the three segments sum to the full NADH-to-oxygen drop of about −219 kJ/mol. Because 2.5 ATP at a standard free energy of about 30.5 kJ/mol each stores roughly 76 kJ/mol, the standard-state energy conservation efficiency is about 35%. The efficiency under cellular conditions is higher, because the free energy of ATP synthesis in cells (about 50–60 kJ/mol) is larger than the standard value.

**Example 2: Proton motive force and the energy stored per proton**

Use illustrative values $\Delta\psi = 160\ mV$ and $\Delta pH = 0.75$ at 310 K.

```python
import math

R = 8.314      # J/(mol*K)
T = 310.0      # K
F_J = 96485.0  # C/mol

z_mV = math.log(10) * R * T / F_J * 1000   # mV per pH unit
d_psi = 160.0  # mV, matrix negative (illustrative)
d_pH = 0.75    # matrix more alkaline (illustrative)

pmf_mV = d_psi + z_mV * d_pH
dG_per_H = F_J * (pmf_mV / 1000) / 1000    # kJ per mole of protons

print(f"z = {z_mV:.1f} mV per pH unit")
print(f"pmf = {pmf_mV:.1f} mV")
print(f"free energy per mol H+ = {dG_per_H:.1f} kJ/mol")
for dG_ATP in (50, 60):
    print(f"H+ per ATP at dG_ATP = {dG_ATP} kJ/mol: {dG_ATP / dG_per_H:.2f}")
```

**Output**



```
z = 61.5 mV per pH unit
pmf = 206.1 mV
free energy per mol H+ = 19.9 kJ/mol
H+ per ATP at dG_ATP = 50 kJ/mol: 2.51
H+ per ATP at dG_ATP = 60 kJ/mol: 3.02
```

**Conclusion:** each mole of protons returning to the matrix releases about 20 kJ, so synthesizing ATP at 50–60 kJ/mol needs a few protons per ATP. This is consistent with the c-ring-based estimates of roughly 2.7 to 3.3 protons per ATP through the synthase. The numbers here are illustrative, and measured pmf values vary with tissue and respiratory state.

**Example 3: P/O ratios from proton stoichiometry**

```python
def p_o(h_per_2e, c_subunits, transport_h=1.0):
    h_per_atp = c_subunits / 3 + transport_h
    return h_per_2e / h_per_atp

for c in (8, 10):
    print(f"c{c}-ring: NADH {p_o(10, c):.2f}, succinate {p_o(6, c):.2f}")
print(f"4 H+/ATP: NADH {10/4:.2f}, succinate {6/4:.2f}")
```

**Output**



```
c8-ring: NADH 2.73, succinate 1.64
c10-ring: NADH 2.31, succinate 1.38
4 H+/ATP: NADH 2.50, succinate 1.50
```

**Conclusion:** the textbook values of 2.5 and 1.5 sit between the values for the 8-membered and 10-membered rings. The true P/O ratio is not a universal constant.

**Example 4: Oxygen use and ATP yield per glucose**

Complete oxidation of one glucose produces 10 NADH (2 from glycolysis, 2 from pyruvate oxidation, 6 from the citric acid cycle) and 2 FADH₂. Each carries two electrons, so $10 \times 2 + 2 \times 2 = 24$ electrons reach oxygen. Each $O_2$ accepts four electrons, so:

$$\frac{24\ e^-}{4\ e^-/O_2} = 6\ O_2$$

This matches the overall equation $C_6H_{12}O_6 + 6O_2 \rightarrow 6CO_2 + 6H_2O$.

- **ATP from OXPHOS:** $10 \times 2.5 + 2 \times 1.5 = 28$.
- **Substrate-level phosphorylation:** 2 net ATP from glycolysis plus 2 GTP/ATP from the citric acid cycle give 4.
- **Total:** about 32 ATP when cytosolic NADH is shuttled into the matrix by the malate–aspartate shuttle. If the glycerol 3-phosphate shuttle is used (electrons enter at the Q pool, giving about 1.5 per NADH), the total is about 30.

**Example 5: Spectrophotometric assay of Complex IV activity**

Reduced cytochrome *c* absorbs strongly at 550 nm, and oxidized cytochrome *c* absorbs much less. Complex IV activity is followed as the decrease in $A_{550}$ after adding reduced cytochrome *c* to a mitochondrial preparation. Suppose $\Delta A_{550} = -0.063\ /min$ in a 1 mL, 1 cm cuvette with 0.01 mg of protein, using an extinction coefficient difference of about $21\ mM^{-1}cm^{-1}$ (the value varies by protocol):

$$\text{rate} = \frac{0.063}{21} = 0.0030\ mM/min = 3.0\ \mu M/min$$

In 1 mL this is 3.0 nmol/min, or 0.0030 U. The specific activity is:

$$\frac{0.0030\ U}{0.01\ mg} = 0.30\ U/mg$$

**Example 6: Interpreting a respirometry (mitochondrial stress test) trace**

Typical sequential additions are oligomycin (blocks ATP synthase), FCCP (uncoupler), and rotenone plus antimycin A (shut down Complexes I and III). Illustrative oxygen consumption rates (OCR, pmol O₂/min):

```python
ocr = {"basal": 100.0, "after_oligomycin": 30.0,
       "after_fccp": 180.0, "after_rot_aa": 10.0}

non_mito = ocr["after_rot_aa"]
basal_mito = ocr["basal"] - non_mito
atp_linked = ocr["basal"] - ocr["after_oligomycin"]
proton_leak = ocr["after_oligomycin"] - non_mito
maximal = ocr["after_fccp"] - non_mito
spare = maximal - basal_mito
coupling = atp_linked / basal_mito

print(f"basal mitochondrial respiration: {basal_mito:.1f}")
print(f"ATP-linked respiration: {atp_linked:.1f}")
print(f"proton leak: {proton_leak:.1f}")
print(f"maximal respiration: {maximal:.1f}")
print(f"spare capacity: {spare:.1f} ({maximal/basal_mito:.1%} of basal)")
print(f"coupling efficiency: {coupling:.1%}")
```

**Output**



```
basal mitochondrial respiration: 90.0
ATP-linked respiration: 70.0
proton leak: 20.0
maximal respiration: 170.0
spare capacity: 80.0 (188.9% of basal)
coupling efficiency: 77.8%
```

**Conclusion:** the pattern of OCR changes after each inhibitor separates ATP-linked respiration from proton leak, maximal capacity, and non-mitochondrial oxygen use.

### Regulation and Respiratory Control

The chain is regulated mainly by **supply of ADP and substrates** and not by dedicated allosteric switches. Chance and Williams defined respiratory states: **state 3** (ADP and substrate plentiful, maximal coupled respiration), **state 4** (ADP exhausted, respiration slow), and **state 5** (oxygen exhausted). The **respiratory control ratio (RCR)** is the state 3 rate divided by the state 4 rate. It is typically several-fold in well-coupled isolated mitochondria and drops when the membrane is damaged or uncoupled.

```mermaid
flowchart LR
    ADPup["ADP rises, ATP demand up"] --> Synth["ATP synthase runs faster"]
    Synth --> Flow["More H+ flows back into matrix"]
    Flow --> PMFdown["Proton motive force falls"]
    PMFdown --> ETCup["Electron transport speeds up"]
    ETCup --> O2up["Oxygen consumption rises and NADH is oxidized"]
    O2up --> Rebuild["Gradient rebuilt"]
    NoADP["ADP scarce"] --> Slow["ATP synthase slows"]
    Slow --> PMFhigh["High proton motive force"]
    PMFhigh --> ETCslow["Electron transport slows"]
```

**Mechanistic basis:** a high $\Delta p$ opposes further proton pumping, so when ATP synthase is idle the chain approaches a thermodynamic limit and electron flow falls. When ATP demand lowers $\Delta p$, pumping and electron flow speed up.

**Additional layers of control:**

- **Substrate supply:** the matrix NADH/$NAD^+$ ratio, which is set by the citric acid cycle and β-oxidation.
- **Hypoxia response:** HIF-1 induces a subunit switch in Complex IV (COX4-1 to COX4-2) and other changes that adjust respiration to low oxygen. Nitric oxide reversibly competes with oxygen at Complex IV.
- **Allosteric and covalent modification:** ATP and ADP binding to some Complex IV subunits and phosphorylation of several complex subunits have been reported. [Inference] The physiological importance of each is still under study.
- **Biogenesis:** PGC-1α, thyroid hormone, and AMPK signaling raise the number of mitochondria and expression of OXPHOS genes, for example in exercise and cold exposure.
- **Reverse ATP hydrolysis:** the inhibitor protein IF1 limits ATP synthase running backward when $\Delta p$ collapses.

### Proton Leak and Uncoupling

Some protons return to the matrix without passing through ATP synthase. This **proton leak** dissipates energy as heat.

- **Basal leak:** occurs through the lipid bilayer and through carriers such as the adenine nucleotide translocase. It is commonly estimated to account for roughly a fifth or more of resting oxygen consumption in some tissues (an estimate that varies widely).
- **Regulated leak (UCP1):** uncoupling protein 1 in brown and beige adipose tissue lets protons cross the IMM when activated by free fatty acids, which produces non-shivering heat. It is inhibited by purine nucleotides such as ATP and GDP. [Inference] UCP2 and UCP3 have additional proposed roles in metabolite transport and reactive oxygen species control, but their exact functions are debated.
- **Chemical uncouplers (protonophores):** weak acids that carry protons across the membrane, such as 2,4-dinitrophenol (DNP), FCCP, and CCCP. Respiration increases because the gradient no longer restrains it, but ATP synthesis falls.
- **Physiological consequence:** an uncoupled system burns fuel and releases heat with little ATP production.

### Reactive Oxygen Species and Reverse Electron Transport

- **Superoxide formation:** a small fraction of electrons leaks to oxygen, forming superoxide ($O_2^{\cdot-}$). The main sites are the flavin and quinone-binding sites of Complex I and the Qo site of Complex III. Historical estimates of 1–2% of oxygen consumption are probably high. More recent estimates are lower and depend strongly on conditions.
- **Detoxification:** manganese superoxide dismutase (SOD2) converts superoxide to hydrogen peroxide, which is removed by peroxiredoxins, glutathione peroxidase, and catalase.
- **Reverse electron transport (RET):** when the Q pool is highly reduced and $\Delta p$ is high (for example with abundant succinate), electrons can flow backward from QH₂ through Complex I to reduce $NAD^+$, with a large burst of superoxide from Complex I. RET has been implicated in ischemia–reperfusion injury and in inflammatory macrophage activation.
- **Signaling:** low levels of mitochondrial reactive oxygen species act as signals (for example in hypoxia responses and adaptation to exercise), while excess causes damage to lipids, proteins, and mtDNA.

### Inhibitors and Uncouplers

| Target | Compound | Notes |
| --- | --- | --- |
| Complex I | Rotenone, piericidin A, amobarbital | Block quinone binding; rotenone is a plant-derived insecticide and fish poison |
| Complex II | Malonate, carboxin, thenoyltrifluoroacetone, atpenin A5 | Malonate competes with succinate; the others act at the Q site |
| Complex III | Antimycin A (Qi); myxothiazol, stigmatellin, azoxystrobin, atovaquone (Qo) | Strobilurins are fungicides; atovaquone targets the parasite enzyme in antimalarial therapy |
| Complex IV | Cyanide, azide, carbon monoxide, hydrogen sulfide, nitric oxide | Act at the heme $a_3$–$Cu_B$ center |
| ATP synthase | Oligomycin, DCCD, aurovertin; bedaquiline (mycobacterial enzyme) | Blocks proton flow through Fₒ or catalysis in F₁ |
| Adenine nucleotide translocase | Atractyloside, carboxyatractyloside, bongkrekic acid | Block ATP/ADP exchange across the IMM |
| Protonophores | DNP, FCCP, CCCP | Dissipate the proton gradient |
| Ionophores | Valinomycin ($K^+$), nigericin ($K^+/H^+$) | Collapse $\Delta\psi$ or $\Delta pH$ selectively |

Combining specific inhibitors, uncouplers, and defined electron donors is the basis of substrate–uncoupler–inhibitor titration protocols that test each segment of the chain separately.

### Variants Across Organisms

| Context | Features |
| --- | --- |
| Mammalian mitochondria | The full chain described above, with Complex I, supercomplex organization, and mtDNA-encoded core subunits |
| *E. coli* and other bacteria | Branched chains with multiple dehydrogenases (proton-pumping NDH-1, non-pumping NDH-2) and terminal oxidases (cytochrome $bo_3$, a proton pump, and cytochrome $bd$, high oxygen affinity, which generates a gradient without pumping) |
| Anaerobic respiration (bacteria, archaea) | Terminal acceptors other than oxygen, such as nitrate (denitrification), fumarate, sulfate, or iron(III), each with its own reductase |
| Plants and many fungi | Alternative NADH dehydrogenases and **alternative oxidase (AOX)**, which passes electrons from QH₂ to oxygen without pumping, resists cyanide, and is inhibited by salicylhydroxamic acid (SHAM); used for thermogenesis in some flowers |
| Trypanosomes and some protists | A trypanosome alternative oxidase serves as the terminal oxidase in some life stages |
| Photosynthetic chain (chloroplasts, cyanobacteria) | Photosystem II, cytochrome $b_6f$ (a Q-cycle complex similar to Complex III), photosystem I, plastocyanin; light drives electron flow, with NADPH and ATP as outputs |

[Inference] The shared architecture of mitochondrial complexes and bacterial respiratory complexes supports the endosymbiotic origin of mitochondria from an ancestor related to alphaproteobacteria, though details of the process are still debated.

### Genetics of the Chain

- **mtDNA encoding:** human mtDNA (about 16.6 kb) encodes 13 polypeptides: 7 Complex I subunits, 1 Complex III subunit (cytochrome *b*), 3 Complex IV subunits, and 2 ATP synthase subunits. It also encodes 22 tRNAs and 2 rRNAs. All other respiratory chain proteins (including all of Complex II) are encoded in the nucleus, imported into mitochondria, and assembled with help from dedicated assembly factors.
- **Maternal inheritance and heteroplasmy:** mtDNA is inherited maternally and cells contain many copies, so mutant and wild-type mtDNA can coexist (heteroplasmy). Disease typically appears when the mutant fraction exceeds a tissue-dependent threshold.
- **Coordination:** nuclear and mitochondrial gene expression must be coordinated for balanced assembly, which creates mitonuclear signaling.

### Clinical and Toxicological Relevance

- **Primary mitochondrial diseases:** defects in any complex or in assembly factors cause multisystem disorders, especially in tissues with high energy demand (brain, heart, muscle, retina). Complex I deficiency is the most common OXPHOS defect.
  - **Leber hereditary optic neuropathy (LHON):** mtDNA mutations in Complex I genes (for example in *MT-ND4*, *MT-ND1*, *MT-ND6*) cause acute vision loss.
  - **Leigh syndrome:** a severe progressive neurodegenerative disorder with many genetic causes, including Complex I and Complex IV (for example *SURF1*) defects.
  - **MELAS:** the m.3243A>G tRNA mutation impairs mitochondrial translation and leads to combined deficiencies and stroke-like episodes.
- **Coenzyme Q10 deficiency:** primary or secondary deficiency impairs electron transfer from Complexes I and II. Some forms respond to CoQ10 supplementation.
- **Cyanide poisoning:** blocks Complex IV, causing cellular hypoxia, lactic acidosis, and rapid collapse despite normal blood oxygen. Treatments include hydroxocobalamin and sodium thiosulfate (a substrate for the enzyme rhodanese).
- **Carbon monoxide and hydrogen sulfide:** carbon monoxide binds hemoglobin and Complex IV. Hydrogen sulfide inhibits Complex IV, although it also has physiological signaling roles at low concentrations.
- **Complex I inhibitors and Parkinson's disease models:** MPTP is converted to MPP⁺, which inhibits Complex I and selectively damages dopaminergic neurons. Chronic rotenone exposure reproduces parkinsonian pathology in rodents. [Inference] The contribution of environmental Complex I inhibitors to human Parkinson's disease is supported by epidemiological associations but is not fully established.
- **Metformin:** inhibits Complex I at high concentrations in vitro. [Inference] How much this contributes to its clinical antidiabetic effect is debated.
- **Ischemia–reperfusion injury:** succinate accumulates during ischemia, and reintroduction of oxygen can drive RET and a burst of reactive oxygen species.
- **DNP toxicity:** once marketed as a weight-loss drug, DNP causes uncontrolled heat generation (hyperthermia) and can be fatal. It is not approved for human use.
- **Succinate dehydrogenase and tumorigenesis:** loss-of-function mutations in SDH subunits cause hereditary paragangliomas and pheochromocytomas, partly through accumulated succinate.
- **Antimicrobial and antiparasitic targets:** atovaquone (Plasmodium cytochrome *bc*₁), bedaquiline (mycobacterial ATP synthase), and strobilurin fungicides (fungal Complex III) exploit differences between pathogen and host enzymes.
- **Ageing:** [Speculation] the idea that cumulative mitochondrial dysfunction and reactive oxygen species drive ageing is influential but remains debated.

**Key Points**

- Many ETC disorders are first seen in organs with the highest oxidative demand and little glycolytic reserve, such as brain, retina, heart, and skeletal muscle.
- Because both nuclear and mitochondrial genes contribute, the same clinical syndrome can have mtDNA or nuclear causes, and inheritance patterns differ accordingly.

### Experimental Approaches

- **Oxygen consumption:** Clark-type oxygen electrodes, high-resolution respirometry, and plate-based extracellular flux analyzers measure respiration in isolated mitochondria, permeabilized cells, and intact cells. Sequential substrate, ADP, inhibitor, and uncoupler additions dissect each segment of the chain.
- **Spectrophotometric enzyme assays:** Complex I (NADH oxidation at 340 nm, rotenone-sensitive), Complex II (reduction of an artificial acceptor), Complex III (cytochrome *c* reduction at 550 nm, antimycin-sensitive), and Complex IV (cytochrome *c* oxidation at 550 nm).
- **Optical spectroscopy of cytochromes:** reduced-minus-oxidized difference spectra show characteristic $\alpha$ bands near 605 nm (cytochrome *a*), about 560–563 nm (cytochrome *b*), and 550–554 nm (cytochromes *c* and $c_1$).
- **Membrane potential:** fluorescent cationic dyes (for example TMRM, TMRE, JC-1) that accumulate in polarized mitochondria.
- **Native electrophoresis:** blue native PAGE followed by in-gel activity staining or immunoblotting resolves individual complexes and supercomplexes.
- **Reactive oxygen species detection:** fluorescent probes (for example MitoSOX) and peroxide assays. [Inference] Probe specificity and artifacts require careful controls.
- **Structural biology:** cryo-electron microscopy and X-ray crystallography have resolved the individual complexes, supercomplexes, and their quinone-binding sites.
- **Genetic tools:** $\rho^0$ cells (lacking mtDNA, which depend on supplemented pyruvate and uridine), cybrids, CRISPR knockouts of nuclear subunits, and expression of yeast Ndi1 or alternative oxidase (AOX) to bypass Complexes I or III and IV in mammalian cells.

### Common Misconceptions

- **"The ETC makes ATP."** The chain builds a proton gradient. ATP synthase makes ATP from that gradient.
- **"Oxygen is converted to carbon dioxide."** Oxygen is reduced to water at Complex IV. The $CO_2$ released in aerobic respiration comes from the oxidation of pyruvate and from the citric acid cycle.
- **"Complex II pumps protons."** It does not. The free energy change across it is too small.
- **"FADH₂ always enters at Complex II."** Complex II's FADH₂ stays on the enzyme. Reducing equivalents from fatty acid oxidation and the glycerol 3-phosphate shuttle enter at the Q pool through other enzymes.
- **"Each NADH gives exactly 3 ATP and each FADH₂ exactly 2."** These older figures overestimate. Current consensus estimates are about 2.5 and 1.5, and the real numbers depend on the c-ring size and proton leak.
- **"The proton gradient is only a pH difference."** In mitochondria the electrical potential ($\Delta\psi$) contributes most of the force.
- **"Cytochrome *c* is part of a membrane complex."** It is a small soluble protein loosely attached to the outer surface of the IMM.
- **"The chain can run without oxygen."** Without a terminal acceptor, electrons back up, the carriers become fully reduced, and proton pumping stops. Cells then depend on fermentation or an alternative terminal acceptor.

### Summary

**Conclusion:** the electron transport chain moves electrons from NADH and succinate (and other quinone-linked donors) through Complexes I, II, III, and IV, with ubiquinone and cytochrome *c* as mobile carriers, to molecular oxygen. Electron flow through Complexes I, III, and IV pumps protons across the inner mitochondrial membrane (about 10 per NADH and 6 per succinate by the usual convention). This builds a proton motive force of about 200 mV, which ATP synthase converts to roughly 2.5 ATP per NADH and 1.5 per succinate. Respiratory control by ADP availability and the proton gradient matches oxygen consumption to energy demand. Proton leak, uncoupling proteins, reactive oxygen species production, and reverse electron transport add physiological and pathological complexity. Defects in the chain, whether genetic, toxic, or ischemic, have major consequences for human health.

**Related Topics**

- ATP synthase and rotary catalysis
- Chemiosmosis and the proton motive force
- Citric acid cycle and pyruvate oxidation
- Fatty acid β-oxidation and electron-transferring flavoprotein
- Malate–aspartate and glycerol 3-phosphate shuttles
- Coenzyme Q biosynthesis and function
- Mitochondrial DNA, heteroplasmy, and mitochondrial genetics
- Reactive oxygen species and mitochondrial redox signaling
- Brown fat thermogenesis and uncoupling proteins
- Photosynthetic electron transport
- Anaerobic respiration in bacteria and archaea
- Inborn errors of oxidative phosphorylation