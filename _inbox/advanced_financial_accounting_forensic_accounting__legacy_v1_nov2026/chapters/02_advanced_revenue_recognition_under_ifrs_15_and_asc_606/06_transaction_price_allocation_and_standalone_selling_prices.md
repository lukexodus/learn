## Transaction Price Allocation and Standalone Selling Prices


### Prerequisites

Each concept below is needed before the main material.

| Prerequisite | One-line refresher |
| --- | --- |
| **Performance obligation (PO)** | A promise to transfer a distinct good or service (or a series of distinct goods or services) to a customer. |
| **Distinct good or service** | A good or service that is capable of being distinct and is distinct within the context of the contract, so it is accounted for as its own PO. |
| **Transaction price (TP)** | The amount of consideration an entity expects to be entitled to in exchange for transferring promised goods or services, after variable consideration, the constraint, financing and noncash adjustments. |
| **Standalone selling price (SSP)** | The price at which an entity would sell a promised good or service separately to a customer. |
| **Ratio and proportion** | If a total $T$ is split in proportion to weights $w_i$, each share is $T \times \dfrac{w_i}{\sum w_j}$. |
| **Variable consideration and the constraint** | Uncertain consideration is estimated, then included only to the extent a significant cumulative revenue reversal is not probable (US GAAP) or highly probable not to occur (IFRS). |
| **Contract modification** | A change in the scope or price (or both) of a contract that is approved by the parties. |
| **Material right** | A customer option to acquire additional goods or services at a discount that the customer would not receive without entering the contract. |

**Progression:** We need distinct POs first, because allocation only operates across POs. We need the transaction price second, because allocation distributes a number that has already been estimated, constrained and adjusted. SSP comes third, because it is the weighting that drives the split. The special cases (discounts, variable consideration, changes in price) come last, because each one modifies the basic proportional method.

**Why this matters:** Allocation determines **how much revenue lands in which period and which line item**. Two entities with identical contracts can report different revenue timing purely through SSP judgment. That makes this step both a technical core of the model and a primary forensic risk area.

---

### Concrete Motivation

A software company signs one contract for $900,000 that includes:

| Promise | Delivered | SSP if sold alone |
| --- | --- | --- |
| Software license | At signing | $800,000 |
| Installation | Over 3 months | $100,000 |
| 2 years of support | Over 24 months | $200,000 |
| **Total of SSPs** |  | **$1,100,000** |

The customer pays $900,000, which is $200,000 less than the sum of the stand-alone prices. Two questions follow:

1. Which promises absorb the $200,000 discount?
2. How much revenue is recognized when the license transfers, versus later?

The default answer is that the discount is spread proportionally across all three. The license receives $\dfrac{800}{1100}$ of $900,000, which is about $654,545, not $800,000. Everything below formalizes this and its exceptions.

---

### Governing Guidance

| Framework | Core guidance |
| --- | --- |
| IFRS 15 | Paragraphs 73–86 (allocation objective, SSP, discounts, variable consideration, changes in TP); 76–80 (estimating SSP); B-series illustrations; Illustrative Examples 33–36 |
| ASC 606 | 606-10-32-28 through 32-41 (allocation objective, SSP, discounts, variable consideration, changes in TP); 606-10-32-33 through 32-35 (estimating SSP) |

**Note:** Paragraph references are for navigation. Verify against the current text of each standard before citing them in work product.

---

### The Allocation Objective

The entity allocates the TP to each PO (or distinct good or service) so that the amount depicts **the amount of consideration to which the entity expects to be entitled in exchange for transferring the promised goods or services**. The general way to meet this objective is to allocate on a **relative standalone selling price** basis.

#### The Core Formula

$$A_i = TP \times \frac{SSP_i}{\sum_{j=1}^{n} SSP_j}$$

where $A_i$ is the amount allocated to PO $i$, $TP$ is the transaction price, and $SSP_i$ is the standalone selling price of PO $i$.

**Key Points**

