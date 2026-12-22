## Trade Based Money Laundering


### Overview and Definition

Trade Based Money Laundering (TBML) is the process of disguising the proceeds of crime and moving value through trade transactions in order to legitimize their illicit origin or to finance illicit activity. This is the working definition used by the Financial Action Task Force (FATF), the intergovernmental standard-setter for anti-money-laundering (AML) controls, and the Egmont Group, the network of national financial intelligence units. The central idea is that the *trade transaction itself* (an invoice, a shipment, a letter of credit, a customs declaration) becomes the vehicle for transferring value across borders. Cash or bank transfers are only the settlement leg.

TBML differs from conventional laundering in three ways:

- **Value moves through goods and documents**, not only through money, so the illicit transfer hides inside an apparently legitimate commercial rationale.
- **Misrepresentation is the mechanism.** Price, quantity, quality, description or even the existence of the goods is falsified, or the payment is routed through unrelated third parties.
- **Detection requires both financial and trade expertise.** Banks see payments, customs authorities see shipments, and tax authorities see declarations. Rarely does one party see all three.

**Key Points**

- TBML exploits the volume, complexity and fragmented oversight of international trade.
- The core techniques are over-/under-invoicing, multiple invoicing, over-/under-shipment, falsely described goods and services, and phantom shipments.
- Related mechanisms include the Black Market Peso Exchange (BMPE), trade-based value transfer in informal value transfer systems (such as hawala), and misuse of free trade zones.
- Detection depends on integrating price benchmarking, mirror trade analysis, document verification, beneficial ownership analysis and fund-flow tracing.

### Why Trade Is Attractive to Launderers

| Factor | Description |
| --- | --- |
| Volume and noise | The sheer number of international trade transactions makes any single abnormal transaction hard to isolate. |
| Complexity | Each shipment involves exporters, importers, banks, insurers, freight forwarders, customs brokers, carriers and inspection agencies across several jurisdictions and currencies. |
| Limited inspection | Only a small fraction of containers are physically inspected; commonly cited figures are low single-digit percentages [Unverified, varies by jurisdiction and period]. |
| Open account dominance | Most trade is settled on open account terms (commonly cited as a large majority of global trade, though estimates vary by source and period). Banks see only a payment, not the underlying documents. |
| Pricing subjectivity | Unique, customized, differentiated or low-liquidity goods and most services have no single "fair" price, which gives launderers a plausible defense. |
| Legal and regulatory fragmentation | Customs, tax, FX-control and AML regimes are administered by separate agencies with different data and mandates. |
| Free trade zones (FTZs) | Lighter documentary controls, bonded storage and re-export activity can obscure the origin and destination of goods. |

**Settlement methods and bank visibility**

| Settlement method | Bank involvement | Document visibility to bank | Relative TBML opacity |
| --- | --- | --- | --- |
| Advance payment (prepayment) | Payment processing only | None | High |
| Open account | Payment processing only | None unless requested | High |
| Documentary collection | Handles documents, no payment undertaking | Partial | Medium |
| Documentary letter of credit (LC) | Issues or confirms, examines documents | High (documents examined) | Lower, though document fraud is still possible |
| Guarantees and standby LCs | Undertaking to pay on demand | Variable | Medium |
| Supply chain finance and receivables financing | Finances invoices | Invoice-level | Medium, since fictitious invoices can be financed |

### Mapping TBML to the Money Laundering Stages

| Stage | TBML manifestation |
| --- | --- |
| Placement | Cash proceeds are used to buy goods (for example, in the BMPE), or are deposited via structuring and then used to pay suppliers. |
| Layering | Over-/under-invoicing, multiple invoicing, phantom shipments, third-party payments, back-to-back LCs, and re-routing through multiple jurisdictions. |
| Integration | Sale of the goods in the destination market, apparent trade profits, and legitimate-looking trade receivables or payables. |

### Core Techniques

#### Over- and Under-Invoicing of Goods and Services

The launderer misstates the price of goods or services on the commercial invoice. The value transferred between the two parties is:

$$V_{\text{transfer}} = (P_{\text{invoice}} - P_{\text{fair}}) \times Q$$

