## Prokaryotic and Eukaryotic Translation Differences


Translation is the process by which a ribosome decodes a messenger RNA (mRNA) codon by codon, using aminoacyl-tRNAs to assemble a polypeptide. It proceeds through initiation, elongation, termination, and ribosome recycling. The core chemistry is conserved across all life: the ribosomal RNA (rRNA) catalyzes peptide bond formation, and GTP-dependent factors drive each step. The two domains differ in ribosome composition, mRNA recognition, the number and complexity of factors, cellular organization, regulation, and drug sensitivity. This reference covers bacteria (prokaryotes) and eukaryotes, with brief notes on archaea and organelles.

---

### Overview

**Key Points**

- Bacteria have 70S ribosomes (30S + 50S subunits). Eukaryotic cytosolic ribosomes are 80S (40S + 60S) and are larger, with more rRNA and protein.
- The catalytic peptidyl transferase center (PTC) is built of rRNA in both domains, so the ribosome is a ribozyme.
- Bacterial initiation uses direct mRNA recruitment through the Shine-Dalgarno (SD) sequence and the initiator fMet-tRNA$^{\text{fMet}}$ with 3 initiation factors (IF1, IF2, IF3). Eukaryotic initiation uses the 5' cap, a scanning mechanism, and unformylated Met-tRNA$_i^{\text{Met}}$ with at least 12 initiation factors (eIFs).
- Bacterial mRNAs are frequently polycistronic. Most eukaryotic mRNAs are monocistronic.
- Bacterial transcription and translation are physically and kinetically coupled in the cytoplasm. In eukaryotes, transcription and mRNA processing occur in the nucleus, and translation occurs after export.
- Elongation is mechanistically similar (EF-Tu/eEF1A, EF-G/eEF2), but eukaryotes add features such as diphthamide on eEF2, hypusine on eIF5A, and fungal eEF3.
- Termination uses two codon-specific class I release factors (RF1, RF2) in bacteria and a single omnipotent factor (eRF1) in eukaryotes.
- These differences underpin selective antibiotic toxicity, recombinant expression design, and stress-response regulation.

---

### Cellular Context and Coupling

#### Spatial organization

| Aspect | Bacteria | Eukaryotes |
| --- | --- | --- |
| Compartment | Single cytoplasmic compartment (nucleoid not membrane-bound) | Nucleus separates transcription from cytosolic translation |
| mRNA processing | None for most genes (no splicing in most bacterial genes) | 5' capping, splicing, 3' cleavage and polyadenylation, nuclear export |
| Coupling | Ribosomes load onto nascent mRNA while RNA polymerase (RNAP) is still transcribing | Uncoupled in space and time (cytosolic translation after export) |
| Membrane protein targeting | SRP (4.5S RNA + Ffh) to the SecYEG translocon at the inner membrane | SRP (7SL RNA + SRP54) to the Sec61 translocon at the endoplasmic reticulum |
| Ribosome biogenesis | Cytoplasmic, co-transcriptional | Nucleolar (RNA polymerase I transcribes most rRNA), then nuclear export |

#### Transcription-translation coupling

In bacteria, a leading ribosome can follow closely behind RNAP. Structural studies of a transcription-translation complex called the expressome describe a physical link between RNAP, the transcription factor NusG, and the ribosome. Coupling has several consequences:

- Translation can influence transcription elongation, pausing, and Rho-dependent termination.
- Regulatory mechanisms such as transcriptional attenuation (for example, the *trp* operon leader) depend on the ribosome's position on the nascent mRNA.
- Bacterial mRNA is often degraded rapidly. Half-lives are typically on the order of minutes, and behavior varies by species and condition.

In eukaryotes, mRNA must be processed and exported, and mRNAs generally persist longer (often hours; values vary by transcript and cell type). Eukaryotes also have surveillance pathways such as nonsense-mediated decay (NMD), which couples translation termination to exon-junction complex status.

---

### Ribosome Architecture

The sedimentation coefficient (Svedberg unit, $S$) is defined by the sedimentation velocity $v$ per unit centrifugal field:

$$s = \frac{v}{\omega^{2} r}$$

where $\omega$ is the angular velocity and $r$ is the radial distance from the rotor axis. Because $s$ depends on both mass and shape, S values are not additive: $30\,\text{S} + 50\,\text{S} \neq 80\,\text{S}$, and the assembled bacterial ribosome sediments at 70S. Likewise, $40\,\text{S} + 60\,\text{S}$ yields an 80S ribosome.

