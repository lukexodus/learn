## Cardiovascular Disease


### Overview

Cardiovascular disease (CVD) encompasses a broad category of disorders affecting the heart and blood vessels, and remains a leading cause of morbidity and mortality globally. Most major clinical entities converge on a small number of shared pathophysiological mechanisms — atherosclerosis, hemodynamic overload, electrical dysfunction, and impaired myocardial perfusion or contractility — that build directly on concepts introduced under Cardiac Electrophysiology and Pacemaker Activity, Blood Vessels and Hemodynamics, and Hemostasis and Blood Clotting.

### Major Categories of Cardiovascular Disease

```mermaid
flowchart TD
    CVD[Cardiovascular Disease] --> ATH["Atherosclerotic Disease<br/>(CAD, PAD, cerebrovascular)"]
    CVD --> HTN["Hypertensive Disease"]
    CVD --> HF["Heart Failure"]
    CVD --> ARR["Arrhythmias"]
    CVD --> VALV["Valvular Heart Disease"]
    CVD --> CM["Cardiomyopathies"]
    CVD --> CONG["Congenital Heart Disease"]
    CVD --> VTE["Venous Thromboembolic Disease"]
```

### Atherosclerosis — The Underlying Process

**Key Points — Pathogenesis Sequence**

1. **Endothelial injury/dysfunction**: initiated by risk factors such as hypertension (shear stress), hyperlipidemia, smoking, hyperglycemia, and inflammatory mediators
2. **Lipid accumulation**: LDL cholesterol infiltrates the subendothelial space and undergoes oxidative modification
3. **Inflammatory recruitment**: monocytes adhere to dysfunctional endothelium, migrate into the intima, and differentiate into macrophages that ingest oxidized LDL, becoming lipid-laden **foam cells**
4. **Fatty streak formation**: accumulation of foam cells and extracellular lipid forms the earliest visible lesion
5. **Fibrous plaque development**: smooth muscle cell migration/proliferation and collagen deposition form a fibrous cap overlying a lipid-rich necrotic core
6. **Plaque complication**: cap thinning, rupture, or erosion exposes thrombogenic material to circulating blood, triggering the coagulation cascade and acute thrombotic occlusion

```mermaid
flowchart LR
    A["Endothelial Injury<br/>(HTN, hyperlipidemia, smoking)"] --> B["LDL infiltration<br/>+ oxidative modification"]
    B --> C["Monocyte adhesion & migration"]
    C --> D["Macrophage foam cell formation"]
    D --> E["Fatty streak"]
    E --> F["Fibrous plaque<br/>(smooth muscle + collagen cap)"]
    F --> G["Plaque rupture/erosion"]
    G --> H["Thrombus formation<br/>(coagulation cascade)"]
    H --> I["Acute vessel occlusion"]
```

A key clinical distinction is between stable plaques (thick fibrous cap, more predictable slow luminal narrowing) and vulnerable plaques (thin cap, large lipid core, prone to rupture) — plaque rupture risk correlates more closely with plaque composition than with the degree of luminal stenosis alone, which is why acute events can occur at sites of only moderate stenosis on imaging.

### Coronary Artery Disease and Acute Coronary Syndromes

| Entity | Mechanism | Key Distinguishing Feature |
| --- | --- | --- |
| Stable angina | Fixed atherosclerotic stenosis; demand-supply mismatch during exertion | Reproducible, exertional, relieved by rest/nitrates |
| Unstable angina | Plaque disruption with subocclusive thrombus, no myocardial necrosis | New/worsening pattern, occurs at rest; negative cardiac biomarkers |
| NSTEMI | Subtotal/transient coronary occlusion with myocardial necrosis | Positive cardiac biomarkers, no persistent ST elevation |
| STEMI | Complete, persistent coronary occlusion (typically thrombotic) | Persistent ST elevation on ECG, transmural infarction pattern |

The myocardial territory affected corresponds to the occluded coronary artery's distribution — for example, occlusion of the left anterior descending artery typically affects the anterior/septal wall, correlating with characteristic precordial lead ECG changes, building directly on ECG lead-territory correlation established previously.

### Heart Failure

Heart failure is a clinical syndrome resulting from structural or functional impairment of ventricular filling or ejection, producing insufficient cardiac output to meet metabolic demand (or meeting demand only at elevated filling pressures).

