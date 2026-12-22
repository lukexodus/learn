## Entity Wide Disclosures


### Prerequisites

Five concepts are needed first. Each is refreshed briefly so the later material can build on it.

| Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- |
| Operating segment and reportable segment | Entity-wide disclosures supplement segment disclosures and are triggered by whether the information is already given there. | IFRS 8 *Operating Segments* and ASC 280 *Segment Reporting* define operating segments by what the chief operating decision maker (CODM) reviews. A reportable segment is one that meets the aggregation and quantitative threshold rules. |
| Management approach | Segment data follows internal organization, so it may not reveal products, countries, or customers. | Segments are defined by management's internal reporting lines rather than by a standard-setter's taxonomy. |
| External vs. intersegment revenue | Entity-wide disclosures use only revenue from external customers. | External revenue arises from transactions with parties outside the reporting entity. Intersegment revenue is eliminated on consolidation. |
| Country of domicile | Geographic disclosures split results between "domestic" and "foreign." | The country where the reporting entity is domiciled. This is generally the reporting entity's home country, not necessarily where most of its activity occurs. |
| Related-party and common-control relationships | Customers under common control are treated as one customer for the 10% test. | Entities controlled by the same parent or person, directly or indirectly. |

### Purpose and Scope

Segment disclosures follow how management organizes the business. That structure can leave gaps. A company organized by brand may never disclose its revenue by country, and a company organized by region may never disclose revenue by product line. **Entity-wide disclosures** fill those gaps with a minimum common set of information.

**Key Points**

- They apply to **all** entities within the scope of IFRS 8 or ASC 280, including entities with **only one** reportable segment (IFRS 8.31; ASC 280-10-50-38).
- They are required **only to the extent the information is not already provided** as part of the reportable segment information.
- They are based on the financial information used to produce the general-purpose financial statements, not on CODM-specific measures.
- There are three disclosure areas: products and services, geographic areas, and major customers.
- They apply to entities with publicly traded instruments or in the process of issuing them. Nonpublic entities are not required to apply either standard.

**Concrete Example**

A beverage company has one reportable segment, so its segment note contains no product or geographic breakdown. The entity-wide paragraphs still require it to disclose revenue by product group, revenue and long-lived assets by country, and any customer providing 10% or more of revenue.

### Overview of the Four Disclosures

| Disclosure | What is reported | Governing paragraphs (IFRS 8 / ASC 280) |
| --- | --- | --- |
| Products and services | External revenue for each product or service, or each group of similar products and services | IFRS 8.32 / ASC 280-10-50-40 |
| Geographic revenue | External revenue attributed to the country of domicile and to all foreign countries in total, with material individual foreign countries shown separately | IFRS 8.33(a) / ASC 280-10-50-41(a) |
| Geographic non-current assets | Non-current (long-lived) assets located in the country of domicile and in all foreign countries in total, with material individual foreign countries shown separately | IFRS 8.33(b) / ASC 280-10-50-41(b) |
| Major customers | The fact that one or more customers each account for 10% or more of revenue, the revenue from each, and the segment(s) reporting it | IFRS 8.34 / ASC 280-10-50-42 |

### Decision Flow

```mermaid
flowchart TD
    A["Entity within scope of IFRS 8 or ASC 280"] --> B{"Is revenue by product or service already given in segment information?"}
    B -- "Yes" --> B1["No separate product disclosure needed"]
    B -- "No" --> B2["Disclose external revenue by product or service group, unless impracticable or cost excessive"]
    A --> C{"Is revenue by country already given in segment information?"}
    C -- "Yes" --> C1["No separate geographic revenue disclosure needed"]
    C -- "No" --> C2["Disclose domestic, material foreign countries, and all other foreign countries"]
    A --> D{"Are long-lived assets by country already given?"}
    D -- "Yes" --> D1["No separate asset disclosure needed"]
    D -- "No" --> D2["Disclose eligible non-current assets by domestic and foreign location"]
    A --> E{"Does any single customer provide 10 percent or more of revenue?"}
    E -- "Yes" --> E1["Disclose the fact, the revenue from each such customer, and the reporting segment or segments"]
    E -- "No" --> E2["No major customer disclosure"]
    B2 --> F["State the basis of attributing revenue to countries and reconcile totals to consolidated amounts"]
    C2 --> F
    D2 --> F
```

### Disclosure 1: Products and Services

#### Requirement