- Allocation is performed **at contract inception** and is **not** revisited for changes in SSP afterward. SSPs are locked in at inception.
- The allocation occurs **after** the TP has been determined, and so any change in the TP later is allocated using the inception basis.
- Allocation applies to POs, but for a series of distinct goods or services, it can be applied to individual distinct increments in specific circumstances (see Variable Consideration Allocation below).

#### Worked Example 1: Basic Relative SSP Allocation

Using the software contract above (TP = $900,000; total SSP = $1,100,000):

| PO | SSP | Weight | Allocated amount |
| --- | --- | --- | --- |
| License | $800,000 | 72.73% | $654,545 |
| Installation | $100,000 | 9.09% | $81,818 |
| Support (2 years) | $200,000 | 18.18% | $163,636 |
| **Total** | **$1,100,000** | **100%** | **$900,000** |

$$A_{\text{license}} = 900{,}000 \times \frac{800{,}000}{1{,}100{,}000} = 654{,}545$$

**Output (revenue timing):**

| Item | Pattern | Revenue |
| --- | --- | --- |
| License (point in time, at signing) | Day 1 | $654,545 |
| Installation (over 3 months) | Over 3 months | $81,818 |
| Support (over 24 months) | $163,636 / 24 per month | $6,818 per month |

---

### Standalone Selling Price

#### Definition and Observability

The SSP is the price at which the entity would sell a promised good or service **separately** to a customer. The best evidence is the **observable price** from **actual standalone sales** to similar customers in similar circumstances. A contractually stated price or a list price is a **starting point** but is **not presumed to be the SSP**.

#### The Estimation Hierarchy

When an SSP is not directly observable, the entity **estimates** it, maximizing the use of observable inputs and applying consistent methods to similar goods, services and customers. The standards list three **suitable methods** (not a strict ordering, but a menu from which to choose the most appropriate, with observable inputs preferred):

| Method | How it works | Typical use |
| --- | --- | --- |
| **Adjusted market assessment approach** | Estimate the price a customer in the market would be willing to pay, using competitors' prices adjusted for the entity's own costs and margins | Goods or services with comparable competitor offerings |
| **Expected cost plus a margin approach** | Forecast expected costs of satisfying the PO, then add an appropriate margin | Services or goods with no market comparable, or customized work |
| **Residual approach** | SSP = total TP − sum of observable SSPs of other goods or services in the contract | Restricted to specific conditions (see below) |

**Key Points**

- The standards do not rank the three methods. The entity chooses the one that best estimates the SSP, while maximizing observable inputs.
- [Inference] In practice, entities often combine methods across product lines, but the choice must be applied consistently to similar items.
- A **combination** of methods is permitted.

#### Conditions for the Residual Approach

The residual approach is permitted **only if at least one** of the following applies:

| Condition | Meaning | Example |
| --- | --- | --- |
| Entity sells the same good or service to different customers for a **broad range of amounts** | The SSP is **highly variable** | Bespoke software licenses with wide price dispersion |
| The entity has **not yet established a price** for the good or service, and it has **not previously been sold on a standalone basis** | The SSP is **uncertain** | A newly launched product |

The residual approach can be used, but the result must be **evaluated for reasonableness**. A residual figure of zero or a very small amount for a good or service is a signal that the method may not be appropriate.

#### Worked Example 2: Residual Approach

An entity sells three products in a bundle for $300,000.

| Product | SSP |
| --- | --- |
| A | $120,000 (observable) |
| B | $80,000 (observable) |
| C | Highly variable (range $40,000 to $200,000) |

$$SSP_C = 300{,}000 - 120{,}000 - 80{,}000 = 100{,}000$$

C meets the "highly variable" condition, so the residual approach is available. The result of $100,000 falls inside the observed range, so it is a reasonable estimate. Allocate: A = $120,000, B = $80,000, C = $100,000.

**Reasonableness check:** If the contract price had instead been $205,000, the residual for C would be $5,000, far below the $40,000 low end of the observed range. [Inference] Entities would typically reject the residual approach in that case and use another method or a combination.

#### Worked Example 3: Expected Cost Plus Margin

A custom integration service has no market comparable. The entity forecasts 400 hours at a cost of $90 per hour, plus an attributable overhead of $10 per hour. The entity's target margin on similar services is 30% of cost.

