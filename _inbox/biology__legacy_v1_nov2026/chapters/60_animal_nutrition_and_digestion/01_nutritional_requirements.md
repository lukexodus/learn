## Nutritional Requirements


### Overview

**Nutrition** is the process by which an animal obtains, ingests, digests, absorbs, and uses substances needed for energy, growth, maintenance, and reproduction. **Nutritional requirements** are the quantities and kinds of nutrients an animal must obtain from its diet to sustain these processes. Because animals are **heterotrophs**, they cannot synthesize all of the organic molecules they need from inorganic precursors, so they depend on food for energy-yielding fuels, building blocks, and regulatory cofactors.

Three foundational concepts frame the topic:

- **A nutrient** is a substance that supplies energy, structural material, or regulatory function. Nutrients are grouped into macronutrients (needed in large amounts: carbohydrates, lipids, proteins, water) and micronutrients (needed in small amounts: vitamins and minerals).
- **An essential nutrient** is one that an animal cannot synthesize at all, or cannot synthesize in sufficient quantity, and must therefore obtain from its diet. Essentiality is species-specific: vitamin C is essential for humans, other primates, guinea pigs, and many bats and fishes, but most other mammals synthesize it.
- **Metabolic rate** is the rate at which an animal converts chemical energy into heat and work. It sets the baseline energy requirement and depends on body size, temperature, activity, and physiological state.

**Key Points**

- Diets must supply **energy**, **essential amino acids**, **essential fatty acids**, **vitamins**, **minerals**, and **water**.
- Requirements vary with species, life stage, activity, reproductive state, health, and environment.
- Both deficiency and excess of nutrients can cause disease; many nutrients have a safe range bounded by a minimum requirement and an upper tolerable limit.
- Specific values given below are representative and vary among species, sources, and methods.

### Categories of Nutritional Need

```mermaid
flowchart TD
    A["Nutritional requirements"] --> B["Energy"]
    A --> C["Organic building blocks"]
    A --> D["Micronutrients"]
    A --> E["Water"]
    B --> B1["Carbohydrates, lipids, proteins as fuel"]
    C --> C1["Essential amino acids"]
    C --> C2["Essential fatty acids"]
    C --> C3["Other organic precursors, e.g. choline"]
    D --> D1["Vitamins: fat-soluble and water-soluble"]
    D --> D2["Minerals: macrominerals and trace elements"]
    E --> E1["Drinking, food moisture, metabolic water"]
```

### Energy Requirements

#### Energy Units and Fuel Values

| Quantity | Approximate value |
| --- | --- |
| 1 kcal (nutritional Calorie) | 4.184 kJ |
| Carbohydrate | about 17 kJ/g (about 4 kcal/g) |
| Protein | about 17 kJ/g available to animals (about 4 kcal/g) |
| Fat (lipid) | about 39 kJ/g (about 9 kcal/g) |
| Alcohol | about 29 kJ/g (about 7 kcal/g) |
| 1 W | 86.4 kJ/day |

Fat stores more than twice the energy per gram of carbohydrate or protein and is stored with little water, which is why it is the main long-term energy reserve.

#### Components of Energy Expenditure

An animal's daily energy expenditure combines several parts:

- **Basal metabolic rate (BMR)** in endotherms, or **standard metabolic rate (SMR)** in ectotherms: the minimum rate for a resting, non-fasting animal under defined conditions.
- **Thermoregulation**: extra heat production below the lower critical temperature or extra cooling cost above the upper critical temperature.
- **Activity**: locomotion, foraging, and social behavior.
- **Specific dynamic action (SDA)**: the rise in metabolism after a meal due to the cost of digestion, absorption, and biosynthesis.
- **Production**: growth, gestation, lactation, egg production, fat storage, and tissue repair.

The total daily energy expenditure is often expressed as a multiple of BMR:

$$\text{DEE} = \text{BMR} \times \text{PAL}$$

