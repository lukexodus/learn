## Redox Reactions and Electron Carriers

### Overview

Oxidation-reduction (redox) reactions are the mechanistic core of cellular energy metabolism: nearly all biological energy extraction from nutrients occurs through the stepwise transfer of electrons from reduced organic fuel molecules to progressively more electronegative acceptors, ultimately to oxygen in aerobic organisms. Electron carriers — NAD+/NADH, FAD/FADH2, and related molecules — serve as the essential shuttles that capture these electrons at one point in metabolism and deliver them to the electron transport chain, where their energy is converted into the proton-motive force that drives ATP synthesis. Understanding redox chemistry and carrier function is therefore the direct conceptual link between substrate oxidation in glycolysis and the citric acid cycle and the chemiosmotic ATP synthesis machinery covered elsewhere in this chapter.

### Fundamentals of Redox Chemistry

**Definitions:**

- **Oxidation:** Loss of electrons (or, equivalently in many biological contexts, loss of hydrogen atoms/hydride ions, since a hydride carries both a proton and two electrons)
- **Reduction:** Gain of electrons (or gain of hydrogen)
- **Mnemonic:** "OIL RIG" — Oxidation Is Loss, Reduction Is Gain (of electrons)

Because electrons cannot exist free in solution for any appreciable time in biological systems, oxidation and reduction always occur as coupled half-reactions: one species is oxidized (loses electrons) while another is simultaneously reduced (gains those same electrons). This paired relationship is captured in the concept of a **redox couple** (e.g., NAD+/NADH), and any redox reaction can be decomposed into two half-reactions:

$$\text{Oxidation half-reaction:} \quad \text{AH}_2 \rightarrow \text{A} + 2H^+ + 2e^-$$



$$\text{Reduction half-reaction:} \quad \text{B} + 2H^+ + 2e^- \rightarrow \text{BH}_2$$



$$\text{Overall:} \quad \text{AH}_2 + \text{B} \rightarrow \text{A} + \text{BH}_2$$

### Standard Reduction Potential ($E^{\circ\prime}$)

The tendency of a redox couple to accept electrons is quantified by its **standard reduction potential**, measured in volts relative to the standard hydrogen electrode, under biochemical standard conditions (pH 7.0, 25°C, 1 M concentrations), denoted $E^{\circ\prime}$.

- A **more positive** $E^{\circ\prime}$ indicates a **greater tendency to accept electrons** (a stronger oxidizing agent when reduced).
- A **more negative** $E^{\circ\prime}$ indicates a **greater tendency to donate electrons** (a stronger reducing agent when oxidized).
- Electrons flow spontaneously from a couple with a more negative $E^{\circ\prime}$ to one with a more positive $E^{\circ\prime}$.

**Relationship between redox potential and free energy:**

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$

where $n$ is the number of electrons transferred, $F$ is Faraday's constant (96,485 C/mol, or approximately 23.06 kcal/V·mol), and $\Delta E^{\circ\prime}$ is the difference in standard reduction potential between the electron-accepting and electron-donating couples ($E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor}$).

**Key Points**

- A positive $\Delta E^{\circ\prime}$ (electrons moving toward a more positive-potential acceptor) corresponds to a negative $\Delta G^{\circ\prime}$ — an exergonic, spontaneous electron transfer — which is precisely the direction electrons flow through the electron transport chain, from NADH (very negative $E^{\circ\prime}$) toward oxygen (most positive $E^{\circ\prime}$ among the biologically relevant couples).
- This equation directly links the redox potential ladder of electron transport chain components (arranged by increasing $E^{\circ\prime}$) to the amount of free energy released at each transfer step — the basis for understanding why proton pumping occurs at specific ETC complexes and not uniformly throughout the chain.
- Because $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$ is directly analogous in role to $\Delta G^{\circ\prime} = -RT\ln K_{eq}$ from general free energy analysis, redox potential is simply a specialized, experimentally convenient way of expressing free energy changes specifically for electron-transfer reactions.

### Standard Reduction Potentials of Key Biological Redox Couples

| Redox couple | $E^{\circ\prime}$ (volts) |
| --- | --- |
| NAD+/NADH | −0.320 |
| FAD/FADH2 (enzyme-bound, context-dependent) | ~−0.22 (varies by flavoprotein) |
| Ubiquinone (CoQ)/ubiquinol | +0.045 |
| Cytochrome c (Fe3+/Fe2+) | +0.254 |
| 1/2 O2/H2O | +0.816 |

This ordering reflects the increasing electron affinity of successive electron transport chain components, explaining the directional, "downhill" flow of electrons from NADH through the chain to oxygen. [Inference: specific numerical values for FAD/FADH2 vary depending on the particular flavoprotein and its local protein environment, unlike NAD+/NADH which is a freely diffusible, environment-independent couple]

