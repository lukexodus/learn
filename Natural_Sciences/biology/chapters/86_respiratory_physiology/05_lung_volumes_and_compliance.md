## Lung Volumes and Compliance

### Overview

Lung volumes and capacities quantify the air-handling capacity of the respiratory system, while lung compliance quantifies the ease with which the lung expands under a given pressure change. Together they form the core static (non-flow-dependent) measurements used to characterize pulmonary mechanical function, distinguishing restrictive from obstructive patterns of disease. This item refers to the four primary lung volumes and their combination into capacities as previously introduced under Ventilation Mechanics, and extends that framework with measurement methodology, compliance curve behavior, and clinical interpretation.

### The Four Primary (Non-Overlapping) Lung Volumes

| Volume | Approximate Value (adult) | Description |
| --- | --- | --- |
| Tidal volume (TV) | ~500 mL | Volume of a normal, unforced breath |
| Inspiratory reserve volume (IRV) | ~2,500–3,000 mL | Additional volume inhalable beyond a normal tidal inspiration |
| Expiratory reserve volume (ERV) | ~1,000–1,200 mL | Additional volume exhalable beyond a normal tidal expiration |
| Residual volume (RV) | ~1,100–1,200 mL | Volume remaining in the lungs after maximal forced expiration |

These four volumes are mutually exclusive and, summed together, equal total lung capacity. All capacities are combinations of two or more of these four primary volumes.

```mermaid
flowchart TD
    IRV["Inspiratory Reserve Volume<br/>(~2500-3000 mL)"] --> IC["Inspiratory Capacity = IRV + TV"]
    TV["Tidal Volume<br/>(~500 mL)"] --> IC
    TV --> VC["Vital Capacity = IRV + TV + ERV"]
    IRV --> VC
    ERV["Expiratory Reserve Volume<br/>(~1000-1200 mL)"] --> VC
    ERV --> FRC["Functional Residual Capacity = ERV + RV"]
    RV["Residual Volume<br/>(~1100-1200 mL)"] --> FRC
    VC --> TLC["Total Lung Capacity = VC + RV"]
    RV --> TLC
```

### Measurement Methodology — Spirometry and Its Limits

**Key Points**

