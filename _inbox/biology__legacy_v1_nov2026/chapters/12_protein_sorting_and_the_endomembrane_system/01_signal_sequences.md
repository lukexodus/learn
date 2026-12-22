## Signal Sequences

### Overview

A **signal sequence** (also called a sorting signal, targeting sequence, or topogenic sequence) is a short stretch of amino acids, or sometimes a three-dimensional patch, that encodes the destination of a protein. Cells synthesize nearly all proteins on cytosolic ribosomes. Whether a protein remains in the cytosol, enters the nucleus, crosses into an organelle, or is secreted depends on whether it carries a signal sequence and which one.

Three principles organize the topic:

- **Default state:** A protein with no sorting signal remains in the cytosol.
- **Signals are modular:** A signal is usually necessary and often sufficient. Fusing it to a cytosolic reporter such as GFP typically redirects the reporter to the corresponding compartment, although efficiency varies with context.
- **Signals are read by receptors:** Each signal class is decoded by a dedicated recognition machine, such as the signal recognition particle, importins, Pex5, or TOM receptors. Targeting is therefore a molecular recognition problem.

### Historical Foundation: The Signal Hypothesis

- **1972:** Cesar Milstein and colleagues observed that immunoglobulin light chains synthesized in cell-free systems were longer at the N-terminus than the secreted form, which suggested a removable extension.
- **1971 and 1975:** Günter Blobel and David Sabatini proposed, and Blobel and Bernhard Dobberstein experimentally supported, the **signal hypothesis**. In this model, an N-terminal peptide on a nascent chain directs the ribosome to the endoplasmic reticulum (ER) membrane, where the chain is translocated and the peptide is cleaved.
- **1999:** Blobel received the Nobel Prize in Physiology or Medicine for discovering that proteins have intrinsic signals governing their transport and localization.

### Classification of Sorting Signals

**Key Points**

- Signals can be **N-terminal, C-terminal, or internal**.
- Some are **cleaved** after use (ER signal peptides, mitochondrial presequences, chloroplast transit peptides). Others are **permanent** features (NLS, KDEL, PTS1).
- Some are **linear motifs** (a continuous sequence). Others are **signal patches** formed by residues that are distant in primary sequence but adjacent in the folded protein.

| Signal | Typical position | Defining features or consensus | Recognition machinery | Destination | Cleaved? |
| --- | --- | --- | --- | --- | --- |
| ER signal peptide | N-terminal | Basic n-region, hydrophobic h-region (7–15 aa), polar c-region | SRP54, Sec61 translocon | ER lumen and secretory pathway | Yes (signal peptidase) |
| Signal anchor | Internal or near N-terminus | Single hydrophobic helix | SRP, Sec61 | ER membrane (Type II or III topology) | No |
| KDEL | C-terminal | Lys-Asp-Glu-Leu | KDEL receptor, COPI | Retrieval to ER lumen | No |
| KKXX | Cytosolic C-terminus of membrane proteins | Two lysines at −3 and −4 | COPI coatomer | Retrieval to ER | No |
| Di-acidic export motif | Cytosolic tail | D-X-E | Sec24 (COPII) | ER exit | No |
| Mannose 6-phosphate (M6P) | Signal patch on hydrolase | Recognized in the folded protein | GlcNAc-1-phosphotransferase, M6P receptors | Lysosome | No (tag is a glycan modification) |
| Mitochondrial presequence | N-terminal | Amphipathic helix, positively charged, 10–80 aa | TOM20/TOM22, TIM23 | Matrix | Yes (MPP) |
| Chloroplast transit peptide | N-terminal | Ser/Thr-rich, few acidic residues, 30–100 aa | TOC159/TOC34, TIC | Stroma | Yes (stromal processing peptidase) |
| PTS1 | C-terminal | (S/A/C)-(K/R/H)-(L/M), classically SKL | Pex5 | Peroxisomal matrix | No |
| PTS2 | Near N-terminus | (R/K)-(L/V/I)-X5-(H/Q)-(L/A) | Pex7 | Peroxisomal matrix | Often (organism-dependent) |
| NLS (classical) | Internal | Basic clusters, e.g., PKKKRKV | Importin α/β | Nucleus | No |
| NES | Internal | Φ-X2–3-Φ-X2–3-Φ-X-Φ (Φ = L, I, V, F, M) | CRM1 (exportin-1) | Cytoplasm | No |
| Twin-arginine (Tat) signal | N-terminal (bacteria, thylakoid) | S/T-R-R-x-F-L-K | Tat translocase | Periplasm or thylakoid lumen (folded proteins) | Yes |
| GPI-anchor signal | C-terminal | Hydrophobic tail plus ω cleavage site | GPI transamidase | Cell surface via GPI anchor | Yes (replaced by anchor) |
| KFERQ-like motif | Internal | Pentapeptide with Q at one end and charged and hydrophobic residues | Hsc70, LAMP2A | Lysosome (chaperone-mediated autophagy) | No |

