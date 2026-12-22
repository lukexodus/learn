## Domains and Motifs


### Overview

Protein structure is organized hierarchically. **Domains** and **motifs** are the intermediate levels between local secondary structure and the complete three-dimensional fold of a polypeptide.

- **Secondary structure** (refresher): local, regular backbone conformations stabilized by backbone hydrogen bonds. The main types are the α-helix, the β-strand (assembled into β-sheets), and turns or loops.
- **Structural motif (supersecondary structure)**: a small, recurring, specific arrangement of a few secondary structure elements, usually spanning roughly 10–50 residues. A motif often does not fold or function independently.
- **Domain**: a compact, usually stable, semi-independent folding unit of a polypeptide chain, typically about 50–350 residues (most commonly about 100–250). It has its own hydrophobic core and often carries a distinct function.

**Key Points**

- Motifs are building blocks. Domains are assembled from motifs and secondary structure elements.
- Domains are evolutionary and functional modules. They are duplicated, fused, and shuffled to build multi-domain proteins.
- The word "motif" is used in three different senses (sequence, structural, functional), so context matters.
- Domain and motif knowledge underlies protein classification, function prediction, protein engineering, and drug design.

### Hierarchy of Protein Structural Organization

```mermaid
flowchart TD
    A["Primary structure: amino acid sequence"] --> B["Secondary structure: alpha-helix, beta-strand, turns and loops"]
    B --> C["Supersecondary structure: structural motifs"]
    C --> D["Domain: compact, semi-independent folding unit"]
    D --> E["Tertiary structure: complete fold of one polypeptide"]
    E --> F["Quaternary structure: assembly of multiple subunits"]
```

### Three Meanings of "Motif"

| Type | Definition | Example |
| --- | --- | --- |
| Sequence motif | Short conserved residue pattern, often written as a pattern or profile | P-loop: `[AG]-x(4)-G-K-[ST]` |
| Structural motif | Recurring 3D arrangement of secondary structure elements | Helix-turn-helix |
| Functional (3D) motif | Spatial arrangement of residues that may be far apart in sequence but close in space | Catalytic triad (Ser-His-Asp) |

A single feature can fall into more than one category. For example, the EF-hand is a helix-loop-helix structural motif with a conserved sequence pattern in its calcium-binding loop.

### Domains versus Motifs

| Property | Motif | Domain |
| --- | --- | --- |
| Typical size | About 10–50 residues | About 50–350 residues |
| Independent folding | Usually no | Often yes |
| Hydrophobic core | Usually partial or none | Own core |
| Composition | A few secondary structure elements | Many elements, often several motifs |
| Function | Often a binding or structural sub-function | Often a complete function (catalysis, binding, regulation) |
| Examples | β-α-β, helix-turn-helix, β-hairpin | SH2, SH3, Ig, kinase domain, TIM barrel |

### Structural Motifs

#### Common Supersecondary Structure Motifs

| Motif | Description | Typical Role or Occurrence |
| --- | --- | --- |
| β-hairpin | Two adjacent antiparallel strands joined by a short turn | Common in β-sheets and many binding loops |
| β-meander | Series of consecutive antiparallel strands joined by hairpins | Antiparallel β-sheets and barrels |
| Greek key | Antiparallel strands in which some connections skip over neighboring strands | Immunoglobulin fold, γ-crystallins |
| β-α-β | Two parallel β-strands joined by an α-helix, almost always with right-handed crossover | Building block of α/β folds (Rossmann fold, TIM barrel) |
| α-α corner / helical hairpin | Two helices packed at a roughly perpendicular or antiparallel angle | Helical bundles and repeats |
| Helix-turn-helix (HTH) | About 20 residues; two helices joined by a short turn; the second is the recognition helix | Sequence-specific DNA binding |
| Helix-loop-helix (HLH) | Two helices separated by a loop, forming dimerization interfaces | bHLH transcription factors |
| EF-hand | Helix-loop-helix with a 12-residue Ca²⁺-binding loop | Calmodulin, troponin C, parvalbumin |
| Zinc finger (C2H2) | About 30 residues in a ββα arrangement with a Zn²⁺ ion held by two Cys and two His | DNA binding (Zif268, TFIIIA) |
| Coiled coil / leucine zipper | Two or more α-helices wound into a supercoil, with a heptad repeat | bZIP factors, keratins, myosin tails |
| Helix-hairpin-helix (HhH) | Two helices joined by a hairpin loop | Non-sequence-specific DNA binding, e.g., in DNA repair enzymes |

