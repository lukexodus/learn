## Counterfeit, Diversion, Theft and Gray Market Risk


### Introduction and Scope

Counterfeiting, diversion, theft and gray market activity are four distinct ways that product, value or information leaks out of an intended supply chain design. They have different legal characters, different perpetrators and different detection signatures, but they share one root cause: **goods, documents and data pass through many hands, and the brand owner or system architect cannot observe all of them.**

A **tiered supply chain structure** organizes the network into ranks relative to a focal firm (the OEM or brand owner):

- **Tier 1** suppliers deliver directly to the focal firm (assemblers, contract manufacturers, system suppliers).
- **Tier 2** suppliers deliver to Tier 1 (components, sub-assemblies).
- **Tier 3 and deeper** suppliers provide raw materials and basic parts.
- **Downstream tiers** (distributors, wholesalers, retailers, marketplaces) move finished goods toward the end customer.

Contractual privity and operational visibility are strongest at the first tier and weaken with every additional tier. This visibility gradient is what each of the four risks exploits.

**Key Points**

- **Counterfeit** goods are unauthorized imitations or falsified products that infringe rights or misrepresent origin or quality.
- **Diversion** is the movement of genuine goods outside their authorized territory, channel, program or end use.
- **Theft** is the unlawful taking of goods in custody, in transit or at rest, including fraud-enabled theft such as fictitious pickups.
- **Gray market** goods are genuine, brand-authentic goods sold through unauthorized (but frequently lawful) channels, typically as parallel imports.
- The four risks interact. Stolen and diverted goods feed gray channels, and gray channels give counterfeits a place to hide.
- Controls must be architected per tier and per node, combining contractual, physical, analytical and legal layers. No single technology covers all four.

### Core Definitions

| Risk | Goods Genuine? | Legal Status | Typical Actor | Primary Harm |
| --- | --- | --- | --- | --- |
| Counterfeit | No (imitation, falsified, recycled or remarked) | Illegal (trademark counterfeiting, fraud, product safety laws) | Criminal networks, rogue brokers, rogue sub-tier suppliers | Safety, liability, brand damage, revenue loss |
| Diversion | Yes | Often a contract breach; can be illegal if it violates export controls, controlled-substance rules or program terms | Distributors, resellers, customers, insiders | Price and program erosion, compliance exposure, channel conflict |
| Theft | Yes (until stolen) | Illegal | Organized crime, insiders, fraudulent carriers | Direct loss, delivery failure, injection of stolen goods into legitimate channels |
| Gray market | Yes | Frequently lawful, depending on jurisdiction and "material differences" | Parallel importers, arbitrageurs, unauthorized resellers | Price erosion, warranty and service cost, regulatory mismatch, lost traceability |

#### Counterfeit Sub-Categories

- **Counterfeit (trademark):** an unauthorized copy bearing a protected mark.
- **Falsified:** misrepresents identity, source or history (a term used heavily in pharmaceuticals).
- **Substandard:** a genuine-origin product that fails specification or quality, sometimes through unauthorized process changes.
- **Recycled or remarked:** used parts re-labeled as new, or lower-grade parts re-marked as higher grade (common in electronics).
- **Cloned:** a copy of a design or authentication identity, such as a duplicated serial or tag.
- **Overrun or "third shift" production:** a contract manufacturer builds more units than ordered and sells the surplus. Brand owners often treat these as counterfeit or unauthorized, but the legal characterization varies by jurisdiction and contract.

#### Diversion Sub-Categories

- **Territorial diversion:** product sold outside the licensed region.
- **Channel diversion:** product sold to non-authorized resellers or via marketplaces.
- **Program or price diversion:** goods sold at special pricing (promotions, volume rebates, government or education discounts) are resold outside the program.
- **End-use diversion:** goods reach a prohibited end user or destination, which is a core concern under export controls and sanctions.
- **Donor or subsidized goods diversion:** humanitarian or subsidized goods are redirected to commercial resale.

#### Theft Sub-Categories

- **Full-load theft:** the entire trailer or container is taken.
- **Pilferage:** small-scale, repeated removal, often by insiders.
- **Fictitious pickup:** a fraudster impersonates a legitimate carrier and collects a load.
- **Double brokering:** a load is re-tendered to a second carrier without the shipper's knowledge, creating a gap in accountability.
- **Burglary and yard theft:** theft from facilities, yards, rest areas or terminals.
- **Insider collusion:** employees or contractors enable external theft.
- **Last-mile theft:** parcels taken from delivery points.

### Relationship Between the Four Risks

The risks form a connected system. Controls that address only one risk often push the problem toward another.

```mermaid
flowchart LR
    T["Theft"] --> U["Unauthorized resale channels"]
    D["Diversion"] --> G["Gray market"]
    OV["Overrun production"] --> G
    OV --> C["Counterfeit or unauthorized goods"]
    U --> G
    G --> M["Commingling with fakes"]
    C --> M
    M --> H["Customer harm: safety, warranty, brand erosion"]
```