### Anatomy of the ER Signal Peptide

A classical cleavable secretory signal peptide is typically 15–30 residues long and has three regions. The sequences differ widely between proteins, but the overall physicochemical pattern is conserved.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="780" height="300" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Cleavable ER Signal Peptide (svg_diagram)</text>
<rect x="40" y="70" width="130" height="50" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<rect x="170" y="70" width="270" height="50" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<rect x="440" y="70" width="150" height="50" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<rect x="590" y="70" width="150" height="50" fill="#e0e0e0" stroke="#555555" stroke-width="2" />
<text x="105" y="100" text-anchor="middle" font-size="14" fill="#111111">n-region</text>
<text x="305" y="100" text-anchor="middle" font-size="14" fill="#111111">h-region</text>
<text x="515" y="100" text-anchor="middle" font-size="14" fill="#111111">c-region</text>
<text x="665" y="100" text-anchor="middle" font-size="14" fill="#111111">Mature protein</text>
<text x="105" y="145" text-anchor="middle" font-size="12" fill="#111111">1–5 aa, basic (+)</text>
<text x="305" y="145" text-anchor="middle" font-size="12" fill="#111111">7–15 aa, hydrophobic core</text>
<text x="515" y="145" text-anchor="middle" font-size="12" fill="#111111">3–7 aa, polar, small</text>
<text x="515" y="162" text-anchor="middle" font-size="12" fill="#111111">residues at −3 and −1</text>
<text x="40" y="62" font-size="12" fill="#111111">N-terminus (cytosol side)</text>
<line x1="590" y1="172" x2="590" y2="124" stroke="#b71c1c" stroke-width="3" />
<polygon points="590,124 584,136 596,136" fill="#b71c1c" />
<text x="590" y="192" text-anchor="middle" font-size="13" fill="#b71c1c">Signal peptidase cleavage site</text>
<text x="40" y="240" font-size="13" fill="#111111">Example: human preproinsulin N-terminus</text>
<text x="40" y="262" font-size="14" font-family="Courier New, monospace" fill="#111111">MALWMR | LLPLLALLAL | WGPDPAAA | FVNQHL...</text>
<text x="40" y="282" font-size="11" fill="#555555">Region boundaries are approximate and illustrative.</text>
</svg>

**Region functions**

- **n-region:** Short and usually positively charged. It contributes to orientation in the translocon, following the positive-inside tendency, and to interaction with SRP and the negatively charged phospholipid headgroups and ribosomal RNA.
- **h-region:** The hydrophobic core, usually an α-helical stretch rich in Leu, Ala, Val, Ile, and Phe. It is the principal determinant of recognition by the methionine-rich hydrophobic groove of SRP54. Longer or more hydrophobic h-regions favor SRP-dependent cotranslational targeting.
- **c-region:** Polar, and often helix-breaking residues (Pro, Gly) occur here. It carries the cleavage site and follows the **(−3, −1) rule** described by Gunnar von Heijne: small, uncharged residues (commonly Ala, Gly, Ser, Cys, Thr) at positions −1 and −3 relative to the cleavage site allow signal peptidase access.

