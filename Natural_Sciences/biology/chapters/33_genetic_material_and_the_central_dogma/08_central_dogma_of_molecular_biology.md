## Central Dogma of Molecular Biology


### Overview

The Central Dogma of Molecular Biology, formulated by Francis Crick in 1958 and restated in 1970, describes the directional flow of sequence information within biological systems: from DNA to RNA to protein. It specifies which transfers of biological information are commonly observed in nature and which are considered impossible under the framework as originally proposed.

**Key Points**

- Information flows in a specific direction: DNA → RNA → protein
- The dogma concerns transfer of *sequence information*, not chemical or energetic transformations
- Three general transfers (DNA→DNA, DNA→RNA, RNA→protein) are universal
- Special transfers (RNA→RNA, RNA→DNA) exist in certain viruses
- Crick explicitly excluded protein→protein, protein→RNA, and protein→DNA transfers
- Modern molecular biology has revealed regulatory complexity not captured in the original 1958 formulation, without invalidating its core sequence-information claims

### Historical Formulation

Crick's original 1958 statement distinguished between **general transfers** (believed to occur in all cells) and **special transfers** (occurring only in specific biological contexts, such as viral infection):

**General transfers:**

1. DNA → DNA (replication)
2. DNA → RNA (transcription)
3. RNA → protein (translation)

**Special transfers:**

4. RNA → RNA (RNA-dependent RNA replication, seen in RNA viruses)

5. RNA → DNA (reverse transcription, seen in retroviruses)

6. DNA → protein (direct translation from DNA; hypothetical, not established as biologically significant)

**Explicitly excluded transfers (never observed):**

- Protein → protein
- Protein → RNA
- Protein → DNA

[Unverified] The exclusion of protein-to-nucleic-acid information transfer remains empirically unfalsified in standard cellular biology; prion phenomena (discussed below) represent a conformational, not sequence-based, form of inheritance and do not violate this exclusion in the strict sense Crick intended.

### The Core Pathway

#### 1. Replication (DNA → DNA)

DNA polymerases copy the genome with high fidelity prior to cell division, using each parental strand as a template (semiconservative replication). This preserves genetic sequence information across generations.

#### 2. Transcription (DNA → RNA)

RNA polymerase synthesizes a complementary RNA strand using one strand of DNA as template. Products include messenger RNA (mRNA), transfer RNA (tRNA), ribosomal RNA (rRNA), and various non-coding regulatory RNAs (miRNA, siRNA, lncRNA, etc.).

#### 3. Translation (RNA → Protein)

Ribosomes decode the sequence of codons in mRNA into a sequence of amino acids, using tRNAs as adapter molecules and following the rules of the genetic code. This process converts nucleotide sequence information into polypeptide sequence information.

### Mermaid Diagram: Central Dogma Information Flow

```mermaid
flowchart LR
    DNA[DNA] -->|Replication| DNA
    DNA -->|Transcription| RNA[RNA]
    RNA -->|Translation| Protein[Protein]
    RNA -.->|Reverse Transcription - retroviruses| DNA
    RNA -.->|RNA Replication - RNA viruses| RNA
    Protein -.->|"No sequence transfer (excluded)"| DNA
    Protein -.->|"No sequence transfer (excluded)"| RNA
    Protein -.->|"No sequence transfer (excluded)"| Protein

    style Protein fill:#f9d5d5
    style DNA fill:#d5e8f9
    style RNA fill:#d5f9db
```

### Special and Exceptional Cases

| Transfer | Mechanism | Biological Context |
| --- | --- | --- |
| RNA → DNA | Reverse transcriptase | Retroviruses (HIV), retrotransposons (LINEs), telomerase (RNA template for DNA synthesis) |
| RNA → RNA | RNA-dependent RNA polymerase (RdRp) | RNA viruses (influenza, coronaviruses, poliovirus) |
| DNA → protein (direct) | Not established as a natural process | Hypothetical/experimental only |

**Telomerase** is a biologically important example of RNA→DNA information transfer occurring in normal (non-viral) eukaryotic cells: it carries an internal RNA template used to synthesize telomeric DNA repeats at chromosome ends, extending them without a conventional DNA template strand.

### Apparent Complications and Common Misconceptions

- **Misconception**: The central dogma states that "DNA makes RNA makes protein" as a rigid, universal rule with no exceptions. **Correction**: Crick's dogma is specifically about the impossibility of certain *sequence information* transfers (particularly out of protein); it was never a claim that all genetic information flows only forward through transcription and translation in every organism. Reverse transcription was predicted as theoretically consistent with the dogma years before its discovery in retroviruses (1970), precisely because it moves sequence information from RNA to DNA, not from protein.
- **Misconception**: Epigenetics and prions violate the central dogma. **Correction**: Epigenetic modifications (DNA methylation, histone modification) regulate gene *expression* but do not alter the underlying nucleotide sequence information; they operate on top of the dogma's information-flow framework rather than contradicting it. Prion propagation (misfolded protein templating the misfolding of normal protein) is a form of conformational, not sequence, inheritance — [Inference] this is generally considered outside the scope of what Crick's sequence-hypothesis was meant to address, though it is sometimes informally described as an "exception" in less careful summaries.
- **Misconception**: Not all RNA is translated into protein, so the dogma is "wrong." **Correction**: The dogma describes possible/impossible directions of sequence information transfer, not that every RNA molecule must be translated. Non-coding RNAs (rRNA, tRNA, miRNA, lncRNA) are legitimate end-products of transcription that do not proceed to translation, which is fully consistent with the dogma as formulated.

