## Molecular Chaperones


### Overview

**Molecular chaperones** are proteins that assist the non-covalent folding, assembly, disassembly, translocation, and quality control of other macromolecular structures without becoming part of those structures in their final functional state. The defining principle, articulated by R. John Ellis, is that chaperones **do not convey steric information** specifying the native fold. That information resides in the amino acid sequence. Instead, chaperones kinetically prevent or reverse off-pathway reactions, chiefly aggregation, by binding exposed hydrophobic segments of non-native polypeptides, by shielding them in a protected environment, or by using ATP hydrolysis to actively unfold or remodel misfolded species.

Chaperones are found in every domain of life and in every cellular compartment. Many are **heat shock proteins (Hsps)**, named because their expression rises sharply under heat and other proteotoxic stresses, and they are classified conventionally by molecular mass (Hsp40, Hsp60, Hsp70, Hsp90, Hsp100, and the small Hsps). A substantial subset is constitutively expressed and essential under normal growth conditions.

Two prerequisite concepts are restated briefly. **Protein folding** is the process by which a polypeptide acquires its native three-dimensional structure, guided by a funnel-shaped energy landscape, and native states are only marginally stable (typically about $20$ to $60\ \text{kJ/mol}$). **Protein misfolding and aggregation** occur when non-native chains expose hydrophobic residues or β-strand edges that associate intermolecularly, producing amorphous aggregates, oligomers, or amyloid fibrils.

### Why Cells Need Chaperones

- **Crowded cytoplasm:** The cytoplasm contains roughly $300$ to $400\ \text{mg/mL}$ of macromolecules. Excluded-volume effects favor compact, associated states, and the effective concentration of nascent chains near ribosomes is high, which raises the risk of intermolecular aggregation relative to dilute in vitro conditions.
- **Vectorial synthesis:** The N-terminus emerges from the ribosome before the C-terminus is made. Segments that would bury against C-terminal partners remain exposed for the time required to complete synthesis. A 300-residue protein takes about $15$ seconds to synthesize in bacteria (about $20$ residues per second) and longer in eukaryotes.
- **Multidomain proteins and complexes:** Domain–domain and subunit–subunit misassembly can trap intermediates.
- **Stress:** Heat, oxidants, pH shifts, and heavy metals destabilize native states and generate unfolded or partially folded species.
- **Transport across membranes:** Translocation through the Sec translocon, mitochondrial TOM/TIM complexes, and other channels requires chains to be in an unfolded or loosely folded, translocation-competent state.
- **Regulation:** Many signaling proteins, such as steroid receptors and kinases, are maintained in a conformationally poised state by chaperones.

### Mechanistic Classification of Chaperone Functions

| Functional class | Mechanism | Energy requirement | Examples |
| --- | --- | --- | --- |
| **Holdases** | Bind non-native clients and prevent aggregation, without refolding them directly | ATP-independent | Small heat shock proteins (sHsps), trigger factor (in part), Spy, Skp, SurA, HdeA (acid-activated) |
| **Foldases (chaperone-assisted refolding)** | Use ATP cycles to bind, release, and in some cases actively unfold clients, giving repeated folding attempts | ATP-dependent | Hsp70, chaperonins (GroEL, TRiC), Hsp90 |
| **Unfoldases and disaggregases** | Use AAA+ ATPase threading or Hsp70-based remodeling to extract polypeptides from aggregates | ATP-dependent | Hsp104/ClpB, Hsp70–Hsp40–Hsp110 |
| **Chemical foldases (catalysts)** | Catalyze covalent steps that limit folding | Not ATP-dependent (redox or isomerization chemistry) | Protein disulfide isomerase (PDI), peptidyl-prolyl isomerases (PPIases) |
| **Targeting and triage factors** | Deliver clients to degradation, translocation, or assembly machinery | Varies | Chaperone-associated E3 ligase CHIP, SRP, Sec-associated chaperones |
| **Assembly chaperones** | Dedicated factors that assist specific complexes and are not part of the final complex | Varies | Proteasome assembly chaperones, histone chaperones (Asf1, CAF-1), Rubisco assembly factors (RbcX, Raf1) |

Chaperones recognize general features of non-native proteins, mainly **exposed hydrophobic patches** and **extended backbones**, rather than specific sequences. Substrate specificity is therefore broad for the main folding chaperones, and narrower for specialized chaperones such as Hsp90 (preferentially engaged with kinases, steroid hormone receptors, and a defined client set) and dedicated assembly chaperones.

### The Chaperone Network in the Cell

```mermaid
flowchart TD
    R["Ribosome: nascent chain"] --> TF["Trigger factor (bacteria) / NAC, RAC (eukaryotes)"]
    TF -->|"Many small proteins"| N["Native protein"]
    TF --> H70["Hsp70 system (DnaK/DnaJ/GrpE; Hsp70/Hsp40/NEF)"]
    H70 -->|"Folds"| N
    H70 --> CH["Chaperonins (GroEL/GroES; TRiC/CCT)"]
    CH --> N
    H70 --> H90["Hsp90 system (late maturation, clients)"]
    H90 --> N
    H70 -->|"Terminally misfolded"| E3["CHIP and other E3 ligases"]
    E3 --> P["Proteasome degradation"]
    H70 --> S["sHsps (holdases)"]
    S -->|"Aggregation prone"| AG["Aggregates"]
    AG --> D["Disaggregases: Hsp104/ClpB or Hsp70-Hsp40-Hsp110"]
    D --> H70
    AG --> AP["Selective autophagy"]
```

