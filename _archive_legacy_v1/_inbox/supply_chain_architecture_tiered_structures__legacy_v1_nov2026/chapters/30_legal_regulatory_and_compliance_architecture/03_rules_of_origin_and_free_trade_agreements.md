## Rules of Origin and Free Trade Agreements


### Overview and Scope

Rules of origin (RoO) are the legal criteria used to decide which country a good "comes from" for customs purposes. A free trade agreement (FTA) is a treaty in which two or more parties reduce or eliminate tariffs on goods that originate in the territories of the parties. The two concepts are inseparable: because each FTA party keeps its own tariffs on non-members, the tariff preference must be restricted to goods that genuinely qualify, and origin rules are the mechanism that does this.

In a tiered supply chain (Tier-n suppliers feeding Tier-2, Tier-1, and OEM or brand-owner nodes), origin is built up layer by layer. A finished good's origin status depends on the origin of its inputs, the processing performed at each tier, the values and costs incurred, and the documentary evidence each tier can supply. A single weak declaration at a lower tier can invalidate a preference claim at the border.

This reference covers the economic and legal logic of preferential trade, the types of origin rules, the core qualification tests and formulas, cumulation, proof of origin, verification, major FTA families, supply chain design for origin compliance, and a worked qualification example with code.

This material is educational and is not legal advice. Origin rules are agreement-specific and are amended through protocol, tariff schedule updates, and implementing regulations. Always apply the exact text of the agreement, the implementing domestic law, and the current guidance of the importing customs authority. All figures and product examples below are hypothetical unless stated otherwise.

**Key Points**

- Preferential origin (to claim an FTA rate) and non-preferential origin (for trade remedies, marking, quotas, and statistics) are different determinations and can produce different countries for the same product.
- Each FTA has its own product-specific rules, definitions, valuation bases, cumulation provisions, and proof requirements. A product can qualify under one agreement and fail under another.
- Origin is determined for the good as imported, but depends on the origin of its materials and the processing history, which is why supplier data quality is decisive.
- The claimant (importer, exporter, or producer, depending on the agreement) bears the legal risk, and the importing authority can deny preference and collect retroactive duties.
- Rule compliance has to be designed into sourcing, bill-of-materials (BOM), cost accounting, and record systems, not reconstructed after a verification request arrives.

### Economic and Legal Foundations

**Why origin rules exist**

- **Prevent trade deflection:** Without origin rules, goods from a non-member could enter the FTA member with the lowest external tariff and then move duty-free to the member with the highest.
- **Ensure real economic benefit:** The preference is intended for goods with substantial economic connection to the parties.
- **Policy objectives:** Rules can protect domestic industries, encourage regional input use, or promote regional value chains. The design of a rule can itself act as a trade policy instrument.

**Types of tariff preference arrangements**

| Arrangement | Description | Origin role |
| --- | --- | --- |
| Free trade agreement | Parties eliminate internal tariffs, keep separate external tariffs | Essential; prevents deflection |
| Customs union | Common external tariff | Less needed internally, but origin still matters for third-country preferences and non-preferential purposes |
| Unilateral preference scheme (for example, a Generalized System of Preferences) | A developed country grants lower tariffs to developing countries | Origin and direct consignment rules, often with country-of-export tests |
| Regional integration area | Deeper integration including a single market | Varies |

**WTO context**

- GATT Article XXIV permits FTAs and customs unions that cover substantially all trade and do not raise barriers against third countries. The Enabling Clause covers preferential arrangements among developing countries and preferences for them.
- The WTO Agreement on Rules of Origin (ARO) applies mainly to non-preferential rules, requiring them to be transparent, predictable, and not used as trade policy instruments. For preferential rules it provides a Common Declaration with guiding principles but no detailed binding discipline. Preferential rules are therefore negotiated agreement by agreement.

**Preferential vs non-preferential origin**

| Dimension | Preferential origin | Non-preferential origin |
| --- | --- | --- |
| Purpose | Access to FTA or preference scheme rates | Anti-dumping and countervailing duties, safeguards, marking, quotas, procurement, statistics |
| Governing rules | The specific agreement and implementing law | National law, WTO ARO principles, case law |
| Typical test | Product-specific rules (tariff shift, value content, process) | Often substantial transformation or country-specific lists, depending on the jurisdiction |
| Documents | Certificate, origin declaration, or importer knowledge | Certificate of origin issued by a chamber of commerce or authority, or none |
| Consequence of error | Loss of preference, retroactive duty, penalties | Wrong remedy duty, marking violations, penalties |