### Regulatory Complexity Beyond the Original Dogma

Modern molecular biology has added substantial regulatory nuance without violating the sequence-information claims:

- **Alternative splicing**: A single gene (DNA) can yield multiple distinct mRNA isoforms and protein products
- **RNA editing**: Post-transcriptional modification of RNA sequence (e.g., A-to-I editing by ADAR enzymes) can alter the sequence information carried by RNA relative to its DNA template
- **Post-translational modification**: Proteins are modified after translation (phosphorylation, ubiquitination, glycosylation), altering function without altering sequence information flow direction
- **Non-coding RNA regulation**: miRNAs and siRNAs regulate translation and mRNA stability, representing RNA-to-RNA/RNA-protein regulatory interactions distinct from the sequence-transfer pathways in the dogma

### Worked Example: Tracing Information Flow in HIV

HIV is a retrovirus and illustrates several dogma pathways within a single life cycle:

1. Viral RNA genome enters host cell (RNA)
2. **Reverse transcriptase** converts viral RNA → proviral DNA (RNA → DNA, a special transfer)
3. Proviral DNA integrates into host genome via integrase
4. Host RNA polymerase II transcribes proviral DNA → viral mRNA (DNA → RNA, general transfer)
5. Host/viral machinery translates viral mRNA → viral proteins (RNA → protein, general transfer)
6. New viral RNA genomes are also transcribed directly from proviral DNA for packaging into progeny virions (DNA → RNA)

This demonstrates that the "special transfer" (reverse transcription) operates alongside, rather than replacing, the general transfers within the same organism's life cycle.

### SVG Illustration: Full Central Dogma Map with Exceptions (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Central Dogma: Permitted and Excluded Transfers (svg_diagram)</text>
<circle cx="140" cy="150" r="55" fill="#bee3f8" stroke="#2b6cb0" stroke-width="2" />
<text x="140" y="155" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a365d">DNA</text>
<circle cx="350" cy="150" r="55" fill="#c6f6d5" stroke="#2f855a" stroke-width="2" />
<text x="350" y="155" text-anchor="middle" font-size="16" font-weight="bold" fill="#22543d">RNA</text>
<circle cx="560" cy="150" r="55" fill="#fed7d7" stroke="#c53030" stroke-width="2" />
<text x="560" y="155" text-anchor="middle" font-size="16" font-weight="bold" fill="#742a2a">Protein</text>
<path d="M140,95 A50,50 0 1,1 139,95" fill="none" stroke="#2b6cb0" stroke-width="2" marker-end="url(#arrow)" />
<text x="140" y="55" text-anchor="middle" font-size="10" fill="#2b6cb0">Replication</text>
<line x1="195" y1="150" x2="295" y2="150" stroke="#2f855a" stroke-width="3" marker-end="url(#arrow)" />
<text x="245" y="140" text-anchor="middle" font-size="10" fill="#2f855a">Transcription</text>
<line x1="405" y1="150" x2="505" y2="150" stroke="#c53030" stroke-width="3" marker-end="url(#arrow)" />
<text x="455" y="140" text-anchor="middle" font-size="10" fill="#c53030">Translation</text>
<path d="M295,180 Q245,230 195,180" fill="none" stroke="#805ad5" stroke-width="2" stroke-dasharray="6,3" marker-end="url(#arrowpurple)" />
<text x="245" y="240" text-anchor="middle" font-size="10" fill="#805ad5">Reverse Transcription (special)</text>
<line x1="530" y1="210" x2="380" y2="210" stroke="#e53e3e" stroke-width="2" stroke-dasharray="2,4" />
<text x="450" y="225" text-anchor="middle" font-size="9" fill="#e53e3e">Excluded: protein → RNA</text>
<line x1="530" y1="240" x2="170" y2="240" stroke="#e53e3e" stroke-width="2" stroke-dasharray="2,4" />
<text x="350" y="255" text-anchor="middle" font-size="9" fill="#e53e3e">Excluded: protein → DNA</text>
</svg>

**Related Topics**

- Structure and function of DNA/RNA polymerases
- Genetic code and codon-anticodon pairing
- Reverse transcription and retroviral life cycles
- Epigenetic regulation of gene expression
- RNA splicing and post-transcriptional modification
- Prions and non-nucleic-acid inheritance