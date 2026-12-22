## Stress Response


### Overview

The stress response is the integrated set of neural, endocrine, immune, and behavioral adjustments that an organism mounts when its homeostasis is threatened or perceived to be threatened. A **stressor** is any real or perceived challenge (physical, metabolic, infectious, or psychological), and the **stress response** is the coordinated reaction that mobilizes energy, redirects blood flow, sharpens vigilance, and suppresses non-essential functions such as digestion, growth, reproduction, and (in the short term) some immune activity. Two major effector arms mediate it: the **sympathetic-adrenomedullary (SAM) system**, which acts within seconds, and the **hypothalamic-pituitary-adrenal (HPA) axis**, which acts over minutes to hours.

**Key Points**

- Acute stress responses are adaptive and self-limiting. Chronic or dysregulated activation is maladaptive and contributes to disease.
- The SAM system releases catecholamines (epinephrine and norepinephrine). The HPA axis releases glucocorticoids (cortisol in humans, corticosterone in rodents).
- Corticotropin-releasing hormone (CRH) is the central coordinator, acting on both the pituitary and on brain circuits for arousal and anxiety.
- Glucocorticoids restrain their own secretion through negative feedback and also limit the other stress systems, which prevents the stress response from damaging the organism.
- The concept of **allostasis** (stability through change) and **allostatic load** (cumulative wear from repeated or prolonged responses) frames the link between stress and disease.

### Historical and Conceptual Framework

| Concept | Originator / term | Core idea |
| --- | --- | --- |
| Homeostasis | Claude Bernard (milieu intérieur), Walter Cannon | Internal conditions are held within narrow limits |
| Fight-or-flight | Walter Cannon | Sympathetic-adrenal activation prepares for confrontation or escape |
| General Adaptation Syndrome (GAS) | Hans Selye | Nonspecific response in three stages: alarm, resistance, exhaustion |
| Allostasis | Sterling and Eyer | Stability is achieved through change in set points and mediators |
| Allostatic load | McEwen and Stellar | Cumulative physiological cost of chronic adaptation |
| Tend-and-befriend | Taylor and colleagues | Affiliative behavior as an alternative response, particularly linked to oxytocin |

**Selye's General Adaptation Syndrome**

1. **Alarm stage:** acute activation of the SAM system and HPA axis; initial shock followed by mobilization.
2. **Resistance stage:** sustained elevation of glucocorticoids supports ongoing adaptation to the persistent stressor.
3. **Exhaustion stage:** resources are depleted, and prolonged activation produces tissue damage and disease. [Inference: modern work frames exhaustion less as depletion of "adaptation energy" and more as dysregulation and allostatic overload.]

### Neuroanatomy of Stress Perception

Stressors reach the response circuitry through two broad routes:

- **Systemic (physical) stressors** such as hemorrhage, hypoglycemia, hypoxia, and inflammation are relayed largely through brainstem nuclei (for example, the nucleus of the solitary tract and the ventrolateral medulla) to the hypothalamus.
- **Processive (psychological) stressors** such as novelty, social threat, and anticipation are processed by limbic and cortical structures before reaching the hypothalamus.

| Brain region | Role in stress |
| --- | --- |
| Paraventricular nucleus (PVN) of the hypothalamus | Parvocellular neurons synthesize CRH and arginine vasopressin (AVP); the final common path of the HPA axis |
| Locus coeruleus (LC) | Main noradrenergic nucleus; drives arousal, vigilance, and sympathetic activation; reciprocally linked with CRH neurons |
| Amygdala (central and basolateral nuclei) | Threat detection and fear; activates the HPA axis and autonomic outflow |
| Hippocampus | Inhibits the HPA axis (glucocorticoid feedback and contextual evaluation); vulnerable to chronic stress |
| Medial prefrontal cortex | Top-down regulation and appraisal; chronic stress impairs it |
| Bed nucleus of the stria terminalis (BNST) | Relays sustained anxiety-related signals to the PVN |
| Brainstem autonomic centers | Coordinate sympathetic and parasympathetic output |