#### Helix-Turn-Helix (HTH)

The HTH motif consists of two short α-helices at an approximately fixed angle, joined by a short turn of a few residues. The second helix, the **recognition helix**, inserts into the DNA major groove and makes base-specific contacts. The first helix mainly stabilizes the packing and positions the second.

- **Examples:** λ repressor, Cro, the *E. coli* lac repressor, CAP (catabolite activator protein), and the homeodomain (a 60-residue domain whose helices 2 and 3 form the HTH).
- **Variants:** the winged helix adds a β-hairpin "wing" that contacts DNA.

#### EF-Hand

The EF-hand has a helix–loop–helix architecture. The central **12-residue loop** coordinates Ca²⁺ in a pentagonal bipyramidal geometry. Ligands come from loop positions 1, 3, and 5 (side-chain oxygens), position 7 (backbone carbonyl), position 9 (usually via a water molecule), and position 12 (a conserved Glu with bidentate coordination).

EF-hands typically occur in pairs. Calmodulin (about 148 residues) has four EF-hands arranged as two lobes connected by a flexible central helix. Ca²⁺ binding exposes hydrophobic surfaces that interact with target proteins.

#### C2H2 Zinc Finger

A C2H2 finger is about 30 residues long and folds into a ββα structure. Two Cys residues from the β-hairpin and two His residues from the helix coordinate one Zn²⁺ ion. Tandem fingers (for example, the three fingers of Zif268) wrap around DNA, with each finger contacting roughly three base pairs via residues at specific helix positions.

#### Leucine Zipper and Coiled Coil

Coiled coils use a **heptad repeat**, written `abcdefg`, in which positions `a` and `d` are hydrophobic. In leucine zippers, `d` is frequently Leu. The hydrophobic positions form a seam between helices, and the heptad geometry produces a left-handed supercoil.

A canonical α-helix has about 3.6 residues per turn (100° rotation per residue, 1.5 Å rise per residue):

$$\text{residues per turn} = \frac{360^\circ}{100^\circ} = 3.6$$

A coiled-coil helix has a repeat of 7 residues in 2 turns:

$$\frac{7\ \text{residues}}{2\ \text{turns}} = 3.5\ \text{residues per turn}$$

This small underwinding relative to a straight helix is what produces the supercoil. The supercoil pitch is roughly 150 Å (approximate; varies between proteins).

#### Nucleotide-Binding and Catalytic Motifs

- **P-loop (Walker A) motif:** the consensus `GxxxxGK[ST]` forms a loop between a β-strand and an α-helix and wraps around the phosphates of ATP or GTP. It occurs in small GTPases (Ras), ATPases, and kinases of the P-loop NTPase class.
- **Rossmann fold dinucleotide-binding motif:** a βαβαβ unit with a `GxGxxG` loop that binds the pyrophosphate of NAD(P)⁺ or FAD, as in lactate dehydrogenase.
- **Catalytic triad:** in chymotrypsin, Ser195, His57, and Asp102 are far apart in sequence but adjacent in the folded structure. Subtilisin has a similar triad (Asp32, His64, Ser221) in an unrelated fold, an example of convergent evolution.

### Protein Domains

#### Defining Properties

1. **Compact, globular structure** with a hydrophobic core and a polar surface.
2. **Autonomous folding** in many cases: an isolated domain often folds into its native structure.
3. **Contiguous or discontiguous** composition. Most domains are continuous segments of sequence, but some are built from non-contiguous segments.
4. **Modularity**: domains can be moved between proteins by evolutionary events.
5. **Linkers** between domains are often flexible and sometimes intrinsically disordered.

#### Folding Thermodynamics Perspective

For a simple two-state unfolding model (folded F ⇌ unfolded U):

$$K_{unf} = \frac{[U]}{[F]}, \qquad \Delta G_{unf} = -RT \ln K_{unf}$$

Single domains typically have modest net stability, on the order of 5–15 kcal/mol (approximate; varies widely by protein and conditions). Splitting a large chain into domains is generally regarded as favorable for folding kinetics and stability, because smaller units can fold more quickly and independently [Inference: this is a widely used explanation rather than a proven universal rule].

