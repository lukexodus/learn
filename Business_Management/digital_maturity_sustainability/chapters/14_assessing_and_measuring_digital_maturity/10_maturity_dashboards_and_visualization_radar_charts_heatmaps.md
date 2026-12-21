## Maturity Dashboards and Visualization (Radar Charts, Heatmaps)


### Overview

A **maturity model** is a structured framework that defines assessment dimensions (for example Strategy, Culture, Technology, Data, Operations, Sustainability), the capabilities within each dimension, and an ordered set of maturity levels (for example 1 Initial to 5 Optimizing). A **maturity dashboard** turns the scores produced by such an assessment into visual displays that support decisions about priorities, investment, and progress tracking.

Two chart types dominate maturity reporting:

- **Radar charts** (also called spider or web charts) show one entity's profile across several dimensions at once, usually against a target.
- **Heatmaps** show a matrix of scores (for example capability by business unit, or dimension by time period) using color intensity to expose clusters, gaps, and outliers.

Both are widely used and widely misused. Effective maturity visualization depends on a sound data model, an appropriate chart choice, accessible color design, and clear interaction patterns, as much as on the chart itself.

**Key Points**

- A dashboard is a decision tool. Every element should answer a question such as "Where are we weakest?", "Where do units differ?", or "Are we improving?"
- Radar charts suit a single high-level profile with a small number of dimensions. Heatmaps suit comparison across many items.
- Maturity levels are *ordinal*. Visual design must not imply more numerical precision than the assessment supports.
- Accessibility (color-blind-safe palettes, text alternatives, non-color encodings) is part of correctness, not a polish step.

### Audiences and Questions

| Audience | Typical Question | Best-Fit View |
| --- | --- | --- |
| Executives | What is our overall position and where is the biggest gap? | Index KPI card, radar versus target |
| Portfolio or transformation office | Which units or domains lag? | Unit-by-dimension heatmap |
| Capability owners | Which specific capabilities need work, and what evidence supports the score? | Drill-down table with evidence links |
| Assessors and governance | Are scores consistent and current? | Coverage, confidence, and rater-variance views |
| Delivery teams | What should we do next? | Gap list tied to roadmap actions |

### Data Foundation

Visual quality is bounded by data quality. Define the data model before choosing charts.

#### Minimum Data Model

| Field | Purpose |
| --- | --- |
| assessment_id, assessed_on | Identifies the assessment event and supports trend analysis |
| unit_id | Organizational scope (team, department, region) |
| dimension, capability | Hierarchy for roll-up and drill-down |
| level (ordinal, e.g. 1–5) | The measured maturity score |
| target_level | The desired level for that capability or dimension |
| weight | Relative importance for aggregation |
| confidence, rater_count | Reliability indicators |
| evidence_url | Traceability that supports audit and trust |
| model_version | Prevents mixing scores from different rubrics |

```sql
CREATE TABLE maturity_score (
  assessment_id  INTEGER,
  unit_id        INTEGER,
  dimension      VARCHAR(50),
  capability     VARCHAR(100),
  level          SMALLINT CHECK (level BETWEEN 1 AND 5),
  target_level   SMALLINT,
  weight         NUMERIC(4,2) DEFAULT 1.0,
  confidence     VARCHAR(10),
  evidence_url   VARCHAR(500),
  assessed_on    DATE,
  model_version  VARCHAR(10)
);

-- Dimension roll-up with gap to target (syntax varies by SQL dialect)
SELECT
  dimension,
  SUM(weight * level)        / SUM(weight) AS weighted_level,
  SUM(weight * target_level) / SUM(weight) AS weighted_target,
  AVG(CASE WHEN target_level > level
           THEN target_level - level ELSE 0 END) AS mean_shortfall
FROM maturity_score
WHERE assessment_id = 42 AND model_version = '2.1'
GROUP BY dimension;
```

#### Aggregation Formulas

A weighted dimension score combines capability scores $s_i$ with weights $w_i$:

$$S_d = \frac{\sum_{i} w_i s_i}{\sum_{i} w_i}$$

A conservative "weakest link" alternative is $S_d = \min_i s_i$, appropriate when a single low capability constrains the whole dimension (for example, a security or data-protection control).

The gap to target for dimension $d$ is

$$G_d = \max(T_d - S_d, 0)$$

