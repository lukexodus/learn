## Probability Rules and Distributions


### Overview and Learning Path

**Probability** is a numerical measure of how likely an event is, on a scale from 0 (impossible) to 1 (certain). In biology, probability describes inheritance patterns, the chance that a test result is correct, variation among individuals, random events in small populations, and the sampling error present in every experiment. A **probability distribution** describes how probability is spread across the possible values of a measured quantity (for example, the number of offspring with a trait, or the height of individuals).

**Learning progression:**

1. Prerequisites: vocabulary and arithmetic needed to work with probabilities.
2. Concrete start: counting outcomes in a simple biological cross.
3. Basic rules: complement, addition, multiplication, conditional probability, and Bayes' theorem.
4. Random variables, expected value, and variance.
5. Discrete distributions: Bernoulli, binomial, Poisson, geometric, and others.
6. Continuous distributions: uniform, normal, exponential, and others derived from the normal.
7. Sampling distributions, the Central Limit Theorem, and a short simulation.
8. Worked biological applications, common errors, and checkpoints.

---

### Prerequisites

We need these first, because every later section assumes them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **Experiment (random process)** | Any process whose outcome is not certain in advance (e.g., a coin toss, picking an offspring from a cross). | Probability is defined relative to a random process. |
| **Outcome** | A single possible result of the process. | The building block of everything below. |
| **Sample space ($S$)** | The set of all possible outcomes. | Probabilities are assigned over it. |
| **Event** | A set of outcomes (e.g., "offspring shows the recessive trait"). | Probabilities are assigned to events. |
| **Fraction, proportion, and percentage** | Ways of expressing parts of a whole, such as $\frac{1}{4} = 0.25 = 25\%$. | Probabilities are written in these forms. |
| **Factorial** | $n! = n \times (n-1) \times \dots \times 1$, with $0! = 1$. | Used when counting arrangements. |
| **Exponent** | $a^n$ means $a$ multiplied by itself $n$ times. | Used in the multiplication rule and in distributions. |
| **Sum notation** | $\sum_{i=1}^{n} x_i = x_1 + x_2 + \dots + x_n$. | Used in expected value and variance. |
| **Population and sample** | A population is the whole group of interest; a sample is the subset actually measured. | Distributions connect the two. |

---

### Starting Concretely: A Simple Cross

A pea plant is heterozygous for flower color, with genotype $Aa$, where $A$ (purple) is dominant over $a$ (white). Two such plants are crossed. Each parent passes on $A$ or $a$ with equal chance.

|  | $A$ | $a$ |
| --- | --- | --- |
| $A$ | $AA$ | $Aa$ |
| $a$ | $Aa$ | $aa$ |

**Counting:**

- Sample space of genotype combinations: $\{AA, Aa, aA, aa\}$, four equally likely outcomes.
- Event "white flowers" = $\{aa\}$, so $P(\text{white}) = \frac{1}{4}$.
- Event "purple flowers" = $\{AA, Aa, aA\}$, so $P(\text{purple}) = \frac{3}{4}$.

**Observations to extract:**

- Probabilities of all outcomes sum to 1: $\frac{1}{4} + \frac{1}{4} + \frac{1}{4} + \frac{1}{4} = 1$.
- The probability of "purple" is $1 - P(\text{white})$.
- Each parent's allele contribution is independent of the other's, so $P(aa) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$.

**Principle:** These three observations are the complement rule, the multiplication rule for independent events, and the requirement that probabilities sum to 1. The rest of this reference generalizes them.

---

### Foundations of Probability

#### Definitions of Probability

| Interpretation | Idea | Example |
| --- | --- | --- |
| **Classical** | Equally likely outcomes: $P(E) = \frac{\text{number of outcomes in } E}{\text{number of outcomes in } S}$ | Genotype combinations in a monohybrid cross |
| **Frequentist** | The long-run proportion of times an event occurs in repeated trials | Fraction of seeds that germinate in many trials |
| **Subjective (Bayesian)** | A degree of belief, updated by evidence | A clinician's initial estimate of disease likelihood |

#### Axioms (Kolmogorov)

1. $P(E) \geq 0$ for any event $E$.
2. $P(S) = 1$.
3. For mutually exclusive events $E_1, E_2, \dots$: $P(E_1 \cup E_2 \cup \dots) = P(E_1) + P(E_2) + \dots$

All rules below follow from these three statements.

#### Set Notation Used in Probability

| Symbol | Meaning |
| --- | --- |
| $A \cup B$ | $A$ or $B$ (or both) occurs (union) |
| $A \cap B$ | Both $A$ and $B$ occur (intersection) |
| $A^c$ or $\bar{A}$ | $A$ does not occur (complement) |
| $A \mid B$ | $A$ given that $B$ has occurred |

---

### Probability Rules

#### Rule 1: Complement Rule

$$P(A^c) = 1 - P(A)$$

**Use:** When "at least one" is easier to compute as "1 minus none."