#### Domain Structural Classes

Classification schemes group domains by secondary structure content:

| Class | Description | Examples |
| --- | --- | --- |
| All-α | Dominated by α-helices | Globin fold, four-helix bundle (ferritin) |
| All-β | Dominated by β-sheets | Immunoglobulin fold, β-barrels, β-propellers |
| α/β | Alternating parallel strands and helices | TIM barrel, Rossmann fold |
| α+β | Separate helical and sheet regions | Ferredoxin-like fold, lysozyme |

#### Representative Folds

- **Globin fold:** about 8 helices packed around a heme pocket (myoglobin, hemoglobin subunits).
- **Immunoglobulin (Ig) fold:** a β-sandwich of two sheets, about 100 residues, often with a disulfide bond. It is ubiquitous in antibodies, cell-surface receptors, and cell-adhesion molecules.
- **TIM barrel:** a (β/α)₈ barrel with eight parallel strands inside and eight helices outside, found in triosephosphate isomerase and many other enzymes. Active sites are typically at the C-terminal ends of the strands.
- **Rossmann fold:** a three-layer α/β/α sandwich with a central parallel β-sheet.
- **β-barrel (green fluorescent protein):** an 11-stranded barrel enclosing a central helix that carries the chromophore.
- **β-propeller (WD40):** blades of four-stranded antiparallel sheets arranged around a central axis.
- **Four-helix bundle:** four antiparallel helices packed together, as in cytochrome b562.

#### Repeat Domains

Some domains are built from tandem copies of a small unit:

| Repeat | Approximate Unit Size | Structure |
| --- | --- | --- |
| Ankyrin repeat | About 33 residues | Helix-turn-helix followed by a β-hairpin or loop |
| Leucine-rich repeat (LRR) | About 20–30 residues | β-strand plus helix, forming a curved solenoid |
| TPR | About 34 residues | Helix-turn-helix, stacked in an array |
| HEAT and Armadillo | About 40–50 residues | Helical repeats forming extended superhelices |

#### Common Signaling and Interaction Domains

| Domain | Approx. Size | Recognizes | Notes |
| --- | --- | --- | --- |
| SH2 | About 100 aa | Phosphotyrosine peptides (pY-x-x-Φ type motifs) | Present in Src-family kinases, STATs |
| SH3 | About 60 aa | Proline-rich PxxP motifs (polyproline II helix) | Often in adaptors and kinases |
| PDZ | About 90 aa | C-terminal peptide motifs | Scaffold proteins |
| PH | About 120 aa | Phosphoinositides | Membrane targeting |
| WW | About 35 aa | PPxY motifs | Small three-stranded sheet |
| Bromodomain | About 110 aa | Acetylated lysine | Chromatin readers |
| Chromodomain | About 50–60 aa | Methylated lysine | Chromatin readers |
| RRM | About 90 aa | RNA | Four-stranded sheet over two helices |
| Protein kinase | About 250–300 aa | ATP and substrate proteins | Bilobal: small N-lobe and large C-lobe |
| Kringle | About 80 aa | Lysine-containing ligands | Three conserved disulfides |

#### Multi-Domain Proteins and Domain Architecture

The **domain architecture** of a protein is the ordered list of its domains from N-terminus to C-terminus. It is a strong predictor of function.

- **c-Src tyrosine kinase:** SH4 (membrane anchor via myristoylation), unique region, SH3, SH2, SH2-kinase linker, kinase domain, and a regulatory C-terminal tail.
- **Immunoglobulin G:** variable (VH, VL) and constant (CH1–CH3, CL) Ig domains.
- **Tissue plasminogen activator:** finger, EGF-like, two kringle domains, and a serine protease domain.
- **Titin:** hundreds of tandem Ig and fibronectin type III (FN3) domains, with a kinase domain near the C-terminus.
- **Fibronectin:** repeated FN1, FN2, and FN3 modules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 220" width="720" height="220" role="img" aria-labelledby="src-title">
<title id="src-title">c-Src Domain Architecture (svg_diagram)</title>
<rect x="0" y="0" width="720" height="220" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">c-Src Domain Architecture (svg_diagram)</text>
<text x="14" y="106" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">N</text>
<text x="700" y="106" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">C</text>
<line x1="30" y1="100" x2="696" y2="100" stroke="#6b7280" stroke-width="2" />
<rect x="40" y="70" width="90" height="60" rx="6" fill="#e5e7eb" stroke="#6b7280" stroke-width="2" />
<text x="85" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SH4 + Unique</text>
<rect x="140" y="70" width="80" height="60" rx="6" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<text x="180" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SH3</text>
<rect x="230" y="70" width="110" height="60" rx="6" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="285" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SH2</text>
<rect x="340" y="88" width="36" height="24" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="358" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">linker</text>
<rect x="376" y="70" width="250" height="60" rx="6" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<text x="501" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Kinase domain (SH1)</text>
<rect x="626" y="70" width="64" height="60" rx="6" fill="#e5e7eb" stroke="#6b7280" stroke-width="2" />
<text x="658" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tail</text>
<text x="85" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">membrane anchor</text>
<text x="180" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">binds PxxP</text>
<text x="285" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">binds phosphotyrosine</text>
<text x="501" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">catalytic: N-lobe and C-lobe</text>
<text x="658" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">pTyr530 binds SH2</text>
<text x="360" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Schematic only; not to scale</text>
</svg>