**Example: annotating a signal peptide**

Human preproinsulin begins `MALWMRLLPLLALLALWGPDPAAAFVNQHL...`. Cleavage occurs after the Ala at position 24, giving residues −1 = Ala and −3 = Ala, which fits the (−3, −1) rule. A Kyte–Doolittle hydropathy scan with a 9-residue window gives a maximum mean value of about 2.76 for windows beginning at residues 7 and 8, which falls within the h-region. The n-region carries one Arg, giving a net positive charge.

### Signal Sequences, Signal Patches, and Topogenic Sequences

- **Linear signal sequences** are contiguous and can often be transferred to another protein.
- **Signal patches** are formed by folded-state surface residues. Lysosomal hydrolases are an example: GlcNAc-1-phosphotransferase recognizes a structural patch rather than a short linear motif, so the signal is lost on denaturation.
- **Topogenic sequences** are the broader class that determines how a membrane protein is inserted and oriented. They include cleavable signal peptides, signal anchors, reverse signal anchors, and stop-transfer sequences.

### Mechanisms of ER Targeting

#### SRP-Dependent Cotranslational Pathway

The mammalian **signal recognition particle (SRP)** is a ribonucleoprotein made of 7SL RNA and six proteins (SRP9, SRP14, SRP19, SRP54, SRP68, SRP72). Its subunit **SRP54** contains a GTPase (G) domain and an **M domain** that binds the signal sequence. The **Alu domain** (SRP9/14 with 7SL RNA) slows translation elongation while SRP is bound. The SRP receptor on the ER membrane is a heterodimer (SRα, SRβ), and SRα is itself a GTPase.

```mermaid
flowchart TD
    A["Ribosome translates mRNA on cytosolic ribosome"] --> B["Signal sequence emerges from ribosome exit tunnel"]
    B --> C["SRP54 M domain binds signal sequence; SRP binds ribosome"]
    C --> D["Elongation slowed or arrested via Alu domain"]
    D --> E["SRP-ribosome-nascent chain complex docks on SRP receptor SRalpha/SRbeta"]
    E --> F["Ribosome handed to Sec61 translocon; signal sequence enters lateral gate"]
    F --> G["GTP hydrolysis by SRP54 and SRalpha; SRP released and recycled"]
    G --> H["Translation resumes; chain threads through Sec61 channel"]
    H --> I{"Cleavable signal peptide?"}
    I -->|Yes| J["Signal peptidase complex cleaves in lumen; peptide degraded by signal peptide peptidase"]
    I -->|No, signal anchor| K["Hydrophobic segment retained as transmembrane helix"]
```

**Key molecular events**

1. **Recognition:** As the signal sequence emerges from the ribosome exit tunnel (which accommodates roughly 30–40 residues), SRP54 binds it in a hydrophobic groove lined with flexible methionine residues, which lets one particle recognize highly diverse sequences.
2. **Targeting:** GTP-bound SRP54 and SRα form a complex at the membrane. SRβ and the ribosome help coordinate the handoff.
3. **Transfer:** The ribosome docks onto the **Sec61** channel (α, β, γ subunits). The Sec61α subunit has ten transmembrane helices. A **plug** helix blocks the pore at rest, and a **lateral gate** (between TM2 and TM7) opens to receive the signal sequence.
4. **Insertion:** A cleavable signal peptide inserts as a hairpin loop with its N-terminus facing the cytosol, positioning the c-region at the lumenal face for cleavage.
5. **Recycling:** GTP hydrolysis drives SRP release and receptor dissociation so both can be reused.