- Stolen goods need a buyer, and gray and secondary channels supply one.
- Diverted goods that are lawfully sold in the destination become gray market goods.
- Gray channels lack authorized-seller verification, so counterfeits are easier to inject there.
- Overrun goods blur the line between genuine and counterfeit, because they are physically identical to authorized production.

### Why Tiered Structures Amplify Exposure

1. **Visibility decay.** The focal firm typically contracts with Tier 1 only. Sub-tier suppliers are often unknown, unmapped or changed without notice.
2. **Contract chain dilution.** Quality, anti-counterfeit and audit obligations bind Tier 1 but may not flow down to Tier 2 and 3 unless the contract requires cascading clauses.
3. **Sub-contracting drift.** Suppliers outsource without approval, introducing unvetted entities.
4. **Shortage-driven buying.** When allocation or lead times spike, buyers turn to independent distributors and brokers, the highest-risk node for counterfeit electronics and parts.
5. **Multi-hand distribution.** Every transfer of custody (manufacturer, distributor, wholesaler, 3PL, retailer) is an opportunity for diversion, theft or substitution.
6. **Reverse logistics and disposal.** Returns, rejects, scrap and end-of-life goods leave controlled flows and can re-enter the market.
7. **Fragmented data.** Each tier runs its own ERP, WMS and TMS. Without a common identifier and event model, anomalies are invisible.
8. **Economic incentives.** Regional price gaps, rebates and allocation constraints create profit motives for diversion and arbitrage.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Threat Entry Points Across a Tiered Supply Chain (svg_diagram)</title>
<rect width="800" height="360" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Threat Entry Points Across a Tiered Supply Chain (svg_diagram)</text>
<path d="M560,76 L560,54 L720,54 L720,74" fill="none" stroke="#d35400" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowGray)" />
<text x="640" y="46" text-anchor="middle" font-size="11" fill="#d35400">Parallel route (diversion / gray market)</text>
<rect x="20" y="76" width="120" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="80" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Tier 3</text>
<text x="80" y="120" text-anchor="middle" fill="#111111">Raw materials</text>
<rect x="180" y="76" width="120" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="240" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Tier 2</text>
<text x="240" y="120" text-anchor="middle" fill="#111111">Components</text>
<rect x="340" y="76" width="120" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="400" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Tier 1</text>
<text x="400" y="120" text-anchor="middle" fill="#111111">OEM / CM</text>
<rect x="500" y="76" width="120" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="560" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Distribution</text>
<text x="560" y="120" text-anchor="middle" fill="#111111">Distributor / 3PL</text>
<rect x="660" y="76" width="120" height="60" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="720" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Market</text>
<text x="720" y="120" text-anchor="middle" fill="#111111">Retail / e-comm</text>
<line x1="140" y1="106" x2="178" y2="106" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="300" y1="106" x2="338" y2="106" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="460" y1="106" x2="498" y2="106" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="620" y1="106" x2="658" y2="106" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="80" y1="136" x2="80" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="52" y="158" width="56" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="80" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">C</text>
<line x1="240" y1="136" x2="240" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="212" y="158" width="56" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="240" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">C</text>
<line x1="400" y1="136" x2="400" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="366" y="158" width="68" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="400" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">O · T</text>
<line x1="480" y1="106" x2="480" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="452" y="158" width="56" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="480" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">T</text>
<line x1="560" y1="136" x2="560" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="522" y="158" width="76" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="560" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">D · G · C</text>
<line x1="720" y1="136" x2="720" y2="158" stroke="#c0392b" stroke-dasharray="3,3" />
<rect x="688" y="158" width="64" height="26" rx="13" fill="#fdecea" stroke="#c0392b" />
<text x="720" y="176" text-anchor="middle" font-weight="bold" fill="#c0392b">C · G</text>
<text x="20" y="214" font-weight="bold" fill="#111111">Legend</text>
<text x="20" y="234" fill="#111111">C = Counterfeit, falsified, recycled or remarked inputs or finished goods</text>
<text x="20" y="252" fill="#111111">O = Overrun (production beyond ordered quantity by a contract manufacturer)</text>
<text x="20" y="270" fill="#111111">T = Theft (cargo, insider, scrap and reject leakage, fictitious pickup)</text>
<text x="20" y="288" fill="#111111">D = Diversion (genuine goods moved outside authorized territory, program or use)</text>
<text x="20" y="306" fill="#111111">G = Gray market (genuine goods sold through unauthorized, often lawful, channels)</text>
<text x="400" y="340" text-anchor="middle" font-size="11" fill="#555555">Brand-owner visibility is typically highest at Tier 1 and falls toward deeper tiers and toward downstream resale.</text>
</svg>

### Attack Surface by Tier

