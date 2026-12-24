## Open and Closed Circulation


### Functional Overview

Circulatory systems transport gases, nutrients, wastes, hormones, immune cells and heat between tissues and exchange surfaces. Because diffusion alone is effective only over very short distances (on the order of 0.1-1 mm), animals above a certain size or metabolic rate need **bulk flow** of an internal fluid. Two fundamental architectures exist:

- **Open circulatory system:** the pumped fluid (**hemolymph**) leaves vessels, flows through tissue spaces (**hemocoel** or sinuses) in direct contact with cells, and returns to the heart through openings called **ostia** or through vessels. Blood and interstitial fluid are not distinct.
- **Closed circulatory system:** the fluid (**blood**) remains within a continuous network of vessels (arteries, capillaries, veins). Exchange with cells occurs across capillary walls into a separate interstitial fluid compartment.

$$t_{diffusion} \approx \frac{x^2}{2D}$$

where $t_{diffusion}$ is the characteristic diffusion time, $x$ is distance and $D$ is the diffusion coefficient. Because time increases with the square of distance, bulk flow becomes essential as body size and tissue thickness increase.

**Key Points**

- Open and closed systems are two solutions to the same transport problem and each has advantages. Neither is "primitive" or "advanced" in an absolute sense.
- Open systems are typical of arthropods and most mollusks (except cephalopods). Closed systems are typical of annelids, cephalopods and vertebrates, and also nemerteans.
- In open systems the fluid pressure is generally low (often a few mm Hg to a few tens of mm Hg), and hemolymph volume can be a large fraction of body volume (roughly 20-40% in many arthropods and mollusks, with estimates varying).
- Closed systems allow higher pressures, faster flow, flow redistribution between organs and more precise control of delivery.
- In insects, oxygen delivery is usually performed by the **tracheal system** rather than hemolymph, so the circulatory system is decoupled from respiratory gas transport.
- Vertebrate systems also include a secondary open-ended **lymphatic system** that returns interstitial fluid to the blood.
- Values below are typical approximations and may vary by species, size, temperature, activity and method.

### Components Common to Circulatory Systems

| Component | Function |
| --- | --- |
| **Circulatory fluid** | Hemolymph (open) or blood (closed), carrying solutes, cells and in many cases respiratory pigments |
| **Pump** | One or more hearts (muscular, tubular, chambered) or accessory pulsatile organs |
| **Vessels or sinuses** | Channels guiding flow (vessels in closed systems, sinuses and lacunae in open systems) |
| **Valves** | Ostial valves, venous valves and cardiac valves preventing backflow |
| **Respiratory pigments** | Hemoglobin, hemocyanin, hemerythrin, chlorocruorin (in some taxa) |
| **Regulators** | Neural, hormonal and local controls of heart rate, stroke volume and vascular resistance |

**Refresher, respiratory pigment:** a respiratory pigment is a metalloprotein that reversibly binds oxygen, increasing the oxygen carrying capacity of body fluid well above that of simple dissolved oxygen.

### Open Circulatory Systems

#### General Architecture

In an open system, a dorsal or ventral contractile organ pumps hemolymph through a short set of vessels (often a single anterior aorta) into the body cavity. Hemolymph then percolates through the hemocoel, bathing organs directly, before returning to the heart.

```mermaid
flowchart LR
    H["Heart (muscular tube or chamber)"] -->|"contraction (systole)"| A["Short artery or aorta"]
    A --> S["Hemocoel and sinuses: hemolymph bathes tissues directly"]
    S -->|"body movements and pressure gradients"| P["Pericardial sinus"]
    P -->|"ostia open during diastole"| H
```

Key features:

- **Hemolymph** is a mixture of what in closed systems would be blood and interstitial fluid.
- Distribution is relatively non-specific, because the fluid flows through large spaces rather than through selectable channels.
- Return to the heart is aided by heart relaxation (suction), body movements, muscle contractions and, in some cases, accessory pumps.
- Pressure is typically low, and the heart works against little resistance.
- Exchange of materials occurs across the surfaces of organs that are directly immersed in hemolymph.

#### Insects

The insect circulatory system is a classical example.

