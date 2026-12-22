## Exercise Physiology


### Overview

**Exercise physiology** studies how the body's organ systems respond to a single bout of physical activity (**acute responses**) and how they adapt to repeated bouts over weeks to years (**chronic adaptations**). It integrates muscle bioenergetics, cardiovascular and respiratory function, endocrine and metabolic regulation, thermoregulation, and neural control. Skeletal muscle is the effector tissue, and every other system supports or responds to its energy demand.

**Key Points**

- Muscle contraction is powered by ATP, which is resupplied by three coupled energy systems: the phosphagen (ATP-PCr) system, anaerobic glycolysis, and oxidative phosphorylation.
- Oxygen uptake ($\dot{V}O_2$) rises with exercise intensity until a plateau or peak ($\dot{V}O_{2\max}$), which is limited mainly by the oxygen delivery capacity of the cardiovascular system and also by muscle oxygen extraction.
- Cardiac output increases through both heart rate and stroke volume, while blood flow is redistributed toward working muscle and skin.
- Training adaptations are specific to the type, intensity, and volume of exercise (the **specificity principle**).
- Fuel selection shifts from fat toward carbohydrate as intensity increases.
- Heat production can rise 10-20 fold above rest, so thermoregulation (sweating, skin blood flow) is a major limiter of performance in warm conditions.
- Fatigue is multifactorial, with central (nervous system) and peripheral (muscle) components.

### Skeletal Muscle Bioenergetics

#### ATP as the Immediate Energy Currency

Resting muscle contains only a few millimoles of ATP per kilogram (roughly 5-8 mmol/kg wet weight, approximate), enough for a few seconds of maximal contraction. ATP must therefore be resynthesized continuously from ADP and inorganic phosphate ($P_i$).

$$\text{ATP} + \text{H}_2\text{O} \rightarrow \text{ADP} + P_i + \text{energy}$$

The free energy of ATP hydrolysis in cells is on the order of $-50$ to $-60$ kJ/mol under physiological conditions (varies with metabolite concentrations).

#### The Three Energy Systems

| System | Substrate | Pathway location | ATP yield | Power output | Capacity (duration) | Typical activity |
| --- | --- | --- | --- | --- | --- | --- |
| Phosphagen (ATP-PCr) | Phosphocreatine (PCr) | Cytosol | 1 ATP per PCr | Highest | About 5-10 s of maximal effort | Sprint start, jump, throw |
| Anaerobic glycolysis | Glucose, glycogen | Cytosol | 2 ATP per glucose (3 per glycosyl unit from glycogen) | High | About 10 s to 2 min | 400-800 m run, repeated sprints |
| Oxidative phosphorylation | Carbohydrate, fat, (protein) | Mitochondria | About 30-32 ATP per glucose (approximate); more per fatty acid | Lower | Hours | Endurance activity |

All three systems operate simultaneously, and their relative contributions depend on intensity and duration rather than switching on and off.

#### Phosphagen System

The creatine kinase reaction regenerates ATP rapidly:

$$\text{PCr} + \text{ADP} + \text{H}^+ \;\overset{\text{creatine kinase}}{\longleftrightarrow}\; \text{Cr} + \text{ATP}$$

Muscle PCr stores are about 3-4 times larger than ATP stores. PCr depletes within seconds during maximal effort and recovers with a half-time of roughly 20-60 seconds after exercise, in an oxygen-dependent manner. Creatine supplementation can modestly raise muscle total creatine and improve repeated high-intensity performance in many studies, with responses varying among individuals.

The **adenylate kinase** reaction ($2\,\text{ADP} \leftrightarrow \text{ATP} + \text{AMP}$) provides additional ATP in extreme demand, and the resulting AMP activates AMPK and stimulates glycolysis.

#### Anaerobic Glycolysis

Glycolysis converts glucose to pyruvate in the cytosol. When pyruvate production outpaces mitochondrial uptake and oxidation, pyruvate is reduced to lactate by lactate dehydrogenase (LDH), regenerating $\text{NAD}^+$:

$$\text{Pyruvate} + \text{NADH} + \text{H}^+ \;\overset{\text{LDH}}{\longrightarrow}\; \text{Lactate} + \text{NAD}^+$$

Key points:

- Lactate is not simply a waste product. It is also a fuel and gluconeogenic precursor, shuttled between fibers and tissues (the **lactate shuttle**) and used by the heart, slow-twitch fibers, and the liver (Cori cycle).
- The fatigue-related acidosis during intense exercise is linked to proton accumulation and other factors (such as $P_i$ and ion disturbances); the causal role of lactate and protons in fatigue is more complex than the older "lactic acid" explanation suggested.
- Rate-limiting enzymes include **phosphofructokinase-1 (PFK-1)** and glycogen phosphorylase.

#### Oxidative Phosphorylation

Pyruvate (from carbohydrate) and acetyl-CoA (from fatty acid $\beta$-oxidation) enter the citric acid cycle in mitochondria. The electron transport chain uses $\text{NADH}$ and $\text{FADH}_2$ to pump protons, and ATP synthase uses the proton gradient to make ATP.

$$\text{C}_6\text{H}_{12}\text{O}_6 + 6\,\text{O}_2 \rightarrow 6\,\text{CO}_2 + 6\,\text{H}_2\text{O}$$

| Fuel | Approx. ATP per molecule | Oxygen cost (ATP per O atom, relative) | Note |
| --- | --- | --- | --- |
| Glucose | About 30-32 | Higher ATP yield per $O_2$ | More efficient per liter of $O_2$ |
| Palmitate (16:0 fatty acid) | About 104-106 | Lower ATP yield per $O_2$ | Energy-dense but needs more $O_2$ per ATP |

