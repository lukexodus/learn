## Gel Electrophoresis

### Overview

Gel electrophoresis is a technique for separating nucleic acid or protein molecules based primarily on size (and, in some protein applications, charge or shape), by driving charged molecules through a porous gel matrix under an applied electric field. It is one of the most widely used analytical and preparative methods in molecular biology, underlying applications ranging from routine cloning verification to diagnostic testing and forensic analysis.

### Basic Physical Principle

**Key Points**

- Nucleic acids (DNA and RNA) are uniformly negatively charged along their phosphate backbone, giving them a roughly constant charge-to-mass ratio regardless of sequence; this allows separation to be driven predominantly by molecular size rather than intrinsic charge differences.
- When an electric field is applied across a gel, negatively charged nucleic acid molecules migrate toward the positive electrode (anode).
- The gel matrix acts as a molecular sieve: smaller fragments navigate the pore network more readily and migrate faster, while larger fragments are impeded more and migrate more slowly, resulting in separation by size after a defined run time.
- Migration distance is inversely, though non-linearly, related to the logarithm of fragment size across most of the practically useful separation range, a relationship exploited for size estimation using a co-run size marker/ladder of known fragment sizes.

### Agarose Gel Electrophoresis

**Key Points**

- **Agarose**, a polysaccharide derived from seaweed, is the standard matrix for separating DNA fragments ranging from roughly 100 base pairs to several tens of kilobases (with specialized variants extending this range, see below).
- **Gel concentration** determines pore size and thus the effective separation range: higher agarose percentages (e.g., 2-3%) create smaller pores, better resolving smaller fragments, while lower percentages (e.g., 0.5-1%) create larger pores, better suited for resolving larger fragments; a typical general-purpose gel for standard cloning verification is often prepared around 0.8-1.2% agarose.
- **Running buffer**: commonly **TAE (Tris-acetate-EDTA)** or **TBE (Tris-borate-EDTA)**; TBE offers somewhat better buffering capacity for longer runs, while TAE is often preferred for applications requiring subsequent DNA extraction from the gel due to generally reported higher recovery efficiency in some protocols. [Common laboratory practice/rules of thumb; exact preference can vary by specific downstream application and protocol]
- **Visualization**: DNA is typically visualized using an intercalating fluorescent dye, most classically **ethidium bromide** (which intercalates between DNA base pairs and fluoresces under UV light), though safer alternative dyes (e.g., SYBR Safe and related products) are now widely used due to ethidium bromide's mutagenic properties.

### Diagram: General Gel Electrophoresis Setup and Migration

```mermaid
flowchart LR
    A["Sample wells (loaded with DNA + loading dye)"] -->|"Electric field applied: cathode to anode"| B["Larger fragments: migrate slowly, remain near wells"]
    A --> C["Smaller fragments: migrate faster, travel further"]
    D["Molecular weight ladder (known sizes)"] -->|Run alongside samples| E["Used to estimate unknown fragment sizes by comparison"]
```

### Specialized Agarose Electrophoresis: Pulsed-Field Gel Electrophoresis (PFGE)

**Key Points**

- Standard constant-field agarose electrophoresis loses resolving power for very large DNA fragments (roughly above 20-50 kb), since large linear DNA molecules tend to migrate at a similar, size-independent rate under a constant unidirectional field (a phenomenon related to DNA reptation dynamics through the gel pores).
- **Pulsed-field gel electrophoresis (PFGE)** periodically alternates the direction of the applied electric field, forcing large DNA molecules to repeatedly reorient before continuing migration; because reorientation time scales with molecular size, this restores size-dependent separation for very large fragments (up to several megabases), making PFGE the standard method for applications such as bacterial strain typing, chromosome-sized DNA analysis, and large genomic fragment sizing (e.g., verifying intact BAC or YAC clones).

### Polyacrylamide Gel Electrophoresis (PAGE)

**Key Points**

