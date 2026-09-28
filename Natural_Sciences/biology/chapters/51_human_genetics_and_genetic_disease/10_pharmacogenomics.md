## Pharmacogenomics


### Overview

Pharmacogenomics (PGx) is the study of how an individual's genome influences their response to drugs, including efficacy, dose requirement, and risk of adverse drug reactions (ADRs). The term **pharmacogenetics** historically referred to single gene–drug interactions, whereas **pharmacogenomics** implies genome-wide or multigene approaches; in practice the terms are often used interchangeably.

Inter-individual variability in drug response arises from many sources: age, sex, body weight, organ function, disease state, drug–drug interactions, diet, adherence, microbiome, and genetics. Genetic variation is estimated to account for a substantial fraction of the variability for many drugs (the fraction differs greatly by drug), and for a subset it is the dominant determinant.

**Key Points**

- PGx variants act through two broad routes: **pharmacokinetics (PK)**, meaning what the body does to the drug (absorption, distribution, metabolism, excretion), and **pharmacodynamics (PD)**, meaning what the drug does to the body (target, pathway, and off-target effects).
- Immune-mediated ADRs are strongly tied to **HLA alleles**; metabolic ADRs and efficacy differences are often tied to **cytochrome P450** and transporter genes.
- Genotype is translated into a **phenotype** (for example, poor, intermediate, normal, rapid, or ultrarapid metabolizer) using standardized consensus terminology and activity scores.
- Clinical implementation relies on curated guidelines (**CPIC**, **DPWG**, regulatory labels) and on **clinical decision support (CDS)** embedded in health records.
- PGx results are **lifelong**, which favors pre-emptive multigene panel testing over reactive single-gene testing.
- Genetic testing informs, but does not replace, clinical judgment, therapeutic drug monitoring, and attention to non-genetic factors.

---

### Conceptual Framework

#### Phenotype Determinants of Drug Response

$$\text{Drug response} = f(\text{genotype}, \text{drug exposure}, \text{physiology}, \text{environment}, \text{co-medication}, \text{disease})$$

| Domain | Examples |
| --- | --- |
| **Genetic** | Metabolic enzymes, transporters, receptors, HLA alleles, disease-modifying variants |
| **Physiological** | Age, sex, pregnancy, renal and hepatic function, body composition |
| **Environmental** | Smoking (induces CYP1A2), diet (grapefruit inhibits CYP3A4), alcohol |
| **Pharmacological** | Enzyme inducers and inhibitors, polypharmacy |
| **Disease** | Inflammation (downregulates CYP activity), malignancy, infection |

**Phenoconversion** describes the mismatch between genotype-predicted phenotype and actual phenotype caused by non-genetic factors, most notably drugs that inhibit or induce the enzyme. For example, a *CYP2D6* normal metabolizer taking paroxetine (a strong inhibitor) behaves functionally like a poor metabolizer.

#### Pharmacokinetic and Pharmacodynamic Pathways

```mermaid
flowchart LR
    A[Drug administration] --> B[Absorption: transporters such as ABCB1]
    B --> C[Distribution: plasma proteins, transporters, tissue uptake e.g. SLCO1B1]
    C --> D[Metabolism: phase I CYPs, phase II UGT, TPMT, NAT2]
    D --> E[Excretion: renal and biliary transporters]
    C --> F[Target engagement: receptors and enzymes e.g. VKORC1, ADRB1]
    F --> G[Clinical effect: efficacy or toxicity]
    D --> H[Active metabolite formation or inactivation]
    H --> G
    I[Immune recognition: HLA alleles] --> J[Hypersensitivity ADRs]
    G --> J
```

#### Prodrugs Versus Active Drugs

Enzyme activity affects response in opposite directions depending on whether a drug is a prodrug or an active drug:

| Drug type | Reduced enzyme activity | Increased enzyme activity |
| --- | --- | --- |
| **Prodrug** (activation required) | Lower active metabolite, reduced efficacy | Higher active metabolite, possible toxicity |
| **Active drug** (enzyme clears it) | Accumulation, toxicity | Lower exposure, subtherapeutic effect |

**Examples**: codeine is a prodrug activated to morphine by CYP2D6 (ultrarapid metabolizers risk morphine toxicity; poor metabolizers get little analgesia). Clopidogrel is a prodrug activated by CYP2C19 (poor metabolizers show reduced antiplatelet effect). Citalopram is an active drug cleared partly by CYP2C19 (poor metabolizers have increased exposure).

---

### Genetic Variation Underlying Drug Response

#### Types of Variants

| Variant type | PGx example |
| --- | --- |
| Single-nucleotide variants (SNVs) | *CYP2C19*2* (c.681G>A, splicing defect), *CYP2C9*3* (I359L) |
| Insertions and deletions | *CYP2D6*6* (frameshift), *UGT1A1*28* (TA repeat in promoter) |
| Copy-number variation | *CYP2D6* whole-gene deletion (*5) and duplication (*1xN, *2xN) |
| Gene conversion and hybrid alleles | *CYP2D6/CYP2D7* hybrids |
| Structural variation | Gene rearrangements in *CYP2D6* locus |
| Regulatory variants | *CYP2C19*17* (promoter variant, increased expression) |
| HLA alleles | *HLA-B*57:01*, *HLA-B*15:02*, *HLA-A*31:01* |
| Somatic variants | Tumor *EGFR*, *BRAF*; treated in oncology PGx but distinct from germline PGx |