Report **external** revenue for each product and service, or each group of similar products and services.

- The amounts are based on the financial information used to produce the financial statements.
- Under IFRS 8.32, the disclosure may be omitted if the necessary information is **not available and the cost to develop it would be excessive**, and that fact is disclosed.
- Under ASC 280-10-50-40, the disclosure may be omitted if it is **impracticable**, and that fact is disclosed.

#### Judgment: Grouping Similar Products and Services

Neither standard defines "similar" for this purpose. [Inference] Practice commonly applies the same kinds of indicators used when assessing the nature of products in segment aggregation, such as the nature of the product, the production process, the customer class, and the distribution method.

**Key Points**

- Groupings should be stable over time. Changing the grouping obscures trends.
- Groupings should be fine enough to be informative. A single group called "products" defeats the purpose.
- The total across groups must equal consolidated revenue from external customers.

### Disclosure 2: Geographic Information

#### Revenue

Report external revenue, with these three levels:

1. Revenue attributed to the **country of domicile**.
2. Revenue attributed to **all foreign countries in total**.
3. Revenue attributed to an **individual foreign country** if it is material, shown separately.

The entity must disclose the **basis for attributing revenue** to individual countries. The entity may also provide subtotals for groups of countries, such as regions.

**Key Points**

- Neither standard prescribes the basis. Common choices are the location of the customer, the location of the selling entity, and the location of the delivery. [Inference] Customer location is widely used in practice, but this is an observed pattern and not a requirement.
- "Material" has no numerical definition. It is a judgment tied to the needs of financial statement users.
- The basis should be applied consistently from period to period, and a change should be disclosed and explained.

#### Non-Current (Long-Lived) Assets

Report non-current assets, with the same three levels (domicile, all foreign in total, and material individual foreign countries). The assets are located where they are physically situated or, for intangible assets, where they are allocated. The standards exclude certain asset classes.

| Excluded from the geographic asset measure | IFRS 8.33(b) | ASC 280-10-50-41(b) |
| --- | --- | --- |
| Financial instruments | Excluded | Excluded |
| Deferred tax assets | Excluded | Excluded |
| Post-employment benefit assets | Excluded | Not listed. Long-lived assets other than the items below |
| Rights arising under insurance contracts | Excluded | Not listed |
| Long-term customer relationships of a financial institution | Not listed | Excluded |
| Mortgage and other servicing rights | Not listed | Excluded |
| Deferred policy acquisition costs | Not listed | Excluded |

Typical included items are property, plant and equipment, investment property, right-of-use assets, goodwill, and other intangible assets. [Inference] Treatment of goodwill, intangible assets with no physical location, and equity-method investments varies in practice, since the standards say little about locating them. Entities typically disclose their location policy.

#### Example of the Attribution Basis Disclosure

"Revenue is attributed to countries based on the location of the customer's billing address. Non-current assets are attributed based on the physical location of the asset, and goodwill is attributed based on the location of the acquired business."

### Disclosure 3: Major Customers

#### Requirement (IFRS 8.34; ASC 280-10-50-42)

If revenue from transactions with a **single external customer** is **10% or more** of the entity's revenue, disclose:

- The **fact** that this concentration exists.
- The **total amount** of revenue from each such customer.
- The **segment or segments** reporting that revenue.

The entity is **not** required to disclose the identity of the customer or the amount of revenue that each segment reports from that customer.

#### Determining Who Is "A Single Customer"

| Situation | Treatment |
| --- | --- |
| Group of entities known to the reporting entity to be under common control | A single customer |
| National government and entities known to be controlled by it (IFRS 8.34) | A single customer. Each distinct government (national, state, provincial, local, or foreign) is considered separately |
| Federal, state, local, or foreign government (ASC 280-10-50-42) | Each is a single customer |
| Distributor and its end customers | Generally the distributor is the customer, because it is the party the entity transacts with. [Inference] Judgment may be needed if the entity knows the sales are in substance with a single end party |

[Unverified] The ASC wording refers to each government level as a single customer. Whether government-controlled corporations are aggregated under ASC 280 in the same way as under IFRS 8.34 should be confirmed against the codification text.

**Key Points**

- The test is "10% **or more**," so exactly 10% triggers disclosure.
- The denominator is total entity revenue, which equals consolidated revenue.
- Several customers that individually fall below 10% can cross the threshold if they are under common control.
- The disclosure is required even if the entity has only one segment.

### Basis of Preparation