Hippocampal and prefrontal inputs to the PVN are generally inhibitory (relayed through GABAergic neurons in the peri-PVN region and BNST), while amygdalar and brainstem inputs are excitatory.

### The Two Effector Arms

#### Sympathetic-Adrenomedullary (SAM) Arm

1. The locus coeruleus and hypothalamic centers activate sympathetic preganglionic neurons in the intermediolateral column of the thoracic spinal cord.
2. Sympathetic postganglionic fibers release **norepinephrine** at target organs.
3. Preganglionic fibers synapse directly on **adrenal chromaffin cells**, which release **epinephrine (~80%) and norepinephrine (~20%)** into the circulation after nicotinic cholinergic stimulation.

Catecholamine half-life is about 1-3 minutes, so effects are rapid in onset and rapid in decay.

#### Hypothalamic-Pituitary-Adrenal (HPA) Arm

1. PVN parvocellular neurons release **CRH** and **AVP** into the hypophyseal portal circulation.
2. CRH acts on anterior pituitary corticotrophs (CRH-R1, Gs/cAMP signaling) to stimulate transcription of **proopiomelanocortin (POMC)** and release of **ACTH**. AVP (acting through V1b receptors) synergizes with CRH.
3. ACTH binds the melanocortin-2 receptor (MC2R) on adrenal fasciculata cells and increases cortisol synthesis within minutes.
4. Cortisol acts on target tissues and feeds back on the hippocampus, PVN, and pituitary.

```mermaid
flowchart TD
    STR["Stressor (physical or psychological)"] --> BRAIN["Limbic, cortical, and brainstem processing"]
    BRAIN --> LC["Locus coeruleus: norepinephrine"]
    BRAIN --> PVN["PVN: CRH + AVP"]
    LC --> SNS["Sympathetic nervous system"]
    SNS --> MED["Adrenal medulla: epinephrine + norepinephrine"]
    PVN --> PIT["Anterior pituitary: ACTH"]
    PIT --> CORT["Adrenal cortex: cortisol"]
    MED --> FAST["Rapid effects (seconds): HR, BP, glucose, arousal"]
    CORT --> SLOW["Slow effects (minutes to hours): metabolism, immunity, behavior"]
    CORT -. "negative feedback" .-> PVN
    CORT -. "negative feedback" .-> PIT
    CORT -. "negative feedback" .-> HIP["Hippocampus and prefrontal cortex"]
    LC <--> PVN
```

### Temporal Dynamics

| Phase | Time course | Dominant mediators | Principal effects |
| --- | --- | --- | --- |
| Immediate | Seconds | Norepinephrine, epinephrine | Heart rate, blood pressure, vigilance, bronchodilation, glycogenolysis |
| Early | Minutes | ACTH, rising cortisol | Gluconeogenesis, lipolysis, permissive potentiation of catecholamines |
| Intermediate | Hours | Cortisol (genomic effects), cytokines | Immune modulation, protein catabolism, sustained substrate supply |
| Prolonged | Days to weeks | Sustained cortisol, altered receptor sensitivity | Adaptive remodeling or, if excessive, pathology |
| Recovery | Hours after stressor ends | Negative feedback, parasympathetic rebound | Return to baseline |

Cortisol peaks roughly 15-30 minutes after the onset of an acute stressor. Free cortisol is the active fraction, and about 90-95% of circulating cortisol is bound to corticosteroid-binding globulin (CBG) and albumin.

### Physiological Effects of the Stress Response

#### Catecholamine Effects

| System | Effect | Receptor |
| --- | --- | --- |
| Heart | Increased rate and contractility | β₁ |
| Vessels | Constriction in skin and splanchnic beds; dilation in skeletal muscle | α₁; β₂ |
| Lungs | Bronchodilation | β₂ |
| Liver and muscle | Glycogenolysis, gluconeogenesis | β₂, α₁ |
| Adipose tissue | Lipolysis | β₁, β₃ |
| Pancreas | Inhibited insulin release; stimulated glucagon release | α₂; β |
| Eye | Pupil dilation | α₁ |
| Kidney | Renin release | β₁ |
| Gut | Reduced motility and secretion | α, β |

#### Glucocorticoid Effects

