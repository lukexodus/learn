## Circadian Regulation of Metabolism


### Overview

Circadian rhythms are endogenous, self-sustained oscillations with a period of approximately 24 hours that anticipate and adapt physiology to the predictable daily cycle of light, feeding, activity, and temperature. In mammals, virtually every nucleated cell contains a molecular clock, and a substantial fraction of the transcriptome, proteome, and metabolome in metabolic tissues (liver, skeletal muscle, adipose tissue, pancreas, gut) oscillates with a 24-hour rhythm. Circadian control ensures that anabolic and catabolic processes are temporally partitioned: for example, energy storage and lipogenesis during the active/fed phase, and mobilization of glycogen, gluconeogenesis, and ketogenesis during the rest/fasted phase.

**Key Points**

- The mammalian circadian system is **hierarchical**: a master pacemaker in the hypothalamic **suprachiasmatic nucleus (SCN)** is entrained mainly by light, and it synchronizes **peripheral clocks** in metabolic tissues, which are also strongly entrained by **feeding time**.
- The core clock is a set of interlocked **transcription-translation feedback loops (TTFLs)** built on CLOCK/BMAL1, PER/CRY, REV-ERB/ROR, and additional regulators.
- Clock factors directly regulate metabolic enzymes and transporters, and metabolic state (NAD⁺, AMPK, mTOR, redox, heme, insulin, glucocorticoids) feeds back on the clock, giving a **bidirectional** clock-metabolism relationship.
- **Circadian misalignment** (shift work, social jet lag, night eating, sleep restriction) is associated with obesity, insulin resistance, type 2 diabetes, dyslipidemia, hypertension, and cardiovascular disease.
- Timing of food intake, light exposure, exercise, and medication (**chrono-nutrition** and **chronopharmacology**) are emerging levers for metabolic health.

---

### Organization of the Mammalian Circadian System

#### Hierarchy

| Level | Location | Main synchronizer (Zeitgeber) | Function |
| --- | --- | --- | --- |
| Master clock | **SCN** (about 20,000 neurons in the anterior hypothalamus) | **Light** via intrinsically photosensitive retinal ganglion cells (ipRGCs; melanopsin) and the retinohypothalamic tract | Sets the phase of the organism; coordinates behavior (sleep/wake) and hormones |
| Peripheral clocks | Liver, muscle, adipose, pancreas, kidney, heart, gut, and other tissues | **Feeding/fasting**, insulin, glucocorticoids, temperature, exercise, SCN outputs (neural and humoral) | Regulate tissue-specific metabolic and physiological programs |
| Extra-SCN brain clocks | Hypothalamic nuclei (arcuate, dorsomedial), hippocampus, and others | Feeding, arousal, and other cues | Mediate feeding behavior, food anticipation |

**Zeitgebers** ("time givers") are external cues that entrain the clock; the **free-running period (τ)** is the intrinsic period observed without cues (about 24.2 h in humans on average; slightly shorter than 24 h in mice).

```mermaid
flowchart TD
    A[Light] --> B[ipRGCs and retinohypothalamic tract]
    B --> C[SCN master clock]
    C -->|neural: autonomic, hypothalamic| D[Peripheral clocks: liver, muscle, adipose, pancreas]
    C -->|humoral: glucocorticoids, melatonin, temperature| D
    E[Feeding and fasting cycles] --> D
    F[Exercise] --> D
    D --> G[Rhythmic metabolic gene expression]
    G --> H[Rhythmic metabolism: glucose, lipid, energy expenditure]
    H -->|metabolic feedback: NAD+, AMPK, heme, insulin| D
```

#### Phase Response and Entrainment

- **Light** resets the SCN with a phase-response curve: light in the early biological night delays the clock, and light in the late biological night advances it; light in the biological daytime has little effect.
- **Feeding** is the dominant Zeitgeber for many peripheral clocks. In mice, restricting food to the normal rest period **uncouples** liver (and other) peripheral clocks from the SCN, shifting hepatic clock phase by approximately 10 to 12 hours within days, while the SCN phase remains locked to the light-dark cycle.
- **Food-anticipatory activity (FAA)** is behavior that anticipates a daily meal; it appears to depend on a distributed network and is not confined to the SCN [Inference: the precise neural substrates remain debated].

