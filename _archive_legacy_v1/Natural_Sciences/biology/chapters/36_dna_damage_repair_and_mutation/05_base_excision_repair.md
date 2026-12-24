## Base Excision Repair

### Overview

Base excision repair (BER) is the primary pathway for correcting small, non-helix-distorting base lesions in DNA, including those arising from oxidation, deamination, alkylation, and spontaneous base loss. BER operates through a coordinated, multi-step enzymatic process that recognizes a damaged base, excises it, and restores the correct nucleotide using the undamaged complementary strand as a template.

### When BER Is Used

**Key Points**

- BER primarily targets lesions that affect a single base without significantly distorting the overall DNA helix, distinguishing it from nucleotide excision repair (NER), which handles bulky, helix-distorting lesions.
- Common substrates for BER include:
  - Deaminated bases (e.g., uracil from cytosine deamination, hypoxanthine from adenine deamination).
  - Oxidized bases (e.g., 8-oxoguanine from reactive oxygen species).
  - Alkylated bases (e.g., 3-methyladenine).
  - Abasic (apurinic/apyrimidinic, AP) sites resulting from spontaneous or enzymatic base loss.
  - Single-strand breaks with damaged termini.

### General BER Pathway

**Function**

BER proceeds through a conserved sequence of steps: damage recognition and base excision, backbone incision, gap processing, and ligation.

**Key Points**

- **Step 1 — Base recognition and excision**: a DNA glycosylase recognizes the specific type of damaged base and cleaves the N-glycosidic bond linking the base to the deoxyribose sugar, releasing the damaged base and generating an abasic (AP) site.
- **Step 2 — AP site incision**: AP endonuclease (APE1 in humans) cleaves the phosphodiester backbone immediately 5' to the AP site, generating a nick with a free 3'-OH and a 5'-deoxyribose phosphate (5'-dRP) group.
- **Step 3 — Gap processing and synthesis**: DNA polymerase (Pol β in mammals) removes the 5'-dRP group (via its lyase activity) and fills the resulting single-nucleotide gap using the intact complementary strand as template.
- **Step 4 — Ligation**: DNA ligase (Ligase III in complex with XRCC1 in the short-patch pathway) seals the remaining nick, restoring an intact phosphodiester backbone.

### DNA Glycosylases: Damage Specificity

**Key Points**

- Glycosylases are broadly divided into **monofunctional** and **bifunctional** types:
  - **Monofunctional glycosylases** (e.g., uracil-DNA glycosylase, UDG) only cleave the N-glycosidic bond, leaving an AP site for AP endonuclease to process.
  - **Bifunctional glycosylases** (e.g., OGG1, which removes 8-oxoguanine) possess both glycosylase activity and an associated AP lyase activity, allowing them to also cleave the DNA backbone at the AP site directly, sometimes generating termini that require additional end-processing before gap filling.
- Each glycosylase is specific for a particular type of damaged base or a related group of lesions; multiple distinct glycosylases exist to cover the range of common lesions (e.g., UDG for uracil, OGG1 for 8-oxoguanine, MPG/AAG for various alkylated bases).
- This specificity requires cells to express a suite of different glycosylases to comprehensively address the diversity of base damage encountered.

### Short-Patch vs. Long-Patch BER

**Key Points**

- **Short-patch BER**: the predominant sub-pathway, in which only a single nucleotide is replaced; involves Pol β for both dRP removal and single-nucleotide gap filling, followed by ligation via the Ligase III-XRCC1 complex.
- **Long-patch BER**: used when the 5'-dRP terminus is chemically modified in a way that resists Pol β's lyase activity (e.g., oxidized or reduced dRP groups); in this sub-pathway, Pol δ/ε (aided by PCNA) synthesize a longer stretch of new DNA (typically 2–10 nucleotides), displacing the downstream strand as a flap.
- The displaced flap in long-patch BER is removed by **FEN1** (the same flap endonuclease involved in Okazaki fragment processing), and the nick is sealed by DNA Ligase I rather than Ligase III.
- [Inference] The choice between short-patch and long-patch BER is influenced by the chemical nature of the 5' terminus generated and by cell-cycle-associated availability of PCNA and associated long-patch factors, though the precise decision-making mechanism involves some redundancy and context-dependence.

