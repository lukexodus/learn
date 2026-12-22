## Prenatal and Newborn Screening


Prenatal and newborn screening are population-level programs that identify fetuses and infants at increased risk for chromosomal, structural, metabolic, endocrine, hematologic, immunologic, and genetic conditions. Prenatal screening informs reproductive decisions and perinatal planning, and newborn screening enables presymptomatic treatment. Both are screening systems, so a positive result is a risk estimate that requires confirmatory diagnostic testing, and a negative result leaves some residual risk. This reference covers the principles, statistics, laboratory technologies, clinical pathways, quality systems, and ethics of both.

### Scope and Definitions

**Key Points**

- **Prenatal screening**: tests offered during pregnancy to estimate the chance that a fetus has a condition such as an aneuploidy or neural tube defect. Examples are serum analyte screening, nuchal translucency ultrasound, and cell-free DNA (cfDNA) analysis.
- **Prenatal diagnosis**: tests that establish whether a fetus has a specific condition, using fetal or placental tissue obtained by chorionic villus sampling (CVS) or amniocentesis.
- **Newborn screening (NBS)**: public-health testing of essentially all newborns, mainly on a dried blood spot (DBS) plus point-of-care physiologic tests, for conditions where early intervention improves outcomes.
- **Screen-positive / higher-chance result**: the result exceeds a risk or analyte cutoff and triggers follow-up. It is not a diagnosis.
- **Detection rate (DR)**: the proportion of affected pregnancies or infants flagged by the screen. It equals clinical sensitivity.
- **False-positive rate (FPR)**: the proportion of unaffected pregnancies or infants flagged by the screen. It equals $1-Sp$.
- **Residual risk**: the probability that the condition is present despite a negative screen.
- **Multiple of the median (MoM)**: an analyte concentration divided by the population median for the same gestational age, used to standardize serum markers across laboratories and gestational ages.
- **Carrier screening**: testing unaffected prospective parents for heterozygosity in autosomal recessive or X-linked genes (for example *CFTR*, *SMN1*, *HBB*) to estimate reproductive risk. It is often done before or early in pregnancy.

### Guiding Principles and Frameworks

The **Wilson and Jungner criteria** (WHO, 1968) are the classical basis for judging whether a condition is suitable for population screening. In abbreviated form:

1. The condition is an important health problem.
2. An accepted treatment exists for patients with recognized disease.
3. Facilities for diagnosis and treatment are available.
4. A recognizable latent or early symptomatic stage exists.
5. A suitable test or examination exists.
6. The test is acceptable to the population.
7. The natural history, including development from latent to declared disease, is adequately understood.
8. An agreed policy exists on whom to treat as patients.
9. The cost of case-finding is economically balanced against overall medical expenditure.
10. Case-finding is a continuing process, not a "once and for all" project.

Later frameworks emphasize the balance of benefit and harm, informed choice, evidence of effectiveness, and program quality.

| Feature | Prenatal Screening | Newborn Screening |
| --- | --- | --- |
| Primary goal | Informed reproductive choice, perinatal planning, and early diagnosis of fetal conditions | Presymptomatic detection to start treatment and prevent morbidity or death |
| Voluntary or default | Offered; the pregnant person chooses (informed choice) | Typically a public-health default with parental permission or opt-out, depending on jurisdiction |
| Treatment availability | Often none for the fetus (for example, aneuploidy); choices include continuing the pregnancy with preparation, or termination | An actionable treatment is generally expected |
| Decision-maker | The pregnant person, with counseling | Clinicians and parents, within a public-health system |
| Result use | Risk estimate leading to diagnostic testing | Presumptive result leading to urgent confirmatory testing |
| Typical specimen | Maternal blood, ultrasound measurements | Infant heel-prick dried blood spot, pulse oximetry, otoacoustic emissions or auditory brainstem response |
| Key ethical tensions | Nondirective counseling, disability-rights perspectives, reproductive autonomy | Consent, residual specimen use, incidental carrier or later-onset findings, false-positive burden |

### Statistical Foundations

Let $TP$, $FP$, $TN$, $FN$ denote true positives, false positives, true negatives, and false negatives.

$$DR=Se=\frac{TP}{TP+FN}\qquad FPR=1-Sp=\frac{FP}{FP+TN}$$



$$PPV=\frac{TP}{TP+FP}\qquad NPV=\frac{TN}{TN+FN}$$

Prenatal screening programs often report the **odds of being affected given a positive result (OAPR)**:

$$OAPR=\frac{FP}{TP}=\frac{1-PPV}{PPV}$$

**Bayesian risk revision.** A prior risk (from maternal age, gestational age, or history) is converted to odds and multiplied by a likelihood ratio (LR) derived from the test result:

$$\text{Posterior odds}=\text{Prior odds}\times LR$$



$$LR^{+}=\frac{Se}{1-Sp}\qquad LR^{-}=\frac{1-Se}{Sp}$$

For continuous markers (nuchal translucency, serum analytes), the LR is the ratio of the probability densities of the observed value in affected versus unaffected pregnancies:

$$LR(x)=\frac{f_{affected}(x)}{f_{unaffected}(x)}$$

Serum analyte values are expressed as MoM, which is commonly modeled as approximately log-normal:

$$MoM=\frac{\text{measured value}}{\text{median value for gestational age}}$$

**Key Points**

- PPV depends strongly on prevalence. For the same assay, PPV is lower for rarer conditions.
- Combining independent markers multiplies their LRs, which is the basis of combined and integrated screening. Correlated markers must be modeled jointly with multivariate distributions.
- Reducing FPR at a fixed DR lowers unnecessary invasive procedures and parental anxiety.

**Example**

A 35-year-old patient has a prior risk of trisomy 21 of roughly 1 in 500 at the time of first-trimester screening (an illustrative figure; age-specific priors vary by source and gestational age). The combined screen yields an LR of 10 for trisomy 21. A different scenario shows a negative cfDNA result with $Se=0.99$ and $Sp=0.999$.

