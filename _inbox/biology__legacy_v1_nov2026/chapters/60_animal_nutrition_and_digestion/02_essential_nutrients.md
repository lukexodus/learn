## Essential Nutrients


### Overview

An **essential nutrient** is a substance that an animal requires for normal growth, maintenance, reproduction, or health but cannot synthesize at all, or cannot synthesize in sufficient quantity, and therefore must obtain from its diet. The term is operational and **species-specific**: a compound can be essential for one species and dispensable for another, and it can be conditionally essential at particular life stages or physiological states.

Three foundational concepts frame the topic:

- **Heterotrophy** is the mode of nutrition in which an organism obtains organic carbon and energy from other organisms. Animals are heterotrophs, and they have lost, during evolution, many biosynthetic pathways that plants, fungi, and microbes retain. This loss is the evolutionary origin of most dietary essentiality.
- **A coenzyme** is a small organic, non-protein molecule that binds to an enzyme and is required for its catalytic activity. Most vitamins are precursors of coenzymes.
- **Bioavailability** is the fraction of an ingested nutrient that is absorbed and made available for use in the body. Essential nutrient requirements are expressed in terms of what is absorbed and utilized, not simply what is eaten.

**Key Points**

- Essential nutrients fall into five major classes: essential amino acids, essential fatty acids, vitamins, minerals, and water. Some authors also list a few additional organic compounds (for example choline, inositol, and carnitine in some species).
- Essentiality is determined experimentally, by showing that removing the nutrient from an otherwise adequate diet produces a specific deficiency that is cured only by supplying that nutrient.
- Requirements differ by species, life stage, physiological state, diet composition, and environment.
- Both deficiency and excess can cause disease; many nutrients have a safe window between a minimum requirement and a tolerable upper limit.
- Numerical values below are representative and vary among species, sources, and methods.

### Criteria for Essentiality

A nutrient is generally accepted as essential if it satisfies the following conditions:

1. **Specific deficiency**: Omitting it from a diet that is otherwise complete produces a characteristic deficiency syndrome (growth failure, tissue lesions, reproductive failure, or death).
2. **Reversal**: Adding the nutrient back prevents or cures the syndrome, and no other compound can fully substitute for it.
3. **Inability to synthesize**: The animal (including its gut microbes, where relevant) cannot make enough of it to meet demand.
4. **Physiological role**: The nutrient has an identified biochemical function.

**Conditionally essential** nutrients are normally synthesized in adequate amounts but become dietary requirements under particular conditions: rapid growth, illness, pregnancy, lactation, or when the precursor is limiting.

```mermaid
flowchart TD
    A["Is the compound needed for normal function?"] -->|"No"| B["Non-essential or not required"]
    A -->|"Yes"| C{"Can the animal synthesize enough to meet demand?"}
    C -->|"Yes, always"| D["Dispensable (non-essential)"]
    C -->|"Yes, but only under normal conditions"| E["Conditionally essential"]
    C -->|"No"| F{"Do gut microbes or a symbiont supply enough?"}
    F -->|"Yes"| G["Functionally non-essential in the diet for that host"]
    F -->|"No"| H["Essential: must come from the diet"]
```

### Essential Amino Acids

#### Principles

Proteins are built from 20 standard amino acids. Animals can synthesize some by transamination or from intermediates of carbohydrate metabolism, but they lack the pathways (or the carbon skeletons) for others. Those must come from dietary protein.

Humans and many other mammals require nine **indispensable** amino acids:

| Amino acid | Notes |
| --- | --- |
| Histidine | Precursor of histamine; essential in infants and also treated as essential in adults |
| Isoleucine | Branched-chain amino acid (BCAA) |
| Leucine | BCAA; signals activation of protein synthesis via mTOR |
| Lysine | Frequently the limiting amino acid in cereals |
| Methionine | Sulfur-containing; donor of methyl groups (as S-adenosylmethionine) |
| Phenylalanine | Precursor of tyrosine |
| Threonine | Component of glycoproteins |
| Tryptophan | Precursor of serotonin, melatonin, and niacin |
| Valine | BCAA |

