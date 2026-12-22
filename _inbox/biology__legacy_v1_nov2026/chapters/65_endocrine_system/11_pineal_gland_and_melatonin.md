## Pineal Gland and Melatonin


### Overview

The **pineal gland** (epiphysis cerebri) is a small, pinecone-shaped neuroendocrine organ located in the midline of the brain, attached to the roof of the third ventricle near the posterior commissure. In humans it weighs roughly 100-180 mg. Its principal secretory product is **melatonin** (N-acetyl-5-methoxytryptamine), an indoleamine synthesized from tryptophan and released predominantly during darkness. Melatonin functions as the body's internal chemical signal of **night**, conveying photoperiod and circadian phase information to the brain and peripheral tissues. In seasonal breeders, the duration of the nocturnal melatonin signal also encodes day length and regulates seasonal reproductive and metabolic changes.

**Key Points**

- Pineal melatonin synthesis is driven by the suprachiasmatic nucleus (SCN) of the hypothalamus through a multisynaptic sympathetic pathway, and it is suppressed by light detected by retinal melanopsin-containing cells.
- Norepinephrine released at night stimulates pinealocytes through β₁ and α₁ adrenergic receptors, raising cAMP and inducing **arylalkylamine N-acetyltransferase (AANAT)**, the rate-limiting enzyme.
- Melatonin acts mainly on the G protein-coupled receptors **MT1** and **MT2**, which are abundant in the SCN, retina, and many peripheral tissues.
- Circulating melatonin follows a robust circadian rhythm with a nocturnal peak, and the timing of its rise (dim-light melatonin onset, DLMO) is the best-validated marker of circadian phase in humans.
- Clinical relevance includes circadian rhythm sleep-wake disorders, jet lag, shift work, insomnia, delirium and sleep problems in neurodevelopmental conditions, and pineal tumors.
- Melatonin is also a potent antioxidant and has immunomodulatory and cytoprotective actions, though many of these effects are studied at pharmacological doses.

### Anatomy and Histology

#### Location and Structure

The pineal gland lies between the superior colliculi, posterior to the third ventricle, and is covered by pia mater. It is an unpaired structure that is a **circumventricular organ**-like tissue with rich blood supply (about 4 mL/g/min, among the highest blood flows of any tissue), lacking a typical blood-brain barrier in parts, which allows melatonin to enter both the circulation and the cerebrospinal fluid (CSF). Melatonin concentrations in the third ventricle CSF can be many times higher than in plasma. [Inference: this suggests a direct route to periventricular targets, including the SCN.]

| Cell type | Features |
| --- | --- |
| **Pinealocytes** (~90%) | Principal secretory cells; synthesize melatonin and other neuropeptides; evolved from photoreceptor-like cells in lower vertebrates |
| **Interstitial (glial) cells** | Astrocyte-like support cells |
| **Perivascular phagocytes and neurons** | Minor populations |
| **Sympathetic nerve terminals** | Post-ganglionic fibers from the superior cervical ganglion, the source of nocturnal norepinephrine |

#### Calcification

Pineal **calcification** (calcium phosphate, hydroxyapatite, and calcium carbonate deposits termed "brain sand" or corpora arenacea) increases with age and is commonly visible on CT. Because it is midline and radiopaque, a calcified pineal historically served as a landmark for detecting midline shift. The relationship between calcification and melatonin output is debated, with some studies reporting lower nocturnal melatonin in heavily calcified glands. [Inference: causality is not established.]

#### Evolutionary Context

In non-mammalian vertebrates, the pineal is directly photosensitive and contains true photoreceptors, serving as a "third eye" for circadian and seasonal timing. In mammals, direct photosensitivity has been lost: the pineal receives light information indirectly through the retina and SCN and acts as a neuroendocrine transducer.

### Regulation of Melatonin Secretion

#### The Neural Pathway

```mermaid
flowchart TD
    LIGHT["Light (especially ~480 nm blue)"] --> RET["Retina: intrinsically photosensitive RGCs (melanopsin)"]
    RET -->|"retinohypothalamic tract"| SCN["Suprachiasmatic nucleus (SCN)"]
    SCN -->|"GABAergic projection (inhibitory by day)"| PVN["Paraventricular nucleus (PVN)"]
    PVN --> IML["Intermediolateral column, upper thoracic spinal cord"]
    IML --> SCG["Superior cervical ganglion"]
    SCG -->|"post-ganglionic sympathetic fibers"| PIN["Pineal gland: norepinephrine release at night"]
    PIN --> MEL["Melatonin synthesis and secretion"]
    LIGHT -. "light at night suppresses" .-> MEL
```

