## Translation Elongation


Translation elongation is the repetitive phase of protein synthesis in which the ribosome extends a growing polypeptide one amino acid at a time, reading messenger RNA (mRNA) codon by codon. A transfer RNA (tRNA) is an adaptor RNA of about 76 nucleotides that carries an amino acid on its 3′ CCA end and pairs its anticodon with an mRNA codon. The ribosome is built from a small subunit (SSU, which decodes the mRNA) and a large subunit (LSU, which houses the peptidyl transferase center, or PTC, where peptide bonds form). Each elongation cycle adds one residue and consists of three core steps: **aminoacyl-tRNA selection (decoding)**, **peptide bond formation**, and **translocation**. The cycle is driven by two GTPase elongation factors (EF-Tu and EF-G in bacteria; eEF1A and eEF2 in eukaryotes), and it must be both fast and accurate: bacterial ribosomes add roughly 15–20 amino acids per second in vivo, and eukaryotic ribosomes roughly 3–6 per second (rates vary with organism, temperature, and codon).

**Key Points**

- Each cycle uses **two GTP molecules** for factor activity (one for EF-Tu/eEF1A delivery, one for EF-G/eEF2 translocation), plus the ATP equivalents spent earlier to charge the tRNA (two high-energy phosphate bonds), for about four high-energy bonds per peptide bond.
- **Decoding** relies on codon–anticodon geometry sensed by 16S/18S rRNA nucleotides A1492, A1493, and G530 (*E. coli* numbering), followed by two selection checkpoints (**initial selection** and **proofreading**) separated by GTP hydrolysis.
- **Peptide bond formation** occurs in the RNA-based PTC and is catalyzed largely by substrate positioning and a proton shuttle that involves the 2′-OH of the P-site tRNA A76.
- **Translocation** moves the tRNA–mRNA pair by exactly one codon (three nucleotides), requires **subunit rotation** and **head swivel**, and is catalyzed by EF-G·GTP (eEF2·GTP in eukaryotes).
- The tRNA moves through three sites: **A (aminoacyl)**, **P (peptidyl)**, and **E (exit)**, passing through **hybrid states** (A/P and P/E).
- Overall mistranslation frequency is about $10^{-3}$ to $10^{-4}$ per codon, which is far better than codon–anticodon pairing free energy alone would allow.
- Elongation speed and fidelity are modulated by codon usage, tRNA abundance, mRNA structure, nascent peptide sequences, and regulatory factors (EF-P, eIF5A, eEF2 kinase, and others).

### Overview of the Elongation Cycle

At the start of each cycle, the ribosome has a peptidyl-tRNA in the P site, an empty A site, and (after the first cycle) possibly a deacylated tRNA still in the E site. The sequence of events is:

1. **Delivery.** A ternary complex of EF-Tu·GTP·aminoacyl-tRNA (eEF1A·GTP·aa-tRNA in eukaryotes) binds the A site.
2. **Decoding and selection.** Cognate codon–anticodon pairing triggers GTP hydrolysis by EF-Tu, and the aminoacyl-tRNA is accommodated into the A site after EF-Tu·GDP leaves.
3. **Peptide bond formation.** The nascent chain is transferred from the P-site tRNA to the amino group of the A-site aminoacyl-tRNA.
4. **Translocation.** EF-G·GTP binds, GTP is hydrolyzed, and the mRNA and the two tRNAs move one codon, which brings the deacylated tRNA to the E site and the new peptidyl-tRNA to the P site.
5. **Release and repeat.** The E-site tRNA dissociates, EF-G·GDP leaves, and the A site is open for the next ternary complex.

```mermaid
flowchart TD
    A["Start: peptidyl-tRNA in P site, A site empty"] --> B["EF-Tu·GTP·aa-tRNA binds A site (A/T state)"]
    B --> C{"Codon-anticodon match?"}
    C -- "Near-cognate or non-cognate" --> D["Ternary complex dissociates (initial selection)"]
    D --> B
    C -- "Cognate" --> E["Domain closure; GTP hydrolysis by EF-Tu"]
    E --> F["EF-Tu·GDP released; aa-tRNA swings into PTC (accommodation)"]
    F --> G{"Proofreading: correct pairing retained?"}
    G -- "No" --> H["aa-tRNA rejected"]
    H --> B
    G -- "Yes" --> I["Peptide bond formation in PTC"]
    I --> J["Rotated state; hybrid A/P and P/E tRNAs"]
    J --> K["EF-G·GTP binds; GTP hydrolysis"]
    K --> L["Head swivel and translocation by one codon"]
    L --> M["E-site tRNA released; EF-G·GDP released"]
    M --> A
```