#### Star (*) Allele Nomenclature

PGx genes such as *CYP* family members use **star alleles** to denote **haplotypes** defined by one or more variants (for example, *CYP2C19*2*). The ***1** allele is conventionally the reference (wild-type, normal function) allele.

- The **PharmVar** database is the authoritative repository for star allele definitions of pharmacogenes (particularly CYP450s), and **PharmGKB** curates gene–drug–phenotype relationships.
- A **diplotype** is the pair of haplotypes carried by an individual (for example, *1/*2).
- Allele function categories: normal function, decreased function, no function, increased function.

#### Population Variation

Allele frequencies vary strongly by ancestry. Illustrative (approximate) examples:

| Allele | Effect | Higher-frequency populations |
| --- | --- | --- |
| *CYP2C19*2* / **3* | No function | East Asian (about 30–35% combined loss-of-function alleles), also common in South Asian and Oceanian populations |
| *CYP2C19*17* | Increased function | European and African ancestries |
| *CYP2D6*4* | No function | European (about 20%) |
| *CYP2D6*10* | Decreased function | East Asian (about 40–50%) |
| *CYP2D6*17*, **29* | Decreased function | African ancestry |
| *CYP2D6* gene duplications | Ultrarapid metabolism | Higher in parts of North and East Africa and the Middle East |
| *CYP2B6*6* | Decreased function | Higher in African ancestry |
| *HLA-B*15:02* | Carbamazepine SJS/TEN risk | Southeast and East Asian (Han Chinese, Thai, Malaysian) |
| *HLA-B*58:01* | Allopurinol severe cutaneous reactions | Han Chinese, Thai, Korean |
| *HLA-B*57:01* | Abacavir hypersensitivity | European (about 5–8%), lower in some other groups |
| *DPYD*2A*, *HapB3* | Reduced or absent DPD activity | Predominantly European |
| *NUDT15*3* | Decreased function | East Asian, Hispanic/Latino |

[Unverified: frequencies are approximate and vary by cohort and subpopulation; consult PharmGKB, gnomAD, and CPIC frequency tables for current values.]

Using **race** as a proxy for genotype is unreliable; direct genotyping avoids misclassification and is preferable to ancestry-based prescribing.

---

### Genotype-to-Phenotype Translation

#### Activity Score System

For genes with multiple functional categories, alleles are assigned **activity values**, and the **activity score (AS)** of a diplotype is the sum:

$$AS = v_{allele\ 1} + v_{allele\ 2}$$

Typical CPIC/DPWG assignments (for example, *CYP2D6*): normal function = 1.0, decreased function = 0.25 or 0.5 (depending on allele), no function = 0. Gene duplications multiply the allele value by the number of copies.

**Example: CYP2D6 phenotype assignment (CPIC-style scheme)**

| Diplotype | Calculation | Activity score | Phenotype |
| --- | --- | --- | --- |
| *4/*4 | 0 + 0 | 0 | Poor metabolizer |
| *1/*4 | 1 + 0 | 1.0 | Normal metabolizer (CPIC refined range; a score of 1.0 was historically termed intermediate) |
| *10/*10 | 0.25 + 0.25 | 0.5 | Intermediate metabolizer |
| *1/*1 | 1 + 1 | 2.0 | Normal metabolizer |
| *1/*2xN (three functional copies) | 1 + 2 | 3.0 | Ultrarapid metabolizer |

[Unverified: exact activity values and phenotype cut-offs are revised periodically by CPIC and the CPIC/DPWG consensus; consult the current CPIC gene-specific table before use.]

#### Standardized Phenotype Terms (CPIC Consensus)

| Term | Meaning |
| --- | --- |
| **Poor metabolizer (PM)** | Little to no enzyme activity |
| **Intermediate metabolizer (IM)** | Decreased activity |
| **Normal metabolizer (NM)** | Fully functional activity |
| **Rapid metabolizer (RM)** | Increased activity (for genes such as *CYP2C19*) |
| **Ultrarapid metabolizer (UM)** | Greatly increased activity |
| **Indeterminate** | Genotype cannot be assigned confidently to a phenotype |

For transporter and other genes, analogous terms (for example, decreased, normal, or increased function) are used.

#### Example Code: Simple Activity-Score Translation

```python
# Illustrative CYP2D6 activity-score translator (simplified; NOT for clinical use)
ALLELE_ACTIVITY = {
    "*1": 1.0, "*2": 1.0, "*4": 0.0, "*5": 0.0,
    "*6": 0.0, "*9": 0.5, "*10": 0.25, "*17": 0.5, "*41": 0.5,
}

def cyp2d6_activity_score(allele1: str, allele2: str, copies1: int = 1, copies2: int = 1) -> float:
    a1 = ALLELE_ACTIVITY[allele1] * copies1
    a2 = ALLELE_ACTIVITY[allele2] * copies2
    return a1 + a2

def cyp2d6_phenotype(score: float) -> str:
    if score == 0:
        return "Poor metabolizer"
    if score < 1.25:
        return "Intermediate metabolizer"   # simplified boundary; check current CPIC tables
    if score <= 2.25:
        return "Normal metabolizer"
    return "Ultrarapid metabolizer"

tests = [
    ("*4", "*4", 1, 1),
    ("*10", "*10", 1, 1),
    ("*1", "*4", 1, 1),
    ("*1", "*2", 1, 2),   # *1/*2xN with 2 copies of *2
]
for a1, a2, c1, c2 in tests:
    s = cyp2d6_activity_score(a1, a2, c1, c2)
    print(f"{a1}/{a2} (copies {c1},{c2}) -> AS={s:.2f} -> {cyp2d6_phenotype(s)}")
```

**Output**



```
*4/*4 (copies 1,1) -> AS=0.00 -> Poor metabolizer
*10/*10 (copies 1,1) -> AS=0.50 -> Intermediate metabolizer
*1/*4 (copies 1,1) -> AS=1.00 -> Intermediate metabolizer
*1/*2 (copies 1,2) -> AS=3.00 -> Ultrarapid metabolizer
```

The simplified boundaries in this snippet classify AS = 1.0 as intermediate, which reflects earlier convention; CPIC's current consensus recommendations should be used for any real application, since cut-offs have been refined over time. Clinical PGx software must handle **CYP2D6 structural variation**, unphased data, and hybrid alleles, which this toy example ignores.

---

### Major Pharmacogenes and Drug Interactions

#### Cytochrome P450 Enzymes

Cytochrome P450 (CYP) enzymes are heme-containing monooxygenases (mostly hepatic, membrane-bound in the endoplasmic reticulum) that perform phase I oxidative metabolism. Roughly three-quarters of drug metabolism reactions involve CYPs; the major drug-metabolizing families are CYP1, CYP2, and CYP3.

| Gene | Main substrates (examples) | Clinical PGx relevance |
| --- | --- | --- |
| ***CYP2D6*** | Codeine, tramadol, tamoxifen, tricyclic antidepressants, SSRIs (paroxetine, fluvoxamine), atomoxetine, antipsychotics, ondansetron | Highly polymorphic; ~25% of clinically used drugs are substrates; duplications and deletions common |
| ***CYP2C19*** | Clopidogrel, PPIs (omeprazole), citalopram/escitalopram, voriconazole, sertraline, clobazam | Loss-of-function (*2, *3) and gain-of-function (*17) alleles |
| ***CYP2C9*** | Warfarin, phenytoin, NSAIDs (celecoxib, flurbiprofen), siponimod | *2 and *3 reduce clearance; dose reduction and toxicity concerns |
| ***CYP3A4 / CYP3A5*** | Tacrolimus, many drugs (about half of clinical drugs) | *CYP3A5*3* is common loss-of-function in Europeans; expressers ("*1") need higher tacrolimus doses |
| ***CYP2B6*** | Efavirenz, methadone, bupropion, cyclophosphamide | *CYP2B6*6* reduces efavirenz clearance, raising CNS toxicity |
| ***CYP1A2*** | Caffeine, clozapine, theophylline | Strongly inducible by smoking; genetic variation less clinically actionable |

#### Phase II and Other Metabolizing Enzymes

| Gene | Substrates | Effect |
| --- | --- | --- |
| ***TPMT*** | Azathioprine, 6-mercaptopurine, thioguanine | Low activity leads to excessive thioguanine nucleotide accumulation and myelosuppression |
| ***NUDT15*** | Thiopurines | Loss-of-function variants (for example, *3) cause severe myelosuppression, especially in East Asian and Hispanic populations |
| ***DPYD*** | Fluorouracil (5-FU), capecitabine | DPD deficiency causes severe or fatal toxicity (mucositis, neutropenia, neurotoxicity) |
| ***UGT1A1*** | Irinotecan, belinostat, atazanavir | *28 (extra TA repeat) reduces glucuronidation, increasing SN-38 toxicity |
| ***NAT2*** | Isoniazid, hydralazine, procainamide | Slow acetylators have higher hepatotoxicity and drug-induced lupus risk |
| ***G6PD*** | Rasburicase, primaquine, dapsone | Deficiency (X-linked) causes hemolysis on oxidative drug exposure |
| ***DPYD*** and ***TPMT*** | See above | Classic examples of dose reduction based on genotype |

#### Transporters

| Gene | Protein | Drug | Effect |
| --- | --- | --- | --- |
| ***SLCO1B1*** | OATP1B1 (hepatic uptake) | Simvastatin, atorvastatin, rosuvastatin | Reduced-function variant (rs4149056, c.521T>C) increases plasma statin, raising myopathy risk |
| ***ABCG2*** | BCRP efflux | Rosuvastatin, allopurinol | Variants alter exposure and response |
| ***ABCB1*** | P-glycoprotein | Digoxin, many substrates | Evidence for clinical utility remains limited |
| ***SLC22A1*** | OCT1 | Metformin, tramadol | Reduced-function variants alter exposure [Inference: clinical actionability is limited] |

#### Pharmacodynamic and Receptor/Target Genes

| Gene | Role | Drug | Effect |
| --- | --- | --- | --- |
| ***VKORC1*** | Vitamin K epoxide reductase (warfarin target) | Warfarin | Promoter variant (-1639G>A, rs9923231) lowers expression, decreasing warfarin dose requirement |
| ***F5*** (Factor V Leiden), ***F2*** | Coagulation | Estrogen-containing contraceptives, hormone therapy | Thrombosis risk [Inference: not typically a routine PGx test] |
| ***IFNL3*** (*IL28B*) | Interferon lambda 3 | Peginterferon plus ribavirin for hepatitis C | Predicted treatment response (mostly historical after direct-acting antivirals) |
| ***CFTR*** | Chloride channel | Ivacaftor and other modulators | Genotype-specific eligibility (a "theranostic" pairing) |
| ***RYR1***, ***CACNA1S*** | Calcium channels in skeletal muscle | Volatile anesthetics, succinylcholine | Malignant hyperthermia susceptibility |
| ***POLG*** | Mitochondrial DNA polymerase | Valproate | Fatal hepatotoxicity risk in *POLG* disease |
| ***MT-RNR1*** (m.1555A>G) | Mitochondrial 12S rRNA | Aminoglycosides | Ototoxicity and hearing loss |
| ***OTC*** and other urea cycle genes | Urea cycle | Valproate | Hyperammonemic crisis risk |
| ***CYP4F2*** | Vitamin K oxidase | Warfarin | Minor dose effect |
| ***ADRB1***, ***ADRB2*** | β-adrenergic receptors | β-blockers, β-agonists | Variable response; clinical actionability limited |
| ***HTR2A***, ***SLC6A4***, ***COMT*** | Serotonin and dopamine pathways | Antidepressants, antipsychotics | Inconsistent evidence; not routinely actionable [Inference] |

---

### HLA-Associated Hypersensitivity

Human leukocyte antigen (HLA) class I molecules present peptides to CD8⁺ T cells. Certain HLA alleles present drug-modified peptides or bind drugs directly, triggering T-cell-mediated hypersensitivity. Proposed mechanisms include the **hapten/prohapten**, **pharmacological interaction (p-i)**, and **altered peptide repertoire** models.

| HLA allele | Drug | Reaction | Comments |
| --- | --- | --- | --- |
| ***HLA-B*57:01*** | Abacavir | Hypersensitivity syndrome | Prospective screening eliminates most cases; established standard of care before initiation |
| ***HLA-B*15:02*** | Carbamazepine, oxcarbazepine, phenytoin (weaker) | Stevens–Johnson syndrome / toxic epidermal necrolysis (SJS/TEN) | Strong association in Southeast Asian ancestries |
| ***HLA-A*31:01*** | Carbamazepine | DRESS, maculopapular exanthema, SJS/TEN | Associated in European and Japanese populations |
| ***HLA-B*58:01*** | Allopurinol | SJS/TEN, DRESS | Screening recommended in high-prevalence populations |
| ***HLA-B*13:01*** | Dapsone | Hypersensitivity syndrome | Prominent in Han Chinese and other Asian populations |
| ***HLA-B*57:01*** | Flucloxacillin | Drug-induced liver injury | Association is with cholestatic hepatitis (low positive predictive value overall) |
| ***HLA-DRB1*15:01–HLA-DQB1*06:02*** | Amoxicillin-clavulanate | Drug-induced liver injury | Moderate association |

**Predictive value considerations**: HLA associations are typically characterized by very high negative predictive value (NPV) but low positive predictive value (PPV), because most carriers do not develop the reaction. For *HLA-B*57:01* and abacavir, NPV approaches 100% while PPV is roughly 50%, which is high for an ADR marker but still means many carriers would not have reacted. A negative test does not eliminate the need for clinical vigilance.

**Worked Example: Screening Value**

For *HLA-B*15:02* and carbamazepine SJS/TEN in a population with carrier frequency $f = 0.08$ and SJS/TEN incidence in carriers of about 1 in 100 (versus near zero in non-carriers):

- Screening 10,000 patients identifies about 800 carriers.
- Avoiding carbamazepine in those 800 would prevent an expected 8 cases.
- Number needed to screen to prevent one case ≈ 10,000 / 8 = 1,250.

[Unverified: input frequencies are illustrative; actual risk depends on population and drug.]

---

### Detailed Gene–Drug Case Studies

#### Case 1: CYP2C19 and Clopidogrel

- Clopidogrel is a prodrug requiring two CYP-mediated oxidation steps (CYP2C19 is a key contributor) to form the active thiol metabolite that irreversibly blocks the platelet P2Y12 receptor.
- **Loss-of-function alleles (*2, *3)** reduce active metabolite formation and platelet inhibition, and are associated with higher rates of major adverse cardiovascular events (MACE) and stent thrombosis after percutaneous coronary intervention (PCI).
- **CPIC recommendation (summarized)**: for ACS or PCI patients who are CYP2C19 poor or intermediate metabolizers, use an alternative P2Y12 inhibitor (prasugrel or ticagrelor) if no contraindication exists.
- The U.S. FDA label carries a boxed warning describing diminished effectiveness in CYP2C19 poor metabolizers.
- **Genotype-guided therapy trials** (for example, POPular Genetics, TAILOR-PCI) have examined whether prospective genotyping improves outcomes; results have varied by design and endpoint, and interpretation differs by clinical setting [Inference: net benefit depends on baseline risk and availability of alternative agents].

#### Case 2: CYP2D6 and Codeine/Tramadol

- Codeine is converted to morphine by CYP2D6. **Ultrarapid metabolizers** can achieve dangerously high morphine levels; deaths of children after tonsillectomy prompted FDA warnings. **Poor metabolizers** experience little analgesia.
- CPIC recommends avoiding codeine and tramadol in ultrarapid and poor metabolizers, selecting non-CYP2D6-dependent analgesics instead.
- Breastfed infants of ultrarapid-metabolizer mothers may receive high morphine exposure.

#### Case 3: Warfarin Dosing (CYP2C9, VKORC1, CYP4F2)

- **CYP2C9** variants (*2, *3) reduce S-warfarin clearance.
- **VKORC1** −1639G>A reduces target expression, lowering the required dose.
- Multivariable dosing algorithms (IWPC, Gage) combine genotype with clinical factors (age, weight, interacting drugs):

$$\text{Dose}_{\text{weekly}} = f(\text{age}, \text{height}, \text{weight}, \text{race}, \text{amiodarone}, \text{enzyme inducers}, \text{CYP2C9}, \text{VKORC1})$$

- Trials such as EU-PACT, COAG, and GIFT showed heterogeneous results; genotype-guided dosing appears most beneficial in populations and initiation settings where the algorithm is well calibrated and rapid results are available, and modest or no benefit when clinical dosing and INR monitoring are strong [Inference: findings depend on study design].

#### Case 4: DPYD and Fluoropyrimidines

- Dihydropyrimidine dehydrogenase (DPD) catabolizes >80% of administered 5-fluorouracil. Reduced DPD activity leads to severe, sometimes fatal toxicity (neutropenia, mucositis, diarrhea, neurotoxicity).
- Key decreased/no-function variants: *DPYD*2A* (c.1905+1G>A), *c.1679T>G* (*13), *c.2846A>T*, and *HapB3* (c.1129-5923C>G).
- **CPIC**: for intermediate metabolizers (activity score 1 to 1.5), start at a reduced dose (typically 50% reduction for AS 1 or 1.5 in guideline updates, adjusted by evidence), titrating based on tolerance; avoid in poor metabolizers.
- Regulatory bodies in Europe have moved toward recommending pre-treatment DPYD testing; national practices differ.

#### Case 5: TPMT/NUDT15 and Thiopurines

- Thiopurines (azathioprine, mercaptopurine, thioguanine) are activated to thioguanine nucleotides (TGNs), the cytotoxic metabolites; TPMT inactivates thiopurines by S-methylation.
- **TPMT deficiency** (about 0.3% homozygous, 10% heterozygous in Europeans) increases TGNs and risk of life-threatening myelosuppression.
- **NUDT15** variants have stronger effect than TPMT in East Asian populations.
- **Recommendation**: in poor metabolizers, reduce doses drastically (for example, tenfold reduction, thrice weekly dosing for mercaptopurine in ALL protocols) or use alternative agents; in intermediate metabolizers, start at 30–80% of standard dose with monitoring.

#### Case 6: SLCO1B1 and Statin Myopathy

- The *SLCO1B1* c.521T>C (*5) variant reduces hepatic uptake, raising systemic statin concentrations; SEARCH trial data linked it to a marked increase in simvastatin-induced myopathy risk (odds ratio greater than 4 for homozygous CC carriers at high dose) [Unverified: precise effect size varies by dose and study].
- CPIC recommends lower doses of simvastatin or alternative statin/rosuvastatin regimens in decreased-function phenotypes.

#### Case 7: G6PD Deficiency

- X-linked enzymopathy affecting hundreds of millions of people, especially in malaria-endemic regions.
- Oxidant drugs (rasburicase, primaquine, tafenoquine, dapsone, nitrofurantoin in some contexts) can cause acute hemolysis.
- Rasburicase is contraindicated in G6PD deficiency; testing before use is mandated by labeling.

#### Case 8: Tamoxifen and CYP2D6

- Tamoxifen is converted by CYP2D6 to endoxifen, a more potent anti-estrogen.
- Studies linking CYP2D6 poor-metabolizer status to worse breast cancer outcomes are conflicting; CPIC guidance suggests considering aromatase inhibitors for postmenopausal patients with reduced CYP2D6 function, while noting that evidence is mixed for premenopausal women [Inference: the strength of evidence has been debated and depends on study quality and genotyping completeness].

#### Case 9: Tacrolimus and CYP3A5

- *CYP3A5* expressers (carrying *1) require higher starting doses than non-expressers (*3/*3) to reach target trough concentrations; CPIC recommends increasing initial dose for intermediate and normal metabolizers (expressers), followed by therapeutic drug monitoring.

#### Case 10: Psychiatry and Neurology

- **CYP2D6/CYP2C19** for SSRIs, tricyclics, and antipsychotics: dosing adjustments and alternative drug selection recommended in poor/ultrarapid phenotypes for specific drugs (for example, paroxetine, amitriptyline, citalopram).
- **Commercial neuropsychiatric multigene panels** with proprietary algorithms show limited evidence for improving outcomes broadly, although meta-analyses suggest modest benefits in some settings; interpretation should follow CPIC/DPWG evidence rather than vendor "traffic-light" schemes [Inference: evidence quality is heterogeneous].
- **Epilepsy**: *HLA-B*15:02* and *HLA-A*31:01* for carbamazepine; *CYP2C9* and *HLA-B*15:02* for phenytoin; *POLG* and valproate.

#### Case 11: Oncology (Germline and Somatic)

- **Germline**: *DPYD*, *UGT1A1* (irinotecan), *TPMT/NUDT15*, *CYP2D6* (tamoxifen).
- **Somatic (tumor) biomarkers** are companion diagnostics for targeted therapy: *EGFR* (osimertinib), *BRAF* V600E (vemurafenib), *HER2* (trastuzumab), *BCR::ABL1* (imatinib), *KRAS* G12C (sotorasib), *BRCA1/2* (PARP inhibitors), MSI-high/dMMR (immune checkpoint inhibitors). These involve acquired variants rather than inherited variation, but are the largest clinical application of "precision medicine."

---

### Testing Technologies

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Targeted genotyping (TaqMan, MassARRAY, PCR-RFLP)** | Interrogates predefined SNVs | Fast, inexpensive, high-throughput | Cannot detect novel variants; limited star-allele coverage |
| **Microarray-based PGx panels (for example, PharmacoScan, DMET)** | Genotypes hundreds to thousands of pharmacogenetic variants | Broad coverage of known variants | Limited for structural variation and rare alleles |
| **Targeted next-generation sequencing (NGS) panels** | Sequencing of pharmacogenes | Detects rare and novel variants | Bioinformatics complexity, homologous regions (*CYP2D6/2D7*) |
| **Exome / genome sequencing** | Broad, reusable data | Enables pre-emptive PGx from clinical sequencing | Requires specialized calling for *CYP2D6* and HLA |
| **Long-read sequencing** | Resolves structural variants and haplotypes | Accurately phases star alleles, hybrid genes | Cost, limited clinical adoption |
| **Copy-number assays (ddPCR, MLPA, qPCR)** | Determines gene copy number | Needed for *CYP2D6* duplications/deletions | Additional cost and complexity |
| **HLA typing** | Sequence-based typing, imputation, or allele-specific assays | Accurate high-resolution allele calls | Complex nomenclature; need for high resolution (for example, distinguish *15:02 from *15:xx) |
| **Phenotyping (enzyme activity, probe drugs)** | Direct functional measurement | Captures non-genetic influences | Invasive, time-consuming, limited availability (for example, TPMT enzyme assay, DPD activity) |

**Analytical pitfalls**

- **CYP2D6** is difficult: copy-number variation, pseudogene homology (*CYP2D7/8*), and hybrid alleles complicate calling.
- **Unphased data** make diplotype assignment ambiguous when multiple variants are present.
- **Rare and novel variants** are assigned "unknown function" and default treatment varies by lab.
- **Reference genome differences** (GRCh37 vs GRCh38) can lead to coordinate errors.
- **Lab-to-lab variation** in star-allele definitions and phenotype assignments necessitates adherence to PharmVar and CPIC standards.

#### PGx Testing and Reporting Workflow

```mermaid
flowchart TD
    A[Clinical indication or pre-emptive program] --> B[Consent and sample collection: blood or saliva]
    B --> C[DNA extraction and QC]
    C --> D[Genotyping or sequencing]
    D --> E[Variant calling: SNVs, indels, CNVs, HLA typing]
    E --> F[Star-allele / diplotype assignment: PharmVar definitions]
    F --> G[Phenotype assignment: CPIC/DPWG consensus terms]
    G --> H[Interpretive report with drug-specific recommendations]
    H --> I[Result stored as discrete data in EHR]
    I --> J[Clinical decision support at point of prescribing]
    J --> K[Prescriber action: drug choice, dose, monitoring]
    K --> L[Outcome tracking and periodic re-interpretation]
```

---

### Clinical Guidelines and Regulatory Landscape

| Resource | Role |
| --- | --- |
| **CPIC** (Clinical Pharmacogenetics Implementation Consortium) | Peer-reviewed gene–drug guidelines that assume test results are available and advise how to use them; assigns evidence levels (A, B, C, D) |
| **DPWG** (Dutch Pharmacogenetics Working Group) | Guidelines with therapeutic recommendations and levels of clinical relevance |
| **PharmGKB** | Knowledgebase with curated gene–drug annotations and clinical annotation levels (1A to 4) |
| **PharmVar** | Nomenclature repository for pharmacogene alleles |
| **FDA Table of Pharmacogenomic Biomarkers in Drug Labeling** | Lists drugs with biomarker information and categories (for example, testing required, recommended, actionable, informative) |
| **EMA / product information; national agencies** | Region-specific label statements and warnings |
| **CPNDS (Canada), RIGHT and PGRN (US), Ubiquitous Pharmacogenomics (U-PGx, Europe)** | Implementation networks and pilot programs |
| **CPIC, PharmGKB, and ClinGen** | Collectively support evidence review and interpretation |

**Evidence grading**

- CPIC evidence levels: **A** (preponderance of evidence is high, alternatives or dose changes recommended), **B** (moderate), **C** (optional, weak evidence), **D** (insufficient for recommendation).
- Recommendation strength: **strong**, **moderate**, or **optional**.

**Regulatory categories of gene–drug relationships (FDA)**: "Testing required," "Testing recommended," "Actionable PGx," and "Informative PGx" labeling categories reflect different levels of clinical expectation [Unverified: category names and definitions are periodically updated by regulators].

---

### Implementation in Clinical Practice

#### Reactive Versus Pre-emptive Testing

| Approach | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Reactive (point-of-care)** | Test ordered when a specific drug is being considered | Directly relevant; simple to justify | Delay in results; single-gene focus; repeated testing |
| **Pre-emptive (panel)** | Multigene panel done in advance; results stored for lifetime use | Results available at time of prescribing; cost-effective across many drugs | Requires infrastructure, CDS, education; some results may never be used |

Large institutions (for example, St. Jude Children's Research Hospital PG4KDS, Vanderbilt PREDICT, Mayo RIGHT, Genomic Medicine Implementation programs) show the feasibility of pre-emptive PGx.

#### Clinical Decision Support (CDS)

Effective implementation encodes PGx results as **structured, discrete data** (not PDF text) in the electronic health record to support:

- **Pre-test alerts**: suggest testing when a drug with a strong gene–drug interaction is ordered.
- **Post-test alerts**: fire when a prescriber orders an interacting drug for a patient with an actionable genotype.
- **Alert design principles**: reduce alert fatigue, present concise recommendations, include alternatives, and show evidence sources.
- **Interoperability standards**: HL7 FHIR Genomics, LOINC/SNOMED codes for PGx results, and standardized terminology for phenotype and star alleles.

#### Multidisciplinary Roles

- **Pharmacists** (clinical pharmacists, PGx specialists): interpret results, advise on therapy.
- **Physicians** across specialties: order tests and prescribe.
- **Genetic counselors**: counsel on implications for relatives, incidental findings, and privacy.
- **Laboratory geneticists and informaticians**: validate assays, maintain pipelines and CDS rules.
- **Pathologists and pharmacologists**: link to therapeutic drug monitoring.

#### Economic and Outcome Considerations

- **Cost-effectiveness** depends on genotype frequency, severity of the adverse outcome, availability and cost of alternative drugs, and test cost. High-value examples include *HLA-B*57:01* screening for abacavir and *HLA-B*15:02* screening for carbamazepine in high-prevalence populations.
- **Cost-effectiveness estimates** are often expressed as the incremental cost-effectiveness ratio (ICER):

$$ICER = \frac{C_{PGx} - C_{standard}}{E_{PGx} - E_{standard}}$$

where $C$ is cost and $E$ is effectiveness (often QALYs). Threshold values differ by health system.

- **Outcome measures**: reduction in ADRs, hospitalizations, treatment failure, time to therapeutic dose, patient satisfaction, and cost.

---

### Population Genetics, Equity, and Ethics

- **Ancestry bias**: the majority of PGx research and reference datasets derive from European ancestry cohorts, leading to underrepresentation of variants and lower predictive accuracy in other populations (for example, African-specific *CYP2D6* and *CYP2B6* variants, *G6PD* variants).
- **Avoiding race-based prescribing**: use genotype rather than self-reported race to guide therapy.
- **Rare variants and "unknown function" alleles**: expand with sequencing; functional assays and population data are necessary to interpret them.
- **Consent and data use**: PGx results are lifelong, may hint at ancestry or relatedness, and can be shared across care settings; policies for re-use and re-contact are needed.
- **Incidental genomic findings**: some PGx genes (for example, *RYR1*, *CACNA1S*, *G6PD*, *POLG*) also associate with disease susceptibility, requiring counseling before broad panel testing.
- **Discrimination concerns**: PGx data are typically less stigmatizing than disease-risk data, but privacy protections and regulations (GINA, GDPR, and others) remain relevant.
- **Access**: cost, reimbursement, laboratory availability, and workforce training determine equitable adoption, particularly in low- and middle-income countries where the burden of genotype-linked ADRs (for example, *G6PD* deficiency with antimalarials, *NAT2* with isoniazid) can be high.

---

### Limitations and Challenges

- **Evidence gaps**: randomized trial evidence of improved clinical outcomes exists for a limited set of gene–drug pairs; many recommendations derive from PK studies, observational data, and mechanistic plausibility.
- **Multifactorial determinants**: genotype explains only part of variability; phenoconversion, drug interactions, adherence, and disease-related factors modify effects.
- **Polygenic and multigene effects**: interplay among several genes (for example, *CYP2C9*, *VKORC1*, *CYP4F2* for warfarin) demands algorithms rather than single-gene rules.
- **Complex loci**: *CYP2D6*, HLA, and other regions with structural complexity challenge accurate genotyping.
- **Variant interpretation**: rare variants of uncertain function require functional studies; assignments can change as evidence accumulates.
- **Clinical decision support challenges**: alert fatigue, incomplete data integration, and provider education gaps.
- **Regulatory heterogeneity**: label statements, testing requirements, and reimbursement differ across countries.
- **Direct-to-consumer PGx**: report quality varies, and interpretations may not align with CPIC/DPWG guidance; results should be confirmed in clinical laboratories and reviewed by a knowledgeable clinician.

---

### Emerging Directions

- **Polygenic pharmacogenomic scores** integrating many variants to predict response (for example, statin LDL-lowering response); clinical validity is still under study.
- **Pharmacotranscriptomics and epigenomics**: expression QTLs, methylation, and microRNAs affecting drug metabolism [Inference: clinical translation is early].
- **Machine-learning models** combining genotype, clinical, and drug-interaction data to predict dose or toxicity.
- **Long-read and optical mapping** to resolve complex pharmacogene structures and phase star alleles.
- **Functional genomics** (saturation mutagenesis, deep mutational scanning of *CYP* and *TPMT/NUDT15* variants) to classify variants of uncertain function at scale.
- **Population-scale pre-emptive PGx programs** integrated with biobanks and national health systems (for example, U-PGx in Europe, All of Us in the U.S.).
- **Gene therapy and pharmacogenomic interplay**: immune response to vectors and drug metabolism differences.
- **Microbiome pharmacomicrobiomics**: gut bacterial metabolism of drugs (for example, digoxin inactivation by *Eggerthella lenta*), adding a non-human genomic layer to variability.
- **Pharmacovigilance**: linking large-scale biobank genotypes with ADR reporting to discover new gene–ADR associations.

---

### Worked Example: Interpreting a Multigene PGx Report

**Scenario**: A 58-year-old man with recent myocardial infarction and stent placement, depression, and gout has a pre-emptive PGx panel.

| Gene | Result | Phenotype |
| --- | --- | --- |
| *CYP2C19* | *1/*2 | Intermediate metabolizer |
| *CYP2D6* | *1/*4 | Normal metabolizer (activity score 1.0, per current CPIC terminology; older schemes labeled this intermediate) |
| *SLCO1B1* | c.521TT (*1/*1) | Normal function |
| *HLA-B*58:01* | Positive (one copy) | Increased risk of allopurinol hypersensitivity |
| *DPYD* | Reference | Normal DPD activity |
| *TPMT* | *1/*1 | Normal metabolizer |

**Interpretation and actions (illustrative)**

1. **Clopidogrel**: as a *CYP2C19* intermediate metabolizer after PCI for MI, consider an alternative P2Y12 inhibitor (ticagrelor or prasugrel) if no contraindications, per CPIC.
2. **Allopurinol**: *HLA-B*58:01* carriage warrants avoiding allopurinol and choosing an alternative urate-lowering therapy (for example, febuxostat, with cardiovascular risk considered given his MI history).
3. **Antidepressant selection**: if an SSRI such as citalopram is used, the *CYP2C19* intermediate status may modestly increase exposure; standard dosing with monitoring is typically appropriate, with dose adjustments per CPIC for poor metabolizers. Codeine or tramadol would be usable from a *CYP2D6* standpoint (normal function).
4. **Statin**: normal *SLCO1B1* function supports standard statin dosing without genotype-based restriction.
5. **Fluoropyrimidines or thiopurines** (if needed in future): normal *DPYD* and *TPMT* support standard dosing.
6. **Record** all results as discrete data in the EHR for future prescribing and counsel the patient about carrying a wallet card or portal summary.

[Unverified: therapeutic recommendations are illustrative and must be individualized using current CPIC/DPWG guidance, drug labeling, and clinical assessment.]

---

### Conclusion

Pharmacogenomics translates inherited variation in drug-metabolizing enzymes, transporters, drug targets, and immune-response genes into actionable guidance for drug selection and dosing. Well-established gene–drug pairs (*HLA-B*57:01*–abacavir, *DPYD*–fluoropyrimidines, *TPMT/NUDT15*–thiopurines, *CYP2C19*–clopidogrel, *CYP2D6*–codeine, *SLCO1B1*–simvastatin, *G6PD*–rasburicase) illustrate clinical value, while other associations still need stronger outcome evidence. Successful implementation depends on accurate genotyping (including complex loci such as *CYP2D6* and HLA), standardized genotype-to-phenotype translation (PharmVar, CPIC, DPWG), robust clinical decision support, multidisciplinary education, and attention to equity and ancestry representation. Pre-emptive panel testing, long-read and functional genomics, polygenic approaches, and integration with biobanks and health-system data promise to expand PGx from a niche tool to a routine element of precision prescribing.

**Related Topics**

- Cytochrome P450 enzymology and drug–drug interactions
- HLA genetics and immune-mediated adverse drug reactions
- CPIC and DPWG guideline development and evidence grading
- Clinical decision support and FHIR Genomics for PGx
- Warfarin pharmacogenetic dosing algorithms and clinical trials
- Oncology pharmacogenomics: germline and somatic biomarkers
- Pharmacogenomics in psychiatry and neurology
- Functional genomics for pharmacogene variant classification
- Population diversity, equity, and ancestry-aware PGx
- Pharmacoeconomics of genotype-guided therapy
- Pharmacomicrobiomics and non-genetic modifiers of drug response
- Polygenic scores for drug response prediction