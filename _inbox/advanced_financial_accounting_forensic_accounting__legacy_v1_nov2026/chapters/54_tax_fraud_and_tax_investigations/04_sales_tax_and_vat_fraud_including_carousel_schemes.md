## Sales Tax and VAT Fraud including Carousel Schemes


### Purpose and Scope

Sales taxes and value added taxes (VAT, also called goods and services tax or GST) are consumption taxes. Businesses collect them from customers and pass them to the government, so the business acts as a tax collector. Fraud arises in two ways:

- **Diverting tax already collected.** The seller charges tax and keeps it, or hides the sales on which tax was due.
- **Extracting tax that was never paid.** Under a VAT, a fraudster claims a credit or refund for input tax that no one paid. Carousel schemes are the largest example.

For a forensic accountant, these taxes differ from income tax in three ways:

- **The loss is often a direct cash outflow.** Refund and credit fraud takes money from the treasury. It is not just a failure to pay.
- **The evidence is transactional.** Invoices, returns, shipping records, and bank flows can be tied to specific supplies and counterparties.
- **Innocent businesses can be drawn in.** Many legal systems deny credits or refunds to a taxpayer who knew, or should have known, that a transaction was connected to fraud. Due diligence and state of knowledge are therefore central.

This topic covers the mechanics of the two tax types, the principal fraud families, carousel (missing trader intra-community, MTIC) fraud in depth, detection analytics, quantification, legal doctrine, and controls. The EU VAT system and the United States retail sales tax system are the primary references. The UK, Canada, Australia, and India are summarized for comparison.

Statutes, rates, thresholds, procedures, and case law differ by jurisdiction and change over time. Verify current law and consult counsel before applying any concept to a matter. This material is educational and is not legal advice.

**Key Points**

- Sales tax is usually a single-stage tax on the final sale. VAT is a multi-stage tax collected at every stage, with credit for input tax.
- VAT's credit-and-refund design and its zero-rating of exports and intra-EU supplies create the opening for refund and carousel fraud.
- Sales tax fraud is typically about collected-but-unremitted tax, unrecorded sales, abuse of exemption or resale certificates, and use tax evasion.
- Carousel fraud takes a government's refund money. The loss equals the VAT that a "missing trader" collects and never pays, repeated each time the goods circulate.
- Civil denial of credits can turn on whether the taxpayer knew or should have known about fraud. Criminal liability requires proof of intent.

### Mechanics of Sales Tax and VAT

#### Comparison of the two systems

| Feature | Retail sales tax (typical U.S. state or local) | Value added tax (credit-invoice method) |
| --- | --- | --- |
| Stages taxed | Final sale to the consumer only | Every stage of the supply chain |
| Intermediate sales | Not taxed if the buyer provides a valid resale or exemption certificate | Taxed. The buyer recovers the tax as input tax credit |
| Tax charged on | Retail price of taxable goods and some services | Price of every taxable supply |
| Who bears the economic burden | Final consumer | Final consumer (businesses are intended to be neutral) |
| Refunds | Rare. Usually limited to overpayments and certain exemptions | Routine when input tax exceeds output tax (for example, exporters) |
| Use tax or acquisition tax | Use tax on purchases where no sales tax was charged | Reverse charge or acquisition VAT, self-assessed by the buyer |
| Main control point | Seller registration and remittance, certificate validation | Invoice and return matching, registration vetting, refund verification |
| Characteristic fraud | Collected but not remitted, unrecorded sales, certificate abuse | Missing trader, fictitious input claims, bogus exports, refund fraud |

#### VAT net liability

For a taxable person in a period:

$$V=\sum O_t-\sum I_t$$

Here $V$ is net VAT payable (a negative value is a refund due), $O_t$ is output tax charged on sales or self-assessed on acquisitions, and $I_t$ is deductible input tax. With a single rate $\tau$:

$$V=\tau\,(S-P)$$

where $S$ is net taxable sales and $P$ is net taxable purchases. Tax is therefore due only on value added by the business.

**Example (fictional value chain, 20% rate)**

| Stage | Net sale price | Output VAT | Input VAT | Net VAT paid |
| --- | --- | --- | --- | --- |
| Manufacturer to wholesaler | €1,000 | €200 | €0 | €200 |
| Wholesaler to retailer | €1,500 | €300 | €200 | €100 |
| Retailer to consumer | €2,000 | €400 | €300 | €100 |
| **Total collected** |  |  |  | **€400** |

**Output**

- Total VAT collected equals $0.20\times2{,}000=400$, which is the tax on the final consumer price.
- Each business remits tax only on its own margin. A business that collects output tax and does not remit it, while a later business still claims it as input tax, leaves the government short.

#### Zero-rating, exemption, and reverse charge

| Concept | Effect | Fraud relevance |
| --- | --- | --- |
| **Zero-rating** | Supply is taxable at 0%, and the supplier can still recover input tax | Exports and intra-EU supplies can generate refunds, so false or circular claims extract cash |
| **Exemption** | Supply is outside the VAT charge, and the supplier cannot recover related input tax | Misclassification of taxable supplies as exempt, or the reverse |
| **Reverse charge** | The customer, not the supplier, accounts for the VAT, with an equal deduction where the customer is entitled | Used as an anti-fraud measure for specified goods and services because the supplier never holds the VAT |
| **Intra-Community supply and acquisition (EU)** | The supplier in one Member State zero-rates the dispatch, and the customer in another Member State self-assesses acquisition VAT | Acquisition VAT is output and input at once, so a customer who defaults leaves a hole in the system |
| **Place of supply** | Rules determine where the tax is due | Manipulating the place of supply to shift tax to a low-rate or non-enforcing jurisdiction |

### Why These Taxes Attract Fraud

| Vulnerability | Mechanism | Typical abuse |
| --- | --- | --- |
| Intermediate sellers hold tax | Seller collects tax and remits later | Collect and disappear, or collect and divert to working capital |
| Credit for input tax | Buyer deducts tax shown on a seller's invoice | Fictitious or "invoice mill" documents generate credits |
| Refunds and zero-rating | Exporters and intra-EU suppliers pay no output tax but recover input tax | Bogus exports, or circular trading that produces a refund |
| Cross-border exemption | Goods move VAT-free across borders, with tax due on acquisition | Buyer acquires goods VAT-free and disappears before paying |
| Return periodicity | Returns and payments are filed monthly or quarterly | A new trader can trade for a period and vanish before the first return is due |
| Fungible, high-value, easily traded goods | Mobile phones, processors, memory chips, emissions allowances, metals, and some services | Easy to circulate repeatedly [Unverified: product patterns shift over time] |
| Cash and unrecorded retail sales | Receipts can be hidden | Suppressed sales and under-reported tax |
| Complex rates and exemptions | Different treatment by product, buyer, and place | Misclassification and certificate abuse |