Dispensable (non-essential) amino acids include alanine, aspartate, asparagine, glutamate, and serine. **Conditionally essential** amino acids include arginine, cysteine, glutamine, glycine, proline, and tyrosine. For example, tyrosine is made from phenylalanine and becomes essential if phenylalanine is limiting, and cysteine is made from methionine.

#### Species Differences

- **Cats** (obligate carnivores) require dietary **arginine** (they cannot sustain the urea cycle without it; a single meal lacking arginine can cause hyperammonemia) and **taurine**. Taurine is a sulfonic acid, not a protein-building amino acid, but it is needed for bile salt conjugation, retinal function, and heart function.
- **Birds** (chicks) require **glycine or serine** and **arginine**, because birds lack a functional urea cycle and cannot synthesize arginine.
- **Young mammals**, including piglets and human infants, often have greater requirements for arginine than adults because of rapid growth.
- **Ruminants** satisfy most amino acid needs from microbial protein synthesized in the rumen, so dietary essentiality is partly bypassed; high-producing animals may still need specific "rumen-protected" amino acids (often lysine and methionine) in the diet.
- **Fishes** generally require the same ten essential amino acids as many terrestrial animals (the nine above plus arginine), though quantities differ by species.
- **Insects** generally require the same set of essential amino acids as vertebrates, with some symbiont-dependent exceptions (for example aphids rely on the endosymbiont *Buchnera* for essential amino acids missing from plant phloem).

#### Protein Quality and the Limiting Amino Acid

The **limiting amino acid** is the essential amino acid present in the lowest amount relative to the animal's requirement. It restricts the use of all the others for protein synthesis. Proteins with all essential amino acids in adequate proportions are **complete**; those lacking one or more are **incomplete**. Cereals tend to be low in lysine, whereas legumes tend to be low in methionine, so combining them can supply a balanced profile.

An amino acid score compares the content of the first-limiting amino acid in a test protein with the requirement pattern:

$$\text{Amino acid score} = \frac{\text{mg of limiting amino acid per g of test protein}}{\text{mg of the same amino acid per g of reference pattern}}$$

**Example (worked calculation)**

A cereal protein has 25 mg lysine per g protein, and the reference pattern requires 45 mg lysine per g protein. Calculate the lysine score.

$$\text{Score} = \frac{25}{45} \approx 0.56$$

**Output**

- The protein has a lysine score of about 0.56, meaning that only about 56 percent of the protein can be used efficiently for synthesis unless a complementary lysine-rich source is added. (Digestibility-corrected measures such as PDCAAS and DIAAS further adjust for absorption.)

#### Nitrogen Balance

$$N_{balance} = N_{intake} - (N_{feces} + N_{urine} + N_{other})$$

Because protein is about 16 percent nitrogen, protein mass is estimated by

$$\text{Protein (g)} = N\ (\text{g}) \times 6.25$$

**Example (worked calculation)**

An animal consumes 14.0 g N/day and loses 5.5 g in feces, 7.5 g in urine, and 0.4 g by other routes.

$$N_{balance} = 14.0 - (5.5 + 7.5 + 0.4) = 0.6\ \text{g/day}$$

**Output**

- Net retention of 0.6 g N, equivalent to about $0.6 \times 6.25 = 3.75$ g protein per day, indicating growth, repair, or recovery.

### Essential Fatty Acids

Animals can synthesize saturated and monounsaturated fatty acids but typically lack the **desaturase** enzymes that insert double bonds beyond the $\Delta 9$ position (counting from the carboxyl end). They therefore cannot make the two parent polyunsaturated fatty acids (PUFAs):

- **Linoleic acid** (LA, 18:2 n-6), the parent of the omega-6 family.
- **Alpha-linolenic acid** (ALA, 18:3 n-3), the parent of the omega-3 family.

These can be elongated and desaturated into long-chain derivatives:

```mermaid
flowchart LR
    LA["Linoleic acid (LA, 18:2 n-6)"] --> GLA["Gamma-linolenic acid (18:3 n-6)"]
    GLA --> DGLA["Dihomo-gamma-linolenic acid (20:3 n-6)"]
    DGLA --> AA["Arachidonic acid (ARA, 20:4 n-6)"]
    ALA["Alpha-linolenic acid (ALA, 18:3 n-3)"] --> SDA["Stearidonic acid (18:4 n-3)"]
    SDA --> ETA["Eicosatetraenoic acid (20:4 n-3)"]
    ETA --> EPA["Eicosapentaenoic acid (EPA, 20:5 n-3)"]
    EPA --> DHA["Docosahexaenoic acid (DHA, 22:6 n-3)"]
    AA --> E1["Eicosanoids: prostaglandins, thromboxanes, leukotrienes"]
    EPA --> E1
```

- **Functions**: Membrane phospholipids (fluidity and function), precursors of **eicosanoids** (signaling molecules in inflammation, clotting, and vascular tone), neural and retinal development (DHA), and skin barrier integrity (LA is a component of epidermal ceramides).
- **Deficiency signs**: Poor growth, scaly dermatitis, hair or feather problems, impaired reproduction, increased water loss through skin, and altered immune function.
- **Species differences**:
  - **Cats** convert linoleic acid to arachidonic acid poorly, so arachidonic acid is considered essential in their diet.
  - **Marine fishes** generally lack efficient pathways to make EPA and DHA from ALA and therefore require them preformed, while many freshwater fishes can convert 18-carbon precursors.
  - **Humans** can convert ALA to EPA and DHA, but at low efficiency (reported values are low and vary with sex, diet, and genetics), so dietary long-chain omega-3 intake is often recommended [conversion efficiency varies widely among individuals].
- **Balance**: The ratio of omega-6 to omega-3 fatty acids influences eicosanoid profiles because the families compete for the same enzymes. Optimal ratios are debated [Unverified as a single recommended value].

### Essential Vitamins

**Vitamins** are organic compounds needed in small amounts, mostly as coenzymes or regulators. Each species has its own list of required vitamins.

#### Fat-soluble Vitamins

Absorbed with dietary fat and stored in liver and adipose tissue; excess can accumulate and cause toxicity (hypervitaminosis).

| Vitamin | Chemical forms | Principal functions | Deficiency (examples) |
| --- | --- | --- | --- |
| A | Retinol, retinal, retinoic acid; provitamin carotenoids | Vision (retinal in rhodopsin), epithelial differentiation, immunity, gene regulation | Night blindness, xerophthalmia, keratinization of epithelia |
| D | D$_2$ (ergocalciferol), D$_3$ (cholecalciferol) | Calcium and phosphate absorption and bone mineralization (via calcitriol) | Rickets (young), osteomalacia (adults) |
| E | Tocopherols and tocotrienols | Lipid-soluble antioxidant protecting membranes | Neuromuscular degeneration, hemolytic anemia, reproductive failure |
| K | K$_1$ (phylloquinone), K$_2$ (menaquinones) | Gamma-carboxylation of clotting factors and bone proteins | Bleeding (hemorrhage) |

Notes:

- Vitamin D can be made in the skin from 7-dehydrocholesterol under UV-B, so many sun-exposed vertebrates need little from the diet, whereas nocturnal, furred, or captive animals may depend on dietary sources.
- Cats cannot efficiently convert beta-carotene to retinol and need preformed vitamin A.
- Gut microbes supply menaquinones in many mammals.

#### Water-soluble Vitamins

Generally excreted in urine when in excess and not stored in large amounts (vitamin B$_{12}$ is a notable exception).

