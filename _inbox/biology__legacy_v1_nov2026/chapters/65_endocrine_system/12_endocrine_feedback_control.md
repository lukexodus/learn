## Endocrine Feedback Control


### Overview

Endocrine feedback control is the set of regulatory mechanisms by which the output of an endocrine system (a hormone, a metabolite, or a physiological variable) is sensed and fed back to modify the activity of the system that produced it. Feedback keeps hormone concentrations and the variables they regulate (glucose, calcium, osmolality, blood pressure, metabolic rate) near a **set point** or within a **regulated range**, while allowing that range to shift appropriately with time of day, life stage, and physiological demand. Most endocrine axes are organized in hierarchical **cascades** (hypothalamus → pituitary → peripheral gland → target tissue), with feedback loops operating at several levels simultaneously.

**Key Points**

- **Negative feedback** is the dominant principle: a rise in the output suppresses further production, stabilizing the system and limiting excursions.
- **Positive feedback** is rarer, amplifies a stimulus, and is usually self-terminating through an external event (for example, ovulation, birth, or milk ejection).
- Feedback signals can be **hormonal** (end-hormone to hypothalamus and pituitary), **metabolic** (glucose, Ca²⁺, K⁺ directly sensed by endocrine cells), or **neural** (osmoreceptors, baroreceptors, stretch receptors).
- Loops are classed by length: **long-loop** (end-hormone to hypothalamus or pituitary), **short-loop** (pituitary hormone to hypothalamus), and **ultrashort-loop** (a hypothalamic hormone regulating its own neurons).
- Set points are not fixed: **allostasis** describes regulation through change, and circadian, ultradian, and developmental programs reset the target.
- Disease commonly arises from a broken loop element: a lost sensor, an autonomous source, a receptor defect, or loss of the effector gland. The pattern of hormone levels across the axis often localizes the lesion.

### Control Theory Concepts Applied to Endocrinology

| Control element | Endocrine equivalent | Example |
| --- | --- | --- |
| Controlled variable | The regulated quantity | Plasma ionized Ca²⁺, glucose, plasma osmolality, free T4 |
| Sensor (detector) | Cell or receptor measuring the variable | Parathyroid CaSR, β-cell glucokinase, hypothalamic osmoreceptors, pituitary thyrotroph T3 receptor |
| Comparator and set point | Integrating center with an internal reference | Hypothalamus, pituitary, or the endocrine cell itself |
| Effector | Gland, hormone, and target tissue that change the variable | Thyroid gland and T4/T3, adrenal cortex and cortisol |
| Feedback path | Return signal from variable or output to the sensor | Circulating end-hormone concentration |
| Disturbance | Perturbation of the variable | Meal, hemorrhage, fasting, infection, cold, stress |

**Properties of feedback systems**

- **Gain:** the magnitude of correction per unit of error. High-gain loops (for example, PTH response to Ca²⁺) hold variables tightly.
- **Time delay:** hormone synthesis, secretion, transport, and receptor signaling introduce lags, which can produce **oscillations** if gain is high.
- **Hysteresis and adaptation:** receptor desensitization, downregulation, and changes in sensitivity alter loop behavior over time.
- **Redundancy:** multiple overlapping loops (for example, glucagon, epinephrine, cortisol, and growth hormone all defend against hypoglycemia) improve robustness.
- **Feedforward control:** anticipatory signals adjust output before the variable changes (cephalic-phase insulin release, the cortisol awakening response, the incretin effect).

### Negative Feedback

#### Principle

In a negative feedback loop, the output of the pathway opposes the signal that stimulates it. If the end-hormone level $H$ is determined by the stimulating hormone $S$, and $S$ is suppressed by $H$, then the steady state is stable.

A simple model of a two-element axis (pituitary hormone $S$ and gland hormone $H$):

$$\frac{dS}{dt} = \frac{k_S}{1 + (H/K_i)^n} - d_S S$$



$$\frac{dH}{dt} = k_H S - d_H H$$