Approximate ATP yields vary depending on assumed P/O ratios.

```mermaid
flowchart TD
    A["Muscle contraction demands ATP"] --> B["Phosphagen system: PCr + ADP -> ATP + Cr"]
    A --> C["Anaerobic glycolysis: glucose/glycogen -> pyruvate -> lactate"]
    A --> D["Oxidative phosphorylation in mitochondria"]
    D --> E["Carbohydrate: pyruvate -> acetyl-CoA"]
    D --> F["Fat: beta-oxidation -> acetyl-CoA"]
    E --> G["Citric acid cycle -> NADH, FADH2"]
    F --> G
    G --> H["Electron transport chain and ATP synthase"]
    H --> I["ATP resynthesis"]
    B --> I
    C --> I
```

(svg_diagram) Relative Contribution of Energy Systems Over Time

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="640" height="360" fill="`#ffffff`" />

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Energy System Contribution Over Time, Schematic (svg_diagram)</text>

<line x1="70" y1="300" x2="600" y2="300" stroke="#444" stroke-width="2" />

<line x1="70" y1="50" x2="70" y2="300" stroke="#444" stroke-width="2" />

<text x="28" y="175" text-anchor="middle" font-size="13" fill="#222" transform="rotate(-90 28 175)">Relative contribution (%)</text>

<text x="335" y="340" text-anchor="middle" font-size="13" fill="#222">Duration of maximal effort (log-like scale, seconds to minutes)</text>



<path d="M75 70 Q150 90 220 200 Q260 260 330 298" fill="none" stroke="#b33" stroke-width="3" />



<path d="M75 290 Q180 150 280 95 Q380 100 460 190 Q520 250 590 285" fill="none" stroke="`#d9822b`" stroke-width="3" />



<path d="M75 298 Q250 290 340 240 Q440 150 520 100 Q570 70 595 65" fill="none" stroke="`#2a8a4a`" stroke-width="3" />

<g font-size="13">

<line x1="420" y1="60" x2="450" y2="60" stroke="#b33" stroke-width="3" />

<text x="458" y="65" fill="#222">Phosphagen</text>

<line x1="420" y1="82" x2="450" y2="82" stroke="`#d9822b`" stroke-width="3" />

<text x="458" y="87" fill="#222">Glycolytic</text>

<line x1="420" y1="104" x2="450" y2="104" stroke="`#2a8a4a`" stroke-width="3" />

<text x="458" y="109" fill="#222">Oxidative</text>

</g>

</svg>

The SVG is a schematic of the general pattern: phosphagen dominates the first seconds, glycolysis peaks in the tens of seconds to about 2 minutes, and oxidative metabolism dominates beyond roughly 2-3 minutes. Exact crossover times depend on the individual and the task.

#### Oxygen Deficit, EPOC, and Kinetics

At the start of exercise, $\dot{V}O_2$ rises exponentially toward a steady state over about 1-3 minutes (the **on-kinetics**), with the lag filled by anaerobic ATP production. The shortfall is the **oxygen deficit**. After exercise, $\dot{V}O_2$ remains elevated above resting values, termed **excess post-exercise oxygen consumption (EPOC)**, reflecting PCr resynthesis, restoration of $O_2$ stores, elevated temperature, hormonal effects, and lactate processing.

$$\dot{V}O_2(t) = \dot{V}O_{2,\text{ss}}\left(1 - e^{-t/\tau}\right)$$

where $\tau$ is the time constant (often about 20-40 s in healthy young adults at moderate intensity, shorter in trained individuals).

**Example**

A person starts cycling at a constant moderate load with steady-state $\dot{V}O_2 = 2.0$ L/min and $\tau = 30$ s. Estimate $\dot{V}O_2$ at $t = 60$ s and the oxygen deficit over a long period.

$$\dot{V}O_2(60) = 2.0\left(1 - e^{-2}\right) = 2.0 \times 0.865 = 1.73\ \text{L/min}$$

The oxygen deficit equals $\dot{V}O_{2,\text{ss}} \times \tau$ for a mono-exponential rise:

$$\text{Deficit} = 2.0\ \text{L/min} \times 0.5\ \text{min} = 1.0\ \text{L}$$

**Output**

After 60 s the person is at about 87% of steady state (1.73 L/min), and the oxygen deficit is about 1.0 L. A trained person with a faster $\tau$ (say 20 s) would incur a smaller deficit ($2.0 \times 0.333 = 0.67$ L), illustrating faster aerobic activation after training.

### Fuel Utilization

#### Energy Stores

| Store | Approximate amount (70 kg adult) | Energy content (approximate) |
| --- | --- | --- |
| Muscle ATP + PCr | About 0.1-0.2 mol combined | Few seconds of maximal work |
| Muscle glycogen | About 300-500 g | About 1200-2000 kcal (only about 1500 kcal available locally to muscle) |
| Liver glycogen | About 80-100 g | About 320-400 kcal |
| Blood glucose | About 5 g | About 20 kcal |
| Intramuscular triglyceride | About 300 g (varies with training) | About 2700 kcal |
| Adipose triglyceride | About 10-15 kg (varies widely) | About 90,000-135,000 kcal |

(Approximate; values vary substantially with training, diet, and body composition.)

#### Substrate Use and Intensity