### Core Origin Criteria

Most FTAs define originating goods through three categories: wholly obtained, produced entirely from originating materials, and produced using non-originating materials that satisfy a product-specific rule.

**1. Wholly obtained (or wholly produced)**

Goods entirely grown, harvested, mined, born and raised, or extracted in the territory of one or more parties, or made there solely from such goods. Typical examples are minerals, agricultural products, and live animals. Many manufactured goods do not qualify under this criterion because they contain imported inputs.

**2. Produced exclusively from originating materials**

Goods produced in the territory using only materials that are themselves originating. This criterion is available where all inputs can be documented as originating.

**3. Product-specific rules for goods with non-originating materials**

The agreement lists a rule for each tariff line, expressed in the Harmonized System (HS) classification. Typical rule types:

| Rule type | Mechanism | Example (hypothetical) |
| --- | --- | --- |
| Change in tariff classification (CTC) | Non-originating inputs must be classified in a different chapter (CC), heading (CTH), or subheading (CTSH) than the finished good | A finished good in heading 8501 must be made from inputs of any heading other than 8501 (CTH) |
| Regional value content (RVC) | At least a stated percentage of value must come from the region | 45% build-up or 55% build-down |
| Specific process rule | A named manufacturing or chemical process must be performed in the territory | Spinning and weaving of fabric performed in the territory |
| Combination or alternative rules | The product must satisfy several tests together, or any one of several tests | "CTH, or RVC of at least 50%" |
| Exceptions to a CTC | A tariff shift is required, except from specified headings | "A change from any heading except heading 8504" |

**Illustrative CTC logic**

A CTC test compares the HS classification of each non-originating material with the HS classification of the final good. If every non-originating material is classified in a different heading from the final good, a CTH rule is satisfied for that portion. If a non-originating material is classified in the same heading as the final good (for example, an unfinished version or a variant of the same article), the test fails unless a tolerance applies. Because HS classification is the basis of the test, classification errors on either the input or the output can change the origin result.

**Illustrative rule hierarchy by strictness (generally increasing)**

| Level | Rule type | Typical effect |
| --- | --- | --- |
| 1 | Change of subheading (CTSH) | Allows more input flexibility |
| 2 | Change of heading (CTH) | Medium flexibility |
| 3 | Change of chapter (CC) | Requires more substantial transformation |
| 4 | RVC at high thresholds, or process requirements | Requires more regional content or specific operations |
| 5 | Combined rules | Most restrictive |

The strictness of a particular rule depends on how the tariff nomenclature is arranged in that area, so this order is a general tendency, not a legal ranking.

**Insufficient operations (minimal processing)**

Agreements commonly provide that certain operations do not confer origin by themselves, even if a tariff shift occurs. Examples include simple packaging, dilution with water, labeling, sorting, washing, simple assembly of parts into a finished product (in some agreements), and mere certification. These rules prevent origin being obtained by trivial processing.

**Tolerance (de minimis)**

A de minimis rule lets a good qualify even if a small proportion of non-originating materials do not satisfy the tariff shift. The threshold is set by agreement (commonly in the range of about 7% to 10% of value or weight, with sector-specific exceptions, often stricter for textiles and agriculture). Treatment varies, so verify the agreement text.

### Regional Value Content Formulas

RVC measures how much of a good's value is attributable to originating inputs and regional processing. The common formulas are below. Agreements differ in the definition of the value base, so the correct definition must be taken from the specific agreement.

**Build-down (deduction) method**

$$RVC_{\text{build-down}} = \frac{AV - VNM}{AV} \times 100$$

where $AV$ is the adjusted value (often transaction value adjusted to a stated basis, for example FOB) and $VNM$ is the value of non-originating materials.

**Build-up (accumulation) method**

$$RVC_{\text{build-up}} = \frac{VOM}{AV} \times 100$$

where $VOM$ is the value of originating materials (and sometimes direct labor and overhead, depending on the agreement).

**Net cost method**

$$RVC_{\text{net cost}} = \frac{NC - VNM}{NC} \times 100$$

where $NC$ is the net cost of the good (total cost less sales promotion, marketing, after-sales service, royalties, shipping and packing, and non-allowable interest costs). The net cost method is used in some agreements, for example for certain automotive goods.

**Focused value method** (used in some agreements): the value of specified materials is compared against a defined base, so only a subset of non-originating materials may count.

**Valuation point of materials**

