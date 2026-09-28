## Base Editing and Prime Editing


### Overview and Rationale

Base editing and prime editing are precision genome editing technologies developed to overcome key limitations of standard CRISPR-Cas9 editing — namely, its reliance on double-strand breaks (DSBs) and the low efficiency of homology-directed repair (HDR) in most cell types. Both technologies repurpose the Cas9 DNA-targeting scaffold while replacing or supplementing its nuclease activity with chemistry that directly rewrites DNA sequence, largely avoiding DSB formation and its associated risks (large indels, chromosomal rearrangements, translocations).

**Key Points**

- Base editors perform direct chemical conversion of one nucleotide to another within a small editing window
- Prime editors act as a "search-and-replace" system capable of insertions, deletions, and all possible base-to-base conversions, encoded directly in an extended guide RNA
- Both are considered "precision" or "next-generation" editing tools, distinct from standard NHEJ/HDR-based CRISPR editing

### Base Editing

#### Core Architecture

A base editor fuses a catalytically impaired Cas9 (typically a nickase, Cas9n, retaining only one active nuclease domain) to a deaminase enzyme, and usually includes additional domains to protect and channel the editing outcome.

```mermaid
flowchart TD
    A[sgRNA + Cas9 nickase-deaminase fusion] --> B[Complex binds target via PAM + sgRNA complementarity]
    B --> C[R-loop forms - displaced ssDNA strand exposed]
    C --> D[Deaminase acts on exposed ssDNA within editing window]
    D --> E[Cas9 nickase nicks the non-edited strand]
    E --> F[Cell repair machinery uses edited strand as template]
    F --> G[Base pair conversion fixed into both strands]
```

**Key Points**

- Only the non-target (displaced) single-stranded DNA within the R-loop is accessible to the deaminase, restricting editing to a defined window of a few nucleotides at a specific distance from the PAM
- Nicking the non-edited (target) strand biases the cell's mismatch repair machinery toward using the edited strand as the template, increasing the efficiency with which the edit becomes permanently fixed in the genome
- A uracil/inosine glycosylase inhibitor domain is often included in cytosine base editors to block the cell's base excision repair pathway from reversing the U:G intermediate before it is fixed as a permanent change

#### Cytosine Base Editors (CBEs)

Use a cytidine deaminase (e.g., APOBEC1) to convert cytosine to uracil on the exposed single-stranded DNA. Uracil is read as thymine by DNA replication and repair machinery, and after replication or repair, the complementary strand is converted to adenine, yielding a net C•G to T•A conversion.

$$\text{CBE: } C \bullet G \longrightarrow U \bullet G \longrightarrow T \bullet A$$

#### Adenine Base Editors (ABEs)

Use a laboratory-evolved adenine deaminase (since no natural DNA adenine deaminase was known prior to their development) to convert adenine to inosine, which is read as guanine by polymerases, yielding a net A•T to G•C conversion.

$$\text{ABE: } A \bullet T \longrightarrow I \bullet T \longrightarrow G \bullet C$$

**Key Points**

- ABEs were developed via extensive directed evolution of a bacterial tRNA adenine deaminase (TadA) to accept single-stranded DNA as a substrate, since no natural enzyme performed this chemistry
- Together, CBEs and ABEs can correct the two transition mutation types (C↔T and A↔G), which together account for a substantial proportion of known human pathogenic point mutations
- Base editors cannot directly perform transversions (e.g., C to A) or insertions/deletions; more recently developed variants (e.g., glycosylase-based editors) attempt to expand this scope but are less mature and efficient than standard CBE/ABE systems

#### Editing Window and Bystander Edits

**Key Points**

- The editing window is typically positioned roughly 4–8 nucleotides upstream of the PAM (numbering conventions vary by editor architecture), and any editable base of the correct type within that window may be converted
- **Bystander edits**: Unwanted conversion of additional target-type bases within the editing window (beyond the intended base) is a key limitation, particularly relevant when the target sequence contains multiple cytosines or adenines close together
- Narrowed-window base editor variants have been engineered to reduce bystander editing by limiting the deaminase's activity to a smaller region

### Prime Editing

#### Core Architecture

Prime editing fuses a Cas9 nickase to an engineered reverse transcriptase and uses a specialized, extended guide RNA — the prime editing guide RNA (pegRNA) — that both specifies the genomic target and directly encodes the desired new genetic information.

**Key Points**

- The pegRNA includes a standard spacer sequence (for target recognition) plus a 3' extension containing a **primer binding site (PBS)** and a **reverse transcriptase template (RTT)** encoding the desired edit
- The Cas9 nickase nicks only the PAM-containing (non-target) strand, exposing a free 3' end that hybridizes to the pegRNA's primer binding site
- Reverse transcriptase then synthesizes new DNA directly off the pegRNA template, incorporating the encoded edit into a newly synthesized DNA flap