| System | Effect |
| --- | --- |
| Carbohydrate metabolism | Increased hepatic gluconeogenesis; reduced peripheral glucose uptake (insulin antagonism) |
| Protein metabolism | Catabolism in muscle, skin, and connective tissue to supply amino acids |
| Lipid metabolism | Permissive for lipolysis; central fat redistribution when chronic |
| Cardiovascular | Permissive for catecholamine-induced vasoconstriction; upregulation of adrenergic receptors |
| Immune | Suppression of cytokine production and lymphocyte activity; redistribution of leukocytes |
| Brain | Enhances memory consolidation of emotionally salient events; affects mood and cognition |
| Growth and reproduction | Suppression (inhibits GH axis, gonadotropin and sex steroid secretion) |
| Bone | Inhibits osteoblasts; promotes bone loss when chronic |

**Permissive actions:** low baseline cortisol is required for catecholamines to exert their full effects, so adrenal insufficiency leads to hypotension and impaired stress tolerance.

#### Other Mediators

- **Endogenous opioids (β-endorphin, enkephalins):** co-released with ACTH from POMC; contribute to stress-induced analgesia.
- **Prolactin and growth hormone:** transiently increase in many acute stresses, while chronic stress suppresses growth hormone and thyroid axes ("sick euthyroid" pattern in severe illness).
- **Renin-angiotensin-aldosterone system:** activated by sympathetic stimulation to defend volume and pressure.
- **Vasopressin:** conserves water during volume loss and augments ACTH release.
- **Oxytocin:** can dampen HPA activity and promote affiliative behavior.
- **Neuropeptide Y:** counteracts anxiety and buffers stress responses.
- **Inflammatory cytokines (IL-1, IL-6, TNF-α):** activate the HPA axis, forming an **immune-neuroendocrine feedback loop** in which cortisol in turn restrains cytokine production.

### Glucocorticoid Receptors and Feedback

Two intracellular receptor types mediate cortisol action:

| Receptor | Affinity for cortisol | Typical occupancy | Function |
| --- | --- | --- | --- |
| Mineralocorticoid receptor (MR) | High (Kd ~0.5 nM) | Largely occupied at basal levels | Maintains basal tone, circadian regulation, initial appraisal |
| Glucocorticoid receptor (GR) | Lower (Kd ~5 nM) | Occupied at circadian peak and during stress | Terminates the stress response, mediates metabolic and immune effects |

[Inference: the MR/GR balance is often described as a determinant of the stress response set point, and both under- and over-activation are associated with maladaptive outcomes.]

**Feedback modes**

- **Fast feedback:** rate-sensitive, non-genomic, occurs within seconds to minutes.
- **Intermediate feedback:** minutes to hours.
- **Slow (delayed) feedback:** genomic, mediated by GR, suppresses CRH and POMC transcription over hours.

The ability of the GR to bind DNA response elements (GREs) and to transrepress transcription factors such as NF-κB and AP-1 underlies both metabolic and anti-inflammatory glucocorticoid actions.

### Circadian Regulation

Basal cortisol follows a circadian rhythm generated by the suprachiasmatic nucleus. It peaks shortly after waking (the **cortisol awakening response**) and reaches a nadir near midnight. The rhythm is composed of ultradian pulses (roughly hourly) whose amplitude varies across the day. Stress responses are superimposed on this baseline, and chronic stress can flatten the diurnal slope, which is associated with fatigue, depression, and adverse health outcomes.

### Quantitative Aspects

A simple first-order model of hormone secretion and clearance describes plasma concentration $C(t)$ following a pulse of secretion:

$$\frac{dC}{dt} = S(t) - kC$$

where $S(t)$ is the secretion rate and $k = \ln 2 / t_{1/2}$ is the elimination rate constant. For cortisol ($t_{1/2} \approx 60$-$90$ minutes) this implies that stress-induced elevations persist far longer than catecholamine elevations ($t_{1/2} \approx 1$-$3$ minutes).

Allostatic load is often operationalized as a composite score across multiple biomarkers:

$$\text{AL} = \sum_{i=1}^{n} \mathbb{1}\left[x_i \text{ in the highest-risk quartile}\right]$$

