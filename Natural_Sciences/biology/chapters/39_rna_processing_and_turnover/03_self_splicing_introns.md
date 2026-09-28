## Self Splicing Introns

### Overview

Self-splicing introns are RNA sequences capable of catalyzing their own excision from precursor transcripts without requiring protein enzymes for the core chemistry, though protein cofactors often assist folding in vivo. They are classified into two major structural classes, Group I and Group II introns, and represent some of the strongest evidence that RNA can act as a catalyst (ribozyme), directly informing models of spliceosome evolution and the RNA World hypothesis.

### General Classification

**Key Points**

- **Group I introns**: use an exogenous guanosine nucleotide (or nucleotide cofactor) as the initiating nucleophile; found in nuclear rRNA genes of some protists (e.g., Tetrahymena), fungal/plant mitochondrial genes, some bacteriophage genes (e.g., T4 phage), and chloroplast genes.
- **Group II introns**: use an internal, bulged adenosine as the nucleophile, mechanistically and structurally resembling the spliceosome's catalytic core; found in organellar genomes of fungi, plants, and protists, as well as in many bacterial genomes.
- Both groups fold into complex, conserved secondary/tertiary structures that position catalytic metal ions (typically Mg²⁺) and substrate atoms with the precision required for phosphodiester bond chemistry.

### Group I Intron Mechanism

**Key Points**

- Catalysis proceeds through **two sequential transesterification reactions**, using a two-metal-ion mechanism analogous to that used by many protein polymerases and by the spliceosome.

**Step 1 — Exogenous guanosine attack:**

- A free guanosine cofactor (or GTP/GDP/GMP, depending on the system) binds a specific guanosine-binding site within the intron's folded structure.
- The 3'-OH of this exogenous guanosine attacks the phosphate at the 5' splice site, cleaving the RNA and covalently attaching the guanosine to the 5' end of the intron, while releasing a free 3'-OH on the upstream exon.

**Step 2 — Exon ligation:**

- The newly freed 3'-OH of the upstream exon attacks the phosphate at the 3' splice site.
- This ligates the two exons together and releases the intron as a **linear molecule** with the exogenous G attached at its 5' end (in contrast to the lariat structure produced by Group II introns and the spliceosome).

