## Trade Finance Instruments: Letters of Credit and Guarantees

### Overview

Trade finance instruments are contractual mechanisms that reduce payment and performance risk between counterparties who lack established trust, typically in cross-border or multi-tier supply chain transactions. The two dominant instrument families are documentary letters of credit (LCs), which guarantee payment upon presentation of conforming documents, and guarantees/bonds, which provide compensation if a party fails to perform a contractual obligation. Both instruments are issued by banks or financial institutions and shift risk from the transacting parties to the issuing institution, which then bears counterparty risk it must independently underwrite.

### Core Concepts

**Documentary principle**: Banks handling letters of credit deal in documents, not in the underlying goods, services, or performance. A bank's obligation to pay is triggered by the presentation of documents that comply with the LC's terms — not by verification that goods were actually shipped in the condition described. This is codified in the Uniform Customs and Practice for Documentary Credits (UCP 600), the ICC ruleset most LCs incorporate by reference.

**Independence principle**: The issuing bank's payment obligation under an LC or guarantee is independent of the underlying commercial contract. Even if the buyer disputes the quality of goods delivered, the bank must pay against conforming documents (for LCs) or a compliant demand (for guarantees), except in narrow cases of established fraud.

**Strict compliance**: Under UCP 600, document examiners apply a strict (though not hyper-technical) compliance standard — discrepancies as small as a misspelled company name or a date outside the shipment window can justify refusal of payment.

### Letters of Credit: Mechanics

A standard commercial LC transaction involves four parties:

- **Applicant** — the buyer/importer who requests the LC from their bank
- **Issuing Bank** — the applicant's bank, which issues the LC and bears primary payment obligation
- **Beneficiary** — the seller/exporter who receives payment upon compliant presentation
- **Advising/Confirming Bank** — a bank in the beneficiary's country that authenticates the LC (advising) and optionally adds its own payment guarantee (confirming), mitigating country and issuing-bank risk

```mermaid
sequenceDiagram
    participant Buyer as Applicant (Buyer)
    participant IssBank as Issuing Bank
    participant AdvBank as Advising/Confirming Bank
    participant Seller as Beneficiary (Seller)

    Buyer->>IssBank: 1. Application for LC
    IssBank->>AdvBank: 2. Issue LC (SWIFT MT700)
    AdvBank->>Seller: 3. Advise/confirm LC
    Seller->>Seller: 4. Ship goods
    Seller->>AdvBank: 5. Present documents
    AdvBank->>IssBank: 6. Forward documents
    IssBank->>IssBank: 7. Examine for compliance
    IssBank->>AdvBank: 8. Honor / pay
    AdvBank->>Seller: 9. Pay beneficiary
    IssBank->>Buyer: 10. Debit applicant, release documents
```

### Types of Letters of Credit

**By payment timing:**

- **Sight LC** — payment due immediately upon presentation of compliant documents
- **Usance (deferred payment) LC** — payment due at a fixed future date (e.g., 90 days from bill of lading date), effectively extending credit to the buyer

**By risk allocation:**

- **Confirmed LC** — a second bank (confirming bank) adds its own irrevocable undertaking, protecting the beneficiary against issuing-bank or country risk
- **Unconfirmed LC** — only the issuing bank's undertaking applies; the advising bank merely authenticates authenticity without payment obligation

**By structural function in multi-tier supply chains:**

- **Transferable LC** — permits the first beneficiary (often an intermediary/trader) to transfer all or part of the credit to one or more second beneficiaries (actual suppliers), enabling middlemen to conduct trade without tying up their own capital
- **Back-to-Back LC** — an intermediary uses the original ("master") LC received from the buyer as collateral to have their own bank issue a second, separate LC in favor of their supplier. Unlike a transferable LC, this creates two legally independent instruments, exposing the intermediary's bank to a documentary mismatch risk between the two credits
- **Revolving LC** — automatically reinstates to its original value after each drawing, used for recurring shipments under a long-term supply agreement without re-issuing a new LC each cycle
- **Standby LC (SBLC)** — functions as a payment-of-last-resort guarantee rather than the primary payment mechanism; the beneficiary draws on it only if the applicant fails to pay through the agreed primary method (e.g., open account terms)

### Guarantees and Bonds

Bank guarantees serve a related but distinct function: they compensate a beneficiary if a counterparty fails to perform a non-payment obligation, or fails to make payment under an underlying contract, without being the primary settlement mechanism for the trade itself.

**Common guarantee types:**