where PAL is the physical activity level (a dimensionless multiplier). Free-living endotherms commonly have DEE of roughly 2–4 times BMR, with extremes higher during lactation, migration, or severe cold [approximate; varies widely].

#### Scaling with Body Size

Across species, metabolic rate $B$ rises with body mass $M$ less than proportionally, a pattern often described by Kleiber's law:

$$B = B_0 M^{3/4}$$

where $B_0$ is a taxon-specific constant. The exponent is widely used but debated and not universal [Unverified as a universal constant]. Mass-specific needs therefore fall with size:

$$\frac{B}{M} = B_0 M^{-1/4}$$

**Example (worked calculation)**

Compare the total and per-gram energy needs of a 20 g mouse and a 4,000 g cat, assuming the same $B_0$ and an exponent of 0.75.

Mass ratio: $\frac{4000}{20} = 200$

Total rate ratio (cat to mouse): $200^{0.75} = e^{0.75 \times 5.298} = e^{3.974} \approx 53$

Per-gram rate ratio (mouse to cat): $200^{0.25} \approx 3.76$

**Output**

- The cat uses about 53 times more energy in total, but the mouse burns about 3.8 times more per gram. Small endotherms must therefore eat often relative to their body size.

#### Endotherms versus Ectotherms

At similar body mass and body temperature, an endotherm's resting metabolic rate is roughly 5–10 times that of an ectotherm (varies by group). Ectotherm metabolism depends strongly on temperature, with a temperature coefficient $Q_{10}$ of about 2–3:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$

**Example (worked calculation)**

A lizard has a resting rate of 0.20 mL O$_2$ g$^{-1}$ h$^{-1}$ at 20 °C. With $Q_{10} = 2.5$, its rate at 30 °C is:

$$R_{30} = 0.20 \times 2.5^{1} = 0.50\ \text{mL O}_2\ \text{g}^{-1}\ \text{h}^{-1}$$

**Output**

- A 10 °C rise multiplies energy demand 2.5-fold, so a warm ectotherm needs much more food than a cool one.

#### Estimating Energy Needs from Oxygen Consumption

Energy expenditure can be estimated from oxygen use, since oxidation of fuels releases about 20 J per mL O$_2$ (about 19.6 J/mL for fat to 21.1 J/mL for carbohydrate). The **respiratory quotient (RQ)** reveals which fuel is oxidized:

$$RQ = \frac{\dot{V}_{CO_2}}{\dot{V}_{O_2}}$$

- Carbohydrate: about 1.0
- Fat: about 0.7
- Protein: about 0.8 (approximate)

**Example (worked calculation)**

A mouse consumes 150 mL O$_2$ in 24 h at RQ 0.85, with an energy equivalent of about 20.4 J/mL O$_2$:

$$E = 150 \times 20.4 = 3{,}060\ \text{J} \approx 3.1\ \text{kJ}$$

**Output**

- About 3.1 kJ over 24 h under these illustrative resting conditions.

#### Energy Balance

$$\Delta E_{stored} = E_{intake} - E_{expenditure}$$

A sustained positive balance increases body energy stores (mostly fat); a sustained negative balance depletes them. Not all ingested energy is usable: some is lost in feces and urine, so the **metabolizable energy** is

$$ME = I - F - U$$

where $I$ is gross energy intake, $F$ is fecal energy, and $U$ is urinary energy loss.

**Example (worked calculation)**

A bird ingests 300 kJ/day, loses 60 kJ in feces and 15 kJ in urine.

$$ME = 300 - 60 - 15 = 225\ \text{kJ/day}$$



$$\text{Metabolizable fraction} = \frac{225}{300} \times 100 = 75\%$$

**Output**

- 75 percent of gross intake is metabolizable energy available for maintenance and production.

### Carbohydrates

