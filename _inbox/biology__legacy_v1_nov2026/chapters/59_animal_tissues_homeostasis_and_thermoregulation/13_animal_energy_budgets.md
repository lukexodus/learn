## Animal Energy Budgets


### Overview

An **animal energy budget** is an accounting of the energy an animal acquires and the ways that energy is allocated, dissipated, or stored over a defined period. Because energy cannot be created or destroyed, every joule ingested must be accounted for as growth, reproduction, storage, work, heat, or waste. The budget is a unifying framework in physiology and ecology: it links feeding, metabolism, thermoregulation, body size, and life history, and it explains why endotherms and ectotherms of equal mass differ so greatly in food requirements.

Three foundational concepts are used throughout:

- **Metabolic rate** is the rate at which an animal converts chemical energy into heat and work, expressed in watts (J/s), kJ/day, or indirectly as oxygen consumption (mL O$_2$/h).
- **Bioenergetics** is the study of energy flow and transformation in living organisms, governed by the first law of thermodynamics (conservation of energy) and the second law (energy conversions are never perfectly efficient, so some is always lost as heat).
- **Homeostasis** is the maintenance of a relatively stable internal environment; thermoregulation, the control of body temperature, is one of the largest energy costs of homeostasis in endotherms.

**Key Points**

- Energy intake must balance expenditure plus storage over time; a persistent imbalance changes body mass.
- Energy is partitioned into maintenance (basal or standard metabolism, thermoregulation, activity, digestion) and production (growth, reproduction, storage).
- Endotherms allocate the vast majority of assimilated energy to maintenance, while ectotherms allocate a much larger share to production.
- Body mass, temperature, activity, diet, and season are the main determinants of an animal's energy needs.
- Numerical values below are representative and vary among species, methods, and conditions.

### Energy Units and Conversion

| Quantity | Value |
| --- | --- |
| 1 calorie (cal) | 4.184 J |
| 1 kilocalorie (kcal, "Calorie" in nutrition) | 4.184 kJ |
| 1 W | 1 J/s = 86.4 kJ/day |
| Energy per mL O$_2$ consumed | about 20 J (varies roughly 19.6–21.1 J depending on fuel) |
| Carbohydrate | about 17 kJ/g |
| Protein | about 17 kJ/g (about 23 kJ/g by complete combustion; less is available to animals that excrete nitrogenous waste) |
| Fat (lipid) | about 39 kJ/g |

Fat stores more than twice the energy per gram of carbohydrate or protein, and it is stored with little associated water, which is why it is the dominant long-term fuel reserve in animals.

### The Energy Budget Equation

#### Whole-Animal Flow

Energy flows through an animal in a series of stages, with losses at each step:

```mermaid
flowchart TD
    A["Gross energy intake (I): energy in food consumed"] --> B["Feces and undigested material (F)"]
    A --> C["Assimilated energy (A = I - F)"]
    C --> D["Urine and nitrogenous waste (U)"]
    C --> E["Metabolizable energy (ME = I - F - U)"]
    E --> F2["Respiration and maintenance (R): BMR or SMR, thermoregulation, activity, digestion"]
    E --> G["Net production (P): growth, reproduction, storage"]
    F2 --> H["Heat released to environment"]
    G --> I["Biomass: somatic growth, offspring, fat reserves"]
```

The corresponding equations are:

$$A = I - F$$



$$ME = I - F - U$$



$$P = A - R$$

where $I$ is ingested energy, $F$ is energy lost in feces, $U$ is energy lost in urine (and other nitrogenous or gaseous excretions), $A$ is assimilated energy, $R$ is energy used in respiration, and $P$ is net production. Some texts define $A$ after subtracting $U$ as well, so definitions should be checked when comparing sources.

#### Efficiency Measures

$$\text{Assimilation efficiency} = \frac{A}{I} \times 100$$



$$\text{Net production efficiency} = \frac{P}{A} \times 100$$



$$\text{Gross production efficiency} = \frac{P}{I} \times 100 = \text{assimilation efficiency} \times \text{net production efficiency}$$

**Example (worked calculation)**

A small mammal ingests 500 kJ per day, loses 100 kJ in feces and 25 kJ in urine, and uses 360 kJ in respiration. Calculate its energy flow terms and efficiencies, using the definition $A = I - F$ and treating $U$ as a loss from the assimilated pool that is already included in the stated respiration balance (a simplification).

$$A = 500 - 100 = 400\ \text{kJ}$$