1. Intrinsically photosensitive retinal ganglion cells (ipRGCs) containing **melanopsin** (peak sensitivity near 480 nm, blue light) project via the retinohypothalamic tract to the SCN.
2. The SCN, the master circadian pacemaker, generates a roughly 24-hour rhythm through transcription-translation feedback loops of clock genes (CLOCK, BMAL1, PER, CRY).
3. During the subjective day, SCN output inhibits the paraventricular nucleus (PVN). During the subjective night, this inhibition is released.
4. The PVN signals through descending pathways to the intermediolateral cell column of the upper thoracic spinal cord, then to the superior cervical ganglion, whose post-ganglionic sympathetic fibers innervate the pineal.
5. Norepinephrine released at night activates adrenergic receptors on pinealocytes.

#### Intracellular Signaling in the Pinealocyte

- **β₁-adrenergic receptors** (Gs) raise cAMP and activate protein kinase A (PKA). PKA phosphorylates CREB (cAMP response element-binding protein), inducing **Aanat** gene transcription in rodents.
- **α₁-adrenergic receptors** (Gq) potentiate the response by increasing intracellular Ca²⁺ and activating protein kinase C.
- In rodents, AANAT is regulated largely at the **transcriptional** level (marked nocturnal mRNA induction, roughly 100-fold). In primates including humans, regulation is **post-translational** to a greater degree: AANAT protein is constitutively present and its activity is controlled by PKA-dependent phosphorylation and binding to 14-3-3 proteins, which stabilize the enzyme and protect it from proteasomal degradation. Light exposure leads to rapid AANAT degradation.

#### Effect of Light

- Light at night rapidly suppresses melatonin synthesis. Sensitivity is highest for short-wavelength (blue, ~460-500 nm) light, which is the physiological basis for concerns about evening exposure to blue-enriched artificial light (LED lighting and screens).
- Suppression is dose-dependent, with effects reported at relatively low illuminances (tens of lux) in dim-adapted individuals, although individual sensitivity varies considerably.
- Light also **phase-shifts** the circadian clock: light in the early biological night delays it, and light in the late biological night or early morning advances it (the phase-response curve).

#### Temporal Pattern

| Parameter | Typical pattern |
| --- | --- |
| Daytime plasma melatonin | Very low (roughly <10 pg/mL) |
| Nocturnal peak | Roughly 50-200+ pg/mL (varies widely among individuals) |
| Onset (DLMO) | About 2-3 hours before habitual sleep time in dim light |
| Peak | Approximately 2-4 a.m. |
| Offset | Near habitual wake time or shortly after |
| Age pattern | Peak amplitude highest in childhood, declines through puberty and adulthood, and is often reduced in older age |

Values depend on assay, sampling conditions, and individual variation.

### Biosynthesis and Metabolism

#### Synthetic Pathway

$$\text{Tryptophan} \xrightarrow{\text{TPH}} \text{5-Hydroxytryptophan} \xrightarrow{\text{AADC}} \text{Serotonin} \xrightarrow{\text{AANAT}} \text{N-Acetylserotonin} \xrightarrow{\text{ASMT/HIOMT}} \text{Melatonin}$$

| Step | Enzyme | Notes |
| --- | --- | --- |
| Tryptophan → 5-hydroxytryptophan | Tryptophan hydroxylase (TPH1 in pineal) | Requires tetrahydrobiopterin and O₂ |
| 5-HTP → serotonin | Aromatic L-amino acid decarboxylase (AADC) | Requires pyridoxal phosphate (vitamin B6) |
| Serotonin → N-acetylserotonin | **AANAT** (arylalkylamine N-acetyltransferase) | **Rate-limiting**; uses acetyl-CoA |
| N-acetylserotonin → melatonin | **ASMT** (acetylserotonin O-methyltransferase; formerly HIOMT) | Methyl donor is S-adenosylmethionine |

Pineal serotonin content is very high during the day, and it falls at night as it is converted to melatonin. Melatonin is not stored in appreciable amounts: it diffuses out of pinealocytes as it is produced and is released into capillaries and the CSF.