| Node | Primary Threats | Typical Mechanism | Key Controls |
| --- | --- | --- | --- |
| Tier 3 raw material | Adulteration, substandard material, falsified certificates | Substitution of cheaper material, forged mill or lab certificates | Material testing, certificate verification, source mapping |
| Tier 2 components | Counterfeit or recycled parts, undisclosed sub-contracting | Parts sourced from brokers, harvested from e-waste, re-marked | Authorized-source mandates, flow-down clauses, lot genealogy |
| Tier 1 OEM or contract manufacturer | Overrun, scrap leakage, insider theft, process substitution | Third-shift production, selling rejects, mismatched yield | Mass-balance reconciliation, scrap destruction, unannounced audits |
| Inbound and outbound transit | Cargo theft, fictitious pickup, double brokering, seal tampering | Identity spoofing, hijack, unattended-vehicle theft | Carrier vetting, tracking, secure parking, high-security seals |
| Distributor, wholesaler, 3PL | Diversion, injection of counterfeits, pilferage | Selling outside territory, mixing broker stock | Contractual restrictions, sell-out reporting, serialization, audits |
| Retail and marketplaces | Counterfeit listings, gray imports, return fraud | Third-party sellers, unauthorized resellers | Seller authorization, marketplace monitoring, takedowns |
| Reverse logistics and disposal | Re-entry of returned, rejected or scrapped goods | Returns re-sold, scrap unsold-but-unscrapped | Destruction verification, return authorization and serial checks |

### Counterfeit Risk

#### Industry Patterns

| Sector | Typical Counterfeit Form | Consequence | Reference Frameworks |
| --- | --- | --- | --- |
| Electronics and semiconductors | Recycled, remarked, cloned or out-of-spec parts | Field failure, mission-critical failure | SAE AS5553, AS6081, AS6171, IDEA-STD-1010; DFARS 252.246-7007 and 7008 |
| Pharmaceuticals | Falsified or substandard medicines | Patient harm | US DSCSA; EU Directive 2011/62/EU and Delegated Regulation (EU) 2016/161 |
| Aerospace and automotive parts | Suspected unapproved parts (SUP), fake fasteners, bearings, brake components | Safety-critical failure | Aviation authority guidance, supplier quality systems |
| Consumer and luxury goods | Branded goods copies | Brand dilution, revenue loss | Trademark law, customs recordation |
| Food and beverage | Adulteration, mislabeling, origin fraud | Public health, recall | Food safety regimes, authenticity testing |
| Industrial MRO and chemicals | Fake lubricants, abrasives, electrical protection devices | Equipment damage, fire, injury | Product certification, authorized-distributor programs |

#### Entry Vectors

1. **Open-market and broker purchases** during shortages.
2. **Sub-tier substitution** where a Tier 2 or 3 supplier swaps materials or parts.
3. **Overrun and rejects** from contract manufacturers.
4. **Re-entry of used or scrapped goods** (e-waste harvesting, uncontrolled scrap).
5. **Marketplace sellers** and drop-ship intermediaries.
6. **Post-sale and service parts** channels, where counterfeits supply aftermarket demand.
7. **Documentation fraud:** forged certificates of conformance, test reports and customs paperwork.

#### Control Layers

- **Prevent:**
  - Buy from original manufacturers or authorized distributors; require formal approval for any exception.
  - Cascade anti-counterfeit and flow-down clauses to sub-tiers.
  - Maintain a sub-tier map for critical parts.
  - Qualify and audit suppliers on counterfeit-avoidance practices.
- **Detect:**
  - Incoming inspection using risk-based sampling.
  - Authentication checks on serial numbers and digital identifiers.
  - Lab testing: visual and microscopic inspection, X-ray, XRF, decapsulation and electrical testing for electronics; spectroscopy and chromatography for pharmaceuticals and chemicals.
- **Respond:**
  - Quarantine suspect lots immediately.
  - Preserve evidence and chain of custody.
  - Notify customers, regulators and law enforcement where required.
  - Report through industry information-sharing channels.
- **Recover:**
  - Replace affected parts, perform root-cause analysis, update the approved-source list and re-qualify suppliers.

#### Authentication Technology Classes

| Class | Examples | Strength | Limitation |
| --- | --- | --- | --- |
| Overt | Holograms, color-shifting inks, security labels | Easy field checks by consumers | Visual features can be replicated |
| Covert | Hidden inks, microtext, taggants | Harder for counterfeiters to notice | Requires a reader or knowledge |
| Forensic | DNA markers, chemical taggants, material fingerprints | High confidence in lab | Cost and speed, laboratory dependence |
| Digital identity | Unique serialized codes, secure NFC or RFID, cryptographic signatures | Per-unit authentication, supports track-and-trace | Plain serials can be copied (cloning) unless protected by cryptography or back-end anomaly detection |
| Physically unclonable features | Intrinsic surface or material patterns | Hard to copy | Requires imaging and database infrastructure |

Performance criteria for authentication tools are addressed in ISO 12931, and ISO 22380 provides general principles for product fraud risk and countermeasures. No authentication element is absolute; effectiveness varies by deployment, enforcement and attacker capability.

### Diversion Risk

#### Economics of Diversion

Diversion occurs when the price, program terms or availability differ across channels or regions enough to reward redirection. Common triggers include:

- Regional price discrimination and currency swings.
- Promotional discounts, rebates and chargebacks with weak validation.
- Allocation of scarce products that leaves some buyers over-supplied.
- Distributors with excess inventory and quota pressure ("channel stuffing").
- Export-controlled or sanctioned destinations reached through transshipment.

#### Detection Signals

- **Sell-in versus sell-out mismatch:** a distributor's reported in-territory sales are far below its purchases.
- **Geographic anomalies:** serial or activation events appear in regions that the distributor does not serve.
- **Volume inconsistency:** orders do not fit the distributor's historical demand or customer base.
- **Pricing anomalies:** unusually aggressive offers on public marketplaces.
- **Rebate or chargeback irregularities:** claims that do not reconcile with end-customer evidence.
- **Documentation red flags:** unusual freight forwarders, vague end-use statements, mismatched consignee details.

#### Controls

- **Contractual:** territory and customer restrictions, sell-out reporting duties, audit rights, termination rights and remedies.
- **Programmatic:** require proof of end customer for special-pricing claims, set purchase caps tied to demonstrated demand, and rotate allocation based on compliance.
- **Technical:** serialization with geo-event capture, region-locked product variants or firmware, and activation registration.
- **Trade compliance:** screen customers and consignees against restricted-party lists, collect end-use and end-user statements, and train staff on red flags. Obligations differ by jurisdiction (for example, US Export Administration Regulations, OFAC sanctions, EU dual-use regulation); consult compliance counsel.
- **Analytics:** continuous monitoring of sell-in versus sell-out ratios with peer-group comparison.

### Theft Risk

#### Where and How Theft Occurs

- **At rest:** warehouses, yards, terminals, cross-docks. Weekends, holidays and shift changes are common windows [Inference: based on commonly reported industry patterns; incident timing varies by region and year].
- **In transit:** unattended trucks, unsecured stops, container yards, rail and intermodal ramps.
- **By deception:** fictitious pickups and double brokering, where identity theft rather than force achieves the theft.
- **From inside:** collusion between employees or contractors and external actors, and fraudulent write-offs.

Frequently targeted goods include consumer electronics, pharmaceuticals, food and beverage, metals, auto parts and high-value, easily resold consumer goods. Targeting depends on resale liquidity, not only on value.

```mermaid
sequenceDiagram
    participant S as Shipper
    participant B as Broker
    participant F as Fraudster with spoofed carrier identity
    participant W as Warehouse
    S->>B: Tender load
    B->>F: Book load (carrier credentials appear valid)
    F->>W: Arrive with driver and forged paperwork
    W->>F: Release freight
    F-->>B: Goes silent, no tracking, no delivery
    B-->>S: Missed delivery, claim opened
    Note over S,W: Goods may be re-sold via gray or secondary channels
```

#### Controls

| Layer | Measures |
| --- | --- |
| Carrier vetting | Verify operating authority and registration with the regulator; confirm contact details independently (call back using known-good numbers, not those in the tender); reject unusual email domain changes or last-minute carrier swaps |
| Pickup authentication | Pre-shared pickup codes or PINs, driver and vehicle photo ID matching the booking, appointment verification |
| Physical security | Facility standards such as TAPA FSR, trucking standards such as TAPA TSR, high-security seals meeting ISO 17712, kingpin and landing-gear locks |
| Technology | Real-time tracking, geofencing, door-open sensors, trailer tracking with independent power |
| Routing and timing | Secure parking, limit stops, team drivers or escorts for high-value loads, avoid staging loads over weekends |
| Cyber hygiene | Protect load-board, TMS and EDI/API credentials; monitor for account takeover and spoofed domains |
| Insurance | Verify theft exclusions (for example, unattended-vehicle clauses) and warranty conditions |
| Response | Immediate escalation, law-enforcement notification, notify marketplaces and secondary buyers where applicable |

### Gray Market Risk

#### Legal and Economic Basis

Gray market goods are genuine products. Their legality depends on the legal doctrine of **exhaustion** (in the US, the "first sale" doctrine): after an authorized first sale, the rights holder's control over resale is limited. Jurisdictions differ:

- **EU and EEA:** trademark rights are generally exhausted for goods first placed on the market in the EEA with the owner's consent. Imports from outside the EEA can generally be blocked.
- **United States:** the copyright first-sale doctrine applies to lawfully made copies, including those made abroad (*Kirtsaeng v. John Wiley & Sons*, 2013). Trademark gray goods are analyzed differently, and goods that are materially different from authorized US versions may infringe. US Customs regulations (19 CFR 133.23, the "Lever rule") can restrict certain gray imports with material differences.
- **Other jurisdictions:** national, regional or international exhaustion regimes vary.

This area is fact-specific and changes over time; legal counsel should confirm treatment for any specific product and market.

#### Arbitrage Condition

Parallel imports are viable when the price gap exceeds the arbitrageur's cost to move and resell:

$$\pi_{arb} = p_{high} - \left(p_{low} + c_{freight} + c_{duty} + c_{handling} + c_{risk}\right)$$

When $\pi_{arb} > 0$, gray flow is economically attractive.

**Example**

