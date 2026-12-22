## Altitude and Diving Adaptations


### Overview

Altitude and diving expose the respiratory system to opposite extremes. At **high altitude**, the barometric pressure falls, so the inspired partial pressure of oxygen ($P_{O_2}$) drops even though the oxygen fraction stays at about 20.9%. In **diving**, ambient pressure rises, and breath-hold or compressed-gas diving changes gas volumes, gas partial pressures, and the duration for which oxygen can be supplied. Organisms cope through physiological acclimatization (reversible changes within an individual), genetic adaptation (heritable changes in populations or species), and behavioral or technological strategies.

**Terms used below**

- **Acclimatization:** reversible physiological adjustment of an individual to an environmental change over hours to weeks.
- **Adaptation:** heritable change, shaped by natural selection, that improves fitness in a given environment.
- **Hypoxemia:** reduced arterial $P_{O_2}$ ($P_{aO_2}$) or oxygen content.
- **Oxygen dissociation curve:** the sigmoidal plot of hemoglobin saturation against $P_{O_2}$. Its position is summarized by $P_{50}$, the $P_{O_2}$ at 50% saturation.
- **Bohr effect:** a decrease in hemoglobin $O_2$ affinity when pH falls or $P_{CO_2}$ rises.
- **Myoglobin:** a monomeric muscle heme protein with high $O_2$ affinity that stores $O_2$ in tissue.
- **Dalton's law:** total gas pressure equals the sum of the partial pressures of the component gases.
- **Boyle's law:** at constant temperature, gas volume is inversely proportional to pressure.

### Physical Principles

#### Barometric Pressure and Inspired Oxygen

Inspired $P_{O_2}$ in the trachea (humidified at 37 °C, where water vapor pressure is 47 mmHg) is:

$$P_{IO_2} = F_{IO_2}\,(P_B - P_{H_2O})$$

where $F_{IO_2} = 0.209$ is the inspired oxygen fraction and $P_B$ is barometric pressure. Approximate standard-atmosphere values:

| Altitude (m) | $P_B$ (mmHg) | $P_{IO_2}$ (mmHg) | Notes |
| --- | --- | --- | --- |
| 0 (sea level) | 760 | about 149 | Reference |
| 1,500 | about 635 | about 123 | Mild effects at exertion |
| 3,000 | about 523 | about 99 | Altitude illness possible |
| 4,500 | about 432 | about 80 | Marked hypoxemia |
| 5,500 | about 380 | about 70 | Near the limit of permanent human habitation |
| 8,849 (Everest summit) | about 250-253 | about 42-43 | Barometric pressure varies with season and weather |

Values are approximations from a standard atmosphere model and vary with latitude, season, and weather. Because pressure falls roughly exponentially with altitude, the percentage of oxygen does not change, but the partial pressure does.

#### The Alveolar Gas Equation

Alveolar $P_{O_2}$ depends on inspired $P_{O_2}$, alveolar $P_{CO_2}$, and the respiratory exchange ratio $R$:

$$P_{AO_2} = P_{IO_2} - \frac{P_{ACO_2}}{R}$$

Hyperventilation lowers $P_{ACO_2}$ and therefore partly protects $P_{AO_2}$. This is why ventilatory acclimatization matters at altitude.

#### Pressure and Gas Behavior Under Water

Pressure rises by about 1 atmosphere (atm) for every 10 m of seawater (msw), so absolute pressure at depth $d$ in meters is approximately:

$$P_{abs} \approx 1 + \frac{d}{10}\quad\text{(atm)}$$