| Vitamin | Coenzyme form or role | Deficiency (examples) |
| --- | --- | --- |
| B$_1$ (thiamine) | Thiamine pyrophosphate; decarboxylation reactions | Beriberi, polyneuritis |
| B$_2$ (riboflavin) | FAD, FMN; redox reactions | Cracked lips, dermatitis, curled-toe paralysis in chicks |
| B$_3$ (niacin) | NAD$^+$, NADP$^+$ | Pellagra |
| B$_5$ (pantothenic acid) | Coenzyme A | Rare; dermatitis, neurological signs |
| B$_6$ (pyridoxine) | Pyridoxal phosphate; amino acid metabolism | Anemia, convulsions |
| B$_7$ (biotin) | Carboxylase prosthetic group | Dermatitis, hair or feather loss |
| B$_9$ (folate) | Tetrahydrofolate; one-carbon transfer | Megaloblastic anemia, neural tube defects |
| B$_{12}$ (cobalamin) | Methylcobalamin and adenosylcobalamin | Pernicious anemia, neurological damage |
| C (ascorbic acid) | Cofactor for hydroxylases (collagen synthesis), antioxidant | Scurvy |

Species notes:

- **Vitamin C**: Humans, other primates, guinea pigs, some bats, and many fishes cannot make ascorbic acid because they lack a functional L-gulonolactone oxidase gene, so it is a dietary requirement. Most other mammals, and birds in most cases, synthesize it.
- **Niacin**: Can be made from the amino acid tryptophan in many species (roughly 60 mg of tryptophan yields about 1 mg of niacin in humans), but cats cannot make enough and need dietary niacin.
- **Vitamin B$_{12}$**: Made only by certain bacteria and archaea. Ruminants obtain it from rumen microbes (given sufficient cobalt), and animal-derived foods are the main dietary source for humans.
- **Microbial and cecal sources**: Rabbits and some rodents practice **cecotrophy** (ingesting soft cecal pellets) to recover microbial B vitamins and protein.

### Essential Minerals

**Minerals** are inorganic elements used for skeletal structure, enzyme function, osmotic and acid–base balance, nerve and muscle signaling, and oxygen transport. They cannot be synthesized and so are all essential in the sense that they come from the environment.

#### Macrominerals (needed in larger amounts, generally more than about 100 mg/day in humans)

| Mineral | Principal functions | Deficiency or imbalance |
| --- | --- | --- |
| Calcium (Ca) | Bone, shell, muscle contraction, clotting, signaling | Rickets, osteoporosis, tetany, thin eggshells |
| Phosphorus (P) | Bone, ATP, nucleic acids, phospholipids | Poor growth, bone disorders |
| Magnesium (Mg) | Enzyme cofactor, ATP complex | Tetany, including grass tetany in ruminants |
| Sodium (Na) | Osmotic balance, nerve impulses | Hyponatremia, cramps |
| Potassium (K) | Resting membrane potential | Weakness, cardiac arrhythmia |
| Chloride (Cl) | Anion balance, gastric acid | Metabolic alkalosis |
| Sulfur (S) | In methionine, cysteine, thiamine, biotin | Rare if protein intake is adequate |

#### Trace Elements (needed in small amounts)

| Element | Principal functions | Deficiency (examples) |
| --- | --- | --- |
| Iron (Fe) | Hemoglobin, myoglobin, cytochromes | Iron-deficiency anemia |
| Zinc (Zn) | Enzyme cofactor, zinc fingers, immunity | Growth retardation, skin lesions, impaired taste |
| Copper (Cu) | Cytochrome c oxidase, ceruloplasmin, lysyl oxidase | Anemia, bone and connective tissue defects |
| Iodine (I) | Thyroid hormones (T$_3$, T$_4$) | Goiter, hypothyroidism, cretinism |
| Selenium (Se) | Selenocysteine in glutathione peroxidase and other selenoproteins | White muscle disease in lambs and calves |
| Manganese (Mn) | Enzyme cofactor, cartilage formation | Skeletal deformities, perosis in poultry |
| Cobalt (Co) | Central atom in vitamin B$_{12}$ | Vitamin B$_{12}$ deficiency in ruminants ("bush sickness") |
| Molybdenum (Mo) | Cofactor for xanthine oxidase and sulfite oxidase | Rare |
| Fluoride (F) | Tooth enamel and bone hardness | Increased dental caries (toxic at high doses) |
| Chromium, others | Reported roles in glucose metabolism and other processes | Evidence varies by species |