#### Post-Translational and SRP-Independent Routes

- **Yeast post-translational translocation:** Substrates with less hydrophobic signal peptides can be fully synthesized and kept translocation-competent by cytosolic chaperones. They are then threaded through Sec61 associated with Sec62/Sec63, and lumenal BiP (an Hsp70) acts as a Brownian ratchet to prevent backsliding. Mammalian cells also use a Sec62/Sec63-dependent post-translational route for some short or weakly hydrophobic substrates.
- **SND pathway:** An SRP-independent route that targets a subset of substrates, particularly those with internal or less hydrophobic targeting elements.
- **Tail-anchored proteins:** These have a single C-terminal transmembrane segment that emerges only after the ribosome releases the chain, so they cannot use SRP. In mammals, TRC40 (Get3 in yeast) delivers them to the ER via a receptor (Get1/Get2 in yeast; WRB/CAML in mammals). The EMC also contributes to membrane insertion of some substrates.

#### Membrane Protein Topology Determined by Signals

| Topology | Signal type | N-terminus | C-terminus |
| --- | --- | --- | --- |
| Soluble secretory | Cleavable signal peptide | Cleaved off | Lumen |
| Type I single-pass | Cleavable signal peptide plus stop-transfer sequence | Lumen | Cytosol |
| Type II single-pass | Signal anchor | Cytosol | Lumen |
| Type III single-pass | Reverse signal anchor | Lumen | Cytosol |
| Multi-pass | Alternating signal anchor and stop-transfer segments | Variable | Variable |
| Tail-anchored | C-terminal transmembrane segment | Cytosol | Lumen |

Flanking charged residues influence orientation. The **positive-inside rule** states that positively charged residues (Arg, Lys) are enriched on the cytosolic side of transmembrane segments.

#### Cleavage and Fate of the Signal Peptide

- In the ER, the **signal peptidase complex (SPC)** removes the signal peptide. Its catalytic subunits in mammals are SEC11A or SEC11C.
- The liberated signal peptide is further processed within the membrane by **signal peptide peptidase (SPP)**, an intramembrane aspartyl protease.
- In bacteria, Type I signal peptidase (LepB) performs the analogous cleavage.
- Some signal peptides persist and act as functional fragments, for example as immunological epitopes presented on HLA-E. [Inference] Whether this is widespread beyond documented examples is not firmly established.

### Mitochondrial Targeting Presequences

**Features:** An N-terminal **amphipathic α-helix** with one positively charged face (Arg, Lys) and one hydrophobic face, typically 10–80 residues, lacking acidic residues. An example is the yeast cytochrome c oxidase subunit IV presequence, `MLSLRQSIRFFKPATRTLCSSRYLL`, which is rich in Arg and hydroxylated and hydrophobic residues.

**Import pathway for matrix proteins**

1. Cytosolic chaperones keep the precursor unfolded.
2. Presequence binding to TOM20/TOM22 on the outer membrane.
3. Translocation through the TOM40 channel.
4. Transfer to the **TIM23** complex in the inner membrane.
5. The inner-membrane potential ($\Delta\psi$, negative inside) drives the positively charged presequence electrophoretically across the inner membrane.
6. The **PAM motor**, which includes mitochondrial Hsp70 (mtHsp70), uses ATP to pull the remainder of the chain into the matrix.
7. **Mitochondrial processing peptidase (MPP)** cleaves the presequence.

The protonmotive force across the inner membrane is:

$$\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$$

where $R$ is the gas constant, $T$ the absolute temperature, and $F$ the Faraday constant. Dissipating $\Delta\psi$ with an uncoupler such as CCCP blocks presequence-dependent import, a standard experimental control.

**Other mitochondrial signals:** Hydrophobic carrier proteins with internal targeting signals use the TIM22 pathway. Intermembrane-space proteins with conserved cysteine motifs use the MIA pathway. β-barrel proteins are inserted by the SAM complex after crossing TOM.