| Feature | Description |
| --- | --- |
| **Dorsal vessel** | A long tube along the dorsal midline; the posterior part is the **heart** (with chambers and paired ostia), and the anterior part is the **aorta** that opens near the brain |
| **Ostia** | Slit-like openings with valves that admit hemolymph from the pericardial sinus when the heart relaxes and close during contraction |
| **Alary muscles** | Fan-shaped muscles attached to the heart that help expand the heart during diastole and support the pericardial septum |
| **Dorsal and ventral diaphragms** | Membranes dividing the hemocoel into pericardial, perivisceral and perineural sinuses, directing flow |
| **Accessory pulsatile organs** | Ampullae in antennae, wing bases, legs and elsewhere ensuring flow to appendages |
| **Heart rate** | Highly variable (roughly 20-200 beats per minute in many species at rest, with higher rates during flight in some), and can reverse direction in some insects (anterograde and retrograde pumping) |
| **Hemolymph composition** | Water, ions, amino acids, trehalose (the main blood sugar), lipids carried by lipophorin, hemocytes (immune cells) and, in most insects, no oxygen-carrying pigment |

Because oxygen is delivered mainly by **tracheae** and **tracheoles** that end close to or inside cells, insect hemolymph does not need to carry much oxygen. Hemolymph serves instead for nutrient and hormone transport, waste removal, immune defense, hydraulic functions (for example, wing expansion after molting and leg extension in spiders) and heat distribution.

#### Crustaceans

Crustaceans (for example, crabs, lobsters, shrimp) have a more elaborate open system:

- A muscular **heart** inside a **pericardial sinus**, with several ostia.
- A set of **arteries** that branch and deliver hemolymph to organs and then end in tissue spaces (sinuses).
- Hemolymph collects in **ventral sinuses**, flows through the **gills** for oxygenation, and returns to the pericardial sinus before re-entering the heart through the ostia.
- Many crustaceans use **hemocyanin** (a copper-based pigment, blue when oxygenated) dissolved in the hemolymph.
- Arterial systems can be extensive enough that some authors describe large decapods as having a "partly closed" or "intermediate" circulation. The distinction between open and closed is therefore a continuum [Inference regarding classification emphasis].

#### Mollusks

| Group | System | Notes |
| --- | --- | --- |
| **Bivalves, gastropods, most others** | Open | Heart (usually with two atria and one ventricle) in a pericardial cavity; hemolymph in sinuses; hemocyanin in many groups |
| **Cephalopods** | Closed | Systemic heart plus two branchial (gill) hearts; vessels and capillaries; high pressure supports active lifestyle |

Gastropod and bivalve hearts commonly pump hemolymph from the atria to the ventricle and then into a short aorta leading to sinuses. In bivalves, the ventricle may wrap around the intestine.

#### Other Groups with Open or Partly Open Circulation

- **Arachnids:** an elongated dorsal heart with ostia. In spiders, hemolymph pressure also drives leg extension hydraulically.
- **Tunicates:** a tubular heart whose pumping direction periodically reverses, with an open-type circulation through sinuses.
- **Echinoderms:** a hemal system and water vascular system are present, but the circulatory function is limited and not well characterized.

#### Physiological Characteristics of Open Systems

| Parameter | Typical value or pattern |
| --- | --- |
| **Pressure** | Low, often about 1-10 mm Hg in many invertebrates, with higher values during activity or in specialized structures (for example, hundreds of mm Hg in extremities of spiders during leg extension) |
| **Hemolymph volume** | Large fraction of body mass (roughly 20-40% in many arthropods, whereas vertebrate blood volume is usually about 5-10% of body mass) |
| **Flow control** | Limited; heart rate, valve action, body movements and diaphragms direct flow |
| **Oxygen transport** | Often modest in hemolymph (insects: tracheal delivery), high in crustaceans and mollusks using hemocyanin |
| **Energy cost of circulation** | Low (low pressure means low pumping work) |

The cardiac work to move fluid can be approximated by:

$$W = P \times V$$

where $W$ is pressure-volume work, $P$ is the pressure developed and $V$ is the volume ejected. Because $P$ is low in open systems, the cost per unit of fluid pumped is also low.

### Closed Circulatory Systems

#### General Architecture