where $P_{\text{invoice}}$ is the invoiced unit price, $P_{\text{fair}}$ is the arm's-length benchmark unit price and $Q$ is the quantity. A useful normalized indicator is the price ratio:

$$\rho = \frac{P_{\text{invoice}}}{P_{\text{fair}}}$$

Values of $\rho$ materially above or below 1 indicate potential misinvoicing, though legitimate causes exist (quality differences, contract terms, hedged prices, volume discounts, currency effects).

| Scheme | Direction of value shift | Typical objective |
| --- | --- | --- |
| Import over-invoicing | Value moves out of the importer's country to the exporter | Capital flight, justify outbound FX, move funds to a controlled offshore entity |
| Import under-invoicing | Value effectively enters the importer's country (the difference is paid informally) | Evade customs duties and VAT, bring illicit funds into the country |
| Export over-invoicing | Foreign currency enters the exporter's country | Legitimize inflows of illicit funds as export revenue, claim inflated tax rebates or incentives |
| Export under-invoicing | Value remains abroad with the buyer | Move profit offshore, evade export taxes and royalties |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img" aria-label="Import over-invoicing flow">
<rect x="0" y="0" width="900" height="340" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Import Over-Invoicing Flow (svg_diagram)</text>
<rect x="20" y="80" width="200" height="70" fill="#e8f0fe" stroke="#333333" />
<text x="120" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Importer (Country A)</text>
<text x="120" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Receives goods</text>
<rect x="350" y="80" width="200" height="70" fill="#fdecea" stroke="#333333" />
<text x="450" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Exporter or shell (Country B)</text>
<text x="450" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Issues inflated invoice</text>
<rect x="680" y="80" width="200" height="70" fill="#e6f4ea" stroke="#333333" />
<text x="780" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Offshore account of</text>
<text x="780" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">beneficial owner</text>
<rect x="350" y="230" width="200" height="60" fill="#fff8e1" stroke="#333333" />
<text x="450" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Actual goods supplier</text>
<text x="450" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value USD 500,000</text>
<line x1="220" y1="115" x2="348" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="284" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wire USD 800,000</text>
<line x1="550" y1="115" x2="678" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="614" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Return USD 300,000</text>
<line x1="450" y1="150" x2="450" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="462" y="195" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pays USD 500,000</text>
<line x1="348" y1="260" x2="130" y2="152" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="200" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Goods shipped</text>
<text x="450" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Excess = 800,000 - 500,000 = 300,000 moved out of Country A under cover of a trade payment</text>
</svg>

**Example: Import over-invoicing.** A company in a country with foreign exchange controls imports 20,000 units of electronic components. The fair market price is $25 per unit, so the real value is $500,000. The invoice states $40 per unit, a total of $800,000, and the importer obtains approval to wire $800,000 to a trading company in a financial hub. The trading company pays the real supplier $500,000 and forwards $300,000 to an account controlled by the importer's beneficial owner. Here $\rho = 40/25 = 1.6$ and $V_{\text{transfer}} = (40 - 25) \times 20{,}000 = \$300{,}000$.

**Example: Export under-invoicing.** An exporter ships 100 tonnes of copper concentrate. The market value is $8,000 per tonne ($800,000 total), but the invoice states $5,600 per tonne ($560,000). The related-party buyer abroad resells at market value. The $240,000 difference accrues offshore to the controlling party, evading export taxes and royalties in the origin country. Here $\rho = 0.70$.

#### Multiple Invoicing

The same shipment is invoiced, and paid for, more than once. Each payment is justified by a separate invoice (or by invoices from different entities, or by split partial shipments), so the excess payment looks like routine trade settlement.

**Example: Multiple invoicing.** One genuine shipment worth $200,000 is covered by three invoices issued by three affiliated entities, each for $200,000. The importer pays $600,000 in total, and the $400,000 excess is transferred to the beneficiary entities. Often the invoices are issued weeks apart and cite different invoice numbers, making them look like separate shipments.

#### Over- and Under-Shipment and Phantom Shipments

- **Over-shipment** means more goods are shipped than invoiced. The extra quantity is a hidden value transfer to the buyer.
- **Under-shipment** (short shipping) means fewer goods are shipped than invoiced. The surplus payment is a hidden transfer to the seller.
- **Phantom shipment** means no goods are shipped at all. The documents (invoice, bill of lading, packing list, certificate of origin) are fabricated or colluded, and payment is made against them.

