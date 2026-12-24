## International Trade Law Fundamentals


### Overview and Scope

International trade law is the body of treaties, domestic statutes, regulations, and private commercial rules that govern how goods, services, technology, and capital cross national borders. In a tiered supply chain, where Tier-n suppliers feed Tier-2, Tier-1, and OEM or brand-owner nodes across several jurisdictions, each cross-border transfer triggers legal obligations about classification, origin, value, admissibility, and contractual risk.

This reference covers the public-law layer (WTO rules, tariffs, origin, valuation, trade remedies, export controls, sanctions, customs procedures) and the private-law layer (sales contracts, Incoterms, payment instruments, carriage, dispute resolution). It then maps both onto tiered supply chain architecture.

This material is educational and is not legal advice. Rules differ by jurisdiction, and tariff measures, sanctions, and due-diligence regimes change frequently. Verify current requirements against official sources (the WTO tariff databases, the relevant national customs authority, OFAC or the EU Official Journal, and qualified trade counsel).

**Key Points**

- Trade law operates on two layers: public law (what the state allows, taxes, or prohibits) and private law (what the parties agree to).
- Five customs fundamentals determine most duty outcomes: classification, origin, valuation, admissibility, and procedure.
- Legal liability usually attaches to a named legal actor (importer of record, exporter of record, license holder), not to the whole chain, but evidence must flow through every tier.
- Tier visibility is the main architectural challenge: an origin claim or sanctions screen is only as reliable as the weakest upstream declaration.

### Sources of International Trade Law

| Layer | Examples | Binding on |
| --- | --- | --- |
| Multilateral treaties | WTO Agreement (GATT 1994, GATS, TRIPS), WCO Harmonized System Convention, Revised Kyoto Convention | States |
| Preferential treaties | FTAs, customs unions (USMCA, CPTPP, RCEP, AfCFTA, EU Customs Union, EU-UK TCA) | States, and traders who claim preference |
| Domestic statutes and regulations | Tariff schedules, customs codes, export control laws, sanctions programs, trade remedy statutes | Traders within the jurisdiction |
| Private uniform law | CISG, Incoterms (ICC), UCP 600, URDG | Contracting parties, if incorporated or applicable |
| Carriage conventions | Hague-Visby Rules, CMR, COTIF, Montreal Convention | Carriers and cargo interests |
| Arbitral and judicial instruments | New York Convention (1958), arbitration rules, choice-of-court agreements | Parties and enforcing courts |
| Soft law and guidance | WCO guidelines, OECD due diligence guidance, ICC publications | Persuasive only, unless made binding by contract or statute |

States implement treaty obligations through domestic law, and individuals and companies are usually bound by the domestic implementation, not directly by the treaty.

### The WTO Framework

The World Trade Organization administers a package of agreements that set the baseline rules for goods, services, and intellectual property.

**Core goods principles (GATT 1994)**

- **Most-Favoured-Nation treatment (Article I):** A WTO member must give every other member the same tariff and regulatory advantages it gives any one of them, subject to exceptions such as FTAs.
- **National treatment (Article III):** Once imported goods have cleared customs, internal taxes and regulations must not treat them less favourably than like domestic goods.
- **Tariff bindings (Article II):** Members commit to maximum tariff rates ("bound rates") and may apply lower rates but generally not higher ones.
- **General elimination of quantitative restrictions (Article XI):** Import and export bans and quotas are generally prohibited, with specified exceptions.
- **Transparency (Article X):** Trade laws must be published and administered uniformly, impartially, and reasonably.
- **General exceptions (Article XX) and security exceptions (Article XXI):** These permit measures for public morals, health, conservation, and essential security interests, subject to non-discrimination and disguised-restriction tests.
- **Regional integration (Article XXIV) and the Enabling Clause:** These permit FTAs and customs unions that meet coverage and external-barrier conditions.

**Key WTO agreements relevant to supply chains**

| Agreement | Supply chain relevance |
| --- | --- |
| Customs Valuation Agreement | Hierarchy of six methods for determining dutiable value |
| Rules of Origin Agreement | Disciplines on non-preferential origin rules; preferential origin guidelines |
| Anti-Dumping Agreement | Conditions for duties on dumped imports |
| SCM Agreement | Disciplines on subsidies and countervailing duties |
| Safeguards Agreement | Temporary, MFN-based relief from import surges |
| TBT and SPS Agreements | Technical regulations, standards, food safety, and plant and animal health measures |
| Import Licensing Procedures | Transparency and predictability of licensing |
| Trade Facilitation Agreement | Advance rulings, single window, release times, appeal rights |
| TRIMs | Prohibits certain local-content and trade-balancing investment measures |
| TRIPS | Minimum IP protection and border enforcement |
| GATS | Services trade across four modes of supply |
| Government Procurement Agreement (plurilateral) | Opens procurement among parties |

