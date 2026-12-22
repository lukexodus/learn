## Pedigree Analysis


### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Gene / Allele** | A DNA segment encoding a functional product / one specific version of that gene. |
| **Genotype / Phenotype** | The combination of alleles an individual carries / the observable trait that results. |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Dominant / Recessive** | A dominant allele shows its phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **Autosome** | Any chromosome that is not a sex chromosome (humans: chromosomes 1-22). |
| **Sex chromosomes** | The X and Y chromosomes (humans: XX female, XY male). |
| **Hemizygous** | Having only one copy of a gene, as for X-linked genes in XY males. |
| **Carrier** | A heterozygote for a recessive allele who does not show the trait. |
| **Law of Segregation** | The two alleles of a gene separate into different gametes. |
| **Probability rules** | Multiply probabilities for independent events (AND); add probabilities for mutually exclusive alternatives (OR). |
| **Conditional probability** | The probability of an event given that other information is already known. |
| **Mitochondrial DNA** | A small circular genome inside mitochondria, inherited in most species almost entirely from the mother. |

We need these first because a pedigree is a family tree of **phenotypes**, and the whole task is to work backward from phenotypes across generations to the most likely **mode of inheritance** and the **genotypes** of individuals, using segregation and probability.

---

### Concrete Starting Point: A Family Recipe Mystery

Imagine a family where a distinctive trait (say, a rare hair color) appears in some members. You can talk to everyone and draw the family tree. You notice patterns:

- In one family, the trait appears in every generation, and any affected person has an affected parent.
- In another family, the trait appears in children whose parents both lack it, and it seems to "skip" generations.
- In a third, almost only the sons are affected, and the trait passes through unaffected mothers.

Each pattern is a clue about how the underlying allele is inherited. Pedigree analysis is the discipline of reading these clues systematically.

In this analogy:

- The **family tree** corresponds to the **pedigree**.
- The **patterns** correspond to **modes of inheritance** (autosomal dominant, autosomal recessive, X-linked, and so on).
- The **detective work of eliminating impossible explanations** corresponds to the **decision procedure** presented below.

The analogy has a limit. A detective can often find a single culprit, but a small pedigree frequently remains consistent with more than one mode of inheritance, so the correct conclusion is often "most likely" or "cannot be excluded," not "proven."

---

### Why Pedigrees Are Needed

Controlled test crosses are not possible in humans for ethical and practical reasons. Humans also have small families, long generation times, and incomplete records. Pedigrees allow geneticists and clinicians to:

| Purpose | Description |
| --- | --- |
| **Infer mode of inheritance** | Decide whether a trait is autosomal or X-linked, dominant or recessive, or mitochondrial. |
| **Assign genotypes** | Determine which individuals are definitely or probably carriers. |
| **Calculate risk** | Estimate the probability that a future child will be affected. |
| **Support counseling** | Provide the basis for genetic counseling and reproductive decisions. |
| **Map genes** | Provide the family data used in linkage analysis. |
| **Study consanguinity** | Reveal the contribution of shared ancestry to rare recessive disease. |

---

### Standard Pedigree Symbols and Conventions

Pedigrees follow a standardized notation (the recommendations of the National Society of Genetic Counselors and related bodies are widely used). Conventions vary slightly between sources, so always read the legend.

| Symbol or feature | Meaning |
| --- | --- |
| Square | Male |
| Circle | Female |
| Diamond | Sex unknown or unspecified |
| Filled (solid) symbol | Individual affected by the trait |
| Open (unfilled) symbol | Unaffected individual |
| Half-filled or dot in center | Known carrier (often used for autosomal recessive or X-linked recessive traits) |
| Diagonal line through symbol | Deceased |
| Arrow pointing to a symbol | **Proband** or **propositus** (the individual through whom the family came to attention) |
| Horizontal line between a square and a circle | Mating (partnership) |
| Double horizontal line | Consanguineous mating (between relatives) |
| Vertical line down from a mating line | Descent to offspring |
| Horizontal bar (sibship line) above siblings | Siblings from the same parents, drawn left to right in birth order |
| Roman numerals (I, II, III) | Generations, with the oldest at the top |
| Arabic numerals (1, 2, 3) | Individuals within a generation, numbered left to right |
| Two lines diverging from one point | Twins; a connecting bar between them indicates identical (monozygotic) twins |
| Small triangle | Pregnancy or miscarriage |

**Naming individuals.** An individual is named by generation and position, so **III-4** is the fourth person from the left in the third generation.

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" role="img" aria-label="Example pedigree for an autosomal recessive trait with unaffected carrier parents and an affected child">
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Example Pedigree: Autosomal Recessive Trait (svg_diagram)</text>

<text x="40" y="95" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">I</text>

<text x="40" y="215" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">II</text>

<text x="40" y="335" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">III</text>