---

### Molecular Clock Machinery

#### Core Transcription-Translation Feedback Loops

```mermaid
flowchart TD
    subgraph Core_loop
        A[CLOCK:BMAL1 heterodimer] -->|binds E-box| B[Per1, Per2, Per3, Cry1, Cry2 transcription]
        B --> C[PER and CRY proteins accumulate]
        C -->|nuclear entry, PER:CRY complex| D[Inhibits CLOCK:BMAL1 activity]
        D -.->|repression| A
        E[CK1 delta/epsilon phosphorylate PER] --> F[FBXL3 targets CRY for degradation]
        C --> E
        C --> F
    end
    subgraph Stabilizing_loop
        A -->|E-box| G[Rev-erb alpha/beta and Ror alpha/beta/gamma]
        G --> H[REV-ERB represses Bmal1 via RORE]
        G --> I[ROR activates Bmal1 via RORE]
        H -.-> A
        I --> A
    end
    subgraph Output
        A -->|E-box| J[Clock-controlled genes: Dbp, Tef, Hlf, metabolic genes]
        J --> K[D-box output: PAR-bZIP factors]
    end
```

| Component | Role |
| --- | --- |
| **CLOCK** (or **NPAS2** in some tissues) with **BMAL1 (ARNTL)** | Basic helix-loop-helix PAS transcription factor heterodimer; activates transcription via **E-box** (CACGTG) elements. CLOCK has intrinsic histone acetyltransferase activity |
| **PER1/2/3** | Repressors; phosphorylated by **CK1δ/ε**, controlling their stability and timing |
| **CRY1/2** | Repressors; degradation controlled by **FBXL3** and **FBXL21** (F-box proteins); CRY contributes to repression of CLOCK:BMAL1 by direct binding |
| **REV-ERBα/β (NR1D1/2)** | Nuclear receptors that repress *Bmal1* (and other targets) via **RORE**; **heme is their physiological ligand**, linking clock function to heme and iron metabolism |
| **RORα/β/γ** | Nuclear receptors that activate *Bmal1* via ROREs |
| **DBP, TEF, HLF (PAR-bZIP)** and **NFIL3/E4BP4** | Output factors acting through **D-box** elements; DBP is a strong activator and NFIL3 a repressor |
| **CK1δ/ε mutations** | For example, the hamster *tau* mutation and human familial advanced sleep phase syndrome (*PER2* S662G or *CK1δ* variants) shorten the period |

**Timing of the core loop (approximate)**

$$\text{Period} \approx 24\ \text{h}$$

determined by the transcription, translation, post-translational modification (phosphorylation), nuclear entry, and degradation delays of the repressors.

#### Post-Transcriptional and Epigenetic Layers

- **Chromatin remodeling** and rhythmic histone modifications (for example, H3K4me3, H3K27ac, H3K9me) at clock-controlled genes; the histone methyltransferase MLL1 and deacetylases (HDAC3) coordinate rhythmic gene expression.
- **HDAC3**, recruited by REV-ERBα, is a key repressor of lipogenic genes in the liver.
- **Rhythmic RNA processing**, translation, and protein degradation contribute substantially: a considerable fraction of oscillating proteins have non-oscillating mRNAs [Inference: the exact proportion depends on tissue and method].
- **Non-transcriptional oscillators**: peroxiredoxin oxidation-reduction cycles persist in red blood cells (which lack a nucleus) and across kingdoms, indicating redox rhythms that can operate independently of TTFLs.

#### Tissue-Specific Programs

Only a small core of clock-controlled genes is shared across tissues; most oscillating transcripts are tissue-specific. Estimates suggest that a large percentage of protein-coding genes show circadian oscillation in at least one mouse tissue, with metabolic tissues (liver) showing particularly extensive rhythmic gene expression.

