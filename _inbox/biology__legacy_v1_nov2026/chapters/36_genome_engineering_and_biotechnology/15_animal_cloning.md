## Animal Cloning


### Definition and Scope

**Animal cloning** is the production of an animal that is genetically (nuclear-genome) identical or nearly identical to another individual, or the generation of identical cells or embryos from a single source. In biotechnology the term covers several distinct processes that should not be conflated.

| Type | Description | Example |
| --- | --- | --- |
| **Natural cloning** | Spontaneous production of genetically identical individuals | Monozygotic twinning, parthenogenesis in some lizards and insects, asexual budding in *Hydra* |
| **Embryo splitting (blastomere separation)** | Artificial division of an early embryo into two or more embryos | Production of identical twin calves |
| **Somatic cell nuclear transfer (SCNT)** | A donor somatic cell nucleus is transferred into an enucleated oocyte | Dolly the sheep |
| **Embryonic cell nuclear transfer** | Nucleus from an embryonic blastomere is transferred into an enucleated oocyte | Early cattle and sheep cloning |
| **Handmade cloning (HMC)** | Zona-free SCNT using micromanipulator-free enucleation | Cattle, pig, and buffalo cloning |
| **Interspecies SCNT (iSCNT)** | Donor nucleus and recipient oocyte from different species | Gaur cloned in a cow oocyte; mouflon in sheep oocytes |
| **Reproductive cloning** | Cloned embryo transferred to a surrogate to produce a live animal | Cloned cattle, pigs, horses |
| **Therapeutic cloning** | Cloned embryo used to derive embryonic stem cells, not for birth | Patient-matched stem cell research |

This reference focuses primarily on **SCNT-based reproductive cloning** because it is the dominant technology for producing cloned mammals.

**Key distinction:** a clone shares the **nuclear genome** of the donor, but **mitochondrial DNA** (mtDNA) generally comes from the recipient oocyte. Clones are therefore not perfect genetic copies, and epigenetic state, gestational environment, and rearing also shape phenotype.

### Historical Timeline

| Year | Milestone |
| --- | --- |
| 1885–1892 | Hans Driesch and others separate sea urchin blastomeres, showing early cells retain developmental potential |
| 1952 | Briggs and King produce cloned tadpoles of *Rana pipiens* by nuclear transfer from blastula cells |
| 1962 | John Gurdon produces swimming tadpoles of *Xenopus laevis* from intestinal epithelial cell nuclei |
| 1986 | Willadsen clones sheep from early embryonic blastomere nuclei |
| 1996 | Dolly the sheep is born (announced 1997), the first mammal cloned from an adult somatic cell (mammary gland cell) |
| 1998 | Mice cloned from cumulus cells (Honolulu technique) |
| 1998–2000 | Cattle, goats, and pigs cloned using SCNT |
| 2001 | First endangered species clone (gaur, interspecies SCNT; died shortly after birth) |
| 2002 | First cloned cat and rabbit |
| 2003 | First cloned equids (mule, horse); first cloned rat; cloned Pyrenean ibex born but died shortly after birth |
| 2005 | First cloned dog (Snuppy, Afghan hound) |
| 2013–2014 | Human embryonic stem cells derived by SCNT from fetal and adult somatic cells |
| 2018 | Cynomolgus macaques (Zhong Zhong and Hua Hua) cloned by SCNT from fetal fibroblasts |
| 2020–2021 | Black-footed ferret (Elizabeth Ann) cloned from cryopreserved cells; Przewalski's horse clones born |

**Note:** the 2018 macaque work cloned from fetal fibroblasts, and success from adult somatic cells in primates remains much harder. Later primate cloning reports exist, and dates and details should be verified against primary literature.

### Biological Foundations

#### Cell Potency and Nuclear Equivalence

- **Totipotency** is the ability of a cell to give rise to all embryonic and extra-embryonic tissues (the zygote and early blastomeres).
- **Pluripotency** is the ability to form all three germ layers but not extra-embryonic tissue.
- **Nuclear equivalence** is the principle, supported by Gurdon's experiments, that differentiated cells retain the complete genome and that differentiation is largely reversible through epigenetic reprogramming.