<rect x="290" y="75" width="36" height="36" fill="#ffffff" stroke="#222222" stroke-width="2" />
<circle cx="430" cy="93" r="18" fill="#ffffff" stroke="#222222" stroke-width="2" />
<line x1="326" y1="93" x2="412" y2="93" stroke="#222222" stroke-width="2" />
<text x="308" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">I-1</text>
<text x="430" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">I-2</text>
<line x1="369" y1="93" x2="369" y2="150" stroke="#222222" stroke-width="2" />
<line x1="190" y1="150" x2="560" y2="150" stroke="#222222" stroke-width="2" />
<line x1="190" y1="150" x2="190" y2="195" stroke="#222222" stroke-width="2" />
<line x1="370" y1="150" x2="370" y2="195" stroke="#222222" stroke-width="2" />
<line x1="560" y1="150" x2="560" y2="195" stroke="#222222" stroke-width="2" />
<circle cx="190" cy="213" r="18" fill="#ffffff" stroke="#222222" stroke-width="2" />
<rect x="352" y="195" width="36" height="36" fill="#ffffff" stroke="#222222" stroke-width="2" />
<circle cx="560" cy="213" r="18" fill="#ffffff" stroke="#222222" stroke-width="2" />
<text x="190" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">II-1</text>
<text x="370" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">II-2</text>
<text x="560" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">II-3</text>
<rect x="470" y="195" width="36" height="36" fill="#ffffff" stroke="#222222" stroke-width="2" />
<line x1="506" y1="213" x2="542" y2="213" stroke="#222222" stroke-width="2" />
<text x="488" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">II-4</text>
<line x1="551" y1="213" x2="551" y2="270" stroke="#222222" stroke-width="2" />
<line x1="470" y1="270" x2="640" y2="270" stroke="#222222" stroke-width="2" />
<line x1="470" y1="270" x2="470" y2="315" stroke="#222222" stroke-width="2" />
<line x1="640" y1="270" x2="640" y2="315" stroke="#222222" stroke-width="2" />
<circle cx="470" cy="333" r="18" fill="#444444" stroke="#222222" stroke-width="2" />
<rect x="622" y="315" width="36" height="36" fill="#ffffff" stroke="#222222" stroke-width="2" />
<text x="470" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">III-1 (affected)</text>
<text x="640" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">III-2</text>

<text x="380" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Two unaffected parents (II-3 and II-4) have an affected daughter (III-1).</text>

<text x="380" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">This points to a recessive trait; the affected daughter points to an autosomal gene.</text>

<text x="380" y="452" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Squares = males, circles = females, filled = affected, open = unaffected. Schematic example.</text>

</svg>

**Key Points**

- The unaffected parents II-3 and II-4 must both be carriers ($Aa$), because their daughter is $aa$.
- An affected **daughter** of unaffected parents excludes X-linked recessive inheritance, since an affected daughter would require an affected father.
- Individual I-1 or I-2 (or both) must carry the allele, since II-3 inherited it from a grandparent.

---

### The Decision Procedure for Mode of Inheritance

The main modes of inheritance considered in pedigree analysis are listed below.

| Mode | Short name |
| --- | --- |
| Autosomal dominant | AD |
| Autosomal recessive | AR |
| X-linked dominant | XD |
| X-linked recessive | XR |
| Y-linked | Y |
| Mitochondrial (maternal) | Mt |

#### Master Table of Pedigree Patterns

| Feature | AD | AR | XR | XD | Y-linked | Mitochondrial |
| --- | --- | --- | --- | --- | --- | --- |
| Appears in every generation? | Usually yes (vertical) | Often skips generations (horizontal) | Often skips generations | Usually yes | Yes, father to son | Yes, through mothers |
| Affected child with both parents unaffected? | Rare (new mutation or incomplete penetrance) | Common | Possible (carrier mother) | Rare | No | Rare |
| Affected child must have an affected parent? | Yes (usually) | No | No | Yes (usually) | Yes (father) | Yes (mother) |
| Males vs. females affected | About equal | About equal | Many more males | More females (often) | Males only | Both sexes |
| Affected father passes to sons? | Yes (50% on average) | Only if mother carries | **Never** (sons get his Y) | **Never** (sons get his Y) | **Always** | No |
| Affected father passes to daughters? | Yes (50% on average) | Only if mother carries | All daughters are at least carriers | **All** daughters affected | No | No |
| Affected mother passes to children? | 50% of children | Only if father carries | 50% of sons affected; daughters carriers | 50% of all children | No | **All** children |
| Consanguinity | No special role | Increases chance of rare traits | Not a factor | Not a factor | Not a factor | Not a factor |

The symbol "50% on average" describes the expected proportion for an affected heterozygote crossed with an unaffected homozygote; actual small families vary.

#### Flowchart for Deciding the Mode

