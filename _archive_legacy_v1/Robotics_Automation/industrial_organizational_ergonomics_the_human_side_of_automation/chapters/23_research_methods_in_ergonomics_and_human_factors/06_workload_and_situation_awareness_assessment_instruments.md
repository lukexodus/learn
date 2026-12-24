## Workload and Situation Awareness Assessment Instruments


### Overview and Purpose

Workload and situation awareness (SA) assessment instruments are standardized tools for measuring two of the most operationally critical internal states in human factors research: the mental effort demanded by a task relative to available resources, and the operator's perception and understanding of the surrounding environment. Within research methods for ergonomics and human factors, these instruments provide validated, comparable measures that complement the task analysis, observational, experimental, physiological, and usability methods used elsewhere in the research toolkit, and they are especially central to automation research because both excessive and insufficient workload, and both degraded and inflated situation awareness, are strongly implicated in automation-related incidents.

**Key Points**

- Workload instruments fall into three broad families: subjective rating scales, performance-based (primary/secondary task) measures, and physiological measures.
- Situation awareness instruments fall into two broad families: online/real-time probe techniques and post-hoc subjective rating techniques.
- No single instrument is universally superior; selection depends on whether the study prioritizes ecological validity, diagnostic sensitivity, or minimal task intrusiveness.
- In automation contexts, both workload and SA instruments must account for the possibility that automation reduces active workload while simultaneously degrading SA — a dissociation classical instruments were not originally designed to capture.

---

### Part 1: Workload Assessment Instruments

#### Subjective Workload Rating Scales

**NASA Task Load Index (NASA-TLX)**

The most widely used subjective workload instrument, comprising six subscales rated on a 21-point scale (0–100 in 5-point increments):

| Subscale | What It Captures |
| --- | --- |
| Mental Demand | How much mental/perceptual activity was required |
| Physical Demand | How much physical activity was required |
| Temporal Demand | How much time pressure was felt |
| Performance | Perceived success in accomplishing the task goals |
| Effort | How hard the operator had to work to achieve their level of performance |
| Frustration | How irritated, stressed, or annoyed the operator felt |

The full protocol includes a pairwise-comparison weighting procedure (15 pairwise judgments of which subscale mattered more for that task) to compute a weighted composite score; the "Raw TLX" (unweighted average) is a commonly used simplified variant that omits the weighting step to reduce administration time.

**Subjective Workload Assessment Technique (SWAT)**

Uses three dimensions — time load, mental effort load, and psychological stress load — each rated on a 3-point scale, combined via a conjoint scaling procedure developed from operator judgments prior to the study.

**Modified Cooper-Harper Scale**

Originally developed for aircraft handling-qualities assessment, adapted as a decision-tree rating scale in which the operator answers a sequence of yes/no questions about task difficulty, error tolerance, and mental workload, terminating in a single 1–10 rating. Particularly suited to flight-deck and vehicle-control research where handling-qualities heritage aligns well with the decision structure.

**Instantaneous Self-Assessment (ISA)**

A single-item, low-intrusiveness scale (typically 1–5) administered at frequent intervals during task performance (e.g., every 2 minutes via a prompt), trading diagnostic depth for the ability to capture workload fluctuation over time.

#### Comparison of Subjective Workload Scales

| Instrument | Dimensions | Administration Time | Best Suited For |
| --- | --- | --- | --- |
| NASA-TLX (full) | 6, weighted | Moderate (pairwise weighting adds time) | General-purpose, cross-domain workload comparison |
| Raw TLX | 6, unweighted | Low | Repeated-measures designs where time is limited |
| SWAT | 3, conjoint-scaled | Moderate (requires pre-study scaling) | Studies emphasizing time pressure and stress load |
| Modified Cooper-Harper | 1 (via decision tree) | Low | Vehicle/aircraft control and handling-qualities research |
| ISA | 1 | Very low, repeatable | Continuous workload tracking during extended tasks |