**Dispute settlement**

Disputes follow the Dispute Settlement Understanding: consultations, panel, appeal, and adoption of reports. The Appellate Body has been unable to function since December 2019 because of unfilled vacancies. Panel reports can therefore be "appealed into the void," and some members use the Multi-Party Interim Appeal Arbitration Arrangement (MPIA) as an alternative. Enforcement of WTO rulings therefore depends partly on political factors, and supply chain planners should not assume that a WTO ruling will quickly remove a contested measure.

### Preferential Trade Agreements

A preferential trade agreement (PTA) lets goods that qualify as originating in the parties enter at reduced or zero duty.

- **Free trade agreements** remove internal tariffs but let each party keep its own external tariffs, so origin rules are essential to prevent trade deflection.
- **Customs unions** adopt a common external tariff, so origin matters less internally but still matters for third-country preferences.
- **Common markets and single markets** add free movement of services, capital, and labour and regulatory harmonization.

Key supply chain design features of PTAs:

- **Product-specific rules of origin** set the transformation required for each HS line.
- **Cumulation** allows inputs from other PTA members to count as originating (bilateral, diagonal, or full cumulation).
- **Origin proof mechanisms** vary. Examples include self-certification by the importer, exporter, or producer, authorized or registered exporter systems, and government-issued certificates.
- **Verification and retroactive audits** let the importing customs authority request supporting records from the exporter or producer, often through the importer.
- **Tariff phase-outs and staging categories** mean duties may change by calendar year.

### Tariff Classification

The Harmonized Commodity Description and Coding System (HS), maintained by the World Customs Organization, is the common basis for tariff schedules, trade statistics, and many origin and control rules. It is organized into sections, chapters (2 digits), headings (4 digits), and subheadings (6 digits). Countries add national digits (for example 8 to 10 digits) for tariff and statistical purposes. The HS is revised on a roughly five-year cycle. The HS 2022 edition is in force, and the next edition (HS 2027) is scheduled for 1 January 2027, but national implementation timing may vary.

**General Interpretative Rules (GIRs)**

1. **GIR 1:** Classification is determined by the terms of the headings and any relevant section or chapter notes.
2. **GIR 2(a):** Incomplete or unfinished articles are classified as the complete article if they have its essential character; unassembled or disassembled articles are treated the same way.
3. **GIR 2(b):** Mixtures and combinations of materials are treated as including goods consisting of those materials.
4. **GIR 3:** If goods are classifiable under two or more headings, use (a) the most specific description, (b) the component giving essential character, or (c) the heading that occurs last in numerical order.
5. **GIR 4:** Goods that cannot be classified by the previous rules go under the heading for the most akin goods.
6. **GIR 5:** Cases, containers, and packing materials follow specific rules.
7. **GIR 6:** Classification at the subheading level applies the same principles, comparing only subheadings at the same level.

**Practical controls**

- Maintain an authoritative classification master per part number, with the rationale and supporting documents.
- Use binding rulings when available (for example, advance rulings under the Trade Facilitation Agreement and national systems such as binding tariff information).
- Re-validate classification when product design, material composition, or the HS edition changes.

**Example**

A kit combining a battery pack, a charger, and a cable is shipped as a "set." GIR 3(b) asks whether one component gives the set its essential character. If the battery pack does, the set may be classified under the battery pack's heading. Customs authorities may take a different view, which is why high-value or ambiguous items are candidates for a binding ruling.

### Rules of Origin

Origin rules attribute a nationality to goods. There are two types.

- **Non-preferential origin** is used for trade remedies, marking, quotas, statistics, and government procurement.
- **Preferential origin** is used to claim reduced or zero duty under a PTA.

**Common criteria**

- **Wholly obtained or produced:** Goods grown, mined, or born in one country.
- **Substantial transformation:** The goods are changed into a new article with a different name, character, or use (a common non-preferential test).
- **Change in Tariff Classification (CTC):** Non-originating inputs must undergo a tariff shift at a specified level: change of chapter (CC), heading (CTH), or subheading (CTSH).
- **Regional Value Content (RVC):** A minimum share of value must come from the region.
- **Specific process rules:** A named manufacturing operation must occur in the territory.
- **De minimis tolerance:** A small proportion of non-originating content is permitted despite failing the CTC.

