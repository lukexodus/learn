## Pharmacogenomics


Pharmacogenomics (PGx) is the study of how variation in the genome influences drug response, including efficacy, dose requirement, and risk of adverse reactions. It applies germline (and, in oncology, somatic) genetic information to select the right drug and dose for the right patient. Pharmacogenetics traditionally refers to single gene-drug interactions, while pharmacogenomics refers to genome-wide or multigene approaches, although the two terms are often used interchangeably. This reference covers the pharmacological foundations, genes and variant classes, nomenclature, phenotype translation, major gene-drug pairs, laboratory methods, bioinformatics, clinical guidelines, implementation, statistics, ancestry and equity, regulation, and ethics.

### Scope and Definitions

**Key Points**

- **Pharmacokinetics (PK)**: what the body does to a drug, covering absorption, distribution, metabolism, and excretion (ADME). Most clinically actionable PGx variation affects metabolism and transport.
- **Pharmacodynamics (PD)**: what the drug does to the body, including target binding, signaling, and downstream effects. PD variation involves drug targets, receptors, and pathway genes (for example *VKORC1*, *ADRB1*, *OPRM1*).
- **Pharmacogenetic (PGx) phenotype**: a predicted or measured drug-processing category (for example, poor, intermediate, normal, rapid, or ultrarapid metabolizer) derived from genotype.
- **Prodrug**: an inactive compound that requires metabolic activation (for example clopidogrel via *CYP2C19*, codeine via *CYP2D6*). Reduced enzyme function lowers efficacy.
- **Active drug cleared by metabolism**: reduced enzyme function raises exposure and toxicity risk (for example thiopurines via *TPMT*, fluoropyrimidines via *DPYD*).
- **Immunogenetic adverse reactions**: severe, typically idiosyncratic hypersensitivity linked to specific HLA alleles (for example *HLA-B*57:01* with abacavir).
- **Germline versus somatic PGx**: germline variants are inherited and present in all cells, and they affect drug disposition and some toxicities. Somatic tumor variants predict response to targeted therapy and are covered under precision oncology.
- **Pre-emptive versus reactive testing**: pre-emptive testing genotypes a panel in advance and stores results for future prescribing, whereas reactive testing is ordered at the time a drug is prescribed.

### Historical Development

| Period | Milestone |
| --- | --- |
| 1950s | Observations of hemolysis after primaquine linked to G6PD deficiency; prolonged paralysis after succinylcholine linked to atypical plasma cholinesterase; isoniazid neuropathy linked to slow acetylation (*NAT2*) |
| 1957–1959 | Motulsky and Vogel proposed and named the field of pharmacogenetics |
| 1970s–1980s | Debrisoquine and sparteine polymorphism described, leading to the discovery of *CYP2D6* variation |
| 1990s | Molecular genotyping of *TPMT*, *CYP2C9*, *CYP2C19*; *HLA* associations recognized |
| 2000s | Human Genome Project and HapMap enabled genome-wide approaches; *HLA-B*57:01* screening for abacavir became standard; FDA labels began adding PGx information |
| 2009–present | Consortia (PharmGKB, CPIC, DPWG) standardized evidence curation and dosing guidelines; pre-emptive panel programs emerged; next-generation sequencing and long-read methods improved coverage of complex loci |

### Pharmacological Foundations

**Drug disposition pathway**

```mermaid
flowchart LR
    A["Dose administered"] --> B["Absorption (intestinal transporters, first-pass metabolism)"]
    B --> C["Distribution (plasma proteins, tissue transporters)"]
    C --> D["Metabolism: Phase I (CYP450) and Phase II (UGT, TPMT, NAT2, GST)"]
    D --> E["Excretion (renal and biliary transporters)"]
    C --> F["Target engagement (receptors, enzymes, ion channels)"]
    F --> G["Clinical effect or toxicity"]
    H["Genetic variation"] -.-> B
    H -.-> D
    H -.-> E
    H -.-> F
```

**Phases of drug metabolism**

| Phase | Reaction Types | Key Enzymes |
| --- | --- | --- |
| Phase I (functionalization) | Oxidation, reduction, hydrolysis | Cytochrome P450 (CYP) enzymes, DPYD, esterases (for example CES1) |
| Phase II (conjugation) | Glucuronidation, sulfation, methylation, acetylation, glutathione conjugation | UGT1A1, TPMT, COMT, NAT2, GSTs, SULTs |
| Transport (sometimes called phase 0 and III) | Uptake and efflux across membranes | SLCO1B1 (OATP1B1), ABCB1 (P-glycoprotein), ABCG2 (BCRP), SLC22A1 |

**Basic PK relationships**

For a drug cleared by a single pathway with first-order elimination, the steady-state average plasma concentration under repeated dosing is:

$$C_{ss,avg}=\frac{F\cdot D}{CL\cdot\tau}$$

Here $F$ is bioavailability, $D$ is dose, $CL$ is clearance, and $\tau$ is the dosing interval. If a genetic variant lowers clearance, concentration rises proportionally unless the dose is adjusted. The area under the concentration-time curve satisfies:

$$AUC=\frac{F\cdot D}{CL}$$

The half-life depends on clearance and volume of distribution ($V_d$):

$$t_{1/2}=\frac{0.693\,V_d}{CL}$$

**Fraction metabolized and contribution of a polymorphic pathway.** If a fraction $f_m$ of a drug is cleared via a polymorphic enzyme, and the enzyme's activity relative to normal is $a$, then total clearance relative to normal is approximately:

$$\frac{CL}{CL_{normal}}=(1-f_m)+f_m\cdot a$$

**Example**

A drug has $f_m=0.80$ via a polymorphic enzyme. Calculate the relative exposure (AUC) for individuals with activity $a=1.0$ (normal), $0.5$ (intermediate), and $0$ (poor), assuming the dose and other factors are unchanged.

```python
def relative_auc(f_m, activity):
    cl_rel = (1 - f_m) + f_m * activity
    return 1 / cl_rel

for label, a in [("Normal", 1.0), ("Intermediate", 0.5), ("Poor", 0.0)]:
    print(f"{label:12s} activity={a:.1f}  relative AUC={relative_auc(0.80, a):.2f}")
```

**Output**

```text
Normal       activity=1.0  relative AUC=1.00
Intermediate activity=0.5  relative AUC=1.67
Poor         activity=0.0  relative AUC=5.00
```

This shows why a gene responsible for most clearance of a drug (high $f_m$) has large consequences for exposure, while a minor pathway has little effect. The model is a simplification that ignores nonlinear kinetics, alternative pathways that may be induced, and drug-drug interactions.