#### Nuclear Reprogramming

When a somatic nucleus is placed in oocyte cytoplasm, the oocyte factors drive a series of changes.

1. **Nuclear envelope breakdown** and exposure of chromatin to cytoplasmic factors.
2. **Chromatin remodeling**, including replacement of somatic histone variants and linker histones.
3. **Epigenetic resetting** of DNA methylation and histone modifications.
4. **Reactivation of pluripotency genes** such as *OCT4* (*POU5F1*) and *NANOG*.
5. **Zygotic genome activation (ZGA)**, which occurs at species-specific times (roughly the 2-cell stage in mouse, 4 to 8-cell stage in sheep and human, and 8 to 16-cell stage in cattle and pig).

Incomplete reprogramming is the most important biological barrier to cloning efficiency.

#### Epigenetic Barriers

| Barrier | Description |
| --- | --- |
| **H3K9me3** | Repressive histone mark in somatic cells that resists reprogramming; its removal (for example by overexpression of the demethylase *KDM4* family) has been shown to improve development in experimental systems |
| **Aberrant DNA methylation** | Abnormal methylation at promoters and imprinted regions |
| **Imprinting errors** | Faulty parent-of-origin expression at imprinted loci such as *IGF2/H19* |
| ***XIST* dysregulation** | Ectopic expression of *Xist* on the active X chromosome in mouse clones, which can reduce development; knockout of *Xist* in donor cells has improved efficiency in mouse |
| **Placental defects** | Abnormal placentome and trophoblast development |

### The SCNT Procedure

#### Overview of Workflow

```mermaid
flowchart TD
    A["Select donor animal and establish somatic cell line"] --> B["Culture donor cells, induce quiescence (G0/G1)"]
    C["Collect oocytes, mature in vitro to MII"] --> D["Enucleation of oocyte"]
    B --> E["Nuclear transfer: inject or fuse donor cell with enucleated oocyte"]
    D --> E
    E --> F["Artificial activation of reconstructed embryo"]
    F --> G["In vitro culture to blastocyst"]
    G --> H["Embryo transfer into synchronized surrogate"]
    H --> I["Pregnancy monitoring"]
    I --> J["Birth of cloned offspring"]
    J --> K["Neonatal care and health assessment"]
```

#### Step 1: Donor Cell Preparation

- Donor cells are commonly **fibroblasts** from skin biopsies, **cumulus cells**, or other cultured somatic cells.
- Cells can be frozen, so cloning from cryopreserved tissue is possible (used in conservation efforts).
- Cells may be synchronized in **G0/G1** by serum starvation or contact inhibition, because cell cycle compatibility between donor nucleus and recipient cytoplasm affects DNA integrity. In Dolly's case serum starvation was used to induce quiescence, although later work showed that cycling cells can also be used successfully in some species.
- Genetic modification of donor cells (gene targeting, transgene addition, or genome editing) before nuclear transfer enables production of genetically engineered clones.

#### Step 2: Oocyte Collection and Maturation

- Oocytes are obtained from ovaries (for example abattoir-derived ovaries in cattle and pigs) or by ovum pick-up (OPU) from live donors.
- **In vitro maturation (IVM)** takes immature cumulus–oocyte complexes (germinal vesicle stage) to **metaphase II (MII)**, identified by extrusion of the first polar body. Typical maturation times are about 22 to 24 hours in cattle and 40 to 44 hours in pig.
- MII oocytes are used because their cytoplasm contains high levels of **maturation-promoting factor (MPF)**, a complex of CDK1 and cyclin B that promotes nuclear envelope breakdown and chromatin remodeling.

#### Step 3: Enucleation

The oocyte's own nuclear DNA (the metaphase plate and polar body) is removed.