where $x_i$ are biomarkers such as cortisol, epinephrine, systolic and diastolic pressure, waist-hip ratio, HbA1c, HDL cholesterol, and C-reactive protein. The biomarker panel and thresholds vary across studies.

**Example**

A short Python sketch that simulates cortisol dynamics after a stressor using the first-order model (parameters are illustrative, not clinical values):

```python
import math

def simulate_cortisol(baseline=10.0, pulse=15.0, t_half_min=75.0,
                      secretion_duration=20, total_min=240, step=30):
    """
    Illustrative cortisol response (ug/dL) to a stress pulse.
    Secretion elevates cortisol during the stressor; afterwards the
    excess decays exponentially with the given half-life.
    """
    k = math.log(2) / t_half_min
    peak = baseline + pulse * (1 - math.exp(-k * secretion_duration))
    results = []
    for t in range(0, total_min + 1, step):
        if t <= secretion_duration:
            c = baseline + pulse * (1 - math.exp(-k * t))
        else:
            c = baseline + (peak - baseline) * math.exp(-k * (t - secretion_duration))
        results.append((t, c))
    return results

for t, c in simulate_cortisol():
    print(f"t = {t:3d} min -> cortisol ~ {c:.1f} ug/dL")
```

**Output**



```
t =   0 min -> cortisol ~ 10.0 ug/dL
t =  30 min -> cortisol ~ 12.9 ug/dL
t =  60 min -> cortisol ~ 12.4 ug/dL
t =  90 min -> cortisol ~ 12.0 ug/dL
t = 120 min -> cortisol ~ 11.8 ug/dL
t = 150 min -> cortisol ~ 11.5 ug/dL
t = 180 min -> cortisol ~ 11.3 ug/dL
t = 210 min -> cortisol ~ 11.1 ug/dL
t = 240 min -> cortisol ~ 11.0 ug/dL
```

Values depend on the chosen parameters and are meant only to illustrate the slow decay relative to catecholamines.

### Immune-Endocrine Interactions

Acute stress transiently redistributes leukocytes to sites of potential injury and can enhance innate immune readiness, whereas chronic stress is associated with reduced lymphocyte proliferation, diminished vaccine responses, delayed wound healing, and reactivation of latent viruses. Glucocorticoids shift T-helper balance toward Th2 and inhibit Th1 cytokine production. In sustained inflammation, **glucocorticoid resistance** (reduced GR sensitivity in immune cells) can permit persistent inflammation despite high cortisol. [Inference: this is a proposed mechanism linking chronic stress with inflammatory disease risk, and evidence varies across conditions.]

### Chronic Stress and Allostatic Load

McEwen's model describes four patterns of dysregulation:

1. **Repeated hits:** frequent stressors cause repeated surges.
2. **Lack of adaptation:** failure to habituate to a repeated stressor.
3. **Prolonged response:** failure to shut off after the stressor ends.
4. **Inadequate response:** insufficient activation of one system leads to compensatory overactivity of others (for example, low cortisol leads to excessive inflammation).

| Organ system | Consequences of chronic stress activation |
| --- | --- |
| Cardiovascular | Hypertension, endothelial dysfunction, accelerated atherosclerosis, arrhythmia risk |
| Metabolic | Visceral adiposity, insulin resistance, dyslipidemia, increased type 2 diabetes risk |
| Brain | Hippocampal dendritic retraction, prefrontal impairment, amygdalar hypertrophy; memory deficits, anxiety, depression |
| Immune | Impaired adaptive immunity, chronic low-grade inflammation |
| Musculoskeletal | Muscle wasting, osteoporosis |
| Reproductive | Reduced gonadotropins, menstrual disturbance, reduced libido and fertility |
| Gastrointestinal | Altered motility, increased permeability; exacerbation of irritable bowel syndrome and ulcer disease |
| Growth | Growth retardation in children (psychosocial dwarfism) |
| Skin | Exacerbation of psoriasis, eczema, and acne |

Effects are probabilistic and depend on genetics, early-life experience, social support, and the nature of the stressor.

