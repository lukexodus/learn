## Ligand Gated Ion Channels


### Overview

Ligand-gated ion channels (LGICs), also called ionotropic receptors, are transmembrane protein complexes in which a ligand-binding site and an ion-conducting pore are part of the same macromolecular assembly. Binding of a specific chemical messenger (a neurotransmitter, a second messenger, or an ion) triggers a conformational change that opens the pore within microseconds to milliseconds, allowing ions to flow down their electrochemical gradients. This produces the fastest form of chemical signaling in biology: synaptic transmission at the neuromuscular junction, in the central nervous system, and in autonomic ganglia occurs on a millisecond timescale because no intermediate biochemical cascade is needed.

LGICs convert a chemical signal into an electrical signal (a change in membrane potential, a Ca²⁺ transient, or both). Depending on the ion selectivity of the pore, activation either depolarizes the cell (excitatory) or hyperpolarizes or shunts it (inhibitory).

**Key Points**

- LGICs are oligomeric: pentamers (Cys-loop receptors), tetramers (ionotropic glutamate receptors), or trimers (P2X and ASIC/ENaC families).
- Cation-selective channels (nicotinic acetylcholine, 5-HT₃, AMPA, NMDA, kainate, P2X) are typically excitatory. Anion-selective channels (GABA_A, glycine) are typically inhibitory in mature neurons.
- Gating is allosteric. Agonist binding to an extracellular site is coupled to pore opening across a distance of several nanometers.
- Many LGICs also show desensitization (closure in the continued presence of agonist) and can be modulated by allosteric ligands, lipids, ions, phosphorylation, and auxiliary subunits.
- LGICs are major drug targets: benzodiazepines, general anesthetics, neuromuscular blockers, antiemetics, ketamine, memantine, and nicotine all act on them.
- Mutations in LGIC genes cause channelopathies, and autoantibodies against LGICs cause diseases such as myasthenia gravis and autoimmune encephalitis.

### Classification of Ligand-Gated Ion Channel Superfamilies

| Superfamily | Stoichiometry | Subunit topology | Examples | Principal permeant ions |
| --- | --- | --- | --- | --- |
| Cys-loop (pentameric ligand-gated ion channels, pLGICs) | Pentamer | 4 transmembrane helices (M1–M4) per subunit; signature disulfide-bonded loop in the extracellular domain | nAChR, 5-HT₃, GABA_A, GABA_A-ρ, glycine receptor (GlyR), zinc-activated channel (ZAC) | Cations (nAChR, 5-HT₃, ZAC); anions (GABA_A, GlyR) |
| Ionotropic glutamate receptors (iGluRs) | Tetramer (dimer of dimers) | 3 transmembrane helices plus a re-entrant pore loop (M1, M2 loop, M3, M4) | AMPA, kainate, NMDA, delta (GluD) | Na⁺, K⁺ (Ca²⁺ for NMDA and some AMPA/kainate forms) |
| P2X receptors | Trimer | 2 transmembrane helices per subunit | P2X1–P2X7 | Na⁺, K⁺, Ca²⁺ |
| ASIC/ENaC/DEG family | Trimer | 2 transmembrane helices per subunit | Acid-sensing ion channels (ASICs); FMRFamide-gated Na⁺ channels; ENaC is constitutively active and not ligand gated in the classical sense | Na⁺ (ASIC also weakly Ca²⁺) |
| Other ligand-gated channels | Variable | Variable | Cyclic nucleotide-gated (CNG) channels; IP₃ receptors; ryanodine receptors; some TRP channels (for example, TRPV1 gated by capsaicin) | Cations (CNG, TRP); Ca²⁺ (IP₃R, RyR) |