- **Aspiration-based (micromanipulation):** a fine pipette removes the polar body and surrounding cytoplasm containing the spindle.
- **Verification:** the spindle is visualized with Hoechst 33342 and brief UV exposure, or with polarized light microscopy (Oosight), which reduces DNA damage.
- **Chemically assisted enucleation:** demecolcine treatment induces a protrusion containing the chromosomes, easing removal.
- **Handmade cloning** uses a hand-held blade to bisect zona-free oocytes and select the cytoplast lacking chromatin.

#### Step 4: Nuclear Transfer

| Method | Procedure | Notes |
| --- | --- | --- |
| **Cell fusion (electrofusion)** | A donor cell is placed in the perivitelline space next to the cytoplast, and an electric pulse fuses the membranes | Used for Dolly, and common in livestock |
| **Intracytoplasmic injection (Piezo-driven)** | The donor nucleus or cell is injected directly into the cytoplasm | Standard in mouse (Honolulu technique) |
| **Zona-free fusion** | Used in handmade cloning | Lower equipment cost |

#### Step 5: Activation

A natural fertilization triggers sperm-derived **phospholipase C zeta (PLCζ)**, which induces repeated intracellular calcium oscillations. In SCNT, activation is imitated artificially.

- **Electrical pulses** and **calcium ionophore** (for example ionomycin) produce a calcium rise.
- **6-DMAP** (a kinase inhibitor) or **cycloheximide** (a protein synthesis inhibitor) maintains reduced MPF activity.
- **Strontium chloride** induces oscillations in mouse oocytes.
- Activation timing relative to fusion influences reprogramming, with delayed activation sometimes improving outcomes.

#### Step 6: Embryo Culture and Transfer

- Reconstructed embryos are cultured in vitro to the blastocyst stage, commonly using sequential or single-step media under low oxygen (around 5%) to reduce oxidative stress.
- Blastocysts are transferred to the uterus of a **synchronized recipient (surrogate)**, prepared hormonally or by natural estrus synchronization so that uterine stage matches embryo stage.
- Some species (for example pig) need several embryos per transfer, and dog embryos are transferred at earlier stages to the oviduct.
- Pregnancy is monitored by ultrasonography, and many cloned pregnancies end in loss.

#### Efficiency

Cloning efficiency is usually reported as live births per reconstructed or transferred embryo:

$$\text{Cloning efficiency} = \frac{\text{number of live offspring}}{\text{number of embryos transferred}} \times 100\%$$

**Example (hypothetical values for illustration):**

A laboratory fuses 300 donor cells with enucleated oocytes. 240 fuse successfully, 150 reach the blastocyst stage, 100 blastocysts are transferred into 50 recipients, 20 pregnancies are established, and 6 live calves are born.

$$\text{Fusion rate} = \frac{240}{300} = 80\%$$



$$\text{Blastocyst rate} = \frac{150}{240} = 62.5\%$$



$$\text{Cloning efficiency (per transferred embryo)} = \frac{6}{100} \times 100\% = 6\%$$

```python
fused = 240
total_couplets = 300
blastocysts = 150
transferred = 100
live_births = 6

print(f"Fusion rate:       {fused/total_couplets*100:.1f}%")
print(f"Blastocyst rate:   {blastocysts/fused*100:.1f}%")
print(f"Cloning efficiency:{live_births/transferred*100:.1f}%")
```

**Output**



```
Fusion rate:       80.0%
Blastocyst rate:   62.5%
Cloning efficiency:6.0%
```

