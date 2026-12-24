## DNA Conformations


### Overview

DNA is a structurally polymorphic molecule. The same sequence of nucleotides can adopt multiple three-dimensional arrangements depending on sequence, hydration, ionic environment, temperature, supercoiling, chemical modification, and protein binding. "Conformation" here covers three levels:

- **Local geometry:** sugar pucker, glycosidic torsion, and backbone torsion angles of individual nucleotides.
- **Helical form:** the global double-helical family (A, B, Z and variants) defined by handedness, helical twist, rise, and groove geometry.
- **Higher-order and non-canonical structures:** supercoiled DNA, bent and curved DNA, cruciforms, triplexes, G-quadruplexes, i-motifs, and other structures that depart from the regular duplex.

The Watson–Crick B-form is the dominant form under cellular conditions, but alternative conformations have functional roles in transcription, replication, recombination, genome stability, and chromatin organization.

**Key Points**

- B-DNA is the canonical right-handed double helix at high hydration and physiological ionic strength.
- A-DNA is a more compact right-handed helix favored by dehydration. The same geometry is characteristic of RNA duplexes and RNA:DNA hybrids.
- Z-DNA is a left-handed helix favored by alternating purine–pyrimidine sequences (especially CG repeats), high salt, methylation, or negative supercoiling.
- Sugar pucker, glycosidic angle, and the backbone torsion pair (ε, ζ) are the local determinants of which global form is adopted.
- Non-canonical structures (triplex, G-quadruplex, i-motif, cruciform, hairpin) arise at specific sequence motifs and are stabilized by Hoogsteen pairing, cation coordination, or intrastrand pairing.
- Conformational values quoted in the literature are averages and vary with sequence, crystal packing, solution conditions, and measurement method.

### Determinants of Local Conformation

#### Sugar Pucker

The five-membered deoxyribose ring is non-planar. Its pucker is described by which atoms lie out of the mean plane relative to C5′:

- **C2′-endo:** C2′ displaced on the same side as C5′. Characteristic of B-DNA. Produces a longer, more extended backbone.
- **C3′-endo:** C3′ displaced on the same side as C5′. Characteristic of A-form. Produces a shorter, more compact backbone.

The two puckers interconvert rapidly in solution, with a small energy barrier. They are described by the pseudorotation phase angle $P$ (approximately 144°–190° for C2′-endo, 0°–36° for C3′-endo).

#### Glycosidic Torsion (χ)

The angle χ describes rotation of the base about the N-glycosidic bond:

- **anti:** the base points away from the sugar. Standard for pyrimidines and most purines in A- and B-form.
- **syn:** the base lies over the sugar ring. Common for purines in Z-DNA (guanine) and in Hoogsteen base pairs.

#### Backbone Torsions

Six backbone torsions (α, β, γ, δ, ε, ζ) describe the sugar–phosphate chain. Sugar pucker correlates with δ (approximately 80° for C3′-endo and 120–150° for C2′-endo). In B-DNA, the ε/ζ pair exists in two substates:

| Substate | ε / ζ | Features |
| --- | --- | --- |
| BI | ε ≈ 180°, ζ ≈ −90° (ε − ζ ≈ −90°) | Predominant substate |
| BII | ε ≈ −90°, ζ ≈ 180° (ε − ζ ≈ +90°) | Associated with local groove narrowing, specific base steps (e.g., CpG, CpA), and protein recognition |

### Major Double-Helical Forms

#### Comparative Parameters

| Parameter | A-DNA | B-DNA | Z-DNA |
| --- | --- | --- | --- |
| Handedness | Right | Right | Left |
| Sugar pucker | C3′-endo | C2′-endo | C2′-endo (pyrimidine), C3′-endo (purine) |
| Glycosidic angle | anti | anti | anti (C), syn (G) |
| Base pairs per turn | ~11 | ~10–10.5 | ~12 (6 dinucleotide repeats) |
| Helical twist per bp | ~32°–33° | ~34°–36° | ~−60° per dinucleotide (~−30° per bp average) |
| Rise per bp | ~2.6 Å | ~3.4 Å | ~3.7 Å |
| Helix diameter | ~23 Å | ~20 Å | ~18 Å |
| Base pair tilt relative to axis | ~20° | ~0°–6° | small |
| Base pair displacement from axis | ~−4 Å (pairs displaced from axis) | ~0 Å (on axis) | ~−2 to −3 Å |
| Major groove | Narrow and very deep | Wide and deep | Flat (no true major groove) |
| Minor groove | Wide and shallow | Narrow and deep | Very narrow and deep |
| Backbone path | Smooth, compact | Smooth | Zigzag |

