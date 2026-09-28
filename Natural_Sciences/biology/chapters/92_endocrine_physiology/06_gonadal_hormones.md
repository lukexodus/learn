## Gonadal Hormones


### Overview

Gonadal hormones are steroid hormones produced by the testes and ovaries, governing gametogenesis, secondary sexual characteristic development, and reproductive cyclicity. Both gonadal axes are regulated by the same overarching hypothalamic-pituitary-gonadal (HPG) framework — hypothalamic GnRH driving pituitary LH and FSH secretion — but diverge substantially in downstream hormone dynamics, feedback patterns, and cyclicity, reflecting the fundamentally different reproductive strategies of continuous (male) versus cyclic (female) gamete production.

### Hypothalamic-Pituitary-Gonadal (HPG) Axis: Shared Framework

- Hypothalamic **gonadotropin-releasing hormone (GnRH)** is secreted in a pulsatile pattern, essential for normal gonadotropin secretion; continuous (non-pulsatile) GnRH exposure paradoxically suppresses gonadotropin secretion via gonadotroph receptor downregulation — a principle with direct pharmacological application (e.g., continuous GnRH agonist therapy used to suppress the reproductive axis in certain clinical contexts).
- GnRH stimulates anterior pituitary gonadotrophs to secrete **luteinizing hormone (LH)** and **follicle-stimulating hormone (FSH)**, both glycoprotein hormones acting on distinct gonadal cell populations in both sexes.

```mermaid
flowchart TD
    A[Hypothalamus: pulsatile GnRH] --> B[Anterior pituitary gonadotrophs]
    B --> C[LH]
    B --> D[FSH]
    C --> E[Testes: Leydig cells / Ovaries: theca cells]
    D --> F[Testes: Sertoli cells / Ovaries: granulosa cells]
```

---

## Part I: Male Gonadal Axis

### Testicular Hormone Production

- **Leydig cells**, located in the testicular interstitium, respond to LH by synthesizing **testosterone** from cholesterol via the steroidogenic pathway.
- **Sertoli cells**, located within the seminiferous tubules, respond to FSH and support spermatogenesis; they also secrete **inhibin B**, which provides selective negative feedback on pituitary FSH secretion (without substantially affecting LH), and **androgen-binding protein**, which concentrates testosterone locally within the tubule lumen to support spermatogenesis.

### Testosterone Actions and Peripheral Conversion

- Acts via the intracellular androgen receptor (consistent with its steroid hormone class), directly regulating gene transcription in target tissues.
- In certain tissues, testosterone is converted by **5α-reductase** to **dihydrotestosterone (DHT)**, a considerably more potent androgen receptor ligand, responsible for specific androgen-dependent effects including male external genitalia differentiation during development and prostate growth; in other tissues, testosterone itself (without DHT conversion) is the primary active form, e.g., supporting muscle mass and spermatogenesis.
- In adipose and certain other tissues, testosterone can be converted by **aromatase** to estradiol, contributing a physiologically relevant estrogenic component to male hormone physiology (e.g., relevant to epiphyseal growth plate closure, which is estrogen-dependent in both sexes).

**Key Points**

- The differential tissue distribution of 5α-reductase and aromatase explains why a single circulating androgen (testosterone) can produce tissue-specific effects mediated by three distinct downstream signals (testosterone itself, DHT, and estradiol), each acting with different potency and specificity depending on local enzyme expression.

### Male HPG Negative Feedback

$$\text{GnRH} \rightarrow \text{LH, FSH} \rightarrow \text{Testosterone (Leydig)}, \text{Inhibin B (Sertoli)} \dashrightarrow \text{(feedback on GnRH, LH, FSH)}$$

- Testosterone (and its estradiol conversion product) provides negative feedback predominantly on LH (and, to a lesser extent, GnRH) secretion; inhibin B provides more selective negative feedback on FSH — this dual, hormone-specific feedback arrangement allows relatively independent regulation of the two gonadotropins according to the specific downstream processes (steroidogenesis vs. spermatogenesis) they each primarily govern.

---

## Part II: Female Gonadal Axis

### Ovarian Cycle: Follicular and Luteal Phases

- **Follicular phase**: FSH stimulates growth of a cohort of ovarian follicles; granulosa cells (FSH-responsive) and theca cells (LH-responsive) cooperate in estrogen synthesis via the **two-cell, two-gonadotropin model** — theca cells convert cholesterol to androgens under LH stimulation, which diffuse to adjacent granulosa cells and are aromatized to **estradiol** under FSH stimulation.
- Rising estradiol from the dominant follicle initially exerts negative feedback on LH/FSH, but at sufficiently high, sustained concentration (typically requiring several days), estradiol paradoxically switches to **positive feedback**, triggering the **LH surge** that precipitates ovulation.
- **Luteal phase**: Following ovulation, the ruptured follicle transforms into the **corpus luteum**, which secretes both estradiol and **progesterone**; progesterone (with estradiol) again exerts negative feedback, suppressing further GnRH/LH/FSH secretion and preventing additional follicular development during this phase.
- If fertilization does not occur, the corpus luteum regresses (luteolysis), progesterone and estradiol fall, removing negative feedback and permitting renewed FSH rise to initiate the next follicular phase — coincident with endometrial shedding (menstruation).