---

### Bidirectional Coupling Between Clock and Metabolism

```mermaid
flowchart LR
    A[Core clock: CLOCK/BMAL1, PER/CRY, REV-ERB/ROR] -->|transcriptional control| B[Metabolic enzymes, transporters, regulators]
    B --> C[Rhythmic metabolite levels and fluxes]
    C -->|NAD+, ATP/AMP, redox, heme, acetyl-CoA, insulin| D[Nutrient sensors: SIRT1, AMPK, mTOR, PPARs]
    D -->|post-translational and transcriptional feedback| A
```

#### Nutrient Sensors and Metabolites That Feed Back on the Clock

| Signal / sensor | Mechanism of clock feedback |
| --- | --- |
| **NAD⁺ / SIRT1** | NAD⁺ levels oscillate through rhythmic expression of **NAMPT** (the rate-limiting enzyme of the NAD⁺ salvage pathway; a CLOCK:BMAL1 target). **SIRT1** deacetylates BMAL1 and PER2 and modulates chromatin; SIRT3 regulates mitochondrial rhythms |
| **AMPK** | Activated by low energy; phosphorylates **CRY1** (promoting its degradation) and **CK1ε** (which destabilizes PER2), thereby coupling the energetic state to clock phase |
| **mTOR** | Nutrient and insulin signaling; influences BMAL1 translation, phosphorylation, and clock period; SCN mTOR signaling responds to light |
| **Heme** | Ligand of REV-ERBs; heme synthesis (regulated by ALAS1, itself rhythmic) links iron and oxygen metabolism to the clock |
| **Insulin, IGF-1** | Feeding-induced insulin acts as a peripheral Zeitgeber, altering clock gene expression (for example, *Per2*) in liver and other tissues |
| **Glucocorticoids** | Secreted rhythmically via the HPA axis under SCN control; act via **GR** to reset peripheral clocks (and to regulate gluconeogenic genes); their rhythm peaks at the onset of the active phase (in humans around waking) |
| **PPARα/γ/δ** | Lipid-sensing nuclear receptors; PPARα expression is rhythmic and regulated by BMAL1/CLOCK; PPARγ coactivator **PGC-1α** integrates clock and mitochondrial biogenesis (*Bmal1* activation via ROR) |
| **Redox state** | NAD(P)H/NAD(P)⁺ and glutathione rhythms; redox status modulates CLOCK/NPAS2 DNA-binding in vitro |
| **Temperature** | Body temperature rhythms act as a systemic cue via heat shock factor 1 (HSF1) and cold-inducible RNA-binding proteins |
| **Ketone bodies, β-hydroxybutyrate** | Fasting-related signals reported to influence peripheral clock genes and histone acetylation [Inference: physiological significance is still under study] |

#### Clock Control of Metabolic Enzymes and Regulators

