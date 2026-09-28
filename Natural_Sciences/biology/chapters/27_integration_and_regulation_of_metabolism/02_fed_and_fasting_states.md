## Fed and Fasting States


### Overview

The fed-fasting cycle describes the coordinated, hormonally-driven shifts in whole-body fuel metabolism across the absorptive (fed) state and progressively deepening stages of fasting. The central regulatory axis is the **insulin:glucagon ratio**, which reciprocally rises in the fed state and falls with fasting, redirecting flux through storage versus mobilization pathways across liver, muscle, and adipose tissue to maintain blood glucose and adequate fuel supply to obligate glucose-consuming tissues.

**Key Points**

- Fed state: high insulin:glucagon ratio → net anabolism (glycogen, triglyceride, protein synthesis)
- Early fasting (post-absorptive, ~4–24 hr): glycogenolysis dominates, gluconeogenesis increasing
- Prolonged fasting/starvation (days+): gluconeogenesis from muscle-derived amino acids, rising ketogenesis, brain adapts to ketone use
- Key regulatory enzymes shift activity via hormone-driven phosphorylation and allosteric control at each stage
- Muscle protein sparing is a central adaptive theme of prolonged fasting

---

### The Fed State (Absorptive Period)

**Hormonal profile**: High insulin, low glucagon — the highest insulin:glucagon ratio of the fed-fast cycle.

**Liver**

- Glycogen synthesis favored (glycogen synthase activated via insulin-driven dephosphorylation)
- Glycolysis and de novo lipogenesis increase; excess glucose-derived acetyl-CoA is converted to fatty acids, packaged as VLDL
- Gluconeogenesis suppressed (key gluconeogenic enzymes inhibited; fructose-2,6-bisphosphate rises, activating PFK-1 and inhibiting fructose-1,6-bisphosphatase)

**Muscle**

- Insulin-stimulated GLUT4 translocation increases glucose uptake
- Net glycogen synthesis and net protein synthesis favored

**Adipose tissue**

- LPL activity increased (insulin-dependent), promoting triglyceride uptake and storage from circulating lipoproteins
- Lipolysis suppressed (HSL dephosphorylated/inactivated via insulin-driven PDE3B activation, lowering cAMP)

```mermaid
flowchart TD
    A[Meal Ingestion] --> B[Rising Blood Glucose and Amino Acids]
    B --> C[Insulin Secretion Increases]
    C --> D[Liver: Glycogen synthesis, Lipogenesis, Gluconeogenesis suppressed]
    C --> E[Muscle: GLUT4 translocation, Glycogen and Protein synthesis]
    C --> F[Adipose: LPL activated, Lipolysis suppressed]
    D --> G[VLDL export]
```

---

### Early Fasting / Post-Absorptive State (Roughly 4–24 Hours)

**Hormonal profile**: Falling insulin, rising glucagon.

**Liver**

- **Glycogenolysis** is the dominant early source of blood glucose, activated via glucagon → cAMP → PKA → phosphorylase kinase → glycogen phosphorylase cascade
- **Gluconeogenesis** begins increasing in parallel, becoming progressively more important as hepatic glycogen depletes (hepatic glycogen stores are largely exhausted within roughly 24 hours in typical adults, though this varies with liver glycogen content and metabolic rate)
- Falling insulin relieves suppression of gluconeogenic enzyme transcription (PEPCK, fructose-1,6-bisphosphatase, glucose-6-phosphatase)

**Adipose tissue**

- Rising catecholamine and glucagon tone (and falling insulin) activate HSL/ATGL-mediated lipolysis, increasing circulating free fatty acids and glycerol
- Glycerol feeds hepatic gluconeogenesis; FFAs are increasingly used by muscle and liver for oxidative fuel, sparing glucose

**Muscle**

- Reduced glucose uptake (lower insulin signaling)
- Increasing reliance on fatty acid oxidation for local ATP production

---

### Prolonged Fasting / Starvation (Days to Weeks)

**Hormonal profile**: Very low insulin, high glucagon, elevated cortisol and catecholamines contributing to sustained catabolic drive.

**Liver**

- **Gluconeogenesis** becomes the near-exclusive source of blood glucose, drawing substrate predominantly from:
  - **Alanine** and other glucogenic amino acids from accelerated muscle proteolysis
  - **Glycerol** from ongoing adipose lipolysis
  - **Lactate** (Cori cycle)
- **Ketogenesis** rises substantially as hepatic fatty acid oxidation generates excess acetyl-CoA beyond TCA cycle oxidative capacity (further favored by oxaloacetate depletion as it is diverted toward gluconeogenesis), producing acetoacetate and β-hydroxybutyrate

**Brain adaptation**

