## Muscle Energetics and Fatigue


### Overview

Muscle energetics is the study of how skeletal muscle obtains, stores, converts, and uses chemical energy to perform mechanical work, maintain ion gradients, and sustain Ca²⁺ cycling. Fatigue is the reversible, activity-induced decline in the force or power a muscle can produce. Its causes are distributed across the nervous system, the neuromuscular junction, excitation, Ca²⁺ handling, the contractile proteins, and the energy supply. Energetics and fatigue are tightly linked because the metabolic by-products of ATP turnover (inorganic phosphate, H⁺, ADP, and reactive species) directly modify the proteins that generate force.

Refresher on the cross-bridge cycle: myosin heads in the thick filament cyclically bind actin, perform a power stroke, detach upon ATP binding, and re-prime by hydrolyzing ATP. One ATP is consumed per cycle, which makes the cross-bridge cycle the largest single consumer of ATP in contracting muscle.

Refresher on muscle fiber types: skeletal fibers are classified mainly by myosin heavy chain isoform into type I (slow, oxidative, fatigue resistant), type IIA (fast, oxidative-glycolytic), and type IIX (fast, glycolytic, fatigable). Rodents also express type IIB. These differences in metabolic machinery largely determine the fatigue profile of each fiber.

**Key Points**

- ATP is the immediate energy currency, but muscle stores only a few seconds' worth, so ATP must be regenerated continuously.
- Three systems resynthesize ATP: the phosphocreatine (PCr) system (fastest, smallest capacity), anaerobic glycolysis (fast, intermediate capacity), and oxidative phosphorylation (slowest to start, largest capacity).
- The main ATP consumers are actomyosin ATPase (cross-bridge cycling), SERCA (Ca²⁺ reuptake), and the Na⁺/K⁺-ATPase.
- Fatigue is multifactorial and task dependent. No single cause explains all fatigue. Central and peripheral mechanisms both contribute.
- Peripheral fatigue involves impaired excitation, Ca²⁺ release, and cross-bridge function. Raised inorganic phosphate (Pi) is a leading contributor to force loss, whereas the role of lactic acid and H⁺ is more modest at physiological temperature than once thought.
- Lactate is a metabolic fuel and signaling molecule, not the cause of the "burn" or of delayed-onset muscle soreness.
- Numerical values are typical ranges and vary with species, fiber type, temperature, training status, and measurement method.

### Muscle Energy Stores and ATP Turnover

#### Energy Stores in Human Skeletal Muscle

| Store | Approximate Concentration (per kg wet muscle; varies) | Notes |
| --- | --- | --- |
| ATP | ~5–8 mmol/kg | Falls only modestly (≈20–40%) even in severe exercise because it is tightly buffered |
| Phosphocreatine (PCr) | ~20–35 mmol/kg | Higher in fast fibers; can be depleted to near zero in maximal exercise |
| Glycogen | ~300–500 mmol glucosyl units/kg (≈ 80–150 mmol/kg wet mass per muscle region, depends on diet and training) | Largest carbohydrate reserve in the muscle; liver glycogen supplies blood glucose |
| Intramuscular triglyceride | Variable (higher in type I fibers and trained individuals) | Lipid droplets adjacent to mitochondria |
| Blood glucose, plasma free fatty acids | Variable | Delivered by circulation |
| Whole-body adipose triglyceride | Tens of thousands of kJ | Effectively unlimited for most exercise |

**Example: how long do stores last?**

Assume that maximal exercise consumes ATP at about 3 mmol/kg/s in fast fibers (an approximate and assumed value).

- ATP alone (≈6 mmol/kg): ≈ 2 s
- ATP + PCr (≈6 + 25 mmol/kg): ≈ 10 s

This agrees with the observation that maximal power declines within about 5–10 s of an all-out sprint. [Inference: values are order-of-magnitude, and measured rates vary widely with fiber type, temperature, and the specific protocol.]

#### ATP Consumers

| Process | Share of Muscle ATP Turnover (approximate) | Notes |
| --- | --- | --- |
| Actomyosin (cross-bridge) ATPase | ~60–70% during contraction | Scales with force, velocity, and duty ratio |
| SERCA (SR Ca²⁺-ATPase) | ~20–40% | 1 ATP per 2 Ca²⁺ pumped; larger in fast fibers |
| Na⁺/K⁺-ATPase | ~5–10% (higher in repetitive activation) | Restores ion gradients after action potentials |
| Other (protein turnover, basal processes) | Small | Dominant only at rest |

Resting muscle ATP turnover is low compared with contracting muscle. Maximal contraction can increase muscle ATP turnover by roughly 100-fold or more above the resting rate.

#### Free Energy of ATP Hydrolysis

$$\Delta G_{ATP}=\Delta G^{0\prime}+RT\ln\frac{[ADP][P_i]}{[ATP]}$$

Under resting conditions, $\Delta G_{ATP}\approx -55$ to $-65$ kJ/mol. Because accumulating ADP and Pi make $\Delta G_{ATP}$ less negative, intense contraction reduces the energy available per ATP. This is one proposed link between metabolic state and reduced SERCA and myosin function. [Inference: how much a decline in $\Delta G_{ATP}$ itself, rather than specific metabolite effects, limits function is debated.]

### ATP Regeneration Systems

```mermaid
flowchart TD
    A["ATP hydrolysis by myosin, SERCA, Na+/K+-ATPase"] --> B["ADP + Pi"]
    B --> C["PCr system: creatine kinase (PCr + ADP -> ATP + Cr)"]
    B --> D["Adenylate kinase (2 ADP -> ATP + AMP)"]
    B --> E["Anaerobic glycolysis (glycogen/glucose -> lactate + H+)"]
    B --> F["Oxidative phosphorylation (mitochondria: carbohydrate, fat)"]
    C --> G["ATP regenerated"]
    D --> G
    E --> G
    F --> G
    G --> A
    D --> H["AMP -> AMP deaminase -> IMP + NH3"]
```

#### 1. Phosphocreatine System

$$PCr + ADP + H^{+} \xleftrightarrow{\text{creatine kinase}} ATP + Cr$$