In a closed system, blood flows through a continuous sequence of vessels: **arteries** carry blood away from the heart, **capillaries** are the exchange vessels and **veins** return blood to the heart. Blood is chemically distinct from the **interstitial fluid** that bathes cells.

```mermaid
flowchart LR
    H["Heart"] --> A["Arteries (high pressure, elastic)"]
    A --> AR["Arterioles (resistance vessels)"]
    AR --> C["Capillary beds (exchange with interstitial fluid)"]
    C --> V["Venules"]
    V --> VE["Veins (low pressure, capacitance, valves)"]
    VE --> H
    C -.->|"excess fluid"| L["Lymphatic vessels (vertebrates)"]
    L -.-> VE
```

Key features:

- **High pressure and fast flow:** especially in vertebrates, supporting high metabolic rates.
- **Distribution control:** arterioles regulate resistance, and blood flow can be redirected between organs by vasoconstriction and vasodilation.
- **Specialization of blood:** red blood cells or other oxygen carriers can be concentrated in a small volume of fluid.
- **Compartmentalization:** blood and interstitial fluid are separate, with capillaries filtering fluid and solutes.

#### Annelids

Earthworms and many polychaetes have closed circulation:

- A **dorsal vessel** (contractile, carries blood anteriorly) and a **ventral vessel** (carries blood posteriorly).
- **Aortic arches** (often called "hearts") in anterior segments (about five pairs in earthworms) that pump blood from the dorsal to the ventral vessel.
- Segmental vessels branching into capillary networks in the body wall, gut and nephridia.
- **Hemoglobin** (or in some polychaetes, chlorocruorin or hemerythrin) dissolved in plasma rather than carried in cells, in most annelids.

#### Cephalopods

Squids, octopuses and cuttlefish have a closed system with:

- A **systemic heart** (two atria and one ventricle) pumping oxygenated blood to the body.
- Two **branchial hearts** that boost pressure of blood going through the gills.
- Elastic arteries, and contractile veins that help flow.
- Hemocyanin dissolved in blood.
- Mean arterial pressures in the range of tens of mm Hg up to about 60-100 mm Hg in active squid (values vary).

Their closed system supports the high metabolic rates needed for jet propulsion and active predation.

#### Other Invertebrates

- **Nemerteans (ribbon worms):** closed circulation with contractile vessels and no discrete heart.
- **Some echinoderms, brachiopods and phoronids:** circulatory systems vary and are not always clearly classed.
- **Hemichordates and amphioxus (cephalochordates):** closed circulation without a true heart (amphioxus uses pulsating vessels) and without respiratory pigments.

#### Vertebrates

All vertebrates have closed circulation with a muscular chambered heart.

| Group | Heart chambers | Circuit arrangement | Notes |
| --- | --- | --- | --- |
| **Fish** | 2 (one atrium, one ventricle), plus sinus venosus and conus or bulbus arteriosus | **Single circulation**: heart to gills to body to heart | Pressure drops across the gill capillaries, so systemic pressure is modest |
| **Amphibians** | 3 (two atria, one ventricle) | **Double circulation**, incomplete separation | Skin is an additional respiratory surface (pulmocutaneous circuit) |
| **Reptiles (non-crocodilian)** | 3 (two atria, one partially divided ventricle) | Double circulation; partial separation | Intracardiac shunts allow flexibility during diving or temperature changes |
| **Crocodilians** | 4 | Double circulation, with a foramen of Panizza between the aortas | Can shunt blood during diving |
| **Birds and mammals** | 4 (two atria, two ventricles) | Fully separated **double circulation** | Oxygenated and deoxygenated blood are separate, supporting high metabolic rate (endothermy) |

**Refresher, double circulation:** in a double circulation, blood passes through the heart twice per complete circuit: once through a pulmonary (or pulmocutaneous) circuit and once through a systemic circuit.

##### Vessel Structure and Properties

| Vessel | Wall structure | Function |
| --- | --- | --- |
| **Large arteries** | Thick, elastic (elastin), smooth muscle | Pressure reservoir ("windkessel" effect), conduction |
| **Arterioles** | Thick smooth muscle layer, narrow lumen | Principal sites of resistance and flow regulation |
| **Capillaries** | Single layer of endothelium on a basement membrane | Exchange of gases, nutrients and wastes |
| **Venules and veins** | Thin walls, large lumen, valves in veins | Return flow and volume reservoir (about 60-70% of blood volume in veins in mammals) |