- **Bid Bond (Tender Guarantee)** — compensates the project owner if a bidder withdraws or refuses to sign a contract after winning a tender, typically 1-5% of bid value
- **Performance Guarantee/Bond** — compensates the beneficiary if the contractor/supplier fails to perform contractual obligations (quality, delivery, specification), typically 5-10% of contract value, held until project completion or a defects-liability period expires
- **Advance Payment Guarantee** — protects a buyer who has paid a mobilization or advance deposit, covering the amount if the supplier fails to deliver; the guaranteed amount typically amortizes down as delivery milestones are met
- **Retention Money Guarantee** — allows a contractor to receive retained payment amounts early by substituting a bank guarantee for the cash the buyer would otherwise withhold
- **Payment Guarantee** — a direct guarantee of the buyer's payment obligation, functionally similar to a standby LC

**Demand guarantees vs. accessory (suretyship) guarantees:**

| Characteristic | Demand Guarantee (First Demand) | Accessory Guarantee (Suretyship) |
| --- | --- | --- |
| Payment trigger | Beneficiary's written demand alone (per URDG 758) | Proof of actual default under the underlying contract |
| Bank's defenses | None besides fraud or demand non-compliance | Can raise defenses available to the principal debtor |
| Governing rules | ICC URDG 758 (most common internationally) | Local civil/commercial code (suretyship law) |
| Risk to applicant | High — beneficiary can call even on disputed claims | Lower — beneficiary must substantiate default |

Most bank guarantees used in international trade are structured as demand guarantees because they give the beneficiary certainty of payment comparable to cash, which is precisely why applicants (contractors, suppliers) negotiate hard on the guarantee's wording, expiry, and reduction schedule.

### Risk Allocation Across Supply Chain Tiers

```mermaid
flowchart TD
    A[Tier 2 Sub-supplier] -->|Back-to-Back LC or transferred LC portion| B[Tier 1 Supplier / Intermediary]
    B -->|Master LC from buyer| C[Buyer / OEM]
    B -->|Performance Guarantee| C
    A -->|Performance Guarantee to Tier 1| B
    D[Issuing Bank] -.underwrites.-> C
    E[Confirming Bank] -.underwrites.-> A
```

In multi-tier supply chains, instruments cascade: an OEM buyer opens a master LC in favor of a Tier-1 intermediary, who in turn opens a back-to-back or transferable LC in favor of a Tier-2 raw-material supplier. Each tier may also post performance guarantees to the tier above it, creating a layered risk-transfer structure where each participant's exposure is capped by the instrument it holds, while banks at each layer independently underwrite the creditworthiness of their own applicant.

### Worked Example: Back-to-Back LC Structure

A trading company (Tier-1 Intermediary) receives a $500,000 sight LC from a European retailer (Buyer) for finished garments. The intermediary does not manufacture; it sources from a Tier-2 factory. To pay the factory without using its own working capital:

1. Intermediary presents the master LC to its bank as security/collateral
2. Intermediary's bank issues a second LC for $420,000 (reflecting the intermediary's margin) in favor of the Tier-2 factory
3. Factory ships goods and presents documents (bill of lading, packing list, certificate of origin) under the back-to-back LC terms
4. Intermediary's bank pays the factory, then substitutes intermediary-branded invoices/documents to present against the master LC
5. Buyer's issuing bank pays the master LC amount to the intermediary's bank
6. Intermediary's bank nets the margin ($80,000) after settling its own back-to-back LC advance

**Key Points**

- The two LCs are legally separate instruments; any documentary discrepancy in the second LC does not automatically excuse non-payment under the first, so the intermediary's bank bears a "documentary mismatch" risk it must actively manage
- Because of this risk, banks are often reluctant to issue back-to-back LCs without additional applicant collateral, favoring transferable LCs where legally and commercially feasible instead [Inference: bank risk appetite varies by institution and jurisdiction, and this preference is not universal]

### Document Set Typically Required Under an LC

- Commercial Invoice
- Bill of Lading (ocean) or Airway Bill (air) — evidences shipment and functions as a title document for ocean B/Ls
- Packing List
- Certificate of Origin
- Insurance Certificate (if CIF/CIP terms apply)
- Inspection Certificate (if specified)
- Beneficiary's Certificate or Draft/Bill of Exchange (for usance LCs)