- Standard spirometry directly measures any volume that can be voluntarily inhaled or exhaled: tidal volume, IRV, ERV, vital capacity, and inspiratory capacity
- Spirometry **cannot** measure residual volume, because RV by definition cannot be exhaled — and consequently cannot measure any capacity that includes RV (functional residual capacity, total lung capacity)
- Residual volume, FRC, and TLC require alternative techniques: **body plethysmography** (measures total thoracic gas volume, including non-communicating air spaces, via Boyle's law relationships between pressure and volume changes in a sealed chamber), **helium dilution**, or **nitrogen washout** (both gas-dilution techniques that calculate unknown lung volume from the dilution of a tracer gas, though these methods can underestimate volume in the presence of poorly ventilated or trapped air spaces, since tracer gas may not fully equilibrate with those regions)

```mermaid
flowchart LR
    Spiro["Spirometry<br/>(directly measurable)"] --> M1["TV, IRV, ERV, VC, IC"]
    Pleth["Plethysmography / Gas Dilution<br/>(required for RV-containing values)"] --> M2["RV, FRC, TLC"]
```

### Functional Residual Capacity — The Mechanical Equilibrium Point

As established under Ventilation Mechanics, FRC represents the lung volume at which the inward elastic recoil of the lung is exactly balanced by the outward elastic recoil of the chest wall, with no muscular effort applied. FRC is not simply a passive anatomical constant — it is a dynamic mechanical equilibrium that shifts with any factor altering either recoil force:

| Factor | Effect on FRC | Mechanism |
| --- | --- | --- |
| Emphysema | Increased FRC | Loss of lung elastic recoil shifts equilibrium toward larger volume |
| Pulmonary fibrosis | Decreased FRC | Increased lung stiffness (reduced compliance) shifts equilibrium toward smaller volume |
| Obesity | Decreased FRC | Reduced chest wall/diaphragm compliance from mechanical loading |
| Supine position | Decreased FRC | Abdominal contents push diaphragm cephalad, reducing thoracic volume at equilibrium |

### Lung Compliance — Detailed Behavior

$$C = \frac{\Delta V}{\Delta P}$$

Compliance is not constant across the full range of lung volume — the pressure-volume relationship of the lung is nonlinear, described by a sigmoidal (S-shaped) curve.

**Key Points**

- At low lung volumes, compliance is relatively low — substantial pressure is required to begin recruiting collapsed or poorly expanded alveolar units
- In the mid-volume range (encompassing normal tidal breathing, roughly spanning FRC), compliance is highest — the lung expands most readily per unit pressure change, which is [Inference — a well-established principle of respiratory mechanics] considered physiologically advantageous, since normal tidal ventilation occurs on the steepest, most efficient part of the curve, minimizing the elastic work of breathing during quiet breathing
- At high lung volumes (approaching total lung capacity), compliance decreases again — the lung becomes progressively stiffer to further expansion as elastic tissue elements approach their structural limit

```mermaid
flowchart LR
    Low["Low Volume<br/>Low compliance<br/>(alveolar recruitment needed)"] --> Mid["Mid Volume (~FRC range)<br/>High compliance<br/>(most efficient tidal range)"]
    Mid --> High["High Volume (near TLC)<br/>Low compliance<br/>(structural limit approached)"]
```

### Static vs. Dynamic Compliance

- **Static compliance**: measured under conditions of no airflow (at a brief pause between inspiration and expiration), reflecting purely elastic tissue properties without any contribution from airway resistance
- **Dynamic compliance**: measured during ongoing airflow, and therefore reflects both elastic properties and airway resistance; dynamic compliance decreases relative to static compliance as respiratory rate increases in the presence of airway obstruction, since higher flow rates do not allow sufficient time for pressure equilibration across heterogeneous lung regions with differing time constants — a phenomenon termed **frequency dependence of compliance**, clinically useful as an indicator of small airway disease

### Hysteresis

**Key Points**

- The lung's inflation pressure-volume curve does not perfectly retrace the deflation curve — at any given volume, a higher pressure is required during inflation than is present during deflation, producing a hysteresis loop
- This behavior arises primarily from surface tension effects at the air-liquid interface (partially reduced by surfactant, which behaves differently during expansion versus compression of the alveolar surface film) and from the recruitment/derecruitment of collapsed alveolar units
- [Inference — a standard interpretation in respiratory physiology] Hysteresis means that the work required to inflate the lung exceeds the elastic energy recovered during passive deflation, representing an inherent energetic cost of the inflation-deflation cycle distinct from frictional/resistive losses

### Restrictive vs. Obstructive Patterns — Volume-Based Distinction

| Pattern | TLC | RV | VC | Primary Mechanical Defect |
| --- | --- | --- | --- | --- |
| Restrictive | Decreased | Decreased or normal | Decreased | Reduced compliance or reduced expansion capacity (fibrosis, chest wall/neuromuscular limitation) |
| Obstructive | Normal or increased | Increased (air trapping) | Decreased or normal | Increased airway resistance, incomplete emptying (asthma, COPD) |

**Key Points**

- Restrictive disease is fundamentally a volume problem: the lung (or chest wall) cannot expand normally, so all volumes tend to be proportionally reduced
- Obstructive disease is fundamentally a flow/emptying problem: air becomes trapped due to airway narrowing or loss of elastic recoil (as in emphysema), elevating RV and often TLC, while proportionally reducing vital capacity as a smaller share of TLC is expirable in the available time
- The RV/TLC ratio is frequently used as an air-trapping index — elevated in obstructive disease, generally normal or reduced in restrictive disease

Behavioral presentation and the degree of volume alteration can vary considerably with disease severity, chronicity, and the specific underlying pathology, and definitive classification typically requires integrating volume measurements with flow-based spirometric parameters (e.g., FEV1/FVC ratio) rather than static volumes alone.

### SVG: Lung Compliance Curve — Pressure-Volume Relationship with Hysteresis (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<rect width="700" height="400" fill="#ffffff" />
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Lung Compliance Curve with Hysteresis (svg_diagram)</text>
<line x1="80" y1="340" x2="620" y2="340" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="340" stroke="#333" stroke-width="1.5" />
<text x="350" y="375" font-size="12" text-anchor="middle" fill="#333">Transpulmonary Pressure (cmH2O)</text>
<text x="35" y="200" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 35 200)">Lung Volume</text>

<text x="60" y="70" font-size="9" text-anchor="end" fill="#666">TLC</text>

<text x="60" y="335" font-size="9" text-anchor="end" fill="#666">RV</text>

<text x="60" y="200" font-size="9" text-anchor="end" fill="#666">FRC</text>



<path d="M 80,320 C 150,315 220,300 300,220 C 380,140 460,100 550,80 C 580,72 600,68 620,65" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="420" y="105" font-size="11" fill="`#1a5fb4`" font-weight="bold">Inflation</text>



<path d="M 620,65 C 580,68 540,75 480,90 C 400,115 320,170 260,240 C 200,290 140,310 80,315" fill="none" stroke="`#c01c28`" stroke-width="2.5" />

<text x="280" y="200" font-size="11" fill="`#c01c28`" font-weight="bold">Deflation</text>



<text x="350" y="250" font-size="10" text-anchor="middle" fill="#666" font-style="italic">Hysteresis loop area = energy dissipated</text>


<line x1="280" y1="255" x2="340" y2="170" stroke="#2ec27e" stroke-width="2" stroke-dasharray="4,2" />
<text x="230" y="180" font-size="10" fill="#2ec27e" font-weight="bold">Steepest slope</text>
<text x="230" y="194" font-size="9" fill="#2ec27e">(highest compliance,</text>
<text x="230" y="207" font-size="9" fill="#2ec27e">normal tidal range)</text>
</svg>

### Related Topics

- Ventilation Mechanics
- Mammalian Respiratory Anatomy
- Pulmonary Surfactant and Alveolar Stability
- Restrictive vs. Obstructive Lung Disease: Spirometric Diagnosis (FEV1/FVC)
- Control of Ventilation and Chemoreceptor Function
- Exercise Physiology: Ventilatory Adaptation to Increased Metabolic Demand