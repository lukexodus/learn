## Sexual Conflict


### Definition and Scope

**Sexual conflict** is a conflict between the evolutionary interests of individuals of the two sexes. It arises when the trait values, mating rates, or reproductive investment levels that maximize the fitness of one sex differ from those that maximize the fitness of the other. The concept was articulated by Parker (1979), who recognized that selection on males and females can be *sexually antagonistic* even though the two sexes must cooperate to reproduce.

A trait or allele is under **sexually antagonistic selection** when it increases fitness in one sex and decreases fitness in the other. Sexual conflict is not an alternative to sexual selection. It is a consequence of sexual selection (and of other sex-specific selection) acting on traits whose fitness effects differ in sign between the sexes.

**Key Points**

- Sexual conflict requires *antagonistic* fitness effects, not merely different optima that are mutually compatible.
- It is classified as **intralocus** (one shared gene or trait, opposing sex-specific optima) or **interlocus** (different genes in each sex whose products interact antagonistically).
- It can drive rapid coevolution, harm to females, evolution of sexual dimorphism, genomic signatures of sex-biased selection, and possibly speciation.
- Outcomes depend on genetic architecture, costs of traits, and ecology, so behavior varies by system.

### Evolutionary Foundations

#### Anisogamy and the Asymmetry of Reproductive Investment

Gamete dimorphism (anisogamy: small, numerous sperm and large, few eggs) creates a general asymmetry. Male reproductive success is often limited by access to mates, while female reproductive success is often limited by resources for offspring production. Bateman (1948), working with *Drosophila melanogaster*, observed that male reproductive success increased more steeply with the number of mates than female reproductive success did. Trivers (1972) generalized the argument through the concept of parental investment.

The **Bateman gradient** quantifies this as the slope of the regression of relative reproductive success on mating success:

$$\beta_{ss} = \frac{\mathrm{Cov}(\omega, m)}{\mathrm{Var}(m)}$$

where $\omega$ is an individual's relative reproductive success and $m$ is its number of mates. A steeper gradient in males than in females predicts that males favor a higher mating rate than females do. That difference is the raw material for interlocus conflict.

#### Optimal Mating Rate: A Worked Illustration

Consider a stylized female fitness function in which mating has saturating benefits (fertilization assurance) and linearly increasing costs (harm, time, risk):

$$W_f(m) = 1 - e^{-m} - \kappa m$$

The female optimum satisfies $dW_f/dm = 0$, giving $e^{-m} = \kappa$, so

$$m_f^* = -\ln \kappa \quad (\kappa < 1)$$

**Example**

With $\kappa = 0.1$, the female optimum is $m_f^* = -\ln 0.1 \approx 2.30$ matings, giving $W_f \approx 1 - 0.1 - 0.230 = 0.670$. If male persistence forces the female to mate $m = 5$ times, then $W_f \approx 1 - 0.0067 - 0.5 = 0.493$, a fitness reduction of about 26%. If male fitness keeps increasing over this range of mating rates, there is a **zone of conflict** between $m_f^*$ and the male optimum. This is a stylized model and not an empirical estimate.

### Classification of Sexual Conflict