**Example: Phantom shipment against a letter of credit.** A buyer opens an LC for 40 containers of apparel. The seller presents a bill of lading, invoice and packing list that comply on their face with the LC terms, and the issuing bank pays. No cargo moved. Indicators an investigator would later find include a vessel that was not at the stated load port on the stated date, container numbers that do not exist or are assigned to other cargoes, and no customs export record.

#### Falsely Described Goods and Services

The type, quality or classification of goods is misrepresented, for example low-grade goods described as premium, or goods declared under a different Harmonized System (HS) tariff code. The invoice price may then look reasonable for the declared description while being wrong for what was actually shipped. This also supports duty evasion and sanctions or export-control evasion.

**Trade in services and intangibles.** Consulting, management fees, royalties, software, advertising and other intangibles have no physical shipment to verify and no objective unit price. Launderers use invoices for such services (often between related parties) to justify cross-border payments. Because pricing is highly subjective and documentation is thin, they are among the hardest categories to detect.

#### Related Mechanisms

- **Third-party payments.** The payer or payee is not the contractual buyer or seller, with no credible commercial explanation.
- **Trade-based value transfer in informal value transfer systems.** Hawala and similar networks settle balances between operators through shipments of goods and invoice manipulation instead of cross-border wires.
- **Free trade zone abuse.** Transshipment, relabeling, bonded storage and re-invoicing obscure origin and ownership.
- **High-value, portable or hard-to-price commodities.** Gold and precious metals, gemstones, used vehicles, electronics, textiles, scrap metals and agricultural goods are all repeatedly cited in typologies.
- **Back-to-back and circular trading.** The same goods or the same funds cycle among related parties to create a trade trail.
- **Fictitious or duplicated trade finance.** Fake invoices are financed, or the same invoice or bill of lading is financed more than once. This overlaps with trade finance fraud.

### Black Market Peso Exchange

The Black Market Peso Exchange (BMPE) is one of the best-documented TBML typologies. It converts narcotics proceeds held as US dollars into local currency (historically Colombian pesos) through a broker, using legitimate trade purchases as the conversion channel.

1. A drug trafficking organization holds US dollars in the United States and wants pesos in Colombia.
2. A peso broker in Colombia pays the organization pesos, at a discount, in exchange for the right to the US dollars.
3. The broker's US agents collect the dollars (often cash, which is placed through structuring or deposited into funnel accounts).
4. Colombian importers need US dollars to buy US goods and are willing to buy them from the broker outside the formal banking system.
5. The broker uses the dollars to pay US exporters on the importers' behalf (frequently through third-party payments), and the goods are shipped to Colombia.
6. The importers pay the broker in pesos, which refills the broker's peso pool.

```mermaid
flowchart LR
    US["Narcotics proceeds in USD held in the US"] -->|"1. Dollars handed to broker agents"| PB["Peso broker"]
    PB -->|"2. Pays pesos at a discount"| CARTEL["Cartel receives pesos in Colombia"]
    PB -->|"3. Pays US exporters with the dollars"| EXP["US exporters of goods"]
    EXP -->|"4. Ship goods"| IMP["Colombian importers"]
    IMP -->|"5. Pay pesos for the dollars"| PB
```

**Key indicators of BMPE-style activity** include third-party payments from unrelated individuals or companies, structured cash deposits across many accounts followed by payments to exporters, wire payments from accounts in unrelated jurisdictions, and purchases of high-demand, easily resold goods such as electronics, appliances and apparel.

### Key Actors and Enabling Infrastructure

| Actor | Role in TBML |
| --- | --- |
| Professional money launderers (PMLs) and brokers | Offer laundering as a service, organize networks, match flows between clients |
| Front and shell companies | Appear to trade, issue and receive invoices, hold accounts |
| Trading companies and intermediaries | Re-invoice goods to break the link between origin and destination |
| Freight forwarders, customs brokers and logistics providers | Produce or manipulate transport documents, possibly complicit |
| Financial institutions (unwitting or complicit) | Process payments and issue trade finance instruments |
| Free trade zone operators and warehouses | Provide storage and relabeling, may have weak controls |
| Corrupt officials | Facilitate customs clearance, licenses, valuation overrides |
| Informal value transfer operators | Settle balances using trade flows |

