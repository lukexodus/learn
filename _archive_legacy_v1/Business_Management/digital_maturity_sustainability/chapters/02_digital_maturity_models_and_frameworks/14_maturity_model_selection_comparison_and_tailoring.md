## Maturity Model Selection, Comparison and Tailoring


### Overview

A **maturity model** describes a sequence of levels that an organisation passes through as a capability develops. It pairs the levels with criteria, an assessment instrument, and usually guidance on how to improve. Hundreds of such models exist for digital transformation, IT management, health IT, manufacturing, and public administration. They differ in scope, rigour, and assumptions, so choosing the wrong one, or applying a good one without adjustment, produces scores that are precise-looking but meaningless.

This topic covers three connected decisions:

1. **Selection:** which existing model, if any, fits the purpose and context.
2. **Comparison:** how to evaluate candidates and relate results from different models to one another.
3. **Tailoring:** how to adapt a chosen model to a sector, region, or organisation without destroying its validity or comparability.

**Key Points**

- Start from the **purpose** (describe, prescribe, or benchmark), not from the most popular model.
- Levels from different models are **ordinal and non-equivalent**. "Level 3" in one model does not equal "Level 3" in another.
- A weighted decision matrix makes selection transparent, but its result must be tested with **sensitivity analysis**.
- Tailoring sits on a spectrum from configuration to building a new model. Each step gains local fit and loses comparability with published benchmarks.
- Any tailored model needs **versioning, pilot testing, and basic reliability checks**.
- Sustainability is rarely covered in depth by generic models, so it is a common extension point.

### Anatomy of a Maturity Model

| Component | Description | Questions to ask |
| --- | --- | --- |
| Levels or stages | Ordered steps from initial to optimised | Are levels defined by observable criteria or by vague labels? |
| Dimensions | Areas assessed, such as strategy, data, people, technology | Do they cover what matters for this organisation? |
| Assessment instrument | Questionnaire, checklist, audit, or interview protocol | Who completes it, how long does it take, is evidence required? |
| Scoring rules | How item answers become dimension and overall results | Are weights, thresholds, and gating rules published? |
| Improvement guidance | Recommendations attached to gaps | Is guidance specific and actionable, or generic? |
| Benchmark data | Comparative dataset from other assessed organisations | Who is in the sample and how current is it? |

#### Taxonomy

**By purpose.** A widely used classification in maturity model research distinguishes three purposes:

- **Descriptive:** shows the current state (an as-is diagnosis).
- **Prescriptive:** also indicates how to improve and which path to follow.
- **Comparative:** enables benchmarking across organisations, regions, or sectors.

**By structure.**

- **Staged (cumulative) models** require all criteria of lower levels before crediting a higher level. They suit sequences where later capabilities depend on earlier ones. An example is a hospital information system model in which closed-loop medication administration presupposes electronic order entry.
- **Continuous (profile) models** score each dimension independently, producing a profile instead of a single level. They suit cases where dimensions develop at different speeds, as with composite digital indices.
- **Hybrid models** give an overall band but retain dimension profiles, as some SME digital assessments do.

**By scope and ownership.** Generic models (applicable to any organisation), domain-specific models (healthcare, manufacturing, government), open or public models, and proprietary or licensed models.

### Reference Models Used in the Comparison Examples

Each model below is summarised briefly so that comparisons stand alone.

| Model | Brief refresher | Structure |
| --- | --- | --- |
| CMMI (Capability Maturity Model Integration) | Process improvement model originating from Carnegie Mellon's Software Engineering Institute, now maintained under ISACA | Staged maturity levels 1 to 5, with process-area based appraisal. [Unverified: level names differ between versions.] |
| HIMSS EMRAM | Electronic Medical Record Adoption Model for hospitals | Cumulative stages 0 to 7 |
| EU Digital Decade and DESI | Policy monitoring of Member State digital performance; DESI ranked countries by composite score, and the Digital Decade sets 2030 targets with trajectories | Composite index (DESI) and target-based KPIs |
| EU Digital Maturity Assessment (SME) | Questionnaire used to assess SMEs supported by European Digital Innovation Hubs | Six dimensions with four maturity bands |
| SIRI (Smart Industry Readiness Index) | Industry 4.0 readiness framework for manufacturers | Building blocks, pillars, dimensions, bands 0 to 5. [Unverified: exact structure is version-specific.] |