- Creatine kinase (CK) is near equilibrium and responds within milliseconds, which buffers ATP concentration.
- The reaction consumes H⁺, which partly buffers acidosis early in exercise.
- PCr resynthesis during recovery requires oxidative ATP supply and is biphasic, with a half-time of roughly 20–60 s in healthy muscle (a standard non-invasive index of mitochondrial function using ³¹P magnetic resonance spectroscopy).
- The **creatine shuttle** (or phosphocreatine shuttle) describes facilitated transfer of high-energy phosphate between mitochondria (mitochondrial CK) and ATP-consuming sites (cytosolic and myofibrillar CK). The extent to which it is spatially necessary versus simply buffering is discussed. [Inference: both buffering and energy transport roles are generally accepted, and their relative importance varies by tissue.]
- Creatine supplementation raises muscle total creatine by roughly 10–40% in many individuals, and can improve repeated high-intensity performance. Responses vary.

#### 2. Adenylate Kinase (Myokinase) Reaction

$$2\,ADP \xleftrightarrow{\text{adenylate kinase}} ATP + AMP$$

This reaction produces a small ATP boost, and the resulting AMP is a potent activator of AMPK and glycolytic enzymes (e.g., phosphofructokinase). In intense exercise, AMP is deaminated by AMP deaminase to IMP and NH₃, which prevents the free ADP and AMP pool from rising too high. The adenine nucleotide pool is replenished slowly in recovery.

#### 3. Anaerobic Glycolysis

$$\text{Glucose (from glycogen)} \rightarrow 2\ \text{Pyruvate} + 3\ ATP\ (\text{from glycogen}) \rightarrow 2\ \text{Lactate}^{-} + 2H^{+}$$

- Net yield: 2 ATP per glucose from blood glucose, or 3 ATP per glucose unit from glycogen (the glycogen route bypasses the hexokinase step that consumes ATP).
- Rate: about 2–3 times faster ATP production than oxidative phosphorylation at maximal rates, but with much lower yield per glucose.
- Regulated by glycogen phosphorylase (activated by Ca²⁺, epinephrine, and AMP), phosphofructokinase (activated by AMP and Pi, inhibited by ATP and citrate), and pyruvate dehydrogenase flux.
- Lactate dehydrogenase (LDH) regenerates NAD⁺ by reducing pyruvate to lactate. This permits continued glycolysis when mitochondrial NADH oxidation cannot keep pace.
- Lactate is a metabolite that is released to blood and taken up by other muscle fibers, heart, liver (Cori cycle), and brain. It is both fuel and substrate for gluconeogenesis.

#### 4. Oxidative Phosphorylation

$$\text{Glucose} + 6O_2 \rightarrow 6CO_2 + 6H_2O + \sim 30\text{–}32\ ATP$$

| Substrate | Approximate ATP Yield | ATP per O₂ | Characteristic |
| --- | --- | --- | --- |
| Glucose (via glycolysis, TCA cycle, ETC) | ~30–32 ATP/glucose | Higher (≈5.1 ATP per O₂, based on P/O ratios) | More oxygen-efficient |
| Fatty acid (e.g., palmitate, C16) | ~106–108 ATP/molecule | ≈4.7 ATP per O₂ | Higher energy density, slower flux |

- Maximal oxidative ATP rate is lower than glycolytic and PCr rates, but sustainable for hours.
- Oxidative capacity depends on mitochondrial content and quality, oxygen delivery (capillary density, blood flow, hemoglobin, myoglobin), and substrate supply.
- At low to moderate intensity, fat is a major fuel. As intensity increases, the proportion from carbohydrate rises (the crossover concept). At high intensity, carbohydrate dominates.
- **Mitochondrial regulation:** ADP and Pi (acceptor control), Ca²⁺ (activates dehydrogenases), and redox state coordinate flux. PGC-1α drives mitochondrial biogenesis in response to training.

#### Comparison of ATP Supply Systems

| Property | PCr System | Anaerobic Glycolysis | Oxidative Phosphorylation |
| --- | --- | --- | --- |
| Maximal rate (relative) | Highest | High | Lowest |
| Onset | Immediate | Seconds | Slower (tens of seconds to minutes to reach steady state) |
| Capacity | Very low (~10 s of maximal effort) | Moderate (tens of seconds to a few minutes) | Very large (hours) |
| Substrates | PCr | Glycogen, glucose | Carbohydrate, fat (small amounts of protein) |
| Oxygen needed | No | No | Yes |
| By-products | Creatine | Lactate, H⁺ | CO₂, H₂O |
| Typical use | Sprint start, jumping, lifting | 30 s to 2 min high-intensity | Endurance, recovery |

```mermaid
flowchart LR
    A["0-10 s: PCr and ATP dominate"] --> B["10-60 s: glycolysis rising"]
    B --> C["1-3 min: glycolysis plus oxidative"]
    C --> D[">3 min: oxidative dominates"]
    D --> E["Hours: fat and carbohydrate oxidation; glycogen depletion"]
```