Chaperones operate as a coordinated **network** with hand-offs among systems, rather than as independent machines. Quantitative proteomic and genetic studies indicate that, in *E. coli*, roughly $70$ to $80\%$ of newly synthesized proteins reach the native state with the help of ribosome-associated trigger factor alone or with no required chaperone beyond that, while a smaller fraction depends on DnaK/DnaJ/GrpE, and a smaller fraction of obligate substrates depends on GroEL/GroES. The exact percentages depend on the method and growth conditions. In eukaryotes, the network is larger and more compartmentalized, with distinct sets in the cytosol, nucleus, mitochondria, ER, and chloroplasts.

### Ribosome-Associated Chaperones

| Chaperone | Organisms | Properties |
| --- | --- | --- |
| **Trigger factor (TF)** | Bacteria | About $48\ \text{kDa}$ and present at roughly equimolar concentration to ribosomes. Binds near the exit tunnel through the L23 ribosomal protein. A cradle-like structure shields hydrophobic segments of the nascent chain. ATP-independent |
| **Nascent polypeptide-associated complex (NAC)** | Eukaryotes and archaea | Heterodimer (α and β subunits) that binds ribosome and nascent chains, and helps control access of other factors such as SRP |
| **Ribosome-associated complex (RAC)** | Fungi (Ssb–Zuotin–Ssz1 system) | Hsp70/Hsp40-based module acting on nascent chains |
| **Signal recognition particle (SRP)** | All domains | Not a folding chaperone strictly speaking, but binds signal sequences and hydrophobic transmembrane segments of nascent chains and targets them to translocons, protecting hydrophobic segments in transit |

The **ribosome exit tunnel** is about $80\ \text{Å}$ long and can accommodate roughly $30$ to $40$ residues of an extended chain. Tertiary folding is mostly restricted outside the tunnel, though helices and some small structures can begin to form inside it. Co-translational folding enables domains to fold sequentially as they emerge, and chaperones at the exit prevent premature inter-domain interactions.

### The Hsp70 System

**Hsp70** (DnaK in *E. coli*; Hsc70, Hsp70, and BiP in eukaryotes; Ssa/Ssb in yeast; mtHsp70 in mitochondria) is the most central and versatile chaperone family.

#### Domain Architecture

| Domain | Size | Function |
| --- | --- | --- |
| **N-terminal nucleotide-binding domain (NBD)** | About $44\ \text{kDa}$ | Binds and hydrolyzes ATP. Has an actin/hexokinase-like fold with four subdomains (IA, IB, IIA, IIB) |
| **Substrate-binding domain (SBD)** | About $25\ \text{kDa}$ | A β-sandwich domain (SBDβ) that binds hydrophobic peptide segments (typically about five to seven residues enriched in hydrophobic residues, flanked by basic residues), plus an α-helical lid (SBDα) |
| **Flexible interdomain linker** | Short | Couples nucleotide state to substrate affinity (allosteric communication) |
| **C-terminal tail (in some Hsp70s)** | Variable | EEVD motif in eukaryotic cytosolic Hsp70 binds tetratricopeptide repeat (TPR) domain cochaperones (such as CHIP, Hop) |

#### The ATPase Cycle

The key principle is **allosteric coupling** of the nucleotide state in the NBD to the conformation and affinity of the SBD.

| State | NBD | SBD | Substrate affinity | Binding kinetics |
| --- | --- | --- | --- | --- |
| **ATP-bound** | ATP | Open, lid away from β-sandwich, domains docked to NBD | Low | Fast on and fast off |
| **ADP-bound** | ADP + Pi (after hydrolysis) or ADP | Closed, lid over the peptide | High | Slow on and slow off |

```mermaid
flowchart LR
    A["Hsp70-ATP: open SBD, low affinity"] -->|"Client captured, Hsp40 (J-domain) delivers client and stimulates ATP hydrolysis"| B["Hsp70-ADP: closed SBD, client trapped (high affinity)"]
    B -->|"NEF (GrpE, BAG, Hsp110) catalyzes ADP release"| C["Nucleotide-free Hsp70"]
    C -->|"ATP rebinding (high cellular ATP)"| D["Hsp70-ATP: client released"]
    D --> A
    D -->|"Client folds, or rebinds for another cycle"| E["Folded client / next round"]
```

1. **Capture:** An Hsp40/J-domain protein (JDP; DnaJ in bacteria) binds the client first and delivers it to the ATP-bound, open-state Hsp70.
2. **Hydrolysis:** The J-domain of the Hsp40 stimulates ATP hydrolysis (by up to orders of magnitude relative to the intrinsically slow basal rate of Hsp70, which is about $10^{-4}$ to $10^{-3}\ \text{s}^{-1}$), and the client is captured by the closed SBD.
3. **Nucleotide exchange:** A nucleotide exchange factor (NEF) promotes ADP release. NEFs include GrpE (bacteria), BAG-domain proteins and Hsp110 (eukaryotes).
4. **Rebinding of ATP:** ATP binds (cellular ATP concentration is high relative to ADP), the SBD opens, and the client is released to fold or rebind.

Repeated cycles keep the client in a soluble state and provide time for its folding. Several models describe the effect on the client:

- **Kinetic partitioning:** Hsp70 binding keeps the concentration of free non-native client low, which lowers the aggregation rate (a higher-order process) more than it slows productive folding (a first-order process).
- **Entropic pulling and local unfolding:** The bulky chaperone binding near a surface or membrane can generate force that unfolds the client or drives translocation. This has been proposed for mitochondrial import, in which mtHsp70 binds incoming polypeptide chains and prevents backsliding (Brownian ratchet) or pulls (power-stroke), and the relative contribution of each is debated.
- **Local unfolding of misfolded states:** Hsp70 can unfold misfolded intermediates, giving them another folding opportunity.