```mermaid
flowchart TD
    A[pegRNA + Cas9 nickase-reverse transcriptase fusion] --> B[Complex binds target site via spacer sequence]
    B --> C[Cas9n nicks PAM-containing strand]
    C --> D[Exposed 3' end anneals to primer binding site on pegRNA]
    D --> E[Reverse transcriptase extends new DNA using RTT as template]
    E --> F[New 3' DNA flap containing desired edit is synthesized]
    F --> G[Flap equilibration and endogenous repair/replication resolve edit into genome]
```

**Key Points**

- Because the edited sequence is directly encoded in the RNA template rather than supplied as a separate donor DNA molecule, prime editing does not require a full double-strand break or an exogenous HDR donor template
- Prime editing can, in principle, install any combination of small insertions, small deletions, and all twelve possible single-base substitutions (both transitions and transversions), a substantially broader scope than base editing alone

#### PE2 and PE3 Systems

**Key Points**

- **PE2**: The core two-component system (Cas9 nickase-reverse transcriptase fusion plus pegRNA) capable of installing the edit but relying on natural cellular resolution of the heteroduplex intermediate
- **PE3**: Adds a second, standard sgRNA that nicks the non-edited strand at a nearby site, biasing the cell's repair machinery toward using the edited strand as the template (analogous in concept to the strand-bias mechanism in base editing), which generally increases editing efficiency at some cost to reduced specificity (since the additional nick increases the chance of a coincident DSB)
- **PE3b**: A refinement that times the second nick to occur only after the edit has already been incorporated, using a guide that specifically recognizes the edited (not original) sequence, improving the efficiency/specificity trade-off relative to PE3

#### pegRNA Design Considerations

**Key Points**

- Primer binding site length, reverse transcriptase template length, and the precise nick position all influence editing efficiency and must be optimized per target site
- Because pegRNA design has more tunable parameters than a standard sgRNA, computational design tools have been developed to assist in optimizing these variables for a given edit

### Comparison: Base Editing vs. Prime Editing vs. Standard CRISPR-HDR

| Feature | Standard CRISPR (HDR) | Base Editing | Prime Editing |
| --- | --- | --- | --- |
| DSB required | Yes | No | No |
| Edit types possible | Any (via donor template) | Point transitions only (C↔T, A↔G) | Substitutions (all types), small insertions/deletions |
| Donor DNA required | Yes (separate template) | No | No (edit encoded in pegRNA) |
| Efficiency in non-dividing cells | Low (HDR is cell-cycle dependent) | Higher (does not require HDR) | Higher (does not require HDR) |
| Bystander/unwanted edit risk | Indels from NHEJ at cut site | Bystander edits within window | Generally lower, but design-dependent |
| Design complexity | Moderate (donor + sgRNA) | Low-moderate (sgRNA + editor selection) | High (pegRNA design with multiple parameters) |

**[Inference]** Because prime editing avoids both DSB formation and the mismatch-repair-driven imprecision of base editing windows, it is generally regarded as the most versatile of the three approaches for installing precise, defined edits, though its comparatively complex reagent design and, for some targets, lower absolute efficiency mean that base editing or standard CRISPR-HDR may still be preferable depending on the specific edit required.

### Applications

- **Correction of pathogenic point mutations**: Many known monogenic disease-causing mutations are transition mutations correctable by CBE or ABE (e.g., certain sickle cell disease and beta-thalassemia-associated alleles)
- **Precise disease modeling**: Introducing specific patient mutations into cell lines or animal models without the unwanted indel background associated with NHEJ-based approaches
- **Agricultural trait engineering**: Introducing specific beneficial point mutations (e.g., herbicide resistance alleles) without DSB-associated genomic instability
- **Functional genomics**: Saturation base editing screens to systematically assess the functional consequence of point mutations across a gene of interest

### Delivery and Practical Considerations

**Key Points**

- Both base editors and prime editors are substantially larger fusion proteins than standard Cas9, posing similar or greater viral vector packaging challenges (particularly relevant for AAV-based in vivo delivery)
- Dual-AAV or split-intein protein trans-splicing strategies have been used to deliver oversized editors that exceed a single AAV's packaging capacity
- As with standard CRISPR, off-target and unintended editing (including at the RNA level, given the deaminase-based mechanism in base editors) require dedicated empirical assessment beyond DNA-level off-target analysis alone

### Related Topics

- CRISPR-Cas9 engineering and Cas9 variant design
- Homology-directed repair and non-homologous end joining mechanisms
- Zinc finger nucleases and TALENs
- Gene therapy vector design and delivery methods (AAV, split-intein strategies)
- CRISPR screening methodologies
- Reverse transcriptase biochemistry
- Off-target effect detection methodologies