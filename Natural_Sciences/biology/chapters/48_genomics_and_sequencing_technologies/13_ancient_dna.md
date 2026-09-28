## Ancient DNA

### Overview

Ancient DNA (aDNA) refers to genetic material recovered from the remains of organisms that died anywhere from decades to hundreds of thousands of years ago, including bones, teeth, hair, sediments, museum specimens, and preserved soft tissue. Because DNA degrades over time through hydrolytic and oxidative damage, aDNA is characterized by short fragment length, low copy number, and chemical damage patterns that distinguish it from modern DNA contamination.

### Molecular Damage Patterns

**Key Points**

- **Fragmentation**: Post-mortem degradation cleaves the DNA backbone, producing short fragments typically 30–150 bp long, with average length decreasing with sample age and poor preservation conditions.
- **Deamination**: Cytosine deamination to uracil accumulates at fragment ends (single-stranded overhangs), which polymerases read as thymine during library amplification. This produces the diagnostic signature of elevated C-to-T substitutions at the 5' end and complementary G-to-A substitutions at the 3' end.
- **Depurination**: Loss of purine bases (especially at sites adjacent to breakpoints) weakens the sugar-phosphate backbone and promotes further strand breakage, contributing to the characteristic fragmentation pattern.
- **Miscoding lesions**: Beyond deamination, oxidative damage and other lesions can cause additional low-frequency miscoding, though C-to-T/G-to-A remains the dominant and most diagnostic signal.

These damage patterns are not merely artifacts to remove — they are used positively as authentication evidence that a DNA extract is genuinely ancient rather than modern contamination.

$$P(\text{C} \to \text{T at position } i) = \lambda e^{-\delta i} + c$$

Where $\lambda$ is the initial deamination rate at the fragment terminus, $\delta$ is the decay constant with distance from the end, and $c$ is a background constant — a simplified model of the exponential decay typically fit to observed damage profiles (e.g., in tools like mapDamage).

### Sample Sources and Preservation

**Key Points**

- **Skeletal material**: Petrous bone (temporal bone, specifically the cochlea) yields the highest endogenous DNA content among skeletal elements due to its dense, vitreous-like structure, often outperforming other bones by an order of magnitude or more.
- **Dental cementum and dentine**: A frequently used alternative to petrous bone, particularly when the skull is unavailable or culturally sensitive to sample.
- **Permafrost and cold environments**: Low, stable temperatures dramatically slow hydrolytic damage, enabling recovery of DNA from remains tens of thousands of years old (e.g., woolly mammoth, ancient horse specimens exceeding 500,000–700,000 years from Arctic permafrost).
- **Sedimentary ancient DNA (sedaDNA)**: DNA shed by organisms into soil, cave sediments, or lake sediments, recoverable without skeletal remains; used to detect species presence in caves and reconstruct paleoenvironments.
- **Museum specimens**: Formalin-fixed or dried specimens present unique challenges (crosslinking, chemical fixation) but expand the available time depth and geographic sampling for recent extinctions and population studies.

[Inference] Preservation is governed largely by temperature, pH, and burial environment, with cool, dry, or anoxic conditions generally favoring DNA survival, though exact degradation kinetics vary by burial context and are not fully predictable from temperature alone.

### Laboratory Workflow

**Example**

1. **Dedicated clean-room facilities**: Physically isolated from modern DNA/PCR-product laboratories, with positive air pressure, UV irradiation, and strict one-way workflow to prevent contamination.
2. **Decontamination of sample surface**: UV irradiation and mechanical removal of the outer surface layer (bleach treatment, sanding) to strip exogenous DNA before powdering.
3. **Extraction**: Optimized protocols (e.g., silica-based binding buffers with guanidinium thiocyanate) tuned to retain very short DNA fragments, which standard extraction kits may lose.
4. **Library preparation**:
   - Blunt-end repair and adapter ligation for double-stranded libraries, or
   - Single-stranded library preparation (better suited for highly fragmented, damaged templates)
5. **USER/UDG treatment (optional)**: Uracil-DNA-glycosylase and Endonuclease VIII ("USER" enzyme mix) excise uracils, removing deamination-derived errors at fragment ends at the cost of reduced authentication signal (partial or "half-UDG" treatment is often used as a compromise, retaining a terminal damage signal for authentication).
6. **Target enrichment**: Hybridization capture (e.g., whole-genome in-solution capture, SNP-panel capture such as the widely used 1240K/390K panel sets in human population genetics) to enrich for endogenous DNA over microbial background.
7. **Sequencing**: High-throughput short-read sequencing (typically Illumina platforms), matched to short fragment lengths.
8. **Bioinformatic authentication and analysis**: Mapping to reference genomes, damage-pattern assessment, contamination estimation, and downstream population-genetic or phylogenetic analysis.

