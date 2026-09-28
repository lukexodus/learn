## Antibiotics and Mechanisms of Action


### Overview

Antibiotics are antimicrobial agents that act against bacteria, either killing them (bactericidal) or inhibiting their growth (bacteriostatic), by exploiting structural or biochemical differences between bacterial and human cells. Classification is most commonly organized by mechanism of action and target structure.

### Selective Toxicity

The therapeutic principle underlying antibiotic design is selective toxicity — targeting structures or pathways present in bacteria but absent (or sufficiently different) in human cells, minimizing host toxicity. Classic examples include the bacterial cell wall (absent in human cells entirely) and the bacterial 70S ribosome (structurally distinct from the human 80S ribosome).

### Classification by Mechanism of Action

```mermaid
flowchart TD
    A[Antibiotic Mechanisms] --> B[Cell wall synthesis inhibitors]
    A --> C[Protein synthesis inhibitors]
    A --> D[Nucleic acid synthesis inhibitors]
    A --> E[Cell membrane disruptors]
    A --> F[Metabolic pathway inhibitors]
    B --> B1[Beta-lactams: penicillins, cephalosporins, carbapenems, monobactams]
    B --> B2[Glycopeptides: vancomycin]
    C --> C1[30S inhibitors: aminoglycosides, tetracyclines]
    C --> C2[50S inhibitors: macrolides, lincosamides, chloramphenicol, linezolid]
    D --> D1[Fluoroquinolones: DNA gyrase / topoisomerase IV]
    D --> D2[Rifamycins: RNA polymerase]
    E --> E1[Polymyxins]
    E --> E2[Daptomycin]
    F --> F1[Sulfonamides and trimethoprim: folate synthesis]
```

### Cell Wall Synthesis Inhibitors

#### Beta-Lactams

Beta-lactams share a common four-membered beta-lactam ring structure and inhibit **penicillin-binding proteins (PBPs)** — transpeptidase enzymes responsible for cross-linking peptidoglycan strands during bacterial cell wall synthesis. By blocking transpeptidation, the cell wall becomes structurally weakened, and osmotic lysis follows, particularly during active bacterial growth and division. This mechanism is generally bactericidal.

**Subclasses:**

| Subclass | Examples | Spectrum Notes |
| --- | --- | --- |
| Penicillins | Penicillin G, Amoxicillin, Piperacillin | Amoxicillin has extended gram-negative coverage vs. penicillin G; piperacillin (often combined with tazobactam) covers *Pseudomonas* |
| Cephalosporins | Cefazolin (1st gen), Ceftriaxone (3rd gen), Cefepime (4th gen) | Generations broadly trend toward increasing gram-negative and decreasing gram-positive coverage, though exceptions exist by agent |
| Carbapenems | Meropenem, Imipenem, Ertapenem | Broadest beta-lactam spectrum; typically reserved for severe or resistant infections |
| Monobactams | Aztreonam | Gram-negative only; safe in penicillin-allergic patients due to minimal cross-reactivity |

**Resistance Mechanism — Beta-Lactamases:** Bacterial enzymes that hydrolyze the beta-lactam ring, inactivating the drug before it reaches its PBP target. **Beta-lactamase inhibitors** (e.g., clavulanic acid, sulbactam, tazobactam) are co-administered to protect the antibiotic from this degradation; they have little intrinsic antibacterial activity themselves.

**Extended-spectrum beta-lactamases (ESBLs)** and **carbapenemases** (e.g., KPC, NDM) represent progressively broader resistance phenotypes, with carbapenemase-producing organisms remaining susceptible to a comparatively narrow range of remaining agents. [Inference: specific remaining treatment options depend on the exact resistance enzyme and local susceptibility patterns, since resistance profiles vary geographically and are monitored through ongoing surveillance.]

#### Glycopeptides

**Vancomycin** binds directly to the D-alanyl-D-alanine terminus of peptidoglycan precursor units, sterically blocking the transglycosylation and transpeptidation steps of cell wall assembly — a distinct binding mechanism from beta-lactams (which inhibit the enzyme rather than binding the substrate). This mechanism confers activity against many beta-lactam-resistant gram-positive organisms, since resistance mechanisms differ. Vancomycin does not penetrate the outer membrane of gram-negative bacteria and is therefore inactive against them.

**Resistance:** Vancomycin-resistant strains (e.g., VRE — vancomycin-resistant *Enterococcus*) alter the terminal peptide to D-alanyl-D-lactate, reducing vancomycin's binding affinity.

### Protein Synthesis Inhibitors

Bacterial ribosomes (70S, composed of 30S and 50S subunits) differ structurally from the human cytoplasmic ribosome (80S), providing a selective target.

#### 30S Subunit Inhibitors

- **Aminoglycosides** (e.g., gentamicin, tobramycin): bind the 30S subunit, causing misreading of mRNA codons and premature termination; bactericidal. Require active transport into the bacterial cell, which is oxygen-dependent — accordingly, these agents have limited efficacy against strict anaerobes.
- **Tetracyclines** (e.g., doxycycline, minocycline): bind the 30S subunit and block aminoacyl-tRNA attachment at the ribosomal A site, preventing chain elongation; generally bacteriostatic.

#### 50S Subunit Inhibitors

- **Macrolides** (e.g., azithromycin, erythromycin): bind the 50S subunit and block the translocation step of protein synthesis; generally bacteriostatic, though can be bactericidal at high concentrations against certain organisms.
- **Lincosamides** (e.g., clindamycin): bind the 50S subunit at a site overlapping with macrolide binding, inhibiting peptide bond formation.
- **Chloramphenicol:** binds the 50S subunit and inhibits peptidyl transferase activity.
- **Oxazolidinones** (e.g., linezolid): bind the 50S subunit at the initiation complex stage, preventing formation of the functional 70S initiation complex — a distinct step from other 50S-binding agents, which is why cross-resistance with macrolides/lincosamides is generally uncommon.