- $p_{high} = \$1{,}000$ (target market), $p_{low} = \$820$ (source market)
- $c_{freight} = \$25$, $c_{duty} = \$40$, $c_{handling} = \$30$, $c_{risk} = \$20$
- Total landed cost: $820 + 115 = \$935$
- $\pi_{arb} = 1000 - 935 = \$65$ per unit (6.5% of the high price)

The price gap ($180) exceeds the transfer cost ($115). Closing the gap below $115, or raising transfer costs (region-specific variants, warranty differences, serialization-based enforcement), removes the incentive. Figures are illustrative.

#### Harms

- Price erosion and channel conflict with authorized resellers.
- Warranty and service claims on goods sold outside the authorized territory.
- Regulatory mismatch: wrong language, labeling, voltage, safety marks or registration.
- Weak recall reach, because gray channels are outside the manufacturer's customer records.
- Greater exposure to counterfeit commingling [Inference: the absence of authorized-seller verification makes injection easier, though degree varies by sector].

#### Controls

- **Price and program governance:** reduce unjustified regional gaps, tighten promotional eligibility, and review currency-driven drift.
- **Product differentiation:** regional SKUs, region-specific packaging, power plugs, firmware or software region controls.
- **Serialization and registration:** link serials to authorized markets and warranty eligibility.
- **Authorized reseller programs:** verification of sellers, marketplace brand registries, and clear warranty terms.
- **Pricing policies:** minimum advertised price (MAP) and resale price rules are subject to antitrust law that differs by jurisdiction (for example, US federal law applies a rule-of-reason standard to minimum resale price agreements after *Leegin*, while EU competition law treats resale price maintenance more strictly). Review with counsel before implementation.

### Quantitative Risk Modeling

#### Annualized Loss Expectancy

$$ALE = SLE \times ARO, \qquad SLE = AV \times EF$$

Here $AV$ is the asset value, $EF$ the exposure factor (fraction lost per event) and $ARO$ the annualized rate of occurrence.

**Example (Cargo Theft)**

- Shipments per year $N = 12{,}000$; per-shipment theft probability $p = 0.0008$.
- Expected thefts: $\lambda = Np = 9.6$ per year.
- Average load value $180,000; recovery rate 20\%; secondary costs (investigation, delay, replacement logistics) $15,000 per event.
- Loss per event: $180{,}000 \times 0.8 + 15{,}000 = \$159{,}000$.
- $ALE = 9.6 \times 159{,}000 = \$1{,}526{,}400$.

All inputs are hypothetical; real values must come from loss history and lane-level data.

#### Multi-Tier Counterfeit Escape Probability

For a counterfeit introduced at tier $k$, the probability it reaches the customer is the introduction probability times the chance it evades detection at each downstream node:

$$P_{reach} = p_k \prod_{j}(1 - d_j)$$

**Example**

- Introduction at Tier 3: $p_3 = 0.03$.
- Detection probabilities at downstream nodes: Tier 2 incoming $d = 0.2$, Tier 1 incoming $d = 0.5$, distributor $d = 0.3$.
- $P_{reach} = 0.03 \times 0.8 \times 0.5 \times 0.7 = 0.0084$.
- Raising Tier 1 incoming detection from 0.5 to 0.8: $0.03 \times 0.8 \times 0.2 \times 0.7 = 0.00336$.

This assumes independent detection events [Inference: independence rarely holds in practice, since the same testing methods and personnel can share blind spots].

#### Sampling Plan for Counterfeit Detection

If a fraction $\pi$ of a lot is counterfeit and a test has sensitivity $s$, the chance of detecting at least one counterfeit in $n$ units is:

$$P_{detect} = 1 - (1 - \pi s)^n$$

The sample size for a target confidence $\beta$ is:

$$n \geq \frac{\ln(1 - \beta)}{\ln(1 - \pi s)}$$

**Example:** $\pi = 0.02$, $s = 0.9$, $\beta = 0.95$ gives $\pi s = 0.018$ and $n \geq \ln(0.05)/\ln(0.982) \approx 164.9$, so **165 units**. This presumes random sampling from a well-mixed lot; if counterfeits are clustered in specific reels, cartons or pallets, stratified sampling is needed.

#### Mass-Balance Check for Overrun

For a contract manufacturer, unexplained material consumption indicates possible unauthorized production:

$$U = M_{consumed} - Q_{ordered}\,(1 + s)\,m_{unit}$$

Here $Q_{ordered}$ is the ordered quantity, $s$ the approved scrap allowance and $m_{unit}$ the material per unit. A persistent positive $U$ beyond tolerance triggers an audit. Yield, rework and measurement error must be accounted for in the tolerance.

#### Residual Risk Scoring

$$R_{res} = L \times I \times (1 - CE)$$

Here $L$ is likelihood (1 to 5), $I$ is impact (1 to 5) and $CE$ is control effectiveness (0 to 1).