Key points about minerals:

- **Calcium to phosphorus ratio** matters: in many mammals a ratio of roughly 1:1 to 2:1 supports absorption and bone health, and a strongly inverted ratio can cause bone disease (for example nutritional secondary hyperparathyroidism in reptiles and horses fed grain-heavy diets).
- **Narrow safety margins**: Selenium, copper, iodine, fluoride, and iron have a small window between adequacy and toxicity. Sheep are especially sensitive to copper toxicity.
- **Interactions**: High zinc intake reduces copper absorption, calcium and phytate reduce iron and zinc absorption, and vitamin C improves non-heme iron absorption.
- **Laying birds** need large amounts of calcium for eggshell formation, supplied partly from **medullary bone**, a temporary calcium reservoir.

### Water

Water is the most immediately critical nutrient, because deprivation causes death in days, long before other deficiencies. It functions as the solvent for metabolism, transport medium, reactant in hydrolysis, and agent of evaporative cooling.

$$\Delta W = W_{drink} + W_{food} + W_{metabolic} - W_{urine} - W_{feces} - W_{evap} - W_{other}$$

- **Metabolic water** is produced by oxidation of nutrients; fat yields roughly 1.07 g of water per g (approximate), carbohydrate about 0.6 g per g, and protein about 0.4 g per g.
- Desert animals such as kangaroo rats may survive largely on metabolic water, together with highly concentrated urine and dry feces.
- Requirements rise with heat, activity, lactation, and high-protein or high-salt diets.

**Example (worked calculation)**

How much metabolic water is produced by oxidizing 20 g of fat, taking 1.07 g water per g fat?

$$20 \times 1.07 = 21.4\ \text{g}$$

**Output**

- About 21 g of water is produced, which is a meaningful fraction of the daily water budget of a small desert mammal.

### Other Dietary Organic Compounds

Some organic compounds are essential or conditionally essential in particular species:

- **Choline**: Component of phosphatidylcholine and acetylcholine, and a methyl donor. Dietary need is demonstrated in rodents, fishes, poultry, and humans (human requirement is considered an adequate intake because endogenous synthesis is limited).
- **Inositol**: Required by some fishes and certain rodents under some conditions.
- **Carnitine**: Transports long-chain fatty acids into mitochondria; synthesized from lysine and methionine in many mammals, but dietary supply is important for some species and insects such as the mealworm (*Tenebrio molitor*).
- **Sterols**: Insects cannot synthesize cholesterol de novo and must obtain sterols from their food to produce membranes and the molting hormone ecdysone.
- **Purines and pyrimidines**: Generally synthesized, though some parasites require them.
- **Glucose or carbohydrate**: Not strictly essential in many carnivores, which make glucose by gluconeogenesis, but glucose is an indispensable metabolic substrate for certain tissues.

### Determining Essentiality and Requirements

| Approach | Description |
| --- | --- |
| **Purified or chemically defined diets** | Diets assembled from pure components allow single nutrients to be omitted or varied |
| **Depletion and repletion studies** | Induce deficiency, then restore the nutrient and observe recovery |
| **Graded dose-response feeding trials** | Feed several levels of a nutrient and measure growth, reproduction, or biomarkers |
| **Isotopic tracer studies** | Track synthesis, turnover, and oxidation (for example amino acid kinetics) |
| **Nitrogen balance** | Estimates protein and amino acid needs |
| **Biochemical markers** | Plasma retinol, serum ferritin, red cell folate, enzyme activity assays |
| **Factorial method** | Sum of maintenance, growth, production, and loss components |
| **Genomics** | Missing biosynthetic genes (for example loss of *GULO* for vitamin C) support inferred essentiality |

A **broken-line model** commonly estimates the requirement $R$ as the intake at which response plateaus:

$$y = a - b\,(R - x) \quad \text{for } x < R, \qquad y = a \quad \text{for } x \ge R$$

where $x$ is nutrient intake, $y$ is the response, and $a$ and $b$ are fitted parameters.