#### Hsp40 / J-Domain Proteins

J-domain proteins (JDPs) are the major determinants of Hsp70 specificity and diversity. The human genome encodes about $40$ to $50$ JDPs, compared with a much smaller number of Hsp70s. JDPs are classified into types A, B, and C according to domain composition:

- **Type A (for example, DnaJ, Hdj2/DNAJA1):** J-domain, glycine/phenylalanine-rich region, a zinc-finger-like region, and a C-terminal client-binding domain.
- **Type B (for example, Hdj1/DNAJB1):** J-domain and G/F-rich region, but no zinc-finger region.
- **Type C (for example, auxilin, Sec63):** J-domain with diverse other domains, and often specialized locations and functions.

#### Nucleotide Exchange Factors and Other Cofactors

| Cofactor | Role |
| --- | --- |
| GrpE (bacteria) | NEF that opens the nucleotide-binding cleft |
| Hsp110/Sse1 and BAG proteins (eukaryotes) | NEFs, with Hsp110 also acting as a holdase and cooperating in disaggregation |
| Hop (Hsp70/Hsp90 organizing protein, STIP1) | TPR adaptor linking Hsp70 and Hsp90 |
| CHIP (carboxyl terminus of Hsp70-interacting protein) | E3 ubiquitin ligase with a TPR domain that binds the EEVD motifs of Hsp70 and Hsp90, and ubiquitinates clients for proteasomal degradation |
| HspBP1 | NEF-like protein and inhibitor |

#### Biological Roles of Hsp70

Hsp70s are involved in de novo folding, refolding after stress, preventing aggregation, protein translocation into mitochondria and ER, disassembly of clathrin-coated vesicles (Hsc70 with auxilin), regulation of heat shock response, and triage between refolding and degradation (through CHIP and BAG proteins). Mitochondrial mtHsp70 (mortalin) and ER BiP are distinct organellar versions. BiP is also a master regulator of the unfolded protein response because it binds the luminal domains of ER stress sensors in unstressed cells, and its titration by unfolded proteins activates signaling.

### Chaperonins (Hsp60 Family)

**Chaperonins** are large, double-ring, ATP-dependent complexes that encapsulate a single client chain in a central cavity, which allows folding in isolation from the crowded environment.

| Feature | Group I (GroEL/GroES) | Group II (TRiC/CCT, thermosome) |
| --- | --- | --- |
| **Organisms and locations** | Bacteria, mitochondria (Hsp60/Hsp10), chloroplasts | Eukaryotic cytosol (TRiC/CCT), archaea (thermosome) |
| **Ring composition** | Two stacked **heptameric** rings, each with seven identical $57\ \text{kDa}$ subunits ($D_7$ symmetry, 14 subunits in GroEL) | Two stacked rings, each with **eight** (TRiC; eight distinct paralogs, CCT1 to CCT8) or **seven to nine** (thermosome) subunits |
| **Lid** | A separate cochaperone, GroES (heptamer of $10\ \text{kDa}$ subunits) | A built-in lid formed by helical protrusions of the apical domains |
| **Cavity size** | Accommodates clients up to about $60\ \text{kDa}$ (about $55$ to $60\ \text{kDa}$ nominal) | Accommodates clients of comparable size, with some larger domain substrates |
| **Representative clients** | About $10\%$ of cytosolic proteins in *E. coli*, with obligate dependence for roughly $80$ to $100$ essential or near-essential proteins (numbers vary by study) | Actin, tubulin, and many cytosolic proteins, with about $10\%$ of the proteome possibly interacting. Some oligomer subunits and WD40-repeat proteins |

#### The GroEL/GroES Mechanism

Each GroEL subunit has three domains: an **apical domain** (substrate binding and GroES interaction, with hydrophobic residues lining the cavity opening), an **intermediate (hinge) domain**, and an **equatorial domain** (ATP binding, inter-ring contacts).

1. **Substrate binding:** An unfolded or misfolded client binds hydrophobic residues on the apical domains of one ring (the *trans* ring in the nomenclature of the following steps).
2. **ATP and GroES binding:** Binding of seven ATP molecules and GroES to that ring triggers large conformational changes. The apical domains rotate and elevate, doubling the cavity volume and switching its lining from hydrophobic to hydrophilic (negatively charged).
3. **Encapsulation and folding:** The client is released into the sealed, hydrophilic cavity (the *cis* ring) and can fold in isolation for about $10$ seconds, the approximate time for ATP hydrolysis in the *cis* ring.
4. **Discharge:** ATP hydrolysis in the *cis* ring, followed by ATP and substrate binding to the opposite ring, causes release of GroES, ADP, and the client. Folded clients leave, and clients that have not reached a committed state can rebind.
5. **Inter-ring allostery:** The rings show negative cooperativity. The two rings alternate between the *cis* and *trans* roles, in a "two-stroke" cycle (the symmetric "football" complexes with two GroES caps have been observed in some conditions, and their role is discussed).

```mermaid
sequenceDiagram
    participant S as Unfolded client
    participant T as GroEL ring 1 (open, hydrophobic apical domains)
    participant G as GroES lid
    participant C as GroEL ring 2 (previous cis)
    S->>T: Binds hydrophobic apical surface
    T->>T: 7 ATP bind, apical domains rotate
    G->>T: GroES caps ring 1 (now cis)
    T-->>S: Client released into enclosed hydrophilic cavity
    Note over T,S: Folding in isolation, about 10 s (ATP hydrolysis timer)
    C->>C: ADP and old GroES released (ring 2 resets)
    T->>T: ATP hydrolysis in cis ring, ring 2 binds new substrate and ATP
    T-->>S: GroES and client discharged (folded or rebinding)
```