$$\text{Cost} = 400 \times (90 + 10) = 40{,}000$$



$$SSP = 40{,}000 \times (1 + 0.30) = 52{,}000$$

**Note:** The margin must be one that the entity would obtain on a similar standalone sale. It should not be an arbitrary target.

#### Observable Evidence and Its Limits

| Evidence | Reliability | Caveats |
| --- | --- | --- |
| Actual standalone sales with a sufficient volume | High | Must be to similar customers and in similar circumstances |
| Renewal rates for services sold separately | High [Inference] when renewals are substantive | Renewal pricing can reflect discounts to retain customers |
| Published price list | Moderate to low | List price is not the SSP if actual selling prices differ |
| Competitor pricing | Moderate | Must be adjusted for the entity's costs and margins |
| Internal cost plus margin | Moderate | Subjective margin and cost forecasts |
| Contractually stated prices | Low | Can be manipulated through allocation within the contract |

#### SSP Ranges and Bands

When standalone sales exist but vary, an entity can establish SSP as a **range** or tiered structure (for example by customer segment, geography, or volume tier).

**Key Points**

- [Inference] Entities frequently use a range approach in practice, with an allocation rule when a contract price lies inside or outside the range. The standards do not prescribe a specific band method, so the policy must be documented and applied consistently.
- Segmentation must be based on **objective factors** such as geography, customer class, volume or sales channel. Switching segments to produce a better allocation is a risk indicator.

---

### Allocating a Discount

#### The Default Rule

A discount is the amount by which the sum of SSPs exceeds the TP. The **default** is to allocate it **proportionally across all POs**, which is what the relative SSP formula already does.

#### The Exception: Allocating a Discount to Fewer Than All POs

An entity allocates a discount **entirely to one or more, but not all, POs** only if **all** of the following criteria are met:

1. The entity **regularly sells each distinct good or service (or each bundle)** in the contract **on a standalone basis**.
2. The entity also **regularly sells a bundle (or bundles)** of some of those goods or services **at a discount** to the SSPs of the goods or services in each bundle.
3. The **discount attributable to each bundle** is **substantially the same** as the discount in the contract, and an **analysis of the goods or services in each bundle** provides **observable evidence** of the PO(s) to which the entire discount in the contract belongs.

If these criteria are met, the entity allocates the discount **first** to the specific bundle. It **then** applies the residual approach to estimate the SSP of any remaining good or service that is subject to high variability or has no price.

#### Worked Example 4: Discount Allocated to Fewer Than All POs

An entity sells products A, B and C.

| Product | Standalone SSP |
| --- | --- |
| A | $40 |
| B | $55 |
| C | $45 |
| **Total** | **$140** |

The entity regularly sells A and B together for $75 (a discount of $20 against $95). It does not offer a discount on C. A contract covers A, B and C for $115.

**Step 1: Check the criteria.**

- Each product is regularly sold standalone: yes.
- A + B are regularly sold as a bundle at a discount: yes ($75 versus $95).
- The discount in the contract is $140 − $115 = $25. The observable bundle discount is $20. [Inference] These are not "substantially the same," so the evidence does not support allocating the whole discount to A and B alone. The test depends on judgment.

**Step 2a: If the criteria are not met, allocate proportionally.**

$$A_A = 115 \times \frac{40}{140} = 32.86,\quad
A_B = 115 \times \frac{55}{140} = 45.18,\quad
A_C = 115 \times \frac{45}{140} = 36.96$$

**Step 2b: If the discount were exactly $20 (TP = $120).** The bundle A + B sells at $75, so allocate $75 to A and B (split relative to SSP: A = $31.58, B = $43.42) and $45 to C, with C's SSP observable at $45.

| Product | Criteria not met (TP = $115) | Criteria met (TP = $120) |
| --- | --- | --- |
| A | $32.86 | $31.58 |
| B | $45.18 | $43.42 |
| C | $36.96 | $45.00 |

**Conclusion:** The exception moves the discount away from C, which changes the revenue timing if the POs transfer at different times.

---

### Allocating Variable Consideration

#### The General Rule