### Chloroplast Transit Peptides

- N-terminal, typically 30–100 residues, Ser/Thr-rich with few acidic residues. The sequences lack a strict consensus.
- Import occurs through the **TOC** (outer envelope) and **TIC** (inner envelope) complexes, powered by ATP hydrolysis in the stroma.
- The **stromal processing peptidase** removes the transit peptide.
- Thylakoid lumen proteins carry a **bipartite presequence**: the transit peptide is removed in the stroma, exposing a second signal that directs the protein across the thylakoid membrane by either a Sec-like or a Tat-like pathway (the latter transports folded proteins).

### Peroxisomal Targeting Signals

- **PTS1** is the most common signal, a C-terminal tripeptide that is classically Ser-Lys-Leu (SKL). **Pex5** binds PTS1 in the cytosol and escorts cargo to the peroxisomal membrane docking complex (Pex13, Pex14).
- **PTS2** is an N-terminal nonapeptide recognized by **Pex7** with co-receptors (Pex18/21 in yeast, a long Pex5 isoform in mammals).
- Peroxisomes can import **folded and oligomeric** proteins, unlike the ER and mitochondria, which generally require unfolded substrates.
- Receptors are recycled after cargo release, a process that involves ubiquitination and ATP-dependent extraction.

### Nuclear Localization and Export Signals

**Classical NLS motifs**

- **Monopartite:** a single basic cluster, e.g., the SV40 large T antigen NLS `PKKKRKV`.
- **Bipartite:** two basic clusters separated by a spacer of about 10 residues, e.g., nucleoplasmin `KRPAATKKAGQAKKKK`.

**Transport cycle**

1. **Importin α** binds the NLS and **importin β** mediates passage through the nuclear pore complex (NPC) by interacting with phenylalanine–glycine (FG) repeat nucleoporins.
2. In the nucleus, **Ran-GTP** binds importin β and releases the cargo.
3. A GTP/GDP gradient across the nuclear envelope maintains directionality: the guanine nucleotide exchange factor **RCC1** (RanGEF) is nuclear and generates Ran-GTP, while **RanGAP** is cytoplasmic and promotes GTP hydrolysis.
4. Export of **NES-bearing** cargo uses **CRM1** (exportin-1), which binds cargo and Ran-GTP cooperatively in the nucleus. A classic NES example is the PKI core sequence `LALKLAGLDI`.

### Retention, Retrieval, and Export Signals in the Secretory Pathway

- **KDEL receptor:** Soluble ER residents (e.g., BiP, protein disulfide isomerase) that escape to the Golgi are recognized by the KDEL receptor, whose affinity depends on pH. The slightly acidic Golgi favors binding, and the more neutral ER favors release. The receptor–cargo complex returns in **COPI**-coated vesicles.
- **KKXX:** The cytosolic dilysine motif of membrane proteins binds COPI coatomer subunits directly.
- **ER export:** Cargo selection into **COPII** vesicles uses motifs such as D-X-E binding Sec24, or cargo receptors for soluble proteins.
- **Default flow:** Proteins entering the ER without retention or targeting signals are carried by the constitutive secretory pathway to the plasma membrane or the extracellular space.

### Lysosomal Targeting via Mannose 6-Phosphate

1. The lysosomal hydrolase is synthesized with an ER signal peptide and N-glycosylated.
2. In the cis-Golgi, **GlcNAc-1-phosphotransferase** (encoded by *GNPTAB* and *GNPTG*) recognizes a signal patch on the folded hydrolase and adds GlcNAc-1-phosphate to mannose residues. A second enzyme removes the GlcNAc to expose **mannose 6-phosphate (M6P)**.
3. M6P receptors in the trans-Golgi network bind the tag and deliver the hydrolase to endosomes, where the lower pH releases the cargo.