(svg_diagram) Schematic share of ATP supply from each system during maximal exercise of different durations. Values are illustrative and approximate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="100%" role="img" aria-label="Energy system contributions by exercise duration">
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">ATP Supply by Exercise Duration (svg_diagram)</text>
<line x1="90" y1="70" x2="90" y2="360" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="360" x2="700" y2="360" stroke="currentColor" stroke-width="2" />
<text x="82" y="364" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0%</text>
<text x="82" y="217" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">50%</text>
<text x="82" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">100%</text>
<text x="20" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor" transform="rotate(-90 20 215)">Share of ATP supply</text>
<rect x="130" y="70" width="70" height="290" fill="#c0392b" opacity="0.15" />
<rect x="130" y="320" width="70" height="40" fill="#2e86de" />
<rect x="130" y="130" width="70" height="190" fill="#c0392b" />
<rect x="130" y="70" width="70" height="60" fill="#c0392b" opacity="0.4" />
<text x="165" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~10 s</text>
<rect x="250" y="320" width="70" height="40" fill="#2e86de" opacity="0" />
<rect x="250" y="270" width="70" height="90" fill="#2e86de" />
<rect x="250" y="140" width="70" height="130" fill="#e67e22" />
<rect x="250" y="70" width="70" height="70" fill="#27ae60" opacity="0" />
<rect x="250" y="70" width="70" height="70" fill="#c0392b" />
<text x="285" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~30 s</text>
<rect x="370" y="290" width="70" height="70" fill="#2e86de" />
<rect x="370" y="180" width="70" height="110" fill="#e67e22" />
<rect x="370" y="70" width="70" height="110" fill="#c0392b" />
<text x="405" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~2 min</text>
<rect x="490" y="330" width="70" height="30" fill="#2e86de" />
<rect x="490" y="250" width="70" height="80" fill="#e67e22" />
<rect x="490" y="70" width="70" height="180" fill="#c0392b" />
<text x="525" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~10 min</text>
<rect x="610" y="350" width="70" height="10" fill="#2e86de" />
<rect x="610" y="330" width="70" height="20" fill="#e67e22" />
<rect x="610" y="70" width="70" height="260" fill="#c0392b" />
<text x="645" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~60 min</text>
<text x="395" y="415" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Duration of maximal effort</text>
<rect x="250" y="436" width="12" height="10" fill="#c0392b" />
<text x="268" y="445" font-family="sans-serif" font-size="12" fill="currentColor">Oxidative</text>
<rect x="360" y="436" width="12" height="10" fill="#e67e22" />
<text x="378" y="445" font-family="sans-serif" font-size="12" fill="currentColor">Glycolytic</text>
<rect x="470" y="436" width="12" height="10" fill="#2e86de" />
<text x="488" y="445" font-family="sans-serif" font-size="12" fill="currentColor">PCr / ATP</text>
</svg>

The bars in the diagram are schematic. Reported contributions in the literature vary with the protocol, training status, and method of estimation.

### Mechanical Energetics

#### Heat Production

Muscle energy conversion has been studied since A. V. Hill and Fenn by measuring heat. Heat released during contraction includes:

| Component | Description |
| --- | --- |
| Resting heat | Basal metabolism of the unstimulated muscle |
| Activation heat | Heat from Ca²⁺ release and reuptake (SERCA, Na⁺/K⁺ pumping) |
| Maintenance (tension-dependent) heat | Heat from cross-bridge cycling during force maintenance |
| Shortening heat (Hill's coefficient $a$) | Extra heat released in proportion to shortening distance |
| Work | Mechanical work done on the load |
| Recovery heat | Heat produced by oxidative resynthesis of PCr and ATP after contraction |

**Fenn effect:** a muscle that shortens and does work liberates more total energy (heat plus work) than one that contracts isometrically, because the ATPase rate rises as cross-bridge cycling speeds up under low load. This shows that the muscle adjusts its energy consumption to the mechanical task.

#### Efficiency

Mechanical efficiency compares the work output to the total energy cost:

$$\eta_{mech}=\frac{W}{W+H}$$

where $W$ is the mechanical work and $H$ the heat produced (or, equivalently, the energy liberated). Another definition is the ratio of external work to the metabolic energy consumed:

$$\eta_{gross}=\frac{W_{ext}}{E_{metabolic}}$$

| Efficiency Level | Typical Value | Notes |
| --- | --- | --- |
| Thermodynamic efficiency of ATP use by cross-bridges (single cycle upper bound) | ~40% | Work per ATP divided by free energy of hydrolysis |
| Maximum muscle (initial) efficiency | ~40% | Based on initial energy liberation, measured at optimal velocity |
| Overall (including recovery) efficiency | ~20–25% | Includes oxidative resynthesis (P/O ratio, proton leak) |
| Whole-body cycling gross efficiency | ~18–25% | Net efficiency is higher (~20–30%), depending on the definition |

Efficiency is greatest at approximately 20–30% of maximal shortening velocity, which is close to the velocity of peak power, and approaches zero at zero velocity (isometric, no external work) and at maximum velocity (no force).

**Example: single-cross-bridge efficiency**

A head generates 4 pN over 8 nm, and the free energy per ATP is ≈83 pN·nm:

$$W=4\times8=32\ pN\cdot nm,\qquad \eta=\frac{32}{83}\approx 0.39$$

**Example: whole-body efficiency**

A cyclist produces 200 W of mechanical power and consumes oxygen at 3.0 L/min. Using an energy equivalent of ~20.9 kJ per liter of O₂ (assumed for mixed fuels):

$$P_{metabolic}=\frac{3.0\ L/min\times20.9\ kJ/L}{60\ s/min}\approx1.05\ kW$$



$$\eta_{gross}=\frac{200\ W}{1045\ W}\approx0.19$$

About 19% is converted to external work, and the remainder appears as heat. This is consistent with typical values.

#### Force–Velocity, Power, and the Cost of Contraction

The Hill equation governs the force–velocity relationship:

$$(F+a)(v+b)=(F_0+a)\,b$$

Power $P=Fv$ peaks at intermediate load (about 30% of $F_0$). The rate of energy liberation is a function of both force and velocity, as expressed by Hill's relation for heat rate:

$$\dot{E}=a\,v+b'\,F_0\ (\text{approximately, at a given activation})$$

Here the term proportional to $v$ describes shortening heat and the constant term describes the cost of maintaining activation and force. [Inference: this linear form is a historical approximation for the initial energy rate, and detailed models use strain-dependent kinetics.]

**Economy:** the cost of maintaining isometric force is lower per unit of force for slow type I fibers (low ATPase rate, higher duty ratio) than for fast fibers. This explains why postural muscles use mainly slow fibers.

**Eccentric contractions** require little ATP per unit of force, because strongly bound heads are stretched and detached under strain, so the cost of producing a given force is lower than in concentric contractions.

### Oxygen Uptake Kinetics and Energy Metabolism in Exercise

#### Oxygen Deficit, Steady State, and Excess Post-Exercise Oxygen Consumption (EPOC)

At the onset of exercise, oxygen uptake ($\dot{V}O_2$) rises exponentially to a steady state rather than instantaneously:

$$\dot{V}O_2(t)=\dot{V}O_{2,base}+A\left(1-e^{-(t-TD)/\tau}\right)$$

where $A$ is the amplitude, $TD$ is a delay, and $\tau$ is the time constant (about 20–40 s in healthy young adults for moderate exercise, longer in disease, aging, and at higher intensities).

- **Oxygen deficit:** the difference between the energy demand and the oxygen uptake early in exercise, which is met by PCr breakdown, glycolysis, and oxygen stores (myoglobin, venous blood).
- **EPOC:** elevated oxygen uptake after exercise. It reflects PCr resynthesis, restoration of ion gradients, lactate processing, thermogenesis, elevated hormones, and other processes.

**Example: oxygen deficit**

Suppose steady-state $\dot{V}O_2$ at a given work rate is 2.4 L/min (40 mL/s), and the uptake rises with $\tau=30$ s, with no delay. The oxygen deficit is approximately the area between the demand and the actual uptake:

$$O_2\ deficit \approx \dot{V}O_{2,ss}\times\tau = 2.4\ L/min\times0.5\ min=1.2\ L$$

At roughly 20.9 kJ/L, this corresponds to about 25 kJ of energy supplied by non-oxidative sources.

#### Exercise Intensity Domains

| Domain | Definition | Metabolic Features |
| --- | --- | --- |
| Moderate | Below the lactate (gas exchange) threshold | $\dot{V}O_2$ reaches steady state in ~2–3 min, lactate near baseline |
| Heavy | Between the lactate threshold and critical power | Delayed steady state (slow component), lactate elevated but stable |
| Severe | Above critical power (CP) up to $\dot{V}O_{2max}$ | No steady state; $\dot{V}O_2$ rises to $\dot{V}O_{2max}$, fatigue within roughly 2–30 min |
| Extreme | Above the work rate that elicits $\dot{V}O_{2max}$ before fatigue | Time to exhaustion under about 2 min |

#### Critical Power Model

$$t=\frac{W'}{P-CP}\quad (P>CP)$$

Here $CP$ is the highest sustainable power for prolonged work (an asymptote of the power–duration curve), and $W'$ is a finite work capacity above CP (units: joules), which is consumed at rates above CP and reconstituted below.

**Example**

An athlete has $CP=250$ W and $W'=20$ kJ. At 350 W:

$$t=\frac{20{,}000\ J}{350-250\ W}=200\ s\approx3.3\ min$$

[Inference: $CP$ and $W'$ are model parameters that depend on the testing protocol, and interpretations as discrete physiological boundaries are debated.]

#### Maximal Oxygen Uptake

The Fick equation relates oxygen uptake to cardiac output and arteriovenous oxygen difference:

$$\dot{V}O_2=\dot{Q}\times(C_aO_2-C_vO_2)$$

$\dot{V}O_{2max}$ is limited by both central factors (cardiac output, lung gas exchange in some athletes, hemoglobin mass) and peripheral factors (capillary density, mitochondrial content, oxygen extraction). Their relative importance varies with individuals, training status, and conditions. Values range from ~30–40 mL/kg/min in sedentary adults to >80 mL/kg/min in elite endurance athletes.

### Substrate Utilization and Fuel Selection

| Condition | Dominant Fuels |
| --- | --- |
| Rest, post-absorptive | Mainly fat (plasma free fatty acids), with some glucose |
| Low-intensity exercise (~25–40% $\dot{V}O_{2max}$) | Mostly fat, from plasma FFA |
| Moderate (~55–65%) | Mixed: plasma FFA, intramuscular triglyceride, muscle glycogen, and blood glucose |
| High (>75–85%) | Mostly muscle glycogen and glucose, with decreasing fat contribution |
| Prolonged exercise | Glycogen declines. Blood glucose and fat oxidation increase in relative contribution; hepatic glucose output matters |
| Fasting or ketogenic adaptation | Higher fat oxidation at a given intensity, with different efficiency trade-offs |

**Regulation:**

- Hormones: epinephrine and glucagon promote lipolysis and glycogenolysis, whereas insulin favors glucose uptake and storage.
- Allosteric and covalent controls: AMPK, malonyl-CoA (inhibits CPT-1), pyruvate dehydrogenase activity, and Ca²⁺.
- Muscle contraction increases glucose uptake via GLUT4 translocation, independent of insulin (contraction-stimulated pathway).
- Training increases fat oxidation and mitochondrial content, and spares glycogen at a given absolute work rate.

**Glycogen depletion:** exhaustion in prolonged, moderate-to-high intensity exercise often coincides with low muscle glycogen and low blood glucose. The relationship between glycogen content and fatigue is related to impaired SR Ca²⁺ release when glycogen is low [Inference: a mechanism proposed in several studies, though not fully resolved], in addition to reduced ATP supply. Carbohydrate intake during exercise (commonly recommended ranges of roughly 30–90 g/h for prolonged efforts, depending on duration and gut training) can delay fatigue.

### Fiber Type and Metabolic Differences

| Property | Type I | Type IIA | Type IIX |
| --- | --- | --- | --- |
| Mitochondrial density | High | High | Low |
| Capillary density | High | High | Low |
| PCr content | Lower | Higher | Highest |
| Glycogen and glycolytic enzyme capacity | Lower | Intermediate to high | High |
| Typical ATP supply | Oxidative | Mixed | Glycolytic and PCr |
| Fatigue resistance | High | Moderate to high | Low |
| Recovery of PCr | Fast | Intermediate | Slower |
| ATP turnover per unit force | Low (economical) | Intermediate | High |

Fatigue resistance relates to the balance between ATP demand and the oxidative supply that sustains it, as well as the handling of metabolites and ions.

### Definition and Classification of Fatigue

Fatigue is commonly defined as an exercise-induced reduction in the maximal force or power-generating capacity of a muscle (or of the body) that is reversible with rest. This definition is distinct from **exhaustion** (task failure) and from **perceived fatigue** (a sensation), and also distinct from **weakness**, which is a chronic reduction in force.

| Type | Definition | Examples |
| --- | --- | --- |
| Central fatigue | Reduced voluntary activation from the central nervous system | Decrease in motor cortical output or motoneuron drive; neurotransmitter and perception effects |
| Peripheral fatigue | Changes at or distal to the neuromuscular junction | Reduced force at a given stimulation, impaired excitation–contraction coupling, altered cross-bridge function |
| High-frequency fatigue | Force loss at high stimulation frequencies, recovers within minutes | Mainly failure of excitation (K⁺ accumulation, Na⁺ channel inactivation) |
| Low-frequency fatigue | Prolonged force loss at low frequencies, may last for hours to days | Impaired Ca²⁺ release (reduced coupling) |
| Task-dependent fatigue | The limiting site depends on the exercise type, intensity, duration, muscle mass, and environment | Single-limb isometric tasks versus whole-body cycling |

```mermaid
flowchart TD
    A["Fatigue"] --> B["Central"]
    A --> C["Peripheral"]
    B --> B1["Motor cortex output / spinal motoneuron drive"]
    B --> B2["Afferent feedback (group III/IV), neuromodulators"]
    C --> C1["Neuromuscular transmission"]
    C --> C2["Sarcolemma and T-tubule excitation (K+, Na+, Cl-)"]
    C --> C3["SR Ca2+ release and reuptake"]
    C --> C4["Cross-bridge function (Pi, H+, ADP, ROS)"]
    C --> C5["Energy supply (PCr, glycogen, O2 delivery)"]
```

### Mechanisms of Peripheral Fatigue

#### 1. Neuromuscular Transmission

Failure at the neuromuscular junction is uncommon in healthy muscle during normal exercise because of the high safety factor, but may contribute at very high firing rates, in disease (myasthenia gravis, Lambert–Eaton syndrome), and in some conditions of severe fatigue. Evidence comes from M-wave amplitude changes and neuromuscular transmission studies.

#### 2. Sarcolemmal and T-Tubule Excitation

- **K⁺ accumulation:** repetitive action potentials increase extracellular and T-tubular K⁺, because Na⁺/K⁺-ATPase cannot fully clear K⁺ efflux. Raised extracellular K⁺ depolarizes the membrane, inactivates Na⁺ channels, and reduces action potential amplitude, which can decrease Ca²⁺ release. Muscle uses excitability-supporting mechanisms (Na⁺/K⁺-ATPase upregulation by catecholamines and activity; ClC-1 channel inhibition during activity) to counteract.
- **Na⁺ channel inactivation and Na⁺/K⁺ pump limits** contribute to high-frequency fatigue.
- **Cl⁻ conductance:** reduced ClC-1 conductance during fatigue (via PKC-dependent mechanisms) can improve excitability but is a relevant factor in the balance of excitability.

#### 3. Sarcoplasmic Reticulum Ca²⁺ Release and Reuptake

| Mechanism | Description |
| --- | --- |
| Reduced SR Ca²⁺ release | Decreased Ca²⁺ transients with prolonged activity, which reduces thin filament activation |
| Ca²⁺–phosphate precipitation in the SR | Rising Pi enters the SR and may precipitate with Ca²⁺ (calcium phosphate), reducing the releasable Ca²⁺ pool, a mechanism proposed for fatigue in fast fibers |
| Reduced RyR1 open probability | Effects of low ATP, raised Mg²⁺ (as ATP falls and free Mg²⁺ rises), oxidation, nitrosylation, and glycogen depletion |
| RyR1 post-translational modifications | Oxidation, S-nitrosylation, phosphorylation, and calstabin 1 (FKBP12) depletion linked to a "leaky" RyR1 in chronic conditions and heavy exercise (extent debated) |
| Slowed SERCA reuptake | Slowed relaxation as SERCA is inhibited by ADP, Pi, acidosis, and oxidative changes, which raises resting Ca²⁺ in extreme fatigue |

**Low-frequency fatigue:** a force deficit that outlasts metabolic recovery and is typically attributed mainly to reduced SR Ca²⁺ release (possibly with T-tubule structural disruption). [Inference: the dominant mechanism may vary with exercise mode, and eccentric exercise strongly induces it.]

#### 4. Cross-Bridge Function and Myofibrillar Ca²⁺ Sensitivity

| Metabolite | Effect on Force and Contraction |
| --- | --- |
| Inorganic phosphate (Pi) | Reduces the number of strongly bound heads and force per head by reversing the Pi-release step of the cross-bridge cycle, and reduces Ca²⁺ sensitivity. Considered a leading contributor to force loss during intense exercise |
| H⁺ (acidosis) | Reduces force and shortening velocity modestly in skinned fibers at low temperature, with a markedly smaller effect near physiological temperature (≈30–35 °C). Also reduces Ca²⁺ sensitivity and affects glycolytic enzymes. Probably contributes more to slowing of relaxation and to effects on sensory afferents than to a primary force loss |
| ADP | Slows cross-bridge detachment, which can increase force slightly but lowers shortening velocity, and may inhibit SERCA |
| Reactive oxygen and nitrogen species (ROS/RNS) | Low levels are needed for normal force. Excess oxidation of myofibrillar proteins, RyR1, SERCA, and Na⁺/K⁺-ATPase can decrease function. Antioxidants have mixed effects |
| Mg²⁺ | Rises as ATP falls, inhibiting RyR1 and affecting cross-bridge function |
| Lowered ATP | Seldom falls enough to directly limit cross-bridges except in extreme conditions, but local ATP depletion in microdomains and decreased $\Delta G_{ATP}$ may matter |

**Force depression with Pi:** inorganic phosphate acts on a step prior to and associated with the power stroke. Raised Pi binds to the ADP·Pi-bound actomyosin state and reverses the transition to strong binding. [Inference: the exact structural mechanism and whether it fully explains force loss in vivo remain under study.]

#### 5. Energy Supply and Metabolic Limitation

- PCr depletion correlates with the fall in power during sprint exercise, and its resynthesis tracks power recovery.
- Glycogen depletion is associated with fatigue in prolonged exercise.
- Impaired oxygen delivery (hypoxia, reduced blood flow) accelerates fatigue by increasing reliance on non-oxidative ATP supply and metabolite accumulation.
- **Occlusion and blood flow:** sustained contractions above roughly 20–30% of maximum voluntary force compress vessels and restrict blood flow, which promotes metabolite accumulation. This is one reason isometric fatigue develops faster than dynamic fatigue at the same relative force.

#### 6. Structural Damage and Eccentric Fatigue

Repeated lengthening contractions cause sarcomere disruption, T-tubule damage, and membrane injury, producing prolonged force loss (days) and delayed-onset muscle soreness (DOMS). This is a different time course and mechanism from metabolic fatigue.

### Central Fatigue

Central fatigue is a reduction in voluntary activation, meaning the nervous system fails to drive the motor units maximally.

| Contributor | Description |
| --- | --- |
| Supraspinal fatigue | Decline in motor cortical output, quantifiable with transcranial magnetic stimulation (TMS) as a drop in voluntary activation and cortical silent period changes |
| Spinal factors | Reduced motoneuron excitability, decreased facilitation from muscle spindles, inhibition from group III and IV afferents |
| Afferent feedback | Group III/IV muscle afferents sense metabolites (H⁺, lactate, ATP, K⁺) and mechanical stress, and inhibit central drive, a mechanism that may limit exercise intensity and protect against excessive peripheral fatigue |
| Neuromodulators | Serotonin, dopamine, and noradrenaline influences ("central fatigue hypothesis" involving tryptophan and branched-chain amino acids), with mixed evidence |
| Perception of effort | Increased sense of effort and discomfort, influenced by motivation, arousal, and psychology |
| Thermal and hypoxic stress | Raised core temperature and low oxygen can reduce voluntary activation |

**Measurement of voluntary activation (interpolated twitch technique):** a supramaximal stimulus delivered during a maximal voluntary contraction (MVC) produces a superimposed twitch. The percentage of voluntary activation is:

$$VA\,(\%)=\left(1-\frac{\text{Superimposed twitch}}{\text{Resting potentiated twitch}}\right)\times100$$

A decrease in VA after exercise indicates central fatigue. Peripheral fatigue is quantified by the reduction in the evoked resting twitch (or the potentiated twitch) after exercise.

**Example: interpolated twitch calculation**

Before exercise, the superimposed twitch during MVC is 5 N and the resting potentiated twitch is 100 N, so $VA=95\%$. After fatiguing exercise, the superimposed twitch is 12 N and the resting twitch is 70 N:

$$VA=\left(1-\frac{12}{70}\right)\times100\approx83\%$$

The fall in VA (95% to 83%) indicates central fatigue, and the drop in the resting twitch (100 N to 70 N) indicates a peripheral component (30% reduction). [Inference: measured values depend on the stimulation technique and the muscle tested.]

### Lactate, Acidosis, and Metabolite Misconceptions

- **Lactate is produced continuously**, even at rest, and its blood concentration reflects the balance of production and clearance, not only oxygen insufficiency. Lactate is oxidized by muscle fibers, heart, and brain, and used by the liver (Cori cycle). The "lactate shuttle" concept describes lactate exchange between fibers and tissues.
- **Lactic acid versus lactate:** at physiological pH, lactic acid is nearly fully dissociated to lactate and H⁺. The H⁺ arises primarily from the net ATP hydrolysis during rapid glycolytic ATP turnover, not from lactate itself (a long-standing debate, with different views on the biochemical accounting). [Inference: this "acidosis from ATP hydrolysis" interpretation is widely discussed, but the practical effect on muscle pH is similar since lactate production and H⁺ rise coincide.]
- **DOMS is not caused by lactate.** Lactate returns to baseline within an hour or so after exercise, whereas DOMS peaks at 24–72 h and is associated with eccentric exercise and mechanical damage and inflammation.
- **pH:** intramuscular pH can fall from ~7.0 at rest to ~6.5–6.8 in severe exercise. Blood pH changes are smaller because of buffering.
- **Buffers:** bicarbonate, intracellular proteins and histidine-containing dipeptides (carnosine), phosphate, and the PCr reaction buffer H⁺. Sodium bicarbonate and β-alanine supplementation can modestly improve performance in some high-intensity efforts, with small effects that vary among individuals.

### Metabolic Thresholds and Fatigue Indicators

| Marker | Definition | Interpretation |
| --- | --- | --- |
| Lactate threshold (LT1) | First sustained rise in blood lactate above baseline | Upper limit of the moderate domain |
| Maximal lactate steady state (MLSS) | Highest work rate with stable lactate over time | Close to critical power |
| Critical power (CP) | Asymptote of the power–duration relationship | Boundary between heavy and severe domains |
| Ventilatory thresholds (VT1, VT2) | Breakpoints in ventilation versus work rate | Non-invasive correlates of the lactate thresholds |
| $\dot{V}O_{2max}$ | Maximal oxygen uptake | Integrates central and peripheral oxygen transport |
| Respiratory exchange ratio (RER) | $\dot{V}CO_2/\dot{V}O_2$ | ~0.7 indicates fat oxidation, ~1.0 indicates carbohydrate oxidation, and >1.0 may reflect hyperventilation and bicarbonate buffering |
| Muscle PCr and pH by ³¹P-MRS | Direct measures in muscle | PCr recovery rate indexes mitochondrial capacity |

**Example: RER and fuel mix**

Given RER = 0.85, the approximate fuel mix is about half fat and half carbohydrate (non-protein respiratory quotient tables give ~33% of energy from carbohydrate at 0.80, ~50% at 0.85, and ~67% at 0.90). [Inference: the table approximations ignore protein oxidation and non-steady-state effects.]

### Recovery

| Process | Typical Time Course | Notes |
| --- | --- | --- |
| PCr resynthesis | Half-time ≈ 20–60 s; near-complete within ~3–5 min | Requires oxygen. Occlusion of blood flow slows it |
| Lactate clearance and pH restoration | ~15–60 min | Active recovery can modestly speed lactate removal |
| Muscle glycogen resynthesis | ~12–48 h depending on carbohydrate intake | Faster with 1.0–1.2 g/kg/h carbohydrate intake in the first hours (a commonly cited range) and with insulin |
| Restoration of ion gradients | Seconds to minutes | Na⁺/K⁺-ATPase activity |
| Recovery from low-frequency fatigue | Hours to days | Particularly after eccentric work |
| Recovery from structural damage | Days to weeks | Involves satellite cells and inflammation |
| Central fatigue recovery | Minutes to hours | Depends on the task and sleep |

**Example: PCr recovery kinetics**

PCr recovers after exercise approximately as:

$$[PCr](t)=[PCr]_{rest}-\Delta[PCr]_{0}\,e^{-t/\tau_{PCr}}$$

With $\tau_{PCr}=40$ s and a depletion of 20 mmol/kg, after 80 s (two time constants) the deficit is $20\,e^{-2}=2.7$ mmol/kg, so recovery is about 86% complete.

### Adaptations: Training, Detraining, and Environment

| Stimulus | Energetic Adaptation |
| --- | --- |
| Endurance training | Increased mitochondrial content and enzyme activity, capillary density, myoglobin, fat oxidation, glycogen sparing, and faster $\dot{V}O_2$ kinetics; improved lactate clearance. Mediated by AMPK, calcineurin, CaMK, and PGC-1α |
| High-intensity interval training | Rapid increases in mitochondrial enzymes and buffering capacity, with improved $\dot{V}O_{2max}$ |
| Sprint and resistance training | Increased PCr and glycolytic enzyme capacity (variable), hypertrophy, and shift of IIX toward IIA |
| Creatine supplementation | Higher muscle creatine and PCr, with improved repeated sprint performance in many studies |
| Heat | Impaired performance via raised core temperature and central fatigue, with acclimatization improving plasma volume and sweating |
| Altitude and hypoxia | Reduced oxygen delivery, increased reliance on glycolysis early on, with acclimatization raising hemoglobin mass and altering ventilation |
| Detraining and disuse | Loss of mitochondrial content and oxidative enzymes within weeks, and reduced $\dot{V}O_{2max}$ |
| Aging | Reduced mitochondrial function and capillarity, slower $\dot{V}O_2$ kinetics, reduced type II fiber mass, and changed fatigue profile (older adults are sometimes more fatigue resistant in isometric tasks due to a slower contractile phenotype) |

### Clinical and Pathological Correlates

| Condition | Energetic or Fatigue Link |
| --- | --- |
| McArdle disease (glycogen phosphorylase deficiency) | Cannot mobilize muscle glycogen. Early exercise intolerance, cramps, "second wind" phenomenon as fat and blood glucose supply increases |
| Phosphofructokinase deficiency (Tarui disease) | Impaired glycolysis with exercise intolerance |
| Carnitine palmitoyltransferase II deficiency | Impaired long-chain fatty acid oxidation, with exertional rhabdomyolysis during prolonged exercise or fasting |
| Mitochondrial myopathies | Impaired oxidative phosphorylation. Early lactate rise, reduced $\dot{V}O_{2max}$, and exercise intolerance |
| Myoadenylate deaminase deficiency | Often asymptomatic, with variable symptoms |
| Myasthenia gravis | Fatigable weakness from reduced neuromuscular transmission |
| Chronic fatigue syndrome / ME and post-viral fatigue | Complex, incompletely understood disorders. Proposed mechanisms include central and metabolic factors [Speculation: no single energetic cause has been established] |
| Chronic heart failure and COPD | Reduced oxygen delivery and peripheral muscle changes (shift to glycolytic fiber phenotype, reduced mitochondrial content), lowering exercise tolerance |
| Rhabdomyolysis | Energy failure, membrane injury, and release of creatine kinase and myoglobin |
| Malignant hyperthermia | Uncontrolled Ca²⁺ release, with sustained ATP consumption and heat production |
| Sarcopenia | Reduced muscle mass and altered energetics with age |

### Measurement Methods

| Method | What It Measures |
| --- | --- |
| Indirect calorimetry (gas exchange) | Whole-body oxygen uptake, CO₂ output, and RER; estimates energy expenditure and substrate use |
| ³¹P-magnetic resonance spectroscopy | Intracellular PCr, Pi, ATP, and pH in vivo; PCr recovery kinetics |
| Near-infrared spectroscopy (NIRS) | Muscle oxygenation and blood volume (tissue-level estimate) |
| Muscle biopsy | Glycogen, metabolites, enzyme activities, fiber type, mitochondrial content |
| Blood sampling | Lactate, glucose, free fatty acids, catecholamines, ammonia |
| Isotope tracers | Substrate flux (e.g., glucose and fatty acid turnover) |
| Arteriovenous differences and blood flow | Local oxygen extraction and substrate uptake (Fick principle across a limb) |
| Calorimetry in isolated muscle | Heat production and mechanical work (Hill-type experiments) |
| Electromyography (EMG) | Muscle activation, M-wave, and frequency shift with fatigue |
| Twitch interpolation, TMS, electrical stimulation | Central versus peripheral fatigue |
| High-resolution respirometry | Mitochondrial oxygen flux in permeabilized fibers |

(svg_diagram) Schematic relation between time and force or power decline during repeated maximal contractions, comparing a fast glycolytic muscle and a slow oxidative muscle. The curves are illustrative.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-label="Fatigue curves for fast and slow muscle">
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">Force Decline During Repeated Stimulation (svg_diagram)</text>
<line x1="90" y1="70" x2="90" y2="330" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="330" x2="700" y2="330" stroke="currentColor" stroke-width="2" />
<text x="82" y="334" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="82" y="204" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0.5</text>
<text x="82" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">1.0</text>
<text x="24" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor" transform="rotate(-90 24 200)">Relative force (F / F initial)</text>
<text x="395" y="365" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Time of repeated stimulation (arbitrary units)</text>
<path d="M90,72 C180,76 230,120 290,190 C340,250 400,285 700,300" fill="none" stroke="#c0392b" stroke-width="3" />
<path d="M90,72 C250,74 420,82 560,100 C620,108 660,116 700,124" fill="none" stroke="#2e86de" stroke-width="3" />
<line x1="110" y1="390" x2="140" y2="390" stroke="#c0392b" stroke-width="3" />
<text x="148" y="394" font-family="sans-serif" font-size="12" fill="currentColor">Fast glycolytic muscle (rapid fatigue)</text>
<line x1="420" y1="390" x2="450" y2="390" stroke="#2e86de" stroke-width="3" />
<text x="458" y="394" font-family="sans-serif" font-size="12" fill="currentColor">Slow oxidative muscle (fatigue resistant)</text>
</svg>

The Burke fatigue index is a motor unit classification test, computed as the ratio of force after 2 min of repetitive stimulation to the initial force. FF units have a fatigue index below 0.25, FI units are in between, and FR and S units show an index of 0.75 or above.

### Worked Problem Set

**Problem 1: ATP turnover during a sprint**

A sprinter's working muscle (assume 10 kg) has an ATP demand of 1.5 mmol/kg/s during a maximal effort. Find the total ATP required for 6 s.

$$1.5\ mmol/kg/s\times10\ kg\times6\ s=90\ mmol\ ATP$$

Resting ATP stores and PCr in this muscle mass (≈6 + 25 mmol/kg × 10 kg = 310 mmol) could cover this demand, which is consistent with sprint ATP supply coming mostly from PCr and glycolysis for brief efforts. [Inference: the demand value is an assumed average, and actual ATP turnover varies during a sprint.]

**Problem 2: ATP yield comparison**

Compare the ATP gained per glucose unit of glycogen via anaerobic glycolysis with complete oxidation.

- Anaerobic: 3 ATP per glucose unit from glycogen
- Oxidative: ~30–32 ATP per glucose (slightly more from glycogen, because glycogenolysis saves one ATP)

Ratio: about 10:1 in favor of oxidative metabolism. Anaerobic glycolysis therefore consumes glycogen roughly ten times faster for the same ATP supply, which explains its limited capacity.

**Problem 3: Oxygen cost and energy expenditure**

A subject consumes 1.8 L O₂/min during steady-state exercise with RER 0.90. Using ~20.9 kJ/L as an average (RER 0.9 corresponds to a slightly higher value near 20.7–21.0 kJ/L), estimate energy expenditure for 30 min.

$$E=1.8\ L/min\times20.9\ kJ/L\times30\ min\approx1128\ kJ\approx270\ kcal$$

**Problem 4: Critical power**

Two time-trials on a cycle ergometer give 400 W for 150 s and 300 W for 450 s. Estimate $CP$ and $W'$.

Total work $=P\cdot t$: $60{,}000$ J (150 s) and $135{,}000$ J (450 s). The linear work–time model is $W_{lim}=CP\cdot t+W'$.

$$CP=\frac{135{,}000-60{,}000}{450-150}=250\ W$$



$$W'=60{,}000-250\times150=22{,}500\ J$$

Check at 450 s: $250\times450+22{,}500=135{,}000$ J, which matches.

**Problem 5: Force loss from reduced Ca²⁺ sensitivity**

A fiber has $K_{50}=1.0\ \mu M$ and Hill coefficient $n=4$ for the force–Ca²⁺ relation $F/F_{max}=[Ca]^n/([Ca]^n+K_{50}^n)$. During a tetanus the cytosolic Ca²⁺ is 1.5 µM. If fatigue lowers Ca²⁺ sensitivity so that $K_{50}$ rises to 1.3 µM while Ca²⁺ stays at 1.5 µM, find the change in relative force.

Before: $\dfrac{1.5^4}{1.5^4+1^4}=\dfrac{5.0625}{6.0625}=0.835$

After: $\dfrac{1.5^4}{1.5^4+1.3^4}=\dfrac{5.0625}{5.0625+2.856}=\dfrac{5.0625}{7.9185}=0.639$

Force falls by about 23% ((0.835 − 0.639)/0.835 ≈ 0.235). This illustrates why modest decreases in Ca²⁺ sensitivity or release can produce large force deficits on the steep part of the force–Ca²⁺ relation. [Inference: values are chosen for illustration.]

**Problem 6: Efficiency and heat**

A muscle performs 15 J of external work, and the total energy liberated is 60 J. Find efficiency and heat.

$$\eta=\frac{15}{60}=0.25,\qquad H=60-15=45\ J$$

### Common Misconceptions

- **Muscle does not "run out of ATP" at fatigue.** ATP is tightly defended, and fatigue typically occurs with only a modest fall in ATP. PCr and glycogen deplete, and metabolites accumulate.
- **Lactic acid does not cause DOMS.** DOMS follows mechanical damage, especially eccentric exercise, and appears one to three days later.
- **Lactate is not simply a waste product.** It is a fuel and a precursor for gluconeogenesis.
- **Anaerobic and aerobic systems are not on and off switches.** All systems operate simultaneously, with changing relative contributions.
- **Fatigue is not purely a muscle phenomenon.** Central drive and afferent feedback strongly influence performance.
- **Acidosis is not the sole or major cause of force loss at physiological temperature.** Pi, K⁺, Ca²⁺ handling, and ROS also contribute.
- **Efficiency is not 100%.** Most metabolic energy appears as heat, which is necessary for thermoregulation.
- **A high VO₂max alone does not determine endurance performance.** Lactate threshold, economy, and critical power also matter.

**Conclusion**

Muscle energetics describes how ATP is stored, regenerated, and spent. Cross-bridge cycling, Ca²⁺ pumping, and ion transport consume ATP, while the phosphocreatine system, anaerobic glycolysis, and oxidative phosphorylation resupply it over very different time scales and capacities. Fatigue emerges when the balance between ATP demand and supply, together with the accumulation of metabolites and ions, impairs neural drive, membrane excitation, Ca²⁺ release, and cross-bridge function. Peripheral and central mechanisms interact, and their relative importance depends on fiber type, exercise intensity and duration, environment, and training status. Quantitative frameworks (the Hill relation, efficiency calculations, oxygen uptake kinetics, and the critical power model) link molecular events to whole-body performance, and these frameworks continue to be refined by imaging, proteomic, and single-fiber work.

**Related Topics**

- Cross-bridge cycle and myosin kinetics
- Excitation–contraction coupling and calcium handling
- Muscle fiber types and motor unit recruitment
- Mitochondrial biogenesis, AMPK, and PGC-1α signaling
- Exercise physiology: oxygen uptake kinetics, lactate threshold, and critical power
- Carbohydrate and fat metabolism during exercise
- Thermoregulation and heat production in muscle
- Metabolic myopathies and mitochondrial disease
- Exercise-induced muscle damage and recovery
- Central nervous system control of voluntary activation