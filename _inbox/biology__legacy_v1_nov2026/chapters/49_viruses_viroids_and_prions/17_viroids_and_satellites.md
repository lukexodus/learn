## Viroids and Satellites


Viroids and satellites are **subviral agents**: infectious genetic elements that are smaller and simpler than conventional viruses and that depend on a host cell, or on a helper virus, for essential functions. A **viroid** is a small, circular, non-coding, capsid-less single-stranded RNA that replicates autonomously in plant cells. A **satellite** is a nucleic acid or virus whose replication requires a helper virus and whose sequence is largely unrelated to the helper's genome.

**Key Points**

- Viroids are naked, circular, single-stranded RNAs of roughly 246–401 nt (some variants are longer) that encode no proteins.
- Viroids are classified in two families: **Pospiviroidae** (nuclear replication, asymmetric rolling circle, no ribozymes) and **Avsunviroidae** (chloroplast replication, symmetric rolling circle, hammerhead ribozymes).
- Viroid pathogenicity is largely mediated by RNA-based mechanisms, notably RNA silencing directed by viroid-derived small RNAs.
- Satellites divide into **satellite viruses** (which encode their own capsid protein) and **satellite nucleic acids** (satRNAs and satDNAs, which use the helper's capsid or none).
- Satellites can attenuate or exacerbate helper-induced disease, depending on the satellite, helper, and host combination.
- Viroid-like and satellite-like elements are being discovered in large numbers by metatranscriptomics, including in fungi, bacteria, and human microbiomes.

### Conceptual Framework: Subviral Agents

| Agent | Genome | Encoded protein | Capsid | Dependence | Example |
| --- | --- | --- | --- | --- | --- |
| Conventional virus | ssRNA, dsRNA, ssDNA, dsDNA | Replicase, capsid, movement proteins, etc. | Yes (usually) | Host cell only | Tobacco mosaic virus |
| Viroid | Circular ssRNA, ~246–401 nt | None | None | Host cell only | Potato spindle tuber viroid |
| Satellite virus | ssRNA (plants, ~0.8–1.2 kb) | Own capsid protein | Own capsid | Helper virus (replication) | Satellite tobacco mosaic virus |
| Satellite nucleic acid | RNA or DNA | None, or non-structural proteins | Helper's capsid | Helper virus | Cucumber mosaic virus satRNA |
| Defective interfering (DI) RNA | Deletion derivative of helper genome | None or truncated | Helper's capsid | Helper virus | Tombusvirus DI RNAs |
| Hepatitis delta virus | Circular ssRNA, ~1.7 kb | Delta antigens | Hepatitis B surface antigen envelope | Hepatitis B virus (envelope) | Hepatitis delta virus |

**Key distinction:** a satellite shares little or no sequence similarity with its helper, whereas a DI RNA is derived from the helper genome itself.

Figure: relative genome sizes of selected agents (logarithmic scale).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img" aria-label="Genome size comparison on a logarithmic scale">
<title>Genome Size Comparison, Log Scale (svg_diagram)</title>
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Genome Size Comparison, Log Scale (svg_diagram)</text>
<text x="20" y="68" font-family="Arial, sans-serif" font-size="12" fill="#111111">PSTVd (viroid)</text>
<rect x="250" y="52" width="78" height="22" fill="#e07a5f" stroke="#111111" />
<text x="336" y="68" font-family="Arial, sans-serif" font-size="12" fill="#111111">359 nt</text>
<text x="20" y="108" font-family="Arial, sans-serif" font-size="12" fill="#111111">STMV (satellite virus)</text>
<rect x="250" y="92" width="144" height="22" fill="#f2cc8f" stroke="#111111" />
<text x="402" y="108" font-family="Arial, sans-serif" font-size="12" fill="#111111">1,059 nt</text>
<text x="20" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">HDV (deltavirus)</text>
<rect x="250" y="132" width="172" height="22" fill="#81b29a" stroke="#111111" />
<text x="430" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">~1,700 nt</text>
<text x="20" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">TMV (helper virus)</text>
<rect x="250" y="172" width="253" height="22" fill="#a8c5e6" stroke="#111111" />
<text x="511" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">~6,400 nt</text>
<text x="20" y="228" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sputnik (virophage)</text>
<rect x="250" y="212" width="316" height="22" fill="#c9b6e4" stroke="#111111" />
<text x="574" y="228" font-family="Arial, sans-serif" font-size="12" fill="#111111">~18 kb</text>
<text x="320" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Bar length is proportional to log10(size) minus 2 (axis truncated at 100)</text>
</svg>

### Viroids

#### Discovery and History

- **1920s:** potato spindle tuber disease was described in the northeastern United States. Its causal agent was assumed to be a virus.
- **1971:** Theodor O. Diener showed that the agent was a low-molecular-weight free RNA, sensitive to ribonuclease but lacking any virus particle. He coined the term **viroid** (Diener, 1971).
- **1978:** the first viroid structure was characterized, showing a covalently closed circular RNA with extensive intramolecular base pairing, and the PSTVd sequence was subsequently determined.
- **1980s–present:** the **Avsunviroidae** were distinguished by ribozyme activity and chloroplast replication, and RNA silencing was recognized as central to viroid biology.

#### Molecular Architecture

- **Genome:** single-stranded, covalently closed circular RNA, with sizes typically between 246 and 401 nt. Some variants, such as certain coconut cadang-cadang viroid forms, are larger.
- **Coding capacity:** none. No viroid-encoded protein has been demonstrated, so all functions are carried out by RNA sequence and structure interacting with host factors.
- **Secondary structure:** the native structure of Pospiviroidae is a rod-like or quasi-rod-like conformation in which a majority of nucleotides are base paired (about 70% for PSTVd). Avsunviroidae adopt rod-like or branched structures, and PLMVd additionally has tertiary kissing-loop interactions.
- **Tertiary motifs:** non-canonical structural motifs such as the **loop E** motif in PSTVd are implicated in replication, processing, and host factor recognition.
- **Population structure:** viroids exist as quasispecies, meaning swarms of closely related variants.

**Pospiviroidae five-domain model.** Members of this family are described using five structural–functional domains:

| Domain | Abbreviation | Proposed role |
| --- | --- | --- |
| Terminal left | TL | Contains terminal conserved region (TCR) or terminal conserved hairpin (TCH) in some genera |
| Pathogenicity | P | Associated with symptom severity |
| Central | C | Contains the **central conserved region (CCR)**, implicated in replication and processing |
| Variable | V | Highest sequence variability among related viroids |
| Terminal right | TR | Contains terminal motifs in some genera |

Figure: linear depiction of the five-domain model of Pospiviroidae.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" role="img" aria-label="Pospiviroidae five-domain model">
<title>Pospiviroidae Five-Domain Model (svg_diagram)</title>
<rect width="640" height="220" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pospiviroidae Five-Domain Model (svg_diagram)</text>
<rect x="20" y="60" width="90" height="60" fill="#f2cc8f" stroke="#111111" />
<text x="65" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">TL</text>
<rect x="110" y="60" width="110" height="60" fill="#e07a5f" stroke="#111111" />
<text x="165" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">P</text>
<rect x="220" y="60" width="200" height="60" fill="#81b29a" stroke="#111111" />
<text x="320" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">C (contains CCR)</text>
<rect x="420" y="60" width="110" height="60" fill="#a8c5e6" stroke="#111111" />
<text x="475" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">V</text>
<rect x="530" y="60" width="90" height="60" fill="#f2cc8f" stroke="#111111" />
<text x="575" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">TR</text>
<text x="65" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Terminal left</text>
<text x="165" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pathogenicity</text>
<text x="320" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Central conserved region</text>
<text x="475" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable</text>
<text x="575" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Terminal right</text>
<text x="320" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Linear depiction of a rod-like structure; the real molecule is a closed circle.</text>
<text x="320" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">TCR/TCH motifs occur only in some genera.</text>
</svg>

#### Taxonomy

```mermaid
flowchart TD
    A["Subviral agents"] --> B["Viroids"]
    A --> C["Satellites"]
    A --> D["Viroid-like agents"]
    B --> B1["Pospiviroidae: nucleus, asymmetric rolling circle"]
    B --> B2["Avsunviroidae: chloroplast, symmetric rolling circle, ribozymes"]
    B1 --> B1a["Pospiviroid, Hostuviroid, Cocadviroid, Apscaviroid, Coleviroid"]
    B2 --> B2a["Avsunviroid, Pelamoviroid, Elaviroid"]
    C --> C1["Satellite viruses: own capsid protein"]
    C --> C2["Satellite nucleic acids: use helper capsid"]
    C2 --> C2a["Large satRNAs"]
    C2 --> C2b["Small linear satRNAs"]
    C2 --> C2c["Circular satRNAs, virusoids"]
    C2 --> C2d["satDNAs: alpha-, beta-, deltasatellites"]
    D --> D1["Hepatitis delta virus and relatives"]
    D --> D2["Obelisks, ambiviruses, other viroid-like RNAs"]
```

| Feature | Pospiviroidae | Avsunviroidae |
| --- | --- | --- |
| Genera | Pospiviroid, Hostuviroid, Cocadviroid, Apscaviroid, Coleviroid | Avsunviroid, Pelamoviroid, Elaviroid |
| Replication site | Nucleus (nucleolus and nucleoplasm) | Chloroplast |
| Replication model | Asymmetric rolling circle | Symmetric rolling circle |
| Central conserved region | Present | Absent |
| Ribozyme (hammerhead) | Absent | Present, in both polarities |
| Polymerase | Host RNA polymerase II | Nuclear-encoded chloroplastic RNA polymerase (NEP) |
| Cleavage | RNase III-type host enzyme | Self-cleavage by hammerhead ribozymes |
| Ligation | Host DNA ligase 1 | Chloroplastic isoform of tRNA ligase |
| Representative members | PSTVd, CEVd, HSVd, CCCVd, ASSVd | ASBVd, PLMVd, CChMVd, ELVd |

#### Replication

Viroids replicate by **rolling-circle replication**: a circular template is copied repeatedly into a long, multimeric RNA, which is then cut into unit-length monomers and recircularized. This process uses host enzymes, because viroids encode no polymerase.

```mermaid
flowchart TD
    subgraph PV ["Pospiviroidae: asymmetric rolling circle, nucleus"]
        P1["Circular plus RNA"] --> P2["Pol II: oligomeric minus RNA"]
        P2 --> P3["Pol II: oligomeric plus RNA, minus oligomer is the template"]
        P3 --> P4["RNase III-type cleavage: linear plus monomers"]
        P4 --> P5["DNA ligase 1: circular plus RNA"]
    end
    subgraph AV ["Avsunviroidae: symmetric rolling circle, chloroplast"]
        A1["Circular plus RNA"] --> A2["NEP: oligomeric minus RNA"]
        A2 --> A3["Hammerhead self-cleavage: linear minus monomers"]
        A3 --> A4["tRNA ligase: circular minus RNA"]
        A4 --> A5["NEP: oligomeric plus RNA"]
        A5 --> A6["Hammerhead self-cleavage and circularization: circular plus RNA"]
    end
```

- **Asymmetric model (Pospiviroidae):** only one cycle of rolling-circle replication occurs. The oligomeric minus strand is used directly as a template for the plus strand, with no minus-strand circle intermediate. Host RNA polymerase II, normally DNA-dependent, accepts the RNA template, and viroid structure and host factors are implicated in redirecting it. Host factors reported to participate include a splice variant of transcription factor IIIA (TFIIIA-7ZF), ribosomal protein L5 variants, and DNA ligase 1 (Nohales et al., 2012).
- **Symmetric model (Avsunviroidae):** both plus and minus strands are processed through circular intermediates. The **hammerhead ribozyme**, a small catalytic RNA motif that cleaves a specific phosphodiester bond in cis, performs the cutting.
- **Accumulation:** viroids can accumulate to high levels in infected cells (reported on the order of $10^5$ copies per cell for some viroid-host combinations; values vary with host, isolate, and conditions).

#### Movement and Transmission

- **Intracellular trafficking:** Pospiviroidae are imported into the nucleus. Avsunviroidae are imported into the chloroplast.
- **Cell-to-cell movement:** viroids traverse **plasmodesmata**, the cytoplasmic channels connecting plant cells, guided by RNA structural motifs rather than movement proteins.
- **Systemic movement:** viroids move through the **phloem** along the source-to-sink flow. Host bromodomain protein **VIRP1** has been shown to bind PSTVd RNA and has been implicated in its trafficking.
- **Transmission routes:**
  - Mechanical contact, including contaminated cutting tools and machinery.
  - Vegetative propagation (cuttings, grafting, tubers).
  - Seed and pollen for some viroids (e.g., PSTVd in tomato and potato; ASBVd in avocado seed).
  - Insect-associated transmission in some cases. Aphids can transmit PSTVd through heterologous encapsidation in the capsid of a co-infecting virus (Querci et al., 1997), and bumblebees have been implicated in PSTVd transmission in tomato crops.
- **Host range:** viroids are found mainly in flowering plants, with most known pathogens infecting crops. They are not known to infect animals.

#### Pathogenesis and Host Interaction

Because viroids encode no proteins, they cause disease through RNA-based mechanisms:

- **RNA silencing (RNAi):** a sequence-specific gene-regulatory pathway in which Dicer-like (DCL) enzymes cleave double-stranded RNA into 21–24 nt small interfering RNAs (siRNAs), which are loaded into Argonaute proteins to guide cleavage or repression of complementary RNAs. Viroid-derived small RNAs (vd-sRNAs) accumulate in infected plants and can target host mRNAs. Examples include PLMVd and CChMVd sRNAs guiding degradation of the chloroplast heat-shock protein 90 mRNA (Navarro et al., 2012) and PSTVd sRNAs targeting a callose synthase mRNA in tomato.
- **RNA-directed DNA methylation (RdDM):** viroid RNA was the first RNA shown to direct de novo methylation of homologous genomic DNA sequences in plants (Wassenegger et al., 1994).
- **Stress and signaling responses:** viroid infection alters expression of defense, hormone, and chloroplast genes. Activation of a plant PKR-like kinase has also been reported. [Inference: the contribution of each pathway to symptoms varies with host and viroid.]
- **Symptoms** (vary by host and strain): stunting, epinasty, leaf necrosis, bark scaling, tuber deformation, fruit distortion, and palm death. Many viroids, such as ELVd and PLMVd in some hosts, cause latent (symptomless) infections.

#### Evolution and Quasispecies Dynamics

Viroids have among the highest mutation rates measured for biological replicators. Chrysanthemum chlorotic mottle viroid was estimated at about $2.5\times10^{-3}$ substitutions per site per replication (Gago et al., 2009). Behavior may vary by viroid and host.

A simplified quasispecies model gives the error-threshold length:

$$L_{\max} \approx \frac{\ln \sigma}{\mu}$$

where $\sigma$ is the selective superiority of the master sequence and $\mu$ is the per-site error rate. Expected mutations per genome copy are $\mu L$, and the probability of an error-free copy is approximately $e^{-\mu L}$.

For $\mu = 2.5\times10^{-3}$, $L = 399$ nt, and $\sigma = 10$:

- Expected mutations per copy: $\mu L \approx 1.0$
- Probability of an error-free copy: $e^{-1} \approx 0.37$
- Error-threshold length: $L_{\max} \approx 2.303/0.0025 \approx 921$ nt

Viroid lengths of 246–401 nt therefore sit below this threshold. [Inference: this model is idealized and depends on the assumed fitness landscape.]

**Origin hypotheses:**

- **Relics of an RNA world:** small, circular, ribozyme-carrying RNAs resemble proposed primitive replicators (Diener's hypothesis).
- **Derivation from retrozymes:** retrotransposon-derived elements carrying hammerhead ribozymes are found in plant genomes, and some authors propose a link to viroid origins. [Speculation]
- **Relationship to satellites:** Avsunviroidae and circular satellite RNAs share hammerhead ribozymes and rolling-circle replication, suggesting a possible common ancestry. [Inference]

#### Representative Viroids

| Viroid | Family | Size (nt) | Principal hosts | Disease |
| --- | --- | --- | --- | --- |
| Potato spindle tuber viroid (PSTVd) | Pospiviroidae | ~359 | Potato, tomato, ornamentals | Spindle tuber, stunting |
| Citrus exocortis viroid (CEVd) | Pospiviroidae | ~371 | Citrus (trifoliate rootstock), tomato | Bark scaling, stunting |
| Hop stunt viroid (HSVd) | Pospiviroidae | ~295–303 | Hop, citrus, grapevine, stone fruits | Hop stunt, citrus cachexia |
| Coconut cadang-cadang viroid (CCCVd) | Pospiviroidae | ~246–301 | Coconut and oil palm | Cadang-cadang (palm death) |
| Apple scar skin viroid (ASSVd) | Pospiviroidae | ~330 | Apple, pear | Scarred, distorted fruit |
| Hop latent viroid (HLVd) | Pospiviroidae | ~256 | Hop, cannabis | Latent in hop; associated with "dudding" in cannabis |
| Avocado sunblotch viroid (ASBVd) | Avsunviroidae | ~246–251 | Avocado | Sunblotch, fruit lesions |
| Peach latent mosaic viroid (PLMVd) | Avsunviroidae | ~335–351 | Peach | Latent mosaic, peach calico strain |
| Chrysanthemum chlorotic mottle viroid (CChMVd) | Avsunviroidae | ~398–401 | Chrysanthemum | Chlorotic mottle |
| Eggplant latent viroid (ELVd) | Avsunviroidae | ~333–335 | Eggplant | Latent infection |

#### Detection and Diagnosis

| Method | Principle | Notes |
| --- | --- | --- |
| Return (sequential) PAGE | Native then denaturing electrophoresis in one gel; circular viroids migrate slower than linear RNAs of equal size under denaturing conditions | Used for screening; silver staining |
| RT-PCR | Reverse transcription then PCR with primers in head-to-tail (divergent) orientation | Amplifies full-length circular forms |
| RT-qPCR | Quantitative, fluorescence-based | Common for regulated viroids |
| Hybridization (northern, dot blot) | Labeled probes against viroid RNA | Useful for confirming size and polarity |
| High-throughput sequencing | Small-RNA or total RNA sequencing | Detects known and novel viroid-like RNAs |

**Example:** a typical RT-PCR diagnostic workflow:

1. Collect leaf, tuber, or bark tissue, and extract total RNA (e.g., silica-column or guanidine-based protocol).
2. Perform reverse transcription with a specific or random primer.
3. Amplify with viroid-specific primers.
4. Include a positive control, a negative (no-template) control, an extraction control, and an internal host-gene control.
5. Verify amplicons by electrophoresis and, where required, sequencing.

Follow validated standards from plant protection organizations (e.g., EPPO) for regulated viroids.

#### Management and Control

- **Prevention:** use certified viroid-free planting material and quarantine imported plants.
- **Sanitation:** disinfect cutting tools (commonly with sodium hypochlorite solutions; efficacy depends on concentration and contact time) and remove infected plants.
- **Elimination from propagation stock:** combinations of thermotherapy and meristem culture can reduce viroid loads, with limited and variable efficiency.
- **Resistance:** few effective resistant cultivars are available for most viroid diseases. RNAi-based approaches have been explored experimentally.
- **Regulatory status:** several viroids, including PSTVd, are regulated as quarantine pests in many jurisdictions.

#### Computational Analysis

**Example:** predicting the minimum free energy (MFE) secondary structure of a circular viroid RNA with ViennaRNA:

```python
import RNA

def load_fasta(path):
    with open(path) as fh:
        seq = "".join(line.strip() for line in fh if not line.startswith(">"))
    return seq.upper().replace("T", "U")

seq = load_fasta("viroid.fasta")  # a reference viroid sequence downloaded from a public database

md = RNA.md()
md.circ = 1                       # treat the RNA as circular
fc = RNA.fold_compound(seq, md)
structure, mfe = fc.mfe()

paired = sum(1 for c in structure if c in "()")
print("Length:", len(seq))
print("MFE structure:", structure)
print("MFE (kcal/mol):", round(mfe, 2))
print("Fraction paired:", round(paired / len(seq), 2))
```

The same analysis can be run from the command line:

```bash
RNAfold --circ < viroid.fasta
```

**Output** (format only; values depend on the input sequence):



```
Length: <n>
MFE structure: <dot-bracket string of '(' ')' '.'>
MFE (kcal/mol): <negative number>
Fraction paired: <fraction between 0 and 1>
```

MFE predictions give a thermodynamic model of the structure and may not match in vivo folding, which is influenced by host factors and co-transcriptional folding.

**Example:** quantifying mutation load and error threshold:

```python
import math

def l_max(sigma, mu):
    return math.log(sigma) / mu

cases = [("ChCMVd", 2.5e-3, 399), ("illustrative RNA virus", 1e-4, 10000)]
for name, mu, L in cases:
    print(name,
          "expected mutations per copy:", round(mu * L, 2),
          "P(no mutation):", round(math.exp(-mu * L), 3),
          "L_max (sigma=10):", round(l_max(10, mu)))
```

**Output:**



```
ChCMVd expected mutations per copy: 1.0 P(no mutation): 0.369 L_max (sigma=10): 921
illustrative RNA virus expected mutations per copy: 1.0 P(no mutation): 0.368 L_max (sigma=10): 23026
```

### Satellites

A **satellite** is a subviral agent that depends on a helper virus for replication, whose nucleotide sequence is substantially unrelated to the helper genome, and which is not required for the helper's multiplication.

#### Classification

```mermaid
flowchart LR
    H["Helper virus"] --> R["Replicase, and often capsid and movement proteins"]
    R --> S1["Satellite virus: encodes own capsid protein"]
    R --> S2["Satellite RNA: uses helper capsid"]
    R --> S3["Satellite DNA: uses helper replication, movement, encapsidation"]
    S1 --> O["Outcomes in the host"]
    S2 --> O
    S3 --> O
    O --> O1["Symptom attenuation"]
    O --> O2["Symptom exacerbation"]
    O --> O3["Reduced helper accumulation"]
```

| Category | Features | Examples |
| --- | --- | --- |
| Satellite viruses | Encode and use their own capsid protein; replication requires helper | STMV, STNV, SPMV, XSV |
| Large satRNAs (~0.8–1.5 kb) | Encode a non-structural protein; linear | Satellite RNAs of nepoviruses (e.g., tomato black ring virus, Arabis mosaic virus) |
| Small linear satRNAs (<~700 nt) | Non-coding or minimal coding; use helper capsid | CMV satRNA (~335–405 nt), TCV satC and satD |
| Circular satRNAs (virusoids, ~320–390 nt) | Circular, often self-cleaving (hammerhead); encapsidated in sobemovirus capsids | vTMoV, LTSV, SNMV, SCMoV satRNAs |
| satDNAs | DNA satellites of begomoviruses and nanoviruses | Alphasatellites, betasatellites, deltasatellites |
| Satellite dsRNAs | Encode killer toxin; use helper capsid | Yeast M1, M2, M28 satellites with L-A helper |
| Virophages | dsDNA parasites of giant-virus replication factories | Sputnik, Mavirus, Zamilon |

Classification schemes continue to evolve, and some agents are described differently in older and newer taxonomies.

#### Satellite Viruses

- **Satellite tobacco mosaic virus (STMV):** a ~1,059 nt ssRNA genome encapsidated in a ~17 nm T=1 icosahedral capsid composed of 60 coat protein subunits. It requires tobacco mosaic virus (TMV) for replication. Its crystal structure revealed ordered RNA stem segments inside the capsid (Larson et al., 1998).
- **Satellite tobacco necrosis virus (STNV):** a small icosahedral virus encoding only its capsid protein. Its helper is tobacco necrosis virus.
- **Satellite panicum mosaic virus (SPMV):** helper-dependent on panicum mosaic virus; the satellite can exacerbate helper symptoms in some grass hosts.
- **Extra small virus (XSV):** a satellite of Macrobrachium rosenbergii nodavirus in freshwater prawns, an example outside plants.

#### Satellite RNAs

- **Cucumber mosaic virus (CMV) satRNAs:** replicated by the CMV-encoded polymerase and encapsidated in CMV particles. Outcomes depend on the satRNA variant, host, and CMV strain:
  - Many satRNAs attenuate symptoms and reduce helper accumulation.
  - Y-satRNA causes yellowing in tobacco by generating siRNAs that silence the chlorophyll biosynthesis gene **CHLI** (Shimura et al., 2011; Smith et al., 2011).
  - Necrogenic satRNAs can cause lethal necrosis in tomato.
- **Turnip crinkle virus (TCV) satC and satD:** satC is a recombinant derived from satD and fragments of the helper genome, and TCV satellites serve as models for RNA recombination.
- **Groundnut rosette disease:** satRNA of groundnut rosette virus is required for the disease complex, which also involves groundnut rosette assistor virus (needed for aphid transmission).
- **Bamboo mosaic virus satRNA:** encodes a 20 kDa protein while depending on its helper for replication.

#### Virusoids

Virusoids are circular satellite RNAs encapsidated in helper (sobemovirus) particles. They share features with Avsunviroidae, including a circular genome, self-cleaving hammerhead ribozymes, and rolling-circle replication, but they require a helper virus.

#### Satellite DNAs

- **Alphasatellites (~1.3 kb):** encode a replication-associated protein and can self-replicate, but depend on a helper begomovirus for movement and encapsidation.
- **Betasatellites (~1.35 kb):** depend on a begomovirus for replication, movement, and encapsidation, and encode **βC1**, a pathogenicity factor and RNA silencing suppressor. An example is cotton leaf curl Multan betasatellite.
- **Deltasatellites:** smaller DNA satellites associated with some begomoviruses, with less well understood functions.

#### Satellite dsRNAs of Fungi

In *Saccharomyces cerevisiae*, M satellite dsRNAs encode a preprotoxin that is processed into a secreted killer toxin, along with immunity. They depend on the L-A virus (a Totiviridae member) for capsid protein and RNA-dependent RNA polymerase.

#### Virophages

Virophages (family Lavidaviridae) replicate in the viral factories of giant viruses within protist cells.

- **Sputnik** (~18 kb dsDNA) was described in 2008 (La Scola et al.). It parasitizes mimivirus, reducing mimivirus yield and producing aberrant virions.
- **Mavirus** can integrate into the host genome and has been reported to protect host populations upon giant-virus infection.
- **Zamilon** and the proposed MIMIVIRE resistance mechanism in mimivirus remain debated.

#### Helper-Satellite Interactions

- **Replication dependence:** satellites use helper-encoded replicases (or helper-supplied host factors).
- **Competition:** satellite replication reduces helper replicase availability, often lowering helper titer.
- **Silencing interference:** satellite-derived small RNAs can target helper or host genes, as in CMV Y-satRNA and the CHLI gene.
- **Symptom outcome:** attenuation versus exacerbation is determined by satellite sequence, helper strain, and host species. Behavior may vary between experimental systems.

#### Biotechnological Applications

- **Biocontrol:** attenuating satRNAs have been used for cross-protection against CMV in crops such as pepper and tomato. Risks include mutation to virulent forms and breakdown of protection.
- **Virus-induced gene silencing (VIGS):** modified betasatellite vectors can deliver host gene fragments with a begomovirus to silence plant genes (e.g., Tao and Zhou, 2004).
- **Recombinant RNA production:** the eggplant latent viroid scaffold, with its tRNA ligase, has been used for producing recombinant RNA in *Escherichia coli* (Daròs laboratory).
- **Structural biology:** STMV is a model system for icosahedral capsid and RNA-packaging studies.

### Viroid-Like and Satellite-Like Agents Beyond Plants

- **Hepatitis delta virus (HDV):** a ~1.7 kb circular, highly self-complementary ssRNA genome with genomic and antigenomic ribozymes, encoding small and large delta antigens (the large form arises by ADAR-mediated RNA editing). It replicates by host RNA polymerase II through a rolling-circle mechanism and uses the hepatitis B virus envelope protein. It is classified in realm Ribozyviria, family Kolmioviridae, genus Deltavirus, and related deltaviruses have been found in non-human animals.
- **Retrozymes:** hammerhead ribozyme-containing retrotransposon derivatives that produce circular RNAs in plants. [Inference: possible evolutionary link to viroids.]
- **Viroid-like circular RNAs:** metatranscriptome mining has uncovered thousands of previously unknown viroid-like circular RNAs, many from non-plant sources (Lee et al., 2023).
- **Obelisks:** ~1 kb circular RNAs encoding "oblins," identified in human and microbial microbiomes (Zheludev et al., 2024). Their hosts and functions are largely unresolved, though one obelisk was associated with *Streptococcus sanguinis*. [Unverified: biological roles and host range.]
- **Ambiviruses and related fungal elements:** circular RNAs with ambigrammatic coding features found in fungi and other eukaryotes. [Inference: classification remains provisional.]

### Common Misconceptions

- Viroids do not encode proteins and do not have capsids.
- Viroids are not known to infect animals, but HDV is a viroid-like human pathogen that depends on a helper virus.
- Satellites are distinct from DI RNAs: satellites are unrelated in sequence to the helper, while DI RNAs are helper derivatives.
- A satellite is not necessarily harmful, and many reduce helper symptoms.

**Conclusion**

Viroids and satellites show how little genetic information is required for infectivity and how much biology is encoded in RNA structure alone. Viroids are autonomous, non-coding, circular RNA replicators that use host polymerases, ligases, and processing enzymes, and they cause disease largely through RNA-mediated mechanisms such as RNA silencing. Satellites are helper-dependent parasites of viruses that modulate infections and serve as tools in plant biotechnology and models in molecular evolution. Metagenomic discoveries of viroid-like circular RNAs and obelisks suggest this domain of biology is much larger than previously recognized.

**Related Topics**

- RNA silencing pathways (Dicer-like proteins, Argonaute, siRNA biogenesis)
- Hammerhead and other self-cleaving ribozymes
- Rolling-circle replication mechanisms
- Quasispecies theory and error catastrophe
- Defective interfering particles and RNA recombination
- Hepatitis delta virus and the realm Ribozyviria
- Virophages and giant virus ecology
- Begomovirus-satellite complexes and virus-induced gene silencing
- Plant quarantine and viroid diagnostics
- The RNA world hypothesis and the origin of replicators
- Prions and other non-conventional infectious agents