**Cycle time arithmetic.** If a ribosome adds $n$ residues per second, one cycle lasts:

$$\tau_{\text{cycle}} = \frac{1}{n}$$

At 20 residues per second, $\tau_{\text{cycle}} = 50\ \text{ms}$, and each of the three steps therefore takes on the order of milliseconds to tens of milliseconds. In vitro measurements show that individual steps are faster or slower depending on conditions, so these values are representative only.

### Elongation Factors

| Function | Bacteria | Eukaryotes (cytosol) | Archaea | Notes |
| --- | --- | --- | --- | --- |
| Aminoacyl-tRNA delivery (GTPase) | EF-Tu (about 43 kDa) | eEF1A | aEF1A | Binds aa-tRNA·GTP and protects the labile ester bond |
| Guanine nucleotide exchange | EF-Ts | eEF1B complex (eEF1Bα, eEF1Bβ/δ, eEF1Bγ) | aEF1B | Recharges EF-Tu·GDP to EF-Tu·GTP |
| Translocation (GTPase) | EF-G (about 77 kDa) | eEF2 | aEF2 | Catalyzes movement of tRNA and mRNA |
| Stalling relief at polyproline and other motifs | EF-P | eIF5A | aIF5A | Binds near the E site and stabilizes the P-site tRNA |
| Back-translocation and ribosome protection | LepA (EF4) | Not well defined | Not well defined | Function in vivo is still debated |
| Accessory elongation factor for fungi | Not applicable | eEF3 | Not applicable | ATPase that helps release E-site tRNA in yeast |

The elongation factors EF-Tu and EF-G are among the most abundant proteins in a bacterial cell. EF-Tu is present at a molar level comparable to the total aminoacyl-tRNA pool (roughly 5–10 µM in fast-growing *E. coli*), which allows nearly all aminoacyl-tRNA to circulate as ternary complex.

#### EF-Tu Structure and Cycle

EF-Tu has three domains: domain 1 (the G domain, which binds GTP/GDP and carries the switch regions), and domains 2 and 3 (β-barrels that bind the acceptor stem and the T-stem of tRNA). In its GTP-bound state, EF-Tu has high affinity for aminoacyl-tRNA. After GTP hydrolysis, the GDP-bound form undergoes a large conformational change that releases the tRNA and the ribosome. EF-Ts catalyzes exchange of GDP for GTP.

The binding of EF-Tu to the aa-tRNA contributes a thermodynamic compensation: EF-Tu binds each amino acid side chain and each tRNA body with different strength, such that the combined affinity of all cognate pairs is similar. This "uniform affinity" ensures that no aa-tRNA is delivered preferentially because of amino acid identity alone (the effect has been examined in detail for numerous pairs, though the picture varies by species).

### Step 1: Aminoacyl-tRNA Selection and Decoding

#### Ternary Complex Binding and the A/T State

The ternary complex first binds the ribosome via interactions with the L7/L12 stalk (bacteria) and the A site. The tRNA is initially held in a bent **A/T** state: its anticodon is in the 30S A site, while its acceptor end is still bound to EF-Tu away from the PTC.

#### Codon Recognition

When the codon–anticodon helix is formed, the decoding center nucleotides detect the minor-groove geometry of the first two base pairs of the helix:

- **A1492 and A1493** flip out of helix 44 (h44) and form A-minor interactions with the codon–anticodon minor groove.
- **G530** changes from a syn to an anti conformation and contacts the codon–anticodon duplex.
- The third position is read less strictly, which accounts for wobble pairing.

These contacts occur efficiently only when the first two positions form Watson–Crick pairs. They induce **domain closure** of the 30S subunit (the shoulder and head move toward the body), which is transmitted to the ternary complex and activates GTP hydrolysis by EF-Tu through contacts with the **sarcin–ricin loop (SRL)** of the 23S rRNA.