### NAD+/NADH: Structure and Function

**Structure:** Nicotinamide adenine dinucleotide consists of two nucleotides joined through their phosphate groups — one containing an adenine base, the other containing a nicotinamide ring (derived from the vitamin niacin/vitamin B3).

**Mechanism of electron/hydride transfer:**

NAD+ accepts a **hydride ion** (H−, equivalent to two electrons plus one proton) at the C4 position of its nicotinamide ring, being reduced to NADH; a second proton is released to solution:

$$\text{NAD}^+ + 2H^+ + 2e^- \rightarrow \text{NADH} + H^+$$

This is often abbreviated as substrate oxidation coupled to "NAD+ + 2H → NADH + H+," reflecting that a dehydrogenase substrate loses two hydrogen atoms (equivalent to a hydride plus a proton), with the hydride captured by NAD+ and the proton released to the surrounding medium.

**Key Points**

- NAD+/NADH functions predominantly as a **freely diffusible, soluble electron carrier**, shuttling reducing equivalents from numerous dehydrogenase-catalyzed reactions throughout the cytosol and mitochondrial matrix to the electron transport chain (Complex I), rather than remaining permanently bound to a single enzyme.
- The nicotinamide ring's ability to reversibly accept and donate a hydride, cycling between an aromatic (oxidized, NAD+) and non-aromatic (reduced, NADH) state, is the direct chemical basis of its function as a two-electron carrier.
- **NADPH**, structurally identical to NADH except for an additional phosphate group on the 2' position of the adenosine ribose, is chemically capable of the same hydride transfer chemistry but is functionally segregated: NADPH is used predominantly to supply reducing power for anabolic (biosynthetic) reactions and antioxidant defense (e.g., glutathione reduction), while NADH is used predominantly for catabolic, ATP-generating electron transport. This functional segregation, despite near-identical chemistry, is maintained by distinct enzyme specificities for the two cofactors and allows the cell to independently regulate catabolic (NAD+/NADH-dependent) and anabolic (NADP+/NADPH-dependent) redox states.

### FAD/FADH2: Structure and Function

**Structure:** Flavin adenine dinucleotide contains a **riboflavin (vitamin B2)**-derived isoalloxazine ring system linked to ADP.

**Mechanism of electron/hydride transfer:**

Unlike NAD+, which accepts electrons exclusively as a hydride pair in a single two-electron step, the isoalloxazine ring of FAD can accept electrons **one at a time**, passing through a stable, detectable free radical semiquinone intermediate (FADH•) before reaching the fully reduced FADH2 state:

$$\text{FAD} + e^- + H^+ \rightarrow \text{FADH}^\bullet \ (\text{semiquinone}) \xrightarrow{+ e^- + H^+} \text{FADH}_2$$

**Key Points**

- This capacity for single-electron chemistry makes FAD/FADH2 (and related flavin cofactors, FMN) uniquely suited to interface between obligate two-electron donors/acceptors (like NADH) and obligate one-electron carriers (like the iron-sulfur clusters and cytochromes of the electron transport chain) — flavoproteins act as a "chemical adapter" between these two electron-counting regimes.
- FAD is characteristically **covalently or tightly non-covalently bound to its enzyme** (a prosthetic group), in contrast to NAD+/NADH's role as a freely diffusible cosubstrate — this distinction reflects and reinforces their different functional roles: FAD-dependent enzymes (e.g., succinate dehydrogenase in the citric acid cycle, acyl-CoA dehydrogenase in beta-oxidation) typically pass electrons directly and locally into the electron transport chain (FADH2 electrons enter at Complex II or via the ETF pathway, bypassing Complex I), while NADH must diffuse to and be oxidized by Complex I.
- Because FADH2-linked electrons enter the electron transport chain downstream of Complex I (skipping the proton-pumping step at Complex I), oxidation of FADH2 yields fewer protons pumped (and correspondingly less ATP) per electron pair compared to NADH — the well-known quantitative basis for FADH2 typically being credited with a lower ATP yield (commonly cited as roughly 1.5 ATP equivalents) than NADH (commonly cited as roughly 2.5 ATP equivalents) per pair of electrons, in P/O ratio terms.

### Comparative Summary: NADH Versus FADH2

| Feature | NAD+/NADH | FAD/FADH2 |
| --- | --- | --- |
| Vitamin precursor | Niacin (B3) | Riboflavin (B2) |
| Electron transfer mode | Two electrons simultaneously (hydride) | One electron at a time (via semiquinone) |
| Enzyme association | Freely diffusible cosubstrate | Tightly/covalently bound prosthetic group |
| ETC entry point | Complex I | Complex II / ETF-QO (bypasses Complex I) |
| Approximate ATP yield per pair of electrons | ~2.5 | ~1.5 |
| Standard reduction potential | −0.320 V | ~−0.22 V (enzyme-dependent) |