```python
def posterior_risk(prior, lr):
    odds = prior / (1 - prior) * lr
    return odds / (1 + odds)

prior = 1 / 500
scenarios = [
    ("Combined screen, LR=10", 10),
    ("cfDNA negative, LR-=0.01001", 0.01 / 0.999),
]
for label, lr in scenarios:
    r = posterior_risk(prior, lr)
    print(f"{label}: risk={r:.5f} (about 1 in {1/r:,.0f})")
```

**Output**

```text
Combined screen, LR=10: risk=0.01965 (about 1 in 51)
cfDNA negative, LR-=0.01001: risk=0.00002 (about 1 in 49,851)
```

The inputs are illustrative. Real programs use validated, population-specific parameters. The second figure also assumes the cfDNA performance values apply to this individual, which is not guaranteed.

### Fetal Aneuploidy: Epidemiology and Biology

| Condition | Karyotype | Approximate Prevalence | Notes |
| --- | --- | --- | --- |
| Down syndrome | Trisomy 21 | ~1 in 700 live births | Most common viable autosomal aneuploidy; risk rises with maternal age |
| Edwards syndrome | Trisomy 18 | ~1 in 5,000 live births | Frequently lethal in utero and in the first year |
| Patau syndrome | Trisomy 13 | ~1 in 10,000–16,000 live births | Severe structural anomalies; high early mortality |
| Sex chromosome aneuploidies | 45,X; 47,XXX; 47,XXY; 47,XYY | Individually relatively common | Highly variable phenotype; some are mild or unrecognized |
| Triploidy | 69,XXX / 69,XXY / 69,XYY | Common in early loss | Rarely survives to term |

Prevalence at the time of screening is higher than at birth because many aneuploid conceptions are lost before term.

**Approximate maternal-age-related risk of trisomy 21 at term** (values are rounded and differ across published datasets):

| Maternal Age (years) | Approximate Risk |
| --- | --- |
| 25 | ~1 in 1,200 |
| 30 | ~1 in 900 |
| 35 | ~1 in 350 |
| 40 | ~1 in 100 |
| 45 | ~1 in 30 |

Most aneuploidy arises from meiotic nondisjunction, especially maternal meiosis I, and the age-risk relationship reflects age-related decline in chromosome segregation fidelity. Most aneuploid fetuses are born to younger patients simply because more births occur in younger age groups, so age-based screening alone has limited detection.

### Prenatal Screening Modalities

| Test | Typical Timing | Components | Primary Targets |
| --- | --- | --- | --- |
| First-trimester combined screen | ~11 to 13+6 weeks | Nuchal translucency (NT) ultrasound plus PAPP-A and free or total β-hCG; maternal age | Trisomy 21, 18, 13 |
| Quad screen | ~15 to 22 weeks | AFP, hCG, unconjugated estriol (uE3), inhibin A | Trisomy 21, 18; open neural tube defects (via AFP) |
| Integrated or sequential screening | First plus second trimester | Combination of first-trimester and quad markers | Trisomy 21 (higher DR at lower FPR) |
| Cell-free DNA (cfDNA) screening | From ~9 to 10 weeks | Maternal plasma sequencing | Trisomy 21, 18, 13; often sex chromosomes; optional microdeletions |
| Detailed anatomy ultrasound | ~18 to 22 weeks | Structural survey | Structural anomalies; soft markers; neural tube defects |
| Maternal serum AFP (MSAFP) | ~15 to 22 weeks | AFP alone | Neural tube and abdominal wall defects |

**Typical analyte patterns (relative to the unaffected median)**

| Condition | AFP | hCG | uE3 | Inhibin A | PAPP-A (1st trimester) | Free β-hCG (1st trimester) |
| --- | --- | --- | --- | --- | --- | --- |
| Trisomy 21 | Lower | Higher | Lower | Higher | Lower | Higher |
| Trisomy 18 | Lower | Lower | Lower | Variable or lower | Lower | Lower |
| Open neural tube defect | Higher | Normal | Normal | Normal | Normal | Normal |

**Nuchal translucency.** NT is the sonographic thickness of the subcutaneous fluid-filled space behind the fetal neck. It is measured when crown-rump length is roughly 45 to 84 mm. Increased NT (commonly ≥3.0 mm or above a gestational-age-specific percentile) is associated with aneuploidy, congenital heart defects, and some genetic syndromes, even when the karyotype is normal. Measurement requires credentialed operators and quality audit.

**Factors that alter serum marker interpretation**

- Incorrect gestational dating, which is the most common source of error.
- Maternal weight (dilution), ethnicity, diabetes, smoking, and conception by IVF.
- Multiple gestation, vanishing twin, and bleeding.
- Medications or conditions affecting placental function.

Software adjusts MoM values for these covariates.

**Screening strategies**

- **Sequential (stepwise)**: the first-trimester result is given, and the second-trimester step is offered based on risk category.
- **Contingent**: only those with intermediate first-trimester risk proceed to a second test (for example, cfDNA), and very high-risk patients are offered diagnostic testing directly.
- **Integrated**: a single combined risk is reported after all markers are collected. It gives high detection at a low FPR but delays results.
- **Primary cfDNA**: cfDNA is offered as the first-line aneuploidy screen, with NT and anatomy ultrasound still used for structural assessment.

Approximate performance figures for trisomy 21 commonly cited in the literature (they vary by program, population, and criteria): first-trimester combined screening has a DR of roughly 82–87% at a 5% FPR, quad screening roughly 80% at a 5% FPR, integrated screening roughly 90–95% at a 5% FPR, and cfDNA screening a DR above 99% with an FPR below 0.1%. Risk cutoffs differ by program and are commonly in the range of roughly 1 in 150 to 1 in 300 for first-trimester combined screening.

**Ultrasound soft markers.** Findings such as echogenic intracardiac focus, mild pyelectasis, short femur, thickened nuchal fold, echogenic bowel, and choroid plexus cysts individually carry modest likelihood ratios when isolated. A thickened nuchal fold and major structural anomalies are stronger indicators. Management depends on whether markers are isolated and on prior risk.

### Cell-Free DNA Screening

**Principles**

- Maternal plasma contains cell-free DNA from maternal cells and from the placenta (trophoblast origin). The **fetal fraction (FF)** is the proportion of cfDNA derived from the placenta:

$$FF=\frac{\text{placenta-derived fragments}}{\text{total cfDNA fragments}}$$

- Placental fragments tend to be shorter than maternal fragments (peaks near 143 bp versus about 166 bp), a feature exploited by some size-based approaches.
- Fetal fraction generally rises with gestational age and is lower with higher maternal body mass index. Laboratory thresholds for reporting (commonly in the range of about 2–4%) are assay-specific.
- cfDNA is rapidly cleared after delivery, so elevated levels reflect the current pregnancy.

**Analytical approaches**

| Approach | Principle | Notes |
| --- | --- | --- |
| Massively parallel shotgun sequencing (counting) | Sequence reads across the genome; compare per-chromosome read proportions to euploid references | Z-score or normalized chromosome value thresholds; GC-bias correction required |
| Targeted (chromosome-selective) sequencing | Amplify or capture loci on chromosomes of interest | Efficient use of reads; statistical comparison to reference chromosomes |
| SNP-based methods | Genotype informative SNPs; infer fetal and maternal haplotypes | Can detect triploidy and indicate parental origin; uses a maternal genotype |

**Counting statistic.** For a chromosome of interest, the Z-score compares its read fraction with a euploid reference distribution:

$$Z=\frac{R_{sample}-\mu_{ref}}{\sigma_{ref}}$$

Calls are often made at $Z>3$ (laboratory-specific). For a fetal trisomy, a maternal-plus-fetal mixture contains $2(1-FF)+3FF=2+FF$ copies of the chromosome versus 2 in a euploid mixture, so the expected relative increase in that chromosome's read share is approximately $FF/2$.

**Example**

Simplified expected Z-scores for trisomy 21 at different fetal fractions, assuming a reference chromosome 21 read fraction of 0.0130 with a standard deviation of 0.00004 (illustrative values only):

```python
def expected_z(ref_mean, ref_sd, ff):
    observed = ref_mean * (1 + ff / 2)
    return (observed - ref_mean) / ref_sd

for ff in (0.02, 0.04, 0.10):
    print(f"FF={ff:.0%}: Z={expected_z(0.0130, 0.00004, ff):.2f}")
```

**Output**

```text
FF=2%: Z=3.25
FF=4%: Z=6.50
FF=10%: Z=16.25
```

At low fetal fraction the signal sits near the calling threshold, which is why low-FF samples have a higher no-call or false-negative risk. Real pipelines include additional normalization and variance modeling that this simplified calculation omits.

**Positive predictive value across conditions.** PPV depends on prevalence. Using the illustrative values below:

```python
def ppv(prev, se, sp):
    tp = prev * se
    fp = (1 - prev) * (1 - sp)
    return tp / (tp + fp)

cases = [
    ("Trisomy 21", 1/500, 0.99, 0.999),
    ("Trisomy 18", 1/2500, 0.97, 0.999),
    ("Trisomy 13", 1/5000, 0.95, 0.999),
]
for name, prev, se, sp in cases:
    print(f"{name}: PPV={ppv(prev, se, sp):.3f}")
```

**Output**

```text
Trisomy 21: PPV=0.665
Trisomy 18: PPV=0.280
Trisomy 13: PPV=0.160
```

These values are illustrative. Observed PPVs differ by laboratory, maternal age, and population.

**Sources of discordant cfDNA results**

- **Confined placental mosaicism (CPM)**: the placenta carries an aneuploid cell line that the fetus does not. This is a major cause of false positives, especially for trisomy 13, 18, and sex chromosome findings.
- **Maternal mosaicism or maternal copy-number variants**: for example, age-related loss of an X chromosome in maternal cells can produce a false 45,X result.
- **Vanishing twin** or co-twin demise, which contributes aneuploid placental DNA.
- **Maternal malignancy**: rarely, unusual multi-chromosome aneuploid patterns reflect maternal tumor DNA and prompt maternal evaluation.
- **Low fetal fraction** and technical factors.

**Reporting and clinical use**

- A **no-call (failed) result** may indicate low fetal fraction. Because low fetal fraction is associated with a higher prevalence of aneuploidy in some series, a redraw or diagnostic testing is typically offered.
- cfDNA is a **screening** test. A positive result needs diagnostic confirmation (CVS or amniocentesis) before irreversible decisions.
- Professional societies have supported offering cfDNA to all pregnant patients for trisomy 21, 18, and 13, with differing recommendations on sex chromosome aneuploidy and microdeletion screening (for example, 22q11.2 deletion), where PPV is lower and validation evidence is less extensive. Verify the current guidance of the relevant organization.
- Validation is more limited for twin pregnancies (largely for trisomy 21), egg-donor pregnancies, and pregnancies after transplantation or certain maternal conditions. Interpretation should be individualized.
- cfDNA assays for single-gene disorders (noninvasive prenatal diagnosis using paternal or de novo variants, or relative haplotype dosage) are available at some centers for selected indications, and are not a replacement for population aneuploidy screening.
- In the US, most cfDNA tests are laboratory-developed tests regulated under CLIA. Regulatory frameworks differ internationally and continue to evolve.

### Neural Tube Defect and Structural Anomaly Screening

- **Open neural tube defects (NTDs)** such as spina bifida and anencephaly allow fetal AFP to leak into amniotic fluid and maternal serum. Maternal serum AFP at 15 to 22 weeks is elevated, commonly flagged at 2.0 to 2.5 MoM or higher (cutoffs differ by laboratory).
- A high AFP prompts **dating confirmation by ultrasound** and a targeted anatomic evaluation. Amniocentesis for amniotic fluid AFP and acetylcholinesterase is a diagnostic option, used less often now that high-resolution ultrasound is available.
- Elevated AFP is also associated with abdominal wall defects, multiple gestation, underestimated gestational age, placental abnormalities, and adverse pregnancy outcomes.
- **Prevention**: periconceptional folic acid supplementation reduces NTD risk, and many countries use food fortification.
- **Anatomy ultrasound** at about 18 to 22 weeks screens for structural anomalies. Detection of congenital heart disease depends on the views obtained and operator skill, and fetal echocardiography is indicated for increased risk (for example, increased NT, family history, maternal diabetes).

**Example**