| Property | Bacterial 70S (*E. coli*) | Eukaryotic cytosolic 80S (human) |
| --- | --- | --- |
| Small subunit | 30S | 40S |
| Large subunit | 50S | 60S |
| Small-subunit rRNA | 16S (~1,540 nt) | 18S (~1,870 nt) |
| Large-subunit rRNA | 23S (~2,900 nt), 5S (~120 nt) | 28S (~5,070 nt), 5.8S (~156 nt), 5S (~120 nt) |
| Ribosomal proteins | ~54 (about 21 small, 33 large) | ~80 (about 33 small, 47 large) |
| Approximate mass | ~2.5 MDa | ~4.3 MDa (yeast is smaller, ~3.3 MDa) |
| rRNA expansion segments | Minimal | Extensive, especially in 28S/18S |
| Peptidyl transferase center | 23S rRNA | 28S rRNA (conserved core) |
| Decoding center | 16S rRNA | 18S rRNA |

Values are approximate and vary by species.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-labelledby="ribosomeTitle">
<title id="ribosomeTitle">Ribosome Composition: 70S vs 80S (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Ribosome Composition: 70S vs 80S (svg_diagram)</text>
<line x1="380" y1="45" x2="380" y2="398" stroke="#999999" stroke-dasharray="5,4" />
<text x="190" y="66" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#222222">Bacterial 70S (~2.5 MDa)</text>
<ellipse cx="190" cy="125" rx="105" ry="45" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="190" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">50S</text>
<ellipse cx="190" cy="198" rx="78" ry="32" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="190" y="205" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">30S</text>
<line x1="60" y1="245" x2="320" y2="245" stroke="#e31a1c" stroke-width="3" />
<text x="190" y="263" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">mRNA (often polycistronic; 5' to 3')</text>
<text x="190" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">50S: 23S rRNA (~2,900 nt) + 5S rRNA (~120 nt)</text>
<text x="190" y="306" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">+ ~33 ribosomal proteins</text>
<text x="190" y="326" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">30S: 16S rRNA (~1,540 nt) + ~21 proteins</text>
<text x="190" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Initiator: fMet-tRNAfMet</text>
<text x="190" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">mRNA entry: Shine-Dalgarno pairing</text>
<text x="190" y="382" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Initiation factors: IF1, IF2, IF3</text>
<text x="570" y="66" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#222222">Eukaryotic 80S (~4.3 MDa, human)</text>
<ellipse cx="570" cy="125" rx="122" ry="50" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="570" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">60S</text>
<ellipse cx="570" cy="203" rx="92" ry="35" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="570" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">40S</text>
<line x1="430" y1="250" x2="710" y2="250" stroke="#e31a1c" stroke-width="3" />
<text x="570" y="268" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">mRNA (5' cap, poly(A) tail; mostly monocistronic)</text>
<text x="570" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">60S: 28S rRNA (~5,070 nt) + 5.8S rRNA (~156 nt)</text>
<text x="570" y="306" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">+ 5S rRNA (~120 nt) + ~47 proteins</text>
<text x="570" y="326" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">40S: 18S rRNA (~1,870 nt) + ~33 proteins</text>
<text x="570" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Initiator: Met-tRNAi (unformylated)</text>
<text x="570" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">mRNA entry: 5' cap + scanning (Kozak)</text>
<text x="570" y="382" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Initiation factors: eIF1, 1A, 2, 3, 4F, 5, 5B ...</text>
<text x="380" y="418" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-style="italic" fill="#555555">Values are approximate; S values are not additive.</text>
</svg>

#### Ribosome sites

Both ribosome types have three tRNA-binding sites, the A (aminoacyl), P (peptidyl), and E (exit) sites. The mRNA decoding center lies in the small subunit and the PTC lies in the large subunit. The nascent chain exits through a tunnel in the large subunit. Antibiotic binding at or near the PTC and the exit tunnel differs between the two ribosome types and is the basis for selective toxicity.

---

### Initiation

#### Bacterial initiation

Bacterial initiation assembles a 30S initiation complex on the mRNA:

1. **30S preparation.** IF3 binds the 30S subunit and prevents premature association with 50S. IF1 binds the A site.
2. **mRNA recruitment.** A purine-rich Shine-Dalgarno sequence (consensus AGGAGG, core GGAGG) located about 5-9 nucleotides upstream of the start codon base-pairs with the anti-Shine-Dalgarno sequence at the 3' end of 16S rRNA (5'-CCUCC-3'). Ribosomal protein S1 helps unfold structured 5' regions.
3. **Initiator tRNA delivery.** IF2-GTP delivers fMet-tRNA$^{\text{fMet}}$ directly to the P site. The initiator tRNA is formylated by methionyl-tRNA formyltransferase using 10-formyltetrahydrofolate.
4. **50S joining.** The 50S subunit joins, IF3 is released, and IF2 hydrolyzes GTP. IF1 and IF2 dissociate, leaving a 70S initiation complex.

Typical features:

- Start codons in *E. coli* are approximately 83% AUG, 14% GUG, and 3% UUG.
- Leaderless mRNAs, which begin at or very near the start codon without an SD, exist in bacteria and are common in some species and in archaea.
- Polycistronic mRNAs contain multiple open reading frames (ORFs), each with its own SD-AUG. Neighboring cistrons can be translationally coupled through ribosome reinitiation or the unfolding of mRNA structure by an upstream translating ribosome.
- After synthesis begins, peptide deformylase removes the formyl group and methionine aminopeptidase may remove the N-terminal Met.

```mermaid
flowchart TD
    A["30S subunit + IF1 + IF3"] --> B["mRNA binds via Shine-Dalgarno pairing with 16S rRNA"]
    B --> C["IF2-GTP delivers fMet-tRNAfMet to the P site"]
    C --> D["30S initiation complex"]
    D --> E["50S subunit joins; IF3 released"]
    E --> F["IF2 hydrolyzes GTP; IF1 and IF2 released"]
    F --> G["70S initiation complex ready for elongation"]
```

#### Eukaryotic initiation

Eukaryotic initiation uses a cap-dependent scanning mechanism:

1. **43S pre-initiation complex (PIC) formation.** The 40S subunit binds eIF1, eIF1A, eIF3, eIF5, and the ternary complex (TC) of eIF2-GTP and Met-tRNA$_i^{\text{Met}}$.
2. **mRNA activation.** The eIF4F complex binds the 5' m$^7$G cap. eIF4E binds the cap, eIF4G is a scaffold, and eIF4A is an ATP-dependent DEAD-box RNA helicase aided by eIF4B/eIF4H. Poly(A)-binding protein (PABP) interacts with eIF4G to form a "closed-loop" mRNA.
3. **Attachment and scanning.** The 43S complex is recruited near the cap and scans 5' to 3'. Scanning in a structured 5' UTR requires ATP-dependent helicase activity.
4. **Start codon recognition.** An AUG in a favorable Kozak context (vertebrate consensus gccRccAUGG, where R is a purine, with a purine at position $-3$ and G at $+4$ relative to the A of AUG as $+1$) triggers a conformational change. eIF1 is displaced, and eIF5 stimulates GTP hydrolysis by eIF2.
5. **Subunit joining.** eIF5B-GTP (the homolog of bacterial IF2) promotes 60S joining. After GTP hydrolysis, eIF5B and eIF1A dissociate, yielding an 80S initiation complex. eIF6 binds 60S in the cytoplasm to prevent premature subunit association.
6. **Factor recycling.** The guanine nucleotide exchange factor eIF2B regenerates eIF2-GTP from eIF2-GDP.

Typical features:

- The initiator Met-tRNA$_i^{\text{Met}}$ is not formylated.
- AUG is the dominant start codon. Non-AUG initiation (for example, at CUG) occurs in specific contexts.
- A strong-context upstream AUG may capture most scanning ribosomes. Leaky scanning allows some to bypass weak-context start codons.
- Most eukaryotic mRNAs are monocistronic. Downstream ORFs are typically translated only by reinitiation, internal ribosome entry sites (IRESs), or other special mechanisms.
- IRES elements (for example, from picornaviruses and hepatitis C virus, and in some cellular mRNAs) permit cap-independent initiation. The mechanism and factor requirements differ by IRES class.

```mermaid
flowchart TD
    A["40S + eIF1 + eIF1A + eIF3 + eIF5"] --> B["Ternary complex eIF2-GTP-Met-tRNAi joins: 43S PIC"]
    C["mRNA 5' cap + eIF4F (eIF4E, eIF4G, eIF4A) + PABP"] --> D["48S PIC: 43S attaches near the cap"]
    B --> D
    D --> E["Scanning 5' to 3' for AUG in Kozak context"]
    E --> F["Start codon recognition: eIF1 release, eIF2-GTP hydrolysis"]
    F --> G["eIF5B-GTP promotes 60S joining"]
    G --> H["80S initiation complex; eIF5B-GDP and eIF1A released"]
```

#### Initiator tRNA features

Initiator tRNAs have distinctive structural features:

- Bacterial tRNA$^{\text{fMet}}$ has an unpaired C1-A72 mismatch, a determinant for formylation that also disfavors binding to EF-Tu, and three consecutive G-C base pairs in the anticodon stem that help P-site binding.
- Eukaryotic tRNA$_i^{\text{Met}}$ has its own identity elements (for example, in the acceptor stem and T-loop) that prevent binding to eEF1A and favor eIF2 binding.

#### Conserved factor families

| Function | Bacteria | Eukaryotes |
| --- | --- | --- |
| Binds A site / stabilizes initiation | IF1 | eIF1A |
| Initiator tRNA delivery (GTPase) | IF2 | eIF2 (tRNA delivery) and eIF5B (subunit joining) |
| Start site fidelity / anti-association | IF3 (functionally analogous) | eIF1 (fidelity), eIF6 (60S anti-association) |
| mRNA unwinding | S1 protein (ribosomal protein) | eIF4A/eIF4B/eIF4H (ATP-dependent) |
| mRNA recruitment | SD:anti-SD pairing | eIF4F + eIF3 + PABP |

IF1/eIF1A and IF2/eIF5B are homologous. IF3 and eIF1 are best described as functionally related rather than strictly homologous.

#### Initiation summary table

| Feature | Bacteria | Eukaryotes |
| --- | --- | --- |
| mRNA recognition | SD:anti-SD base pairing | 5' cap recognition, scanning, Kozak context |
| Initiator | fMet-tRNA$^{\text{fMet}}$ | Met-tRNA$_i^{\text{Met}}$ |
| Initiation factors | 3 (IF1, IF2, IF3) | 12 or more (eIF1, 1A, 2, 2B, 3, 4A, 4B, 4E, 4G, 4H, 5, 5B, plus 6 and others) |
| Start codons | AUG, GUG, UUG | Mostly AUG |
| mRNA architecture | Often polycistronic | Mostly monocistronic |
| Cap-independent initiation | Leaderless mRNAs | IRES elements |
| Nucleotide cost | GTP | GTP and ATP (scanning, unwinding) |
| Poly(A) tail role | None for translation (bacterial poly(A) promotes decay) | Stimulates initiation through PABP and eIF4G |

#### Modeling initiation

**Bacterial ribosome-binding-site model.** A thermodynamic model (for example, the RBS Calculator of Salis and colleagues) relates the translation initiation rate $r$ to the total free energy change $\Delta G_{\text{total}}$ of ribosome-mRNA binding, which includes SD pairing, start codon pairing, spacing, and mRNA unfolding:

$$r \propto \exp\left(-\beta\,\Delta G_{\text{total}}\right)$$

Here $\beta$ is an empirically fitted constant (reported near 0.45 mol/kcal in the original model). Its value is model-specific and may vary across implementations.

**Simplified leaky-scanning model.** Let $p_j$ be the probability that a scanning 43S complex initiates at the $j$-th AUG it encounters. The fraction of scanning ribosomes that initiate at the $i$-th AUG is:

$$P_i = p_i \prod_{j<i}\left(1 - p_j\right)$$

*Example.* If a weak upstream AUG has $p_1 = 0.3$ and the main AUG has $p_2 = 0.9$, then $P_2 = 0.9 \times (1 - 0.3) = 0.63$. About 63% of scanning ribosomes would initiate at the main AUG, and about 30% would initiate at the upstream AUG. This model ignores reinitiation and variation in scanning rate.

---

### Elongation

#### Shared mechanism

Each elongation cycle has three phases:

1. **Decoding.** A ternary complex of aminoacyl-tRNA, EF-Tu (bacteria) or eEF1A (eukaryotes), and GTP enters the A site. Correct codon-anticodon pairing triggers GTP hydrolysis and release of the aminoacyl-tRNA into the A site. A guanine nucleotide exchange factor (EF-Ts, or the eEF1B complex) regenerates the GTP-bound form.
2. **Peptide bond formation.** The PTC (rRNA) catalyzes transfer of the nascent chain from the P-site tRNA to the A-site aminoacyl-tRNA.
3. **Translocation.** EF-G (bacteria) or eEF2 (eukaryotes), driven by GTP hydrolysis, moves the mRNA-tRNA pair by one codon so that the A site is free.

The energetic cost is roughly four high-energy phosphate bonds per peptide bond: two for aminoacylation (ATP to AMP + PPi), one GTP for EF-Tu/eEF1A, and one GTP for EF-G/eEF2. For a polypeptide of $n$ residues:

$$E_{\text{elongation}} \approx 4\,(n-1)\ \text{high-energy phosphate bonds}$$

Initiation, termination, and proofreading add further costs. Eukaryotic initiation uses additional ATP for scanning and unwinding.

#### Elongation factors

| Function | Bacteria | Eukaryotes (cytosolic) |
| --- | --- | --- |
| Aminoacyl-tRNA delivery | EF-Tu | eEF1A |
| Nucleotide exchange | EF-Ts | eEF1B complex |
| Translocation | EF-G | eEF2 (contains diphthamide) |
| Polyproline stalling relief | EF-P | eIF5A (hypusinated) |
| Additional factors | EF4 (LepA; back-translocation, condition-dependent) | eEF3 (fungi only; aids E-site tRNA release) |

#### Rates and fidelity

- Elongation in *E. coli* at 37 °C is often cited near 15-20 amino acids per second. Eukaryotic elongation is typically slower (often a few to about 10 amino acids per second). Values depend on organism, temperature, nutrient state, and codon usage, so treat them as approximate.
- [Inference] The slower eukaryotic rate may reflect a trade-off with cotranslational folding, targeting, and quality control, but this is not established as a single cause.
- Per-codon error rates in both domains are generally estimated in the range of $10^{-3}$ to $10^{-4}$ and vary by codon and context.

**Example: time to synthesize a protein.** For a polypeptide of $L$ residues at elongation rate $k_{\text{el}}$:

$$t_{\text{elong}} = \frac{L}{k_{\text{el}}}$$

For $L = 300$: at 20 aa/s, $t = 15$ s; at 5 aa/s, $t = 60$ s. Initiation and termination add to the total time.

#### Aminoacyl-tRNA synthetases

Both domains use aminoacyl-tRNA synthetases (aaRSs) to charge tRNAs, and each enzyme has proofreading (editing) activity. A notable difference is that many bacteria lack glutaminyl-tRNA synthetase (GlnRS) and/or asparaginyl-tRNA synthetase (AsnRS). They form Gln-tRNA$^{\text{Gln}}$ and Asn-tRNA$^{\text{Asn}}$ by an indirect pathway: a nondiscriminating synthetase makes Glu-tRNA$^{\text{Gln}}$ or Asp-tRNA$^{\text{Asn}}$, and a tRNA-dependent amidotransferase (GatCAB) converts it. Eukaryotic cytosolic translation generally uses a full set of aaRSs, and in mammals several are organized in a multi-synthetase complex.

#### Programmed recoding

- **Selenocysteine incorporation.** UGA is recoded to selenocysteine in both domains, but the signals differ. In bacteria, a SECIS stem-loop lies immediately downstream of the UGA within the coding region and recruits the selenocysteine-specific factor SelB. In eukaryotes, the SECIS element lies in the 3' untranslated region (UTR) and acts at a distance through SBP2 and a eukaryotic SelB-like factor (eEFSec).
- **Programmed frameshifting.** Both domains use programmed ribosomal frameshifting for some genes. It is especially notable in eukaryotic viruses.

---

### Termination and Recycling

#### Stop codon recognition

| Feature | Bacteria | Eukaryotes |
| --- | --- | --- |
| Class I release factors | RF1 (UAA, UAG), RF2 (UAA, UGA) | eRF1 (UAA, UAG, UGA) |
| Class II (GTPase) factor | RF3 (promotes RF1/RF2 dissociation) | eRF3 (GTPase partnering with eRF1) |
| Catalytic motif for peptide release | GGQ in RF1/RF2 | GGQ in eRF1 |
| Codon discrimination | Tripeptide motifs in the release factors | Motifs in eRF1 domain 1 (for example, TASNIKS) |
| Recycling factors | RRF + EF-G (+ IF3 for tRNA/mRNA release) | ABCE1 (ATPase) splits subunits; eIF3 and other factors assist |

The release factor GGQ motif positions a water molecule in the PTC to hydrolyze the ester bond between the nascent chain and the P-site tRNA.

#### Recycling

- **Bacteria.** RRF and EF-G (with GTP) dissociate the 70S ribosome into subunits, and IF3 helps remove deacylated tRNA and mRNA from the 30S subunit.
- **Eukaryotes.** The ATP-binding cassette protein ABCE1 splits the post-termination ribosome into 40S and 60S subunits. ABCE1 also participates in recycling during ribosome quality control and has roles connected to initiation.

#### Stop codon readthrough and NMD

- Stop codon readthrough occurs in both domains at low levels, influenced by the stop codon identity and its surrounding nucleotides.
- Eukaryotes have NMD, which targets mRNAs with premature termination codons (typically located upstream of an exon-exon junction). Key players include UPF1 and the exon-junction complex. Bacteria lack an equivalent splicing-dependent pathway.

---

### Ribosome Rescue and Quality Control

| Problem | Bacterial response | Eukaryotic response |
| --- | --- | --- |
| Stalled ribosome on a truncated or non-stop mRNA | tmRNA-SmpB trans-translation; alternative rescue factors ArfA and ArfB | Pelota/Dom34 with Hbs1 (and ABCE1) in no-go and non-stop decay |
| Ribosome collisions | Less well characterized | Sensing by ZNF598 (Hel2 in yeast), leading to ribosome-associated quality control (RQC) |
| Nascent chain degradation | tmRNA adds a degradation tag (ssrA tag) to the nascent chain | Listerin (Ltn1) E3 ligase and NEMF (Rqc2) add tags to the 60S-bound nascent chain |

Eukaryotes have an extensive network of cotranslational surveillance pathways. The extent of bacterial counterparts is still being explored.

---

### Cotranslational Folding, Processing, and Targeting

| Aspect | Bacteria | Eukaryotes |
| --- | --- | --- |
| Ribosome-associated chaperones | Trigger factor (binds ribosomal protein L23 near the tunnel exit) | Ribosome-associated complex (RAC) and nascent polypeptide-associated complex (NAC) |
| N-terminal processing | Peptide deformylase, then methionine aminopeptidase | Methionine aminopeptidase, plus extensive cotranslational N-terminal acetylation (NatA-NatE) |
| Secretory targeting | SRP (4.5S RNA + Ffh) to SecYEG | SRP (7SL RNA + SRP54) to Sec61 at the ER |
| Early modifications | Limited cotranslational glycosylation | ER-associated glycosylation, signal peptide cleavage |

---

### Regulation of Translation

#### Bacterial mechanisms

- **Riboswitches.** Ligand-binding mRNA structures that can occlude the SD sequence.
- **RNA thermometers.** Temperature-dependent structures that regulate SD accessibility.
- **Small regulatory RNAs (sRNAs).** Often with the chaperone Hfq, they base-pair near the SD to block or enable translation.
- **Autoregulation by ribosomal proteins.** An excess ribosomal protein binds its own mRNA and represses translation.
- **Attenuation.** Ribosome position on a leader peptide regulates transcription termination.
- **Stringent response.** The alarmone (p)ppGpp reprograms growth and inhibits several GTPases (including involvement of IF2 in some reports).
- **Ribosome hibernation.** Factors such as RMF and HPF promote formation of inactive 100S ribosome dimers in some bacteria.

#### Eukaryotic mechanisms

- **Integrated stress response (ISR).** Kinases (PERK, GCN2, PKR, HRI) phosphorylate eIF2$\alpha$, which inhibits the exchange factor eIF2B and reduces ternary complex availability. Global initiation falls, while mRNAs with upstream ORFs (for example, ATF4) can be preferentially translated.
- **mTORC1 signaling.** mTORC1 phosphorylates the eIF4E-binding proteins (4E-BPs). Phosphorylated 4E-BP releases eIF4E, allowing eIF4F assembly. 5'TOP mRNAs (often encoding ribosomal proteins) are particularly sensitive.
- **microRNA-mediated repression.** The RNA-induced silencing complex (RISC; Argonaute proteins) represses translation and promotes mRNA deadenylation and decay.
- **RNA-binding proteins and mRNA localization.** Many mRNAs are regulated by 3' UTR elements, and stress granules and processing bodies (P-bodies) are associated with translational repression and decay.
- **uORFs and reinitiation.** Upstream ORFs can modulate translation of the main ORF.

---

### Archaea, Mitochondria, and Chloroplasts

#### Archaea

Archaea have 70S ribosomes, but their initiation machinery (aIF1, aIF1A, aIF2, aIF5B, and others) is more similar to eukaryotic factors. Many archaeal mRNAs contain SD-like sequences, and leaderless mRNAs are common in some lineages. Archaeal translation is therefore a hybrid of bacterial and eukaryotic features.

#### Mitochondria

- Mammalian mitochondrial ribosomes sediment at 55S (28S small + 39S large). They are protein-rich relative to their rRNA (12S and 16S rRNA, plus a tRNA in the large subunit in mammals).
- Initiation uses fMet-tRNA$^{\text{Met}}$ and mitochondria-specific factors (for example, mtIF2, mtIF3), reflecting bacterial ancestry.
- The mitochondrial genetic code deviates from the standard code in many organisms. In human mitochondria, UGA codes for Trp, AUA codes for Met, and AGA/AGG are not decoded by a standard tRNA.
- Mitochondrial ribosomes resemble bacterial ribosomes in drug sensitivity, which explains some antibiotic side effects.

#### Chloroplasts

Plastid ribosomes are 70S and bacterial-like, with SD-like sequences and formylated initiator Met in many cases. Their sensitivity to bacterial ribosome inhibitors reflects their endosymbiotic origin.

---

### Selective Inhibitors and Toxins

| Agent | Primary target | Mechanism | Selectivity |
| --- | --- | --- | --- |
| Streptomycin (aminoglycoside) | 30S subunit | Causes misreading and interferes with initiation | Bacteria |
| Tetracycline | 30S subunit | Blocks aminoacyl-tRNA entry to the A site | Bacteria |
| Kasugamycin | 30S subunit | Inhibits initiation | Bacteria |
| Chloramphenicol | 50S subunit (PTC) | Inhibits peptide bond formation | Bacteria; some mitochondrial effects |
| Linezolid | 50S subunit (PTC region) | Inhibits initiation complex formation | Bacteria; some mitochondrial effects |
| Erythromycin (macrolide) | 50S subunit (exit tunnel) | Blocks nascent chain progression | Bacteria |
| Fusidic acid | EF-G | Traps EF-G on the ribosome after GTP hydrolysis | Bacteria |
| Puromycin | Both | Aminoacyl-tRNA mimic that causes premature chain release | Both domains |
| Cycloheximide | 60S subunit (E site) | Blocks eEF2-dependent translocation | Eukaryotes |
| Anisomycin | 60S subunit (PTC) | Inhibits peptide bond formation | Eukaryotes |
| Emetine | 40S subunit | Inhibits translocation | Eukaryotes |
| Ricin | 28S rRNA (sarcin-ricin loop) | Depurination that inactivates the ribosome | Eukaryotes |
| Diphtheria toxin | eEF2 | ADP-ribosylation of diphthamide | Eukaryotes |

**Example: why diphtheria toxin spares bacterial translation.** Diphtheria toxin modifies the diphthamide residue, a post-translationally modified histidine on eEF2. Bacterial EF-G lacks this residue, so it is not a substrate, even though EF-G and eEF2 perform the same translocation reaction.

Clinical and research implications of the differences between ribosome types include:

- Antibiotic selectivity relies on structural differences between bacterial and eukaryotic ribosomes, but similarity between mitochondrial and bacterial ribosomes can cause toxicity.
- Resistance often arises from rRNA mutations or methylation (for example, Erm-mediated methylation of 23S rRNA), ribosome protection proteins, or efflux.

---

### Practical Examples

#### Example: identifying translation signals in sequences

The sequences below are synthetic and illustrative. The script uses simple pattern matching and is not a substitute for experimental validation or dedicated prediction tools. Behavior may vary with real mRNA structure.

```python
import re

# --- Bacterial mRNA: find Shine-Dalgarno and spacing to the start codon ---
bact = "AAUUAAGGAGGUUCAAACAUGAAAGCUAUUCUG"
sd = re.search("AGGAGG", bact)
aug = bact.find("AUG", sd.end())
spacing = aug - sd.end()
print(f"SD at {sd.start()}-{sd.end() - 1}, AUG at {aug}, spacer = {spacing} nt")

# --- Eukaryotic mRNA: evaluate Kozak context of the first AUG ---
def kozak_strength(seq, start_idx):
    """start_idx is the index of the A of AUG (position +1)."""
    minus3 = seq[start_idx - 3] if start_idx >= 3 else None
    plus4 = seq[start_idx + 3] if start_idx + 3 < len(seq) else None
    score = (minus3 in ("A", "G")) + (plus4 == "G")
    label = "strong" if score == 2 else "adequate" if score == 1 else "weak"
    return minus3, plus4, label

euk = "GCCGCCACCAUGGUGAGCAAGGGC"
i = euk.find("AUG")
print(kozak_strength(euk, i))
```

**Output**



```
SD at 5-10, AUG at 18, spacer = 7 nt
('A', 'G', 'strong')
```

**Interpretation.** The bacterial sequence has an AGGAGG motif followed by a 7-nucleotide spacer and an AUG, which is within the commonly cited optimal spacing window of about 5-9 nucleotides. The eukaryotic sequence has a purine (A) at $-3$ and G at $+4$, which matches the strong Kozak context.

#### Example: why a bacterial polycistronic mRNA is poorly expressed in a eukaryotic cell

A eukaryotic 43S complex attaches near the 5' cap and initiates at the first AUG in a suitable context. Downstream cistrons in a bacterial operon lack a cap-independent entry signal, so they are generally not translated efficiently unless the construct provides an IRES, a reinitiation mechanism, or a self-cleaving 2A peptide design. Conversely, a eukaryotic mRNA expressed in bacteria needs an SD sequence at the correct spacing and often codon optimization, and it lacks eukaryotic post-translational modification and processing.

#### Example: recombinant expression design

| Design choice | Bacterial host | Eukaryotic host |
| --- | --- | --- |
| Translation initiation element | SD sequence with 5-9 nt spacer | Kozak consensus around the start codon |
| Multiple genes | Operon with individual SD sites | Separate mRNAs, IRES, or 2A peptides |
| Codon usage | Optimize to host tRNA pool | Optimize to host tRNA pool |
| Post-translational modifications | Limited | Glycosylation, N-terminal acetylation, and others |
| Cell-free options | Reconstituted PURE system, *E. coli* extracts | Rabbit reticulocyte lysate, wheat germ extract |

---

### Experimental Approaches

- **Polysome profiling.** Sucrose gradient separation of mRNAs by ribosome load to assess translational efficiency.
- **Ribosome profiling.** Deep sequencing of ribosome-protected fragments to map ribosome positions genome-wide. Protocol details (nuclease, footprint size) differ between bacteria and eukaryotes.
- **Toeprinting.** Primer extension inhibition assays that map the position of a ribosome or pre-initiation complex on an mRNA.
- **Cryo-electron microscopy (cryo-EM).** Structures of initiation, elongation, and termination complexes in both domains.
- **Reporter assays.** Luciferase or fluorescent protein constructs to test 5' UTR, SD, or Kozak variants.
- **Cell-free translation.** Reconstituted or extract-based systems for controlled biochemical studies.

---

### Common Pitfalls

- Eukaryotic ribosomes do not use Shine-Dalgarno sequences for start codon selection. The Kozak sequence modulates scanning-based recognition but does not base-pair with rRNA.
- The eukaryotic initiator Met-tRNA is not formylated. Only bacteria, mitochondria, and chloroplasts typically use fMet.
- The S values of subunits do not add up to the S value of the assembled ribosome.
- A "70S" ribosome is not unique to bacteria. Archaea, chloroplasts, and (in a modified form) mitochondria also have bacterial-like ribosomes.
- A single eukaryotic release factor (eRF1) recognizes all three stop codons, unlike bacteria, which use RF1 and RF2.
- Rates, half-lives, and copy numbers quoted for translation vary widely by organism and conditions, so treat values here as approximate.

---

### Consolidated Comparison

| Feature | Bacteria | Eukaryotes (cytosolic) |
| --- | --- | --- |
| Ribosome | 70S (30S + 50S) | 80S (40S + 60S) |
| rRNAs | 16S, 23S, 5S | 18S, 28S, 5.8S, 5S |
| Cellular coupling | Transcription-translation coupled | Nuclear transcription; cytosolic translation |
| mRNA features | No cap; often polycistronic; poly(A) promotes decay | 5' cap; poly(A) tail; mostly monocistronic |
| mRNA lifetime | Typically minutes | Typically hours (variable) |
| Start recognition | Shine-Dalgarno pairing | Cap-dependent scanning (Kozak) |
| Initiator tRNA | fMet-tRNA$^{\text{fMet}}$ | Met-tRNA$_i^{\text{Met}}$ |
| Initiation factors | IF1, IF2, IF3 | 12 or more eIFs |
| Elongation factors | EF-Tu, EF-Ts, EF-G, EF-P | eEF1A, eEF1B, eEF2, eIF5A (plus eEF3 in fungi) |
| Release factors | RF1, RF2, RF3 | eRF1, eRF3 |
| Recycling | RRF + EF-G (+ IF3) | ABCE1 |
| Rescue | tmRNA-SmpB, ArfA, ArfB | Pelota/Hbs1, RQC |
| Global regulation | Riboswitches, sRNAs, stringent response | ISR (eIF2$\alpha$), mTOR/4E-BP, miRNAs |
| Typical elongation rate | ~15-20 aa/s (approximate) | A few to ~10 aa/s (approximate) |
| Key drug targets | Macrolides, tetracyclines, aminoglycosides, chloramphenicol, linezolid | Cycloheximide, emetine, anisomycin; toxins such as ricin and diphtheria toxin |

---

### Conclusion

Translation is conserved at its catalytic core, with rRNA-based peptide bond formation, tRNA decoding, and GTPase-driven factor cycles. The domains differ most in how they find the start codon, how many factors are needed, how mRNAs are structured and processed, how translation is coupled to other cellular processes, and how it is regulated. These differences explain antibiotic selectivity, the design of expression systems, and key stress-response pathways, and they provide a framework for understanding variations in archaeal, mitochondrial, and chloroplast translation.

**Related Topics**

- Shine-Dalgarno sequence and ribosome binding site engineering
- Kozak sequence, leaky scanning, and upstream open reading frames
- Internal ribosome entry sites (IRES) and viral translation strategies
- Integrated stress response and eIF2B regulation
- mTOR signaling, 4E-BP, and translational control
- Ribosome-associated quality control and no-go decay
- Nonsense-mediated mRNA decay
- Signal recognition particle and cotranslational protein targeting
- Mitochondrial translation and the mitochondrial genetic code
- Mechanisms of ribosome-targeting antibiotic resistance
- Aminoacyl-tRNA synthetase editing and translational fidelity
- Ribosome profiling and polysome profiling methods
- Cryo-EM structures of the ribosome during initiation and termination