- **Roles**: Rapidly available fuel (glucose), glycogen storage in liver and muscle, structural components (chitin, glycoproteins), and nucleic acid precursors (ribose).
- **Requirement**: Strictly speaking, there is no dietary requirement for carbohydrate in many carnivores, because glucose can be made from amino acids and glycerol by **gluconeogenesis**. However, some tissues, such as red blood cells, need glucose, and the brain relies on it heavily (with ketones as a partial alternative during fasting).
- **Dietary fiber**: Indigestible plant polysaccharides (cellulose, hemicellulose, pectin, lignin). Animals lack enzymes to digest cellulose, so herbivores rely on symbiotic microbes (ruminants, rabbits, termites). Fiber also affects gut motility and microbiota in other animals.
- **Species differences**: Obligate carnivores such as cats have low activity of some carbohydrate-handling enzymes and high protein needs; herbivores and omnivores handle more starch and sugar.

### Lipids (Fats)

- **Roles**: Concentrated energy, membrane structure (phospholipids, cholesterol), signaling molecules (steroid hormones, eicosanoids), insulation, and carriers for fat-soluble vitamins (A, D, E, K).
- **Essential fatty acids (EFAs)**: Animals lack the enzymes needed to introduce double bonds beyond certain positions, so they need dietary **linoleic acid** (an omega-6 fatty acid, 18:2) and **alpha-linolenic acid** (an omega-3 fatty acid, 18:3), or their longer-chain derivatives in some species.
  - Linoleic and alpha-linolenic acids can be elongated and desaturated into arachidonic acid (omega-6), eicosapentaenoic acid (EPA), and docosahexaenoic acid (DHA) (omega-3). The efficiency of conversion varies by species; for example, cats have limited ability to make arachidonic acid from linoleic acid and so need it preformed in the diet.
  - Marine fishes generally have low ability to make EPA and DHA from shorter precursors and require them in the diet.
- **Deficiency signs** include poor growth, skin and coat problems, reproductive failure, and impaired immune function.
- **Excess** can contribute to obesity and, in some species, to cardiovascular and metabolic disease.

### Proteins and Amino Acids

#### Roles

Proteins supply amino acids for tissue synthesis (muscle, enzymes, hormones, antibodies, structural proteins), and nitrogen for nucleotides and other compounds. Excess amino acids are deaminated and used for energy, producing nitrogenous waste.

#### Essential and Non-essential Amino Acids

Animals can synthesize some amino acids (non-essential or dispensable) but must obtain others (essential or indispensable) from the diet. The classic set for humans and many mammals includes nine essential amino acids:

| Essential (humans) | Notes |
| --- | --- |
| Histidine | Essential for infants; also in adults per current guidelines |
| Isoleucine | Branched-chain amino acid |
| Leucine | Branched-chain; activates protein synthesis signaling |
| Lysine | Often limiting in cereal proteins |
| Methionine | Sulfur-containing; often limiting in legumes |
| Phenylalanine | Precursor of tyrosine |
| Threonine |  |
| Tryptophan | Precursor of serotonin and niacin; often limiting in maize |
| Valine | Branched-chain amino acid |

- **Conditionally essential** amino acids (for example, arginine, cysteine, tyrosine, glutamine, glycine, proline) become essential under certain conditions such as growth, illness, or when their precursors are limited.
- **Species differences**: Cats require **taurine** (it is not an amino acid used in proteins but a sulfonic acid derived from cysteine metabolism, with limited synthesis in cats) and arginine in the diet; birds require glycine or serine under some conditions; many young mammals need extra arginine.

#### Protein Quality

A dietary protein is considered **complete** if it provides all essential amino acids in proportions suitable for the animal, and **incomplete** if one or more are lacking. The **limiting amino acid** is the essential amino acid present in the lowest amount relative to the requirement, and it restricts how much of the protein can be used for synthesis. Combining complementary proteins (for example, cereals low in lysine with legumes low in methionine) can improve overall quality.

Common measures of quality include:

- **Biological value (BV)**: the proportion of absorbed nitrogen retained by the body.
- **Net protein utilization (NPU)** and **protein digestibility-corrected amino acid score (PDCAAS)**, or the newer DIAAS, which account for digestibility.

#### Nitrogen Balance