**Example:** If each offspring has $P(\text{recessive}) = 0.25$, the chance a single offspring is not recessive is $1 - 0.25 = 0.75$.

#### Rule 2: Addition Rule

For any two events:

$$P(A \cup B) = P(A) + P(B) - P(A \cap B)$$

For **mutually exclusive** events (cannot both occur), $P(A \cap B) = 0$, so:

$$P(A \cup B) = P(A) + P(B)$$

**Worked Example:** In a population, 30% of individuals carry allele $X$, 20% carry allele $Y$, and 5% carry both. The probability an individual carries $X$ or $Y$ (or both) is:

$$P(X \cup Y) = 0.30 + 0.20 - 0.05 = 0.45$$

Subtracting the overlap prevents double counting.

#### Rule 3: Conditional Probability

The probability of $A$ given that $B$ has occurred (with $P(B) > 0$):

$$P(A \mid B) = \frac{P(A \cap B)}{P(B)}$$

**Worked Example:** Of 200 patients, 80 have symptom $S$, 50 have disease $D$, and 40 have both.

- $P(D) = 50/200 = 0.25$.
- $P(D \mid S) = \frac{40/200}{80/200} = \frac{40}{80} = 0.50$.

Knowing the symptom is present raises the probability of disease from 0.25 to 0.50.

#### Rule 4: Multiplication Rule

For any two events:

$$P(A \cap B) = P(A) \cdot P(B \mid A)$$

For **independent** events (knowing one occurred does not change the probability of the other), $P(B \mid A) = P(B)$, so:

$$P(A \cap B) = P(A) \cdot P(B)$$

**Worked Example (genetics):** Two independently assorting genes. A cross $AaBb \times AaBb$ is performed. The probability an offspring is $aabb$ is:

$$P(aa) \cdot P(bb) = \frac{1}{4} \cdot \frac{1}{4} = \frac{1}{16}$$

The product rule applies here because the genes assort independently. Linked genes (located close together on the same chromosome) violate this assumption.

#### Independence versus Mutual Exclusivity

These are often confused.

| Property | Meaning | Consequence |
| --- | --- | --- |
| **Mutually exclusive** | Cannot happen together: $P(A \cap B) = 0$ | Probabilities add |
| **Independent** | One does not affect the other's probability: $P(A \cap B) = P(A)P(B)$ | Probabilities multiply |

If two events each have non-zero probability and are mutually exclusive, they are **not** independent, because knowing one occurred tells you the other did not.

#### Rule 5: Law of Total Probability

If events $B_1, B_2, \dots, B_k$ partition the sample space (mutually exclusive and exhaustive), then:

$$P(A) = \sum_{i=1}^{k} P(A \mid B_i) \, P(B_i)$$

**Worked Example:** A field contains 60% of seeds from lot 1 and 40% from lot 2. Germination rates are 90% for lot 1 and 70% for lot 2.

$$P(\text{germinate}) = 0.90 \times 0.60 + 0.70 \times 0.40 = 0.54 + 0.28 = 0.82$$

#### Rule 6: Bayes' Theorem

$$P(B_i \mid A) = \frac{P(A \mid B_i) \, P(B_i)}{\sum_{j} P(A \mid B_j) \, P(B_j)}$$

For two cases (disease $D$ and no disease $D^c$, test result positive $+$):

$$P(D \mid +) = \frac{P(+ \mid D) \, P(D)}{P(+ \mid D) \, P(D) + P(+ \mid D^c) \, P(D^c)}$$

**Worked Example (diagnostic test):** A disease has prevalence 1%. A test has sensitivity 95% (the probability of a positive result in people with the disease) and specificity 90% (the probability of a negative result in people without the disease). Thus $P(+ \mid D^c) = 0.10$.

$$P(D \mid +) = \frac{0.95 \times 0.01}{0.95 \times 0.01 + 0.10 \times 0.99} = \frac{0.0095}{0.0095 + 0.099} = \frac{0.0095}{0.1085} \approx 0.0876$$

Only about 8.8% of people who test positive have the disease, because the disease is rare and the false positives from the large healthy group outnumber the true positives.

**Natural-frequency version:** Of 10,000 people, 100 have the disease and about 95 of them test positive. Of the 9,900 without the disease, about 990 test positive. Among about 1,085 positives, 95 have the disease: $95/1085 \approx 0.0876$.

```mermaid
flowchart TD
    P["10,000 people"] --> D["100 with disease (1%)"]
    P --> H["9,900 without disease (99%)"]
    D --> DP["95 test positive (sensitivity 95%)"]
    D --> DN["5 test negative"]
    H --> HP["990 test positive (false positive rate 10%)"]
    H --> HN["8,910 test negative"]
    DP --> R["Positives: 95 + 990 = 1,085, of which 95 truly have disease (about 8.8%)"]
    HP --> R
```

#### Diagnostic Test Terms

| Term | Definition |
| --- | --- |
| **Sensitivity** | $P(+ \mid D)$, the true positive rate |
| **Specificity** | $P(- \mid D^c)$, the true negative rate |
| **Positive predictive value (PPV)** | $P(D \mid +)$ |
| **Negative predictive value (NPV)** | $P(D^c \mid -)$ |
| **Prevalence** | $P(D)$ in the population |