A maternal serum AFP of 85 ng/mL at a gestational-age median of 40 ng/mL gives:

$$MoM=\frac{85}{40}\approx2.1$$

This exceeds a commonly used 2.0 to 2.5 cutoff (assay and unit specific, illustrative). The next step is an ultrasound to confirm dating and evaluate the fetal anatomy, with diagnostic testing offered if indicated.

### Other Prenatal Screening Components

| Component | Purpose | Notes |
| --- | --- | --- |
| Expanded carrier screening | Identify couples at risk for autosomal recessive or X-linked disorders | Residual risk after a negative result is calculated with a Bayesian approach using detection rate and prior carrier frequency |
| Hemoglobinopathy evaluation | Identify carriers of sickle cell and thalassemia variants | CBC indices plus hemoglobin analysis; DNA testing for α-thalassemia deletions |
| Fetal RHD genotyping from maternal plasma | Determine fetal RhD status in RhD-negative pregnancies | Can guide targeted anti-D prophylaxis in some programs |
| Infectious disease screening | HIV, syphilis, hepatitis B, rubella immunity, and others | Treatment or prophylaxis can prevent congenital infection |
| Fetal sex determination from cfDNA | Evaluate risk in pregnancies with X-linked disease or congenital adrenal hyperplasia risk | Used selectively, with confirmation as appropriate |

### Prenatal Diagnostic Testing

| Procedure | Typical Timing | Sample | Notes |
| --- | --- | --- | --- |
| Chorionic villus sampling (CVS) | ~10 to 13 weeks | Placental villi (transabdominal or transcervical) | Earlier results; confined placental mosaicism and maternal cell contamination can complicate interpretation; performing before ~10 weeks is associated with limb reduction defects |
| Amniocentesis | Typically ≥15 weeks | Amniotic fluid (amniocytes) | Most common diagnostic procedure; cultured cells allow karyotype, microarray, and molecular testing |
| Cordocentesis (percutaneous umbilical blood sampling) | Later gestation | Fetal blood | Reserved for specific indications (for example, rapid karyotype or hematologic evaluation) |

Procedure-related pregnancy loss risk was historically quoted at roughly 0.5 to 1%. More recent large studies and meta-analyses estimate a substantially lower excess risk (on the order of 0.1 to 0.3%), varying with operator experience and the study. Counseling should reflect current local data.

**Laboratory methods**

| Method | Detects | Limitations |
| --- | --- | --- |
| QF-PCR or FISH (rapid aneuploidy detection) | Trisomy 21, 18, 13, and sex chromosome aneuploidy within days | Targeted; does not detect structural variants or other chromosomes |
| G-banded karyotype | Aneuploidy and large rearrangements (~5–10 Mb) | Requires cell culture; low resolution |
| Chromosomal microarray (CMA) | Copy-number variants genome-wide at kilobase resolution | Does not detect balanced rearrangements; variants of uncertain significance (VUS) can complicate counseling |
| Exome (or genome) sequencing | Single-nucleotide and small variants across coding regions | Used when fetal anomalies are present and CMA is nondiagnostic; requires careful phenotype correlation and counseling |
| Targeted molecular tests | Known familial variants, repeat expansions, methylation disorders | Applicable when a specific condition is suspected |

Reported diagnostic yields vary with the indication and cohort:

- CMA identifies a clinically significant copy-number variant in roughly 1% of structurally normal fetuses with a normal karyotype and in a higher fraction when anomalies are present (commonly several percent).
- Exome sequencing in structurally anomalous fetuses with a nondiagnostic karyotype or CMA yields additional diagnoses in a range of roughly 8% to 35%, depending on how cohorts were selected and the anomaly pattern.

**Maternal cell contamination (MCC)** testing is performed to prevent misinterpretation of maternal genotype as fetal. **Pseudomosaicism** (culture artifact) and **true mosaicism** require careful interpretation, sometimes with repeat sampling.

### Prenatal Pathway and Timeline