**Two (not mutually exclusive) models of chaperonin action:**

- **Passive "Anfinsen cage":** The cavity simply prevents aggregation by isolating single molecules, giving the chain a chance to fold unimpeded. Evidence includes the ability of some proteins to fold equally well in the cavity or in a dilute solution in the presence of an inert cage.
- **Active "iterative annealing":** Cycles of binding stretch and unfold kinetically trapped intermediates, which lowers the barrier to productive folding. Evidence includes rate acceleration for some substrates (for example, the rate enhancement for rubisco and for certain misfolded species), and the cavity's hydrophilic walls and confinement may further modulate the energy landscape.

The relative contributions likely differ between substrates, and the field has not settled on a single universal mechanism.

#### TRiC/CCT Specifics

- **Hetero-oligomeric rings:** Eight different subunits arranged in a fixed order produce asymmetric, specialized client-binding surfaces.
- **Built-in lid and ATP-dependent closure:** Closure is driven by ATP hydrolysis, in a process that is more progressive and asymmetric than the GroEL/GroES cycle.
- **Cofactors:** Prefoldin (a hexameric, jellyfish-like holdase that delivers nascent actin and tubulin to TRiC), phosducin-like proteins.
- **Substrates:** Actin and tubulin are obligate TRiC substrates in the eukaryotic cytosol.

### The Hsp90 System

**Hsp90** (Hsp90α/β in the human cytosol, Grp94 in the ER, TRAP1 in mitochondria, HtpG in bacteria, Hsc82/Hsp82 in yeast) is an abundant, essential chaperone in eukaryotes that is involved in the late-stage maturation and regulation of a defined subset of signaling clients. It constitutes approximately $1$ to $2\%$ of cytosolic protein in unstressed eukaryotic cells.

#### Architecture and Cycle

- **Homodimer:** Each protomer has an N-terminal domain (NTD, ATP-binding, belonging to the GHKL ATPase family), a middle domain (MD, client binding and catalytic loop for ATP hydrolysis), and a C-terminal domain (CTD, dimerization), plus a charged linker and a C-terminal MEEVD motif that binds TPR cochaperones.
- **Conformational cycle:** The dimer is open (V-shaped) in the apo and ADP states, and ATP binding triggers N-domain dimerization and closure into a compact, twisted conformation. ATP hydrolysis then returns the dimer to the open form. The ATPase rate is very slow (about $0.01\ \text{min}^{-1}$ for yeast Hsp90 and similar slow rates for the human protein, corresponding to a cycle of the order of minutes) and is regulated by cochaperones.
- **Clients:** Include protein kinases (Src, Raf, CDK4, many receptor tyrosine kinases), steroid hormone receptors (glucocorticoid receptor, estrogen receptor), transcription factors (p53 mutants, HSF1), E3 ligases, and a broad set of regulatory proteins. Kinases dependent on Hsp90 are targeted by the kinase-specific cochaperone Cdc37.

#### Cochaperones and the Steroid Receptor Cycle

| Cochaperone | Role |
| --- | --- |
| Hop/Sti1 | Bridges Hsp70 and Hsp90, enabling client transfer, and inhibits Hsp90 ATPase |
| Cdc37 | Kinase-specific adaptor, which inhibits ATPase |
| Aha1 | Activator of Hsp90 ATPase |
| p23/Sba1 | Stabilizes the closed ATP-bound conformation |
| Cyp40, FKBP51/52 | TPR-containing PPIases |
| CHIP | E3 ligase, directing clients to degradation |

For the glucocorticoid receptor, a series of ordered steps (Hsp70/Hsp40 binding, Hop-mediated loading onto Hsp90, replacement of Hop by p23 and an immunophilin) yields a ligand-binding-competent receptor. Binding of hormone releases the receptor, which then translocates to the nucleus. The detailed mechanism of client activation is still under study, and recent cryo-EM structures of Hsp90–client–cochaperone complexes (for example, with Cdc37–kinase and with glucocorticoid receptor) have revealed that the client is partially unfolded and threaded through the Hsp90 dimer.

#### Hsp90 and Disease

- **Cancer:** Many oncogenic kinases and mutant proteins are heavily dependent on Hsp90 for stability, and cancer cells often show elevated Hsp90 activity. Hsp90 inhibitors (geldanamycin and its analogs 17-AAG and 17-DMAG, ganetespib, and others) bind the N-terminal ATP pocket and cause client degradation. Clinical results have been mixed because of toxicity, drug resistance, and induction of the heat shock response.
- **Capacitor of variation:** Hsp90 may buffer cryptic genetic variation, with impairment of Hsp90 unmasking phenotypic diversity (observed in *Drosophila* and *Arabidopsis*), although the generality and evolutionary significance of this role are debated.
- **Neurodegeneration:** Hsp90 interacts with tau and α-synuclein, and its inhibition has been studied in disease models, with results depending on context.

### Small Heat Shock Proteins (sHsps)