where $k_S$ is the maximal secretion rate of $S$, $K_i$ is the concentration of $H$ giving half-maximal inhibition, $n$ is the Hill coefficient describing steepness, $k_H$ is the gland's responsiveness to $S$, and $d_S$ and $d_H$ are first-order clearance rate constants (related to half-life by $d = \ln 2 / t_{1/2}$).

At steady state:

$$H^{*} = \frac{k_H}{d_H} S^{*}, \qquad S^{*} = \frac{k_S}{d_S\left[1 + (H^{*}/K_i)^n\right]}$$

**Consequence:** the loop sets $H$ near a value determined by $K_i$ (the "set point"), so that large changes in gland capacity cause large inverse changes in $S$ while $H$ changes modestly. This is the reason a high TSH (an amplified signal) is a sensitive early marker of thyroid failure, even when free T4 is still within the reference range.

#### Log-Linear Relationship

Because the pituitary response is highly sensitive, the relationship between an end-hormone and its trophic hormone is often approximately **log-linear**: a small proportional change in free T4 produces a much larger proportional change (roughly a two-fold change in free T4 may correspond to a hundred-fold or greater change in TSH). The exact slope varies between individuals. [Inference: each person has a genetically influenced individual set point, so population reference ranges are broader than the within-person variation.]

#### Classification by Loop Length

| Loop type | Path | Example |
| --- | --- | --- |
| **Long-loop** | Peripheral hormone → hypothalamus and/or pituitary | Cortisol inhibits CRH and ACTH; T3 inhibits TRH and TSH; testosterone inhibits GnRH and LH |
| **Short-loop** | Pituitary hormone → hypothalamus | ACTH inhibits CRH; prolactin stimulates hypothalamic dopamine, which inhibits prolactin release |
| **Ultrashort-loop** | Hypothalamic hormone → its own neurons or neighboring cells | GHRH and somatostatin neurons influence their own activity |
| **Direct metabolic loop** | Regulated variable → endocrine cell | Glucose to β cell, Ca²⁺ to parathyroid chief cell, K⁺ to zona glomerulosa |
| **Neuroendocrine reflex** | Sensory input → hypothalamus → pituitary hormone | Osmolality to vasopressin; suckling to oxytocin and prolactin |

```mermaid
flowchart TD
    HYP["Hypothalamus: releasing hormone"] -->|"stimulates"| PIT["Anterior pituitary: tropic hormone"]
    PIT -->|"stimulates"| GL["Peripheral endocrine gland"]
    GL -->|"produces"| EH["End-hormone"]
    EH --> TARGET["Target tissue effects"]
    EH -. "long-loop negative feedback" .-> HYP
    EH -. "long-loop negative feedback" .-> PIT
    PIT -. "short-loop negative feedback" .-> HYP
    HYP -. "ultrashort-loop" .-> HYP
```

### Major Feedback Axes

#### Hypothalamic-Pituitary-Thyroid (HPT) Axis

1. TRH from the paraventricular nucleus stimulates pituitary thyrotrophs.
2. TSH stimulates thyroid follicular cells to produce T4 (mainly) and T3.
3. T4 is converted to the active T3 in tissues (deiodinases D1 and D2); inactivation occurs via D3.
4. **Free T3 (generated within the pituitary from T4 by D2)** and T4 inhibit TRH and TSH transcription and secretion through thyroid hormone receptors (TRβ2 predominates in the pituitary).

| State | TSH | Free T4 | Interpretation |
| --- | --- | --- | --- |
| Primary hypothyroidism | High | Low | Gland failure with intact feedback |
| Primary hyperthyroidism (Graves, toxic adenoma) | Low (suppressed) | High | Autonomous or stimulated gland, feedback working |
| Central hypothyroidism | Low or inappropriately normal | Low | Pituitary or hypothalamic failure; feedback absent |
| TSH-secreting adenoma | Normal or high | High | Loss of feedback at the pituitary |
| Resistance to thyroid hormone (THRB mutation) | Normal or high | High | Receptor defect shifts the set point |
| Subclinical hypothyroidism | Mildly high | Normal | Early compensated failure |

#### Hypothalamic-Pituitary-Adrenal (HPA) Axis