Variable consideration (including the effect of the constraint) is **allocated proportionally across all POs** using relative SSP, along with the fixed consideration.

#### The Exception: Allocate to One PO or One Distinct Increment

Variable consideration is allocated **entirely** to a specific PO, or to a specific distinct good or service within a series, when **both** of the following conditions are met:

| # | Condition |
| --- | --- |
| 1 | The variable payment terms **relate specifically to the entity's efforts to satisfy** that PO (or to transfer that distinct good or service), or to a specific outcome from it |
| 2 | Allocating the variable amount **entirely** to that PO is **consistent with the allocation objective** when all PO's and payment terms in the contract are considered |

#### Worked Example 5: Variable Consideration Allocated to a Single PO

A contract has two POs: a software license delivered at inception (SSP $600,000) and 12 months of hosting (SSP $400,000). The fixed fee is $900,000. In addition, the customer pays a $3,000 bonus for each month in which hosting uptime exceeds 99.9%. The bonus terms relate specifically to the hosting efforts.

| Component | Allocation |
| --- | --- |
| Fixed fee: license | $900{,}000 \times \dfrac{600}{1000} = 540{,}000$ |
| Fixed fee: hosting | $900{,}000 \times \dfrac{400}{1000} = 360{,}000$ |
| Monthly bonus (when earned) | **100% to the hosting month in which uptime is met** |

The bonus is recognized in the month earned and is **not** spread to the license.

**Note:** The bonus is still subject to the constraint when estimated. The allocation exception affects only where the variable amount goes after it is measured.

```mermaid
flowchart TD
    A["Start: Transaction price determined"] --> B{"Does the contract have more than one PO?"}
    B -- "No" --> C["Entire TP to the single PO"]
    B -- "Yes" --> D["Determine SSP for each PO"]
    D --> E{"Observable standalone price?"}
    E -- "Yes" --> F["Use observable price"]
    E -- "No" --> G["Estimate SSP: market assessment, cost plus margin, or residual"]
    F --> H{"Discount in the contract?"}
    G --> H
    H -- "No" --> I["Allocate TP by relative SSP"]
    H -- "Yes" --> J{"Do all three criteria for specific-PO discount allocation apply?"}
    J -- "Yes" --> K["Allocate discount to specific POs, then residual approach if needed"]
    J -- "No" --> I
    I --> L{"Variable consideration present?"}
    K --> L
    L -- "Relates specifically to one PO and fits objective" --> M["Allocate variable amount to that PO or increment"]
    L -- "No" --> N["Allocate variable amount by relative SSP"]
    M --> O["Recognize revenue as each PO is satisfied"]
    N --> O
```

---

### Changes in the Transaction Price After Inception

After contract inception, the TP can change because of resolved uncertainty, a change in the estimate of variable consideration, or a change in the constraint assessment.

**Rule:** The entity allocates changes in the TP to the POs **on the same basis as at contract inception**. It does **not** reallocate to reflect changes in SSPs after inception.

| Situation | Treatment |
| --- | --- |
| Change relates to a PO already satisfied | Recognize the amount in **revenue (or as a reduction of revenue) in the period of the change** |
| Change relates to a PO not yet satisfied | Allocate to that PO. Recognize when (or as) the PO is satisfied. |
| Change in TP due to a **contract modification** | Follow the contract modification guidance instead of this rule |
| Change allocated to a variable-consideration PO under the specific-allocation exception | Allocate to that PO or increment only |

#### Worked Example 6: Subsequent Change in Transaction Price

Using Example 1 (TP = $900,000, weights 72.73% / 9.09% / 18.18%), assume the entity subsequently earns a $110,000 performance bonus that was fully constrained at inception. The bonus does not relate specifically to any one PO, so it is allocated on the inception basis.

| PO | Share of $110,000 | Status | Treatment |
| --- | --- | --- | --- |
| License | $80,000 | Satisfied | Recognize immediately |
| Installation | $10,000 | Satisfied | Recognize immediately |
| Support | $20,000 | Partly satisfied (e.g., 6 of 24 months) | Recognize $5,000 now (cumulative catch-up), $15,000 over remaining months |