### Scale and Measurement

#### The VAT gap

The VAT gap measures the difference between expected and actual collections:

$$\text{VAT gap}=\text{VTTL}-\text{VAT revenue}$$



$$\text{Gap ratio}=\frac{\text{VTTL}-\text{VAT revenue}}{\text{VTTL}}$$

Here VTTL is the VAT total tax liability, meaning the VAT that would be due under the law if all taxpayers complied. The gap includes fraud, evasion, insolvency, error, and avoidance, so it is not a measure of fraud alone.

Public estimates are commonly cited, though they vary by year and method. The European Commission's annual VAT gap reports have put the EU-wide gap in the tens of billions of euros per year, with 2021 commonly cited near €61 billion or about 5% of VTTL and a 2022 figure near €89 billion [Unverified: confirm figures and methodology in the latest report]. Estimates of cross-border VAT fraud across the EU are often cited in the range of tens of billions of euros per year [Unverified: methodology varies, so treat as order-of-magnitude]. A well-known historical example is the carousel fraud in emissions allowances around 2008 and 2009, where losses were commonly estimated in the billions of euros [Unverified: confirm current estimates]. Estimates of the U.S. state sales tax gap are less standardized. Remote-seller and exemption-certificate leakage were prominent policy concerns that led to economic nexus and marketplace facilitator laws.

#### Mirror trade discrepancy

Many tax administrations compare what one Member State reports as dispatched with what the partner state reports as acquired:

$$D=X_{A\to B}-M_{B\leftarrow A}$$

Here $X_{A\to B}$ is the value of intra-Community supplies reported by State A to State B, and $M_{B\leftarrow A}$ is the value of acquisitions reported by State B from State A. A persistent, unexplained $D>0$ indicates potential acquisition fraud, though timing, classification, valuation, and reporting errors can create legitimate gaps.

### Legal and Regulatory Framework

| Instrument or authority | Relevance |
| --- | --- |
| EU VAT Directive 2006/112/EC | Core rules: exemption of intra-Community supplies (Art. 138), acquisition rules, input tax deduction (Art. 168), joint and several liability options (Art. 205), anti-evasion measures (Art. 273), and optional reverse charge provisions (Arts. 199, 199a, 199b) |
| Council Regulation (EU) 904/2010 | Administrative cooperation and exchange of VAT information between Member States, including the VIES system and the Eurofisc network |
| Directive (EU) 2018/1910 ("quick fixes") | Strengthened conditions for exemption of intra-Community supplies, including a valid customer VAT number and recapitulative statement [Unverified: confirm current conditions] |
| Quick Reaction Mechanism (Directive (EU) 2018/1695) and generalized reverse charge measures | Fast-track tools allowing Member States to apply the reverse charge to specified supplies. Temporary measures expire or are reviewed [Unverified: confirm current status] |
| Directive (EU) 2017/1371 (PIF Directive) | Criminalizes serious cross-border VAT fraud affecting the EU budget, generally involving two or more Member States and total damage of at least €10 million |
| Regulation (EU) 2017/1939 (EPPO Regulation) | The European Public Prosecutor's Office can prosecute VAT fraud within the PIF scope in participating Member States [Unverified: confirm current participating states] |
| ViDA package (VAT in the Digital Age, adopted in 2025) | Phased move toward digital reporting and e-invoicing for cross-border transactions [Unverified: confirm timelines] |
| UK VAT Act 1994 | Offences of fraudulent evasion (s. 72), joint and several liability for specified goods supply chains (s. 77A), and civil penalties under Finance Act 2007, Schedule 24 |
| UK Fraud Act 2006 and common-law cheating the public revenue | Criminal charging alternatives |
| UK Criminal Finances Act 2017 | Corporate offence of failure to prevent facilitation of tax evasion |
| U.S. state sales and use tax statutes | Registration, collection, trust-fund treatment, certificates, civil and criminal penalties, and responsible-person liability. Rules differ by state |
| *South Dakota v. Wayfair, Inc.*, 585 U.S. 162 (2018) | States may require remote sellers to collect tax based on economic nexus |
| Marketplace facilitator laws | Platforms collect and remit tax on third-party sales in most states [Unverified: confirm current state coverage] |
| 18 U.S.C. §§1341, 1343, 371, 1956, 1957 | Federal mail and wire fraud, conspiracy, and money laundering can reach state tax schemes. *Pasquantino v. United States*, 544 U.S. 349 (2005), upheld wire fraud charges for a scheme to defraud a foreign government of tax revenue |
| Canada, Excise Tax Act (GST/HST) | Input tax credit rules, false-statement penalties, and Quebec's sales recording module (SRM) requirements for restaurants |
| Australia, GST Act | Fraudulent GST refund claims and phoenix enforcement |
| India, CGST Act | Input tax credit conditions (s. 16), offences for fraudulent credit and invoice issuance without supply (s. 132), and invoice-matching systems [Unverified: confirm current thresholds and penalties] |

#### Doctrines on knowledge and denial of credit

The principal EU and UK authorities address when a taxpayer who is not the fraudster can lose a right to deduct or a refund.

| Authority | Principle |
| --- | --- |
| *Optigen Ltd* (C-354/03, C-355/03, C-484/03) (2006) | A transaction is still a supply, and the right to deduct is not lost simply because another party in the chain committed fraud, provided the taxpayer neither knew nor should have known |
| *Kittel and Recolta Recycling* (C-439/04, C-440/04) (2006) | A taxable person who knew or should have known that the transaction was connected with VAT fraud is treated as a participant and can be denied the right to deduct or the zero-rating |
| *Federation of Technological Industries* (C-384/04) (2006) | Member States may impose joint and several liability in specified circumstances, subject to proportionality |
| *Mahageben* (C-80/11, C-142/11) (2012) and *Bonik* (C-285/11) (2012) | Denial requires objective evidence of knowledge. Authorities cannot rely on formal defects alone, and a taxable person is not required to investigate beyond reasonable measures |
| *Mobilx Ltd v HMRC* [2010] EWCA Civ 517 | UK Court of Appeal applying *Kittel*: a taxpayer who has the means of knowledge that the transaction is connected with fraud, and chooses not to inquire, can be treated as knowing |
| *Halifax plc* (C-255/02) (2006) | Abuse of rights doctrine: transactions with the essential aim of obtaining a tax advantage contrary to the purpose of the VAT rules can be redefined |