```mermaid
flowchart TD
    A["Start: examine the pedigree"] --> B{"Do all children of an affected mother<br/>show the trait, and no children of<br/>affected fathers?"}
    B -->|"Yes"| M["Suspect mitochondrial inheritance"]
    B -->|"No"| C{"Are only males affected,<br/>always father to son?"}
    C -->|"Yes"| Y["Suspect Y-linked inheritance"]
    C -->|"No"| D{"Do two unaffected parents<br/>have an affected child?"}
    D -->|"Yes: trait is recessive"| E{"Is there an affected daughter<br/>of an unaffected father,<br/>or an affected father with an<br/>unaffected daughter?"}
    E -->|"Yes"| AR["Autosomal recessive"]
    E -->|"No, and mostly males affected"| XR["X-linked recessive likely<br/>(AR not excluded)"]
    D -->|"No: trait may be dominant"| F{"Does every affected person<br/>have an affected parent?"}
    F -->|"Yes, appears every generation"| G{"Does an affected father<br/>have unaffected daughters,<br/>or an affected mother<br/>an unaffected son?"}
    G -->|"Yes, or equal sexes"| AD["Autosomal dominant"]
    G -->|"No: all daughters of affected<br/>fathers are affected,<br/>no sons of affected fathers"| XD["X-linked dominant likely"]
    F -->|"No"| H["Reconsider: incomplete penetrance,<br/>new mutation, or recessive"]
```

#### Step-by-Step Reasoning Strategy

1. **Check for maternal-only transmission.** If every child of affected mothers is affected and no child of an affected father is affected, consider mitochondrial inheritance.
2. **Decide dominant vs. recessive.**
   - Two **unaffected** parents with an **affected** child establishes the trait as **recessive**.
   - Two **affected** parents with an **unaffected** child establishes the trait as **dominant**.
3. **Decide autosomal vs. X-linked.** Look for decisive observations:
   - Recessive trait: an **affected daughter** whose **father is unaffected** rules out XR. An **affected father** with an **unaffected daughter** (not a carrier-obligate situation) also argues against XR when the daughter must be affected under XR.
   - Dominant trait: an **affected father** with an **unaffected daughter** rules out XD. An **affected mother** with an **unaffected son** is consistent with AD but can also occur in XD if the mother is heterozygous.
4. **Test each remaining hypothesis against every individual.** One contradiction eliminates a hypothesis.
5. **Report the conclusion with the right strength.** Use "consistent with," "most likely," or "cannot be excluded" as appropriate.

---

### Autosomal Recessive Inheritance

#### Pedigree Features

| Feature | Description |
| --- | --- |
| Affected individuals | Often appear in one sibship but not in parents or earlier generations ("skipping") |
| Parents of affected child | Usually both unaffected carriers ($Aa \times Aa$) |
| Sex ratio | Males and females affected about equally |
| Consanguinity | More common in pedigrees of rare recessive traits |
| Risk for children of two carriers | $\frac{1}{4}$ affected, $\frac{1}{2}$ carrier, $\frac{1}{4}$ unaffected non-carrier |
| Affected × unaffected non-carrier | All children are carriers and unaffected |
| Affected × carrier | $\frac{1}{2}$ affected, $\frac{1}{2}$ carrier |

#### Why Consanguinity Matters

A rare recessive allele is carried by few people in the general population, so two unrelated parents are unlikely to both be carriers. Relatives share ancestors, and so may both inherit the same rare allele from a common ancestor. The **coefficient of relationship** $r$ is the expected fraction of alleles shared by common descent.

| Relationship | $r$ | Coefficient of inbreeding of offspring ($F$) |
| --- | --- | --- |
| Siblings | $\frac{1}{2}$ | $\frac{1}{4}$ |
| Uncle-niece or aunt-nephew | $\frac{1}{4}$ | $\frac{1}{8}$ |
| First cousins | $\frac{1}{8}$ | $\frac{1}{16}$ |
| Second cousins | $\frac{1}{32}$ | $\frac{1}{64}$ |

**Worked example (first-cousin carrier risk).** If one first cousin is a known carrier, the probability that the other first cousin also carries the same allele inherited from a common ancestor is $\frac{1}{8}$ (the coefficient of relationship). The chance that a child of two first cousins is affected, given that one cousin is a known carrier, is then roughly:

$$\frac{1}{8} \times \frac{1}{4} = \frac{1}{32}$$

This ignores the small chance that the other cousin carries the allele from an independent source (the population carrier frequency), so it is a lower-bound approximation.

#### Human Examples

| Condition | Gene or basis | Notes |
| --- | --- | --- |
| Cystic fibrosis | *CFTR* | Carrier frequency roughly 1 in 25 to 1 in 30 in people of European ancestry |
| Phenylketonuria | *PAH* | Manageable by diet |
| Tay-Sachs disease | *HEXA* | Enzyme deficiency |
| Sickle-cell disease | *HBB* | Heterozygotes have malaria resistance |
| Oculocutaneous albinism | Several genes | Reduced or absent melanin |