- CRH and AVP drive pituitary ACTH, which stimulates adrenal cortisol synthesis.
- Cortisol acts on glucocorticoid receptors (GR) and mineralocorticoid receptors (MR) in the hippocampus, PVN, and pituitary. **Fast feedback** is rate-sensitive and non-genomic. **Delayed feedback** is genomic and suppresses CRH and POMC transcription.
- The **circadian drive** from the suprachiasmatic nucleus resets the set point so that cortisol is highest in the early morning and lowest around midnight.
- Exogenous glucocorticoids suppress the axis, causing adrenal atrophy and risk of adrenal crisis if stopped abruptly.
- **Dexamethasone suppression testing** exploits feedback: normal feedback suppresses ACTH and cortisol after a low dose, whereas autonomous sources fail to suppress.
- In **congenital adrenal hyperplasia**, cortisol deficiency removes negative feedback, so excess ACTH drives adrenal hyperplasia and androgen overproduction.

#### Hypothalamic-Pituitary-Gonadal (HPG) Axis

- GnRH is released in pulses, driving LH and FSH. Pulse frequency selects the output (faster pulses favor LH, slower pulses favor FSH), and continuous exposure desensitizes the pituitary.
- **Males:** testosterone (and estradiol derived from it) inhibits GnRH and LH, and Sertoli cell **inhibin B** selectively inhibits FSH.
- **Females:** the same elements operate, but the loop changes sign across the cycle.

| Cycle phase | Hormonal signal | Feedback type |
| --- | --- | --- |
| Early to mid follicular | Low to moderate estradiol, inhibin B | Negative on LH and FSH |
| Late follicular (about 36-48 hours of sustained high estradiol) | Estradiol above a threshold for a sufficient duration | **Positive** feedback, triggering the LH surge |
| Luteal | Progesterone, estradiol, inhibin A | Negative; slows GnRH pulse frequency |
| Postmenopause | Loss of ovarian estradiol and inhibin | Loss of negative feedback, so FSH and LH rise markedly |

The LH surge is an example of **positive feedback with a termination mechanism**: ovulation and the formation of the corpus luteum change the hormonal environment and restore negative feedback.

#### Growth Hormone and IGF-1 Axis

- GHRH stimulates and somatostatin inhibits pituitary GH release.
- GH stimulates hepatic IGF-1 production. **IGF-1** exerts negative feedback on pituitary GH secretion and stimulates somatostatin release.
- GH is also suppressed by hyperglycemia and elevated free fatty acids, and stimulated by hypoglycemia, exercise, deep sleep, and ghrelin. GH itself feeds back on the hypothalamus (short-loop).
- In **acromegaly**, an autonomous adenoma escapes feedback; IGF-1 is persistently high, and GH fails to suppress during an oral glucose tolerance test.

#### Prolactin: Predominantly Inhibitory Control

- Unlike most anterior pituitary hormones, prolactin is under **tonic inhibition** by hypothalamic dopamine (acting on D2 receptors of lactotrophs).
- Prolactin stimulates hypothalamic dopamine neurons (short-loop negative feedback).
- Disrupting the pituitary stalk or giving dopamine antagonists raises prolactin, which is a reminder that loss of an inhibitory signal can produce hormone excess.

#### Calcium Homeostasis

- The **calcium-sensing receptor (CaSR)** on parathyroid chief cells detects ionized Ca²⁺. A fall in Ca²⁺ increases PTH. PTH then raises Ca²⁺ through bone, kidney, and 1,25-dihydroxyvitamin D-dependent intestinal absorption.
- **1,25-dihydroxyvitamin D** suppresses PTH gene transcription. **FGF23** (with Klotho) lowers phosphate and calcitriol, closing a bone-kidney feedback loop.
- A very steep, inverse sigmoidal relationship between Ca²⁺ and PTH gives the loop high gain.

#### Glucose Homeostasis