| Intensity | Dominant fuel | Notes |
| --- | --- | --- |
| Rest | Mainly fat (about 50-60% of energy) | Plasma fatty acids |
| Low (about 25% $\dot{V}O_{2\max}$) | Plasma free fatty acids | High fat share |
| Moderate (about 65% $\dot{V}O_{2\max}$) | Mix of muscle glycogen, intramuscular triglyceride, plasma fatty acids | Peak absolute fat oxidation commonly occurs around 45-65% $\dot{V}O_{2\max}$ in trained persons (varies) |
| High (above about 85% $\dot{V}O_{2\max}$) | Mainly carbohydrate (muscle glycogen, blood glucose) | Catecholamines stimulate glycogenolysis |

This is the "crossover concept" of substrate use. Training shifts the crossover to higher intensities and increases fat oxidation at a given submaximal workload (sparing glycogen).

#### Respiratory Exchange Ratio

$$\text{RER} = \frac{\dot{V}CO_2}{\dot{V}O_2}$$

| RER | Interpretation |
| --- | --- |
| About 0.70 | Almost pure fat oxidation |
| About 0.85 | Mixed fuel |
| About 1.00 | Almost pure carbohydrate oxidation |
| Above 1.0 | Extra $CO_2$ from bicarbonate buffering of acids and hyperventilation (not a pure fuel measure) |

**Example**

During steady-state cycling, a subject has $\dot{V}O_2 = 2.50$ L/min and $\dot{V}CO_2 = 2.15$ L/min. Estimate the fuel mix and energy expenditure (use about 4.86 kcal per L $O_2$ at RER 0.86, approximate).

$$\text{RER} = \frac{2.15}{2.50} = 0.86$$

An RER of 0.86 corresponds to roughly 50% of energy from carbohydrate and 50% from fat (approximate, from standard non-protein RQ tables).

$$\text{Energy rate} \approx 2.50\ \text{L/min} \times 4.86\ \text{kcal/L} \approx 12.2\ \text{kcal/min}$$

**Output**

The energy expenditure is about 12 kcal/min (about 51 kJ/min, or roughly 850 W of metabolic power). With mechanical efficiency of about 22% (typical for cycling), the mechanical power output would be about 185 W.

#### Glycogen Depletion and Carbohydrate Intake

Prolonged exercise (more than roughly 90-120 min at moderate-high intensity) can deplete muscle and liver glycogen and is associated with the sudden fatigue known as "hitting the wall" in running. Carbohydrate ingestion during exercise (commonly recommended ranges of about 30-90 g/h depending on duration, with multiple transportable carbohydrates allowing higher rates) helps maintain blood glucose and carbohydrate oxidation. Recommendations vary with sport and individual tolerance.

### Cardiovascular Responses

#### Cardiac Output

$$\dot{Q} = HR \times SV$$

where $\dot{Q}$ is cardiac output, $HR$ is heart rate, and $SV$ is stroke volume.

| Variable | Rest | Maximal exercise (untrained) | Maximal exercise (elite endurance) |
| --- | --- | --- | --- |
| Heart rate (beats/min) | About 60-80 | About 190-200 (young adult) | Similar to untrained (not higher) |
| Stroke volume (mL) | About 70-80 | About 100-120 | Up to about 150-200 |
| Cardiac output (L/min) | About 5 | About 20-25 | About 30-40 |

Stroke volume rises with intensity, plateauing at about 40-60% of $\dot{V}O_{2\max}$ in many untrained individuals, whereas elite endurance athletes can continue to increase it (reported in some studies; the extent varies).

**Estimating maximal heart rate**: a common population-level estimate is $HR_{\max} \approx 220 - \text{age}$, though individual variability is large (a standard deviation of about 10-12 beats/min). An alternative regression is $HR_{\max} \approx 208 - 0.7 \times \text{age}$ (Tanaka et al.). These are estimates and not substitutes for measured values.

#### Regulation of Heart Rate and Stroke Volume

- **Heart rate** increases initially by vagal withdrawal (to about 100 beats/min), then by sympathetic activation and circulating catecholamines.
- **Central command** (motor cortex) and the **exercise pressor reflex** (muscle mechano- and metaboreceptors) contribute to the early autonomic response.
- **Stroke volume** increases through greater venous return (muscle pump, venoconstriction, respiratory pump), the **Frank-Starling mechanism**, and enhanced contractility from sympathetic stimulation.

#### Blood Flow Redistribution

| Tissue | Rest (% of cardiac output, approximate) | Heavy exercise (% of cardiac output, approximate) |
| --- | --- | --- |
| Skeletal muscle | 15-20% | 80-85% |
| Splanchnic (gut and liver) | About 25% | About 3-5% |
| Kidneys | About 20% | About 1-3% |
| Skin | About 5% | Up to about 10% or more during heat stress, lower during maximal intensity |
| Brain | About 15% | About 3-4% (absolute flow is maintained or rises slightly) |
| Heart | About 4-5% | About 4-5% (absolute flow rises several-fold) |

Local metabolic vasodilators (adenosine, $K^+$, $H^+$, nitric oxide, prostaglandins, ATP released from red cells) increase muscle perfusion, while sympathetic vasoconstriction in inactive tissues redirects flow (**functional sympatholysis** blunts vasoconstriction in active muscle).

#### Blood Pressure

- **Systolic blood pressure** rises with dynamic exercise intensity (commonly to 180-220 mmHg at maximal effort in healthy adults).
- **Diastolic blood pressure** stays about the same or declines slightly because of vasodilation in working muscle.
- **Mean arterial pressure** (MAP) is approximately $MAP \approx \dot{Q} \times TPR$, where $TPR$ is total peripheral resistance (which falls substantially in exercise).
- **Static (isometric) exercise** and heavy resistance exercise produce a greater pressor response, especially when combined with the Valsalva maneuver.