**Key Points:**

- Macrolide and lincosamide binding sites on the 50S subunit overlap, meaning cross-resistance between these classes can occur via shared resistance mechanisms (e.g., ribosomal methylation via *erm* genes), a phenomenon termed MLS_B resistance.

### Nucleic Acid Synthesis Inhibitors

#### Fluoroquinolones

Agents such as ciprofloxacin and levofloxacin inhibit **DNA gyrase** (topoisomerase II, primarily in gram-negative organisms) and **topoisomerase IV** (primarily in gram-positive organisms). Both enzymes are required for DNA supercoiling and strand separation during replication; inhibition leads to double-strand DNA breaks and is bactericidal.

#### Rifamycins

**Rifampin** binds the beta subunit of bacterial **DNA-dependent RNA polymerase**, blocking transcription initiation. Human RNA polymerase is structurally distinct and largely unaffected at therapeutic concentrations. Rifampin is notable for rapid resistance development when used as monotherapy, which is why it is used in combination regimens (e.g., in tuberculosis treatment).

### Cell Membrane Disruptors

- **Polymyxins** (e.g., colistin, polymyxin B): interact with lipopolysaccharide (LPS) in the outer membrane of gram-negative bacteria, disrupting membrane integrity in a detergent-like fashion, leading to leakage of cellular contents. Reserved largely for multidrug-resistant gram-negative infections due to nephrotoxicity concerns.
- **Daptomycin:** inserts into the gram-positive bacterial cell membrane in a calcium-dependent manner, causing depolarization and rapid cell death. Inactivated by pulmonary surfactant, so it is not used for pneumonia.

### Metabolic Pathway Inhibitors

**Sulfonamides** (e.g., sulfamethoxazole) are structural analogs of para-aminobenzoic acid (PABA) that competitively inhibit **dihydropteroate synthase**, an early enzyme in bacterial folate synthesis. **Trimethoprim** inhibits **dihydrofolate reductase**, a downstream enzyme in the same pathway. Used in combination (co-trimoxazole), they produce sequential blockade of the folate synthesis pathway, yielding a synergistic bactericidal effect greater than either agent alone.

Humans obtain folate from dietary sources rather than synthesizing it de novo, providing the basis for selective toxicity of this drug class.

### Mechanisms of Antibiotic Resistance

```mermaid
flowchart TD
    A[Resistance Mechanisms] --> B[Enzymatic drug inactivation]
    A --> C[Target site modification]
    A --> D[Reduced permeability / efflux pumps]
    A --> E[Metabolic bypass]
    B --> B1[Beta-lactamases]
    B --> B2[Aminoglycoside-modifying enzymes]
    C --> C1[Altered PBPs - e.g. MRSA mecA gene]
    C --> C2[Ribosomal protection proteins]
    C --> C3[DNA gyrase mutations]
    D --> D1[Porin loss in outer membrane]
    D --> D2[Efflux pump overexpression]
    E --> E1[Alternative metabolic enzyme acquisition]
```

**Key resistance examples:**

- **MRSA (Methicillin-Resistant *Staphylococcus aureus*):** acquisition of the *mecA* gene encoding an altered PBP (PBP2a) with low affinity for beta-lactams.
- **Efflux pumps:** transmembrane transport proteins that actively export the antibiotic from the bacterial cell before it reaches its target, conferring resistance across multiple drug classes when broadly specific (multidrug efflux pumps).
- **Horizontal gene transfer:** resistance genes spread between bacteria via conjugation (plasmid transfer), transformation (uptake of free DNA), or transduction (bacteriophage-mediated transfer), independent of vertical (parent-to-offspring) inheritance.

### Bactericidal vs. Bacteriostatic

**Bactericidal** agents directly kill bacteria (e.g., beta-lactams, aminoglycosides, fluoroquinolones, vancomycin). **Bacteriostatic** agents inhibit growth and replication, relying on host immune mechanisms to clear the remaining organisms (e.g., tetracyclines, macrolides, sulfonamides, most instances of clindamycin and linezolid usage).

**Key Points:**

- This distinction is not absolute for every agent-organism pairing; some agents are bactericidal against certain species and bacteriostatic against others, and behavior can depend on drug concentration.
- The distinction has clinical relevance in scenarios like infective endocarditis or neutropenic sepsis, where bactericidal activity is generally preferred, since host immune contribution to clearance is expected to be reduced or the treatment margin small.

### Spectrum of Activity

- **Narrow-spectrum** agents target a limited range of organisms (e.g., penicillin G against susceptible gram-positive cocci).
- **Broad-spectrum** agents cover a wide range of gram-positive, gram-negative, and sometimes atypical organisms (e.g., carbapenems, fluoroquinolones).

**Key Points:**

- Broad-spectrum use carries a greater risk of disrupting normal host microbiota, which is associated with complications such as *Clostridioides difficile* colitis, and contributes disproportionately to selection pressure for antimicrobial resistance at the population level.

**Related Topics:**

- Antimicrobial Susceptibility Testing (MIC, Kirby-Bauer Disk Diffusion)
- Antibiotic Pharmacokinetics/Pharmacodynamics (Time-Dependent vs. Concentration-Dependent Killing)
- Antimicrobial Stewardship Principles
- Mechanisms of Antifungal and Antiviral Agents (Contrast with Antibacterial Targets)
- Biofilm Formation and Its Impact on Antibiotic Efficacy
- Horizontal Gene Transfer and the Spread of Resistance Genes