## Vibration Severity Standards and Machine Health Assessment


### Introduction

Vibration severity standards answer a narrow question: is the broadband vibration of this machine, measured in a standardized way, acceptable for continued operation? They do this by comparing measured quantities with evidence-based zone boundaries. Machine health assessment is the broader task. It combines severity with trends, spectral indicators, operating context, and asset criticality into a decision: continue, watch, plan maintenance, or stop.

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, the severity standards supply the common vocabulary that edge devices, condition-monitoring platforms, and maintenance systems share. The standard defines the zone, the alarm rule, and the measurement band. The software computes the number, tracks it, and triggers the work order.

**Key Points**

- Severity standards use broadband RMS velocity (mm/s) on non-rotating structures, or shaft relative displacement (µm) on rotating shafts, and map it to zones A to D.
- A zone indicates condition severity but not the cause. Diagnosis needs spectral analysis.
- Two evaluation criteria operate together: absolute magnitude (Criterion I) and change from a baseline (Criterion II).
- Standards give acceptance and operational guidance. Alarm and trip settings are site and machine decisions bounded by the standard.
- A health index built from several indicators extends the standards' coverage to fault types that overall velocity detects late.

---

### Standards Landscape

#### ISO 20816 Series and Related Standards

The ISO 20816 series evaluates machine vibration by measurements on non-rotating parts, and in some parts on rotating shafts, and progressively replaces the earlier ISO 10816 (housing) and ISO 7919 (shaft) series. Edition years and replacement status change over time, so confirm the current edition before citing a limit.

| Standard | Scope (summary) | Primary quantities | Notes |
| --- | --- | --- | --- |
| ISO 20816-1 | General guidelines and principles for evaluating vibration | Velocity, displacement | Defines evaluation zones, criteria, and operational limits |
| ISO 20816-2 | Large land-based steam turbine and generator sets above 40 MW, with specified speeds | Housing velocity, shaft displacement | Higher limits than Part 3 |
| ISO 20816-3 | Coupled industrial machines above 15 kW, 120 to 30 000 r/min, in situ | Housing velocity, shaft displacement | Most widely used for general industry |
| ISO 20816-4 | Gas turbine sets above 3 MW with fluid-film bearings | Housing velocity, shaft displacement | Part 3 covers smaller industrial gas turbines |
| ISO 20816-5 | Machine sets in hydraulic power generating and pumping plants | Housing velocity, shaft displacement | Hydro generators |
| ISO 10816-6 | Reciprocating machines | Housing velocity | Reciprocating dynamics differ from rotating machinery |
| ISO 10816-7 | Rotodynamic pumps for industrial applications | Housing velocity, shaft displacement | Pump categories with their own zone structure |
| ISO 20816-8 | Reciprocating compressor systems | Housing vibration | Excluded from Part 3 |
| ISO 20816-9 | Gear units | Housing vibration | Used for gearbox acceptance |
| ISO 10816-21 | Horizontal-axis wind turbines with gearbox | Housing vibration | Excluded from Part 3 |