PPV and NPV depend on prevalence. Sensitivity and specificity are properties of the test itself (though they can vary with the population tested).

#### Counting Rules

Used to compute probabilities when outcomes are equally likely.

| Rule | Formula | Meaning |
| --- | --- | --- |
| **Multiplication principle** | $n_1 \times n_2 \times \dots$ | Number of ways to do a sequence of choices |
| **Permutations** | $P(n,k) = \frac{n!}{(n-k)!}$ | Ordered selections of $k$ from $n$ |
| **Combinations** | $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$ | Unordered selections of $k$ from $n$ |

**Worked Example:** The number of ways to choose which 2 of 5 offspring show a trait:

$$\binom{5}{2} = \frac{5!}{2!\,3!} = \frac{120}{2 \cdot 6} = 10$$

**Key Points**

- Complement: $P(A^c) = 1 - P(A)$.
- Addition: subtract the overlap unless events are mutually exclusive.
- Multiplication: multiply for independent events; otherwise use conditional probability.
- Bayes' theorem reverses a conditional probability and requires prevalence (the prior).

**Checkpoint 1:** A test has sensitivity 99% and specificity 99%. If prevalence is 0.1%, is $P(D \mid +)$ closer to 99% or to 9%?

*Answer:* $\frac{0.99 \times 0.001}{0.99 \times 0.001 + 0.01 \times 0.999} = \frac{0.00099}{0.00099 + 0.00999} \approx 0.0916$, so about 9%. Low prevalence dominates the result.

---

### Random Variables

A **random variable** assigns a numerical value to each outcome of a random process. It is usually written with a capital letter ($X$), and its observed values with lowercase letters ($x$).

| Type | Values | Examples |
| --- | --- | --- |
| **Discrete** | Countable (0, 1, 2, ...) | Number of mutations, number of offspring with a trait, colony count |
| **Continuous** | Any value in an interval | Body mass, enzyme activity, concentration |

#### Describing a Distribution

- **Discrete:** a **probability mass function (PMF)** $P(X = x)$. All values are non-negative and $\sum_x P(X=x) = 1$.
- **Continuous:** a **probability density function (PDF)** $f(x)$. The probability of an interval is the area under the curve:

$$P(a \leq X \leq b) = \int_a^b f(x)\,dx$$

The total area is 1, and for a continuous variable $P(X = x) = 0$ for any single exact value.

- **Cumulative distribution function (CDF):**

$$F(x) = P(X \leq x)$$

This applies to both discrete and continuous variables and increases from 0 to 1.

#### Expected Value (Mean)

The long-run average value of the variable.

$$E(X) = \mu = \sum_x x \, P(X = x) \quad \text{(discrete)}$$



$$E(X) = \mu = \int_{-\infty}^{\infty} x f(x)\,dx \quad \text{(continuous)}$$

#### Variance and Standard Deviation

$$\text{Var}(X) = \sigma^2 = E\left[(X - \mu)^2\right] = E(X^2) - \mu^2$$



$$\sigma = \sqrt{\text{Var}(X)}$$

**Worked Example:** Let $X$ be the number of recessive alleles in an offspring from an $Aa \times Aa$ cross.

| $x$ | $P(X=x)$ |
| --- | --- |
| 0 | 0.25 |
| 1 | 0.50 |
| 2 | 0.25 |

$$E(X) = 0(0.25) + 1(0.50) + 2(0.25) = 1.0$$



$$E(X^2) = 0^2(0.25) + 1^2(0.50) + 2^2(0.25) = 0.5 + 1.0 = 1.5$$



$$\text{Var}(X) = 1.5 - 1.0^2 = 0.5, \quad \sigma = \sqrt{0.5} \approx 0.707$$

#### Properties of Expectation and Variance

For constants $a$ and $b$ and random variables $X$ and $Y$:

$$E(aX + b) = aE(X) + b$$



$$\text{Var}(aX + b) = a^2\,\text{Var}(X)$$



$$E(X + Y) = E(X) + E(Y)$$



$$\text{Var}(X + Y) = \text{Var}(X) + \text{Var}(Y) \quad \text{if } X \text{ and } Y \text{ are independent}$$

The expectation rule for sums holds whether or not the variables are independent. The variance rule for sums requires independence (or zero covariance).

**Key Points**

- A PMF (discrete) or PDF (continuous) describes the whole distribution; the mean and variance summarize its center and spread.
- For continuous variables, probability corresponds to area, not height.

**Checkpoint 2:** If $E(X) = 4$ and $\text{Var}(X) = 9$, what are $E(2X + 1)$ and $\text{Var}(2X + 1)$?

*Answer:* $E = 2(4) + 1 = 9$; $\text{Var} = 2^2 \times 9 = 36$.

---

### Discrete Distributions

#### Bernoulli Distribution