#### Performance-Based (Objective) Workload Measures

**Primary Task Measures**: Degradation in performance on the task itself (e.g., increased error rate, slower response) as workload increases, though this approach fails to detect "reserve capacity" situations where performance remains stable despite rising effort.

**Secondary Task Technique**: Operators perform a primary task of interest alongside a secondary task (e.g., simple reaction time, mental arithmetic); the assumption is that spare attentional capacity not consumed by the primary task is allocated to the secondary task, so secondary-task performance degradation indicates primary-task workload increases. Careful secondary-task selection is required to avoid the secondary task itself altering primary-task performance (a validity concern known as *intrusiveness*).

**Embedded Secondary Task**: A secondary task built into the operational environment itself (e.g., radio call-response time in aviation) to minimize the intrusiveness limitation of an artificial add-on task.

#### Workload Assessment Method Selection

```mermaid
flowchart TD
    A[Workload assessment needed] --> B{Continuous tracking
    during task required?}
    B -->|Yes| C[ISA or physiological
    measures]
    B -->|No, single post-task
    rating sufficient| D{Diagnostic subscale
    breakdown needed?}
    D -->|Yes| E[NASA-TLX or SWAT]
    D -->|No, single overall score| F[Modified Cooper-Harper]
    A --> G{Objective/behavioral
    measure required?}
    G -->|Yes, minimal intrusiveness| H[Embedded secondary task
    or physiological measures]
    G -->|Yes, diagnostic primary-task
    sensitivity acceptable| I[Explicit secondary task
    technique]
```

**Example**

A study comparing manual versus automated target-tracking in a supervisory control task administers Raw TLX after each of six trials and embeds a peripheral-detection secondary task throughout. Results show lower NASA-TLX Mental Demand scores under automation but slower peripheral-detection response times — an apparent workload reduction on the subjective measure masking reduced attentional engagement detected only by the objective secondary-task measure.

---

### Part 2: Situation Awareness Assessment Instruments

#### Conceptual Foundation

Situation awareness, per Endsley's widely used three-level model, comprises: Level 1 (perception of elements in the environment), Level 2 (comprehension of their meaning), and Level 3 (projection of future status). Assessment instruments are generally designed around this structure, though they differ substantially in whether they measure SA online during task performance or retrospectively after the fact.

#### Situation Awareness Global Assessment Technique (SAGAT)

The most widely used objective, online SA measure. The simulation is frozen at randomly selected points, all displays are blanked, and the operator answers a structured set of queries spanning all three SA levels, with responses scored against the actual simulation state at the freeze point.

| SA Level | Example SAGAT Query |
| --- | --- |
| Level 1 (Perception) | "What is the current altitude of aircraft X?" |
| Level 2 (Comprehension) | "Is the current separation between aircraft X and Y within minimum standards?" |
| Level 3 (Projection) | "Will aircraft X and Y be in conflict within the next 2 minutes if no action is taken?" |

- **Strength**: Directly measures actual knowledge against ground truth rather than relying on self-perception; freeze-probe methodology has strong validity support in the literature for simulator-based research.
- **Limitation**: Requires a simulation capable of freezing and controlled query administration; intrusive by design (interrupts task flow), limiting use to simulation/laboratory contexts rather than live operational settings.

#### Situation Present Assessment Method (SPAM)

Queries are presented during (not by freezing) the ongoing simulation, typically via radio call or on-screen prompt, with response time and accuracy both recorded; task performance continues in the background, reducing the intrusiveness of the SAGAT freeze approach at some cost to experimental control over exactly what information was available at query time.

#### Situation Awareness Rating Technique (SART)

A post-trial subjective rating instrument in which operators rate ten dimensions (grouped into three constructs: Demand on Attentional Resources, Supply of Attentional Resources, Understanding) on 7-point scales, combined into a composite SA score.