$$\text{Exon1-5'SS-Intron-3'SS-Exon2} \xrightarrow{\text{Exogenous G, step 1}} \text{Exon1(3'-OH)} + \text{G-Intron-3'SS-Exon2}$$



$$\xrightarrow{\text{step 2}} \text{Exon1-Exon2 (ligated mRNA)} + \text{Linear intron (G at 5' end)}$$

**Structural features:**

- Group I introns fold into a conserved core built from paired elements (commonly described as P1–P10 helical paired regions), forming two coaxially stacked helical domains that dock the 5' splice site and the guanosine cofactor into a shared catalytic core.
- The classic experimental system is the **Tetrahymena thermophila** pre-rRNA intron, used by Cech and colleagues in the discovery of ribozyme catalysis (Nobel Prize, 1989, shared with Altman for RNase P work).

### Group II Intron Mechanism

**Key Points**

- Catalysis also proceeds through **two transesterification reactions**, but the nucleophile in step 1 is an **internal bulged adenosine** within the intron itself, not an exogenous cofactor — closely paralleling the spliceosome's branch-point chemistry.

**Step 1 — Branching:**

- The 2'-OH of a specific bulged adenosine (the branch point, embedded within a conserved stem-loop, "Domain VI") attacks the phosphate at the 5' splice site.
- This generates a **lariat intermediate** with a 2'-5' phosphodiester bond, and frees the upstream exon's 3'-OH — chemically identical to spliceosomal step 1.

**Step 2 — Exon ligation:**

- The freed 3'-OH of the upstream exon attacks the phosphate at the 3' splice site.
- This ligates the exons and releases the intron as a **lariat**, exactly as in nuclear pre-mRNA splicing.

**Structural features:**

- Group II introns fold into six characteristic helical domains (Domains I–VI) radiating from a central core; Domain I is the largest and forms the scaffold, Domain V is the primary catalytic domain (analogous in function to the U6/U2 snRNA pairing region of the spliceosome), and Domain VI harbors the branch point adenosine.
- Some Group II introns are **mobile retroelements**, encoding a reverse transcriptase within an intronic open reading frame (ORF) that enables "retrohoming" — reinsertion of the intron (or a cDNA copy) into new genomic DNA target sites, a mechanism exploited biotechnologically in "targetron" gene-targeting tools.

### Diagram: Group I vs. Group II Splicing Chemistry

```mermaid
flowchart TD
    subgraph GroupI["Group I Intron"]
        A1["Exon1-5'SS-Intron-3'SS-Exon2"] -->|"Exogenous G attacks 5'SS"| B1["Exon1-OH + G-Intron-Exon2"]
        B1 -->|"Exon1-OH attacks 3'SS"| C1["Ligated Exons + Linear Intron (G-tagged)"]
    end
    subgraph GroupII["Group II Intron"]
        A2["Exon1-5'SS-Intron-3'SS-Exon2"] -->|"Internal bulged A attacks 5'SS"| B2["Exon1-OH + Lariat Intron-Exon2"]
        B2 -->|"Exon1-OH attacks 3'SS"| C2["Ligated Exons + Lariat Intron Released"]
    end
```

### Evolutionary Significance: Link to the Spliceosome

**Key Points**

- The mechanistic parallels between Group II introns and the spliceosome are extensive:
  - Both use a two-step transesterification mechanism via a branch-point adenosine forming a 2'-5' lariat linkage.
  - Both employ a two-metal-ion catalytic mechanism.
  - Structural studies show that the catalytic core of Group II introns (particularly Domain V) is architecturally similar to the U2/U6 snRNA catalytic core of the spliceosome.
- The leading evolutionary hypothesis is that the spliceosome evolved from a Group II-intron-like ancestor, with snRNAs functionally replacing the intron's own catalytic domains while trans-acting protein factors (Prp8 and other spliceosomal proteins) took over structural/scaffolding roles, allowing the catalytic RNA machinery to act on many different introns in trans rather than being confined to a single self-contained intron. [Well-supported hypothesis based on structural/mechanistic homology; exact evolutionary trajectory involves inference from comparative biology]
- This supports the broader **RNA World hypothesis**, in which early self-replicating and catalytic systems were RNA-based before the evolution of protein enzymes and translation.

### Role of Proteins in Self-Splicing (In Vivo Context)

**Key Points**

- Although the core chemistry is RNA-catalyzed, self-splicing introns in vivo often require protein cofactors ("maturases") to fold correctly and efficiently within physiological timescales and ionic conditions.
- **Maturases** are frequently encoded within the intron's own ORF (especially common in Group II introns) and act to stabilize the catalytically active RNA tertiary structure — a form of protein-assisted RNA folding rather than protein-based catalysis.
- In vitro, some self-splicing introns (notably certain Group I introns) can catalyze splicing with no protein present at all, provided sufficient Mg²⁺ and (for Group I) exogenous guanosine are supplied, directly demonstrating RNA's intrinsic catalytic capacity.

### Comparison Table: Group I vs. Group II vs. Spliceosomal Introns

| Feature | Group I Intron | Group II Intron | Spliceosomal (nuclear pre-mRNA) Intron |
| --- | --- | --- | --- |
| Step 1 nucleophile | Exogenous guanosine | Internal bulged adenosine | Internal bulged adenosine (branch point) |
| Step 1 product | Free intron 5' end + G attached | 2'-5' lariat | 2'-5' lariat |
| Released intron form | Linear (G-tagged) | Lariat | Lariat |
| Catalytic entity | RNA (self-contained) | RNA (self-contained) | snRNA (U2/U6), acting in trans via spliceosome |
| Mobility | Generally non-mobile | Often mobile (encodes reverse transcriptase) | Not mobile; relies on trans-acting spliceosome |
| Typical genomic context | rRNA genes, organellar/phage genes | Organellar and bacterial genomes | Nuclear protein-coding genes |

### Example: Distinguishing Intron Class from Experimental Data

**Example**

An in vitro splicing reaction produces a linear excised intron product when supplemented with free GTP, and splicing activity is abolished when GTP is omitted from the reaction.

**Interpretation:**

- The requirement for exogenous GTP (or a related guanosine nucleotide) as an obligate cofactor, combined with the linear (non-lariat) form of the released intron, is diagnostic of a **Group I self-splicing intron** mechanism.
- [Inference] Confirming this classification further would typically involve sequence analysis for conserved Group I secondary structure elements (e.g., P-region base-pairing) and testing whether splicing still proceeds without protein present (arguing for RNA-only catalysis).

### Next Steps

- **Related Topics**:
  - RNA World hypothesis and the origin of catalytic RNA
  - Ribozymes: hammerhead, hairpin, and RNase P
  - Evolutionary relationship between Group II introns and the nuclear spliceosome
  - Intron mobility and retrohoming; targetron gene-editing applications
  - Two-metal-ion catalytic mechanism in nucleic acid chemistry
  - Comparative structural biology of Tetrahymena Group I intron and spliceosomal cryo-EM structures