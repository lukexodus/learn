## Base Excision Repair


### Overview

**Base excision repair (BER)** is the principal pathway for removing small, non-helix-distorting base lesions from DNA. It handles damage from oxidation, deamination, alkylation and spontaneous hydrolysis, and it repairs most single-strand breaks (SSBs) with chemically blocked termini. BER operates throughout the cell cycle and in both nuclear and mitochondrial DNA.

Refresher on the relevant lesions: DNA bases are chemically reactive. Hydrolysis of the N-glycosidic bond leaves an **apurinic/apyrimidinic (AP) site**, cytosine deamination yields **uracil**, and reactive oxygen species convert guanine to **8-oxoguanine (8-oxoG)**. Such lesions change base-pairing or block polymerases but cause little distortion of the double helix, so they are poorly recognized by nucleotide excision repair and are handled by BER instead.

The defining feature of BER is that a **DNA glycosylase** recognizes the damaged base and cleaves the N-glycosidic bond, releasing the free base. The remaining AP site is then processed by a common set of downstream enzymes that cut, clean, fill and seal the strand.

**Key Points**

- BER is a multistep, lesion-initiated pathway: base removal, AP site incision, end processing, gap filling, and ligation.
- **Monofunctional glycosylases** only excise the base. **Bifunctional glycosylases** also cleave the backbone through an associated AP lyase activity.
- **Short-patch BER** replaces one nucleotide. **Long-patch BER** replaces about 2 to 10 nucleotides and uses PCNA and FEN1.
- AP sites and strand-break intermediates are more cytotoxic and mutagenic than many initial lesions, so the pathway coordinates handoffs between enzymes using scaffold proteins (XRCC1) and PARP1.
- Defects in BER genes are linked to cancer predisposition (*MUTYH*-associated polyposis), neurodegeneration, and altered sensitivity to alkylating agents and PARP inhibitors.

### Pathway Overview

```mermaid
flowchart TD
    A["Damaged base: uracil, 8-oxoG, 3-meA, hypoxanthine, etc."] --> B["DNA glycosylase recognizes and excises the base"]
    B --> C["AP site"]
    C --> D{"Glycosylase type"}
    D -- "Monofunctional" --> E["APE1 cleaves 5' to the AP site: 3'-OH and 5'-dRP"]
    D -- "Bifunctional" --> F["AP lyase activity: 3' blocked end, APE1 or PNKP cleans end"]
    E --> G{"Repair mode"}
    F --> G
    G -- "Short-patch" --> H["Pol beta inserts 1 nt and removes 5'-dRP via lyase"]
    G -- "Long-patch" --> I["Pol delta/epsilon with PCNA add 2-10 nt; FEN1 cuts flap"]
    H --> J["XRCC1-LIG3 seals the nick"]
    I --> K["LIG1 seals the nick"]
```

### Step 1: Lesion Recognition and Base Excision by DNA Glycosylases

Glycosylases scan DNA and, by **base flipping**, rotate the suspect base out of the helix into a recognition pocket in the enzyme's active site. This lets the enzyme test the base's chemistry without reading it from inside the helix. Specificity arises from pocket shape and hydrogen-bonding features, and from interrogation of the opposite base in some enzymes.

#### Monofunctional Glycosylases

These enzymes use an activated water molecule to attack C1′ of the deoxyribose, cleaving the N-glycosidic bond. The product is a free base and an AP site with an intact backbone.

| Glycosylase | Major substrates | Notes |
| --- | --- | --- |
| **UNG** (uracil-DNA glycosylase) | Uracil in U:G and U:A pairs | Nuclear (UNG2) and mitochondrial (UNG1) isoforms; major enzyme for uracil from deamination and dUTP incorporation |
| **SMUG1** | Uracil (single- and double-stranded), 5-hydroxymethyluracil | Backup to UNG |
| **TDG** (thymine-DNA glycosylase) | T and U opposite G, 5-formylcytosine, 5-carboxylcytosine | Also functions in active DNA demethylation |
| **MBD4** | T and U opposite G at CpG sites | Methyl-CpG binding domain targets it to CpG |
| **MUTYH** (MutY homolog) | Adenine (or 2-hydroxyadenine) opposite 8-oxoG | Acts on the **undamaged-base side** of the mispair, preventing G→T transversions |
| **MPG/AAG** (alkyladenine glycosylase) | 3-methyladenine, 7-methylguanine, hypoxanthine, ethenoadenine | Broad specificity for alkylated and deaminated purines |