| Material type | Typical valuation rule |
| --- | --- |
| Imported non-originating material | Customs value at the time of importation, or the earliest ascertainable price paid in the territory |
| Materials of undetermined origin | Treated as non-originating |
| Originating materials acquired in the territory | Price paid or payable, adjusted to a stated basis |
| Self-produced materials | Cost of production, with limits on what may be included |

**Consequences of formula choice**

- Build-down generally results in a lower qualifying threshold than build-up for the same goods, because the thresholds in an agreement are set to be consistent with the formula, so a producer must not mix thresholds and formulas.
- Where the agreement allows a choice between formulas, the claimant may compute both and use the more favourable one.
- Exchange-rate treatment, allocation of overhead, and period of averaging (monthly, quarterly, fiscal year) can change the result, so these must be fixed in a documented policy consistent with the agreement.

### Cumulation

Cumulation lets materials originating in one party count as if they originated in the producing party. The rules differ widely.

| Type | Description | Supply chain effect |
| --- | --- | --- |
| Bilateral cumulation | Materials originating in either party to a bilateral FTA count as originating | Natural benefit for two-party agreements |
| Diagonal cumulation | Materials from a defined set of countries linked by compatible agreements count as originating | Allows regional supply chains across several partners; requires the same rules in all agreements |
| Full (extended) cumulation | Any processing or working in participating countries counts, not only originating materials | Most flexible; supports multi-stage regional production |
| Cumulation with non-parties | Some agreements allow limited cumulation with specific third countries | Requires careful reading of conditions |
| Cumulation of operations vs materials | Some agreements count operations as well as materials | Shifts analysis from input origin to the production process |

**Pan-regional convention approach:** Some regions harmonize rules and cumulation across many agreements through a single framework convention, so that diagonal cumulation operates across the whole network. Other systems have separate agreements with different rules, making cumulation less available. Verify whether the agreements in question are linked, which version of the rules applies, and whether additional conditions (for example, only goods under valid preference arrangements count) must be met.

**Roll-up and roll-down concepts**

- **Roll-up (absorption):** An intermediate material that has acquired originating status counts as 100% originating when used in the next production step, even if it contains some non-originating content.
- **Roll-down (non-absorption):** Value of non-originating content in an intermediate material must be tracked and counted as non-originating in the final good. Some agreements apply this to specific sectors.

The choice between roll-up and roll-down changes the RVC calculation at every tier.

### Tracing, Averaging, and Accounting Methods

For goods with fungible materials or varied production, agreements provide methods to determine origin in practice.

- **Fungible goods and materials:** Interchangeable materials that are physically commingled can be treated using an inventory method such as first-in first-out (FIFO), last-in first-out (LIFO), or an averaging method, or by identifying them physically. Some agreements require that the method be used consistently.
- **Averaging of RVC:** A producer may average RVC over a defined period or product family. Some agreements restrict averaging to certain sectors, such as automotive goods.
- **Intermediate materials:** A producer can designate a material it produces as an intermediate material and use its value in calculations.
- **Indirect materials:** Materials used in production but not physically incorporated (for example, fuel, tools, machinery, lubricants) are generally disregarded for origin purposes.
- **Accessories, spare parts, and tools:** Often disregarded if delivered with the good and invoiced together in usual quantities, subject to conditions.
- **Packaging and containers:** Retail packaging is usually considered together with the goods for the tariff shift test but disregarded in the RVC calculation. Packing for shipment is disregarded.
- **Sets and assortments:** Qualify only if all components are originating, or under a threshold for non-originating components (often a percentage of the set price).

### Proof of Origin and Procedures

Agreements specify who may certify origin and how.

| Method | Description | Notes |
| --- | --- | --- |
| Government or authorized-body certificate | An authority or designated body issues a certificate after review | Higher assurance, slower; used by many older agreements |
| Approved or registered exporter | The exporter is authorized by the authority to issue origin declarations | Reduces paperwork; requires registration and conditions |
| Self-certification by exporter, producer, or importer | The company states on the invoice or a separate document that the goods are originating | Fast; liability rests on the certifier |
| Importer's knowledge | The importer claims preference based on its own knowledge and documentation | Used in some modern agreements; the importer needs supporting records |

**Typical content of an origin declaration or certification**

- Identity of the certifier and exporter or producer, and the importer if known
- Description and tariff classification of the good
- The origin criterion relied on (for example, wholly obtained, CTH, RVC)
- Blanket period, if the agreement allows one declaration to cover multiple shipments over a period (commonly up to twelve months)
- Date and authorization of the signature

