## Expanded Genetic Code


### Overview

The expanded genetic code refers both to naturally occurring 21st and 22nd amino acids incorporated by specialized cellular machinery, and to synthetic biology efforts to engineer entirely new, orthogonal translation systems capable of site-specifically incorporating non-canonical amino acids (ncAAs) beyond the standard 20. This field spans basic biology (how selenocysteine and pyrrolysine are naturally decoded) and applied genetic code engineering (how researchers have repurposed and expanded translational machinery for protein engineering, chemical biology, and biocontainment applications).

### Natural Expansion: Selenocysteine (The 21st Amino Acid)

**Key Points**

- Selenocysteine (Sec) is a cysteine analog with selenium replacing sulfur, conferring enhanced nucleophilicity and redox reactivity important for antioxidant enzyme catalysis (e.g., glutathione peroxidases, thioredoxin reductases)
- Incorporated at specific in-frame **UGA codons**, which otherwise function as a standard stop codon

```mermaid
flowchart TD
    A[Serine charged onto<br/>tRNA-Sec by SerRS] --> B[Ser-tRNA-Sec converted<br/>to Sec-tRNA-Sec by<br/>selenocysteine synthase]
    B --> C[SECIS element in mRNA<br/>recruits SECIS-binding protein]
    C --> D[SelB/eEFSec delivers<br/>Sec-tRNA-Sec to ribosome]
    D --> E[UGA recoded as<br/>selenocysteine, not stop]
```

#### Biosynthetic Pathway

Unlike standard amino acids, selenocysteine is synthesized directly on its own tRNA rather than being charged as a free amino acid:

$$\text{Serine} + \text{tRNA}^{\text{Sec}} \xrightarrow{\text{SerRS}} \text{Ser-tRNA}^{\text{Sec}} \xrightarrow{\text{Selenocysteine synthase (SepSecS in eukaryotes)}} \text{Sec-tRNA}^{\text{Sec}}$$

#### The SECIS Element

The **Selenocysteine Insertion Sequence (SECIS)** is an mRNA stem-loop structure essential for recoding:

- In **bacteria**, the SECIS element is located immediately downstream (3') of the recoded UGA codon
- In **eukaryotes and archaea**, the SECIS element is located in the **3' UTR**, often distant from the UGA codon it governs, and can direct recoding of multiple UGA codons within the same transcript via looping interactions
- A dedicated **SECIS-binding protein** (SBP2 in eukaryotes) recognizes the element and helps recruit the specialized elongation factor

#### Specialized Elongation Machinery

| Factor | Domain | Function |
| --- | --- | --- |
| SelB | Bacteria | Combined GTPase and SECIS-binding functions in one protein; delivers Sec-tRNA^Sec to the ribosome |
| eEFSec | Eukaryotes/Archaea | GTPase; delivers Sec-tRNA^Sec, functionally analogous to eEF1A but Sec-specific |
| SBP2 | Eukaryotes | Binds the SECIS element in the 3' UTR; recruits eEFSec-Sec-tRNA^Sec complex to the ribosome |

Selenoproteins are found across all three domains of life, though the total number of selenoprotein-encoding genes varies considerably between organisms — humans encode roughly two dozen known selenoproteins, while some organisms lack selenocysteine incorporation machinery entirely.

### Natural Expansion: Pyrrolysine (The 22nd Amino Acid)

- Pyrrolysine (Pyl) is a lysine derivative with a pyrroline ring, found naturally in specific methanogenic archaea and some bacteria, notably as a catalytic residue in methylamine methyltransferase enzymes involved in methanogenesis
- Incorporated at specific in-frame **UAG codons**

#### Key Distinction from Selenocysteine

Unlike selenocysteine, pyrrolysine incorporation uses a **dedicated, direct aminoacylation pathway** rather than a post-charging conversion mechanism:

$$\text{Pyrrolysine} + \text{tRNA}^{\text{Pyl}} \xrightarrow{\text{PylRS (dedicated synthetase)}} \text{Pyl-tRNA}^{\text{Pyl}}$$

- **PylRS** directly recognizes and charges free pyrrolysine onto tRNA^Pyl, analogous to how standard aminoacyl-tRNA synthetases charge the canonical 20 amino acids — no intermediate conversion step is required
- The mRNA context requirements for UAG recoding as pyrrolysine are generally considered less strictly dependent on a defined downstream structural element compared to the SECIS system, though a PYLIS-like stimulatory element has been proposed in some contexts

**[Inference]** Because the PylRS/tRNA^Pyl pair functions with relatively minimal additional cellular machinery and exhibits orthogonality (it does not cross-react significantly with the host's endogenous aminoacylation systems in many heterologous contexts), this natural system has become the most widely exploited starting scaffold for synthetic genetic code expansion, though the degree of orthogonality achieved can vary depending on the specific host organism and engineering modifications applied.

### Synthetic Genetic Code Expansion: Core Strategy

Beyond the two natural exceptions above, synthetic biologists have engineered systems to incorporate dozens of distinct non-canonical amino acids (ncAAs) at specific, chosen positions in a target protein, using a strategy generally termed **amber suppression** (most commonly repurposing the UAG stop codon, though other codons and quadruplet codons have also been engineered).

#### Core Requirements for an Orthogonal Translation System

1. **Orthogonal aminoacyl-tRNA synthetase (o-aaRS)**: Engineered or naturally derived to charge the desired ncAA onto its cognate tRNA, without cross-reacting with the host's endogenous amino acids or tRNAs
2. **Orthogonal suppressor tRNA (o-tRNA)**: Recognizes the reassigned codon (commonly UAG) and is not recognized by the host's endogenous aaRS pool
3. **Reassigned codon**: Typically the UAG stop codon (amber suppression), chosen because it is the least-used stop codon in many model organisms, minimizing disruption to normal termination at other genes
4. **ncAA supply**: The non-canonical amino acid must be supplied to the cell (via media supplementation) or, in more advanced systems, synthesized endogenously

```mermaid
flowchart LR
    A[Non-canonical amino acid<br/>ncAA supplied to cell] --> B[Orthogonal aaRS<br/>charges o-tRNA with ncAA]
    B --> C[Charged o-tRNA recognizes<br/>reassigned UAG codon]
    C --> D[Ribosome incorporates ncAA<br/>at engineered UAG position]
    D --> E[Full-length protein with<br/>site-specific ncAA]

    F[Competing: Release Factor 1] -.->|competes for<br/>same UAG codon| C
```

### The PylRS/tRNA^Pyl System as an Engineering Scaffold

The naturally orthogonal pyrrolysine system has proven to be the single most productive platform for synthetic genetic code expansion, because:

- PylRS has a relatively permissive and evolvable substrate-binding pocket, allowing directed evolution to accept a wide range of structurally diverse ncAAs beyond natural pyrrolysine
- The PylRS/tRNA^Pyl pair functions with good orthogonality in distantly related host organisms (bacteria, yeast, mammalian cells), since these hosts lack an endogenous pyrrolysine incorporation pathway to interfere with

### Applications of Genetic Code Expansion

| Application | Example Use Case |
| --- | --- |
| Protein labeling | Site-specific incorporation of ncAAs bearing bioorthogonal handles (e.g., azide, alkyne groups) for click chemistry-based fluorescent labeling |
| Structural biology | Incorporation of photo-crosslinking ncAAs to map protein-protein interaction interfaces |
| Studying post-translational modifications | Direct genetic incorporation of phosphoserine, acetyllysine, or other PTM-mimicking residues, bypassing the need for enzymatic modification |
| Biocontainment | Engineering organisms dependent on a synthetic ncAA supplied only in controlled laboratory conditions, preventing survival outside a defined environment |
| Therapeutic protein engineering | Site-specific conjugation points for antibody-drug conjugates or PEGylation, improving control over conjugation chemistry compared to reactions targeting natural residue side chains |

### Competition with Release Factor: A Key Efficiency Challenge

Because amber suppression repurposes the UAG stop codon, the engineered o-tRNA must compete directly with the endogenous **release factor 1 (RF1 in bacteria, eRF1 in eukaryotes)**, which recognizes the same codon for normal termination.

- Incomplete suppression efficiency results in a mixture of full-length ncAA-incorporated protein and truncated protein terminated normally at the UAG codon
- Strategies to improve suppression efficiency include: genomically recoding the host organism to remove all natural UAG stop codons and replace them with a different, synonymous stop codon (freeing UAG entirely for ncAA incorporation), and engineering attenuated or modified release factors with reduced affinity for the reassigned codon

**Example — Genomically Recoded Organisms (GROs)**: Certain engineered *E. coli* strains have had every natural UAG stop codon in the genome systematically replaced with UAA, combined with deletion of release factor 1 (which would otherwise still terminate at UAG), freeing the UAG codon exclusively for ncAA incorporation with dramatically improved suppression efficiency and reduced competition.

### Quadruplet Codon Strategies

Beyond stop codon reassignment, some engineering approaches use **four-base (quadruplet) codons** paired with correspondingly engineered quadruplet-anticodon tRNAs, allowing incorporation of ncAAs without needing to compete with any existing triplet-codon-reading release factor or aminoacyl-tRNA, since quadruplet codons do not naturally occur in the standard reading frame.

**[Unverified]** The relative efficiency of quadruplet codon strategies compared to optimized triplet stop-codon suppression in genomically recoded organisms is still being actively compared and improved across different engineering platforms, and reported efficiencies vary considerably between specific tRNA/synthetase pair designs and host systems.

### Summary Comparison: Natural vs. Synthetic Expansion

| Feature | Selenocysteine | Pyrrolysine | Synthetic ncAA Systems |
| --- | --- | --- | --- |
| Codon used | UGA | UAG | Typically UAG (amber), sometimes UAA, UGA, or quadruplet |
| Charging mechanism | Post-charging conversion (Ser→Sec) | Direct charging by dedicated PylRS | Direct charging by engineered/evolved aaRS |
| Required mRNA element | SECIS stem-loop | Minimal/context-dependent | None beyond the reassigned codon itself |
| Occurrence | Natural, across domains of life | Natural, restricted to certain archaea/bacteria | Fully engineered, laboratory systems |

### Related Topics

- Termination and release factor structure/function (RF1, RF2, eRF1)
- Aminoacyl-tRNA synthetase structure, fidelity, and directed evolution
- Bioorthogonal chemistry and click chemistry labeling strategies
- Genomically recoded organisms and biocontainment strategies
- Post-translational modification biology and PTM-mimicking ncAAs
- Frameshifting and recoding mechanisms (comparison of codon reassignment strategies)
- Antibody-drug conjugate engineering using site-specific ncAA incorporation