### Classes of Pharmacogenomic Variation

| Variant Class | Description | Example |
| --- | --- | --- |
| Single-nucleotide variants (SNVs) | Substitution of one base | *CYP2C19*2* (c.681G>A, a splicing defect), *CYP2C19*17* (promoter variant increasing expression) |
| Small insertions and deletions | Frameshifts and in-frame changes | *CYP2D6*3* (single-base deletion), *UGT1A1*28* (extra TA repeat in the promoter, i.e., TA7) |
| Copy-number variation | Gene deletions and duplications | *CYP2D6*5* (whole-gene deletion), *CYP2D6* duplications that cause ultrarapid metabolism |
| Structural and hybrid alleles | Gene-pseudogene fusions or conversions | *CYP2D6/CYP2D7* hybrids; *CYP2D6*36* gene conversion |
| HLA alleles | Variation in antigen-presenting molecules | *HLA-B*57:01*, *HLA-B*15:02*, *HLA-B*58:01*, *HLA-A*31:01* |
| Regulatory variants | Variants altering expression or splicing | *VKORC1* c.-1639G>A (promoter) |
| Haplotypes (star alleles) | Combinations of variants on one chromosome that define function | *CYP2C9*2*, *CYP2C9*3* |

### Nomenclature and Allele Definitions