### Domain Behavior and Dynamics

- **Hinge-bending and inter-domain motion:** many enzymes close around substrates by relative domain movement (for example, adenylate kinase and hexokinase). The active site sits between domains.
- **Domain swapping:** two or more chains exchange equivalent structural segments or whole domains, forming dimers or higher oligomers in which each chain's domain is completed by its partner (examples include certain RNase A dimers and diphtheria toxin dimers).
- **Allosteric regulation:** binding of a ligand to one domain changes the conformation or activity of another, as in autoinhibited Src, where intramolecular SH2 and SH3 contacts hold the kinase domain inactive.
- **Circular permutation:** the N- and C-termini of a domain are relocated while the fold is retained.
- **Intrinsically disordered linkers:** flexible regions between domains permit conformational sampling and fine-tuned inter-domain spacing.

### Evolution of Domains

Domains are considered the primary units of protein evolution. The main mechanisms are:

1. **Gene duplication and divergence:** produces paralogous domains within or between proteins.
2. **Domain shuffling (recombination):** domains are rearranged into new combinations, sometimes via exon shuffling in eukaryotic genes.
3. **Fusion and fission:** two genes fuse into a multi-domain gene, or a multi-domain gene splits.
4. **Domain loss or gain:** insertions and deletions alter architectures between species.

Multi-domain proteins are common. A rough, frequently cited estimate is that a majority of eukaryotic proteins contain more than one domain, with a lower fraction in prokaryotes; exact percentages depend on the database release and the domain definition used.

### Identification and Classification

#### Experimental and Structure-Based Approaches

- **Limited proteolysis:** protease cleaves flexible linkers first, leaving stable domains intact and revealing domain boundaries.
- **Structural determination (X-ray crystallography, NMR, cryo-EM):** structures are partitioned computationally into domains by compactness and interface-area criteria.
- **Domain-parsing algorithms:** programs such as DomainParser and PDP, and structural classification pipelines in CATH and SCOP, assign boundaries.
- **AlphaFold models:** the predicted aligned error (PAE) matrix often shows block-like patterns that correspond to domains and domain-domain relationships [Inference: PAE reflects confidence in relative placement, so blocks are suggestive of, but not proof of, domain boundaries].

#### Sequence-Based Approaches

Domain databases represent families with **profile hidden Markov models (profile HMMs)**. A profile HMM has match, insert, and delete states for each alignment column and captures position-specific conservation.

The log-odds **bit score** compares the probability of a sequence under the model $M$ to that under a null model $B$:

$$S = \log_2 \frac{P(x \mid M)}{P(x \mid B)}$$

The **E-value** is the expected number of hits at least this good by chance in a database of the given size:

$$E = p \times N$$

where $p$ is the per-comparison probability (P-value) and $N$ is the number of sequences (or comparisons) in the search.

#### Major Resources

| Resource | Focus |
| --- | --- |
| Pfam (now hosted within InterPro) | Curated protein families, domains, repeats, and motifs as profile HMMs |
| InterPro | Integration of multiple signature databases; entry types include Family, Domain, Homologous superfamily, Repeat, and Site |
| SMART | Signaling and extracellular domain annotation |
| CDD (NCBI) | Conserved Domain Database, with search tools |
| PROSITE | Patterns and profiles for domains, motifs, and functional sites |
| CATH | Structural hierarchy: Class, Architecture, Topology (fold), Homologous superfamily |
| SCOP / SCOPe | Structural hierarchy: Class, Fold, Superfamily, Family |
| ECOD | Evolutionary classification: Architecture, X-group, H-group, T-group, F-group |