$$ME = 500 - 100 - 25 = 375\ \text{kJ}$$

Taking production as metabolizable energy minus respiration:

$$P = ME - R = 375 - 360 = 15\ \text{kJ}$$



$$\text{Assimilation efficiency} = \frac{400}{500} \times 100 = 80\%$$



$$\text{Net production efficiency} = \frac{15}{375} \times 100 = 4\%\ \text{(relative to metabolizable energy)}$$



$$\text{Gross production efficiency} = \frac{15}{500} \times 100 = 3\%$$

**Output**

- Assimilation efficiency is 80%, net production efficiency is 4%, and gross production efficiency is 3%. This is consistent with the low production efficiencies typical of small endotherms.

### Components of Energy Expenditure

#### Basal and Standard Metabolic Rate

- **Basal metabolic rate (BMR)** is the minimal metabolic rate of a resting, non-fasting, adult endotherm at a temperature within its thermoneutral zone (TNZ), the range of ambient temperatures where no extra energy is needed for heat production or active cooling.
- **Standard metabolic rate (SMR)** is the equivalent measure for ectotherms, measured at a stated body temperature because ectotherm metabolism depends strongly on temperature.
- **Resting metabolic rate (RMR)** is measured under less strict conditions and is often slightly higher than BMR.

#### Thermoregulatory Costs

For an endotherm below its lower critical temperature, heat production must match heat loss:

$$M = C\,(T_b - T_a)$$

where $M$ is metabolic heat production, $C$ is thermal conductance (the combined effect of insulation and surface area), $T_b$ is body temperature, and $T_a$ is ambient temperature. Insulation (fur, feathers, fat) lowers $C$; extreme cold, wind, or wetness raise it. Above the upper critical temperature, evaporative cooling (panting, sweating) adds metabolic and water costs.

#### Activity Costs

Muscular work releases heat because muscle converts only a fraction of chemical energy into mechanical work. Costs vary with the mode of locomotion:

- The **cost of transport** (COT) is the energy needed to move a unit mass a unit distance, often expressed in J kg$^{-1}$ m$^{-1}$.
- Swimming is generally the cheapest per unit distance, flying is intermediate, and running is the most expensive, when compared across animals of equal mass (a widely cited pattern from comparative studies; exact values vary among taxa).
- Larger animals have a lower mass-specific cost of transport.

The total daily energy cost can be expressed as a multiple of BMR:

$$\text{DEE} = \text{BMR} \times \text{PAL}$$

where DEE is daily energy expenditure and PAL (the physical activity level, or "metabolic scope factor") is a multiplier. Free-living endotherms commonly have field metabolic rates of roughly 2–4 times BMR, and sustained maxima in extreme circumstances (lactation, migration, cold) reach about 4–7 times BMR in some species [approximate; varies among species and conditions].

#### Specific Dynamic Action (Thermic Effect of Food)

**Specific dynamic action (SDA)** is the increase in metabolic rate after a meal, caused by the costs of digestion, absorption, and biosynthesis. Its size depends on meal size and composition (protein typically produces a larger increase than fat or carbohydrate). In some infrequently feeding ectotherms such as pythons, SDA can raise metabolic rate many-fold for days after a large meal, and it is accompanied by temporary growth of gut organs.

#### Production Costs

- **Growth**: Building tissue requires energy in the tissue itself (its chemical energy content) plus the cost of synthesizing it.
- **Reproduction**: Includes the energy content of gametes, eggs, or young, plus the costs of gestation, incubation, and lactation. Lactation is among the most energetically expensive events in a mammal's life.
- **Storage**: Fat deposition ahead of migration, hibernation, or breeding.
- **Replacement and repair**: Molting, feather replacement, and tissue turnover.

#### Waste and Digestive Losses

Feces include unabsorbed food and sloughed gut cells; urine and other excretions contain nitrogenous compounds (urea, uric acid, ammonia) that still hold chemical energy. Animals on low-quality diets (for example, herbivores eating fibrous plants) have lower assimilation efficiency than those eating high-quality, easily digested food.

### Metabolic Scaling with Body Size

Across species, metabolic rate rises with body mass $M$, but less than proportionally. This is often written as Kleiber's law:

$$B = B_0 M^{b}, \qquad b \approx \tfrac{3}{4}$$

where $B$ is whole-animal metabolic rate and $B_0$ is a constant that depends on taxon and temperature. Taking logarithms gives a straight line:

$$\log B = \log B_0 + b\,\log M$$