$$N_{balance} = N_{intake} - (N_{feces} + N_{urine} + N_{other})$$

- **Positive balance**: growth, pregnancy, recovery from illness.
- **Zero balance**: healthy adults at maintenance.
- **Negative balance**: fasting, protein deficiency, or severe illness.

Protein mass is estimated from nitrogen using the fact that protein is about 16 percent nitrogen, so

$$\text{Protein (g)} = N\ (\text{g}) \times 6.25$$

**Example (worked calculation)**

An animal consumes 12.0 g N per day and excretes 5.0 g in feces and 6.5 g in urine, with 0.3 g lost by other routes (skin, hair, secretions).

$$N_{balance} = 12.0 - (5.0 + 6.5 + 0.3) = 0.2\ \text{g/day}$$

Protein retained: $0.2 \times 6.25 = 1.25$ g/day.

**Output**

- A small positive balance, about 1.25 g protein retained per day.

**Example (protein intake from nitrogen)**

If a diet supplies 12.0 g N, the protein intake is $12.0 \times 6.25 = 75$ g/day.

#### Protein Requirements Across Contexts

- Requirements are higher in growing, pregnant, and lactating animals than in resting adults.
- Carnivores generally need a higher proportion of protein in the diet than herbivores.
- Fast-growing fishes and young poultry have high protein needs, expressed as a percentage of diet dry mass (values vary with species and diet formulation).

### Vitamins

**Vitamins** are organic compounds needed in small amounts that mostly function as coenzymes or regulators. Most cannot be synthesized in adequate amounts by the animal, though some can be produced by gut microbes or from precursors.

#### Fat-soluble Vitamins

Absorbed with dietary fat, stored in liver and fat tissue, and more likely to cause toxicity at high intake because they accumulate.

| Vitamin | Main functions | Deficiency (examples) | Notes |
| --- | --- | --- | --- |
| A (retinol and carotenoid precursors) | Vision (rhodopsin), epithelial integrity, immune function, gene regulation | Night blindness, xerophthalmia, impaired growth | Cats cannot convert beta-carotene to retinol efficiently and need preformed vitamin A |
| D (cholecalciferol, D$_3$) | Calcium and phosphate homeostasis, bone mineralization | Rickets in young animals, osteomalacia in adults | Made in skin under UV-B in many vertebrates; dietary need depends on sun exposure |
| E (tocopherols) | Antioxidant protecting membranes | Neuromuscular and reproductive problems, hemolysis | Requirements rise with polyunsaturated fat intake |
| K (phylloquinone, menaquinones) | Clotting factor synthesis, bone proteins | Prolonged bleeding | Gut microbes produce menaquinones |

#### Water-soluble Vitamins

Generally not stored in large amounts (vitamin B$_{12}$ is a notable exception, stored in the liver), so a regular supply is needed.

| Vitamin | Main function | Deficiency (examples) |
| --- | --- | --- |
| B$_1$ (thiamine) | Carbohydrate metabolism coenzyme | Beriberi, polyneuritis |
| B$_2$ (riboflavin) | FAD and FMN in redox reactions | Skin and mouth lesions, poor growth |
| B$_3$ (niacin) | NAD$^+$ and NADP$^+$ | Pellagra |
| B$_5$ (pantothenic acid) | Coenzyme A | Rare; fatigue, neurological signs |
| B$_6$ (pyridoxine) | Amino acid metabolism | Anemia, neurological disorders |
| B$_7$ (biotin) | Carboxylation reactions | Dermatitis, hair loss; raw egg white (avidin) binds biotin |
| B$_9$ (folate) | One-carbon transfer, nucleotide synthesis | Megaloblastic anemia, neural tube defects in embryos |
| B$_{12}$ (cobalamin) | Methyl transfer, odd-chain fatty acid metabolism | Pernicious anemia, neurological damage |
| C (ascorbic acid) | Collagen synthesis, antioxidant | Scurvy in species that cannot make it |