**Formulas**

Build-down method, using transaction value (TV) and value of non-originating materials (VNM):

$$RVC_{\text{build-down}} = \frac{TV - VNM}{TV} \times 100$$

Build-up method, using value of originating materials (VOM):

$$RVC_{\text{build-up}} = \frac{VOM}{TV} \times 100$$

Treaties differ in the valuation basis (for example, adjusted value, net cost), permitted methods, averaging, and roll-up and tracing rules, so the formula must be applied exactly as the specific agreement defines it.

### Customs Valuation

The WTO Customs Valuation Agreement requires members to value imported goods using these methods in order:

1. **Transaction value** (Article 1): the price actually paid or payable, adjusted under Article 8.
2. **Transaction value of identical goods** (Article 2).
3. **Transaction value of similar goods** (Article 3).
4. **Deductive value** (Article 5).
5. **Computed value** (Article 6).
6. **Fallback method** (Article 7), applying the preceding methods with reasonable flexibility.

The importer can ask to reverse the order of the deductive and computed methods (Article 4).

**Typical additions to the price paid** (Article 8):

- Assists, such as tooling, dies, molds, engineering, and materials supplied free or at reduced cost by the buyer
- Royalties and license fees that relate to the goods and are a condition of sale
- Selling commissions (but generally not buying commissions)
- Packing, containers, and proceeds of subsequent resale that accrue to the seller
- Transport and insurance to the border, in jurisdictions that value on a CIF basis

**Related-party transactions** are acceptable if the relationship did not influence the price, but transfer pricing documentation and customs value must be reconcilable, and the two regimes can produce different results.

**Multi-tier sales:** Some jurisdictions (for example, the United States under its "first sale" doctrine) can permit valuation on an earlier sale in a chain of sales if strict conditions are met. This is jurisdiction-specific, and many authorities do not follow this approach.

$$CV = P + A_{\text{dutiable}} - D_{\text{permitted}}$$

where $P$ is the price paid or payable, $A_{\text{dutiable}}$ is the sum of required additions, and $D_{\text{permitted}}$ is the sum of permitted exclusions such as post-importation costs separately identified.

### Duties, Taxes, and Landed Cost

**Types of customs duty**

- **Ad valorem:** a percentage of customs value, $D = CV \times r$
- **Specific:** a fixed amount per unit, $D = Q \times s$
- **Compound:** a combination, $D = CV \times r + Q \times s$
- **Tariff-rate quotas (TRQs):** a lower in-quota rate up to a volume, and a higher out-of-quota rate beyond it

**Other charges**

- Value-added tax or goods and services tax (often recoverable by registered businesses)
- Excise taxes
- Customs processing fees
- Trade remedy duties
- Brokerage, bond, and storage costs

A simple landed cost model:

$$LC = CV + D + T_{nr} + B + O$$

where $T_{nr}$ is non-recoverable taxes, $B$ is brokerage and fees, and $O$ is other import-related costs.

### Trade Remedies

Trade remedies are lawful, WTO-regulated exceptions that allow import restrictions in specified circumstances.

| Remedy | Trigger | Key elements | Typical features |
| --- | --- | --- | --- |
| Anti-dumping duty | Export at less than normal value, with material injury and a causal link | Normal value, export price, margin, injury analysis | Company-specific rates; periodic reviews; sunset review after five years |
| Countervailing duty | Specific subsidy, with injury and a causal link | Financial contribution, benefit, specificity | Rate per subsidy program and producer |
| Safeguard | Surge of imports causing or threatening serious injury | No unfair trade finding needed; applies on an MFN basis | Limited duration (initial period up to four years, total normally up to eight), progressive liberalization |

A common way to express the dumping margin (in US practice, as a percentage of export price) is:

$$M = \frac{NV - EP}{EP} \times 100$$

where $NV$ is normal value and $EP$ is export price. For example, if $NV = 100$ and $EP = 80$, then $M = 25\%$. Other jurisdictions express duties relative to the CIF import price, so the same underlying finding can produce different stated rates.

**Supply chain implications**