A single trial with two outcomes, "success" (1) with probability $p$ and "failure" (0) with probability $1 - p$.

$$P(X = x) = p^x (1-p)^{1-x}, \quad x \in \{0, 1\}$$



$$E(X) = p, \quad \text{Var}(X) = p(1-p)$$

**Example:** Whether a single seed germinates.

#### Binomial Distribution

The number of successes $X$ in $n$ **independent** trials, each with the same success probability $p$.

$$P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}, \quad k = 0, 1, \dots, n$$



$$E(X) = np, \quad \text{Var}(X) = np(1-p)$$

**Conditions (BINS):** **B**inary outcomes, **I**ndependent trials, fixed **N**umber of trials, same **S**uccess probability.

**Worked Example:** Five offspring come from an $Aa \times Aa$ cross, with $p = 0.25$ for a white-flowered ($aa$) offspring. Let $X$ be the number of white-flowered offspring.

$P(X = 2) = \binom{5}{2}(0.25)^2(0.75)^3 = 10 \times 0.0625 \times 0.421875 \approx 0.2637$

$P(X = 0) = (0.75)^5 \approx 0.2373$

$P(X \geq 1) = 1 - P(X = 0) \approx 0.7627$ (using the complement rule)

$E(X) = 5 \times 0.25 = 1.25$, and $\text{Var}(X) = 5 \times 0.25 \times 0.75 = 0.9375$.

**Full distribution for $n = 5$, $p = 0.25$ (rounded):**

| $k$ | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| $P(X=k)$ | 0.2373 | 0.3955 | 0.2637 | 0.0879 | 0.0146 | 0.0010 |

#### Geometric Distribution

The number of trials $X$ needed to obtain the **first** success, with success probability $p$.

$$P(X = k) = (1-p)^{k-1} p, \quad k = 1, 2, 3, \dots$$



$$E(X) = \frac{1}{p}, \quad \text{Var}(X) = \frac{1-p}{p^2}$$

**Worked Example:** If the chance a single crossing yields a rare mutant is $p = 0.1$, the expected number of crossings until the first mutant is $1/0.1 = 10$. The probability that the first mutant appears on the third crossing is $(0.9)^2(0.1) = 0.081$.

#### Negative Binomial Distribution

The number of trials needed to obtain $r$ successes. It is also used in biology to model **overdispersed counts**, meaning counts whose variance exceeds their mean (common in sequencing read counts and ecological counts).

#### Hypergeometric Distribution

The number of successes in $n$ draws **without replacement** from a finite population of size $N$ containing $K$ successes.

$$P(X = k) = \frac{\binom{K}{k}\binom{N-K}{n-k}}{\binom{N}{n}}$$

**Worked Example:** A tank has 20 fish, 6 of which carry a marker. Five fish are drawn without replacement. The probability exactly 2 carry the marker:

$$\frac{\binom{6}{2}\binom{14}{3}}{\binom{20}{5}} = \frac{15 \times 364}{15504} = \frac{5460}{15504} \approx 0.352$$

This distribution underlies Fisher's exact test and gene-set enrichment calculations.

#### Poisson Distribution

The number of events $X$ occurring in a fixed interval of time or space, when events occur independently at a constant average rate $\lambda$.

$$P(X = k) = \frac{e^{-\lambda}\lambda^k}{k!}, \quad k = 0, 1, 2, \dots$$



$$E(X) = \lambda, \quad \text{Var}(X) = \lambda$$

A distinctive feature is that **the mean equals the variance**.

**Worked Example:** Suppose a bacterial culture produces an average of $\lambda = 2$ mutant colonies per plate (illustrative value). Then:

$P(X = 0) = e^{-2} \approx 0.1353$

$P(X = 2) = \frac{e^{-2} \cdot 2^2}{2!} = 2e^{-2} \approx 0.2707$

$P(X \geq 1) = 1 - 0.1353 = 0.8647$

**Poisson as an approximation:** For large $n$ and small $p$, a binomial distribution is approximated by a Poisson distribution with $\lambda = np$.

**Historical application:** Luria and Delbrück's 1943 fluctuation analysis used the distribution of mutant counts across cultures to show that mutations arise randomly before selection. The counts had much greater variance than a Poisson distribution would predict, which supported pre-existing random mutations.

**Overdispersion:** If real count data show variance well above the mean, the Poisson assumptions (constant rate, independence) are likely violated, and models such as the negative binomial are used instead.

#### Summary of Discrete Distributions

| Distribution | Models | Parameters | Mean | Variance |
| --- | --- | --- | --- | --- |
| Bernoulli | One yes/no trial | $p$ | $p$ | $p(1-p)$ |
| Binomial | Successes in $n$ independent trials | $n, p$ | $np$ | $np(1-p)$ |
| Geometric | Trials until first success | $p$ | $1/p$ | $(1-p)/p^2$ |
| Hypergeometric | Successes in $n$ draws without replacement | $N, K, n$ | $nK/N$ | see references |
| Poisson | Event counts per interval | $\lambda$ | $\lambda$ | $\lambda$ |

