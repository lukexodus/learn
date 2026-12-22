## Carbon Pricing and Border Carbon Adjustments


### Overview

**Carbon pricing** is a policy approach that puts a monetary cost on greenhouse gas (GHG) emissions, so that the cost of emitting is reflected in production and purchasing decisions. The two main direct instruments are carbon taxes and emissions trading systems (ETS). A **border carbon adjustment (BCA)** extends the carbon cost of a domestic regime to imported goods (and sometimes rebates it on exports), so that products made under weaker or no carbon pricing do not undercut those made under stricter pricing. The European Union's Carbon Border Adjustment Mechanism (CBAM) is the most advanced example.

In a tiered supply chain, a **tier** describes distance from the buyer: Tier 1 suppliers sell directly to the brand owner or importer, Tier 2 suppliers sell to Tier 1, and Tier 3 suppliers (raw materials, precursors, energy) sell to Tier 2. Carbon pricing and BCAs change the architecture of these chains in two ways. First, emissions become a **financial liability** attached to specific goods, so product-level emissions data from Tier 2 and Tier 3 becomes a commercial and compliance asset. Second, the liability often falls on an entity (the importer of record) that does not control the production processes generating the emissions, which makes data flow, contracts, and verification central design concerns.

**Key Points**

- Carbon pricing converts emissions into cost, and BCAs apply that cost to imports so that the carbon price is not avoided by relocating production.
- A BCA charge depends on three inputs: embedded emissions of the good, the carbon price of the importing jurisdiction, and adjustments for free allocation or carbon prices already paid abroad.
- The quality of supplier emissions data directly affects cost, because default values are typically less favorable than verified actual data.
- Importers, manufacturers, and suppliers in non-pricing countries all face obligations or commercial pressure, so compliance cannot sit in one tier alone.
- Rules are changing quickly, so system design should treat regulatory parameters (thresholds, factors, scope lists, dates) as versioned configuration.

### Economic Foundations

#### The Externality and the Price Signal

GHG emissions impose costs on others that the emitter does not bear. A carbon price internalizes part of that cost. In a cap-and-trade system, firms with low marginal abatement cost (MAC) abate more and sell allowances to firms with high MAC. At equilibrium each firm abates until its marginal abatement cost equals the allowance price $P$:

$$MAC_i = P \quad \text{for every firm } i$$

This equalization is what makes market-based pricing cost-effective compared with uniform technology mandates. A carbon tax sets $P$ directly and lets quantity adjust, while an ETS sets the quantity (the cap) and lets $P$ adjust.

The carbon cost of producing one unit of a good with emissions intensity $e$ (tCO2e per unit) is:

$$c_{carbon} = e \cdot P$$

#### Carbon Leakage and Competitiveness

**Carbon leakage** occurs when carbon pricing in one jurisdiction causes emissions to rise elsewhere, through relocation of production, shifts in trade, or changes in fuel demand. A simple leakage rate is:

$$L = \frac{\Delta E_{outside}}{-\Delta E_{inside}}$$

where $\Delta E_{outside}$ is the increase in emissions outside the pricing jurisdiction and $-\Delta E_{inside}$ is the reduction inside. A value of $L = 0.2$ means 20% of the domestic reduction is offset by increases abroad. Leakage depends on trade exposure, emissions intensity, and the ease of shifting production. Policymakers have addressed it through free allocation of allowances to exposed sectors and, increasingly, through BCAs.

**Why BCAs.** Free allocation protects competitiveness but weakens the price signal for the protected producers, since they do not face the full carbon cost. A BCA aims to keep the price signal on the carbon content of the good while leveling the field with foreign competitors. This is why, in the EU, CBAM is designed to replace free allocation gradually.

### Carbon Pricing Instruments

| Instrument | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Carbon tax | Fixed tax per tonne of CO2e on fuels or emissions | Price certainty, simple administration | Emissions outcome uncertain, rate must be adjusted over time |
| Emissions trading system (cap-and-trade) | Cap on emissions, tradable allowances, auction or free allocation | Quantity certainty, cost-effective abatement | Price volatility, design complexity, allocation choices |
| Output-based pricing or intensity standards | Pricing on emissions above a benchmark per unit of output | Protects competitiveness, maintains marginal incentive | Weaker absolute emissions guarantee |
| Crediting mechanisms and offsets | Credits for verified reductions used for compliance or voluntary claims | Flexibility, finance for projects | Integrity, additionality, and permanence concerns |
| Internal carbon pricing | A company applies its own price in investment and procurement decisions | Prepares for regulation, steers capital | Not a legal obligation, effectiveness depends on governance |
| Fuel excise and related levies | Energy taxes with a carbon element | Existing administration | Implicit carbon price varies widely by fuel |

**Design dimensions that matter for supply chains**

- **Point of regulation:** upstream (fuel suppliers), midstream, or downstream (large emitters). It determines who first sees the price and how it passes through.
- **Coverage:** which sectors and gases are priced, and which are excluded.
- **Allocation:** auctioning versus free allocation based on benchmarks, and the phase-out path.
- **Price stability tools:** price floors and ceilings, reserves that absorb or release allowances.
- **Treatment of indirect emissions:** whether electricity-related emissions are priced and how costs pass through to consumers.
- **Linkage and mutual recognition:** whether allowances or prices can be compared across systems.

