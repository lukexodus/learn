## RNA Polymerases


### Overview

**Key Points**

- RNA polymerases (RNAPs) are enzymes that synthesize RNA from a DNA template, catalyzing template-directed phosphodiester bond formation in the 5′→3′ direction without requiring a primer, unlike DNA polymerases.
- Bacteria, archaea, and eukaryotes differ substantially in RNA polymerase complexity and number: bacteria use a **single multi-subunit RNAP** for all transcription, while eukaryotes possess **multiple specialized nuclear RNAPs** (Pol I, II, III, plus additional plant-specific Pol IV/V), each dedicated to distinct classes of RNA.
- All cellular RNAPs share a conserved catalytic core architecture (the "crab-claw" structure with a double-psi-beta-barrel active site) and use a **two-metal-ion mechanism** for nucleotidyl transfer, reflecting deep evolutionary conservation across all domains of life.

### General Catalytic Mechanism

- RNAP catalyzes the reaction: $(\text{RNA})_n + \text{NTP} \rightarrow (\text{RNA})_{n+1} + \text{PP}_i$, extending the growing RNA chain by nucleophilic attack of the RNA 3′-OH on the α-phosphate of an incoming ribonucleoside triphosphate.
- **Two-metal-ion mechanism**: two Mg²⁺ ions, coordinated by a conserved triad of aspartate residues in the active site, position and activate the 3′-OH nucleophile (metal A) and stabilize the pentacovalent transition state and pyrophosphate leaving group (metal B) — this mechanism is essentially universal across DNA and RNA polymerases.
- RNAP synthesizes RNA complementary and antiparallel to the **template strand**, reading 3′→5′ along the template while synthesizing RNA 5′→3′; the non-template strand has the same sequence as the RNA product (with U replacing T), and is termed the **coding (sense) strand**.
- Unlike replicative DNA polymerases, RNAP **initiates synthesis de novo** without a primer and generally lacks robust proofreading exonuclease activity (though transcript cleavage/backtracking-based fidelity mechanisms exist, see below), resulting in a higher error rate (~10⁻⁴ to 10⁻⁵) than replicative DNA synthesis.

$$(\text{RNA})_n\text{-3'-OH} + \text{NTP} \xrightarrow{\text{2 Mg}^{2+}} (\text{RNA})_{n+1}\text{-3'-OH} + \text{PP}_i$$

### Bacterial RNA Polymerase

- **Core enzyme** composition: **α₂ββ′ω** — two alpha subunits (assembly scaffold, interaction with regulatory factors), one beta and one beta-prime subunit (forming the catalytic cleft, each contributing to the active site), and omega (assembly chaperone/stability).
- The core enzyme alone can elongate RNA but cannot specifically initiate transcription at promoters.
- **Holoenzyme** = core enzyme + a dissociable **sigma (σ) factor**, which confers promoter-sequence specificity, enabling recognition of conserved promoter elements (canonically the **-10 (Pribnow box, consensus TATAAT)** and **-35 (consensus TTGACA)** elements upstream of the transcription start site in the primary sigma factor, σ⁷⁰, pathway).
- **Alternative sigma factors** (e.g., σ³² for heat shock response, σ⁵⁴ for nitrogen metabolism with distinct promoter architecture and activator requirements) redirect the same core enzyme to different regulons in response to environmental or developmental cues, a key point of bacterial transcriptional regulation.
- Rifampicin and related **rifamycin antibiotics** bind the beta subunit, blocking RNA chain elongation shortly after initiation — a clinically important mechanism exploited in tuberculosis treatment.

```mermaid
graph TD
    A["Core enzyme: alpha2-beta-beta'-omega"] --> B["+ sigma factor"]
    B --> C[Holoenzyme]
    C --> D["Promoter recognition (-10/-35)"]
    D --> E["Open complex formation"]
    E --> F["Initiation, sigma release"]
    F --> G["Elongation (core enzyme alone)"]
```

### Eukaryotic Nuclear RNA Polymerases

Eukaryotes partition transcription among three principal nuclear RNAPs, distinguished originally by differential sensitivity to the mushroom toxin **α-amanitin** and by the class of RNA each transcribes.

| Polymerase | Products | α-Amanitin Sensitivity | Key Features |
| --- | --- | --- | --- |
| **RNA Pol I** | Pre-rRNA (28S, 18S, 5.8S) | Insensitive | Located in the nucleolus; transcribes the major rRNA precursor from tandemly repeated rDNA genes |
| **RNA Pol II** | mRNA precursors (pre-mRNA), most snRNAs, miRNA/lncRNA precursors | Highly sensitive (low dose) | Possesses the **C-terminal domain (CTD)** on its largest subunit, central to co-transcriptional processing coupling |
| **RNA Pol III** | tRNA, 5S rRNA, U6 snRNA, other small structural/regulatory RNAs | Sensitive (higher dose than Pol II) | Uses internal promoter elements for many of its genes (Box A/Box B in tRNA genes) |

- All three eukaryotic nuclear RNAPs share a **conserved core of subunits homologous to bacterial α, β, β′, ω**, plus additional polymerase-specific subunits and shared subunits used across multiple polymerases, reflecting their common evolutionary ancestry with the universal RNAP catalytic core.
- **Plants** additionally possess **RNA Pol IV and Pol V**, specialized, plant-lineage-specific polymerases (evolutionarily derived from Pol II) involved in **RNA-directed DNA methylation (RdDM)** and transposon/heterochromatin silencing pathways.
- **Mitochondria and chloroplasts** use their own distinct, typically single-subunit, bacteriophage-T7-like RNA polymerases (nuclear-encoded, organellar-targeted) for organellar genome transcription — mechanistically unrelated to the multi-subunit cellular RNAPs despite performing an analogous function.