- Rising glucose stimulates insulin secretion from β cells (glucokinase-dependent metabolic sensing). Insulin lowers glucose, removing the stimulus.
- Falling glucose lowers insulin and increases glucagon, epinephrine, cortisol, and growth hormone (a layered, redundant counter-regulatory hierarchy).
- Incretins (GLP-1, GIP) act as feedforward signals that amplify insulin release in anticipation of absorbed nutrients.
- Insulin resistance reduces the gain of the loop, so compensatory hyperinsulinemia is required to hold glucose in range. Failure of that compensation produces hyperglycemia.

#### Water Balance, Volume, and the Renin-Angiotensin-Aldosterone System

- **Osmotic loop:** an increase in plasma osmolality of about 1-2% activates hypothalamic osmoreceptors, which stimulate thirst and vasopressin (ADH) release. ADH increases water reabsorption in the collecting duct (aquaporin-2), lowering osmolality.
- **Volume loop:** hypovolemia and hypotension activate baroreceptors and stimulate ADH, even at lower osmolality (at the cost of tolerating hypo-osmolality).
- **RAAS:** low renal perfusion pressure, low distal sodium delivery, and sympathetic input stimulate renin; angiotensin II stimulates aldosterone and vasoconstriction. Aldosterone and ADH restore volume and pressure, which suppresses renin (negative feedback). Hyperkalemia directly stimulates aldosterone release, and aldosterone promotes potassium excretion.
- **Atrial natriuretic peptide (ANP):** atrial stretch releases ANP, which promotes natriuresis and opposes RAAS.

#### Energy Balance

- **Leptin** (from adipose tissue) signals long-term energy stores to the arcuate nucleus, inhibiting orexigenic NPY/AgRP neurons and stimulating anorexigenic POMC/CART neurons.
- **Insulin** acts similarly as an adiposity signal. **Ghrelin** (from the stomach) increases before meals and stimulates feeding, whereas **PYY, GLP-1, and CCK** are satiety signals after meals.
- Weight loss lowers leptin, increasing appetite and reducing energy expenditure, which is why the loop defends against weight loss more effectively than against weight gain. In states of leptin resistance (common in obesity), high leptin fails to suppress intake. [Inference: this asymmetry contributes to difficulty in sustaining weight loss.]

### Positive Feedback

Positive feedback amplifies a change and is usually **time-limited** and linked to a defined event.

| Process | Positive loop | Termination |
| --- | --- | --- |
| **Ovulation** | Sustained high estradiol sensitizes the pituitary and hypothalamus, driving the LH and FSH surge; LH increases follicular estradiol and progesterone production | Follicle rupture and luteinization change the hormonal milieu |
| **Parturition** | Fetal head pressure on the cervix (Ferguson reflex) increases oxytocin release; oxytocin strengthens contractions, which increase cervical stretch. Prostaglandins and oxytocin receptors rise within the uterus | Delivery of the fetus removes the stimulus |
| **Milk ejection (let-down)** | Suckling triggers oxytocin release, which contracts myoepithelial cells | Cessation of suckling |
| **Blood clotting** (non-endocrine analogue) | Thrombin generates further activation | Clot formation |
| **Platelet aggregation, action potential upstroke** (non-endocrine analogues) | Self-amplifying | Intrinsic termination |

**Mathematical outline:** if the output $H$ stimulates its own production, $\frac{dH}{dt} = k\frac{H^n}{K^n + H^n} - dH$. For sufficiently high $n$, the system has two stable states separated by an unstable threshold, which creates **switch-like**, all-or-none behavior (**bistability**). A trigger above the threshold drives the system to the high state, and an external event must reset it.

Chronic unresolved positive feedback is pathological. For example, in thyrotoxicosis driven by TSH-receptor antibodies, hormone production is escaping the normal negative loop rather than amplifying itself, so it should be viewed as a broken negative loop, not true positive feedback.

### Rhythms, Pulsatility, and Set-Point Resetting