```mermaid
flowchart TD
    A["What are you counting?"] --> B{"Fixed number of trials?"}
    B -- "Yes, with replacement or a very large population" --> C["Binomial (Bernoulli for n = 1)"]
    B -- "Yes, sampling without replacement from a small finite population" --> D["Hypergeometric"]
    B -- "No: counting events per interval" --> E{"Variance about equal to mean?"}
    E -- "Yes" --> F["Poisson"]
    E -- "No, variance much larger" --> G["Negative binomial or another overdispersed model"]
    A --> H{"Waiting for the first success?"}
    H -- "Yes" --> I["Geometric"]
```

**Key Points**

- Binomial: fixed $n$, independent trials, constant $p$.
- Poisson: counts of rare, independent events per interval; mean equals variance.
- Hypergeometric replaces binomial when sampling without replacement from a small population.

**Checkpoint 3:** A binomial has $n = 10$ and $p = 0.3$. State the mean and variance.

*Answer:* Mean $= 3$; variance $= 10 \times 0.3 \times 0.7 = 2.1$.

---

### Continuous Distributions

#### Uniform Distribution

All values in $[a, b]$ are equally likely.

$$f(x) = \frac{1}{b-a}, \quad a \leq x \leq b$$



$$E(X) = \frac{a+b}{2}, \quad \text{Var}(X) = \frac{(b-a)^2}{12}$$

**Example:** A random time within a 10-minute interval at which an event occurs, if equally likely at any moment.

#### Normal (Gaussian) Distribution

The bell-shaped, symmetric distribution, written $X \sim N(\mu, \sigma^2)$.

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}} \exp\!\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

- The mean, median, and mode are equal to $\mu$.
- The spread is controlled by $\sigma$.
- The **empirical (68-95-99.7) rule**: approximately 68% of values fall within $\mu \pm 1\sigma$, 95% within $\mu \pm 2\sigma$ (more precisely 1.96), and 99.7% within $\mu \pm 3\sigma$.

**Standardization (z-score):**

$$Z = \frac{X - \mu}{\sigma}, \quad Z \sim N(0, 1)$$

The z-score converts any normal variable to the **standard normal** distribution, so one table or function can be used for all.

**Worked Example:** Adult body mass of a species is approximately normal with mean $\mu = 50$ g and $\sigma = 4$ g (illustrative values).

- Proportion above 58 g: $z = \frac{58 - 50}{4} = 2$. From the standard normal, $P(Z > 2) \approx 0.0228$, so about 2.3%.
- Proportion between 46 g and 54 g: $z$ from $-1$ to $+1$, approximately 0.683.
- The mass below which 95% of individuals fall: $50 + 1.645 \times 4 = 56.58$ g.

**Common z values:**

| Cumulative probability | $z$ |
| --- | --- |
| 0.90 | 1.282 |
| 0.95 | 1.645 |
| 0.975 | 1.960 |
| 0.99 | 2.326 |
| 0.995 | 2.576 |

**Why the normal distribution matters in biology:** Many measurements reflect the sum of many small, independent influences (several genes plus environmental effects), which tends to produce approximately normal distributions. Not every biological variable is normal. Concentrations, counts, and many growth measures are often right-skewed (see log-normal below), and you should check the data instead of assuming normality.

**Normal approximation to the binomial:** For large $n$ (a common guideline is $np \geq 10$ and $n(1-p) \geq 10$; guidelines vary by source), $\text{Binomial}(n,p)$ is approximately $N\big(np,\; np(1-p)\big)$.

#### Exponential Distribution

The waiting time $X$ until the next event in a Poisson process with rate $\lambda$.

$$f(x) = \lambda e^{-\lambda x}, \quad x \geq 0$$



$$E(X) = \frac{1}{\lambda}, \quad \text{Var}(X) = \frac{1}{\lambda^2}$$



$$P(X > x) = e^{-\lambda x}$$

It has the **memoryless property**: $P(X > s + t \mid X > s) = P(X > t)$.

**Worked Example:** Radioactive decay and many molecular events follow exponential waiting times. If a molecule degrades at rate $\lambda = 0.1$ per hour, the average lifetime is $1/0.1 = 10$ hours and the half-life is $\frac{\ln 2}{\lambda} \approx 6.93$ hours.

#### Log-Normal Distribution

$X$ is log-normal if $\ln(X)$ is normally distributed. It is right-skewed and positive, and it describes many biological quantities that arise from multiplicative processes (for example, some concentration measurements or particle sizes). Log-transforming such data often makes them approximately normal.

#### Gamma and Beta Distributions

- **Gamma:** a flexible positive, right-skewed distribution; the exponential is a special case. Used to model waiting times for several events and rate variation.
- **Beta:** defined on $[0, 1]$, so it is useful for modeling proportions and probabilities themselves (common as a prior in Bayesian analysis).

#### Distributions Derived from the Normal (Used in Inference)