**Example (species difference)**: Humans, other primates, guinea pigs, and some bats and fishes lack a functional enzyme (L-gulonolactone oxidase) for vitamin C synthesis and therefore need it in the diet, while most other mammals make their own.

**Microbial sources**: Ruminants obtain B vitamins from rumen microbes; rabbits and some rodents re-ingest cecal pellets (cecotrophy) to capture microbially made nutrients.

### Minerals

**Minerals** are inorganic elements needed for structure, enzyme function, electrolyte balance, and signaling. They are grouped by quantity needed.

#### Macrominerals

| Mineral | Functions | Deficiency or imbalance |
| --- | --- | --- |
| Calcium (Ca) | Bone and shell, muscle contraction, clotting, signaling | Rickets, osteoporosis, tetany, thin eggshells |
| Phosphorus (P) | Bone, ATP, nucleic acids, phospholipids | Poor growth, bone disorders |
| Magnesium (Mg) | Enzyme cofactor, bone | Tetany (grass tetany in ruminants) |
| Sodium (Na) | Osmotic balance, nerve and muscle function | Hyponatremia, cramps |
| Potassium (K) | Resting membrane potential, enzyme activation | Weakness, arrhythmia |
| Chloride (Cl) | Anion balance, stomach acid | Alkalosis |
| Sulfur (S) | Sulfur-containing amino acids, vitamins | Rare if protein is adequate |

Calcium and phosphorus are required in a suitable ratio (often near 1:1 to 2:1 in many mammals), and imbalances can impair absorption and bone health.

#### Trace Elements

| Element | Functions | Deficiency (examples) |
| --- | --- | --- |
| Iron (Fe) | Hemoglobin, myoglobin, cytochromes | Anemia |
| Zinc (Zn) | Enzyme cofactor, immune function | Growth retardation, skin lesions |
| Copper (Cu) | Cytochrome oxidase, iron metabolism | Anemia, bone and neurological defects |
| Iodine (I) | Thyroid hormones | Goiter, cretinism, hypothyroidism |
| Selenium (Se) | Glutathione peroxidase, antioxidant defense | White muscle disease in lambs and calves |
| Manganese (Mn) | Enzyme cofactor, bone formation | Skeletal abnormalities, perosis in poultry |
| Cobalt (Co) | Component of vitamin B$_{12}$ | B$_{12}$ deficiency in ruminants |
| Fluoride (F) | Tooth and bone hardness | Dental caries (benefit at low doses, toxicity at high) |
| Chromium, molybdenum, others | Metabolic cofactors | Various |

Many minerals have narrow margins between deficiency and toxicity (for example selenium and copper).

### Water

Water is the most critical nutrient on a short timescale. It is the solvent for metabolism, a medium for transport, a participant in hydrolysis and thermoregulation, and the means of waste excretion.

Water balance:

$$\Delta W = W_{drink} + W_{food} + W_{metabolic} - W_{urine} - W_{feces} - W_{evap} - W_{other}$$

- **Metabolic water** is produced by oxidation of fuels. Fat yields more metabolic water per gram than carbohydrate or protein (roughly 1.07 g water per g fat versus about 0.6 g per g carbohydrate, approximate values), which supports desert animals such as kangaroo rats that rely largely on metabolic water.
- Requirements rise with heat, activity, lactation, high-protein or high-salt intake, and diets that are dry.
- Aquatic animals face different problems: freshwater fishes gain water and lose salts; marine bony fishes lose water and gain salts.

### Requirement Concepts and Dietary Standards

- **Minimum requirement**: The lowest intake that prevents deficiency signs and supports normal function.
- **Optimal intake**: The amount supporting best health or performance (may exceed the minimum).
- **Upper tolerable limit**: The highest intake unlikely to cause harm.
- **Bioavailability**: The fraction of an ingested nutrient that is absorbed and used. Phytates in plant seeds, for example, bind zinc, iron, and calcium and lower their availability, while vitamin C improves non-heme iron absorption.
- **Nutrient interactions**: Examples include calcium competing with iron, high zinc reducing copper absorption, and vitamin D enhancing calcium absorption.
- **Dietary reference values** (for humans) and **nutrient requirement tables** (for domestic animals, such as those compiled for livestock, dogs, and cats) provide numerical recommendations, which are revised as research advances. Exact numbers differ among agencies and editions.