Capillaries can be **continuous** (muscle, brain, with tight junctions), **fenestrated** (kidney, intestine, endocrine glands) or **sinusoidal/discontinuous** (liver, spleen, bone marrow). Sinusoids resemble small open-type spaces within a closed system.

##### Capillary Exchange: Starling Forces

Net fluid movement across the capillary wall depends on hydrostatic and oncotic pressures:

$$J_v = K_f\,[(P_c - P_i) - \sigma\,(\pi_c - \pi_i)]$$

where $J_v$ is net fluid flux, $K_f$ is the filtration coefficient, $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$ and $\pi_i$ are the corresponding oncotic pressures and $\sigma$ is the reflection coefficient. Filtration tends to dominate at the arterial end of capillaries and reabsorption at the venous end, with a net filtration of fluid that is returned through the **lymphatic system**.

**Refresher, oncotic pressure:** oncotic (colloid osmotic) pressure is the osmotic pressure exerted by large molecules, mainly plasma proteins such as albumin, that cannot readily cross the capillary wall.

### Hemodynamics

#### Pressure, Flow and Resistance

The relationship between pressure difference, flow and resistance is analogous to Ohm's law:

$$Q = \frac{\Delta P}{R}$$

where $Q$ is flow, $\Delta P$ is the pressure difference and $R$ is resistance. For laminar flow in a cylindrical tube, Poiseuille's law gives:

$$R = \frac{8 \eta L}{\pi r^4}$$

where $\eta$ is viscosity, $L$ is vessel length and $r$ is radius. Because resistance depends on the fourth power of the radius, a small change in vessel radius has a large effect on flow, which is why arteriolar diameter is such a powerful control point in closed systems.

**Example:** compare the resistance of an arteriole before and after constriction that reduces radius by 20%.

```python
def relative_resistance(radius_fraction):
    # Resistance scales with 1 / r^4 (other terms constant)
    return 1.0 / (radius_fraction ** 4)

for label, r in (("baseline", 1.00), ("10% constriction", 0.90),
                 ("20% constriction", 0.80), ("50% constriction", 0.50)):
    print(f"{label:18s} r = {r:.2f}  relative resistance = {relative_resistance(r):5.2f}")
```

**Output**

```text
baseline           r = 1.00  relative resistance =  1.00
10% constriction   r = 0.90  relative resistance =  1.52
20% constriction   r = 0.80  relative resistance =  2.44
50% constriction   r = 0.50  relative resistance = 16.00
```

Interpretation: a 20% decrease in radius raises resistance about 2.4-fold, and halving the radius raises it 16-fold, assuming laminar Newtonian flow. Real blood is non-Newtonian and vessels are distensible, so this is an idealization.

#### Cardiac Output

$$CO = HR \times SV$$

where $CO$ is cardiac output, $HR$ is heart rate and $SV$ is stroke volume. Mean arterial pressure follows:

$$MAP = CO \times TPR$$

where $TPR$ is total peripheral resistance. Closed systems regulate $MAP$ and distribution by adjusting $CO$ and $TPR$ in combination.

**Example:** compute cardiac output and total peripheral resistance for a resting mammal.

```python
HR = 70.0         # beats/min
SV = 70.0         # mL/beat
MAP = 93.0        # mm Hg

CO = HR * SV / 1000.0        # L/min
TPR = MAP / CO               # mm Hg per (L/min)

print(f"Cardiac output = {CO:.2f} L/min")
print(f"Total peripheral resistance = {TPR:.1f} mm Hg/(L/min)")
```

**Output**

```text
Cardiac output = 4.90 L/min
Total peripheral resistance = 19.0 mm Hg/(L/min)
```

Interpretation: with these illustrative resting values, the cardiac output is about 4.9 L/min and the system's total resistance is about 19 mm Hg per L/min. Values are not specific to any species.

#### Pressure Comparison Across Groups