Published livestock cloning efficiencies are generally low, often in the low single digits up to roughly ten percent, and vary by species, laboratory, donor cell type, and definition of efficiency.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Somatic Cell Nuclear Transfer Overview (svg_diagram)</text>
<rect x="30" y="60" width="170" height="70" rx="8" fill="#cfe2f3" stroke="#333333" />
<text x="115" y="90" text-anchor="middle" font-size="13" fill="#1a1a1a">Donor somatic cell</text>
<text x="115" y="110" text-anchor="middle" font-size="12" fill="#1a1a1a">(diploid nucleus)</text>
<rect x="30" y="200" width="170" height="70" rx="8" fill="#f4cccc" stroke="#333333" />
<text x="115" y="230" text-anchor="middle" font-size="13" fill="#1a1a1a">Oocyte at MII</text>
<text x="115" y="250" text-anchor="middle" font-size="12" fill="#1a1a1a">nucleus removed</text>
<rect x="270" y="125" width="170" height="80" rx="8" fill="#ffe599" stroke="#333333" />
<text x="355" y="157" text-anchor="middle" font-size="13" fill="#1a1a1a">Fusion or injection</text>
<text x="355" y="177" text-anchor="middle" font-size="12" fill="#1a1a1a">then activation</text>
<rect x="510" y="125" width="170" height="80" rx="8" fill="#d9ead3" stroke="#333333" />
<text x="595" y="157" text-anchor="middle" font-size="13" fill="#1a1a1a">Reconstructed embryo</text>
<text x="595" y="177" text-anchor="middle" font-size="12" fill="#1a1a1a">cultured to blastocyst</text>
<rect x="710" y="125" width="150" height="80" rx="8" fill="#d9d2e9" stroke="#333333" />
<text x="785" y="157" text-anchor="middle" font-size="13" fill="#1a1a1a">Surrogate uterus</text>
<text x="785" y="177" text-anchor="middle" font-size="12" fill="#1a1a1a">then clone is born</text>
<line x1="200" y1="95" x2="270" y2="150" stroke="#333333" stroke-width="2" />
<line x1="200" y1="235" x2="270" y2="180" stroke="#333333" stroke-width="2" />
<line x1="440" y1="165" x2="510" y2="165" stroke="#333333" stroke-width="2" />
<line x1="680" y1="165" x2="710" y2="165" stroke="#333333" stroke-width="2" />
<text x="440" y="310" text-anchor="middle" font-size="12" fill="#555555">Nuclear genome comes from the donor cell; mitochondria come mainly from the recipient oocyte</text>
</svg>

### Dolly the Sheep: Case Study

**Example**

- **Donor cell:** mammary epithelial cell from a six-year-old Finn Dorset ewe, grown in culture and serum starved.
- **Recipient oocyte:** enucleated oocyte from a Scottish Blackface ewe.
- **Method:** electrofusion, then activation, culture, and transfer into Scottish Blackface surrogates.
- **Efficiency:** Dolly was the only live lamb from 277 fused couplets in the original report (277 reconstructed embryos, 29 developing to morula or blastocyst and transferred, 13 pregnancies, 1 live birth).
- **Outcome:** Dolly lived to about six years and was euthanized in 2003 after a progressive lung disease. She also developed arthritis. The causes of her early decline were debated, and no consensus attributed them to cloning itself.
- **Telomeres:** Dolly's telomeres were reported to be shorter than age-matched controls. However, other cloned animals (for example cattle) have shown normal or even restored telomere length, so telomere effects differ by species and method.
- **Fertility:** Dolly bred naturally and produced healthy lambs, showing that cloned animals can be fertile.

### Applications

| Application | Description | Examples |
| --- | --- | --- |
| **Agricultural breeding** | Replicate elite sires, high-yield dairy cows, or superior breeding stock | Cloned bulls used to produce conventional offspring for breeding programs |
| **Transgenic and gene-edited animals** | Genetic modification in cultured cells followed by SCNT, which allows screening and selection of the desired edit before animal production | Gene-targeted sheep, PRRSV-resistant pigs, hornless dairy cattle, humanized-organ pigs |
| **Biomedical models** | Genetically uniform animals for research | Cloned monkeys for neurological disease models, disease model pigs |
| **Xenotransplantation** | Pigs with multiple edits (for example *GGTA1*, *CMAH*, *B4GALNT2* knockouts and human transgenes) as organ sources | Gene-edited cloned pigs used in organ transplant research |
| **Biopharming** | Animals producing recombinant therapeutic proteins in milk | Transgenic goats producing recombinant antithrombin |
| **Conservation** | Preservation and restoration of genetic diversity from cryopreserved cells | Black-footed ferret, Przewalski's horse |
| **Companion animals and sport animals** | Commercial cloning of pets and elite horses | Polo horses, dogs, cats |
| **De-extinction research (conceptual)** | Reintroduction of extinct genetic variation | The Pyrenean ibex clone, which died shortly after birth, illustrates present limits |

