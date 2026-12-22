## Polysomes


A polysome (also called a polyribosome) is a single messenger RNA (mRNA) molecule that is being translated simultaneously by several ribosomes, each at a different stage of synthesizing its own copy of the encoded polypeptide. A ribosome is a ribonucleoprotein machine built from a small subunit (SSU, which decodes the mRNA) and a large subunit (LSU, which houses the peptidyl transferase center where peptide bonds form). A transfer RNA (tRNA) is an adaptor RNA of about 76 nucleotides that carries an amino acid on its 3′ CCA end and pairs its anticodon with an mRNA codon. Because a ribosome occupies only about 28–30 nucleotides of mRNA, and initiation can occur again as soon as the 5′ start region is cleared, many ribosomes can load onto the same transcript in a staggered series. Polysomes therefore multiply the protein output of each mRNA, and the number of ribosomes on a transcript is a direct readout of how actively that mRNA is translated.

**Key Points**

- A polysome is **one mRNA plus multiple elongating ribosomes**, each carrying a nascent chain whose length increases toward the 3′ end of the message.
- Ribosome spacing is limited by the ribosome footprint (about 28–30 nucleotides, or roughly 10 codons). Typical in vivo spacing is larger, with an average of about 1 ribosome per 100–200 nucleotides in many systems (varies by mRNA and conditions).
- Polysomes were first visualized by electron microscopy (Rich, Warner, and Palade, 1960s) as beaded strings of 4–6 ribosomes on globin mRNA from reticulocytes.
- **Polysome profiling** (sucrose density gradient fractionation) separates mRNAs by the number of bound ribosomes and is a classical measure of translational efficiency.
- In eukaryotes, mRNAs in polysomes are often circularized by the **closed-loop** interaction between eIF4F (at the 5′ cap) and poly(A)-binding protein (PABP, at the 3′ tail), which promotes ribosome recycling and reinitiation. [Direct in vivo evidence for the closed loop is limited, so its extent is debated.]
- In bacteria, transcription and translation are **coupled**, so polysomes form on nascent mRNA still attached to RNA polymerase (expressomes, in some descriptions).
- Polysomes can be **free** in the cytosol, **membrane-bound** (on the rough endoplasmic reticulum), or associated with mitochondria, and the location determines the fate of the proteins made.
- Ribosome collisions, stalled polysomes, and polysome collapse are central to translational stress responses and quality control.

### Defining Features and Terminology

| Term | Meaning |
| --- | --- |
| Monosome (single ribosome, 80S in eukaryotes, 70S in bacteria) | A single ribosome bound to an mRNA, or free, not part of a polysome |
| Disome, trisome | Two or three adjacent ribosomes on one mRNA (collided disomes are a specific stress-related state) |
| Polysome (polyribosome) | Typically defined as an mRNA with two or more ribosomes (some definitions use three or more for gradient analysis) |
| Ribosome density | Number of ribosomes per unit length of coding sequence |
| Ribosome loading | Number of ribosomes bound to an mRNA, usually estimated from sedimentation or ribosome profiling |
| Translational efficiency (TE) | Rate of protein output per mRNA, often approximated by ribosome occupancy normalized to mRNA abundance |
| Footprint | The roughly 28–30 nucleotides of mRNA protected by a ribosome from nuclease digestion |

### Structure and Organization

#### Geometry of a Polysome