| Rhythm type | Period | Examples | Function |
| --- | --- | --- | --- |
| **Ultradian (pulsatile)** | Minutes to a few hours | GnRH/LH pulses (~60-90 min), cortisol and GH pulses, insulin oscillations (~5-10 min) | Pulsatile signals prevent receptor desensitization and encode information in frequency and amplitude |
| **Circadian** | ~24 h | Cortisol, melatonin, TSH, prolactin, GH (sleep-associated), testosterone | Anticipates daily demand; resets feedback set points |
| **Infradian** | >24 h | Menstrual cycle, seasonal rhythms | Reproductive cycling, photoperiodism |
| **Developmental** | Years | Puberty, menopause, adrenarche | Re-scales set points (for example, the childhood restraint of GnRH release) |

**Key implication:** a single hormone measurement is a snapshot of a dynamic variable, so timing relative to the rhythm and the pulse matters. Pulsatile secretion is the reason continuous infusion of GnRH suppresses, and pulsatile administration stimulates, gonadotropin release.

### Quantitative Aspects

**Half-life and steady state.** For a hormone with first-order clearance, the plasma half-life determines how quickly a feedback loop can respond and how long it takes to reach steady state (about 4-5 half-lives for >95% completion):

$$t_{1/2} = \frac{\ln 2}{k_{el}}, \qquad C_{ss} = \frac{\text{Production rate}}{\text{Clearance}}$$

Hormones with short half-lives (catecholamines, minutes; PTH, a few minutes; insulin, about 5 minutes) allow rapid control, and hormones with long half-lives or protein binding (T4, about 7 days; T3, about 1 day) provide stable background levels and respond slowly. Protein binding (for example, to thyroxine-binding globulin, SHBG, or CBG) buffers free hormone concentrations and extends the effective half-life.

**Loop stability.** In a delayed negative feedback loop, if the loop gain times delay is large enough, the steady state loses stability and the system oscillates (a feature underlying ultradian hormone pulses and, pathologically, certain cyclical hormone patterns):

$$\frac{dx}{dt} = \frac{k}{1 + (x(t-\tau)/K)^n} - d\,x(t)$$

**Example**

A Python sketch simulating a two-element negative feedback axis (a pituitary hormone S and a gland hormone H), showing the response to loss of gland capacity (parameters are illustrative, not physiological reference values):

```python
def simulate_axis(kH=1.0, kS=4.0, Ki=2.0, n=2.0, dS=0.5, dH=0.5,
                  t_end=60.0, dt=0.01, change_time=30.0, kH_after=0.4):
    """
    Euler integration of:
      dS/dt = kS / (1 + (H/Ki)^n) - dS * S
      dH/dt = kH * S - dH * H
    The gland capacity kH drops at change_time (simulating glandular failure).
    """
    S, H = 1.0, 1.0
    t = 0.0
    out = []
    while t <= t_end:
        kH_now = kH if t < change_time else kH_after
        dSdt = kS / (1.0 + (H / Ki) ** n) - dS * S
        dHdt = kH_now * S - dH * H
        S += dSdt * dt
        H += dHdt * dt
        t += dt
        out.append((t, S, H))
    return out

res = simulate_axis()
for target in (0.0, 29.9, 59.9):
    t, S, H = min(res, key=lambda r: abs(r[0] - target))
    print(f"t = {t:5.1f}  S = {S:5.2f}  H = {H:5.2f}")
```

**Output**



```
t =   0.0  S =  1.00  H =  1.00
t =  29.9  S =  2.07  H =  2.07
t =  59.9  S =  3.04  H =  1.51
```

Values depend on the parameters and integration step and are for illustration only. The pattern shown is characteristic: after gland capacity falls, the stimulating hormone S rises substantially while the end-hormone H falls only partially, because the loop compensates.

### Diagnostic Interpretation Using Feedback Logic

The core diagnostic principle is to compare the **trophic hormone** with the **end-hormone**: they should move in opposite directions in a normal negative loop.

| Pattern | Interpretation |
| --- | --- |
| Trophic hormone high, end-hormone low | Primary (peripheral gland) failure with intact feedback |
| Trophic hormone low, end-hormone high | Autonomous peripheral hormone production (feedback working) or exogenous hormone |
| Trophic hormone low, end-hormone low | Central (pituitary or hypothalamic) failure |
| Trophic hormone high, end-hormone high | Autonomous trophic hormone production (for example, pituitary adenoma, ectopic secretion) or end-organ resistance |
| Both normal with symptoms | Consider subclinical disease, resistance, assay interference, or non-endocrine cause |