#### Combining Cloning with Genome Engineering

Genome editing in donor cells followed by SCNT offers several advantages over microinjecting zygotes:

- Edited cells can be screened and sequence-verified before use, reducing mosaicism.
- Every cloned offspring from a verified clonal cell line carries the same defined edit.
- Complex multi-gene modifications can be achieved sequentially in cell culture.

The trade-off is the low efficiency and welfare burden of SCNT itself, which is why direct zygote microinjection or electroporation of CRISPR reagents is preferred when it works for the species.

### Problems and Limitations

#### Low Efficiency

Most reconstructed embryos fail at some stage: fusion, cleavage, ZGA, implantation, mid-gestation, or neonatal life.

#### Developmental Abnormalities

Cloned fetuses and offspring from several species show a characteristic set of problems, sometimes grouped under **Large Offspring Syndrome (LOS)** in ruminants.

| Abnormality | Description |
| --- | --- |
| **Abnormal placenta** | Enlarged placentomes, hydroallantois (excess fluid), poor vascularization |
| **Large birth weight** | Macrosomia, difficult delivery |
| **Respiratory distress** | Immature lung function at birth |
| **Cardiovascular and renal anomalies** | Enlarged heart, kidney defects |
| **Immune deficiencies** | Thymic or lymphoid abnormalities in some neonates |
| **Prolonged gestation** | Delayed parturition |
| **Early mortality** | High rates of perinatal death in some species |

Many of these effects are believed to arise from epigenetic misprogramming and are **not transmitted** to the sexually produced offspring of clones, which are generally reported as normal.

#### Genetic and Epigenetic Considerations

- **Mitochondrial heteroplasmy:** donor cell mtDNA can be carried over in low amounts, creating mixtures of recipient and donor mtDNA in the clone.
- **Epigenetic variability:** clones from the same donor may differ in methylation, gene expression, and phenotype.
- **Phenotypic non-identity:** coat color patterns (for example in the cloned cat CC), behavior, and body size can differ among clones because of random X-inactivation, developmental noise, and environment.
- **Somatic mutations and telomeres:** donor cells carry accumulated somatic mutations, and the effect on health is not fully resolved.

#### Improving Efficiency (Active Research Areas)

| Strategy | Principle |
| --- | --- |
| **Histone deacetylase inhibitors** (for example trichostatin A, scriptaid) | Increase histone acetylation to relax chromatin and improve gene expression |
| **Histone demethylase overexpression** (for example *KDM4* mRNA injection) | Remove H3K9me3 barrier |
| **DNA methyltransferase inhibitors** (for example 5-aza-2′-deoxycytidine) | Reduce abnormal methylation |
| ***Xist* knockdown or deletion** | Reduce aberrant X inactivation in mouse |
| **Optimized donor cell choice** | Cell types differ in reprogramming ease, and embryonic cells are generally easier than adult cells |
| **Improved oocyte quality and activation protocols** | Better cytoplasmic competence |
| **Aggregation of embryos** | Combining embryos can improve placental or embryonic development in some species |

The effectiveness of each treatment varies between species, and some improvements have not generalized beyond mice.

### Cloning versus Related Technologies

| Technology | Nuclear Genome Source | Use of Gametes | Genetic Result |
| --- | --- | --- | --- |
| **Sexual reproduction / IVF** | Both parents | Yes | Novel recombinant genome |
| **Embryo splitting** | Same embryo | Yes (gametes from parents) | Identical siblings from a new genome |
| **SCNT** | Single donor cell | Oocyte used only as cytoplasm | Genetic copy of an existing individual |
| **Induced pluripotent stem cells (iPSC)** | Somatic cell reprogrammed by factors | No | Pluripotent cell lines, and tetraploid complementation can yield animals in mouse |
| **Gene editing in zygotes** | Fertilized zygote | Yes | Modified new individual |
| **Gene drive (conceptual comparison)** | Modified population allele | Yes | Biased inheritance, not a clone |