- Remedy duties usually depend on country of origin, producer, and exporter, so a change of supplier or tier can change the duty rate.
- Authorities can extend measures to goods that circumvent them through minor assembly, transshipment, or small alterations (anti-circumvention).
- Scope rulings determine whether a specific product is covered.
- National security tariffs and other domestic authorities (for example, US Section 232, Section 301, and emergency-powers statutes) sit outside the WTO remedy structure, and their scope and legal basis can change quickly through legislation, executive action, and litigation.

### Non-Tariff Measures and Technical Regulation

Non-tariff measures (NTMs) include any policy other than ordinary customs tariffs that can affect trade flows.

- **Import and export licensing and quotas**
- **Technical regulations and conformity assessment:** CE marking, UKCA, FCC, safety, EMC, and labeling
- **Sanitary and phytosanitary controls:** certificates, inspections, residue limits, and pest controls
- **Environmental and chemical rules:** REACH, RoHS, and waste and battery regulations
- **Forced labour and human rights measures:** import prohibitions with evidentiary burdens on importers (for example, the US Uyghur Forced Labor Prevention Act, which creates a rebuttable presumption for certain goods, and the EU Forced Labour Regulation)
- **Deforestation, conflict minerals, and carbon border measures:** for example, the EU Deforestation Regulation and the EU Carbon Border Adjustment Mechanism. Application dates and scope for several of these measures have been amended or postponed, so verify current timelines.
- **Corporate due diligence statutes:** national and EU requirements to identify and mitigate adverse impacts across supply chains

Under the TBT and SPS Agreements, such measures must be non-discriminatory, based on science or international standards where appropriate, and no more trade-restrictive than necessary.

### Export Controls and Sanctions

**Export controls** restrict the transfer of items, software, and technology for national security, foreign policy, and non-proliferation reasons.

- **Multilateral regimes:** Wassenaar Arrangement (conventional arms and dual-use goods), Nuclear Suppliers Group, Missile Technology Control Regime, Australia Group.
- **US:** Export Administration Regulations (EAR) administered by the Commerce Department, with a Commerce Control List and Export Control Classification Numbers (ECCNs), plus EAR99 for items not listed; International Traffic in Arms Regulations (ITAR) for defense articles. The EAR can apply to items outside the US through re-export rules, de minimis content rules, and foreign direct product rules.
- **EU:** Dual-Use Regulation (EU) 2021/821 and national military lists.
- **Key concepts:** classification, license requirements by destination, end user, and end use, license exceptions, technology transfers including "deemed exports," and recordkeeping.

**Sanctions** restrict dealings with designated countries, entities, individuals, or sectors.