### Red Flags and Risk Indicators

The following indicators are consistent with the structure of FATF and Egmont Group TBML risk indicator publications. Each is a prompt for further review, not proof of laundering.

| Category | Indicator | Why it matters |
| --- | --- | --- |
| Customer profile | Newly incorporated company with large trade volume | Capacity does not match history |
| Customer profile | Business activity inconsistent with the goods traded | Lacks commercial rationale |
| Customer profile | Complex ownership, nominee directors, shared addresses or phone numbers among counterparties | Layering and anonymity |
| Pricing | Unit price significantly above or below market benchmark for the HS code | Misinvoicing |
| Pricing | Pricing that varies widely for identical goods across similar transactions | Manipulation of value |
| Quantity and description | Description vague or generic ("miscellaneous goods", "spare parts") | Hides real goods |
| Quantity and description | Quantity or weight inconsistent with container size or shipping documents | Over-/under-shipment |
| Documents | Altered, inconsistent or duplicated documents; unusual amendments to LC terms | Document fraud |
| Documents | Different parties named on the invoice, bill of lading and payment | Third-party involvement |
| Shipping | Route is economically illogical (for example, transshipment through unrelated hubs) | Obscuring origin |
| Shipping | Vessel, container or tracking data does not match the documents | Phantom shipment |
| Payments | Payments from or to unrelated third parties or high-risk jurisdictions | Layering |
| Payments | Payment terms contrary to market norms (for example, large prepayments to unknown suppliers) | No genuine commercial logic |
| Payments | Round-sum payments, structured deposits preceding trade payments | Placement |
| Counterparties | Same goods repeatedly traded among a small circle of related parties | Circular trading |
| Counterparties | Trade with free trade zones or high-risk jurisdictions without clear purpose | Elevated geographic risk |

A simple weighted risk score can be formalized as:

$$R_t = \sum_{k=1}^{n} w_k \, I_k(t)$$

where $I_k(t)$ is an indicator (1 if red flag $k$ is present in transaction $t$, otherwise 0) and $w_k$ is the weight assigned to that flag by the institution's risk methodology. Transactions with $R_t$ above a calibrated threshold are escalated for review.

### Detection and Forensic Analytics

#### Price Benchmarking and Outlier Analysis

For each HS code, compare transaction unit prices with a benchmark distribution built from comparable trade data (customs databases, commodity exchange prices, UN Comtrade-style aggregate data, or commercial price databases). A robust approach is the interquartile range (IQR) fence:

$$\text{flag if } P < Q_1 - k \cdot \text{IQR} \quad \text{or} \quad P > Q_3 + k \cdot \text{IQR}, \quad \text{with } k = 1.5$$

A robust alternative to the standard z-score is the modified z-score based on the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$$

where $\tilde{x}$ is the median. Values with $|M_i| > 3.5$ are commonly treated as potential outliers.

**Conservative quantification.** Estimating the transferred value against the median is aggressive, because a launderer's defense will point to legitimate variation. A conservative estimate measures the excess only beyond the fence:

$$V_{\text{conservative}} = (P_i - \text{Fence}_{\text{upper}}) \times Q_i \quad \text{(for over-invoicing)}$$

**Example: Price outlier screening in Python** (synthetic data; library behavior may vary by version).

```python
import pandas as pd

df = pd.DataFrame({
    "invoice_id": [f"INV{i:03d}" for i in range(1, 9)],
    "hs_code": ["8517"] * 8,
    "quantity": [1000, 1000, 1200, 800, 1000, 900, 1000, 1000],
    "unit_price": [48, 50, 52, 49, 51, 50, 95, 22],
})

def flag_price_outliers(group, k=1.5):
    q1, q3 = group["unit_price"].quantile([0.25, 0.75])
    iqr = q3 - q1
    low, high = q1 - k * iqr, q3 + k * iqr
    median = group["unit_price"].median()
    out = group.copy()
    out["fence_low"] = low
    out["fence_high"] = high
    out["median_price"] = median
    out["flag"] = (out["unit_price"] < low) | (out["unit_price"] > high)
    out["implied_transfer"] = (out["unit_price"] - median) * out["quantity"]
    return out

result = pd.concat([flag_price_outliers(g) for _, g in df.groupby("hs_code")])
flagged = result.loc[result["flag"], ["invoice_id", "unit_price", "median_price", "implied_transfer"]]
print(flagged.to_string(index=False))
```