| Pathway | Clock-linked regulation (examples) |
| --- | --- |
| Glucose production | Rhythmic hepatic expression of **G6pc** and **Pck1** (gluconeogenic genes) controlled by BMAL1, CRY (which inhibits glucagon/cAMP signaling through Gs-coupled receptors), and glucocorticoid signaling |
| Glucose uptake | Rhythmic **GLUT2** in liver and **GLUT4** in muscle and adipose; rhythmic insulin sensitivity peaks in the active phase |
| Glycogen metabolism | **Glycogen synthase** and phosphorylase rhythms; muscle-specific *Bmal1* deletion impairs glucose uptake and glycogen storage |
| Lipid synthesis | REV-ERB/HDAC3 repress lipogenic genes (for example, **Fasn**, **Acaca**, **Srebf1** program) during the appropriate phase; *Srebp-1c* has rhythmic expression |
| Fatty acid oxidation | **PPARα** and **CPT1** rhythmic; **PGC-1α** rhythmic |
| Cholesterol and bile acids | **HMG-CoA reductase (Hmgcr)** rhythmic; **CYP7A1** (rate-limiting bile acid synthesis enzyme) is regulated by the clock via DBP, REV-ERB, and E4BP4 |
| Lipoprotein metabolism | Rhythmic **apolipoproteins**, **microsomal triglyceride transfer protein (MTP)** in enterocytes; rhythmic postprandial lipid handling |
| Amino acid and nitrogen metabolism | Rhythmic urea cycle enzymes; rhythmic amino acid levels; mTOR-linked rhythms |
| Mitochondrial function | Rhythmic oxidative phosphorylation, fusion/fission (DRP1 phosphorylation), NAD⁺-dependent deacetylation; *Bmal1* loss impairs mitochondrial respiration in muscle |
| Xenobiotic and drug metabolism | Rhythmic **CYP450** enzymes, **PAR-bZIP-controlled** detoxification genes; underpins chronopharmacology |
| Hormone secretion | Rhythms of insulin (clock in β-cells), glucagon, leptin (peaks at night in humans), ghrelin, cortisol, melatonin, growth hormone, thyroid hormone (TSH) |

---

### Circadian Rhythms of Whole-Body Metabolism

#### Daily Metabolic Profile in Humans

| Parameter | Typical circadian pattern |
| --- | --- |
| Cortisol | Peaks shortly after waking (cortisol awakening response); nadir around midnight |
| Melatonin | Rises in the evening with dim light onset (**DLMO**, dim light melatonin onset, is a standard phase marker), peaks in the night; suppressed by light |
| Core body temperature | Nadir in the late night to early morning; peak in the late afternoon to evening |
| Insulin sensitivity and glucose tolerance | Generally higher in the morning than in the evening in many studies; the same meal produces a higher glycemic response in the evening or at night [Inference: effect size varies between individuals and studies] |
| Leptin | Higher at night, contributing to suppressed hunger during sleep |
| Ghrelin | Rises before habitual mealtimes (anticipatory) |
| Hepatic glucose production | Increases in the late night and early morning (dawn phenomenon supported by GH, cortisol, and catecholamines) |
| Thermic effect of food | Reported to be higher in the morning than in the evening in some studies |
| Lipolysis and FFA | FFA typically rise overnight during fasting |
| Blood pressure | "Morning surge"; nocturnal dipping during sleep |

#### Energy Expenditure and Fuel Use

- The **respiratory quotient (RQ)** shows circadian variation (fat oxidation relatively higher during the biological night/fasting, carbohydrate oxidation higher after meals).
- Resting energy expenditure has a circadian component independent of activity, with lower values in the biological night; whole-room calorimetry studies under **forced desynchrony** and **constant routine** protocols isolate the endogenous component.

$$RQ = \frac{\dot{V}CO_2}{\dot{V}O_2}$$

#### Pancreatic β-Cell Clock

- Islet β-cells have autonomous clocks; **β-cell-specific *Bmal1* or *Clock* disruption** impairs glucose-stimulated insulin secretion, leading to hypoinsulinemia and diabetes-like phenotypes in mice.
- Insulin secretion, insulin sensitivity, and glucagon secretion each follow rhythms, so the same absolute glucose challenge can elicit different responses depending on time of day.

---

### Tissue-Specific Circadian Metabolism

#### Liver

- Extremely rhythmic tissue: large fractions of the transcriptome and proteome oscillate, with peaks of gluconeogenesis and glycogenolysis during fasting (rest phase in nocturnal rodents) and of lipogenesis and glycogen synthesis after feeding.
- Liver-specific *Bmal1* deletion causes fasting **hypoglycemia** and enhanced glucose clearance (in mice), illustrating the clock's role in anticipating and sustaining glucose supply during fasting.
- **REV-ERBα/β and HDAC3** repress lipogenic genes; loss of hepatic HDAC3 causes steatosis.
- Hepatic clocks are entrained mainly by feeding, insulin, and glucocorticoids.