| Group | Typical mean arterial pressure (approximate) | System |
| --- | --- | --- |
| Insects (hemolymph) | About 1-10 mm Hg | Open |
| Crustaceans (large decapods) | About 10-30 mm Hg | Open (extensive arteries) |
| Annelids | About 10-30 mm Hg | Closed |
| Cephalopods | About 40-100 mm Hg | Closed |
| Fish | About 20-60 mm Hg (ventral aorta higher, dorsal aorta lower) | Closed, single circuit |
| Amphibians and reptiles | About 20-60 mm Hg | Closed, double circuit |
| Mammals | About 80-120 mm Hg (resting systemic) | Closed |
| Birds | About 100-200 mm Hg (varies by species) | Closed |
| Giraffe | About 200+ mm Hg at the heart level | Closed |

These are broad ranges and measured values depend on conditions and method.

### Comparative Analysis

| Feature | Open circulation | Closed circulation |
| --- | --- | --- |
| **Fluid** | Hemolymph (blood plus interstitial fluid) | Blood, separate from interstitial fluid |
| **Vessels** | Few, short; mostly sinuses | Continuous arteries, capillaries and veins |
| **Pressure** | Low | Moderate to high |
| **Flow speed and control** | Slow, limited regional control | Fast, precise regional control via vasomotion |
| **Fluid volume (% body mass)** | Large (roughly 20-40% in many cases) | Small (vertebrates about 5-10%) |
| **Exchange site** | Direct bathing of cells and organs | Capillary walls |
| **Oxygen transport role** | Variable; insects use tracheae | Central in most vertebrates, supported by pigments in cells |
| **Energy cost of pumping** | Low | Higher |
| **Rapid redistribution** | Limited | Strong (exercise, digestion, thermoregulation) |
| **Typical organisms** | Arthropods, most mollusks, tunicates | Vertebrates, annelids, cephalopods, nemerteans |
| **Typical metabolic scope** | Low to moderate (insects in flight are an exception, supported by tracheae) | Moderate to very high (endotherms) |
| **Additional functions** | Hydraulic (molting, leg extension), hemocyte-based immunity | Pressure-driven filtration (kidney), thermoregulation through vascular control |

#### Advantages and Limitations

| System | Advantages | Limitations |
| --- | --- | --- |
| **Open** | Low energy cost; tolerates injury relatively well because hemolymph can clot at wounds, though volume loss can be significant; hydraulic uses; simple development | Poor regional flow control; slow delivery limits large, highly active body forms (unless supported by tracheae); large fluid volume to carry |
| **Closed** | Efficient, fast, regulated delivery; supports large size, endothermy and high activity; high-pressure filtration; specialized blood cells and pigments | Higher energy cost; vulnerable to vessel rupture and hemorrhage; complex development and control |

The idea that closed circulation is necessary for large size is not strictly correct: large crustaceans and some mollusks are large with open or partly open systems, and insects can be large when supported by tracheal respiration. However, large and highly active animals with high metabolic rates are more often found among closed-system groups.

### Respiratory Pigments and Oxygen Transport

| Pigment | Metal | Color (oxygenated) | Location | Taxa |
| --- | --- | --- | --- | --- |
| **Hemoglobin** | Iron (heme) | Red | Inside red blood cells (vertebrates) or dissolved in plasma (many invertebrates) | Vertebrates, annelids, some mollusks, crustaceans, insect larvae (for example, chironomids) |
| **Hemocyanin** | Copper | Blue | Dissolved in hemolymph | Mollusks (cephalopods, gastropods) and arthropods (crustaceans, arachnids) |
| **Hemerythrin** | Iron (non-heme) | Violet-pink | Inside cells (coelomocytes) | Sipunculans, some polychaetes, brachiopods |
| **Chlorocruorin** | Iron | Green (dilute) | Dissolved in plasma | Some polychaete annelids |

Oxygen content of blood is described by:

$$C_{O_2} = (Hb \times 1.34 \times S_{O_2}) + (0.003 \times P_{O_2})$$

where $C_{O_2}$ is oxygen content (mL O₂/dL blood), $Hb$ is hemoglobin concentration (g/dL), 1.34 is the mL of O₂ bound per gram of fully saturated hemoglobin, $S_{O_2}$ is fractional saturation and $P_{O_2}$ is partial pressure in mm Hg (dissolved oxygen is a small term).

**Example:** compute arterial oxygen content in a mammal with 15 g/dL hemoglobin, 98% saturation and $P_{O_2}$ of 100 mm Hg.