| Risk Scenario | L | I | CE | Residual Score |
| --- | --- | --- | --- | --- |
| Counterfeit via broker during shortage | 4 | 5 | 0.50 | 10.0 |
| Full-load cargo theft | 4 | 4 | 0.60 | 6.4 |
| Gray market parallel import | 4 | 2 | 0.30 | 5.6 |
| Diversion via distributor | 3 | 3 | 0.40 | 5.4 |

Scores are ordinal planning aids, not measured probabilities; calibrate scales to the organization's risk appetite.

### Traceability Architecture

A traceability layer gives the shared identifier and event model that analytics and enforcement need.

- **GTIN (Global Trade Item Number):** identifies the product type.
- **SGTIN (serialized GTIN):** adds a unique serial for item-level identity.
- **Data carriers:** GS1 DataMatrix and QR codes (including GS1 Digital Link URIs) encode identifiers on packs and labels.
- **EPCIS (Electronic Product Code Information Services):** a GS1 standard for sharing supply-chain events along four dimensions (what, when, where, why). Core event types include ObjectEvent, AggregationEvent (packing into cases and pallets), TransactionEvent (linking to business documents) and TransformationEvent (inputs to outputs, important for genealogy). EPCIS 2.0 added JSON and JSON-LD bindings and sensor-data support.
- **Verification services:** brand-owner or industry-run query services confirm that a serial was issued and has not been dispensed or flagged (for example, pharmaceutical verification routers and repositories under DSCSA and EU FMD).

**Design principles**

1. Serial numbers alone do not authenticate. A copied valid serial can be placed on a fake. Pair serialization with back-end anomaly detection (duplicate scans, impossible geography) or cryptographic protections such as signed codes or secure tags.
2. Capture events at custody transfers and at known high-risk nodes (receipt, break-bulk, dispense, return).
3. Maintain lot genealogy across tiers using TransformationEvents or equivalent BOM-linked records, so Tier 1 output can be traced back to Tier 2 and 3 inputs.
4. Define data-sharing agreements early. Sub-tier cooperation is a contractual and commercial problem as much as a technical one.
5. Distributed-ledger approaches can provide shared, tamper-evident records, but they do not verify the physical truth of what is recorded [Inference: benefits depend on who writes data and how physical-to-digital binding is enforced].

### Control Framework

| Layer | Prevent | Detect | Respond |
| --- | --- | --- | --- |
| Governance | Risk ownership, approved-source policy, anti-counterfeit and security policy | Internal audit, KPI reviews | Escalation matrix, legal and regulatory engagement |
| Supplier and tier management | Sub-tier mapping, tiered supplier risk rating, flow-down clauses | Supplier audits, unannounced visits, certificate verification | Corrective action requests, suspension, termination |
| Contractual | Territory terms, audit rights, reporting duties, indemnities, scrap destruction obligations | Contract compliance checks | Liquidated damages, remedies, injunctions |
| Operational | Secure handling, controlled scrap, return authorization | Cycle counts, mass-balance, incoming inspection | Quarantine, recall or stop-ship decisions |
| Technology | Serialization, secure labels, tracking, region locks | Anomaly analytics, marketplace monitoring, scan verification | Block serials, remote disablement where lawful |
| Legal and enforcement | Trademark registration, customs recordation | Market surveillance, test purchases | Takedowns, litigation, law-enforcement referrals |

**Key contract clauses**

- Obligation to buy only from authorized sources and to disclose sub-tier suppliers for critical items.
- Flow-down of counterfeit-avoidance and chain-of-custody requirements.
- Audit and inspection rights, including at sub-tiers.
- Destruction (with proof) of scrap, rejects and tooling at end of life.
- Prohibition on overrun sales and on use of rejected goods.
- Notification duty for suspected counterfeit, diversion or theft.
- Cost allocation for detection, quarantine and remediation.

### Implementation Examples

#### Example 1: Detecting Possible Diversion from Sell-In and Sell-Out Data

This script compares each distributor's in-territory sell-out ratio against its peers and flags unusually low values.

```python
from statistics import mean, pstdev

# Quarterly units shipped to each distributor (sell-in) and units the
# distributor reports as sold inside its authorized territory (sell-out)
records = {
    "DIST-A": (1000, 950),
    "DIST-B": (1200, 1110),
    "DIST-C": (800, 760),
    "DIST-D": (1500, 1050),
    "DIST-E": (900, 855),
    "DIST-F": (1100, 1000),
}

ratios = {d: out / inn for d, (inn, out) in records.items()}
mu = mean(ratios.values())
sigma = pstdev(ratios.values())

Z_THRESHOLD = -2.0  # one-sided: unusually LOW in-territory sell-out

for dist, r in ratios.items():
    z = (r - mu) / sigma
    flag = "  <-- FLAG" if z <= Z_THRESHOLD else ""
    print(f"{dist}  ratio={r:.3f}  z={z:+.2f}{flag}")
```

**Output**



```
DIST-A  ratio=0.950  z=+0.59
DIST-B  ratio=0.925  z=+0.31
DIST-C  ratio=0.950  z=+0.59
DIST-D  ratio=0.700  z=-2.20  <-- FLAG
DIST-E  ratio=0.950  z=+0.59
DIST-F  ratio=0.909  z=+0.13
```