### The RNA Pol II C-Terminal Domain (CTD) and Co-Transcriptional Coordination

- The largest subunit of Pol II bears a unique **CTD** composed of tandem repeats of the heptapeptide consensus **Tyr1-Ser2-Pro3-Thr4-Ser5-Pro6-Ser7** (52 repeats in humans, fewer in simpler eukaryotes).
- The CTD undergoes dynamic, stage-specific **phosphorylation** (chiefly at Ser5 and Ser2, catalyzed by different cyclin-dependent kinases such as CDK7 and CDK9/P-TEFb respectively) that creates a shifting "CTD code" recruiting distinct processing factors at different transcription cycle stages: **Ser5-phosphorylated CTD** (enriched near promoters, shortly after initiation) recruits the **capping enzyme** machinery, while **Ser2-phosphorylated CTD** (enriched during elongation and near the 3′ end) recruits **splicing** and **3′-end cleavage/polyadenylation** factors.
- This CTD-based coordination physically and temporally couples **transcription with co-transcriptional RNA processing** (5′ capping, splicing, 3′ cleavage/polyadenylation), a central organizing principle of eukaryotic gene expression.

```mermaid
graph LR
    A["Pol II CTD: unphosphorylated"] -->|CDK7, initiation| B["Ser5-P CTD"]
    B -->|recruits| C["5' capping enzyme"]
    B -->|CDK9/P-TEFb, elongation| D["Ser2-P CTD"]
    D -->|recruits| E["Splicing and 3' cleavage/polyadenylation factors"]
```

### Fidelity, Proofreading, and Backtracking

- RNAP lacks a dedicated 3′→5′ exonuclease proofreading domain analogous to replicative DNA polymerases, but transcriptional fidelity is enhanced through **intrinsic and factor-stimulated transcript cleavage**: when RNAP incorporates an incorrect nucleotide, it can **backtrack** (reverse translocate along the DNA/RNA), extruding the 3′ end of the nascent RNA from the active site.
- In bacteria, the backtracked transcript is cleaved by RNAP's intrinsic activity, stimulated by factors such as **GreA/GreB**; in eukaryotes, the analogous factor is **TFIIS**, which stimulates Pol II's intrinsic cleavage activity to remove the misincorporated (or backtracked, paused) 3′ end, allowing resumed elongation with a corrected 3′ terminus.
- Backtracking and its resolution also play roles unrelated to fidelity per se, including **transcriptional pausing regulation** and resolving collisions with DNA lesions or other machinery (e.g., replication forks), linking basic RNAP mechanism to transcription-coupled repair pathways.

`[Inference]` The relative quantitative contribution of backtracking-associated cleavage versus other fidelity mechanisms (e.g., NTP selection specificity at the insertion step) to overall transcriptional accuracy likely varies between bacterial and eukaryotic systems and across gene contexts, so specific fidelity figures should be checked against the relevant primary literature rather than assumed uniform.

### Structural Conservation Across Domains of Life

- Despite differing subunit numbers (bacterial core: 5 subunits; eukaryotic Pol II core: 12 subunits, including additional subunits shared with Pol I/III), the catalytic centers of bacterial, archaeal, and all three eukaryotic nuclear RNAPs are built around a homologous **double-psi-beta-barrel (DPBB) fold** contributed by the two largest subunits, forming the crab-claw-shaped DNA-binding cleft and active site.
- **Archaeal RNAP** is structurally and subunit-compositionally the closest single-enzyme homolog to eukaryotic Pol II, consistent with the evolutionary model that eukaryotic transcription machinery arose from an archaeal-like ancestral polymerase, with bacterial RNAP representing an independently streamlined lineage.
- This structural conservation underlies the broad (though not universal) cross-reactivity of certain RNAP-targeting inhibitors and the general applicability of mechanistic insights from bacterial RNAP structural studies (heavily informed by X-ray crystallography of *Thermus aquaticus* and *E. coli* RNAP) to eukaryotic systems.

### Example: Rifampicin Inhibition of Bacterial RNAP

**Example**

- Rifampicin binds within the **DNA/RNA channel of the beta subunit**, physically blocking elongation of the nascent RNA once it reaches approximately 2–3 nucleotides in length, without interfering with NTP binding or the first phosphodiester bond formation itself — explaining rifampicin's selective inhibition of transcription **initiation-to-elongation transition** rather than catalysis per se.
- Because rifampicin binds a site absent from eukaryotic Pol II, it exhibits selective toxicity toward bacteria, forming the basis for its clinical use as a first-line antitubercular agent; resistance commonly arises via point mutations in the *rpoB* gene (encoding the beta subunit) at or near the rifampicin-binding pocket.

### Related Topics

- Bacterial transcription initiation: sigma factors and promoter recognition
- Eukaryotic Pol II transcription initiation: general transcription factors (TFIID, TFIIH, etc.) and the pre-initiation complex
- mRNA processing: 5' capping, splicing, and 3' polyadenylation
- Transcriptional pausing, termination, and antitermination mechanisms
- Transcription-coupled DNA repair
- RNA-directed DNA methylation (RdDM) and plant-specific Pol IV/V
- Antibiotics targeting bacterial RNA polymerase and resistance mechanisms