```mermaid
flowchart TD
    A[Follicular phase: FSH stimulates follicle growth] --> B[Theca cells: LH-driven androgen synthesis]
    B --> C[Granulosa cells: FSH-driven aromatization to estradiol]
    C --> D{Estradiol sufficiently high and sustained?}
    D -- Yes --> E[Switch to positive feedback]
    E --> F[LH surge]
    F --> G[Ovulation]
    G --> H[Corpus luteum forms: secretes progesterone + estradiol]
    H --> I[Negative feedback suppresses GnRH/LH/FSH]
    I --> J{Fertilization occurs?}
    J -- No --> K[Corpus luteum regresses, hormones fall]
    K --> A
```

### Diagram: Estradiol Feedback Switch (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="230" y="20" font-size="14" font-weight="bold" text-anchor="middle">Estradiol: Negative to Positive Feedback (svg_diagram)</text>
<line x1="40" y1="180" x2="440" y2="180" stroke="black" />
<text x="200" y="200" font-size="9">Time (follicular phase progression) →</text>
<path d="M40,170 Q150,150 250,60 Q300,20 350,40" stroke="#c9432c" fill="none" stroke-width="3" />
<text x="330" y="35" font-size="9">Estradiol rises</text>
<rect x="40" y="90" width="180" height="20" fill="#3a6fd8" opacity="0.5" />
<text x="45" y="104" font-size="9">Low/moderate E2: negative feedback</text>
<rect x="260" y="55" width="160" height="20" fill="#2c8a4a" opacity="0.5" />
<text x="265" y="69" font-size="9">High sustained E2: positive feedback (LH surge)</text>
</svg>

### Progesterone Function

- Acts via the intracellular progesterone receptor, preparing and maintaining the endometrium in a secretory state suitable for potential embryo implantation, and suppressing further ovarian follicular development during the luteal phase.
- If implantation occurs, human chorionic gonadotropin (hCG), secreted by the developing trophoblast, sustains corpus luteum progesterone production (via LH-receptor cross-reactivity, since hCG and LH share the same receptor) until the placenta assumes primary steroidogenic responsibility later in pregnancy.

### Comparative Summary

| Feature | Male Axis | Female Axis |
| --- | --- | --- |
| Primary gonadal steroid | Testosterone | Estradiol, Progesterone |
| Gonadal steroid-producing cells | Leydig cells (LH) | Theca cells (LH) + Granulosa cells (FSH) |
| Gametogenesis support | Sertoli cells (FSH) | Granulosa cells (FSH) |
| Selective FSH feedback | Inhibin B (Sertoli cells) | Inhibin B/A (granulosa cells, cycle-phase dependent) |
| Feedback pattern | Continuous negative feedback | Cyclic: negative, then transient positive (LH surge), then negative again |
| Temporal pattern | Relatively constant (non-cyclic) hormone secretion and gametogenesis | Cyclic (~28-day) hormone secretion and single dominant follicle maturation per cycle |

### Clinical Correlations

- **Hypogonadotropic hypogonadism**: Reduced GnRH/LH/FSH secretion (e.g., due to hypothalamic or pituitary dysfunction) results in low gonadal steroid production in either sex despite an intact gonad, distinguished from primary gonadal failure by low (rather than elevated) gonadotropin levels.
- **Polycystic ovary syndrome (PCOS)**: Characterized by disrupted ovarian folliculogenesis and hormonal cyclicity, often associated with relatively elevated LH:FSH ratio and androgen excess; [Inference] the precise primary versus secondary nature of the various hormonal disturbances observed in PCOS remains an area of ongoing research, with the condition generally regarded as heterogeneous in underlying mechanism across affected individuals.
- **GnRH agonist therapy**: Exploits the paradoxical suppressive effect of continuous (non-pulsatile) GnRH receptor stimulation to achieve medical suppression of the HPG axis, used clinically in conditions including precocious puberty, certain hormone-sensitive cancers (e.g., prostate cancer), and endometriosis management.
- **Klinefelter syndrome (47,XXY)**: Primary testicular failure resulting in low testosterone and elevated LH/FSH (hypergonadotropic hypogonadism), illustrating loss of the negative feedback signal normally provided by adequate gonadal steroid output.

**Related Topics**

- Hormone classes and steroidogenesis pathways
- Hypothalamic-pituitary axis organization and pulsatile GnRH regulation
- Spermatogenesis and oogenesis: cellular and hormonal control
- Pregnancy endocrinology: hCG, placental steroidogenesis, and the maternal-fetal-placental unit
- Puberty: hormonal triggers and the reactivation of the HPG axis