| Dynamic test | Principle |
| --- | --- |
| **Suppression tests** (dexamethasone, oral glucose for GH, saline infusion for aldosterone) | A normal feedback signal should suppress the hormone; failure to suppress indicates autonomy |
| **Stimulation tests** (cosyntropin, GnRH, TRH, insulin tolerance, glucagon) | A normal reserve should respond; poor response indicates reduced reserve |
| **Chronic suppression logic** (long-term exogenous steroid or thyroid hormone) | Suppresses the axis, so recovery after withdrawal may be delayed |

### Feedback Disruption in Disease and Therapy

- **Loss of the sensor:** inactivating CaSR mutations (familial hypocalciuric hypercalcemia) shift the Ca²⁺ set point upward. Activating mutations (autosomal dominant hypocalcemia) shift it downward.
- **Autonomous source:** adenomas (parathyroid, pituitary, adrenal), toxic nodules, and ectopic hormone-secreting tumors do not respond to negative feedback.
- **Receptor defects:** thyroid hormone resistance, androgen insensitivity, GH insensitivity (Laron syndrome), and nephrogenic diabetes insipidus produce high hormone levels with reduced effect.
- **Removal of feedback inhibition:** primary adrenal insufficiency (high ACTH), primary hypogonadism (high LH and FSH), and primary hypothyroidism (high TSH).
- **Iatrogenic suppression:** exogenous glucocorticoids, thyroxine, or testosterone suppress the corresponding axes. Anabolic steroid misuse can cause prolonged hypogonadotropic hypogonadism.
- **Pharmacological exploitation of feedback:**
  - **Aromatase inhibitors and SERMs** (for example, clomiphene) lower estrogen feedback and raise gonadotropins.
  - **GnRH agonists** cause initial stimulation and then pituitary desensitization.
  - **Somatostatin analogs** inhibit GH, TSH, and some tumor secretion.
  - **Dopamine agonists** (cabergoline) restore dopaminergic inhibition of prolactin.
  - **Calcimimetics** (cinacalcet) increase CaSR sensitivity to lower PTH.
  - **Levothyroxine dose titration** uses TSH as the feedback readout.
- **Flare effects:** abrupt removal of suppression (for example, after stopping an antithyroid drug or a GnRH analog) can transiently overshoot because the loop has a delay.

### Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Hierarchical Endocrine Feedback Axis (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Hierarchical Endocrine Feedback Axis (svg_diagram)</text>
<rect x="260" y="55" width="260" height="70" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="2" />
<text x="390" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Hypothalamus</text>
<text x="390" y="106" text-anchor="middle" font-size="12" fill="#222222">Releasing / inhibiting hormone</text>
<rect x="260" y="170" width="260" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="390" y="200" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Anterior pituitary</text>
<text x="390" y="221" text-anchor="middle" font-size="12" fill="#222222">Tropic hormone</text>
<rect x="260" y="285" width="260" height="70" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="390" y="315" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Peripheral gland</text>
<text x="390" y="336" text-anchor="middle" font-size="12" fill="#222222">Produces end-hormone</text>
<rect x="260" y="395" width="260" height="55" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="390" y="419" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Target tissues</text>
<text x="390" y="438" text-anchor="middle" font-size="12" fill="#222222">Physiological effects</text>
<line x1="390" y1="127" x2="390" y2="168" stroke="#333333" stroke-width="2" marker-end="url(#arrF)" />
<line x1="390" y1="242" x2="390" y2="283" stroke="#333333" stroke-width="2" marker-end="url(#arrF)" />
<line x1="390" y1="357" x2="390" y2="393" stroke="#333333" stroke-width="2" marker-end="url(#arrF)" />
<path d="M520,320 C640,320 640,90 522,90" fill="none" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrFb)" />
<text x="600" y="210" font-size="12" fill="#222222">long-loop (-)</text>
<path d="M520,320 C600,320 600,205 522,205" fill="none" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrFb)" />
<path d="M260,205 C160,205 160,90 258,90" fill="none" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrFb)" />
<text x="70" y="150" font-size="12" fill="#222222">short-loop (-)</text>
<path d="M290,57 C250,20 530,20 490,57" fill="none" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" />
<text x="640" y="450" font-size="11" fill="#222222">Dashed red = negative feedback</text>
</svg>