#### Global Landscape

The World Bank's 2026 State and Trends of Carbon Pricing report provides the following headline picture:

- Governments raised a record USD 107 billion from carbon pricing in 2025, and nearly 30% of global emissions are covered by a direct carbon price across 87 implemented policies. [esgnews](https://esgnews.com/global-carbon-pricing-revenue-hits-record-107-billion-as-coverage-nears-one-third-of-emissions/)
- The average carbon price nearly doubled between 2016 and 2026, to nearly USD 21 per tonne of CO2e, driven largely by higher prices in emissions trading systems. [esgnews](https://esgnews.com/global-carbon-pricing-revenue-hits-record-107-billion-as-coverage-nears-one-third-of-emissions/)
- ETS revenues exceeded USD 80 billion, and carbon taxes generated about USD 27 billion. [carboncredits](https://carboncredits.com/?p=44548)
- Europe and Central Asia accounted for more than 85% of worldwide carbon pricing revenues and recorded the highest average price at about USD 68 per tonne. [h2bulletin](https://h2bulletin.com/?p=20062)
- New carbon taxes or emissions trading systems were introduced in India, Japan, Mauritania, Serbia, and Vietnam. [serrarigroup](https://serrarigroup.com/?p=47188)

Large systems include the EU ETS, the UK ETS, China's national ETS (power sector, with expansion to additional industrial sectors), the Korea ETS, the California-Québec linked system, the Regional Greenhouse Gas Initiative in the northeastern United States, and Canada's industrial pricing regime. [Unverified: sector coverage, price levels, and rules change often, so check current regulator publications.]

**Key Points**

- Price levels differ by an order of magnitude across jurisdictions, which is the economic basis of border adjustment.
- The same product can face very different carbon costs depending on where each production step occurs, and tiered chains can span several pricing regimes.
- ETS revenues and coverage are growing faster than carbon taxes, so BCAs linked to ETS prices are likely to be the more common design.

### Embedded Emissions Accounting

BCAs rely on measuring the **embedded emissions** of a traded good: the GHG emissions released in producing it, measured in tonnes of CO2e per tonne of product.

#### System Boundary and Emission Types

- **Direct emissions:** from the production process and on-site fuel combustion (GHG Protocol Scope 1 equivalent).
- **Indirect emissions:** from purchased electricity, steam, or heat used in production (Scope 2 equivalent). Some BCAs include these for certain sectors, and others exclude them at launch.
- **Precursor emissions:** emissions embedded in materials used to make the good (for example, pig iron or clinker used in downstream steel or cement products). BCAs typically add precursor emissions to those from the final production step.
- **Scope 3 upstream emissions** beyond defined precursors (such as extraction of raw materials or transport) are generally outside the current border adjustment scope. [Unverified: scope rules differ by jurisdiction and are evolving.]

The specific embedded emissions intensity of a product can be expressed as:

$$E = \frac{\sum_i A_i \cdot EF_i + \sum_j Q_j \cdot E_j}{Q}$$

where $A_i$ is the activity data (fuel, electricity, process input) with emission factor $EF_i$, $Q_j$ is the quantity of precursor $j$ with embedded intensity $E_j$, and $Q$ is the quantity of product. This is a recursive structure: each precursor's intensity is itself computed this way at its producer, which is why multi-tier data exchange is necessary.

#### Data Hierarchy

1. **Actual installation-specific data**, monitored and reported under a monitoring plan and verified by an accredited verifier.
2. **Default values** published by the regulator for products and origins, often with a mark-up to discourage reliance on defaults.
3. **Industry averages or proxies**, used only for estimation and internal planning.

Relevant standards include the GHG Protocol corporate and product standards, ISO 14064 (organization-level quantification and verification), and ISO 14067 (product carbon footprint). BCAs usually define their own methodology rules, which may differ from voluntary standards, so a supplier's existing footprint may need to be recalculated for border adjustment purposes.

### Border Carbon Adjustment Design

#### Charge Structure

A general form of the border adjustment charge for a quantity $Q$ of a good is:

$$C_{BCA} = \max\left(Q\left[(E - F)\,P - \delta\right],\ 0\right)$$

Where $E$ is embedded emissions intensity (tCO2e per tonne), $F$ is the free allocation adjustment (the amount of emissions per tonne for which domestic producers receive free allowances), $P$ is the carbon price of the importing jurisdiction, and $\delta$ is a deduction for carbon price effectively paid in the country of origin, expressed per tonne of product. Specific regimes define each term precisely and may include additional adjustments.

#### Design Choices

| Dimension | Options | Implications |
| --- | --- | --- |
| Mechanism | Certificate surrender linked to the ETS, tax-like levy, import fee | Certificates link directly to the domestic price, taxes are easier to administer |
| Scope of goods | Basic materials only, or downstream goods as well | Downstream goods are more exposed to circumvention but harder to measure |
| Emissions scope | Direct only, direct plus indirect, precursors | Wider scope increases data burden and cost |
| Default values | Published values with or without mark-up | Mark-ups push suppliers to provide actual data |
| Free allocation | Parallel to the BCA or phased out as the BCA phases in | Avoids double protection |
| Foreign carbon price | Full, partial, or no deduction | Creates incentives for trading partners to price carbon |
| Export treatment | Rebate on exports or none | Rebates raise legal and political questions |
| Revenue | General budget, climate finance, support for affected sectors | Affects political acceptability and trade relations |
| Thresholds | De minimis by value or by mass | Affects administrative burden and coverage |
| Anti-circumvention | Scope extension, evidence powers, scrap treatment | Reduces resource shuffling and minor processing |

#### Trade Law and Political Economy

BCAs raise issues under World Trade Organization rules: non-discrimination between domestic and foreign products, treatment of like products across different production methods, the environmental exceptions in GATT Article XX, and the principle of common but differentiated responsibilities in climate agreements. Many exporting countries have objected to the EU CBAM, and some are building domestic carbon pricing so that revenue stays at home rather than being paid to the EU. [Inference: legal and diplomatic outcomes remain uncertain, so exposure estimates should include scenario ranges.]

### EU CBAM

#### Legal Basis and Phases

The EU CBAM is established by Regulation (EU) 2023/956. It had a transitional reporting phase (2023 to 2025) and a definitive phase from 2026. It covers imports of cement, iron and steel, aluminium, fertilisers, hydrogen, and electricity, along with certain downstream goods defined by customs commodity codes.

- Since 1 January 2026 the mechanism has been in its definitive phase, under which importers must account for the financial liability of embedded emissions by surrendering CBAM certificates. [anthesisgroup](https://www.anthesisgroup.com/regulations/carbon-border-adjustment-mechanism-cbam/)
- The Omnibus simplification (Regulation (EU) 2025/2083) was adopted on 8 October 2025. It replaced the earlier value-based exemption of EUR 150 per consignment with a single mass-based threshold of 50 tonnes per importer per year. [mondaq](https://www.mondaq.com/climate-change/1858986/eus-cbam-downstream-extension-and-anti-circumvention-amendments-the-road-to-trilogue)[cargolinked](https://cargolinked.com/guides/cbam-definitive-period-2026-importer-guide)
- The 50-tonne de minimis covers all CBAM goods except hydrogen and electricity. If the threshold is exceeded at any point in the year, all imports for that calendar year become subject to CBAM obligations. [gov](https://climateaction.gov.mt/cbam/)[bsigroup](https://www.bsigroup.com/en-GB/insights-and-media/insights/blogs/preparing-for-eu-cbam-the-20262027-transition-explained)
- From 1 January 2026, only authorised CBAM declarants may import in-scope goods. The application deadline for authorised declarant status was 31 March 2026. [cms](https://cms.law/en/esp/legal-updates/eu-cbam-what-s-new-and-what-s-next)[mondaq](https://www.mondaq.com/corporate-and-company-law/1767870/what-the-declarant-deadline-means-for-businesses-importing-into-the-eu)

#### Timeline for Certificates and Declarations

- Sales of CBAM certificates were postponed to 1 February 2027. [cms](https://cms.law/en/aut/legal-updates/eu-cbam-what-s-new-and-what-s-next)
- The certificate price is calculated from the EU ETS auction price, as a quarterly average in 2026 and a weekly average from 2027. [europa](https://taxation-customs.ec.europa.eu/carbon-border-adjustment-mechanism/cbam-definitive-regime_en?prefLang=pl)
- The first annual CBAM declaration, covering 2026, is due on 30 September 2027, together with the surrender of certificates for 2026 emissions. [gov](https://climateaction.gov.mt/cbam/)
- Authorised declarants must hold certificates covering 50% of the embedded emissions of goods imported since the start of the year at each quarter end, reduced from an earlier proposal of 80%. This quarterly requirement applies from 2027. [cms](https://cms.law/en/gbr/legal-updates/eu-cbam-what-s-new-and-what-s-next)[gov](https://climateaction.gov.mt/cbam/)
- Paying a penalty does not remove the obligation to surrender the missing certificates. [anthesisgroup](https://www.anthesisgroup.com/regulations-hub/carbon-border-adjustment-mechanism/)
- Because the financial liability accrues from 2026 while cash settlement starts in 2027, finance teams are advised to reflect the liability in 2026 accounts. [Inference: accounting treatment depends on the applicable standards and auditor views, so it should be confirmed with finance and audit.] [cargolinked](https://cargolinked.com/guides/cbam-definitive-period-2026-importer-guide)

#### Free Allocation Phase-Out and the CBAM Factor

CBAM replaces free allocation gradually. A CBAM factor, representing the share of the carbon cost applied at the border, rises over time as the free allocation share falls. The scheduled factor path is 2.5% in 2026, 5% in 2027, 10% in 2028, 22.5% in 2029, 48.5% in 2030, 61% in 2031, 73.5% in 2032, 86% in 2033, and 100% from 2034. [Unverified: confirm against the current text of the regulation, since amendments could change the schedule.] The free allocation adjustment for a product with benchmark $B$ in year $t$ is approximately:

$$F_t = B \cdot (1 - f_t)$$

where $f_t$ is the CBAM factor. If the embedded emissions equal the benchmark, the chargeable emissions in year $t$ are $f_t \cdot B$, so the cost rises as $f_t$ rises. Emissions above the benchmark are charged in full.

#### Emissions Data, Verification, and Defaults

- Where verified data is unavailable, default values apply, which increases CBAM costs and directly affects supplier competitiveness. [bsigroup](https://www.bsigroup.com/en-GB/insights-and-media/insights/blogs/preparing-for-eu-cbam-the-20262027-transition-explained)
- Under the definitive period, emissions reporting relies on actual data verified by an accredited verifier, where actual values are used. [cargolinked](https://cargolinked.com/guides/cbam-definitive-period-2026-importer-guide)
- Default values are published by the Commission and are intended to be less favorable than typical actual values, with a mark-up that increases over time. [Unverified: confirm current mark-up percentages and default tables in the Commission's published values.]
- Importers can deduct a carbon price effectively paid in the country of origin, subject to evidence and verification rules.

#### Downstream Extension Proposal

- On 17 December 2025 the Commission proposed amending the CBAM Regulation to extend it to downstream goods and strengthen anti-circumvention measures. [mondaq](https://www.mondaq.com/climate-change/1858986/eus-cbam-downstream-extension-and-anti-circumvention-amendments-the-road-to-trilogue)
- The proposal adds 180 downstream products with high carbon leakage risk and a high steel or aluminium content, around 79% on average. [europa](https://eprs.europarl.europa.eu/contents/publications/EPRS/2026/07/EPRS_BRI(2026)789314.html)
- For downstream goods, emissions would be attributed only to the steel or aluminium precursors, not to downstream fabrication or assembly. [mondaq](https://www.mondaq.com/unitedstates/international-trade-investment/1724540/eu-carbon-border-adjustment-mechanism-financial-obligations-commence-amid-proposed-scope-expansion-to-include-new-downstream-products)
- The proposal also treats pre-consumer steel and aluminium scrap as CBAM precursors and gives authorities powers to require additional evidence where there is risk of circumvention. [natlawreview](https://natlawreview.com/article/carbon-border-adjustment-mechanism-cbam-adoption-operational-rules-and-proposal)
- The Council's negotiating mandate covers about 200 downstream product types, while Parliament's position extends to 457. [mondaq](https://www.mondaq.com/climate-change/1858986/eus-cbam-downstream-extension-and-anti-circumvention-amendments-the-road-to-trilogue)
- The proposed changes are intended to take effect from 2028. [opis](https://www.opis.com/?p=38834)
- The package includes a proposed temporary decarbonisation fund estimated at EUR 600 million. [tankstorage](https://tankstorage.com/news/eu-strengthens-cbam-rules/)

[Unverified: the legislative process was ongoing in the sources reviewed, so check whether a final text has been adopted and what scope and dates apply.]

### UK CBAM

- The UK CBAM starts on 1 January 2027 and applies to goods from the aluminium, cement, fertiliser, hydrogen, and iron and steel sectors. [cms](https://cms.law/en/chl/legal-updates/the-road-to-a-uk-cbam-various-new-developments-just-announced-including-proposed-new-uk-cbam-implementing-legislation-and-public-consultation)
- Electricity is not covered, which is the main sector difference from the EU regime. [onestopesg](https://onestopesg.com/esg-resources/article/uk-cbam-2027-readiness)
- The primary legislation is in Schedule 17 to the Finance Act 2026, and the UK charge starts without a transitional phase in which only reporting applies. [onestopesg](https://onestopesg.com/esg-resources/uk-cbam-2027-readiness)
- The registration threshold is a value of GBP 50,000, tested both by looking back over the previous 12 months and by looking forward over the next 30 days. The same shipment can therefore fall in scope in one jurisdiction and out of scope in the other, since the EU uses a mass threshold. [onestopesg](https://onestopesg.com/esg-resources/uk-cbam-2027-readiness)[paulhastings](https://www.paulhastings.com/thought-leadership/uk-cbam-classification-thresholds-and-divergence-from-the-eu)
- Inclusion of indirect emissions has been delayed until 2029, and glass and ceramics were removed from the initial scope. [gov.uk](https://www.gov.uk/government/publications/factsheet-carbon-border-adjustment-mechanism-cbam/factsheet-carbon-border-adjustment-mechanism)
- Transitional provisions apply to the first period, with registration opening by 1 January 2028 and a deadline of 31 January 2028 for those reaching the threshold during 2027. [Unverified: dates, rates, and administrative rules continue to be refined through secondary legislation.] [cliffordchance](https://www.cliffordchance.com/content/dam/cliffordchance/briefings/2026/09/2026-UK-CBAM-primer.pdf)
- Records must be kept for six years, including evidence for goods treated as out of scope. [onestopesg](https://onestopesg.com/esg-resources/uk-cbam-2027-readiness)

**Key Points**

- A trader importing into both the EU and the UK needs two scope tests (mass and value), two data sets (including different treatment of indirect emissions), and two reporting calendars.
- Using different thresholds means that consignment-level classification must be recorded for each jurisdiction separately.

### Other Jurisdictions and Emerging Approaches

- **United States:** bills proposing a carbon fee on imports have been introduced in Congress, but none had been enacted in the sources and knowledge available. [Unverified: confirm current status.]
- **Canada, Australia, Japan, and others:** several governments have studied or consulted on border adjustments or equivalent measures. [Unverified: policy positions change.]
- **Exporting countries:** many are developing domestic ETS or carbon taxes, in part so that carbon cost is collected domestically and can be deducted at the EU border. Examples include recent introductions in India, Japan, and Vietnam noted in the World Bank report.
- **Climate clubs and mutual recognition:** proposals exist for groups of countries to harmonize carbon pricing or to recognize each other's systems.

Suppliers in any of these countries should expect that buyers in border-adjusted markets will ask for product-level emissions data, regardless of whether their own country has a carbon price.

### Tiered Supply Chain Architecture for Carbon Pricing Exposure

Embedded emissions originate mostly at Tier 2 (production installations) and Tier 3 (precursors and energy), while liability sits with the importer of record in the pricing jurisdiction. The architecture must carry accurate data across the customs border and bind it to specific shipments.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" role="img" aria-label="Carbon data and liability flow across tiers and the border (svg_diagram)">
<title>Carbon Data and Liability Flow Across Tiers and the Border (svg_diagram)</title>
<rect x="0" y="0" width="900" height="410" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Carbon Data and Liability Flow Across Tiers and the Border (svg_diagram)</text>
<text x="440" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Customs border</text>
<line x1="440" y1="64" x2="440" y2="360" stroke="#666666" stroke-width="2" stroke-dasharray="8 6" />
<rect x="40" y="70" width="170" height="70" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="125" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Tier 3</text>
<text x="125" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Precursor producers</text>
<rect x="250" y="70" width="170" height="70" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="335" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Tier 2</text>
<text x="335" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Production installation</text>
<rect x="460" y="70" width="170" height="70" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="545" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Importer of record</text>
<text x="545" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Authorised declarant</text>
<rect x="670" y="70" width="170" height="70" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="755" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Downstream buyer</text>
<text x="755" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Brand or manufacturer</text>
<line x1="212" y1="105" x2="248" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrowR)" />
<line x1="422" y1="105" x2="458" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrowR)" />
<line x1="632" y1="105" x2="668" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrowR)" />
<rect x="40" y="170" width="170" height="55" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="125" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Precursor emissions</text>
<text x="125" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">factors and quantities</text>
<rect x="250" y="170" width="170" height="55" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="335" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Installation emissions</text>
<text x="335" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">report (actual data)</text>
<rect x="460" y="170" width="170" height="55" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="545" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Customs declaration</text>
<text x="545" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">code, mass, origin</text>
<rect x="670" y="170" width="170" height="55" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="755" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Cost pass-through and</text>
<text x="755" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">product carbon data</text>
<line x1="212" y1="197" x2="248" y2="197" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowR)" />
<line x1="422" y1="197" x2="458" y2="197" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowR)" />
<line x1="632" y1="197" x2="668" y2="197" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowR)" />
<rect x="250" y="265" width="170" height="55" rx="8" fill="#e0f2f7" stroke="#333333" />
<text x="335" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Accredited verifier</text>
<text x="335" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Verification report</text>
<line x1="335" y1="263" x2="335" y2="227" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowR)" />
<rect x="460" y="265" width="380" height="75" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="650" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Registry and national authority</text>
<text x="650" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Certificate purchase, annual declaration, surrender</text>
<line x1="545" y1="227" x2="545" y2="263" stroke="#333333" stroke-width="2" marker-end="url(#arrowR)" />

<text x="450" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Emissions data originate at Tiers 2 and 3, but the financial liability sits with the importer.</text>

<text x="450" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Solid arrows: goods. Dashed arrows: data and evidence.</text>

</svg>

#### Responsibilities by Tier

| Tier | Typical carbon-related role | Key outputs |
| --- | --- | --- |
| Brand owner or downstream manufacturer | Procurement terms, cost allocation, supplier engagement, own-scope compliance if it is the importer | Supplier requirements, carbon cost model, product carbon data |
| Importer of record or customs representative | Authorised declarant status, customs declarations, certificate purchase, annual declaration | Declarations, certificate holdings, evidence file |
| Tier 1 (traders, converters) | Transfers goods and data without losing origin and batch linkage | Batch-level data, origin evidence |
| Tier 2 (production installations) | Monitors and reports installation emissions, arranges verification, tracks carbon price paid | Emissions report, verification report, carbon price evidence |
| Tier 3 (precursors, energy) | Supplies precursor emissions intensity and energy emission factors | Precursor emissions data, electricity factors |

#### Reference Data Model

```plaintext
Installation
  ├── installation_id, operator, country, production routes
  ├── MonitoringPlan (methodology, boundaries, version)
  └── EmissionsReport (period, direct_tCO2e, indirect_tCO2e, precursor inputs, verification_status)

Product (CN code)
  ├── cn_code, description, cbam_sector
  └── BenchmarkAndDefaults (year, benchmark, default value, mark-up)

Shipment
  ├── shipment_id, importer_id, installation_id, cn_code, net_mass_t, country_of_origin, customs_ref
  ├── embedded_emissions_tCO2e_per_t (actual | default), data_source_flag
  ├── carbon_price_paid_evidence_ref
  └── jurisdiction_flags (EU_in_scope, UK_in_scope)

Liability
  ├── period, jurisdiction, certificates_required, estimated_cost, price_assumption
  └── ThresholdTracker (cumulative mass or value per importer per jurisdiction)
```

#### Illustrative Supplier Emissions Submission

```json
{
  "installationId": "INST-TR-0042",
  "reportingPeriod": { "from": "2026-01-01", "to": "2026-12-31" },
  "product": { "cnCode": "7214.99", "description": "Steel bars", "sector": "iron_and_steel" },
  "production": { "quantityTonnes": 85000.0, "route": "scrap_EAF" },
  "emissions": {
    "directTCO2e": 31000.0,
    "indirectTCO2e": 24000.0,
    "precursorTCO2e": 12000.0
  },
  "embeddedIntensityTCO2ePerTonne": { "direct": 0.365, "indirect": 0.282, "precursors": 0.141 },
  "carbonPricePaid": { "currency": "EUR", "amountPerTCO2e": 15.0, "evidenceRef": "DOC-8814" },
  "verification": { "verifier": "Accredited body", "status": "verified", "reportRef": "VER-2027-031" }
}
```

[Illustrative record and values. Real submissions follow the templates and methodologies defined by the regulator.]

#### Contract Clause Template

```yaml
carbon_pricing_clauses:
  data_obligations:
    supplier_provides: [installation_id, embedded_emissions_actual, monitoring_methodology, verification_report]
    delivery_timing_days_after_period_end: 30
    format: "regulator_template_or_agreed_api"
  warranties:
    data_accuracy: true
    notify_of_changes_in_production_route_days: 15
  audit_rights:
    importer_or_nominated_verifier: true
  cost_allocation:
    basis: "actual_data_costs_borne_by_importer; default_value_surcharge_borne_by_supplier"
    price_reference: "average_ets_auction_price_published_by_authority"
    adjustment_mechanism: "quarterly_review"
  carbon_price_paid_abroad:
    supplier_provides_evidence: true
    benefit_sharing: "pro_rata_to_deduction_obtained"
  breach_remedies: [price_reduction, volume_reallocation, termination_after_cure_period]
```

### Calculating Border Carbon Exposure

#### Liability Calculation

For a given year $t$, the net chargeable emissions per tonne are

$$N_t = \max\left(E - B\,(1 - f_t),\ 0\right)$$

and the certificates required for quantity $Q$ are $Q \cdot N_t$. The cost before deductions is $Q \cdot N_t \cdot P$, and the deduction for carbon price paid abroad is applied as a euro amount, with the net cost floored at zero.

**Example (illustrative values):** Import $Q = 1{,}000$ t of steel, actual $E = 2.0$ tCO2e/t, benchmark $B = 1.5$ tCO2e/t, certificate price $P = €75$/tCO2e (within the range of EUR 75 to 80 reported by one importer guide), and carbon price paid abroad of €15/tCO2e on 2.0 tCO2e/t, which equals €30/t or €30,000 for 1,000 t. [Illustrative; the legal calculation has additional rules.]

```python
CBAM_FACTOR = {
    2026: 0.025, 2027: 0.05, 2028: 0.10, 2029: 0.225, 2030: 0.485,
    2031: 0.61, 2032: 0.735, 2033: 0.86, 2034: 1.0,
}

def certificates_required(qty_t, embedded_per_t, benchmark_per_t, year):
    factor = CBAM_FACTOR[year]
    free_alloc_adjustment = benchmark_per_t * (1 - factor)
    net_per_t = max(embedded_per_t - free_alloc_adjustment, 0.0)
    return qty_t * net_per_t

def net_cost_eur(certs, price_eur, carbon_price_paid_eur=0.0):
    gross = certs * price_eur
    return max(gross - carbon_price_paid_eur, 0.0)

qty, actual, default_val, bench, price = 1000, 2.0, 2.6, 1.5, 75.0
deduction = 30000.0

for year in (2026, 2030):
    certs = certificates_required(qty, actual, bench, year)
    gross = certs * price
    net = net_cost_eur(certs, price, deduction)
    print(f"year={year} certs={certs:.2f} cost_eur={gross:.2f} net_of_deduction={net:.2f}")

d_certs = certificates_required(qty, default_val, bench, 2026)
print(f"default_case_2026 certs={d_certs:.2f} cost_eur={d_certs * price:.2f}")
```

**Output**

```plaintext
year=2026 certs=537.50 cost_eur=40312.50 net_of_deduction=10312.50
year=2030 certs=1227.50 cost_eur=92062.50 net_of_deduction=62062.50
default_case_2026 certs=1137.50 cost_eur=85312.50
```

**Interpretation**

- The cost for the same goods rises from about €40,313 in 2026 to about €92,063 in 2030 as the free allocation adjustment shrinks, with the carbon price held constant.
- Using a default value of 2.6 tCO2e/t instead of the actual 2.0 raises the 2026 cost from €40,312.50 to €85,312.50, a difference of €45,000 per 1,000 t, which equals $(2.6 - 2.0) \times 1{,}000 \times 75$.
- A carbon price paid abroad can reduce the net cost substantially, which is why suppliers in countries with a carbon price have an incentive to document it.

#### Threshold Tracking Query

```sql
SELECT
    importer_id,
    EXTRACT(YEAR FROM import_date) AS import_year,
    SUM(net_mass_t) AS cumulative_mass_t,
    CASE
        WHEN SUM(net_mass_t) >= 50 THEN 'ABOVE_EU_THRESHOLD'
        ELSE 'BELOW_EU_THRESHOLD'
    END AS eu_status
FROM cbam_shipments
WHERE jurisdiction = 'EU'
  AND cn_code NOT IN (SELECT cn_code FROM cbam_threshold_exclusions)
GROUP BY importer_id, EXTRACT(YEAR FROM import_date);
```

The exclusions table holds goods (such as hydrogen and electricity under the EU rules) that are not covered by the de minimis. A parallel query is needed for the UK value-based test.

#### Compliance Workflow

```mermaid
flowchart TD
    A["Classify goods by customs commodity code"] --> B{"In CBAM scope?"}
    B -- "No" --> Z["No CBAM obligation<br/>Keep scope evidence"]
    B -- "Yes" --> C{"Above annual threshold<br/>(or an excluded good such as hydrogen)?"}
    C -- "No" --> Z
    C -- "Yes" --> D["Hold authorised declarant status"]
    D --> E["Collect installation emissions data from suppliers"]
    E --> F{"Verified actual data available?"}
    F -- "Yes" --> G["Use actual embedded emissions"]
    F -- "No" --> H["Use default values"]
    G --> I["Compute chargeable emissions after<br/>free allocation adjustment and carbon price paid"]
    H --> I
    I --> J["Track certificate holding<br/>(50% at quarter end from 2027)"]
    J --> K["Submit annual declaration and surrender certificates"]
```

**Key Points**

- Classification, threshold tracking, and data collection are continuous processes and cannot be delegated to a once-a-year filing exercise.
- The authorised declarant status is a gate on the ability to import in-scope goods above the threshold.
- Evidence retention covers both in-scope and out-of-scope decisions.

### Internal Carbon Pricing and Procurement

An **internal carbon price** is a price a company applies to emissions in its own decisions, even where no law requires it. Common forms are a shadow price (used in investment appraisal without actual cash transfer), an internal fee (charged to business units), and an implicit price (the price implied by what the company already spends on abatement).

Carbon-adjusted cost of a purchased good with price $c$ and emissions intensity $e$:

$$C_{adj} = c + e \cdot P_{int}$$

**Example:** Supplier A sells a material at €1,000/t with 1.8 tCO2e/t. Supplier B sells at €960/t with 2.6 tCO2e/t. At an internal price of €100/tCO2e:

- Supplier A: $1{,}000 + 1.8 \times 100 = €1{,}180$ per tonne.
- Supplier B: $960 + 2.6 \times 100 = €1{,}220$ per tonne.

Supplier A is cheaper on a carbon-adjusted basis. The break-even internal price is where the two costs are equal:

$$P^{*} = \frac{960 - 1{,}000}{1.8 - 2.6} = \frac{-40}{-0.8} = 50$$

At any internal price above €50/tCO2e, Supplier A is preferred. A real border adjustment adds a legal liability on top of any internal price when the goods enter a regulated market.

**Design points for internal carbon pricing**

- Set the price with reference to expected regulatory prices, abatement costs, or social cost of carbon estimates, and publish the method.
- Define what the price applies to (capital projects, procurement, product pricing, or all of these).
- Decide how revenue from internal fees is used (low-carbon projects, supplier support).
- Apply the same price to comparable decisions, and revisit it on a schedule.

### Strategic Responses and Risk Management

| Response | Description | Considerations |
| --- | --- | --- |
| Improve data quality | Obtain verified actual installation data from suppliers | Lowers cost compared with default values, requires supplier engagement and verification cost |
| Shift sourcing | Move volume to lower-intensity or domestic producers | May change price, lead time, and availability, and can trigger trade diversion (resource shuffling) |
| Co-invest in decarbonization | Finance supplier abatement (electrification, scrap use, cleaner precursors) | Long-term, needs contractual protection for investment, additionality, and claims rules |
| Pass-through pricing | Reflect carbon cost in selling prices with formulas | Competitive pressure, contract renegotiation, transparency needs |
| Hedging price exposure | Use futures or forward contracts linked to allowance prices | The certificate price follows ETS auction averages, so hedges may track exposure but not perfectly. [Inference] |
| Product redesign | Reduce material intensity or switch materials | May affect performance and other environmental impacts |
| Document foreign carbon prices | Collect evidence of carbon price paid in origin countries | Can reduce border charges, requires verification and consistent rules |
| Scenario planning | Model price, scope, and benchmark changes | Regulatory parameters are still moving, so ranges are more useful than point estimates |

**Governance elements**

- A cross-functional team spanning customs and trade, procurement, finance, sustainability, and legal.
- A regulatory change log that feeds updates to scope lists, thresholds, factors, and defaults.
- Assurance over supplier data, including sampling, verification report review, and supplier audits.
- Documented decisions on classification and exemptions, retained for the required period.

**Cost exposure management cycle**

```mermaid
flowchart LR
    A["Measure<br/>Shipments, CN codes, supplier data"] --> B["Model<br/>Cost under actual vs default data, price scenarios"]
    B --> C["Engage<br/>Suppliers, customers, verifiers"]
    C --> D["Act<br/>Source shift, supplier projects, contracts"]
    D --> E["Verify and report<br/>Declarations, certificates, evidence"]
    E --> A
```

### Worked Example: Multi-Tier Steel Supply

A European machinery maker imports 5,000 t of steel bars per year into the EU through its own importer entity, which is an authorised declarant. The benchmark is $B = 1.5$ tCO2e/t, the certificate price is €75/tCO2e, and the year is 2026 with $f = 2.5\%$, so the free allocation adjustment is $1.5 \times 0.975 = 1.4625$ tCO2e/t.

1. **Supplier mapping:** Supplier X (3,000 t) is a non-EU electric arc furnace mill, Tier 2, with verified actual intensity $E_X = 1.9$ tCO2e/t. Supplier Y (2,000 t) is a trader sourcing from several mills, with no installation data. Tier 3 includes scrap suppliers and energy providers whose data flow into the mills' reports.
2. **Baseline calculation:**
   - X: $3{,}000 \times (1.9 - 1.4625) = 1{,}312.5$ certificates.
   - Y (default value 2.6 tCO2e/t): $2{,}000 \times (2.6 - 1.4625) = 2{,}275$ certificates.
   - Total: 3,587.5 certificates, or $3{,}587.5 \times 75 = €269{,}062.50$.
3. **Data improvement:** The importer works with Y's mills to obtain verified installation data. If the verified intensity is 2.0 tCO2e/t, then Y's liability becomes $2{,}000 \times (2.0 - 1.4625) = 1{,}075$ certificates.
4. **Revised total:** $1{,}312.5 + 1{,}075 = 2{,}387.5$ certificates, or $2{,}387.5 \times 75 = €179{,}062.50$.
5. **Saving:** $1{,}200$ certificates, or €90,000. If the data program costs an illustrative €25,000, the net benefit is €65,000.
6. **Contracts:** The importer adds data-delivery, audit-right, and cost-allocation clauses. The default-value surcharge is allocated to the supplier that fails to provide data.
7. **2027 holding requirement:** If estimated liability for imports up to the end of the first quarter of 2027 is 1,000 certificates, the declarant must hold at least 500 at quarter end, which at the illustrative €75 price is €37,500 of working capital. [Illustrative values; the certificate price will vary.]
8. **Monitoring:** The team tracks the cumulative mass against thresholds, monitors proposed scope changes (downstream goods), and reviews supplier data quarterly.

### Common Pitfalls

- **Treating carbon pricing as a customs-only issue:** the liability depends on supplier emissions data, procurement terms, and finance planning.
- **Relying on default values:** defaults are designed to be unfavorable, so cost exposure can be larger than necessary.
- **Mismatched methodology:** voluntary footprints may not follow the border adjustment's boundary, allocation, or verification rules.
- **Threshold mistakes:** applying one jurisdiction's threshold logic (mass or value) to another.
- **Ignoring precursors and downstream scope changes:** goods may fall into scope through precursor rules or scope extensions.
- **Static assumptions:** factors, benchmarks, defaults, and thresholds change, and models must handle version changes.
- **Weak evidence for carbon price paid abroad:** deductions may be rejected without documentation.
- **Circumvention behavior:** shifting trade flows or minor processing to avoid scope invites anti-circumvention measures and reputational risk.
- **Ignoring supplier impacts:** suppliers, especially smaller ones and those in lower-income countries, may lack the capacity to produce verified data, so support and phased engagement may be needed.

The behavior and outcomes of all these mechanisms vary by regulation, jurisdiction, date, and interpretation, so each parameter should be checked against current official texts before it is used in a compliance system.

**Conclusion**

Carbon pricing and border carbon adjustments turn embedded emissions into a financial variable that travels with traded goods across tiers and borders. The EU CBAM entered its definitive period in 2026, the UK CBAM begins in January 2027, and proposals to widen scope and tighten anti-circumvention rules are in progress. The practical architecture consists of accurate goods classification, threshold and authorisation management, installation-level data collected from Tier 2 and Tier 3 and verified, calculation engines that apply free allocation adjustments and foreign carbon price deductions, and contracts that allocate cost and data duties. Organizations that treat supplier emissions data as a managed asset can lower exposure, support credible decarbonization claims, and adapt as regimes evolve.

**Related Topics**

- Embedded emissions methodologies and product carbon footprint standards
- EU ETS design, free allocation, and the market stability reserve
- Scope 3 emissions accounting and supplier data quality programs
- Customs classification, origin rules, and trade compliance systems
- Internal carbon pricing governance and shadow price design
- Carbon credits, offsets, and Article 6 mechanisms
- Supplier decarbonization finance and sustainability-linked procurement
- Verification and accreditation for emissions reporting
- Trade law and climate policy interactions
- Scenario modeling for regulatory and carbon price uncertainty