Values are approximate averages from fiber diffraction and crystallographic surveys and vary with sequence and conditions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
<title>A-DNA, B-DNA, and Z-DNA Schematic Comparison (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" fill="currentColor" stroke="none" font-size="15" font-family="sans-serif" font-weight="bold">A-DNA, B-DNA, and Z-DNA Schematic Comparison (svg_diagram)</text>
<g>
<path d="M 90 70 C 160 110, 20 150, 90 190 C 160 230, 20 270, 90 310" />
<path d="M 130 70 C 60 110, 200 150, 130 190 C 60 230, 200 270, 130 310" />
<path d="M 330 70 C 410 110, 250 150, 330 190 C 410 230, 250 270, 330 310" />
<path d="M 380 70 C 300 110, 460 150, 380 190 C 300 230, 460 270, 380 310" />
<path d="M 580 70 L 620 100 L 580 130 L 620 160 L 580 190 L 620 220 L 580 250 L 620 280 L 580 310" />
<path d="M 620 70 L 580 100 L 620 130 L 580 160 L 620 190 L 580 220 L 620 250 L 580 280 L 620 310" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="13" text-anchor="middle">
<text x="110" y="340" font-weight="bold">A-form</text>
<text x="110" y="356" font-size="11">right-handed, compact, ~11 bp/turn</text>
<text x="355" y="340" font-weight="bold">B-form</text>
<text x="355" y="356" font-size="11">right-handed, ~10.5 bp/turn</text>
<text x="600" y="340" font-weight="bold">Z-form</text>
<text x="600" y="356" font-size="11">left-handed, zigzag backbone</text>
<text x="360" y="54" font-size="11">Highly schematic: strand paths only, not to scale or atomic detail</text>
</g>
</svg>

#### B-DNA

B-DNA is the reference conformation observed in solution at physiological hydration (above roughly 92% relative humidity in fibers) and at moderate salt.

- Base pairs are nearly perpendicular to the helix axis and stack close to the axis center.
- The wide, deep major groove and narrow minor groove expose hydrogen-bond donors and acceptors for sequence-specific protein recognition.
- A **spine of hydration** (ordered water molecules bridging bases and phosphates) is found in the minor groove of A/T-rich tracts and contributes to stability.
- Sequence-dependent variation is substantial. Parameters such as propeller twist, roll, slide, and minor-groove width differ between base steps, giving B-DNA a sequence-dependent "shape" that proteins read (indirect readout).

#### A-DNA

A-DNA is favored by low water activity (about 75% relative humidity in fibers), certain organic solvents such as ethanol, and some sequences (for example, runs of purines such as GGGG).

- Base pairs are tilted and displaced from the helix axis, creating a hollow core when viewed down the axis.
- The shortened, compact helix has a deep, narrow major groove and a shallow, broad minor groove.
- RNA duplexes and RNA:DNA hybrids adopt A-like geometry because the 2′-hydroxyl favors C3′-endo pucker.
- A-form regions occur in DNA in protein complexes (e.g., some polymerase active sites and DNA-bound proteins) and in spores of *Bacillus* species, where small acid-soluble proteins bind and shift DNA toward an A-like state, offering protection from UV damage.

#### Z-DNA

Z-DNA was first observed in the crystal structure of the hexamer d(CGCGCG) by Rich and coworkers.

- The backbone follows a zigzag path, with the repeating unit being a dinucleotide rather than a single nucleotide.
- Guanines adopt the syn conformation with C3′-endo pucker, and cytosines remain anti with C2′-endo.
- The surface lacks a deep major groove, and the narrow minor groove is the principal one.
- Phosphate groups are closer together than in B-DNA, so high ionic strength (e.g., approximately 2–4 M NaCl, or lower concentrations of multivalent cations such as spermine or Mg²⁺) is needed in vitro to screen repulsion.

**Factors favoring Z-DNA formation**

- Alternating purine–pyrimidine sequences, most strongly (CG)ₙ, and also (CA/TG)ₙ.
- Cytosine C5-methylation (5mC), which stabilizes Z-form at lower salt.
- Negative supercoiling, which provides torsional energy to drive the B→Z transition.
- Binding by Z-DNA binding proteins (e.g., the Zα domain found in ADAR1, ZBP1, and some poxvirus proteins), which can stabilize Z-DNA and Z-RNA.

**Functional notes**

- [Inference] Z-DNA is thought to form transiently behind transcribing RNA polymerase, where negative supercoils accumulate. Evidence for its in vivo occurrence is supported by Z-DNA-specific antibodies and Zα-domain-based probes, but its extent and precise biological roles remain areas of active research.
- ADAR1 and ZBP1 contain Z-nucleic acid binding domains linked to innate immune sensing.

#### Rarer Helical Variants

| Form | Notes |
| --- | --- |
| C-DNA | Right-handed, ~9.3 bp/turn. Seen in fibers at low hydration with specific counterions (e.g., Li⁺) |
| D-DNA | Right-handed, ~8 bp/turn. Observed for alternating A/T-rich sequences lacking guanine in fibers |
| E-DNA | Related to D-DNA, ~7.5 bp/turn |
| P-DNA | Highly overtwisted structure reported for DNA under tension in single-molecule experiments (~2.6 bp/turn), with phosphate backbone on the interior |
| S-DNA | Overstretched DNA (~1.7 times B-DNA contour length) seen in stretching experiments, with structure still debated |
| H-DNA | Intramolecular triplex structure (see below) |
| Tension-induced melted or "bubble" states | Local strand separation under torsion or force |

### Conformational Transitions

#### B→A and B→Z

The B⇌A transition is driven mainly by changes in water activity and sugar pucker (C2′-endo ⇌ C3′-endo). It is cooperative and largely reversible. The B→Z transition involves flipping the base pairs by rotation about the glycosidic bond, which is energetically expensive. A **B–Z junction** forms at the boundary and extrudes base pairs, which accounts for a significant energetic cost, so Z-DNA formation is generally cooperative and sequence-restricted.

```mermaid
flowchart TD
    B["B-DNA: physiological, hydrated"] -->|"Dehydration, ethanol, GC-rich purine tracts"| A["A-DNA: C3'-endo, compact"]
    B -->|"Alternating purine-pyrimidine, high salt, 5mC, negative supercoiling"| Z["Z-DNA: left-handed, zigzag"]
    A -->|"Rehydration"| B
    Z -->|"Lower salt, relief of torsion"| B
    B -->|"Tension, torsional stress"| P["P-DNA and S-DNA: mechanically induced"]
    B -->|"Inverted repeats, negative supercoiling"| X["Cruciform"]
    B -->|"Homopurine-homopyrimidine mirror repeats, low pH"| H["H-DNA triplex"]
    B -->|"G-rich repeats plus K+ or Na+"| G["G-quadruplex"]
    B -->|"C-rich repeats, acidic pH"| I["i-motif"]
```

#### Thermodynamic Description of Supercoil-Driven Transitions

Negative supercoiling stores free energy that can be partially released by local transitions that unwind or alter the helix. The linking number relation is:

$$Lk = Tw + Wr$$

where $Lk$ is the linking number (an integer for a closed circular DNA), $Tw$ is the twist (turns of one strand about the other), and $Wr$ is the writhe (coiling of the helix axis). The superhelical density is:

$$\sigma = \frac{Lk - Lk_0}{Lk_0}$$

with $Lk_0 = N/h$, where $N$ is the number of base pairs and $h$ is the helical repeat (approximately 10.5 bp/turn for relaxed B-DNA). Native bacterial plasmids and chromosomes typically have $\sigma$ of about −0.05 to −0.07, and eukaryotic DNA also experiences negative torsion locally, which is partly constrained by nucleosomes. A local transition that reduces $Tw$ (such as strand separation, Z-DNA formation, or cruciform extrusion) relaxes negative supercoiling at the cost of a local structural change.

### Supercoiling and Topology

#### Topological Concepts

- **Relaxed DNA:** $\sigma = 0$, with $Lk = Lk_0$.
- **Negatively supercoiled:** underwound ($Lk < Lk_0$), favoring strand separation and promoting transcription and replication initiation.
- **Positively supercoiled:** overwound ($Lk > Lk_0$), generated ahead of advancing polymerases and helicases.
- **Plectonemic vs. toroidal:** plectonemic supercoils are interwound, and toroidal supercoils wrap around a core, as in nucleosomes.

#### Topoisomerases

| Type | Action | Energy requirement | Examples |
| --- | --- | --- | --- |
| Type IA | Transient single-strand break, passes a strand through the gap; changes Lk by 1 | No ATP | *E. coli* topoisomerase I and III, human TOP3 |
| Type IB | Single-strand nick, controlled rotation; changes Lk by multiple units | No ATP | Human TOP1 |
| Type IIA | Transient double-strand break, passes a second duplex through; changes Lk by 2 | ATP | Human TOP2α/β, bacterial gyrase and topoisomerase IV |

Bacterial DNA gyrase is unusual in introducing negative supercoils using ATP. Its inhibition by quinolones and coumarins underlies antibacterial therapy.

#### Practical Consequences

- Supercoiled plasmids migrate faster in agarose gels than their relaxed or nicked counterparts, which is why plasmid preparations show multiple bands (supercoiled, linear, open circular).
- Intercalators such as ethidium bromide unwind the helix, reducing twist and altering supercoiling in a dose-dependent way. Chloroquine gel electrophoresis exploits this to resolve topoisomers.
- Torsional stress modulates promoter melting, protein binding, and the formation of non-B structures.

### Non-Canonical and Alternative Structures

#### Bent and Curved DNA

- Runs of 4–6 adenines (A-tracts) phased with the helical repeat (about every 10–11 bp) produce macroscopic intrinsic curvature, due to propeller twist and sequence-dependent roll and slide.
- Proteins such as CAP/CRP, IHF, HMG-box proteins, and TBP bend DNA by tens of degrees, often through minor-groove intercalation of amino acid side chains.
- Nucleosome wrapping (about 147 bp around the histone octamer, roughly 1.65 left-handed superhelical turns) requires severe, sequence-modulated bending, so DNA flexibility influences nucleosome positioning.

Mechanical flexibility is often described by the persistence length, which for B-DNA is approximately 50 nm (about 150 bp) at moderate salt:

$$\langle \cos\theta \rangle = e^{-L/L_p}$$

where $L$ is the contour separation between two points and $L_p$ is the persistence length. This worm-like-chain description assumes uniform elasticity and is approximate for short fragments and sequence-dependent bending.

#### Hairpins and Cruciforms

Inverted repeats (palindromic sequences) can extrude as intrastrand structures:

- **Hairpin:** a single strand folds back, forming a stem and loop.
- **Cruciform:** both strands extrude hairpins from a palindrome in duplex DNA, forming a four-armed (cross-shaped) structure. Extrusion is driven by negative supercoiling and has a high kinetic barrier, so it is often slow even if thermodynamically favorable.
- Cruciforms are recognized and cleaved by structure-specific nucleases (e.g., resolvases), and palindromic repeats are linked to genome instability.

#### Triplex DNA (H-DNA)

Triple helices form at homopurine–homopyrimidine tracts, often with mirror repeat symmetry.

- A third strand binds in the major groove, forming **Hoogsteen** or reverse Hoogsteen hydrogen bonds with the purine strand of a Watson–Crick duplex.
- Common triplets are **T·A:T** and **C⁺·G:C**. The C⁺·G:C triplet requires cytosine N3 protonation, so pyrimidine-motif triplexes are stabilized at acidic pH.
- Purine-motif triplets (G·G:C, A·A:T) are less pH-dependent and need divalent cations.
- **H-DNA** is an intramolecular triplex formed by a mirror-repeat sequence, leaving a single-stranded region. Sites are enriched in some promoters and are implicated in mutagenesis.
- Triplex-forming oligonucleotides (TFOs) are used experimentally for sequence-targeted gene regulation and site-directed mutagenesis, and may be chemically modified for better binding at neutral pH.

#### G-Quadruplexes

G-quadruplexes (G4) form from guanine-rich sequences.

- **G-tetrad (G-quartet):** four guanines arranged in a planar cyclic array, held by eight Hoogsteen hydrogen bonds.
- Tetrads stack, and monovalent cations (K⁺ best, Na⁺ less so) sit between or within the tetrads, coordinated by the carbonyl oxygens.
- Typical consensus for intramolecular G4: $G_{\ge3}N_{1\text{–}7}G_{\ge3}N_{1\text{–}7}G_{\ge3}N_{1\text{–}7}G_{\ge3}$.
- Topologies include **parallel**, **antiparallel**, and **hybrid (3+1)**, depending on loop lengths, cation, and sequence.
- Human telomeres contain tandem repeats of $(\text{TTAGGG})_n$ with a single-stranded 3′ overhang that can fold into G4. Promoters of oncogenes (e.g., *MYC*, *KIT*) contain G4-forming motifs.
- Functions under investigation include telomere protection, transcription regulation, replication stalling, and genome instability. G4 helicases (e.g., BLM, WRN, FANCJ, PIF1) resolve these structures.
- Small-molecule G4 ligands (e.g., pyridostatin, BRACO-19) are studied as potential anticancer agents.

#### i-Motifs

The i-motif forms from cytosine-rich strands, often complementary to G4-forming sequences.

- Two parallel-stranded duplexes held by hemiprotonated C·C⁺ base pairs intercalate in an antiparallel orientation.
- Classically stabilized at mildly acidic pH (roughly pH 5–6.5), although some sequences are stable closer to neutral pH under crowding, negative supercoiling, or specific cations. [Inference] The extent to which i-motifs form in living cells under physiological conditions remains actively studied, and in-cell detection using specific antibody fragments has been reported.
- Telomeric C-rich repeats $(\text{CCCTAA})_n$ and some promoter sequences can form i-motifs.

#### Other Structures

| Structure | Description |
| --- | --- |
| Holliday junction | Four-way DNA junction, central to homologous recombination. Adopts stacked-X conformations depending on cations |
| Slipped-strand (S-DNA) structures | Repeat-containing sequences form loop-outs, associated with trinucleotide repeat expansion diseases |
| Parallel-stranded DNA | Both strands run 5′→3′ in the same direction, using reverse Watson–Crick or other pairing |
| Hoogsteen base-pair duplex | Purine rotates to syn, giving a narrower helix. Reported as a low-population transient state in canonical B-DNA and stabilized in some protein–DNA complexes |
| R-loop | RNA:DNA hybrid with displaced single-stranded DNA, formed during transcription |
| Base flipping | Single nucleotide rotated out of the helix, e.g., by DNA methyltransferases and glycosylases |
| Hemicatenane and catenane | Interlinked DNA molecules arising during replication or recombination |

### Factors Influencing DNA Conformation

| Factor | Effect |
| --- | --- |
| Water activity / humidity | Lower hydration favors A-form |
| Ionic strength and cation identity | High salt or multivalent cations screen phosphate repulsion and stabilize Z-DNA, G4 (K⁺), and compact forms |
| pH | Acidic pH favors cytosine protonation (i-motif, C⁺·G:C triplex) |
| Sequence | A-tracts (bending), alternating purine–pyrimidine (Z), G-runs (G4, A-form), palindromes (cruciform) |
| Supercoiling | Negative superhelicity drives strand separation, Z-DNA, cruciform, and H-DNA formation |
| Chemical modification | 5-methylcytosine (stabilizes Z-DNA), 8-oxoguanine, and bulky adducts alter local geometry |
| Protein binding | Induces bending, base flipping, kinks, and local A-like or other conformations |
| Small molecules | Intercalators, groove binders (e.g., Hoechst, DAPI, netropsin), and G4 ligands change or stabilize structures |
| Molecular crowding and solvent | Cosolutes such as polyethylene glycol favor compact or non-B structures |
| Temperature | Increases melting and conformational dynamics |
| Mechanical force | Stretching, twisting, and bending lead to S-DNA, P-DNA, and melting |

### Methods for Studying DNA Conformation

| Method | Information obtained | Notes |
| --- | --- | --- |
| Fiber X-ray diffraction | Helical parameters (A, B, C, D) | Historical approach that established B-DNA |
| Single-crystal X-ray crystallography | Atomic coordinates, hydration, ion binding | Crystal packing can bias conformation |
| NMR spectroscopy | Solution structure and dynamics, Hoogsteen exchange | Size-limited, informative for dynamics |
| Cryo-EM | DNA in large complexes (nucleosomes, polymerases) | Increasingly used for DNA-protein assemblies |
| Circular dichroism (CD) | Global fold: B (positive band ~275 nm, negative ~245 nm), A (positive band ~260 nm), Z (inverted spectrum with negative ~290 nm), G4 (parallel: positive ~260 nm; antiparallel: positive ~295 nm) | Quick, low-resolution |
| UV melting | Thermodynamic stability ($T_m$, ΔH, ΔS) | Requires two-state assumptions |
| Chemical and enzymatic probing | Single-strand regions and non-B structures (KMnO₄, DMS, S1 nuclease, P1 nuclease, potassium permanganate for unpaired thymines) | Maps extruded structures |
| Atomic force microscopy | Topology, contour, bending of single molecules | Surface effects possible |
| Single-molecule force and torque spectroscopy | Magnetic and optical tweezers: elasticity, supercoil-induced transitions | Reveals S- and P-DNA |
| Gel electrophoresis | Supercoiling, topoisomer distribution (chloroquine gels), bending (anomalous migration) | Accessible and routine |
| Molecular dynamics simulations | Sequence-dependent flexibility, ion and water dynamics | Accuracy depends on force field |
| Antibody and ligand probes, genome-wide mapping | Z-DNA, G4, i-motif, and R-loop localization in cells and chromatin | Detection specificity and signal interpretation vary |

### Quantitative Descriptors of Helix Geometry

Standard base-pair and base-pair-step parameters (the Cambridge/Tsukuba convention, as implemented in programs such as 3DNA, Curves+, and DSSR):

| Class | Parameters |
| --- | --- |
| Intra-base-pair | Shear, stretch, stagger, buckle, propeller, opening |
| Base-pair step | Shift, slide, rise, tilt, roll, twist |
| Helical (relative to axis) | X-displacement, Y-displacement, inclination, tip, helical rise, helical twist |
| Groove | Major and minor groove width and depth |

The helical twist angle relates to the helical repeat $h$ (bp per turn) by:

$$h = \frac{360^\circ}{\Omega}$$

where $\Omega$ is the mean twist per base-pair step in degrees. For example, $\Omega = 36^\circ$ gives $h = 10$ bp per turn, and $\Omega = 34.3^\circ$ gives $h \approx 10.5$ bp per turn.

The pitch of the helix (the length of one full turn along the axis) is:

$$\text{pitch} = h \times \text{rise}$$

For B-DNA with $h \approx 10.5$ and rise $\approx 3.4$ Å, the pitch is roughly 36 Å (3.6 nm).

### Worked Example: Helical Parameters and Supercoiling Calculations

**Example**

The script computes the helical repeat and pitch for different DNA forms, then calculates the linking number of a relaxed plasmid and the superhelical density of a plasmid with a given linking number.

```python
# Approximate average parameters for each helical form
FORMS = {
    "A-DNA": {"twist_deg": 32.7, "rise_A": 2.6},
    "B-DNA": {"twist_deg": 34.3, "rise_A": 3.4},
    "Z-DNA (per bp avg)": {"twist_deg": 30.0, "rise_A": 3.7},  # |twist|; left-handed
}

def helical_repeat(twist_deg: float) -> float:
    return 360.0 / twist_deg

for name, p in FORMS.items():
    h = helical_repeat(p["twist_deg"])
    pitch = h * p["rise_A"]
    print(f"{name}: bp/turn = {h:.1f}, pitch = {pitch:.1f} A")

# Supercoiling example: a 4,200 bp plasmid with helical repeat 10.5 bp/turn
N = 4200
h = 10.5
Lk0 = N / h
Lk_observed = 380  # example measured topoisomer
sigma = (Lk_observed - Lk0) / Lk0
delta_Lk = Lk_observed - Lk0

print(f"\nLk0 = {Lk0:.1f}")
print(f"Delta Lk = {delta_Lk:.1f}")
print(f"Superhelical density sigma = {sigma:.3f}")
```

**Output**

```plaintext
A-DNA: bp/turn = 11.0, pitch = 28.6 A
B-DNA: bp/turn = 10.5, pitch = 35.7 A
Z-DNA (per bp avg): bp/turn = 12.0, pitch = 44.4 A

Lk0 = 400.0
Delta Lk = -20.0
Superhelical density sigma = -0.050
```

The relaxed plasmid of 4,200 bp has a reference linking number of 400. A topoisomer with $Lk = 380$ is underwound by 20 turns, giving $\sigma = -0.050$, which is within the typical range for bacterial plasmids isolated from cells. The helical parameters are approximate averages, so calculated pitch values may differ slightly from those in specific structural surveys.

### Biological and Applied Significance

- **Transcription regulation:** promoter melting is facilitated by negative supercoiling. Z-DNA, G4, and cruciform structures near promoters can modulate transcription factor binding and polymerase processivity.
- **Replication and genome stability:** G4, hairpins, triplexes, and slipped structures can stall replication forks and are associated with fragile sites, repeat expansions (e.g., in Huntington's disease, fragile X syndrome, and Friedreich's ataxia), and chromosomal rearrangements.
- **Telomere biology:** G4 formation in telomeric overhangs affects telomerase access and shelterin function.
- **Chromatin:** nucleosome positioning depends on intrinsic DNA bendability and sequence-dependent shape.
- **Innate immunity:** Z-nucleic acid sensing by ZBP1 and ADAR1 is linked to antiviral responses and cell death pathways.
- **Therapeutics:** topoisomerase poisons (camptothecin, etoposide, fluoroquinolones), groove binders, intercalators, G4 ligands, and triplex-forming oligonucleotides exploit particular conformations.
- **Nanotechnology:** DNA origami and nanodevices use programmed duplex, junction, and G4 elements, with switchable i-motif and triplex components responding to pH.
- **Diagnostics:** CD spectroscopy, melting analysis, and structure-specific nucleases are used to monitor conformational states.

### Common Pitfalls

- Assuming B-DNA is the only relevant structure. Cellular DNA samples a spectrum of conformations, especially under torsional stress.
- Treating A-, B-, and Z-form parameters as fixed constants rather than averages with large sequence-dependent spread.
- Equating Z-DNA with "left-handed DNA" generally. The Z-form is a specific zigzag structure with a dinucleotide repeat and syn guanines.
- Assuming RNA duplexes adopt B-form. RNA:RNA and RNA:DNA duplexes are A-like because of the 2′-OH and C3′-endo preference.
- Confusing writhe and twist. Only their sum $Lk$ is topologically invariant for closed circular DNA without strand breaks.
- Assuming that structures formed in vitro under non-physiological conditions (high salt, low pH, no crowding) occur in cells with the same frequency.
- Ignoring crystal-packing and solvent artifacts when interpreting crystallographic structures.
- Mislabeling Hoogsteen and Watson–Crick pairing geometries, or forgetting that Hoogsteen pairs require purine syn rotation and narrow the helix.
- Interpreting CD spectra without a reference. Band positions and signs are diagnostic only in comparison with known standards under identical conditions.
- Reporting supercoiling in different units without conversion (e.g., ΔLk versus σ).

**Conclusion**

DNA conformations span local variations in sugar pucker and backbone torsion, global helical families (A, B, Z), and a broad range of non-canonical and topologically constrained structures such as supercoils, cruciforms, triplexes, G-quadruplexes, and i-motifs. Which structure forms depends on sequence, hydration, ions, torsional stress, modifications, and interacting proteins. These conformational states are not mere curiosities: they modulate transcription, replication, repair, chromatin architecture, innate immunity, and genome stability, and they are targets for therapeutics and building blocks for nanotechnology.

**Related Topics**

- DNA double helix: Watson–Crick geometry, groove architecture, and base stacking
- Phosphodiester backbone: torsion angles, charge, and hydrolytic stability
- Purines and pyrimidines: tautomers, Hoogsteen pairing, and base modifications
- DNA supercoiling and topoisomerases
- Chromatin and nucleosome structure: DNA bending and positioning
- G-quadruplexes, i-motifs, and telomere biology
- Triplex DNA and triplex-forming oligonucleotides
- Z-DNA, Z-RNA, ADAR1, and ZBP1 in innate immunity
- DNA melting, hybridization thermodynamics, and nearest-neighbor models
- Structural methods for nucleic acids: X-ray crystallography, NMR, cryo-EM, and CD spectroscopy