- Sources: UN Security Council resolutions, EU restrictive measures, US OFAC programs, UK sanctions regulations.
- Designated-party lists (for example, OFAC's SDN List) are supplemented by ownership rules that can extend restrictions to entities owned fifty percent or more, individually or in aggregate, by blocked persons.
- Some regimes impose strict civil liability, and some have secondary sanctions effects on non-nationals.
- Anti-boycott laws may prohibit or require reporting of certain boycott-related requests.

**Red flags in supply chain operations**

- Unusual routing through transshipment hubs
- Vague end-use descriptions
- Reluctance to provide end-user information
- Payment from unrelated third parties
- Newly formed counterparties with opaque ownership

### Customs Procedures and Special Regimes

**Core import steps:** pre-arrival data filing (for example, advance cargo information regimes such as the US Importer Security Filing and the EU Import Control System 2), declaration or entry, assessment of duties and taxes, risk-based examination, release, and post-clearance review.

**Key actors**

- **Importer of record (or declarant):** the party legally responsible for the accuracy of the declaration and for duties.
- **Customs broker or representative:** acts on the importer's behalf, with direct or indirect representation depending on the jurisdiction.
- **Exporter of record:** the party responsible for the export declaration and license compliance.
- **Carrier and freight forwarder:** responsible for manifest data and transport documents.

**Special customs regimes**

| Regime | Purpose |
| --- | --- |
| Bonded warehouse | Defer duty while goods are stored |
| Free trade zone / free zone | Defer, reduce, or eliminate duties on goods used or processed within the zone |
| Inward processing / temporary import | Import components for processing and re-export with duty suspension |
| Outward processing | Export for processing abroad and re-import with partial relief |
| Duty drawback | Refund of duties on imported inputs that are later exported |
| Transit (for example, TIR, T1) | Move goods under customs control without paying duty in transit countries |
| Temporary admission (for example, ATA Carnet) | Short-term import of samples, equipment, and exhibits |

**Trusted trader programs** such as Authorized Economic Operator (AEO) and C-TPAT offer simplified procedures and fewer inspections in exchange for demonstrated security and compliance, and are linked internationally by mutual recognition arrangements.

**Compliance standards:** Many jurisdictions require "reasonable care" in making declarations. Penalties can apply for negligence, gross negligence, or fraud, and may be assessed after clearance. Customs record retention periods typically range from three to ten years depending on the jurisdiction and record type (for example, five years from entry under US customs law). Voluntary disclosure programs often reduce penalties for self-identified errors.

### Contractual and Commercial Law

**Sales law:** The UN Convention on Contracts for the International Sale of Goods (CISG) applies by default to sales between parties whose places of business are in different Contracting States, unless excluded by the parties. It excludes consumer sales and certain other transactions.

**Incoterms 2020 (ICC)** define delivery, risk transfer, and cost allocation, but do not govern title transfer, price, payment, or remedies for breach.

| Rule | Modes | Risk passes | Export clearance | Import clearance |
| --- | --- | --- | --- | --- |
| EXW | Any | Goods placed at buyer's disposal at seller's premises | Buyer | Buyer |
| FCA | Any | Delivery to buyer's carrier at named place | Seller | Buyer |
| CPT | Any | Handed to first carrier | Seller | Buyer |
| CIP | Any | Handed to first carrier (insurance to Institute Cargo Clauses (A)) | Seller | Buyer |
| DAP | Any | Delivered at destination, ready for unloading | Seller | Buyer |
| DPU | Any | Delivered and unloaded at destination | Seller | Buyer |
| DDP | Any | Delivered at destination, ready for unloading | Seller | Seller |
| FAS | Sea and inland waterway | Alongside vessel at port of shipment | Seller | Buyer |
| FOB | Sea and inland waterway | On board vessel | Seller | Buyer |
| CFR | Sea and inland waterway | On board vessel (seller pays freight) | Seller | Buyer |
| CIF | Sea and inland waterway | On board vessel (minimum Institute Cargo Clauses (C)) | Seller | Buyer |

EXW places export clearance on the buyer, which is often impractical for a foreign buyer, so FCA is generally preferred where the seller can clear exports. Under DDP, the seller must handle import clearance, which may require the seller to register as importer of record in the destination country.

**Payment and security instruments:** documentary letters of credit under UCP 600, demand guarantees under URDG 758, standby letters of credit, open account with credit insurance, and documentary collections.

**Carriage law:** Hague-Visby Rules (sea, with limits per package or per kilogram), CMR (road), COTIF (rail), and the Montreal Convention (air). The Rotterdam Rules are not in force.

**Dispute resolution:** Parties commonly select governing law and an arbitral seat. Arbitral awards are enforceable in a large number of states under the New York Convention (more than 170 parties). Court judgments are less uniformly enforceable across borders.

**Clauses that matter in tiered structures**

- Compliance with laws and sanctions representations
- Country-of-origin and supplier-declaration obligations with indemnities
- Tariff change and duty allocation clauses (who bears new or increased duties)
- Audit and record access rights
- Flow-down obligations to sub-tier suppliers
- Force majeure and hardship, drafted with attention to sanctions, export bans, and tariff changes
- Change-in-law clauses

### Intellectual Property and Trade

TRIPS sets minimum standards for patents, trademarks, copyrights, designs, geographical indications, and trade secrets, and requires effective enforcement including border measures. For supply chains, the main issues are counterfeit and pirated goods detection by customs, parallel imports and gray markets (where the exhaustion regime of the importing country matters), IP licensing and royalties (which may be dutiable additions to customs value), technology transfer terms, and forced-localization or technology-disclosure requirements that may conflict with trade commitments.

### Services, Data, and Digital Trade

Supply chain platforms rely on cross-border services such as logistics, cloud, engineering, and software. GATS classifies services trade into four modes (cross-border supply, consumption abroad, commercial presence, and movement of natural persons). Cross-border data flows are increasingly regulated through data localization requirements, transfer mechanisms, and digital trade chapters in FTAs, so supply chain visibility platforms and shared master data may themselves be subject to legal restrictions.

### Legal Touchpoints Across a Tiered Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-labelledby="svgtitle">
<title id="svgtitle">Legal Touchpoints Across a Tiered Cross-Border Flow (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Legal Touchpoints Across a Tiered Cross-Border Flow (svg_diagram)</text>
<rect x="20" y="50" width="180" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="110" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Tier-2 Supplier</text>
<text x="110" y="100" text-anchor="middle" font-size="12" fill="currentColor">Country A (component)</text>
<rect x="250" y="50" width="180" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="340" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Tier-1 Supplier</text>
<text x="340" y="100" text-anchor="middle" font-size="12" fill="currentColor">Country B (assembly)</text>
<rect x="480" y="50" width="180" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="570" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">OEM / Importer of Record</text>
<text x="570" y="100" text-anchor="middle" font-size="12" fill="currentColor">Country C</text>
<rect x="710" y="50" width="170" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="795" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Downstream Customer</text>
<text x="795" y="100" text-anchor="middle" font-size="12" fill="currentColor">Domestic or re-export market</text>
<line x1="200" y1="85" x2="248" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="430" y1="85" x2="478" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="660" y1="85" x2="708" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="225" cy="62" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="225" y="67" text-anchor="middle" font-size="12" fill="currentColor">1</text>
<circle cx="455" cy="62" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="455" y="67" text-anchor="middle" font-size="12" fill="currentColor">2</text>
<circle cx="685" cy="62" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="685" y="67" text-anchor="middle" font-size="12" fill="currentColor">3</text>
<text x="20" y="165" font-size="13" fill="currentColor">1 Tier-2 to Tier-1: export license check, sanctions screening, supplier origin declaration, entries.</text>
<text x="20" y="190" font-size="13" fill="currentColor">2 Tier-1 to OEM: HS classification, origin test, customs valuation, origin certificate, AD/CVD scope.</text>
<text x="20" y="215" font-size="13" fill="currentColor">3 OEM to customer: re-export controls, end-use screening, Incoterms risk transfer, product marking.</text>
<line x1="20" y1="240" x2="880" y2="240" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="20" y="266" font-size="13" font-style="italic" fill="currentColor">Cross-cutting: record retention, audit trail, forced-labor due diligence, contract flow-down clauses.</text>
</svg>

### Import Compliance Decision Flow

```mermaid
flowchart TD
    A["Goods arrive at border"] --> B["1. Classify: HS code"]
    B --> C["2. Determine origin: non-preferential and preferential"]
    C --> D["3. Establish customs value"]
    D --> E{"Trade remedies or special measures apply?"}
    E -- Yes --> F["Add AD/CVD, safeguard, or other measure duties"]
    E -- No --> G["Apply MFN or preferential rate"]
    F --> H["4. Check admissibility: licenses, standards, SPS, forced labor, sanctions"]
    G --> H
    H --> I{"Admissible?"}
    I -- No --> J["Hold, re-export, seizure, or remediation"]
    I -- Yes --> K["5. Declare, pay duties and taxes, release"]
    K --> L["6. Post-clearance: record retention, audit, drawback, refund claims"]
```

### Mapping to Tiered Supply Chain Architecture

**Allocation of obligations**

| Domain | Primary obligation holder | Evidence needed from lower tiers | Typical contractual flow-down | Consequence of failure |
| --- | --- | --- | --- | --- |
| Classification | Importer of record / exporter of record | Material composition, function, technical data | Provide accurate product data and notify of design changes | Duty underpayment, penalties |
| Preferential origin | Claimant (importer, exporter, or producer, per treaty) | Supplier origin declarations, BOMs, cost data | Declarations, audit access, notification of change | Preference denial, retroactive duty, penalties |
| Customs value | Importer of record | Price, assists, royalties, commissions | Disclosure of all transaction elements | Underdeclaration penalties |
| Export controls | Exporter, re-exporter, and any party handling controlled items | ECCN or equivalent, end-use data | Classification and end-use warranties | License violations, loss of privileges |
| Sanctions | Every person subject to the relevant jurisdiction | Ownership and counterparty data | Sanctions representations, termination rights | Civil and criminal liability, asset blocking |
| Forced labor and due diligence | Importer and, under some statutes, the in-scope company | Mapping to raw material level, audit reports | Traceability, audit rights, remediation duties | Detention, exclusion from market, fines |
| Trade remedies | Importer of record | Manufacturer, producer, and exporter identities | Accurate identification of producer and origin | Additional duty liability, circumvention findings |

**Master data model sketch (illustrative)**

```yaml
part:
  part_number: "DRV-7742"
  description: "Brushless drive unit, 48V"
  hs_codes:
    - jurisdiction: "C"
      code: "XXXX.XX.XXXX"
      rationale_ref: "CLS-2025-0112"
  export_control:
    - regime: "EAR"
      classification: "EAR99"
  origin:
    non_preferential: "B"
    preferential:
      - agreement: "FTA-X"
        rule: "RVC 60% build-down"
        status: "qualifies"
        evidence_ref: "ORG-2025-0457"
  valuation:
    price_basis: "FOB"
    assists_per_unit: 20.00
    royalties_per_unit: 15.00
  bom:
    - component: "Rotor magnets"
      supplier_tier: 2
      supplier_country: "X"
      originating: false
      declaration_expiry: null
    - component: "Bearings"
      supplier_tier: 2
      supplier_country: "A"
      originating: true
      declaration_expiry: "2026-12-31"
  screening:
    last_denied_party_check: "2026-11-01"
    result: "clear"
```

**Architectural principles**

- **Single source of truth:** Keep HS codes, origin determinations, control classifications, and valuation elements in controlled master data with version history and approval workflows.
- **Evidence expiry management:** Supplier declarations and certificates have validity periods, so track expiry dates and trigger re-collection.
- **Event-driven re-evaluation:** Re-run origin, classification, and screening when BOMs change, suppliers change, tariff schedules change, or sanctions lists update.
- **Segregation of duties:** Separate roles for classification, declaration, and approval.
- **Audit trail:** Preserve the decision logic and the data version used for each declaration, in line with the applicable retention period.
- **Screening at multiple points:** Screen parties and destinations at order, shipment, and payment stages, including ownership data where available.
- **Tier visibility planning:** Define how deep traceability must go for each regulatory regime (for example, sub-tier origin for preference claims or raw material origin for forced-labor regimes).

### Worked Example

**Scenario:** An OEM (Country C, importer of record) buys 1,000 drive units from a Tier-1 assembler (Country B). Country B and Country C are parties to an FTA with a 60% build-down RVC rule for this product. The importing jurisdiction values goods on a CIF basis. All figures are illustrative.

**Step 1: Origin test.** The transaction value for origin purposes is $1,000 per unit. The bill of materials is:

| Component | Value | Originating |
| --- | --- | --- |
| Rotor magnets (Tier-2, outside the FTA area) | $220 | No |
| Controller PCB (Tier-2, outside the FTA area) | $160 | No |
| Housing casting (Tier-2, in FTA area) | $120 | Yes |
| Copper windings (Tier-2, in FTA area) | $100 | Yes |
| Bearings (Tier-2, in FTA area) | $100 | Yes |

$VNM = 220 + 160 = 380$, so $RVC = \frac{1000 - 380}{1000} \times 100 = 62\%$, which meets the 60% threshold.

If the bearings supplier's origin declaration is found invalid and the bearings are treated as non-originating, $VNM = 480$ and $RVC = 52\%$, so the preference claim fails. This shows why tier-level evidence matters.

**Step 2: Customs value per unit.** Price paid $1,000, plus assist (OEM-supplied tooling apportioned over the units) $20, plus royalty (a condition of sale) $15, plus international freight and insurance $60, gives a customs value of $1,095 per unit, or $1,095,000 for the shipment. Omitting the assist and royalty would understate value by $35,000 and expose the importer to duty shortfalls and penalties.

**Step 3: Duty and landed cost.** The MFN duty is 5% and the preferential duty is 0%. VAT is 20% and recoverable. Brokerage is $2,500.

```python
from dataclasses import dataclass


@dataclass
class BomLine:
    part: str
    value: float
    originating: bool


def rvc_build_down(tv, bom):
    vnm = sum(l.value for l in bom if not l.originating)
    return (tv - vnm) / tv * 100


def landed_cost(invoice_fob, assists, royalties, freight_ins,
                mfn_rate, pref_rate, vat_rate, brokerage,
                qualifies, vat_recoverable=True):
    cv = invoice_fob + assists + royalties + freight_ins
    duty = cv * (pref_rate if qualifies else mfn_rate)
    vat = (cv + duty) * vat_rate
    landed = cv + duty + brokerage + (0 if vat_recoverable else vat)
    return {"customs_value": cv, "duty": duty, "vat": vat, "landed_cost": landed}


THRESHOLD = 60.0
bom = [
    BomLine("Rotor magnets", 220, False),
    BomLine("Controller PCB", 160, False),
    BomLine("Housing casting", 120, True),
    BomLine("Copper windings", 100, True),
    BomLine("Bearings", 100, True),
]

rvc = rvc_build_down(1000, bom)
print(f"Baseline RVC: {rvc:.1f}% -> "
      f"{'QUALIFIES' if rvc >= THRESHOLD else 'DOES NOT QUALIFY'} (threshold {THRESHOLD:.1f}%)")

bom_after = [BomLine(l.part, l.value, False if l.part == "Bearings" else l.originating)
             for l in bom]
rvc2 = rvc_build_down(1000, bom_after)
print(f"After supplier-declaration failure: {rvc2:.1f}% -> "
      f"{'QUALIFIES' if rvc2 >= THRESHOLD else 'DOES NOT QUALIFY'} (threshold {THRESHOLD:.1f}%)")

args = dict(invoice_fob=1_000_000, assists=20_000, royalties=15_000,
            freight_ins=60_000, mfn_rate=0.05, pref_rate=0.0,
            vat_rate=0.20, brokerage=2_500)

for label, ok in [("Scenario A (FTA claim valid)", True),
                  ("Scenario B (FTA claim fails)", False)]:
    print(label)
    for k, v in landed_cost(qualifies=ok, **args).items():
        print(f"  {k}: {v:,.2f}")
```

**Output**



```
Baseline RVC: 62.0% -> QUALIFIES (threshold 60.0%)
After supplier-declaration failure: 52.0% -> DOES NOT QUALIFY (threshold 60.0%)
Scenario A (FTA claim valid)
  customs_value: 1,095,000.00
  duty: 0.00
  vat: 219,000.00
  landed_cost: 1,097,500.00
Scenario B (FTA claim fails)
  customs_value: 1,095,000.00
  duty: 54,750.00
  vat: 229,950.00
  landed_cost: 1,152,250.00
```

**Conclusion:** A single invalid Tier-2 declaration moves the shipment from 0% to 5% duty, a difference of $54,750 on this shipment, with additional exposure to retroactive duty and penalties on past shipments if the claim was used before the error was found. Actual treatment depends on the treaty text and the authority's verification rules.

### Common Failure Modes

- Relying on supplier declarations without validating them or tracking expiry dates
- Treating classification as a one-time activity rather than a controlled, versioned process
- Omitting assists, royalties, or commissions from customs value
- Using Incoterms that place compliance duties on the wrong party (for example, EXW when the buyer cannot clear exports)
- Screening only direct counterparties and ignoring owners, intermediaries, and end users
- Assuming that a change of supplier or minor processing step changes origin for remedy purposes
- Failing to monitor tariff, sanctions, and regulatory changes against affected part numbers
- Poor record retention that prevents defense during post-clearance audits

### Best Practices

- Assign named owners for classification, origin, valuation, export control, sanctions, and due diligence, with escalation paths.
- Use binding rulings for high-value or ambiguous classifications and origin determinations where available.
- Build tariff and regulatory change monitoring into sourcing and pricing decisions, and include duty allocation clauses in contracts.
- Run periodic internal audits and sample-based verification of supplier origin data.
- Maintain a voluntary disclosure procedure for self-identified errors.
- Train procurement, logistics, engineering, and sales staff on red flags and escalation triggers.

### Emerging Issues

- Greater use of tariffs and national-security trade measures, with legal bases and scope subject to litigation and rapid change
- Changes to low-value shipment relief and e-commerce customs treatment in several jurisdictions
- Expansion of supply chain due diligence, forced labour, deforestation, and carbon border regimes, with phased and sometimes revised timelines
- Extraterritorial reach of export controls and sanctions
- The continuing WTO dispute settlement impasse and growth of regional and plurilateral arrangements
- Supply chain restructuring (relocation, diversification, and transshipment scrutiny) that raises origin and circumvention questions

**Related Topics**

- Harmonized System classification methodology and binding rulings
- Preferential origin management and supplier declaration programs
- Customs valuation and transfer pricing alignment
- Trade remedy monitoring and anti-circumvention risk
- Export control classification and licensing programs
- Sanctions screening architecture and ownership analysis
- Authorized Economic Operator and trusted trader programs
- Incoterms selection and contract risk allocation
- Supply chain due diligence and traceability systems
- Customs brokerage governance and audit readiness
- Free zones, bonded logistics, and duty drawback design
- Trade compliance master data and rules engine design