### Selection

#### Selection Criteria

| Criterion | What to evaluate |
| --- | --- |
| Fit to purpose | Does the model support the intended use (diagnosis, roadmap, funding decision, benchmarking)? |
| Scope and unit of analysis | Organisation, facility, department, or region? Matching the model's unit to yours matters. |
| Dimension coverage | Does it cover your strategic concerns, including data, skills, security, and sustainability? |
| Evidence and validity | Is there documented development, empirical testing, or expert validation? |
| Transparency | Are scoring rules, weights, and thresholds published? |
| Usability | Completion time, language, required expertise, and whether self-assessment is permitted |
| Benchmark availability | Does a comparison dataset exist, and is it relevant to your sector and size? |
| Cost and licensing | Fees, assessor requirements, and restrictions on adaptation |
| Currency and maintenance | Who maintains it, and how often are criteria revised? |
| Data protection | How assessment data is collected, stored, and shared |
| Adaptability | Permission and technical ability to add, remove, or reword items |

#### Selection Process

```mermaid
flowchart TD
    A["Define purpose, unit of analysis and audience"] --> B["Long-list candidate models"]
    B --> C["Screen with must-have criteria"]
    C --> D{"Any candidates pass?"}
    D -- "No" --> E["Consider tailoring or building a new model"]
    D -- "Yes" --> F["Score shortlist in weighted decision matrix"]
    F --> G["Sensitivity analysis on weights"]
    G --> H{"Ranking stable?"}
    H -- "No" --> I["Pilot top candidates on a small sample"]
    H -- "Yes" --> J["Select model"]
    I --> J
    J --> K["Decide tailoring needs"]
    E --> K
    K --> L["Run assessment and review"]
```

**Must-have screens** eliminate unsuitable candidates early, for example "supports organisations of our size" or "available in our working language". **Weighted criteria** then separate the survivors.

#### Red Flags

- No published scoring rules or level definitions.
- Levels described by adjectives only ("advanced", "leading") with no observable criteria.
- A single overall score with no dimension breakdown.
- Claims of universal applicability without evidence from your sector.
- A model that equates more technology with higher maturity and ignores governance, skills, and value.
- No guidance on what to do after the assessment.

### Comparison

#### Structural Comparison

| Aspect | CMMI | HIMSS EMRAM | DESI / Digital Decade | EU DMA (SME) | SIRI |
| --- | --- | --- | --- | --- | --- |
| Unit assessed | Organisation or process area | Hospital | Country | Enterprise or public body | Factory or enterprise |
| Structure | Staged levels | Cumulative stages | Index, then targets | Dimensions and bands | Bands per dimension |
| Number of levels | 5 | 8 (0 to 7) | Continuous score or target progress | 4 bands | 6 (0 to 5) |
| Gating rule | Yes | Yes | No | Score-based | Dimension-based |
| Typical purpose | Process improvement and appraisal | Benchmarking and roadmapping | Policy monitoring | Advisory and programme monitoring | Transformation planning |
| Sustainability coverage | Indirect | Limited | Partial | Explicit green dimension | Indirect |

#### Level Non-Equivalence

Levels are ordinal and defined differently in each model. A crude ordinal crosswalk places a level on a common 0 to 100 position:

$$N = 100 \times \frac{L - L_{min}}{L_{max} - L_{min}}$$

This supports rough communication ("roughly mid-way") but is not a statistical equivalence. Two models with the same $N$ can describe entirely different capabilities, and the gaps between levels are not equal. Use crosswalks only for orientation, and never average scores from different models.

#### Weighted Decision Matrix

Each candidate $m$ is scored against each criterion $c$ (for example on a 1 to 5 scale) and weighted:

$$U_m = \sum_{c} w_c \, s_{m,c}, \qquad \sum_{c} w_c = 1$$

To test robustness, drop one criterion $k$ and renormalise the remaining weights:

$$U_m^{(-k)} = \frac{U_m - w_k \, s_{m,k}}{1 - w_k}$$