The mass-specific metabolic rate (rate per gram) therefore falls with size:

$$\frac{B}{M} = B_0 M^{b-1}$$

With $b = 0.75$, the mass-specific rate scales as $M^{-0.25}$. The value of $b$ is debated; some analyses support about 2/3 or taxon-specific exponents, and the mechanistic explanation is contested [Unverified as a universal constant].

**Example (worked calculation)**

Compare a 20 g mouse and a 4,000 g cat using $b = 0.75$ and the same $B_0$.

Mass ratio: $\frac{4000}{20} = 200$

Whole-animal rate ratio: $200^{0.75} = e^{0.75 \ln 200} = e^{0.75 \times 5.298} = e^{3.974} \approx 53$

Mass-specific rate ratio (mouse relative to cat): $200^{0.25} \approx 3.76$

**Output**

- The cat uses about 53 times more energy in total than the mouse, though it is 200 times heavier. Per gram of tissue, the mouse burns about 3.8 times as much energy. This explains why small endotherms must eat frequently and are especially sensitive to cold.

#### Endotherm versus Ectotherm Scaling

At comparable body mass and body temperature, an endotherm's resting metabolic rate is roughly 5–10 times that of an ectotherm (varies by group and conditions). Ectotherm metabolism depends strongly on temperature, with a temperature coefficient $Q_{10}$ of about 2–3:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$

**Example (worked calculation)**

A lizard consumes 0.20 mL O$_2$ g$^{-1}$ h$^{-1}$ at 20 °C. With $Q_{10} = 2.5$, find its rate at 30 °C.

$$R_{30} = 0.20 \times 2.5^{\frac{30-20}{10}} = 0.20 \times 2.5 = 0.50\ \text{mL O}_2\ \text{g}^{-1}\ \text{h}^{-1}$$

**Output**

- A 10 °C increase raises metabolic rate 2.5-fold, raising both energy demand and food requirement.

### Measuring Energy Budgets

| Method | What it measures | Notes |
| --- | --- | --- |
| **Direct calorimetry** | Heat output of an animal in an insulated chamber | Accurate but technically demanding and rarely used |
| **Indirect calorimetry (respirometry)** | O$_2$ consumption and/or CO$_2$ production | Most common; converts gas exchange to energy using about 20 J per mL O$_2$ |
| **Doubly labeled water (DLW)** | CO$_2$ production in free-living animals via the differential elimination of $^2$H and $^{18}$O from body water | Gives field metabolic rate over days; requires isotopic analysis and assumptions about water flux |
| **Heart-rate telemetry** | Heart rate, calibrated against O$_2$ consumption | Useful for continuous field estimates; calibration varies among individuals |
| **Food intake and assimilation trials** | Ingested and excreted energy, determined by bomb calorimetry | Used for energy balance and assimilation efficiency |
| **Body composition and mass change** | Changes in fat and lean mass | Provides net energy balance over longer periods |
| **Accelerometry** | Activity-related energy expenditure | Often calibrated with other methods |

#### Respiratory Quotient

The **respiratory quotient (RQ)** indicates which fuel is being oxidized:

$$RQ = \frac{\dot{V}_{CO_2}}{\dot{V}_{O_2}}$$

- About 1.0 for carbohydrate oxidation.
- About 0.7 for fat oxidation.
- About 0.8 for protein oxidation (approximate).

A mixed diet typically gives RQ of about 0.8–0.85. The energy equivalent of oxygen rises slightly with RQ, from about 19.6 J/mL O$_2$ for fat to about 21.1 J/mL O$_2$ for carbohydrate.

**Example (worked calculation)**

A mouse consumes 150 mL O$_2$ over 24 h at rest and has an RQ of 0.85, and the energy equivalent for this RQ is about 20.4 J per mL O$_2$.

$$E = 150 \times 20.4 = 3{,}060\ \text{J} \approx 3.1\ \text{kJ}$$

**Output**

- The mouse uses approximately 3.1 kJ over 24 h under these resting conditions. (The numbers are illustrative; resting oxygen consumption of a real mouse varies with mass and conditions.)

#### Doubly Labeled Water Principle

After a dose of water labeled with $^2$H (deuterium) and $^{18}$O, hydrogen leaves the body only as water, while oxygen leaves as both water and CO$_2$ (because body water and bicarbonate are in isotopic equilibrium). The difference between the two elimination rates gives CO$_2$ production:

$$r_{CO_2} \approx \frac{N}{2.078}\,(k_O - k_H)$$