```mermaid
flowchart TD
    A["Pregnancy confirmed and dated"] --> B["Counseling: screening versus diagnostic options"]
    B --> C{"Patient choice"}
    C -->|"Declines testing"| D["Routine prenatal care and anatomy ultrasound"]
    C -->|"Screening"| E["First-trimester combined, cfDNA, quad, or integrated screen"]
    C -->|"Diagnostic testing"| F["CVS or amniocentesis"]
    E --> G{"Screen result"}
    G -->|"Lower chance"| H["Continue routine care; anatomy ultrasound at 18 to 22 weeks"]
    G -->|"Higher chance"| I["Post-test counseling"]
    G -->|"No result"| J["Redraw, alternative screen, or diagnostic testing"]
    I --> F
    J --> F
    F --> K["QF-PCR or FISH, karyotype, CMA, and exome if indicated"]
    K --> L["Results counseling and discussion of pregnancy options"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 430" width="840" height="430" role="img">
<title>Screening and Diagnostic Timeline (svg_diagram)</title>
<rect x="0" y="0" width="840" height="430" fill="#ffffff" />
<text x="420" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Screening and Diagnostic Timeline (svg_diagram)</text>
<line x1="600" y1="44" x2="600" y2="340" stroke="#888888" stroke-dasharray="4,4" />
<text x="604" y="46" font-family="Arial, sans-serif" font-size="11" fill="#555555">birth</text>
<rect x="180" y="50" width="420" height="22" fill="#cfe2ff" stroke="#333333" />
<text x="190" y="66" font-family="Arial, sans-serif" font-size="12" fill="#111111">cfDNA screening (from ~10 weeks)</text>
<rect x="194" y="90" width="42" height="22" fill="#cfe2ff" stroke="#333333" />
<text x="244" y="106" font-family="Arial, sans-serif" font-size="12" fill="#111111">First-trimester combined screen: NT + serum (11 to 13+6 wk)</text>
<rect x="180" y="130" width="42" height="22" fill="#fff3cd" stroke="#333333" />
<text x="230" y="146" font-family="Arial, sans-serif" font-size="12" fill="#111111">CVS (10 to 13 wk)</text>
<rect x="250" y="170" width="98" height="22" fill="#cfe2ff" stroke="#333333" />
<text x="356" y="186" font-family="Arial, sans-serif" font-size="12" fill="#111111">Quad screen and MSAFP (15 to 22 wk)</text>
<rect x="250" y="210" width="350" height="22" fill="#fff3cd" stroke="#333333" />
<text x="260" y="226" font-family="Arial, sans-serif" font-size="12" fill="#111111">Amniocentesis (typically 15 weeks or later)</text>
<rect x="292" y="250" width="56" height="22" fill="#e2d9f3" stroke="#333333" />
<text x="356" y="266" font-family="Arial, sans-serif" font-size="12" fill="#111111">Detailed anatomy ultrasound (18 to 22 wk)</text>
<rect x="600" y="290" width="14" height="22" fill="#cfe2ff" stroke="#333333" />
<text x="622" y="306" font-family="Arial, sans-serif" font-size="12" fill="#111111">Newborn screen (24 to 48 h)</text>
<line x1="40" y1="340" x2="600" y2="340" stroke="#111111" />
<line x1="40" y1="336" x2="40" y2="344" stroke="#111111" />
<line x1="180" y1="336" x2="180" y2="344" stroke="#111111" />
<line x1="320" y1="336" x2="320" y2="344" stroke="#111111" />
<line x1="460" y1="336" x2="460" y2="344" stroke="#111111" />
<line x1="600" y1="336" x2="600" y2="344" stroke="#111111" />
<text x="40" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0</text>
<text x="180" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">10</text>
<text x="320" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">20</text>
<text x="460" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">30</text>
<text x="600" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">40</text>
<text x="320" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gestational age (weeks)</text>
<rect x="40" y="398" width="14" height="14" fill="#cfe2ff" stroke="#333333" />
<text x="60" y="410" font-family="Arial, sans-serif" font-size="12" fill="#111111">Screening</text>
<rect x="150" y="398" width="14" height="14" fill="#fff3cd" stroke="#333333" />
<text x="170" y="410" font-family="Arial, sans-serif" font-size="12" fill="#111111">Diagnostic</text>
<rect x="270" y="398" width="14" height="14" fill="#e2d9f3" stroke="#333333" />
<text x="290" y="410" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ultrasound</text>
</svg>

### Special Situations in Prenatal Screening

- **Twin and higher-order pregnancies**: NT-based screening is performed per fetus with chorionicity-aware interpretation. Serum screening is less accurate. cfDNA validation is more limited for twins and is largely supported for trisomy 21. A vanishing twin can confound results.
- **Assisted reproduction**: IVF alters some serum marker levels (software adjusts for this). Egg donation means maternal age risk reflects the donor's age.
- **Increased NT with a normal karyotype**: offer CMA, detailed ultrasound, and fetal echocardiography. Genetic syndromes such as Noonan syndrome may be considered.
- **Incidental maternal findings**: cfDNA or CMA can reveal maternal copy-number variants, maternal mosaicism, or rarely a maternal malignancy. Pretest counseling should cover the possibility.

### Newborn Screening: History and Program Structure

Newborn screening began in the 1960s with Robert Guthrie's bacterial inhibition assay for phenylketonuria (PKU) on a dried blood spot. Tandem mass spectrometry (MS/MS) in the 1990s allowed many metabolic disorders to be screened in a single run. Screening has since expanded through molecular assays (for example, T-cell receptor excision circles for severe combined immunodeficiency and *SMN1* analysis for spinal muscular atrophy) and enzymatic assays for lysosomal disorders.

In the United States, the Recommended Uniform Screening Panel (RUSP) is a federal list of core and secondary conditions. States decide which conditions to screen for and how, so panels differ among states. The RUSP has been revised periodically (conditions added over time include Pompe disease, MPS I, X-linked adrenoleukodystrophy, MPS II, spinal muscular atrophy, GAMT deficiency, and Krabbe disease), and the federal advisory processes behind it have changed over time. Verify the current RUSP and the panel in the relevant state. Other countries run national or regional programs with different condition lists, and some (for example, in the United Kingdom, the Netherlands, Australia, and Japan) have expanded their panels in recent years. Check the current program.

### The Total Testing Process

| Phase | Activities | Common Failure Points |
| --- | --- | --- |
| Pre-analytic | Education, collection, drying, transport, accessioning | Early collection (under 24 hours), transfusion before collection, poor spot quality, delayed transit, demographic errors |
| Analytic | Punching DBS, assays, cutoff application, repeat or second-tier testing | Reagent and instrument variability, calibration drift, cutoff mis-setting |
| Post-analytic | Result interpretation, communication, referral, confirmatory testing, diagnosis, treatment, and tracking | Communication delays, lost-to-follow-up infants, misunderstanding of presumptive results |
| Long-term | Registry and outcome tracking | Lack of consistent data and funding |

**Key Points**

- Programs commonly target specimen collection at about 24 to 48 hours of life and rapid transit to the laboratory. For time-critical conditions, results are expected within the first days of life, with the exact timeliness goals set by each program.
- Because the course of some conditions is rapid (for example, MCAD deficiency, salt-wasting congenital adrenal hyperplasia, galactosemia), the post-analytic communication step is time-critical.

### Specimen Collection and Pre-analytic Considerations

- **Dried blood spot (DBS)**: heel-prick blood applied to filter paper, fully saturating the printed circles on one side, then air-dried and shipped promptly. Typical problems include insufficient volume, layering, contamination, serum rings, and compression of the paper.
- **Early collection (under 24 hours)** may miss some conditions (for example, metabolic analytes may not yet reflect disease, and TSH has a normal neonatal surge). Many programs recommend a second screen in this situation.
- **Transfusion** dilutes the infant's own blood with donor blood and can invalidate hemoglobin analysis and enzyme or DNA assays. Collect before transfusion where possible. If transfusion has occurred, follow program guidance on later repeat testing.
- **Prematurity and illness**: low birth weight, NICU care, parenteral nutrition (affecting amino acids), antibiotics, and stress can alter analytes. Preterm infants may have delayed TSH rise and elevated 17-hydroxyprogesterone, so programs use gestational-age or birth-weight-adjusted cutoffs and repeat screens.
- **Maternal conditions can show up in the infant's screen**, for example maternal phenylketonuria (elevated infant phenylalanine), maternal 3-methylcrotonyl-CoA carboxylase deficiency, and maternal carnitine uptake (OCTN2) deficiency (low infant free carnitine). Evaluating the mother may be part of the follow-up.

### Laboratory Methods in Newborn Screening

| Method | Principle | Conditions (Examples) |
| --- | --- | --- |
| Tandem mass spectrometry (MS/MS) | Flow-injection analysis of amino acids and acylcarnitines with analyte ratios | PKU (phenylalanine and Phe/Tyr ratio), MCAD deficiency (octanoylcarnitine C8 and C8/C10 ratio), other fatty acid oxidation and organic acid disorders |
| Immunoassays (for example, time-resolved fluorescence) | Antibody-based quantitation | TSH and T4 (congenital hypothyroidism), 17-OHP (congenital adrenal hyperplasia), immunoreactive trypsinogen (cystic fibrosis) |
| Enzymatic or fluorometric assays | Enzyme activity on DBS extracts | Biotinidase deficiency, galactosemia (GALT activity and total galactose), lysosomal storage disorders such as Pompe disease, MPS I, Krabbe |
| Hemoglobin analysis (HPLC, isoelectric focusing, capillary electrophoresis) | Separate hemoglobin variants | Sickle cell disease and other hemoglobinopathies |
| Real-time PCR | DNA-based quantitation | TREC (SCID), SMN1 exon 7 deletion (SMA), KREC (some programs, for X-linked agammaglobulinemia) |
| LC-MS/MS second-tier | Specific analyte measurement to raise specificity | 17-OHP steroid panels in CAH, methylmalonic acid or homocysteine in specific disorders, lysophosphatidylcholine C26:0 in X-ALD, psychosine in Krabbe |
| DNA sequencing second-tier | Variant detection | CFTR panels or sequencing after elevated IRT; confirmatory analysis for other conditions |
| Multivariate pattern analysis (for example, the CLIR tool) | Combines multiple analytes and covariates (age, birth weight, sex) into a score | Reduces false positives and improves detection for MS/MS profiles |

**Key Points**

- **TREC assay**: T-cell receptor excision circles are circular DNA byproducts of T-cell receptor gene rearrangement in thymocytes. Low or absent TRECs indicate T-cell lymphopenia, which includes SCID, and the assay also detects some non-SCID causes (for example, 22q11.2 deletion syndrome, trisomy 21, and preterm or illness-related lymphopenia).
- **SMA screening** targets homozygous deletion of *SMN1* exon 7, which accounts for most (about 95%) of SMA. Compound heterozygotes with a deletion plus a point variant are missed, and silent carriers are not identified.
- **Floating cutoffs** vary by instrument batch or population percentile, and fixed cutoffs rely on validated values. Programs balance sensitivity against the false-positive burden.

### Conditions Screened and Management

| Condition | Approximate Incidence | Primary Screen | Treatment or Action |
| --- | --- | --- | --- |
| Phenylketonuria (*PAH* deficiency) | ~1 in 10,000–15,000 | MS/MS phenylalanine and Phe/Tyr ratio | Phenylalanine-restricted diet; sapropterin for tetrahydrobiopterin-responsive forms; early dietary control prevents intellectual disability |
| MCAD deficiency (*ACADM*) | ~1 in 15,000 (varies by ancestry) | Elevated C8, C8/C10 ratio | Avoid fasting; emergency glucose during illness; common variant c.985A>G in people of Northern European ancestry |
| Congenital hypothyroidism | ~1 in 2,000–3,000 | TSH and/or T4 | Levothyroxine, ideally started within the first two weeks of life |
| Classic congenital adrenal hyperplasia (21-hydroxylase deficiency) | ~1 in 15,000 | 17-OHP (with gestational-age-adjusted cutoffs; second-tier LC-MS/MS) | Glucocorticoid and mineralocorticoid replacement; salt-wasting crisis risk in the first weeks |
| Classic galactosemia (GALT deficiency) | ~1 in 30,000–60,000 | GALT activity and/or total galactose | Galactose-free formula; risk of *E. coli* sepsis, liver disease, cataracts |
| Biotinidase deficiency | ~1 in 60,000 | Enzyme activity | Oral biotin |
| Cystic fibrosis | ~1 in 3,500 in people of European ancestry (varies) | IRT, then DNA panel or repeat IRT | Confirmatory sweat chloride test; CFTR modulators and multidisciplinary care |
| Sickle cell disease and other hemoglobinopathies | ~1 in 365 Black births in the US (varies globally) | Hemoglobin analysis | Penicillin prophylaxis, vaccination, hydroxyurea, comprehensive care |
| Severe combined immunodeficiency (SCID) | ~1 in 58,000 (US estimate) | TREC assay | Protective isolation; hematopoietic stem cell transplantation or gene therapy |
| Spinal muscular atrophy | ~1 in 10,000 | *SMN1* exon 7 deletion (PCR) | Disease-modifying therapies (for example, nusinersen, onasemnogene abeparvovec, risdiplam); *SMN2* copy number informs prognosis |
| Pompe disease | ~1 in 40,000 | GAA enzyme activity | Enzyme replacement therapy |
| X-linked adrenoleukodystrophy | ~1 in 15,000–20,000 | C26:0-lysophosphatidylcholine | Adrenal function and brain MRI surveillance; transplant or gene therapy for early cerebral disease |
| Krabbe disease | Rare | GALC enzyme activity; psychosine second-tier | Hematopoietic stem cell transplantation for presymptomatic early infantile forms in selected infants |

Incidence figures are approximate and differ among populations and studies. Panels differ among jurisdictions.

**Hemoglobinopathy reporting.** Newborns have predominantly fetal hemoglobin (F). Results list hemoglobins in decreasing order of amount. An FA pattern is normal, FAS indicates sickle cell trait, and FS indicates sickle cell disease (or S/β⁰-thalassemia), prompting urgent confirmation. Screening also identifies carriers, which has implications for parents and relatives.

**Cystic fibrosis.** An elevated IRT is followed by DNA panel testing, repeat IRT, or sequencing, depending on the program. A sweat chloride concentration of 60 mmol/L or higher supports a diagnosis of CF, 30 to 59 mmol/L is intermediate, and below 30 mmol/L makes CF unlikely. Infants with inconclusive results may be designated CFTR-related metabolic syndrome or CF screen-positive with inconclusive diagnosis (CRMS/CFSPID) and followed over time.

### Point-of-Care Newborn Screening

| Screen | Method | Key Elements |
| --- | --- | --- |
| Critical congenital heart disease (CCHD) | Pulse oximetry on the right hand and a foot, after 24 hours of life where possible | Commonly used algorithm: fail if oxygen saturation is below 90% in either site; pass if 95% or higher in either site with a difference of 3% or less; otherwise repeat after an hour, up to two repeats, and fail if the borderline result persists |
| Hearing | Otoacoustic emissions and/or automated auditory brainstem response | Early Hearing Detection and Intervention goals commonly stated as screening by 1 month, diagnosis by 3 months, and intervention by 6 months of age |

### Cutoffs, Second-Tier Testing, and Result Categories

Programs set cutoffs to achieve high sensitivity while keeping false positives manageable. Typical result categories are:

- **Normal (in range)**: no further action.
- **Borderline or out of range**: repeat specimen or second-tier testing.
- **Presumptive positive (urgent)**: immediate contact with the clinician and family for confirmatory testing and possible emergency evaluation.
- **Unsatisfactory specimen**: request a new sample.

**Second-tier testing** applies a more specific assay to the original specimen, increasing PPV without a new heel-stick.

**Example**

A two-tier cystic fibrosis screening model applied to 100,000 newborns with the following illustrative inputs: prevalence 1 in 3,500; first-tier IRT sensitivity 0.95 and specificity 0.95; second-tier DNA panel sensitivity 0.97 and specificity 0.99 among first-tier positives (assuming conditional independence, which is a simplification).

```python
def two_tier(prev, se1, sp1, se2, sp2, n=100_000):
    affected = n * prev
    unaffected = n - affected
    tp1, fp1 = affected * se1, unaffected * (1 - sp1)
    tp2, fp2 = tp1 * se2, fp1 * (1 - sp2)
    print(f"Tier 1 positives: {tp1 + fp1:.1f}")
    print(f"Tier 1 PPV: {tp1 / (tp1 + fp1):.4f}")
    print(f"Tier 2 positives: {tp2 + fp2:.1f}")
    print(f"Tier 2 PPV: {tp2 / (tp2 + fp2):.4f}")
    print(f"Cases detected: {tp2:.1f} of {affected:.1f}")