**Important distinction.** *Kittel*-type denial is a civil measure that turns on knowledge or means of knowledge. A criminal conviction generally requires proof of dishonesty or intent. Standards of proof, burdens, and the meaning of "should have known" vary by jurisdiction and over time [Unverified: confirm the current formulation in the relevant jurisdiction].

### Scheme Taxonomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-labelledby="vat-tax-title vat-tax-desc">
<title id="vat-tax-title">Sales Tax and VAT Fraud Scheme Taxonomy (svg_diagram)</title>
<desc id="vat-tax-desc">A tree with the root Consumption Tax Fraud branching to Sales Tax Fraud and VAT Fraud, each with four representative scheme families.</desc>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Sales Tax and VAT Fraud Scheme Taxonomy (svg_diagram)</text>
<rect x="325" y="50" width="250" height="44" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="450" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Consumption Tax Fraud</text>
<line x1="450" y1="94" x2="450" y2="115" stroke="#334155" stroke-width="2" />
<line x1="225" y1="115" x2="675" y2="115" stroke="#334155" stroke-width="2" />
<line x1="225" y1="115" x2="225" y2="135" stroke="#334155" stroke-width="2" />
<line x1="675" y1="115" x2="675" y2="135" stroke="#334155" stroke-width="2" />
<rect x="100" y="135" width="250" height="44" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="225" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Sales Tax (single stage)</text>
<rect x="550" y="135" width="250" height="44" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="675" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">VAT (multi stage)</text>
<line x1="225" y1="179" x2="225" y2="195" stroke="#334155" stroke-width="2" />
<line x1="675" y1="179" x2="675" y2="195" stroke="#334155" stroke-width="2" />
<rect x="40" y="200" width="370" height="30" rx="6" fill="#fffbeb" stroke="#a16207" stroke-width="1" />
<text x="225" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Collected but not remitted</text>
<rect x="40" y="238" width="370" height="30" rx="6" fill="#fffbeb" stroke="#a16207" stroke-width="1" />
<text x="225" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Sales suppression and unrecorded sales</text>
<rect x="40" y="276" width="370" height="30" rx="6" fill="#fffbeb" stroke="#a16207" stroke-width="1" />
<text x="225" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Exemption and resale certificate abuse</text>
<rect x="40" y="314" width="370" height="30" rx="6" fill="#fffbeb" stroke="#a16207" stroke-width="1" />
<text x="225" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Use tax and remote-seller evasion</text>
<rect x="490" y="200" width="370" height="30" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1" />
<text x="675" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Missing trader and carousel (MTIC)</text>
<rect x="490" y="238" width="370" height="30" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1" />
<text x="675" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Fictitious invoices and input credit claims</text>
<rect x="490" y="276" width="370" height="30" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1" />
<text x="675" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Bogus exports and refund fraud</text>
<rect x="490" y="314" width="370" height="30" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1" />
<text x="675" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Import, customs, and e-commerce undervaluation</text>
</svg>

### Sales Tax Fraud Schemes

| Scheme | Mechanism | Typical footprint |
| --- | --- | --- |
| **Collected but not remitted** | The seller charges tax at the register or on invoices and keeps it, or files returns showing less tax than was collected | Tax charged on customer receipts, but returns show lower taxable sales, nil returns, or non-filing. Payments to owners or other creditors while sales tax is unpaid |
| **Sales suppression** | Point-of-sale (POS) records are deleted, edited, or hidden (for example, with "zapper" or "phantom-ware" software, or manual voiding of sales) | Missing transaction sequence numbers, high void and refund rates, inventory not reconciling to recorded sales, unexplained software or USB devices |
| **Unrecorded cash sales** | Cash is never rung up | Deposits and cash purchases inconsistent with reported sales, gross margin below norms |
| **Resale or exemption certificate abuse** | A buyer presents a certificate to avoid tax on purchases that are not actually for resale or exempt use | Certificates from shell entities, expired or incomplete certificates, buyers that never resell, personal-use purchases |
| **Misclassification of taxable sales as exempt** | Taxable goods or services are reported as exempt, or sales are labeled wholesale, out-of-state, or nonprofit | Exempt sales share above peers, missing certificates, "tax-exempt" customers with no exempt status |
| **Use tax evasion** | Purchases from out-of-state or online sellers (or self-built items) without tax and no use tax self-assessed | Large asset purchases with no use tax accrual, freight and delivery records from out-of-state vendors |
| **Remote-seller and marketplace evasion** | Seller ignores nexus after economic thresholds are crossed, or routes sales through unregistered entities | Sales to state residents above threshold, no registration, marketplace data matching |
| **Incorrect sourcing and rate arbitrage** | Tax is charged at a lower local rate or in a jurisdiction where the seller is not required to file | Ship-to addresses inconsistent with tax jurisdiction, inconsistent rates by product |
| **Bad debt and refund abuse** | Claiming credits for uncollectible accounts not actually written off, or false refund claims | Bad debt claims with no collection effort, related-party "debtors" |
| **Fictitious returns and nominee registrations** | Registered entities used to collect tax, then abandoned | Short-lived registrations, officers linked to prior defaulters, shared addresses and bank accounts |

#### Trust-fund treatment

In most U.S. states, sales tax collected from customers is held in trust for the state. Officers, owners, or employees with responsibility for collecting and paying it can be personally liable for the unremitted amount, and willful failure can be a criminal offense. Standards and penalties vary by state [Unverified: confirm the rules in the relevant state].

### VAT Fraud Schemes