| Depth (msw) | Absolute pressure (atm) | Lung volume (breath-hold, from 1 atm, Boyle's law) |
| --- | --- | --- |
| 0 | 1 | 100% |
| 10 | 2 | about 50% |
| 20 | 3 | about 33% |
| 30 | 4 | about 25% |
| 90 | 10 | about 10% |

Dalton's law means that gases breathed at depth have higher partial pressures. At 30 msw (4 atm) breathing air, the inspired $P_{O_2}$ is about 0.21 × 4 = 0.84 atm, and the inspired nitrogen partial pressure is about 0.79 × 4 = 3.16 atm. Henry's law states that dissolved gas concentration is proportional to partial pressure, so tissues absorb more gas at depth and release it on ascent.

```mermaid
flowchart LR
    A["Altitude: low barometric pressure"] --> B["Low inspired PO2"]
    B --> C["Hypoxemia"]
    D["Diving: high ambient pressure"] --> E["Gas volume compression (Boyle)"]
    D --> F["Higher gas partial pressures (Dalton)"]
    F --> G["More dissolved gas in tissues (Henry)"]
    E --> H["Barotrauma risk on ascent"]
    G --> I["Decompression sickness, narcosis, oxygen toxicity"]
    C --> J["Acclimatization or adaptation"]
    I --> K["Procedures and physiological adaptations"]
```

### Altitude Acclimatization in Humans

#### Time Course of Responses

| Response | Onset | Mechanism | Effect |
| --- | --- | --- | --- |
| **Hypoxic ventilatory response** | Seconds to minutes | Carotid body glomus cells detect low $P_{aO_2}$ and signal the brainstem | Increases minute ventilation, raising $P_{AO_2}$ |
| **Respiratory alkalosis** | Minutes to hours | Hyperventilation lowers $P_{aCO_2}$ | Raises pH, which limits the ventilatory increase and left-shifts the oxygen dissociation curve |
| **Renal bicarbonate excretion** | Hours to days | Kidneys excrete $HCO_3^-$, partially compensating alkalosis | Restores pH toward normal, which allows ventilation to rise further |
| **Ventilatory acclimatization** | Days to weeks | Increased carotid-body sensitivity and central changes | Progressive further increase in ventilation |
| **Increased heart rate and cardiac output** | Hours | Sympathetic activation | Maintains oxygen delivery at rest; cardiac output at submaximal work may later return toward baseline |
| **Plasma volume contraction** | Days | Fluid shifts and diuresis | Raises hemoglobin concentration (hemoconcentration) without raising red-cell mass |
| **Erythropoietin (EPO) rise** | Hours (peaks around 24-48 h, then declines) | Hypoxia-inducible factor (HIF) signaling in kidney | Stimulates erythropoiesis |
| **Increased red-cell mass** | Weeks | Sustained erythropoiesis | Raises oxygen-carrying capacity |
| **Increased 2,3-bisphosphoglycerate (2,3-BPG)** | Hours to days | Higher red-cell 2,3-BPG | Right-shifts the oxygen dissociation curve, favoring unloading |
| **Capillary and mitochondrial changes** | Weeks to months [magnitude varies] | HIF-mediated gene expression | May improve tissue oxygen extraction |

#### Hypoxia-Inducible Factor Pathway

The central molecular oxygen-sensing pathway involves **HIF** transcription factors.

- **Normoxia:** prolyl hydroxylase domain (PHD) enzymes, which require $O_2$, hydroxylate HIF-$\alpha$ subunits. The von Hippel-Lindau protein (VHL) then targets HIF-$\alpha$ for proteasomal degradation.
- **Hypoxia:** PHD activity falls, HIF-$\alpha$ accumulates, dimerizes with HIF-$\beta$, and activates target genes. Targets include *EPO*, vascular endothelial growth factor (*VEGF*), glycolytic enzymes, and glucose transporters.

This pathway links low $O_2$ to increased red-cell production, angiogenesis, and metabolic reprogramming.

#### Oxygen Dissociation Curve at Altitude

At moderate altitude, respiratory alkalosis tends to left-shift the curve, which improves loading in the lung. Rising 2,3-BPG tends to right-shift it, which improves unloading. The net shift depends on the altitude and the stage of acclimatization. At extreme altitude, alkalosis can dominate, favoring loading at very low $P_{O_2}$. Because the curve is steep in the middle and flat at the top, the relative advantage of increased affinity grows as $P_{aO_2}$ falls.

#### Maximal Oxygen Uptake

Maximal oxygen uptake ($\dot{V}_{O_2max}$) declines with altitude. A commonly cited approximation is a decline of roughly 6-10% per 1,000 m above about 1,500 m in unacclimatized people, though estimates vary with the fitness level of the individual and the study conditions. The decline reflects lower arterial oxygen content, and acclimatization recovers little of it.

The oxygen content equation shows why hemoglobin matters:

$$C_{aO_2} = 1.34\,[Hb]\,S_{aO_2} + 0.003\,P_{aO_2}$$

with $[Hb]$ in g/dL, $S_{aO_2}$ as a fraction, and $C_{aO_2}$ in mL $O_2$/dL. The 1.34 coefficient is a conventional clinical value that varies slightly among sources.

#### Altitude Illness

| Condition | Typical onset | Key features | Mechanism (partly uncertain) | Management principles |
| --- | --- | --- | --- | --- |
| **Acute mountain sickness (AMS)** | 6-12 h after ascent, commonly above about 2,500 m | Headache, nausea, fatigue, dizziness, poor sleep | Hypoxia-driven fluid shifts and intracranial pressure changes [mechanisms debated] | Stop ascent, rest, descend if worsening, acetazolamide, analgesics |
| **High-altitude cerebral edema (HACE)** | Usually after AMS, days at altitude | Ataxia, confusion, altered consciousness | Vasogenic and cytotoxic cerebral edema | Immediate descent, dexamethasone, supplemental oxygen, portable hyperbaric chamber |
| **High-altitude pulmonary edema (HAPE)** | 2-4 days after rapid ascent above about 2,500-3,000 m | Dyspnea at rest, cough, reduced exercise capacity, cyanosis | Hypoxic pulmonary vasoconstriction with uneven distribution, leading to high capillary stress and leaky capillaries | Descent, oxygen, nifedipine, avoid exertion |
| **Chronic mountain sickness (Monge's disease)** | After long residence at altitude | Excessive erythrocytosis, headache, cyanosis | Loss of acclimatization with excessive erythropoiesis | Descent, phlebotomy, or acetazolamide |
| **High-altitude retinopathy** | Variable | Retinal hemorrhages | Retinal vascular changes | Usually self-limited; descent if symptomatic |

Prevention emphasizes gradual ascent (a common guideline is to limit sleeping elevation gain above 3,000 m to about 300-500 m per day, with a rest day every 3-4 days), adequate hydration, and avoiding sedatives. Acetazolamide, a carbonic anhydrase inhibitor, induces a mild metabolic acidosis, which stimulates ventilation and speeds acclimatization. The specifics of dosing and treatment belong to clinical references. Medical guidance varies and should come from a clinician.

Hypoxic pulmonary vasoconstriction (HPV), the constriction of pulmonary arteries in poorly oxygenated lung regions, is beneficial locally because it diverts blood to better-ventilated regions. When it is global, as at altitude, it raises pulmonary artery pressure.

### Human Populations Adapted to Altitude

Three well-studied high-altitude populations show different adaptive strategies, which suggests convergent but distinct evolutionary solutions.

| Population | Region (altitude) | Characteristic features | Genetic associations (examples) |
| --- | --- | --- | --- |
| **Tibetans** | Tibetan Plateau (above about 3,500-4,500 m) | Elevated resting ventilation, relatively low hemoglobin concentration, high nitric oxide levels, increased blood flow, sustained oxygen saturation relative to Andeans | *EPAS1* (encodes HIF-2$\alpha$), *EGLN1* (encodes PHD2); *EPAS1* variant may have been introgressed from Denisovan-related archaic humans |
| **Andeans** | Altiplano (about 3,500-4,500 m) | Higher hemoglobin concentration, larger chest and lung volumes, higher oxygen saturation than expected from ventilation alone; higher susceptibility to chronic mountain sickness | Candidate loci include *EGLN1*, *PRKAA1*, *NOS2*; evidence is less consistent than for Tibetans |
| **Ethiopian highlanders (Amhara, Oromo)** | Ethiopian highlands (about 3,000-3,500 m) | Near-normal hemoglobin and oxygen saturation, with little elevation in hemoglobin | Different candidate genes (for example *BHLHE41*, *CIC*, *RORA*) [findings still developing] |

Evidence for causal links between specific gene variants and phenotypes is still being worked out, and many reported associations come from small studies [Unverified for some loci].

### Altitude Adaptations in Other Animals

| Species or group | Key adaptations |
| --- | --- |
| **Bar-headed goose** (*Anser indicus*) | Migrates over the Himalayas; hemoglobin with high oxygen affinity from amino acid substitutions; strong hypoxic ventilatory response; large lungs; extensive muscle capillarization; high cardiac output |
| **Andean hummingbirds and other high-altitude birds** | High-affinity hemoglobin variants; adjustments in flight muscle metabolism |
| **Deer mouse** (*Peromyscus maniculatus*) | Natural populations at high and low altitude show different hemoglobin $O_2$ affinity and thermogenic capacity; a classic system for studying genetic adaptation |
| **Llama, alpaca, vicuña (camelids)** | Hemoglobin with high $O_2$ affinity; smaller, elliptical red blood cells; effective loading at low $P_{O_2}$ |
| **Yak** | Large lungs and heart, high hemoglobin affinity, and genetic changes in hypoxia-related pathways |
| **Pika, other high-altitude small mammals** | Myoglobin and hemoglobin affinity adjustments, enhanced tissue capillary density |
| **Bats and other taxa** | Variable adaptations; not well characterized for many species |

Many high-altitude vertebrates show a **left-shifted** curve (high affinity), which favors loading in the thin air. Others rely on larger oxygen-delivery systems. The affinity strategy depends on the animal's metabolic demands and how far $P_{O_2}$ falls.

### Diving Physiology: Breath-Hold Divers

#### The Mammalian Diving Response

Diving mammals, and to a lesser extent humans, show a coordinated set of reflexes upon breath-hold submersion. Facial cold-water stimulation activates trigeminal afferents, with additional input from chemoreceptors and cortical signals.

| Component | Effect |
| --- | --- |
| **Bradycardia** | Heart rate slows, which reduces cardiac $O_2$ demand |
| **Peripheral vasoconstriction** | Blood flow to skin, muscle, and viscera falls, which conserves $O_2$ for the brain and heart |
| **Spleen contraction** | In some seals and humans, the spleen releases stored red cells and raises hematocrit [magnitude varies by species and individual] |
| **Apnea** | Breathing stops under the control of the brainstem |

In humans, the response is modest compared with seals and whales. It is stronger in cold water and during voluntary apnea.

#### Oxygen Stores and Consumption

Total body oxygen is distributed among the lungs, blood, and muscle (myoglobin). The proportion varies strongly by species.

| Species (approx.) | Lung | Blood | Muscle (myoglobin) |
| --- | --- | --- | --- |
| Humans | about 20-25% | about 55-60% | about 15-20% |
| Weddell seal | small (diving on exhalation or partial lung collapse) | about 60-70% | about 25-30% |
| Sperm whale and other deep divers | very small | large blood volume with high hematocrit | about 30-40% or more |

Proportions are approximate and differ among references.

Species adaptations that extend dive duration include:

1. **Large blood volume and high hemoglobin concentration** compared with similarly sized terrestrial mammals.
2. **High myoglobin concentrations** in muscle, giving a dark color. Myoglobin has a very high $O_2$ affinity ($P_{50}$ about 2-3 mmHg in many species). Elevated net surface charge may prevent myoglobin aggregation at high concentration (this has been proposed for diving mammals) [mechanism under study].
3. **Reduced metabolic rate** in non-essential tissues (metabolic depression), sometimes called regulated hypometabolism.
4. **Tolerance of lactate** and other waste products, with anaerobic metabolism supplementing aerobic metabolism in organs that tolerate low $O_2$.
5. **Large buffer capacity** to handle acidosis.
6. **Selective perfusion:** regional vasoconstriction directs oxygen to the brain, heart, and sometimes lung.

The **aerobic dive limit (ADL)** is the longest dive duration that does not lead to a significant rise in blood lactate. A simple estimate is:

$$ADL \approx \frac{O_{2,\,usable}}{\dot{V}_{O_2,\,dive}}$$

where $O_{2,\,usable}$ is the total usable oxygen store and $\dot{V}_{O_2,\,dive}$ is the oxygen consumption rate during the dive. Both factors change with the dive profile, making ADL a variable that is measured rather than computed exactly.

#### Lung and Gas Management at Depth

- **Alveolar collapse:** in deep-diving marine mammals, rib-cage compliance lets the chest compress and alveoli collapse at depth. Gas is forced into the rigid airways (trachea and bronchi), where little gas exchange occurs. This is thought to limit nitrogen uptake and reduce decompression sickness risk, though the exact mechanisms remain debated [Unverified in detail].
- **Surfactant composition:** adaptations may assist re-expansion of lungs after collapse.
- **Exhalation before diving:** many pinnipeds dive after exhaling, which minimizes the nitrogen load.

(svg_diagram) The chart below compares approximate fractions of total body oxygen stores held in lung, blood, and muscle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Approximate Body Oxygen Store Distribution, Schematic (svg_diagram)</text>

<line x1="150" y1="50" x2="150" y2="250" stroke="#222222" stroke-width="1.5" />
<line x1="150" y1="250" x2="650" y2="250" stroke="#222222" stroke-width="1.5" />
<g font-size="10" fill="#333333" text-anchor="middle">
<text x="150" y="266">0</text>
<text x="275" y="266">25</text>
<text x="400" y="266">50</text>
<text x="525" y="266">75</text>
<text x="650" y="266">100</text>
</g>
<text x="400" y="286" text-anchor="middle" font-size="11" fill="#222222">Share of total body O₂ store (%)</text>

<text x="144" y="86" text-anchor="end" font-size="11" fill="#222222">Human</text>
<rect x="150" y="68" width="110" height="28" fill="#1f77b4" />
<rect x="260" y="68" width="300" height="28" fill="#d62728" />
<rect x="560" y="68" width="90" height="28" fill="#2ca02c" />

<text x="144" y="141" text-anchor="end" font-size="11" fill="#222222">Weddell seal</text>
<rect x="150" y="123" width="25" height="28" fill="#1f77b4" />
<rect x="175" y="123" width="325" height="28" fill="#d62728" />
<rect x="500" y="123" width="150" height="28" fill="#2ca02c" />

<text x="144" y="196" text-anchor="end" font-size="11" fill="#222222">Deep-diving whale</text>
<rect x="150" y="178" width="15" height="28" fill="#1f77b4" />
<rect x="165" y="178" width="285" height="28" fill="#d62728" />
<rect x="450" y="178" width="200" height="28" fill="#2ca02c" />

<rect x="215" y="302" width="12" height="12" fill="#1f77b4" />
<text x="233" y="312" font-size="11" fill="#222222">Lung</text>
<rect x="300" y="302" width="12" height="12" fill="#d62728" />
<text x="318" y="312" font-size="11" fill="#222222">Blood</text>
<rect x="390" y="302" width="12" height="12" fill="#2ca02c" />
<text x="408" y="312" font-size="11" fill="#222222">Muscle (myoglobin)</text>
<text x="350" y="326" text-anchor="middle" font-size="9" fill="#555555">Illustrative values; real distributions vary by species, size, and source</text>
</svg>

#### Human Free Diving

- **Training and technique** extend breath-hold. Competitive free divers reach depths beyond 100 m on a single breath. The record values change over time, so current figures should be checked against the governing federations.
- **Glossopharyngeal insufflation (lung packing):** a technique that forces extra air into the lungs to raise lung volume. It carries risks including barotrauma and reduced venous return.
- **Hyperventilation before diving** lowers $P_{aCO_2}$ and delays the urge to breathe, but it does not increase oxygen stores meaningfully. It can allow hypoxia to develop without warning and is a recognized cause of **shallow-water blackout**.
- **Hypoxia at the end of a dive:** the fall in $P_{AO_2}$ occurs as lung volume re-expands on ascent and ambient pressure drops, so **ascent blackout** (loss of consciousness near the surface) is a recognized hazard.
- **Pulmonary risks:** lung squeeze (pulmonary barotrauma of descent) and negative-pressure pulmonary edema have been reported in deep breath-hold dives.

### Diving Physiology: Compressed-Gas (Scuba) Diving

#### Effects of Pressure on Gases

| Gas problem | Cause | Consequence |
| --- | --- | --- |
| **Barotrauma (ear, sinus, lung)** | Boyle's law: gas in closed spaces compresses on descent and expands on ascent | Middle-ear squeeze on descent; **pulmonary barotrauma of ascent** if a diver holds their breath, causing arterial gas embolism, pneumothorax, mediastinal emphysema |
| **Nitrogen narcosis** | Elevated nitrogen partial pressure affects neuronal function | Impaired judgment and coordination, typically noticeable around 30 msw on air and worsening with depth; onset and severity vary by individual |
| **Oxygen toxicity (central nervous system)** | High inspired $P_{O_2}$ (typically above about 1.4-1.6 atm in water) | Convulsions, with risk rising with partial pressure and exposure time |
| **Pulmonary oxygen toxicity** | Prolonged exposure to elevated $P_{O_2}$ (for example above about 0.5 atm for many hours) | Cough, chest discomfort, reduced vital capacity |
| **Decompression sickness (DCS)** | Dissolved inert gas (mostly nitrogen) comes out of solution as bubbles during ascent | Joint pain ("the bends"), neurological symptoms, skin changes, respiratory symptoms ("the chokes") |
| **Carbon dioxide retention (hypercapnia)** | Increased gas density raises work of breathing, equipment dead space, skip-breathing, and exertion | Headache, confusion, panic; raises narcosis and oxygen-toxicity risk |
| **High-pressure nervous syndrome (HPNS)** | Rapid compression to depths beyond about 150 msw using helium mixtures | Tremor, nausea, cognitive impairment |

Thresholds for narcosis and toxicity vary among individuals, and published limits are guidelines, not absolute safe values.

The **maximum operating depth (MOD)** for a gas mix with oxygen fraction $F_{O_2}$ and a chosen maximum partial pressure $P_{O_2,max}$ (in atm) is:

$$MOD\ (\text{msw}) = 10\left(\frac{P_{O_2,max}}{F_{O_2}} - 1\right)$$

For 32% oxygen nitrox with $P_{O_2,max} = 1.4$ atm:

$$MOD = 10\left(\frac{1.4}{0.32} - 1\right) = 10 \times 3.375 \approx 33.8\ \text{msw}$$

**Example**

```python
def partial_pressure(fraction, depth_msw):
    """Partial pressure (atm) of a gas fraction at depth in msw (absolute pressure = 1 + d/10)."""
    return fraction * (1 + depth_msw / 10.0)

def max_operating_depth(fo2, po2_max=1.4):
    """Maximum operating depth (msw) for an oxygen fraction and PO2 limit."""
    return 10.0 * (po2_max / fo2 - 1.0)

def lung_volume_fraction(depth_msw):
    """Fractional lung volume of a breath-hold diver vs. surface (Boyle's law, ideal case)."""
    return 1.0 / (1 + depth_msw / 10.0)

print(f"{'Mix':<12}{'FO2':>6}{'PO2 at 30 m (atm)':>20}{'MOD (m, PO2max 1.4)':>22}")
for name, fo2 in (("Air", 0.209), ("EAN32", 0.32), ("EAN36", 0.36)):
    print(f"{name:<12}{fo2:>6.3f}{partial_pressure(fo2, 30):>20.2f}{max_operating_depth(fo2):>22.1f}")

print()
print(f"{'Depth (m)':>10}{'Lung volume (% of surface)':>30}")
for d in (0, 10, 20, 30, 50, 90):
    print(f"{d:>10}{lung_volume_fraction(d) * 100:>30.1f}")
```

**Output**



```
Mix            FO2   PO2 at 30 m (atm)   MOD (m, PO2max 1.4)
Air          0.209                0.84                  56.9
EAN32        0.320                1.28                  33.8
EAN36        0.360                1.44                  28.9

 Depth (m)    Lung volume (% of surface)
         0                         100.0
         10                         50.0
         20                         33.3
         30                         25.0
         50                         16.7
         90                         10.0
```

The lung-volume calculation assumes an ideal, rigid-walled gas compression and ignores chest wall mechanics, blood shift into the thorax, and residual volume limits. Real lung volume behavior at depth differs.

#### Decompression Theory

**Haldane's approach** (introduced in 1908) treats tissues as compartments that take up and release inert gas with different half-times. Modern decompression algorithms build on this idea with multiple tissue compartments and tolerated supersaturation ratios ("M-values"), and some models also address bubble dynamics. The simplest single-compartment model of gas loading is exponential:

$$P_t(t) = P_{amb} + \left(P_0 - P_{amb}\right)e^{-kt}$$

where $P_t$ is the tissue inert-gas tension, $P_{amb}$ is the inspired inert-gas partial pressure, $P_0$ is the starting tension, and $k = \ln 2 / t_{1/2}$ is the rate constant for a compartment of half-time $t_{1/2}$.

Practical decompression includes controlled ascent rates, safety stops, and decompression stops. Algorithms differ and their predictions have not been fully validated, so dive computers and tables carry residual risk of DCS even when followed. Any use of such tools should follow certified training.

**Example**

```python
import math

def tissue_tension(p_start, p_inspired, half_time_min, t_min):
    """Single-compartment exponential inert-gas uptake/washout (Haldane-style)."""
    k = math.log(2) / half_time_min
    return p_inspired + (p_start - p_inspired) * math.exp(-k * t_min)

# Illustrative nitrogen loading at 30 msw on air for a 40-minute compartment
p_n2_surface = 0.79      # atm, tissue at surface equilibrium
p_n2_depth = 0.79 * 4.0  # atm at 30 msw (4 atm absolute)

print(f"{'Time at depth (min)':>20}{'Tissue N2 (atm)':>18}{'% of equilibrium':>20}")
for t in (0, 10, 20, 40, 80, 160):
    pt = tissue_tension(p_n2_surface, p_n2_depth, 40.0, t)
    frac = (pt - p_n2_surface) / (p_n2_depth - p_n2_surface) * 100
    print(f"{t:>20}{pt:>18.2f}{frac:>20.1f}")
```

**Output**



```
Time at depth (min)   Tissue N2 (atm)    % of equilibrium
                   0              0.79                 0.0
                  10              1.30                21.1
                  20              1.75                39.7
                  40              2.37                65.6
                  80              2.89                87.5
                 160              3.1                 97.1
```

The example is an illustration of exponential uptake only. It is not a decompression schedule and must not be used for dive planning.

#### Breathing Gas Mixtures

| Mix | Composition | Purpose and notes |
| --- | --- | --- |
| **Air** | about 21% $O_2$, 79% $N_2$ | Standard recreational diving |
| **Nitrox (enriched air)** | $O_2$ above 21% | Reduces nitrogen uptake; lowers MOD |
| **Heliox** | Helium and oxygen | Avoids nitrogen narcosis; lower gas density; helium conducts heat and distorts speech |
| **Trimix** | Oxygen, helium, nitrogen | Used for deep technical diving to reduce narcosis and oxygen toxicity |
| **Hydreliox, hydrox** | Specialized mixtures | Very deep or saturation applications [specialized use] |
| **Pure oxygen** | 100% $O_2$ | Used in shallow decompression stops and in rebreathers within strict depth limits |

#### Saturation and Hyperbaric Treatment

- **Saturation diving** keeps divers at pressure long enough that tissues equilibrate, so decompression time becomes independent of bottom time. Decompression may take days.
- **Hyperbaric oxygen therapy** is the standard treatment for decompression sickness and arterial gas embolism, using recompression to reduce bubble size and raise dissolved oxygen. Specific protocols belong to diving medicine references.
- **Immersion physiology:** hydrostatic pressure shifts blood centrally, increasing central blood volume and cardiac preload, which can promote diuresis and, in susceptible people, immersion pulmonary edema.

### Comparative Summary

| Challenge | Altitude | Diving (breath-hold) | Diving (compressed gas) |
| --- | --- | --- | --- |
| **Primary stress** | Low inspired $P_{O_2}$ | Limited $O_2$ store; rising pressure | Elevated partial pressures of $N_2$ and $O_2$; pressure changes |
| **Boyle's law role** | Minor (gas expansion in body cavities during ascent in aircraft) | Major (lung compression) | Major (barotrauma, gas embolism) |
| **Main acute limit** | Hypoxemia, altitude illness | Hypoxia and urge to breathe | DCS, narcosis, oxygen toxicity, gas supply |
| **Respiratory response** | Hyperventilation | Apnea, diving response | Controlled breathing; carbon dioxide management |
| **Hemoglobin and blood** | More red cells; higher 2,3-BPG | Spleen contraction; high Hb and blood volume in diving mammals | Not a primary adaptation |
| **Genetic adaptation** | Tibetan, Andean, Ethiopian populations; many animals | Marine mammals, some human groups | Limited evidence in humans [see below] |

### Human Genetic Adaptation to Diving

The **Bajau** ("sea nomads") of Southeast Asia perform repeated breath-hold dives for foraging. A 2018 study reported larger spleens in Bajau than in neighboring groups, even in members who do not dive, and associated this with a variant in *PDE10A*, a gene linked to thyroid hormone signaling. This is proposed to support a stronger spleen-contraction response, but the causal chain and the overall functional significance remain under investigation [Unverified in detail]. Other breath-hold diving groups, such as Japanese *ama* and Korean *haenyeo*, show physiological adaptations, including training effects on the diving response, but evidence for heritable adaptation is less established.

### Experimental Models and Measurement

| Method | Application |
| --- | --- |
| **Hypobaric chamber** | Simulates altitude in a controlled setting to study acclimatization and illness |
| **Normobaric hypoxia** | Reduces inspired $F_{IO_2}$ at sea-level pressure (tents, rooms, masks) |
| **Arterial blood gas and pulse oximetry** | Assess $P_{aO_2}$, $P_{aCO_2}$, pH, and saturation |
| **Hypoxic ventilatory response test** | Measures chemosensitivity to low $P_{O_2}$ |
| **Doppler ultrasound** | Detects venous gas bubbles after dives |
| **Dive loggers and biologgers** | Record depth, heart rate, and temperature of free-diving animals |
| **Genome-wide association and selection scans** | Identify loci under selection in high-altitude or diving populations |
| **Comparative hemoglobin and myoglobin biochemistry** | Measures $P_{50}$, cooperativity, and stability |

### Common Pitfalls

- **Percentage versus partial pressure:** air is about 21% oxygen at all altitudes. The problem at altitude is partial pressure, which is proportional to barometric pressure.
- **Acclimatization versus adaptation:** individual physiological adjustment is not heritable change. Both are different from short-term reflex responses.
- **More red cells is not always better:** very high hemoglobin concentration raises blood viscosity and can increase risk, as in chronic mountain sickness. Optimal values depend on the setting.
- **A left-shifted curve is not universally beneficial:** it helps loading in thin air but limits unloading in tissue. Animals and populations balance both.
- **Assuming all high-altitude populations use the same strategy:** Tibetans, Andeans, and Ethiopians differ in ventilation, hemoglobin levels, and genetics.
- **Hyperventilation before breath-hold diving:** it removes the $CO_2$ warning signal without increasing oxygen stores, raising blackout risk.
- **Breath-holding on ascent while using compressed gas:** gas in the lungs expands as pressure falls and can rupture lung tissue.
- **Applying simple formulas to dive planning:** textbook calculations such as MOD or single-compartment uptake illustrate principles but do not replace tested decompression algorithms and training.
- **Treating the diving response as identical across species:** humans show a weaker version than seals and whales, and humans lack many structural adaptations.

**Key Points**

- Altitude lowers inspired $P_{O_2}$ because barometric pressure falls, even though the oxygen fraction stays near 21%.
- Human acclimatization combines hyperventilation, renal compensation, EPO-driven erythropoiesis, and changes in 2,3-BPG, and it is mediated at the molecular level by the HIF pathway.
- Tibetan, Andean, and Ethiopian highland populations show distinct adaptive strategies, with *EPAS1* and *EGLN1* prominent in Tibetan adaptation.
- High-altitude animals commonly show high-affinity hemoglobin, enlarged oxygen-delivery systems, or both.
- Breath-hold divers and marine mammals rely on the diving response, large blood and myoglobin oxygen stores, and metabolic depression.
- Compressed-gas diving adds gas-law hazards: barotrauma (Boyle), narcosis and oxygen toxicity (Dalton), and decompression sickness (Henry).
- Dive planning tools carry residual risk, and illustrative calculations are not substitutes for training.

**Conclusion**

Altitude and diving adaptations show how the respiratory and cardiovascular systems respond when oxygen supply or ambient pressure departs from sea-level conditions. Altitude challenges oxygen loading through lower inspired partial pressure, and responses range from rapid ventilatory changes to evolved genetic variants. Diving challenges oxygen economy and gas management, and responses range from reflex circulatory adjustment to specialized oxygen storage in marine mammals. Understanding the underlying gas laws, hemoglobin and myoglobin properties, and regulatory pathways such as HIF makes it possible to interpret these adaptations across species and to understand human altitude illness and diving injuries.

**Related Topics**

- Oxygen dissociation curve and hemoglobin affinity
- Control of breathing and chemoreceptor reflexes
- Hypoxia-inducible factor signaling and oxygen sensing
- Carotid body physiology
- Hypoxic pulmonary vasoconstriction
- Erythropoiesis and erythropoietin regulation
- Population genetics and natural selection in humans
- Comparative physiology of marine mammals
- Decompression sickness and hyperbaric medicine
- Gas laws in respiratory physiology
- Thermoregulation in cold-water immersion
- Avian respiratory system and high-altitude flight