#### Bifunctional Glycosylases

These enzymes use an amine nucleophile (a lysine or the N-terminal residue) that forms a covalent Schiff-base intermediate with C1′. This allows a second chemistry: **β-elimination** (cleavage of the 3′ phosphodiester bond, giving a 3′-α,β-unsaturated aldehyde, 3′-PUA) or **β,δ-elimination** (giving a 3′-phosphate).

| Glycosylase | Major substrates | Lyase product |
| --- | --- | --- |
| **OGG1** | 8-oxoG opposite C, FapyG | β-elimination (3′-PUA); weak lyase activity |
| **NTHL1** (endonuclease III homolog) | Oxidized pyrimidines (thymine glycol, 5-hydroxycytosine) | β-elimination |
| **NEIL1, NEIL2, NEIL3** | Oxidized pyrimidines, FapyA/FapyG, hydantoins; NEIL1/2 (β,δ-elimination), NEIL3 (mainly glycosylase, some roles at replication forks) | β,δ-elimination: 3′-phosphate |

Because the 3′ end produced by β-elimination is blocked, it must be cleaned by APE1 (3′-phosphodiesterase activity) before polymerization. The 3′-phosphate produced by NEIL enzymes is removed by **PNKP** (polynucleotide kinase/phosphatase).

#### Substrate Specificity and Coupling to Context

- Several enzymes act on mispairs and prefer one strand. For example, OGG1 excises 8-oxoG only when paired with C, and MUTYH removes A opposite 8-oxoG, so the pair of enzymes together prevents mutation. If 8-oxoG is paired with A, repair of the adenine (not the 8-oxoG) restores the 8-oxoG:C pair, which OGG1 can then remove.
- Glycosylases are not all equally abundant. Rates of excision differ widely among lesions, and chromatin and nucleosome positioning affect access, so repair efficiency varies across the genome [rates and magnitudes depend on lesion, sequence and cell type].

### Step 2: AP Site Processing

The AP site is a common intermediate for all glycosylases. It exists mainly as a cyclic hemiacetal and in equilibrium with a small fraction of the ring-opened aldehyde. It is unstable and blocks replicative polymerases, so it is processed quickly.

**APE1** (apurinic/apyrimidinic endonuclease 1, also called APEX1 or Ref-1) is the major AP endonuclease in humans, accounting for most cellular AP endonuclease activity. It hydrolyzes the phosphodiester bond **5′ to the AP site** (Mg²⁺-dependent), generating:

- a **3′-hydroxyl** group, which is the primer for DNA polymerase, and
- a **5′-deoxyribose phosphate (5′-dRP)** terminus that must be removed.

APE1 has additional activities: 3′→5′ exonuclease, 3′-phosphodiesterase (removing 3′-PUA and 3′-phosphoglycolate blocking groups), and a redox function (Ref-1) that regulates transcription factors. The redox activity is separable from its repair function.

In some cases, **AP lyases** (including the lyase activity of Pol β and bifunctional glycosylases) cleave the AP site on the 3′ side. APE2 is a related nuclease with weak AP endonuclease activity and a role in ATR/Chk1 signaling and 3′→5′ exonuclease processing [roles are less well defined than APE1].

### Step 3: End Processing

After incision, the termini must be converted into a **3′-OH and 5′-phosphate** to allow polymerization and ligation. The enzyme needed depends on how the break was generated.

| Terminus | Source | Processing enzyme |
| --- | --- | --- |
| 5′-dRP | APE1 incision | Pol β dRP lyase (β-elimination) in short-patch BER; FEN1 in long-patch BER |
| 3′-PUA | β-elimination by OGG1, NTHL1 | APE1 (3′-phosphodiesterase) |
| 3′-phosphate | β,δ-elimination by NEIL1/2 | PNKP (phosphatase) |
| 5′-OH | Some SSBs | PNKP (kinase) |
| 3′-phosphoglycolate | Oxidative or radiation-induced SSBs | APE1 or TDP1 |
| 5′-AMP (abortive ligation) | Failed ligation | Aprataxin (APTX) |
| Trapped topoisomerase I | Top1 cleavage complex | TDP1 |

### Step 4: Gap Filling and the Short-Patch / Long-Patch Choice

#### Short-Patch BER (Single-Nucleotide)

1. **DNA polymerase β (Pol β)** inserts a single nucleotide at the 3′-OH. Pol β has two enzymatic activities: a polymerase domain (the 31 kDa C-terminal domain) and an 8 kDa N-terminal domain with **5′-dRP lyase** activity that removes the sugar-phosphate remnant by β-elimination.
2. The resulting nick is sealed by the **XRCC1–DNA ligase III (LIG3)** complex.