### Nutritional Strategies by Feeding Type

| Feeding type | Example | Nutritional features |
| --- | --- | --- |
| Carnivore | Cat, wolf, hawk | High protein and fat; low carbohydrate; need preformed nutrients such as taurine, arachidonic acid, and vitamin A in obligate carnivores |
| Herbivore (ruminant) | Cow, sheep | Rely on rumen microbes to digest cellulose and synthesize amino acids and B vitamins |
| Herbivore (hindgut fermenter) | Horse, rabbit | Fermentation in cecum or colon; cecotrophy in rabbits |
| Omnivore | Human, pig, rat | Flexible; need both plant and animal nutrients |
| Nectarivore | Hummingbird | High sugar; protein from insects |
| Frugivore | Fruit bats, many birds | Sugar-rich; may need extra protein and some minerals |
| Filter feeder | Whale shark, clam | Plankton; dilute food, large volumes processed |
| Blood feeder | Vampire bat, leech | High protein and iron; low in vitamins and carbohydrates, so symbionts supply B vitamins |
| Detritivore | Earthworm, millipede | Low-quality food; microbes assist digestion |
| Insectivore | Shrew, anteater | High protein, chitin as fiber |

### Nutrient Requirements by Life Stage and Condition

- **Growth and juveniles**: Higher protein, calcium, phosphorus, and energy per unit body mass.
- **Pregnancy and lactation**: Raised energy, protein, calcium, iron, folate, and other nutrients. Lactation is among the most energetically demanding conditions in mammals.
- **Egg production in birds**: High calcium for shell formation, supplied partly from medullary bone.
- **Aging**: Altered absorption and metabolism, sometimes lower energy needs but not lower needs for certain nutrients (for example protein, vitamin B$_{12}$, vitamin D).
- **Cold, heat, or high activity**: Energy and water needs rise.
- **Disease and injury**: Metabolism and nutrient demands change; wound healing needs extra protein, zinc, and vitamin C in susceptible species.
- **Seasonal cycles**: Pre-hibernation hyperphagia and fat accumulation; migratory fat loading in birds, with selective consumption of fatty fruits or insects.

### Undernutrition, Malnutrition, and Overnutrition

- **Undernutrition**: Inadequate intake of energy or nutrients. In humans, protein-energy malnutrition appears as **marasmus** (severe energy deficiency with wasting) or **kwashiorkor** (protein deficiency with edema); the underlying causes of kwashiorkor remain partly debated.
- **Specific deficiencies**: Scurvy, rickets, beriberi, pellagra, goiter, and anemia are examples of single-nutrient deficiencies.
- **Overnutrition**: Excess energy leads to obesity and associated metabolic disease; excess fat-soluble vitamins or certain minerals may cause toxicity.
- **Fasting and starvation**: Animals draw on fuel stores in a sequence: first liver glycogen, then fat (with ketone production), and finally body protein. Species adapted to fasting, such as hibernators, bears, and penguins, spare protein during long fasts.

**Example (fat reserve duration)**

A fasting animal with 500 g of usable fat and a daily energy expenditure of 250 kJ can last approximately:

$$t = \frac{500 \times 39}{250} = \frac{19{,}500}{250} = 78\ \text{days}$$

**Output**

- About 78 days, assuming expenditure stays constant and fat is the only fuel. In reality, expenditure usually falls during fasting and protein is also used, so actual duration differs.

### Measuring and Assessing Requirements