two_tier(1/3500, 0.95, 0.95, 0.97, 0.99)
```

**Output**

```text
Tier 1 positives: 5025.7
Tier 1 PPV: 0.0054
Tier 2 positives: 76.3
Tier 2 PPV: 0.3450
Cases detected: 26.3 of 28.6
```

The second tier sharply reduces the number of infants referred for further evaluation and raises PPV, at the cost of a small reduction in the number of cases detected. Real programs optimize cutoffs and strategies using local data.

### Newborn Screening Pathway

```mermaid
flowchart TD
    A["Birth"] --> B["Heel-prick dried blood spot at 24 to 48 hours; pulse oximetry; hearing screen"]
    B --> C["Transport to state or regional screening laboratory"]
    C --> D{"First-tier result"}
    D -->|"In range"| E["Report normal; clinician and family informed"]
    D -->|"Borderline"| F["Repeat specimen or second-tier test"]
    D -->|"Out of range, time-critical"| G["Immediate contact with clinician and family"]
    F --> H{"Result after repeat or second tier"}
    H -->|"Normalized"| E
    H -->|"Still abnormal"| G
    G --> I["Confirmatory diagnostic testing and specialist referral"]
    I --> J{"Diagnosis confirmed?"}
    J -->|"Yes"| K["Start treatment and long-term follow-up"]
    J -->|"No"| L["Close case; counsel on false positive or carrier status"]