Short-patch BER is considered the predominant route for repair of most lesions processed by monofunctional glycosylases, accounting for the majority of events in mammalian cells [an approximate statement; exact proportions vary with lesion and cell type].

#### Long-Patch BER (2 to Approximately 10 Nucleotides)

Long-patch BER is preferred when the 5′-dRP end is modified or resistant to the Pol β lyase (for example, a reduced or oxidized AP site such as 2-deoxyribonolactone, or when ATP levels or Pol β are limiting).

1. **Pol δ or Pol ε**, together with **PCNA** and **RFC**, or Pol β performs **strand displacement synthesis**, creating a 5′ flap.
2. **FEN1** (flap endonuclease 1) removes the flap. PCNA stimulates FEN1.
3. **DNA ligase I (LIG1)** seals the nick.

A choice between the two sub-pathways is influenced by the lesion, the glycosylase, the availability of ATP and enzymes, and the cell cycle, and it is not fully predictable.

| Feature | Short-patch BER | Long-patch BER |
| --- | --- | --- |
| Nucleotides replaced | 1 | About 2–10 |
| Polymerase | Pol β | Pol δ/ε (with PCNA), sometimes Pol β |
| End-cleaning | Pol β dRP lyase | FEN1 flap cleavage |
| Ligase | XRCC1–LIG3 | LIG1 |
| Major scaffold | XRCC1 | PCNA |
| Associated cycle state | All phases; dominant in non-dividing cells | More prominent in proliferating cells |

### Scaffold and Regulatory Proteins

#### XRCC1

XRCC1 has no enzymatic activity of its own. It is a **scaffold** that binds PARP1, Pol β, LIG3, PNKP, APTX and APE1 through discrete domains (an N-terminal Pol β-binding domain, a central BRCT I domain that binds PARP1, and a C-terminal BRCT II domain that binds LIG3). It stabilizes LIG3, so XRCC1 loss reduces LIG3 levels.

#### PARP1 and PARylation

**PARP1** binds SSBs and nicks with its zinc-finger domains. Activation causes it to use NAD⁺ to build **poly(ADP-ribose) (PAR)** chains on itself and other proteins (**PARylation**). PAR chains:

- recruit XRCC1 and other repair proteins (including those with PAR-binding domains),
- promote local chromatin relaxation, and
- are removed by PARG, which allows PARP1 to release the DNA.

PARP1 activation consumes NAD⁺, and extreme activation can deplete cellular energy stores, contributing to cell death after heavy damage. PARP2 plays a lesser, overlapping role.

**PARP inhibitors** (such as olaparib, niraparib, rucaparib, talazoparib) block catalytic activity, and many also **trap** PARP1 on DNA. The persistent complexes interfere with replication and produce double-strand breaks that require homologous recombination. Cells deficient in *BRCA1* or *BRCA2* are hypersensitive, an example of **synthetic lethality**. The relative importance of catalytic inhibition versus trapping for cell killing is still discussed.

#### Other Coordinating Factors

- **PCNA** interacts with several glycosylases (for example UNG2, MPG, MUTYH, NEIL1), APE1, FEN1, LIG1 and polymerases, coupling BER to replication.
- **HMGB1** and chromatin remodelers aid access to lesions in nucleosomes.
- **Histone modification and chaperones** help restore chromatin after repair.

### Specialized and Related Pathways

#### Uracil Repair

Uracil in DNA arises from cytosine deamination (U:G mispair, premutagenic) and from dUTP misincorporation (U:A pair, usually not mutagenic but potentially toxic). The U:G mispair is repaired by UNG, SMUG1, TDG and MBD4. dUTPase keeps the dUTP pool low. Uracil is also **generated intentionally** during somatic hypermutation and class-switch recombination by **AID** (activation-induced cytidine deaminase), where UNG-initiated BER and mismatch repair are co-opted to diversify antibody genes.

#### Oxidative Lesion Repair

8-oxoG is the best-studied oxidative lesion. The **"GO system"** (named from *E. coli* *fpg*/MutM, *mutY* and *mutT*) prevents 8-oxoG-driven mutation at three levels: removal of 8-oxoG from DNA (OGG1; MutM in bacteria), removal of A mispaired opposite it (MUTYH; MutY in bacteria), and sanitizing the nucleotide pool (**MTH1/NUDT1** hydrolyzes 8-oxo-dGTP in humans; MutT in bacteria).