| Type | Primary Defect | Common Causes |
| --- | --- | --- |
| Heart failure with reduced ejection fraction (HFrEF) | Impaired systolic contractility | Prior myocardial infarction, dilated cardiomyopathy |
| Heart failure with preserved ejection fraction (HFpEF) | Impaired diastolic relaxation/filling with normal contractility | Chronic hypertension, hypertrophic remodeling, aging |
| Right-sided heart failure | Impaired right ventricular output | Often secondary to left-sided failure; also cor pulmonale (chronic pulmonary hypertension) |

**Compensatory mechanisms in heart failure** — initially adaptive but ultimately maladaptive with chronic activation:

- Frank-Starling mechanism: increased preload initially augments stroke volume
- RAAS activation: sustains blood pressure but promotes chronic volume overload and adverse cardiac remodeling
- Sympathetic activation: initially supports contractility/heart rate but chronically increases myocardial oxygen demand and promotes further myocardial injury
- Ventricular remodeling: hypertrophy and/or dilation, which over time impairs mechanical efficiency

[Inference — this represents the well-established neurohormonal model of heart failure progression, foundational to modern pharmacologic management] The therapeutic rationale for beta-blockers, ACE inhibitors/ARBs, and mineralocorticoid receptor antagonists in HFrEF is specifically to interrupt this chronic, maladaptive neurohormonal activation rather than to provide purely symptomatic relief, distinguishing modern heart failure pharmacotherapy from earlier inotrope-centered approaches.

### Hypertensive Heart Disease

Chronic pressure overload (afterload) drives concentric left ventricular hypertrophy — an adaptive increase in wall thickness that normalizes wall stress per Laplace's law:

$$\sigma = \frac{P \times r}{2h}$$

where $\sigma$ is wall stress, $P$ is intraventricular pressure, $r$ is chamber radius, and $h$ is wall thickness. Increased wall thickness ($h$) offsets elevated pressure ($P$), but this compensation comes at the cost of increased myocardial oxygen demand and impaired diastolic compliance, predisposing to HFpEF over time.

### Arrhythmias — Mechanistic Categories

Building on the electrophysiological principles established under Cardiac Electrophysiology and Pacemaker Activity, pathological arrhythmias arise from three broad mechanisms:

| Mechanism | Description | Example |
| --- | --- | --- |
| Enhanced/abnormal automaticity | Ectopic focus depolarizes faster than the SA node, or normally quiescent tissue develops spontaneous activity | Some atrial tachycardias, certain ventricular arrhythmias in ischemia |
| Triggered activity | Afterdepolarizations (early or delayed) reach threshold, generating an extra impulse | Torsades de pointes (early afterdepolarizations, associated with prolonged QT); digoxin toxicity arrhythmias (delayed afterdepolarizations) |
| Reentry | A self-sustaining circuit forms when conduction is unidirectionally blocked in one pathway and sufficiently slowed in another, allowing the impulse to re-excite previously refractory tissue | Atrial fibrillation, AV nodal reentrant tachycardia, ventricular tachycardia post-infarction (scar-related reentry) |

Reentry requires an anatomical or functional circuit, an area of unidirectional block, and conduction slow enough that the originally refractory tissue has recovered excitability by the time the impulse returns — a mechanistic requirement directly derived from the refractory period concepts established previously.

### Valvular Heart Disease

| Lesion | Hemodynamic Consequence |
| --- | --- |
| Aortic stenosis | Pressure overload on left ventricle (increased afterload) → concentric hypertrophy |
| Aortic regurgitation | Volume overload on left ventricle → eccentric hypertrophy/dilation |
| Mitral stenosis | Left atrial pressure/volume overload → pulmonary congestion, atrial fibrillation risk |
| Mitral regurgitation | Left ventricular volume overload (ejects into both aorta and left atrium) |

### Venous Thromboembolic Disease

Builds directly on Virchow's triad — the three predisposing factors for pathological thrombosis:

```mermaid
flowchart TD
    VT["Virchow's Triad"] --> S["Stasis<br/>(immobility, venous insufficiency, atrial fibrillation)"]
    VT --> H["Hypercoagulability<br/>(inherited thrombophilia, malignancy, pregnancy)"]
    VT --> E["Endothelial Injury<br/>(trauma, surgery, catheterization)"]
    S --> DVT["Deep Vein Thrombosis"]
    H --> DVT
    E --> DVT
    DVT --> PE["Pulmonary Embolism<br/>(if thrombus embolizes)"]
```