#### Skeletal Muscle

- Muscle clock controls glucose uptake, fuel choice, mitochondrial function, and **MyoD**-linked regulation of myogenic genes; muscle-specific *Bmal1* knockout causes insulin resistance and reduced glucose uptake.
- Exercise is a Zeitgeber for muscle (and shifts peripheral clock phase); the time of day of exercise influences performance and metabolic responses [Inference: optimal timing for health outcomes remains under investigation].

#### Adipose Tissue

- Adipose clocks regulate **lipolysis** (rhythmic ATGL/HSL), adipogenesis, and **adipokine** secretion (leptin, adiponectin).
- Adipocyte-specific *Bmal1* deletion is associated with obesity phenotypes in mice, with altered feeding rhythms because of disrupted release of polyunsaturated fatty acids acting on hypothalamic centers.
- Brown adipose tissue shows circadian thermogenesis (UCP1 expression, BAT activity, and postprandial thermogenic responses).

#### Gut, Microbiome, and Enteroendocrine System

- Intestinal epithelial clocks control nutrient absorption (transporters such as **SGLT1**, **PEPT1**), motility, barrier function, and incretin secretion.
- The **gut microbiota** shows diurnal fluctuations in composition and metabolite production (short-chain fatty acids, bile acid transformations), which are influenced by feeding times and in turn affect host clock gene expression [Inference: causal contributions to human metabolic phenotypes remain incompletely defined].

#### Brain and Hypothalamic Feeding Circuits

- The SCN communicates with **arcuate (NPY/AgRP, POMC)**, **dorsomedial**, and **lateral** hypothalamic circuits to gate feeding behavior and energy expenditure by time of day.
- **Orexin** neurons link arousal and feeding; leptin and ghrelin signaling are themselves rhythmic.

#### Kidney, Heart, and Vasculature

- Clocks regulate blood pressure (for example, rhythmic **aldosterone**, renal sodium handling through **αENaC**, and **Na⁺/K⁺/2Cl⁻** transporters), cardiac metabolism, and vascular tone. Cardiac clock disruption alters substrate utilization and susceptibility to ischemic injury.

---

### Feeding-Fasting Cycles and Time-Restricted Feeding

#### Animal Evidence

- Mice on a high-fat diet fed *ad libitum* lose the normal feeding rhythm, eat throughout the day, and become obese with metabolic dysfunction; **time-restricted feeding (TRF)** to a fixed daily window (for example, 8 to 12 hours in the active phase), without changing calories, protects against obesity, hepatic steatosis, hyperinsulinemia, and inflammation in many mouse studies.
- Restoring rhythmic feeding can partly rescue metabolic phenotypes even in some clock-disrupted models, indicating that **rhythmic nutrient availability** itself drives rhythmic metabolic programs, not only the clock.

#### Human Evidence (Chrono-Nutrition)

| Intervention | Findings (summarized; heterogeneous evidence) |
| --- | --- |
| **Early time-restricted eating (eTRE)** | Small controlled trials (for example, in men with prediabetes) reported improved insulin sensitivity, blood pressure, and oxidative stress markers independent of weight loss |
| **Late meal timing** | Observational and experimental studies associate late eating with reduced weight-loss success, higher postprandial glycemia, and decreased diet-induced thermogenesis |
| **Breakfast skipping** | Mixed evidence; some studies link it to adverse metabolic outcomes while randomized trials show variable effects |
| **Large evening meals** | Associated with impaired glucose tolerance in controlled feeding studies |
| **Intermittent fasting variants** (alternate-day fasting, 5:2) | Modest weight loss and metabolic improvements, often comparable to continuous caloric restriction [Inference: the added benefit of timing per se vs. caloric reduction is debated] |

Trial durations are often short and sample sizes small; effect sizes differ by population, and individual chronotype matters. Adherence, sleep, and total energy intake are important confounders.

---

### Circadian Misalignment and Metabolic Disease

#### Sources of Misalignment