#### GTP Hydrolysis, Accommodation, and Proofreading

Following GTP hydrolysis and phosphate release, EF-Tu changes conformation and dissociates. The aminoacyl-tRNA then moves from the A/T state into the **A/A state** in the PTC (accommodation). The scheme has two discrimination checkpoints:

1. **Initial selection**, before GTP hydrolysis. Near-cognate tRNAs dissociate more readily because they induce domain closure less efficiently and stimulate GTP hydrolysis more slowly.
2. **Proofreading**, after GTP hydrolysis and before peptide bond formation. Near-cognate tRNAs that passed initial selection are rejected at a higher rate than cognate tRNAs during accommodation.

The two checkpoints are separated by an irreversible step (GTP hydrolysis), which is the hallmark of **kinetic proofreading**. The total error frequency approximates the product of the error frequencies of each stage:

$$\varepsilon_{\text{total}} \approx \varepsilon_{\text{initial selection}} \times \varepsilon_{\text{proofreading}}$$

If the equilibrium free-energy difference between cognate and near-cognate codon–anticodon duplexes is $\Delta\Delta G$, then the minimum error from a single equilibrium discrimination step is approximately:

$$\varepsilon_{\text{eq}} \approx e^{-\Delta\Delta G / RT}$$

For a $\Delta\Delta G$ of about 3 kcal/mol at 37 °C ($RT \approx 0.616$ kcal/mol), this gives $\varepsilon_{\text{eq}} \approx e^{-4.9} \approx 0.0076$, or roughly 1 in 130. The ribosome reduces this to about $10^{-3}$ to $10^{-4}$ by kinetic discrimination and proofreading (the numbers here are illustrative approximations).

#### Rate Terms in Selection

The probability that a cognate or near-cognate tRNA proceeds is determined by the competition between forward and reverse rates. A common simplified expression for the fraction of tRNA that is accepted is:

$$P_{\text{accept}} = \frac{k_{\text{GTP}}}{k_{\text{GTP}} + k_{\text{off}}}$$

where $k_{\text{GTP}}$ is the rate of GTP hydrolysis (after codon recognition) and $k_{\text{off}}$ is the rate of tRNA dissociation from the codon-recognition complex. Cognate codons have large $k_{\text{GTP}}$ and small $k_{\text{off}}$, while near-cognate codons have the reverse.

#### Selectivity and Codon Usage

Selection speed is not uniform across codons. Abundant tRNAs for common codons arrive faster, while rare codons are delayed, mainly because of the time needed for the cognate tRNA to find the A site. This effect is incorporated in the **tRNA adaptation index** and related measures. Some rare codons slow elongation enough to affect co-translational folding. [The magnitude of this effect varies among organisms and genes.]

### Step 2: Peptide Bond Formation

#### The Peptidyl Transferase Center

The PTC lies in domain V of the 23S rRNA (28S in eukaryotes) in a cleft of the large subunit. The CCA ends of the A-site and P-site tRNAs base-pair with the **A-loop (helix 92)** and **P-loop (helix 80)** of 23S rRNA, respectively. The two CCA ends are positioned so that the α-amino group of the aminoacyl-tRNA is within bonding distance of the carbonyl carbon of the P-site ester bond.

#### Reaction

The A-site amine performs a nucleophilic attack on the carbonyl carbon of the ester linking the nascent chain to the 3′-OH of A76 in the P-site tRNA:

$$\text{peptidyl-tRNA}_{P} + \text{aminoacyl-tRNA}_{A} \rightarrow \text{deacylated tRNA}_{P} + \text{peptidyl-aminoacyl-tRNA}_{A}$$

The chain is now one residue longer and attached to the A-site tRNA. The reaction proceeds through a tetrahedral intermediate. The chemical step is not itself rate-limiting under normal conditions, and the observed rate depends on substrate positioning and conformational steps.

#### Catalytic Strategy