**Other procedural elements**

- **Direct transport (direct consignment):** Goods must usually travel directly between the parties, or through third countries under customs supervision without further processing. Evidence such as through bills of lading or customs documents of the transit country may be required.
- **Validity of proofs:** Commonly twelve months from issuance, although periods differ.
- **Record retention:** Typically at least five years under many agreements, and sometimes longer under domestic law. The period and the party required to retain records are set by the agreement and domestic law.
- **Claiming preference at import:** The importer usually declares the preference with a code or reference and holds the supporting proof. Some agreements allow post-importation claims, usually within a time limit (often one year), which can reclaim duties paid.
- **Minor errors and discrepancies:** Typographical mistakes that do not affect the origin determination are often tolerated.
- **Advance rulings:** Many agreements require parties to issue binding advance rulings on origin on request, giving certainty for long-term sourcing decisions.

### Verification, Audits, and Penalties

- **Verification methods:** Written questionnaires to the importer or exporter, requests for supporting documents, on-site visits at the producer or exporter, and cooperation requests between customs authorities. Procedures differ by agreement: in some, the importing authority writes to the exporter or producer directly, while in others, requests go to the exporting authority.
- **Response deadlines:** Often short (for example, 30 to 90 days), and failure to respond can lead to denial of preference.
- **Burden of proof:** The claimant must be able to demonstrate qualification on the basis of records. Where the authority concludes the evidence is insufficient, the preference may be denied for the verified shipments, and in some cases for all identical goods from the same producer.
- **Consequences:** Retroactive duty collection, interest, penalties for negligent or fraudulent claims, suspension of preference for the exporter, and loss of trusted-trader status.
- **Look-back periods:** Duty collection periods differ by jurisdiction, generally several years.
- **Voluntary disclosure:** If a company discovers that a past claim was wrong, a voluntary correction (where available) normally leads to lower penalties than when an authority discovers the error.

**Common red flags for auditors**

- Large unexplained tariff-rate gaps between MFN and preferential rates
- Rapid increases in preference claims for products from countries with limited manufacturing capacity
- Inconsistency between declared origin and shipping routes
- Producers with low value added relative to the declared origin
- Declarations with identical wording across unrelated products
- Supplier declarations lacking details about materials or processes

### Major FTA Families and Structural Features

The following is a structural overview. Specific rules, thresholds, and the list of parties change over time, so verify current text for each agreement.

| Agreement family | Typical structural features |
| --- | --- |
| USMCA (United States, Mexico, Canada) | Product-specific rules based on CTC, RVC, or both; net cost and transaction value methods; specific automotive rules combining a regional value content threshold, labor value content, and steel and aluminum purchasing requirements; importer, exporter, or producer certification |
| EU preferential arrangements (EU FTAs and the Pan-Euro-Mediterranean convention) | Product-specific rules in annexes; approved exporters and origin declarations on invoices; registered exporter system for some schemes; diagonal cumulation under the convention among participating parties; "no-drawback" or limited-drawback provisions in some agreements |
| EU-UK Trade and Cooperation Agreement | Rules of origin for goods; bilateral cumulation; some special provisions for specific products such as electric vehicles and batteries with phased thresholds; origin declaration by exporter or importer's knowledge |
| CPTPP | Single set of product-specific rules across parties; cumulation across all parties; importer, exporter, or producer self-certification; a combination of CTC and RVC options |
| RCEP | A single set of rules across a large Asia-Pacific membership; the regional value content threshold of 40% is common for many products, alongside CTC options; cumulation across parties; approved exporter and exporter or producer declarations |
| ASEAN Trade in Goods Agreement | A general rule based on 40% regional value content or CTC options, plus product-specific rules for some goods; self-certification regimes alongside certificate-based forms |
| AfCFTA | Phased tariff liberalization with agreed rules of origin; general rules of origin and product-specific rules, with some chapters still under negotiation |
| Bilateral FTAs (many) | Agreement-specific rules; may include special provisions on textiles, agriculture, automotive goods, and chemicals |

**Sector patterns (general tendencies, not guarantees)**

| Sector | Typical rule pattern |
| --- | --- |
| Agriculture and food | Wholly obtained or strict tariff shift; sensitive products may carry quotas |
| Textiles and apparel | Yarn-forward or fabric-forward rules; double or triple transformation; stricter tolerance |
| Chemicals | CTSH or CTH with chemical-reaction rules; RVC alternatives |
| Machinery and electronics | CTH or CTSH, often with RVC alternatives |
| Automotive | High RVC thresholds; net cost methods; core-part and labor-value rules in some agreements |
| Steel and metals | Melt-and-pour or smelt-and-pour requirements in some agreements |