and a composite index across $D$ dimensions with weights $v_d$ is

$$M = \frac{\sum_{d=1}^{D} v_d S_d}{\sum_{d=1}^{D} v_d}$$

To place scores from different scales on a common 0–1 range, use min-max normalization:

$$s' = \frac{s - s_{min}}{s_{max} - s_{min}}$$

**Ordinal-data caution**: averaging ordinal levels (for example "2.5") is common but statistically debatable, because the distance between level 2 and 3 need not equal the distance between level 4 and 5. Mitigations: show medians or distributions alongside means, display the minimum, and label averages as indices rather than measurements.

### Choosing the Right Visualization

| Goal | Recommended Chart | Why |
| --- | --- | --- |
| Single profile across 4–8 dimensions versus a target | Radar chart | Shows shape and relative strengths at a glance |
| Compare many units or capabilities across dimensions | Heatmap | Scales to dozens of rows and columns |
| Precise ranking of dimensions | Sorted horizontal bar chart | Position along a common scale is read most accurately |
| Current versus target per item | Dumbbell or bullet chart | Makes gap length explicit |
| Change between two assessments | Slope chart or small multiples | Clear before/after reading |
| Progress over many periods | Line chart, sparkline, or time heatmap | Trend and seasonality |
| Distribution across raters | Box plot or dot strip | Reveals disagreement hidden by averages |

### Radar Charts

#### Anatomy

A radar chart places $n$ axes radiating from a center at equal angles. Each axis carries the same scale, concentric rings mark scale values, and a polygon connects the score on each axis.

With axis index $k = 0, 1, \dots, n-1$ starting at the top and moving clockwise, the angle is

$$\theta_k = \frac{\pi}{2} - \frac{2\pi k}{n}$$

and a score $s_k$ on a scale with maximum $s_{max}$ and plot radius $R$ maps to Cartesian coordinates

$$x_k = c_x + R\,\frac{s_k}{s_{max}}\cos\theta_k, \qquad y_k = c_y - R\,\frac{s_k}{s_{max}}\sin\theta_k$$

(the minus sign accounts for the screen y-axis pointing downward).

The enclosed polygon area is

$$A = \frac{1}{2}\sin\!\left(\frac{2\pi}{n}\right)\sum_{k=0}^{n-1} s_k\, s_{k+1}, \qquad s_n \equiv s_0$$

This formula shows an important property: **area depends on which axes are adjacent**. Reordering the same scores changes the area, so the shape and area can mislead if axis order is arbitrary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" role="img" aria-labelledby="radar-t radar-d">
<title id="radar-t">Digital Maturity Radar Chart (svg_diagram)</title>
<desc id="radar-d">Six-axis radar chart with current maturity scores of 3, 2, 4, 3, 3, 2 against a uniform target of 4 on a 1 to 5 scale.</desc>
<rect width="760" height="480" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Digital Maturity Radar Chart (svg_diagram)</text>
<polygon points="380,220 406,235 406,265 380,280 354,265 354,235" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380,190 432,220 432,280 380,310 328,280 328,220" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380,160 457.9,205 457.9,295 380,340 302.1,295 302.1,205" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380,130 483.9,190 483.9,310 380,370 276.1,310 276.1,190" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380,100 509.9,175 509.9,325 380,400 250.1,325 250.1,175" fill="none" stroke="#94a3b8" stroke-width="1.5" />
<line x1="380" y1="250" x2="380" y2="100" stroke="#cbd5e1" />
<line x1="380" y1="250" x2="509.9" y2="175" stroke="#cbd5e1" />
<line x1="380" y1="250" x2="509.9" y2="325" stroke="#cbd5e1" />
<line x1="380" y1="250" x2="380" y2="400" stroke="#cbd5e1" />
<line x1="380" y1="250" x2="250.1" y2="325" stroke="#cbd5e1" />
<line x1="380" y1="250" x2="250.1" y2="175" stroke="#cbd5e1" />

<text x="390" y="224" font-family="Arial, sans-serif" font-size="10" fill="`#64748b`">1</text>

<text x="390" y="194" font-family="Arial, sans-serif" font-size="10" fill="`#64748b`">2</text>

<text x="390" y="154" font-family="Arial, sans-serif" font-size="10" fill="`#64748b`">3</text>

<text x="390" y="124" font-family="Arial, sans-serif" font-size="10" fill="`#64748b`">4</text>