```

### Follow-Up, Confirmation, and Long-Term Care

- **Confirmatory testing** differs by condition. Examples include plasma amino acids for PKU, plasma acylcarnitines with urine organic acids and *ACADM* sequencing for MCAD deficiency, sweat chloride testing and *CFTR* analysis for cystic fibrosis, flow cytometry for SCID, and *SMN1* and *SMN2* copy number analysis for SMA.
- **Interim management** is sometimes started before confirmation for time-critical conditions (for example, avoidance of fasting, switching to galactose-free formula, or emergency steroid coverage), according to specialist advice.
- **Communication**: results are delivered to the infant's clinician, with a defined pathway to specialists. Families receive clear explanation that a screen-positive result is not a diagnosis.
- **Long-term follow-up** tracks outcomes, treatment adherence, and complications, and it supports program evaluation.
- **Carrier and incidental findings**: screening for hemoglobinopathies and cystic fibrosis identifies carriers. Programs differ on how carrier results are reported and how families are counseled.

### Genomic Sequencing in Newborn Screening

Genomic approaches (targeted panels, exome, or genome sequencing on DBS DNA) are under study as an addition to, or replacement for, biochemical screening. Research programs include BabySeq, GUARDIAN, BeginNGS, Early Check, and the Generation Study in Genomics England.

**Potential advantages**

- Screening for conditions without a reliable biochemical marker.
- Faster and more specific second-tier analysis.
- Identification of actionable conditions that manifest later in childhood.

**Open questions**

- Which genes and variants have enough evidence of penetrance and clinical utility for population screening.
- Management of variants of uncertain significance and of later-onset conditions.
- Performance across ancestries, given reference-data bias.
- Data storage, privacy, consent models, and cost.
- The risk of false reassurance if sequencing is used to replace validated biochemical screens.

Research findings are evolving, and no single approach has been established as standard of care in most programs. Verify current program policies.

### Quality Assurance and Governance

| Element | Prenatal Screening | Newborn Screening |
| --- | --- | --- |
| Laboratory certification | CLIA (US) and CAP or equivalents; ISO 15189 and national frameworks elsewhere | Public-health laboratories under CLIA or equivalent frameworks |
| Proficiency testing | External quality assessment for analytes and cfDNA | CDC Newborn Screening Quality Assurance Program and similar external programs |
| Operator credentialing | NT sonographer credentialing and audit | Not applicable |
| Performance monitoring | Median MoM tracking, DR and FPR audits, cfDNA failure rates | Cutoff review, false-positive and PPV tracking, timeliness metrics, unsatisfactory-specimen rates |
| Data systems | Software for risk calculation with population-specific parameters | Laboratory information systems, state and national data repositories, long-term follow-up registries |

### Ethical, Legal, and Social Implications

- **Informed choice versus routine practice**: prenatal screening should be presented as an option with balanced information about the conditions, test limitations, and choices after a result. Counseling is generally nondirective.
- **Disability-rights perspectives**: expansion of prenatal screening raises concerns about how conditions are perceived and how support for affected people is provided.
- **Newborn screening consent and specimen use**: programs vary between mandatory screening with opt-out and parental consent models. Retention of residual DBS for quality assurance or research has been contested in courts and legislatures in some jurisdictions, with policies differing by location.
- **False positives**: false-positive results cause parental anxiety and can affect bonding, with some studies describing lasting effects on how parents perceive their child's health.
- **Incidental and carrier information**: sex chromosome findings on cfDNA, maternal findings, and newborn carrier status raise questions about disclosure and consent.
- **Equity**: access to screening, diagnostic follow-up, and treatment is uneven, and reference data and performance estimates are less robust for some ancestries.
- **Privacy**: genetic data are familial, and storage and secondary use require governance.
- **Expansion pressure**: new therapies increase the number of treatable conditions, yet adding conditions requires evidence on test performance, natural history, and treatment benefit, and the capacity to deliver follow-up care.

### Limitations and Failure Modes

| Stage | Failure Mode | Mitigation |
| --- | --- | --- |
| Prenatal screening | Incorrect gestational dating, wrong covariates, poor NT technique | Ultrasound dating, covariate adjustment, operator credentialing and audit |
| cfDNA | Low fetal fraction, confined placental mosaicism, maternal copy-number variants, vanishing twin | Fetal fraction reporting, diagnostic confirmation of positives, counseling about limits |
| Prenatal diagnosis | Maternal cell contamination, culture artifacts, mosaicism, variants of uncertain significance | MCC testing, expert interpretation, parental testing |
| Newborn pre-analytic | Early collection, transfusion, parenteral nutrition, poor spot quality, delayed transit | Collection guidelines, repeat screening protocols, courier systems |
| Newborn analytic | Cutoff misplacement, assay interference, deletion-only SMA assay missing compound heterozygotes | Quality control, second-tier assays, clear statement of limitations |
| Newborn post-analytic | Communication failures, infants lost to follow-up, misunderstanding of presumptive results | Tracking systems, defined escalation, family education |
| Both | False reassurance after a negative screen | Counseling on residual risk and that screening does not detect all conditions |

**Key Points**

- A normal newborn screen does not rule out a condition. Clinicians should evaluate symptomatic infants regardless of prior screening results.
- A negative prenatal screen lowers but does not eliminate the chance of aneuploidy, and it does not exclude structural anomalies, single-gene disorders, or conditions outside the panel.
- Performance values quoted in the literature depend on the population, assay version, and study design, and may not transfer to a particular laboratory or patient.

### Worked Scenarios

**Example**

*Prenatal scenario.* A patient at 12 weeks has a first-trimester combined screen reporting a trisomy 21 risk above the program cutoff.

1. **Post-test counseling** explains that the result is a risk estimate and describes the options: cfDNA screening for a more sensitive and specific second-line test, or diagnostic CVS or amniocentesis for a definitive result.
2. If the patient chooses cfDNA and the result is high chance for trisomy 21, **diagnostic testing** is offered, and QF-PCR or FISH gives a rapid answer, with karyotype or CMA to define the full chromosomal picture.
3. Detailed ultrasound assesses structural findings and guides further testing.
4. The patient decides how to proceed with counseling support, and delivery and neonatal planning can begin if the pregnancy continues.

*Newborn scenario.* The day-2 dried blood spot shows a markedly elevated octanoylcarnitine (C8) and an elevated C8/C10 ratio.

1. The screening laboratory classifies the result as presumptive positive for MCAD deficiency and **contacts the infant's clinician the same day**.
2. The infant is evaluated clinically, and feeding is arranged at short intervals with no prolonged fasting. If the infant is unwell or has low blood glucose, urgent evaluation and intravenous glucose are needed.
3. **Confirmatory testing** includes plasma acylcarnitines, urine organic acids (looking for characteristic acylglycines), and *ACADM* sequencing.
4. If confirmed, the family receives counseling on fasting avoidance, an emergency plan for intercurrent illness, and recurrence risk. Parental and sibling testing may be offered.
5. If not confirmed, the case is closed with an explanation that the result was a false positive, and any carrier finding is communicated according to program policy.

**Conclusion**

Prenatal and newborn screening are complementary public-health and clinical tools. Prenatal screening estimates fetal risk to support informed choice and planning, and it has been transformed by cfDNA analysis. Newborn screening achieves presymptomatic treatment through biochemical, enzymatic, molecular, and point-of-care methods. In both, test performance must be interpreted with prevalence-aware statistics, positive results require confirmatory diagnosis, and negative results carry residual risk. Quality assurance, timely follow-up, nondirective counseling, equity, and careful governance of expansion and genomic technologies determine whether screening achieves its intended benefit.

**Related Topics**

- Chromosomal abnormalities and cytogenetics
- Cell-free DNA biology and noninvasive prenatal testing technology
- Prenatal diagnosis by chromosomal microarray and exome sequencing
- Expanded carrier screening and Bayesian residual risk
- Inborn errors of metabolism and biochemical genetics
- Tandem mass spectrometry and DBS assay validation
- Severe combined immunodeficiency and T-cell receptor excision circles
- Spinal muscular atrophy therapies and presymptomatic treatment
- Cystic fibrosis diagnosis and CFTR modulators
- Genomic newborn screening research and ethics
- Genetic counseling and informed consent practice
- Health equity in genetic screening programs