#### Active DNA Demethylation

DNA methylation (5-methylcytosine, 5mC) is oxidized by **TET enzymes** to 5-hydroxymethylcytosine, 5-formylcytosine and 5-carboxylcytosine. TDG excises 5fC and 5caC, and BER then restores an unmodified cytosine. This is a case where BER carries out a regulatory function.

#### Mitochondrial BER

Mitochondria contain BER enzymes encoded by nuclear genes that are targeted to the organelle through isoforms or mitochondrial targeting signals (such as UNG1, OGG1 isoform 1a, MUTYH variants and POLG for gap filling). Mitochondrial DNA is exposed to reactive oxygen species from respiration. Repair there relies mostly on BER, and heavily damaged mitochondrial genomes can also be degraded.

### Quantitative Aspects

Because BER is a sequential pathway, intermediates can accumulate if one step is slower than the preceding one. In a linear pathway of $n$ sequential first-order steps with rate constants $k_1, \ldots, k_n$, the mean time to complete repair of a lesion is:

$$\tau = \sum_{i=1}^{n} \frac{1}{k_i}$$

The slowest steps dominate the total time. This model helps explain why coordination matters: when the rate of AP site formation by a glycosylase exceeds the capacity of downstream steps, toxic intermediates accumulate. This **imbalance** between glycosylase and APE1 or Pol β activity has been proposed to contribute to genomic instability [Speculation as a general principle; the effect depends on the specific lesion and cell].

**Example**

The following script computes the mean repair time for a short-patch pathway with illustrative (not measured) rate constants, and shows how a slow step dominates.

```python
# Illustrative first-order rate constants (per minute); not experimental values
steps = {
    "Glycosylase excision": 0.50,
    "APE1 incision":        5.00,
    "Pol beta gap fill":    2.00,
    "Ligation (XRCC1-LIG3)": 1.00,
}

total = sum(1 / k for k in steps.values())
print(f"Mean total repair time: {total:.2f} min\n")
for name, k in steps.items():
    t = 1 / k
    print(f"{name:<25} 1/k = {t:5.2f} min  ({t / total:5.1%} of total)")

# Slow down ligation 10-fold
steps["Ligation (XRCC1-LIG3)"] = 0.10
total2 = sum(1 / k for k in steps.values())
print(f"\nWith 10-fold slower ligation: {total2:.2f} min")
```

**Output**

```text
Mean total repair time: 3.90 min

Glycosylase excision      1/k =  2.00 min  ( 51.3% of total)
APE1 incision             1/k =  0.20 min  (  5.1% of total)
Pol beta gap fill         1/k =  0.50 min  (  12.8% of total)
Ligation (XRCC1-LIG3)     1/k =  1.00 min  ( 25.6% of total)

With 10-fold slower ligation: 12.90 min
```

Real BER kinetics are more complex, because the enzymes act in handoffs, some steps are reversible or concentration dependent, and lesion processing differs by chromatin context.

### Comparison with Other Repair Pathways

| Feature | Base excision repair | Nucleotide excision repair | Mismatch repair |
| --- | --- | --- | --- |
| Typical lesions | Oxidized, deaminated, alkylated bases; AP sites; SSBs | Bulky, helix-distorting adducts (UV photoproducts, BPDE adducts) | Replication errors (mismatches, small loops) |
| Damage sensor | DNA glycosylase | XPC-RAD23B / UV-DDB, or stalled RNA polymerase (TC-NER) | MutS homologs |
| Excision unit | Single base (then nucleotide(s)) | Oligonucleotide of about 24 to 32 nt | Tract of hundreds of nt |
| Key polymerase | Pol β (short-patch); Pol δ/ε (long-patch) | Pol δ/ε/κ | Pol δ |

### Disease Associations and Clinical Relevance

