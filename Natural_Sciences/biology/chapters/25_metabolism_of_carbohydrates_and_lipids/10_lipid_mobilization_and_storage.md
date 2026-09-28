## Lipid Mobilization and Storage


### Overview

Lipid mobilization and storage describe the dynamic cycling of triacylglycerols (TAGs) between adipose depots and circulation, balancing energy storage during nutrient abundance against energy release during fasting, exercise, or stress. This process is centered on adipocytes (primarily white adipose tissue, WAT) and is under tight hormonal control, integrating insulin, catecholamines, glucagon, and natriuretic peptides.

**Key Points**

- Storage: lipogenesis + triacylglycerol synthesis in adipocytes
- Mobilization: lipolysis releasing free fatty acids (FFAs) and glycerol
- Central regulatory enzyme for mobilization: hormone-sensitive lipase (HSL) and adipose triglyceride lipase (ATGL)
- Central regulatory enzyme for storage: lipoprotein lipase (LPL) and acyl-CoA:diacylglycerol acyltransferase (DGAT)
- Insulin favors storage; glucagon/catecholamines favor mobilization

---

### Lipid Storage (Lipogenesis and TAG Synthesis)

**1. Fatty acid delivery to adipocytes**

Dietary and hepatically-synthesized TAGs circulate in chylomicrons and VLDL. **Lipoprotein lipase (LPL)**, anchored to capillary endothelium in adipose tissue (activated by apoC-II), hydrolyzes circulating TAGs into free fatty acids (FFAs) and glycerol:

$$\text{TAG (in lipoprotein)} \xrightarrow{LPL} 3\ FFA + \text{Glycerol}$$

FFAs diffuse into adipocytes (facilitated by CD36 and FATP transporters); the glycerol backbone (not usable by adipocytes, which lack significant glycerol kinase activity) returns to the liver.

**2. Intracellular esterification**

Inside the adipocyte, FFAs are re-activated to fatty acyl-CoA (via acyl-CoA synthetase) and esterified onto a glycerol-3-phosphate backbone (derived from glucose via glycolysis, since adipocytes cannot phosphorylate free glycerol efficiently):

- Glycerol-3-phosphate + acyl-CoA → lysophosphatidic acid → phosphatidic acid → diacylglycerol (DAG)
- **DGAT** (diacylglycerol acyltransferase) catalyzes the final, committed step: DAG + acyl-CoA → **triacylglycerol**

**3. Lipid droplet formation**

TAGs coalesce into a single large lipid droplet per adipocyte, coated with **perilipin 1 (PLIN1)**, which in the unstimulated (fed) state shields the droplet from lipases — a key regulatory checkpoint.

**Hormonal promotion of storage**

- **Insulin** (post-prandial): stimulates GLUT4 translocation (glucose uptake → glycerol-3-phosphate substrate), activates LPL, activates acetyl-CoA carboxylase (indirectly supports fatty acid availability), and inhibits HSL via dephosphorylation

---

### Lipid Mobilization (Lipolysis)

**1. Hormonal trigger**

During fasting, exercise, or stress, **catecholamines** (epinephrine, norepinephrine) bind β-adrenergic receptors (Gs-coupled) on adipocytes:

$$\text{Epinephrine} \rightarrow \beta\text{-receptor} \rightarrow G_s \rightarrow \uparrow \text{Adenylate cyclase} \rightarrow \uparrow cAMP \rightarrow \text{PKA activation}$$

Glucagon exerts a similar but comparatively minor direct effect on adipocytes (more prominent hepatically).

**2. Perilipin phosphorylation and droplet remodeling**

PKA phosphorylates **perilipin 1**, causing it to release **CGI-58** (a coactivator), which then activates **ATGL (adipose triglyceride lipase)** — the rate-limiting enzyme initiating lipolysis.

**3. Sequential hydrolysis (three-step cascade)**

| Step | Enzyme | Substrate → Product |
| --- | --- | --- |
| 1 | ATGL | TAG → DAG + FFA |
| 2 | Hormone-sensitive lipase (HSL) | DAG → MAG + FFA |
| 3 | Monoacylglycerol lipase (MGL) | MAG → Glycerol + FFA |

HSL is directly phosphorylated and activated by PKA, and additionally translocates from cytosol to the lipid droplet surface upon activation. Each TAG molecule ultimately yields 3 FFAs + 1 glycerol.