```python
import numpy as np
from scipy.optimize import curve_fit

def broken_line(x, a, b, R):
    """Linear rise up to requirement R, then a plateau at a."""
    return np.where(x < R, a - b * (R - x), a)

# Illustrative data: weight gain (g/day) vs dietary threonine (% of diet)
threonine = np.array([0.3, 0.4, 0.5, 0.6, 0.7, 0.8])
gain = np.array([4.0, 6.1, 8.2, 9.9, 10.1, 10.0])

params, _ = curve_fit(broken_line, threonine, gain, p0=[10.0, 20.0, 0.6])
a, b, R = params
print(f"Plateau = {a:.2f}, slope = {b:.2f}, requirement = {R:.2f} % of diet")
```

The code returns the fitted plateau, slope, and estimated requirement. The data are illustrative, and a real analysis should check the fit quality and sensitivity to initial guesses.

### Requirement Concepts

- **Estimated average requirement (EAR)**: Intake that meets the needs of half of a healthy group.
- **Recommended intake or allowance**: Typically set above the EAR (for example EAR plus two standard deviations) to cover almost all individuals.
- **Adequate intake**: Used when evidence is insufficient to set an EAR.
- **Tolerable upper intake level**: The highest intake unlikely to cause adverse effects.

The relationship between intake and risk is U-shaped: risk is high at very low intake (deficiency), minimal across the adequate range, and rises again at very high intake (toxicity). Numerical values differ among agencies and editions, and for animals among nutrient requirement tables compiled for livestock, poultry, fish, dogs, and cats.

### Deficiency, Excess, and Interactions

- **Primary deficiency**: Inadequate dietary intake.
- **Secondary (conditioned) deficiency**: Intake is adequate but absorption or use is impaired by disease, drugs, or antagonists. Examples include avidin in raw egg white binding biotin, thiaminase in some raw fish destroying thiamine (causing deficiency in foxes, mink, and cats fed raw fish), and phytates binding zinc.
- **Toxicity (hypervitaminosis and mineral toxicity)**: Excess vitamin A causes bone and liver damage; excess vitamin D causes hypercalcemia and soft tissue calcification; excess selenium causes "blind staggers" or alkali disease in livestock; excess copper is toxic to sheep.
- **Nutrient interactions**: Calcium–phosphorus–vitamin D, iron–zinc–copper, vitamin E–selenium (both limit oxidative damage, and each can partly spare the other), and vitamin C–iron.

### Symbiosis and the Evolution of Essentiality

Many essential nutrients are essential only because the host's biosynthetic genes were lost, often because a reliable external supply (diet or symbiont) made the pathway dispensable.

- **Gut microbiota** supply vitamin K, several B vitamins, and short-chain fatty acids in many species.
- **Ruminant rumen microbes** synthesize essential amino acids and B vitamins from simple nitrogen sources, so ruminants thrive on low-protein forage.
- **Aphids and *Buchnera***: The bacterial endosymbiont supplies essential amino acids missing from phloem sap.
- **Blood-feeding insects and vampire bats**: Blood is rich in protein but poor in B vitamins, and symbionts supply the shortfall in many insects.
- **Deep-sea tube worms and corals** obtain most of their nutrition from symbiotic bacteria or algae.

Because essentiality depends on the animal and its microbes together, changes in the microbiome (for example after antibiotics) can alter nutrient requirements.

### Common Misconceptions

- "Essential means most important." It means that the animal cannot make enough of it; non-essential nutrients can still be vital.
- "Essential nutrients are the same for all animals." Vitamin C, taurine, arachidonic acid, niacin, and vitamin A conversion all differ among species.
- "More of a vitamin is always better." Excess fat-soluble vitamins and several trace minerals are toxic.
- "Carbohydrates are essential nutrients." Glucose is required, but many animals can synthesize it from amino acids and glycerol.
- "Plant proteins are inferior." Many individual plant proteins are low in one or more essential amino acids, but varied or complementary sources can supply a balanced profile.
- "Camel humps store water." They store fat, which yields metabolic water when oxidized.
- "A vitamin pill replaces a balanced diet." Foods supply energy, amino acids, fatty acids, fiber, and many compounds that supplements do not.