| Scheme | Mechanism | Typical footprint |
| --- | --- | --- |
| **Missing trader (acquisition) fraud** | A trader acquires goods VAT-free from another Member State, sells them domestically with VAT, and disappears without paying the VAT | Newly registered trader, rapid turnover, no VAT payments or late returns, acquisitions from a small group of suppliers, no premises or staff |
| **Carousel (MTIC) fraud** | Same goods (or invoices) circulate through a chain that includes a missing trader and ends with a refund claim by a broker | Circular flows, repeated trades between connected parties, thin margins, large turnover, high refund claims |
| **Contra-trading** | The broker or a related party trades in a second "clean" chain so that VAT owed in the first chain is offset, avoiding refund claims | Matched trade volumes, parallel supply chains with common participants, no obvious refund claims despite large turnover |
| **Fictitious invoices or "invoice mills"** | Invoices issued for no supply to allow buyers to deduct input tax | Suppliers with no operations, round-sum or sequential invoices, no delivery evidence, payments returned to the buyer |
| **Bogus exports and false zero-rating** | Zero-rated sale claimed for goods that did not leave the country or that never existed | Missing transport and customs documents, goods sold locally in practice, mismatched export confirmations |
| **False refund and credit claims** | Repayment claims with fabricated purchases or inflated input tax | Refund claims out of line with turnover, repeated claims by new entities, vendor links among claimants |
| **Missing-trader-based "paper" carousels** | The chain has no real goods, only invoices and payments | No inventory, no logistics, no serial numbers, payment loops |
| **Import and customs fraud** | Undervaluation, false classification, or abuse of customs procedures that suspend import VAT | Declared values below market, importers that cease trading, goods diverted to the domestic market [Unverified: procedures differ by country] |
| **E-commerce and low-value consignment abuse** | Undervalued or split consignments, or unregistered overseas sellers | Many small shipments, declared values at or below relief thresholds, platform data mismatches |
| **Margin scheme and second-hand goods abuse** | Misuse of special schemes that tax only the margin | Claimed margin scheme on goods bought with VAT, missing purchase evidence |
| **Registration manipulation** | Splitting business to stay below registration thresholds, or using straw-man registrations | Related entities each just under threshold, shared premises and staff |
| **Domestic reverse charge abuse** | Misuse of reverse charge in sectors where it applies (for example, construction in some countries) | Customer claims reverse charge without eligibility, or supplier wrongly invoices with VAT |
| **VAT on services and rights** | Fraud with intangible supplies such as telecommunications minutes, electricity, gas, and emissions allowances | Rapid trading, no physical goods, links to the same participants across periods |

### Carousel Schemes in Depth

#### Roles in an MTIC chain

| Role | Function | Characteristics |
| --- | --- | --- |
| **Originator or exporter (State A)** | Sells goods VAT-free (zero-rated intra-Community supply) to the missing trader | Often a legitimate-looking or complicit supplier in another Member State |
| **Missing trader (State B)** | Acquires the goods, charges VAT on its domestic sale, and does not pay the VAT. Then it disappears | Newly registered, thin footprint, no assets, nominee directors |
| **Buffer(s)** | Intermediary companies that sit between the missing trader and the broker, adding distance and apparent legitimacy | May or may not be aware. They pay a small net VAT on their margin and hold the VAT chain together |
| **Broker** | Sells the goods onward as a zero-rated dispatch to State A and claims a refund of the input VAT | Large refund claims, thin margins |
| **Conduit or return customer (State A)** | Receives the goods and may sell them back to the originator or another participant to restart the loop | Often connected to the originator |
| **Financiers and facilitators** | Provide funding, bank accounts, and sometimes a "flash payment" mechanism | Offshore accounts, third-party payments |

#### Flow of goods, invoices, and tax

```mermaid
flowchart LR
    A["Supplier in Member State A: zero-rated intra-EU supply"] -->|"goods, net 1,000,000 EUR, no VAT"| B["Missing trader in State B: charges 20 percent VAT, does not remit"]
    B -->|"net 1,010,000 plus VAT 202,000"| C["Buffer company: pays small net VAT"]
    C -->|"net 1,020,000 plus VAT 204,000"| D["Broker: dispatches goods and claims refund"]
    D -->|"zero-rated dispatch, net 1,030,000"| E["Customer in State A: connected party"]
    E -->|"goods re-enter the loop"| A
    D -.->|"refund claim 204,000"| F["State B tax authority"]
    B -.->|"VAT collected, never paid 202,000"| F
```

#### Characteristic features

- **Value-neutral for goods, profitable for the fraudsters.** Goods may return to their starting point unchanged, while the VAT collected by the missing trader and refunded to the broker becomes the profit.
- **Loss is multiplied by circulation.** Each loop repeats the missing trader's unpaid VAT, so the total loss depends on the number of cycles, not on the value of goods.
- **Short chains with fast cycles.** Speed matters because trading continues until detection.
- **Thin, stable margins.** Participants earn small margins on very large turnover.
- **Commodity profile.** Goods are often high-value, low-weight, fungible, and easy to transport (for example, mobile phones, processors, and memory chips), and intangible supplies such as emissions allowances and electricity have also been used [Unverified: product patterns shift as controls change].
- **Pricing disconnected from the market.** Prices follow the scheme's needs, not supply and demand. Participants may pre-agree prices and margins.
- **Payment flows reveal the chain.** Funds circulate, sometimes through "flash payment" arrangements in which the same cash is used for several steps of the chain on the same day.

#### Variants

| Variant | Description |
| --- | --- |
| **Acquisition fraud (simple)** | Missing trader sells to domestic buyers who sell on within the country. No export, so no refund claim. The loss is the unpaid output VAT |
| **Carousel (circular)** | Goods or invoices return to the start so the chain can be repeated |
| **Contra-trading** | A second legitimate-looking chain is used to offset VAT, so no refund is claimed |
| **Paper carousel** | Invoices without goods, or goods that never moved |
| **Service-based carousels** | Intangible supplies where physical tracing is impossible |
| **Importation variant** | Import VAT suspended or evaded, with goods then sold domestically through a missing trader |
| **Brexit-era note** | Supplies between Great Britain and the EU are now imports and exports rather than intra-Community supplies, which changes the available patterns, though intra-EU MTIC continues [Unverified: confirm current patterns] |

#### Measuring the loss

For a chain in which the missing trader defaults on the VAT on its domestic sale:

$$L=\sum_{k=1}^{n}\tau\,N_k$$

Here $L$ is the total VAT loss to the treasury, $\tau$ is the VAT rate, $N_k$ is the net price of the missing trader's domestic sale in cycle $k$, and $n$ is the number of cycles. The measure assumes the missing trader's VAT is wholly unpaid and the broker's refund is wholly paid.

### Worked Example 1: One Carousel Loop

**Example**

Facts (fictional, 20% VAT rate in State B):

