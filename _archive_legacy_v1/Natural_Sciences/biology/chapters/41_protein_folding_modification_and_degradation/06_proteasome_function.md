## Proteasome Function


### Overview

The proteasome is a large, multi-subunit proteolytic machine responsible for the regulated, ATP-dependent degradation of ubiquitin-tagged proteins in the cytosol and nucleus of eukaryotic cells. As the principal effector of the ubiquitin-proteasome system (UPS), it enables precise control over protein half-life, allowing cells to eliminate misfolded proteins, terminate signaling events, and drive irreversible progression through processes such as the cell cycle — all through selective, targeted destruction rather than indiscriminate proteolysis.

### Overall Architecture: The 26S Proteasome

**Key Points**

- The complete, degradation-competent **26S proteasome** is composed of two major sub-complexes: the **20S core particle (CP)**, which houses the proteolytic active sites, and one or two **19S regulatory particles (RP)**, which recognize, unfold, and translocate substrates into the core
- The 20S core alone has minimal access to folded substrates under normal conditions; the 19S regulatory particle is required for ubiquitin recognition, substrate unfolding, and gated substrate entry

```mermaid
flowchart TD
    A[26S Proteasome] --> B[19S Regulatory Particle]
    A --> C[20S Core Particle]
    B --> D[Lid subcomplex:<br/>deubiquitination]
    B --> E[Base subcomplex:<br/>AAA-ATPase ring,<br/>ubiquitin receptors]
    C --> F[Outer alpha rings:<br/>gate, alpha subunits]
    C --> G[Inner beta rings:<br/>catalytic beta subunits]
    G --> H[Chymotrypsin-like activity]
    G --> I[Trypsin-like activity]
    G --> J[Caspase-like activity]
```

### The 20S Core Particle

A barrel-shaped structure composed of four stacked heptameric rings in an **α-β-β-α** arrangement:

- **Outer α-rings**: Seven α-type subunits forming a narrow gate that, in the resting state, restricts substrate entry into the internal proteolytic chamber
- **Inner β-rings**: Seven β-type subunits, three of which (β1, β2, β5) carry the catalytically active N-terminal threonine residues responsible for peptide bond hydrolysis

#### Three Distinct Catalytic Activities

| Subunit | Activity | Cleaves After |
| --- | --- | --- |
| β1 | Caspase-like (post-acidic) | Acidic residues |
| β2 | Trypsin-like (post-basic) | Basic residues |
| β5 | Chymotrypsin-like (post-hydrophobic) | Hydrophobic residues |

Each active site uses an N-terminal threonine as the catalytic nucleophile, making the proteasome a member of the **threonine protease** class — mechanistically distinct from the more common serine, cysteine, and metalloprotease catalytic strategies found elsewhere in biology.

### The Immunoproteasome: A Specialized Variant

In response to interferon-γ signaling, particularly in immune cells, the standard catalytic β subunits can be replaced by alternative, interferon-inducible counterparts (β1i, β2i, β5i), forming the **immunoproteasome**.

- Alters cleavage specificity to favor generation of peptides with C-terminal hydrophobic or basic residues, which are preferentially loaded onto **MHC class I molecules** for antigen presentation to CD8+ T cells
- Represents a specialized adaptation of the same core proteolytic architecture toward a distinct physiological purpose (immune surveillance) rather than general proteostasis

### The 19S Regulatory Particle: Base and Lid

The 19S RP caps one or both ends of the 20S core and performs all of the substrate-recognition, deubiquitination, unfolding, and translocation steps required before proteolysis can occur.

#### Base Subcomplex

- Contains a heterohexameric ring of **AAA+ ATPases (Rpt1-6)**, which uses ATP hydrolysis to mechanically unfold substrate proteins and translocate the unfolded polypeptide into the 20S core
- Contains intrinsic **ubiquitin receptor subunits** (notably Rpn10 and Rpn13) that directly recognize polyubiquitin chains on substrates

#### Lid Subcomplex

- Contains **Rpn11**, a metalloprotease-family deubiquitinating enzyme that removes the ubiquitin chain from the substrate co-translocationally, immediately before or during unfolding — recycling free ubiquitin back to the cellular pool rather than allowing it to be degraded along with the substrate

```mermaid
flowchart LR
    A[K48-polyubiquitinated<br/>substrate] --> B[Ubiquitin receptors<br/>Rpn10/Rpn13 in base<br/>recognize chain]
    B --> C[Rpn11 deubiquitinates<br/>substrate]
    C --> D[AAA-ATPase ring<br/>unfolds substrate<br/>using ATP hydrolysis]
    D --> E[Unfolded polypeptide<br/>translocated through<br/>opened alpha gate]
    E --> F[Processive degradation<br/>by beta subunit<br/>active sites]
    F --> G[Short peptides released]
```

### Substrate Recognition: The K48-Ubiquitin Signal

While multiple ubiquitin chain topologies exist (see prior chapter content on ubiquitination), the canonical degradation signal recognized by the proteasome is a **K48-linked polyubiquitin chain**, generally requiring a minimum chain length (often cited as at least four ubiquitin moieties) for efficient recognition and processive degradation.