| Source | Description |
| --- | --- |
| **Shift work** | Work at night forces wakefulness and eating during the biological night, misaligning central and peripheral clocks |
| **Social jet lag** | Discrepancy between social schedules (workdays) and biological/free-day sleep timing, especially in late chronotypes |
| **Jet lag** | Transient desynchronization after rapid time-zone change; the SCN and peripheral clocks re-entrain at different rates |
| **Night-time light exposure** | Artificial light at night suppresses melatonin and can shift the clock phase; blue-enriched light is especially potent through melanopsin |
| **Sleep restriction / short sleep** | Reduces insulin sensitivity, raises ghrelin, lowers leptin, and increases appetite |
| **Night eating** | Delayed or nocturnal food intake shifts peripheral clocks relative to the SCN |
| **Genetic variants** | Polymorphisms in *CLOCK*, *PER*, *CRY*, *MTNR1B* (melatonin receptor, associated with fasting glucose and T2D risk), and others |

#### Experimental Evidence in Humans

- **Forced desynchrony** and **simulated shift work** protocols show that circadian misalignment lowers glucose tolerance and insulin sensitivity, raises blood pressure and inflammatory markers, decreases leptin, and reduces resting energy expenditure, even in healthy volunteers over a few days (for example, Scheer et al., 2009; Leproult et al., 2014; McHill et al., 2014).
- Epidemiological studies associate long-term shift work with elevated risk of obesity, T2DM, metabolic syndrome, cardiovascular disease, and certain cancers (the IARC classifies night shift work involving circadian disruption as "probably carcinogenic to humans," Group 2A).

#### Genetic Models

| Model | Metabolic phenotype (mouse) |
| --- | --- |
| ***Clock* Δ19 mutant** | Hyperphagia, obesity, dyslipidemia, hyperglycemia, reduced insulin secretion, disrupted feeding rhythm (Turek et al., 2005) |
| ***Bmal1* global knockout** | Arrhythmic behavior, loss of feeding-fasting rhythm, reduced adipogenesis (in some contexts), premature aging, shortened lifespan, impaired gluconeogenesis, altered insulin secretion |
| **Tissue-specific *Bmal1* deletion** | Liver: fasting hypoglycemia and altered lipid metabolism; muscle: impaired glucose uptake; adipose: obesity; β-cell: diabetes-like state |
| ***Cry1/Cry2* double knockout** | Arrhythmic; hyperglycemia and glucose intolerance in specific contexts because loss of CRY-mediated suppression of glucagon/GPCR-cAMP signaling increases hepatic gluconeogenesis |
| ***Rev-erbα/β* deletion** | Hepatic steatosis (through derepression of lipogenic genes and reduced HDAC3 recruitment) |

Phenotypes depend on genetic background, diet, and lighting conditions; not all knockout results extend directly to humans.

---

### Circadian Regulation of Specific Metabolic Pathways

#### Glucose Homeostasis

1. Insulin sensitivity and β-cell function vary by time of day (peak in the early active phase).
2. Hepatic gluconeogenesis rises near the end of the fast, supported by glucagon, glucocorticoid, GH, and catecholamine rhythms.
3. Muscle and adipose GLUT4-mediated uptake is greater in the active/fed phase.

#### Lipid Metabolism

- **De novo lipogenesis (DNL)** peaks after feeding in the active phase (SREBP-1c, ChREBP, LXR), whereas **fatty acid oxidation** and **ketogenesis** predominate in fasting.
- Rhythmic **lipoprotein lipase** activity and triglyceride clearance; nocturnal VLDL secretion patterns.
- **Cholesterol synthesis** in liver peaks at the end of the fast/beginning of feeding in nocturnal rodents; bile acid synthesis by CYP7A1 is rhythmic.

#### Protein and Amino Acid Metabolism

- Muscle protein synthesis and breakdown vary with feeding and activity; rhythmic amino acid transporters and mTORC1 activity contribute.
- Rhythmic nitrogen handling through the urea cycle in the liver.