A flag is a prompt for investigation, not proof of diversion; slow sell-out can have legitimate causes such as seasonality or inventory build. With only a handful of peers, z-scores are mathematically bounded and unstable. Production systems should use larger peer groups, robust statistics (median and MAD), trend analysis and product-level segmentation. Exact output formatting may vary by Python version and platform.

#### Example 2: Rule-Based Serial Event Screening

This script screens serialized event histories for clone, unknown-serial and out-of-territory indicators.

```python
from collections import defaultdict

AUTHORIZED = {"DE", "FR"}  # markets authorized for this lot

events = [
    ("SN-1001", "commission", "DE"),
    ("SN-1001", "ship", "DE"),
    ("SN-1001", "receive", "FR"),
    ("SN-1001", "dispense", "FR"),
    ("SN-1002", "commission", "DE"),
    ("SN-1002", "ship", "DE"),
    ("SN-1002", "receive", "FR"),
    ("SN-1002", "dispense", "FR"),
    ("SN-1002", "dispense", "FR"),
    ("SN-1003", "commission", "DE"),
    ("SN-1003", "ship", "DE"),
    ("SN-1003", "receive", "BR"),
    ("SN-9999", "receive", "FR"),
    ("SN-9999", "dispense", "FR"),
]

by_serial = defaultdict(list)
for serial, event, country in events:
    by_serial[serial].append((event, country))

def evaluate(history):
    flags = []
    types = [e for e, _ in history]
    if "commission" not in types:
        flags.append("UNKNOWN_SERIAL")
    if types.count("dispense") > 1:
        flags.append("DUPLICATE_DISPENSE")
    if "dispense" in types:
        idx = types.index("dispense")
        if any(t != "dispense" for t in types[idx + 1:]):
            flags.append("POST_DISPENSE_EVENT")
    out_of_bounds = sorted({c for _, c in history if c not in AUTHORIZED})
    if out_of_bounds:
        flags.append("DIVERSION_SUSPECT(" + ",".join(out_of_bounds) + ")")
    return flags or ["OK"]

for serial in sorted(by_serial):
    print(f"{serial}: {', '.join(evaluate(by_serial[serial]))}")
```

**Output**



```
SN-1001: OK
SN-1002: DUPLICATE_DISPENSE
SN-1003: DIVERSION_SUSPECT(BR)
SN-9999: UNKNOWN_SERIAL
```

In real deployments, event feeds arrive out of order, so rules should use event timestamps and tolerate legitimate edge cases such as returns and re-commissioning.

#### Example 3: Scenario Walkthrough for a Shortage-Driven Counterfeit Risk

**Example**

A Tier 1 electronics manufacturer faces a component allocation shortage and is offered 20,000 units by an unlisted broker at a discount.

1. **Risk recognition:** open-market purchase of a critical component is a high-risk event under the approved-source policy.
2. **Decision gate:** purchasing requires quality and engineering approval and first checks whether authorized distributors or the original manufacturer can supply or provide authenticity documentation.
3. **Supplier due diligence:** verify the broker's history, traceability to the original manufacturer, and returns policy.
4. **Enhanced inspection:** apply a sampling plan sized from the sampling formula, plus external-visual, X-ray, decapsulation and electrical tests by an accredited lab.
5. **Segregation:** hold the lot in quarantine until results are accepted.
6. **Decision and records:** release, reject or return; retain lot records for genealogy and later investigation.
7. **Feedback:** if anomalies appear, report through the organization's incident process, notify customers where required, and update the broker risk rating.

### Metrics and KPIs

| KPI | Definition | Use |
| --- | --- | --- |
| Counterfeit incidents per period | Count of confirmed counterfeit detections | Trend and severity |
| Percentage of spend with authorized sources | Authorized-source spend divided by total spend on critical parts | Prevention compliance |
| Sub-tier visibility coverage | Critical parts with mapped Tier 2 and 3 sources divided by total critical parts | Tier transparency |
| Sell-through variance by distributor | Deviation of in-territory sell-out from sell-in | Diversion screening |
| Gray market price gap | Price difference between regions relative to transfer cost | Arbitrage pressure |
| Cargo theft incidents per 1,000 shipments | Theft events normalized by volume | Theft frequency |
| Loss per $1M shipped | Value lost to theft divided by shipped value, scaled | Theft severity |
| Recovery rate | Value recovered divided by value stolen | Response effectiveness |
| Time to detect | Mean time from event to detection | Monitoring maturity |
| Marketplace takedown rate and time | Listings removed and median removal time | Enforcement effectiveness |
| Audit finding closure rate | Closed findings divided by raised findings | Governance discipline |

### Incident Response Workflow