**Output** (illustrative; whitespace may vary by pandas version)



```
invoice_id  unit_price  median_price  implied_transfer
    INV007          95          50.0           45000.0
    INV008          22          50.0          -28000.0
```

For this group, $Q_1 = 48.75$, $Q_3 = 51.25$, $\text{IQR} = 2.5$, giving fences of 45.0 and 55.0. INV007 (over-priced) and INV008 (under-priced) fall outside the fences. The implied transfers are computed against the median price of 50.

#### Mirror Trade Analysis

Exports reported by country $A$ to country $B$ should approximately equal imports reported by $B$ from $A$, after adjusting for freight and insurance (exports are typically recorded free on board, FOB, and imports including cost, insurance and freight, CIF). A trade gap is:

$$G_{AB} = X_{AB} - \frac{M_{BA}}{1 + c}$$

where $X_{AB}$ is exports reported by $A$ to $B$, $M_{BA}$ is imports reported by $B$ from $A$, and $c$ is the assumed CIF/FOB adjustment factor (a flat 10% has historically been used as a convention, though the true value varies by commodity and route).

Large persistent gaps by commodity and partner may indicate misinvoicing, but legitimate causes include timing differences, transshipment and re-exports, differing classification, valuation methods, reporting thresholds and data quality. Mirror analysis is therefore a screening tool for prioritizing review, not proof of illicit activity.

**Example: Mirror gap screening in Python** (synthetic values, for example in USD millions).

```python
import pandas as pd

c = 0.10  # assumed CIF/FOB adjustment factor; varies by route and commodity
pairs = pd.DataFrame({
    "partner": ["B", "C", "D"],
    "exports_A_to_partner_fob": [100.0, 80.0, 50.0],
    "imports_partner_from_A_cif": [120.0, 150.0, 66.0],
})
pairs["adjusted_imports"] = pairs["imports_partner_from_A_cif"] / (1 + c)
pairs["gap"] = pairs["exports_A_to_partner_fob"] - pairs["adjusted_imports"]
pairs["gap_pct"] = pairs["gap"] / pairs["exports_A_to_partner_fob"] * 100
pairs["review"] = pairs["gap_pct"].abs() > 25

for row in pairs.itertuples():
    print(f"{row.partner}: gap={row.gap:.2f} ({row.gap_pct:.1f}%) review={row.review}")
```

**Output** (illustrative)



```
B: gap=-9.09 (-9.1%) review=False
C: gap=-56.36 (-70.5%) review=True
D: gap=-10.00 (-20.0%) review=False
```

A negative gap here means the partner reports more imports from $A$ than $A$ reports exporting. Partner C breaches the 25% screening threshold and is prioritized for commodity-level analysis. The 25% threshold is an arbitrary screening parameter for this example, not a regulatory standard.

#### Other Analytical Techniques

- **Benford's Law testing** of invoice amounts. The expected first-digit frequency is $P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$ for $d \in \{1,\dots,9\}$. Large deviations (tested using chi-square or mean absolute deviation) may reveal fabricated invoice populations, though round-number pricing and narrow price bands also distort the distribution legitimately.
- **Network and link analysis** of shared addresses, directors, phone numbers, bank accounts, IP addresses and logistics providers among counterparties.
- **Volume and capacity analysis.** Compare trading volume to the declared size, staffing, premises and financial statements of the entity.
- **Trade cycle analysis** to detect circular flows where goods or funds return to related parties.
- **Shipping and vessel data analysis** (AIS vessel tracking, port call records, container tracking) to confirm that cargo movements match documents.
- **Customs data exchange.** Trade Transparency Units (TTUs), such as those established by US Homeland Security Investigations, compare import and export records between partner countries to detect discrepancies.
- **Machine learning and NLP** to extract data from trade documents (OCR), classify goods descriptions and score transactions, subject to model validation and explainability requirements.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Alert or referral"] --> B["Scope: parties, period, HS codes, jurisdictions"]
    B --> C["Collect trade documents and payment records"]
    C --> D["Three-way match: invoice, transport document, customs declaration"]
    D --> E{"Discrepancies found?"}
    E -->|"Yes"| F["Verify shipment independently: carrier, AIS, port records"]
    E -->|"No"| G["Test pricing and counterparties"]
    F --> H["Benchmark price and quantify variance"]
    G --> H
    H --> I["Map ownership and fund flows"]
    I --> J{"Reasonable suspicion?"}
    J -->|"Yes"| K["Escalate: STR or SAR filing, legal referral, evidence preservation"]
    J -->|"No"| L["Document rationale and close or monitor"]