- Amounts are based on the financial information used to produce the general-purpose financial statements, so they should reconcile to the consolidated statements without CODM-specific adjustments.
- If the information is not available and the effort is impracticable or excessive, the entity states that fact instead.
- If the segment note already contains the product, geographic, or customer information, the entity-wide paragraphs do not require repetition.

### Worked Example 1: Single-Segment Entity

Harbor Beverages (USD millions) has one reportable segment, domiciled in the United States. Consolidated revenue is 600.

**Products and services**

| Product group | External revenue | Share |
| --- | --- | --- |
| Bottled water | 270 | 45% |
| Soft drinks | 210 | 35% |
| Juices | 120 | 20% |
| **Total** | **600** | **100%** |

**Geographic information**

| Location | Revenue | Share | Long-lived assets | Share |
| --- | --- | --- | --- | --- |
| United States (domicile) | 360 | 60% | 410 | 82% |
| Canada (material foreign country) | 90 | 15% | 55 | 11% |
| All other foreign countries | 150 | 25% | 35 | 7% |
| **Total** | **600** | **100%** | **500** | **100%** |

The foreign total can be shown as a subtotal: revenue of $90 + 150 = 240$ and long-lived assets of $55 + 35 = 90$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 215" role="img" aria-label="Geographic revenue and asset distribution">
<text x="340" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Revenue vs Long-Lived Assets by Location (svg_diagram)</text>
<text x="10" y="73" font-size="12" fill="currentColor">Revenue: 600</text>
<rect x="160" y="50" width="300" height="36" fill="#4a90d9" />
<rect x="460" y="50" width="75" height="36" fill="#e0a030" />
<rect x="535" y="50" width="125" height="36" fill="#999999" />
<text x="310" y="73" text-anchor="middle" font-size="12" fill="#ffffff">US 60%</text>
<text x="497" y="73" text-anchor="middle" font-size="12" fill="#000000">CA 15%</text>
<text x="597" y="73" text-anchor="middle" font-size="12" fill="#000000">Other 25%</text>
<text x="10" y="133" font-size="12" fill="currentColor">Assets: 500</text>
<rect x="160" y="110" width="410" height="36" fill="#4a90d9" />
<rect x="570" y="110" width="55" height="36" fill="#e0a030" />
<rect x="625" y="110" width="35" height="36" fill="#999999" />
<text x="365" y="133" text-anchor="middle" font-size="12" fill="#ffffff">US 82%</text>
<text x="597" y="133" text-anchor="middle" font-size="11" fill="#000000">11%</text>
<text x="642" y="133" text-anchor="middle" font-size="10" fill="#000000">7%</text>
<text x="340" y="190" text-anchor="middle" font-size="11" fill="currentColor">Blue = United States (domicile); orange = Canada; gray = all other foreign countries (USD millions)</text>
</svg>

**Major customers**

| Customer | Revenue | Share of 600 | 10% or more? |
| --- | --- | --- | --- |
| Customer A | 78 | 13.0% | Yes |
| Customer B | 54 | 9.0% | No |
| Retailers C1, C2, C3 (under common control) | $22 + 19 + 21 = 62$ | 10.3% | Yes, as a single customer |

The three retailers are each below 4% of revenue ($22/600 = 3.7\%$, $19/600 = 3.2\%$, $21/600 = 3.5\%$). Because they are under common control, they are a single customer at 10.3%.

**Output (disclosure wording)**

"Revenue from two customers represented 13% (USD 78 million) and 10% (USD 62 million) of total revenue. This revenue is reported in the Beverages segment."

### Worked Example 2: Government Customers and the 10% Test

An entity has total revenue of 1,000 (USD millions) across several segments.

| Customer or group | Revenue | Share |
| --- | --- | --- |
| National Ministry of Defense | 60 | 6.0% |
| National transport agency | 50 | 5.0% |
| Group P (P1 = 40, P2 = 35, P3 = 30, under common control) | 105 | 10.5% |
| Customer Q | 95 | 9.5% |
| City municipality (local government) | 55 | 5.5% |

**Analysis**

- The two national government bodies together are $60 + 50 = 110$, or 11%. Both are part of the same national government, so they are a single customer and the 10% threshold is met.
- Group P is 10.5%, so it is a major customer.
- Customer Q (9.5%) and the municipality (5.5%) are below the threshold. A local government is a separate customer from the national government.
- Two major customers are disclosed, each with its revenue amount and the reporting segment(s). Customer identity is not required.