### Genomic and Molecular Verification of Clones

| Assay | Purpose |
| --- | --- |
| **Microsatellite / STR genotyping** | Confirms that clones match the donor nuclear genotype |
| **SNP arrays / whole genome sequencing** | Fine-scale genetic identity and detection of somatic mutations |
| **mtDNA sequencing** | Determines mtDNA origin and heteroplasmy |
| **Bisulfite sequencing, methylation arrays** | Assesses epigenetic reprogramming at imprinted and pluripotency loci |
| **RNA-seq** | Examines transcriptome reprogramming |
| **Karyotyping** | Detects chromosomal abnormalities |
| **Parentage testing** | Documents lineage for registries and regulation |

### Animal Welfare, Ethics, and Regulation

#### Welfare Concerns

- High rates of pregnancy loss and neonatal morbidity burden surrogate dams and offspring.
- Abnormal fetal size can cause dystocia and may require cesarean delivery.
- Oocyte collection and embryo transfer procedures involve handling and surgery.

#### Ethical Issues

- **Moral status and instrumentalization** of animals as products.
- **Genetic diversity** concerns if cloning narrows the effective breeding population.
- **Public acceptance** and labeling of foods from clones and their progeny.
- **Human reproductive cloning** is widely prohibited, with international statements and national laws restricting it. Positions on therapeutic cloning differ among jurisdictions.

#### Food Safety and Regulatory Context

- **United States:** the FDA concluded (risk assessment published 2008) that meat and milk from cattle, swine, and goat clones are as safe to eat as food from conventionally bred animals, and the agency did not require special labeling. Voluntary moratoria and industry practices have also existed.
- **European Union:** foods from cloned animals have been regulated under the novel foods framework, and legislative proposals to restrict cloning for food have been debated for years. The status should be verified against current EU texts.
- **Other jurisdictions:** policies vary widely, and rules for commercial use, import of cloned animals or their progeny, and labeling should be confirmed with the relevant national authority.

Regulatory positions are updated periodically, so the statements above should be treated as general background rather than current legal advice.

### Species-Specific Notes

| Species | Notes |
| --- | --- |
| **Sheep** | First mammalian SCNT clone from an adult cell (Dolly) |
| **Cattle** | Most widely commercial livestock cloning; LOS is common; efficiencies typically in the range of a few to about ten percent |
| **Pig** | Important for biomedical and xenotransplantation work; multiple embryos needed per recipient; handmade cloning widely used |
| **Goat** | Used in biopharming |
| **Horse** | Commercial cloning of sport horses; Przewalski's horse clones for conservation |
| **Mouse** | Model for mechanistic studies; cloning through serial generations has been reported for many rounds |
| **Dog** | Technically difficult because dog oocytes mature in the oviduct and have unusual reproductive physiology; efficiencies are low |
| **Cat** | First companion animal clone ("CC", 2001, announced 2002) |
| **Non-human primates** | Successful cloning by SCNT from fetal fibroblasts; remains very inefficient |
| **Amphibians and fish** | Foundational nuclear transfer work in *Xenopus*; fish cloning more variable |

### Practical Workflow Example: Producing a Gene-Edited Cloned Pig

**Example**