where $N$ is body water pool size and $k_O$ and $k_H$ are the fractional elimination rates of $^{18}$O and $^2$H. The precise equation used differs among published versions because of corrections for isotopic fractionation, so the form above is a simplified expression of the principle.

### Energy Budgets by Strategy

#### Endotherms

- Most assimilated energy supports maintenance, particularly thermoregulation, leaving only a small remainder for production (net production efficiency of roughly 1–3% in many mammals and birds, with higher values in some growing young).
- High, continuous energy demand requires frequent feeding in small species.
- Insulation, a large body, huddling, and behavioral adjustments lower thermoregulatory cost.
- Metabolic rate within the TNZ is minimal and constant; outside it, cost rises, as shown in the figure below.

#### Ectotherms

- Low resting costs allow a larger share of energy to go to growth and reproduction (net production efficiency roughly 10–40%, varying by group).
- Metabolic rate follows environmental temperature, so seasonal and daily temperature shifts alter energy demand.
- Ectotherms can survive long periods without food, and large reptiles may fast for months.
- Thermal behavior (basking, shuttling) lets them manage temperature at low energy cost.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Metabolic Rate vs. Ambient Temperature (svg_diagram)</text>
<line x1="70" y1="64" x2="70" y2="330" stroke="#111111" stroke-width="2" />
<line x1="70" y1="330" x2="610" y2="330" stroke="#111111" stroke-width="2" />
<text x="340" y="372" text-anchor="middle" font-size="13" fill="#111111">Ambient temperature (increasing to the right)</text>
<text transform="translate(24,200) rotate(-90)" text-anchor="middle" font-size="13" fill="#111111">Metabolic rate (relative)</text>
<line x1="230" y1="64" x2="230" y2="330" stroke="#777777" stroke-width="1" stroke-dasharray="5,4" />
<line x1="450" y1="64" x2="450" y2="330" stroke="#777777" stroke-width="1" stroke-dasharray="5,4" />
<text x="224" y="82" text-anchor="end" font-size="12" font-weight="bold" fill="#333333">LCT</text>
<text x="456" y="82" text-anchor="start" font-size="12" font-weight="bold" fill="#333333">UCT</text>
<text x="340" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">TNZ</text>
<polyline points="70,100 230,250 450,250 580,150" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="340" y="240" text-anchor="middle" font-size="12" fill="#c0392b">BMR</text>
<path d="M70,318 C200,312 330,295 423,268 S520,235 570,215" fill="none" stroke="#2471a3" stroke-width="3" />
<text x="80" y="150" font-size="11" fill="#333333">Cold: cost of heat production rises</text>
<text x="470" y="130" font-size="11" fill="#333333">Heat: cost of cooling rises</text>
<line x1="90" y1="345" x2="120" y2="345" stroke="#c0392b" stroke-width="3" />
<text x="128" y="349" font-size="12" fill="#111111">Endotherm</text>
<line x1="230" y1="345" x2="260" y2="345" stroke="#2471a3" stroke-width="3" />
<text x="268" y="349" font-size="12" fill="#111111">Ectotherm</text>
</svg>

The diagram is schematic. Real critical temperatures, plateau levels, and the upper-end behavior of the ectotherm curve vary widely among species.

### Comparative Budget: Endotherm versus Ectotherm

**Example (illustrative annual budget)**

Compare a 1 kg mammal and a 1 kg lizard, each assimilating the same fraction of its food. Assume:

- The mammal's field metabolic rate is 2.0 W; the lizard's is 0.2 W (about one tenth, within the reported range for similar-sized animals).
- Annual energy cost: $E = P \times t$, with $t = 365 \times 86{,}400 = 3.154 \times 10^{7}$ s.

Mammal: $E = 2.0 \times 3.154 \times 10^{7} \approx 6.3 \times 10^{7}\ \text{J} = 63{,}000\ \text{kJ}$

Lizard: $E = 0.2 \times 3.154 \times 10^{7} \approx 6.3 \times 10^{6}\ \text{J} = 6{,}300\ \text{kJ}$

If the food has 20 kJ/g (dry mass) and assimilation efficiency is 75%, the food required to cover maintenance is:

$$\text{Mammal: } \frac{63{,}000}{20 \times 0.75} = 4{,}200\ \text{g}$$



$$\text{Lizard: } \frac{6{,}300}{20 \times 0.75} = 420\ \text{g}$$

**Output**