| Distribution | Arises from | Typical use |
| --- | --- | --- |
| **Chi-square ($\chi^2$)** | Sum of squared standard normal variables | Goodness-of-fit tests, tests of independence, variance inference |
| **Student's $t$** | Standardizing a sample mean when $\sigma$ is estimated by the sample standard deviation | Inference about means with small samples |
| **$F$** | Ratio of two scaled chi-square variables | Comparing variances, ANOVA |

The $t$ distribution looks like the normal distribution but has heavier tails; it approaches the normal as the degrees of freedom increase.

**Worked Example (chi-square goodness of fit):** In a cross expected to give a $3:1$ ratio of purple to white flowers, 160 offspring are observed: 128 purple and 32 white. Expected counts are 120 and 40.

$$\chi^2 = \sum \frac{(O - E)^2}{E} = \frac{(128-120)^2}{120} + \frac{(32-40)^2}{40} = \frac{64}{120} + \frac{64}{40} = 0.533 + 1.600 = 2.133$$

With 1 degree of freedom, the 5% critical value is 3.841. Since $2.133 < 3.841$, the data do not provide evidence against the $3:1$ ratio at the 5% level.

#### Summary of Continuous Distributions

| Distribution | Range | Parameters | Mean | Variance |
| --- | --- | --- | --- | --- |
| Uniform | $[a, b]$ | $a, b$ | $\frac{a+b}{2}$ | $\frac{(b-a)^2}{12}$ |
| Normal | $(-\infty, \infty)$ | $\mu, \sigma^2$ | $\mu$ | $\sigma^2$ |
| Exponential | $[0, \infty)$ | $\lambda$ | $1/\lambda$ | $1/\lambda^2$ |
| Log-normal | $(0, \infty)$ | $\mu, \sigma^2$ of $\ln X$ | $e^{\mu + \sigma^2/2}$ | see references |

**Key Points**

- The normal distribution is fully described by its mean and standard deviation, and z-scores standardize it.
- The exponential distribution describes waiting times; the Poisson describes counts in the same process.
- Skewed positive data are often better modeled by log-normal or gamma distributions.

**Checkpoint 4:** For $X \sim N(100, 15^2)$, find the z-score for $x = 130$ and the approximate probability that $X$ exceeds 130.

*Answer:* $z = (130-100)/15 = 2$, and $P(Z > 2) \approx 0.0228$.

---

### Sampling Distributions and the Central Limit Theorem

A **statistic** (such as a sample mean $\bar{X}$) computed from a random sample is itself a random variable. Its distribution across repeated samples is the **sampling distribution**.

For independent observations from a population with mean $\mu$ and standard deviation $\sigma$:

$$E(\bar{X}) = \mu, \quad \text{Var}(\bar{X}) = \frac{\sigma^2}{n}, \quad \text{SE} = \frac{\sigma}{\sqrt{n}}$$

The **standard error (SE)** is the standard deviation of the sampling distribution of the mean. It shrinks as the sample size grows, in proportion to $1/\sqrt{n}$.

#### The Central Limit Theorem (CLT)

For a sample of $n$ independent observations from a population with finite mean and finite variance, the distribution of the sample mean $\bar{X}$ approaches a normal distribution as $n$ becomes large, regardless of the shape of the population distribution:

$$\bar{X} \approx N\!\left(\mu, \frac{\sigma^2}{n}\right)$$

**Practical notes:**

- How large $n$ must be depends on the population shape. Roughly symmetric populations may need only a small $n$; strongly skewed populations or those with extreme outliers may need many more. A commonly quoted guideline of $n \geq 30$ is a rule of thumb and not a guarantee.
- The CLT concerns means (and sums). It does not make the raw data normal.

**Worked Example:** Individual measurements have $\sigma = 12$. With $n = 36$, $\text{SE} = 12/\sqrt{36} = 2$. To halve the SE to 1, the sample size must be quadrupled to $n = 144$.

#### Simulation: Seeing the CLT

The following Python script draws repeated samples from a skewed (exponential) population and examines the sample means. The numbers printed vary with the random seed and library version, so treat the output as illustrative.

```python
import numpy as np

rng = np.random.default_rng(42)
population_mean = 1.0   # exponential with scale 1: mean = 1, sd = 1
n_samples = 10_000

for n in (1, 5, 30, 200):
    means = rng.exponential(scale=1.0, size=(n_samples, n)).mean(axis=1)
    skew = ((means - means.mean())**3).mean() / means.std()**3
    print(f"n={n:>3}  mean of means={means.mean():.3f}  "
          f"sd of means={means.std():.3f}  theory SE={1/np.sqrt(n):.3f}  skew={skew:.2f}")
```

**Expected pattern (approximate; exact values vary):**

- The mean of the sample means stays near 1.0 for every $n$.
- The standard deviation of the sample means follows $1/\sqrt{n}$ (about 1.0, 0.45, 0.18, 0.07).
- The skewness of the sample means decreases toward 0 (a normal shape) as $n$ increases; for the exponential population, the theoretical skewness of the mean is $2/\sqrt{n}$.