ISO 20816-3:2022 is the current edition, approved on 5 October 2022, and covers industrial machinery above 15 kW with operating speeds between 120 r/min and 30 000 r/min. It replaces ISO 10816-3:2009 and ISO 7919-3:2009, along with their 2017 amendments, so housing and shaft criteria now sit in one document. A second edition is circulating as a draft international standard and is intended to replace the 2022 edition, so wording, scope, and limits may change in future. [ISO 20816-3:2022 +2](https://dgsm.gso.org.sa/store/standards/iso:pub:std:IS:78311/ISO%2020816-3:2022)

Several machine types fall outside Part 3. These include hydro-electric plant generators (Part 5), gas turbines above 3 MW (Part 4), and reciprocating compressor systems (Part 8). Its fan criteria generally apply only to fans above 300 kW or fans that are not flexibly supported. Rotodynamic pumps are evaluated under ISO 10816-7, which has its own category and zone structure. [dps](https://dps.gov.al/en/project/show/iso:proj:78311)[toolgrit](https://www.toolgrit.com/guides/vibration-analysis-basics)

#### Supporting Standards

| Standard | Role |
| --- | --- |
| ISO 2954 | Requirements for instruments that measure vibration severity (detector behavior, frequency response) |
| ISO 5348 | Mechanical mounting of accelerometers |
| ISO 16063 series | Calibration of vibration transducers |
| ISO 21940-11 | Rotor balance quality grades and permissible residual unbalance |
| ISO 13373 series | Condition monitoring and diagnostics of machines: vibration |
| ISO 13374 series | Data processing, communication, and presentation for condition monitoring (aligned with the OSA-CBM layered model) |
| ISO 13379-1, ISO 13381-1 | Diagnostics (data interpretation) and prognostics guidelines |
| ISO 17359 | General guidelines for condition monitoring and diagnostics programs |
| ISO 18436-2 | Qualification of vibration analysis personnel, categories I to IV |
| IEC 60034-14 | Factory vibration limits for rotating electrical machines under free suspension |
| API 670 | Machinery protection systems: monitoring, alarm and trip architecture, voting |
| API 610 / 617 | Purchase specifications with their own vibration acceptance criteria for pumps and compressors |

[Unverified: edition years and exact clause numbers for the supporting standards, which are revised periodically. Confirm against current catalogues.]

---

### Measurement Foundations for Severity

#### Quantities and Detectors

The ISO severity approach uses true broadband RMS velocity. For a sampled velocity signal $v_i$ with $N$ samples:

$$v_{rms}=\sqrt{\frac{1}{N}\sum_{i=1}^{N}v_i^2}$$

This is the square root of the signal power. It equals $v_{pk}/\sqrt{2}$ only for a pure sinusoid, so converting a peak reading by $0.707$ is invalid for complex spectra.

When the measurement starts from an accelerometer, velocity is obtained by integration. In the frequency domain, with the acceleration PSD $S_{aa}(f)$ in $(\text{m/s}^2)^2/\text{Hz}$:

$$v_{rms}^2=\int_{f_1}^{f_2}\frac{S_{aa}(f)}{(2\pi f)^2}\,df$$

The band $[f_1,f_2]$ is the evaluation band. Integrating acceleration to velocity divides each spectral component by $2\pi f$, so the integral is sensitive to low-frequency noise. Frequency-domain band-limited integration avoids the drift typical of time-domain integration.

#### Frequency Band

ISO 20816 uses broadband RMS velocity in mm/s on the bearing housing or another accessible non-rotating structure, typically over 10 Hz to 1000 Hz. For slow machines the lower cutoff is normally extended (commonly to about 2 Hz for speeds below roughly 600 r/min) so that running-speed components remain inside the band. [Unverified: the exact speed threshold and band limits should be confirmed in the current edition of the applicable part.] [fabrico](https://www.fabrico.io/ro/blog/iso-20816-vibration-severity-zones/)

#### Measurement Points and Conditions

- Measure on bearing housings or other structural locations that respond clearly to rotor forces, in two orthogonal radial directions (typically horizontal and vertical) and axially at thrust locations.
- Measure with the machine at steady state: rated speed, normal operating temperature, and stable load. Transients (start-up, coast-down) are evaluated separately.
- The zone assignment uses the highest value found across all measurement points and directions.
- Use a rigid mounting with a verified frequency response. A loosely mounted sensor lowers the effective upper bandwidth and corrupts the severity value.
- The evaluation criteria can be applied to both continuous and non-continuous monitoring, which means portable route-based surveys and permanently installed sensors are both valid. [gso](https://dgsm.gso.org.sa/store/standards/iso:pub:std:IS:78311/ISO%2020816-3:2022)

---

### ISO 20816-3 Evaluation Framework

#### Machine Groups and Support Classes

The standard divides industrial machines into two groups by power and shaft centre height, then splits each group by support stiffness. [fabrico](https://www.fabrico.io/ro/blog/iso-20816-vibration-severity-zones/)

| Group | Power rating | Electrical machine shaft height $H$ | Typical machines |
| --- | --- | --- | --- |
| Group 1 | Above 300 kW | $H\ge315\,\text{mm}$ | Large motors, large turbomachinery |
| Group 2 | 15 kW to 300 kW | $160\,\text{mm}\le H<315\,\text{mm}$ | Medium motors, medium-size coupled machinery |

The support class describes how stiff the foundation is relative to the machine in the direction of measurement. A support is classified rigid when the lowest natural frequency of the machine-support system in that direction exceeds the main excitation frequency (normally the rotational frequency) by a margin of at least 25%. Otherwise it is flexible. Because the classification is direction-dependent, a machine may be rigid in the vertical direction and flexible in the horizontal direction. Flexible supports allow higher absolute values because they carry larger displacements for the same forces.

Group assignment and support classification are the most common sources of misclassification in practice. Check the standard's definition and, where there is doubt, measure the natural frequency (for example, by impact test or run-up/coast-down).

#### Evaluation Zones

| Zone | Meaning |
| --- | --- |
| A | Vibration of newly commissioned machines normally falls within this zone |
| B | Acceptable for unrestricted long-term operation |
| C | Normally unsatisfactory for long-term continuous operation. The machine may run for a limited period until a remedy is found |
| D | Vibration values are severe enough to cause damage |

#### Zone Boundaries (Housing Velocity)

Boundaries are broadband RMS velocity in mm/s. The values come from Tables A.1 and A.2 of ISO 20816-3:2022 and are identical to those of the earlier ISO 10816-3. [travail-industrie](https://travail-industrie.com/blog/article-titre/analyse-vibratoire-norme-iso-10816-zones-seuils-machines)

| Class | A/B | B/C | C/D |
| --- | --- | --- | --- |
| Group 1, rigid support | 2.3 | 4.5 | 7.1 |
| Group 1, flexible support | 3.5 | 7.1 | 11.0 |
| Group 2, rigid support | 1.4 | 2.8 | 4.5 |
| Group 2, flexible support | 2.3 | 4.5 | 7.1 |

These values are reproduced from secondary technical sources. Confirm them against the licensed standard before using them for contractual acceptance or protection settings.

#### Zone Chart

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Stacked zone bars for ISO 20816-3 machine classes on a broadband RMS velocity axis">
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ISO 20816-3 Housing Velocity Zones (svg_diagram)</text>
<text x="140" y="85" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Group 1, rigid</text>
<text x="140" y="145" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Group 1, flexible</text>
<text x="140" y="205" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Group 2, rigid</text>
<text x="140" y="265" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Group 2, flexible</text>
<rect x="150" y="60" width="103.5" height="40" fill="#2e7d32" />
<rect x="253.5" y="60" width="99" height="40" fill="#8bc34a" />
<rect x="352.5" y="60" width="117" height="40" fill="#f9a825" />
<rect x="469.5" y="60" width="220.5" height="40" fill="#c62828" />
<text x="201.75" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">A</text>
<text x="303" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B</text>
<text x="411" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">C</text>
<text x="579.75" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">D</text>
<rect x="150" y="120" width="157.5" height="40" fill="#2e7d32" />
<rect x="307.5" y="120" width="162" height="40" fill="#8bc34a" />
<rect x="469.5" y="120" width="175.5" height="40" fill="#f9a825" />
<rect x="645" y="120" width="45" height="40" fill="#c62828" />
<text x="228.75" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">A</text>
<text x="388.5" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B</text>
<text x="557.25" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">C</text>
<text x="667.5" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">D</text>
<rect x="150" y="180" width="63" height="40" fill="#2e7d32" />
<rect x="213" y="180" width="63" height="40" fill="#8bc34a" />
<rect x="276" y="180" width="76.5" height="40" fill="#f9a825" />
<rect x="352.5" y="180" width="337.5" height="40" fill="#c62828" />
<text x="181.5" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">A</text>
<text x="244.5" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B</text>
<text x="314.25" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">C</text>
<text x="521.25" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">D</text>
<rect x="150" y="240" width="103.5" height="40" fill="#2e7d32" />
<rect x="253.5" y="240" width="99" height="40" fill="#8bc34a" />
<rect x="352.5" y="240" width="117" height="40" fill="#f9a825" />
<rect x="469.5" y="240" width="220.5" height="40" fill="#c62828" />
<text x="201.75" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">A</text>
<text x="303" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B</text>
<text x="411" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">C</text>
<text x="579.75" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">D</text>
<line x1="150" y1="292" x2="690" y2="292" stroke="#333333" stroke-width="2" />
<line x1="150" y1="292" x2="150" y2="298" stroke="#333333" />
<line x1="240" y1="292" x2="240" y2="298" stroke="#333333" />
<line x1="330" y1="292" x2="330" y2="298" stroke="#333333" />
<line x1="420" y1="292" x2="420" y2="298" stroke="#333333" />
<line x1="510" y1="292" x2="510" y2="298" stroke="#333333" />
<line x1="600" y1="292" x2="600" y2="298" stroke="#333333" />
<line x1="690" y1="292" x2="690" y2="298" stroke="#333333" />
<text x="150" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<text x="240" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">2</text>
<text x="330" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">4</text>
<text x="420" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">6</text>
<text x="510" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">8</text>
<text x="600" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">10</text>
<text x="690" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">12</text>
<text x="420" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">Broadband RMS velocity (mm/s)</text>
</svg>

#### Criterion I: Magnitude

Criterion I assigns the maximum measured broadband velocity to a zone. It is the acceptance criterion for new or overhauled machines (target: Zone A, or at least Zone B) and the basis for long-term operation limits (Zone B acceptable, Zone C limited duration, Zone D avoid).

#### Criterion II: Change in Magnitude

Criterion II looks at change from a reference (baseline) value measured under comparable steady operating conditions. A change in broadband vibration of more than about 25% of the B/C boundary value, whether an increase or a decrease, is generally treated as significant, even if the absolute value is still inside Zone A or B:

$$|\Delta v|=|v_{now}-v_{ref}|>0.25\,v_{BC}$$

Decreases matter too. A sudden drop can signal a loosened sensor, a shifted resonance, or a developing crack that changes stiffness. The standard also provides for evaluating changes in the vibration amplitude of specified frequency components. The table of contents of the 2022 edition lists a clause on evaluation based on changes in vibration amplitude of specified frequency, which supports tracking running-speed and other discrete components separately from the broadband level. [ansi](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+20816-3-2022.pdf)

#### Operational Limits: Alarm and Trip

ISO 20816 guidance supports two operational limits:

- **ALARM**: a warning that a defined vibration level has been reached or a significant change has occurred, triggering investigation. A typical setting is the baseline plus 25% of the B/C boundary, and it generally should not exceed $1.25\,v_{BC}$.
- **TRIP**: the level beyond which continued operation risks damage, normally leading to automatic shutdown or immediate operator action. It is generally set within Zone C or D and should not exceed $1.25\,v_{CD}$.

$$v_{ALARM}\approx v_{base}+0.25\,v_{BC},\quad v_{ALARM}\le1.25\,v_{BC},\quad v_{TRIP}\le1.25\,v_{CD}$$

[Unverified: the 25% increment and 1.25 multipliers follow commonly cited guidance in this standards family. Confirm exact wording and applicability for the edition and machine type in use.] When no baseline exists (commissioning of a new machine), limits are set from experience with similar machines or from agreed values and refined as operating data accumulate.

#### Shaft Relative Vibration

For machines with fluid-film bearings, proximity probes measure shaft motion relative to the bearing, which is the quantity that governs bearing clearance consumption. The 2022 edition includes a normative annex for evaluating shaft relative vibration of coupled industrial machines. The zone boundaries for this quantity are speed-dependent displacements, expressed as peak-to-peak values in micrometres. In the formulation inherited from the shaft series, with $n$ in r/min: [ansi](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+20816-3-2022.pdf)

$$S_{A/B}=\frac{4800}{\sqrt{n}},\quad S_{B/C}=\frac{9000}{\sqrt{n}},\quad S_{C/D}=\frac{13200}{\sqrt{n}}\ \ [\mu\text{m pk-pk}]$$

[Unverified: coefficients reproduced from the ISO 7919-3 lineage. Verify against the current Annex B before use.]

**Example**: At $n=3000$ r/min, $\sqrt{n}\approx54.77$, giving boundaries of about $87.6$, $164.3$, and $241.0$ µm peak-to-peak.

Housing velocity and shaft displacement measure different things. Shaft vibration is more informative on machines with a massive casing and a light rotor, where little rotor motion reaches the housing. When both are measured, the more restrictive classification governs.

#### Worked Examples

**Example 1 (classification)**: A 132 kW motor-driven machine on a rigid foundation is Group 2, rigid. The highest reading across all points is $3.1\,\text{mm/s}$. Since $2.8<3.1\le4.5$, the machine is in Zone C: keep it running for a limited period and plan a corrective action.

**Example 2 (classification depends on group)**: The same $3.1\,\text{mm/s}$ reading on a 500 kW machine on a flexible support (Group 1, flexible) falls below the $3.5\,\text{mm/s}$ A/B boundary, so it is in Zone A. Identical readings can have opposite meanings, which is why group and support metadata must travel with every measurement.

**Example 3 (Criterion II)**: A Group 2, rigid machine has a baseline of $1.5\,\text{mm/s}$. The threshold change is $0.25\times2.8=0.70\,\text{mm/s}$. A new reading of $2.3\,\text{mm/s}$ is still Zone B, but the change of $0.8\,\text{mm/s}$ exceeds $0.70$, so the change is significant and warrants investigation. A starting ALARM would be $1.5+0.7=2.2\,\text{mm/s}$, which is below the cap of $1.25\times2.8=3.5\,\text{mm/s}$.

---

### Related Severity Criteria

#### Balance Quality

Residual unbalance limits express how much vibration a rotor produces from mass eccentricity. With balance quality grade $G$ (mm/s, e.g., G2.5 or G6.3) and rotational speed $n$ (r/min), the permissible specific unbalance (eccentricity) is:

$$e_{per}=\frac{1000\,G}{\omega}\approx\frac{9549\,G}{n}\ \ [\text{g·mm/kg}]$$

**Example**: A rotor at $n=3000$ r/min with grade G6.3 has $e_{per}\approx9549\times6.3/3000\approx20.1\,\text{g·mm/kg}$. Balance grade governs workshop balancing and acceptance, whereas ISO 20816 housing limits govern in-situ operation. A rotor balanced to its grade can still show high field vibration from misalignment, soft foot, or resonance.

#### Electric Motor Factory Limits

IEC 60034-14 applies to machines tested under free suspension in the factory, with grades A (normal) and B (reduced vibration) and limits that depend on shaft height. In-situ evaluation of the installed motor uses ISO 20816-3 instead. The two are not interchangeable, because installation changes the dynamic stiffness and mass. [Unverified: numeric limit tables vary by edition, so consult the current standard.]

#### Bearing Condition

No ISO zone table exists for rolling bearing defects. Early bearing damage produces low-energy, high-frequency impacts that barely change the 10 to 1000 Hz velocity level. Practical programs therefore use acceleration, envelope spectrum, and spectral kurtosis indicators, with limits derived from baselines, vendor guidance, or trend behavior rather than from a universal standard.

---

### From Severity to Health Assessment

#### Layered Processing Model

ISO 13374 and the MIMOSA OSA-CBM framework describe condition monitoring as six functional layers. Severity evaluation sits mainly in State Detection and Health Assessment.

| Layer | Function | Severity-related task |
| --- | --- | --- |
| Data Acquisition | Sensing and digitization | Accelerometer or proximity probe, anti-aliasing, sampling |
| Data Manipulation | Signal processing and feature extraction | Band-limited velocity RMS, order amplitudes, envelope features |
| State Detection | Compare features with baselines and limits | Zone assignment, Criterion II, alarm checks |
| Health Assessment | Diagnose faults and rate component health | Fault identification, health index, severity of each fault |
| Prognostics Assessment | Project future state | Time-to-threshold, remaining useful life |
| Advisory Generation | Recommend action | Work order, derating, shutdown advice |

#### Assessment Workflow

```mermaid
flowchart TD
    A["Acquire vibration + speed + load + temperature"] --> B["Validate signal: sensor health, clipping, bias voltage"]
    B --> C["Tag operating regime"]
    C --> D["Compute broadband velocity RMS in 10-1000 Hz band"]
    D --> E["Classify: machine group + support class"]
    E --> F["Criterion I: zone A/B/C/D"]
    D --> G["Criterion II: change vs regime baseline"]
    D --> H["Spectral and envelope indicators"]
    F --> I["Aggregate into health index"]
    G --> I
    H --> I
    I --> J["Apply asset criticality and trend / time-to-threshold"]
    J --> K{"Decision"}
    K -->|"Healthy"| L["Continue, routine monitoring"]
    K -->|"Watch"| M["Increase sampling, diagnose"]
    K -->|"Plan"| N["Schedule maintenance in next window"]
    K -->|"Act"| O["Derate or stop, immediate work order"]
```

#### Zone-Normalized Severity Score

To combine velocity with other indicators, map the measured value onto a continuous score $s\in[0,1]$ by piecewise-linear interpolation through the zone boundaries:

$$s(v)=\text{interp}\big(v;\ [0,\,v_{AB},\,v_{BC},\,v_{CD},\,1.5\,v_{CD}],\ [0,\,0.25,\,0.5,\,0.75,\,1]\big)$$

This keeps the standard's boundaries at fixed score levels: A/B at 0.25, B/C at 0.50, and C/D at 0.75. The extension to $1.5\,v_{CD}$ is a design choice for the saturation point, not part of any standard.

#### Multi-Indicator Health Index

Define for each indicator $i$ (velocity, bearing envelope amplitude, kurtosis, temperature rise, and so on) a normalized deterioration score from a healthy reference $x_{ref,i}$ to a limit $x_{lim,i}$:

$$s_i=\min\!\left(1,\max\!\left(0,\frac{x_i-x_{ref,i}}{x_{lim,i}-x_{ref,i}}\right)\right)$$

Combine with a weighted power mean, with weights $\tilde w_i$ summing to one:

$$HI=100\left(1-\Big(\sum_i\tilde w_i\,s_i^{\,p}\Big)^{1/p}\right)$$

A larger $p$ (typically 3 to 6) makes the aggregate respond to the worst indicator, so a single severe fault is not diluted by many healthy indicators. As $p\to\infty$ the aggregate becomes the maximum. Weights and exponents are design parameters to be tuned against failure history. Treat the index as a ranking and triage tool rather than a physical measurement.

Illustrative decision bands (site-specific policy, not from a standard):

| Health index | State | Typical response |
| --- | --- | --- |
| 85 to 100 | Healthy | Routine monitoring |
| 60 to 85 | Watch | Increase measurement frequency, run diagnostics |
| 30 to 60 | Degraded | Plan corrective maintenance in an upcoming window |
| 0 to 30 | Critical | Immediate action, derate or stop |

#### Criticality and Response

Severity alone does not set priority. A Zone C reading on a spared, non-critical fan is less urgent than a Zone B rise on a single-train compressor.

| Asset criticality | Zone C response | Zone D response |
| --- | --- | --- |
| High (single point of failure, safety or production critical) | Immediate diagnosis, prepare shutdown window, mobilize parts | Shutdown unless risk accepted by authority |
| Medium | Diagnose within days, schedule repair | Stop at earliest safe point |
| Low (redundant, run-to-failure acceptable) | Log and schedule opportunistically | Stop and repair |

#### Trend and Time-to-Threshold

For degradation that grows roughly exponentially, fit $v(t)=a\,e^{bt}$ by linear regression of $\ln v$ against time. The predicted time to reach threshold $v_{th}$ is:

$$t_{th}=\frac{\ln v_{th}-\ln a}{b}$$

Remaining time is $t_{th}-t_{now}$. The estimate has wide uncertainty because real degradation is non-monotonic and regime-dependent. Report a range, not a point.

The P-F interval (time between detectable potential failure P and functional failure F) bounds how often inspection must occur. A common reliability-centered maintenance rule is an inspection interval of about half the P-F interval:

$$I\le\frac{PF}{2},\qquad PF-I>T_{plan}$$

where $T_{plan}$ is the time needed to plan and execute the repair. Indicators that detect faults earlier (envelope, acceleration) widen the P-F interval and allow longer planning lead times than overall velocity alone.

#### Statistical Baselines and Smoothing

Static zone limits can be complemented by regime-specific statistical limits:

$$A_{alarm}=\mu_{regime}+k\,\sigma_{regime},\qquad k\approx3$$

An exponentially weighted moving average smooths noisy readings while remaining responsive to drift:

$$z_t=\lambda x_t+(1-\lambda)z_{t-1},\qquad 0<\lambda\le1$$

Use the more restrictive of the static (standards-based) and statistical limits where both exist, and document which one triggered.

---

### Python Implementation

The reference implementation computes band-limited velocity from acceleration, classifies it with ISO 20816-3 style zones, applies Criterion II, derives operational limits, builds a health index, and estimates time-to-threshold. Numerical results depend on library versions, sensor calibration, and signal content.

**Example**

```python
import numpy as np
from scipy import signal
from scipy.integrate import trapezoid

G_ACC = 9.80665  # m/s^2 per g

# Zone limits (A/B, B/C, C/D) in mm/s RMS, ISO 20816-3 style table.
# Confirm against the licensed standard before operational use.
ZONE_LIMITS = {
    ("G1", "rigid"):    (2.3, 4.5, 7.1),
    ("G1", "flexible"): (3.5, 7.1, 11.0),
    ("G2", "rigid"):    (1.4, 2.8, 4.5),
    ("G2", "flexible"): (2.3, 4.5, 7.1),
}

def broadband_velocity_rms(acc_g, fs, band=(10.0, 1000.0), df=1.0):
    """Band-limited velocity RMS (mm/s) from acceleration (g) via Welch PSD.
    v_rms^2 = integral of S_aa(f) / (2*pi*f)^2 over the band."""
    a = (np.asarray(acc_g, float) - np.mean(acc_g)) * G_ACC          # m/s^2
    nperseg = int(min(len(a), round(fs / df)))
    f, Saa = signal.welch(a, fs, window="hann", nperseg=nperseg,
                          noverlap=nperseg // 2, scaling="density")
    m = (f >= band[0]) & (f <= band[1])
    Svv = Saa[m] / (2 * np.pi * f[m]) ** 2                            # (m/s)^2/Hz
    return 1000.0 * np.sqrt(trapezoid(Svv, f[m]))                     # mm/s

def classify_zone(v_rms, group, support):
    ab, bc, cd = ZONE_LIMITS[(group, support)]
    if v_rms <= ab: return "A"
    if v_rms <= bc: return "B"
    if v_rms <= cd: return "C"
    return "D"

def zone_score(v_rms, group, support):
    """Continuous 0..1 severity score through zone boundaries."""
    ab, bc, cd = ZONE_LIMITS[(group, support)]
    return float(np.interp(v_rms, [0, ab, bc, cd, 1.5 * cd],
                                  [0, 0.25, 0.5, 0.75, 1.0]))

def significant_change(v_now, v_ref, group, support, frac=0.25):
    """Criterion II style check: |change| > frac * B/C boundary."""
    bc = ZONE_LIMITS[(group, support)][1]
    delta = v_now - v_ref
    return abs(delta) > frac * bc, delta

def operational_limits(baseline, group, support):
    """ALARM = baseline + 25% of B/C, capped at 1.25*B/C. TRIP cap = 1.25*C/D."""
    _, bc, cd = ZONE_LIMITS[(group, support)]
    alarm = min(baseline + 0.25 * bc, 1.25 * bc)
    trip_cap = 1.25 * cd
    return alarm, trip_cap

def health_index(features, refs, limits, weights, p=4):
    s = {k: float(np.clip((features[k] - refs[k]) / (limits[k] - refs[k]), 0, 1))
         for k in features}
    wsum = sum(weights[k] for k in s)
    agg = (sum(weights[k] * s[k] ** p for k in s) / wsum) ** (1.0 / p)
    return 100.0 * (1.0 - agg), s

def time_to_threshold(t_days, y, threshold, model="exp"):
    t = np.asarray(t_days, float); y = np.asarray(y, float)
    if model == "exp":
        b, ln_a = np.polyfit(t, np.log(y), 1)
        if b <= 0: return np.inf
        t_hit = (np.log(threshold) - ln_a) / b
    else:
        b, a = np.polyfit(t, y, 1)
        if b <= 0: return np.inf
        t_hit = (threshold - a) / b
    return max(0.0, t_hit - t[-1])

# ------------------------------ Demonstration ------------------------------
fs = 5120
t = np.arange(0, 20, 1 / fs)
rng = np.random.default_rng(0)
f0, v_pk = 30.0, 3.0e-3                                  # 30 Hz, 3 mm/s peak
acc_g = (2 * np.pi * f0 * v_pk * np.sin(2 * np.pi * f0 * t)) / G_ACC \
        + 0.002 * rng.standard_normal(t.size)

v = broadband_velocity_rms(acc_g, fs)
print(f"velocity RMS = {v:.2f} mm/s")
for grp in ("G1", "G2"):
    print(grp, "rigid ->", classify_zone(v, grp, "rigid"),
          f"score={zone_score(v, grp, 'rigid'):.2f}")

print("Criterion II:", significant_change(2.3, 1.5, "G2", "rigid"))
print("ALARM, TRIP cap:", operational_limits(1.5, "G2", "rigid"))

hi, s = health_index(
    features={"vel_rms": 2.1, "env_bpfo": 0.011, "kurtosis": 3.9},
    refs={"vel_rms": 0.8, "env_bpfo": 0.002, "kurtosis": 3.0},
    limits={"vel_rms": 4.5, "env_bpfo": 0.05, "kurtosis": 8.0},
    weights={"vel_rms": 0.5, "env_bpfo": 0.3, "kurtosis": 0.2})
print(f"HI = {hi:.1f}")

days = np.arange(0, 70, 7)
vel = 1.0 * np.exp(0.012 * days)
print("days to B/C (2.8 mm/s):", round(time_to_threshold(days, vel, 2.8), 1))
```

**Output**

Expected qualitative results (exact digits vary with versions and seed):

- Velocity RMS near $2.1\,\text{mm/s}$, which equals $3.0/\sqrt{2}$ for the 30 Hz sinusoid. The added broadband noise contributes a negligible amount.
- For the same signal, Group 1 rigid classifies as Zone A (below $2.3$) and Group 2 rigid as Zone B (between $1.4$ and $2.8$). The zone score is about $0.23$ for Group 1 and about $0.40$ for Group 2.
- Criterion II returns `True` with a change of about $0.8\,\text{mm/s}$, which exceeds the $0.70\,\text{mm/s}$ threshold.
- ALARM is about $2.2\,\text{mm/s}$, and the TRIP cap is about $5.6\,\text{mm/s}$.
- Health index near $70$ (Watch band), driven mostly by the velocity indicator.
- Time to the B/C threshold of about $23$ days for the noise-free exponential trend. Real data would give a wider uncertainty range.

---

### Industry 4.0 Integration

#### Edge-to-Enterprise Flow

```mermaid
flowchart LR
    subgraph Field["Field"]
        S["Accelerometer / proximity probe"] --> DAQ["DAQ / smart sensor"]
        PLC["PLC: speed, load, state"] --> EDGE
    end
    subgraph Edge["Edge"]
        DAQ --> EDGE["Velocity RMS, zone, Criterion II, features"]
        EDGE --> RULES["Local alarm logic with hysteresis"]
    end
    subgraph Platform["Platform"]
        EDGE -->|"MQTT / OPC UA"| TS["Time-series DB + waveform store"]
        TS --> HI["Health index + trend + RUL models"]
        TS --> DT["Digital twin / asset registry"]
    end
    subgraph Enterprise["Enterprise"]
        HI --> CMMS["CMMS / EAM work orders"]
        DT --> DASH["Dashboards, reliability reports"]
    end
    RULES -->|"Trip signal via protection system"| PLC
```

Protective trips remain in a dedicated machinery protection system (for example, one designed to API 670 practice) with hardwired or certified logic. The Industry 4.0 layer advises and records, and does not replace safety-rated protection.

#### Design Principles

- **Carry classification metadata with each record**: group, support class, evaluation band, standard edition, measurement point, and direction. Without them a platform cannot interpret a velocity value.
- **Compute severity at the edge** with documented algorithms, so values from different vendors are comparable. Publish the evaluation band and detector type.
- **Tag operating regimes** (speed, load, temperature) from the control system. Compare readings only within the same regime and update baselines after repairs.
- **Version the limit tables**, because standards are revised. Record which edition produced each alarm.
- **Keep waveforms for diagnosis**: retain raw bursts around alarms and at scheduled intervals, and keep features long-term.
- **Secure the data path**: authenticate and encrypt sensor-to-platform links, segment OT networks, and sign firmware.

**Example**: An edge payload published over MQTT:

```json
{
  "asset_id": "comp-C204",
  "measurement_point": "DE-bearing",
  "direction": "radial-horizontal",
  "timestamp": "2026-10-24T08:15:00Z",
  "standard_ref": "ISO 20816-3:2022",
  "classification": { "group": "G2", "support": "rigid", "criticality": "high" },
  "acquisition": { "fs_hz": 5120, "band_hz": [10, 1000], "detector": "true_rms" },
  "operating_state": { "speed_rpm": 1790, "load_pct": 82, "regime": "full_load" },
  "severity": {
    "vel_rms_mm_s": 2.3,
    "zone": "B",
    "zone_score": 0.45,
    "baseline_mm_s": 1.5,
    "criterion_ii_significant": true
  },
  "limits": { "alarm_mm_s": 2.2, "trip_mm_s": 4.5, "table_version": "2026-01" },
  "health_index": 71.4,
  "waveform_ref": "s3://cm-waveforms/comp-C204/2026-10-24T08-15-00Z.bin"
}
```

#### Alarm State Logic

Raw threshold crossings produce chatter near limits. Use hysteresis, minimum dwell time, and m-of-n voting:

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Alert : "Zone B plus significant change, or trend slope above limit"
    Alert --> Normal : "Below release level for dwell time"
    Alert --> Alarm : "Velocity above ALARM for m of n readings"
    Alarm --> Alert : "Below ALARM minus hysteresis"
    Alarm --> Trip : "Velocity above TRIP via protection system"
    Trip --> Alarm : "Operator reset after inspection"
```

Typical practices: require 2 of 3 consecutive readings before raising an alarm, release at about 90% of the alarm value, and suppress alarms during start-up, coast-down, and load transitions. These values are site choices, and behavior varies with the process and sensor noise.

#### Mapping Zones to Maintenance Actions

| Zone and condition | System action | Maintenance action |
| --- | --- | --- |
| A | Log | None |
| B, stable | Log, normal trend | Routine route |
| B, significant change or rising trend | Alert event | Diagnose: spectrum, envelope, phase |
| C | Alarm event, notify reliability engineer | Plan repair, reduce load if permitted, increase monitoring |
| D | Trip request, escalate | Stop, inspect, repair before restart |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Wrong group or support class | Limits off by 50% or more | Verify power, shaft height, and natural frequency in each direction |
| Using peak × 0.707 for RMS | Wrong severity for non-sinusoidal signals | Use true RMS over the evaluation band |
| Low-frequency drift from integration | Inflated velocity values | Band-limited frequency-domain integration, correct high-pass behavior |
| Wrong evaluation band | Missing running-speed components on slow machines | Extend lower cutoff for low speeds |
| Measuring during transients | Meaningless zone assignment | Evaluate at steady state, tag operating regime |
| Comparing different regimes | False alarms or missed changes | Regime-specific baselines |
| Treating zones as diagnoses | Wrong repair | Follow with spectral and phase analysis |
| Relying only on overall velocity | Late detection of bearing and gear faults | Add acceleration, envelope, and order features |
| Ignoring sensor and mounting uncertainty | Borderline misclassification | Add hysteresis, treat values within measurement uncertainty as borderline |
| Static thresholds never revisited | Alarms drift out of relevance after repairs or retrofits | Reset baselines after maintenance, review limits periodically |
| Using outdated limit tables | Non-compliance, wrong thresholds | Version limit tables by standard edition |
| Hard shutdown from analytics output | Safety and availability risk | Keep trips in the certified protection layer |

**Workflow Checklist**

1. Identify the applicable standard part and edition for the machine type, size, and speed range.
2. Classify the machine group and support class per direction, and document the evidence.
3. Define measurement points, directions, sensor type, mounting, evaluation band, and detector.
4. Record commissioning baselines in Zone A or B under defined regimes.
5. Set ALARM and TRIP within the standard's guidance and agree on them with operations.
6. Implement edge computation, metadata, and alarm logic with hysteresis.
7. Add complementary indicators (acceleration, envelope, orders) and a health index.
8. Link zones and health states to maintenance actions and criticality.
9. Review alarms, false positives, and misses. Update baselines after repairs and re-check against the current standard edition.

**Conclusion**

Vibration severity standards give condition monitoring a shared, defensible yardstick: broadband RMS velocity or shaft displacement, mapped to zones A to D by machine group and support stiffness, with Criterion II covering change from baseline. They do not diagnose faults and they do not detect every failure mode early. A practical health assessment therefore layers standards-based severity with spectral and envelope indicators, regime-aware baselines, criticality, and trend-based prognosis, and delivers the result through edge analytics, interoperable data models, and maintenance workflows. Limits, band definitions, and edition status should be verified against the current licensed standards for each machine.

**Related Topics**

- Machinery protection systems: API 670 architecture, voting logic, and alarm/trip design
- Rotor balancing and balance quality grades under ISO 21940
- Shaft relative vibration, orbit analysis, and fluid-film bearing diagnostics
- Rolling bearing and gearbox severity indicators and envelope-based alarms
- Run-up and coast-down evaluation, Bode and Campbell plots, and resonance assessment
- Remaining useful life estimation and degradation modeling
- Reliability-centered maintenance, P-F interval analysis, and criticality assessment
- Asset health indices and risk-based maintenance prioritization
- OPC UA information models and MQTT payload design for condition monitoring
- Vibration analyst qualification and program governance (ISO 18436-2, ISO 17359)