**Output:** In the period of the change, the entity recognizes $95,000 as a cumulative adjustment, and the remaining $15,000 is recognized over the support period.

---

### Special Allocation Situations

#### Material Rights and Customer Options

An option to acquire additional goods or services at a discount is a separate PO **if it provides a material right**. The SSP of the option is estimated by reference to:

- The **discount** the customer would receive on exercising the option,
- Adjusted for any discount the customer could receive without exercising it, **and**
- The **likelihood** the option will be exercised.

$$SSP_{\text{option}} = \text{Discount} \times P(\text{exercise})$$

**Example:** A customer buys a product for $100 and receives a coupon for 40% off a future purchase. The entity expects a typical future purchase of $50 and estimates that 70% of customers will redeem.

$$SSP_{\text{option}} = (0.40 \times 50) \times 0.70 = 14$$

The $100 is allocated between the product and the option using relative SSPs ($100 and $14), so the product receives about $87.72 and the option about $12.28. [Inference] Many entities use this *practical alternative* for options that are for goods or services that are **similar** to those in the original contract, allocating by reference to the **expected goods or services** and the **corresponding expected consideration** rather than computing the option's SSP directly. The standard permits this alternative in specified circumstances.

#### Goods or Services Sold at a Premium or in Bundles with Customized Components

When an item has no meaningful standalone sales (for example, bespoke services), cost plus margin is generally the most defensible estimate. Document how the margin ties to similar standalone work.

#### Contracts Combined or Modified

Allocation across **combined contracts** is performed as if they were a single contract. For **modifications**, the allocation depends on the type:

| Modification type | Allocation treatment |
| --- | --- |
| Separate contract (adds distinct goods at SSP) | New goods use their own price. No reallocation. |
| Termination of old contract and creation of new one | Remaining consideration is allocated to remaining POs, using **current SSPs at the modification date** [Inference: confirm against the modification guidance] |
| Continuation of existing contract (cumulative catch-up) | Adjust the TP and measure of progress, with allocation on the original basis |

---