#### The Law of Large Numbers

As the sample size grows, the sample mean converges to the population mean. This is why empirical frequencies stabilize around the true probability in repeated trials. It does **not** mean that deviations are "corrected" by later outcomes (the gambler's fallacy): each independent trial has the same probability regardless of prior results.

**Key Points**

- The sampling distribution of the mean is centered at $\mu$ with spread $\sigma/\sqrt{n}$.
- The CLT justifies normal-based inference for means, with caveats about sample size and skewness.
- Standard deviation describes variation among individuals; standard error describes uncertainty in an estimated mean.

**Checkpoint 5:** If $\sigma = 20$, what sample size gives a standard error of 2?

*Answer:* $20/\sqrt{n} = 2$, so $\sqrt{n} = 10$ and $n = 100$.

---

### Worked Biological Applications

#### Application 1: Mendelian Ratios with the Binomial

A family of 4 children where each child independently has a 25% chance of an autosomal recessive condition (both parents are carriers). What is the probability at least one child is affected?

$$P(X \geq 1) = 1 - (0.75)^4 = 1 - 0.3164 = 0.6836$$

The chance for each child remains 25% regardless of how many siblings are affected, because the births are independent events.

#### Application 2: Mutation Counts (Poisson)

If a gene region acquires on average $\lambda = 0.5$ mutations per replication cycle in an experiment (illustrative), the probability of no mutation is $e^{-0.5} \approx 0.607$, and the probability of at least one is about $0.393$.

#### Application 3: Reference Ranges (Normal)

A laboratory measurement in healthy adults is approximately normal with mean 90 and standard deviation 8 (illustrative). A commonly defined reference range spans the central 95%: $90 \pm 1.96 \times 8 = [74.3,\; 105.7]$. By construction, about 5% of healthy individuals fall outside the range, which is why one abnormal value in a panel of many tests does not necessarily indicate disease.

#### Application 4: Multiple Tests and the Complement Rule

If 20 independent tests are each run with a false-positive probability of 0.05 when no true effect exists, the probability of at least one false positive is:

$$1 - (0.95)^{20} \approx 1 - 0.358 = 0.642$$

This shows why multiple comparisons require correction (for example, Bonferroni or false discovery rate procedures).

#### Application 5: Hardy-Weinberg Proportions

For allele frequencies $p$ and $q = 1 - p$, random mating gives genotype probabilities $p^2$, $2pq$, and $q^2$ (the product and addition rules combined). If $q = 0.3$, the expected heterozygote frequency is $2 \times 0.7 \times 0.3 = 0.42$.

#### Application 6: Serial Dilution Counting (Poisson)

Counts of colonies from a plated dilution are modeled as Poisson. If the expected count is $\lambda = 50$, the standard deviation is $\sqrt{50} \approx 7.1$, so the relative variation is about 14%. If $\lambda = 500$, the relative variation falls to about 4.5%. Counting more events improves relative precision.

---

### Choosing and Checking a Distribution

| Data type | Candidate distributions | Check |
| --- | --- | --- |
| Yes/no outcomes per individual | Bernoulli, binomial | Are trials independent with constant $p$? |
| Counts out of a fixed total | Binomial, hypergeometric | Is sampling with or without replacement? |
| Counts per unit time or area | Poisson, negative binomial | Compare variance to mean for overdispersion |
| Time until an event | Exponential, gamma | Is the event rate constant over time? |
| Continuous, symmetric measurements | Normal | Histogram and Q-Q plot, plus consideration of the measurement process |
| Continuous, positive and skewed | Log-normal, gamma | Does a log transform make the data symmetric? |
| Proportions on $[0,1]$ | Beta | Are values bounded away from exactly 0 and 1? |

**Practical checks:** Plot a histogram, draw a quantile-quantile (Q-Q) plot against the candidate distribution, and compare summary statistics to the distribution's theoretical properties (for example, mean versus variance for Poisson). Formal normality tests (such as Shapiro-Wilk) can be used, but with very large samples they detect trivial departures, and with small samples they have low power, so they should supplement and not replace graphical inspection and subject-matter knowledge.

---

### Common Errors and Misconceptions

| Error | Correction |
| --- | --- |
| **Confusing independent with mutually exclusive** | Independent events multiply; mutually exclusive events add. Mutually exclusive events with non-zero probability are dependent. |
| **Adding probabilities of overlapping events without subtracting the overlap** | Use $P(A) + P(B) - P(A \cap B)$. |
| **Multiplying probabilities of dependent events as if independent** | Use $P(A) \cdot P(B \mid A)$. |
| **Gambler's fallacy** | Past independent outcomes do not change the probability of the next one. |
| **Confusing $P(A \mid B)$ with $P(B \mid A)$ (prosecutor's fallacy)** | Use Bayes' theorem; the two can be very different, especially for rare conditions. |
| **Ignoring the base rate** | Positive predictive value depends on prevalence. |
| **Treating a density value as a probability** | For continuous variables, a PDF value can exceed 1; probability is area. |
| **Assuming all biological data are normal** | Check the shape; counts and concentrations are often skewed or discrete. |
| **Mixing up SD and SE** | SD describes individual variation; SE describes uncertainty in the estimated mean. |
| **Applying the binomial when trials are not independent** | Sampling without replacement from small populations needs the hypergeometric distribution. |
| **Assuming CLT works for any $n$** | Required sample size depends on skewness and outliers. |
| **Reading "not significant" as "no effect"** | A failure to reject a hypothesis may reflect low power or small samples. |

---

### Reference Formulas

| Concept | Formula |
| --- | --- |
| Complement | $P(A^c) = 1 - P(A)$ |
| Addition | $P(A \cup B) = P(A) + P(B) - P(A \cap B)$ |
| Conditional | $P(A \mid B) = P(A \cap B)/P(B)$ |
| Multiplication | $P(A \cap B) = P(A)P(B \mid A)$ |
| Independence | $P(A \cap B) = P(A)P(B)$ |
| Total probability | $P(A) = \sum P(A \mid B_i)P(B_i)$ |
| Bayes | $P(B_i \mid A) = \dfrac{P(A \mid B_i)P(B_i)}{\sum_j P(A \mid B_j)P(B_j)}$ |
| Binomial | $\binom{n}{k}p^k(1-p)^{n-k}$ |
| Poisson | $e^{-\lambda}\lambda^k/k!$ |
| Normal z-score | $z = (x - \mu)/\sigma$ |
| Standard error of mean | $\sigma/\sqrt{n}$ |

---

### Practice Exercises

1. A cross $Aa \times Aa$ yields 6 offspring. Find $P(\text{exactly 3 show the dominant phenotype})$, where $P(\text{dominant}) = 0.75$.

   *Answer:* $\binom{6}{3}(0.75)^3(0.25)^3 = 20 \times 0.421875 \times 0.015625 \approx 0.1318$.
2. In a population, 40% of individuals are carriers of trait $T$, and 25% have a measurable biomarker. If the events are independent, what is the probability an individual is both a carrier and has the biomarker?

   *Answer:* $0.40 \times 0.25 = 0.10$.
3. A disease has prevalence 2%, the test has sensitivity 90% and specificity 95%. Find $P(D \mid +)$.

   *Answer:* $\dfrac{0.90 \times 0.02}{0.90 \times 0.02 + 0.05 \times 0.98} = \dfrac{0.018}{0.018 + 0.049} = \dfrac{0.018}{0.067} \approx 0.269$.
4. A Poisson process has rate $\lambda = 3$ events per interval. Find $P(X \leq 1)$.

   *Answer:* $e^{-3}(1 + 3) = 4e^{-3} \approx 0.199$.
5. Body length is normal with $\mu = 12$ cm and $\sigma = 1.5$ cm. What proportion of individuals is shorter than 10.5 cm?

   *Answer:* $z = -1$, so about $0.1587$.
6. A sample of $n = 25$ has population $\sigma = 10$. Find the standard error and explain what happens if $n$ is increased to 100.

   *Answer:* $\text{SE} = 10/5 = 2$; with $n = 100$, $\text{SE} = 1$, so quadrupling the sample size halves the standard error.

---

### Summary Table

| Topic | Core idea |
| --- | --- |
| Basic rules | Complement, addition (subtract overlap), multiplication (conditional unless independent) |
| Bayes' theorem | Reverses conditional probabilities; depends on prevalence (prior) |
| Random variables | Numerical outcomes of random processes; PMF/PDF describe them |
| Expected value and variance | Center and spread of a distribution |
| Binomial | Number of successes in $n$ independent trials |
| Poisson | Counts of independent events per interval; mean equals variance |
| Normal | Symmetric bell curve; standardize with z-scores |
| Exponential | Waiting times between Poisson events |
| Sampling distribution and CLT | Sample means are approximately normal with SE $= \sigma/\sqrt{n}$ |

**Conclusion**

Probability rules provide the logic for combining uncertain events, and distributions provide named models for how biological quantities vary. The key habits are to identify the type of variable (discrete or continuous), check the assumptions behind a candidate distribution (independence, constant rate, fixed number of trials), and distinguish variation among individuals from uncertainty in an estimate. These tools support the inferential methods used throughout biostatistics, including confidence intervals and hypothesis tests.

**Next Steps**

- Practice translating biological scenarios into random variables and choosing an appropriate distribution.
- Learn estimation, confidence intervals, and hypothesis testing, which build directly on sampling distributions.
- Explore simulation (Monte Carlo) methods to check calculations and build intuition.

**Related Topics**

- Descriptive Statistics and Data Summaries
- Sampling and Study Design
- Confidence Intervals and Hypothesis Testing
- t-tests, ANOVA, and Chi-Square Tests
- Regression and Correlation
- Bayesian Inference
- Multiple Testing Correction
- Generalized Linear Models for Count and Binary Data
- Population Genetics and the Hardy-Weinberg Principle
- Monte Carlo Simulation and Bootstrapping