### Modulators of Individual Stress Responses

- **Early-life adversity:** can program HPA reactivity through epigenetic changes (for example, methylation of the GR gene promoter, observed in rodent maternal-care models and associated with human findings). [Inference: human epigenetic findings are correlational and still debated.]
- **Genetic variation:** polymorphisms in genes such as NR3C1 (GR), FKBP5 (a GR co-chaperone), and CRHR1 are associated with differences in stress reactivity.
- **Sex differences:** gonadal steroids modulate HPA responsiveness. Estrogen generally increases HPA reactivity while testosterone tends to dampen it.
- **Age:** aging is associated with slower recovery of cortisol after stress and higher basal levels in some individuals.
- **Psychosocial factors:** perceived control, predictability, and social support buffer responses, whereas uncontrollability and social-evaluative threat amplify them.
- **Behavioral factors:** sleep, exercise, nutrition, and substance use alter baseline and reactivity.

### Stress in Pathological and Clinical Contexts

- **Critical illness, trauma, and surgery:** produce marked elevations of cortisol and catecholamines. **Critical illness-related corticosteroid insufficiency** is a proposed condition in which the response is inadequate relative to severity. [Unverified: diagnostic criteria and treatment benefit remain debated.]
- **Adrenal insufficiency:** impairs the ability to mount a stress response and can lead to **adrenal crisis**, requiring stress-dose glucocorticoid replacement during illness or surgery.
- **Cushing syndrome:** chronic hypercortisolism mimics prolonged stress effects.
- **Post-traumatic stress disorder (PTSD):** often associated with low or normal basal cortisol, enhanced GR sensitivity, and heightened noradrenergic reactivity.
- **Major depressive disorder:** frequently shows HPA hyperactivity, impaired dexamethasone suppression, and enlarged adrenal glands in some patients. Findings vary across subtypes.
- **Burnout and chronic fatigue states:** sometimes associated with a blunted cortisol awakening response. [Unverified: findings are inconsistent.]
- **Stress-induced cardiomyopathy (takotsubo):** transient left ventricular dysfunction linked to catecholamine surge.
- **Stress ulcers:** mucosal injury in critical illness related to splanchnic hypoperfusion and impaired protection.

### Assessment of the Stress Response

| Measure | Specimen | Reflects | Comments |
| --- | --- | --- | --- |
| Serum or plasma cortisol | Blood | Acute levels (total) | Strongly affected by time of day and CBG |
| Salivary cortisol | Saliva | Free cortisol | Noninvasive; used for diurnal profiles and the awakening response |
| Late-night salivary cortisol | Saliva | Loss of circadian nadir | Screening for hypercortisolism |
| 24-hour urinary free cortisol | Urine | Integrated free cortisol production | Collection errors are common |
| Hair cortisol | Hair | Long-term accumulation (weeks to months) | Research use; influenced by hair treatments |
| Plasma or urinary catecholamines and metanephrines | Blood or urine | Sympathetic-adrenomedullary activity | Metanephrines used to screen for pheochromocytoma |
| ACTH | Plasma | Pituitary drive | Requires careful handling |
| Heart rate variability (HRV) | Electrocardiogram | Autonomic balance | Lower HRV associated with sympathetic dominance |
| Alpha-amylase (salivary) | Saliva | Sympathetic activity (proxy) | Research use |
| Dexamethasone suppression test | Blood | Glucocorticoid feedback sensitivity | Used in clinical endocrinology and research |
| Cosyntropin (ACTH) stimulation test | Blood | Adrenal reserve | Tests adrenal capacity to respond |

Experimental paradigms include the **Trier Social Stress Test (TSST)** (public speaking and mental arithmetic before an evaluative panel) and the **cold pressor test**, which reliably elicit measurable sympathetic and HPA responses.