- The mammal needs about 4.2 kg of dry food per year for maintenance, the lizard about 0.42 kg. The tenfold difference reflects the cost of endothermy and underlies the greater production and population density that ectotherms can support on the same food supply.

### Energy Allocation and Life History

Energy is a limited resource, so allocation to one function reduces what is available for another. This is the basis of **life history trade-offs**:

- Growth versus reproduction: Resources spent on early reproduction reduce later growth or survival.
- Number versus size of offspring: A fixed reproductive budget can produce many small offspring or few large ones.
- Maintenance versus production: Investment in immune function, repair, or thermoregulation reduces energy available for growth.

A simple allocation model expresses the production budget as:

$$P = P_g + P_r + P_s$$

where $P_g$ is growth, $P_r$ is reproduction, and $P_s$ is storage. In many species, juveniles allocate most production to growth, while adults shift to reproduction.

**Energy scope** is the difference between the maximum sustained and resting metabolic rates:

$$\text{Aerobic scope} = \text{MMR} - \text{SMR (or BMR)}$$

where MMR is maximum metabolic rate. A larger scope means greater capacity for activity, digestion, and growth simultaneously. In fishes, aerobic scope typically peaks at an intermediate temperature and declines when oxygen supply can no longer match demand at high temperatures [the role of oxygen limitation in setting thermal limits is debated].

### Energy-Saving Strategies

- **Torpor and hibernation**: Regulated reductions of body temperature set point and metabolism that can cut energy expenditure by large fractions; hibernators may reduce winter energy use by well over 80% compared with remaining euthermic (estimates vary by species).
- **Estivation and brumation**: Dormancy in heat, drought, or cold.
- **Migration**: Moving to regions with better food or milder climate, with large but temporary costs.
- **Insulation and huddling**: Lower heat loss and conductance.
- **Countercurrent heat exchange**: Retains heat in extremities.
- **Reduced activity and shelter use**: Minimizing exposure and movement during harsh periods.
- **Selective tissue investment**: Reducing the size of costly organs when not needed; for example, some migrating birds shrink digestive organs before long flights, and pythons regrow gut tissue after feeding.
- **Behavioral adjustments**: Foraging at optimal times and choosing high-quality food.

### Optimal Foraging and Energy Balance

Animals that forage must trade the energy gained against the energy and time spent finding and handling food. Foraging theory describes this using the net rate of energy intake:

$$R = \frac{E_g - E_c}{T_s + T_h}$$

where $E_g$ is energy gained from the food item, $E_c$ is energy spent on search and handling, $T_s$ is search time, and $T_h$ is handling time. Many animals prefer food types or patches that maximize $R$ or minimize risk, though real behavior is often modified by predation risk, nutrient needs, and experience.

**Example (worked calculation)**

A bird can choose between two prey: Prey A yields 8 kJ with 20 s handling and 40 s search; Prey B yields 3 kJ with 5 s handling and 10 s search. Ignore energy costs for simplicity.

$$R_A = \frac{8}{40 + 20} = 0.133\ \text{kJ/s}$$



$$R_B = \frac{3}{10 + 5} = 0.200\ \text{kJ/s}$$

**Output**

- Prey B gives the higher net rate (0.200 versus 0.133 kJ/s), even though each item is smaller. This is a simplified single-item comparison and does not include the benefit of mixed diets or encounter rates.

### Energy Flow in Ecosystems

Energy budgets of individual animals sum to ecosystem-level energy flow. Only a fraction of the energy at one **trophic level** is converted to biomass available to the next:

$$\text{Trophic transfer efficiency} = \frac{\text{Production at trophic level } n+1}{\text{Production at trophic level } n} \times 100$$

Commonly cited averages are around 10%, though actual values range from a few percent to roughly 20% or more, depending on the ecosystem and organisms involved. The high maintenance costs of endotherms reduce production efficiency, so food chains dominated by endotherms transfer less energy per step than those dominated by ectotherms of similar mass.

### Environmental and Human Influences

- **Climate**: Warming raises ectotherm metabolic demand, and changes in cold exposure alter endotherm thermoregulatory costs.
- **Food availability**: Seasonal food shortages force reduction of activity, use of reserves, or torpor.
- **Disturbance**: Human disturbance (for example, repeated flushing of birds or arousal of hibernating bats) imposes energy costs that can reduce fat reserves and survival.
- **Captivity and domestication**: Restricted activity and abundant food alter energy balance; obesity in captive and companion animals results from sustained positive energy balance.
- **Disease**: Fever and immune responses raise metabolic cost; parasites divert host energy.

