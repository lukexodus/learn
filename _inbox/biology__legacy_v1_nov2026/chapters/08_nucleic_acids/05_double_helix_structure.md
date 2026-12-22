## Double Helix Structure


### Overview

The **DNA double helix** is the three-dimensional structure in which two antiparallel polynucleotide strands wind around a common axis, held together by hydrogen bonds between complementary bases and stabilized by base stacking. Its elucidation (Watson and Crick, 1953, building on X-ray diffraction data from Rosalind Franklin and Maurice Wilkins, and on Chargaff's base-composition rules) explained how genetic information is stored in a sequence of bases and how it can be copied.

- **Strand**: a polynucleotide chain with a sugar-phosphate backbone and a sequence of bases, with a 5' end and a 3' end.
- **Antiparallel orientation**: the two strands run in opposite directions (5'→3' and 3'→5').
- **Complementarity**: A pairs with T (two hydrogen bonds) and G pairs with C (three hydrogen bonds), so each strand specifies the other.
- **Major and minor grooves**: two helical grooves of unequal width produced because the paired bases are not diametrically opposite on the helix.
- **Right-handed helix**: in B-DNA, the most common form in cells, the strands twist in a right-handed sense.

**Key Points**

- The double helix is stabilized by two classes of interaction: **hydrogen bonding** between bases (which provides specificity) and **base stacking** (van der Waals and hydrophobic effects, which provides most of the stability).
- The sugar-phosphate backbone lies on the outside and is negatively charged, and the bases lie in the interior, roughly perpendicular to the helix axis in B-DNA.
- DNA is polymorphic. A-, B-, and Z-forms differ in handedness, pitch, base-pair geometry, and groove dimensions, and local sequence strongly affects structure.
- Proteins read DNA sequence mainly through edges of base pairs exposed in the grooves (especially the major groove) and through sequence-dependent shape.
- The double helix is a dynamic structure. It bends, twists, breathes, and can be supercoiled, and it can be melted reversibly by heat.

### Discovery and Experimental Basis

| Evidence | Contribution |
| --- | --- |
| Chargaff's rules (late 1940s) | In double-stranded DNA, the amount of A equals T and G equals C (A + G = T + C), though the A+T to G+C ratio differs between species |
| X-ray fibre diffraction (Franklin, Gosling, Wilkins) | The "X" shaped pattern of Photo 51 indicated a helix, with a 3.4 Å meridional reflection (base spacing) and about 34 Å repeat (one helical turn) |
| Model building (Watson and Crick) | Antiparallel strands, bases inside, Watson-Crick base pairing consistent with the diffraction data |
| Later single-crystal structures (for example, the Dickerson dodecamer d(CGCGAATTCGCG)₂) | Atomic-resolution detail, sequence-dependent variation in B-DNA |
| NMR, cryo-EM, and modern crystallography | Solution structures, protein-DNA complexes, nucleosomes |

Chargaff's first rule follows directly from complementarity:

$$[A] = [T], \qquad [G] = [C], \qquad \frac{[A]+[G]}{[T]+[C]} = 1$$

### Components and Interactions

#### Backbone

Each strand has a repeating sugar-phosphate backbone in which successive 2'-deoxyribose units are connected by 3'→5' phosphodiester bonds. The phosphate groups are negatively charged at physiological pH, giving the helix a high linear charge density (about two negative charges per base pair). This charge is neutralized by cations (Na⁺, K⁺, Mg²⁺), polyamines (spermine, spermidine), and basic proteins (histones).

#### Watson-Crick Base Pairs

| Pair | Hydrogen bonds | Notes |
| --- | --- | --- |
| A:T | 2 (N6-H···O4 and N1···H-N3) | Weaker; A:T-rich regions melt more easily |
| G:C | 3 (O6···H-N4, N1-H···N3, N2-H···O2) | Stronger; G:C-rich regions are more stable |

Both canonical pairs have nearly identical overall geometry: the C1'···C1' distance is about 10.5 Å, so a purine:pyrimidine pair fits within a uniform helix width. Purine:purine pairs would be too wide, and pyrimidine:pyrimidine pairs too narrow.

#### Forces Stabilizing the Helix

| Force | Contribution |
| --- | --- |
| Base stacking (van der Waals, dispersion, and π-π and hydrophobic effects) | Dominant source of stability; roughly 3.4 Å between stacked bases; strongly sequence dependent |
| Hydrogen bonding | Provides specificity of pairing; contribution to total stability is smaller than stacking in water, where bases also hydrogen bond to solvent |
| Hydrophobic effect | Burial of the relatively nonpolar bases away from water |
| Electrostatics | Repulsion between phosphates (destabilizing) is screened by counterions; salt strongly stabilizes the helix |
| Ion and water interactions | Ordered water in the minor groove (the "spine of hydration"), bound Mg²⁺ and monovalent ions |

[Inference: the relative magnitudes of stacking and hydrogen-bond contributions depend on the model and measurement method, but stacking is widely considered the principal stabilizing interaction in aqueous solution.]

### Geometry of the Double Helix

#### Helical Parameters

A helix is defined by its axis, and each base pair has position and orientation relative to that axis. The standard parameters are:

| Parameter | Definition |
| --- | --- |
| Rise (per base pair) | Axial displacement between successive base pairs |
| Twist | Rotation about the helical axis between successive base pairs |
| Pitch | Axial length of one complete helical turn |
| Base pairs per turn | $360° / \text{twist}$ |
| Slide, shift, roll, tilt | Inter-base-pair parameters describing relative displacement and rotation |
| Propeller twist, buckle, opening, shear, stretch, stagger | Intra-base-pair parameters describing deviation from planarity |
| X-displacement (dx) and inclination | Offset of the base pair from the helix axis and tilt relative to the axis |

The relations among them are:

$$\text{Pitch} = \text{Rise} \times \frac{360°}{\text{Twist}}$$



$$\text{Base pairs per turn} = \frac{360°}{\text{Twist}}$$

For canonical B-DNA, the twist is about 34.3° per base pair, which gives about 10.5 base pairs per turn:

$$\frac{360°}{34.3°} \approx 10.5$$

and with a rise of 3.4 Å:

$$\text{Pitch} = 3.4\ \text{Å} \times 10.5 \approx 35.7\ \text{Å}$$

The "textbook" value is 10 base pairs and 34 Å per turn from early fibre diffraction, whereas solution measurements and crystal structures give about 10.4–10.5 (approximate, and the value is sequence- and condition-dependent).

#### Major and Minor Grooves

Because the glycosidic bonds of a base pair are not diametrically opposite (they are separated by roughly 120° on one side and 240° on the other), the two grooves differ in size.

| Feature | Major groove | Minor groove |
| --- | --- | --- |
| Width in B-DNA | About 11.7 Å | About 5.7 Å |
| Depth in B-DNA | About 8.5 Å | About 7.5 Å |
| Chemical information | Rich: distinct pattern of H-bond donors, acceptors, and methyl groups for each base pair | Less distinctive, but still differentiates A:T from G:C |
| Typical protein contacts | α-Helices of many transcription factors (for example, helix-turn-helix and zinc fingers) insert here | Minor-groove binders (TBP, HMG box proteins, many small-molecule drugs) |

**Major-groove edge patterns** (reading in the groove) provide four distinguishable arrangements for the four orientations of A:T and G:C pairs, so base pairs can be recognized without unwinding the helix:

| Base pair | Major-groove pattern (acceptor A, donor D, methyl M, hydrogen H) |
| --- | --- |
| A:T | A (N7 of A), D (N6-H of A), A (O4 of T), M (5-methyl of T) |
| T:A | M, A, D, A |
| G:C | A (N7 of G), A (O6 of G), D (N4-H of C), H (C5-H of C) |
| C:G | H, D, A, A |

The minor groove offers less chemical difference, but distinguishes A:T from G:C by the exocyclic amino group of guanine (N2-H) that projects into the minor groove.

#### Handedness and Antiparallel Polarity

Right-handedness means that, viewed along the helix axis, the strands rotate clockwise as they recede from the viewer. The strands are antiparallel, which orients the sugar-phosphate backbone so that the two strands are related by a **dyad axis** (twofold rotation) perpendicular to the helix axis, passing through each base pair.

### Helical Forms: A, B, and Z

| Property | A-DNA | B-DNA | Z-DNA |
| --- | --- | --- | --- |
| Handedness | Right | Right | Left |
| Conditions | Dehydrated (about 75% relative humidity), DNA:RNA hybrids, dsRNA | Hydrated, physiological | High salt or negative supercoiling, alternating purine-pyrimidine sequences, methylated C |
| Base pairs per turn | About 11 | About 10.5 | About 12 (6 dinucleotide repeats) |
| Rise per base pair | About 2.6 Å | About 3.4 Å | About 3.7 Å |
| Helix diameter | About 23 Å | About 20 Å | About 18 Å |
| Base-pair inclination | About 20° | About −2° to +2° | About −7° |
| Sugar pucker | C3'-endo | C2'-endo | C3'-endo (G, syn), C2'-endo (C, anti) |
| Glycosidic torsion | anti | anti | G syn, C anti |
| Major groove | Narrow and deep | Wide, moderately deep | Flat, nearly absent |
| Minor groove | Wide and shallow | Narrow and deep | Narrow and deep |
| Backbone appearance | Smooth | Smooth | Zigzag (hence "Z") |

(Values are approximate and vary with sequence and crystal conditions.)

- **A-form** is the typical conformation for double-stranded RNA and DNA:RNA hybrids because the 2'-OH of ribose favors C3'-endo pucker. Regions of DNA can transiently adopt A-like conformations, for example, when bound to some proteins.
- **B-form** is the dominant form in cells under physiological conditions.
- **Z-form** may occur transiently in sequences with alternating purines and pyrimidines (for example, (CG)ₙ) under negative supercoiling. Proteins such as ADAR1 (Zα domain) and ZBP1 bind Z-nucleic acids, and a biological function has been proposed in transcription and innate immune sensing [Inference: the physiological prevalence and roles of Z-DNA in vivo are still an area of active research].

#### Helical Form Interconversion

```mermaid
flowchart LR
    A["A-form: dehydrated, C3'-endo, 11 bp per turn"] <-->|"Hydration increases"| B["B-form: physiological, C2'-endo, 10.5 bp per turn"]
    B <-->|"High salt, negative supercoiling, alternating purine-pyrimidine"| Z["Z-form: left-handed, zigzag backbone, 12 bp per turn"]
```

#### Sequence-Dependent Structure

B-DNA is not a uniform rod. Local structure depends on the sequence of dinucleotide steps:

| Feature | Description |
| --- | --- |
| Propeller twist | Greater in A:T pairs; in poly(dA)·poly(dT) tracts it allows cross-strand bifurcated hydrogen bonds and contributes to a rigid, narrow minor groove |
| A-tracts | Runs of 4–6 adenines in phase with the helical repeat (about every 10–11 bp) produce macroscopic curvature, as seen in kinetoplast DNA |
| Pyrimidine-purine steps (for example, TA, CA, and TG) | Flexible, with high roll and slide, so they are often sites of bending and kinking |
| CpG steps | Common sites of cytosine methylation; methylation changes local flexibility and groove properties |
| GC-rich DNA | More rigid, higher melting temperature, tends toward A-like features |
| Minor-groove width | Narrows in A-tracts and is associated with enhanced negative electrostatic potential, which is used in protein readout ("shape readout") |

Proteins recognize DNA through both **base readout** (direct hydrogen bonds and van der Waals contacts with base edges) and **shape readout** (sequence-dependent geometry and electrostatics, such as minor-groove width), and both contribute to specificity.

### Thermodynamics and Stability

#### Melting (Denaturation)

Heating a DNA solution disrupts hydrogen bonds and stacking, which separates the strands. This is monitored by UV absorbance at 260 nm, which increases (**hyperchromic effect**) because the unstacked single-stranded bases absorb more than stacked bases.

The **melting temperature** ($T_m$) is the temperature at which half of the DNA is denatured (equivalent to the midpoint of the absorbance transition).

For a bimolecular duplex $\text{S}_1 + \text{S}_2 \rightleftharpoons \text{D}$:

$$K_a = \frac{[D]}{[S_1][S_2]}, \qquad \Delta G^{\circ} = -RT\ln K_a = \Delta H^{\circ} - T\Delta S^{\circ}$$

At the midpoint of melting, for non-self-complementary strands at equal total strand concentration $C_T$:

$$T_m = \frac{\Delta H^{\circ}}{\Delta S^{\circ} + R\ln(C_T/4)}$$

(for self-complementary strands, the term becomes $R\ln C_T$).

#### Factors Affecting $T_m$

| Factor | Effect on $T_m$ |
| --- | --- |
| G+C content | Higher GC content increases $T_m$ (three H-bonds and stronger stacking); the dependence is approximately linear for long DNA |
| Length | Longer duplexes have higher $T_m$ (for oligonucleotides especially) |
| Monovalent cation concentration | Higher [Na⁺] screens phosphate repulsion and raises $T_m$ |
| Divalent cations (Mg²⁺) | Strongly stabilize the duplex |
| pH | Extreme pH ionizes bases and lowers $T_m$ |
| Denaturants (formamide, urea, DMSO) | Lower $T_m$ |
| Mismatches | Lower $T_m$ |
| Strand concentration | Higher concentration raises $T_m$ for bimolecular duplexes |

For long DNA, an approximate empirical relation (valid in about 0.1–1 M Na⁺) is:

$$T_m \approx 81.5 + 16.6\log_{10}[\text{Na}^+] + 0.41(\%\text{GC}) - \frac{675}{L}$$

with $T_m$ in °C and $L$ the length in base pairs. [Inference: the numeric coefficients are empirical approximations and vary between published versions and conditions].

For short oligonucleotides (about 14 nt or less), a rough rule is the Wallace rule:

$$T_m \approx 2(A+T) + 4(G+C)\ \ ^\circ\text{C}$$

which is only a crude estimate; nearest-neighbor calculations are much more accurate.

#### Nearest-Neighbor Model

Duplex stability is not the sum of individual base-pair contributions but of **stacked dinucleotide steps**. The nearest-neighbor model estimates:

$$\Delta G^{\circ}_{37}(\text{duplex}) = \Delta G^{\circ}_{init} + \Delta G^{\circ}_{sym} + \sum_i \Delta G^{\circ}_{37}(i,i+1)$$

where each term corresponds to a dinucleotide step (for example, 5'-AA-3'/3'-TT-5'), plus corrections for helix initiation (including terminal AT penalties) and, for self-complementary duplexes, a symmetry correction. The unified parameters of SantaLucia (1998) are widely used. Approximate unified stacking free energies at 37 °C in 1 M NaCl are listed below:

| Stacking step (5'→3'/3'→5') | $\Delta G^{\circ}_{37}$ (kcal/mol, approximate) |
| --- | --- |
| AA/TT | −1.00 |
| AT/TA | −0.88 |
| TA/AT | −0.58 |
| CA/GT | −1.45 |
| GT/CA | −1.44 |
| CT/GA | −1.28 |
| GA/CT | −1.30 |
| CG/GC | −2.17 |
| GC/CG | −2.24 |
| GG/CC | −1.84 |

The values illustrate that G:C-containing steps are considerably more stabilizing, and that the TA step is among the weakest. Published tables should be consulted for exact values.

#### Example: Computing Duplex Stability and Tm

```python
import math

R = 1.987e-3  # kcal/(mol*K)

# Nearest-neighbor parameters (SantaLucia 1998 unified, approximate)
# dH in kcal/mol, dS in cal/(mol*K)
NN = {
    "AA": (-7.9, -22.2), "TT": (-7.9, -22.2),
    "AT": (-7.2, -20.4), "TA": (-7.2, -21.3),
    "CA": (-8.5, -22.7), "TG": (-8.5, -22.7),
    "GT": (-8.4, -22.4), "AC": (-8.4, -22.4),
    "CT": (-7.8, -21.0), "AG": (-7.8, -21.0),
    "GA": (-8.2, -22.2), "TC": (-8.2, -22.2),
    "CG": (-10.6, -27.2),
    "GC": (-9.8, -24.4),
    "GG": (-8.0, -19.9), "CC": (-8.0, -19.9),
}
INIT_GC = (0.1, -2.8)
INIT_AT = (2.3, 4.1)

def tm_nearest_neighbor(seq, strand_conc_M=1e-6, self_comp=False):
    seq = seq.upper()
    dH = dS = 0.0
    for i in range(len(seq) - 1):
        h, s = NN[seq[i:i + 2]]
        dH += h
        dS += s
    # Terminal initiation corrections
    for end in (seq[0], seq[-1]):
        h, s = INIT_GC if end in "GC" else INIT_AT
        dH += h
        dS += s
    if self_comp:
        dS += -1.4  # symmetry correction
    x = 1 if self_comp else 4
    tm_K = (dH * 1000.0) / (dS + 1.987 * math.log(strand_conc_M / x))
    return tm_K - 273.15, dH, dS

seq = "CGTTGACCGATTC"
tm, dH, dS = tm_nearest_neighbor(seq)
print(f"Sequence: {seq}")
print(f"dH = {dH:.1f} kcal/mol, dS = {dS:.1f} cal/(mol*K)")
print(f"Estimated Tm = {tm:.1f} C at 1 uM strands (1 M Na+ parameters, no salt correction)")
```

The result is an estimate for 1 M NaCl. Real experiments in lower salt require a salt correction (for example, SantaLucia's logarithmic correction), and different parameter sets and tools (Primer3, Biopython `Bio.SeqUtils.MeltingTemp`, OligoCalc) can yield values differing by several degrees.

### Supercoiling and Topology

#### Linking Number

In closed circular DNA (or DNA with constrained ends), the strands are topologically linked. The **linking number** $Lk$ is the number of times one strand crosses the other and is an integer invariant unless a strand is broken:

$$Lk = Tw + Wr$$

where **twist** $Tw$ is the number of helical turns of the two strands about the axis and **writhe** $Wr$ is the number of times the double-helical axis crosses itself in space.

For a relaxed circular DNA of $N$ base pairs with helical repeat $h$ (about 10.5 bp/turn):

$$Lk_0 = \frac{N}{h}$$

The **superhelical density** is:

$$\sigma = \frac{\Delta Lk}{Lk_0} = \frac{Lk - Lk_0}{Lk_0}$$

Most cellular DNA is **negatively supercoiled** ($\sigma \approx -0.05$ to $-0.06$ in bacteria, approximate), which stores free energy that facilitates strand separation for replication and transcription, and promotes formation of non-B structures. For example, a 4,200 bp plasmid with $Lk_0 = 4200/10.5 = 400$ and $\sigma = -0.06$ has $\Delta Lk = -24$.

**Topoisomerases** change $Lk$: type I enzymes cut one strand (changing $Lk$ by steps of one), and type II enzymes cut both strands (steps of two). Bacterial DNA gyrase uses ATP to introduce negative supercoils. Eukaryotic topoisomerases I and II relax supercoils, and several are targets of drugs (camptothecins and etoposide in cancer, fluoroquinolones for bacterial gyrase).

```mermaid
flowchart TD
    A["Relaxed closed circular DNA: Lk = Lk0"] --> B["Gyrase or strand-passage lowers Lk"]
    B --> C["Negative supercoiling: Lk less than Lk0"]
    C --> D{"Constraint partitions into twist and writhe"}
    D --> E["Writhe: plectonemic or toroidal supercoils"]
    D --> F["Reduced twist: local unwinding, strand opening, Z-DNA or cruciform formation"]
    E --> G["Compaction of the chromosome"]
    F --> H["Facilitates replication, transcription, recombination"]
```

#### Chromatin Packaging

In eukaryotes, about 147 bp of DNA wraps in about 1.65 left-handed superhelical turns around a histone octamer (two copies each of H2A, H2B, H3, and H4) to form the **nucleosome core particle**, with H1 binding linker DNA. Wrapping bends the double helix strongly (the DNA pitch is slightly distorted to about 10.2 bp per turn on the surface). Higher-order chromatin folding compacts DNA further, although the exact structure of the 30 nm fibre in vivo remains debated [Inference: current evidence favors heterogeneous, irregular chromatin organization rather than a uniform regular fibre].

### DNA Dynamics and Flexibility

- **Base-pair breathing**: transient opening of base pairs on the nanosecond to millisecond timescale, accessible by imino-proton exchange in NMR. A:T pairs open more easily than G:C pairs.
- **Bending**: B-DNA behaves as a semi-flexible polymer with a **persistence length** of about 50 nm (about 150 bp) in physiological salt. DNA shorter than this behaves as a stiff rod, whereas longer DNA coils.

The worm-like chain model gives the mean-squared end-to-end distance:

$$\langle R^2 \rangle = 2PL\left[1 - \frac{P}{L}\left(1 - e^{-L/P}\right)\right]$$

where $P$ is the persistence length and $L$ is the contour length.

- **Twist stiffness**: torsional persistence length is about 70 nm (approximate), a value relevant to supercoiling energetics.
- **Overstretching**: under about 65 pN of tension, B-DNA undergoes a cooperative transition to a longer form (S-DNA, or strand-melted DNA depending on conditions and ends), observed in single-molecule force spectroscopy.
- **Alternative base pairing**: Hoogsteen pairs (purine in syn conformation) appear transiently in B-DNA and are more frequent in distorted DNA or when bound to certain proteins and drugs.

### Non-B DNA Structures

| Structure | Description | Sequence context |
| --- | --- | --- |
| Cruciform | Hairpins on each strand arising from inverted repeats | Palindromic sequences, favored by negative supercoiling |
| H-DNA (triplex) | Third strand binds in the major groove via Hoogsteen or reverse Hoogsteen bonds | Homopurine-homopyrimidine mirror repeats |
| G-quadruplex | Four-stranded structure of stacked G-quartets stabilized by monovalent cations (K⁺) | G-rich sequences, telomeres, promoters |
| i-Motif | C-rich four-stranded structure with hemiprotonated C:C⁺ pairs | C-rich strand, mildly acidic conditions |
| Slipped-strand structures and hairpins | Misaligned repeats | Trinucleotide repeat expansions (CAG, CGG) |
| Left-handed Z-DNA | As described above | Alternating purine-pyrimidine |
| R-loop | RNA-DNA hybrid with a displaced single strand | Transcribed regions |

These structures can impact replication, transcription, and genome stability, and some are therapeutic or diagnostic targets. The prevalence of each in living cells is an active research topic.

### Protein-DNA Recognition

| Mode | Features | Examples |
| --- | --- | --- |
| Major-groove α-helix insertion | Direct base contacts by side chains | Helix-turn-helix (λ repressor), zinc fingers (Zif268), homeodomains |
| β-Sheet (ribbon-helix-helix) in the major groove | Antiparallel β-strands inserted into the groove | MetJ and Arc repressors |
| Leucine zipper and bHLH | Dimeric coiled coil, basic region in the major groove | GCN4, Myc/Max |
| Minor-groove binding | Widens the minor groove, bends DNA | TBP (TATA-box binding protein), HMG-box proteins, IHF |
| Intercalation or kinking | Insertion of residues between base pairs | Some repair enzymes and DNA glycosylases |
| Non-specific backbone binding | Contacts the phosphates | Histones, many nucleases |

Recognition involves **indirect readout** (sequence-dependent DNA shape and flexibility) as well as direct readout. DNA is often bent or deformed on binding (for example, TBP bends DNA by about 80°).

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-labelledby="dh-title">
<title id="dh-title">DNA Double Helix Schematic (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DNA Double Helix Schematic (svg_diagram)</text>
<path d="M110 60 C 230 100, 230 140, 110 180 S -10 260, 110 300" fill="none" stroke="#2563eb" stroke-width="5" stroke-linecap="round" />
<path d="M230 60 C 110 100, 110 140, 230 180 S 350 260, 230 300" fill="none" stroke="#dc2626" stroke-width="5" stroke-linecap="round" />
<line x1="150" y1="88" x2="190" y2="88" stroke="#6b7280" stroke-width="3" />
<line x1="140" y1="110" x2="200" y2="110" stroke="#6b7280" stroke-width="3" />
<line x1="150" y1="132" x2="190" y2="132" stroke="#6b7280" stroke-width="3" />
<line x1="130" y1="165" x2="210" y2="165" stroke="#6b7280" stroke-width="3" />
<line x1="150" y1="200" x2="190" y2="200" stroke="#6b7280" stroke-width="3" />
<line x1="140" y1="228" x2="200" y2="228" stroke="#6b7280" stroke-width="3" />
<line x1="150" y1="256" x2="190" y2="256" stroke="#6b7280" stroke-width="3" />
<text x="170" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Antiparallel strands, bases inside</text>
<text x="60" y="58" font-family="Arial, sans-serif" font-size="11" fill="#2563eb">5'</text>
<text x="85" y="312" font-family="Arial, sans-serif" font-size="11" fill="#2563eb">3'</text>
<text x="240" y="58" font-family="Arial, sans-serif" font-size="11" fill="#dc2626">3'</text>
<text x="240" y="312" font-family="Arial, sans-serif" font-size="11" fill="#dc2626">5'</text>
<rect x="420" y="60" width="320" height="130" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="580" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Base pairs</text>
<rect x="440" y="100" width="40" height="26" rx="4" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<text x="460" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<line x1="480" y1="108" x2="520" y2="108" stroke="#374151" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="480" y1="118" x2="520" y2="118" stroke="#374151" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="520" y="100" width="40" height="26" rx="4" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="540" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T</text>
<text x="650" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2 H-bonds</text>
<rect x="440" y="145" width="40" height="26" rx="4" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="460" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">G</text>
<line x1="480" y1="152" x2="520" y2="152" stroke="#374151" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="480" y1="158" x2="520" y2="158" stroke="#374151" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="480" y1="164" x2="520" y2="164" stroke="#374151" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="520" y="145" width="40" height="26" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="1.5" />
<text x="540" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">C</text>
<text x="650" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3 H-bonds</text>
<rect x="420" y="210" width="320" height="130" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="580" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B-DNA dimensions (approximate)</text>
<text x="440" y="256" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rise per base pair: 3.4 Å</text>
<text x="440" y="274" font-family="Arial, sans-serif" font-size="11" fill="#111111">Base pairs per turn: about 10.5</text>
<text x="440" y="292" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pitch: about 36 Å</text>
<text x="440" y="310" font-family="Arial, sans-serif" font-size="11" fill="#111111">Diameter: about 20 Å</text>
<text x="440" y="328" font-family="Arial, sans-serif" font-size="11" fill="#111111">Major groove wider than minor groove</text>

<text x="380" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Schematic only; not to scale</text>

</svg>

### Practical Examples

#### Example: Calculating Helix Geometry and Contour Length

```python
def helix_summary(n_bp, rise_A=3.4, twist_deg=34.3):
    turns = n_bp * twist_deg / 360.0
    length_nm = n_bp * rise_A / 10.0
    pitch_A = rise_A * 360.0 / twist_deg
    return turns, length_nm, pitch_A

# Example: pUC-type plasmid of 2,686 bp
n = 2686
turns, length_nm, pitch = helix_summary(n)
print(f"{n} bp -> {turns:.0f} helical turns, contour length {length_nm:.0f} nm")
print(f"Pitch = {pitch:.1f} A")

# Linking number of the relaxed plasmid and a supercoiled state at sigma = -0.06
Lk0 = n / 10.5
sigma = -0.06
dLk = sigma * Lk0
print(f"Lk0 = {Lk0:.1f}, delta Lk at sigma = -0.06 is {dLk:.1f}")

# Human haploid genome, roughly 3.1e9 bp
genome_bp = 3.1e9
print(f"Haploid human genome contour length ~ {genome_bp * 3.4e-10:.2f} m")
```

**Output** (approximate)



```
2686 bp -> 256 helical turns, contour length 913 nm
Pitch = 35.7 A
Lk0 = 255.8, delta Lk at sigma = -0.06 is -15.3
Haploid human genome contour length ~ 1.05 m
```

The helical repeat of 10.5 bp per turn is used for illustration. Real values depend on sequence and conditions, and the linking number of a circular DNA must be an integer, so experimental topoisomer distributions are discrete.

#### Example: Checking Chargaff's Rules and GC Content

```python
from collections import Counter

def analyze_duplex(strand1: str):
    comp = {"A": "T", "T": "A", "G": "C", "C": "G"}
    strand2 = "".join(comp[b] for b in reversed(strand1.upper()))  # reverse complement
    both = strand1.upper() + strand2
    counts = Counter(both)
    gc = (counts["G"] + counts["C"]) / len(both) * 100
    return strand2, counts, gc

s1 = "ATGCGCTTAGGCTA"
s2, counts, gc = analyze_duplex(s1)
print("Strand 1 (5'->3'):", s1)
print("Strand 2 (5'->3'):", s2)
print("Counts:", dict(counts))
print(f"A={counts['A']} T={counts['T']} | G={counts['G']} C={counts['C']} | GC content = {gc:.1f}%")
```

**Output**



```
Strand 1 (5'->3'): ATGCGCTTAGGCTA
Strand 2 (5'->3'): TAGCCTAAGCGCAT
Counts: {'A': 8, 'T': 8, 'G': 6, 'C': 6}
A=8 T=8 | G=6 | C=6 | GC content = 42.9%
```

Across the full duplex, A equals T and G equals C by construction. This holds for each duplex segment but not necessarily for each single strand (Chargaff's second rule describes approximate equality even within single strands of long genomic DNA).

#### Example: Estimating the Number of Helical Turns per Nucleosome

A 147 bp nucleosomal DNA segment at about 10.2 bp per turn (when wrapped) makes about 14.4 helical turns, but about 1.65 superhelical turns around the histone octamer. The number of turns depends on whether twist (helical) or writhe (superhelical) is counted.

$$\frac{147\ \text{bp}}{10.2\ \text{bp/turn}} \approx 14.4\ \text{helical turns}$$

### Experimental Methods for Studying the Double Helix

| Method | Information provided |
| --- | --- |
| X-ray fibre diffraction | Helical parameters from oriented fibres (historic basis for A- and B-DNA models) |
| X-ray crystallography | Atomic structures of oligonucleotides and protein-DNA complexes |
| NMR spectroscopy | Solution structures, base-pair opening kinetics (imino-proton exchange), dynamics |
| Cryo-EM | Large complexes (nucleosomes, polymerases, chromatin remodelers) |
| UV melting and DSC | $T_m$, $\Delta H$, $\Delta S$, $\Delta G$ of duplex formation |
| Circular dichroism | Helix form (B-DNA: positive about 275 nm and negative about 245 nm; A-DNA and Z-DNA have distinctive differences) |
| Chemical and enzymatic probing (DMS, KMnO₄, DNase I, hydroxyl radical footprinting, permanganate) | Accessibility, unpaired bases, protein footprints |
| Atomic force microscopy and electron microscopy | Contour length, bending, supercoiling |
| Single-molecule methods (optical and magnetic tweezers, smFRET) | Stretching, torsion, unwinding, protein-induced bending |
| Gel electrophoresis (including agarose with chloroquine, and gel retardation assays) | Topoisomers, bending, protein binding |
| Molecular dynamics simulations | Dynamics, sequence-dependent flexibility, ion distributions (force fields such as OL15 and bsc1 for DNA) |
| Hi-C, ATAC-seq, and DNase-seq | Genome-scale chromatin architecture and accessibility |

### Biological Significance

| Function | Contribution of the double-helix structure |
| --- | --- |
| Information storage | Sequence stored in the order of bases, protected inside the helix |
| Replication | Complementarity allows each strand to template its partner; semiconservative replication was demonstrated by the Meselson-Stahl experiment |
| Repair | Two copies of information allow excision and resynthesis of damaged strands using the undamaged strand as template |
| Transcription | Local melting of the helix by RNA polymerase to form a transcription bubble (about 12–14 nt) exposes the template strand |
| Regulation | Sequence-specific grooves and DNA shape recognized by transcription factors; supercoiling and chromatin state influence accessibility |
| Packaging | Polyanionic backbone, flexibility, and supercoiling allow compaction into nucleosomes and chromosomes |
| Recombination | Strand exchange between homologous duplexes using base-pairing with a complementary strand |
| Evolution and variation | Mutations such as deaminations and tautomer-related mispairs are corrected by proofreading and repair |

### Disease and Technology Connections

- **Mutagens and intercalators**: ethidium bromide and doxorubicin intercalate between base pairs and lengthen and unwind the helix. Alkylating agents (for example, cisplatin forms intrastrand cross-links) distort the helix and block replication.
- **Minor-groove binders**: distamycin, netropsin, and Hoechst dyes bind the AT-rich minor groove.
- **Triplet-repeat expansion disorders**: hairpin and slipped-strand structures underlie diseases such as Huntington's disease and fragile X syndrome.
- **Topoisomerase poisons**: camptothecin (type I) and etoposide (type II) are anticancer drugs; fluoroquinolones target bacterial gyrase.
- **Hybridization technologies**: PCR, microarrays, FISH, Southern and Northern blots, CRISPR guide RNA targeting, and antisense oligonucleotides rely on duplex formation and predictable thermodynamics.
- **DNA nanotechnology**: DNA origami uses programmed duplex formation, helix geometry (about 10.5 bp per turn), and crossovers to build nanoscale structures.
- **DNA data storage**: sequence-encoded information in synthetic DNA relies on the duplex's stability and copying properties.

### Pitfalls and Misconceptions

- **"10 base pairs per turn" is a convenience.** The value in solution is about 10.4–10.5 and varies with sequence, ionic conditions, and protein binding.
- **Hydrogen bonds are not the main source of stability.** Base stacking contributes most of the free energy of duplex formation. Hydrogen bonds ensure specificity.
- **The helix is not a rigid, uniform rod.** Sequence-dependent shape, breathing, bending, and transient non-canonical pairs (Hoogsteen) occur even in standard B-DNA.
- **B-DNA is not the only biologically relevant form.** A-form (RNA duplexes, hybrids), Z-form, G-quadruplexes, and others occur or have been proposed in cells.
- **Major and minor groove roles are not exclusive.** Proteins read sequence in both grooves, and minor-groove readout is important for shape recognition.
- **"Antiparallel" refers to chemical polarity.** The strands run in opposite 5'→3' directions, but both are right-handed in B-DNA and related by a dyad, not mirror images.
- **A and T ratio in each single strand is not guaranteed.** Chargaff's first rule applies to duplex DNA (and the second rule is approximate for long single-stranded regions of genomes).
- **Tm is not an intrinsic constant.** It depends on salt, strand concentration, length, sequence, and denaturants, and should be reported with conditions.
- **Supercoiling is not just "twisting more."** Linking number is conserved, so changes are partitioned between twist and writhe.
- **Z-DNA propensity does not guarantee in vivo formation.** It depends on supercoiling, protein binding, and chromatin context.

### Review Questions

1. List the evidence that supported the Watson-Crick model, and explain how Chargaff's rules follow from complementarity.
2. Why are the strands antiparallel, and what constraints from base-pair geometry lead to uniform helix width?
3. Compare A-, B-, and Z-DNA in terms of handedness, base pairs per turn, groove dimensions, sugar pucker, and glycosidic conformation.
4. Why is the major groove more informative than the minor groove for sequence-specific protein recognition?
5. Explain why base stacking, rather than hydrogen bonding, is regarded as the main source of duplex stability.
6. A 100 bp duplex with 60% GC content is compared with one of the same length with 40% GC content. Which has the higher $T_m$, and why?
7. Define linking number, twist, and writhe. How can a plasmid with $\Delta Lk = -20$ relieve torsional strain?
8. Describe how a nearest-neighbor model estimates the free energy of duplex formation and why it is preferred over simply counting base pairs.
9. What is the persistence length of DNA, and what does it imply for the behavior of a 50 bp fragment versus a 5,000 bp fragment?
10. Name three non-B-DNA structures, the sequence features that promote them, and a possible biological consequence of each.

**Conclusion**

The DNA double helix is a pair of antiparallel, complementary polynucleotide strands wound into a right-handed helix, with bases stacked and paired in the interior and a negatively charged sugar-phosphate backbone exposed to solvent. Specific Watson-Crick pairing provides the chemical basis for replication and information storage, while stacking and the hydrophobic effect supply most of the stability. The structure is polymorphic and dynamic: A-, B-, and Z-forms, sequence-dependent bending and flexibility, supercoiling governed by the linking number, and alternative structures such as cruciforms, triplexes, and quadruplexes extend its functional repertoire. Grooves of different widths and chemical signatures enable protein recognition by both base and shape readout, and the thermodynamics of duplex formation underlie many laboratory techniques and therapeutic approaches.

**Related Topics**

- Nucleotide structure and the phosphodiester backbone
- RNA structure and A-form helices
- DNA supercoiling and topoisomerases
- Chromatin, nucleosomes, and higher-order genome organization
- DNA replication, repair, and recombination
- Nucleic acid thermodynamics and hybridization
- Non-B DNA structures: G-quadruplexes, i-motifs, triplexes, and Z-DNA
- Protein-DNA recognition and transcription factor binding
- DNA damage, intercalators, and DNA-binding drugs
- DNA nanotechnology and synthetic biology
- Single-molecule biophysics of DNA
- Epigenetic modification of DNA (5-methylcytosine and 5-hydroxymethylcytosine)