Loss of phosphotransferase activity causes **I-cell disease (mucolipidosis II)**, in which hydrolases are secreted instead of delivered to lysosomes.

### Bacterial Signal Peptides

- **Sec pathway:** The N-terminal signal peptide has the same n/h/c architecture. Targeting uses SecB or SRP, translocation uses SecA and SecYEG (the Sec61 homolog), and LepB cleaves the signal.
- **Tat pathway:** Folded proteins are exported using the twin-arginine consensus `S/T-R-R-x-F-L-K`.
- **Lipoprotein signal peptides:** A conserved "lipobox" cysteine is lipid-modified, and the signal peptide is cleaved by signal peptidase II.

### Quantifying Signal Hydrophobicity

The **Kyte–Doolittle** scale assigns each residue a hydropathy value (e.g., Ile +4.5, Leu +3.8, Ala +1.8, Gly −0.4, Arg −4.5), and a sliding-window average highlights hydrophobic cores such as the h-region.

For insertion of hydrophobic segments into the membrane, the **biological hydrophobicity scale** of Hessa and colleagues defines an apparent free energy of insertion:

$$\Delta G_{app} = -RT\ln K_{app}, \qquad K_{app} = \frac{f_{ins}}{1 - f_{ins}}$$

where $f_{ins}$ is the fraction of the construct that inserts as a transmembrane segment in the ER translocon assay. Segments with $\Delta G_{app} < 0$ tend to insert, though flanking residues and context alter the outcome.

### Experimental Methods

#### Protease Protection Assay

This assay tests whether a nascent protein has been translocated into **microsomes** (ER-derived vesicles) in a cell-free translation system.

| Condition | Result | Interpretation |
| --- | --- | --- |
| Translation, no microsomes | Full-length precursor (with signal peptide) | Signal not cleaved without ER machinery |
| Translation plus microsomes | Faster-migrating mature band | Signal peptide cleaved, protein imported |
| Microsomes plus protease | Mature band is protected | Protein is inside the lumen |
| Microsomes plus protease plus Triton X-100 | Band degraded | Detergent dissolved the membrane, confirming protection was due to compartmentalization |
| Precursor without microsomes plus protease | Degraded | Control for protease activity |

**Other approaches**

- **Reporter fusions:** Fuse a candidate signal to GFP or luciferase and image the localization.
- **Mutagenesis:** Alanine scanning or charge reversal in n/h/c-regions to dissect function.
- **Glycosylation mapping:** Insert N-glycosylation sites to report lumenal exposure, since the oligosaccharyltransferase acts only in the lumen.
- **Crosslinking:** Photo-crosslinkers incorporated near the signal sequence identify contacting factors (SRP54, Sec61α).
- **Proteomic proximity labeling** and **cryo-EM** of ribosome–translocon complexes reveal structural details.

### Computational Prediction

Common predictors include SignalP (signal peptides and cleavage sites), TargetP (mitochondrial, chloroplast, and secretory targeting), Phobius (combined signal peptide and transmembrane prediction), and DeepLoc (subcellular localization). Predictions are probabilistic and depend on training data, so experimental confirmation is advisable.

**Example: sliding-window hydropathy scan**

```python
KD = {
    "A": 1.8, "R": -4.5, "N": -3.5, "D": -3.5, "C": 2.5,
    "Q": -3.5, "E": -3.5, "G": -0.4, "H": -3.2, "I": 4.5,
    "L": 3.8, "K": -3.9, "M": 1.9, "F": 2.8, "P": -1.6,
    "S": -0.8, "T": -0.7, "W": -0.9, "Y": -1.3, "V": 4.2,
}

def hydropathy_windows(seq, window=9):
    """Return list of (start_index_1based, mean_hydropathy)."""
    out = []
    for i in range(len(seq) - window + 1):
        chunk = seq[i:i + window]
        out.append((i + 1, sum(KD[a] for a in chunk) / window))
    return out

seq = "MALWMRLLPLLALLALWGPDPAAAFVNQHL"  # preproinsulin N-terminus
scores = hydropathy_windows(seq, window=9)
best = max(scores, key=lambda x: x[1])
print("Most hydrophobic 9-mer starts at residue", best[0], "mean KD =", round(best[1], 2))

# Net charge of the first 6 residues (n-region heuristic, neutral pH, side chains only)
charge = {"K": 1, "R": 1, "D": -1, "E": -1}
print("n-region side-chain charge:", sum(charge.get(a, 0) for a in seq[:6]))
```