### Common Misconceptions

- "Larger animals need proportionally more energy." Whole-animal needs rise with size but less than proportionally; per-gram needs fall.
- "Cold-blooded animals do not use much energy." Their resting costs are low, but their total costs rise steeply with temperature and activity.
- "Hibernators save energy simply by getting cold." Active metabolic suppression contributes substantially, and periodic arousals consume most of the winter budget.
- "All energy eaten becomes body mass." Most is lost as heat, feces, and waste; production efficiencies are often under 40% in ectotherms and under 5% in many endotherms.
- "Fat is stored water-rich tissue." Fat is energy-dense and stored with little water, which is why it is favored for long-term storage.

### Practice Questions

1. Define assimilation efficiency, net production efficiency, and gross production efficiency, and explain how they are related.
2. A bird ingests 300 kJ/day, loses 60 kJ in feces, and respires 225 kJ/day. Taking $P = A - R$ with $A = I - F$, calculate assimilation efficiency, production, and net production efficiency.
3. Using $B = B_0 M^{0.75}$, compare the total and mass-specific metabolic rates of a 10 g shrew and a 1,000 g rabbit.
4. A snake at 15 °C has a metabolic rate of 0.06 mL O$_2$ g$^{-1}$ h$^{-1}$. With $Q_{10} = 2.2$, what is the rate at 25 °C?
5. Explain why a hummingbird must feed often and use torpor on cold nights.
6. A mouse consumes 120 mL O$_2$ in a day at RQ 0.8 and an energy equivalent of 20.1 J/mL O$_2$. Calculate energy expenditure in kJ.
7. Why does fat provide a better long-term energy store than carbohydrate for migratory animals?
8. Why are food chains with endothermic consumers shorter or less productive than those with ectotherms of comparable mass? Frame the answer in terms of production efficiency.

**Output (answers)**

1. Assimilation efficiency is assimilated energy divided by ingested energy ($A/I$); net production efficiency is production divided by assimilated energy ($P/A$); gross production efficiency is production divided by ingested energy ($P/I$), which equals the product of the other two.
2. $A = 300 - 60 = 240$ kJ; assimilation efficiency $= 240/300 = 80\%$; $P = 240 - 225 = 15$ kJ; net production efficiency $= 15/240 = 6.25\%$.
3. Mass ratio $= 100$. Total rate ratio $= 100^{0.75} = 10^{1.5} \approx 31.6$ (rabbit uses about 32 times more in total). Mass-specific ratio (shrew to rabbit) $= 100^{0.25} = 10^{0.5} \approx 3.16$ (shrew burns about 3.2 times more per gram).
4. $R_{25} = 0.06 \times 2.2^{1} = 0.132$ mL O$_2$ g$^{-1}$ h$^{-1}$.
5. A hummingbird has a very small body mass and thus a high mass-specific metabolic rate and large surface-area-to-volume ratio, so it exhausts its energy reserves overnight; torpor lowers its set point and cuts energy expenditure.
6. $E = 120 \times 20.1 = 2{,}412$ J $\approx 2.4$ kJ.
7. Fat yields about 39 kJ/g versus about 17 kJ/g for carbohydrate and is stored with little water, so a given energy reserve weighs much less, which matters for flight and long journeys.
8. Endotherms spend most assimilated energy on maintenance, so only a small fraction becomes biomass available to predators, which reduces energy transfer to the next trophic level.

**Conclusion**

An animal's energy budget connects its physiology, behavior, and ecology through a single currency. Energy enters as food, is reduced by digestive and excretory losses, and is divided between maintenance (basal metabolism, thermoregulation, activity, digestion) and production (growth, reproduction, storage). Body size, temperature, and thermal strategy determine the scale of these flows: endotherms pay a high price for thermal independence, ectotherms keep costs low but depend on environmental heat, and many species bridge the gap with torpor, migration, and behavioral tactics. Measuring and modeling these budgets, from respirometry to doubly labeled water, allows prediction of how animals respond to changing food supply, climate, and disturbance.

**Related Topics**

- Metabolic scaling and Kleiber's law
- Thermoneutral zone and thermoregulatory costs
- Torpor, hibernation, and seasonal energy saving
- Doubly labeled water and field metabolic rate methods
- Optimal foraging theory
- Life history trade-offs and reproductive energetics
- Trophic efficiency and ecosystem energy flow
- Aerobic scope and thermal tolerance
- Nutritional ecology and digestive strategies