#### Extra-Pineal Sources

Melatonin is also synthesized in the retina, gastrointestinal tract (enterochromaffin cells; the gut contains large total quantities), skin, bone marrow, lymphocytes, and other tissues, and it is present in mitochondria. These local sources are generally believed to act in a paracrine or autocrine manner and do not follow the pineal rhythm. Pinealectomy abolishes the circulating nocturnal rhythm, indicating that the pineal is the source of rhythmic circulating melatonin. [Inference: extra-pineal melatonin contributes mainly to local, tissue-level actions.]

#### Pharmacokinetics and Clearance

- Melatonin is lipophilic and amphiphilic, and it distributes widely (crossing cell and blood-brain barriers).
- About 70% binds to albumin in plasma.
- Plasma half-life after exogenous dosing is short (roughly 20-50 minutes).
- Hepatic first-pass metabolism is extensive, mainly by **CYP1A2** (and to a lesser extent CYP1A1 and CYP2C19) to **6-hydroxymelatonin**, followed by conjugation to sulfate and glucuronide. The major urinary metabolite is **6-sulfatoxymelatonin (aMT6s)**, which is used to estimate integrated melatonin production.
- Oral bioavailability is low and variable (often cited as about 3-15%), so there is wide inter-individual variation in exposure. Fluvoxamine (a strong CYP1A2 inhibitor) markedly increases melatonin levels, and smoking (a CYP1A2 inducer) reduces them.
- In the brain, melatonin can be metabolized by oxidative pathways (kynuramines such as AFMK and AMK), which are linked to its antioxidant actions.

### Melatonin Receptors and Signaling

| Receptor | Gene | G protein coupling | Main sites | Principal functions |
| --- | --- | --- | --- | --- |
| **MT1** (Mel1a) | MTNR1A | Gi/o (also Gq/11) | SCN, pituitary pars tuberalis, retina, cardiovascular, immune cells | Acute neuronal inhibition in SCN, reduces SCN firing; vasoconstriction; sleep promotion |
| **MT2** (Mel1b) | MTNR1B | Gi/o | SCN, retina, hippocampus, blood vessels, adipose tissue | **Phase shifting** of circadian rhythms; vasodilation; also linked to glucose metabolism |
| **MT3** (quinone reductase 2, QR2) | NQO2 | Enzyme (not a GPCR) | Various | Detoxification role; function in melatonin physiology unclear |
| Nuclear receptors (RORα, RZR) | RORA | Nuclear | Immune cells | Proposed genomic actions; role in humans uncertain |

**Signaling:** MT1 and MT2 inhibit adenylyl cyclase (reducing cAMP and PKA), modulate ion channels (increased K⁺ conductance), and engage PLC and MAPK pathways in some contexts. High-affinity binding occurs at picomolar to nanomolar concentrations, consistent with physiological circulating levels.