### Origin Qualification Workflow

```mermaid
flowchart TD
    A["Identify finished good and import destination"] --> B["Identify the applicable agreement and the effective-dated rule text"]
    B --> C["Classify the finished good (HS) under the agreement's nomenclature edition"]
    C --> D["Locate the product-specific rule for the tariff line"]
    D --> E{"Wholly obtained or all originating materials?"}
    E -- Yes --> K["Qualifies: collect evidence"]
    E -- No --> F["Classify every non-originating material (HS)"]
    F --> G{"CTC satisfied or de minimis applies?"}
    G -- Yes --> K
    G -- No --> H{"RVC or process alternative allowed?"}
    H -- Yes --> I["Calculate RVC with agreement formula and valuation"]
    I --> J{"Threshold met?"}
    J -- Yes --> K
    J -- No --> L["Does not qualify: pay MFN or redesign sourcing"]
    H -- No --> L
    K --> M["Check direct transport and insufficient operations"]
    M --> N["Issue proof of origin per agreement"]
    N --> O["Retain records for the required period"]
```

### Rules of Origin in a Tiered Supply Chain

**Why tiers matter**

- A finished good's RVC aggregates values and origin statuses from many suppliers, so one invalid supplier declaration changes the final calculation.
- Origin of a sub-assembly depends on its own BOM, and some agreements allow it to roll up as originating if it meets the rule.
- Suppliers in different countries are subject to different legal systems and may certify origin for different agreements, or for non-preferential purposes only.
- Supplier origin data may be stale, because suppliers change their inputs without telling customers.
- Multiple sourcing of the same part makes the origin vary by shipment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-labelledby="roo_tier_title">
<title id="roo_tier_title">Origin Determination Across Supply Tiers (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Origin Determination Across Supply Tiers (svg_diagram)</text>
<rect x="20" y="50" width="190" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="115" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Tier-2 Suppliers</text>
<text x="115" y="98" text-anchor="middle" font-size="12" fill="currentColor">Materials and parts</text>
<text x="115" y="114" text-anchor="middle" font-size="12" fill="currentColor">Supplier origin declarations</text>
<rect x="250" y="50" width="190" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="345" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Tier-1 Supplier</text>
<text x="345" y="98" text-anchor="middle" font-size="12" fill="currentColor">Sub-assembly or product</text>
<text x="345" y="114" text-anchor="middle" font-size="12" fill="currentColor">Applies product-specific rule</text>
<rect x="480" y="50" width="190" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="575" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">OEM / Producer</text>
<text x="575" y="98" text-anchor="middle" font-size="12" fill="currentColor">Final assembly in FTA area</text>
<text x="575" y="114" text-anchor="middle" font-size="12" fill="currentColor">Issues origin proof</text>
<rect x="710" y="50" width="170" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="795" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Importer of Record</text>
<text x="795" y="98" text-anchor="middle" font-size="12" fill="currentColor">Claims preference</text>
<text x="795" y="114" text-anchor="middle" font-size="12" fill="currentColor">Holds records, faces audit</text>
<line x1="210" y1="90" x2="248" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#roo_arr)" />
<line x1="440" y1="90" x2="478" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#roo_arr)" />
<line x1="670" y1="90" x2="708" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#roo_arr)" />
<line x1="20" y1="165" x2="880" y2="165" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="20" y="190" font-size="13" font-weight="bold" fill="currentColor">Information flow required at each hand-off</text>
<text x="20" y="214" font-size="12" fill="currentColor">Tier-2 to Tier-1: HS code, origin status, value, valid-until date, manufacturer identity, signed declaration.</text>
<text x="20" y="236" font-size="12" fill="currentColor">Tier-1 to OEM: origin status of the sub-assembly, value split between originating and non-originating content, rule relied on.</text>
<text x="20" y="258" font-size="12" fill="currentColor">OEM to importer: origin proof, direct transport evidence, blanket period, producer certification.</text>
<text x="20" y="280" font-size="12" fill="currentColor">Importer to authority: preference claim, supporting records on request, verification responses.</text>
<text x="20" y="318" font-size="12" font-style="italic" fill="currentColor">Legal risk concentrates at the claimant, but the evidence originates at the lowest tiers.</text>
<text x="20" y="338" font-size="12" font-style="italic" fill="currentColor">Verification requests may travel back down the chain, so contracts must grant audit and record access rights.</text>
</svg>

**Supplier origin declarations**

A supplier declaration (also called a long-term supplier declaration where an agreement allows a blanket period) is a statement by a supplier about the origin status of the goods it supplies. Some systems define the form and wording by regulation. A robust process:

1. Standardize the declaration template for each agreement used.
2. Require identification of the product (part number, HS), the origin criterion, and the validity period.
3. Track expiry and reminder dates.
4. Require notification within a defined number of days of any change in materials, sourcing, or processing that could affect origin.
5. Validate a risk-based sample against production and purchasing records.
6. Retain declarations and supporting evidence for the longest applicable retention period.

**Contract clauses that matter for origin compliance**

- Duty to provide accurate and timely origin information and supporting documents
- Duty to notify of changes affecting origin
- Audit and record access rights, including on-site visits for customs verifications
- Indemnity for duties, interest, and penalties caused by false or inaccurate declarations (subject to enforceability limits)
- Cooperation duty in verification procedures, with response deadlines shorter than the authority's deadline
- Flow-down of these obligations to sub-tier suppliers
- Allocation of the benefit of preferential duty rates (who captures the duty saving)
- Change-in-law and tariff-change provisions

**Illustrative origin master record**

```yaml
product:
  part_number: "DRV-7742"
  description: "Brushless drive unit"
  hs6: "8501.xx"
  importing_country: "C"
  agreement: "FTA-X"
  agreement_rule_version: "annex-2025-rev2"
  applicable_rule: "CTH or RVC build-down >= 60%"
  value_basis: "transaction_value_fob"
  production_site: "Country B, Plant 3"
  materials:
    - material_id: "M-001"
      description: "Rotor magnets"
      hs6: "8505.11"
      supplier_tier: 2
      supplier_country: "X"
      originating: false
      value: 220.00
      declaration_ref: null
    - material_id: "M-002"
      description: "Controller PCB"
      hs6: "8537.10"
      supplier_tier: 2
      supplier_country: "X"
      originating: false
      value: 160.00
      declaration_ref: null
    - material_id: "M-003"
      description: "Housing casting"
      hs6: "7616.99"
      supplier_tier: 2
      supplier_country: "B"
      originating: true
      value: 120.00
      declaration_ref: "SD-2026-0881"
      declaration_valid_to: "2026-12-31"
  determination:
    method: "RVC_build_down"
    result: "qualifies"
    calculated_value_pct: 62.0
    reviewed_by: "trade-compliance"
    review_date: "2026-11-01"
  proof:
    type: "origin_declaration_on_invoice"
    blanket_period_from: "2026-01-01"
    blanket_period_to: "2026-12-31"
  review_triggers:
    - "bom_change"
    - "supplier_change"
    - "agreement_amendment"
    - "hs_edition_change"
    - "declaration_expiry"
```

**Architectural principles**

- **Single source of truth for origin data:** Maintain BOM-level data with HS code, supplier, country, value, origin status, evidence reference, and validity per material.
- **Rules engine tied to agreement versions:** Store product-specific rules by agreement, effective date, and nomenclature edition, so a determination can be reproduced for any past shipment.
- **Event-driven re-evaluation:** Recalculate origin when BOMs, supplier sources, prices, exchange rates, HS editions, or agreement texts change.
- **Cost accounting alignment:** Align value definitions (FOB, ex-works, net cost) with the cost system, and fix an allocation policy for overhead and labor.
- **Evidence expiry management:** Track the validity of supplier declarations and certificates, and escalate before they lapse.
- **Segregation of duties:** Separate the people who prepare origin data, approve determinations, and issue proofs of origin.
- **Audit-ready records:** Keep the decision logic, data snapshot, and documents linked to each declaration for at least the longest applicable retention period.
- **Scenario modeling:** Test how supplier substitutions, price changes, and exchange-rate shifts affect qualification margin before commitments are made.
- **Risk-based supplier assurance:** Prioritize validation for high-value inputs, thin-margin qualification (close to the threshold), and suppliers with a history of errors.

**Suggested control metrics**

- Share of preference claims supported by a complete, current origin file
- Qualification margin (percentage points above threshold) for high-volume products
- Share of supplier declarations that are current and unexpired
- Time from BOM or supplier change to completed origin re-evaluation
- Number and value of verification requests, denials, and recoveries
- Duty savings realized from preferences compared with the cost of compliance

### Strategic Uses and Risks

**Legitimate planning options**

- Choose the production location to benefit from an FTA, where the facts are real and accurately declared.
- Re-engineer products (for example, assembling a sub-component in the region to cause a tariff shift) to meet a CTC.
- Use cumulation to combine inputs from several partner countries.
- Use advance rulings to secure origin status before large investments.
- Compare the duty saving against the compliance cost, because low-duty products may not justify the administrative burden of a preference claim.

**Risks and limits**

- Anti-circumvention enforcement targets sham assembly, transshipment, and false declarations used to evade trade remedy duties or gain preferences.
- Origin rules for a trade remedy case may differ from the FTA origin rules for the same good, so the product may qualify for a preference but still be subject to remedy duties based on a different origin.
- Agreement amendments, new national-security measures, or changes in tariff schedules can change the benefit quickly. [Inference: planners should model scenarios in which the preference margin shrinks or disappears, since duty differentials that justify a sourcing decision may not persist for the full life of a contract.]
- Preference utilization is often lower than the theoretical maximum, in part because of compliance costs and uncertainty about rules, so a business case should consider realistic utilization.

### Worked Example

**Scenario:** An OEM in Country B (an FTA party) assembles a drive unit and exports it to Country C (another FTA party). The FTA rule for the product's tariff line is "RVC of at least 60% using the build-down method, with value based on the transaction value (FOB)". All data are hypothetical. The agreement allows cumulation with materials originating in Country B and Country C, and applies a 10% de minimis only to the tariff shift test, not to RVC.

**Step 1: Material data (per unit, USD).**

| Material | Origin | Value | Treated as |
| --- | --- | --- | --- |
| Rotor magnets | Outside the FTA area | 220 | Non-originating |
| Controller PCB | Outside the FTA area | 160 | Non-originating |
| Housing casting | Country B | 120 | Originating |
| Copper windings | Country C (partner) | 100 | Originating by cumulation |
| Bearings | Country B | 100 | Originating |

The FOB transaction value (adjusted value) is $1,000 per unit.

**Step 2: Calculation.**

$VNM = 220 + 160 = 380$

$$RVC = \frac{1000 - 380}{1000} \times 100 = 62\%$$

62% exceeds 60%, so the unit qualifies by a margin of two percentage points.

**Step 3: Sensitivity.** Two events can reduce the margin:

- The supplier declaration for the bearings is found invalid, so the bearings count as non-originating: $VNM = 480$ and $RVC = 52\%$, which fails the threshold.
- The price of the rotor magnets rises by 8% and the OEM does not change its selling price: the non-originating value becomes $237.60 and $VNM = 397.60$, so $RVC \approx 60.2\%$, which is barely above the threshold.

**Step 4: Duty impact.** For a shipment of 5,000 units with a customs value of $1,000 per unit in Country C, an MFN duty of 6% and an FTA duty of 0%:

```python
from dataclasses import dataclass


@dataclass
class Material:
    name: str
    value: float
    originating: bool


def rvc_build_down(adjusted_value, materials):
    vnm = sum(m.value for m in materials if not m.originating)
    return (adjusted_value - vnm) / adjusted_value * 100


def rvc_build_up(adjusted_value, originating_value):
    return originating_value / adjusted_value * 100


def evaluate(label, adjusted_value, materials, threshold):
    rvc = rvc_build_down(adjusted_value, materials)
    ok = rvc >= threshold
    margin = rvc - threshold
    print(f"{label}: RVC={rvc:.1f}% threshold={threshold:.1f}% "
          f"margin={margin:+.1f}pp -> {'QUALIFIES' if ok else 'FAILS'}")
    return ok


AV = 1000.0
THRESHOLD = 60.0

base = [
    Material("Rotor magnets", 220, False),
    Material("Controller PCB", 160, False),
    Material("Housing casting", 120, True),
    Material("Copper windings", 100, True),
    Material("Bearings", 100, True),
]

evaluate("Baseline", AV, base, THRESHOLD)

bearings_invalid = [Material(m.name, m.value, False if m.name == "Bearings" else m.originating)
                    for m in base]
evaluate("Bearings declaration invalid", AV, bearings_invalid, THRESHOLD)

price_up = [Material(m.name, m.value * 1.08 if m.name == "Rotor magnets" else m.value, m.originating)
            for m in base]
evaluate("Magnet price +8%", AV, price_up, THRESHOLD)

# Duty comparison for a 5,000-unit shipment
units = 5000
cv = units * AV
mfn, fta = 0.06, 0.0
print(f"Duty if FTA claim valid : {cv * fta:,.2f}")
print(f"Duty if FTA claim fails : {cv * mfn:,.2f}")
print(f"Duty at stake           : {cv * (mfn - fta):,.2f}")
```

**Output**



```
Baseline: RVC=62.0% threshold=60.0% margin=+2.0pp -> QUALIFIES
Bearings declaration invalid: RVC=52.0% threshold=60.0% margin=-8.0pp -> FAILS
Magnet price +8%: RVC=60.2% threshold=60.0% margin=+0.2pp -> QUALIFIES
Duty if FTA claim valid : 0.00
Duty if FTA claim fails : 300,000.00
Duty at stake           : 300,000.00
```

**Conclusion:** Under these assumptions the unit qualifies with a thin margin, and the preference is worth $300,000 on a single 5,000-unit shipment. A single invalid declaration or a moderate input price rise can eliminate the qualification, which is why margins, evidence, and change monitoring are core design requirements. Actual results depend on the agreement's exact definitions of adjusted value, treatment of cumulated materials, de minimis, and verification rules.

### Common Failure Modes

- Applying the wrong agreement version or an outdated product-specific rule
- Misclassifying the finished good or an input, which changes the CTC outcome
- Mixing RVC formulas and thresholds across agreements
- Using supplier declarations that are expired, generic, or lacking supporting evidence
- Treating materials of unknown origin as originating
- Ignoring direct transport and insufficient operations requirements
- Not tracking price or exchange rate changes that erode the RVC margin
- Failing to update origin determinations after BOM, supplier, or design changes
- Weak contract rights to obtain supplier records when verified by customs
- Confusing preferential and non-preferential origin, for example using a preferential origin proof to mark goods or to answer a trade remedy inquiry
- Missing time limits for responding to verification requests or claiming post-importation preference
- Poor record retention, which prevents defense after the fact

### Best Practices

- Create an agreement library with effective-dated rule text, nomenclature edition, definitions, cumulation provisions, and proof requirements.
- Maintain product-level origin files that contain the BOM, HS classifications, values, rule relied on, calculations, supporting declarations, and approvals.
- Choose qualification strategies with a margin of safety, and monitor the margin as a key risk indicator.
- Use binding advance rulings for strategic products and high-value flows.
- Standardize supplier declaration templates, set expiry controls, and validate samples against source records.
- Embed origin considerations in sourcing decisions, product design, and pricing, with scenario modeling of supplier and cost changes.
- Prepare verification response playbooks that define roles, deadlines, and evidence packages, and test them periodically.
- Run internal audits and mock verifications on high-risk preference claims.
- Maintain a voluntary correction process for errors discovered after a claim.
- Train sourcing, engineering, finance, and logistics staff on origin consequences of their decisions.

### Emerging Issues

- Revised and tightened rules in automotive, electric vehicle, battery, and steel sectors, often with labor, content, or melt-and-pour requirements and phased thresholds
- Increased verification activity and data analytics by customs authorities, including targeting of preference claims
- Greater scrutiny of transshipment and assembly operations established to serve a tariff-avoidance purpose
- Digitization of origin proofs and electronic data exchange between customs authorities
- Overlap of preferential origin with carbon border, forced labor, and due diligence regimes that need material-level traceability beyond origin alone
- Changes in the national tariff measures that alter the value of FTA preferences relative to the MFN rate
- HS nomenclature edition changes that alter the tariff lines to which product-specific rules attach, requiring updates to origin rules and determinations
- Growth of regional mega-agreements and the question of how overlapping agreements and cumulation provisions interact
- Use of software and artificial intelligence tools for origin calculation, which still require human review and documented legal basis [Inference: authorities are likely to hold the claimant responsible for accuracy regardless of the tool used]

**Related Topics**

- Product-specific rule analysis and tariff shift engineering
- Cumulation strategy and regional supply chain design
- Supplier declaration programs and long-term supplier declarations
- Origin verification response and audit readiness
- Non-preferential origin and trade remedy scope rulings
- Customs valuation for origin and value-content calculations
- Advance rulings strategy and ruling lifecycle management
- Preference utilization analysis and business case modeling
- Origin data models and BOM-level traceability architecture
- Tariff-rate quotas and agricultural origin rules
- Sector rules in automotive, textile, and chemical supply chains
- Duty drawback, free zones, and their interaction with FTA preference