- Shuttle factors (e.g., Rad23, Dsk2 in yeast; their mammalian homologs) can also deliver ubiquitinated substrates to the proteasome via ubiquitin-associated (UBA) and ubiquitin-like (UBL) domains, providing an additional route of substrate delivery beyond direct recognition by intrinsic proteasomal ubiquitin receptors

### Gate Opening and Substrate Translocation

The narrow α-ring gate of the resting 20S core is normally closed, restricting unregulated access of cellular proteins to the internal proteolytic chamber:

- Docking of the 19S regulatory particle's AAA-ATPase ring onto the α-ring, coupled with ATP binding/hydrolysis, induces a conformational change that **opens the gate**, allowing passage of the unfolded substrate polypeptide
- This gated architecture is a central safety feature, preventing indiscriminate degradation of folded, functional cellular proteins that have not been specifically ubiquitin-tagged for destruction

### Processive Degradation and Peptide Products

Once translocated into the 20S core, the unfolded substrate is degraded processively (without release of partially degraded intermediates) into short peptides, typically ranging from about 3 to 15 amino acids in length, by the combined action of the three distinct catalytic activities acting at multiple internal sites along the polypeptide.

- These peptide products are further degraded to free amino acids by cytosolic peptidases for most substrates, recycling amino acids for new protein synthesis
- In the immunoproteasome context specifically, a subset of generated peptides is instead trafficked to the ER for loading onto MHC class I molecules rather than being fully degraded to free amino acids

### ATP Dependence of Proteasomal Degradation

Unlike simple hydrolytic proteolysis, proteasomal degradation is an energy-intensive process, with ATP consumed at the unfolding/translocation step (by the 19S AAA-ATPase ring) rather than at the proteolytic chemistry itself (which, like other protease reactions, does not directly require ATP for the peptide bond hydrolysis step).

**[Inference]** The ATP dependence of proteasomal degradation is generally understood as reflecting the mechanical work required to unfold stably structured substrate proteins and thread them through the narrow translocation channel, rather than an intrinsic requirement of the proteolytic chemistry itself, though the precise energetic accounting (ATP molecules consumed per substrate degraded) can vary depending on substrate stability and size.

### Proteasome Assembly and Regulation

- Proteasome subunit expression is itself regulated by transcription factors (notably **Nrf1/NFE2L1** in mammals), which sense proteasome insufficiency and upregulate proteasome gene expression in a feedback loop — a phenomenon termed the "bounce-back response," particularly well characterized following proteasome inhibitor treatment
- Assembly of both the 20S core and 19S regulatory particle requires dedicated assembly chaperones, distinct from the mature complex's own subunits, which are typically released or degraded once assembly is complete

### 20S-Only and Alternative Regulatory Particles

Beyond the canonical 19S-capped 26S proteasome, alternative configurations exist:

- **20S proteasome alone** (uncapped): Can degrade certain intrinsically disordered or oxidatively damaged proteins directly, without requiring ubiquitination or ATP-dependent unfolding, since such substrates may not require active unfolding to access the gate
- **PA28/11S regulatory particle**: An alternative activator that can cap the 20S core, particularly implicated in generating peptides for antigen presentation rather than complete degradation to free amino acids
- **PA200**: A regulatory particle implicated in nuclear and DNA damage-associated proteasome functions

**[Unverified]** The relative physiological contribution of ubiquitin-independent, 20S-only degradation pathways compared to the canonical 26S ubiquitin-dependent pathway across different cell types and stress conditions continues to be an area of active investigation, and reported estimates of the fraction of cellular proteolysis attributable to each pathway vary across studies.

### Proteasome Inhibitors as Therapeutics

Because rapidly dividing and secretory cells (notably malignant plasma cells in multiple myeloma) are particularly dependent on high proteasomal capacity to manage protein synthesis and turnover demands, proteasome inhibition has become a clinically validated anticancer strategy.

| Inhibitor | Mechanism |
| --- | --- |
| Bortezomib | Reversible inhibitor of the β5 (chymotrypsin-like) catalytic subunit |
| Carfilzomib | Irreversible, more selective β5 subunit inhibitor |
| Ixazomib | Orally bioavailable, reversible β5 subunit inhibitor |

These agents are used clinically, most notably in multiple myeloma, where disruption of proteasomal capacity is proposed to trigger unresolvable proteotoxic stress and apoptosis, particularly in malignant plasma cells with high baseline protein synthesis and secretory demand.

### Related Topics

- Ubiquitination and SUMOylation: E1-E2-E3 cascade and chain topology
- Ribosome quality control (RQC) and its convergence on proteasomal degradation
- Molecular chaperones and their role in directing substrates toward degradation versus refolding
- Heat shock response and proteasome capacity under proteotoxic stress
- Antigen presentation and MHC class I pathway
- Autophagy as a complementary, organelle/aggregate-scale degradation pathway
- Proteasome inhibitor pharmacology and multiple myeloma treatment