### Other Biologically Important Electron Carriers

- **Ubiquinone (Coenzyme Q):** A lipid-soluble, mobile electron carrier within the inner mitochondrial membrane, capable (like FAD) of one-electron chemistry via a semiquinone intermediate; it shuttles electrons from Complexes I and II to Complex III.
- **Cytochromes (cytochrome c, and heme groups within Complexes III and IV):** Contain iron within a heme prosthetic group that cycles between Fe3+ (oxidized) and Fe2+ (reduced) states, transferring electrons one at a time; cytochrome c is a small, soluble, mobile carrier on the outer face of the inner mitochondrial membrane, shuttling electrons from Complex III to Complex IV.
- **Iron-sulfur clusters (Fe-S centers):** Found within Complexes I, II, and III, these clusters (e.g., [2Fe-2S], [4Fe-4S]) transfer single electrons via iron valence changes, forming intermediate relay points within the larger ETC complexes.
- **Lipoic acid:** A cofactor in the pyruvate dehydrogenase and α-ketoglutarate dehydrogenase complexes, capable of both acyl-group transfer and redox (dithiol/disulfide) chemistry, linking substrate decarboxylation directly to NAD+ reduction within these multienzyme complexes.
- **Glutathione (GSH/GSSG):** A tripeptide-based redox buffer maintained in its reduced form largely by NADPH via glutathione reductase, central to cellular antioxidant defense against reactive oxygen species (connecting to the oxidative stress response topic in this textbook's cell death chapter).

### Electron Transport Chain Redox Potential Ladder (Mermaid)

```mermaid
flowchart LR
    A["NADH (E° = -0.320 V)"] --> B["Complex I: Fe-S clusters"]
    B --> C["Ubiquinone (E° = +0.045 V)"]
    D["FADH2 (E° approx -0.22 V, via Complex II or ETF)"] --> C
    C --> E["Complex III: Fe-S, cytochromes b/c1"]
    E --> F["Cytochrome c (E° = +0.254 V)"]
    F --> G["Complex IV: cytochrome a/a3"]
    G --> H["O2 (E° = +0.816 V)"]
    H --> I["H2O"]

    B -.pumps H+.-> J[Intermembrane space]
    E -.pumps H+.-> J
    G -.pumps H+.-> J
    J --> K["Proton-motive force"]
    K --> L["ATP synthase - ATP production"]
```

### Redox Potential and Free Energy Release Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="20" font-weight="bold" text-anchor="middle">Redox Potential Ladder of Electron Carriers (svg_diagram)</text>

<line x1="120" y1="380" x2="120" y2="60" stroke="#333" stroke-width="2" />
<text x="60" y="220" font-size="13" transform="rotate(-90 60 220)" text-anchor="middle">Increasing E° (volts)</text>
<text x="120" y="400" font-size="11" text-anchor="middle">-0.32 V</text>
<text x="120" y="55" font-size="11" text-anchor="middle">+0.82 V</text>

<circle cx="180" cy="360" r="10" fill="#c0392b" />
<text x="230" y="365" font-size="12">NADH (-0.320 V)</text>
<line x1="180" y1="360" x2="280" y2="300" stroke="#333" stroke-width="2" marker-end="url(#a8)" />
<circle cx="280" cy="300" r="10" fill="#d35400" />
<text x="330" y="305" font-size="12">Fe-S clusters (Complex I)</text>
<line x1="280" y1="300" x2="380" y2="250" stroke="#333" stroke-width="2" marker-end="url(#a8)" />
<circle cx="380" cy="250" r="10" fill="#b8860b" />
<text x="430" y="255" font-size="12">Ubiquinone (+0.045 V)</text>
<line x1="380" y1="250" x2="480" y2="190" stroke="#333" stroke-width="2" marker-end="url(#a8)" />
<circle cx="480" cy="190" r="10" fill="#2e7d32" />
<text x="530" y="195" font-size="12">Cytochrome c (+0.254 V)</text>
<line x1="480" y1="190" x2="600" y2="100" stroke="#333" stroke-width="2" marker-end="url(#a8)" />
<circle cx="600" cy="100" r="10" fill="#1f618d" />
<text x="650" y="105" font-size="12">O2 (+0.816 V)</text>

<text x="500" y="420" font-size="12" text-anchor="middle" font-style="italic">Each downward step in potential (upward on this ladder) = free energy release; occurs at Complexes I, III, IV</text>

</svg>

### Worked Example: Calculating Free Energy Release from Redox Potential

**Example**

For the overall reaction NADH + 1/2 O2 + H+ → NAD+ + H2O, using $E^{\circ\prime}_{NAD+/NADH} = -0.320$ V and $E^{\circ\prime}_{O2/H2O} = +0.816$ V:

$$\Delta E^{\circ\prime} = E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor} = 0.816 - (-0.320) = 1.136 \text{ V}$$