### Respiratory Responses

#### Ventilation

$$\dot{V}_E = f \times V_T$$

where $\dot{V}_E$ is minute ventilation, $f$ is breathing frequency, and $V_T$ is tidal volume. Rest ventilation is about 5-8 L/min, and maximal exercise ventilation reaches roughly 100-180 L/min in healthy adults (and over 200 L/min in some large elite endurance athletes).

At low and moderate intensities, tidal volume rises first, followed by frequency at higher intensities. Ventilation is regulated by feedforward central command, feedback from muscle afferents, and chemoreceptors (arterial $PCO_2$, $pH$, $K^+$). In healthy individuals, arterial $PO_2$ and $PCO_2$ remain near resting values during moderate exercise (arterial $PCO_2$ falls during heavy exercise because of hyperventilation).

#### Ventilatory Thresholds

| Threshold | Descriptor | Features |
| --- | --- | --- |
| First ventilatory threshold (VT1, also called gas exchange threshold) | Departure of $\dot{V}CO_2$ from linearity with $\dot{V}O_2$; first rise in $\dot{V}_E/\dot{V}O_2$ | Marks upper limit of "moderate" domain |
| Second ventilatory threshold (VT2, respiratory compensation point) | Rise in $\dot{V}_E/\dot{V}CO_2$; $\dot{V}_E$ increases disproportionately | Often close to the maximal metabolic steady state |

#### Gas Exchange and Diffusion

- Gas exchange occurs in alveoli across the thin blood-gas barrier.
- Pulmonary diffusing capacity rises with exercise (capillary recruitment and distension).
- **Exercise-induced arterial hypoxemia** can occur in some highly trained endurance athletes (reduced arterial $O_2$ saturation at maximal effort), likely due to limited diffusion time and ventilation-perfusion mismatch.
- At altitude, lower inspired $PO_2$ reduces $\dot{V}O_{2\max}$ (a drop of roughly 6-8% per 1000 m above about 1500 m is often cited; approximate).

### Oxygen Transport and Utilization

#### The Fick Equation

$$\dot{V}O_2 = \dot{Q} \times (a\text{-}\bar{v}\,O_2\ \text{difference})$$

where $a\text{-}\bar{v}\,O_2$ difference is the arterial minus mixed venous oxygen content (mL $O_2$ per 100 mL blood).

**Example**

A maximal test gives a cardiac output of 25 L/min and an arteriovenous oxygen difference of 16 mL/100 mL (that is, 160 mL $O_2$ per L blood). The subject has body mass 70 kg.

$$\dot{V}O_{2\max} = 25\ \text{L/min} \times 0.160\ \text{L}\,O_2/\text{L} = 4.0\ \text{L/min}$$



$$\dot{V}O_{2\max}\ (\text{relative}) = \frac{4000\ \text{mL/min}}{70\ \text{kg}} \approx 57\ \text{mL}\cdot\text{kg}^{-1}\cdot\text{min}^{-1}$$

**Output**

The subject's $\dot{V}O_{2\max}$ is 4.0 L/min, or about 57 mL/kg/min, a level typical of well-trained young adults. If training increased cardiac output to 28 L/min and the a-$\bar{v}O_2$ difference to 17 mL/100 mL, $\dot{V}O_{2\max}$ would rise to $28 \times 0.170 = 4.76$ L/min (about 68 mL/kg/min), showing how central (cardiac output) and peripheral (extraction) adaptations multiply.

#### $\dot{V}O_{2\max}$

$\dot{V}O_{2\max}$ is the highest rate of oxygen consumption attainable during whole-body dynamic exercise. Many researchers distinguish a true $\dot{V}O_{2\max}$ (plateau despite increasing workload) from $\dot{V}O_{2\text{peak}}$ (highest value observed when no plateau is demonstrated).

| Group | Approximate $\dot{V}O_{2\max}$ (mL/kg/min) |
| --- | --- |
| Sedentary young adult men | About 35-45 |
| Sedentary young adult women | About 27-38 |
| Trained young adults | About 50-65 |
| Elite endurance athletes | About 70-85 (and higher in a few reported cases) |

(Typical ranges; values decline with age, about 8-10% per decade in sedentary adults, and are influenced by genetics, sex, and training.)

**Determinants**:

1. Pulmonary diffusion and ventilation (rarely limiting except in some elite athletes and at altitude).
2. **Cardiac output** (generally considered the main limiting factor in healthy individuals).
3. Oxygen-carrying capacity of blood (hemoglobin concentration, total red cell mass).
4. Peripheral factors: muscle capillary density, mitochondrial content, oxygen extraction.

#### Exercise Intensity Domains

| Domain | Boundaries | Characteristics |
| --- | --- | --- |
| Moderate | Below the gas exchange threshold (GET or lactate threshold) | $\dot{V}O_2$ reaches steady state; stable blood lactate |
| Heavy | Between GET and critical power | $\dot{V}O_2$ slow component; lactate elevated but stable |
| Severe | Above critical power, up to $\dot{V}O_{2\max}$ | No steady state; $\dot{V}O_2$ rises to maximum; fatigue within minutes |
| Extreme | Above $\dot{V}O_{2\max}$ demand | Exhaustion before $\dot{V}O_{2\max}$ is reached |

#### Critical Power

The power-duration relationship for severe-intensity exercise is hyperbolic:

$$t = \frac{W'}{P - CP}$$

where $P$ is power output, $CP$ is critical power (the asymptote, approximating the boundary between heavy and severe domains), and $W'$ is a finite work capacity above $CP$ (often about 10-30 kJ).

**Example**

A cyclist has $CP = 250$ W and $W' = 20$ kJ $= 20{,}000$ J. How long can they sustain 350 W?

$$t = \frac{20000}{350 - 250} = \frac{20000}{100} = 200\ \text{s}$$

**Output**

The cyclist can sustain 350 W for about 200 s (3 min 20 s). At 300 W, $t = 20000/50 = 400$ s (6 min 40 s). The model is a useful approximation for efforts of roughly 2-30 minutes and is less accurate outside this range.

### Lactate Thresholds and Endurance Performance

Blood lactate concentration is a balance between production and clearance:

| Term | Definition (commonly used) |
| --- | --- |
| Lactate threshold 1 (LT1) | First sustained rise above baseline (about 0.5 mmol/L above resting) |
| Lactate threshold 2 / maximal lactate steady state (MLSS) | Highest workload at which blood lactate stays stable (often about 2-6 mmol/L; the fixed 4 mmol/L "OBLA" is a convenient but imprecise approximation) |

**Determinants of endurance performance**:

$$\text{Performance} \approx f\left(\dot{V}O_{2\max},\ \%\dot{V}O_{2\max}\text{ sustainable},\ \text{economy}\right)$$

**Exercise economy** is the oxygen cost of performing a given submaximal task (for example, mL $O_2$ per kg per km in running). Better economy lowers metabolic cost at a given speed and can distinguish athletes with similar $\dot{V}O_{2\max}$.

### Neuromuscular Aspects of Exercise

#### Motor Unit Recruitment

The **size principle** (Henneman) states that motor units are recruited in order from small, slow, fatigue-resistant units to large, fast, fatigable units as demand rises. Force is graded by recruitment and **rate coding** (firing frequency).

#### Muscle Fiber Types

| Feature | Type I (slow oxidative) | Type IIa (fast oxidative-glycolytic) | Type IIx (fast glycolytic) |
| --- | --- | --- | --- |
| Contraction speed | Slow | Fast | Fastest |
| Force and power | Low | Intermediate | High |
| Fatigue resistance | High | Intermediate | Low |
| Mitochondrial and capillary density | High | Moderate-high | Low |
| Glycogen | Moderate | Moderate-high | High |
| Typical use | Posture, endurance | Mixed efforts | Sprints, maximal power |

Human fiber type proportions vary widely and are influenced by genetics. Endurance training tends to shift IIx toward IIa, and conversion between type I and type II (full conversion) is limited in humans [evidence for large-scale conversion is limited].

#### Excitation-Contraction Coupling

1. Action potential travels along the sarcolemma and T-tubules.
2. Dihydropyridine receptors trigger Ca²⁺ release from the sarcoplasmic reticulum via ryanodine receptors.
3. Ca²⁺ binds troponin C, exposing myosin-binding sites on actin.
4. Cross-bridge cycling uses ATP.
5. Ca²⁺ is pumped back by SERCA, consuming ATP, and relaxation follows.

#### Fatigue

Fatigue is a task-dependent decline in the ability to produce force or power. Contributors differ by exercise type.

| Level | Mechanisms (not mutually exclusive) |
| --- | --- |
| Central | Reduced voluntary activation; changes in neurotransmitters; afferent feedback from muscle and effects of perceived exertion (the exact role of each remains debated) |
| Peripheral | PCr depletion, accumulation of $P_i$, $H^+$ and $\text{ADP}$, impaired Ca²⁺ handling, $K^+$ accumulation in T-tubules, glycogen depletion, reactive oxygen species |
| Systemic | Hyperthermia, dehydration, hypoglycemia |

[Fatigue models, such as the "central governor" hypothesis, which proposes that the brain regulates effort to protect homeostasis, are debated, and evidence supports multiple interacting factors.]

### Endocrine and Metabolic Regulation

| Hormone | Exercise response | Main actions |
| --- | --- | --- |
| Epinephrine and norepinephrine | Rise with intensity | Increase heart rate and contractility, stimulate glycogenolysis and lipolysis |
| Glucagon | Rises (prolonged exercise) | Stimulates hepatic glucose output |
| Insulin | Falls | Reduces insulin-mediated glucose uptake, permitting hepatic glucose release; contraction itself stimulates GLUT4 translocation independent of insulin |
| Cortisol | Rises (with intensity and duration) | Supports gluconeogenesis, proteolysis, lipolysis |
| Growth hormone | Rises | Stimulates lipolysis and anabolic processes |
| Testosterone | Transient changes after resistance exercise (acute magnitude varies) | Anabolic; long-term role in hypertrophy depends on resting levels, receptor sensitivity, and other factors |
| Antidiuretic hormone, aldosterone | Rise | Conserve water and sodium |
| Interleukin-6 and other myokines | Released from contracting muscle | Muscle-organ signaling (adipose, liver, immune system) |

**AMPK** (AMP-activated protein kinase) acts as an energy sensor, activated by rising AMP/ATP ratio during exercise, increasing glucose uptake and fatty acid oxidation and stimulating mitochondrial biogenesis through **PGC-1α**. The **mTORC1** pathway integrates mechanical loading and amino acid availability to stimulate muscle protein synthesis, and AMPK and mTOR can interact antagonistically (the "interference effect" in concurrent training is partly attributed to this, though its practical magnitude varies).

```mermaid
flowchart TD
    A["Endurance exercise: energy stress"] --> B["Rising AMP/ATP, Ca2+, ROS"]
    B --> C["AMPK, CaMKII, p38 MAPK activation"]
    C --> D["PGC-1 alpha activation"]
    D --> E["Mitochondrial biogenesis, angiogenesis, fat oxidation enzymes"]
    F["Resistance exercise: mechanical tension"] --> G["mTORC1 activation with amino acids"]
    G --> H["Muscle protein synthesis, hypertrophy"]
    B -.->|"can inhibit"| G
```

### Thermoregulation and Fluid Balance

#### Heat Production and Loss

Only about 20-25% of energy used in exercise becomes mechanical work, and the rest appears as heat. Core temperature can rise 1-3 °C above resting during prolonged exercise (to about 38-40 °C).

**Heat balance:**

$$S = M - W \pm R \pm C \pm K - E$$

where $S$ is heat storage, $M$ is metabolic heat production, $W$ is external work, $R$ is radiation, $C$ is convection, $K$ is conduction, and $E$ is evaporation. During exercise in warm conditions, **evaporation of sweat** is the main route of heat loss.

**Example**

A runner has a metabolic rate of 1000 W with a mechanical efficiency of 20% (external work in running on level ground is small, so treat most as heat). Assume 80% of metabolic energy becomes heat, and all is lost by evaporation. The latent heat of vaporization of sweat is about 2430 kJ/kg (2.43 MJ/kg). Estimate the required sweat evaporation rate.

$$\text{Heat production} = 0.80 \times 1000\ \text{W} = 800\ \text{W} = 800\ \text{J/s} = 2.88\ \text{MJ/h}$$



$$\text{Evaporation required} = \frac{2.88\ \text{MJ/h}}{2.43\ \text{MJ/kg}} \approx 1.19\ \text{kg/h} \approx 1.2\ \text{L/h}$$

**Output**

Roughly 1.2 L of sweat must evaporate per hour to maintain thermal balance. Actual sweat rates are higher because not all sweat evaporates (some drips off). Sweat rates of 1-2 L/h are common during hard exercise in the heat, with values above 2 L/h in some athletes.

#### Dehydration and Electrolytes

- Sweat is hypotonic compared with plasma (sodium commonly about 20-60 mmol/L, variable among individuals).
- Dehydration of more than about 2% of body mass can impair endurance performance, especially in heat, through elevated core temperature, higher heart rate, and reduced stroke volume (**cardiovascular drift**). Guidance on individual fluid targets varies, and drinking to thirst is advocated by some authorities for many events.
- **Exercise-associated hyponatremia** can occur from excessive fluid intake relative to sodium losses, particularly in slower, long-duration events.

#### Heat Acclimatization

Repeated heat exposure over about 1-2 weeks produces: earlier onset of sweating, higher sweat rate, lower sweat sodium concentration, lower heart rate and core temperature at a given workload, and expanded plasma volume.

#### Heat Illness Spectrum

| Condition | Features |
| --- | --- |
| Heat cramps | Painful muscle spasms during or after exertion, often with sweat losses |
| Heat exhaustion | Weakness, dizziness, nausea, elevated temperature (below about 40 °C), usually responds to cooling and fluids |
| Exertional heat stroke | Core temperature typically above 40 °C with central nervous system dysfunction; a medical emergency requiring rapid cooling (cold-water immersion is the most effective approach) |

#### Cold

In cold conditions, cutaneous vasoconstriction conserves heat, and shivering raises metabolic rate. Hypothermia risk increases with immersion, wind, wetness, and low body fat.

### Chronic Adaptations to Training

#### Principles of Training

| Principle | Meaning |
| --- | --- |
| Overload | A stimulus must exceed accustomed levels to provoke adaptation |
| Specificity | Adaptations are specific to the type, muscle groups, and energy system stressed |
| Progression | Training load must be increased gradually over time |
| Reversibility | Adaptations are lost if training stops (detraining) |
| Individuality | Responses differ among individuals (genetics, baseline fitness) |
| Recovery and periodization | Planned variation of load and rest to optimize adaptation and minimize overtraining |

#### Endurance Training Adaptations

| System | Adaptation |
| --- | --- |
| Cardiovascular | Larger left ventricular cavity and wall (athlete's heart, a physiological adaptation), higher stroke volume and maximal cardiac output, lower resting and submaximal heart rate, increased blood and plasma volume |
| Blood | Increased plasma volume (often greater than red cell mass gain, so hematocrit may fall slightly: "sports anemia" is usually dilutional) |
| Muscle | Increased mitochondrial volume and oxidative enzymes, higher capillary density, higher myoglobin, greater fat oxidation, glycogen sparing |
| Metabolic | Lower lactate at given workload (rightward shift of the lactate curve) |
| Respiratory | Minor changes in lung structure; improved ventilatory efficiency and respiratory muscle endurance |
| Thermoregulatory | Earlier, higher sweat response |

$\dot{V}O_{2\max}$ typically rises about 10-25% with months of training in previously sedentary individuals, with a wide range of individual responses (a portion of the variance is heritable).

#### Resistance Training Adaptations

| Adaptation | Details |
| --- | --- |
| Neural (early) | Increased motor unit recruitment, firing rate, synchronization, reduced antagonist coactivation; accounts for much of strength gains in the first several weeks |
| Hypertrophy | Increase in muscle fiber cross-sectional area through myofibrillar protein accretion; satellite cell contribution to myonuclear addition |
| Muscle architecture | Increased pennation angle and fascicle length changes depending on training type |
| Connective tissue | Increased tendon stiffness, bone density with weight-bearing loading |
| Metabolic | Increased glycolytic enzyme capacity and PCr stores (modest) |

Hypertrophy is driven by mechanical tension, metabolic stress, and muscle damage, and effective stimulus can be achieved across a wide range of loads if sets are taken close to failure (research continues on optimal volume, frequency, and load prescription).

**Example**

A muscle fiber has a cross-sectional area (CSA) of 4000 µm². After 12 weeks of training, mean fiber CSA increases by 20%. If specific tension remains constant, estimate the percentage change in maximal force of that fiber.

$$\text{New CSA} = 4000 \times 1.20 = 4800\ \mu\text{m}^2$$

Force is proportional to CSA, so fiber force rises by about 20%.

**Output**

The fiber's maximal force increases by about 20% (assuming unchanged specific tension). Whole-muscle strength typically increases by more than fiber CSA alone predicts in early training because of added neural adaptations.

#### High-Intensity Interval Training

Brief intense efforts interspersed with recovery produce metabolic and cardiovascular adaptations comparable to those of continuous endurance training in many studies, in less time. Typical protocols include 4 × 4 min at 85-95% of maximal heart rate or sprint interval training with all-out 20-30 s efforts. Responses depend on the protocol and population.

#### Concurrent Training

Combining endurance and resistance training can blunt some strength and hypertrophy gains compared with resistance training alone (the interference effect), with the magnitude depending on volume, frequency, and sequencing [evidence for mechanisms and practical impact is mixed].

#### Detraining

- $\dot{V}O_{2\max}$ declines measurably within 2-4 weeks of stopping training, with plasma volume loss occurring first.
- Strength is generally retained longer than endurance capacity.
- Mitochondrial enzymes decline over weeks.

### Recovery, Overtraining, and Muscle Damage

#### Delayed-Onset Muscle Soreness (DOMS)

Soreness peaking at about 24-72 hours after unaccustomed exercise, especially with eccentric contractions. The mechanisms involve mechanical disruption of sarcomeres, inflammation, and sensitization of nociceptors. The **repeated bout effect** reduces soreness and damage with subsequent exposures.

#### Overreaching and Overtraining Syndrome

| Term | Description |
| --- | --- |
| Functional overreaching | Short-term performance decline followed by supercompensation after recovery |
| Non-functional overreaching | Longer-lasting performance decline (weeks to months) |
| Overtraining syndrome | Prolonged maladaptation with persistent underperformance, mood changes, sleep disturbance, and possible hormonal and immune alterations; diagnosis is by exclusion |

Recovery strategies include sleep (often 7-9 hours for adults), adequate energy and protein intake, planned rest days, and load management. The effectiveness of specific modalities (cold-water immersion, compression garments, massage) varies by outcome and may blunt some training adaptations in the case of regular post-exercise cold-water immersion after resistance exercise [findings from some studies; not universal].

#### Rhabdomyolysis

Severe exertional muscle breakdown with release of myoglobin and creatine kinase into blood, potentially leading to kidney injury. Presents with severe pain, weakness, and dark urine; it requires medical evaluation.

### Nutrition and Ergogenic Aids

| Topic | Key points |
| --- | --- |
| Energy availability | Low energy availability in athletes impairs endocrine, bone, and immune function (relative energy deficiency in sport, RED-S) |
| Protein | Commonly cited intakes for athletes are about 1.2-2.0 g/kg/day, with distribution across meals and post-exercise intake supporting muscle protein synthesis (about 0.25-0.4 g/kg per meal is often cited; recommendations vary) |
| Carbohydrate | Needs scale with training volume (roughly 3-12 g/kg/day across low to very high loads) |
| Fat | Typically about 20-35% of energy; very high-fat diets can raise fat oxidation but may impair high-intensity performance [evidence mixed] |
| Hydration | Individualized (see above) |
| Caffeine | Commonly improves endurance and some high-intensity performance at about 3-6 mg/kg (adenosine receptor antagonism); individual tolerance varies |
| Creatine monohydrate | Evidence supports benefit for repeated short high-intensity efforts and resistance training |
| Nitrate (beetroot juice) | May modestly improve efficiency and time-to-exhaustion in some studies; effects are smaller in highly trained athletes |
| Sodium bicarbonate, beta-alanine | May aid high-intensity efforts of about 1-10 minutes in some contexts; gastrointestinal effects and paresthesia are possible |
| Iron, vitamin D | Deficiencies impair performance and are common concerns in athletes; supplementation should follow testing and medical guidance |

Anabolic steroids, erythropoietin, and other substances on prohibited lists carry significant health risks and are banned in organized sport.

### Special Populations and Considerations

| Group | Key considerations |
| --- | --- |
| Children and adolescents | Lower anaerobic capacity than adults; improved strength with supervised resistance training; greater heat-dissipation limits in some conditions |
| Females | Menstrual cycle phases may influence some physiological variables (effects on performance are small and inconsistent); relative energy deficiency and bone health need monitoring; higher fat oxidation at the same relative intensity on average in some studies |
| Older adults | Sarcopenia and declining $\dot{V}O_{2\max}$; resistance and aerobic training preserve function; trainability persists into old age |
| Pregnancy | Moderate exercise is generally recommended for healthy pregnancies, with individual medical guidance |
| Altitude | Acute hypoxia lowers $\dot{V}O_{2\max}$; acclimatization increases ventilation and erythropoietin-driven red cell mass over weeks; "live high, train low" strategies are used by some athletes |
| Chronic disease | Exercise is a therapeutic intervention for cardiovascular disease, type 2 diabetes, obesity, and others, and requires medical clearance and individualization |

#### Health Benefits and Physical Activity Guidelines

Regular physical activity reduces risk of cardiovascular disease, type 2 diabetes, certain cancers, depression, and all-cause mortality. Widely used public-health guidelines (for example, from the WHO) recommend, for adults, at least 150-300 minutes of moderate-intensity aerobic activity per week (or 75-150 minutes of vigorous-intensity), plus muscle-strengthening activities on two or more days per week. Guidelines are updated periodically and differ slightly among organizations.

### Measurement and Testing

| Test or measure | Information |
| --- | --- |
| Graded exercise test with gas analysis | $\dot{V}O_{2\max}$, ventilatory thresholds, economy, RER |
| Blood lactate profiling | Lactate thresholds |
| Wingate anaerobic test | 30 s all-out cycling; peak power and mean power |
| Field tests (for example, shuttle runs, time trials) | Estimate aerobic fitness |
| Heart rate monitoring and variability | Load and recovery estimates |
| Perceived exertion (Borg scales) | Subjective intensity; correlated with physiological strain |
| Strength testing (1-repetition maximum, dynamometry) | Maximal strength |
| Jump tests and force plates | Power and neuromuscular readiness |
| Electromyography | Muscle activation |
| Muscle biopsy | Fiber type, enzymes, glycogen (research use) |
| Body composition (DXA, skinfolds) | Fat and lean mass |

**Estimating training intensity (Karvonen heart rate reserve method):**

$$HR_{\text{target}} = HR_{\text{rest}} + p\,(HR_{\max} - HR_{\text{rest}})$$

where $p$ is the desired fraction of heart rate reserve.

**Example**

A 30-year-old has $HR_{\text{rest}} = 60$ beats/min and a measured $HR_{\max} = 190$ beats/min. Find the target heart rate for $p = 0.70$.

$$HR_{\text{target}} = 60 + 0.70\,(190 - 60) = 60 + 91 = 151\ \text{beats/min}$$

**Output**

The target heart rate is about 151 beats/min. A zone of 60-80% of heart rate reserve would span $60 + 0.60(130) = 138$ to $60 + 0.80(130) = 164$ beats/min.

### Exercise Responses by Exercise Type

| Feature | Endurance (aerobic) | Sprint and power | Resistance |
| --- | --- | --- | --- |
| Primary energy source | Oxidative | Phosphagen and glycolytic | Phosphagen and glycolytic (depends on set duration) |
| Cardiovascular strain | Large, sustained rise in $\dot{Q}$ | Transient high HR | Large pressor response, lower sustained $\dot{Q}$ |
| Main fatigue contributors | Glycogen depletion, heat, central factors | PCr depletion, acidosis | Metabolic stress, neural factors |
| Main training adaptations | Mitochondria, capillaries, stroke volume | Fast-twitch enzymes, neural drive, buffering | Neural drive, hypertrophy |

### Integrative View

```mermaid
flowchart LR
    A["Exercise onset: motor command"] --> B["Muscle ATP demand rises"]
    B --> C["Metabolic signals: ADP, Pi, H+, K+, adenosine"]
    C --> D["Local vasodilation and afferent feedback"]
    D --> E["Cardiovascular: HR, stroke volume, cardiac output rise"]
    D --> F["Ventilation rises"]
    E --> G["O2 delivery to muscle"]
    F --> G
    G --> H["Oxidative ATP supply"]
    B --> I["Heat production"]
    I --> J["Skin blood flow and sweating"]
    H --> K["Sustained performance"]
    J --> K
    K --> L["Repeated stimulus: chronic adaptations"]
```

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| Lactic acid causes muscle soreness the next day | Delayed-onset soreness is linked to mechanical damage and inflammation, and lactate returns to baseline within about an hour after exercise |
| Lactate is a dead-end waste product | Lactate is a fuel and signaling molecule used by many tissues |
| Fat burning only occurs in the "fat-burning zone" | Total energy expenditure matters more for fat loss; higher intensities burn more total energy per unit time, and fat oxidation as a fraction is highest at low-to-moderate intensity |
| Maximal heart rate is accurately given by 220 minus age | It is a rough population estimate with large individual variation |
| Stretching prevents all muscle soreness | Evidence shows limited effect on DOMS |
| Muscle turns into fat when training stops | Muscle and fat are different tissues; muscle can atrophy while fat can be gained |
| More training is always better | Adaptation requires recovery; excessive load without recovery can cause overreaching or injury |
| Sweating more means better fitness or fat loss | Sweat reflects thermoregulation and acclimatization; weight lost in sweat is water and is regained with rehydration |
| Cardiac output limits performance only in unhealthy people | Cardiac output is generally considered a primary limit to $\dot{V}O_{2\max}$ even in healthy individuals |

**Conclusion**

Exercise physiology explains how muscle energy supply, cardiovascular and respiratory delivery, hormonal and metabolic control, neural drive, and thermoregulation work together during physical activity, and how repeated exposure remodels these systems. The three energy systems resynthesize ATP on overlapping time scales, with oxygen delivery and utilization (summarized by the Fick equation and $\dot{V}O_{2\max}$) setting limits on endurance performance. Training adaptations follow the principles of overload and specificity, and nutrition, hydration, environment, and recovery modulate both acute performance and long-term adaptation. These concepts underpin athletic training, clinical rehabilitation, and public health recommendations.

**Related Topics**

- Skeletal muscle structure and the sliding filament mechanism
- Muscle fiber types, motor units, and neuromuscular control
- Biomechanics of movement and muscle mechanics
- Bone structure and remodeling
- Joints and connective tissue
- Cardiovascular physiology and cardiac regulation
- Respiratory physiology and gas exchange
- Metabolism: glycolysis, citric acid cycle, and oxidative phosphorylation
- Thermoregulation and environmental physiology (heat, cold, altitude)
- Endocrinology of stress and energy balance