| Approach | What it provides |
| --- | --- |
| **Feeding trials** | Growth, reproduction, and health at graded nutrient levels to find minimum and optimal intakes |
| **Nitrogen balance studies** | Protein requirements and quality |
| **Factorial method** | Sum of estimated components (maintenance, growth, production, losses) |
| **Indirect calorimetry** | Energy expenditure from gas exchange |
| **Doubly labeled water** | Field energy expenditure in free-living animals |
| **Biochemical markers** | Blood or tissue concentrations of nutrients and metabolites (for example serum ferritin, plasma retinol) |
| **Digestibility trials** | Fraction of nutrient absorbed |
| **Isotopic tracers** | Amino acid and nutrient kinetics |

**Dose–response modeling** often fits a broken-line or saturation curve to estimate the requirement as the breakpoint beyond which more nutrient gives no extra response:

$$y = a + b\,(R - x) \quad \text{for } x < R, \qquad y = a \quad \text{for } x \ge R$$

where $x$ is nutrient intake, $y$ is a response such as growth, $R$ is the estimated requirement, and $a$ and $b$ are fitted parameters.

```python
import numpy as np
from scipy.optimize import curve_fit

def broken_line(x, a, b, R):
    """Response rises linearly up to the requirement R, then plateaus."""
    return np.where(x < R, a - b * (R - x), a)

# Example: weight gain (g/day) vs dietary lysine (% of diet)
lysine = np.array([0.4, 0.6, 0.8, 1.0, 1.2, 1.4])
gain = np.array([5.1, 8.0, 11.2, 13.1, 13.3, 13.0])

params, _ = curve_fit(broken_line, lysine, gain, p0=[13.0, 15.0, 1.0])
a, b, R = params
print(f"Plateau = {a:.2f} g/day, slope = {b:.2f}, requirement = {R:.2f} % of diet")
```

The code fits a broken-line model and returns the plateau response, the slope below the requirement, and the estimated requirement. The values in the data arrays are illustrative, and the fit should be checked for goodness and sensitivity to starting values.

### Comparative and Ecological Context

- **Nutritional ecology**: Animals choose food to balance energy, protein, and micronutrients. Some, such as locusts and many mammals, regulate protein and carbohydrate intake toward a target ratio (the "geometric framework" of nutrition), though the details differ among species.
- **Mineral appetite**: Salt licks used by herbivores, geophagy (soil eating), and bone chewing supply sodium, calcium, or other minerals scarce in plants.
- **Symbioses**: Gut microbes provide vitamins, short-chain fatty acids, and cellulose digestion; endosymbionts supply essential nutrients to aphids (amino acids) and blood feeders (B vitamins). Deep-sea tube worms and many corals rely on symbionts for most nutrition.
- **Toxins and anti-nutritional factors**: Plant compounds such as tannins, protease inhibitors, and phytates reduce nutrient availability, and herbivores have evolved strategies to cope with them.
- **Climate and food webs**: Changes in plant quality (for example, elevated CO$_2$ lowering protein concentration relative to carbohydrate in some plants) can affect herbivore nutrition [reported in several studies; magnitude varies].

### Common Misconceptions

- "All animals need the same nutrients." Essentiality varies by species (for example vitamin C, taurine, arachidonic acid, and vitamin A conversion).
- "More of a vitamin or mineral is always better." Excess can be toxic, especially for fat-soluble vitamins and some trace elements.
- "Carbohydrate is an essential nutrient." Glucose is required, but it can be synthesized in many animals from other precursors.
- "Camels store water in their humps." The hump stores fat, which also yields metabolic water when oxidized.
- "Protein is the main energy source." Fat and carbohydrate are normally preferred fuels, and protein is used for energy mainly when other sources are insufficient or amino acids are in excess.
- "A plant-based diet cannot provide all essential nutrients to any animal." Many herbivores thrive on plants, helped by microbial symbionts; for humans, some nutrients such as vitamin B$_{12}$ are not reliably supplied by plants and need fortified foods or supplements.

### Practice Questions