### SWIFT Messaging in LC Operations (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300">
<text x="20" y="25" font-size="15" font-weight="bold" fill="#1a1a1a">SWIFT MT7xx Series in LC Lifecycle (svg_diagram)</text>
<rect x="20" y="60" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="95" y="80" font-size="12" text-anchor="middle">Issuing Bank</text>
<text x="95" y="96" font-size="11" text-anchor="middle">issues LC</text>
<rect x="300" y="60" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="375" y="80" font-size="12" text-anchor="middle">Advising Bank</text>
<text x="375" y="96" font-size="11" text-anchor="middle">authenticates</text>
<rect x="580" y="60" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="655" y="80" font-size="12" text-anchor="middle">Beneficiary</text>
<text x="655" y="96" font-size="11" text-anchor="middle">receives LC advice</text>
<line x1="170" y1="85" x2="300" y2="85" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="235" y="75" font-size="10" text-anchor="middle">MT700</text>
<line x1="450" y1="85" x2="580" y2="85" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="515" y="75" font-size="10" text-anchor="middle">Advice</text>
<rect x="20" y="150" width="150" height="50" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="95" y="170" font-size="12" text-anchor="middle">LC Amendment</text>
<text x="95" y="186" font-size="11" text-anchor="middle">terms change</text>
<rect x="300" y="150" width="150" height="50" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="375" y="170" font-size="12" text-anchor="middle">MT707</text>
<text x="375" y="186" font-size="11" text-anchor="middle">amendment msg</text>
<rect x="580" y="150" width="150" height="50" rx="6" fill="#e6fcf5" stroke="#0ca678" />
<text x="655" y="170" font-size="12" text-anchor="middle">MT754</text>
<text x="655" y="186" font-size="11" text-anchor="middle">payment advice</text>
<line x1="170" y1="175" x2="300" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="450" y1="175" x2="580" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />

<text x="20" y="250" font-size="11" fill="#555">MT760 is used to issue bank guarantees/standby LCs via SWIFT, analogous to MT700 for commercial LCs.</text>

<text x="20" y="270" font-size="11" fill="#555">MT768 acknowledges receipt; MT769 communicates guarantee amendments.</text>

</svg>

### Costs and Fee Structure

- **Issuance fee** — typically 0.125%–1% of LC value per quarter, based on applicant creditworthiness and collateral posted
- **Confirmation fee** — additional 0.25%–2%+ annually depending on issuing bank/country risk rating
- **Negotiation/discrepancy fees** — flat fees charged for document examination and any discrepancy handling
- **Amendment fees** — flat fee per amendment (changes to shipment date, amount, documents required)
- **Guarantee fees** — generally 0.5%–3% per annum of guarantee face value, scaled by tenor and issuer risk assessment

[Inference: exact percentage ranges vary significantly by jurisdiction, bank, currency, and applicant credit profile; figures above reflect commonly cited market ranges rather than fixed benchmarks]

### Governing Rules and Legal Frameworks

- **UCP 600** — ICC rules governing documentary letters of credit (2007 revision, current standard)
- **eUCP** — supplement to UCP 600 for electronic presentation of documents
- **URDG 758** — ICC Uniform Rules for Demand Guarantees, governing most independent bank guarantees
- **ISP98** — International Standby Practices, an alternative rule set specifically tailored to standby LCs, more common in US practice
- **UNCITRAL Convention on Independent Guarantees and Stand-by Letters of Credit** — international treaty framework, adopted by a limited number of states

### Common Failure Modes

- **Discrepant documents** — the single most frequent cause of payment delay/refusal under LCs; issuing banks may seek applicant waiver of discrepancies before paying
- **Fraud exception** — courts may enjoin payment under an LC or guarantee where clear, established fraud in the underlying transaction is demonstrated, despite the independence principle
- **Unfair calling of demand guarantees** — because demand guarantees pay on presentation of a compliant written demand alone, beneficiaries can call them even amid a genuine performance dispute, prompting applicants to seek injunctions on fraud/unconscionability grounds in some jurisdictions [Inference: availability and threshold for injunctive relief is highly jurisdiction-dependent]
- **Expiry/shipment date mismatches** — LCs specify both a latest shipment date and an expiry date for document presentation; missing either invalidates compliant presentation

**Related Topics**

- Incoterms and their interaction with LC document requirements (e.g., FOB vs. CIF vs. DAP)
- Supply chain finance: reverse factoring and receivables discounting
- Export credit agency (ECA) financing and political risk insurance
- Documentary collections (D/P, D/A) as a lower-cost alternative to LCs
- Blockchain-based trade finance platforms (e.g., contour, Marco Polo network) and digital LC issuance
- Basel III capital treatment of contingent trade finance instruments on bank balance sheets