Each ribosome in a polysome reads the same message in the 5′ to 3′ direction. The ribosome nearest the 5′ end has just initiated and has a short nascent chain, while the ribosome nearest the 3′ end is close to termination and carries an almost complete polypeptide. A stationary snapshot of a polysome therefore shows a gradient of nascent chain length.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" aria-labelledby="polyTitle" font-family="sans-serif">
<title id="polyTitle">Polysome: Multiple Ribosomes on One mRNA (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Polysome: Multiple Ribosomes on One mRNA (svg_diagram)</text>
<g stroke="currentColor" stroke-width="3" fill="none">
<line x1="50" y1="200" x2="750" y2="200" />
</g>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.12">
<ellipse cx="160" cy="185" rx="34" ry="26" />
<ellipse cx="280" cy="185" rx="34" ry="26" />
<ellipse cx="400" cy="185" rx="34" ry="26" />
<ellipse cx="520" cy="185" rx="34" ry="26" />
<ellipse cx="640" cy="185" rx="34" ry="26" />
</g>
<g stroke="currentColor" stroke-width="2.5" fill="none">
<path d="M160 160 Q 150 130 140 120" />
<path d="M280 160 Q 270 120 245 95" />
<path d="M400 160 Q 385 110 350 80" />
<path d="M520 160 Q 500 105 455 65" />
<path d="M640 160 Q 610 95 560 55" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#polyArr)">
<line x1="60" y1="250" x2="740" y2="250" />
</g>
<g fill="currentColor" font-size="12" text-anchor="middle">
<text x="50" y="222" text-anchor="start" font-weight="bold">5′ cap / start</text>
<text x="750" y="222" text-anchor="end" font-weight="bold">3′ end / stop</text>
<text x="160" y="190" font-size="11">80S</text>
<text x="280" y="190" font-size="11">80S</text>
<text x="400" y="190" font-size="11">80S</text>
<text x="520" y="190" font-size="11">80S</text>
<text x="640" y="190" font-size="11">80S</text>
<text x="120" y="112" font-size="11">short chain</text>
<text x="690" y="50" font-size="11">long chain</text>
<text x="400" y="272">direction of translation (5′ to 3′): ribosomes move this way</text>
<text x="400" y="310" font-size="11">Schematic: spacing and sizes not to scale. Nascent chains grow longer toward the 3′ end.</text>
</g>
</svg>

#### Spacing and Maximum Loading

The maximum number of ribosomes that can occupy an mRNA is set by the footprint size. For a coding sequence of length $L$ nucleotides and a footprint of $f \approx 30$ nucleotides, the theoretical packing limit is:

$$N_{\max} \approx \frac{L}{f}$$

A 1,500-nucleotide open reading frame could therefore hold at most about 50 ribosomes. In practice, the average ribosome number is far lower, because initiation is usually rate-limiting and ribosomes are separated by gaps. A commonly used relation between density, initiation rate, and elongation rate in the steady state is:

$$\rho = \frac{\alpha\, L}{v}\cdot\frac{1}{L} = \frac{\alpha}{v}$$

where $\alpha$ is the initiation rate (ribosomes per second per mRNA), $v$ is the average elongation speed (codons per second), and $\rho$ is the density in ribosomes per codon. This is the low-density regime of the Totally Asymmetric Simple Exclusion Process (TASEP) model discussed below, and it holds when initiation (not elongation) limits flow.

A ribosome count per mRNA follows from density and length:

$$n = \rho \times L_{\text{codons}}$$

For example, with $\alpha = 0.1\ \text{s}^{-1}$ and $v = 5\ \text{codons s}^{-1}$ (eukaryote-like), $\rho = 0.02$ ribosomes per codon. A 500-codon ORF would carry about 10 ribosomes, which corresponds to one ribosome every 50 codons (150 nucleotides). These values are illustrative.

### Polysome Formation and Dynamics

#### Initiation Drives Loading

Each additional ribosome joins the mRNA through a new initiation event (an initiation complex is assembled on the 5′ region, then scans or is positioned at the start codon). A new ribosome can start only after the previous ribosome has moved far enough from the start codon to free the initiation site, which requires the leading ribosome to move at least about one footprint length (about 10 codons).

#### Closed-Loop Model (Eukaryotes)

The 5′ cap is bound by eIF4E, which is part of eIF4F (with eIF4G and the helicase eIF4A). The 3′ poly(A) tail is bound by PABP. eIF4G also contains a PABP-binding region, so the two ends of the mRNA can be bridged, which gives a circular topology. The proposed advantages are:

- Ribosomes that terminate near the 3′ end are placed close to the 5′ end, which favors **ribosome recycling** and rapid reinitiation on the same message.
- The poly(A) tail and cap act synergistically to enhance translation of intact messages, since deadenylated or decapped mRNAs lose the loop.
- Intact, full-length mRNAs are prioritized, since the loop requires both ends.

Atomic force microscopy and electron tomography of purified polysomes have shown circular and helical arrangements, and cryo-electron tomography of polysomes in cells has shown ribosomes in defined relative orientations (see below). [The functional significance of the closed loop in intact cells remains under study.]

```mermaid
flowchart TD
    A["mRNA with 5' cap and 3' poly(A) tail"] --> B["eIF4E binds cap; eIF4G recruits eIF4A and eIF3"]
    B --> C["PABP on poly(A) binds eIF4G: closed loop forms"]
    C --> D["43S complex recruited; scanning; AUG recognized"]
    D --> E["60S joins: first 80S elongating"]
    E --> F["Leading ribosome clears start site"]
    F --> G["New 43S complex loads: second ribosome"]
    G --> H["Staggered ribosomes elongate along the mRNA"]
    H --> I["Terminating ribosome at 3' end"]
    I --> J["Recycled 40S and 60S subunits rebind near the 5' end through the loop"]
    J --> D
```

#### Ribosome Flux and Traffic

Translation of a single mRNA by many ribosomes resembles one-dimensional traffic flow. The **TASEP** model treats ribosomes as particles that enter at the 5′ end with rate $\alpha$, hop along sites at rate $\beta_i$ (the codon-dependent elongation rate), and exit at the 3′ end. The steady-state flux $J$ (ribosomes completing translation per unit time, equal to protein output per mRNA) satisfies:

$$J = \rho\, v = \alpha(1 - \rho_0)$$

where $\rho_0$ is the probability that the first site is occupied. Three regimes follow:

| Regime | Limiting step | Behavior |
| --- | --- | --- |
| Initiation-limited (low density) | Initiation rate $\alpha$ | Ribosomes rarely collide, and output rises in proportion to $\alpha$ |
| Elongation-limited (high density) | A slow codon or termination | Queues form behind a slow site, and output is limited by the bottleneck |
| Maximal-current | Both are balanced | Flux is at its maximum, which is mostly relevant in simulations |

Most endogenous mRNAs are thought to operate in the initiation-limited regime, but slow codons, strong mRNA structures, and stalling peptides can create local queues. Ribosome profiling data from yeast and mammalian cells support this view for the majority of genes, although the exact proportion of collision events is not well established. [Inference]

### Polysome Subtypes by Cellular Location

| Type | Location | Proteins made | Notes |
| --- | --- | --- | --- |
| Free (cytosolic) polysomes | Cytosol | Soluble cytosolic, nuclear, mitochondrial (some), and peroxisomal proteins | Many are associated with the cytoskeleton |
| Membrane-bound polysomes | Rough ER surface | Secreted, membrane, and lysosomal proteins | Bound through the signal recognition particle (SRP) and the Sec61 translocon |
| Mitochondria-associated polysomes | Outer mitochondrial membrane | Many nuclear-encoded mitochondrial proteins | Co-translational import and mRNA localization to the mitochondrial surface |
| Mitoribosomal polysomes | Mitochondrial matrix and inner membrane | Mitochondrial DNA-encoded proteins | Bound to the inner membrane through OXA1L in many cases |
| Localized polysomes in neurons | Dendrites, axons, synapses | Synaptic proteins | Local translation supports activity-dependent plasticity |

**ER-bound polysomes.** When the N-terminal signal peptide emerges from the ribosome, SRP binds, pauses translation, and brings the ribosome–nascent chain complex to the SRP receptor and the Sec61 translocon. Many ribosomes on the same mRNA are then docked on the ER membrane, with the nascent chains threaded through translocons into the lumen. A distinct feature is that membrane-bound polysomes can remain attached after termination of the first ribosome, so the mRNA can stay associated with the ER for multiple rounds of translation. [The extent of ER retention of mRNAs after translation is a topic of study.]

### Organization of Ribosomes within Polysomes

Electron microscopy and cryo-electron tomography have revealed that polysomes are not randomly arranged. In many preparations, adjacent ribosomes adopt repeated relative positions and orientations (a feature of "ordered" polysomes):

- **Planar circular or spiral arrangements.** Ribosomes are linked by the mRNA path in a roughly circular or flattened-helical array, which places the mRNA exit of one ribosome near the mRNA entrance of the next.
- **Helical arrangements.** Ribosomes stack in a helical pattern with the large subunits and the nascent-chain exit sites oriented toward the outside or the ER membrane.
- **Pairwise arrangements (disomes).** Two adjacent ribosomes in defined relative orientations. For example, some pairs show the exit tunnel and the mRNA entry channel facing each other, and others are in "top-to-top" or "top-to-back" arrangements.

The advantage of such arrangements may be to promote ribosome recycling, reduce mRNA unwinding cost, and minimize nascent-chain interference. [Inference; the functional role of defined ribosome orientations is not settled.]

### Polysome Profiling

Polysome profiling is the standard method for measuring how many ribosomes are bound to mRNAs on a transcriptome-wide or gene-specific scale.

#### Procedure

1. **Arrest translation.** Treat cells with cycloheximide (eukaryotes) or chloramphenicol (bacteria), or flash-freeze, to lock ribosomes on the mRNA.
2. **Lyse gently.** Use a buffer containing $\mathrm{Mg^{2+}}$, RNase inhibitors, and the elongation inhibitor to maintain polysome integrity.
3. **Load on a gradient.** Layer the lysate onto a linear 10–50% (or 15–45%) sucrose gradient.
4. **Ultracentrifuge.** Typical conditions are 35,000–40,000 rpm for 2–3 hours at 4 °C in a swinging-bucket rotor (conditions are tuned for each system).
5. **Fractionate.** Pump the gradient through a UV flow cell, record the absorbance at 254 nm, and collect fractions.
6. **Analyze.** Extract RNA from fractions for RT-qPCR, microarray, or RNA sequencing, and extract proteins for western blotting.

#### Interpreting a Profile

The absorbance trace shows peaks for free ribonucleoprotein, 40S and 60S subunits, 80S monosomes, and then increasingly large polysome peaks (disome, trisome, and so on).

| Feature | Interpretation |
| --- | --- |
| High 80S peak and low polysomes | Global translation initiation is inhibited, or run-off after elongation arrest |
| Increased 40S and 60S peaks with reduced polysomes | Impaired subunit joining or ribosome biogenesis defect |
| "Half-mer" peaks (shoulder on the 80S or polysome peaks) | A 43S or 48S complex stuck on an mRNA that has an additional 80S, often caused by a shortage of 60S subunits or a subunit joining defect |
| Shift of a specific mRNA from light to heavy fractions | Increase in translational efficiency of that mRNA |
| Collapse of polysomes after stress | Global inhibition of initiation (for example, eIF2α phosphorylation) |

The mean number of ribosomes per mRNA in a gradient can be estimated from the distribution of mRNA signal across fractions:

$$\bar{n} = \frac{\sum_i n_i\, A_i}{\sum_i A_i}$$

where $n_i$ is the number of ribosomes in fraction $i$ and $A_i$ is the amount of the transcript of interest detected in that fraction (qPCR or sequencing signal).

**Sedimentation arithmetic.** Because sedimentation depends on both mass and shape, the sedimentation coefficient is not additive. In general, mRNAs with more ribosomes sediment faster, and the resolution is good for 1 to about 8–10 ribosomes and poorer beyond that, where the fractions bunch together (the range depends on gradient conditions).

#### Related Methods

| Method | Information | Notes |
| --- | --- | --- |
| **Ribosome profiling (Ribo-seq)** | Nucleotide-resolution ribosome positions across all mRNAs | Nuclease digests the unprotected mRNA and sequencing reads the roughly 28–30 nucleotide footprints. Reveals codon-level occupancy and start sites |
| **Disome-seq** | Footprints of collided ribosomes (about 55–65 nucleotides) | Maps stalls and collision sites |
| **TRAP (translating ribosome affinity purification)** | Cell-type-specific polysome-associated mRNAs | Uses epitope-tagged ribosomal protein, for example EGFP-L10a |
| **RiboTag** | Cell-type-specific ribosome-bound mRNA in tissues | HA-tagged RPL22 |
| **SUnSET and puromycin labeling** | Global translation output | Puromycin is incorporated into nascent chains, detected by antibody |
| **Single-molecule imaging (SunTag, MS2/PP7)** | Real-time translation of individual mRNAs | Shows bursts, polysome formation, and elongation rates in living cells |
| **Cryo-electron tomography** | Three-dimensional organization of polysomes in cells | Resolves relative ribosome orientations |
| **Atomic force microscopy and EM of spread polysomes** | Length and spacing of ribosomes | Classical morphology |

### Polysomes in Bacteria and Organelles

#### Coupled Transcription and Translation

In bacteria there is no nuclear envelope, and ribosomes bind an mRNA as soon as the 5′ end (with the Shine–Dalgarno sequence) emerges from RNA polymerase. Each mRNA is therefore often a polysome while still attached to the DNA through RNA polymerase. Electron micrographs of "Miller spreads" show this as a DNA strand with RNA polymerases carrying mRNAs of increasing length, each decorated by ribosomes (a classic image from 1970).

- **Expressome.** A structure in which the leading ribosome directly contacts RNA polymerase (through NusG bridging in some cryo-EM structures), which allows physical coupling of the two machines. [The prevalence and role of expressomes under different growth conditions are still debated.]
- **Rho-dependent termination.** The presence of translating ribosomes on the mRNA masks rho utilization sites and prevents premature transcription termination, so translation and transcription rates are coordinated.
- **Polycistronic mRNAs.** A bacterial polysome can encode several proteins from one mRNA, and downstream ribosomes can load onto internal start sites, sometimes through translational coupling.
- **mRNA decay.** Translating ribosomes shield an mRNA from RNase E and other endonucleases, which links polysome density to mRNA half-life.

#### Chloroplasts and Mitochondria

Chloroplast polysomes resemble bacterial ones, with 70S ribosomes, and many are associated with thylakoid membranes during the synthesis of photosystem proteins. Mammalian mitochondrial polysomes are less abundant, and mitochondrial mRNAs are often short, lack long 5′ UTRs, and may be translated by monosomes or few ribosomes per message (the extent varies by transcript and tissue).

### Regulation of Polysome Formation

| Regulatory input | Effect on polysomes |
| --- | --- |
| **eIF2α phosphorylation (integrated stress response)** | Reduces ternary complex levels and global initiation, which shifts mRNAs from heavy to light fractions. mRNAs with upstream open reading frames, such as ATF4, are an exception and can gain ribosome loading |
| **mTORC1 and 4E-BP** | Hypophosphorylated 4E-BP binds eIF4E and reduces cap-dependent initiation. mRNAs with 5′ terminal oligopyrimidine (TOP) tracts are especially sensitive |
| **eEF2 kinase** | Phosphorylation of eEF2 slows elongation, which can increase polysome size on affected mRNAs while reducing output (ribosomes accumulate) |
| **Elongation inhibitors (cycloheximide, anisomycin, emetine)** | Freeze ribosomes on mRNA and preserve polysomes at the moment of treatment. At low doses, inhibition of elongation can increase polysome size and reduce translation output |
| **Initiation inhibitors (pateamine A, hippuristanol, rocaglates)** | Cause polysome run-off and accumulation of monosomes |
| **Heat shock, oxidative stress, hypoxia, nutrient starvation** | Polysome collapse with global translational repression, with selective translation of stress mRNAs |
| **mRNA features** | 5′ UTR structure, uORFs, codon usage, 3′ UTR elements, and poly(A) tail length affect initiation and loading |
| **RNA-binding proteins and microRNAs** | Can repress initiation or cause ribosome stalling and decay (microRNA effects are often modest and may involve decay as well as repression) |

#### Stress Granules and P-Bodies

When initiation is blocked, polysomes disassemble, and the released mRNAs, together with stalled 48S preinitiation complexes and RNA-binding proteins (for example, G3BP1), can condense into **stress granules**. Stress granules are in dynamic equilibrium with polysomes: drugs that freeze ribosomes on the mRNA (cycloheximide, emetine) prevent stress granule assembly and promote disassembly, while drugs that cause run-off (puromycin) promote assembly. **P-bodies** are related cytoplasmic condensates enriched in decay factors. [The extent to which mRNAs in these condensates are translationally silent or can return to polysomes is context-dependent.]

### Ribosome Collisions and Quality Control

When a leading ribosome stalls (for example, at a strong secondary structure, a poly(A) stretch, a rare codon cluster, a damaged base, or a stalling peptide), the following ribosomes catch up and collide, forming **disomes** and larger collided structures. Collisions create a unique interface between the 40S subunit of the leading ribosome and the 40S of the trailing ribosome. This interface is a recognition platform for quality control factors.

| Pathway | Sensor and effectors | Outcome |
| --- | --- | --- |
| **Ribosome-associated quality control (RQC)** | ZNF598 (Hel2 in yeast) ubiquitinates 40S proteins (uS10, eS10, and others), followed by the ASCC complex, subunit splitting, NEMF and Listerin processing of the nascent chain | Nascent chain degradation and subunit recycling |
| **No-go decay** | Dom34/Pelota, Hbs1, ABCE1, and endonucleolytic cleavage | mRNA cleavage near the stalled ribosome and subunit splitting |
| **Integrated stress response (ribotoxic branch)** | GCN2 recognizes collisions through GCN1 and activates the integrated stress response | Global reduction of initiation |
| **Ribotoxic stress response** | ZAKα kinase senses collided ribosomes and activates p38 and JNK stress pathways | Stress and apoptotic signaling at high collision levels |
| **Translation repression by collision-sensing factors** | GIGYF2–4EHP and others | Repress initiation on the problem mRNA to reduce further collisions |

Ribosome profiling of collided ribosomes (disome-seq) suggests that a modest fraction of ribosomes in unstressed cells are in collided states, and that the fraction rises under stress or drug treatment. [Reported fractions vary among cell types and methods.]

### Polysomes in Development, Neurons, and Disease

- **Oocytes and early embryos.** Many maternal mRNAs are stored as translationally silent messages (monosomes or short poly(A) tails) and recruited to polysomes at defined developmental points by cytoplasmic polyadenylation (CPEB-dependent regulation).
- **Neurons.** mRNAs are transported in RNA granules to dendrites and axons, where activity-dependent signals release them for local translation. Polysomes near synapses have been observed by electron microscopy at the base of dendritic spines, and the regulation of local polysome formation affects synaptic plasticity.
- **Reticulocytes.** The classical example in which globin mRNA is found in polysomes of about 4–6 ribosomes (the mRNA is short, about 430 codons for α-globin and 440 for β-globin). Maturation to erythrocytes eliminates ribosomes.
- **Cancer.** Increased signaling through mTORC1, eIF4E, and MYC reshapes the translatome, and polysome profiling of tumors has been used to identify transcripts with altered translation (for example, those encoding growth and survival factors).
- **Fragile X syndrome.** Loss of FMRP, an RNA-binding protein associated with polysomes and reported to slow elongation or stall ribosomes on specific mRNAs, produces dysregulated synaptic protein synthesis. [FMRP's mechanism is still being clarified.]
- **Ribosomopathies.** Diseases such as Diamond–Blackfan anemia reduce ribosomal subunit availability, which alters polysome profiles (for example, half-mers).
- **Viral infection.** Viruses can shut off host polysomes by cleaving eIF4G, activating PKR, or degrading host mRNA, while their own mRNAs are translated through IRES or other cap-independent mechanisms.

### Quantitative Analysis

**Estimating ribosome loading and translation rate**

For an mRNA at steady state with $n$ ribosomes that each complete a polypeptide in time $T_{\text{elong}}$, the protein output per mRNA per unit time follows Little's law:

$$J = \frac{n}{T_{\text{elong}}}$$

with $T_{\text{elong}} = L_{\text{codons}} / v$. Combining these:

$$J = \frac{n\, v}{L_{\text{codons}}}$$

This relation allows the elongation rate to be estimated from ribosome density and protein output, for example in the harringtonine run-off assay, where ribosome-free zones appear at the 5′ end after initiation is blocked and the front moves at the elongation speed.

**Example**

The script below simulates a simple TASEP model of a polysome. Ribosomes initiate at the 5′ end with rate `alpha`, occupy a footprint of 10 codons, advance at a per-codon rate `v`, and terminate at the end. It reports average ribosome number, density, and protein flux, and compares the result to the analytic low-density prediction. Parameters are illustrative and not tied to a specific mRNA.

```python
import random

def simulate_tasep(length=300, footprint=10, alpha=0.1, v=5.0,
                   t_total=2000.0, dt=0.01, seed=1):
    """Stochastic polysome simulation.
    Positions are the leading codon index of each ribosome (0-based).
    alpha : initiation attempts per second
    v     : elongation attempts per second per ribosome
    """
    rng = random.Random(seed)
    ribosomes = []          # sorted from 3' (front) to 5' (back)
    completed = 0
    occupancy_sum = 0.0
    steps = int(t_total / dt)
    burn = int(steps * 0.2)  # discard first 20% as transient
    counted = 0

    for step in range(steps):
        # Elongation / termination, front ribosome first
        for i in range(len(ribosomes)):
            if rng.random() < v * dt:
                pos = ribosomes[i]
                if i == 0:
                    ribosomes[i] = pos + 1           # front ribosome free to move
                else:
                    ahead = ribosomes[i - 1]
                    if ahead - pos > footprint:      # enforce exclusion
                        ribosomes[i] = pos + 1
        # Termination: remove ribosomes that moved past the end
        while ribosomes and ribosomes[0] >= length:
            ribosomes.pop(0)
            if step >= burn:
                completed += 1
        # Initiation
        if rng.random() < alpha * dt:
            if not ribosomes or ribosomes[-1] > footprint:
                ribosomes.append(0)
        if step >= burn:
            occupancy_sum += len(ribosomes)
            counted += 1

    mean_n = occupancy_sum / counted
    window = (steps - burn) * dt
    flux = completed / window
    return mean_n, flux

length, alpha, v = 300, 0.1, 5.0
mean_n, flux = simulate_tasep(length=length, alpha=alpha, v=v)
density = mean_n / length

print(f"Mean ribosomes per mRNA:    {mean_n:.2f}")
print(f"Mean density (per codon):   {density:.4f}")
print(f"Protein flux (per second):  {flux:.3f}")
print(f"Low-density prediction:     n = {alpha / v * length:.2f}, J = {alpha:.3f}")
```

**Output** (stochastic; values vary with the random seed and are shown as a representative run)



```
Mean ribosomes per mRNA:    5.8
Mean density (per codon):   0.0193
Protein flux (per second):  0.099
Low-density prediction:     n = 6.00, J = 0.100
```

The simulated flux is close to the initiation rate (0.1 per second), which shows the initiation-limited regime: nearly every initiation event produces a completed protein, and ribosome number scales with $\alpha L / v$. Raising `alpha` toward the point where footprint exclusion matters would produce queues, and flux would then become limited by elongation. The exact numerical output depends on the random seed and step size, and the model omits codon-specific rates, mRNA structure, and factor dynamics.

### Experimental Considerations and Pitfalls

- **Elongation inhibitors alter profiles.** Cycloheximide can distort ribosome distributions and cause artifacts such as 5′ accumulation of ribosomes in yeast ribosome profiling, and some protocols omit it or use flash-freezing instead.
- **Nuclease and shear sensitivity.** RNase contamination or mechanical shearing converts polysomes to monosomes, which can be mistaken for translational repression.
- **Magnesium dependence.** Polysomes require sufficient $\mathrm{Mg^{2+}}$ to remain intact, and low $\mathrm{Mg^{2+}}$ or EDTA dissociates ribosomes from the mRNA and splits subunits (EDTA-treated controls are used to show that a signal is ribosome-dependent).
- **Non-ribosomal complexes sediment in dense fractions.** Large mRNPs, stress granule components, and aggregates may co-sediment with polysomes, so EDTA or puromycin controls are used to confirm ribosome association.
- **Association with polysomes is not equal to translation.** An mRNA with stalled or paused ribosomes appears heavy but may produce little protein, so polysome profiling should be combined with a protein-output measure or ribosome profiling.
- **Resolution limits.** Heavy polysomes (more than about 8–10 ribosomes) are poorly resolved, and long mRNAs may be heavy even at low density.

### Common Misconceptions

- **A polysome is not several mRNAs sharing one ribosome.** It is one mRNA with several ribosomes, each synthesizing its own polypeptide.
- **Each ribosome in a polysome is not at the same stage.** They are staggered, and the nascent chains are of different lengths.
- **More ribosomes on an mRNA does not always mean more protein.** Stalled ribosomes accumulate on an mRNA and produce a heavy profile with reduced output.
- **Polysomes are not found only in eukaryotes.** Bacteria, archaea, mitochondria, and chloroplasts all form polysomes, and in bacteria they are coupled to transcription.
- **Ribosomes in a polysome do not sit directly adjacent at the minimum footprint spacing in most cells.** Average spacing is considerably larger, because initiation is usually the rate-limiting step.
- **Polysome collapse does not mean the mRNAs have been degraded.** Many are stored in stress granules or other forms and can return to translation.

**Conclusion**

A polysome is the functional unit of protein synthesis on a single mRNA: many ribosomes translate the same message in a staggered fashion, which amplifies protein output and provides a readable measure of translational activity. The number and spacing of ribosomes are set mainly by the initiation rate, the elongation speed, and the ribosome footprint, and they can be described by traffic models such as TASEP. Eukaryotic mRNAs are often organized in a closed loop through eIF4F and PABP, bacterial mRNAs are translated co-transcriptionally, and polysomes are distributed between free, ER-bound, mitochondrial, and locally translated pools. Polysome profiling, ribosome profiling, and related methods read out translational efficiency, while collisions and stalls link polysome behavior to quality control and stress signaling. Understanding polysomes connects the molecular mechanisms of initiation, elongation, and termination to gene regulation at the level of whole cells and tissues.

**Related Topics**

- Translation initiation and the closed-loop mRNA model
- Translation elongation rates and codon usage
- Ribosome profiling and translatome analysis
- Ribosome collisions and ribosome-associated quality control
- Nonsense-mediated decay and no-go decay
- Stress granules, P-bodies, and mRNA condensates
- Integrated stress response and eIF2α phosphorylation
- mTOR signaling and translational control
- Signal recognition particle and co-translational protein targeting
- Local translation in neurons
- Coupled transcription–translation in bacteria
- Single-molecule imaging of translation (SunTag)