- *Aldermere GmbH* (State A) sells goods to *Corvane Trading Ltd* (State B, the missing trader) at net €1,000,000, zero-rated as an intra-Community supply.
- Corvane acquires the goods and self-assesses acquisition VAT of €200,000, which is both output tax and deductible input tax.
- Corvane sells to *Brightholm Supplies Ltd* (buffer) at net €1,010,000 plus VAT €202,000.
- Brightholm sells to *Nordek Exports Ltd* (broker) at net €1,020,000 plus VAT €204,000.
- Nordek dispatches the goods to *Veltra BV* (State A) at net €1,030,000, zero-rated, and claims a refund of its input VAT.
- Corvane does not file or pay VAT and disappears.

**Step 1: VAT positions per party**

| Party | Output VAT | Input VAT | Net payable (refund), if compliant | Actual |
| --- | --- | --- | --- | --- |
| Corvane (missing trader) | €402,000 (€200,000 acquisition + €202,000 sale) | €200,000 | €202,000 | €0 (defaults) |
| Brightholm (buffer) | €204,000 | €202,000 | €2,000 | €2,000 |
| Nordek (broker) | €0 (zero-rated dispatch) | €204,000 | (€204,000) | (€204,000) refund claimed |
| **Total** |  |  | **€0** | **(€202,000)** |

If every party complied, $202{,}000+2{,}000-204{,}000=0$, so the state collects nothing net on a chain that ends in an export. The actual result is a net outflow of €202,000.

**Step 2: Loss over repeated cycles**

If the same pattern repeats for 12 cycles at the same prices:

$$L=12\times0.20\times1{,}010{,}000=2{,}424{,}000$$

**Step 3: Authority response options (illustrative)**

The authority has evidence that Nordek and Brightholm had the means of knowledge of the fraud (objective indicators, such as pre-agreed prices, no contract, and dealing with a one-month-old company). It considers denying credits under the *Kittel* principle. Assume a hypothetical civil penalty of 50% of the tax and simple interest of 5% per year over 1.5 years.

| Party | Action | Tax | Penalty (50%) | Interest | Total |
| --- | --- | --- | --- | --- | --- |
| Nordek | Refund of €204,000 denied (or recovered if paid) | €204,000 | €102,000 | €15,300 | €321,300 |
| Brightholm | Input deduction of €202,000 denied | €202,000 | €101,000 | €15,150 | €318,150 |

Interest check: $204{,}000\times0.05\times1.5=15{,}300$ and $202{,}000\times0.05\times1.5=15{,}150$.

**Output**

- Treasury loss in one loop: €202,000. Over 12 loops: €2,424,000.
- Denying both Nordek's refund and Brightholm's deduction would recover €406,000 of tax against a €202,000 loss. Such outcomes can raise proportionality and double-recovery questions, so authorities and courts decide which party's credit to deny based on knowledge evidence [Inference: treatment varies by jurisdiction].
- The forensic evidence that matters is whether each party knew or had the means of knowledge: pricing, contracts, due diligence files, payment flows, the logistics of goods, communications, and links among participants.

All figures are fictional.

### Red Flags and Indicators

| Category | Indicators |
| --- | --- |
| **Trader profile** | New registration, no premises or employees, nominee directors, registered at a virtual office, no history in the trade, rapid scaling of turnover, business description inconsistent with activity |
| **Transaction pattern** | Pre-agreed prices, back-to-back deals with margins fixed in advance, goods that circle back, short holding periods, sales at or below acquisition cost, no volume discounts |
| **Counterparties** | Same group of firms recurring, connected parties across chain, counterparties newly formed or recently deregistered |
| **Documentation** | Missing contracts, generic invoices, absent delivery or transport proof (CMR, tracking), serial numbers not recorded, VAT number verified only at onboarding |
| **Payment flows** | Payments to third parties or foreign accounts not matching the invoice, payments made before delivery, same-day circular transfers ("flash payments"), payment before invoice |
| **Return patterns** | Large refund claims from a thin-margin trader, high ratio of zero-rated sales to total sales, claims repeated every period |
| **Product** | High-value, low-weight, fungible goods, products not stocked physically, intangible supplies |
| **Business behavior** | No credit checks, no insurance, no negotiation on price, unusual haste, reluctance to meet or visit premises |

### Detection and Analytics

#### Detection workflow

```mermaid
flowchart TD
    A["Risk indicator: registration, return anomaly, mirror gap, tip, data match"] --> B["Profile taxpayer: registration, premises, ownership, filing history"]
    B --> C{"Refund claim or unpaid output VAT?"}
    C -- "Refund claim" --> D["Pre-refund verification: invoices, goods movement, payments, counterparties"]
    C -- "Unpaid output VAT" --> E["Missing trader screen: trace buyers, assess collection options"]
    D --> F["Map the supply chain and test for cycles"]
    E --> F
    F --> G{"Goods or services actually supplied?"}
    G -- No --> H["Fictitious invoices: deny credits, refer for criminal investigation"]
    G -- Yes --> I{"Evidence of knowledge or means of knowledge?"}
    I -- Yes --> J["Deny credit or refund under knowledge doctrine; consider penalties and referral"]
    I -- No --> K["Allow, with risk monitoring and counterparty alerts"]
```

#### Analytics and tests

| Analytic | Target | Limitation |
| --- | --- | --- |
| Registration profiling (age, address, officers, bank account links) | Missing traders, straw registrations | Legitimate start-ups look similar |
| Refund-to-turnover and refund-to-capital ratios | Refund fraud | Exporters legitimately claim large refunds |
| Gross margin and value-added screens | Brokers and buffers with abnormal thin margins | Commodity traders also have thin margins |
| Mirror trade gap (dispatches versus acquisitions) | Acquisition fraud | Timing, classification, and reporting errors |
| Recapitulative statement (EC Sales List) versus VAT return matching | Mismatched zero-rated sales | Late filing, corrections |
| Invoice matching (seller versus buyer declarations) | Fictitious or unreported invoices | Timing differences and invoice errors |
| Transaction network analysis (graph analysis) | Cycles, hubs, dense clusters | Requires clean identifiers and computational scale |
| Serial number or IMEI tracing | Same goods circulating | Only for serialized goods |
| Payment flow analysis | Circular and third-party payments | Requires bank data access |
| Price analysis against market benchmarks | Pre-agreed or non-market pricing | Requires market data |
| Anomaly scoring and machine learning | Risk prioritization | Model risk, false positives, and governance requirements |
| POS and cash register audit trails | Sales suppression | Requires access to device logs |

Margin screen:

$$m=\frac{S-P}{S}$$