```

#### Documentary Evidence to Collect

| Document | What to test |
| --- | --- |
| Commercial invoice | Parties, price, quantity, description, terms of sale (Incoterms), currency, consistency across invoices |
| Packing list | Quantity, weight, packaging consistent with the invoice and the transport document |
| Bill of lading or air waybill | Carrier, vessel and voyage, ports, container numbers, dates, consignee, notify party |
| Customs export and import declarations | Declared value, HS code, origin, weight, matching to the invoice |
| Certificate of origin and inspection certificates | Issuer authenticity, consistency with goods and route |
| Letter of credit and amendments | Terms, applicant, beneficiary, unusual amendments, discrepancies waived |
| Insurance certificate | Insured value consistent with the invoice, insured party |
| Payment messages (for example, SWIFT MT103, MT202COV, or ISO 20022 equivalents) | Ordering and beneficiary parties, remittance information, intermediary banks, third-party involvement |

#### Verification Steps

1. **Three-way match** the invoice, transport document and customs declaration for value, quantity, parties, dates and descriptions.
2. **Verify the physical movement.** Confirm the vessel voyage and port calls, check container numbers (ISO 6346 identifiers consist of a three-letter owner code, an equipment category letter, six digits and a check digit), and obtain terminal gate records where possible.
3. **Verify counterparties.** Check company registries, beneficial ownership, physical premises, websites, staffing, tax filings, sanctions and adverse media.
4. **Benchmark the price** against independent sources and document the benchmark selection, since this is the most contestable step in any proceeding.
5. **Follow the money.** Reconstruct the payment chain and look for returned funds, funnel accounts and links between payers and beneficiaries.
6. **Quantify exposure.** Sum the variance over flagged transactions, $\sum_i |P_i - P_{\text{fair},i}|\,Q_i$, reporting both a conservative and a median-based estimate.
7. **Preserve evidence** with chain-of-custody records, forensic copies of data and documented methodology.
8. **Report** through the appropriate channel (a suspicious transaction or activity report, a customs referral, or a law enforcement referral) in line with local law.

### Regulatory and Standards Landscape

- **FATF Recommendations.** Several apply directly, including Recommendation 1 (risk-based approach), 10 (customer due diligence), 11 (record keeping), 13 (correspondent banking), 20 (suspicious transaction reporting), 24 and 25 (transparency of legal persons and arrangements), and 29 and 31 (financial intelligence units and investigative powers).
- **FATF and Egmont publications.** FATF's 2006 report on trade-based money laundering and its 2008 best practices paper established the core typology and guidance. The 2010 report on money laundering vulnerabilities of free trade zones, the December 2020 FATF–Egmont report *Trade-Based Money Laundering: Trends and Developments*, and the March 2021 *Trade-Based Money Laundering: Risk Indicators* cover emerging trends and indicators.
- **United States.** The Bank Secrecy Act framework and FinCEN guidance apply, including FinCEN's February 2010 advisory on filing suspicious activity reports on TBML (FIN-2010-A001), BMPE-related advisories, and the 2014 geographic targeting order concerning Miami-area electronics exporters. The FFIEC BSA/AML Examination Manual covers trade finance activities.
- **Industry standards.** The Wolfsberg Group, International Chamber of Commerce (ICC) and BAFT *Trade Finance Principles* (updated editions have been issued since 2011) provide guidance on trade finance AML controls.
- **Documentary credit rules.** Under ICC UCP 600, banks deal in documents and not in the goods, services or performance to which they relate (Article 5), and examine documents to determine whether they appear on their face to constitute a complying presentation (Article 14). This limits what a bank can be expected to detect from documents alone and explains why independent verification and risk-based controls are important.
- **Other jurisdictions.** Supervisors in major trade-finance hubs, such as Singapore and Hong Kong, have issued guidance on AML controls for trade finance. National requirements vary and should be confirmed locally.
- **Sanctions and export controls.** TBML frequently overlaps with sanctions evasion and proliferation financing, because the same document falsification and re-routing techniques apply.

### Controls and Practical Limitations

**Controls for financial institutions**

- Enterprise and product-level risk assessment covering trade finance, correspondent banking and open account flows.
- Enhanced due diligence on trade customers (business model, supply chain, expected volumes, beneficial owners).
- Transaction and document review proportionate to risk, including price checks, sanctions and vessel screening, and dual-use goods screening.
- Monitoring scenarios tuned to trade-specific red flags (third-party payments, prepayments, repeated amendments, circular flows).
- Specialized training for trade operations and investigators, and clear escalation procedures.
- Quality assurance and model validation for any automated screening or ML tools.

**Controls for corporates and auditors**

- Independent price and counterparty verification for related-party and high-risk transactions.
- Segregation of duties between procurement, invoice approval and payment.
- Documented transfer pricing support, with unusual pricing deviations investigated and explained.

**Limitations**

- Open account trade gives banks little documentary visibility.
- Fair price is difficult to determine for customized goods and for services, which weakens evidentiary conclusions from price analysis.
- Trade data quality, classification differences and reporting lags limit mirror and benchmarking analysis.
- Information sharing across banks, customs, tax authorities and jurisdictions remains constrained by privacy, legal and operational barriers.
- Emerging developments such as electronic trade documents (for example, the UNCITRAL Model Law on Electronic Transferable Records, and national legislation such as the UK Electronic Trade Documents Act 2023) may improve document integrity and traceability, though their effect on TBML risk depends on adoption and implementation [Inference].

### Documented Cases and Illustrative Typologies

**Lebanese Canadian Bank (2011).** FinCEN identified Lebanese Canadian Bank as a financial institution of primary money laundering concern under Section 311 of the USA PATRIOT Act. US authorities alleged that funds linked to narcotics trafficking and Hezbollah-associated networks were moved through exchange houses and combined with trade-based schemes, including the export of used vehicles from the United States to West Africa. This case illustrates how trade in high-value, easily resold goods can be used to settle value between jurisdictions and to integrate illicit proceeds.

**BMPE enforcement.** Law enforcement and regulators in the United States and Latin America have repeatedly documented BMPE schemes using third-party payments, structured cash deposits and purchases of goods such as electronics. These cases show how the laundering operation depends on a pool of legitimate importers who want US dollars, and why attention to third-party payments and funnel accounts is a staple of detection programs.

**Global estimates.** Organizations such as Global Financial Integrity have published trade misinvoicing estimates in the trillions of US dollars over multi-year periods. These figures are based largely on mirror trade gaps, which include legitimate discrepancies, and should be treated as indicative and methodologically contested rather than as measured laundering volumes [Unverified, figures vary by study and period].

**Conclusion**

Trade Based Money Laundering exploits the gap between the movement of goods, the documents that describe them and the payments that settle them. Its techniques range from simple price manipulation to elaborate networks using phantom shipments, third-party payments and informal value transfer. Effective response requires combining financial analysis with trade and customs expertise: price and mirror trade analytics for screening, document and shipment verification for confirmation, and ownership and fund-flow tracing to establish the link to criminal proceeds. Because many indicators have legitimate explanations, investigators must document benchmarks and assumptions carefully, and quantify exposure conservatively.

**Related Topics**

- Black Market Peso Exchange and funnel account typologies
- Trade finance fraud (fictitious invoices, double financing, forged bills of lading)
- Hawala and informal value transfer systems
- Free trade zone and port-related laundering risks
- Professional money laundering organizations and Chinese money laundering networks
- Transfer pricing manipulation and its overlap with TBML
- Gold, precious metals and gemstone laundering
- Sanctions evasion and proliferation financing through trade
- Customs valuation and HS code classification fraud
- Beneficial ownership transparency and shell company analysis
- Data analytics, machine learning and network analysis for trade-based laundering detection
- Electronic bills of lading and digital trade documents