```mermaid
flowchart TD
    A["Signal detected: scan anomaly, test failure, suspicious listing, theft report"] --> B["Triage and severity scoring"]
    B --> C{"Safety or regulatory impact?"}
    C -- Yes --> D["Escalate: quarantine, notify regulators, assess recall"]
    C -- No --> E["Classify: counterfeit, diversion, theft, or gray market"]
    D --> E
    E --> F["Containment: hold inventory, suspend shipments, block serials"]
    F --> G["Investigation: trace lots, interview partners, forensic analysis"]
    G --> H["Remediation: contract action, legal action, customs recordation, law enforcement"]
    H --> I["Control update: analytics rules, supplier tiering, program redesign"]
    I --> A
```

Key points for response:

- Preserve evidence and chain of custody from the first moment.
- Distinguish classification early because each class has different legal and communication paths (for example, a gray market sale may not be illegal, while counterfeit and theft usually involve law enforcement).
- Coordinate legal, quality, security, trade compliance and communications from the outset.
- Capture lessons learned and feed them back into controls.

### Regulations and Standards Reference

| Area | Instrument | Relevance |
| --- | --- | --- |
| Trademark counterfeiting (US) | Lanham Act; 18 U.S.C. § 2320 | Civil and criminal remedies for counterfeit goods |
| Customs enforcement (US) | 19 CFR Part 133 | Recordation of marks, border enforcement, gray goods under material-difference rules |
| Online marketplaces (US) | INFORM Consumers Act | Seller verification and transparency for high-volume third-party sellers |
| Pharma supply chain (US) | Drug Supply Chain Security Act (DSCSA) | Interoperable, electronic, package-level tracing; enforcement dates have been phased and extended, so verify current status |
| Pharma supply chain (EU) | Directive 2011/62/EU; Delegated Regulation (EU) 2016/161 | Unique identifiers and anti-tampering devices on medicine packs |
| Defense electronics (US) | NDAA FY2012 Section 818; DFARS 252.246-7007 and 7008 | Counterfeit electronic part detection and avoidance systems, source requirements |
| Electronics standards | SAE AS5553, AS6081, AS6171; IDEA-STD-1010 | Avoidance, distributor controls, test methods, visual inspection |
| Product fraud | ISO 22380; ISO 12931 | Product fraud risk principles; authentication tool performance |
| Supply chain security | ISO 28000; TAPA FSR and TSR; customs trusted-trader programs (C-TPAT, AEO) | Security management systems, facility and trucking security, trusted trader status |
| Cargo seals | ISO 17712 | Mechanical seals for freight containers |
| Export and sanctions | US EAR; OFAC sanctions programs; EU dual-use regulation | End-use diversion and restricted-party controls |
| Gray goods case law | *Quality King v. L'anza* (1998); *Kirtsaeng v. John Wiley & Sons* (2013) | US copyright first-sale doctrine and parallel imports |
| Resale pricing | *Leegin v. PSKS* (2007); EU competition rules | Constraints on minimum price policies |

Legal requirements, enforcement dates and standard editions change; confirm the current version and jurisdictional applicability before relying on any entry. Published OECD/EUIPO estimates have placed counterfeit and pirated goods at roughly 2% to 3% of world trade across recent editions [Unverified: figures and methodology differ by edition and should be checked against the latest report].

### Common Pitfalls

1. **Treating Tier 1 compliance as end-to-end assurance.** Sub-tier events never appear in Tier 1 reports without flow-down and audit.
2. **Relying on serialization alone.** Copied serials defeat naive verification.
3. **Confusing gray market with counterfeit.** The goods are genuine, so the legal and communication responses differ. Over-reaction can create legal exposure.
4. **Ignoring reverse logistics.** Returns, rejects and scrap are leakage paths that are often outside security programs.
5. **Single-source analytics.** Diversion detection based only on sell-in data misses geographic and price signals.
6. **Neglecting incentive design.** Price gaps, quota pressure and rebate programs can cause the behavior controls try to suppress.
7. **Uncoordinated response.** Treating theft, counterfeiting and diversion as separate functional problems misses the shared channels.
8. **Overlooking carrier identity verification.** Fictitious pickups succeed through weak identity checks, not weak locks.
9. **Unreviewed pricing and policy controls.** Resale price and territory restrictions carry antitrust risk.

**Conclusion**

Counterfeit, diversion, theft and gray market risk are manifestations of the same architectural weakness: limited visibility and control across tiers and handoffs, combined with economic incentives to exploit them. Effective risk architecture maps sub-tiers, constrains sourcing to authorized channels, cascades contractual obligations, builds item-level and lot-level traceability, monitors sell-in and sell-out and carrier behavior analytically, and coordinates physical, legal and commercial responses. Residual risk can be reduced and measured, but not eliminated; controls require continuous tuning as attackers, markets and regulations evolve.

**Related Topics**

- Sub-tier supplier mapping and multi-tier visibility
- Authorized distributor and reseller program design
- Serialization, EPCIS event design and verification services
- Supplier qualification and anti-counterfeit audit programs
- Cargo security standards and carrier vetting programs
- Export control, sanctions screening and end-use monitoring
- Brand protection: marketplace monitoring, takedown and customs recordation
- Pricing architecture, regional price governance and channel conflict
- Reverse logistics, returns authorization and scrap governance
- Supply chain risk quantification and scenario modeling