### BER Pathway Diagram

```mermaid
flowchart TD
    A[Damaged base detected] --> B[DNA glycosylase excises base]
    B --> C[AP site generated]
    C --> D[APE1 incises backbone 5' to AP site]
    D --> E{Terminus type}
    E -->|Simple 5'-dRP| F[Short-patch BER]
    E -->|Modified/resistant terminus| G[Long-patch BER]
    F --> F1[Pol beta removes dRP via lyase activity]
    F1 --> F2[Pol beta fills single-nucleotide gap]
    F2 --> F3[Ligase III / XRCC1 seals nick]
    G --> G1[Pol delta/epsilon with PCNA extend and displace strand]
    G1 --> G2[FEN1 cleaves displaced flap]
    G2 --> G3[DNA Ligase I seals nick]
```

### Coordinating Proteins

**Key Points**

- **XRCC1** acts as a scaffold protein in short-patch BER, coordinating interactions between glycosylases, APE1, Pol β, and Ligase III, without itself possessing catalytic activity.
- **PARP1 (Poly-ADP-ribose polymerase 1)** is often recruited early to sites of base excision/AP sites and single-strand breaks, contributing to signaling and recruitment of downstream BER factors; PARP inhibitors are of significant clinical interest, particularly in cancers with defects in related DNA repair pathways (e.g., BRCA-mutant tumors), exploiting synthetic lethality.
- **PCNA** serves an analogous coordinating role in long-patch BER, tethering polymerase and FEN1 activities, similar to its role in replication.

### Example

Consider a cytosine base that has spontaneously deaminated to uracil within a genomic DNA sequence:

1. Uracil-DNA glycosylase (UDG) recognizes the uracil (an inappropriate base for DNA) and cleaves the N-glycosidic bond, excising it and generating an AP site.
2. APE1 incises the phosphate backbone immediately 5' to this AP site, producing a nick with a 3'-OH and a 5'-dRP terminus.
3. Because the 5'-dRP terminus is unmodified and simple, short-patch BER proceeds: Pol β removes the dRP group and inserts the correct nucleotide (cytosine) opposite the guanine on the complementary strand, using base-pairing to ensure fidelity.
4. Ligase III, in complex with XRCC1, seals the remaining nick, restoring the original C-G base pair and completing repair.

### Clinical and Research Relevance

**Key Points**

- Defects in BER components are associated with increased mutagenesis and, in some cases, hereditary conditions; for example, biallelic mutations in the MUTYH glycosylase gene (which normally corrects mispairing associated with 8-oxoguanine) are linked to a hereditary colorectal cancer predisposition syndrome (MUTYH-associated polyposis).
- BER is essential for counteracting the continuous baseline levels of spontaneous and oxidative DNA damage, making it one of the most frequently utilized repair pathways in normal, unstressed cells.
- Because PARP1 plays a role in signaling BER intermediates, PARP inhibitors can indirectly affect BER efficiency, contributing to their therapeutic mechanism in certain cancer contexts alongside their well-established role in homologous recombination-deficient tumors.

### Conclusion

Base excision repair provides a highly specific, multi-step mechanism for correcting small base lesions arising from oxidation, deamination, alkylation, and spontaneous base loss. Through the coordinated action of damage-specific glycosylases, AP endonuclease, DNA polymerase, and DNA ligase — operating via either short-patch or long-patch sub-pathways — BER maintains genome integrity against the continuous background of spontaneous and metabolically induced DNA damage.

**Related Topics**

- Spontaneous Mutation (Deamination, Depurination, Oxidative Damage)
- Nucleotide Excision Repair and Bulky Lesion Correction
- PARP1 and PARP Inhibitors in Cancer Therapy
- XRCC1 Scaffold Function in DNA Repair
- MUTYH-Associated Polyposis and Hereditary Cancer Syndromes
- Mismatch Repair Pathway