- **Entropic and positioning effects.** The PTC pre-organizes both substrates in a favorable orientation, which accounts for a large part of the rate enhancement.
- **Substrate-assisted catalysis.** The 2′-OH of A76 of the P-site tRNA participates in a proton shuttle that assists in deprotonating the attacking amine and protonating the leaving group.
- **Water network.** Ordered water molecules and conserved nucleotides (A2451, U2506, U2585, and A2602 in *E. coli* numbering) stabilize the transition state. Mutational studies show that no single nucleotide is strictly essential, so catalysis is a distributed property of the site. [Details of the mechanism remain an active area of study.]
- **No protein catalysts in the immediate region.** The closest protein side chains lie about 18 Å or more from the reaction center.

#### Context Dependence

The rate of peptide bond formation depends on the amino acids involved. **Proline** is a poor donor and a poor acceptor because of its secondary amine and constrained ring, and **consecutive prolines** (such as PPP or PPG motifs) can stall the ribosome in the absence of EF-P (bacteria) or eIF5A (eukaryotes and archaea). These factors bind near the E site, reach into the PTC, and stabilize the P-site tRNA in a favorable position.

### Step 3: Translocation

After peptide bond formation, the A-site tRNA carries the nascent chain and the P-site tRNA is deacylated. The two tRNAs and the mRNA must now move by exactly one codon.

#### Rotated State and Hybrid Sites

Peptide bond formation reduces the stability of the classical A/A and P/P states, and the ribosome spontaneously fluctuates between:

- the **non-rotated (classical)** state, with tRNAs in A/A and P/P, and
- the **rotated (hybrid)** state, in which the small subunit rotates relative to the large subunit by about 6–10° (in the counter-clockwise direction viewed from the solvent side of the 30S), and the tRNA acceptor ends shift relative to the large subunit to give **A/P** and **P/E** hybrid states (the first letter refers to the small subunit, and the second to the large subunit).

The L1 stalk of the large subunit closes toward the P/E tRNA and contributes to the stability of the hybrid state.

#### EF-G-Catalyzed Movement

EF-G·GTP binds to the rotated ribosome and contacts the SRL and the decoding center region. The roles of the factor and of GTP hydrolysis are:

1. EF-G·GTP binds the rotated pre-translocation complex (domain IV of EF-G reaches into the A site vicinity, near the decoding center and the anticodon stem loop of the A/P-site tRNA).
2. GTP hydrolysis occurs rapidly after binding, followed by phosphate release. GTP hydrolysis is not required for the movement itself in some conditions, but accelerates it by several orders of magnitude and ensures unidirectional progress. [Whether EF-G acts as a power stroke, a Brownian ratchet pawl, or both is debated.]
3. The small subunit head undergoes a **swivel** (a rotation of about 18–21° relative to the body) that moves the anticodon stem loops of the tRNAs toward the P and E sites.
4. The mRNA moves along with the tRNAs by exactly three nucleotides.
5. The ribosome back-rotates to the non-rotated state, EF-G·GDP releases, and the E-site tRNA dissociates.