| Feature | Description |
| --- | --- |
| **Size** | Monomers of about $12$ to $43\ \text{kDa}$ (examples: Hsp27/HspB1, αB-crystallin/HspB5, αA-crystallin/HspB4, bacterial IbpA/IbpB, archaeal Hsp16.5) |
| **Domain** | Conserved **α-crystallin domain** (ACD, about $90$ residues, a β-sandwich) flanked by variable N- and C-terminal regions |
| **Oligomers** | Dynamic, polydisperse assemblies (about $12$ to over $40$ subunits, and some, like αB-crystallin, polydisperse), in equilibrium with smaller species |
| **Mechanism** | ATP-independent holdases. Stress (heat, pH) shifts the equilibrium toward more active species or exposes binding sites. Bind unfolding clients in large, soluble complexes, preventing their aggregation |
| **Fate of clients** | Substrates held by sHsps are refolded by ATP-dependent chaperones (Hsp70 systems, in some cases chaperonins) or targeted for degradation |
| **Roles** | Thermotolerance, preservation of lens transparency (crystallins), cytoskeleton protection, anti-apoptotic functions |
| **Disease** | Mutations in αB-crystallin (R120G) cause desmin-related myopathy and cataract. Mutations in HspB1/HspB8 cause neuropathies |

### AAA+ Disaggregases: Hsp104 and ClpB

**Hsp104** (yeast, plants, fungi) and **ClpB** (bacteria) are members of the Hsp100/Clp family of AAA+ ATPases that assemble into hexameric rings and **thread polypeptides through a central pore** in an ATP-dependent process.

| Feature | Detail |
| --- | --- |
| **Architecture** | Six identical subunits, each with an N-terminal domain, two AAA+ nucleotide-binding domains (NBD1 and NBD2), and a coiled-coil middle domain that regulates activity (a motor that is regulated by the Hsp70 system in ClpB) |
| **Pore loops** | Conserved aromatic-containing loops grip the substrate polypeptide, and sequential ATP hydrolysis drives translocation in a rotary, hand-over-hand-like manner (as indicated by cryo-EM structures of substrate-bound hexamers) |
| **Cooperation with Hsp70** | In bacteria and yeast, the Hsp70–Hsp40 system acts upstream, binding aggregates and recruiting and activating ClpB/Hsp104. Cooperation is needed for efficient disaggregation |
| **Result** | Extraction of individual polypeptides from aggregates, which can then refold spontaneously or with chaperones (GroEL/GroES, DnaK) |
| **Amyloid and prion remodeling** | Hsp104 fragments yeast prion fibrils (for example, Sup35 [*PSI+*]), which generates new seeds for propagation. Excess Hsp104 can cure the prion |
| **Metazoans** | Animals lack a direct Hsp104 homolog. Disaggregation is mediated by the **Hsp70–Hsp40–Hsp110** system, which can disassemble amorphous aggregates and amyloid fibrils (for example, α-synuclein) in an ATP-dependent manner, and the mechanism is thought to involve entropic pulling and fibril fragmentation. [Inference] This may represent a general metazoan solution given the absence of Hsp104, though quantitative efficiency with different substrates varies |
| **Engineering** | Potentiated Hsp104 variants have been engineered to dissolve TDP-43, FUS, and α-synuclein aggregates in model systems, a research strategy that is still experimental |

### Chemical Folding Catalysts

Although not always classified as chaperones, foldases catalyze covalent rate-limiting steps:

| Enzyme | Reaction | Location and notes |
| --- | --- | --- |
| **Protein disulfide isomerase (PDI) family** | Oxidation, reduction, and isomerization of disulfide bonds. Active-site CGHC motif in thioredoxin-fold domains. PDI also has chaperone activity independent of its redox function | ER lumen (PDI, ERp57 with calnexin/calreticulin for glycoproteins); regenerated by Ero1 (oxidase) and peroxiredoxin 4. Bacterial periplasm uses DsbA (oxidase), DsbC (isomerase), and DsbB/DsbD |
| **Peptidyl-prolyl cis–trans isomerases (PPIases)** | Catalyze X–Pro cis–trans isomerization, rate-limiting in some folding steps | Three families: cyclophilins (inhibited by cyclosporin A), FK506-binding proteins (FKBPs; inhibited by FK506 and rapamycin), and parvulins (such as Pin1) |

### ER, Mitochondrial, and Other Compartment-Specific Chaperone Systems

#### Endoplasmic Reticulum

- **BiP (GRP78/HSPA5):** Hsp70 of the ER, with ER-localized J-proteins (ERdj1 to ERdj7) and NEFs (Sil1, GRP170). Binds nascent chains and unassembled subunits, seals the translocon pore, and regulates UPR sensors.
- **Calnexin and calreticulin (lectin chaperones):** Bind monoglucosylated N-glycans on glycoproteins. UDP-glucose:glycoprotein glucosyltransferase (UGGT) acts as a folding sensor by re-glucosylating incompletely folded glycoproteins and returning them to the cycle.
- **GRP94 (Hsp90 of the ER):** Folds specific clients (integrins, Toll-like receptors, insulin-like growth factors).
- **PDI family and ERp57:** Disulfide formation and isomerization.
- **ER-associated degradation (ERAD):** Persistent misfolded glycoproteins are trimmed by mannosidases (EDEM), retrotranslocated by dislocation complexes (for example, Hrd1), ubiquitinated, and degraded by the proteasome using p97/VCP (Cdc48) as an extraction motor.

#### Mitochondria

- **mtHsp70 (mortalin/Ssc1):** Drives import of precursor proteins across the inner membrane through the TIM23 complex and assists folding in the matrix.
- **Hsp60/Hsp10:** Group I chaperonin of the matrix.
- **Mitochondrial UPR (UPRmt):** Triggered by proteotoxic stress and signaled in *C. elegans* through ATFS-1 and in mammals through ATF5 and related pathways.
- **Mitochondrial proteases:** Lon, ClpXP, and AAA proteases (m-AAA and i-AAA) degrade misfolded proteins.

#### Other Locations