This directly applies the hemostatic and coagulation cascade mechanisms established under Hemostasis and Blood Clotting to a specific disease process — venous thrombosis is predominantly fibrin-rich and thrombin-driven (favoring anticoagulant therapy), in contrast to arterial thrombosis, which is more platelet-driven (favoring antiplatelet therapy) given its association with high-shear atherosclerotic plaque rupture.

### Major Modifiable and Non-Modifiable Risk Factors

| Category | Examples |
| --- | --- |
| Non-modifiable | Age, sex, family history/genetic predisposition |
| Modifiable — metabolic | Hypertension, dyslipidemia, diabetes mellitus, obesity |
| Modifiable — behavioral | Smoking, sedentary lifestyle, dietary pattern |

Behavioral and clinical risk profiles vary considerably between individuals, and the relative contribution of any single risk factor to disease development differs based on genetic background, cumulative exposure duration, and co-occurring conditions — risk stratification tools integrate multiple factors rather than relying on any one in isolation.

### SVG: Progression from Risk Factors to Clinical Cardiovascular Events (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380">
<rect width="720" height="380" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Risk Factors to Clinical Events (svg_diagram)</text>
<rect x="30" y="60" width="140" height="60" rx="8" fill="#fef2f2" stroke="#c01c28" stroke-width="1.5" />
<text x="100" y="85" font-size="11" text-anchor="middle" fill="#c01c28" font-weight="bold">Risk Factors</text>
<text x="100" y="102" font-size="9" text-anchor="middle" fill="#333">HTN, lipids, smoking,</text>
<text x="100" y="113" font-size="9" text-anchor="middle" fill="#333">diabetes</text>
<line x1="170" y1="90" x2="230" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="230" y="60" width="140" height="60" rx="8" fill="#fff7ed" stroke="#e5a50a" stroke-width="1.5" />
<text x="300" y="85" font-size="11" text-anchor="middle" fill="#e5a50a" font-weight="bold">Endothelial</text>
<text x="300" y="100" font-size="11" text-anchor="middle" fill="#e5a50a" font-weight="bold">Dysfunction</text>
<line x1="370" y1="90" x2="430" y2="90" stroke="#333" stroke-width="1.5" />
<rect x="430" y="60" width="140" height="60" rx="8" fill="#fffbeb" stroke="#f5c211" stroke-width="1.5" />
<text x="500" y="85" font-size="11" text-anchor="middle" fill="#a16207" font-weight="bold">Atherosclerotic</text>
<text x="500" y="100" font-size="11" text-anchor="middle" fill="#a16207" font-weight="bold">Plaque</text>
<line x1="500" y1="120" x2="500" y2="170" stroke="#333" stroke-width="1.5" />
<rect x="360" y="170" width="280" height="60" rx="8" fill="#f0fdf4" stroke="#2ec27e" stroke-width="1.5" />
<text x="500" y="195" font-size="11" text-anchor="middle" fill="#2ec27e" font-weight="bold">Stable Plaque</text>
<text x="500" y="212" font-size="9" text-anchor="middle" fill="#333">→ Chronic stable angina</text>
<line x1="500" y1="230" x2="500" y2="260" stroke="#333" stroke-width="1.5" />
<rect x="360" y="260" width="280" height="80" rx="8" fill="#fef2f2" stroke="#c01c28" stroke-width="1.5" />
<text x="500" y="285" font-size="11" text-anchor="middle" fill="#c01c28" font-weight="bold">Plaque Rupture + Thrombosis</text>
<text x="500" y="303" font-size="9" text-anchor="middle" fill="#333">→ Unstable angina / NSTEMI / STEMI</text>
<text x="500" y="318" font-size="9" text-anchor="middle" fill="#333">(Acute Coronary Syndrome)</text>
</svg>

### Related Topics

- Cardiac Electrophysiology and Pacemaker Activity
- Hemostasis and Blood Clotting
- Blood Pressure Regulation
- Lipid metabolism and lipoprotein physiology
- Cardiac cycle and ventricular pressure-volume relationships
- Pharmacology of antihypertensive, antiplatelet, and lipid-lowering agents