The first three families are the best characterized "classical" fast neurotransmitter-gated channels. CNG, IP₃R, RyR, and TRP channels are sometimes classified as ligand-gated, but are more often discussed with second-messenger or sensory channels.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Architecture of the three major ligand-gated ion channel families (svg_diagram)">
<title>Architecture of Major Ligand-Gated Ion Channel Families (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#111111">Architecture of Major Ligand-Gated Ion Channel Families (svg_diagram)</text>
<rect x="20" y="170" width="860" height="40" fill="#e5e7eb" stroke="#6b7280" />
<text x="870" y="195" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Lipid bilayer</text>
<text x="150" y="70" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Cys-loop (pentamer)</text>
<rect x="60" y="85" width="180" height="85" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="150" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Extracellular domain</text>
<text x="150" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ligand site at subunit</text>
<text x="150" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">interfaces, Cys-loop</text>
<rect x="90" y="170" width="120" height="40" fill="#dcfce7" stroke="#166534" />
<text x="150" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TMD: M1–M4 x 5</text>
<rect x="100" y="210" width="100" height="45" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="150" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Intracellular loop</text>
<text x="150" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">nAChR, 5-HT3, GABA-A, GlyR</text>
<text x="450" y="70" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">iGluR (tetramer)</text>
<rect x="340" y="85" width="220" height="30" rx="8" fill="#f3e8ff" stroke="#6b21a8" />
<text x="450" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">N-terminal domain (ATD)</text>
<rect x="350" y="120" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="450" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ligand-binding domain (LBD)</text>
<text x="450" y="157" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">clamshell S1–S2</text>
<rect x="390" y="170" width="120" height="40" fill="#dcfce7" stroke="#166534" />
<text x="450" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TMD: M1, M3, M4, M2 loop</text>
<rect x="400" y="210" width="100" height="45" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="450" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">C-terminal domain</text>
<text x="450" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">AMPA, kainate, NMDA</text>
<text x="750" y="70" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">P2X / ASIC (trimer)</text>
<rect x="670" y="85" width="160" height="85" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="750" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Large extracellular loop</text>
<text x="750" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ligand (ATP, H+)</text>
<text x="750" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">at subunit interface</text>
<rect x="700" y="170" width="100" height="40" fill="#dcfce7" stroke="#166534" />
<text x="750" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TM1, TM2 x 3</text>
<rect x="710" y="210" width="80" height="45" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="750" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">N/C tails</text>
<text x="750" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P2X1–7, ASIC1–4</text>
<text x="450" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Schematic only. Domain sizes and shapes are not to scale.</text>
</svg>

### General Principles of Ligand-Gated Channel Function

#### Gating as an Allosteric Process

LGICs are generally modeled as allosteric proteins that exist in an equilibrium among closed (resting), open (active), and desensitized states. Agonist binding preferentially stabilizes the open state, shifting the equilibrium toward conduction. This is formalized in the Monod–Wyman–Changeux (MWC)-type framework, where the open probability for a channel with $N$ equivalent agonist-binding sites is

$$P_{open} = \frac{1}{1 + L\left(\dfrac{1 + [A]/K_C}{1 + [A]/K_O}\right)^{N}}$$

where $[A]$ is the agonist concentration, $L = [C]/[O]$ is the unliganded closed-to-open equilibrium constant, $K_C$ and $K_O$ are the agonist dissociation constants for the closed and open states, and $N$ is the number of binding sites. A larger ratio $K_C/K_O$ indicates a more efficacious agonist. Real receptors typically require more elaborate kinetic schemes (for example, "flip" or primed intermediate states) to describe single-channel data.

#### A Minimal Kinetic Scheme

A widely used scheme for a channel with two agonist-binding sites, as in the muscle nicotinic receptor, is the Del Castillo–Katz-based sequential model with desensitization:

```plaintext
R  <-->  AR  <-->  A2R  <-->  A2R*  (open)  <-->  A2D  (desensitized)
```

Here $R$ is the resting receptor, $A$ the agonist, and $*$ denotes the open state. Binding is typically modeled with microscopic association and dissociation rate constants, and channel opening is described by opening ($\beta$) and closing ($\alpha$) rate constants. The efficacy of the agonist is often defined by the ratio $E = \beta/\alpha$.

#### Ion Permeation and Selectivity

The current through an open channel of conductance $\gamma$ at membrane potential $V_m$ is

$$I = \gamma\,(V_m - E_{rev})$$

where $E_{rev}$ is the reversal potential, which depends on the ionic selectivity and the ion concentrations. For a pore permeable to several ions, $E_{rev}$ is approximated using the Goldman–Hodgkin–Katz (GHK) voltage equation:

$$E_{rev} = \frac{RT}{F}\ln\left(\frac{\sum P_{cation}[C^+]_{out} + \sum P_{anion}[A^-]_{in}}{\sum P_{cation}[C^+]_{in} + \sum P_{anion}[A^-]_{out}}\right)$$

For nonselective cation channels such as the nAChR, $E_{rev}$ is close to 0 mV, so opening drives the membrane toward depolarization. For chloride-selective channels such as GABA_A and GlyR, $E_{rev} \approx E_{Cl}$, which in most mature neurons lies near or slightly below the resting potential (about −70 to −80 mV). Opening therefore hyperpolarizes or "shunts" the membrane, reducing the effect of excitatory inputs.

**Example: Chloride reversal potential**

Using the Nernst equation for Cl⁻ at 37 °C ($RT/F \approx 26.7$ mV), with $[Cl^-]_{out} = 120$ mM and $[Cl^-]_{in} = 8$ mM:

$$E_{Cl} = -\frac{RT}{F}\ln\frac{[Cl^-]_{out}}{[Cl^-]_{in}} = -26.7 \times \ln\frac{120}{8} \approx -26.7 \times 2.71 \approx -72\ \text{mV}$$

If $[Cl^-]_{in}$ is raised to 30 mM, as in immature neurons expressing high levels of the Na⁺–K⁺–2Cl⁻ cotransporter NKCC1 and low levels of the K⁺–Cl⁻ cotransporter KCC2, then $E_{Cl} \approx -26.7 \times \ln(4) \approx -37$ mV. The same GABA_A receptor activation can then be depolarizing, which occurs in developing neurons and in some pathological states. The values are illustrative and vary between cell types.

#### Desensitization and Deactivation

- **Deactivation** is the closing of channels after agonist removal (for example, after rapid clearance from the synaptic cleft). It determines the decay time of synaptic currents.
- **Desensitization** is closure despite continued agonist presence. It limits the duration of response to sustained or repeated agonist exposure. Rates and extent vary widely: AMPA receptors desensitize within a few milliseconds, whereas some nAChR subtypes desensitize over seconds.
- **Recovery from desensitization** determines the frequency following of repetitive synaptic input.

#### Technical Description of Channel Properties

| Property | Meaning | Typical measurement |
| --- | --- | --- |
| Single-channel conductance $\gamma$ | Current per open channel per unit driving force | Single-channel patch clamp |
| Open probability $P_{open}$ | Fraction of time a channel is open at a given agonist concentration | Single-channel recording; noise analysis |
| EC₅₀ | Agonist concentration producing half-maximal response | Dose–response curves |
| Hill coefficient $n_H$ | Steepness of dose–response relationship, an indicator of cooperativity | Dose–response fit |
| Mean open time | Average duration of an open event | Dwell-time histograms |
| Rectification | Dependence of conductance on voltage (for example, inward rectification of NMDA receptors from Mg²⁺ block, or of Ca²⁺-permeable AMPA receptors from polyamine block) | Current–voltage curves |

### Cys-Loop Receptors (Pentameric Ligand-Gated Ion Channels)

#### Architecture

Cys-loop receptors are pentamers arranged around a central pore. Each subunit comprises:

- A large **extracellular domain (ECD)** with a β-sandwich fold (ten β-strands). It contains the neurotransmitter-binding site at the interface between adjacent subunits (the "principal" or "plus" face of one subunit and the "complementary" or "minus" face of its neighbor). The defining **Cys-loop** is a 13-residue loop closed by a disulfide bond between two cysteines. It is located at the ECD-transmembrane domain interface and participates in coupling agonist binding to gating.
- A **transmembrane domain (TMD)** of four α-helices (M1–M4). The M2 helices from the five subunits line the pore.
- A variable **intracellular domain (ICD)**, mostly formed by the large M3–M4 loop, involved in trafficking, phosphorylation, and interaction with scaffold proteins. In eukaryotic family members, it is mostly disordered.

Prokaryotic homologs, such as GLIC (from *Gloeobacter violaceus*) and ELIC (from *Erwinia chrysanthemi*), lack the intracellular domain and Cys-loop, and their crystal structures have been valuable models for gating mechanisms.

#### Gating Mechanism

Agonist binding at the ECD interface causes closure of loop C ("capping") and contraction of the binding pocket. This movement is transmitted through the β1–β2 loop, loop F, and the Cys-loop to the M2–M3 linker in the TMD, producing an outward tilting and twisting of M2 helices that widens the hydrophobic gate. A ring of hydrophobic residues (for example, the 9′ leucine and 13′–17′ positions of M2) forms the principal gate in many family members, with the 2′ and −2′ residues influencing ion selectivity. These details come primarily from structural studies and molecular dynamics, and specific residues differ between receptors.

```mermaid
flowchart TD
    A["Agonist binds at ECD subunit interface"] --> B["Loop C closes over ligand"]
    B --> C["Rearrangement of beta-sandwich core, beta1-beta2 loop, Cys-loop"]
    C --> D["Pull on M2-M3 linker"]
    D --> E["M2 helices tilt and rotate, hydrophobic gate widens"]
    E --> F["Pore opens, ion flux"]
    F --> G{"Continued agonist exposure?"}
    G -->|"Yes"| H["Desensitization, gate at the intracellular end of the pore closes"]
    G -->|"No"| I["Agonist unbinds, deactivation, pore closes"]
    H --> I
```

#### Nicotinic Acetylcholine Receptors (nAChRs)

- **Muscle-type nAChR:** $(\alpha1)_2\beta1\delta\epsilon$ in adult muscle (γ replaces ε in embryonic and denervated muscle). Two acetylcholine (ACh) binding sites lie at the α1–δ and α1–ε (or α1–γ) interfaces. Opening depolarizes the motor end plate, producing the end-plate potential that triggers an action potential in the muscle fiber. The receptor is nonselective for monovalent cations and has modest Ca²⁺ permeability.
- **Neuronal nAChRs:** combinations of α2–α10 and β2–β4 subunits. Common forms include heteromeric $(\alpha4)_3(\beta2)_2$ and $(\alpha4)_2(\beta2)_3$ (high- and low-sensitivity stoichiometries respectively) and homomeric $(\alpha7)_5$, which has high Ca²⁺ permeability, rapid desensitization, and is sensitive to α-bungarotoxin. Ganglionic receptors typically contain α3 and β4 subunits.
- **Pharmacology:** agonists include ACh, nicotine, epibatidine, and varenicline (a partial agonist at α4β2, used for smoking cessation). Competitive antagonists include d-tubocurarine, rocuronium, vecuronium, and α-bungarotoxin. Depolarizing blockers such as succinylcholine act as agonists and cause persistent depolarization and subsequent block through desensitization and inactivation of voltage-gated Na⁺ channels.
- **Clinical relevance:** myasthenia gravis is caused by autoantibodies against the muscle nAChR (and related neuromuscular junction proteins). Congenital myasthenic syndromes result from nAChR subunit mutations. Autosomal dominant nocturnal frontal lobe epilepsy has been linked to mutations in α4, β2, and α2 subunits.

#### GABA_A Receptors

- **Composition:** pentamers assembled from 19 subunit genes (α1–6, β1–3, γ1–3, δ, ε, θ, π, ρ1–3). The most common synaptic isoform in the brain is $(\alpha1)_2(\beta2)_2\gamma2$ with the subunit arrangement γ–β–α–β–α around the pore. Extrasynaptic receptors that mediate tonic inhibition often contain δ (for example, $\alpha4\beta\delta$ or $\alpha6\beta\delta$) or α5 subunits.
- **Ligand sites:** GABA binds at the β+/α− interfaces. Benzodiazepines bind at the α+/γ− interface (the benzodiazepine site) and act as positive allosteric modulators that increase the frequency of channel opening. Barbiturates, neurosteroids (for example, allopregnanolone), propofol, and etomidate bind to transmembrane sites. Barbiturates increase open duration and at high concentrations can directly gate the channel. Picrotoxin and bicuculline are channel blocker and competitive antagonist, respectively.
- **Function:** fast phasic inhibition (inhibitory postsynaptic currents, IPSCs) and tonic inhibition.
- **Clinical relevance:** anxiolytics, sedatives, anticonvulsants, and anesthetics. Mutations in *GABRA1*, *GABRG2*, and *GABRB3* are linked to epilepsy syndromes. Receptor subtype selectivity (for example, α1 for sedation, α2/α3 for anxiolysis) underlies efforts to develop subtype-selective modulators. Zolpidem preferentially binds α1-containing receptors.
- **GABA_A-ρ receptors** (formerly GABA_C) are homopentamers or heteropentamers of ρ subunits, found mainly in the retina. They are insensitive to bicuculline and benzodiazepines.

#### Glycine Receptors (GlyRs)

Pentamers of α1–α4 subunits (homomeric) or $\alpha\beta$ heteromers (typically 2α:3β). They mediate fast inhibition in the spinal cord and brainstem, anchored by gephyrin at synapses. Strychnine is a potent competitive antagonist. Mutations in *GLRA1* and *GLRB* cause hyperekplexia (startle disease). In immature neurons, the α2 subunit is common and glycine can be depolarizing.

#### 5-HT₃ Receptors

The only serotonin receptor family that is a ligand-gated ion channel (all others are G-protein-coupled). Pentamers of 5-HT₃A, with or without 5-HT₃B–E subunits. They are cation-selective and are found on peripheral neurons and in the area postrema and nucleus tractus solitarius. Antagonists such as ondansetron and granisetron are standard antiemetics for chemotherapy-induced and postoperative nausea.

#### Comparison of Major Cys-Loop Receptors

| Receptor | Ion selectivity | Main agonist | Typical effect | Representative antagonist / modulator |
| --- | --- | --- | --- | --- |
| Muscle nAChR | Na⁺, K⁺ (small Ca²⁺) | ACh | Excitatory (end-plate depolarization) | d-Tubocurarine, rocuronium |
| Neuronal α7 nAChR | Ca²⁺-permeable cation | ACh, choline | Excitatory, Ca²⁺ signaling | α-Bungarotoxin, methyllycaconitine |
| GABA_A | Cl⁻ (some HCO₃⁻) | GABA | Inhibitory | Bicuculline (antagonist); benzodiazepines (PAMs) |
| GlyR | Cl⁻ | Glycine | Inhibitory | Strychnine |
| 5-HT₃ | Cation | Serotonin | Excitatory | Ondansetron |

### Ionotropic Glutamate Receptors (iGluRs)

#### Architecture

iGluRs are tetramers organized in layers:

1. **Amino-terminal domain (ATD):** extracellular; involved in assembly, subtype specificity, and allosteric modulation (for example, by Zn²⁺ or ifenprodil at GluN2 ATDs).
2. **Ligand-binding domain (LBD):** a "clamshell" formed by two lobes (S1 and S2 segments) that closes around the agonist. The degree of closure correlates with channel opening (for example, partial agonists produce partial closure).
3. **Transmembrane domain (TMD):** three transmembrane helices (M1, M3, M4) plus a re-entrant pore loop (M2) that forms the selectivity filter. The topology is inverted relative to that of potassium channels, and the M2 loop resembles a K⁺ channel pore.
4. **Carboxy-terminal domain (CTD):** intracellular; varies between subtypes and binds scaffold proteins (for example, PSD-95) and kinases.

The tetramer is a "dimer of dimers", and the arrangement shows a two-fold symmetry in the extracellular layers and a transition to approximate four-fold symmetry in the pore.

#### AMPA Receptors

- **Subunits:** GluA1–GluA4, assembled as homo- or heterotetramers. Auxiliary subunits (transmembrane AMPAR regulatory proteins, TARPs, such as stargazin; cornichons; CKAMP44; GSG1L) modify trafficking, gating, and pharmacology.
- **Function:** mediate most fast excitatory transmission in the CNS, with rapid activation, deactivation, and desensitization.
- **Q/R editing:** the GluA2 subunit undergoes RNA editing (by ADAR2) that converts a glutamine (Q) codon to arginine (R) at the pore (Q/R site). Edited GluA2(R)-containing receptors are Ca²⁺-impermeable and show linear current–voltage relationships. GluA2-lacking receptors are Ca²⁺-permeable and are blocked by intracellular polyamines at positive potentials, giving inward rectification. Many mature excitatory neurons predominantly express GluA2-containing receptors.
- **Pharmacology:** agonists include glutamate, AMPA, and quisqualate. Competitive antagonists include NBQX and CNQX. Perampanel is a non-competitive antagonist used as an antiepileptic. Positive allosteric modulators such as cyclothiazide and aniracetam slow desensitization or deactivation.
- **Plasticity:** regulated trafficking of AMPA receptors into and out of synapses underlies long-term potentiation (LTP) and long-term depression (LTD).

#### Kainate Receptors

Formed from GluK1–GluK5 (GluK4 and GluK5 do not form functional homomers). They are present pre- and postsynaptically and modulate neurotransmitter release and excitability, and can also signal through metabotropic-like mechanisms in some contexts. Kainate receptors require external Na⁺ and Cl⁻ ions for gating in a way that is distinctive. Agonists include kainate and domoate (a neurotoxin responsible for amnesic shellfish poisoning).

#### NMDA Receptors

- **Subunits:** obligate heterotetramers containing two GluN1 subunits and two GluN2 (A–D) subunits, or a combination of GluN2 and GluN3 (A–B) subunits. A typical forebrain synaptic receptor is $(\text{GluN1})_2(\text{GluN2A})_2$ or a triheteromeric form with GluN2B.
- **Coincidence detection:** NMDA receptors require three conditions for full activation:
  1. Glutamate binding to GluN2.
  2. Binding of a co-agonist (glycine or D-serine) to GluN1.
  3. Depolarization of the postsynaptic membrane to relieve the voltage-dependent block of the pore by extracellular Mg²⁺.This makes them detectors of coincident presynaptic release and postsynaptic depolarization, a property central to Hebbian synaptic plasticity.
- **Ca²⁺ permeability:** high. Ca²⁺ entry through NMDA receptors triggers signaling cascades (CaMKII, calcineurin, Ras–ERK, CREB) that lead to LTP or LTD depending on the amplitude and time course of the Ca²⁺ signal.
- **Kinetics:** slow activation and deactivation compared with AMPA receptors. GluN2A-containing receptors deactivate faster (tens of ms) than GluN2B-containing receptors (hundreds of ms).

The Mg²⁺ block can be approximated by a Woodhull-type voltage dependence, where the fraction of unblocked channels is

$$f_{unblock}(V) = \frac{1}{1 + \dfrac{[Mg^{2+}]_o}{K_{Mg}(0)}\exp\left(\dfrac{-\delta z F V}{RT}\right)}$$

where $K_{Mg}(0)$ is the dissociation constant at 0 mV, $\delta$ is the fractional electrical distance of the blocking site, and $z = 2$ is the Mg²⁺ valence. Experimental fits often use $K_{Mg}(0)$ on the order of several mM and $\delta$ near 0.7–0.8, though published values depend on subunit composition and conditions.

- **Pharmacology:** agonist NMDA; competitive glutamate-site antagonist AP5 (APV); glycine-site antagonists (for example, 7-chlorokynurenic acid); GluN2B-selective negative allosteric modulators (ifenprodil, Ro 25-6981); open-channel blockers (MK-801/dizocilpine, phencyclidine, ketamine, memantine). Ketamine and esketamine have rapid antidepressant effects, and memantine is used in Alzheimer's disease. The mechanisms for ketamine's antidepressant action are still under investigation. [Inference: the dissociative and antidepressant effects may involve different cellular mechanisms.]
- **Clinical relevance:** excitotoxicity (excess glutamate and Ca²⁺ overload) contributes to stroke injury and neurodegeneration. Anti-NMDA receptor encephalitis is caused by autoantibodies against GluN1. Mutations in *GRIN1*, *GRIN2A*, *GRIN2B*, and *GRIN2D* cause neurodevelopmental disorders and epilepsy.

#### Delta Receptors (GluD1, GluD2)

Structurally iGluRs but do not conduct in response to glutamate. GluD2 binds D-serine and acts as a synaptic organizer in cerebellar Purkinje cell–parallel fiber synapses through interaction with cerebellin and neurexin.

#### Comparison of Ionotropic Glutamate Receptors

| Property | AMPA | Kainate | NMDA |
| --- | --- | --- | --- |
| Core subunits | GluA1–4 | GluK1–5 | GluN1, GluN2A–D, GluN3A–B |
| Typical kinetics | Fast (ms) | Intermediate | Slow (tens to hundreds of ms) |
| Ca²⁺ permeability | Low (GluA2-containing); high (GluA2-lacking) | Variable (Q/R editing) | High |
| Mg²⁺ block | No | No | Yes (voltage dependent) |
| Co-agonist required | No | No | Yes (glycine or D-serine) |
| Role | Basic excitatory transmission | Modulation of release and excitability | Coincidence detection, plasticity |

### P2X Receptors

- **Structure:** trimers, with each subunit shaped like a "dolphin" (head, body, tail, left flipper, right flipper, dorsal fin). ATP binds at three sites at the subunit interfaces in the extracellular domain. The transmembrane portion has two helices per subunit (TM1, TM2), with TM2 lining the pore.
- **Subtypes:** P2X1–P2X7 can form homo- and heterotrimers (for example, P2X2/3, P2X1/5). P2X7 has a long C-terminal tail and, with prolonged high-ATP stimulation, undergoes dilation to a larger pore permeable to larger molecules (reported, with ongoing debate over the mechanism).
- **Function:** P2X1 in smooth muscle and platelets; P2X2/3 in sensory neurons (nociception, bladder and taste signaling); P2X3 as a target for chronic cough (the P2X3 antagonist gefapixant); P2X4 in microglia and neuropathic pain; P2X7 in immune cells (inflammasome activation, IL-1β release).
- **Ca²⁺ permeability** and desensitization rates differ widely between subtypes.

### Acid-Sensing Ion Channels (ASICs) and Related Families

ASICs (ASIC1a, 1b, 2a, 2b, 3) are trimeric, proton-gated, Na⁺-selective channels in the DEG/ENaC superfamily. They sense extracellular acidification during ischemia, inflammation, and intense synaptic activity. ASIC1a is also permeable to Ca²⁺ and contributes to acidosis-induced neuronal injury. Gating is by protons binding to an "acidic pocket" in the extracellular domain and other sites. Amiloride is a nonselective blocker, and psalmotoxin 1 (from tarantula venom) blocks ASIC1a. Related channels include the FMRFamide-gated Na⁺ channel (FaNaC) in invertebrates and bile acid-sensitive channels (BASIC).

### Other Ligand-Gated Channels

| Channel | Ligand | Permeation | Notes |
| --- | --- | --- | --- |
| Cyclic nucleotide-gated (CNG) channels | cGMP, cAMP | Na⁺, K⁺, Ca²⁺ | Tetramers; transduce phototransduction and olfaction signals. Closure on a drop of cGMP hyperpolarizes photoreceptors |
| IP₃ receptors | Inositol 1,4,5-trisphosphate (with Ca²⁺ as a co-agonist) | Ca²⁺ | Endoplasmic reticulum membrane; release Ca²⁺ after GPCR–PLC signaling |
| Ryanodine receptors | Ca²⁺ (and mechanical coupling to Cav1.1 in skeletal muscle) | Ca²⁺ | Sarcoplasmic reticulum; excitation–contraction coupling; caffeine and ryanodine modulate them |
| TRPV1 | Capsaicin, protons, heat | Nonselective cation, Ca²⁺ | Nociception; also a polymodal channel |
| ATP-sensitive K⁺ (K_ATP) channels | ATP and ADP (inhibition); sulfonylureas | K⁺ | Link cell metabolism to excitability (for example, insulin secretion in pancreatic β cells) |
| Ca²⁺-activated K⁺ channels (BK, SK) | Intracellular Ca²⁺ | K⁺ | Link Ca²⁺ signals to hyperpolarization |

### Signal Integration at the Synapse

#### Postsynaptic Potentials

Opening of cation-selective LGICs generates excitatory postsynaptic potentials (EPSPs). Opening of anion-selective LGICs generates inhibitory postsynaptic potentials (IPSPs). The membrane potential change at the postsynaptic cell is determined by the summation of currents from multiple inputs. For a simple parallel-conductance model, the steady-state membrane potential is the conductance-weighted average of the reversal potentials:

$$V_m = \frac{\sum_i g_i E_i}{\sum_i g_i}$$

**Example: Excitatory and inhibitory conductances**

A neuron has a resting leak conductance $g_L = 10\ \text{nS}$ ($E_L = -70$ mV). An AMPA conductance $g_E = 5\ \text{nS}$ ($E_E = 0$ mV) and a GABA_A conductance $g_I = 10\ \text{nS}$ ($E_I = -75$ mV) are activated simultaneously:

$$V_m = \frac{10(-70) + 5(0) + 10(-75)}{10 + 5 + 10} = \frac{-700 - 750}{25} = -58\ \text{mV}$$

With excitation alone: $V_m = (-700 + 0)/15 = -46.7$ mV. Concurrent inhibition therefore reduces the depolarization from about 23 mV to about 12 mV, even though the GABA_A reversal potential is close to the resting potential (shunting inhibition). This is a steady-state approximation and ignores membrane capacitance, dendritic geometry, and voltage-gated conductances.

#### Synaptic Plasticity

Regulated changes in LGIC number, subunit composition, and properties are a fundamental mechanism of plasticity:

- **LTP:** NMDA receptor-dependent Ca²⁺ entry activates CaMKII and other kinases, leading to AMPA receptor phosphorylation (for example, GluA1 Ser831 and Ser845) and insertion of AMPA receptors into the synapse.
- **LTD:** modest Ca²⁺ entry activates phosphatases (calcineurin, PP1), promoting AMPA receptor dephosphorylation and endocytosis.
- **Homeostatic scaling:** neurons globally adjust receptor abundance in response to prolonged changes in activity.
- **Inhibitory plasticity:** GABA_A receptor lateral diffusion, gephyrin clustering, and phosphorylation modulate inhibitory synaptic strength.

### Regulation of Ligand-Gated Channels

| Mechanism | Examples |
| --- | --- |
| Phosphorylation | PKA and PKC modulate nAChR desensitization, GABA_A, and NMDA receptor activity; CaMKII modulates AMPA receptors |
| Auxiliary subunits | TARPs, cornichons, Neto proteins (for kainate receptors), and rapsyn (nAChR clustering) |
| Trafficking and clustering | PSD-95 for NMDA and AMPA receptors; gephyrin for GlyR and some GABA_A receptors; rapsyn for muscle nAChR |
| Endogenous allosteric modulators | Zn²⁺ (inhibits NMDA GluN2A; modulates GABA_A and others), polyamines (potentiate some NMDA receptors), neurosteroids (GABA_A), H⁺ (NMDA inhibition), redox state |
| Lipids | Cholesterol and anionic lipids affect nAChR and other pLGIC function; PIP₂ modulates P2X and other channels |
| Alternative splicing and RNA editing | AMPA flip/flop isoforms (affecting desensitization), Q/R and R/G editing |
| Transcriptional control | Developmental switches (for example, nAChR γ-to-ε, NMDA GluN2B-to-GluN2A, and NKCC1-to-KCC2 shifts) |

### Pharmacology of Ligand-Gated Ion Channels

| Mechanism | Description | Examples |
| --- | --- | --- |
| Orthosteric agonist | Binds the neurotransmitter site and activates | Nicotine (nAChR), muscimol (GABA_A), NMDA |
| Competitive antagonist | Binds the orthosteric site without activation | d-Tubocurarine, bicuculline, strychnine, AP5, NBQX |
| Positive allosteric modulator (PAM) | Enhances response to the agonist | Benzodiazepines, neurosteroids, cyclothiazide |
| Negative allosteric modulator (NAM) | Reduces response to the agonist | Ifenprodil (GluN2B), perampanel (AMPA) |
| Open-channel blocker (pore blocker) | Enters and obstructs the open pore (use dependent) | Ketamine, memantine, MK-801, picrotoxin |
| Depolarizing blocker | Persistently activates, leading to inactivation of the postsynaptic response | Succinylcholine |
| Partial agonist | Submaximal efficacy even at saturating concentrations | Varenicline (α4β2 nAChR), D-cycloserine (NMDA glycine site) |

Subtype selectivity is a major goal in drug design. Because many LGIC subtypes share high sequence similarity in their orthosteric binding sites, allosteric sites and subunit-interface sites often offer better selectivity.

### Channelopathies and Autoimmunity

| Condition | Channel | Mechanism |
| --- | --- | --- |
| Myasthenia gravis | Muscle nAChR | Autoantibodies cause receptor loss and complement-mediated damage |
| Congenital myasthenic syndromes | nAChR subunits (CHRNA1, CHRNE, others) and associated proteins | Gain- or loss-of-function mutations; slow-channel and fast-channel types |
| Autosomal dominant nocturnal frontal lobe epilepsy | Neuronal nAChR (CHRNA4, CHRNB2) | Gain-of-function mutations |
| Genetic epilepsy with febrile seizures plus; Dravet-spectrum phenotypes | GABA_A subunits (GABRG2, GABRA1, GABRB3) | Loss of function or trafficking defects |
| Hyperekplexia | Glycine receptor (GLRA1, GLRB) | Reduced inhibitory glycinergic signaling |
| Anti-NMDA receptor encephalitis | GluN1 | Autoantibodies cause receptor internalization |
| NMDA/AMPA receptor-related neurodevelopmental disorders | GRIN1/2A/2B, GRIA2/3 | Loss- and gain-of-function variants |
| Excitotoxicity (stroke, trauma) | NMDA and Ca²⁺-permeable AMPA receptors | Excess Ca²⁺ influx leads to cell death |
| Chronic pain and cough | P2X3, P2X4, ASICs | Sensitization of sensory pathways |

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| Whole-cell patch clamp | Macroscopic currents, dose–response curves, kinetics | Combined with rapid solution exchange (piezo-driven theta tubes) to study activation and desensitization on a sub-millisecond timescale |
| Outside-out and cell-attached single-channel recording | Conductance, open probability, kinetic models | Maximum-likelihood fitting of idealized dwell times |
| Two-electrode voltage clamp in *Xenopus* oocytes | Heterologous expression, mutagenesis, pharmacology screening | Large currents; native auxiliary subunits may be absent |
| Fluorescence-based assays (Ca²⁺ dyes, membrane-potential dyes, YFP halide sensors) | High-throughput screening | Indirect readouts; kinetics are slower |
| Automated patch clamp | Drug screening and safety pharmacology | Higher throughput than manual recording |
| X-ray crystallography, cryo-EM | Structures of open, closed, desensitized states, ligand complexes | Detergent or nanodisc environment may influence conformation |
| Cysteine scanning and substituted accessibility | Pore-lining residues and conformational changes | Uses MTS reagents |
| Unnatural amino acid mutagenesis, voltage-clamp fluorometry | Structure–function relationships, conformational dynamics | Specialized techniques |
| Molecular dynamics simulations | Gating pathways, ion permeation, drug binding | Time scales and force-field accuracy limit conclusions |
| Optical tools (caged ligands, photoswitchable ligands, optogenetic LGICs) | Spatiotemporal control of channel activation | Examples include photoswitchable tethered ligands |

### Worked Example: Fitting a Dose–Response Curve for a Ligand-Gated Channel

Peak currents from a whole-cell recording of a heteromeric GABA_A receptor in response to increasing GABA concentrations are normalized to the maximal response. The data are fitted to the Hill equation:

$$\frac{I}{I_{max}} = \frac{1}{1 + \left(\dfrac{EC_{50}}{[A]}\right)^{n_H}}$$

```python
import numpy as np
from scipy.optimize import curve_fit

def hill(conc, ec50, nH):
    return 1.0 / (1.0 + (ec50 / conc) ** nH)

# Illustrative normalized responses (GABA concentration in micromolar)
conc = np.array([0.3, 1, 3, 10, 30, 100, 300, 1000])
resp = np.array([0.02, 0.09, 0.25, 0.52, 0.78, 0.93, 0.98, 1.00])

popt, pcov = curve_fit(hill, conc, resp, p0=[10.0, 1.0])
ec50, nH = popt
perr = np.sqrt(np.diag(pcov))
print(f"EC50 = {ec50:.1f} uM (+/- {perr[0]:.1f}), Hill coefficient = {nH:.2f} (+/- {perr[1]:.2f})")
```

**Output**

The exact fitted values depend on the data and the fitting routine. For the illustrative data above, the fit should give an EC₅₀ of roughly 8–12 µM and a Hill coefficient of about 1.2 to 1.4. Rerun the code to obtain the exact output.

**Interpretation notes**

- A Hill coefficient greater than 1 is consistent with the requirement for binding of more than one agonist molecule to open the channel (GABA_A receptors have two agonist sites). It does not, by itself, give the number of binding sites, because the apparent steepness also depends on the efficacy of gating and on desensitization.
- Peak current measurements can underestimate the true EC₅₀ if desensitization is fast relative to solution exchange. Use fast perfusion and, where needed, kinetic modeling.
- A positive allosteric modulator such as a benzodiazepine typically shifts the GABA dose–response curve leftward (lower EC₅₀) without greatly increasing the maximum response, whereas a competitive antagonist shifts it rightward without reducing the maximum.
- Apply the same fitting procedure to each cell and report mean ± SEM across cells instead of fitting a single pooled curve.

### Conclusion

Ligand-gated ion channels are oligomeric membrane proteins that directly couple chemical recognition to ion flux, which enables the millisecond-scale signaling underlying neuromuscular transmission, synaptic communication, sensory transduction, and plasticity. Three major structural families (pentameric Cys-loop receptors, tetrameric ionotropic glutamate receptors, and trimeric P2X and ASIC/ENaC channels) share the principle of allosteric gating, in which agonist binding stabilizes an open conformation, and many display desensitization that shapes the time course of responses. Ion selectivity determines the functional outcome: cation-selective channels depolarize and often permit Ca²⁺ signaling, whereas anion-selective channels inhibit. Trafficking, auxiliary subunits, phosphorylation, RNA editing, and endogenous modulators tune channel behavior, and their dysregulation contributes to epilepsy, myasthenic syndromes, hyperekplexia, neurodevelopmental disorders, autoimmune encephalitis, pain, and excitotoxic injury. Many widely used drugs, including anesthetics, benzodiazepines, neuromuscular blockers, antiemetics, and NMDA receptor antagonists, act on these channels. Specific kinetic values, subunit compositions, and pharmacological sensitivities vary by subtype, cell type, species, and experimental conditions.

**Related Topics**

- Synaptic transmission and neurotransmitter release
- Voltage-gated ion channels
- G protein-coupled receptors and metabotropic glutamate and GABA receptors
- Synaptic plasticity (LTP, LTD) and learning
- Patch-clamp electrophysiology and single-channel kinetics
- Allosteric models of receptor activation (MWC, KNF)
- Structure and mechanism of pentameric channels (GLIC, ELIC)
- Neuromuscular junction and myasthenic disorders
- Anesthetic and anxiolytic pharmacology
- Excitotoxicity and neurodegeneration
- Chloride homeostasis (NKCC1 and KCC2)