<text x="390" y="104" font-family="Arial, sans-serif" font-size="10" fill="`#64748b`">5</text>

<polygon points="380,130 483.9,190 483.9,310 380,370 276.1,310 276.1,190" fill="none" stroke="#d95f02" stroke-width="2.5" stroke-dasharray="8,5" />
<polygon points="380,160 432,220 483.9,310 380,340 302.1,295 328,220" fill="#2171b5" fill-opacity="0.2" stroke="#2171b5" stroke-width="3" />
<circle cx="380" cy="160" r="4.5" fill="#2171b5" />
<circle cx="432" cy="220" r="4.5" fill="#2171b5" />
<circle cx="483.9" cy="310" r="4.5" fill="#2171b5" />
<circle cx="380" cy="340" r="4.5" fill="#2171b5" />
<circle cx="302.1" cy="295" r="4.5" fill="#2171b5" />
<circle cx="328" cy="220" r="4.5" fill="#2171b5" />

<text x="380" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Strategy (3)</text>

<text x="536" y="164" text-anchor="start" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Culture (2)</text>

<text x="536" y="342" text-anchor="start" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Technology (4)</text>

<text x="380" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Data (3)</text>

<text x="224" y="342" text-anchor="end" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Operations (3)</text>

<text x="224" y="164" text-anchor="end" font-family="Arial, sans-serif" font-size="14" fill="`#111827`">Sustainability (2)</text>

<line x1="250" y1="462" x2="285" y2="462" stroke="#2171b5" stroke-width="3" />
<text x="292" y="466" font-family="Arial, sans-serif" font-size="13" fill="#111827">Current</text>
<line x1="390" y1="462" x2="425" y2="462" stroke="#d95f02" stroke-width="2.5" stroke-dasharray="8,5" />
<text x="432" y="466" font-family="Arial, sans-serif" font-size="13" fill="#111827">Target (level 4)</text>
</svg>

#### Radar Design Rules

1. **Limit axes to roughly 4–8.** Fewer than 4 degenerates into a triangle or line. Many more produces clutter and unreadable labels.
2. **Use one common scale** starting at the same baseline (typically 0 or 1) on every axis.
3. **Order axes meaningfully**, for example grouped by theme or fixed by the maturity model. Keep the order identical across reports so shapes remain comparable.
4. **Show at most 2–3 series** (current, target, optionally prior period). More overlapping polygons are unreadable.
5. **Label values directly** on axes or points, so readers need not estimate positions.
6. **Draw the target as a line, not a filled area**, to keep the current polygon distinguishable.
7. **Use light fills with opaque outlines** so overlapping series remain visible.
8. **Provide a table or bar-chart alternative** for precise reading and accessibility.

#### Radar Limitations

- Area and shape are perceived less accurately than positions along a common scale.
- Polygon area depends on axis order (see the area formula).
- Axis labels may collide on small screens.
- Radar charts hide uncertainty. Pair them with confidence indicators or a min–max band.

### Heatmaps

#### Anatomy

A heatmap is a matrix in which rows and columns are categorical (or binned) variables and each cell's color encodes a value. In maturity reporting the typical matrices are:

- **Capability × business unit**: where does maturity differ across the organization?
- **Dimension × time period**: how does each dimension evolve across assessments?
- **Capability × gap-to-target**: which capabilities have the largest shortfall?
- **Dimension × lifecycle stage or domain**: where does maturity break down in a value chain?

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-labelledby="heat-t heat-d">
<title id="heat-t">Maturity Heatmap by Dimension and Unit (svg_diagram)</title>
<desc id="heat-d">Heatmap of maturity levels 1 to 5 for six dimensions across four business units, using a single-hue sequential palette with numeric labels in each cell.</desc>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Maturity Heatmap by Dimension and Unit (svg_diagram)</text>

<text x="255" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Unit A</text>

<text x="369" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Unit B</text>

<text x="483" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Unit C</text>

<text x="597" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Unit D</text>

<text x="190" y="109" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Strategy</text>

<text x="190" y="161" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Culture</text>

<text x="190" y="213" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Technology</text>

<text x="190" y="265" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Data</text>

<text x="190" y="317" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Operations</text>

<text x="190" y="369" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="`#111827`">Sustainability</text>