---

### Autosomal Dominant Inheritance

#### Pedigree Features

| Feature | Description |
| --- | --- |
| Affected individuals | Appear in every generation ("vertical" pattern) |
| Parents of affected child | At least one is affected (exceptions: new mutation, incomplete penetrance, non-paternity) |
| Sex ratio | Males and females affected about equally |
| Male-to-male transmission | Occurs (rules out X-linked inheritance) |
| Unaffected individuals | Do not transmit the trait (if fully penetrant) |
| Risk for affected heterozygote × unaffected | $\frac{1}{2}$ for each child |

#### Complications in Dominant Pedigrees

| Complication | Effect on the pedigree |
| --- | --- |
| **Incomplete penetrance** | Some carriers show no trait, so the trait can appear to skip a generation |
| **Variable expressivity** | Severity differs among affected relatives (for example, extra digit versus a small skin tag) |
| **New (de novo) mutation** | An affected child of unaffected parents, common for achondroplasia |
| **Late onset** | An at-risk person may be labeled unaffected only because they are young (Huntington's disease) |
| **Homozygous dominant** | Often more severe than the heterozygote; usually rare |

**Penetrance** is calculated as:

$$\text{Penetrance} = \frac{\text{individuals with the genotype who show the phenotype}}{\text{all individuals with the genotype}} \times 100\%$$

#### Human Examples

| Condition | Gene or basis | Notes |
| --- | --- | --- |
| Huntington's disease | *HTT* (CAG repeat expansion) | Typically adult onset |
| Achondroplasia | *FGFR3* | Most cases arise from new mutations |
| Marfan syndrome | *FBN1* | Variable expressivity |
| Neurofibromatosis type 1 | *NF1* | High new-mutation rate |
| Familial hypercholesterolemia | *LDLR* | Homozygotes more severely affected |

---

### X-Linked Recessive Inheritance

#### Why Males Are More Often Affected

Males are **hemizygous** for X-linked genes: a single recessive allele on the X is expressed, because there is no second X to mask it. Females need two copies to be affected.

#### Pedigree Features

| Feature | Description |
| --- | --- |
| Sex ratio | Many more affected males than females |
| Transmission | Through unaffected carrier females to sons (the "knight's move" pattern: from an affected male, through his carrier daughter, to her son) |
| Male-to-male transmission | **Never** (fathers give sons their Y) |
| Affected father | All his daughters are obligate carriers; none of his sons are affected unless the mother also carries the allele |
| Carrier mother × unaffected father | $\frac{1}{2}$ of sons affected, $\frac{1}{2}$ of daughters carriers |
| Affected females | Occur if the father is affected and the mother is a carrier or affected |

#### Worked Cross (Red-Green Color Blindness)

A carrier mother ($X^CX^c$) and a normal father ($X^CY$):

|  | $X^C$ | $Y$ |
| --- | --- | --- |
| **$X^C$** | $X^CX^C$ (normal female) | $X^CY$ (normal male) |
| **$X^c$** | $X^CX^c$ (carrier female) | $X^cY$ (affected male) |

Probability a **son** is affected: $\frac{1}{2}$. Probability a **daughter** is affected: 0. Probability that a **randomly chosen child** is affected: $\frac{1}{4}$.

#### Human Examples

| Condition | Gene or basis |
| --- | --- |
| Red-green color blindness | *OPN1LW* / *OPN1MW* |
| Hemophilia A | *F8* |
| Hemophilia B | *F9* |
| Duchenne muscular dystrophy | *DMD* |

#### Complication: X-Inactivation

In females, one X chromosome in each cell is largely silenced early in development (X-inactivation, or lyonization), and the choice is random in each cell lineage. A heterozygous female is therefore a **mosaic** and may show a mild or variable phenotype, so a carrier is not always completely unaffected. This explains why "carrier" females of some X-linked conditions show partial symptoms.

---

### X-Linked Dominant Inheritance

| Feature | Description |
| --- | --- |
| Affected father | **All** daughters affected, **no** sons affected |
| Affected mother (heterozygous) | $\frac{1}{2}$ of sons and $\frac{1}{2}$ of daughters affected |
| Sex ratio | More affected females than males in many pedigrees (because females have two X chromosomes that can inherit the allele) |
| Male-to-male transmission | **Never** |
| Severity | Often milder in heterozygous females than in hemizygous males; some conditions are lethal in males, which skews the sex ratio further |

#### Human Examples

| Condition | Notes |
| --- | --- |
| X-linked hypophosphatemia | Dominant; both sexes affected, females often milder |
| Rett syndrome | Predominantly affects females; most cases arise from new mutations |
| Incontinentia pigmenti | Typically lethal in males |

---

### Y-Linked Inheritance

| Feature | Description |
| --- | --- |
| Who is affected | Males only |
| Transmission | Father to **all** sons |
| Females | Never affected and never transmit |
| Examples | Genes on the Y such as *SRY* (sex determination) and some genes for spermatogenesis; few Mendelian disease examples exist |

Y-linked pedigrees are rare in practice because the Y carries relatively few genes.

---

### Mitochondrial Inheritance

#### Why It Follows the Mother

The egg contributes the mitochondria (and their DNA) to the zygote. Sperm mitochondria are generally eliminated or diluted in most species, so mitochondrial DNA is inherited essentially maternally.

| Feature | Description |
| --- | --- |
| Transmission | Affected mother to **all** her children |
| Affected father | Does **not** transmit to any children |
| Sex ratio | Both sexes affected equally |
| Variable severity | **Heteroplasmy**: a cell can contain a mixture of normal and mutant mitochondrial DNA, so the proportion of mutant copies varies between relatives and tissues |
| Threshold effect | Symptoms usually appear only when the proportion of mutant copies exceeds a tissue-specific threshold |

#### Human Examples

| Condition | Notes |
| --- | --- |
| Leber hereditary optic neuropathy (LHON) | Vision loss; caused by specific mitochondrial DNA variants |
| MELAS and MERRF | Mitochondrial encephalopathy and myoclonic epilepsy syndromes |

Mitochondrial pedigrees can be confounded by heteroplasmy and by conditions caused by **nuclear** genes that affect mitochondrial function, which follow Mendelian rules. A maternal pattern is therefore suggestive, not conclusive.

---

### Calculating Genotype and Risk Probabilities

#### Rules for Assigning Genotypes

| Situation | Genotype conclusion (autosomal recessive) |
| --- | --- |
| Affected individual | Homozygous recessive ($aa$) |
| Parent of an affected child (unaffected) | Obligate carrier ($Aa$) |
| Child of an affected parent (unaffected) | Obligate carrier ($Aa$), if the other parent is $AA$ |
| Unaffected sibling of an affected individual | $\frac{2}{3}$ chance of being a carrier |
| Unaffected, with no family history | Population carrier risk $2pq$ |

#### Worked Example 1: Unaffected Sibling

Two carriers ($Aa \times Aa$) have an unaffected child. The child is $AA$ ($\frac{1}{4}$) or $Aa$ ($\frac{2}{4}$) before conditioning on the phenotype.

$$P(Aa \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$

#### Worked Example 2: Risk to a Child, One Parent Is a Possible Carrier

A woman's brother has an autosomal recessive disease; she and her parents are unaffected. Her partner has no family history, and the population carrier frequency is $\frac{1}{25}$.

- $P(\text{woman is a carrier}) = \frac{2}{3}$
- $P(\text{partner is a carrier}) = \frac{1}{25}$
- $P(\text{child affected} \mid \text{both carriers}) = \frac{1}{4}$

$$P(\text{affected child}) = \frac{2}{3} \times \frac{1}{25} \times \frac{1}{4} = \frac{1}{150} \approx 0.0067$$

This assumes the partner's carrier risk equals the population carrier frequency.

#### Worked Example 3: X-Linked Recessive Carrier Risk

A woman's maternal uncle has hemophilia A. Her mother is unaffected and the family has no other history. What is the probability that the woman is a carrier?

- The uncle's mother (the woman's maternal grandmother) must be a carrier, since the uncle is $X^hY$ and received his $X$ from her (assuming no new mutation).
- The woman's mother received one of the grandmother's two $X$ chromosomes, so $P(\text{mother is a carrier}) = \frac{1}{2}$.
- The woman received one of her mother's $X$ chromosomes, so given that the mother is a carrier, $P(\text{woman is a carrier}) = \frac{1}{2}$.

$$P(\text{woman is a carrier}) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

#### Bayesian Refinement With Unaffected Sons

Observing unaffected sons lowers the probability that a woman is a carrier of an X-linked recessive allele. Suppose the woman above has $n$ sons, all unaffected. Using Bayes' theorem with prior $P(\text{carrier}) = \frac{1}{4}$:

$$P(\text{carrier} \mid n \text{ unaffected sons}) = \frac{\frac{1}{4}\left(\frac{1}{2}\right)^n}{\frac{1}{4}\left(\frac{1}{2}\right)^n + \frac{3}{4}(1)}$$

| $n$ | Posterior carrier probability |
| --- | --- |
| 0 | $\frac{1}{4} = 0.250$ |
| 1 | $\frac{1/8}{1/8 + 3/4} = \frac{1}{7} \approx 0.143$ |
| 2 | $\frac{1/16}{1/16 + 3/4} = \frac{1}{13} \approx 0.077$ |
| 3 | $\frac{1/32}{1/32 + 3/4} = \frac{1}{25} = 0.040$ |

The calculation assumes complete penetrance, no new mutations, and accurate phenotyping. It uses the full Bayesian framework, in which each unaffected son has probability $\frac{1}{2}$ of occurring if she is a carrier and probability 1 if she is not.

#### Summary of Common Risk Calculations

| Scenario | Risk to a child |
| --- | --- |
| AR: two carriers | $\frac{1}{4}$ affected |
| AR: affected × carrier | $\frac{1}{2}$ affected |
| AR: affected × non-carrier | 0 affected; all carriers |
| AD: heterozygote × unaffected | $\frac{1}{2}$ affected |
| XR: carrier mother × unaffected father | $\frac{1}{2}$ of sons affected; $\frac{1}{4}$ of all children |
| XR: affected father × non-carrier mother | 0 affected; all daughters carriers |
| XD: affected father × unaffected mother | All daughters affected, no sons |
| Mt: affected mother | All children inherit the variant (severity varies with heteroplasmy) |

---

### Worked Pedigree Analysis Examples

#### Example 1: Identify the Mode of Inheritance (Recessive, Autosomal)

**Observation.** Individuals II-3 and II-4 are unaffected, and their daughter III-1 is affected. Their son III-2 is unaffected. No other relatives are affected.

**Reasoning.**

1. Two unaffected parents have an affected child, so the trait is **recessive**.
2. The affected child is a **daughter**, and her father is **unaffected**. Under XR, an affected daughter would need an affected father, so XR is excluded.
3. The trait is therefore **autosomal recessive**.
4. Genotypes: III-1 is $aa$; II-3 and II-4 are $Aa$; III-2 is $AA$ ($\frac{1}{3}$) or $Aa$ ($\frac{2}{3}$).

#### Example 2: Identify the Mode of Inheritance (Dominant, Autosomal)

**Observation.** The trait appears in all three generations. An affected father (II-2) has both affected and unaffected children, including an affected son. Affected and unaffected children occur in both sexes.

**Reasoning.**

1. The trait appears in every generation and every affected person has an affected parent, which suggests **dominant**.
2. An affected **father** has an affected **son**, so male-to-male transmission occurs. This excludes X-linked inheritance.
3. Unaffected children exist, so the affected parent is heterozygous.
4. The trait is **autosomal dominant**.

#### Example 3: Identify the Mode of Inheritance (X-Linked Recessive)

**Observation.** Five affected males appear across three generations. All are related through females. No affected father has an affected son. Two unaffected women have affected sons. One affected man has all daughters unaffected, and one of those daughters has an affected son.

**Reasoning.**

1. Unaffected parents have affected children, so the trait is **recessive**.
2. Mostly males are affected, and there is no male-to-male transmission, consistent with **X-linked recessive**.
3. The pattern "affected man, unaffected daughter, affected grandson" is the classic transmission through an obligate carrier daughter.
4. **Autosomal recessive is not strictly excluded** if the family were large, but the strong male bias and absence of male-to-male transmission make XR much more likely. The answer should state that XR is most likely.

#### Example 4: Distinguishing X-Linked Dominant From Autosomal Dominant

**Observation.** An affected father has four daughters, all affected, and two sons, both unaffected. An affected mother (a different family) has both affected and unaffected sons and daughters.

**Reasoning.**

1. An affected father whose **all** daughters are affected and **no** sons are affected is the signature of **X-linked dominant** inheritance (sons receive his Y, daughters his X).
2. Under AD, each child would have a $\frac{1}{2}$ chance of being affected, so six of six children matching the sex-specific pattern has probability about $\left(\frac{1}{2}\right)^6 \approx 0.016$ if AD were true. This is weak evidence, but combined with the pattern it supports XD.
3. The affected mother's family is consistent with both, so the father's family is the informative one.

---

### Limitations and Pitfalls

| Limitation | Explanation |
| --- | --- |
| **Small pedigrees** | Several modes may fit; chance can mimic a pattern. |
| **Incomplete penetrance** | A dominant trait can appear to skip a generation. |
| **Variable expressivity** | Mild cases may be missed, leading to mislabeling as unaffected. |
| **Age-dependent onset** | Young relatives may be labeled unaffected before onset. |
| **New mutations** | An affected child of unaffected parents does not always indicate recessive inheritance. |
| **Non-paternity or misattributed parentage** | Can create apparent contradictions. |
| **Genetic heterogeneity** | The same phenotype may be caused by different genes in different families; mixed modes may appear in one pedigree. |
| **Phenocopies** | Environmental causes can produce a trait that looks genetic, as in some birth defects. |
| **Sex-limited and sex-influenced traits** | Expression depends on sex even for autosomal genes (for example, male-pattern baldness is influenced by sex hormones). |
| **Genomic imprinting** | Expression depends on parent of origin, and can disrupt typical patterns. |
| **Mosaicism** | An apparently de novo mutation may recur in siblings through parental germline mosaicism. |
| **Recording bias** | Families are often ascertained because they have several affected members, which can inflate the apparent proportion of affected children. |
| **Consanguinity** | A recessive trait in an inbred family can mimic a dominant pattern when the allele recurs. This is called pseudodominance. |

---

### Pedigree Analysis in Practice

#### Genetic Counseling

A genetic counselor builds a pedigree (often three or more generations) by interviewing the family. Standard data include:

| Data element | Purpose |
| --- | --- |
| Ages, sexes, and relationships | Place individuals correctly |
| Disease status and age at onset | Interpret penetrance and expressivity |
| Ethnic or geographic ancestry | Estimate population carrier frequencies |
| Consanguinity | Increase recessive risk estimates |
| Miscarriages, stillbirths, infant deaths | Reveal lethal or severe conditions |
| Medical records or test results | Confirm diagnoses |

#### Connection to Molecular Testing

Pedigree analysis generates hypotheses that molecular genotyping can test. DNA-based carrier testing and diagnostic sequencing can confirm the mode of inheritance and identify the exact variant, which refines risk estimates well beyond what the pedigree alone allows.

#### Connection to Gene Mapping

Large pedigrees with several affected individuals are used in **linkage analysis**: markers that co-segregate with the trait through the family indicate the gene's chromosomal location. The strength of evidence is expressed by the **LOD score**, the base-10 logarithm of the odds in favor of linkage. A LOD score of 3 or greater (odds of at least 1000:1) is the conventional threshold for declaring linkage.

---

### Worked Practice Problems

**Problem 1: Dominant or recessive.** Two unaffected parents have one affected and two unaffected children. Is the trait dominant or recessive?

*Solution:* Recessive. An affected child of unaffected parents requires that both parents carry a hidden recessive allele.

**Problem 2: Ruling out X-linkage.** An affected woman's father is unaffected, and the trait is recessive. Can the gene be X-linked?

*Solution:* No. Under X-linked recessive inheritance, an affected daughter needs an X-linked recessive allele from her father, who would then be affected. The gene must be autosomal.

**Problem 3: Probability of a carrier.** An unaffected woman has a sister with cystic fibrosis. Her parents are unaffected. What is the probability that she is a carrier?

*Solution:* Both parents are carriers. Among unaffected offspring, $P(Aa) = \frac{2}{3}$.

**Problem 4: Two affected parents.** Two parents with an autosomal recessive trait have children. What is the expected phenotype of the children?

*Solution:* Both are $aa$, so all children are $aa$ and affected (assuming a single gene and no genetic heterogeneity). If an unaffected child appears, a second gene or genetic heterogeneity must be considered.

**Problem 5: Affected father, X-linked dominant.** A man with an X-linked dominant trait marries an unaffected woman. What proportion of their sons and daughters will be affected?

*Solution:* Sons receive his Y and none are affected. Daughters receive his X with the dominant allele, so all are affected.

**Problem 6: Hemophilia.** A woman whose father has hemophilia A (X-linked recessive) marries an unaffected man. What are the risks to their sons and daughters?

*Solution:* The woman is an obligate carrier ($X^HX^h$), since she received her father's $X^h$. Sons: $\frac{1}{2}$ affected. Daughters: none affected, $\frac{1}{2}$ carriers. Overall: $\frac{1}{4}$ of all children affected.

**Problem 7: Mitochondrial pattern.** A woman with a mitochondrial disease has four children. Her husband is unaffected. What is expected?

*Solution:* All four children inherit the mitochondrial variant, though severity varies with the proportion of mutant mitochondrial DNA (heteroplasmy). If the father were affected and the mother unaffected, none of the children would inherit it.

**Problem 8: Inbreeding.** Why do rare recessive diseases appear more often in children of first cousins?

*Solution:* First cousins share about $\frac{1}{8}$ of their alleles by common descent. A rare allele inherited from a common ancestor can be passed to both cousins and then to the child in two copies, which raises the chance of homozygosity relative to unrelated parents.

**Problem 9: Dominant with incomplete penetrance.** In a family, 10 individuals carry an autosomal dominant allele (confirmed by DNA testing) and 8 show the trait. What is the penetrance, and how might the pedigree look?

*Solution:*

$$\text{Penetrance} = \frac{8}{10} \times 100\% = 80\%$$

Two carriers are unaffected, so the trait may appear to skip a generation when an unaffected carrier has an affected child.

**Problem 10: Posterior probability.** A woman has a $\frac{1}{4}$ prior chance of being an X-linked recessive carrier. She has two unaffected sons. What is her updated carrier probability?

*Solution:*

$$P = \frac{\frac{1}{4}\left(\frac{1}{2}\right)^2}{\frac{1}{4}\left(\frac{1}{2}\right)^2 + \frac{3}{4}(1)} = \frac{1/16}{1/16 + 3/4} = \frac{1/16}{13/16} = \frac{1}{13} \approx 0.077$$

**Problem 11: Distinguishing hypotheses.** A pedigree shows a rare trait in three affected males connected through unaffected females, with no male-to-male transmission. A first-cousin marriage appears in one branch. Which modes should be considered, and which is most likely?

*Solution:* Consider X-linked recessive and autosomal recessive (the consanguineous marriage raises the plausibility of AR). The strong male bias and absence of male-to-male transmission make XR the most likely, but AR cannot be excluded without further data, such as an affected female or molecular testing.

**Problem 12: Count the risk.** Both members of a couple are carriers of an autosomal recessive allele. What is the probability that their first two children are both unaffected, and that at least one is affected?

*Solution:*

$$P(\text{both unaffected}) = \left(\frac{3}{4}\right)^2 = \frac{9}{16}$$



$$P(\text{at least one affected}) = 1 - \frac{9}{16} = \frac{7}{16}$$



---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A trait that skips generations must be recessive." | Dominant traits with incomplete penetrance, variable expressivity, or late onset can also skip. |
| "A trait that appears in every generation must be dominant." | Recessive traits can appear in every generation in highly inbred families or when a common allele is involved (pseudodominance). |
| "X-linked recessive traits never affect females." | Females can be affected if the father is affected and the mother is a carrier or affected, or through skewed X-inactivation. |
| "Carrier females of X-linked conditions are always symptom-free." | X-inactivation can produce mild or variable symptoms in carriers. |
| "A filled symbol means the person has the allele." | It means the person shows the trait. A carrier of a recessive allele is usually not filled unless the legend says otherwise. |
| "If both parents are unaffected, the trait cannot be dominant." | A dominant trait could arise from a new mutation, incomplete penetrance, or late onset in a parent. |
| "All pedigrees give a unique answer." | Small pedigrees are often consistent with several modes, and the correct conclusion is stated as a degree of confidence. |
| "A 1/4 risk means one of every four children will be affected." | It is the probability for each child, and each child is an independent event. |
| "Mitochondrial disease can be inherited from fathers." | Paternal transmission of mitochondrial DNA is exceptionally rare in humans, so for practical purposes inheritance is maternal. |
| "Sons can inherit an X-linked trait from their fathers." | Sons receive the father's Y, so X-linked traits are never passed from father to son. |
| "Pedigree analysis proves the genotype." | It assigns genotypes with probabilities; certainty usually requires molecular testing. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. What does it establish when two unaffected parents have an affected child?
2. Which observation rules out X-linked recessive inheritance for a recessive trait?
3. Why do X-linked recessive traits appear more often in males?
4. What is the probability that an unaffected sibling of a person with an autosomal recessive condition is a carrier?
5. How do incomplete penetrance and variable expressivity complicate the analysis of dominant pedigrees?

**Answers:**

1. The trait is recessive, and both parents are heterozygous carriers.
2. An affected female whose father is unaffected, or an affected male's father being affected would not be required; the decisive observation is an affected daughter of an unaffected father (or an affected father with an unaffected daughter).
3. Males are hemizygous for X-linked genes, so a single recessive allele is expressed, while females need two copies.
4. $\frac{2}{3}$, because the $aa$ outcome is excluded from the three remaining possibilities ($AA$, $Aa$, $Aa$).
5. Incomplete penetrance makes carriers look unaffected (so the trait appears to skip generations), and variable expressivity causes mild cases to be missed or mislabeled.

---

### Conclusion

A pedigree is a standardized family tree of phenotypes that lets geneticists infer the mode of inheritance and calculate risk without controlled crosses. The reasoning rests on a few decisive observations: two unaffected parents with an affected child establish a recessive trait, an affected daughter of an unaffected father excludes X-linked recessive inheritance, male-to-male transmission excludes X-linkage, an affected father with all daughters affected and no sons affected indicates X-linked dominance, and exclusive maternal transmission suggests mitochondrial inheritance. Genotype and risk calculations apply segregation, the product and sum rules, conditional probability, and Bayesian updating. Because human pedigrees are small and complicated by penetrance, expressivity, new mutations, age of onset, genetic heterogeneity, and consanguinity, conclusions are normally stated as degrees of confidence and are refined by molecular testing.

---

**Next Steps**

- Autosomal and X-linked inheritance patterns in depth
- Probability, conditional probability, and Bayesian risk calculation
- Hardy-Weinberg equilibrium and carrier frequencies
- Penetrance, expressivity, and genomic imprinting
- Linkage analysis and LOD scores
- Mitochondrial genetics and heteroplasmy
- Genetic counseling and molecular carrier testing
- Consanguinity and the coefficient of inbreeding