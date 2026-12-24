## Lung Mechanics and Ventilation


Lung mechanics is the quantitative study of how pressure, volume, flow, and time relate during breathing. Ventilation is the bulk movement of gas between the atmosphere and the alveoli. Gas exchange, the diffusion of O₂ and CO₂ across the alveolar–capillary membrane, is referenced here only where it constrains ventilation. This reference covers the physics of the respiratory pump, the elastic and resistive properties of the lungs and chest wall, measurement of volumes and flows, and the clinical and comparative applications of these principles.

**Key Points**

- Airflow is driven by pressure gradients between the airway opening and the alveoli, and those gradients are created by changing thoracic volume (Boyle's law).
- Inspiration is active (muscle work). Quiet expiration is passive (stored elastic energy).
- The lungs recoil inward and the chest wall recoils outward. Functional residual capacity (FRC) is the volume at which these forces balance.
- Compliance (volume change per unit pressure) describes elastic behavior. Airway resistance describes flow-dependent behavior.
- Surfactant lowers alveolar surface tension, raising compliance and stabilizing alveoli.
- Alveolar ventilation, not total minute ventilation, determines CO₂ elimination because of dead space.
- The product of resistance and compliance (the time constant) determines how quickly lung units fill and empty.

---

### Functional Anatomy for Mechanics

#### Airway and Alveolar Architecture

- **Conducting zone** (generations 0–16, trachea to terminal bronchioles): air transport only, with no gas exchange. Its volume is the anatomical dead space (about 150 mL in an adult).
- **Transitional and respiratory zones** (generations 17–23, respiratory bronchioles to alveolar sacs): alveoli appear and gas exchange occurs. Roughly 300–500 million alveoli provide an alveolar surface area on the order of 50–100 m².
- **Cross-sectional area** increases enormously toward the periphery, so gas velocity falls sharply. Diffusion dominates over bulk flow in the most distal airways.
- **Alveolar epithelium** has Type I cells (thin, form most of the surface area) and Type II cells (cuboidal, secrete surfactant, act as progenitors).

#### Pleura and Thoracic Cage

The visceral pleura covers the lung and the parietal pleura lines the chest wall and diaphragm. A thin film of pleural fluid couples them. The fluid film transmits motion and pressure but permits sliding. The pleural space is slightly subatmospheric at rest because the lung recoils inward while the chest wall recoils outward.

---

### Pressures That Govern Airflow

All respiratory pressures are conventionally expressed relative to atmospheric pressure (set to 0).

| Pressure | Symbol | Definition | Quiet breathing (approximate) |
| --- | --- | --- | --- |
| Atmospheric / airway opening | $P_{ao}$ | Pressure at the mouth or nose | 0 cmH₂O |
| Alveolar | $P_{alv}$ | Pressure in the alveoli | −1 (inspiration) to +1 (expiration) |
| Intrapleural | $P_{pl}$ | Pressure in the pleural space | −5 at end-expiration, −8 at end-inspiration |
| Transpulmonary | $P_L$ | $P_{alv} - P_{pl}$, the distending pressure of the lung | +5 to +8 |
| Chest wall (transmural) | $P_{cw}$ | $P_{pl} - P_{bs}$ (body surface pressure) | about −5 at FRC |
| Respiratory system | $P_{rs}$ | $P_{alv} - P_{bs}$ | 0 at FRC |

$$P_L = P_{alv} - P_{pl}$$



$$P_{rs} = P_{alv} - P_{bs} = P_L + P_{cw}$$

Airflow follows the pressure difference divided by airway resistance:

$$\dot{V} = \frac{P_{ao} - P_{alv}}{R_{aw}}$$

Unit conversion: 1 cmH₂O ≈ 0.735 mmHg ≈ 0.098 kPa ≈ 98.1 Pa.

#### Illustrative Pressures Through a Quiet Breath

| Phase | $P_{alv}$ | $P_{pl}$ | $P_L$ | Flow |
| --- | --- | --- | --- | --- |
| End-expiration (FRC) | 0 | −5 | +5 | 0 |
| Mid-inspiration (peak inspiratory flow) | −1 | −7.5 | +6.5 | into lung |
| End-inspiration | 0 | −8 | +8 | 0 |
| Mid-expiration (peak expiratory flow) | +1 | −5.5 | +6.5 | out of lung |

These are textbook-style approximations. Actual values vary with posture, age, lung disease, and measurement technique (for example, esophageal balloon estimates of $P_{pl}$).

#### Equation of Motion

Treating the respiratory system as a single elastic compartment with a single resistance (inertia neglected), the pressures balance as:

$$P_{mus}(t) + P_{aw}(t) = \frac{V(t)}{C_{rs}} + R_{rs}\,\dot{V}(t) + P_0$$

Here $P_{mus}$ is respiratory muscle pressure, $P_{aw}$ is pressure applied at the airway (for example, by a ventilator), $C_{rs}$ is respiratory-system compliance, $R_{rs}$ is respiratory-system resistance, and $P_0$ is the end-expiratory elastic recoil (PEEP plus any auto-PEEP). This single equation underlies both physiological interpretation and ventilator waveform analysis.

---

### Boyle's Law and the Breathing Cycle

At constant temperature, the pressure and volume of a gas are inversely related:

$$P_1V_1 = P_2V_2$$

Enlarging the thoracic cavity expands the lungs, which lowers alveolar pressure below atmospheric and draws air in. Reducing thoracic volume raises alveolar pressure and expels air.

**Example**

Suppose alveolar gas at 760 mmHg suddenly expands by 0.1% with no gas yet flowing in:

$$P_2 = \frac{760}{1.001} \approx 759.24\ \text{mmHg}$$

The fall of about 0.76 mmHg is roughly 1 cmH₂O below atmospheric. That is the size of the alveolar pressure dip seen in quiet inspiration. Because airways are open, gas flows in within milliseconds and keeps the dip small.

#### Sequence of Events

```mermaid
flowchart TD
    A["Neural drive: phrenic and intercostal nerves fire"] --> B["Diaphragm contracts and descends; external intercostals raise ribs"]
    B --> C["Thoracic cavity volume increases"]
    C --> D["Intrapleural pressure becomes more negative"]
    D --> E["Transpulmonary pressure rises; lungs expand"]
    E --> F["Alveolar volume increases; alveolar pressure falls below atmospheric (Boyle's law)"]
    F --> G["Air flows down the pressure gradient into the alveoli"]
    G --> H["Alveolar pressure equals atmospheric at end of inspiration; flow stops"]
    H --> I["Inspiratory muscles relax"]
    I --> J["Elastic recoil of lungs and chest wall reduces thoracic volume"]
    J --> K["Alveolar pressure rises above atmospheric"]
    K --> L["Air flows out: passive expiration"]
```

#### Quiet Versus Forced Breathing

| Feature | Quiet breathing | Forced or heavy breathing |
| --- | --- | --- |
| Inspiration | Diaphragm, external intercostals (active) | Adds scalenes, sternocleidomastoid, pectoralis minor, serratus anterior |
| Expiration | Passive elastic recoil | Active: abdominal muscles, internal intercostals |
| End-expiratory volume | FRC | Below FRC (into ERV) |
| Typical frequency | 12–16 breaths/min | Up to 40–60 breaths/min in maximal exercise |

---

### Respiratory Muscles and Thoracic Mechanics

| Muscle group | Innervation (approximate) | Role |
| --- | --- | --- |
| Diaphragm | Phrenic nerve (C3–C5) | Primary inspiratory muscle, contributes about two-thirds of quiet tidal volume |
| External and parasternal intercostals | Intercostal nerves (T1–T11) | Elevate ribs, stiffen the chest wall |
| Scalenes | Cervical nerves | Elevate upper ribs, often active even in quiet breathing |
| Sternocleidomastoid | Accessory nerve (CN XI) and C2–C3 | Accessory inspiration, raises sternum |
| Internal (interosseous) intercostals | Intercostal nerves | Depress ribs in forced expiration |
| Abdominal wall (rectus, obliques, transversus) | Lower thoracic and upper lumbar nerves | Forced expiration, cough, raise intra-abdominal pressure to push the diaphragm upward |

#### Diaphragm Mechanics

- The diaphragm is a dome-shaped muscle with a central tendon and costal and crural muscle portions. On contraction it descends about 1–2 cm in quiet breathing and considerably more (several centimeters) in deep breaths.
- Descent raises intra-abdominal pressure, pushing the abdominal wall outward. The costal fibers acting at the zone of apposition also lift and expand the lower rib cage.
- Unilateral diaphragm paralysis can produce paradoxical (upward) movement of the paralyzed hemidiaphragm during inspiration. This is a classic finding on a "sniff" fluoroscopy test.

#### Rib Cage Movements

- **Pump-handle movement** (upper ribs): the sternum and anterior ribs rise, increasing the anteroposterior diameter.
- **Bucket-handle movement** (lower ribs): the ribs swing outward and upward, increasing the transverse diameter.

---

### Elastic Properties: Compliance and Recoil

#### Definition of Compliance

$$C = \frac{\Delta V}{\Delta P}$$

Elastance is the reciprocal, $E = 1/C$. Static compliance is measured with no flow (for example, at an inspiratory hold). Dynamic compliance is measured during breathing and is affected by resistance. When there is no airflow obstruction, dynamic and static compliance are approximately equal.

Approximate normal values for an adult:

- Lungs alone: about 200 mL/cmH₂O
- Chest wall alone: about 200 mL/cmH₂O
- Combined respiratory system: about 100 mL/cmH₂O

The lung and chest wall act as springs in series, so their elastances add:

$$\frac{1}{C_{rs}} = \frac{1}{C_L} + \frac{1}{C_{cw}}$$

Check: $1/200 + 1/200 = 1/100$ per cmH₂O.

#### Determinants of Lung Recoil

1. **Tissue elasticity**: elastin and collagen fibers in alveolar walls and the interstitium.
2. **Surface tension**: the air–liquid interface lining the alveoli. In air-filled lungs, surface forces account for roughly two-thirds of the lung's elastic recoil at mid-volumes. Saline-filled lungs, which have no air–liquid interface, are far more compliant.

#### Pressure–Volume Relationships

The lungs and chest wall each have a characteristic pressure–volume (P–V) curve. Their sum gives the P–V curve of the total respiratory system. FRC is the volume at which the inward recoil of the lung ($P_L ≈ +5$) is exactly balanced by the outward recoil of the chest wall ($P_{cw} ≈ −5$), so $P_{rs} = 0$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Pressure-Volume Curves: Lung, Chest Wall, Total System (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="15" font-weight="bold">Pressure–Volume Curves: Lung, Chest Wall, Total System (svg_diagram)</text>
<line x1="100" y1="80" x2="100" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="100" y1="380" x2="590" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="95" y1="380" x2="100" y2="380" stroke="currentColor" /><text x="90" y="384" text-anchor="end">0</text>
<line x1="95" y1="320" x2="100" y2="320" stroke="currentColor" /><text x="90" y="324" text-anchor="end">20</text>
<line x1="95" y1="260" x2="100" y2="260" stroke="currentColor" /><text x="90" y="264" text-anchor="end">40</text>
<line x1="95" y1="200" x2="100" y2="200" stroke="currentColor" /><text x="90" y="204" text-anchor="end">60</text>
<line x1="95" y1="140" x2="100" y2="140" stroke="currentColor" /><text x="90" y="144" text-anchor="end">80</text>
<line x1="95" y1="80" x2="100" y2="80" stroke="currentColor" /><text x="90" y="84" text-anchor="end">100</text>
<line x1="140" y1="380" x2="140" y2="385" stroke="currentColor" /><text x="140" y="398" text-anchor="middle">−20</text>
<line x1="210" y1="380" x2="210" y2="385" stroke="currentColor" /><text x="210" y="398" text-anchor="middle">−10</text>
<line x1="280" y1="380" x2="280" y2="385" stroke="currentColor" /><text x="280" y="398" text-anchor="middle">0</text>
<line x1="350" y1="380" x2="350" y2="385" stroke="currentColor" /><text x="350" y="398" text-anchor="middle">10</text>
<line x1="420" y1="380" x2="420" y2="385" stroke="currentColor" /><text x="420" y="398" text-anchor="middle">20</text>
<line x1="490" y1="380" x2="490" y2="385" stroke="currentColor" /><text x="490" y="398" text-anchor="middle">30</text>
<line x1="560" y1="380" x2="560" y2="385" stroke="currentColor" /><text x="560" y="398" text-anchor="middle">40</text>
<line x1="280" y1="80" x2="280" y2="380" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="100" y1="260" x2="560" y2="260" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<path d="M280,350 C300,230 380,150 504,80" fill="none" stroke="#d9822b" stroke-width="2.5" />
<path d="M112,350 C190,330 290,230 322,80" fill="none" stroke="#3a9d5d" stroke-width="2.5" />
<path d="M119,350 C205,320 330,225 546,80" fill="none" stroke="#2a7ab0" stroke-width="3" />
<circle cx="280" cy="260" r="5" fill="currentColor" />
<circle cx="311" cy="260" r="4" fill="#d9822b" />
<circle cx="239" cy="260" r="4" fill="#3a9d5d" />
<text x="318" y="276">P_L ≈ +5</text>
<text x="236" y="250" text-anchor="end">P_cw ≈ −5</text>
<text x="566" y="264">FRC (≈40% TLC): P_rs = 0</text>
<text x="332" y="72" fill="#3a9d5d" font-weight="bold">Chest wall (P_cw)</text>
<text x="455" y="72" fill="#d9822b" font-weight="bold">Lung (P_L)</text>
<text x="552" y="76" fill="#2a7ab0" font-weight="bold">Total (P_rs)</text>
<text x="340" y="420" text-anchor="middle">Relaxation (static) pressure, cmH₂O</text>
<text transform="rotate(-90 32 230)" x="32" y="230" text-anchor="middle">Lung volume (% of TLC)</text>
<text x="380" y="440" text-anchor="middle" font-size="11">Schematic, not to scale; approximate adult values</text>
</svg>

#### Hysteresis

The inflation and deflation limbs of the lung P–V curve differ. At a given pressure the lung holds more volume on deflation than on inflation. Contributing factors include surfactant film behavior, recruitment of previously collapsed alveoli during inflation, and tissue viscoelasticity. Saline-filled lungs show much less hysteresis, which supports the role of surface forces.

#### Chest Wall Recoil

The chest wall has an equilibrium (relaxation) volume at roughly 60–70% of TLC. Below that volume it recoils outward. Above it, it recoils inward. At FRC the chest wall therefore pulls outward while the lung pulls inward. This is why a pneumothorax (air entering the pleural space) causes the lung to collapse inward and the chest wall to spring outward.

#### Compliance in Disease and Aging

| Condition | Compliance | Mechanism |
| --- | --- | --- |
| Emphysema | Lung compliance increased | Destruction of elastin and alveolar septa reduces recoil |
| Pulmonary fibrosis | Decreased | Excess collagen stiffens the interstitium |
| Pulmonary edema, ARDS | Decreased | Fluid-filled and collapsed alveoli, surfactant dysfunction |
| Neonatal respiratory distress syndrome | Decreased | Surfactant deficiency |
| Atelectasis | Decreased | Collapsed lung units reduce the volume available to expand |
| Normal aging | Lung compliance increased, chest wall compliance decreased | Loss of elastic recoil, stiffening of the thoracic cage |
| Obesity, kyphoscoliosis | Chest wall compliance decreased | Mass loading or skeletal deformity limits expansion |

---

### Surface Tension and Pulmonary Surfactant

#### Law of Laplace for Alveoli

For a sphere with a single air–liquid interface, the pressure needed to keep it inflated is:

$$P = \frac{2T}{r}$$

where $T$ is surface tension and $r$ is radius.

**Example**

For an alveolus with $r = 100\ \mu\text{m} = 0.01$ cm:

- Without surfactant, $T ≈ 50$ dyn/cm: $P = 2 \times 50 / 0.01 = 10{,}000$ dyn/cm², which is about 10 cmH₂O.
- With surfactant, $T ≈ 5$ dyn/cm (or lower at small volumes): $P ≈ 1$ cmH₂O.

If surface tension were constant, small alveoli (higher $P$) would empty into larger neighbors that are connected through the same airway, and the lung would become unstable.

#### Surfactant Composition and Source

- Produced by Type II alveolar epithelial cells, stored in lamellar bodies, and secreted into the alveolar lining fluid.
- Composition is roughly 90% lipid (dominated by phosphatidylcholine, much of it dipalmitoylphosphatidylcholine, DPPC) and about 10% protein.
- **SP-B and SP-C** are hydrophobic and essential for spreading and film stability.
- **SP-A and SP-D** are hydrophilic collectins involved in innate host defense.

#### Functions

1. Reduces surface tension, increasing compliance and lowering the work of breathing.
2. Stabilizes alveoli of different sizes because surface tension falls as the film is compressed at small radii (surface tension depends on area).
3. Reduces the inward surface force that would otherwise pull fluid from capillaries into the alveolar space, helping keep alveoli dry.
4. Supports innate immunity (SP-A, SP-D).

Alveolar interdependence (alveoli share walls and tether one another) provides additional stability.

#### Clinical Relevance

- **Neonatal respiratory distress syndrome (NRDS)**: premature infants have insufficient surfactant. Surfactant synthesis begins in the late second trimester and is generally adequate near term. Antenatal corticosteroids accelerate maturation, and exogenous surfactant replacement is standard therapy.
- The lecithin/sphingomyelin ratio in amniotic fluid has historically been used to assess fetal lung maturity (a ratio of about 2 or more suggests maturity).
- **ARDS** involves surfactant inactivation and dysfunction, one reason the lung becomes stiff and prone to collapse.

---

### Airway Resistance and Dynamic Mechanics

#### Poiseuille's Law

For steady laminar flow of a Newtonian fluid in a rigid tube:

$$R = \frac{8\eta l}{\pi r^4}$$

where $\eta$ is viscosity, $l$ is length, and $r$ is radius. Resistance scales with $1/r^4$, so halving the radius raises resistance sixteen-fold. Small changes in airway caliber (bronchoconstriction, mucus, edema) produce large changes in resistance and flow.

#### Laminar, Transitional, and Turbulent Flow

The Reynolds number predicts the flow regime:

$$Re = \frac{\rho v d}{\eta}$$

Where $\rho$ is gas density, $v$ is mean velocity, and $d$ is tube diameter. In straight tubes, flow becomes turbulent when $Re$ exceeds roughly 2000. Branching points and irregular surfaces cause transitional or turbulent flow at lower values. Turbulence is common in the trachea and large bronchi at high flow rates and rare in small airways. A general description of pressure drop across the airways is the Rohrer equation:

$$\Delta P = K_1\dot{V} + K_2\dot{V}^2$$

The first term reflects laminar flow and the second reflects turbulent flow. Low-density gas mixtures (heliox) can reduce the turbulent component and lower the work of breathing in some upper-airway obstructions. The degree of benefit varies with the clinical situation.

#### Where Is Resistance?

Total airway resistance in a healthy adult is on the order of 0.5–2 cmH₂O per L/s. Most resistance resides in the upper airway (nose, pharynx, larynx) and the first several generations of bronchi. The small airways (internal diameter under about 2 mm) contribute only a minor fraction of total resistance in health because there are so many of them in parallel and their combined cross-sectional area is large. This makes small-airway disease "silent" on routine resistance measures and detectable mainly through tests such as frequency dependence of compliance or flow at low lung volumes.

#### Determinants of Airway Resistance

| Factor | Effect | Mechanism |
| --- | --- | --- |
| Lung volume | Resistance decreases as volume increases | Radial traction by surrounding parenchyma widens airways |
| Parasympathetic tone | Increases resistance | Vagal acetylcholine acts on M3 muscarinic receptors, constricting bronchial smooth muscle |
| β₂-adrenergic stimulation | Decreases resistance | Circulating epinephrine and β₂-agonists relax smooth muscle (human airways have sparse direct sympathetic innervation) |
| Inflammatory mediators | Increase resistance | Histamine and cysteinyl leukotrienes cause bronchoconstriction and edema |
| Mucus, secretions, edema | Increase resistance | Narrow the lumen |
| Gas density and viscosity | Higher density raises turbulent resistance | Relevant at high flow or in hyperbaric or helium–oxygen conditions |
| Airway wall integrity | Loss of cartilage or tone increases collapsibility | Tracheobronchomalacia, emphysematous loss of tethering |
| Route of breathing | Nasal breathing adds substantial resistance (about half of total) | Narrow nasal passages and turbinates |

#### Dynamic Compression and Flow Limitation

During forced expiration, pleural pressure becomes positive and compresses the airways. Moving from the alveolus toward the mouth, the intraluminal pressure falls from $P_{alv}$ to zero. At some point (the equal pressure point), intraluminal pressure equals the surrounding pleural pressure. Downstream of this point the airway is subject to net compressive transmural pressure and narrows.

Consequently, over most of the forced expiratory range, maximal flow depends on the lung's elastic recoil pressure and the resistance of the airways upstream of the equal pressure point, not on how hard the subject pushes. This is called effort independence.

- In emphysema, recoil is reduced and upstream resistance is increased, shifting the equal pressure point toward the alveoli so airways collapse earlier.
- Pursed-lip breathing raises intraluminal pressure and shifts the equal pressure point toward the mouth, which can reduce airway collapse in some patients.

#### Flow–Volume Loops

A flow–volume loop plots flow against volume during a maximal forced expiration followed by a maximal inspiration.

| Pattern | Typical loop appearance |
| --- | --- |
| Normal | Rapid rise to peak expiratory flow, near-linear decline, rounded inspiratory limb |
| Obstructive (asthma, COPD) | Reduced peak, scooped (concave) expiratory limb, high residual volume |
| Restrictive | Small loop of near-normal shape, reduced FVC, relatively high flows for the volume |
| Fixed upper-airway obstruction | Flattened plateau on both limbs |
| Variable extrathoracic obstruction | Inspiratory plateau |
| Variable intrathoracic obstruction | Expiratory plateau |

---

### Time Constants and Regional Inhomogeneity

A lung unit has a mechanical time constant equal to the product of its resistance and compliance:

$$\tau = R \times C$$

During passive emptying, volume above the relaxation volume decays exponentially:

$$V(t) = V_0 e^{-t/\tau}$$

The fraction emptied at time $t$ is $1 - e^{-t/\tau}$.

| Elapsed time | Fraction emptied |
| --- | --- |
| $1\tau$ | about 63% |
| $2\tau$ | about 86% |
| $3\tau$ | about 95% |
| $4\tau$ | about 98% |
| $5\tau$ | about 99% |

**Example**

For a healthy respiratory system: $R = 3$ cmH₂O/(L/s) and $C = 0.100$ L/cmH₂O give $\tau = 0.30$ s. About 99% of the tidal volume is expelled within $5\tau = 1.5$ s, which is much shorter than a typical expiratory time.

For severe obstruction: $R = 15$ and $C = 0.120$ give $\tau = 1.8$ s. Over a 3 s expiration, only $1 - e^{-3/1.8} \approx 81\%$ of the tidal volume is expelled. The remainder is trapped, causing dynamic hyperinflation and intrinsic PEEP (auto-PEEP). With $V_T = 0.5$ L, the trapped volume is about 94 mL, which corresponds to about 0.8 cmH₂O of auto-PEEP ($94/120$).

Because disease affects regions unevenly, lung units with long time constants fill and empty slowly. At higher breathing frequencies, they receive less ventilation. This produces frequency dependence of compliance, an early marker of small-airway disease.

---

### Work of Breathing

The mechanical work performed by the respiratory muscles is the integral of pressure over volume:

$$W = \int P\,dV$$

It has two major components:

- **Elastic work**: stretching the lungs and chest wall, stored as potential energy and largely recovered during passive expiration.
- **Resistive work**: overcoming airway and tissue frictional resistance to flow, dissipated as heat.

Elastic work rises with deep breaths, and resistive work rises with fast breaths and high flows. For a given alveolar ventilation, there is an optimal frequency that minimizes total work. Patients with stiff lungs (restrictive disease) tend toward rapid shallow breathing, and patients with obstruction tend toward slow deep breathing, consistent with minimizing the dominant load.

In healthy resting adults the oxygen cost of breathing is a small fraction (on the order of a few percent) of total oxygen consumption. It can rise to a large fraction during heavy exercise or severe respiratory disease. Respiratory muscle fatigue is a major cause of ventilatory failure.

---

### Lung Volumes, Capacities, and Measurement

#### Spirogram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Spirogram: Lung Volumes and Capacities (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="15" font-weight="bold">Spirogram: Lung Volumes and Capacities (svg_diagram)</text>
<line x1="80" y1="80" x2="80" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="380" x2="500" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="75" y1="380" x2="80" y2="380" stroke="currentColor" /><text x="70" y="384" text-anchor="end">0</text>
<line x1="75" y1="330" x2="80" y2="330" stroke="currentColor" /><text x="70" y="334" text-anchor="end">1</text>
<line x1="75" y1="280" x2="80" y2="280" stroke="currentColor" /><text x="70" y="284" text-anchor="end">2</text>
<line x1="75" y1="230" x2="80" y2="230" stroke="currentColor" /><text x="70" y="234" text-anchor="end">3</text>
<line x1="75" y1="180" x2="80" y2="180" stroke="currentColor" /><text x="70" y="184" text-anchor="end">4</text>
<line x1="75" y1="130" x2="80" y2="130" stroke="currentColor" /><text x="70" y="134" text-anchor="end">5</text>
<line x1="75" y1="80" x2="80" y2="80" stroke="currentColor" /><text x="70" y="84" text-anchor="end">6</text>
<line x1="80" y1="90" x2="510" y2="90" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="80" y1="240" x2="510" y2="240" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="80" y1="265" x2="510" y2="265" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="80" y1="320" x2="510" y2="320" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<path d="M90,265 C98,265 107,240 115,240 C123,240 132,265 140,265 C148,265 157,240 165,240 C173,240 182,265 190,265 C198,265 207,240 215,240 C223,240 232,265 240,265 C255,265 270,90 290,90 L305,90 C330,90 355,320 380,320 L395,320 C410,320 420,265 435,265 C443,265 452,240 460,240 C468,240 477,265 485,265" fill="none" stroke="#2a7ab0" stroke-width="2.5" />
<text x="165" y="228" text-anchor="middle">Quiet tidal breathing</text>
<text x="262" y="118" text-anchor="end">Maximal inspiration</text>
<text x="365" y="170">Maximal expiration</text>
<text x="555" y="72" text-anchor="middle" font-weight="bold">Volumes</text>
<text x="665" y="72" text-anchor="middle" font-weight="bold">Capacities</text>
<line x1="510" y1="90" x2="510" y2="240" stroke="currentColor" stroke-width="1.5" /><line x1="505" y1="90" x2="515" y2="90" stroke="currentColor" /><line x1="505" y1="240" x2="515" y2="240" stroke="currentColor" />
<text x="520" y="170">IRV ≈ 3.0 L</text>
<line x1="510" y1="240" x2="510" y2="265" stroke="currentColor" stroke-width="1.5" /><line x1="505" y1="265" x2="515" y2="265" stroke="currentColor" />
<text x="520" y="257">TV ≈ 0.5 L</text>
<line x1="510" y1="265" x2="510" y2="320" stroke="currentColor" stroke-width="1.5" /><line x1="505" y1="320" x2="515" y2="320" stroke="currentColor" />
<text x="520" y="297">ERV ≈ 1.1 L</text>
<line x1="510" y1="320" x2="510" y2="380" stroke="currentColor" stroke-width="1.5" /><line x1="505" y1="380" x2="515" y2="380" stroke="currentColor" />
<text x="520" y="353">RV ≈ 1.2 L</text>
<line x1="620" y1="90" x2="620" y2="265" stroke="currentColor" stroke-width="1.5" /><line x1="615" y1="90" x2="625" y2="90" stroke="currentColor" /><line x1="615" y1="265" x2="625" y2="265" stroke="currentColor" />
<text transform="rotate(-90 634 177)" x="634" y="177" text-anchor="middle">IC ≈ 3.5 L</text>
<line x1="620" y1="265" x2="620" y2="380" stroke="currentColor" stroke-width="1.5" /><line x1="615" y1="380" x2="625" y2="380" stroke="currentColor" />
<text transform="rotate(-90 634 322)" x="634" y="322" text-anchor="middle">FRC ≈ 2.3 L</text>
<line x1="665" y1="90" x2="665" y2="320" stroke="currentColor" stroke-width="1.5" /><line x1="660" y1="90" x2="670" y2="90" stroke="currentColor" /><line x1="660" y1="320" x2="670" y2="320" stroke="currentColor" />
<text transform="rotate(-90 679 205)" x="679" y="205" text-anchor="middle">VC ≈ 4.6 L</text>
<line x1="710" y1="90" x2="710" y2="380" stroke="currentColor" stroke-width="1.5" /><line x1="705" y1="90" x2="715" y2="90" stroke="currentColor" /><line x1="705" y1="380" x2="715" y2="380" stroke="currentColor" />
<text transform="rotate(-90 724 235)" x="724" y="235" text-anchor="middle">TLC ≈ 5.8 L</text>
<text transform="rotate(-90 28 230)" x="28" y="230" text-anchor="middle">Lung volume (L)</text>
<text x="290" y="410" text-anchor="middle">Time →</text>
<text x="380" y="436" text-anchor="middle" font-size="11">Typical adult values (approximate); RV, FRC and TLC require non-spirometric methods</text>
</svg>

#### Standard Definitions

| Term | Symbol | Definition | Typical value (young adult male, approximate) |
| --- | --- | --- | --- |
| Tidal volume | $V_T$ | Gas moved per quiet breath | 500 mL |
| Inspiratory reserve volume | IRV | Maximum additional inhalation after a quiet inspiration | 3000 mL |
| Expiratory reserve volume | ERV | Maximum additional exhalation after a quiet expiration | 1100 mL |
| Residual volume | RV | Gas remaining after maximal exhalation | 1200 mL |
| Inspiratory capacity | IC | $V_T$ + IRV | 3500 mL |
| Functional residual capacity | FRC | ERV + RV | 2300 mL |
| Vital capacity | VC | IRV + $V_T$ + ERV | 4600 mL |
| Total lung capacity | TLC | VC + RV | 5800 mL |

Values are roughly 20–25% lower in adult women of similar age and depend on height, age, sex, ancestry, and posture. Current guidance favors race-neutral reference equations (for example, GLI Global 2022) for interpreting spirometry.

#### Dynamic Measurements

- **FVC** (forced vital capacity): total volume exhaled in a maximal forced expiration after a maximal inspiration.
- **FEV₁**: volume exhaled in the first second of the forced maneuver.
- **FEV₁/FVC**: ratio used to detect airflow obstruction.
- **PEF** (peak expiratory flow) and **FEF₂₅₋₇₅** (mean flow over the middle half of FVC).
- **MVV** (maximum voluntary ventilation): maximal sustained ventilation over a short period.

Quality criteria (per ATS/ERS spirometry guidance): at least three acceptable maneuvers, the two largest FVC and FEV₁ values agreeing within about 150 mL, a small back-extrapolated volume (under 5% of FVC or 100 mL), and an adequate exhalation duration or plateau.

#### Measuring Absolute Volumes

Spirometry cannot measure RV, FRC, or TLC because it measures only volume changes at the mouth. Three techniques are used:

1. **Inert gas (helium) dilution**: the subject rebreathes from a closed spirometer containing a known helium concentration until equilibrium. Conservation of helium gives:

$$FRC = V_s\left(\frac{F_{He,i}}{F_{He,f}} - 1\right)$$

where $V_s$ is spirometer volume and $F_{He,i}$ and $F_{He,f}$ are the initial and final helium fractions. This measures only gas that communicates with the airways, so it underestimates volume in obstructive disease with trapped gas.

2. **Nitrogen washout**: the subject breathes 100% O₂, and the total volume of N₂ expired is used to calculate FRC.
3. **Body plethysmography**: the subject pants against a closed shutter inside a sealed box. Applying Boyle's law to the change in mouth pressure and box volume gives the thoracic gas volume:

$$V_{TG} = (P_B - P_{H_2O})\,\frac{\Delta V}{\Delta P_{mouth}}$$

This includes non-communicating gas and is considered the reference method.

**Example**

A subject rebreathes from a 3.0 L spirometer initially containing 10% helium. Equilibrium helium concentration is 5.7%:

$$FRC = 3.0\left(\frac{10}{5.7} - 1\right) \approx 2.26\ \text{L}$$

#### BTPS Correction

Volumes measured at ambient conditions (ATPS) are converted to body conditions (BTPS: 37 °C, ambient pressure, water-saturated):

$$V_{BTPS} = V_{ATPS}\times\frac{310}{273+T}\times\frac{P_B - P_{H_2O}(T)}{P_B - 47}$$

**Example**

At $T = 25$ °C, $P_B = 760$ mmHg, and $P_{H_2O}(25\,°C) ≈ 23.8$ mmHg, the factor is about 1.074. A 4.00 L spirometer reading corresponds to about 4.30 L at BTPS.

---

### Ventilation: Minute, Dead Space, and Alveolar

#### Core Equations

$$\dot{V}_E = V_T \times f$$



$$\dot{V}_A = (V_T - V_D)\times f$$

$\dot{V}_E$ is minute ventilation, $\dot{V}_A$ is alveolar ventilation, $V_D$ is dead space volume, and $f$ is respiratory frequency.

#### Dead Space

- **Anatomical dead space**: the conducting airways. About 150 mL in an adult, roughly 2 mL/kg of ideal body weight.
- **Alveolar dead space**: ventilated alveoli that receive no blood flow (no gas exchange).
- **Physiological dead space**: anatomical plus alveolar dead space. It is measured with the Bohr equation (Enghoff modification):

$$\frac{V_D}{V_T} = \frac{P_{aCO_2} - P_{\bar{E}CO_2}}{P_{aCO_2}}$$

where $P_{\bar{E}CO_2}$ is the mixed expired CO₂ partial pressure. The normal $V_D/V_T$ is about 0.2–0.35.

**Example**

With $P_{aCO_2} = 40$ mmHg and $P_{\bar{E}CO_2} = 28$ mmHg: $V_D/V_T = 12/40 = 0.30$. For $V_T = 500$ mL, $V_D = 150$ mL.

Equipment (masks, snorkels, ventilator tubing) adds dead space, which lowers alveolar ventilation at a given minute ventilation.

#### Alveolar Ventilation and CO₂

Because CO₂ in the alveolus is determined by the balance between CO₂ production and its washout by alveolar ventilation:

$$P_{ACO_2} = K\,\frac{\dot{V}_{CO_2}}{\dot{V}_A}$$

With $\dot{V}_{CO_2}$ in mL/min (STPD) and $\dot{V}_A$ in L/min (BTPS), $K ≈ 0.863$ mmHg. Halving alveolar ventilation roughly doubles alveolar and arterial $P_{CO_2}$ if CO₂ production is unchanged.

- **Hypoventilation**: $P_{aCO_2}$ above about 45 mmHg.
- **Hyperventilation**: $P_{aCO_2}$ below about 35 mmHg.

**Example**

Three breathing patterns with the same minute ventilation (6 L/min), $V_D = 150$ mL, and $\dot{V}_{CO_2} = 200$ mL/min:

| Pattern | $V_T$ (mL) | $f$ (/min) | $\dot{V}_E$ (L/min) | $\dot{V}_A$ (L/min) | $P_{ACO_2}$ (mmHg) |
| --- | --- | --- | --- | --- | --- |
| Normal | 500 | 12 | 6.0 | 4.2 | 41.1 |
| Rapid shallow | 250 | 24 | 6.0 | 2.4 | 71.9 |
| Slow deep | 1000 | 6 | 6.0 | 5.1 | 33.8 |

The same minute ventilation yields very different alveolar ventilation, because dead space is a fixed cost per breath.

---

### Regional Distribution of Ventilation

#### Gravity and the Pleural Pressure Gradient

In the upright lung, pleural pressure is more negative at the apex than at the base (a gradient of roughly 0.25 cmH₂O per cm of lung height). Consequently:

- **Apical alveoli** experience a larger distending pressure, are more expanded at rest, and sit on the flatter, less compliant part of the P–V curve.
- **Basal alveoli** are smaller at rest, sit on the steep part of the curve, and receive a larger share of each inspired breath.

Ventilation per unit lung volume is therefore greater at the base in the upright posture. The gradient largely disappears in microgravity and is redistributed with body position.

#### Airway Closure

At low lung volumes (near RV), dependent small airways can close. Closing volume is the lung volume above RV at which this begins, and closing capacity is closing volume plus RV. When closing capacity exceeds FRC (more likely in older adults, smokers, and in the supine position), some airways close during normal tidal breathing, which promotes atelectasis and ventilation–perfusion mismatch. Tests such as single-breath nitrogen washout (the phase III slope and closing volume) are used to probe this behavior.

#### Collateral Ventilation

Interalveolar pores (of Kohn), bronchiole–alveolar channels (of Lambert), and interbronchiolar channels provide collateral pathways between neighboring lung units. They can limit atelectasis behind an obstructed airway and allow gas redistribution between units with different time constants.

---

### Control of Ventilation

The brainstem generates a rhythmic pattern that is modulated by chemical and mechanical feedback.

- **Rhythm generation**: the pre-Bötzinger complex in the ventrolateral medulla is a key inspiratory rhythm generator.
- **Dorsal respiratory group** (nucleus tractus solitarius): primarily inspiratory neurons and a hub for vagal and glossopharyngeal afferent input.
- **Ventral respiratory group**: contains both inspiratory and expiratory neurons, important for active expiration and forced breathing.
- **Pontine respiratory group** (parabrachial and Kölliker–Fuse nuclei): fine-tunes the transition between inspiration and expiration.
- **Central chemoreceptors** (medulla): respond to changes in brain interstitial and CSF pH driven by arterial $P_{CO_2}$. This is the dominant drive in normal breathing.
- **Peripheral chemoreceptors** (carotid and aortic bodies): respond to low $P_{aO_2}$ (marked response below about 60 mmHg), elevated $P_{CO_2}$, and acidosis.
- **Mechanoreceptors**: slowly adapting pulmonary stretch receptors mediate the Hering–Breuer inflation reflex (weak in adult humans at normal tidal volumes), rapidly adapting irritant receptors trigger cough and bronchoconstriction, and C-fiber (J) receptors respond to interstitial edema and inflammation.

---

### Clinical Patterns of Mechanical Dysfunction

#### Obstructive Versus Restrictive Disease

| Parameter | Obstructive (asthma, COPD) | Restrictive (fibrosis, chest wall disease, neuromuscular weakness) |
| --- | --- | --- |
| FEV₁ | Markedly decreased | Decreased (proportional to FVC) |
| FVC | Normal or decreased | Decreased |
| FEV₁/FVC | Decreased (for example, below 0.70 or below the lower limit of normal) | Normal or increased |
| TLC | Normal or increased (hyperinflation) | Decreased |
| RV | Often increased (gas trapping) | Normal or decreased |
| Compliance | Increased in emphysema, near normal in asthma | Decreased (parenchymal) or chest wall limited |
| Resistance | Increased | Normal |

Neuromuscular weakness and chest wall disease reduce volumes through inadequate muscle force or chest wall stiffness rather than parenchymal stiffness. Maximal inspiratory and expiratory pressures help distinguish them.

```mermaid
flowchart TD
    S["Spirometry: FEV1, FVC, FEV1/FVC"] --> R{"FEV1/FVC below lower limit of normal or 0.70?"}
    R -- Yes --> O["Obstructive pattern"]
    R -- No --> N{"FVC low?"}
    N -- Yes --> P["Possible restriction: confirm with TLC measurement"]
    N -- No --> Q["Normal spirometry or non-specific pattern"]
    O --> B{"Significant bronchodilator response?"}
    B -- Yes --> A["Reversible component, asthma-like physiology"]
    B -- No --> C["Fixed obstruction, COPD-like physiology"]
    P --> T{"TLC below lower limit of normal?"}
    T -- Yes --> U["Restrictive defect confirmed"]
    T -- No --> V["Mixed pattern, poor effort, or other cause"]
```

#### Pneumothorax

Air enters the pleural space, $P_{pl}$ rises to atmospheric, and the lung's inward recoil is no longer opposed. The lung collapses and the chest wall expands. In tension pneumothorax, a one-way valve mechanism raises intrapleural pressure above atmospheric, shifting the mediastinum and impairing venous return. It is a clinical emergency.

#### ARDS and Neonatal Respiratory Distress Syndrome

Both involve stiff, surfactant-deficient or surfactant-dysfunctional lungs with reduced compliance, collapsed alveoli, and increased work of breathing. Management relies on respiratory support that limits stretch and shear injury.

---

### Mechanical Ventilation and Applied Mechanics

Positive-pressure ventilation reverses the normal pressure relationship: the ventilator raises airway pressure above atmospheric to push gas into the lungs, whereas normal inspiration lowers alveolar pressure. Using the single-compartment equation of motion, a few measurements on a ventilated patient (passive, no spontaneous effort, constant inspiratory flow, with an end-inspiratory pause) yield the main mechanical parameters.

| Parameter | Formula |
| --- | --- |
| Static compliance | $C_{stat} = V_T / (P_{plat} - PEEP)$ |
| Dynamic compliance | $C_{dyn} = V_T / (PIP - PEEP)$ |
| Airway resistance (constant flow) | $R_{aw} = (PIP - P_{plat}) / \dot{V}$ |
| Driving pressure | $\Delta P = P_{plat} - PEEP = V_T / C_{rs}$ |

PIP is peak inspiratory pressure and $P_{plat}$ is plateau pressure (end-inspiratory pause). The calculated "resistance" includes the endotracheal tube and ventilator circuit.

#### Lung-Protective Ventilation Concepts

- Tidal volume is scaled to predicted body weight (PBW), not actual weight. PBW (kg) for men is $50 + 0.91\times(\text{height in cm} - 152.4)$, and for women is $45.5 + 0.91\times(\text{height in cm} - 152.4)$.
- For ARDS, protocols have used about 6 mL/kg PBW and a plateau pressure of 30 cmH₂O or less. Lower driving pressure is associated with better outcomes in observational analyses.
- PEEP keeps recruited alveoli open and raises end-expiratory lung volume. Excessive PEEP can overdistend compliant regions and reduce venous return.
- Auto-PEEP (from insufficient expiratory time) adds to the end-expiratory alveolar pressure and increases the work required to trigger a breath.

**Example**

For a 175 cm man: PBW = $50 + 0.91\times(175 - 152.4) \approx 70.6$ kg, and 6 mL/kg corresponds to about 423 mL.

---

### Computational Examples

The following scripts use the equations above. Behavior and output may vary by library version and floating-point details.

#### Time Constant, Emptying, and Auto-PEEP

```python
import numpy as np

def passive_expiration(vt_l, resistance, compliance, t_exp):
    tau = resistance * compliance                  # seconds
    remaining = vt_l * np.exp(-t_exp / tau)        # L still above relaxation volume
    auto_peep = remaining / compliance             # cmH2O
    expired = 1.0 - np.exp(-t_exp / tau)
    return tau, expired, remaining, auto_peep

cases = [("Healthy", 3.0, 0.100), ("COPD", 15.0, 0.120)]   # R: cmH2O/(L/s), C: L/cmH2O
for label, R, C in cases:
    tau, expired, rem, ape = passive_expiration(0.5, R, C, t_exp=3.0)
    print(f"{label + ':':<9} tau={tau:.2f} s, expired={expired*100:.1f}%, "
          f"trapped={rem*1000:.2f} mL, auto-PEEP={ape:.2f} cmH2O")
```

**Output**



```
Healthy:  tau=0.30 s, expired=100.0%, trapped=0.02 mL, auto-PEEP=0.00 cmH2O
COPD:     tau=1.80 s, expired=81.1%, trapped=94.44 mL, auto-PEEP=0.79 cmH2O
```

#### Minute and Alveolar Ventilation

```python
K = 0.863          # mmHg (VCO2 in mL/min STPD, VA in L/min BTPS)
VCO2 = 200.0       # mL/min
VD = 150.0         # mL
patterns = [("Normal", 500, 12), ("Rapid shallow", 250, 24), ("Slow deep", 1000, 6)]

print(f"{'Pattern':<15}{'VT':>6}{'f':>4}{'VE':>6}{'VA':>6}{'PACO2':>8}")
for name, vt, f in patterns:
    ve = vt * f / 1000
    va = (vt - VD) * f / 1000
    paco2 = K * VCO2 / va
    print(f"{name:<15}{vt:>6}{f:>4}{ve:>6.1f}{va:>6.1f}{paco2:>8.1f}")
```

**Output**



```
Pattern            VT   f    VE    VA   PACO2
Normal            500  12   6.0   4.2    41.1
Rapid shallow     250  24   6.0   2.4    71.9
Slow deep        1000   6   6.0   5.1    33.8
```

#### Estimating Compliance and Resistance by Least Squares

This simulation applies the single-compartment equation of motion to a constant-flow inflation followed by an end-inspiratory pause, then recovers the parameters by multiple linear regression. The pause breaks the collinearity between the flow and intercept terms.

```python
import numpy as np

dt, flow_in, vt = 0.01, 1.0, 0.45               # s, L/s, L
R_true, C_true, peep = 8.0, 0.030, 5.0          # cmH2O/(L/s), L/cmH2O, cmH2O

t_insp = np.arange(0, vt / flow_in, dt)
t_pause = np.arange(0, 0.5, dt)
vol = np.concatenate([flow_in * t_insp, np.full_like(t_pause, vt)])
flow = np.concatenate([np.full_like(t_insp, flow_in), np.zeros_like(t_pause)])
paw = peep + vol / C_true + R_true * flow       # noise-free airway pressure

X = np.column_stack([vol, flow, np.ones_like(vol)])
(E, R, P0), *_ = np.linalg.lstsq(X, paw, rcond=None)

print(f"R = {R:.2f} cmH2O/(L/s)")
print(f"E = {E:.2f} cmH2O/L  ->  C = {1000 / E:.1f} mL/cmH2O")
print(f"P0 (PEEP) = {P0:.2f} cmH2O")
```

**Output**



```
R = 8.00 cmH2O/(L/s)
E = 33.33 cmH2O/L  ->  C = 30.0 mL/cmH2O
P0 (PEEP) = 5.00 cmH2O
```

Real data contain noise, patient effort, and nonlinearity, so estimates will differ from true values.

#### Ventilator Metrics and Predicted Body Weight

```python
def pbw(height_cm, male=True):
    return (50.0 if male else 45.5) + 0.91 * (height_cm - 152.4)

vt_l, pip, pplat, peep, flow_ls = 0.45, 28.0, 20.0, 5.0, 1.0
c_stat = vt_l / (pplat - peep) * 1000
c_dyn = vt_l / (pip - peep) * 1000
r_aw = (pip - pplat) / flow_ls
driving = pplat - peep

print(f"Static compliance : {c_stat:.1f} mL/cmH2O")
print(f"Dynamic compliance: {c_dyn:.1f} mL/cmH2O")
print(f"Airway resistance : {r_aw:.1f} cmH2O/(L/s)")
print(f"Driving pressure  : {driving:.1f} cmH2O")
print(f"PBW (175 cm male) : {pbw(175):.1f} kg; 6 mL/kg = {6 * pbw(175):.0f} mL")
```

**Output**



```
Static compliance : 30.0 mL/cmH2O
Dynamic compliance: 19.6 mL/cmH2O
Airway resistance : 8.0 cmH2O/(L/s)
Driving pressure  : 15.0 cmH2O
PBW (175 cm male) : 70.6 kg; 6 mL/kg = 423 mL
```

---

### Comparative Ventilatory Strategies

| Group | Ventilatory mechanism | Key features |
| --- | --- | --- |
| Mammals | Tidal, negative-pressure (diaphragm and rib cage) | Dead-end alveoli, surfactant, high compliance lungs, bidirectional flow |
| Birds | Rigid lungs with air sacs acting as bellows | Largely unidirectional flow through parabronchi, no diaphragm, high gas-exchange efficiency, ventilation requires two breathing cycles to move a gas volume through the system |
| Reptiles | Rib-based aspiration (lizards, snakes, turtles use varied muscular mechanisms), with a hepatic piston mechanism in crocodilians | Lungs often have large internal septa, and ventilation can be intermittent |
| Amphibians | Positive-pressure buccal pumping | Cutaneous gas exchange supplements lungs |
| Fish | Buccal–opercular pump or ram ventilation over gills | Countercurrent exchange between water flow and blood flow |
| Insects | Tracheal tubes opening through spiracles, with abdominal pumping or diffusion | Gas is delivered directly to tissues, which limits body size under diffusion-dominated transport |

---

**Conclusion**

Lung mechanics explains how muscle-generated pressure changes become airflow and volume change. The balance between lung and chest wall recoil sets FRC. Compliance and surfactant determine the elastic load, and airway caliber determines the resistive load. Their product, the time constant, controls the dynamics of filling and emptying. Ventilation efficiency depends on alveolar rather than minute ventilation, and regional differences in compliance, resistance, and airway closure distribute gas unevenly. The same mechanical quantities underpin spirometry, plethysmography, and ventilator management, so a quantitative grasp of pressure, volume, flow, and time links physiology to bedside decisions.

**Related Topics**

- Ventilation–perfusion matching and physiological shunt
- Diffusion across the alveolar–capillary membrane and diffusing capacity (DLCO)
- Oxygen and carbon dioxide transport in blood and the oxyhemoglobin dissociation curve
- Acid–base regulation by respiratory compensation
- Neural and chemical control of breathing in detail
- Pulmonary function testing interpretation and reference equations
- Obstructive lung diseases (asthma, COPD) and restrictive lung diseases
- Mechanical ventilation modes, weaning, and ventilator-induced lung injury
- Respiratory adaptations to altitude, exercise, diving, and sleep
- Developmental biology of the lung and surfactant maturation
- Avian and other non-mammalian respiratory systems