<rect x="200" y="80" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="255" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="314" y="80" width="110" height="48" fill="`#2171b5`" stroke="`#cbd5e1`" /><text x="369" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#ffffff`">4</text>

<rect x="428" y="80" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="483" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="542" y="80" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="597" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="200" y="132" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="255" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="314" y="132" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="369" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="428" y="132" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="483" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="542" y="132" width="110" height="48" fill="`#eff3ff`" stroke="`#cbd5e1`" /><text x="597" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">1</text>

<rect x="200" y="184" width="110" height="48" fill="`#2171b5`" stroke="`#cbd5e1`" /><text x="255" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#ffffff`">4</text>

<rect x="314" y="184" width="110" height="48" fill="`#2171b5`" stroke="`#cbd5e1`" /><text x="369" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#ffffff`">4</text>

<rect x="428" y="184" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="483" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="542" y="184" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="597" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="200" y="236" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="255" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="314" y="236" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="369" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="428" y="236" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="483" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="542" y="236" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="597" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="200" y="288" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="255" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="314" y="288" width="110" height="48" fill="`#2171b5`" stroke="`#cbd5e1`" /><text x="369" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#ffffff`">4</text>

<rect x="428" y="288" width="110" height="48" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="483" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">3</text>

<rect x="542" y="288" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="597" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="200" y="340" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="255" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="314" y="340" width="110" height="48" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="369" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">2</text>

<rect x="428" y="340" width="110" height="48" fill="`#eff3ff`" stroke="`#cbd5e1`" /><text x="483" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">1</text>

<rect x="542" y="340" width="110" height="48" fill="`#eff3ff`" stroke="`#cbd5e1`" /><text x="597" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111827`">1</text>

<text x="200" y="404" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">Maturity level</text>

<rect x="200" y="410" width="56" height="22" fill="`#eff3ff`" stroke="`#cbd5e1`" /><text x="228" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">1 Initial</text>

<rect x="260" y="410" width="68" height="22" fill="`#bdd7e7`" stroke="`#cbd5e1`" /><text x="294" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">2 Developing</text>

<rect x="332" y="410" width="56" height="22" fill="`#6baed6`" stroke="`#cbd5e1`" /><text x="360" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">3 Defined</text>

<rect x="392" y="410" width="62" height="22" fill="`#2171b5`" stroke="`#cbd5e1`" /><text x="423" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">4 Managed</text>

<rect x="458" y="410" width="74" height="22" fill="`#08306b`" stroke="`#cbd5e1`" /><text x="495" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">5 Optimizing</text>

</svg>

#### Color Scale Selection

| Data Type | Palette Type | Examples | Notes |
| --- | --- | --- | --- |
| Ordinal maturity levels (low to high) | Sequential, single hue or perceptually uniform | ColorBrewer Blues, viridis | Lightness increases monotonically with level |
| Gap to target (zero or positive) | Sequential, warm | ColorBrewer YlOrRd | Zero gap should be the lightest, so attention goes to gaps |
| Above/below target (signed) | Diverging with neutral midpoint | ColorBrewer RdBu, PuOr | Midpoint is exactly "at target" |
| Categories (status) | Qualitative, few classes | Okabe-Ito palette | Avoid for ordered data |

Guidance:

- **Discretize ordinal data.** Five maturity levels should map to five distinct color steps, not a continuous gradient that implies fractional levels. Use a continuous scale only for averaged indices.
- **Avoid red–green pairs.** Red-green color-vision deficiency is common. Prefer blue–orange diverging scales or add a second channel (numbers, patterns).
- **Do not rely on color alone.** Print the value in each cell, or use hatching for low-confidence cells.
- **Check contrast.** WCAG 2.x specifies a 4.5:1 contrast ratio for normal text and 3:1 for meaningful graphical objects. Switch text to white on dark cells and dark on light cells.
- **Keep the scale consistent** across reports, filters, and time. A color must always mean the same level.
- **Avoid rainbow ("jet") palettes.** They introduce false boundaries and non-monotonic lightness.

#### Matrix Design Decisions