**Output**



```
Most hydrophobic 9-mer starts at residue 7 mean KD = 2.76
n-region side-chain charge: 1
```

The output was derived by hand calculation and is consistent with the code, but exact values depend on the scale and window size, and behavior may vary with implementation details.

### Disease and Biotechnology Relevance

**Medical relevance**

- **Signal peptide mutations:** Variants in the signal peptides of preproinsulin (neonatal diabetes and related forms) and preproparathyroid hormone (hypoparathyroidism) can impair translocation or cleavage and cause disease, although mechanisms differ between variants.
- **Peroxisome biogenesis disorders:** Mutations in *PEX* genes (the Zellweger spectrum) impair import of PTS1/PTS2 cargo.
- **Mistargeting:** In primary hyperoxaluria type 1, a common minor allele of alanine–glyoxylate aminotransferase creates a cryptic mitochondrial targeting sequence, so the peroxisomal enzyme is partly misdirected to mitochondria.
- **I-cell disease:** Failure of the M6P pathway, described above.

**Pharmacology**

- Small molecules such as **cotransins**, along with natural products like **mycolactone**, inhibit Sec61-mediated translocation. Many act in a substrate-selective manner that depends on the signal sequence, which makes the signal peptide a potential determinant of drug sensitivity.

**Biotechnology**

- Recombinant protein secretion relies on heterologous signal peptides, such as the tissue plasminogen activator signal in mammalian cells, immunoglobulin κ leaders in expression vectors, and the α-factor prepro leader in yeast.
- Optimal signal choice depends on the cargo, host, and expression conditions, and cleavage efficiency can vary between constructs.

### Key Concepts Summary

**Key Points**

- Signal sequences are decoded by dedicated receptors and translocation machinery that read physicochemical patterns rather than exact sequences.
- Cleavable ER signal peptides have three regions (n, h, c) and are recognized by SRP54 and delivered to Sec61.
- Mitochondrial presequences are positively charged amphipathic helices whose import depends on the inner-membrane potential.
- Nuclear transport is directional because of the RanGTP/RanGDP gradient.
- Retention and retrieval signals (KDEL, KKXX) maintain organelle identity by counteracting bulk flow.
- Signal patches, such as the lysosomal M6P recognition site, depend on three-dimensional structure.
- Mutations that alter or mask signals cause mislocalization diseases.

**Conclusion**

Signal sequences form the molecular "address system" of the cell. A combination of short peptide motifs, structural patches, and post-translational tags directs each newly made protein to the correct compartment. Understanding the structure of signals, the recognition machinery, and the energetic driving forces explains both normal cell organization and many disease states.

**Related Topics**

- Signal recognition particle structure and GTPase cycle
- Sec61 translocon structure and gating
- Membrane protein topology and the positive-inside rule
- Tail-anchored protein insertion (GET and EMC pathways)
- COPI and COPII vesicle transport
- Nuclear pore complex and Ran GTPase cycle
- Mitochondrial protein import (TOM, TIM, MIA, SAM)
- Peroxisome biogenesis and PEX proteins
- Lysosomal enzyme trafficking and lysosomal storage disorders
- Chaperone-mediated autophagy and KFERQ motifs
- Bacterial protein secretion systems (Sec, Tat, Type III)
- Bioinformatic prediction of targeting signals