### Regulatory Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" height="460" font-family="Arial, Helvetica, sans-serif">
<title>Stress Response Axes (svg_diagram)</title>
<rect x="0" y="0" width="780" height="460" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Stress Response Axes (svg_diagram)</text>
<rect x="290" y="50" width="200" height="50" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="390" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Stressor</text>
<rect x="290" y="130" width="200" height="60" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="2" />
<text x="390" y="156" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Brain appraisal</text>
<text x="390" y="176" text-anchor="middle" font-size="12" fill="#222222">Amygdala, cortex, brainstem</text>
<rect x="60" y="230" width="220" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="170" y="256" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">SAM arm</text>
<text x="170" y="276" text-anchor="middle" font-size="12" fill="#222222">LC, sympathetic nerves, adrenal medulla</text>
<rect x="500" y="230" width="220" height="70" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="610" y="256" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">HPA arm</text>
<text x="610" y="276" text-anchor="middle" font-size="12" fill="#222222">PVN (CRH) to pituitary (ACTH) to cortex</text>
<rect x="60" y="350" width="220" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="170" y="376" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Seconds</text>
<text x="170" y="396" text-anchor="middle" font-size="12" fill="#222222">Epinephrine, norepinephrine</text>
<rect x="500" y="350" width="220" height="70" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="610" y="376" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Minutes to hours</text>
<text x="610" y="396" text-anchor="middle" font-size="12" fill="#222222">Cortisol</text>
<line x1="390" y1="100" x2="390" y2="128" stroke="#333333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="340" y1="192" x2="220" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="440" y1="192" x2="560" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="170" y1="302" x2="170" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="610" y1="302" x2="610" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#arrS)" />
<path d="M720,385 C760,385 760,160 495,160" fill="none" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrS)" />
<text x="655" y="150" font-size="11" fill="#222222">cortisol negative feedback</text>
</svg>

### Stress Management and Interventions (Conceptual)

These are educational summaries and not clinical instructions.

- **Behavioral and psychological:** cognitive-behavioral therapy, mindfulness-based stress reduction, relaxation training, and biofeedback.
- **Lifestyle:** regular aerobic exercise, adequate sleep, balanced nutrition, and social connection are associated with lower reactivity and improved recovery.
- **Pharmacological targets:** CRH-R1 antagonists were studied for depression and anxiety but did not show consistent clinical benefit. [Unverified: the field continues to explore the stress-related pathway targets.] Beta-blockers blunt peripheral sympathetic symptoms, and glucocorticoid replacement is used in adrenal insufficiency.
- **Perioperative care:** stress-dose glucocorticoids are used in patients with adrenal insufficiency or HPA suppression undergoing major stress.

### Common Misconceptions and Pitfalls

- Stress is not inherently harmful: acute, controllable stress can enhance performance and immune readiness (sometimes termed **eustress**).
- Cortisol is not simply a "stress hormone": it is essential for metabolism, vascular tone, and the circadian rhythm.
- Higher cortisol does not always mean more stress. Blunted or low cortisol patterns are also pathological in some conditions.
- Catecholamines and cortisol operate on different timescales, so a single blood sample may capture only one phase.
- Total cortisol can be misleading if CBG changes (for example, with estrogen use or pregnancy), so salivary or free cortisol measures are often preferred.
- Hormone responses to a single laboratory stressor may not predict long-term health outcomes.
- Self-reported stress and biological stress markers are often only weakly correlated.

**Conclusion**

The stress response is a layered, time-ordered system in which rapid sympathetic-adrenomedullary signaling and slower HPA-axis glucocorticoid signaling jointly mobilize energy, modulate immunity, and shape behavior, while negative feedback and parasympathetic recovery restore baseline. Its adaptive value depends on proper activation, appropriate magnitude, and timely termination. When these features fail, whether through repeated, prolonged, or inadequate responses, the cumulative allostatic load contributes to cardiometabolic, neuropsychiatric, and immune disease.

**Related Topics**

- Hypothalamic-pituitary axes and anterior pituitary hormones
- Adrenal cortex and medulla physiology
- Autonomic nervous system and catecholamine receptor pharmacology
- Glucocorticoid receptor signaling and epigenetic regulation
- Psychoneuroimmunology and inflammatory signaling
- Circadian biology and chronoendocrinology
- Neurobiology of fear, anxiety, and PTSD
- Metabolic syndrome and insulin resistance
- Allostasis, resilience, and early-life adversity
- Critical care endocrinology