### Process Overview

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img">
<title>Allocation Process (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Transaction Price Allocation Flow (svg_diagram)</text>
<rect x="20" y="60" width="190" height="100" rx="8" fill="#e8f1fb" stroke="#333" />
<text x="115" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">1. Determine TP</text>
<text x="115" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Variable, constrained,</text>
<text x="115" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">financing, noncash</text>
<rect x="240" y="60" width="190" height="100" rx="8" fill="#eaf6e8" stroke="#333" />
<text x="335" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">2. Find SSPs</text>
<text x="335" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Observable price, or</text>
<text x="335" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">estimate (3 methods)</text>
<rect x="460" y="60" width="190" height="100" rx="8" fill="#fdf1e0" stroke="#333" />
<text x="555" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">3. Allocate</text>
<text x="555" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Relative SSP, with</text>
<text x="555" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">discount and variable rules</text>
<rect x="680" y="60" width="200" height="100" rx="8" fill="#f3e8fb" stroke="#333" />
<text x="780" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">4. Recognize</text>
<text x="780" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">As each PO is satisfied</text>
<text x="780" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">(point in time or over time)</text>
<line x1="210" y1="110" x2="238" y2="110" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="430" y1="110" x2="458" y2="110" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="650" y1="110" x2="678" y2="110" stroke="#333" stroke-width="2" marker-end="url(#arr3)" />
<rect x="240" y="230" width="420" height="70" rx="8" fill="#fff8d6" stroke="#333" />
<text x="450" y="258" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Later TP changes</text>
<text x="450" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Allocate on inception basis. SSPs are not updated.</text>
<path d="M780,160 L780,195 L450,195 L450,228" fill="none" stroke="#333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr3)" />
</svg>

---

### Worked Example 7: Integrated Multi-Element Case

An entity sells a bundle for $1,000,000 with a variable component.

| Element | Delivery | SSP | Method of SSP |
| --- | --- | --- | --- |
| Hardware | At signing | $500,000 | Observable standalone sales |
| Installation | Over 2 months | $100,000 | Cost plus margin |
| Software license | At signing | $300,000 | Adjusted market assessment |
| Support (12 months) | Over 12 months | $200,000 | Observable renewal pricing |
| **Total** |  | **$1,100,000** |  |

The fixed fee is $1,000,000. The entity also earns a $50,000 bonus if support response-time targets are met in all 12 months. The bonus relates specifically to support. At inception, the entity concludes that it is probable (US GAAP) or highly probable (IFRS) that no significant reversal will occur for $30,000 of the bonus, so $30,000 is included after applying the constraint.

**Step 1: Allocate the fixed fee proportionally.**

| Element | Weight | Allocated |
| --- | --- | --- |
| Hardware | 45.45% | $454,545 |
| Installation | 9.09% | $90,909 |
| Software license | 27.27% | $272,727 |
| Support | 18.18% | $181,818 |
| **Total** | **100%** | **$1,000,000** |

**Step 2: Allocate the constrained bonus ($30,000) entirely to support.** It relates specifically to support performance, and this allocation is consistent with the allocation objective.

**Step 3: Total allocations.**

| Element | Fixed | Variable | Total |
| --- | --- | --- | --- |
| Hardware | $454,545 |  | $454,545 |
| Installation | $90,909 |  | $90,909 |
| Software license | $272,727 |  | $272,727 |
| Support | $181,818 | $30,000 | $211,818 |
| **Total** | **$1,000,000** | **$30,000** | **$1,030,000** |

**Output (revenue timing at signing):** Hardware ($454,545) plus license ($272,727) = **$727,272** recognized at the point of transfer. The rest follows the delivery of installation and support.

**Conclusion:** The mix of observable and estimated SSPs, together with the specific-PO variable allocation, changes both the amount and timing of revenue compared with allocating everything by list price.

---

### Contract Costs and Allocation Interaction

[Inference] Allocation of the TP does not directly allocate costs, but the allocation affects the **measure of progress** analysis, the **onerous contract** assessment, and the **amortization pattern of capitalized contract costs**. Capitalized costs to obtain or fulfil a contract are amortized on a systematic basis consistent with the transfer of the goods or services to which the asset relates. A POs revenue allocation therefore shapes the profit margin by PO.

---

### Forensic Accounting Perspective

Allocation is vulnerable because **SSP is a judgment input** and the TP is already fixed. A small change in SSP weights can shift large amounts of revenue between periods without altering total contract value.

#### Common Manipulation Patterns

| Pattern | Mechanism | Effect |
| --- | --- | --- |
| **Inflating SSP of point-in-time elements** | Assigning a higher SSP to the license or hardware delivered upfront | Revenue accelerated into early periods |
| **Deflating SSP of over-time elements** | Assigning a low SSP to support or hosting | Revenue deferred amount is shrunk |
| **Misusing the residual approach** | Applying residual when criteria are not met, leaving a minimal residual for the over-time element | Front-loaded revenue |
| **List-price anchoring** | Treating inflated list prices as SSP even though real sales occur at lower prices | Allocates too much to the delivered item |
| **Selective discount allocation** | Claiming the discount belongs to over-time elements to preserve upfront revenue | Accelerates revenue |
| **Switching methods between periods** | Changing the SSP method or range to produce a favorable allocation | Estimate manipulation |
| **Cherry-picked comparables** | Selecting only high-priced standalone sales as SSP evidence | SSP overstated |
| **Unbundling contracts** | Splitting one deal into multiple contracts to allocate more to up-front delivery | Distorted allocation |
| **Side-letter discounts** | Granting undocumented concessions that change the real discount allocation | Revenue misstatement |
| **Understating options and material rights** | Ignoring discount coupons or renewal options | Understated contract liability |

[Inference] Historical software revenue-recognition enforcement actions often featured multiple-element arrangements in which vendors improperly separated or valued elements (for example, in the late 1990s and early 2000s under earlier software revenue guidance). The incentive pattern is similar under the current standards, but specific case details should be confirmed against primary sources such as SEC releases before being cited.

#### Analytical Indicators

SSP realization ratio (actual standalone price relative to the SSP used):

$$\rho_i = \frac{\text{Average observed standalone price}_i}{SSP_i^{\text{used}}}$$

A persistent $\rho_i$ far from 1 suggests the SSP used is not supported by actual sales. An SSP above observable evidence on up-front elements, or below it on over-time elements, indicates directional bias.

Contract liability-to-revenue ratio:

$$\Lambda = \frac{\text{Contract liability (deferred revenue)}}{\text{Revenue}}$$

A falling $\Lambda$ without a change in business mix suggests more revenue is being recognized up front.

| Red flag | Why it matters |
| --- | --- |
| Deferred revenue declining while bookings rise | Allocation shifting revenue to point-in-time elements |
| SSPs identical to list prices despite regular discounting | List-price anchoring |
| Residual approach applied for products with plentiful standalone sales | Misuse of the method |
| SSP method or range changes without a documented reason | Estimate manipulation |
| Over-time elements allocated near-zero values | Front-loading |
| Large discounts concentrated near period end | Discounts used to engineer allocation |
| Frequent bundle redesigns that alter delivery mix near quarter-end | Timing engineering |
| Standalone sales used as evidence come from a handful of atypical customers | Cherry-picking |
| Contract modifications near period end that reset SSPs | Allocation reset for revenue timing |

#### Forensic Test Procedures

1. **SSP evidence file review:** Obtain the entity's SSP analysis and test the underlying standalone sales, price lists and cost data.
2. **Population analysis:** Compute the distribution of actual standalone prices for each element. Test whether the SSP used falls within a reasonable range.
3. **Method consistency testing:** Compare the SSP method used across periods, products and customers.
4. **Recalculation:** Re-perform the relative SSP allocation for a sample of contracts, including variable consideration and discount rules.
5. **Discount-criteria test:** For any discount allocated to fewer than all POs, vouch each of the three criteria against sales records.
6. **Contract inspection:** Read for bundled terms, side letters, extra deliverables, free items and options that were omitted from the allocation.
7. **Look-back analysis:** Compare estimated SSPs in prior periods with subsequent observed prices.
8. **Cutoff and delivery testing:** Verify that point-in-time elements were delivered when revenue was recognized.
9. **Period-end analytics:** Test for unusual bundles, discounts and modifications concentrated near quarter-end.
10. **Management inquiry and incentive review:** Examine bonus structures tied to recognized revenue, which can bias SSP judgments.

**Note:** Behavior of these indicators varies by industry, contract mix and accounting system. No single metric establishes manipulation. They indicate where further procedures are warranted.

---

### IFRS 15 vs. ASC 606 Comparison

| Topic | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Allocation objective | Amount depicting consideration expected for each PO | Same |
| General allocation method | Relative SSP | Same |
| SSP estimation methods | Adjusted market assessment, expected cost plus margin, residual | Same, with a residual approach under the same conditions |
| Discount allocation to fewer than all POs | Three-criteria exception | Same |
| Variable consideration allocation | Same two-condition exception | Same |
| Changes in TP after inception | Allocate on inception basis | Same |
| SSP update after inception | Not permitted | Not permitted |
| Material rights | Separate PO if material right exists | Same |
| Practical alternative for options on similar goods | Available | Available |

**Note:** [Inference] The two frameworks are substantially converged in this area. Differences, where they exist, tend to appear in application detail and the surrounding guidance on licenses and software, so confirm current text for specific fact patterns.

---

### Disclosure Considerations

| Requirement | Reference |
| --- | --- |
| Significant judgments in determining the TP and allocating it to POs, including estimating SSPs | IFRS 15.123–126; ASC 606-10-50-17 through 50-20 |
| Methods, inputs and assumptions used to estimate SSPs, allocate discounts and allocate variable consideration | IFRS 15.126(c); ASC 606-10-50-20 |
| Transaction price allocated to remaining POs (remaining performance obligation disclosure) | IFRS 15.120; ASC 606-10-50-13 |
| Revenue recognized from POs satisfied in prior periods (including changes in TP) | IFRS 15.116(c); ASC 606-10-50-12A |
| Contract balances (assets and liabilities) | IFRS 15.116–118; ASC 606-10-50-8 through 50-10 |

---

### Common Pitfalls

1. **Allocating by stated contract price** instead of relative SSP, which may be manipulated within the contract.
2. **Treating list price as SSP** without evidence that actual sales occur at that price.
3. **Using the residual approach as a default** when its conditions are not met.
4. **Updating SSPs after inception** when later prices change.
5. **Ignoring the discount-criteria test** and defaulting to allocating the discount to one element.
6. **Failing to apply the variable consideration exception** when terms relate specifically to a PO.
7. **Skipping reasonableness checks** on residual results of zero or near zero.
8. **Overlooking material rights**, including renewal options and loyalty credits.
9. **Mixing SSP methods inconsistently** for similar items.
10. **Allocating a TP change using current SSPs** rather than the inception basis.
11. **Applying the discount exception to fewer POs without observable evidence.**
12. **Not documenting SSP methodology**, which makes judgments unauditable.

---

### Checkpoints

**Checkpoint 1.** A bundle of two products sells for $270. Product X has an SSP of $200 and product Y has an SSP of $100. How much is allocated to each, assuming no discount exception applies?

*Answer:* Total SSP = $300, discount = $30.

$$A_X = 270 \times \frac{200}{300} = 180,\qquad A_Y = 270 \times \frac{100}{300} = 90$$

**Checkpoint 2.** Product A (SSP $60, observable) and product B (SSP highly variable between $20 and $120) are sold together for $100. May the entity use the residual approach for B, and what is B's allocation?

*Answer:* B's SSP is highly variable, so the residual approach is available. $SSP_B = 100 - 60 = 40$, which lies within the observed range. Allocate $60 to A and $40 to B.

**Checkpoint 3.** After inception, the SSP of a product rises 20%. Should the entity reallocate the transaction price?

*Answer:* No. SSPs are determined at inception and are not updated for later changes.

**Checkpoint 4.** A variable bonus relates specifically to the entity's second-year performance in a two-year service contract. How should it be allocated?

*Answer:* If it relates specifically to the entity's efforts in the second year and allocation entirely to that distinct period is consistent with the allocation objective, it is allocated to that year (a distinct increment of the series) and not spread across both years.

**Checkpoint 5.** A coupon grants a 30% discount on a future $200 purchase. The entity expects 60% of customers to redeem. What is the option's SSP?

*Answer:*

$$SSP_{\text{option}} = (0.30 \times 200) \times 0.60 = 36$$

**Checkpoint 6 (forensic).** A software vendor's deferred revenue relative to billings has fallen over three quarters. SSP for support was cut from 20% to 12% of license price during the same period, with no change in the standalone renewal prices. What would you investigate?

*Answer:* [Inference] Possible shifting of revenue to the up-front license by deflating the SSP of support. Compare the revised SSP with standalone renewal rates, obtain the documented rationale and date of the policy change, recompute allocations for sampled contracts, and review whether the change coincided with revenue targets.

**Checkpoint 7.** The residual approach produces an allocation of $2 to an item whose observed standalone prices range from $30 to $50. What should the entity do?

*Answer:* The residual result is not a reasonable representation of the SSP. The entity should use another method (adjusted market assessment or expected cost plus margin) or a combination of methods.

---

### Conclusion

Allocation distributes the transaction price across performance obligations by relative standalone selling price. The SSP is locked at contract inception, observable standalone sales are preferred, and estimation methods (adjusted market assessment, expected cost plus margin, residual) fill gaps with documented judgment. Discounts and variable consideration follow the proportional default, with narrow, criteria-based exceptions that allow targeting to specific POs. Later changes in the transaction price are allocated on the inception basis. From a forensic standpoint, SSP judgment and discount targeting are the levers that shift revenue between periods, so evidence file review, population analysis of observed prices, method consistency testing and recalculation are the main detection procedures.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Variable consideration and the constraint
- Significant financing components and noncash consideration
- Contract modifications and cumulative catch-up adjustments
- Material rights and customer options
- Licenses of intellectual property
- Software and multiple-element arrangements
- Measuring progress toward satisfaction of a performance obligation
- Contract costs: obtaining and fulfilling a contract
- Revenue-focused fraud schemes and SEC enforcement patterns