- **Star (*) allele nomenclature**: haplotypes of a pharmacogene are named with an asterisk and a number (for example *CYP2C19*2*). The reference or wild-type allele is typically *1, and sub-alleles use suffixes (for example *1A, *2B). A **diplotype** is the pair of alleles in an individual (for example *CYP2C19*1/*2*).
- **PharmVar** (the Pharmacogene Variation Consortium) is the central repository that curates star-allele definitions for CYP genes and a growing list of other pharmacogenes.
- **rsID and HGVS**: individual variants are also described by dbSNP identifiers (for example rs4244285) and HGVS nomenclature (for example NM_000769.4:c.681G>A for *CYP2C19*2*). Transcript versions can differ among resources.
- **HLA nomenclature** uses a gene name followed by colon-separated fields indicating allele group, specific protein, and (optionally) synonymous and noncoding differences (for example *HLA-B*57:01*).
- **Ambiguity**: unphased data can leave multiple diplotypes possible. Laboratories should report how they resolve or flag ambiguity.

### Genotype-to-Phenotype Translation

A central PGx task is converting a diplotype into a predicted phenotype. For many CYP genes, each allele is assigned a function (normal, decreased, no function, or increased), and an **activity score** is computed.

**Activity score (AS)**: allele activity values are summed across the two alleles. Common convention: normal-function allele = 1, decreased-function allele = 0.5 (or another assigned fraction), no-function allele = 0. Multiple copies add. A representative classification for *CYP2D6* (current CPIC and consortium harmonized conventions should be consulted, as score-to-phenotype cutoffs have been refined over time):

| Activity Score | Predicted Phenotype (Illustrative) |
| --- | --- |
| 0 | Poor metabolizer |
| >0 to <1.25 | Intermediate metabolizer |
| 1.25 to ≤2.25 | Normal metabolizer |
| >2.25 | Ultrarapid metabolizer |

Where gene copy-number and activity values may differ among versions, check the latest guideline tables.

**Standardized phenotype terms** (from consensus terminology): ultrarapid metabolizer (UM), rapid metabolizer (RM), normal metabolizer (NM), intermediate metabolizer (IM), poor metabolizer (PM). Transporter genes use "increased," "normal," "decreased," and "poor" function, and some genes use different terms (for example, for *DPYD*, activity-score-based categories).

**Example**

Compute a *CYP2D6* activity score for three diplotypes using illustrative allele values (*1 = 1.0, *2 = 1.0, *4 = 0, *10 = 0.25, *41 = 0.5; *1xN denotes N copies of *1). Verify against a current reference table before clinical use.

```python
allele_values = {"*1": 1.0, "*2": 1.0, "*4": 0.0, "*10": 0.25, "*41": 0.5}

def activity_score(allele1, allele2, copies1=1, copies2=1):
    return allele_values[allele1] * copies1 + allele_values[allele2] * copies2

def phenotype(score):
    if score == 0:
        return "Poor"
    if score < 1.25:
        return "Intermediate"
    if score <= 2.25:
        return "Normal"
    return "Ultrarapid"

cases = [
    ("*1", "*4", 1, 1),    # *1/*4
    ("*4", "*4", 1, 1),    # *4/*4
    ("*1", "*2", 2, 1),    # *1x2/*2 (duplication)
    ("*1", "*2", 3, 1),    # *1x3/*2
]
for a1, a2, c1, c2 in cases:
    s = activity_score(a1, a2, c1, c2)
    print(f"{a1}x{c1}/{a2}x{c2}: AS={s:.2f} -> {phenotype(s)}")
```

**Output**

```text
*1x1/*4x1: AS=1.00 -> Intermediate
*4x1/*4x1: AS=0.00 -> Poor
*1x2/*2x1: AS=3.00 -> Ultrarapid
*1x3/*2x1: AS=4.00 -> Ultrarapid
```

Phenotype prediction from genotype is imperfect. Drug interactions (**phenoconversion**, for example paroxetine or fluoxetine inhibiting *CYP2D6* in a genotypic normal metabolizer), liver function, age, and other genes can change the actual metabolic phenotype.

### Major Pharmacogenes and Gene-Drug Pairs

The tables below summarize widely recognized, guideline-supported associations. Exact recommendations, evidence levels, and drug lists are updated regularly by CPIC, DPWG, and regulators. Verify current guidance before clinical use.

**Cytochrome P450 genes**

| Gene | Substrates (Examples) | Clinical Effect | Representative Action |
| --- | --- | --- | --- |
| *CYP2D6* | Codeine, tramadol, tamoxifen, many antidepressants (amitriptyline, nortriptyline, paroxetine), antipsychotics, atomoxetine, ondansetron | UMs produce excess morphine from codeine (toxicity, including respiratory depression); PMs get little analgesia and reduced tamoxifen activation (endoxifen) | Avoid codeine and tramadol in UMs and PMs; consider alternatives or dose changes for tricyclics |
| *CYP2C19* | Clopidogrel, citalopram and escitalopram, sertraline, voriconazole, PPIs (omeprazole), tricyclics | PMs and IMs have reduced clopidogrel activation, with higher risk of cardiovascular events; UMs may have lower exposure to some SSRIs and PPIs | Consider prasugrel or ticagrelor in PMs and IMs with acute coronary syndrome or PCI (when no contraindication); dose adjustments for SSRIs and voriconazole |
| *CYP2C9* | Warfarin, phenytoin, NSAIDs (celecoxib, flurbiprofen, piroxicam), siponimod | Reduced function raises exposure and bleeding or toxicity risk | Lower warfarin starting dose; dose reduction for phenytoin and NSAIDs in PMs; siponimod contraindicated in *3/*3 |
| *CYP3A5* | Tacrolimus | Expressers (*1 carriers) need higher doses to reach target trough levels | Increase starting tacrolimus dose in expressers |
| *CYP2B6* | Efavirenz, methadone | Decreased function raises efavirenz exposure and neuropsychiatric effects | Consider dose reduction of efavirenz |
| *CYP4F2* | Warfarin | Minor effect on dose requirement | Included in some dosing algorithms |

**Other metabolic enzymes**

| Gene | Substrates | Clinical Effect | Representative Action |
| --- | --- | --- | --- |
| *TPMT* | Azathioprine, mercaptopurine, thioguanine | Low or absent activity causes accumulation of thioguanine nucleotides, leading to severe myelosuppression | Substantial dose reduction in PMs; reduced starting doses in IMs, titrated to tolerance |
| *NUDT15* | Thiopurines | Decreased function (particularly common in East Asian and Hispanic populations) raises myelosuppression risk | Dose reduction guided by phenotype (CPIC guidance covers TPMT and NUDT15 together) |
| *DPYD* | Fluorouracil, capecitabine | Decreased DPD activity causes severe or fatal toxicity (mucositis, neutropenia, neurotoxicity) | Reduced starting dose (for example 50% for IMs by activity score) or avoidance in PMs; follow current guideline |
| *UGT1A1* | Irinotecan, atazanavir, belinostat, others | *UGT1A1*28/*28* reduces glucuronidation of SN-38 (irinotecan's active metabolite), raising neutropenia and diarrhea risk; also underlies Gilbert syndrome | Consider dose reduction or alternatives; atazanavir causes benign hyperbilirubinemia in PMs |
| *NAT2* | Isoniazid, hydralazine, procainamide, sulfonamides | Slow acetylators have higher drug exposure and toxicity risk (for example isoniazid neuropathy and hepatotoxicity) | Dose adjustments considered in some settings |
| *G6PD* | Rasburicase, primaquine, dapsone, tafenoquine, methylene blue, others | G6PD deficiency (X-linked) causes oxidative hemolysis | Test before use; avoid contraindicated drugs |
| *COMT* | Catecholamine-related drugs | Variable effect; limited clinical-grade evidence for most uses | Research use predominantly |
| *CYP3A4* | Numerous drugs | Few clearly actionable common variants; most variation comes from drug interactions and induction | Mainly managed through interaction screening |

**Transporters and others**

| Gene | Drug | Effect | Representative Action |
| --- | --- | --- | --- |
| *SLCO1B1* | Simvastatin and other statins | Decreased function (for example c.521T>C, *5) increases statin exposure and myopathy risk | Lower simvastatin dose or choose an alternative statin |
| *ABCG2* | Rosuvastatin, allopurinol | Decreased function raises rosuvastatin exposure | Consider dose limits for rosuvastatin |
| *VKORC1* | Warfarin | The promoter variant c.-1639G>A reduces expression, lowering the dose needed | Included in dosing algorithms with *CYP2C9* |
| *RYR1*, *CACNA1S* | Volatile anesthetics, succinylcholine | Variants are associated with malignant hyperthermia susceptibility | Avoid triggering agents in susceptible individuals |
| *CFTR* | Ivacaftor and related CFTR modulators | Drug eligibility is determined by specific variant classes | Variant-specific indications on labels |
| *IFNL3 (IL28B)* | Peginterferon-based hepatitis C therapy | Association with response; clinical relevance declined with direct-acting antivirals | Largely historical |
| *MT-RNR1* | Aminoglycosides | Certain mitochondrial variants (for example m.1555A>G) confer high risk of ototoxicity | Avoid aminoglycosides when possible |
| *POLG* | Valproic acid | Pathogenic *POLG* variants increase risk of liver failure | Avoid valproate in known *POLG*-related disease |
| *OTC*, *UGT* and others | Valproate (urea-cycle disorders) | Metabolic susceptibility | Clinical screening plus targeted testing |

**HLA-associated hypersensitivity**

| Allele | Drug | Reaction | Notes |
| --- | --- | --- | --- |
| *HLA-B*57:01* | Abacavir | Hypersensitivity syndrome | Screening is standard of care before abacavir; negative predictive value is very high |
| *HLA-B*15:02* | Carbamazepine, oxcarbazepine (and phenytoin, with weaker evidence) | Stevens-Johnson syndrome and toxic epidermal necrolysis | Strongest in several Southeast and East Asian populations; testing recommended before carbamazepine in at-risk ancestries |
| *HLA-A*31:01* | Carbamazepine | Hypersensitivity reactions, including DRESS, across multiple ancestries | Used alongside *HLA-B*15:02* |
| *HLA-B*58:01* | Allopurinol | Severe cutaneous adverse reactions | Higher allele frequency in some Asian and African ancestries; screening recommended in higher-risk groups |
| *HLA-B*13:01* | Dapsone | Hypersensitivity (DRESS) | Reported mainly in Asian populations |
| *HLA-B*15:02*, others | Fosphenytoin and phenytoin | Severe cutaneous reactions (with *CYP2C9* effects on exposure) | CPIC guidance addresses both |

**Pharmacodynamic and target genes (examples)**

- *VKORC1* (warfarin target) and *F5* (factor V Leiden) in thrombosis risk contexts.
- *ADRB1*, *ADRB2*, and *GRK5* variants have been studied in beta-blocker and beta-agonist response, with limited clinical adoption.
- *OPRM1* (mu-opioid receptor) variants have been studied for opioid response, with weak or inconsistent evidence.
- *HTR2A* and *SLC6A4* variants have been studied for antidepressant response, with limited clinical validity.
- *CHRNA5/A3/B4* is associated with nicotine dependence phenotypes.
- *APOE* has uncertain direct drug-response utility, but is relevant to certain immunotherapy trial eligibility and adverse events [Unverified for general clinical use].

### Warfarin Pharmacogenomic Dosing

Warfarin has a narrow therapeutic index, large interindividual dose variation, and well-characterized genetic contributors: *CYP2C9* (clearance of S-warfarin), *VKORC1* (drug target expression), and, to a lesser extent, *CYP4F2*. Genotype-guided dosing algorithms (for example the IWPC algorithm and the Gage algorithm) combine genotype with clinical variables.

**Structure of a typical dosing model**

$$\sqrt{\text{weekly dose (mg)}}=\beta_0+\beta_1\,\text{age}+\beta_2\,\text{height}+\beta_3\,\text{weight}+\beta_4\,\text{(VKORC1 genotype)}+\beta_5\,\text{(CYP2C9 genotype)}+\beta_6\,\text{(race)}+\beta_7\,\text{(amiodarone)}+\dots$$

Coefficients vary by algorithm. Clinical use relies on validated calculators rather than hand-derived estimates.

**Evidence summary.** Randomized trials of genotype-guided warfarin dosing produced mixed results. Some trials (for example, those using a genotype-guided approach with frequent INR monitoring in a well-controlled setting) found no overall benefit in time in therapeutic range, while others, particularly the European EU-PACT trial for acenocoumarol and phenprocoumon-treated patients and warfarin populations in specific settings, found improved time in range or fewer excessive INR values. The benefit appears larger in patients with variant genotypes and in settings with less intensive INR monitoring. Guidelines therefore differ in their strength of recommendation. Results may vary by population, algorithm, and trial design.

### Clopidogrel and CYP2C19

Clopidogrel is a prodrug that requires *CYP2C19*-mediated bioactivation. Carriers of loss-of-function alleles (*2, *3) have reduced platelet inhibition and higher rates of major adverse cardiovascular events after percutaneous coronary intervention with stenting.

| *CYP2C19* Phenotype | Example Diplotypes | Implication |
| --- | --- | --- |
| Ultrarapid | *17/*17 | Increased activation (possible higher bleeding risk, evidence limited) |
| Rapid | *1/*17 | Normal or slightly increased activation |
| Normal | *1/*1 | Standard response |
| Intermediate | *1/*2, *1/*3, *2/*17 | Reduced active metabolite exposure and platelet inhibition |
| Poor | *2/*2, *2/*3, *3/*3 | Substantially reduced response |

Guidelines recommend considering alternative P2Y12 inhibitors (prasugrel or ticagrelor) for intermediate and poor metabolizers with acute coronary syndrome or undergoing PCI, unless contraindicated. Recommendations for other indications (for example, stroke) have differed by guideline body and by trial evidence, and the East Asian population has a high frequency of loss-of-function alleles (the clinical effect has been studied in trials such as CHANCE-2 for minor stroke).

### Opioids and CYP2D6

Codeine is converted by *CYP2D6* to morphine. Tramadol is converted to the more potent mu-opioid agonist O-desmethyltramadol. Ultrarapid metabolizers can have life-threatening toxicity, including after codeine given to breastfeeding mothers or to children after tonsillectomy, and regulators have issued warnings restricting use in children. Poor metabolizers may have inadequate analgesia.

**Example**

Estimate the relative morphine formation from codeine across *CYP2D6* categories using a simplified proportional model in which morphine formation scales with the activity score, with a 10% baseline pathway in poor metabolizers from non-CYP2D6 mechanisms (an illustrative simplification, not clinical data):

```python
def relative_morphine(activity_score, baseline=0.10):
    # Normal metabolizer (AS=2) normalized to 1.0
    return baseline + (1 - baseline) * (activity_score / 2.0)

for label, score in [("Poor", 0.0), ("Intermediate", 1.0), ("Normal", 2.0), ("Ultrarapid", 3.0)]:
    print(f"{label:13s} AS={score:.1f}  relative morphine formation={relative_morphine(score):.2f}")
```

**Output**

```text
Poor          AS=0.0  relative morphine formation=0.10
Intermediate  AS=1.0  relative morphine formation=0.55
Normal        AS=2.0  relative morphine formation=1.00
Ultrarapid    AS=3.0  relative morphine formation=1.45
```

Real data show nonlinear relationships and wide variability, so the model illustrates direction rather than magnitude.

### Psychiatric and Neurological Drugs

- **Antidepressants**: *CYP2D6* and *CYP2C19* genotypes influence exposure to many SSRIs and tricyclic antidepressants. CPIC provides dosing guidance for several, with the strongest evidence for tricyclics, citalopram, escitalopram, and sertraline in specific phenotypes. The clinical utility of multigene commercial "psychiatric panels" for selecting among antidepressants has been debated. Some trials report modest improvements in remission, while evidence overall is mixed and depends on the comparator and design [Unverified for any specific commercial panel].
- **Antipsychotics**: *CYP2D6* affects exposure to aripiprazole, risperidone, and others, and labels may recommend dose changes in poor metabolizers.
- **Antiepileptic drugs**: *HLA-B*15:02* and *HLA-A*31:01* for carbamazepine; *CYP2C9* and *HLA-B* for phenytoin; *POLG* for valproate.
- **ADHD medications**: *CYP2D6* affects atomoxetine exposure.
- **Tetrabenazine, deutetrabenazine, and valbenazine**: *CYP2D6* genotype guides dose limits.

### Oncology Pharmacogenomics

Oncology involves both germline and somatic PGx:

| Domain | Gene | Drug | Role |
| --- | --- | --- | --- |
| Germline toxicity | *DPYD* | Fluoropyrimidines | Severe toxicity risk |
| Germline toxicity | *TPMT*, *NUDT15* | Thiopurines (leukemia maintenance) | Myelosuppression risk |
| Germline toxicity | *UGT1A1* | Irinotecan, belinostat, sacituzumab govitecan | Neutropenia risk |
| Germline activation | *CYP2D6* | Tamoxifen | Conversion to endoxifen; evidence on clinical outcome is inconsistent, and guidelines differ |
| Somatic predictive | *EGFR*, *ALK*, *ROS1*, *BRAF*, *KRAS*, *HER2 (ERBB2)* and others | Targeted therapies | Variant-specific eligibility |
| Somatic predictive | *BRCA1/2* (germline and somatic), HRD status | PARP inhibitors | Eligibility based on variant or genomic scar |
| Somatic predictive | MSI-high or mismatch repair deficiency, tumor mutational burden | Immune checkpoint inhibitors | Pan-tumor biomarkers |

**Key Points**

- Somatic and germline contexts differ: a tumor variant is analyzed in tumor tissue or circulating tumor DNA, whereas germline PGx uses blood or saliva DNA.
- Tumor sequencing can incidentally reveal germline variants, requiring counseling and confirmation.
- Tumors can acquire resistance variants (for example, *EGFR* T790M), which directs subsequent therapy.

### Immunogenetics and Transplant Pharmacogenomics

- **Tacrolimus and *CYP3A5***: expressers (carriers of *1) typically need higher starting doses to reach trough targets, while non-expressers (*3/*3, the most common genotype in people of European ancestry) are the reference for dosing guidance.
- **Thiopurines in inflammatory bowel disease**: *TPMT* and *NUDT15* testing before azathioprine reduces severe myelosuppression.
- **Mycophenolate, cyclosporine, sirolimus**: some PGx associations are reported (for example *UGT1A9*, *ABCB1*), but guidelines are less established.

### Infectious Disease Pharmacogenomics

| Gene | Drug | Effect |
| --- | --- | --- |
| *HLA-B*57:01* | Abacavir | Hypersensitivity (screening standard of care) |
| *CYP2B6* | Efavirenz | Higher exposure and neuropsychiatric effects in slow metabolizers |
| *UGT1A1* | Atazanavir, dolutegravir (minor) | Hyperbilirubinemia with atazanavir |
| *G6PD* | Primaquine, tafenoquine, dapsone | Hemolysis risk |
| *NAT2* | Isoniazid | Slow acetylation increases toxicity risk |
| *CYP2C19* | Voriconazole | Dose adjustments or alternative azoles depending on phenotype |
| *MT-RNR1* | Aminoglycosides | Ototoxicity risk |
| *IFNL3* | Peginterferon (hepatitis C) | Historical response association |

### Cardiovascular and Metabolic Drugs

| Gene | Drug | Effect |
| --- | --- | --- |
| *CYP2C19* | Clopidogrel | Activation (see above) |
| *CYP2C9*, *VKORC1*, *CYP4F2* | Warfarin | Dose requirement |
| *SLCO1B1* | Statins | Myopathy risk (especially simvastatin) |
| *CYP2D6* | Metoprolol, propafenone, flecainide | Exposure differences; labels may recommend caution or dose changes |
| *LPA*, *ABCG2*, *CYP3A5* | Various | Variable evidence |
| *CYP2C9* | Sulfonylureas, losartan | Exposure effects in poor metabolizers (evidence level varies) |
| *HLA-B*58:01* | Allopurinol | Severe cutaneous reactions |
| *G6PD* | Rasburicase | Hemolysis risk |

### Laboratory Methods for Pharmacogenomic Testing

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Targeted genotyping arrays | Probe-based detection of predefined variants (for example, PharmacoScan-style content) | Cost-efficient, high throughput, supports many pharmacogenes | Detects only included variants; rare and novel variants are missed; copy-number detection limited |
| Real-time PCR (TaqMan) allelic discrimination | Allele-specific fluorescent probes | Rapid, low cost, good for few variants | Targeted only |
| MALDI-TOF mass spectrometry (for example, primer-extension methods) | Mass detection of extension products | Multiplexed targeted detection | Targeted |
| Copy-number assays (qPCR, ddPCR, MLPA) | Quantify gene copy number | Needed for *CYP2D6*, *SMN1*-like loci | Specialized design for hybrid alleles |
| Sanger sequencing | Direct sequencing | Gold standard for confirmation of defined variants | Low throughput; copy number not resolved |
| Targeted next-generation sequencing (NGS) | Capture or amplicon panels | Detects rare and novel variants and many star alleles | Homology issues; calling pipelines need validation |
| Exome and genome sequencing | Broad sequencing | Captures all pharmacogene variants, including rare ones | Complex loci (*CYP2D6*, HLA) need specialized callers |
| Long-read sequencing | Reads spanning complex loci | Resolves *CYP2D6* hybrids and phase | Evolving clinical validation, higher cost |
| HLA typing (sequence-specific oligonucleotide, sequence-based, NGS) | Resolve allele-level HLA type | Required for HLA associations | Some tests detect a specific allele (for example *HLA-B*57:01*) and others give full typing |
| Enzyme activity assays | Measure enzyme function directly | Direct phenotypic assessment (for example G6PD quantitative testing, TPMT activity) | Affected by transfusion and acute conditions |
| Therapeutic drug monitoring and phenotyping probes | Measure drug or metabolite concentrations | Reflects actual exposure, including interactions | Requires samples at appropriate times |

**Key Points**

- **Complex loci**: *CYP2D6* has a nearby pseudogene (*CYP2D7*), frequent structural rearrangements, and many alleles, which makes it the most technically challenging common pharmacogene. Short-read pipelines use dedicated tools to resolve copy number and hybrid alleles.
- **Coverage of variants**: array-based panels typically include common, well-characterized alleles. Their definition of "normal" reflects that only tested variants were absent, which leaves a residual possibility of untested variants. This is especially relevant for non-European ancestries, where population-specific variants may not be included.
- **Specimens**: whole blood, saliva, or buccal swab. Post-transplant and post-transfusion samples can cause genotype discrepancies.

### Bioinformatics and Computational Approaches

Typical NGS-based PGx analysis steps:

1. Alignment of reads to a reference genome (GRCh37 or GRCh38).
2. Variant calling for SNVs and indels, plus copy-number and structural analysis for complex genes.
3. Haplotype phasing (statistical or read-backed) to define star alleles.
4. Star-allele calling using defined allele-definition tables (for example from PharmVar).
5. Diplotype-to-phenotype translation with guideline tables (for example CPIC).
6. Clinical annotation and reporting with drug-specific recommendations.

**Representative tools (non-exhaustive; features and versions change)**

| Tool | Purpose |
| --- | --- |
| Stargazer, Aldy, Cyrius, PharmCAT, StellarPGx, PyPGx | Star-allele calling from NGS data, including structural variation for genes like *CYP2D6* |
| PharmCAT | Takes a VCF and produces phenotype and guideline-based annotation using PharmVar and CPIC data |
| OptiType, HLA*LA, T1K, and similar | HLA typing from sequencing data |
| CPIC and PharmGKB APIs | Programmatic access to guideline and annotation content |

**Example**

A simplified sketch of mapping a *CYP2C19* diplotype to a phenotype and drug recommendation. The tables are illustrative and must be replaced by current guideline content in real systems.

```python
function_map = {
    "*1": "normal", "*2": "none", "*3": "none", "*17": "increased"
}
score = {"normal": 1.0, "none": 0.0, "increased": 1.5}  # illustrative scoring

def cyp2c19_phenotype(a1, a2):
    f1, f2 = function_map[a1], function_map[a2]
    # Simplified rules for illustration only
    if f1 == "none" and f2 == "none":
        return "Poor"
    if "none" in (f1, f2) and "increased" in (f1, f2):
        return "Intermediate"
    if "none" in (f1, f2):
        return "Intermediate"
    if f1 == "increased" and f2 == "increased":
        return "Ultrarapid"
    if "increased" in (f1, f2):
        return "Rapid"
    return "Normal"

for pair in [("*1","*1"), ("*1","*2"), ("*2","*2"), ("*1","*17"), ("*17","*17"), ("*2","*17")]:
    print("/".join(pair), "->", cyp2c19_phenotype(*pair))
```

**Output**

```text
*1/*1 -> Normal
*1/*2 -> Intermediate
*2/*2 -> Poor
*1/*17 -> Rapid
*17/*17 -> Ultrarapid
*2/*17 -> Intermediate
```

### Clinical Guidelines and Knowledge Resources

| Resource | Role |
| --- | --- |
| **PharmGKB** | Knowledge base curating gene-drug annotations, pathways, and clinical annotations, with evidence levels |
| **CPIC (Clinical Pharmacogenetics Implementation Consortium)** | Peer-reviewed, freely available guidelines that translate genotype results into prescribing actions. CPIC assumes genotype results are already available and does not itself recommend whether to test |
| **DPWG (Dutch Pharmacogenetics Working Group)** | Guidelines and therapeutic recommendations, integrated in Dutch medication surveillance systems |
| **PharmVar** | Star-allele definitions and nomenclature for pharmacogenes |
| **FDA Table of Pharmacogenetic Associations and drug labels** | Regulatory listing of gene-drug pairs and label statements, with categories such as testing required, recommended, actionable, or informative |
| **EMA and other regulator labels, CPNDS (Canada), RNPGx (France) and others** | Regional guidance |
| **ClinGen** | Gene-disease and variant curation, including pharmacogenomic-related working groups |
| **CPIC/PharmGKB evidence levels** | Graded levels (for example, 1A through 4) reflect strength of evidence for gene-drug associations |

**CPIC recommendation strength.** CPIC assigns recommendation strengths such as strong, moderate, optional, or no recommendation, and evaluates the quality of evidence. Different guideline bodies can differ in whether and how to act, so institutions typically choose a primary source and document their policy.

### Clinical Implementation

```mermaid
flowchart TD
    A["Clinical indication or pre-emptive program"] --> B["Informed consent and sample collection"]
    B --> C["Laboratory genotyping or sequencing"]
    C --> D["Star-allele calling and diplotype assignment"]
    D --> E["Phenotype translation using guideline tables"]
    E --> F["Report: genotype, phenotype, gene-drug interpretation"]
    F --> G["Result stored discretely in the electronic health record"]
    G --> H["Clinical decision support alerts at order entry"]
    H --> I["Prescriber action: dose change, alternative drug, monitoring"]
    I --> J["Outcome tracking, reanalysis, and guideline updates"]
```

**Components of a successful program**

- **Test selection**: single gene-drug tests (for example *HLA-B*57:01* before abacavir) versus multigene panels or sequencing.
- **Discrete data storage**: results stored as structured data (not just PDFs) so decision support can use them.
- **Clinical decision support (CDS)**: pre-prescribing alerts triggered by the drug and the patient's stored phenotype. Alert design affects clinician response, and alert fatigue is a recognized concern.
- **Standards**: HL7 FHIR Genomics, LOINC, and the Clinical Pharmacogenomics Implementation standards support interoperability.
- **Education and governance**: clinician training, pharmacist involvement, and committees that decide which gene-drug pairs to support.
- **Reporting content**: genotype and diplotype, phenotype, relevant drugs and recommendations, limitations (variants tested, uncertain function alleles), and a note on phenoconversion and other factors.
- **Pharmacist roles**: pharmacists frequently lead PGx consultation, interpretation, and medication management services.
- **Large implementation programs and consortia** (for example, eMERGE, IGNITE, PREPARE/Ubiquitous Pharmacogenomics in Europe, and PGRN-affiliated efforts) have studied feasibility and outcomes. Reported benefits vary by program design [Inference: effect sizes depend on drug exposure frequency and the baseline rate of relevant prescribing].

**Pre-emptive prevalence.** A substantial fraction of individuals carry at least one actionable pharmacogenetic variant across a broad panel, with published estimates often exceeding 90% when many genes are considered. The proportion of individuals who are prescribed an affected drug during a defined time window is lower. These figures differ by panel breadth, population, and care setting.

### Statistics and Evidence Evaluation

PGx tests are evaluated with the standard analytic validity, clinical validity, and clinical utility framework.

- **Analytic validity**: accuracy of detecting the variant or measuring the analyte (sensitivity, specificity, reproducibility, call rate).
- **Clinical validity**: strength of association between genotype and clinical outcome (relative risk, odds ratio, and predictive values).
- **Clinical utility**: whether acting on the result improves outcomes, safety, or cost-effectiveness.

**Predictive values for adverse reactions.** For rare adverse events, even strong genetic associations may have a low positive predictive value, while the negative predictive value is usually high. For *HLA-B*57:01* and abacavir hypersensitivity, the NPV is very high, which supports negative screening results as informative.

$$PPV=\frac{Se\cdot Prev}{Se\cdot Prev+(1-Sp)(1-Prev)}$$



$$NPV=\frac{Sp\,(1-Prev)}{Sp\,(1-Prev)+(1-Se)\,Prev}$$

**Example**

Illustrative calculation for an HLA screening scenario: assume the prevalence of true hypersensitivity among all treated patients is 4% (illustrative), the allele detects 55% of reactions in a general unselected population in one hypothetical setting (sensitivity), and specificity is 94%. Compute PPV and NPV.

```python
def ppv_npv(prev, se, sp):
    ppv = se * prev / (se * prev + (1 - sp) * (1 - prev))
    npv = sp * (1 - prev) / (sp * (1 - prev) + (1 - se) * prev)
    return ppv, npv

ppv, npv = ppv_npv(prev=0.04, se=0.55, sp=0.94)
print(f"PPV={ppv:.3f}  NPV={npv:.3f}")
```

**Output**

```text
PPV=0.276  NPV=0.982
```

These inputs are hypothetical and chosen only to show how a modest PPV can coexist with a high NPV. In clinical practice, the real assay and population parameters should be used, and for *HLA-B*57:01* with clinically diagnosed (patch-test-confirmed) hypersensitivity, sensitivity and NPV are reported as very high.

**Number needed to genotype (NNG).** If genotype-guided prescribing changes outcomes in a fraction of patients, NNG expresses how many must be tested to prevent one adverse event:

$$NNG=\frac{1}{p_{variant}\times ARR_{variant}}$$

Here $p_{variant}$ is the frequency of the actionable genotype in the tested population and $ARR_{variant}$ is the absolute risk reduction in carriers when therapy is altered.

**Evidence challenges**

- Many PGx associations come from observational or retrospective studies. Randomized trials are less common, particularly where withholding genotype information is considered ethically problematic (for example, *HLA-B*57:01*).
- Effect sizes can be confounded by drug interactions, adherence, and disease severity.
- Small studies may overestimate effects (winner's curse), and associations might not replicate across ancestries.
- Cost-effectiveness depends on variant frequency, event severity, test price, and the availability of alternatives.

### Ancestry, Population Genetics, and Equity

Allele frequencies of pharmacogenetic variants differ among populations.

| Variant or Allele | Population Pattern (Approximate, Varies by Source) |
| --- | --- |
| *CYP2D6*4* (no function) | More common in people of European ancestry |
| *CYP2D6*10* (decreased function) | Common in East Asian populations |
| *CYP2D6*17* (decreased function) | More common in African ancestry populations |
| *CYP2C19*2* and **3* | Higher frequency in East and South Asian populations than in many European populations |
| *CYP2C19*17* | More common in European and African ancestry populations |
| *CYP2C9*2* and **3* | More common in European ancestry; *5, *6, *8, *11 more relevant in African ancestry |
| *CYP3A5*3* | The expresser allele (*1) is more common in African ancestry, and non-expressers (*3/*3) predominate in European ancestry |
| *HLA-B*15:02* | Common in Southeast Asian populations, rare in European |
| *HLA-B*58:01* | Higher frequency in Han Chinese, Thai, Korean, and some African ancestry populations |
| *NUDT15* decreased function alleles | More common in East Asian, South Asian, and Hispanic populations |
| *G6PD* deficiency | More common in populations with historical malaria exposure (Africa, Mediterranean, Southeast Asia) |
| *VKORC1* c.-1639A | More common in East Asian populations (lower warfarin dose requirement) |

**Key Points**

- Race is a social construct and a poor proxy for genotype. Guidelines emphasize testing for the relevant variants rather than inferring genotype from ancestry labels.
- Panels designed primarily from European-ancestry data can miss population-specific variants, which may produce false reassurance in underrepresented groups. Broader sequencing and inclusive reference data can reduce this gap.
- Equity concerns include differential access to testing, uneven representation in research cohorts, and the risk that algorithms perform differently across groups (for example warfarin dosing algorithms in patients of African ancestry, where additional variants contribute).
- Many allele function assignments rely on limited in vitro or in vivo data. Reclassification of function is ongoing, and uncertain-function alleles are common in underrepresented populations.

### Special Pharmacogenomic Considerations

- **Phenoconversion**: strong inhibitors (for example fluoxetine, paroxetine, bupropion for *CYP2D6*; fluvoxamine for *CYP2C19*) can convert a genotypic normal metabolizer into a phenotypic poor metabolizer, and inducers (for example rifampin, carbamazepine) can have the opposite effect. Inflammation can also reduce CYP activity.
- **Polypharmacy**: multiple interacting drugs and genes complicate interpretation. Drug-drug-gene interaction frameworks have been proposed.
- **Age**: developmental changes in enzyme expression (for example *CYP2D6* and *CYP3A* maturation in infants and children) affect pediatric dosing, and older adults may have altered clearance.
- **Pregnancy and lactation**: pharmacokinetics change, and codeine in breastfeeding mothers who are *CYP2D6* ultrarapid metabolizers has led to regulatory warnings.
- **Organ function**: hepatic and renal impairment influence the effect of genetic variants.
- **Transplant and transfusion**: donor-derived genotypes can confound results from blood samples after hematopoietic stem cell transplant.
- **Epigenetic and expression regulation**: DNA methylation, miRNA, and non-coding variants may modulate expression, though clinical use is limited and evidence is evolving.
- **Microbiome**: gut microbial metabolism affects some drugs (for example digoxin inactivation by *Eggerthella lenta*), and its interplay with host genetics is an active research area [Speculation regarding routine clinical use].

### Regulatory, Reimbursement, and Legal Landscape

- **FDA**: labels may include PGx information in sections such as Boxed Warning, Indications, Dosage and Administration, Contraindications, and Clinical Pharmacology. The FDA maintains a table of pharmacogenetic associations and a table of pharmacogenomic biomarkers in drug labeling. Categories distinguish testing required, recommended, actionable, and informative.
- **Companion diagnostics**: tests essential for the safe and effective use of specific drugs (typically oncology) are regulated alongside the therapy.
- **Laboratory-developed tests**: in the United States, many PGx tests are laboratory-developed and regulated under CLIA, with oversight policy evolving. In other regions, frameworks such as the EU In Vitro Diagnostic Regulation apply.
- **Direct-to-consumer PGx**: some consumer tests report limited pharmacogenetic results and carry regulatory authorizations for specific claims. Consumers should not change medication without clinician input.
- **Reimbursement**: coverage policies vary by payer, test, and indication, with stronger coverage for single gene-drug pairs with clear guideline support and variable coverage for broad panels.
- **Privacy and discrimination**: PGx data are genetic information. In the US, GINA protects against discrimination by health insurers and most employers, but not life, disability, or long-term care insurance. Protections differ internationally.

Verify the current regulatory status and local requirements.

### Ethical, Legal, and Social Considerations

- **Informed consent**: patients should understand what is tested, possible incidental findings (for example, sequencing-based panels that capture genes outside pharmacogenomics), and the lifelong relevance of results.
- **Return of results over time**: stored PGx results can inform future prescribing, creating responsibilities for updating interpretations as guidelines change.
- **Incidental findings**: PGx testing by sequencing may uncover variants related to disease risk, so policies for handling secondary findings should be set in advance.
- **Equity**: ensure that implementation does not exacerbate disparities, through inclusive panel design, diverse research participation, and equitable access.
- **Clinician responsibility and education**: gaps in knowledge limit use, so training and decision support are needed.
- **Over-promising**: marketing claims about commercial panels can exceed the evidence. Clinicians should assess clinical validity and utility for each use.
- **Data governance**: secondary use of PGx data for research and commercial purposes requires transparent consent.

### Limitations and Failure Modes

| Stage | Failure Mode | Mitigation |
| --- | --- | --- |
| Pre-analytic | Sample mix-up, contamination, post-transplant or transfusion chimerism | Identity checks, appropriate specimen selection, documentation of transplant history |
| Analytic | Untested variants, allelic dropout, *CYP2D6* copy-number and hybrid errors, pseudogene misalignment, HLA mistyping | Validated assays, orthogonal confirmation, specialized callers, long-read methods |
| Interpretive | Outdated allele-function tables, ambiguous phasing, uncertain-function alleles | Regular updates against PharmVar and CPIC, transparent reporting of limitations |
| Clinical | Failure to account for drug interactions, organ function, age, or adherence; overreliance on genotype | Integrate PGx with clinical judgment, therapeutic drug monitoring, and medication review |
| Systems | Results not accessible in the electronic health record, alert fatigue, inconsistent actions | Discrete data storage, thoughtful CDS design, governance and education |
| Evidence | Weak or conflicting associations, publication bias, underrepresentation of ancestries | Rely on curated guidelines, report evidence levels, and support inclusive research |

**Key Points**

- A genotype-predicted phenotype is a probabilistic prediction, not a measured drug response.
- A normal or "no actionable variant" result means no tested actionable variant was found by that method, not that the patient will have a typical response.
- Recommendations may differ among guideline bodies, so institutions should record the source and version they follow.

### Worked Clinical Scenarios

**Example 1: Codeine in a postpartum patient**

A breastfeeding mother requires analgesia after a cesarean delivery. Her *CYP2D6* genotype from a pre-emptive panel is **1/*2xN* with three active copies (activity score about 3), predicted ultrarapid metabolizer.

1. **Interpretation**: ultrarapid conversion of codeine to morphine increases exposure for the patient and, through breast milk, for the infant, with reports of serious neonatal toxicity.
2. **Action**: avoid codeine and tramadol, and choose an analgesic not dependent on *CYP2D6* activation (for example a non-opioid option or an opioid not dependent on this pathway, per local guidance).
3. **Documentation**: the CDS alert fires at order entry, and the prescriber records the alternative chosen.

**Example 2: Thiopurine initiation in Crohn disease**

A 22-year-old of East Asian ancestry is starting azathioprine. *TPMT* genotype is normal (*1/*1), and *NUDT15* genotype is *1/*3 (intermediate metabolizer).

1. **Interpretation**: *TPMT* normal alone would appear reassuring, but *NUDT15* decreased function raises the risk of myelosuppression, particularly in East Asian ancestries.
2. **Action**: guidelines recommend a reduced starting dose with careful titration based on blood counts for intermediate metabolizers, and consideration of alternatives where appropriate.
3. **Monitoring**: complete blood counts at short intervals after initiation and dose changes, with the dose adjusted to tolerance.

**Example 3: Acute coronary syndrome with stenting**

A 58-year-old of South Asian ancestry undergoes PCI with stent placement. A rapid *CYP2C19* genotype shows **2/*2* (poor metabolizer).

1. **Interpretation**: clopidogrel is expected to be poorly activated, with higher risk of stent thrombosis and recurrent events.
2. **Action**: consider prasugrel or ticagrelor if there is no contraindication, balancing bleeding risk and local protocols.
3. **Follow-up**: record the phenotype in the health record for future use (for example, with citalopram or voriconazole).

**Example 4: Antiretroviral initiation**

A patient with HIV is to start an abacavir-containing regimen.

1. **Testing**: *HLA-B*57:01* testing before the first dose is standard of care.
2. **Result positive**: abacavir is contraindicated, and the allergy is recorded in the medical record as a "do not use" item.
3. **Result negative**: abacavir may be used, with ongoing clinical vigilance, since a negative test lowers but does not entirely eliminate the chance of hypersensitivity.

### Emerging Directions

- **Polygenic and multigene models for drug response**: combining many variants to predict response or toxicity. Clinical validity and utility are still being evaluated [Speculation about near-term routine adoption].
- **Long-read and graph-based genomes** to resolve complex loci such as *CYP2D6*, *HLA*, and *KIR*.
- **Preemptive population screening** embedded in health systems and biobanks.
- **Machine-learning predictions of variant function**, including in silico and deep mutational scanning approaches, to classify uncertain-function alleles.
- **Pharmacometabolomics** and multi-omics integration to predict phenotypes more directly.
- **Gene-drug-drug interaction modeling** with physiologically based pharmacokinetic (PBPK) simulation to forecast exposure.
- **Pediatric and perinatal PGx** programs, including neonatal care.
- **Global PGx** initiatives addressing underrepresented populations and population-specific allele catalogs.
- **Drug development use**: PGx stratification in clinical trials, enrichment strategies, and safety biomarker discovery.

### Conclusion

**Conclusion**

Pharmacogenomics links inherited and acquired genetic variation to drug exposure, efficacy, and toxicity. Its most mature applications involve well-characterized gene-drug pairs: *HLA-B*57:01* and abacavir, *TPMT*, *NUDT15*, and thiopurines, *DPYD* and fluoropyrimidines, *CYP2C19* and clopidogrel, *CYP2D6* and opioids, *SLCO1B1* and simvastatin, and *HLA-B*15:02* and carbamazepine. Reliable use depends on accurate genotyping (especially for complex loci), standardized nomenclature and phenotype translation, curated guidelines, discrete data storage with clinical decision support, and attention to phenoconversion and clinical context. Probabilistic interpretation, ancestry-aware panel design, equitable access, and ongoing guideline updates are central to safe and effective practice, and the field continues to expand toward broader panels, sequencing-based testing, and multi-omic prediction of drug response.

**Related Topics**

- Pharmacokinetics and pharmacodynamics fundamentals
- Cytochrome P450 enzymes and drug-drug interactions
- HLA genetics and immunogenomics
- Precision oncology and somatic tumor profiling
- Star-allele calling and PharmVar nomenclature
- CPIC and DPWG guideline interpretation
- Clinical decision support and genomic data standards (HL7 FHIR Genomics)
- Population genetics of drug-response alleles and health equity
- Therapeutic drug monitoring and phenoconversion
- Pre-emptive genomic screening programs and biobank-linked implementation
- Regulatory science for companion diagnostics and laboratory-developed tests
- Ethical, legal, and social implications of genomic medicine