- **Polyacrylamide**, formed by polymerization of acrylamide and a crosslinking agent (bis-acrylamide) in the presence of a catalyst (commonly ammonium persulfate and TEMED), provides smaller, more finely tunable pore sizes than agarose, making it the preferred matrix for higher-resolution separation of smaller nucleic acid fragments (e.g., PCR primers, short oligonucleotides, DNA sequencing fragments in older Sanger sequencing formats) and for protein separation.
- **Native PAGE**: run under non-denaturing conditions, preserving nucleic acid secondary structure or protein folding/complex formation; used when native conformation or protein-protein/protein-nucleic acid interactions are of interest.
- **Denaturing PAGE**: for DNA/RNA, typically includes urea to disrupt secondary structure, ensuring separation reflects true fragment length rather than folded conformation; important for applications such as resolving single-stranded RNA fragments of similar length but different secondary structure.
- **SDS-PAGE (for proteins)**: sodium dodecyl sulfate (SDS) coats proteins with a roughly uniform negative charge-to-mass ratio (denaturing the protein and masking its intrinsic charge), allowing protein separation to occur predominantly by molecular weight rather than native charge or shape — directly analogous in purpose to the size-based separation achieved for nucleic acids on agarose.

### Comparison Table: Agarose vs. Polyacrylamide Gel Electrophoresis

| Feature | Agarose | Polyacrylamide (PAGE) |
| --- | --- | --- |
| Typical resolving size range | ~100 bp to tens of kb (Mb range with PFGE) | ~1 bp to ~1 kb (fine resolution) |
| Pore size tunability | Coarser, less precise control | Finer, more precise control via acrylamide %/crosslinking |
| Common applications | Routine DNA cloning checks, restriction digests, general fragment sizing | Sequencing gels (historical), primer/oligo QC, SDS-PAGE protein separation |
| Casting/handling | Simple, poured and set at room temperature | More technically involved; acrylamide is a neurotoxin requiring careful handling |
| DNA/protein recovery from gel | Relatively straightforward (gel extraction kits) | Generally more technically demanding |

### Sample Preparation and Loading

**Key Points**

- **Loading dye/buffer**: typically includes a dense agent (e.g., glycerol or sucrose) to allow the sample to sink into the well, along with tracking dyes (e.g., bromophenol blue, xylene cyanol) that migrate at roughly predictable rates, providing a visual indicator of run progress without needing to directly visualize the (often initially invisible without staining) DNA itself.
- **Molecular weight markers/ladders**: a mixture of DNA fragments of known, defined sizes run in a parallel lane, used as a reference for size estimation of experimental sample bands by direct visual or software-assisted comparison of migration distance.

### Downstream Applications

**Key Points**

- **Diagnostic/verification digests**: confirming successful cloning, restriction mapping, and plasmid identity by comparing observed restriction fragment sizes to those predicted from a sequence map.
- **PCR product verification**: confirming successful amplification and expected product size following a PCR reaction.
- **Southern and Northern blotting**: gel-separated DNA (Southern) or RNA (Northern) is subsequently transferred to a membrane for probe-based detection of specific sequences.
- **DNA fragment purification**: bands of interest can be excised from the gel and purified (e.g., via commercial gel extraction kits) for downstream cloning or sequencing applications.
- **Forensic and diagnostic genotyping**: certain established genetic testing applications (e.g., some short tandem repeat, STR, profiling methods) rely on precise fragment-size-based separation, though many modern high-throughput genotyping and sequencing applications have increasingly supplemented or replaced traditional gel-based approaches with capillary electrophoresis or sequencing-based methods for improved throughput and precision.

### Example: Interpreting a Diagnostic Digest Gel

**Example**

A plasmid construct is expected to yield two fragments of 3000 bp and 1500 bp when digested with a specific restriction enzyme combination, based on the predicted sequence map. After running the digest on an agarose gel alongside a DNA ladder, only a single band is observed at approximately 4500 bp.

**Interpretation:**

- The observed single ~4500 bp band (rather than the expected two bands summing to the same total size) suggests that the digestion reaction did not proceed to completion at one of the two expected cut sites, or that one of the two anticipated restriction sites is absent from the actual construct (e.g., due to a cloning error, unexpected mutation, or an incorrect sequence map assumption).
- [Inference] Distinguishing between an incomplete digestion (technical issue) versus an actual missing restriction site (construct error) would require follow-up experiments, such as extending digestion time/enzyme amount to rule out incomplete digestion, or sequencing the relevant region of the construct to directly confirm the presence or absence of the expected restriction site.

### Next Steps

- **Related Topics**:
  - Restriction enzymes and diagnostic digestion strategies
  - Southern blotting and Northern blotting techniques
  - SDS-PAGE and protein molecular weight analysis
  - Pulsed-field gel electrophoresis for large DNA fragment/chromosome analysis
  - Capillary electrophoresis and its role in modern genotyping/sequencing
  - PCR product verification and troubleshooting