### Bioinformatic Authentication

**Key Points**

- **Damage pattern verification**: Tools such as mapDamage quantify the characteristic C-to-T/G-to-A terminal misincorporation curve; a genuine ancient sample should show this decay pattern, while modern contamination will not.
- **Fragment length distribution**: Short, Poisson- or log-normal-like length distributions peaking well below typical modern shotgun library fragment sizes support authenticity.
- **Contamination estimation**: For human aDNA, mitochondrial or X-chromosome haploid contamination estimates (e.g., via tools like ContamMix or ANGSD-based methods) quantify the proportion of modern human DNA contaminating the extract.
- **Edit distance/mismap rate filtering**: Reads are typically filtered by mapping quality and edit distance to reference to reduce false-positive alignments from degraded, damaged fragments.

### Applications

**Key Points**

- **Human evolutionary history**: Sequencing of Neanderthal and Denisovan genomes revealed interbreeding with anatomically modern humans, contributing detectable ancestry in present-day non-African populations.
- **Population genetics and migration**: Time-series aDNA sampling has reconstructed large-scale population turnovers, such as Neolithic farming expansions and Bronze Age steppe migrations into Europe.
- **Pathogen evolution**: Recovery of ancient pathogen genomes (e.g., *Yersinia pestis* from plague-era burials) has traced the historical spread and evolution of infectious disease.
- **De-extinction and conservation genomics**: aDNA from extinct megafauna (mammoths, moas) informs phylogenetics and, controversially, de-extinction research programs.
- **Domestication studies**: Tracing genetic changes in domesticated plants and animals (dogs, horses, cereals) over millennia.

### Diagram: Ancient DNA Damage Signature (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">C-to-T Misincorporation Frequency by Position (svg_diagram)</text>

<line x1="70" y1="300" x2="580" y2="300" stroke="#333" stroke-width="2" />
<line x1="70" y1="60" x2="70" y2="300" stroke="#333" stroke-width="2" />

<text x="325" y="335" text-anchor="middle" font-size="13" fill="#333">Position from 5' fragment end (bp)</text>

<text x="25" y="180" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 25 180)">C→T Frequency</text>



<polyline fill="none" stroke="`#c0392b`" stroke-width="3" points="70,90 100,120 130,150 160,175 190,196 220,214 250,228 280,240 310,250 340,258 400,268 460,275 520,280 580,283" />


<line x1="70" y1="283" x2="580" y2="283" stroke="#2980b9" stroke-width="2" stroke-dasharray="6,4" />
<text x="500" y="275" font-size="12" fill="#2980b9">Modern DNA baseline</text>
<text x="140" y="105" font-size="12" fill="#c0392b">Ancient DNA (5' C→T decay)</text>


<text x="70" y="315" font-size="11" text-anchor="middle" fill="#333">0</text>

<text x="220" y="315" font-size="11" text-anchor="middle" fill="#333">5</text>

<text x="400" y="315" font-size="11" text-anchor="middle" fill="#333">15</text>

<text x="580" y="315" font-size="11" text-anchor="middle" fill="#333">25</text>

</svg>

### Diagram: Ancient DNA Workflow (svg_diagram)

```mermaid
flowchart TD
    A[Sample collection: bone, tooth, sediment] --> B[Clean-room decontamination]
    B --> C[DNA extraction: short-fragment protocol]
    C --> D[Library preparation: dsDNA or ssDNA]
    D --> E{UDG treatment?}
    E -->|Full UDG| F[Damage removed, error-corrected]
    E -->|Half/No UDG| G[Damage retained for authentication]
    F --> H[Target enrichment / capture]
    G --> H
    H --> I[High-throughput sequencing]
    I --> J[Mapping and damage authentication]
    J --> K[Population genetic / phylogenetic analysis]
```

### Conclusion

Ancient DNA research combines specialized wet-lab protocols designed around extreme fragmentation and damage with bioinformatic authentication frameworks that turn degradation itself into evidence of authenticity. The field has matured from single-locus mitochondrial studies into whole-genome, multi-individual time-series analyses that directly test hypotheses about human evolution, migration, disease history, and domestication.

### Related Topics

- Neanderthal and Denisovan genome sequencing
- Sedimentary ancient DNA (sedaDNA) methodology
- Ancient pathogen genomics (paleomicrobiology)
- Population genetic tools: PCA, ADMIXTURE, f-statistics for aDNA
- Radiocarbon dating and chronological calibration of aDNA samples
- Single-stranded vs. double-stranded library preparation methods
- HUDSON/READ and kinship estimation from low-coverage aDNA