where $S$ is net sales and $P$ is net purchases. Carousel brokers and buffers often show unusually low $m$ on very large $S$ [Inference: ranges vary by commodity and period]. Refund intensity:

$$RR=\frac{\text{Refund claimed}}{\text{Total input VAT}}$$

A value near 1 is normal for a pure exporter, so $RR$ is informative only when combined with age, margin, counterparty, and capital indicators.

#### Example SQL: refund claimants and missing-trader screen

This is a simplified, illustrative screen. Table names, columns, and syntax vary by platform.

```sql
-- 1. New or thin-margin taxpayers claiming large refunds
SELECT r.taxpayer_id,
       r.period,
       r.refund_claimed,
       r.sales_zero_rated,
       r.sales_standard,
       r.purchases_net,
       (r.sales_zero_rated + r.sales_standard - r.purchases_net)
         / NULLIF(r.sales_zero_rated + r.sales_standard, 0) AS margin,
       t.registration_date
FROM vat_returns r
JOIN taxpayers t ON t.taxpayer_id = r.taxpayer_id
WHERE r.refund_claimed > 100000
  AND (r.sales_zero_rated + r.sales_standard) > 0
  AND (r.sales_zero_rated + r.sales_standard - r.purchases_net)
        / NULLIF(r.sales_zero_rated + r.sales_standard, 0) < 0.03
  AND t.registration_date > CURRENT_DATE - INTERVAL '24 months'
ORDER BY r.refund_claimed DESC;

-- 2. Sellers who charged VAT but filed no return or paid very little
WITH charged AS (
  SELECT seller_id, period, SUM(vat_amount) AS vat_charged
  FROM invoices
  GROUP BY seller_id, period
)
SELECT c.seller_id,
       c.period,
       c.vat_charged,
       COALESCE(v.net_vat_paid, 0) AS vat_paid,
       COALESCE(v.filed_flag, 0)   AS filed
FROM charged c
LEFT JOIN vat_returns v
       ON v.taxpayer_id = c.seller_id AND v.period = c.period
WHERE c.vat_charged > 50000
  AND (v.filed_flag IS NULL OR v.filed_flag = 0
       OR v.net_vat_paid < 0.05 * c.vat_charged);
```

Hits are leads, not proof. A legitimate business with large input credits can show low net VAT paid, and a late filer is not necessarily a missing trader.

#### Example SQL: cycle detection in an invoice graph

The following PostgreSQL-style recursive query finds closed invoice paths of length 3 to 6. Syntax varies by platform, and recursive queries on large networks should be run on graph-processing tools instead.

```sql
WITH RECURSIVE walk AS (
  SELECT seller_id AS start_id,
         buyer_id  AS current_id,
         ARRAY[seller_id, buyer_id] AS path,
         1 AS depth
  FROM invoice_edges
  WHERE seller_id <> buyer_id
  UNION ALL
  SELECT w.start_id, e.buyer_id, w.path || e.buyer_id, w.depth + 1
  FROM walk w
  JOIN invoice_edges e ON e.seller_id = w.current_id
  WHERE w.depth < 6
    AND w.current_id <> w.start_id
    AND (e.buyer_id = w.start_id OR NOT (e.buyer_id = ANY (w.path)))
)
SELECT start_id, path, depth AS edges
FROM walk
WHERE current_id = start_id
  AND depth >= 3;
```

Carousels often return goods to a connected group, not to the identical legal entity. Map related entities (same owner, address, bank account, or officer) to a single node before running the test. In Python, the NetworkX library offers `simple_cycles` with an optional length bound in recent versions [Unverified: confirm the parameter is available in the installed version].

### Worked Example 2: Mirror Trade Gap

**Example**

State B's tax administration compares reported flows with State A for a product group (fictional). Rate: 20%.

| Item | Amount |
| --- | --- |
| Dispatches to B reported by State A ($X_{A\to B}$) | €48,000,000 |
| Acquisitions from A reported by State B ($M_{B\leftarrow A}$) | €30,000,000 |
| Gap ($D$) | €18,000,000 |

Reconciliation after review:

| Explained item | Amount |
| --- | --- |
| Timing differences (goods dispatched at period-end, acquired next period) | €2,500,000 |
| Classification and valuation differences | €1,500,000 |
| **Residual unexplained gap** | **€14,000,000** |

$$D=48{,}000{,}000-30{,}000{,}000=18{,}000{,}000$$



$$\text{Residual}=18{,}000{,}000-2{,}500{,}000-1{,}500{,}000=14{,}000{,}000$$

Upper-bound exposure before reconciliation: $0.20\times18{,}000{,}000=3{,}600{,}000$. After reconciliation:

$$0.20\times14{,}000{,}000=2{,}800{,}000$$

**Output**

- Indicative VAT exposure: about €2.8 million on the residual gap.
- The gap does not identify any taxpayer. The next step is to use transaction-level recapitulative statements to find which B-registered customers are declared by A's suppliers but absent from B's acquisition declarations.
- Part of the residual may still be innocent (late filing, errors, goods in transit across periods), so exposure is a screening estimate, not an assessment.

All figures are fictional.

### Worked Example 3: Sales Tax Reconstruction by Bank Deposits

**Example**

*Marlowe Home Goods* (fictional) is a U.S. retailer in a state with an 8% sales tax rate. Its returns report gross sales of $1,700,000, of which $120,000 is exempt sales supported by valid resale certificates. Reported taxable sales are $1,580,000.

Bank data for the year:

| Item | Amount |
| --- | --- |
| Total deposits | $2,350,000 |
| Non-sales deposits (owner loan $150,000; inter-account transfers $70,000; vendor refunds $30,000) | $250,000 |
| Cash expenditures paid from undeposited receipts | $40,000 |

**Step 1: Adjusted receipts**

$$R_{adj}=D-N+C_e=2{,}350{,}000-250{,}000+40{,}000=2{,}140{,}000$$

**Step 2: Taxable sales, assuming customers paid tax on taxable sales at the register**

Receipts from taxable sales, including collected tax, equal $2,140,000 less $120,000 of exempt sales, or $2,020,000. Then:

$$S_{tax}=\frac{R_{adj}-E}{1+\tau}=\frac{2{,}140{,}000-120{,}000}{1.08}\approx1{,}870{,}370$$

**Step 3: Unreported taxable sales and tax**

$$U=1{,}870{,}370-1{,}580{,}000=290{,}370$$



$$\Delta T=0.08\times290{,}370\approx23{,}230$$

**Step 4: Penalty and interest (hypothetical 50% fraud penalty, 6% simple interest for 2 years)**