1. Define essential nutrient and give three examples of nutrients that are essential in some species but not others.
2. A diet supplies 10.4 g of nitrogen per day. Calculate the protein intake. If fecal, urinary, and other losses total 10.0 g N, what is the nitrogen balance and what does it indicate?
3. A mammal ingests 400 kJ/day, loses 80 kJ in feces and 20 kJ in urine, and uses 270 kJ for maintenance and activity. Calculate metabolizable energy and the energy available for production.
4. Using $B = B_0 M^{0.75}$, compare the total and mass-specific energy needs of a 10 g shrew and a 1,000 g rabbit.
5. Why must obligate carnivores such as cats obtain certain nutrients preformed in their diet?
6. Distinguish fat-soluble from water-soluble vitamins with respect to storage and toxicity risk.
7. Why does a limiting amino acid reduce the usefulness of a dietary protein, and how can complementary protein sources solve this problem?
8. A fasting animal has 300 g of usable fat and expends 180 kJ/day. Estimate the fasting time, using 39 kJ/g.

**Output (answers)**

1. An essential nutrient is one the animal cannot synthesize in sufficient amounts and must obtain from its diet. Examples: vitamin C (essential in humans, other primates, guinea pigs; synthesized by most other mammals), taurine (needed in cats), and arachidonic acid (needed preformed in cats).
2. Protein intake $= 10.4 \times 6.25 = 65$ g/day. $N_{balance} = 10.4 - 10.0 = 0.4$ g/day, a small positive balance, indicating net protein retention (as in growth or recovery). Retained protein is $0.4 \times 6.25 = 2.5$ g/day.
3. $ME = 400 - 80 - 20 = 300$ kJ/day. Energy available for production $= 300 - 270 = 30$ kJ/day.
4. Mass ratio $= 100$. Total rate ratio (rabbit to shrew) $= 100^{0.75} = 10^{1.5} \approx 31.6$. Mass-specific ratio (shrew to rabbit) $= 100^{0.25} = 10^{0.5} \approx 3.16$. The rabbit uses about 32 times more energy overall, but the shrew uses about 3.2 times more per gram.
5. Obligate carnivores have evolved on diets rich in animal tissue, which supply these nutrients, and have lost or reduced the ability to make them (limited conversion of beta-carotene to vitamin A, limited synthesis of taurine and arachidonic acid), so dietary deficiency can occur if the diet lacks animal-derived sources.
6. Fat-soluble vitamins (A, D, E, K) are absorbed with fat and stored in liver and adipose tissue, so excess can accumulate and cause toxicity; water-soluble vitamins (B complex, C) are mostly excreted in urine and need regular intake, with lower toxicity risk (vitamin B$_{12}$ is stored in the liver).
7. Protein synthesis requires all essential amino acids simultaneously, so the amino acid in shortest supply limits how much protein can be made, and the excess of other amino acids is used as fuel or excreted. Combining proteins with complementary limiting amino acids (for example cereals low in lysine with legumes low in methionine) supplies a more balanced profile.
8. $t = \frac{300 \times 39}{180} = \frac{11{,}700}{180} = 65$ days, assuming constant expenditure and fat as the only fuel.

**Conclusion**

Nutritional requirements define what an animal must obtain from its environment to power metabolism, build and repair tissue, and regulate physiology. They include energy, essential amino acids and fatty acids, vitamins, minerals, and water, in amounts that depend on body size, thermal strategy, life stage, activity, and environment. Because essentiality and quantity differ among species, understanding an animal's evolutionary diet and digestive biology is essential for interpreting its needs. Balanced intake supports growth, reproduction, and health, whereas deficiency and excess both cause disease, which is why quantitative methods such as nitrogen balance, respirometry, and dose–response modeling are central to nutritional science.

**Related Topics**

- Digestive system anatomy and enzymatic digestion
- Absorption and transport of nutrients
- Regulation of hunger, satiety, and energy homeostasis
- Ruminant digestion and microbial fermentation
- Vitamin and mineral deficiency diseases
- Animal energy budgets and metabolic scaling
- Gut microbiome and host nutrition
- Optimal foraging theory and nutritional ecology
- Water balance and osmoregulation