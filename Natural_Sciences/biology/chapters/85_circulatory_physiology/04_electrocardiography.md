## Electrocardiography


### Overview

Electrocardiography (ECG/EKG) is the recording of the electrical activity of the heart from the body surface via skin electrodes. It captures the summed vector of depolarization and repolarization across the myocardium over time, providing information on heart rate, rhythm, conduction, chamber size, and ischemic or electrolyte disturbances. Critically, the ECG records electrical events, not mechanical contraction — it does not directly measure cardiac output or contractility.

### Biophysical Basis

Each cardiac cell generates a small dipole during depolarization (moving from negative-outside/positive-inside to the reverse). At any instant, the vector sum of millions of these dipoles constitutes the **instantaneous cardiac vector**. Surface electrodes record the projection of this net vector onto the axis connecting each electrode pair (a "lead"). A wave of depolarization moving toward a positive electrode produces an upward deflection; moving away produces a downward deflection.

$$V_{lead} = \vec{D} \cdot \hat{u}_{lead}$$

where $\vec{D}$ is the instantaneous dipole (cardiac vector) and $\hat{u}_{lead}$ is the unit vector along the lead axis.

### The Standard 12-Lead System

**Key Points**

- **Limb leads (frontal plane)**: I, II, III (bipolar), aVR, aVL, aVF (augmented unipolar) — derived from three limb electrodes (RA, LA, LL) via Einthoven's triangle
- **Precordial leads (horizontal plane)**: V1–V6, unipolar chest electrodes referenced to Wilson's central terminal
- Einthoven's Law: $\text{II} = \text{I} + \text{III}$ (a direct consequence of Kirchhoff's voltage law applied to the triangle)

```mermaid
flowchart LR
    RA["Right Arm (RA)"] -- Lead I --> LA["Left Arm (LA)"]
    RA -- Lead II --> LL["Left Leg (LL)"]
    LA -- Lead III --> LL
    RA -.aVR.-> CT["Wilson Central Terminal"]
    LA -.aVL.-> CT
    LL -.aVF.-> CT
```

### Lead Axes and the Hexaxial Reference System

The six limb leads are arranged around the frontal plane at 30° intervals, used to determine the heart's mean electrical axis:

| Lead | Axis (degrees) |
| --- | --- |
| I | 0° |
| II | +60° |
| III | +120° |
| aVR | -150° (or +210°) |
| aVL | -30° |
| aVF | +90° |

Normal QRS axis: approximately -30° to +90°. Deviation beyond this range suggests left or right axis deviation, associated with ventricular hypertrophy, conduction blocks, or altered ventricular activation sequence.

### Waveform Components

| Component | Represents | Normal Duration |
| --- | --- | --- |
| P wave | Atrial depolarization | <120 ms |
| PR interval | Onset of atrial depolarization to onset of ventricular depolarization (includes AV nodal delay) | 120–200 ms |
| QRS complex | Ventricular depolarization | <120 ms |
| ST segment | Ventricular plateau (isoelectric) | — |
| QT interval | Total ventricular depolarization + repolarization | Rate-dependent (see below) |
| T wave | Ventricular repolarization | — |
| U wave | Possible Purkinje fiber repolarization or papillary muscle repolarization | Often absent |

Note: the P wave is typically smaller than the QRS complex despite representing depolarization of a comparable process, because atrial muscle mass is substantially smaller than ventricular mass.

### Rate-Corrected QT (Bazett's Formula)

Since QT interval varies inversely with heart rate, a corrected value is used clinically:

$$QT_c = \frac{QT}{\sqrt{RR}}$$

where $RR$ is the R-R interval in seconds. Normal $QT_c$: <440 ms (male), <460 ms (female). Prolonged $QT_c$ increases susceptibility to torsades de pointes, a polymorphic ventricular tachycardia.

### Heart Rate Calculation

Two standard methods on standard paper speed (25 mm/s, so each small box = 0.04 s, each large box = 0.2 s):

- **Regular rhythm**: $HR = \dfrac{300}{\text{number of large boxes between R waves}}$
- **Irregular rhythm**: count QRS complexes in a 6-second strip and multiply by 10

### Genesis of the QRS Complex — Ventricular Depolarization Sequence

Ventricular depolarization proceeds in a specific sequence that generates the characteristic QRS morphology:

1. Interventricular septum depolarizes left-to-right (small initial deflection)
2. Main ventricular mass depolarizes, dominated by the larger left ventricle (main QRS deflection)
3. Basal posterior ventricular walls depolarize last

This sequence explains why V1 (right precordial) typically shows a small R wave followed by a deep S wave (net vector moving away, leftward), while V6 (left precordial) shows the reverse pattern.

### ST Segment and Ischemia

The ST segment is normally isoelectric because all ventricular cells are simultaneously in the plateau phase (phase 2), producing no net potential difference. Deviation from baseline is a key ischemia marker:

- **ST elevation**: transmural (full-thickness) ischemia/injury, classically STEMI
- **ST depression**: subendocardial ischemia, or reciprocal change

[Inference — general electrophysiological principle rather than a specific measured claim] This isoelectric baseline depends on synchronous plateau timing across the ventricular myocardium; regional ischemia disrupts this synchrony, producing a net "injury current" vector detectable as ST deviation, though the precise ECG appearance also depends on lead placement relative to the ischemic territory.

### Rhythm Analysis Framework

**Key Points**

- Determine rate
- Assess regularity (regular vs. irregular; if irregular, regularly irregular vs. irregularly irregular)
- Identify P waves and their relationship to QRS complexes (1:1? Variable?)
- Measure PR interval (assess for AV block)
- Measure QRS duration (narrow <120 ms = supraventricular origin; wide ≥120 ms = ventricular origin or aberrant conduction/bundle branch block)
- Assess axis
- Evaluate ST segments and T waves

### Common Pathological Correlates

| Finding | Association |
| --- | --- |
| Absent P waves, irregularly irregular rhythm | Atrial fibrillation |
| Progressive PR prolongation, then dropped QRS | 2nd degree AV block, Mobitz I (Wenckebach) |
| Fixed PR prolongation, intermittently dropped QRS | 2nd degree AV block, Mobitz II |
| No relationship between P waves and QRS | 3rd degree (complete) AV block |
| Widened QRS, notched (M-shaped) in V1 | Right bundle branch block |
| Widened QRS, notched in V6 | Left bundle branch block |
| Peaked T waves | Hyperkalemia |
| Flattened T waves, prominent U waves | Hypokalemia |
| Shortened QT | Hypercalcemia |
| Prolonged QT | Hypocalcemia, congenital long QT syndromes, certain drugs |

Behavioral correlations between specific ECG findings and underlying pathology can vary with comorbidities, medications, and lead placement technique, and definitive diagnosis requires clinical correlation beyond ECG pattern alone.

### SVG: Normal ECG Waveform with Intervals Labeled (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<rect width="720" height="320" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Normal ECG Waveform with Intervals (svg_diagram)</text>

<line x1="40" y1="180" x2="680" y2="180" stroke="#ccc" stroke-width="1" />

<path d="M 80,180 Q 100,150 120,180" fill="none" stroke="#1a5fb4" stroke-width="2.5" />
<text x="98" y="140" font-size="11" text-anchor="middle" fill="#1a5fb4">P</text>

<line x1="120" y1="180" x2="160" y2="180" stroke="#1a5fb4" stroke-width="2.5" />

<path d="M 160,180 L 170,190 L 185,60 L 200,210 L 215,180" fill="none" stroke="#c01c28" stroke-width="2.5" />
<text x="185" y="230" font-size="11" text-anchor="middle" fill="#c01c28">QRS</text>

<line x1="215" y1="180" x2="260" y2="180" stroke="#2ec27e" stroke-width="2.5" />
<text x="235" y="200" font-size="10" text-anchor="middle" fill="#2ec27e">ST</text>

<path d="M 260,180 Q 300,120 340,180" fill="none" stroke="#e5a50a" stroke-width="2.5" />
<text x="298" y="105" font-size="11" text-anchor="middle" fill="#e5a50a">T</text>

<path d="M 340,180 Q 355,165 370,180" fill="none" stroke="#9141ac" stroke-width="2" />
<text x="355" y="160" font-size="10" text-anchor="middle" fill="#9141ac">U</text>

<line x1="80" y1="260" x2="160" y2="260" stroke="#333" stroke-width="1" />
<line x1="80" y1="255" x2="80" y2="265" stroke="#333" stroke-width="1" />
<line x1="160" y1="255" x2="160" y2="265" stroke="#333" stroke-width="1" />
<text x="120" y="278" font-size="11" text-anchor="middle" fill="#333">PR interval</text>

<line x1="160" y1="290" x2="340" y2="290" stroke="#333" stroke-width="1" />
<line x1="160" y1="285" x2="160" y2="295" stroke="#333" stroke-width="1" />
<line x1="340" y1="285" x2="340" y2="295" stroke="#333" stroke-width="1" />
<text x="250" y="308" font-size="11" text-anchor="middle" fill="#333">QT interval</text>
</svg>

### Related Topics

- Cardiac Electrophysiology and Pacemaker Activity (foundational mechanism underlying ECG waveforms)
- Cardiac arrhythmias: mechanisms of reentry and ectopic foci
- Myocardial ischemia and infarction: ECG localization by lead territory
- Electrolyte disturbances and their cardiac manifestations
- Exercise stress testing and ECG interpretation under physiologic stress
- Ambulatory and implantable cardiac monitoring (Holter, loop recorders)