- Penalty: $0.50\times23{,}230=11{,}615$.
- Interest: $23{,}230\times0.06\times2\approx2{,}788$.
- Total: $23{,}230+11{,}615+2{,}788=37{,}633$.

**Output**

- Indicated unreported taxable sales: about $290,370. Indicated tax: about $23,230.
- Under the stated assumption, customers paid tax of about $149,630 ($0.08\times1{,}870{,}370$), but only $126,400 ($0.08\times1{,}580{,}000$) was reported. The shortfall of about $23,230 is collected-but-unremitted trust-fund tax, which can create personal liability for responsible persons.
- If tax was not charged to customers, the receipts include tax-inclusive amounts differently, so the calculation changes and the liability may fall on the seller as a gross-receipts computation.
- The taxpayer can rebut by documenting additional non-sales deposits, additional exempt sales, or errors in the cash expenditure analysis. Each lead should be tested.

All figures are fictional. The rules for estimating, penalties, and interest are set by each state.

### Sales Suppression and Fiscal Controls

Sales suppression covers both automated tools and manual techniques:

| Technique | Description | Detection |
| --- | --- | --- |
| Automated sales suppression software ("zapper") | Deletes or alters transaction records after sales occur | Missing sequence numbers, software forensic review, unusual executables or USB devices |
| Phantom-ware | Hidden program built into the POS | Hidden menu or login, second set of records |
| Manual voids and refunds | Employee or owner voids sales after payment | Void and refund rates, time-of-day patterns, override logs |
| Training mode abuse | Transactions rung up in training mode and discarded | Training-mode logs |
| Off-system sales | Sales not rung up at all | Inventory and capacity analysis, cash flow |

Jurisdictions have responded with technical and legal controls:

- **Certified or fiscalized cash registers** with a tamper-resistant unit or secure module. Examples include Quebec's SRM, Germany's technical security requirements for electronic recording systems, France's certification regime, and online-connected registers in some Central European states [Unverified: confirm current requirements].
- **Real-time or near-real-time transaction reporting and e-invoicing** (for example, Italy's e-invoicing, Spain's immediate supply of information, and Poland's national e-invoicing system, which is being phased in) [Unverified: confirm current timelines].
- **Criminal and civil sanctions** for creating, selling, or using suppression tools. Many U.S. states have enacted such measures, though they vary [Unverified: confirm current state laws].

#### Expected-sales estimation from purchases

When POS data is unreliable, expected sales can be estimated using markup:

$$R_{exp}=P_{adj}\,(1+m)$$

where $P_{adj}$ is adjusted cost of goods purchased and $m$ is the markup ratio. Then $U=R_{exp}-R_{rep}$. The estimate depends on mix, shrinkage, and promotions, so assumptions must be documented and tested.

### Due Diligence and the Knowledge Standard

A taxpayer exposed to a supply chain with potential fraud should be able to show that it took reasonable measures. Typical elements are listed below. What counts as reasonable depends on the jurisdiction, the facts, and the transaction's risk profile.

| Measure | Purpose |
| --- | --- |
| VAT number validation (for example, VIES) before and during the relationship | Confirms registration, though not honesty |
| Company and ownership checks | Identifies beneficial owners, directors, and connected parties |
| Site visits or premises confirmation | Tests whether a real business exists |
| Financial standing and trading history review | Tests whether the counterparty can perform |
| Contracts and credit terms | Evidence of commercial reasoning |
| Pricing and margin review against market | Flags non-market pricing |
| Delivery and logistics evidence (CMR, tracking, inspection) | Shows the goods moved |
| Payment verification (payee matches supplier, no third-party payments) | Detects diversion and circular flows |
| Ongoing monitoring and escalation procedures | Shows a process, not a one-time check |
| Documentation of decisions | Evidence for later challenge |

The following distinction matters. A transaction can be genuine and commercial yet still be denied credit if the taxpayer had the means of knowledge and ignored warning signs. Conversely, a taxpayer who made reasonable inquiries may keep credits even when a supplier upstream defaulted. Outcomes vary by jurisdiction and facts [Unverified: confirm the current formulation in the relevant jurisdiction].

### Defenses and Rebuttal Considerations

| Defense or challenge | Basis | Forensic response |
| --- | --- | --- |
| No connection with fraud | Taxpayer's transactions were genuine and independent of the fraudulent chain | Map the chain, test the facts, and review the authority's evidence of connection |
| Did not know and could not have known | *Optigen* and related doctrine | Review due diligence files, contemporaneous communications, price and margin evidence, and sophistication of the taxpayer |
| Reasonable measures taken | *Mahageben* and *Bonik* require objective evidence of knowledge | Test what checks were performed and whether warning signs were present |
| Supply did occur | Goods or services were supplied and paid for | Verify logistics, inventory, serial numbers, and payments |
| Disproportionate measure | Denial or liability exceeds the loss or the taxpayer's culpability | Quantify the actual treasury loss and recoveries from others |
| Documentary evidence meets formal conditions | Invoices and exemption conditions satisfied | Compare documents with statutory conditions and evidence of actual movement |
| Procedural defenses | Time limits, notice defects, and evidence admissibility | Counsel review |
| Criminal intent not proved | Dishonesty or knowledge is a required element | Evaluate the evidence of intent and each defendant's role |
| Sales tax: reliance on a certificate in good faith | Seller accepted a facially valid, timely certificate | Test whether the seller met the state's acceptance rules |
| Sales tax: tax was not collected, so no trust-fund liability | Computation differs when no tax was charged | Verify point-of-sale and invoice data |

### Investigation and Engagement Practice

#### Scoping

- Identify the client (counsel, an audit committee, a tax authority, an insurer, or a court) and the purpose (investigation, defense, damages, or remediation).
- Consider engagement through counsel to preserve privilege where appropriate (for example, under the *Kovel* approach in the United States, *United States v. Kovel*, 296 F.2d 918 (2d Cir. 1961)). Privilege rules differ widely across countries.
- Apply the AICPA Statement on Standards for Forensic Services or the applicable professional standards, plus local rules on expert evidence.

#### Evidence

- Preserve invoices, returns, ledgers, contracts, logistics records, communications, and bank records with a documented chain of custody.
- For POS cases, forensically image devices and preserve database and log files.
- Obtain customs, transport, and warehouse records. In cross-border matters, evidence may depend on mutual assistance requests and treaty channels.
- Interview witnesses with counsel guidance. Subjects may have constitutional or statutory protections.
- Separate facts, inferences, and opinions in work product.

#### Quantification

- Compute VAT loss by period, taxpayer, and chain, and show each party's net position.
- Distinguish treasury loss from amounts denied or assessed, and track recoveries to avoid double counting.
- Separate tax, penalties, and interest.
- Present assumptions and sensitivity ranges, and keep schedules reproducible.

### Controls and Prevention

#### Tax administration measures

| Measure | Purpose |
| --- | --- |
| Registration vetting and risk-based pre-registration checks | Keep straw entities out of the system |
| Security deposits or guarantees for high-risk registrants | Cover potential defaults |
| Pre-refund verification and refund holds in risk cases | Prevent payouts to fraud chains |
| Domestic reverse charge or quick reaction measures for specified goods | Remove the opportunity to collect VAT and disappear |
| Split-payment mechanisms (VAT paid into a separate blocked account) | Prevent diversion of tax |
| Joint and several liability for specified supply chains | Encourage due diligence |
| E-invoicing and real-time reporting | Allow near real-time matching |
| Eurofisc and information exchange | Cross-border data sharing |
| Fiscalized cash registers | Combat sales suppression |
| Compliance campaigns and customer education | Improve voluntary compliance |

#### Business controls

| Control area | Practices |
| --- | --- |
| Governance | Written tax and fraud-risk policy, board-level ownership of indirect tax risk |
| Counterparty onboarding | Documented due diligence, periodic refresh, and exit criteria |
| Transaction monitoring | Alerts for pricing outliers, new counterparties, and unusual volumes |
| Goods and logistics controls | Serial number tracking, delivery evidence, and inspection |
| Payment controls | Payee verification and no payments to third parties without approval |
| Tax compliance | Reconciliation of VAT or sales tax collected, reported, and paid, with independent review |
| POS integrity | Locked-down systems, audit trails, restricted administrator access, and periodic forensic review |
| Certificate management | Validation of resale and exemption certificates at onboarding and renewal |
| Whistleblowing | Protected reporting channels |
| Training | Periodic training of sales, procurement, and finance teams on red flags |

### Remediation and Voluntary Disclosure

- Taxpayers who discover errors or suspicious transactions can consider voluntary disclosure to the tax authority. Programs, penalty reductions, and protection from prosecution differ by jurisdiction, and protection is generally limited once an examination or investigation has begun [Unverified: confirm current programs].
- Where a business learns it has traded in a tainted chain, early legal advice on reporting obligations, preservation of records, and exit from the relationship is important.
- Sales tax discoveries may involve voluntary disclosure programs offered by individual states, often with limited lookback and reduced penalties [Unverified: confirm current state programs].

### Challenges and Limitations

- **Intent and knowledge are hard to prove.** Authorities rely on circumstantial evidence, and the line between negligent participation and knowing participation is contested.
- **Speed and mobility.** Missing traders can disappear within a single filing period, and funds can leave quickly.
- **Cross-border data and evidence.** Evidence sits in several jurisdictions, with varying legal standards and cooperation speed.
- **Detection false positives.** Legitimate start-ups, exporters, and commodity traders can look like fraud participants on simple screens.
- **Fairness and proportionality.** Denial of credits to innocent traders and joint liability regimes can burden legitimate businesses.
- **Evolving schemes.** Fraudsters shift goods, services, and structures as controls change, including to intangible supplies and e-commerce.
- **Data quality.** Analytics depend on clean identifiers, consistent reporting, and group mapping.
- **Changing law.** Rates, thresholds, special regimes, reporting rules, and enforcement priorities change [Unverified: confirm current requirements].
- **Professional boundaries.** Forensic accountants provide accounting and factual analysis. Legal conclusions on knowledge, dishonesty, and liability belong to counsel and the court.

**Key Points**

- VAT's credit and refund design is the root vulnerability. Fraud schemes exploit the gap between tax charged and tax paid, and between zero-rating and genuine export.
- Carousel fraud multiplies loss through repeated circulation. The treasury loss equals the missing trader's unpaid VAT in each cycle, not the value of the goods.
- Sales tax fraud centers on collected-but-unremitted tax, suppressed sales, and abuse of exemption and resale certificates, with personal trust-fund exposure for responsible persons.
- Detection combines registration profiling, return and margin analytics, mirror trade gaps, invoice and serial-number matching, payment flow analysis, and network cycle detection.
- Knowledge doctrines (*Kittel*, *Optigen*, *Mobilx*) allow civil denial of credits where the taxpayer knew or should have known, while criminal liability requires intent.
- Due diligence evidence, pricing, logistics proof, and payment verification decide most knowledge disputes.
- Effective controls combine tax authority measures (reverse charge, split payment, e-invoicing, fiscalized registers, refund verification) with business-level counterparty diligence and POS integrity.
- Quantification should show each party's net position, separate loss from recoveries, and keep assumptions explicit.

**Conclusion**

Sales tax and VAT fraud turns the collection role of businesses against the revenue system. Under a single-stage sales tax, the abuse is mostly diversion and concealment of tax collected from customers. Under a multi-stage VAT, the credit, refund, and cross-border zero-rating rules create openings for organized carousel and missing trader schemes that extract money from the treasury. Investigators start with registration, return, and trade-flow indicators, then move to transaction-level tracing, goods and payment evidence, and network analysis to establish what was supplied, who benefited, and what each participant knew. Forensic accountants add value by quantifying losses by party and period, preserving evidence, testing defenses fairly, and keeping conclusions within accounting expertise. Because rates, rules, reporting regimes, and enforcement practices change, current authority and counsel input should guide each engagement.

**Related Topics**

- Missing trader intra-community (MTIC) fraud case studies and loss estimation
- Kittel doctrine, means of knowledge, and joint and several liability
- Contra-trading and paper carousel investigations
- Customs fraud, import VAT, and undervaluation
- E-commerce VAT, import one-stop shop, and marketplace liability
- Fictitious invoice networks and input tax credit fraud (including India's GST)
- Sales suppression technology and fiscalized cash registers
- Sales tax nexus, marketplace facilitator laws, and use tax compliance
- Exemption and resale certificate management
- Trust fund recovery and responsible-person liability for sales tax
- Network and graph analytics for tax fraud detection
- Mirror trade statistics and recapitulative statement analysis
- E-invoicing, real-time reporting, and the VAT in the Digital Age package
- EPPO and cross-border prosecution of VAT fraud