Boundaries and classifications differ between resources, so the same protein can be assigned slightly different domain definitions in different databases. Numbers of folds and families change with each release (on the order of 20,000 Pfam families and roughly 1,000–1,500 folds in structural hierarchies; approximate and version-dependent).

```mermaid
flowchart LR
    A["Protein sequence (FASTA)"] --> B["Profile HMM search (HMMER against Pfam)"]
    A --> C["Pattern search (PROSITE)"]
    B --> D["Domain annotation: boundaries and E-values"]
    C --> E["Motif and site annotation"]
    D --> F["Domain architecture"]
    E --> F
    G["Experimental or predicted structure"] --> H["Structure-based classification (CATH, SCOP, ECOD)"]
    F --> I["Function hypothesis"]
    H --> I
```

#### PROSITE Pattern Syntax

| Symbol | Meaning |
| --- | --- |
| `[AG]` | Either A or G |
| `{P}` | Any residue except P |
| `x` | Any residue |
| `x(4)` | Exactly four of any residue |
| `x(2,4)` | Two to four of any residue |
| `<` and `>` | N- and C-terminus anchors |

Representative patterns:

- P-loop: `[AG]-x(4)-G-K-[ST]`
- C2H2 zinc finger: `C-x(2,4)-C-x(3)-[LIVMFYWC]-x(8)-H-x(3,5)-H`
- Leucine zipper: `L-x(6)-L-x(6)-L-x(6)-L`

Pattern definitions are curated and may be revised between PROSITE releases, so confirm current definitions in the database.

### Practical Examples

#### Example: Scanning a Sequence for a PROSITE Pattern

The following Python code converts a PROSITE-style pattern into a regular expression and scans two sequences: the N-terminal region of human HRAS (which contains a P-loop) and the GCN4 leucine zipper peptide.

```python
import re

def prosite_to_regex(pattern: str) -> str:
    """Convert a simple PROSITE pattern into a Python regular expression."""
    p = pattern.strip(".")
    p = p.replace("{", "[^").replace("}", "]")   # exclusion sets
    p = p.replace("(", "{").replace(")", "}")    # repeat counts
    p = p.replace("-", "")
    p = p.replace("x", ".")
    p = p.replace("<", "^").replace(">", "$")
    return p

def scan(name: str, seq: str, prosite: str) -> None:
    rx = re.compile(prosite_to_regex(prosite))
    for m in rx.finditer(seq):
        print(f"{name}: {m.group()} at residues {m.start() + 1}-{m.end()}")

# N-terminal region of human HRAS (verify against UniProt P01112)
hras_n = "MTEYKLVVVGAGGVGKSALTIQLIQNHFVDEYDPTIEDSYRKQVVIDGETCLLDILDTAGQEEYSAMRDQ"
scan("P-loop", hras_n, "[AG]-x(4)-G-K-[ST]")

# GCN4 leucine zipper peptide
gcn4 = "RMKQLEDKVEELLSKNYHLENEVARLKKLVGER"
scan("Leucine zipper", gcn4, "L-x(6)-L-x(6)-L-x(6)-L")
```

**Output**



```
P-loop: GAGGVGKS at residues 10-17
Leucine zipper: LEDKVEELLSKNYHLENEVARL at residues 5-26
```

Regex-based pattern matching cannot detect divergent family members that profile HMMs would find, and it will report false positives for short, degenerate patterns.

#### Example: Annotating Domains with HMMER

```bash
# Scan a query protein against Pfam-A profile HMMs
hmmscan --domtblout query.domtbl --cut_ga Pfam-A.hmm query.fasta > query.out
```

The `--cut_ga` option applies the curated gathering thresholds of each family. Tabular domain output lists the family name and accession, the E-value and bit score, and the alignment coordinates on the query for each domain hit.

Parsing the table with Biopython:

```python
from Bio import SearchIO

for qresult in SearchIO.parse("query.domtbl", "hmmscan3-domtab"):
    print(f"Query: {qresult.id}")
    for hit in qresult:
        for hsp in hit.hsps:
            print(f"  {hit.id}  {hsp.query_start + 1}-{hsp.query_end}  "
                  f"bits={hsp.bitscore:.1f}  E={hsp.evalue:.1e}")
```