The post-translocation ribosome has the peptidyl-tRNA in the P/P site, the deacylated tRNA in the E/E site, and an empty A site that presents the next codon.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-labelledby="elongTitle" font-family="sans-serif">
<title id="elongTitle">Elongation Cycle: tRNA Positions Through Selection, Peptidyl Transfer, and Translocation (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Elongation Cycle: tRNA Positions Through Selection, Peptidyl Transfer, and Translocation (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.08">
<rect x="30" y="70" width="220" height="260" rx="14" />
<rect x="290" y="70" width="220" height="260" rx="14" />
<rect x="550" y="70" width="220" height="260" rx="14" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" stroke-dasharray="6 4">
<line x1="30" y1="200" x2="250" y2="200" />
<line x1="290" y1="200" x2="510" y2="200" />
<line x1="550" y1="200" x2="770" y2="200" />
</g>
<g stroke="currentColor" stroke-width="3" fill="none">
<line x1="45" y1="300" x2="235" y2="300" />
<line x1="305" y1="300" x2="495" y2="300" />
<line x1="565" y1="300" x2="755" y2="300" />
</g>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.3">
<rect x="70" y="215" width="30" height="75" rx="6" />
<rect x="115" y="215" width="30" height="75" rx="6" />
<rect x="160" y="215" width="30" height="75" rx="6" fill-opacity="0.05" stroke-dasharray="4 3" />
<rect x="330" y="215" width="30" height="75" rx="6" fill-opacity="0.05" stroke-dasharray="4 3" />
<rect x="375" y="215" width="30" height="75" rx="6" />
<rect x="420" y="215" width="30" height="75" rx="6" />
<rect x="590" y="215" width="30" height="75" rx="6" />
<rect x="635" y="215" width="30" height="75" rx="6" />
<rect x="680" y="215" width="30" height="75" rx="6" fill-opacity="0.05" stroke-dasharray="4 3" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#elArr)">
<line x1="255" y1="160" x2="285" y2="160" />
<line x1="515" y1="160" x2="545" y2="160" />
</g>
<g fill="currentColor" font-size="12" text-anchor="middle">
<text x="140" y="92" font-weight="bold">1. Pre-selection</text>
<text x="140" y="110">E empty, P holds peptidyl-tRNA,</text>
<text x="140" y="126">A open for ternary complex</text>
<text x="400" y="92" font-weight="bold">2. After peptide bond formation</text>
<text x="400" y="110">Pre-translocation state:</text>
<text x="400" y="126">P tRNA deacylated, A tRNA holds chain</text>
<text x="660" y="92" font-weight="bold">3. After translocation</text>
<text x="660" y="110">E holds deacylated tRNA,</text>
<text x="660" y="126">P holds peptidyl-tRNA, A open</text>
<text x="85" y="205" font-size="11">E</text>
<text x="130" y="205" font-size="11">P</text>
<text x="175" y="205" font-size="11">A</text>
<text x="345" y="205" font-size="11">E</text>
<text x="390" y="205" font-size="11">P</text>
<text x="435" y="205" font-size="11">A</text>
<text x="605" y="205" font-size="11">E</text>
<text x="650" y="205" font-size="11">P</text>
<text x="695" y="205" font-size="11">A</text>
<text x="140" y="320" font-size="11">mRNA (5′ to 3′)</text>
<text x="400" y="320" font-size="11">mRNA (5′ to 3′)</text>
<text x="660" y="320" font-size="11">mRNA (5′ to 3′)</text>
<text x="270" y="150" font-size="10">peptide</text>
<text x="270" y="178" font-size="10">transfer</text>
<text x="530" y="150" font-size="10">EF-G·GTP</text>
<text x="530" y="178" font-size="10">translocation</text>
<text x="400" y="370" font-size="11">Dashed rectangles mark empty tRNA sites. The ribosome is drawn schematically (subunit boundary shown as dashed line).</text>
<text x="400" y="390" font-size="11">Solid tRNA outlines mark occupied sites. Sizes and spacing are not to scale.</text>
</g>
</svg>

#### Preventing Frameshifting

The ribosome must hold the reading frame during translocation. Helix 34 and the head domain of the 30S, ribosomal protein S13, and the modified nucleotide at tRNA position 37 (immediately 3′ of the anticodon) all contribute to maintaining the codon–anticodon pair during movement. Loss of position-37 modifications such as m¹G37 increases the frequency of **+1 frameshifting**.

### Energetics of the Elongation Cycle

| Step | Energy source | High-energy bonds used |
| --- | --- | --- |
| Aminoacylation (prior to elongation) | ATP → AMP + PP~i~ | 2 (ATP to AMP plus pyrophosphate, counted as two phosphoanhydride bonds) |
| EF-Tu or eEF1A delivery and selection | GTP → GDP + P~i~ | 1 |
| Peptide bond formation | Ester energy of aminoacyl-tRNA | 0 additional (energy comes from the activated ester) |
| EF-G or eEF2 translocation | GTP → GDP + P~i~ | 1 |
| **Total per residue** |  | **About 4** |

The thermodynamic requirement for peptide bond formation by itself is small, since the aminoacyl-tRNA ester has a standard free energy of hydrolysis of roughly −29 kJ/mol (approximate, depends on conditions), which is enough to drive the peptide bond (approximately −21 kJ/mol favoring the bond for hydrolysis of an amide in the opposite direction). The additional energy spent on GTP hydrolysis buys **speed and accuracy**, since it provides irreversible steps and allows proofreading.

For a protein of $N$ residues, the minimal energetic cost in high-energy phosphate bonds is approximately:

$$E_{\text{translation}} \approx 4N$$

so a 300-residue protein costs on the order of 1,200 high-energy bonds, excluding initiation, termination, folding chaperones, and error correction.

### Regulation and Modulation of Elongation

#### Codon Usage and tRNA Availability

Synonymous codons are not translated at identical speeds. Frequently used codons that are read by abundant tRNAs are decoded faster, and rare codons can slow elongation. Clusters of slow codons may help **co-translational folding** by pausing the ribosome and allowing domains to fold, and they can also affect mRNA stability by sensing ribosome slowdown (codon optimality-mediated decay in yeast and other organisms). [The relative contribution of each effect varies among genes and species.]

#### mRNA Secondary Structure and Programmed Frameshifting

Stable mRNA structures downstream of the A site (such as pseudoknots and stem-loops) can slow translocation. In **programmed ribosomal frameshifting**, a "slippery" heptamer (X XXY YYZ) combined with a downstream structure causes a fraction of ribosomes to shift by −1 or +1 nucleotides. This mechanism is used by many viruses (including retroviruses and coronaviruses) to express overlapping reading frames in defined ratios.

#### Recoding Events

- **Selenocysteine insertion.** The UGA codon is recoded to encode selenocysteine when a SECIS element is present, and a dedicated elongation factor (SelB in bacteria, EFSec in eukaryotes) delivers Sec-tRNA^Sec^.
- **Pyrrolysine insertion.** In some archaea and bacteria, UAG encodes pyrrolysine, delivered by tRNA^Pyl^.
- **Stop codon readthrough.** Occurs at low frequency and is regulated in some systems.

#### Nascent-Peptide-Mediated Stalling

Specific nascent peptide sequences interact with the exit tunnel walls and inhibit peptidyl transfer or translocation. Examples include:

| Leader peptide | Organism | Effect |
| --- | --- | --- |
| SecM | *E. coli* | Arrest peptide that regulates expression of the downstream *secA* gene, and is relieved by mechanical force from protein export |
| TnaC | *E. coli* | Tryptophan-dependent stalling that regulates the tryptophanase operon |
| ErmCL (ErmBL) | Gram-positive bacteria | Macrolide-dependent stalling regulating the *erm* methyltransferase gene |
| XBP1u | Mammals | Stalling that facilitates targeting of the mRNA to the ER during stress |

#### Eukaryotic Regulation of eEF2

In eukaryotes, **eEF2 kinase (eEF2K)** phosphorylates eEF2 at Thr56, which prevents it from binding the ribosome and thereby slows global elongation. eEF2K is regulated by calcium and calmodulin, by AMPK, and by mTORC1 signaling. Phosphorylation of eEF2 is an important response to energy stress and low nutrient availability. Diphtheria toxin and *Pseudomonas* exotoxin A ADP-ribosylate a modified histidine residue (**diphthamide**) in eEF2, which inactivates it and halts protein synthesis. Bacterial EF-G does not carry this modification and is not a target of these toxins.

#### Ribosome Collisions and Quality Control

When a ribosome stalls, trailing ribosomes can collide with it. Collided ribosomes (disomes) are recognized by sensor proteins (such as ZNF598 and GCN1) and trigger **ribosome-associated quality control (RQC)**, the **integrated stress response**, and in some cases mRNA decay. [Pathway details differ among organisms.]

### Antibiotics and Toxins that Target Elongation

| Agent | Target | Mechanism |
| --- | --- | --- |
| Tetracycline | 30S A site | Blocks aminoacyl-tRNA binding |
| Aminoglycosides (gentamicin, streptomycin) | 30S, h44 | Induce misreading and impair translocation |
| Kirromycin | EF-Tu | Locks EF-Tu on the ribosome after GTP hydrolysis, which prevents release |
| Chloramphenicol | 50S PTC | Inhibits peptide bond formation, depending on sequence context |
| Linezolid | 50S PTC | Interferes with A-site substrate positioning |
| Macrolides (erythromycin) | 50S, exit tunnel | Block progression of the nascent chain, in a sequence-dependent manner |
| Puromycin | 50S PTC A site | Mimics the 3′ end of aminoacyl-tRNA, accepts the nascent chain, and causes premature release |
| Fusidic acid | EF-G | Traps EF-G·GDP on the ribosome after translocation |
| Spectinomycin | 30S head | Blocks head swivel and translocation |
| Cycloheximide | 60S E site | Blocks eukaryotic translocation |
| Anisomycin | 60S PTC | Inhibits peptide bond formation |
| Diphtheria toxin | eEF2 | ADP-ribosylates diphthamide, inactivating eEF2 |
| Ricin and α-sarcin | SRL of 28S rRNA | Depurination (ricin) or cleavage (α-sarcin) inactivates GTPase factor activation |

### Kinetic Modeling

A minimal model of the elongation cycle treats it as a sequence of steps with rate constants $k_1 \ldots k_n$. When several steps are effectively irreversible, the average time per cycle is the sum of the mean dwell times of each step:

$$\langle \tau \rangle = \sum_{i=1}^{n} \frac{1}{k_i}$$

and the average elongation rate is $1 / \langle \tau \rangle$. This sum shows that the slowest step contributes most to the overall time, and that speeding up a fast step does little. For translation, the dominant contributions are typically tRNA arrival (which depends on ternary complex concentration, $k_{\text{on}}[\text{TC}]$) and translocation (which depends on EF-G concentration).

The rate of ternary complex arrival for a specific codon can be written as:

$$k_{\text{arrival}} = k_{\text{cat}}/K_M \cdot [\text{cognate TC}]$$

where $k_{\text{cat}}/K_M$ is the specificity constant for the cognate tRNA, and the concentration of cognate ternary complex depends on the abundance of the matching tRNA. This relation helps explain why codons read by low-abundance tRNAs slow the ribosome.

**Example**

The script below calculates the average elongation rate from a set of illustrative step times, estimates the time to synthesize a protein, and estimates the energy cost. The step times are illustrative values and not measurements for a specific organism.

```python
# Illustrative mean times (seconds) for each stage of one elongation cycle
steps = {
    "ternary complex arrival": 0.020,
    "decoding and GTP hydrolysis": 0.008,
    "accommodation and proofreading": 0.006,
    "peptide bond formation": 0.004,
    "EF-G binding and translocation": 0.012,
}

cycle_time = sum(steps.values())
rate = 1.0 / cycle_time

protein_length = 300           # amino acids
init_term_overhead = 1.0       # illustrative seconds for initiation + termination

synthesis_time = protein_length * cycle_time + init_term_overhead
bonds_per_residue = 4          # about 2 (aminoacylation) + 1 (EF-Tu) + 1 (EF-G)
total_bonds = bonds_per_residue * protein_length

print("Step contributions to one cycle:")
for name, t in steps.items():
    print(f"  {name:34s} {t*1000:5.1f} ms ({t/cycle_time:5.1%})")
print(f"Cycle time:              {cycle_time*1000:.1f} ms")
print(f"Elongation rate:         {rate:.1f} residues/s")
print(f"Time to make {protein_length} aa:     {synthesis_time:.1f} s")
print(f"High-energy bonds spent: {total_bonds}")
```

**Output**



```
Step contributions to one cycle:
  ternary complex arrival             20.0 ms ( 40.0%)
  decoding and GTP hydrolysis          8.0 ms ( 16.0%)
  accommodation and proofreading       6.0 ms ( 12.0%)
  peptide bond formation               4.0 ms (  8.0%)
  EF-G binding and translocation      12.0 ms ( 24.0%)
Cycle time:              50.0 ms
Elongation rate:         20.0 residues/s
Time to make 300 aa:     16.0 s
High-energy bonds spent: 1200
```

The model gives 20 residues per second, which is in the range reported for fast-growing bacteria. Ternary complex arrival is the largest contribution in this illustrative parameter set, which is consistent with the sensitivity of elongation rate to the abundance of the cognate tRNA. The exact numbers vary with the codon, organism, growth rate, and temperature.

### Eukaryotic Versus Bacterial Elongation

| Feature | Bacteria | Eukaryotes (cytosol) |
| --- | --- | --- |
| Delivery factor | EF-Tu | eEF1A |
| Exchange factor | EF-Ts | eEF1B complex |
| Translocase | EF-G | eEF2 (contains diphthamide) |
| Accessory factors | EF-P (polyproline), LepA | eIF5A (hypusinated), eEF3 (fungi) |
| Ribosome | 70S | 80S |
| Typical rate | About 15–20 amino acids/s (fast growth, 37 °C) | About 3–6 amino acids/s |
| Mistranslation frequency | About $10^{-3}$–$10^{-4}$ | Similar order of magnitude, with some measurements slightly higher |
| Toxin sensitivity | Insensitive to diphtheria toxin | Sensitive to diphtheria toxin |
| Regulation | Mostly through codon usage and stalling peptides | Plus eEF2K, eEF1A modifications, and signaling control |

### Experimental Methods

| Method | What it reveals |
| --- | --- |
| Rapid kinetics (quench flow, stopped flow) | Rate constants of individual steps (GTP hydrolysis, accommodation, peptidyl transfer, translocation) |
| Single-molecule FRET | Real-time conformational dynamics of tRNA, factors, and subunit rotation |
| Cryo-EM and time-resolved cryo-EM | Structures of intermediates (A/T state, pre- and post-translocation complexes, EF-G-bound states) |
| X-ray crystallography | Atomic structures of ribosome complexes with tRNAs, factors, and antibiotics |
| Toeprinting | Positions of stalled ribosomes on mRNA |
| Ribosome profiling (Ribo-seq) | Genome-wide ribosome occupancy and codon-level dwell times |
| Polysome profiling | Ribosome loading and average elongation behavior |
| Puromycin labeling | Global measurement of active translation |
| Reconstituted in vitro translation systems | Define the minimal components for elongation (for example, the PURE system) |

### Common Misconceptions

- **GTP hydrolysis is not the source of energy for peptide bond formation.** The energy comes from the aminoacyl-tRNA ester, and GTP hydrolysis drives accuracy, speed, and directionality.
- **Peptide bond formation is not catalyzed by protein.** The PTC is made of rRNA, so the ribosome is a ribozyme.
- **The tRNAs do not move independently of the mRNA.** Translocation moves the tRNA–mRNA pair together, and the ribosome maintains the codon–anticodon pairing during movement.
- **The ribosome does not "read" three nucleotides at the A site alone.** The mRNA is also held in the P and E sites, and the kink between the A and P codons is part of frame maintenance.
- **Elongation speed is not uniform.** Codon usage, tRNA abundance, nascent peptide sequence, and mRNA structure all produce pauses.
- **EF-Tu does not deliver only the correct tRNA.** It delivers any aminoacyl-tRNA, and the ribosome selects the cognate one.

**Conclusion**

Translation elongation is a three-step cycle of decoding, peptidyl transfer, and translocation that adds one amino acid to the growing chain per iteration. EF-Tu (eEF1A) delivers aminoacyl-tRNAs to the A site, where the decoding center and a two-stage kinetic proofreading scheme select the cognate tRNA. The RNA-based peptidyl transferase center then joins the nascent chain to the incoming amino acid, and EF-G (eEF2) drives the one-codon movement of mRNA and tRNAs through subunit rotation and head swivel. The cycle consumes about four high-energy bonds per residue, runs at 3–20 residues per second depending on the organism, and keeps errors near one in a thousand to ten thousand codons. Codon usage, nascent peptide sequences, mRNA structure, and signaling pathways modulate its speed, and many antibiotics and toxins act by disrupting specific steps.

**Related Topics**

- Translation initiation and formation of the 70S/80S initiation complex
- Translation termination and ribosome recycling
- Ribosome structure, the decoding center, and the peptidyl transferase center
- Aminoacyl-tRNA synthetases and tRNA charging
- Wobble pairing and tRNA modifications
- Codon usage bias and tRNA adaptation index
- Co-translational protein folding and chaperones
- Programmed ribosomal frameshifting and recoding
- Ribosome-associated quality control and ribosome collisions
- Antibiotics targeting the ribosome and mechanisms of resistance
- Ribosome profiling and translatome analysis