| Condition or setting | Gene(s) | Relevance |
| --- | --- | --- |
| ***MUTYH*-associated polyposis (MAP)** | *MUTYH* (biallelic germline variants) | Autosomal recessive; adenomatous polyposis and colorectal cancer; somatic G:C→T:A transversions in genes such as *APC* and *KRAS* |
| ***NTHL1*-associated polyposis** | *NTHL1* | Autosomal recessive; colorectal polyposis and increased risk of other cancers |
| ***OGG1*** | *OGG1* | Polymorphisms (for example Ser326Cys) examined in cancer association studies, with inconsistent findings |
| **Neurodegeneration** | *XRCC1*, *APTX*, *PNKP*, *TDP1* | SSB repair defects cause cerebellar ataxia syndromes (for example ataxia with oculomotor apraxia type 1, AOA1, and AOA4; spinocerebellar ataxia with axonal neuropathy 1, SCAN1) |
| **Hyper-IgM syndrome** | *UNG* | Class-switch recombination defect |
| **BRCA-deficient cancers** | PARP1/2 (target) | PARP inhibitors exploit synthetic lethality |
| **Resistance to alkylating chemotherapy** | *MPG*, *APE1*, *Pol β*, *PARP1* | Higher BER capacity can protect tumor cells against temozolomide and methyl methanesulfonate; inhibitors are being studied for sensitization |
| **Aging** | Multiple | Reduced BER capacity and accumulation of oxidative damage correlate with aging in some tissues, though causality is debated |

Polymorphisms and expression changes in *POLB* are frequent in tumors, with many Pol β variants found in cancer genomes that show altered fidelity or activity. The contribution to carcinogenesis has been studied in model systems and is not established for all variants [Unverified].

### Experimental Methods

| Method | Application |
| --- | --- |
| **In vitro BER reconstitution** | Purified enzymes on oligonucleotide substrates containing a defined lesion (for example uracil or 8-oxoG) to measure each step |
| **Glycosylase activity assays** | Cleavage of a radiolabeled or fluorescently labeled lesion-containing oligonucleotide, detected after NaOH or heat treatment of AP sites on denaturing gels |
| **Alkaline comet assay** | SSBs and alkali-labile sites at the single-cell level |
| **Aldehyde reactive probe (ARP) assay** | Quantification of AP sites |
| **LC-MS/MS or ELISA for 8-oxo-dG** | Oxidative base damage levels |
| **Fpg- or Endo III-modified comet assay** | Oxidized purines or pyrimidines by enzyme-sensitive sites |
| **XRCC1 and PAR foci imaging, PARP activity assays** | Recruitment and signaling of SSB repair |
| **Knockout or knockdown cell lines and mice** | Function and sensitivity to damaging agents (note that *Polb* and *Xrcc1* knockouts are embryonic lethal in mice, reflecting the importance of BER) |
| **Mutational signature analysis** | Patterns such as SBS18 (associated with oxidative damage) and effects of *MUTYH* loss |

### Common Misconceptions

- **"BER only removes a single damaged base."** BER often replaces one nucleotide, but long-patch BER replaces several, and the pathway also repairs SSBs.
- **"AP sites are harmless because the base is already gone."** AP sites are non-coding, block polymerases, and are chemically unstable, so they are more hazardous than many of the lesions they arise from.
- **"APE1 and glycosylases do the same thing."** Glycosylases cleave the base-sugar bond. APE1 cleaves the backbone at an AP site. Bifunctional glycosylases combine base removal with a weak backbone cleavage, but APE1 usually performs the incision in cells.
- **"PARP inhibitors work only by stopping PARP activity."** Trapping PARP on DNA is also important for cytotoxicity.
- **"BER and NER are interchangeable."** They target different lesion classes, and the damage sensors and excision sizes are different, although some overlap exists for certain oxidative lesions.

**Conclusion**

Base excision repair protects the genome from the continuous chemical damage caused by hydrolysis, oxidation, deamination and alkylation. Substrate-specific DNA glycosylases flip out and excise the damaged base, APE1 cuts the resulting AP site, ends are cleaned by Pol β, FEN1, PNKP and related enzymes, and the gap is filled and sealed by either the short-patch route (Pol β with XRCC1–LIG3) or the long-patch route (Pol δ/ε, PCNA, FEN1 and LIG1). The pathway is coordinated by the scaffold XRCC1 and PARP1, and its failure produces cancer predisposition, neurological disease, and altered therapeutic responses, including the sensitivity of BRCA-deficient tumors to PARP inhibitors.

**Related Topics**

- DNA glycosylase structure, base flipping and lesion search mechanisms
- Nucleotide excision repair
- Mismatch repair
- Single-strand break repair and PARP1 signaling
- PARP inhibitors and synthetic lethality
- Translesion synthesis and DNA damage tolerance
- DNA demethylation by TET enzymes and TDG
- Antibody diversification (somatic hypermutation and class-switch recombination)
- Mitochondrial DNA repair and replication (POLG)
- Oxidative stress, 8-oxoguanine and the GO system
- *MUTYH*- and *NTHL1*-associated polyposis syndromes
- Mutational signatures of oxidative damage