1. **Define the goal:** knock out a target gene (for example *GGTA1*, encoding α-1,3-galactosyltransferase) to reduce xenoantigen expression.
2. **Establish cell line:** isolate porcine fetal fibroblasts and expand in culture.
3. **Edit the cells:** deliver CRISPR-Cas9 ribonucleoprotein or plasmid by electroporation or lipofection, along with an sgRNA targeting the *GGTA1* locus.
4. **Select and screen clones:** pick single-cell colonies and genotype by PCR and Sanger sequencing or amplicon deep sequencing, selecting biallelic knockouts. Check for off-target effects at predicted sites.
5. **Prepare oocytes:** collect ovaries, aspirate cumulus–oocyte complexes, and perform IVM for about 42 hours.
6. **Enucleate and reconstruct:** remove the oocyte chromatin, introduce a verified donor cell by fusion, and activate with electrical pulses plus a chemical activator.
7. **Culture embryos:** culture in vitro for a short period (often 1 to 2 days) and transfer at the cleavage stage, or culture to blastocyst.
8. **Embryo transfer:** transfer a large number of embryos (often 100 or more) surgically into the oviduct of a synchronized gilt.
9. **Monitor pregnancy:** perform ultrasound at about 25 to 30 days, and plan for farrowing, with cesarean section if needed.
10. **Verify piglets:** confirm genotype, absence of mosaicism, lectin staining or flow cytometry for epitope loss, and general health.
11. **Propagate:** breed founder animals to produce progeny by conventional mating, bypassing SCNT's developmental problems.

### Common Pitfalls and Troubleshooting

| Problem | Likely Cause | Mitigation |
| --- | --- | --- |
| Poor fusion rate | Suboptimal electrical parameters, donor cell size, or membrane contact | Optimize pulse voltage and duration, check cell-cytoplast contact, use fusogenic aids |
| Low blastocyst rate | Poor oocyte quality, incomplete reprogramming, or poor culture conditions | Use better oocyte sources, add epigenetic modifiers, refine culture media and oxygen levels |
| High early pregnancy loss | Placental defects and epigenetic errors | Select embryos by morphology, use proven donor lines, consider embryo aggregation |
| Large offspring and dystocia | LOS-related overgrowth | Monitor gestation closely, plan assisted delivery |
| Clone does not look identical | Epigenetic, environmental, and developmental variation (for example X-inactivation patterns) | Set expectations that clones are genetic, not phenotypic, copies |
| Mixed genotypes in edited clones | Donor cell line was not clonal | Use single-cell derived clones and verify before SCNT |
| Mitochondrial mismatch concerns | Donor and recipient mtDNA differ | Use oocytes from related maternal lineage when mtDNA identity matters |

### Summary

**Key Points**

- Animal cloning includes natural twinning, embryo splitting, and nuclear transfer, with **somatic cell nuclear transfer (SCNT)** being the central technology for copying an existing animal.
- SCNT transfers a donor somatic nucleus into an enucleated MII oocyte, activates the reconstructed embryo, and transfers it to a surrogate.
- Success depends on **nuclear reprogramming**, and incomplete epigenetic resetting causes most failures and abnormalities.
- Clones share the donor's **nuclear genome** but not necessarily mitochondrial DNA or exact phenotype.
- Applications include elite livestock breeding, transgenic and gene-edited animal production, biomedical models, xenotransplantation research, and conservation.
- Efficiency remains low, and welfare, ethical, and regulatory considerations are significant and vary by jurisdiction.
- Offspring of clones produced by normal breeding are generally reported to be healthy, since epigenetic errors are mostly corrected in the germline.

**Conclusion**

Animal cloning by SCNT demonstrated that differentiated cells can be reprogrammed to produce complete organisms, and it remains a valuable tool for propagating valuable genotypes and for generating precisely engineered animals. The technique is limited by low efficiency and developmental abnormalities tied to epigenetic reprogramming. Progress in understanding and correcting these barriers, together with genome editing and ongoing ethical and regulatory debate, will shape how cloning is used in the future.

**Related Topics**

- Nuclear reprogramming and epigenetic resetting
- Genomic imprinting and X-chromosome inactivation
- Induced pluripotent stem cells and tetraploid complementation
- Embryonic stem cells and therapeutic cloning
- Genome editing in livestock (CRISPR-Cas9, base editing)
- Xenotransplantation and gene-edited donor pigs
- Transgenic animals and biopharming
- Assisted reproductive technologies (IVF, ovum pick-up, embryo transfer)
- Conservation genomics, biobanking, and de-extinction
- Bioethics and regulation of animal biotechnology
- Mitochondrial genetics and heteroplasmy