With $n = 2$ electrons transferred and $F = 96.485$ kJ/(V·mol):

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime} = -(2)(96.485)(1.136) \approx -219.3 \text{ kJ/mol}$$

This large negative value reflects the substantial free energy released when electrons travel the full span of the electron transport chain from NADH to oxygen — energy that is progressively captured as proton-motive force at Complexes I, III, and IV rather than released as a single, uncontrolled burst, illustrating why the ETC's stepwise, multi-complex architecture (rather than direct NADH-to-oxygen electron transfer) is essential for efficient, incremental energy capture.

### Substrate-Level Sources of Reduced Carriers in Central Metabolism

| Pathway | Reaction generating reduced carrier | Carrier produced |
| --- | --- | --- |
| Glycolysis | Glyceraldehyde-3-phosphate dehydrogenase | NADH |
| Pyruvate dehydrogenase complex | Pyruvate → acetyl-CoA | NADH |
| Citric acid cycle | Isocitrate dehydrogenase | NADH |
| Citric acid cycle | α-Ketoglutarate dehydrogenase | NADH |
| Citric acid cycle | Succinate dehydrogenase | FADH2 (enzyme-bound, Complex II itself) |
| Citric acid cycle | Malate dehydrogenase | NADH |
| Beta-oxidation | Acyl-CoA dehydrogenase | FADH2 (via electron transfer flavoprotein, ETF) |

**Key Points**

- The citric acid cycle alone generates three NADH and one FADH2 per turn (per acetyl-CoA processed), making it, alongside glycolysis and pyruvate oxidation, the principal supplier of reduced electron carriers that subsequently feed oxidative phosphorylation — the direct pathway linking central carbon metabolism to the redox/electron-carrier framework described here.
- Cytosolic NADH generated during glycolysis cannot directly cross the inner mitochondrial membrane and must be shuttled indirectly via the malate-aspartate shuttle or glycerol-3-phosphate shuttle, with the choice of shuttle affecting the net ATP yield from cytosolic NADH oxidation (the glycerol-3-phosphate shuttle delivers electrons to the ETC at the FADH2-equivalent entry point, yielding less ATP than the malate-aspartate shuttle, which preserves NADH-equivalent entry at Complex I).

### Clinical and Physiological Relevance

- **Lactate accumulation in anaerobic exercise/hypoxia:** When oxygen is insufficient to sustain electron transport chain activity, NADH cannot be efficiently reoxidized to NAD+ via the chain; lactate dehydrogenase regenerates NAD+ by reducing pyruvate to lactate, allowing glycolysis (which requires continuous NAD+ availability) to continue under anaerobic conditions — a direct physiological consequence of redox carrier regeneration constraints.
- **Cyanide poisoning:** Cyanide binds and inhibits Complex IV (cytochrome c oxidase), blocking the final electron transfer to oxygen; this backs up the entire electron transport chain, halts NADH/FADH2 reoxidation, and consequently halts ATP production via oxidative phosphorylation despite oxygen being present in the blood — illustrating the necessity of an intact, terminal electron acceptor for the whole redox carrier system to function.
- **Niacin (vitamin B3) and riboflavin (vitamin B2) deficiency:** Because these vitamins are direct biosynthetic precursors of NAD+ and FAD respectively, deficiency states (pellagra for niacin; ariboflavinosis for riboflavin) directly impair cellular redox carrier availability and, consequently, energy metabolism broadly.
- **Reactive oxygen species generation:** Partial, "leaky" one-electron reduction of oxygen at Complexes I and III (facilitated in part by the semiquinone intermediates inherent to flavin and quinone redox chemistry) generates superoxide radicals, connecting electron carrier chemistry directly to the oxidative stress response topic covered in this textbook's cell death chapter.

**Related Topics**

- Electron transport chain complex structure and proton pumping stoichiometry
- Chemiosmotic theory and the proton-motive force
- ATP as energy currency and phosphoryl transfer potential
- Citric acid cycle: reactions generating NADH and FADH2
- Malate-aspartate and glycerol-3-phosphate shuttle systems
- NADPH and cellular antioxidant defense (glutathione system)
- Beta-oxidation of fatty acids and electron transfer flavoprotein
- Oxidative stress response and reactive oxygen species generation
- Cyanide and other electron transport chain inhibitor pharmacology
- Vitamin-derived cofactors in central metabolism (niacin, riboflavin)