An illustrative (not literal) report for a Src-family kinase would list `SH3_1`, `SH2`, and `Pkinase_Tyr` in N- to C-terminal order. Actual coordinates and scores depend on the Pfam release, the HMMER version, and the query sequence. The tool or format names may vary by installation and Biopython version.

### Functional Roles of Domains

| Role | Example Domains |
| --- | --- |
| Catalytic | Protein kinase, serine protease, TIM barrel enzymes |
| Binding (ligand, cofactor) | Rossmann fold (NAD⁺), globin (heme), EF-hand (Ca²⁺) |
| Protein-protein interaction | SH2, SH3, PDZ, WW, coiled coils |
| Nucleic acid binding | HTH, zinc finger, RRM, homeodomain |
| Targeting or localization | PH (membrane), nuclear localization signals, transmembrane helices |
| Regulatory or allosteric | Autoinhibitory domains, regulatory kinase tails |
| Structural or scaffold | Ig repeats in titin, spectrin repeats, collagen triple helix |

### Clinical and Biotechnological Relevance

**Disease**

- **p53 DNA-binding domain:** frequent cancer hotspot mutations (for example, at R175, G245, R248, R249, R273, R282) disrupt DNA binding or domain stability.
- **Kinase domain mutations:** EGFR L858R and BRAF V600E alter the kinase domain activation segment and activity.
- **BCR-ABL fusion:** a chromosomal translocation fuses the BCR coiled-coil oligomerization domain to the ABL kinase domain, producing a constitutively active kinase.
- **CFTR ΔF508:** a deletion in the first nucleotide-binding domain (NBD1) impairs folding and trafficking.

**Engineering and Technology**

- **Fusion tags:** GFP, GST, and MBP are domains fused to targets for detection, purification, or solubility.
- **Zinc finger nucleases:** engineered tandem zinc fingers are fused to a nuclease domain for targeted genome editing.
- **Designed repeat proteins:** DARPins (designed ankyrin repeat proteins) serve as antibody alternatives.
- **Domain mapping for structural biology:** constructs are designed around predicted domain boundaries to improve expression and crystallization.
- **Drug design:** inhibitors often target specific domains (kinase ATP pockets, bromodomain acetyl-lysine pockets, SH2 phosphotyrosine pockets).

### Common Pitfalls and Misconceptions

- A domain is not the same as a **fold**, a **family**, or a **subunit**. Different domain families can share a fold, and a subunit can contain several domains.
- Not every domain folds independently. Some depend on neighboring domains or partner chains.
- Sequence motifs do not guarantee a specific structure or function. Short patterns can match by chance.
- Domain boundaries are partly a matter of definition, so different tools and databases may disagree.
- A sequence match to a domain family suggests, but does not prove, the family's function. Active-site residues and context must be checked.

### Review Questions

1. What distinguishes a structural motif from a domain in terms of size and independence?
2. Which helix of the helix-turn-helix motif contacts the DNA major groove, and what is it called?
3. Why does a coiled coil have 3.5 residues per turn rather than 3.6, and what is the consequence?
4. How many residues form the Ca²⁺-binding loop of an EF-hand, and which residue positions supply side-chain ligands?
5. Name three databases that classify domains and state what each emphasizes.

**Conclusion**

Motifs are small recurring arrangements of secondary structure elements, and domains are compact, semi-independent folding units, often assembled from several motifs. Together they provide a modular vocabulary for describing, classifying, predicting, and engineering protein structure and function. Domain architecture reveals evolutionary history and likely function, while motifs capture specific recognition and catalytic features.

**Related Topics**

- Secondary and supersecondary structure (α-helix, β-sheet, turns)
- Tertiary and quaternary structure
- Protein folding, chaperones, and folding energy landscapes
- Protein families, superfamilies, and homology
- Profile HMMs and multiple sequence alignment
- Structural classification (CATH, SCOP, ECOD)
- Protein structure prediction (AlphaFold) and PAE interpretation
- Intrinsically disordered regions and linkers
- Allostery and protein regulation
- Transcription factor DNA-binding domains
- Signal transduction domains and scaffold proteins
- Protein engineering and domain fusion design