- **Chloroplasts:** Cpn60/Cpn20 chaperonins and Hsp70 and Hsp100 (ClpC) systems. Rubisco folding requires the chaperonin and dedicated assembly factors (RbcX, Raf1, Raf2, BSD2).
- **Bacterial periplasm:** Skp, SurA, DegP (both protease and chaperone, depending on temperature), Spy, and HdeA/HdeB (acid-activated). These assist outer membrane protein biogenesis (with the BAM complex) in an environment lacking ATP.
- **Nucleus:** Histone chaperones (Asf1, CAF-1, HIRA, FACT, nucleoplasmin) escort histones during nucleosome assembly. Some are not folding chaperones in the strict sense but follow the same principle of shielding exposed surfaces to prevent inappropriate interactions.

### Regulation: Stress Responses That Control Chaperone Levels

| Response | Sensor and mechanism | Outcome |
| --- | --- | --- |
| **Heat shock response (HSR)** in eukaryotes | **HSF1** is held inactive by Hsp70, Hsp90, and other chaperones. Accumulation of unfolded protein titrates chaperones away, freeing HSF1, which trimerizes, is phosphorylated, and binds heat shock elements (HSEs) | Upregulation of Hsp70, Hsp90, Hsp40, sHsps, and other genes |
| **σ³² response** in bacteria | The sigma factor σ³² is bound by DnaK/DnaJ and degraded by FtsH under normal conditions. Heat or unfolded protein titration stabilizes σ³² | Induces the heat shock regulon |
| **Unfolded protein response (UPR)** in the ER | BiP dissociation from IRE1, PERK, and ATF6 (and direct sensing of unfolded proteins in some models) triggers signaling | Chaperone upregulation, reduced translation (via PERK–eIF2α phosphorylation), and ERAD expansion. Prolonged stress can induce apoptosis |
| **Mitochondrial UPR** | Disruption of import or matrix proteostasis | Transcriptional upregulation of mitochondrial chaperones and proteases |
| **Cytosolic stress-responsive proteostasis** | Stress granules, condensates, and the integrated stress response | Transient storage of mRNAs and proteins, and regulation of translation |

This **feedback regulation** by chaperone titration is a central design principle. The chaperones that are the effectors of the response also serve as its sensors, so the response is proportional to the load of misfolded protein.

### Chaperones, Quality Control, and Triage

- **Refold or degrade:** Chaperones associate with E3 ubiquitin ligases such as CHIP, which links Hsp70/Hsp90 to proteasomal degradation. The kinetic balance of refolding versus ubiquitination determines client fate. BAG1 links Hsp70 to the proteasome, while BAG3 links Hsp70 to selective autophagy.
- **Chaperone-mediated autophagy (CMA):** Hsc70 recognizes a KFERQ-like pentapeptide motif in cytosolic proteins and delivers them to the lysosome-associated membrane protein LAMP-2A for translocation into the lysosomal lumen and degradation.
- **Chaperone-assisted selective autophagy (CASA):** BAG3, Hsc70, HspB8, and CHIP target damaged proteins (for example, filamin in muscle under mechanical stress) to autophagosomes.
- **Aggregate sequestration:** Chaperones, notably Hsp70 and Hsp40 family members, associate with inclusion structures such as the juxtanuclear quality control compartment (JUNQ) and the aggresome.

### Chaperones and Disease