If the winner changes when any single criterion is removed, the ranking depends on a judgement call. That is a signal to discuss the weights with stakeholders or to pilot the candidates.

#### Worked Example

The following Python example scores three illustrative candidates, runs the drop-one sensitivity test, and computes ordinal crosswalk positions. Scores and weights are hypothetical.

```python
CRITERIA = {
    "fit_to_purpose": 0.30,
    "evidence_validity": 0.20,
    "usability": 0.15,
    "benchmark_availability": 0.15,
    "sustainability_coverage": 0.10,
    "cost_licensing": 0.10,
}

CANDIDATES = {
    "Model A": [5, 3, 4, 2, 4, 5],
    "Model B": [4, 5, 3, 5, 2, 2],
    "Model C": [3, 4, 5, 3, 3, 4],
}

def weighted(scores, weights):
    return sum(w * s for w, s in zip(weights, scores))

def rank(weights):
    totals = {m: weighted(s, weights) for m, s in CANDIDATES.items()}
    return sorted(totals.items(), key=lambda kv: kv[1], reverse=True)

base_w = list(CRITERIA.values())
print("Baseline ranking")
for m, t in rank(base_w):
    print(f"  {m}: {t:.2f}")

print("\nDrop-one sensitivity (weights renormalised)")
names = list(CRITERIA)
for k, name in enumerate(names):
    w = [0.0 if i == k else base_w[i] for i in range(len(base_w))]
    z = sum(w)
    w = [x / z for x in w]
    top, top_score = rank(w)[0]
    print(f"  without {name:<24} winner: {top} ({top_score:.2f})")

def to_common_scale(level, lo, hi):
    return 100 * (level - lo) / (hi - lo)

print("\nOrdinal crosswalk to a 0-100 position (indicative only)")
for label, lvl, lo, hi in [
    ("Staged model, level 3 of 1-5", 3, 1, 5),
    ("Stage 5 of 0-7", 5, 0, 7),
    ("Band 3 of 0-5", 3, 0, 5),
    ("Band 3 of 1-4", 3, 1, 4),
]:
    print(f"  {label:<30} -> {to_common_scale(lvl, lo, hi):5.1f}")
```

**Output**



```
Baseline ranking
  Model A: 3.90
  Model B: 3.80
  Model C: 3.60

Drop-one sensitivity (weights renormalised)
  without fit_to_purpose           winner: Model C (3.86)
  without evidence_validity        winner: Model A (4.12)
  without usability                winner: Model B (3.94)
  without benchmark_availability   winner: Model A (4.24)
  without sustainability_coverage  winner: Model B (4.00)
  without cost_licensing           winner: Model B (4.00)

Ordinal crosswalk to a 0-100 position (indicative only)
  Staged model, level 3 of 1-5   ->  50.0
  Stage 5 of 0-7                 ->  71.4
  Band 3 of 0-5                  ->  60.0
  Band 3 of 1-4                  ->  66.7
```

**Explanation**

- Model A leads the baseline by only 0.10 points over Model B, a thin margin.
- Removing a single criterion changes the winner in four of six cases (to Model C when fit to purpose is removed, to Model B for usability, sustainability coverage, or cost). The ranking is therefore sensitive to weights, and a pilot assessment or a stakeholder discussion on priorities is warranted before committing.
- The crosswalk shows why "Level 3" cannot be compared directly: equivalent-looking levels land at 50.0, 60.0, or 66.7 depending on the scale.

### Tailoring