#### Mitochondrial and Redox Rhythms

- NAD⁺, ROS, mitochondrial dynamics, and oxidative capacity oscillate; **SIRT1/SIRT3** deacetylation cycles coordinate with clock activity.
- **Peroxiredoxin** cycles are conserved biomarkers of redox oscillations.

---

### Methods and Measurement

| Method | Purpose |
| --- | --- |
| **Constant routine** protocol | Removes masking (sleep, posture, feeding, light) to reveal endogenous rhythms; participants remain awake in dim light with uniform snacks |
| **Forced desynchrony** | Imposes an artificial day length (for example, 28 h) so that the sleep-wake cycle and endogenous rhythm run at different frequencies |
| **DLMO** | Dim light melatonin onset; gold-standard phase marker in humans |
| **Core body temperature rhythm** | Phase and amplitude marker |
| **Actigraphy, sleep diaries** | Behavioral rest-activity patterns; chronotype questionnaires (MEQ, MCTQ) |
| **Bioluminescent reporters** (*Per2::Luc*, *Bmal1-Luc*) | Real-time clock gene expression in tissue explants, cells, and (with in vivo imaging) whole animals |
| **Time-series omics** (transcriptomics, proteomics, metabolomics, lipidomics) | Identify rhythmic features; typically sampled every 2 to 4 h over 24 to 48 h |
| **Rhythm detection algorithms** | **Cosinor** fitting, **JTK_CYCLE**, **RAIN**, **MetaCycle**, **CircaCompare** |
| **Indirect calorimetry and metabolic cages** | Rhythms of energy expenditure, RQ, food intake, and activity |
| **Clock-disrupted mice, tissue-specific Cre-lox knockouts** | Establish causal roles |
| **Blood-based clock estimation** (for example, BodyTime, TimeSignature) | Emerging tools to estimate internal time from few samples [Inference: validation and generalizability are under study] |

**Cosinor model**

A rhythmic variable $y(t)$ is commonly modeled as:

$$y(t) = M + A\cos\left(\frac{2\pi (t - \phi)}{\tau}\right) + \varepsilon$$

where $M$ is the mesor (rhythm-adjusted mean), $A$ is the amplitude, $\phi$ is the acrophase (time of peak), $\tau$ is the period (typically fixed at 24 h), and $\varepsilon$ is error.

**Example**

Plasma cortisol is measured every 4 hours in a volunteer; a cosinor fit with $\tau = 24$ h gives $M = 10\ \mu g/dL$, $A = 6\ \mu g/dL$, and $\phi = 8$ (peak at 08:00).

$$y(t) = 10 + 6\cos\left(\frac{2\pi (t - 8)}{24}\right)$$

At $t = 8$: $y = 10 + 6 = 16\ \mu g/dL$. At $t = 20$: $y = 10 + 6\cos(\pi) = 4\ \mu g/dL$.

**Output**

The model predicts a peak of 16 µg/dL at 08:00 and a nadir of 4 µg/dL at 20:00 in this simplified example; actual human cortisol has a nadir nearer midnight and a non-sinusoidal waveform, so a single cosine is only a first approximation.

---

### Chronotherapeutic and Lifestyle Implications

| Domain | Considerations |
| --- | --- |
| **Light management** | Bright light in the morning, dim light in the evening, and darkness at night support clock alignment |
| **Meal timing** | Front-loading calories earlier in the active phase and limiting late-night eating may improve glycemic control for some individuals; extended overnight fasts (for example, 12 h) are commonly recommended in TRE studies |
| **Exercise timing** | May shift the clock and influence substrate use; recommendations should be individualized |
| **Sleep regularity** | Consistent sleep-wake timing supports rhythmic metabolic function |
| **Chronopharmacology** | Drug efficacy and toxicity vary with time of day (for example, statins with short half-lives such as simvastatin are traditionally taken in the evening because of the nocturnal peak of cholesterol synthesis; glucocorticoid replacement mimics the cortisol rhythm; chemotherapy timing studies are ongoing) |
| **Melatonin and agonists** | Used for circadian sleep disorders and jet lag; agonists of MT1/MT2 receptors (for example, ramelteon) have established indications |
| **Small-molecule clock modulators** | REV-ERB agonists (SR9009, SR9011), ROR ligands, CRY stabilizers (KL001), and CK1 inhibitors are experimental tools with potential metabolic benefits [Inference: clinical translation is at an early stage; specificity of some compounds is debated] |
| **Shift-worker strategies** | Timed light exposure, strategic napping, planned meal timing, and rotation design (forward rotation is generally easier to adapt to than backward rotation) |