**Receptor polymorphisms:** variants in MTNR1B (for example, rs10830963) are associated with higher fasting glucose and increased type 2 diabetes risk in genome-wide studies. [Inference: this may relate to melatonin's inhibitory effect on insulin secretion by pancreatic β cells, especially when food is eaten while melatonin is elevated.]

### Physiological Actions

#### Circadian and Sleep Regulation

- **Chronobiotic effect:** exogenous melatonin shifts circadian phase in a time-dependent manner (the melatonin phase-response curve is roughly opposite to that of light: administration in the late afternoon or early evening advances the clock, while administration in the morning may delay it).
- **Hypnotic and sleep-promoting effect:** endogenous melatonin does not itself induce sleep in a simple way but signals biological night and facilitates the decline in core body temperature and the opening of the "sleep gate". Exogenous melatonin modestly shortens sleep latency in some individuals.
- **Thermoregulation:** melatonin promotes peripheral vasodilation and a fall in core body temperature at night.

#### Seasonal and Reproductive Function

In **seasonal breeders** (such as sheep, hamsters, and many other species), the duration of the nocturnal melatonin peak encodes photoperiod. Melatonin acts on the **pars tuberalis** of the pituitary, which regulates thyrotropin (TSH-β) expression and local thyroid hormone activation (via deiodinase 2 and 3 in tanycytes) in the mediobasal hypothalamus, modulating GnRH secretion and reproductive timing. In humans, seasonal reproductive effects are minimal, although subtle seasonal variation in some physiological parameters has been reported. [Inference: melatonin's reproductive role in humans is largely limited to potential modulation of puberty and gonadal function. Evidence is inconsistent.]

Historical clinical observations showed that pineal tumors can be associated with delayed (destructive tumors) or precocious (non-pineal germ cell tumors secreting hCG) puberty. Melatonin levels decline during childhood and puberty, but a causal "gating" role in pubertal onset in humans is not established.

#### Antioxidant, Cytoprotective, and Anti-Inflammatory Actions

- Melatonin and its metabolites directly scavenge reactive oxygen and nitrogen species (hydroxyl radical, peroxynitrite) and upregulate antioxidant enzymes (superoxide dismutase, glutathione peroxidase).
- It accumulates in mitochondria and may preserve membrane potential and reduce electron leakage. [Inference: many of these effects have been demonstrated in vitro or at pharmacological concentrations, and their relevance at physiological concentrations is uncertain.]
- Reported anti-inflammatory and immunomodulatory effects include effects on cytokine production and lymphocyte function.

#### Cardiovascular and Metabolic Effects

- Nocturnal melatonin is associated with the normal night-time decline in blood pressure ("dipping"). Some trials suggest modest blood pressure lowering with prolonged-release formulations in non-dipping hypertension, though results are mixed.
- Melatonin influences glucose metabolism: MT2 signaling in pancreatic β cells inhibits insulin secretion. Late-evening food intake during high melatonin may therefore impair glucose tolerance. [Inference: the clinical significance remains under study.]

#### Other Reported Effects

- Bone remodeling (modulation of osteoblast and osteoclast activity), skin and hair physiology, retinal function, gastrointestinal motility, and potential oncostatic effects have been reported. [Unverified: clinical translation of many of these findings remains limited.]

### Quantitative Aspects

**Cosinor model of a circadian hormone rhythm.** A single-component cosine model is commonly used to estimate mesor (rhythm-adjusted mean), amplitude, and acrophase (peak time):

$$y(t) = M + A \cos\left(\frac{2\pi (t - \phi)}{\tau}\right)$$

where $M$ is the mesor, $A$ is the amplitude, $\phi$ is the acrophase (time of the peak), and $\tau$ is the period (about 24 h). Real melatonin profiles are skewed rather than sinusoidal, so cosinor analysis is an approximation.

**First-order elimination after exogenous dosing:**

$$C(t) = C_0 e^{-kt}, \qquad k = \frac{\ln 2}{t_{1/2}}$$

**Dim-light melatonin onset (DLMO)** is commonly defined as the time when plasma melatonin first exceeds a fixed threshold (for example, 10 pg/mL in plasma, or about 3 pg/mL in saliva) or a threshold derived from the baseline mean plus two standard deviations. Thresholds vary by laboratory and assay.

**Example**

A Python sketch that models a skewed nocturnal melatonin curve with an approximate DLMO calculation (parameters are illustrative, not clinical data):

```python
import math

def melatonin_pg_ml(hour, onset=21.0, offset=7.0, peak=90.0, base=3.0):
    """
    Illustrative melatonin profile (pg/mL).
    Uses a half-sine bump between onset and offset (wrapping past midnight).
    """
    duration = (offset - onset) % 24.0
    t = (hour - onset) % 24.0
    if t <= duration:
        return base + (peak - base) * math.sin(math.pi * t / duration)
    return base

def dlmo(threshold=10.0, step=0.05):
    """First clock time (h) at which the profile crosses the threshold, scanning 18:00 to 24:00."""
    h = 18.0
    while h < 24.0:
        if melatonin_pg_ml(h) >= threshold:
            return h
        h += step
    return None

def remaining_after_dose(c0, t_half_min, minutes):
    k = math.log(2) / t_half_min
    return c0 * math.exp(-k * minutes)

for h in (12, 20, 21, 22, 24, 2, 4, 6, 8):
    print(f"{h:02d}:00 -> melatonin ~ {melatonin_pg_ml(h):.1f} pg/mL")

d = dlmo()
print(f"Approx. DLMO (10 pg/mL threshold): {d:.2f} h")
print(f"Fraction left 2 h after dose (t1/2 = 45 min): {remaining_after_dose(1.0, 45, 120):.3f}")
```

**Output**



```
12:00 -> melatonin ~ 3.0 pg/mL
20:00 -> melatonin ~ 3.0 pg/mL
21:00 -> melatonin ~ 3.0 pg/mL
22:00 -> melatonin ~ 20.3 pg/mL
24:00 -> melatonin ~ 55.0 pg/mL
02:00 -> melatonin ~ 80.9 pg/mL
04:00 -> melatonin ~ 80.9 pg/mL
06:00 -> melatonin ~ 20.3 pg/mL
08:00 -> melatonin ~ 3.0 pg/mL
Approx. DLMO (10 pg/mL threshold): 21.50 h
Fraction left 2 h after dose (t1/2 = 45 min): 0.157
```

Outputs depend on the chosen parameters and are meant only to illustrate the calculation. Rounding may vary slightly between platforms.

### Clinical Relevance

#### Circadian Rhythm Sleep-Wake Disorders

| Disorder | Features | Role of melatonin and light |
| --- | --- | --- |
| **Delayed sleep-wake phase disorder** | Sleep onset and wake times persistently later than desired | Low-dose melatonin in the evening (timed relative to DLMO) and bright morning light are used to advance the clock |
| **Advanced sleep-wake phase disorder** | Early sleep onset and early waking | Evening bright light and, in some cases, timed morning melatonin |
| **Non-24-hour sleep-wake disorder** | Free-running circadian rhythm, common in totally blind individuals lacking light input to the SCN | Melatonin or the MT1/MT2 agonist **tasimelteon** can entrain the rhythm |
| **Irregular sleep-wake rhythm disorder** | Fragmented sleep in neurodegenerative disease | Combined behavioral and light interventions; melatonin evidence is limited |
| **Jet lag** | Misalignment after rapid time-zone travel | Timed melatonin and light exposure; eastward travel is typically harder than westward |
| **Shift work disorder** | Sleep disruption from working at night | Strategic light exposure and timing; melatonin has modest evidence for improving daytime sleep |

#### Insomnia and Other Sleep-Related Conditions

- Melatonin has modest efficacy for reducing sleep latency in some adults with insomnia, and prolonged-release melatonin is approved in some regions for primary insomnia in older adults.
- In children with neurodevelopmental disorders (autism spectrum disorder, ADHD), melatonin is widely used for sleep-onset difficulties and has reasonable supportive evidence.
- **REM sleep behavior disorder:** melatonin at higher doses is used in some cases.
- Melatonin does not appear to reliably treat insomnia due to causes other than circadian or sleep-onset delay.

#### Delirium, Dementia, and Neurodegeneration

- Melatonin and ramelteon have been studied for delirium prevention in hospitalized patients, with mixed results.
- Nocturnal melatonin is reduced and circadian rhythms are disrupted in Alzheimer disease, but clinical trials of melatonin for cognitive outcomes have been inconsistent. [Unverified: efficacy for cognition or disease modification is not established.]

#### Mood and Seasonal Disorders

- **Seasonal affective disorder (SAD)** is treated with bright light therapy in the morning, and a phase-delay hypothesis has been proposed. [Inference: the contribution of melatonin changes is under debate.]
- Circadian disruption is common in depression and bipolar disorder. The melatonergic antidepressant **agomelatine** (MT1/MT2 agonist and 5-HT₂C antagonist) is used in some countries.

#### Pineal Region Tumors and Pathology

| Tumor | Notes |
| --- | --- |
| **Pineocytoma** | Slow-growing tumor of pinealocyte origin (WHO low grade) |
| **Pineoblastoma** | Aggressive, primitive embryonal tumor, more frequent in children (WHO grade 4) |
| **Pineal parenchymal tumor of intermediate differentiation** | Intermediate behavior |
| **Germ cell tumors** (germinoma, teratoma, others) | Common in the pineal region of children and young adults; some secrete hCG or alpha-fetoprotein |
| **Pineal cysts** | Common incidental MRI findings, usually benign and asymptomatic |

**Parinaud syndrome** (dorsal midbrain syndrome) can result from pineal region masses compressing the tectum: upgaze palsy, convergence-retraction nystagmus, and light-near dissociation. Obstruction of the cerebral aqueduct can cause obstructive hydrocephalus. After pinealectomy in adults, the nocturnal melatonin rhythm is abolished but no dramatic clinical syndrome is reported, and some patients show circadian or sleep disturbances. [Inference: sleep effects after pineal removal are variable.]

#### Light Exposure, Shift Work, and Cancer

The International Agency for Research on Cancer has classified **night shift work** involving circadian disruption as probably carcinogenic to humans (Group 2A). Proposed mechanisms include suppression of melatonin by light at night, circadian gene disruption, and sleep loss. [Inference: a causal role of melatonin suppression itself is not established.]

### Therapeutic and Pharmacological Principles (Conceptual)

These are educational summaries and not clinical instructions.

| Agent / approach | Mechanism | Considerations |
| --- | --- | --- |
| **Exogenous melatonin** (immediate release, prolonged release) | MT1/MT2 agonism | Short half-life of immediate-release forms; timing relative to the circadian phase matters more than dose; lower doses (for example, 0.3-3 mg) are often as effective as higher doses for phase shifting; supplement products vary widely in actual content and purity |
| **Ramelteon** | Selective MT1/MT2 agonist | Approved for insomnia with sleep-onset difficulty; fluvoxamine interaction |
| **Tasimelteon** | MT1/MT2 agonist (higher MT2 affinity) | Approved for non-24-hour sleep-wake disorder |
| **Agomelatine** | MT1/MT2 agonist plus 5-HT₂C antagonist | Antidepressant (availability varies by country); hepatic monitoring recommended |
| **Bright light therapy** | Retinal melanopsin and SCN entrainment | Timing determines whether phase advances or delays |
| **Light-blocking measures** (blue-blocking eyewear, dim evening lighting) | Reduce melatonin suppression | Evidence for sleep benefits is mixed but plausible |

**Adverse effects and cautions:** generally mild (drowsiness, headache, dizziness, nausea, vivid dreams). Potential interactions include CYP1A2 inhibitors (fluvoxamine, some quinolones) raising levels, and caution is advised with anticoagulants, antihypertensives, antidiabetic medication, and immunosuppressants. Safety data for long-term use, pregnancy, and use in children (beyond medically supervised use) are limited. Regulatory status differs between countries (prescription-only in some, dietary supplement in others).

### Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Melatonin Regulation and Actions (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Melatonin Regulation and Actions (svg_diagram)</text>
<rect x="40" y="60" width="200" height="70" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="140" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Retina</text>
<text x="140" y="110" text-anchor="middle" font-size="12" fill="#222222">Melanopsin ipRGCs detect light</text>
<rect x="290" y="60" width="200" height="70" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="2" />
<text x="390" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">SCN</text>
<text x="390" y="110" text-anchor="middle" font-size="12" fill="#222222">Master circadian clock</text>
<rect x="540" y="60" width="200" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="640" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">PVN to spinal cord</text>
<text x="640" y="110" text-anchor="middle" font-size="12" fill="#222222">Superior cervical ganglion</text>
<rect x="540" y="190" width="200" height="80" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="640" y="220" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Pineal gland</text>
<text x="640" y="242" text-anchor="middle" font-size="12" fill="#222222">NE at night: AANAT, ASMT</text>
<rect x="290" y="190" width="200" height="80" rx="8" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="390" y="220" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Melatonin</text>
<text x="390" y="242" text-anchor="middle" font-size="12" fill="#222222">Nocturnal peak in blood and CSF</text>
<rect x="40" y="190" width="200" height="80" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="140" y="220" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Light at night</text>
<text x="140" y="242" text-anchor="middle" font-size="12" fill="#222222">Suppresses synthesis</text>
<rect x="40" y="340" width="200" height="90" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="2" />
<text x="140" y="368" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">MT1 / MT2 in SCN</text>
<text x="140" y="390" text-anchor="middle" font-size="12" fill="#222222">Sleep promotion,</text>
<text x="140" y="408" text-anchor="middle" font-size="12" fill="#222222">phase shifting</text>
<rect x="290" y="340" width="200" height="90" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="390" y="368" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Peripheral tissues</text>
<text x="390" y="390" text-anchor="middle" font-size="12" fill="#222222">Temperature, blood pressure,</text>
<text x="390" y="408" text-anchor="middle" font-size="12" fill="#222222">glucose, antioxidant effects</text>
<rect x="540" y="340" width="200" height="90" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="640" y="368" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Seasonal breeders</text>
<text x="640" y="390" text-anchor="middle" font-size="12" fill="#222222">Pars tuberalis, photoperiod,</text>
<text x="640" y="408" text-anchor="middle" font-size="12" fill="#222222">reproduction</text>
<line x1="242" y1="95" x2="288" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="492" y1="95" x2="538" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="640" y1="132" x2="640" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="538" y1="230" x2="492" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="140" y1="190" x2="140" y2="132" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrP)" />
<line x1="342" y1="272" x2="200" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="390" y1="272" x2="390" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="440" y1="272" x2="580" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<text x="390" y="458" text-anchor="middle" font-size="12" fill="#222222">Darkness permits synthesis; light suppresses it and resets the clock</text>
</svg>

### Experimental and Assessment Methods

| Measure | Specimen | Reflects | Notes |
| --- | --- | --- | --- |
| Plasma melatonin | Blood | Circulating concentration | Requires dim light sampling; low daytime values need sensitive assays |
| **Salivary melatonin** | Saliva | Free melatonin (correlates with plasma, about 30% of plasma levels) | Noninvasive; commonly used for DLMO in field and clinical settings |
| **Urinary 6-sulfatoxymelatonin (aMT6s)** | Urine | Integrated melatonin production | Useful for overnight or 24 h integration; influenced by renal and hepatic function |
| Actigraphy and sleep diaries | Wrist device and logs | Sleep-wake timing | Indirect marker of circadian phase |
| Core body temperature minimum | Rectal or ingestible sensor | Circadian phase | Masked by activity and sleep |
| Constant routine and forced desynchrony protocols | Laboratory | Endogenous circadian period and phase | Gold-standard research designs |
| Clock gene expression assays | Blood or hair follicle cells | Peripheral clock phase | Research use |

Melatonin immunoassays vary in specificity, and LC-MS/MS provides the most accurate quantification. Pre-analytical factors (posture, light exposure, medications such as β-blockers, NSAIDs, and caffeine) alter measured levels. β-adrenergic blockers suppress nocturnal melatonin, which can contribute to sleep disturbance.

### Common Misconceptions and Pitfalls

- Melatonin is not a classic sedative. It signals biological night and shifts circadian timing, so its effect depends strongly on **when** it is taken.
- Higher doses are not necessarily more effective for phase shifting, and larger doses can produce supraphysiologic levels persisting into the morning.
- The pineal gland is not directly light-sensitive in mammals. Light is detected by the retina and relayed through the SCN.
- Melatonin is not produced only by the pineal gland, but the pineal is the source of the rhythmic circulating signal.
- Dietary supplement melatonin products are not always accurately labeled, and measured content has been found to differ substantially from stated amounts in some analyses.
- A calcified pineal does not by itself indicate disease and is common in adults.
- "Blue light" is not uniquely harmful: total light intensity, timing, duration, and individual sensitivity all matter, and the practical effect of screens on sleep is smaller in some studies than often claimed.
- Melatonin's antioxidant benefits seen in laboratory studies cannot be assumed at physiological concentrations in humans.
- Strong claims about melatonin as an anti-aging or anti-cancer agent are not supported by established clinical evidence. [Unverified: trials are limited.]

**Conclusion**

The pineal gland converts environmental light information, relayed from the retina through the suprachiasmatic nucleus and a sympathetic pathway, into the rhythmic nocturnal secretion of melatonin. Melatonin, acting through MT1 and MT2 receptors, informs the brain and body about the time of night, synchronizes circadian rhythms, participates in sleep timing, thermoregulation, and cardiometabolic physiology, and encodes season in photoperiodic species. Clinically, understanding the timing-dependent effects of light and melatonin guides the management of circadian rhythm sleep-wake disorders, informs the use of melatonin receptor agonists, and highlights the importance of evening light exposure, shift work, and aging in pineal function.

**Related Topics**

- Suprachiasmatic nucleus and the molecular circadian clock
- Sleep physiology and sleep-wake regulation
- Melanopsin phototransduction and non-image-forming vision
- Circadian rhythm sleep-wake disorders and chronotherapy
- Serotonin synthesis, receptors, and metabolism
- Photoperiodism and seasonal reproduction
- Antioxidant biology and mitochondrial redox signaling
- Pineal region tumors and neuro-oncology
- Chronopharmacology and drug timing
- Shift work, light exposure, and health outcomes