#### The Tailoring Spectrum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" font-family="sans-serif" font-size="12">
<title>Maturity Model Tailoring Spectrum (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Maturity Model Tailoring Spectrum (svg_diagram)</text>
<rect x="20" y="45" width="170" height="85" rx="8" fill="#e6f6ee" stroke="#2f855a" />
<text x="105" y="70" text-anchor="middle" font-weight="bold">1. Adopt as-is</text>
<text x="105" y="92" text-anchor="middle">Use published items</text>
<text x="105" y="108" text-anchor="middle">and scoring unchanged</text>
<rect x="200" y="45" width="170" height="85" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="285" y="70" text-anchor="middle" font-weight="bold">2. Configure</text>
<text x="285" y="92" text-anchor="middle">Translate, reword examples,</text>
<text x="285" y="108" text-anchor="middle">select modules</text>
<rect x="380" y="45" width="170" height="85" rx="8" fill="#fdf3e1" stroke="#c05621" />
<text x="465" y="70" text-anchor="middle" font-weight="bold">3. Extend or adapt</text>
<text x="465" y="92" text-anchor="middle">Add dimensions, re-weight,</text>
<text x="465" y="108" text-anchor="middle">recalibrate thresholds</text>
<rect x="560" y="45" width="180" height="85" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="650" y="70" text-anchor="middle" font-weight="bold">4. Build new</text>
<text x="650" y="92" text-anchor="middle">Design own model,</text>
<text x="650" y="108" text-anchor="middle">validate from scratch</text>
<line x1="30" y1="165" x2="730" y2="165" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<text x="30" y="157" fill="#2f855a">Comparability with published benchmarks: high</text>
<text x="730" y="157" text-anchor="end" fill="#c05621">low</text>
<line x1="730" y1="205" x2="30" y2="205" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<text x="730" y="197" text-anchor="end" fill="#2f855a">Fit to local context: high</text>
<text x="30" y="197" fill="#c05621">low</text>
<text x="380" y="232" text-anchor="middle" fill="#4a5568">Validation effort grows from left to right</text>
</svg>

#### Tailoring Levers

| Lever | Example | Effect on validity and comparability |
| --- | --- | --- |
| Language and terminology | Translate and localise examples; replace vendor names with locally used tools | Low risk if back-translation and pilot testing are done |
| Module selection | Use only the dimensions relevant to a department | Overall score no longer comparable with full-model results |
| Re-weighting | Increase the weight of data governance for a data-intensive organisation | Breaks benchmark comparability; document the rationale |
| Threshold recalibration | Change band cut-offs to reflect a local distribution | Changes the meaning of each band |
| Adding dimensions | Add sustainability, cybersecurity, or regulatory compliance | Needs new items, pilot testing, and scoring rules |
| Adding gating rules | Require minimum security capability before a higher band | Prevents compensation of weak areas by strong ones |
| Sector overlays | Healthcare, public administration, or manufacturing modules | Improves relevance; needs domain expert review |
| Changing the instrument | Convert a long audit into a short self-assessment | Reduces depth; consider adding evidence prompts |

#### Rules for Safe Tailoring

1. **Document every change** in a change log: what changed, why, and who approved it.
2. **Keep the core intact** where benchmark comparison matters, and report tailored extensions separately.
3. **Version the model.** Every scored result should state the model version, so that later comparisons are valid.
4. **Retain dimension-level reporting.** Changing weights or bands should never remove the ability to see the profile.
5. **Check licensing.** Some models restrict modification, redistribution, or use of the name after adaptation.
6. **Review with domain experts** and representative respondents before rollout.
7. **Do not compensate for missing evidence** with generous defaults. Treat unanswered items explicitly.

#### Tailoring Governance

```mermaid
flowchart LR
    A["Identify gap in base model"] --> B["Draft change: items, weights, thresholds"]
    B --> C["Expert review (for example Delphi rounds)"]
    C --> D["Pilot with small sample"]
    D --> E["Analyse: reliability, item behaviour, feedback"]
    E --> F{"Acceptable?"}
    F -- "No" --> B
    F -- "Yes" --> G["Publish new version with change log"]
    G --> H["Deploy and monitor"]
    H --> I["Periodic review"]
    I --> A
```

### Validating a Tailored Model

Even a modest adaptation should be tested. Common checks:

- **Content validity:** experts confirm that items cover the intended construct and that nothing important is missing. A structured expert consensus approach such as the Delphi method is often used.
- **Face validity and comprehension:** respondents interpret questions as intended, tested through cognitive walkthroughs or think-aloud sessions.
- **Internal consistency:** for a set of $k$ items measuring one dimension, Cronbach's alpha is

$$\alpha = \frac{k}{k-1}\left(1 - \frac{\sum_{i=1}^{k} \sigma_i^2}{\sigma_T^2}\right)$$

where $\sigma_i^2$ is the variance of item $i$ and $\sigma_T^2$ is the variance of the total score. Values around 0.7 or higher are commonly treated as acceptable, although the appropriate threshold depends on context and on the number of items. [Inference: threshold conventions are rules of thumb, not universal standards.]

- **Inter-rater agreement:** when assessors rate evidence (as opposed to self-reporting), Cohen's kappa measures agreement beyond chance:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is observed agreement and $p_e$ is expected chance agreement.

- **Discrimination:** check that scores actually spread across respondents and that items are not all answered at the extremes.
- **Sensitivity to weights and thresholds:** repeat the drop-one or perturbation analysis on the scoring model so that a small parameter change does not flip many organisations between bands.

### Sustainability in Model Selection and Tailoring

Sustainability affects the choice and adaptation of a model in three ways.

1. **Coverage:** many generic models give little attention to environmental impact. A model with an explicit green or sustainability dimension scores higher on this criterion, but a tailored extension is often needed. Typical additions include energy use of digital services, hardware lifecycle and e-waste practices, and use of digital tools to reduce resource consumption.
2. **Model sustainability:** a model that is unmaintained, poorly documented, or dependent on one vendor is hard to sustain over multi-year use. Prefer models with a clear owner, published versions, and a stable community.
3. **Organisational sustainability of the assessment practice:** repeated assessment needs a stable version, assigned ownership, and modest effort per cycle, otherwise the process lapses after the first round. Repeat assessments are also what reveal whether improvements persist.

### Practical Selection and Tailoring Checklist

1. State the **purpose**: describe, prescribe, or benchmark.
2. Fix the **unit of analysis** and the audience for the results.
3. Long-list models and apply must-have screens.
4. Score the shortlist in a **weighted decision matrix** agreed with stakeholders.
5. Run **sensitivity analysis**; if the winner is unstable, pilot the top candidates.
6. Decide the **tailoring level** (adopt, configure, extend, build) and record the reasons.
7. **Pilot** the tailored instrument and check comprehension and reliability.
8. **Version and publish** the model with a change log and scoring rules.
9. Plan **re-assessment cycles** and a periodic review of the model itself.
10. Report dimension profiles and gaps, and link each gap to an action.

### Common Pitfalls

- **Model popularity as a selection criterion.** A well-known model may still be a poor fit for your unit of analysis or sector.
- **Treating levels as a ladder to climb.** Higher is not always better or affordable, and some organisations have good reasons to stay at a lower level in some dimensions. [Inference]
- **Mixing versions or models** in a time series, which produces artificial trends.
- **Over-tailoring.** Extensive changes without validation create a new, untested model carrying an established model's name.
- **Weight inflation for favourite topics.** Tailoring weights to produce a desired ranking undermines credibility.
- **Ignoring respondent burden.** Adding items raises completion time and often reduces response quality.
- **Score as goal.** When incentives attach to the score, answers drift toward what scores well. Combine scores with evidence and outcome indicators.
- **Maturity without outcomes.** Models measure adoption and practice, not the value created. Pair them with outcome measures.

**Conclusion**

Selecting a maturity model is a structured decision, not a search for the most popular framework. The process begins with purpose and unit of analysis, continues with transparent weighted comparison and sensitivity testing, and ends with deliberate tailoring on a spectrum from configuration to building a new model. Each step toward local fit reduces comparability, so every adaptation should be documented, versioned, and tested for validity and reliability. Adding dimensions that generic models neglect, such as sustainability, is one of the most valuable forms of tailoring, provided it is done with expert review and a pilot.

**Related Topics**

- Maturity model design methodology (scoping, design, population, testing, deployment, maintenance)
- Staged versus continuous representations and gating rules
- Composite index construction: normalisation, weighting, and aggregation choices
- Multi-criteria decision analysis methods (AHP, TOPSIS, weighted sum)
- Delphi method and expert panel design
- Reliability and validity testing for assessment instruments
- Benchmarking design and peer group selection
- Criticisms of maturity models and alternatives (capability profiles, roadmapping, outcome-based KPIs)
- Sustainability and green IT indicators for digital maturity assessments
- Licensing, intellectual property, and open publication of adapted models