### Practice Questions

1. Define essential nutrient, and explain why a compound can be essential in one species but not another. Give two examples.
2. List the nine indispensable amino acids for humans, and name two conditionally essential amino acids with their precursors.
3. A protein supplies 30 mg lysine per g, and the reference pattern requires 50 mg lysine per g. Calculate the lysine score and state what it implies.
4. An animal takes in 9.6 g N/day and loses 4.2 g in feces, 5.0 g in urine, and 0.4 g by other routes. Calculate nitrogen balance and the equivalent protein change.
5. Why are linoleic and alpha-linolenic acids essential, and why do cats need arachidonic acid in their diet?
6. Distinguish fat-soluble and water-soluble vitamins in terms of absorption, storage, and toxicity risk.
7. Explain why insects need a dietary sterol source.
8. How much metabolic water is produced by oxidizing 35 g of fat (1.07 g water per g) and 50 g of carbohydrate (0.6 g water per g)?

**Output (answers)**

1. An essential nutrient is one that the animal cannot synthesize in sufficient amounts and must obtain from its diet. Essentiality varies because species differ in biosynthetic enzymes: vitamin C is essential for humans, other primates, and guinea pigs (they lack L-gulonolactone oxidase) but not for most other mammals, and arginine and taurine are essential in cats but not in most omnivores.
2. Isoleucine, leucine, lysine, methionine, phenylalanine, threonine, tryptophan, valine, and histidine. Conditionally essential examples: tyrosine (made from phenylalanine) and cysteine (made from methionine).
3. Score $= \frac{30}{50} = 0.60$. Only about 60 percent of the protein can be used efficiently for synthesis unless lysine is supplemented or a complementary protein is added.
4. $N_{balance} = 9.6 - (4.2 + 5.0 + 0.4) = 0.0$ g/day, so protein change is $0 \times 6.25 = 0$ g/day, indicating nitrogen equilibrium (maintenance).
5. Animals lack the desaturases that introduce double bonds at the n-6 and n-3 positions, so they cannot make linoleic or alpha-linolenic acid. Cats have very low delta-6 (and related) desaturase activity, so they cannot convert linoleic acid to arachidonic acid efficiently and need it preformed from animal fat.
6. Fat-soluble vitamins (A, D, E, K) are absorbed with dietary lipids and stored in liver and adipose tissue, so excess accumulates and can be toxic. Water-soluble vitamins (B complex, C) are not stored extensively (B$_{12}$ is stored in the liver), are excreted in urine when in excess, and need regular intake, with lower toxicity risk.
7. Insects lack the enzymes to synthesize the sterol ring system from simple precursors, but they need cholesterol or related sterols for membranes and as the precursor for the molting hormone ecdysone, so they must obtain sterols from their diet (or symbionts).
8. Fat: $35 \times 1.07 = 37.45$ g. Carbohydrate: $50 \times 0.6 = 30$ g. Total $\approx 67.5$ g of metabolic water.

**Conclusion**

Essential nutrients are the dietary inputs that an animal's own metabolism cannot supply: indispensable amino acids, essential fatty acids, vitamins, minerals, and water, together with a few species-specific organic compounds. Their identity reflects evolutionary history, because pathways lost in animal lineages (often compensated by diet or symbionts) now define what must be eaten. Requirements are set by body size, life stage, environment, and the contributions of gut microbes, and they are bounded by both deficiency and toxicity. Defined diets, nitrogen balance, biomarkers, and dose-response modeling provide the tools to quantify them.

**Related Topics**

- Nutritional requirements and energy balance
- Digestive system anatomy and enzymatic digestion
- Absorption and transport of nutrients
- Vitamin and mineral deficiency diseases
- Ruminant digestion and microbial fermentation
- Gut microbiome and host nutrition
- Nitrogen metabolism and excretion
- Lipid metabolism and eicosanoid signaling
- Nutritional ecology and optimal foraging theory