---

### Key Concepts for Interpretation

| Concept | Explanation |
| --- | --- |
| **Masking** | Behavioral or environmental influences (sleep, light, activity, meals) that directly affect a measured variable, obscuring the endogenous rhythm |
| **Entrainment** | Synchronization of an endogenous rhythm to an external Zeitgeber |
| **Free-running rhythm** | Rhythm persisting in constant conditions with its own period |
| **Phase, amplitude, period, mesor** | Descriptors of a rhythm's timing, size, cycle length, and average level |
| **Chronotype** | Individual preference for morning or evening timing (larval genetic and environmental components) |
| **Clock-controlled gene (CCG)** | Gene whose expression is driven by the clock but is not itself a clock component |
| **Rhythm vs. clock** | A rhythm can be driven by a cell-autonomous clock, by systemic cues (feeding, hormones, temperature), or by both; genetic tests and tissue-specific knockouts help separate them |

---

### Summary Model

```mermaid
flowchart TD
    A[Light-dark cycle] --> B[SCN]
    C[Feeding-fasting cycle] --> D[Peripheral clocks]
    B --> E[Autonomic and hormonal outputs: cortisol, melatonin, temperature]
    E --> D
    D --> F[Clock-controlled metabolic programs]
    F --> G[Anticipatory metabolism: gluconeogenesis, lipogenesis, mitochondrial function]
    G --> H[Metabolic homeostasis]
    I[Shift work, night eating, sleep loss, artificial light] --> J[Misalignment of central and peripheral clocks]
    J --> K[Insulin resistance, dyslipidemia, obesity, hypertension]
    H -.->|disrupted by| J
    K --> L[Type 2 diabetes, cardiovascular disease, MASLD]
```

**Conclusion**

Circadian regulation of metabolism is an integrative framework in which the light-entrained SCN and feeding-entrained peripheral clocks coordinate the timing of nutrient sensing, storage, and mobilization across tissues. Core clock transcription factors directly control rate-limiting metabolic enzymes and hormone systems, while metabolites and nutrient-sensing pathways (NAD⁺/SIRT1, AMPK, mTOR, heme, insulin, glucocorticoids) feed back to tune the clock. When behavior and environment (shift work, late eating, sleep loss, night light) desynchronize these rhythms, the resulting misalignment promotes insulin resistance, dyslipidemia, obesity, and cardiovascular risk. Aligning light exposure, sleep, meal timing, exercise, and medication with the endogenous circadian program is therefore an emerging strategy for prevention and therapy, although the magnitude of benefit for specific interventions in humans remains an active area of study.

---

### Related Topics

- Sleep physiology and metabolic consequences of sleep deprivation
- Hormonal regulation of appetite (leptin, ghrelin) and energy balance
- Insulin signaling, glucagon action, and glucose homeostasis
- Nutrient-sensing pathways: AMPK, mTOR, and sirtuins
- Nuclear receptor signaling (PPARs, REV-ERB, ROR, LXR)
- Obesity, metabolic syndrome, and type 2 diabetes
- Intermittent fasting, time-restricted eating, and caloric restriction
- Chronopharmacology and chronotherapy
- Gut microbiome and diurnal host-microbe interactions
- Melatonin biology and the pineal gland
- Systems biology and time-series omics analysis
- Aging and the circadian clock