### Relationship to Other Disclosures

| Related disclosure | How it interacts |
| --- | --- |
| Segment disclosures | Entity-wide items are required only if not already given in the segment note. Segments organized by geography already satisfy part of the geographic requirement, but not necessarily the country of domicile or material-country detail |
| Disaggregation of revenue under IFRS 15 / ASC 606 | These standards require revenue to be disaggregated into categories that show how economic factors affect revenue. The categories may overlap with product and geographic categories, but the requirements and level of detail are separate |
| Concentration disclosures (ASC 275 risks and uncertainties) | Address vulnerability from concentrations, including customers, and cover more than the 10% revenue test |
| Reconciliations | Entity-wide totals must tie to consolidated revenue and to the corresponding balance sheet asset classes |

### Interim and Other Reporting Contexts

- The interim segment paragraphs (IAS 34.16A(g); ASC 280-10-50-32) list the segment items required in interim reports. They do not list the entity-wide disclosures. [Inference] Entity-wide items are therefore generally annual requirements. Confirm against the current standard text.
- When segment structure changes, the underlying product and geographic information is generally unaffected, since it is based on the financial statements and not on the CODM structure. The reallocation of items between categories (for example, regrouping product lines) should still be applied consistently and disclosed.
- A change in the basis of attributing revenue to countries should be disclosed, with comparatives restated where practicable.

### IFRS 8 vs. ASC 280

| Topic | IFRS 8 | ASC 280 |
| --- | --- | --- |
| Applicability | All entities in scope, including single-segment entities | All public entities, including single-segment entities |
| Relief for products and services | Not available and cost excessive | Impracticable |
| Asset measure | Non-current assets, excluding financial instruments, deferred tax assets, post-employment benefit assets, and insurance contract rights | Long-lived assets, excluding financial instruments, long-term customer relationships of a financial institution, mortgage and other servicing rights, deferred policy acquisition costs, and deferred tax assets |
| Major customer threshold | 10% or more of the entity's revenue | 10% or more of revenue |
| Government as single customer | A government and entities known to be controlled by it | Each of the federal, state, local, or foreign government |
| Customer identity | Not required | Not required |
| Basis of attribution of revenue | Must be disclosed | Must be disclosed |
| Subtotals for groups of countries | Permitted | Permitted |

**Conclusion:** the two standards are closely converged. The main differences are the exact list of excluded assets, the wording of the relief from preparing the information, and the government customer rules.

### Forensic Accounting Perspective

Entity-wide disclosures are one of the few places where independent users can test management's segment story, because they are based on financial-statement amounts and not on the CODM's internal measures. The indicators below are analytical heuristics. [Inference] They reflect commonly discussed patterns and do not by themselves prove misreporting.

#### Red Flags and Procedures

| Indicator | What it may signal | Forensic procedure |
| --- | --- | --- |
| Several customers each just under 10% | Sizing or splitting of customers to avoid disclosure | Test for common control through ownership registers, shared addresses, and shared bank accounts, and recompute on a combined basis |
| Revenue attributed to a country by billing or contracting entity rather than customer location | Revenue routed to low-tax or favorable jurisdictions | Compare attribution to ship-to data, export documents, and VAT or sales tax filings |
| Large or growing "all other foreign countries" | Concealment of exposure to high-risk jurisdictions | Obtain the country-level detail and compare to risk factor disclosures |
| Revenue concentrated in a country with few long-lived assets | Possible channel stuffing, round-tripping, or shifting of profits | Compute revenue per unit of long-lived assets by country (below) and compare to peers |
| Change in attribution basis or product grouping | Obscuring adverse trends | Obtain prior-period definitions and recast prior periods on the new basis |
| Undisclosed major customer in the notes but visible in the sales ledger | Omitted or misreported concentration | Run a customer-level revenue summary from the subledger and test the 10% threshold |
| Related-party customers among the largest accounts | Revenue with a non-arm's-length counterparty | Review related-party disclosures and confirm balances and terms with customers |
| Segment note and entity-wide note imply different geographies | Inconsistent identification of where revenue arises | Reconcile each note to the consolidated statements and to MD&A narrative |

#### Analytical Ratios

For customer $k$ with revenue $R_k$ and total revenue $R$:

$$\text{Customer concentration}_k = \frac{R_k}{R}$$

For location $g$, revenue per unit of long-lived assets:

$$\text{Revenue-to-asset ratio}_g = \frac{R_g}{A_g}$$

A Herfindahl-Hirschman-style concentration index on location shares $s_g$ (as fractions):

$$HHI = \sum_g s_g^2$$

**Worked Example: Geographic Analytics for Harbor Beverages**

| Location | Revenue | Long-lived assets | Revenue-to-asset ratio |
| --- | --- | --- | --- |
| United States | 360 | 410 | $360/410 = 0.88$ |
| Canada | 90 | 55 | $90/55 = 1.64$ |
| All other foreign | 150 | 35 | $150/35 = 4.29$ |

$$HHI = 0.60^2 + 0.15^2 + 0.25^2 = 0.36 + 0.0225 + 0.0625 = 0.445$$

**Output**

- Revenue per unit of long-lived assets is nearly five times higher in the "all other foreign" group than in the United States. That may be explained by an export-based model with outsourced production, or it may warrant testing of where revenue is actually earned.
- The index of 0.445 is an upper bound, since the "all other foreign" group likely contains several countries. Splitting that group would lower the index.

**Conclusion:** the numbers raise questions but do not answer them. The next step is to obtain country-level detail for the "all other" group and compare the pattern with distribution and tax structures.

#### Evidence Sources

- Customer-level and country-level revenue reports from the sales subledger.
- Shipping, customs, and export documentation.
- Tax filings by jurisdiction.
- Fixed asset registers with location fields.
- Contracts with the largest customers, including related-party and common-control indicators.
- Risk factor and MD&A discussion of concentration.

### Common Errors

- Omitting entity-wide disclosures because the entity has only one segment.
- Using total revenue including intersegment sales instead of external revenue.
- Testing each customer entity on its own and ignoring common control.
- Treating a government's agencies as separate customers instead of one.
- Failing to state the basis of attributing revenue to countries.
- Including deferred tax assets, financial instruments, or other excluded items in the geographic asset measure.
- Presenting only the domestic and foreign totals when an individual foreign country is material.
- Totals that do not reconcile to consolidated revenue or to the balance sheet asset classes.
- Changing product groupings or the attribution basis without disclosure.
- Disclosing the customer's name or segment split when it is not required, or omitting the reporting segment when it is required.

### Checkpoints

**Checkpoint 1.** An entity has one reportable segment. Is it required to provide entity-wide disclosures?

*Answer:* Yes. The requirements apply to all in-scope entities, including those with a single reportable segment, to the extent the information is not already in the segment note.

**Checkpoint 2.** Consolidated revenue is 480 and one customer provides 48. Is disclosure required?

*Answer:* Yes. $48/480 = 10\%$, and the test is "10% or more."

**Checkpoint 3.** An entity holds property, plant and equipment of 200, deferred tax assets of 30, and financial instruments of 50 across its locations. Which amounts enter the geographic asset measure?

*Answer:* Property, plant and equipment of 200 (plus any other eligible non-current assets). The deferred tax assets and financial instruments are excluded.

**Checkpoint 4.** Two customers under common control purchase 6% and 5% of revenue. Is a major customer disclosure required?

*Answer:* Yes. Under common control they are a single customer at 11%, which is above 10%.

**Checkpoint 5.** Must the entity disclose the name of its 13% customer?

*Answer:* No. It discloses the fact, the revenue amount, and the reporting segment(s), but not the customer's identity.

**Checkpoint 6.** What must the entity say about how it assigned revenue to countries?

*Answer:* It must disclose the basis of attribution, for example customer location.

### Next Steps

Apply the requirements to a set of real filings.

1. Locate the product, geographic, and customer notes and determine which are in the segment note and which are entity-wide.
2. Rebuild the 10% customer test from the customer-level subledger, including common-control groupings.
3. Reconcile geographic revenue and long-lived assets to consolidated amounts.
4. Compute revenue-to-asset ratios and concentration indices by country and compare them with MD&A and risk factors.

**Related Topics**

- Operating segment identification, aggregation, and thresholds
- Segment expense disclosures and reconciliations
- Disaggregation of revenue under IFRS 15 and ASC 606
- Concentrations of risk under ASC 275
- Related-party transactions and disclosures
- Transfer pricing and geographic profit allocation
- Income tax disclosures by jurisdiction (ASU 2023-09)
- Interim financial reporting under IAS 34 and ASC 270
- Forensic analysis of customer and geographic concentration