- **Row and column order**: keep a canonical order (the maturity model's dimension order) for stability across reports. Offer an optional "sort by mean" or hierarchical-clustering order to reveal patterns, and label which ordering is active.
- **Gap heatmap**: compute $G_{ij} = \max(T_{ij} - S_{ij}, 0)$ per cell, so the visual emphasizes where action is needed instead of absolute scores.
- **Marginals**: add row and column means (or a small bar chart on the margin) to connect the matrix to totals.
- **Missing data**: render unassessed cells as a distinct neutral pattern (for example light gray with diagonal hatching), never as zero.
- **Confidence**: reduce opacity or add a corner marker for cells with few raters or stale evidence.
- **Size**: beyond roughly 25 rows or 15 columns, add grouping, collapsible sections, or filters.

### Dashboard Architecture

```mermaid
flowchart LR
    A[Assessment Responses and Evidence] --> B[Validation and Scoring Engine]
    B --> C[Maturity Data Mart]
    D[Operational Telemetry<br/>delivery, energy, security] --> C
    E[Maturity Model Definition<br/>dimensions, levels, weights, targets] --> B
    C --> F[Semantic Layer<br/>score, gap, trend, confidence]
    F --> G[Executive Overview<br/>index and radar]
    F --> H[Portfolio View<br/>heatmap]
    F --> I[Drill-Down<br/>capability, evidence, actions]
    G --> J[Decisions and Roadmap]
    H --> J
    I --> J
    J -.->|reassessment| A
```

#### Information Hierarchy

Dashboards work best when they follow *overview first, then filter, then details on demand*:

```plaintext
+--------------------------------------------------------------------+
| HEADER: model version | assessment date | unit filter | period      |
+--------------------------------------------------------------------+
| KPI CARDS: Overall index | % at target | Critical gaps | Trend Δ     |
+-------------------------------+------------------------------------+
| RADAR: dimensions vs target   | HEATMAP: dimension x unit          |
| (selected unit or org mean)   | (click a cell to drill down)       |
+-------------------------------+------------------------------------+
| GAP RANKING: top capabilities by shortfall (sorted bars)           |
+--------------------------------------------------------------------+
| DRILL-DOWN PANEL: capability definition, level criteria,           |
| evidence links, assessor notes, linked roadmap actions             |
+--------------------------------------------------------------------+
| FOOTER: coverage %, confidence, data freshness, methodology note   |
+--------------------------------------------------------------------+
```

#### Recommended KPI Cards

| KPI | Definition |
| --- | --- |
| Overall maturity index | Weighted composite $M$ |
| Target attainment | Share of capabilities with level at or above target |
| Critical gaps | Count of capabilities with $G \ge 2$ levels |
| Trend delta | Change in index versus previous assessment (same model version) |
| Coverage | Share of in-scope units and capabilities assessed |
| Confidence | Share of scores backed by evidence and multiple raters |

#### Interaction Patterns

- Filters for unit, period, model version, and dimension, with the active filter state always visible.
- Cross-highlighting, so selecting a heatmap row updates the radar and the gap ranking.
- Tooltips that show the *definition of the level*, not only the number.
- Drill-down from index to dimension to capability to evidence.
- Export of the underlying data table and a printable static view.

### Example

The following script builds a radar chart and a heatmap from a unit-by-dimension score table, then prints the composite index and gap ranking. It assumes Python with NumPy, pandas, and Matplotlib installed.

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap, BoundaryNorm

scores = pd.DataFrame(
    {
        "Unit A": [3, 2, 4, 3, 3, 2],
        "Unit B": [4, 3, 4, 3, 4, 2],
        "Unit C": [2, 2, 3, 2, 3, 1],
        "Unit D": [3, 1, 2, 2, 2, 1],
    },
    index=["Strategy", "Culture", "Technology", "Data", "Operations", "Sustainability"],
)
TARGET, MAX_LEVEL = 4, 5

dim_mean = scores.mean(axis=1)                       # equal weights
gap = (TARGET - dim_mean).clip(lower=0)
index_value = scores.values.mean()                   # composite index (equal weights)

# ---------- Radar chart ----------
labels = dim_mean.index.tolist()
n = len(labels)
angles = np.linspace(0, 2 * np.pi, n, endpoint=False)
close = lambda a: np.concatenate([a, a[:1]])

fig, ax = plt.subplots(figsize=(6, 6), subplot_kw={"projection": "polar"})
ax.set_theta_offset(np.pi / 2)       # first axis at the top
ax.set_theta_direction(-1)           # clockwise
ax.set_xticks(angles)
ax.set_xticklabels(labels)
ax.set_ylim(0, MAX_LEVEL)
ax.set_yticks(range(1, MAX_LEVEL + 1))
ax.plot(close(angles), close(dim_mean.values), color="#2171b5", lw=2, label="Current (mean)")
ax.fill(close(angles), close(dim_mean.values), color="#2171b5", alpha=0.15)
ax.plot(close(angles), [TARGET] * (n + 1), color="#d95f02", ls="--", lw=2, label="Target")
ax.legend(loc="upper right", bbox_to_anchor=(1.3, 1.1))
fig.savefig("radar.png", dpi=200, bbox_inches="tight")

# ---------- Heatmap (discrete 5-step palette) ----------
cmap = ListedColormap(["#eff3ff", "#bdd7e7", "#6baed6", "#2171b5", "#08306b"])
norm = BoundaryNorm(np.arange(0.5, 5.6, 1), cmap.N)

fig, ax = plt.subplots(figsize=(7, 5))
im = ax.imshow(scores.values, cmap=cmap, norm=norm, aspect="auto")
ax.set_xticks(range(scores.shape[1]))
ax.set_xticklabels(scores.columns)
ax.set_yticks(range(scores.shape[0]))
ax.set_yticklabels(scores.index)
for i in range(scores.shape[0]):
    for j in range(scores.shape[1]):
        v = scores.iat[i, j]
        ax.text(j, i, str(v), ha="center", va="center",
                color="white" if v >= 4 else "#1f2937", fontweight="bold")
fig.colorbar(im, ticks=[1, 2, 3, 4, 5], label="Maturity level")
fig.savefig("heatmap.png", dpi=200, bbox_inches="tight")

# ---------- Summary ----------
print(f"Overall maturity index: {index_value:.2f} / {MAX_LEVEL}")
print("Gap to target (descending):")
for name, g in gap.sort_values(ascending=False, kind="stable").items():
    print(f"  {name}: {g:.2f}")
```

**Output**

```plaintext
Overall maturity index: 2.54 / 5
Gap to target (descending):
  Sustainability: 2.50
  Culture: 2.00
  Data: 1.50
  Strategy: 1.00
  Operations: 1.00
  Technology: 0.75
```

The script also writes `radar.png` and `heatmap.png`. Exact rendering depends on the Matplotlib version and fonts.

**Interpretation**: The organization's index is 2.54 of 5. Sustainability (mean 1.5) and Culture (mean 2.0) carry the largest gaps against a target of 4. The heatmap shows Unit D weak in Culture and Sustainability and Unit B the strongest overall, which suggests a transfer-of-practice opportunity from Unit B to Unit D and Unit C.

#### Interactive Variant with Plotly

```python
import plotly.graph_objects as go

fig = go.Figure()
fig.add_trace(go.Scatterpolar(
    r=list(dim_mean.values) + [dim_mean.iloc[0]],
    theta=labels + [labels[0]], fill="toself", name="Current"))
fig.add_trace(go.Scatterpolar(
    r=[TARGET] * (n + 1), theta=labels + [labels[0]],
    mode="lines", line=dict(dash="dash"), name="Target"))
fig.update_layout(polar=dict(radialaxis=dict(range=[0, MAX_LEVEL], tickvals=[1, 2, 3, 4, 5])))
fig.write_html("radar.html")

heat = go.Figure(go.Heatmap(
    z=scores.values, x=list(scores.columns), y=list(scores.index),
    zmin=1, zmax=5, colorscale="Blues",
    text=scores.values, texttemplate="%{text}"))   # texttemplate needs a recent Plotly version
heat.write_html("heatmap.html")
```

### Tooling Landscape

| Tool | Radar Support | Heatmap Support | Notes |
| --- | --- | --- | --- |
| Python (Matplotlib, Plotly, Dash, Streamlit) | Yes | Yes | Full control, suited to automated reporting |
| Apache ECharts, Chart.js | Yes (radar series) | Yes | Web-native, interactive |
| Power BI | Typically via custom visuals | Matrix with conditional formatting, or custom visual | Verify per version and organizational governance |
| Tableau | Typically via workaround or extension | Highlight tables and heatmap marks | Verify per version |
| Grafana | Typically via plugin | Heatmap panel (oriented to time-series buckets) | Better for telemetry than survey matrices |
| Spreadsheets | Radar chart type commonly available | Conditional-format color scales | Fast for pilots, harder to govern at scale |

Native chart availability differs between products and versions [Unverified for any specific release]. Check current documentation before committing to a platform.

### Governance and Data Quality

- **Version the maturity model.** When criteria or weights change, mark a break in trend lines and avoid comparing across versions without a mapping.
- **Tie scores to evidence.** Link each score to artifacts (policy documents, system reports, measured metrics) so scoring is auditable and resistant to inflation.
- **Calibrate assessors.** Run calibration sessions and track rater variance. Display inter-rater spread where it is large.
- **Set targets by strategy, not uniformly.** "Fit-for-purpose" maturity means some capabilities need level 3 and others level 5. A flat target line on a radar can misrepresent the intent.
- **Record freshness.** Show the assessment date on every view and flag stale scores.
- **Document the method.** Provide a methodology note describing scoring rubric, weights, aggregation, and known limitations.

### Sustainability Considerations

- **Sustainability as a measured dimension**: include environmental and operational sustainability capabilities (for example energy-aware architecture, emissions measurement, circular hardware practices) as first-class dimensions, so the radar and heatmap expose them rather than burying them in "Operations".
- **Linking to telemetry** [Inference]: where possible, anchor sustainability scores to measured indicators (energy per workload, carbon intensity, utilization) so level assignments are evidence-based.
- **Dashboard footprint** [Inference]: heavy refresh schedules, unaggregated queries, and large interactive payloads consume compute and network resources. Pre-aggregate scores, cache results, refresh at the cadence of assessment (often quarterly, not minutely), and avoid decorative animation.
- **Human sustainability**: avoid dashboards that create "maturity theater" or league-table pressure. Present gaps as improvement opportunities, not as rankings of people.

### Common Pitfalls

1. **Radar overload**: too many axes or series, making the chart unreadable.
2. **Arbitrary axis order**: the area and shape change with order, so comparisons across reports become unreliable.
3. **Truncated or inconsistent scales**: different baselines across charts distort the apparent gap.
4. **Continuous gradients on ordinal data**: they imply fractional levels that do not exist.
5. **Color-only encoding**: fails for color-vision deficiency, grayscale printing, and projectors.
6. **Averages hiding variance**: a mean of 3.0 may be five 3s or a mix of 1s and 5s.
7. **Treating missing as zero**: it penalizes unassessed units and corrupts trends.
8. **Comparing across model versions** without a documented mapping.
9. **Uniform targets**: they ignore strategic differences between capabilities.
10. **Dashboards without actions**: charts that do not connect to roadmap items or owners rarely change anything.

### Design Checklist

- [ ] Each view answers a named stakeholder question.
- [ ] Scale, baseline, and axis order are fixed and documented.
- [ ] Ordinal levels use discrete, color-blind-safe, perceptually ordered colors.
- [ ] Values are printed or available on hover and in a table alternative.
- [ ] Text and graphics meet contrast guidance (4.5:1 text, 3:1 graphics).
- [ ] Missing data, confidence, and staleness are visibly encoded.
- [ ] Model version, assessment date, and method are shown.
- [ ] Drill-down reaches evidence and linked actions.
- [ ] Alt text and keyboard-accessible controls are provided.
- [ ] Refresh cadence and query cost are proportionate to need.

**Conclusion**

Radar charts and heatmaps are complementary tools for maturity reporting: the radar communicates a compact profile of an entity against its target, and the heatmap scales comparison across units, capabilities, and time. Their value depends on a rigorous data model, honest treatment of ordinal scores, accessible color design, and a dashboard structure that moves from overview to evidence to action. Treated as part of a governed, versioned assessment process, they support prioritization of investment, including sustainability capabilities, and make progress transparent.

**Related Topics**

- Maturity model design: levels, rubrics, and scoring criteria
- Survey design and assessor calibration for maturity assessments
- Benchmarking maturity against industry peers
- Gap analysis and target-state definition
- Roadmap prioritization from maturity gaps (impact versus effort)
- Data visualization perception principles (Cleveland and McGill hierarchy, Tufte's data-ink)
- Accessible data visualization (WCAG, Okabe-Ito palette, ColorBrewer)
- Balanced scorecards and KPI frameworks
- Sustainability and carbon reporting dashboards
- Semantic layers and metric governance in business intelligence