| Condition | Role of chaperones |
| --- | --- |
| **Neurodegeneration (Alzheimer's, Parkinson's, Huntington's, ALS, prion disease)** | Chaperone overexpression reduces aggregation and toxicity in many model systems. Proteostasis capacity declines with age. The Hsp70–Hsp40–Hsp110 system can disassemble α-synuclein fibrils in vitro |
| **Cancer** | Hsp90 and Hsp70 are often upregulated, supporting oncogenic clients and tolerating proteotoxic stress. Chaperones are therapeutic targets |
| **Cystic fibrosis** | The ΔF508 CFTR variant is retained in the ER by chaperone-mediated quality control, and corrector drugs partly rescue folding and trafficking |
| **Chaperonopathies** | Mutations in chaperone genes cause disease, for example, Hsp60 (hereditary spastic paraplegia SPG13, MitCHAP-60 disease), αB-crystallin (myopathy and cataract), HSPB1/HSPB8 (neuropathy), DNAJ genes (various myopathies and neuropathies), and CCT mutations (neurological disorders) |
| **Cardiac and muscle disease** | sHsps and BAG3 are critical for sarcomere maintenance, and mutations in BAG3 cause dilated cardiomyopathy |
| **Infection and immunity** | Hsp70 and Hsp90 are involved in antigen presentation and cross-presentation. Heat shock proteins of pathogens can be immunodominant antigens |
| **Aging** | Reduced chaperone expression and stress responsiveness correlate with age in many organisms. Overexpression of certain chaperones extends lifespan in *C. elegans* and *Drosophila* |

### Chemical and Pharmacological Chaperones

These are small molecules, distinct from protein chaperones, that stabilize folding or reduce aggregation.

| Class | Examples | Mechanism |
| --- | --- | --- |
| **Chemical (osmolyte) chaperones** | Trimethylamine N-oxide (TMAO), glycerol, betaine, trehalose, 4-phenylbutyrate (4-PBA), tauroursodeoxycholic acid (TUDCA) | Preferential exclusion from the protein surface favors compact, folded states; 4-PBA and TUDCA are used to reduce ER stress in experimental and some clinical contexts |
| **Pharmacological chaperones** | Migalastat (α-galactosidase A), tafamidis (transthyretin stabilizer), CFTR correctors (lumacaftor, tezacaftor, elexacaftor) | Bind the native or near-native state and increase stability or trafficking |
| **Chaperone inhibitors** | Geldanamycin analogs, ganetespib, and other Hsp90 inhibitors; VER-155008 and other Hsp70 inhibitors | Block ATPase activity and client maturation; tested as anticancer drugs |
| **Proteostasis regulators and HSR activators** | Arimoclomol (co-inducer of the heat shock response), celastrol, and others | Upregulate chaperone expression; clinical results have been limited so far |

Regulatory approvals and clinical evidence for these agents change over time, and current information should be consulted.

### Experimental Methods for Studying Chaperones

| Method | Information obtained |
| --- | --- |
| **Aggregation suppression assays** | Light scattering of heat-denatured or chemically denatured model substrates (citrate synthase, luciferase, malate dehydrogenase) with and without chaperone |
| **Refolding assays** | Recovery of enzymatic activity (luciferase, GFP fluorescence, rhodanese) in the presence of chaperone systems and ATP |
| **ATPase assays** | Malachite green, NADH-coupled assays, or radioactive $[\gamma\text{-}^{32}\text{P}]$ATP to measure turnover rates and cochaperone effects |
| **Substrate binding** | Fluorescence anisotropy, surface plasmon resonance, biolayer interferometry, isothermal titration calorimetry (ITC), and peptide arrays (for Hsp70 binding motifs) |
| **Structural biology** | X-ray crystallography, cryo-EM, and NMR of chaperone and chaperone–client complexes (for example, GroEL/GroES, Hsp90–Cdc37–kinase, ClpB–substrate) |
| **Hydrogen–deuterium exchange MS and cross-linking MS** | Dynamics and interfaces |
| **Single-molecule FRET and optical tweezers** | Conformational cycles and client unfolding or refolding in the presence of chaperones |
| **In vivo approaches** | Chaperone knockdown or inhibition, ribosome profiling with selective ribosome profiling to map chaperone engagement of nascent chains, proximity labeling, and aggregation reporters |
| **Proteomic profiling** | Quantification of chaperone interactomes, and thermal proteome profiling for stability changes |

### Practical Example: Hsp70 Cycle Kinetics and Aggregation Suppression in Python

**Example**

The script below models a minimal Hsp70 cycle with ATP-dependent client binding and release. It then compares the aggregation flux of a non-native client with and without chaperone, to illustrate kinetic partitioning. The rate constants are illustrative placeholders and not fitted values.

```python
import numpy as np
from scipy.integrate import solve_ivp

# Illustrative kinetic model of kinetic partitioning by a chaperone.
# U : free non-native client (aggregation-prone, 2nd-order aggregation)
# C : chaperone-bound client (protected)
# N : native client
# A : aggregated client (counted in monomer equivalents)
#
# U  --kf-->  N                      (first-order folding)
# U + U --kagg--> A (2 monomers)     (second-order aggregation)
# U + H <--kon, koff--> C            (chaperone binding, H = free chaperone)
# C  --kfold_c--> N + H              (folding while protected, chaperone released)

def rhs(t, y, kf, kagg, kon, koff, kfold_c, H_total):
    U, C, N, A = y
    H = max(H_total - C, 0.0)
    dU = -kf * U - 2 * kagg * U**2 - kon * U * H + koff * C
    dC = kon * U * H - koff * C - kfold_c * C
    dN = kf * U + kfold_c * C
    dA = 2 * kagg * U**2
    return [dU, dC, dN, dA]

def simulate(H_total, U0=5e-6, t_end=2000.0):
    kf = 1e-3          # 1/s  slow intrinsic folding
    kagg = 1e3         # 1/(M s)  aggregation
    kon = 1e5          # 1/(M s)
    koff = 1e-2        # 1/s
    kfold_c = 5e-3     # 1/s  folding from the chaperone-bound state
    sol = solve_ivp(rhs, (0, t_end), [U0, 0.0, 0.0, 0.0],
                    args=(kf, kagg, kon, koff, kfold_c, H_total),
                    method="LSODA", rtol=1e-9, atol=1e-15)
    U, C, N, A = sol.y[:, -1]
    return N / U0, A / U0

for H in (0.0, 1e-6, 5e-6, 2e-5):
    yield_native, frac_agg = simulate(H)
    print(f"[chaperone] = {H*1e6:5.1f} uM -> native yield = {yield_native:5.3f}, aggregated fraction = {frac_agg:5.3f}")

# Free energy of ATP hydrolysis under cellular conditions (illustrative values)
R, T = 8.314e-3, 310.15          # kJ/(mol K), K
dG0 = -30.5                      # kJ/mol standard free energy of ATP hydrolysis (approximate)
ATP, ADP, Pi = 3e-3, 0.3e-3, 5e-3
dG = dG0 + R * T * np.log((ADP * Pi) / ATP / 1.0)
print(f"Approximate dG of ATP hydrolysis in vivo: {dG:.1f} kJ/mol")

# Hsp70 SBD affinity switch: nucleotide state modulates substrate Kd
Kd_ATP, Kd_ADP = 5e-6, 5e-8      # illustrative: low vs high affinity
print(f"Affinity ratio (ATP/ADP Kd): {Kd_ATP / Kd_ADP:.0f}x weaker binding in ATP state")
```

**Output**

The exact numbers depend on the integrator and the chosen illustrative parameters. Running the script yields output of the following form:

```plaintext
[chaperone] =   0.0 uM -> native yield = <value>, aggregated fraction = <value>
[chaperone] =   1.0 uM -> native yield = <value>, aggregated fraction = <value>
[chaperone] =   5.0 uM -> native yield = <value>, aggregated fraction = <value>
[chaperone] =  20.0 uM -> native yield = <value>, aggregated fraction = <value>
Approximate dG of ATP hydrolysis in vivo: about -50 kJ/mol
Affinity ratio (ATP/ADP Kd): 100x weaker binding in ATP state
```

In this model the native yield rises and the aggregated fraction falls as the chaperone concentration increases, because binding transiently removes aggregation-prone free client (a second-order loss channel) while the first-order folding channels remain available. The ATP hydrolysis free energy depends on the standard-state value and cellular concentrations used, and the stated figure is approximate. The model omits ATP-dependent cycling, cochaperones, and chaperone-induced unfolding.

### Common Pitfalls and Misconceptions

- **Thinking chaperones provide folding instructions:** Chaperones do not specify the native fold. The information is in the sequence, and chaperones prevent off-pathway reactions or increase the number of folding attempts.
- **Assuming all chaperones use ATP:** Holdases such as sHsps, trigger factor, Spy, and Skp are ATP-independent.
- **Equating "heat shock protein" with "chaperone":** Not all Hsps are chaperones in a strict functional sense, and not all chaperones are heat inducible.
- **Assuming chaperonins are required for all proteins:** Only a subset of proteins depends strictly on chaperonins, and most proteins fold with ribosome-associated chaperones or with no assistance beyond them.
- **Treating the GroEL cavity as purely passive:** Both passive and active models have experimental support, and the contribution of each varies with the substrate.
- **Assuming Hsp90 is a general folding chaperone:** Hsp90 acts mostly on late-stage, conformationally dynamic regulatory clients rather than on most nascent chains.
- **Overlooking cochaperones:** Specificity and regulation arise largely from J-domain proteins, NEFs, and TPR cochaperones, which tune the ATPase cycle and client selection.
- **Assuming Hsp70 binding always equals refolding:** Hsp70 can hand the client to CHIP and the proteasome, so the outcome is a triage decision.
- **Thinking that chaperone overexpression is always beneficial:** Excess chaperone can inhibit folding, as in the case of Hsp104 curing a prion or Hsp70 holding a client too long, and effects depend on the stoichiometry and cochaperone balance.
- **Equating chaperone inhibitors with clean anticancer therapy:** Hsp90 inhibitors induce the heat shock response and affect many clients, and clinical efficacy has been limited.
- **Confusing chemical, pharmacological, and molecular chaperones:** They differ in mechanism, specificity, and cellular role.
- **Assuming every chaperone effect in vitro applies in vivo:** The crowded cell, cochaperone availability, and compartmentalization strongly affect outcomes.

**Key Points**

- Molecular chaperones assist folding, assembly, translocation, and quality control of other proteins without conveying structural information and without being part of the final structure.
- They recognize exposed hydrophobic patches and extended backbones, and they work by holding, shielding, or actively unfolding clients, with ATP-dependent systems providing repeated folding attempts.
- Ribosome-associated chaperones (trigger factor, NAC, RAC) act first, Hsp70/Hsp40/NEF systems handle general folding and triage, chaperonins (GroEL/GroES, TRiC/CCT) fold clients in an enclosed cavity, and Hsp90 matures regulatory clients.
- The Hsp70 cycle depends on allosteric coupling between the nucleotide-binding and substrate-binding domains. ATP binding gives low affinity and fast exchange, and ADP gives high affinity, with J-domain proteins stimulating hydrolysis and NEFs accelerating ADP release.
- sHsps are ATP-independent holdases, and Hsp104/ClpB and the Hsp70–Hsp40–Hsp110 system are disaggregases, with AAA+ pore-loop threading underlying Hsp104/ClpB action.
- Foldases (PDI, PPIases) accelerate covalent folding steps, and compartment-specific systems in the ER, mitochondria, chloroplasts, and bacterial periplasm adapt the principles to local needs.
- Stress responses (HSF1-driven heat shock response, σ³², UPR) regulate chaperone levels by titration, and chaperones partner with E3 ligases, the proteasome, and autophagy to triage clients between refolding and degradation.
- Chaperone failure or overload is linked to neurodegeneration, cancer, cystic fibrosis, myopathies, and aging, and pharmacological and chemical chaperones and chaperone inhibitors are under study as therapies.

**Conclusion**

Molecular chaperones are the cell's solution to the tension between the marginal stability of native proteins and the crowded, stressful environment in which folding takes place. By recognizing the generic features of non-native polypeptides, they suppress aggregation, provide time and protected conditions for folding, unfold kinetic traps, disaggregate damaged assemblies, and decide whether a client should be refolded, degraded, or delivered to another compartment. Their activities are integrated into a coordinated network that is tuned by cochaperones, regulated by stress-responsive transcriptional programs, and connected to the proteasome and autophagy pathways. The same network's decline with age or overload under pathological conditions contributes to a broad range of diseases, which makes chaperones both biomarkers of proteostasis status and promising therapeutic targets. An understanding of their mechanisms, from the allosteric Hsp70 cycle to chaperonin encapsulation and Hsp104 threading, provides the conceptual basis for protein biochemistry, cell biology, medicine, and biotechnology.

**Related Topics**

- Protein folding principles and energy landscapes
- Protein misfolding, aggregation, and amyloid
- Proteostasis network and the unfolded protein response
- Ubiquitin–proteasome system and ERAD
- Autophagy and chaperone-mediated autophagy
- Heat shock response and HSF1 regulation
- Hsp90 inhibitors and cancer therapeutics
- Prions and prion-like propagation
- Protein translocation across membranes (Sec, TOM/TIM)
- Co-translational folding and the ribosome exit tunnel
- Pharmacological and chemical chaperones
- Cryo-EM of chaperone–client complexes