$$\text{Triacylglycerol} \xrightarrow{ATGL} \text{Diacylglycerol} \xrightarrow{HSL} \text{Monoacylglycerol} \xrightarrow{MGL} \text{Glycerol} + 3\ FFA$$

**4. Release and transport**

- FFAs bind serum albumin for transport to peripheral tissues (muscle, liver) for β-oxidation
- Glycerol travels to the liver, where hepatic glycerol kinase phosphorylates it to glycerol-3-phosphate, feeding gluconeogenesis or re-esterification

**Hormonal suppression of mobilization**

Insulin activates **phosphodiesterase 3B (PDE3B)**, degrading cAMP and reversing PKA activation — the principal brake on lipolysis in the fed state.

```mermaid
flowchart TD
    A[Fasting / Exercise / Stress] --> B[Catecholamines bind beta-adrenergic receptor]
    B --> C[Gs protein - Adenylate Cyclase]
    C --> D[cAMP increase]
    D --> E[PKA activation]
    E --> F[Perilipin 1 phosphorylation]
    F --> G[CGI-58 released]
    G --> H[ATGL activated]
    E --> I[HSL phosphorylated and activated]
    H --> J[TAG to DAG plus FFA]
    J --> I
    I --> K[DAG to MAG plus FFA]
    K --> L[MGL]
    L --> M[Glycerol plus FFA]
    M --> N[FFA to bloodstream - albumin bound]
    M --> O[Glycerol to liver]
    P[Insulin - fed state] -.inhibits.-> E
    P -.activates PDE3B.-> D
```

---

### Tissue-Specific Considerations

**Brown adipose tissue (BAT)** diverges from WAT: lipolysis-derived FFAs are directed toward **UCP1 (uncoupling protein 1)**-mediated thermogenesis rather than export, dissipating the proton gradient as heat rather than generating ATP.

**Hepatic handling**: released glycerol supports gluconeogenesis (via glycerol-3-phosphate → DHAP → glyceraldehyde-3-phosphate); FFAs taken up by the liver during prolonged fasting can exceed oxidative and export (VLDL) capacity, favoring ketogenesis.

**Skeletal/cardiac muscle**: FFAs from adipose lipolysis are taken up and immediately routed to mitochondrial β-oxidation for ATP generation, particularly during endurance exercise once intramuscular glycogen and TAG stores are engaged.

[Inference] The relative contribution of intramuscular triglyceride stores versus circulating adipose-derived FFAs during exercise varies with exercise intensity, duration, and training status, and cannot be generalized to a fixed ratio.

---

### Regulatory Integration Summary

| Condition | Insulin | Glucagon/Catecholamines | Net Effect |
| --- | --- | --- | --- |
| Fed state | High | Low | Storage (LPL↑, HSL inhibited) |
| Fasting (short-term) | Low | Moderate↑ | Mobilization (HSL/ATGL activated) |
| Prolonged fasting/starvation | Very low | High | Sustained lipolysis + ketogenesis |
| Exercise | Low-moderate | Catecholamines high | Rapid lipolysis for fuel supply |

**Example**

During an overnight fast, falling insulin and rising glucagon/catecholamine tone shift adipocyte signaling toward cAMP-PKA activation, phosphorylating perilipin and HSL, releasing FFAs to support hepatic and muscle oxidative metabolism while sparing glucose for glucose-dependent tissues (e.g., red blood cells, renal medulla).

---

### Common Errors and Clarifications

- Glycerol released from adipocyte lipolysis is **not** re-used locally for re-esterification to a meaningful extent — adipocytes have very low glycerol kinase activity, so most glycerol is exported for hepatic use
- ATGL, not HSL, is now recognized as the rate-limiting initiating lipase for TAG hydrolysis; HSL's major physiological substrate is DAG, not TAG, contrary to older textbook simplifications
- Perilipin's role is regulatory (gatekeeping enzyme access), not catalytic

**Next Steps**

- Fatty Acid β-Oxidation and Ketogenesis
- Hepatic VLDL Assembly and Lipoprotein Trafficking
- Insulin Signaling Cascade (PI3K/Akt Pathway)
- Brown Adipose Tissue Thermogenesis and UCP1
- Adipokine Signaling (Leptin, Adiponectin) and Energy Homeostasis
- De Novo Lipogenesis and Malonyl-CoA Regulation