| Construct | Dimensions |
| --- | --- |
| Demand on Attentional Resources | Instability of situation, Complexity of situation, Variability of situation |
| Supply of Attentional Resources | Arousal, Spare mental capacity, Concentration, Division of attention |
| Understanding | Information quantity, Information quality, Familiarity with situation |

- **Strength**: Low intrusiveness (administered post-trial); simple and quick to administer.
- **Limitation**: Subjective self-assessment of SA correlates only moderately with objective SA measures like SAGAT in the literature, since operators who are unaware of missing information cannot accurately report that gap — a form of the "unknown unknowns" problem inherent to any self-report SA measure.

#### Situation Awareness for SHAPE / Other Domain-Adapted Scales

Several domain-specific rating scales (e.g., SA-SWORD for comparative SA ratings between two systems, and various air-traffic-control-specific adaptations) apply similar rating logic to specialized operational contexts, generally trading the generality of SART for greater sensitivity to domain-specific SA content.

#### SA Measurement Method Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="Arial, sans-serif">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">SA Instrument Trade-offs: Objectivity vs. Intrusiveness (svg_diagram)</text>
<line x1="80" y1="250" x2="640" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="1.5" />
<text x="360" y="280" text-anchor="middle" font-size="11">Intrusiveness (low to high)</text>
<text x="35" y="150" text-anchor="middle" font-size="11" transform="rotate(-90 35,150)">Objectivity (subjective to objective)</text>
<circle cx="150" cy="220" r="8" fill="#c0392b" />
<text x="150" y="240" text-anchor="middle" font-size="10">SART</text>
<text x="150" y="205" text-anchor="middle" font-size="9">(post-trial, subjective)</text>
<circle cx="380" cy="130" r="8" fill="#b7950b" />
<text x="380" y="150" text-anchor="middle" font-size="10">SPAM</text>
<text x="380" y="115" text-anchor="middle" font-size="9">(online, moderate intrusiveness)</text>
<circle cx="560" cy="70" r="8" fill="#1e8449" />
<text x="560" y="55" text-anchor="middle" font-size="10">SAGAT</text>
<text x="560" y="90" text-anchor="middle" font-size="9">(freeze-probe, objective)</text>
</svg>

---

### Administration Procedure (General)

1. **Select instruments matched to the research question** — subjective vs. objective, workload vs. SA, and the acceptable level of task intrusiveness.
2. **Determine timing** — during task (online probes), immediately post-task (subjective ratings), or both.
3. **Train participants on the rating scale** before data collection, including anchor examples, to reduce measurement error from scale misunderstanding.
4. **Pilot-test query difficulty and freeze-point selection** (for SAGAT) to ensure queries are answerable in principle and freeze points sample representative task phases.
5. **Standardize administration** — identical instructions, query wording, and timing across participants and conditions.
6. **Score against objective ground truth** (SAGAT, SPAM) or aggregate subjective ratings (NASA-TLX, SART) following the instrument's published scoring procedure.
7. **Triangulate** workload and SA scores with performance data and, where available, physiological measures.

---

### Instrument Selection for Automation Research

Automation research raises a specific methodological complication: automation frequently reduces measured subjective workload while simultaneously degrading situation awareness, because reduced active task engagement lowers reported mental demand even as the operator's ongoing knowledge of system state deteriorates — a dissociation that argues strongly for administering both workload and SA instruments together rather than relying on subjective workload alone as a proxy for overall automation benefit. SAGAT-style freeze-probe SA measurement is particularly valuable in simulator-based automation studies because it can directly quantify the "out-of-the-loop" performance decrement associated with high-reliability automation, in contrast to SART, whose reliance on self-assessed understanding is less able to detect SA gaps the operator does not realize they have.

---

**Related Topics**

- Physiological and Psychophysiological Measurement
- Experimental Design in Human Factors Research
- Vigilance and Sustained Attention in Automated Monitoring
- Out-of-the-Loop Performance Problem in Supervisory Control
- Adaptive Automation and Dynamic Function Allocation
- Trust Calibration and Complacency in Human-Automation Interaction