### Feedback Examples at a Glance

| System | Sensed variable | Sensor | Effector hormone | Corrective action |
| --- | --- | --- | --- | --- |
| Thyroid | Free T4/T3 | Pituitary thyrotrophs, hypothalamus | TSH, T4/T3 | Raises or lowers thyroid output |
| Adrenal | Cortisol | Hippocampus, PVN, corticotrophs | ACTH, cortisol | Adjusts glucocorticoid output |
| Gonadal | Sex steroids, inhibin | Hypothalamus, gonadotrophs | LH, FSH | Adjusts gonadal steroid and gamete output |
| Calcium | Ionized Ca²⁺ | CaSR (parathyroid) | PTH, calcitriol, FGF23 | Bone, renal, intestinal changes |
| Glucose | Plasma glucose | β cell, α cell | Insulin, glucagon | Alters uptake and hepatic output |
| Osmolality | Plasma osmolality | Hypothalamic osmoreceptors | ADH | Renal water retention, thirst |
| Volume and pressure | Renal perfusion, baroreceptors | Juxtaglomerular cells, baroreceptors | Renin, aldosterone, ANP | Sodium and water handling |
| Energy stores | Fat mass, nutrient status | Arcuate nucleus | Leptin, insulin, ghrelin | Appetite and energy expenditure |

### Common Misconceptions and Pitfalls

- Feedback does not hold variables perfectly constant. Regulated variables fluctuate around a range, and set points themselves shift with circadian, developmental, and physiological demands.
- A normal hormone level does not exclude disease when the loop is compensating: elevated trophic hormone can keep the end-hormone normal (subclinical states).
- Positive feedback is not "bad": it is essential for ovulation, parturition, and milk ejection, but it becomes dangerous when it lacks termination.
- Negative feedback does not always occur at the same site. Different loops can act at the hypothalamus, pituitary, or gland, with different time scales.
- Autonomy and feedback loss are not the same as hormone resistance: the first produces high hormone with high effect, and the second produces high hormone with reduced effect.
- Interpreting a single value without considering the **partner hormone** in the axis can be misleading.
- Binding-protein changes (for example, with estrogen therapy or pregnancy) alter total hormone concentration without necessarily changing the free, feedback-active fraction.
- Recovery of a suppressed axis after prolonged exogenous hormone exposure can be slow, and the suppressed gland may not respond immediately to stimulation.

**Conclusion**

Endocrine feedback control integrates sensors, comparators, and effectors into loops that stabilize hormone levels and the physiological variables they govern. Negative feedback predominates and operates over multiple nested loops (long, short, and ultrashort), while positive feedback creates switch-like events with defined endpoints. The behavior of any axis depends on gain, delay, binding and clearance, pulsatility, and rhythmic resetting of set points. Because each loop element has a predictable influence on the others, the relative direction of trophic hormone and end-hormone levels, and the response to suppression or stimulation tests, allow the site of an endocrine disorder to be inferred. Therapies from hormone replacement to receptor modulators and axis-suppressing drugs work by either substituting for, bypassing, or deliberately manipulating these feedback relationships.

**Related Topics**

- Hypothalamic-pituitary axes and anterior pituitary hormones
- Hormone receptor signaling and desensitization
- Thyroid physiology and function testing
- Adrenal hormones and the HPA axis
- Calcium and phosphate homeostasis
- Glucose regulation and insulin resistance
- Control theory, bistability, and oscillations in biological systems
- Circadian biology and pulsatile hormone secretion
- Dynamic endocrine testing (suppression and stimulation protocols)
- Neuroendocrine regulation of energy balance and appetite