| Feature | Intralocus Sexual Conflict | Interlocus Sexual Conflict |
| --- | --- | --- |
| Genetic basis | One locus (or trait) expressed in both sexes | Different loci in males and females |
| Source of antagonism | Opposing sex-specific optima for a shared trait | Male trait harms or manipulates females; female trait resists |
| Typical dynamics | Constrained dimorphism, balanced polymorphism, genetic load | Antagonistic coevolution, arms races, possible cycles |
| Key quantity | Intersexual genetic correlation $r_{MF}$ | Costs of mating, resistance and persistence traits |
| Resolution | Sex-specific expression, sex linkage, duplication | Counter-adaptation, tolerance, costs that halt escalation |
| Example | Body size, immune function, metabolic traits | Seminal fluid proteins, genital coevolution |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="100%" role="img" aria-labelledby="sc_title">
<title id="sc_title">Intralocus vs Interlocus Sexual Conflict (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Intralocus vs Interlocus Sexual Conflict (svg_diagram)</text>
<rect x="30" y="50" width="350" height="300" rx="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="205" y="80" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Intralocus conflict</text>
<rect x="115" y="100" width="180" height="55" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="205" y="124" text-anchor="middle" font-size="13" fill="currentColor">One shared locus</text>
<text x="205" y="143" text-anchor="middle" font-size="12" fill="currentColor">alleles A1 / A2</text>
<line x1="165" y1="155" x2="115" y2="220" stroke="currentColor" stroke-width="1.5" marker-end="url(#sc_arrow)" />
<line x1="245" y1="155" x2="295" y2="220" stroke="currentColor" stroke-width="1.5" marker-end="url(#sc_arrow)" />
<rect x="50" y="225" width="130" height="65" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="115" y="250" text-anchor="middle" font-size="13" fill="currentColor">Male fitness</text>
<text x="115" y="272" text-anchor="middle" font-size="12" fill="currentColor">A1 increases it (+)</text>
<rect x="230" y="225" width="130" height="65" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="295" y="250" text-anchor="middle" font-size="13" fill="currentColor">Female fitness</text>
<text x="295" y="272" text-anchor="middle" font-size="12" fill="currentColor">A1 decreases it (-)</text>
<text x="205" y="330" text-anchor="middle" font-size="13" font-style="italic" fill="currentColor">Same gene, opposing sex-specific optima</text>
<rect x="420" y="50" width="350" height="300" rx="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="595" y="80" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Interlocus conflict</text>
<rect x="435" y="100" width="140" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="505" y="125" text-anchor="middle" font-size="13" fill="currentColor">Male locus</text>
<text x="505" y="145" text-anchor="middle" font-size="12" fill="currentColor">persistence / harm</text>
<rect x="615" y="100" width="140" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="685" y="125" text-anchor="middle" font-size="13" fill="currentColor">Female locus</text>
<text x="685" y="145" text-anchor="middle" font-size="12" fill="currentColor">resistance / tolerance</text>
<line x1="577" y1="135" x2="613" y2="135" stroke="currentColor" stroke-width="1.5" marker-start="url(#sc_arrow)" marker-end="url(#sc_arrow)" />
<text x="595" y="205" text-anchor="middle" font-size="13" fill="currentColor">Male adaptation harms or manipulates females</text>
<text x="595" y="230" text-anchor="middle" font-size="13" fill="currentColor">Female counter-adaptation lowers male success</text>
<text x="595" y="255" text-anchor="middle" font-size="13" fill="currentColor">Result: antagonistic coevolution</text>
<text x="595" y="330" text-anchor="middle" font-size="13" font-style="italic" fill="currentColor">Different genes, opposing interests</text>
</svg>

### Intralocus Sexual Conflict

#### Mechanism

Males and females share most of their genome but often experience different selection on the same traits (body size, growth rate, immune investment, metabolic rate, behavior). When the trait is genetically correlated between the sexes, selection in one sex drags the other sex away from its optimum. The result is a **gender load** (also called sexual antagonism load): a reduction in mean fitness of each sex relative to what it would achieve if the trait could evolve independently.

#### Quantitative Genetic Framework

The **intersexual genetic correlation** for a trait is:

$$r_{MF} = \frac{\mathrm{Cov}_A(z_m, z_f)}{\sqrt{V_{A,m}\, V_{A,f}}}$$

where $z_m$ and $z_f$ are the trait values in males and females, $V_{A,m}$ and $V_{A,f}$ are additive genetic variances, and $\mathrm{Cov}_A$ is the cross-sex additive genetic covariance. For a single trait, the Lande (1980) model of sex-specific selection gives the per-generation change in each sex's mean:

$$\Delta \bar{z}_m = \tfrac{1}{2}\left(G_m \beta_m + B\, \beta_f\right)$$



$$\Delta \bar{z}_f = \tfrac{1}{2}\left(B\, \beta_m + G_f \beta_f\right)$$

Here $G_m$ and $G_f$ are the additive genetic variances, $B$ is the cross-sex genetic covariance, and $\beta_m$ and $\beta_f$ are the sex-specific selection gradients. The model assumes equal sex ratios and discrete generations.

**Example**

Let $G_m = G_f = 0.5$, $B = 0.4$ (so $r_{MF} = 0.8$), $\beta_m = +0.3$, and $\beta_f = -0.3$ (antagonistic selection).

- With the cross-sex covariance: $\Delta \bar{z}_m = \tfrac{1}{2}(0.5 \times 0.3 + 0.4 \times (-0.3)) = \tfrac{1}{2}(0.15 - 0.12) = 0.015$
- Females: $\Delta \bar{z}_f = \tfrac{1}{2}(0.4 \times 0.3 + 0.5 \times (-0.3)) = -0.015$
- Without the covariance ($B = 0$): $\Delta \bar{z}_m = 0.075$ and $\Delta \bar{z}_f = -0.075$

**Output**

A strong positive intersexual correlation reduces the response of each sex to its own selection to one-fifth of the unconstrained value (0.015 versus 0.075 per generation), which is the signature of an evolutionary constraint caused by shared genetics.

#### Net Selection and Sex Linkage

For an autosomal allele, the allele spends equal time in each sex across generations, so net selection weights male and female selection equally:

$$\bar{s} = \tfrac{1}{2}\, s_m + \tfrac{1}{2}\, s_f$$

For X-linked loci in an XY system, an allele spends about two-thirds of its time in females, so net selection is weighted $\tfrac{1}{3}s_m + \tfrac{2}{3}s_f$. Rice (1984) used this asymmetry to argue that the X chromosome should accumulate sexually antagonistic variation, with partially recessive male-beneficial alleles favored on the X. The mirror argument applies to the Z chromosome in ZW systems.

#### Population Genetic Model: Autosomal Antagonistic Polymorphism

Consider an autosomal locus with allele $A_1$ (male-beneficial) and $A_2$ (female-beneficial) under random mating, with these genotype fitnesses:

| Genotype | Male fitness | Female fitness |
| --- | --- | --- |
| $A_1A_1$ | $1$ | $1 - s_f$ |
| $A_1A_2$ | $1 - h_m s_m$ | $1 - h_f s_f$ |
| $A_2A_2$ | $1 - s_m$ | $1$ |

Here $s_m$ and $s_f$ are the selection coefficients against the sex-harmful allele in each sex, and $h_m$ and $h_f$ are the dominance coefficients of the sex-harmful allele. Under weak selection, each allele invades when rare (a **protected polymorphism**) if:

$$s_m(1 - h_m) > h_f\, s_f \quad \text{and} \quad s_f(1 - h_f) > h_m\, s_m$$

Consequences, under the model's assumptions (random mating, equal sex ratio, weak selection):

- With additive effects ($h_m = h_f = 0.5$), both inequalities hold only if $s_m = s_f$, so polymorphism is a knife-edge case.
- Polymorphism is much more likely when each sex's *favored* allele is dominant (small $h$), because the heterozygote then performs well in both sexes. This is the basis of the argument that sex-specific dominance effects expand the parameter space for maintaining sexually antagonistic variation (Kidwell et al. 1977).

```python
def autosomal_antagonism_protected(s_m, s_f, h_m, h_f):
    """Weak-selection protected-polymorphism check for an autosomal
    sexually antagonistic locus (random mating, equal sex ratio)."""
    a1_invades = s_m * (1 - h_m) > h_f * s_f
    a2_invades = s_f * (1 - h_f) > h_m * s_m
    return a1_invades and a2_invades

print(autosomal_antagonism_protected(0.2, 0.2, 0.25, 0.25))  # True
print(autosomal_antagonism_protected(0.2, 0.1, 0.50, 0.50))  # False
```

**Output**

- First call: $0.2 \times 0.75 = 0.15 > 0.25 \times 0.2 = 0.05$ and the symmetric inequality also holds, so the polymorphism is protected.
- Second call: the male-beneficial allele invades, but $0.1 \times 0.5 = 0.05 < 0.5 \times 0.2 = 0.10$ fails the female-side condition, so $A_1$ is expected to spread toward fixation.

#### Empirical Evidence

- **Drosophila melanogaster**: Chippindale, Gibson and Rice (2001) found a negative genetic correlation for adult fitness between the sexes, so genotypes that were high-fitness as males tended to produce low-fitness daughters. Gibson, Chippindale and Rice (2002) found that the X chromosome contributes disproportionately to this sexually antagonistic variation.
- **Red deer (*Cervus elaphus*)**: Foerster et al. (2007) reported a negative genetic correlation for lifetime reproductive success between sexes in a wild population.
- **Comparative quantitative genetics**: Poissant, Wilson and Coltman (2010) reviewed cross-sex genetic correlations and found that they are generally high for morphological traits and lower for traits that are more sexually dimorphic or under stronger sex-specific selection.
- **Genomics**: Genomic studies of sex-differentiated allele frequencies (reviewed in Mank 2017; Rowe, Chenoweth and Agrawal 2018) suggest sexually antagonistic variation exists, but scans for individual loci are prone to artifacts such as mapping errors on sex chromosomes and limited statistical power. Findings for particular loci generally need independent validation.

#### Resolution of Intralocus Conflict

Conflict can be partly resolved when the genome evolves sex-specific expression or sex-specific effects:

- **Sex-biased gene expression**: Modifiers of expression restrict a gene's product to the sex it benefits. Patterns of sex-biased expression are consistent with ongoing resolution (Connallon and Knowles 2005).
- **Sex-specific alternative splicing**: In *Drosophila*, the sex-determination gene *doublesex* produces sex-specific protein isoforms that regulate dimorphic traits.
- **Gene duplication**: Duplicates can subfunctionalize, with each copy specialized for one sex (Connallon and Clark 2011).
- **Sex linkage**: Antagonistic alleles can become associated with sex chromosomes or sex-determining regions.
- **Evolution of sexual dimorphism**: Reduced cross-sex genetic correlations allow the sexes to approach their separate optima. Resolution is typically incomplete, so some load persists.

```mermaid
flowchart TD
    A["Sexually antagonistic selection on a shared trait"] --> B["High intersexual genetic correlation"]
    B --> C["Each sex displaced from its optimum (gender load)"]
    C --> D["Selection favors modifiers of sex-specific effect"]
    D --> E1["Sex-biased expression"]
    D --> E2["Alternative splicing"]
    D --> E3["Gene duplication"]
    D --> E4["Sex linkage"]
    E1 --> F["Reduced cross-sex correlation"]
    E2 --> F
    E3 --> F
    E4 --> F
    F --> G["Sexual dimorphism evolves; load partly resolved"]
```

### Interlocus Sexual Conflict

#### Mechanism

In interlocus sexual conflict, a trait in one sex (encoded by one set of loci) enhances that sex's fitness at a cost to the other sex, and the other sex evolves counter-adaptations (encoded by different loci). Rice and Holland (1997) called this **interlocus contest evolution (ICE)**, and described the resulting intraspecific coevolution as a form of Red Queen dynamics.

Typical arenas of conflict include:

- **Mating rate and mating coercion**: Males benefit from more matings than females do, so males evolve persistence, grasping, and harassment traits. Females evolve resistance and avoidance.
- **Post-copulatory processes**: Seminal fluid components can manipulate female receptivity and oviposition, and may be toxic to females. Females can evolve sperm ejection, storage control, or digestion.
- **Fertilization**: Eggs benefit from avoiding polyspermy, while sperm benefit from rapid fertilization.
- **Parental care**: Each parent benefits if its partner provides more care, which creates a negotiation over investment.
- **Infanticide and pregnancy disruption**: Male-induced infanticide or pregnancy termination can increase male mating opportunities at a cost to the mother.
- **Harassment and sexual cannibalism**: The fitness consequences vary by system, and some cases are better explained as male adaptation than as conflict.

#### Chase-Away Sexual Selection and Antagonistic Coevolution

Holland and Rice (1998) proposed **chase-away selection**, in which a male trait initially exploits a pre-existing female sensory bias to increase mating. If mating is costly to females, selection favors female resistance. Males are then selected for exaggerated signals or stronger coercion, and the cycle continues. Under this scenario, female preference does not provide direct or indirect benefits. Resistance, not choosiness, is the female adaptation.

```mermaid
flowchart TD
    A["Male trait increases mating success"] --> B["Female mating rate rises above female optimum"]
    B --> C["Net cost to female fitness"]
    C --> D["Selection on female resistance or tolerance"]
    D --> E["Male mating success drops"]
    E --> F["Selection favors more extreme male trait"]
    F --> A
    F --> G{"Costs of traits increase steeply?"}
    G -->|Yes| H["Escalation halts at an equilibrium"]
    G -->|No| I["Continued arms race or cyclic dynamics"]
```

#### A Stylized Model of Persistence and Resistance

Let $y$ be a male persistence trait and $x$ a female resistance trait. Let the realized mating probability be a logistic function of their difference:

$$M = \frac{1}{1 + e^{-(y - x)}}$$

Suppose male fitness is proportional to $M$ discounted by a convex cost of persistence:

$$\ln W_m = \ln M - \tfrac{1}{2}\kappa_m y^2$$

Because $\dfrac{d \ln M}{d(y-x)} = 1 - M$, the male selection gradient is:

$$\beta_y = (1 - M) - \kappa_m y$$

Let female fitness depend on mating probability through a function $g(M)$ that peaks at a female optimum $M_{opt}$, with a convex cost of resistance:

$$\ln W_f = \ln g(M) - \tfrac{1}{2}\kappa_f x^2$$

Since $dM/dx = -M(1-M)$, the female selection gradient is:

$$\beta_x = -\frac{g'(M)}{g(M)}\, M(1-M) - \kappa_f x$$

When $M > M_{opt}$, we have $g'(M) < 0$ and the first term of $\beta_x$ is positive, so resistance is selected for. Using a breeder's-equation approximation with genetic variances $G_x$ and $G_y$:

$$\Delta \bar{x} = G_x \beta_x, \qquad \Delta \bar{y} = G_y \beta_y$$

```python
import numpy as np

def logistic(d):
    return 1.0 / (1.0 + np.exp(-d))

def gradients(x, y, kappa_m=0.05, kappa_f=0.05, M_opt=0.4, width=0.25):
    M = logistic(y - x)
    beta_y = (1.0 - M) - kappa_m * y
    # Gaussian g(M): d ln g / dM = -(M - M_opt) / width**2
    beta_x = ((M - M_opt) / width**2) * M * (1.0 - M) - kappa_f * x
    return beta_x, beta_y, M

x, y, G = 0.0, 0.0, 0.1
for gen in range(2000):
    bx, by, M = gradients(x, y)
    x += G * bx
    y += G * by

print(f"x={x:.3f}, y={y:.3f}, M={M:.3f}")
```

**Output**

At the starting point $x = y = 0$: $M = 0.5$, $\beta_y = 0.5$, and $\beta_x = (0.1/0.0625) \times 0.25 = 0.4$. Both traits therefore begin to escalate together. The long-run trajectory depends on parameter values: stylized models of this type can yield stable equilibria where costs balance gains, sustained escalation, or cycles [Inference: the outcome depends on cost structure, genetic variances, and the shape of $g$, and published models explore these regimes in more detail, e.g., Gavrilets 2000].

#### Female Counter-Strategies: Resistance, Tolerance, and Convenience Polyandry

- **Resistance** reduces the probability or degree of male manipulation, and it favors further male escalation.
- **Tolerance** reduces the fitness cost of a given level of harm without reducing male success. Because tolerance does not impose a cost on males, it may not trigger an arms race the way resistance does.
- **Convenience polyandry** (Thornhill and Alcock 1983) refers to females accepting matings to reduce the cost of harassment. This can inflate observed mating rates without implying that females benefit from additional mates.

### Case Studies

#### Seminal Fluid Proteins in *Drosophila melanogaster*

Males transfer accessory gland proteins (Acps) with sperm. Among them, **sex peptide** (Acp70A) reduces female receptivity and increases egg-laying. Fowler and Partridge (1989) and Chapman et al. (1995) showed that mating reduces female lifespan and that this cost is mediated by male accessory gland products. Wigby and Chapman (2005) showed that sex peptide contributes to this mating cost. The female sex peptide receptor (SPR) was identified by Yapici et al. (2008). Experimental evolution studies support the conflict interpretation:

- Rice (1996) held female evolution in check while males evolved, and males became more harmful to females.
- Holland and Rice (1999) enforced monogamy, which reduced the intensity of sexual selection. Males evolved to be less harmful and females evolved higher fecundity.
- Wigby and Chapman (2004) showed that female resistance to male harm evolved in response to manipulation of sexual conflict.

#### Water Striders (*Gerris*)

Arnqvist and Rowe (2002) used a comparative approach across *Gerris* species. Males have grasping structures used to hold females, and females have antigrasping spines and abdominal modifications. The two sets of traits showed correlated evolution across species, a pattern expected under antagonistic coevolution, and the arms race was linked to the cost of mating for females.

#### Waterfowl (Anatidae)

Brennan et al. (2007) found that phallus length covaries across waterfowl species with the complexity of the female vagina (blind pockets and spiral sections that coil in the direction opposite to the phallus). In species with frequent forced extra-pair copulations, this morphology is consistent with female adaptations that limit male fertilization success.

#### Bed Bugs (*Cimex lectularius*)

Males inseminate through traumatic insemination, piercing the female abdominal wall. Females have a **paragenital spermalege** that appears to reduce the cost of wounding and infection (Stutt and Siva-Jothy 2001). This is an example of female tolerance traits.

#### Seed Beetles (*Callosobruchus maculatus*)

Male genitalia bear spines that damage the female reproductive tract (Crudgington and Siva-Jothy 2000). Rönn, Katvala and Arnqvist (2007) reported coevolution between male genital spine morphology and female reproductive-tract thickness, and Hotzy and Arnqvist (2009) showed that sperm competition favors more harmful males.

#### Damselfly Female Colour Polymorphism

In *Ischnura elegans*, some females (andromorphs) resemble males in coloration. A common explanation is that male mimicry reduces harassment, and the morph frequencies are maintained by negative frequency-dependent selection through male mating preferences (Svensson, Abbott and Härdling 2005).

#### Gamete Recognition Proteins

In free-spawning marine invertebrates, eggs risk lethal polyspermy, while sperm benefit from rapid fertilization. Frank (2000) developed a theory of this conflict. Gamete recognition proteins such as **sea urchin bindin** and **abalone lysin** (with its egg receptor VERL) show signatures of positive selection, and polymorphism in bindin is associated with fertilization success (Metz and Palumbi 1996; Palumbi 1999; reviewed in Swanson and Vacquier 2002). Rapid evolution of these proteins is consistent with, though not exclusively explained by, sexual conflict [Inference].

#### Hermaphrodites

- *Caenorhabditis elegans*: Mating shortens hermaphrodite lifespan (Gems and Riddle 1996), and Shi and Murphy (2014) linked male-induced shrinking and death in mothers to male-derived factors.
- **Land snails with love darts** (e.g., *Helix aspersa*): The dart transfers a mucus that alters the recipient's sperm storage and reduces sperm digestion, which favors the dart-shooter's paternity (Koene and Schulenburg 2005; Chase and Blanchard 2006).

#### Mammals: Infanticide and Pregnancy Block

- **Sexually selected infanticide** (Hrdy 1979): A new male killing unweaned infants sired by a rival can shorten the female's interbirth interval, which favors the male and harms the female. Documented in langurs, lions, and other species. Female counter-strategies include promiscuity (paternity confusion) and coalitions.
- **Bruce effect** (Bruce 1959): Exposure of recently mated female mice to the odor of an unfamiliar male can cause pregnancy failure. Whether this is best viewed as female adaptation or male manipulation is debated.

#### Parental Care

Each parent benefits from the partner's care, so each is tempted to reduce its own. Let offspring benefit $B(x_f + x_m)$ depend on total care, with convex costs $C_i(x_i)$:

$$W_i = B(x_f + x_m) - C_i(x_i)$$

The female best response satisfies $B'(x_f + x_m) = C_f'(x_f)$. Differentiating with respect to $x_m$ gives:

$$\frac{dx_f}{dx_m} = \frac{B''}{C_f'' - B''}$$

With $B'' < 0$ and $C_f'' > 0$, this slope is negative with magnitude less than 1. A female reduces her care when her partner increases care, but not enough to fully offset it (**incomplete compensation**). The Nash equilibrium total care is below the level that maximizes the combined parental fitness, which resembles a tragedy of the commons. Houston, Székely and McNamara (2005) reviewed these models, and Harrison et al. (2009) found a meta-analytic pattern of partial compensation in biparental species. Real outcomes depend on paternity certainty, information available to each parent, and ecology.

#### Plants

Sexual conflict has been proposed in pollen-pistil interactions (e.g., pollen tube growth rates, stigma and style traits, and manipulation by pollen). Evidence is more limited than in animals, and many cases are interpreted in terms of pollen competition and mate choice.

### Experimental and Analytical Approaches

| Approach | Design | What it tests |
| --- | --- | --- |
| Experimental evolution | Enforced monogamy vs. polygamy; constrain evolution of one sex | Whether male harm and female resistance evolve in response to altered conflict |
| Mate exposure | Compare female survival and fecundity with and without mating or male presence | Direct cost of mating or harassment |
| Quantitative genetics | Estimate $r_{MF}$; sex-specific fitness of genotypes | Intralocus conflict and gender load |
| Cross-population mating | Mate females with allopatric vs. sympatric males | Local coadaptation of male manipulation and female resistance |
| Comparative phylogenetic | Correlated evolution of male and female traits | Arms-race patterns across species |
| Genetic manipulation | Knock out or silence seminal proteins or receptors | Mechanistic basis of manipulation |
| Genomics | Sex-differentiated allele frequencies; sex-biased expression; evolutionary rates | Signatures of sex-specific selection |

### Distinguishing Sexual Conflict from Other Models

Sexual conflict is one of several explanations for the evolution of mating preferences and male display. Models differ chiefly in the fitness consequences of mating for females.

| Hypothesis | Female fitness effect of mating with the preferred or persistent male | Coevolution pattern |
| --- | --- | --- |
| Direct benefits | Increases (resources, protection, fertilization) | Stable preference for beneficial traits |
| Good genes | Increases offspring viability (indirect) | Preference linked to male condition |
| Fisherian runaway | Neutral or small direct effect; sons inherit attractiveness | Genetic covariance between preference and trait |
| Sensory exploitation | Variable | Male trait matches pre-existing bias |
| Sexual conflict (chase-away) | Decreases | Rapid divergence of male persistence and female resistance |

The key diagnostic is whether females pay a net direct cost for mating or for male exposure. Distinguishing models can be hard because they are not mutually exclusive and can operate simultaneously. Antagonistic coevolution can also generate patterns that look like Fisherian dynamics [Inference].

### Consequences of Sexual Conflict

- **Population fitness**: Harm to females can reduce female fitness and potentially population productivity. Models suggest sexual selection can raise extinction risk in some conditions (Kokko and Brooks 2003), but the net effect depends on whether sexual selection also improves adaptation.
- **Speciation**: Gavrilets (2000) showed theoretically that conflict-driven coevolution can rapidly produce reproductive barriers between populations. Empirical support includes comparative evidence in insects (Arnqvist et al. 2000) and experimental evolution in the dung fly *Sepsis cynipsea* (Martin and Hosken 2003). Support is mixed across taxa, and other mechanisms can produce similar patterns.
- **Rapid molecular evolution**: Reproductive proteins (seminal fluid proteins, gamete recognition proteins) often evolve faster than other classes. Sexual conflict is one candidate explanation among several, including sperm competition and pathogen pressure [Inference].
- **Sexual dimorphism**: Conflict between the sexes shapes the evolution of dimorphism and its genetic architecture.
- **Mating system evolution**: Costs of mating and harassment influence female mating rates, mate choice, and social behavior.

### Common Misconceptions

- **"Sexual conflict means individuals fight."** The term refers to opposing selection pressures, not necessarily overt aggression.
- **"Sexual conflict replaces sexual selection."** Conflict arises from sexual selection acting on antagonistic traits and is a feature within the broader framework.
- **"Any sex difference is conflict."** Sexual dimorphism can evolve without antagonism, for example when sex-specific optima are achievable independently.
- **"Resistance always evolves."** Female tolerance, costs of resistance, and limited genetic variation can prevent resistance from evolving.
- **"Conflict is always resolved."** Resolution is often partial, and unresolved conflict can persist.
- **"Findings from model species apply universally."** Behavior varies by taxon and ecological context, so conclusions require system-specific testing.

**Conclusion**

Sexual conflict arises from the asymmetry of fitness interests between males and females. Intralocus conflict constrains the evolution of shared traits and maintains genetic variation, while interlocus conflict drives antagonistic coevolution between male and female traits. Theory predicts arms races, equilibria, and cycles depending on trait costs and genetic architecture, and experimental and comparative work in insects, birds, mammals, and marine invertebrates supports many of these predictions. Its effects extend to population fitness, speciation, sexual dimorphism, and genome evolution. The relative importance of conflict in any given system must be established by measuring fitness consequences for both sexes.

**Related Topics**

- Bateman's principle and Bateman gradients
- Parental investment and the operational sex ratio
- Sexual selection: Fisherian runaway, good genes, and sensory bias
- Sperm competition and cryptic female choice
- Sex chromosomes, dosage compensation, and sex-biased gene expression
- Evolution of sexual dimorphism and the intersexual genetic correlation
- Genomic imprinting and parent-offspring conflict (kinship theory)
- Sexual conflict and speciation
- Experimental evolution in *Drosophila*
- Mating systems and parental care strategies
- Red Queen dynamics and host-parasite coevolution
- Evolutionary game theory and negotiation models