```python
Hb = 15.0     # g/dL
SO2 = 0.98
PO2 = 100.0   # mm Hg

bound = Hb * 1.34 * SO2
dissolved = 0.003 * PO2
total = bound + dissolved

print(f"Hb-bound O2   = {bound:.2f} mL/dL")
print(f"Dissolved O2  = {dissolved:.2f} mL/dL")
print(f"Total content = {total:.2f} mL/dL")
```

**Output**

```text
Hb-bound O2   = 19.70 mL/dL
Dissolved O2  = 0.30 mL/dL
Total content = 20.00 mL/dL
```

Interpretation: nearly all oxygen is carried by hemoglobin, with dissolved oxygen contributing about 1.5%. A hemolymph without a carrier relies on the dissolved term alone, and its oxygen capacity would be on the order of 0.3 mL/dL at the same $P_{O_2}$, which is why insects rely on tracheae.

Pigments in solution (hemocyanin and many annelid hemoglobins) increase viscosity and osmotic load, which is one reason pigments packaged inside cells (vertebrate red blood cells) allow higher concentrations at lower viscosity cost [Inference regarding the evolutionary driver].

### Control Mechanisms

#### Cardiac Control

- **Myogenic hearts:** heart muscle generates its own rhythm (vertebrates, most mollusks).
- **Neurogenic hearts:** rhythm is generated by a cardiac ganglion (some crustaceans, such as lobsters, and the horseshoe crab *Limulus*).
- Modulation occurs through neurotransmitters and hormones (acetylcholine, serotonin, octopamine, proctolin, crustacean cardioactive peptide, catecholamines).
- In open-system arthropods, heart rate responds to temperature, activity, hormones and oxygen supply.

#### Vascular Control in Closed Systems

| Mechanism | Examples |
| --- | --- |
| **Neural** | Sympathetic vasoconstriction, baroreceptor reflex adjusting heart rate and resistance |
| **Hormonal** | Epinephrine, angiotensin II, vasopressin, atrial natriuretic peptide |
| **Local (autoregulation)** | Adenosine, CO₂, H⁺, K⁺, low O₂ and nitric oxide cause vasodilation in active tissue |
| **Intrinsic (Frank-Starling)** | Greater ventricular filling increases stroke volume |
| **Thermoregulatory** | Skin and countercurrent exchange vessels altering heat loss |

**Refresher, Frank-Starling mechanism:** the Frank-Starling mechanism is the intrinsic property of cardiac muscle whereby greater end-diastolic filling stretches the fibers and produces a stronger contraction, matching output to venous return.

### Auxiliary Features and Special Cases

#### Portal Systems and Countercurrent Exchange

- **Hepatic portal system:** blood from the gut passes through the liver capillaries before returning to the heart.
- **Renal portal system** in some fish, amphibians, reptiles and birds.
- **Rete mirabile:** a capillary network that supports countercurrent exchange (heat in tuna and some sharks, oxygen secretion in the swim bladder of fish, brain cooling in some mammals).

#### Lymphatic System

In vertebrates, lymphatic vessels collect the fluid filtered from capillaries (typically a few liters per day in a human adult) and return it, together with proteins and immune cells, to the venous system. This secondary open-ended network resembles an open system's return pathway and links the immune system with circulation. Some fish, amphibians and reptiles have lymph hearts that actively propel lymph.

#### Intermediate and Unusual Systems

| Example | Feature |
| --- | --- |
| Large crustaceans | Open system with extensive arterial branching, nearly capillary-like terminal vessels |
| Insects | Open, with accessory pumps and diaphragms |
| Hemichordates and amphioxus | Closed but heartless |
| Antarctic icefish | Vertebrates lacking hemoglobin and red blood cells in many species; rely on dissolved oxygen in cold, oxygen-rich water with large blood volume and heart output |
| Sponges, cnidarians, flatworms | No circulatory system; gastrovascular cavity or diffusion handles transport |
| Gastrovascular cavity | A branched digestive cavity that distributes nutrients in cnidarians and flatworms |

### Evolution and Ecological Context

Open and closed systems have arisen repeatedly:

- Closed circulation is thought to have evolved independently in annelids, cephalopods and vertebrates [Inference regarding the exact number of origins].
- Circulatory design correlates with metabolic demand, body size, activity level and respiratory strategy. Cephalopods are the only mollusks with closed circulation, matching their high-performance lifestyle.
- Insects achieved high metabolic rates, including powered flight, with open circulation because tracheae solve gas transport. This contrasts with vertebrates, where blood must carry oxygen.
- Gills, lungs, tracheae and book lungs interact with circulation: gill-breathing aquatic animals use single circuits, while lung-breathing vertebrates evolved double circuits to avoid pressure loss.

### Clinical and Applied Correlates

| Topic | Relevance |
| --- | --- |
| **Hemorrhage** | Closed systems lose blood rapidly after vessel injury, so clotting and vasoconstriction are essential. Open systems lose hemolymph too but coagulation by hemocytes plugs wounds |
| **Hemolymph sampling and health assessment** | Insects, crustaceans and mollusks are sampled by puncturing a sinus. Hemocyte counts, hemocyanin concentration and clotting time are health indicators in aquaculture |
| **Crustacean aquaculture** | Hemolymph metrics (hemocyanin, glucose, lactate) are used as stress indicators |
| **Hypertension and circulatory failure** | Disorders specific to closed pressurized systems, for example, heart failure, hypertension, edema |
| **Edema** | Imbalance in Starling forces or lymphatic function causes fluid accumulation in tissues |
| **Congenital shunts** | Persistent ductus arteriosus or septal defects in mammals disrupt the separation of circuits |
| **Insecticide modes of action** | Some compounds affect heart rate and cardiac neuromodulators in insects, and modes of action vary |

### Common Misconceptions

- **"Open circulation is primitive and closed is advanced."** Both are successful designs adapted to different needs, and open systems are found in the most species-rich animal group (arthropods).
- **"Insect blood carries oxygen."** In most insects, tracheae deliver oxygen directly to tissues, and hemolymph carries little oxygen.
- **"Hemolymph is just blood."** Hemolymph combines functions of blood and interstitial fluid and has no separation between them.
- **"Open systems have no vessels."** Many have hearts and arteries, and the difference lies in the lack of a continuous closed network of capillaries and veins.
- **"All closed systems have a heart."** Amphioxus and nemerteans circulate fluid through contractile vessels without a distinct chambered heart.
- **"Blood is always red."** Color depends on the respiratory pigment (hemocyanin makes blood blue, chlorocruorin green, hemerythrin violet-pink), and insect hemolymph is usually yellowish, greenish or colorless.
- **"Veins carry deoxygenated blood and arteries oxygenated blood."** This is reversed in the pulmonary circuit of double circulation, where the pulmonary artery carries oxygen-poor blood and the pulmonary vein carries oxygen-rich blood.
- **"Open systems cannot support large animals."** Large crustaceans and large mollusks such as giant clams exist, though the highest-performance large animals use closed systems.

**Conclusion**

Open and closed circulation are two architectures for bulk transport of materials in animal bodies. Open systems pump low-pressure hemolymph into sinuses where it bathes tissues directly, an arrangement that is energetically economical and well matched to arthropods and most mollusks, especially where tracheae handle gas exchange. Closed systems confine blood to a vessel network, enabling high pressure, fast delivery, precise regional control, separation of blood from interstitial fluid and pressure-driven filtration, which suits annelids, cephalopods and vertebrates with high or variable metabolic demands. Hemodynamic principles (pressure, flow, resistance, Poiseuille's law, Starling forces), respiratory pigments and control mechanisms explain how each design works and why design correlates with size, activity and respiratory strategy. Many real systems lie on a continuum between the extremes, and both designs persist because each solves the transport problem at an acceptable cost.

**Related Topics**

- Structure and function of vertebrate hearts
- Single, double and incomplete double circulation
- Blood composition, hemoglobin and respiratory pigments
- Insect tracheal respiration and its relation to hemolymph
- Capillary exchange, Starling forces and the lymphatic system
- Blood pressure regulation and the baroreceptor reflex
- Countercurrent exchange and the rete mirabile
- Neurogenic versus myogenic hearts
- Hemostasis and coagulation in vertebrates and invertebrates
- Comparative cardiovascular physiology of diving and high-altitude animals