After roughly several days to a few weeks of progressive adaptation, the brain shifts to obtaining a substantial fraction of its energy from **ketone bodies**, sparing glucose requirements and correspondingly reducing the rate of muscle proteolysis needed to supply gluconeogenic amino acids — the central protein-sparing adaptation of prolonged starvation.

**Kidney**

Renal gluconeogenesis becomes proportionally more significant in prolonged fasting, contributing alongside the liver.

**Muscle protein sparing**

As ketone body availability increases and the brain's glucose requirement falls, the rate of net muscle protein breakdown decreases substantially compared to early fasting — a critical adaptation extending survival time during prolonged caloric deprivation by preserving functional lean body mass.

```mermaid
flowchart TD
    A[Early Fasting: Glycogenolysis dominant] --> B[Glycogen depletes within about 24 hours]
    B --> C[Gluconeogenesis increases: Alanine, Glycerol, Lactate substrates]
    C --> D[Muscle proteolysis increases - supplies Alanine]
    C --> E[Adipose lipolysis increases - supplies Glycerol, FFA]
    E --> F[Hepatic Ketogenesis rises]
    F --> G[Brain adapts to Ketone Body use over days to weeks]
    G --> H[Reduced brain glucose requirement]
    H --> I[Muscle proteolysis rate decreases - protein sparing]
```

---

### Stage-by-Stage Summary Table

| Stage | Dominant Glucose Source | Key Hormonal Driver | Adipose Activity | Muscle Protein Status |
| --- | --- | --- | --- | --- |
| Fed | Dietary absorption | High insulin | Net storage (lipogenesis) | Net synthesis |
| Early fasting (4–24 hr) | Glycogenolysis → increasing gluconeogenesis | Rising glucagon, falling insulin | Increasing lipolysis | Mild net breakdown begins |
| Prolonged fasting (days+) | Gluconeogenesis (amino acids, glycerol, lactate) | Very low insulin, high glucagon/cortisol | Sustained lipolysis | Initially high, then reduced breakdown (ketone-mediated sparing) |

---

### Key Regulatory Enzymes Across States

| Enzyme | Fed State | Fasting State |
| --- | --- | --- |
| Glycogen synthase | Active (dephosphorylated) | Inactive (phosphorylated) |
| Glycogen phosphorylase | Inactive | Active (phosphorylated) |
| PFK-1 / F-1,6-BPase pair | PFK-1 favored (high F2,6BP) | F-1,6-BPase favored (low F2,6BP) |
| Acetyl-CoA carboxylase (ACC) | Active (lipogenesis favored) | Inactive (permits fatty acid oxidation; low malonyl-CoA disinhibits CPT-1) |
| HSL (adipose) | Inactive | Active |
| PEPCK/G6Pase (gluconeogenic) | Transcriptionally suppressed | Transcriptionally induced |
| HMG-CoA synthase (mitochondrial, ketogenic) | Low activity | Increased activity |

**Example**

The reciprocal regulation of malonyl-CoA is a key integrative link: in the fed state, active ACC produces malonyl-CoA (both a lipogenic precursor and an allosteric inhibitor of CPT-1), preventing newly synthesized fatty acids from being immediately re-oxidized; during fasting, falling malonyl-CoA (via ACC inactivation) relieves this inhibition, permitting fatty acid entry into mitochondria for β-oxidation and, in liver, ketogenesis.

---

### Common Errors and Clarifications

- Hepatic glycogen stores are typically exhausted within roughly a day of fasting — students often underestimate how quickly glycogenolysis alone becomes insufficient, necessitating the gluconeogenic transition well before muscle mass is meaningfully depleted
- The brain's shift to ketone body use is a **gradual adaptation over days**, not an immediate switch upon fasting onset — early fasting still relies overwhelmingly on glucose for cerebral metabolism
- "Protein sparing" during prolonged fasting does not mean muscle breakdown stops entirely — it means the **rate** of net proteolysis decreases substantially compared to earlier fasting stages, as ketone-fueled cerebral metabolism reduces the gluconeogenic amino acid demand

[Inference] The precise time course (in hours/days) at which each transition occurs varies with individual factors including body composition, resting metabolic rate, and baseline glycogen/fat stores, so figures cited for these transitions should be understood as general physiological ranges rather than fixed universal timepoints.

**Related Topics**

- Metabolic Roles of Major Organs
- Ketone Body Metabolism and Ketogenesis
- Cori Cycle and Glucose-Alanine Cycle
- Hormonal Regulation of Fuel Metabolism (Insulin, Glucagon, Cortisol, Catecholamines)
- Gluconeogenesis: Pathway and Regulation
- Malonyl-CoA and Reciprocal Regulation of Fatty Acid Synthesis/Oxidation