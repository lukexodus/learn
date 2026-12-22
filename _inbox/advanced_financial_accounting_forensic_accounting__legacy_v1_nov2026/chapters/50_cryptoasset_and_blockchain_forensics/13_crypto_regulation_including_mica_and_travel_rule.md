## Crypto Regulation including MiCA and Travel Rule


**Currency note:** This reference reflects sources retrieved as of 14 November 2026. Crypto regulation changes quickly, so verify dates and thresholds against primary texts (EUR-Lex, FATF, ESMA, FCA, OCC, FinCEN) before relying on them in an engagement. Claims that rest on a single secondary source, or that I could not confirm, are tagged [Unverified], [Inference] or [Speculation].

---

### Prerequisites

You need these terms first. Later sections build on them.

| Term | Working definition |
| --- | --- |
| **Crypto-asset** | A digital representation of a value or right transferred and stored using distributed ledger technology (DLT) or similar technology. This is MiCA's formulation. |
| **CASP / VASP** | Crypto-Asset Service Provider (EU term) / Virtual Asset Service Provider (FATF term). A business that exchanges, transfers, holds or otherwise services crypto-assets for others. |
| **Self-hosted (unhosted) wallet** | A wallet where the user, not a regulated provider, controls the private keys. |
| **AML/CFT** | Anti-money laundering and countering the financing of terrorism: customer due diligence (CDD), monitoring, reporting and record-keeping. |
| **Travel Rule** | The requirement that identifying information about the sender and recipient travels with a transfer between regulated intermediaries. |
| **Stablecoin** | A crypto-asset that aims to hold a stable value by referencing a currency, basket or other assets. MiCA splits these into e-money tokens (EMTs) and asset-referenced tokens (ARTs). |
| **FATF** | Financial Action Task Force. It sets global AML/CFT standards (the "Recommendations"), which countries implement through national law. FATF itself makes no binding law. |

**Why this order matters:** In this field, global standards (FATF) lead to regional law (MiCA, the EU Transfer of Funds Regulation) and then to national supervision and enforcement. Forensic evidence is produced at each layer, so you need the layers first.

---

### Why Regulation Matters to Forensic Accountants

Regulation determines what records exist, who is legally accountable and what a transaction should have looked like. For an investigator it does four things:

1. **It defines expected behavior.** A transfer without required originator data is evidence of a control failure, or of evasion.
2. **It creates evidence sources.** These include KYC files, Travel Rule message logs, regulatory registers, white papers, custody segregation records and tax-reporting submissions.
3. **It frames liability and jurisdiction.** Whether a counterparty was licensed on a given date affects civil recovery, asset tracing and expert opinion.
4. **It affects accounting and disclosure.** Custody, safeguarding, regulatory-risk disclosure and going-concern analysis all depend on the regulatory status of the entities involved.

---

### The Regulatory Architecture

```mermaid
flowchart TD
    A["FATF Recommendations 15 and 16 - global standard"] --> B["EU: MiCA 2023/1114 - licensing and conduct"]
    A --> C["EU: TFR 2023/1113 - Travel Rule"]
    A --> D["US: BSA, FinCEN rules, GENIUS Act"]
    A --> E["UK: MLRs now, FSMA cryptoasset regime from Oct 2027"]
    A --> F["APAC and other: national VASP regimes"]
    B --> G["National competent authorities and ESMA"]
    C --> G
    H["AMLR 2024/1624 - applies from 10 July 2027"] --> G
    I["DAC8 and OECD CARF - tax reporting from 1 Jan 2026"] --> J["Tax authorities - automatic exchange"]
    G --> K["Forensic evidence: registers, KYC, Travel Rule logs, supervisory actions"]
    D --> K
    E --> K
    J --> K
```

---

### FATF Standards

#### Recommendations 15 and 16

- **Recommendation 15 (new technologies)** extends AML/CFT obligations to virtual assets and VASPs. Countries must assess risk, license or register VASPs, supervise them and apply preventive measures.
- **Recommendation 16 (payment transparency, historically "wire transfers")** is the source of the Travel Rule. Since 2019 it has applied to VA transfers between VASPs.

#### Travel Rule content under the FATF standard

The FATF baseline lets countries set a de minimis threshold of USD/EUR 1,000. Under it, the originating VASP collects and transmits:

- **Originator:** name, account/wallet identifier, and one of address, national ID number, customer ID, or date and place of birth.
- **Beneficiary:** name and account/wallet identifier.

Receiving VASPs must obtain this information and screen against sanctions lists. Both sides must monitor for missing or incomplete data.

#### The June 2025 revision of Recommendation 16

FATF agreed revisions to Recommendation 16 in June 2025, so that peer-to-peer cross-border payments above USD/EUR 1,000 carry name, address and date of birth once countries implement them. The revised Standards were to be formally published on 18 June 2025, with financial institutions needing to comply from 2030. This is a payments-wide change, not a crypto-only one. [didit](https://didit.me/blog/fatf-recommendation-16-payment-transparency-2026/)[fatf-gafi](https://www.fatf-gafi.org/en/publications/Fatfgeneral/outcomes-FATF-MONEYVAL-plenary-june-2025.html)

#### Global implementation status (FATF, July 2026)

FATF's seventh Targeted Update (16 July 2026) found that 83% of surveyed jurisdictions (91 of 109) have legislated the Travel Rule, up from 73% in 2025. A further 11 jurisdictions report implementation under way. [comsuregroup](https://www.comsuregroup.com/news/fatf-publishes-seventh-targeted-update-on-virtual-assets-and-vasps/)[comsuregroup](https://www.comsuregroup.com/news/fatf-publishes-seventh-targeted-update-on-virtual-assets-and-vasps/)

Enforcement lags legislation. Of the 91 jurisdictions with the rule in force, 55 (60%) had issued no Travel Rule findings or directives and taken no supervisory or enforcement action focused on it. Secondary summaries phrase this differently (some say "almost half"), so treat the FATF report itself as authoritative. [vaspnet](https://vaspnet.com/articles/from-rules-to-results-fatfs-seventh-targeted-update-on-virtual-assets-and-vasps)

**Forensic implication:** Even where a Travel Rule exists on paper, the counterparty's jurisdiction may never have tested compliance. Treat Travel Rule data from such counterparties as lower-assurance evidence.

---

### MiCA (Regulation (EU) 2023/1114)

#### Scope and classification

MiCA entered into force in 2023 and applied in phases. Title III (ARTs) and Title IV (EMTs) applied from 30 June 2024, and the CASP regime applied from 30 December 2024.

| Category | Core idea | Key regime |
| --- | --- | --- |
| **E-money token (EMT)** | Stabilizes value by referencing one official currency | Issuer must be a credit institution or e-money institution; redeemable at par |
| **Asset-referenced token (ART)** | References several currencies, commodities, crypto-assets or a mix | Issuer authorisation, reserve of assets, white paper |
| **Other crypto-assets** | Utility tokens and similar (e.g., BTC- or ETH-like assets) | White paper notification and marketing rules for offerors |
| **CASP services** | Custody, exchange, trading platforms, execution, placing, reception/transmission, advice, portfolio management, transfers | Authorisation, prudential, conduct, custody and governance rules |

**Excluded or limited:** Financial instruments already covered by MiFID II are out of scope, as are unique, non-fungible crypto-assets. Fully decentralised services with no identifiable intermediary are addressed only in recitals and reviews, so there is a live gray area for DeFi.

#### CASP authorisation, passporting and the transitional period

- A CASP needs authorisation from the competent authority of its home Member State. Authorisation grants EU-wide **passporting** (the right to serve clients in other Member States).
- Regulated financial entities (e.g., banks, certain investment firms) may **notify** instead of applying for full authorisation, within defined limits.
- **Reverse solicitation** is a narrow exemption for a third-country firm serving an EU client who approached it on their own exclusive initiative. Any marketing aimed at EU clients undermines the exemption, which is why it is a common point of contention in investigations.

**Transitional (grandfathering) period.** Article 143(3) let firms that provided services before 30 December 2024 continue until 1 July 2026 or until their authorisation was granted or refused, whichever came first. Member States could shorten this period and several did, to six, nine or twelve months, but none ran beyond 1 July 2026. [zyphe](http://zyphe.com/resources/news/mica-transitional-period-ends-july-2026)[one-constellation](https://one-constellation.com/blog/mica-casp-authorisation-after-transition/)

ESMA confirmed on 17 April 2026 that the transitional period would end on 1 July 2026 with no extensions. ESMA also said that serving EU clients without a MiCA licence after that date is a breach of EU law, including for business-to-business services such as custody delegated to an unauthorised firm. [coinpaprika](https://coinpaprika.com/news/mica-transitional-period-ends-1-july-2026/)[one-constellation](https://one-constellation.com/blog/mica-casp-authorisation-after-transition/)

Unauthorised firms were expected to have wind-down plans ready. The French regulator (AMF) said providers unable to continue in compliance with MiCA, and without a pending application, should have had an orderly wind-down plan in place by 30 March 2026 and carry out only operations strictly needed to settle their affairs. [amf-france](https://www.amf-france.org/en/news-publications/news/end-mica-transitional-period-esma-sets-out-its-expectations-professionals-and-warns-retail-investors)

**Register size (moving figure).** One secondary count of ESMA's interim MiCA register in October 2026 put it at around 370 CASP entries, including regulated firms such as banks that notified under Article 60. Earlier snapshots were lower, and one source tracked about 325 authorised CASPs across 26 EU/EEA jurisdictions on 12 August 2026. The figures come from secondary sources, so pull the live register for evidentiary use. ESMA publishes the register weekly, and national authorisations are not displayed immediately. A just-authorised firm may therefore not yet appear. [MiCA CASP Authorisation After the Transition Period +2](https://one-constellation.com/blog/mica-casp-authorisation-after-transition/)

#### Stablecoin rules and the October 2026 opinion

- **EMT:** a 1:1 redeemable claim on the issuer, backed by reserves, with no interest paid to holders.
- **ART:** requires reserve assets, governance and disclosure, with heavier requirements for "significant" tokens (supervised by the EBA).
- **Interest ban:** neither EMT nor ART issuers may pay interest on holdings. This matters when examining "rewards" or "yield" features.

[Unverified] One secondary source reports an October 2026 ESMA opinion saying authorised CASPs should stop services involving ARTs or EMTs that do not comply with MiCA and remediate legacy exposures within three months. Verify this against ESMA's publication. [one-constellation](https://one-constellation.com/blog/mica-casp-authorisation-after-transition/)

The multi-issuance model (one global stablecoin issued by both EU and non-EU entities) is contested. In April 2026 the ECB argued that MiCA does not permit multi-issuance of stablecoins. [thepaypers](https://thepaypers.com/crypto-web3-and-cbdc/expert-views/mica-developments-regulation-innovation-and-europes-digital-asset-ambition)

#### Operating obligations for CASPs

| Area | What MiCA requires (summary) | Forensic evidence it creates |
| --- | --- | --- |
| **Prudential safeguards** | Minimum own funds, or insurance, as the higher of a fixed floor or a share of overheads | Capital computations, regulatory returns |
| **Governance and fit-and-proper** | Management body and shareholder suitability | Fit-and-proper files, board minutes |
| **Safekeeping of client assets** | Segregation of client crypto-assets and funds from the CASP's own | Wallet segregation maps, custody ledgers, reconciliation |
| **Custody agreements** | Written agreement, liability for loss, register of positions | Custody agreements, position registers |
| **Conflicts of interest and outsourcing** | Policies and oversight of delegated functions | Policies, outsourcing registers |
| **Complaint handling** | Documented procedure | Complaint logs |
| **Orderly wind-down plan** | Plan to wind down or transfer clients | Wind-down plan, tested scenarios |
| **Record-keeping** | Records of orders, transactions and activities | Order books, audit trails |
| **Staff competence** | ESMA guidelines on knowledge and competence for client-facing staff apply from 28 July 2026 per one source (guidelines dated 28 January 2026) | Training and qualification records [legalbison](https://legalbison.com/blog/casp-license-adaptation/) |

#### Prudential worked example

Under MiCA's prudential rule, a CASP must hold the higher of its permanent minimum capital requirement and one quarter of its previous year's fixed overheads. The permanent minimums are €50,000 (Class 1), €125,000 (Class 2, which includes custody and exchange) and €150,000 (Class 3, which includes operating a trading platform).

$$\text{Own funds required}=\max\left(\text{Permanent minimum capital},\ \tfrac{1}{4}\times\text{Fixed overheads}_{t-1}\right)$$

**Example:** A Class 2 CASP (custody and exchange) reports prior-year fixed overheads of €700,000.

- Quarter of overheads: $\tfrac{1}{4}\times 700{,}000 = 175{,}000$
- Permanent minimum: $125{,}000$
- Requirement: $\max(125{,}000,\ 175{,}000)=\mathbf{175{,}000}$ euros

If the firm reports own funds of €140,000, it is in shortfall by €35,000. A forensic reviewer would test whether "fixed overheads" were understated, for example by reclassifying overhead items as variable.

#### Market abuse (Title VI)

MiCA brings insider dealing, unlawful disclosure of inside information and market manipulation into scope for crypto-assets admitted to trading on EU platforms. It also requires platform operators and persons professionally arranging transactions to maintain detection and reporting arrangements. For investigators this opens the door to analyzing wash trading, spoofing and front-running with the same legal vocabulary used in securities cases. Applicability to specific token types is a legal question, so confirm admission-to-trading status first.

#### Reform pipeline

- **Centralised supervision proposal.** The Commission adopted a Market Integration Package on 4 December 2025. It would transfer authorisation, ongoing supervision and enforcement of CASPs from national authorities to ESMA, 24 months after entry into force. In June 2026 the Parliament's ECON rapporteur drafted amendments that would keep small CASPs under national supervision, with only significant CASPs moving to ESMA. The legislative process was expected to run at least to the end of 2026. [Speculation] The final scope of ESMA's role is uncertain. [www.williamfry.com +2](https://www.williamfry.com/?p=158794)
- **MiCA review.** The Commission is reviewing the white paper regime, prudential calibration for ARTs and EMTs, multi-issuance, the CASP perimeter, staking, lending and borrowing, and NFTs. [thepaypers](https://thepaypers.com/crypto-web3-and-cbdc/expert-views/mica-developments-regulation-innovation-and-europes-digital-asset-ambition)

#### Using the MiCA register in an investigation

1. Pull the live ESMA interim register (CASP list) and record the retrieval date and hash of the file.
2. Match the entity's legal name, LEI and registration number, not the trading brand.
3. Check authorisation date against the transaction dates under review.
4. Check passported Member States against the clients' locations.
5. For a firm not on the register, check for notification under Article 60, a national transitional rule that applied at the time, or a claimed reverse-solicitation basis.

---

### The EU Travel Rule (Regulation (EU) 2023/1113)

#### Scope and timing

Regulation (EU) 2023/1113, the Transfer of Funds Regulation (TFR), has applied since 30 December 2024 and extends the Travel Rule to covered crypto-asset transfers. The European Banking Authority (EBA) Travel Rule Guidelines apply from the same date. [cryptodigestnews](https://cryptodigestnews.com/guides/europe-crypto-aml-rules)

#### Key design choices

- **No de minimis threshold for crypto-asset transfers.** Unlike FATF's optional USD/EUR 1,000 de minimis, the EU rule sets no threshold for crypto transfers. The €1,000 figure appears only in the self-hosted-wallet ownership check. [governancedocs](https://governancedocs.com/crypto-travel-rule/)
- **Timing.** Data must be transmitted in advance of, or simultaneously with, the transfer, and verified before execution. [governancedocs](https://governancedocs.com/crypto-travel-rule/)
- **Retention.** Records must be kept for five years. [governancedocs](https://governancedocs.com/crypto-travel-rule/)
- **Intermediaries.** Intermediary CASPs must preserve and forward the data along the chain.

#### Data fields

| Party | Data transmitted (summary) |
| --- | --- |
| **Originator** | Name; DLT address and/or crypto-asset account number; address including country; official personal document number; customer ID number or date and place of birth; LEI where available |
| **Beneficiary** | Name; DLT address and/or account number; LEI where available |

The EBA Guidelines require procedures for detecting missing or meaningless data (for example "xxxxx"), handling counterparties that repeatedly fail and setting deadlines for responding to information requests.

#### Self-hosted wallets

The rules do not ban self-hosted wallets. They apply safeguards when a CASP is involved in a transfer to or from a self-hosted address. [cryptoslate](https://cryptoslate.com/crypto-laws/eu-regulation-2023-1113-transfer-of-funds-crypto-assets/)

- **Below or at €1,000:** The CASP must still collect and hold the information and be able to identify the transfer individually.
- **Above €1,000:** The CASP must take adequate measures to assess whether the address is owned or controlled by the customer. Self-declaration alone is not enough for the ownership check. Common verification methods include a signed message from the wallet, a small test transfer or supervised verification. [Inference] The EBA's final guidelines and national supervisors set the acceptable methods, so confirm the supervisor's current expectations. [horizon-scanner](https://www.horizon-scanner.com/landing/en/blog/tfr-self-hosted-wallets-art-14-5)
- **Audit trail:** The CASP should record the trigger, the method chosen and the outcome.

#### Message flow between two CASPs

```mermaid
sequenceDiagram
    participant C as Customer (originator)
    participant O as Originating CASP
    participant B as Beneficiary CASP
    participant R as Beneficiary customer
    C->>O: Request transfer, give beneficiary details
    O->>O: CDD check, sanctions screen, risk assessment
    O->>B: Travel Rule message with originator and beneficiary data
    B->>B: Validate data, check names, screen sanctions
    alt Data complete and consistent
        B-->>O: Accept
        O->>B: Broadcast on-chain transfer
        B->>R: Credit account
    else Data missing or mismatched
        B-->>O: Request information or reject
        O->>O: Escalate, hold, or report suspicion
    end
```

#### Illustrative message payload

This is a simplified, hypothetical payload modeled on the interVASP IVMS 101 data standard. Real implementations differ by protocol and version.

```json
{
  "originator": {
    "originatorPersons": [{
      "naturalPerson": {
        "name": { "nameIdentifier": [{ "primaryIdentifier": "Reyes", "secondaryIdentifier": "Ana" }] },
        "geographicAddress": [{ "streetName": "Example St", "townName": "Manila", "country": "PH" }],
        "dateAndPlaceOfBirth": { "dateOfBirth": "1985-04-12", "placeOfBirth": "Quezon City" }
      }
    }],
    "accountNumber": ["bc1q-example-originator-address"]
  },
  "beneficiary": {
    "beneficiaryPersons": [{ "naturalPerson": { "name": { "nameIdentifier": [{ "primaryIdentifier": "Weber", "secondaryIdentifier": "Lukas" }] } } }],
    "accountNumber": ["bc1q-example-beneficiary-address"]
  },
  "originatingVASP": { "legalPerson": { "name": { "nameIdentifier": [{ "legalPersonName": "Example CASP A" }] } } },
  "beneficiaryVASP": { "legalPerson": { "name": { "nameIdentifier": [{ "legalPersonName": "Example CASP B" }] } } }
}
```

**Operational caveats.** Several competing messaging protocols exist, and counterparty discovery (finding out which CASP controls an address) is imperfect. [Inference] Behavior, field mappings and failure handling vary by vendor, protocol version and jurisdiction, so test any conclusion against the specific system's logs.

---

### AMLR and the EU AML Authority

- **AMLR (Regulation (EU) 2024/1624)** moves most AML/CFT obligations into a directly applicable rulebook. It applies from 10 July 2027 in every Member State. [fundsorigin](https://fundsorigin.com/en/blog/amlr-crypto-2027)
- **Anonymity.** The AMLR prohibits providers from keeping accounts that allow anonymity, including through anonymity-enhancing coins. It contains no rule banning individuals from holding such coins in a self-hosted wallet, though exchanges may stop offering them. [fundsorigin](https://fundsorigin.com/en/blog/amlr-crypto-2027)
- **Self-hosted transfers.** AMLA is expected to issue guidelines on how ownership of a self-hosted address should be verified. Some technical standards were still awaiting adoption at the time of that source. [fundsorigin](https://fundsorigin.com/en/blog/amlr-crypto-2027)
- **AMLA (EU Anti-Money Laundering Authority)** is the new supervisory body. It will directly supervise certain high-risk cross-border entities and coordinate national supervisors. [Inference] This is likely to matter for large CASPs, but the selection mechanics were not verified here.

---

### Other Major Jurisdictions

#### United States

- **Bank Secrecy Act (BSA) framework.** FinCEN's guidance treats many exchangers and administrators of convertible virtual currency as money services businesses, with AML program, reporting and record-keeping duties.
- **US Travel Rule.** The existing funds-transfer Travel Rule is in 31 C.F.R. § 1010.410(f) and applies to transmittal orders of $3,000 or more. FinCEN proposed in 2020 to lower the cross-border threshold to $250 and to clarify application to convertible virtual currency. [Unverified] As far as I can tell that proposal was not finalized, so check the current status. [mayerbrown](https://www.mayerbrown.com/ja/insights/publications/2025/08/fatf-revises-aml-standards-for-certain-funds-transfers)
- **GENIUS Act.** The GENIUS Act (Public Law 119-27) is the first US federal law governing payment stablecoins, enacted 18 July 2025. Implementation is staged. As of 28 October 2026, the OCC was the only primary federal payment stablecoin regulator to have finalized its rules, and nearly every other implementing rulemaking remained at the proposal stage. The OCC's final rule was published on 23 October 2026 and takes effect on 18 January 2027 for issuers under OCC jurisdiction. Stablecoin issuers are brought into the BSA framework, which in practice means sanctions and AML duties apply to issuers. [How the GENIUS Act and CLARITY Act Will Change Compliance Requirements +2](https://mco.mycomplianceoffice.com/blog/how-the-genius-act-and-clarity-act-will-change-compliance-requirements)
- **Market structure.** As of 9 November 2026, the CLARITY Act, which would allocate SEC and CFTC jurisdiction over digital assets, remained a pending effort with multiple texts and unresolved Senate procedure. [Speculation] Whether and in what form it passes is uncertain. [techyorker](https://techyorker.com/track-u-s-crypto-legislation-without-missing-a-vote-version-or-rule/)
- **Tax reporting.** Broker reporting on Form 1099-DA began for 2025 transactions (gross proceeds), with cost-basis reporting phased in later. [Unverified] Confirm current IRS guidance.

#### United Kingdom

- **Current regime.** Crypto businesses register with the FCA under the Money Laundering Regulations. The UK applies a Travel Rule to cryptoasset transfers with no minimum threshold.
- **New FSMA cryptoasset regime.** The Financial Services and Markets Act 2000 (Cryptoassets) Regulations 2026 were made on 4 February 2026 and fully come into force on 25 October 2027. The FCA's authorisation gateway opened on 30 September 2026 and runs to 28 February 2027. Existing authorisations and registrations will not convert automatically. A firm that applies within the window and has no decision by 25 October 2027 may keep operating while the application is considered, but that protection ends two years after the regime starts. [UK Cryptoasset Regime: The FCA Authorisation Gateway Is Now Open +3](https://www.legal500.com/intelligence/united-kingdom/finance-and-banking/uk-cryptoasset-regime-the-fca-authorisation-gateway-is-now-open)

#### Asia-Pacific and others

| Jurisdiction | Regime highlights | Note |
| --- | --- | --- |
| **Singapore** | Payment Services Act licensing of digital payment token services; MAS notice sets a Travel Rule threshold of about S$1,500 | [Unverified] Confirm current thresholds and scope |
| **Hong Kong** | VASP licensing; Travel Rule threshold around HK$8,000; a stablecoin issuer licensing ordinance | [Unverified] Confirm current thresholds |
| **Switzerland** | FINMA applies Travel Rule guidance with a CHF 1,000 threshold | [Unverified] Confirm current thresholds |
| **UAE** | Emirate-level and federal virtual asset regimes (e.g., VARA in Dubai) | Fragmented; check the specific licensor |

Because Travel Rule thresholds and data sets differ by jurisdiction, cross-border transfers often carry the most information on the strictest side of the corridor, not the weakest.

---

### Tax Transparency: DAC8 and CARF

- **What they are.** CARF is the OECD standard for automatic exchange of crypto-asset information. DAC8 is the EU's implementation, adopted as an amendment to the Directive on Administrative Cooperation.
- **Timing.** Both apply from 1 January 2026, and the first exchange between tax authorities is scheduled for 30 September 2027, covering 2026 data. The UK's parallel regulations also apply from 1 January 2026, with first reports to HMRC due by 31 May 2027. [bensaid-avocats](https://www.bensaid-avocats.fr/dac8-carf-crypto-reporting/)[learnsignal](https://www.learnsignal.com/blog/dac8-carf-crypto-tax-reporting/)
- **Legacy customers.** Customers who signed up before 1 January 2026 must be brought through due diligence by 1 January 2027. [cryptolawhub](https://cryptolawhub.com/intelligence/dac8-carf-us-crypto-companies/)

**Forensic use:** From 2027, CASP-reported CARF/DAC8 data gives investigators a third-party record to compare against a subject's declared holdings and income. It only covers reportable activity on in-scope providers, so self-custody and offshore platforms may fall outside it.

---

### Forensic Applications

#### Evidence map

| Source | What it shows | Typical limits |
| --- | --- | --- |
| **KYC/CDD file** | Identity, source of funds, risk rating | May be stale or based on forged documents |
| **Travel Rule message log** | Who the CASP told the counterparty was sending/receiving | Quality depends on protocol and data validation |
| **Self-hosted wallet verification record** | Evidence of ownership/control checks above €1,000 | Self-declaration alone is weak |
| **MiCA / FCA / national register** | Authorisation status and dates | Registers lag; match legal entity, not brand |
| **White paper and notification filings** | Issuer claims about the token and reserves | Claims are the issuer's own |
| **Custody and segregation records** | Which on-chain addresses back client balances | Must be reconciled to chain data |
| **DAC8/CARF reports (from 2027)** | Third-party reported activity per user | Excludes self-custody and non-reporting platforms |
| **Suspicious transaction reports** | Not normally accessible to third parties | Disclosure is legally restricted (tipping-off rules) |

#### Red flags tied to regulatory evasion

1. **Unlicensed activity after the transitional cut-off.** Client-facing services without a register entry, a notification or a valid exemption after the relevant Member State's transitional end date (no later than 1 July 2026).
2. **Reverse solicitation used as cover.** A non-EU platform claims clients approached it spontaneously while running EU-targeted marketing.
3. **Threshold structuring.** Clusters of transfers just under €1,000 to self-hosted addresses (the ownership-check trigger), or just under $3,000 in the US.
4. **Meaningless or recycled Travel Rule data.** Placeholder names, identical originator details across unrelated customers.
5. **Repeated counterparties with no Travel Rule capability**, or reliance on offshore VASPs in weakly supervised jurisdictions.
6. **Self-declaration as the only wallet verification** on large self-hosted transfers.
7. **Non-compliant stablecoin exposure** held or marketed by an authorised CASP.
8. **Privacy-enhancing tokens** offered by providers moving toward the AMLR's anonymity ban.
9. **Passport mismatch.** A CASP authorised in one Member State serving clients in others without a recorded passport notification.

#### Worked example (hypothetical)

**Facts.** An examiner reviews a CASP's outbound transfers for one customer over 48 hours. The ledger shows 14 USDT transfers, each worth €990 to €999 at execution time, to 14 different self-hosted addresses. Total value: $14 \times 995 = 13{,}930$ euros if each averaged €995.

**Step 1: Identify the pattern.** Each transfer sits within 1% below the €1,000 trigger. The probability that independent, unstructured activity clusters this tightly below a regulatory threshold is low. [Inference] This pattern is consistent with deliberate structuring, but it is not proof of intent.

**Step 2: Test the controls.** Request the wallet-ownership verification records for each transfer. Under the EU rule, an ownership assessment is required only above €1,000, so the CASP may have none, and none would be legally required. Request the Travel Rule data anyway, since the information-collection duty applies at any amount.

**Step 3: Test the arithmetic.** Confirm the euro-equivalent calculation, including the exchange rate source and timestamp the CASP used. A rate applied at a different moment can push a transfer across the €1,000 line.

**Step 4: Check the entity.** Confirm the CASP was authorised (or covered by a valid transitional rule) on those dates, using the register, and record retrieval dates.

**Step 5: Cluster the destinations.** Run address-clustering and chain analysis on the 14 destinations to test whether they share a controller. If they do, the transfers were effectively one transfer to one wallet and the threshold analysis changes.

**Step 6: Report.** Document findings, assumptions and limitations. Do not state that a suspicious transaction report was or was not filed.

A simple screening query for the near-threshold pattern (adapt column names to the dataset):

```sql
SELECT customer_id,
       COUNT(*) AS n_transfers,
       SUM(eur_value) AS total_eur
FROM transfers
WHERE destination_type = 'self_hosted'
  AND eur_value BETWEEN 950 AND 999.99
  AND executed_at >= TIMESTAMP '2026-01-01'
GROUP BY customer_id
HAVING COUNT(*) >= 5
ORDER BY total_eur DESC;
```

The 950–999.99 band and the count of 5 are screening choices, not regulatory values. Tune them to the data and document the rationale.

#### Accounting touchpoints

- **Control and existence.** Regulatory segregation duties support the audit assertion that client assets are separately held. Test the segregation, not just the policy.
- **Measurement and presentation.** Under US GAAP, ASU 2023-08 requires fair-value measurement for in-scope crypto assets for fiscal years beginning after 15 December 2024. Under IFRS, practice has followed the 2019 IFRIC agenda decision (intangible assets or inventory, depending on use). [Unverified] Confirm current standards and any pending IASB work.
- **Custodial liabilities.** The SEC's staff accounting position on safeguarding obligations (SAB 121) was rescinded in early 2025 by SAB 122. [Unverified] Confirm how it applies to the entity under review.
- **Going concern and contingencies.** A firm that missed its MiCA authorisation window faces an operating-licence risk. Assess the disclosure and the viability of its wind-down plan.

---

**Key Points**

- Regulation is layered: FATF sets the standard, regional and national law implements it, and supervisors enforce it.
- **MiCA's CASP transitional period has ended.** The last national grandfathering periods expired on 1 July 2026, and no transitional period runs beyond that date. [one-constellation](https://one-constellation.com/blog/mica-casp-authorisation-after-transition/)
- **The EU Travel Rule has no crypto de minimis.** The €1,000 figure applies only to self-hosted-wallet ownership assessments.
- **Self-declaration is not a sufficient ownership check** above €1,000.
- **Legislation is ahead of enforcement worldwide.** FATF found 83% of surveyed jurisdictions have Travel Rule laws, but most had not taken Travel Rule-focused supervisory or enforcement action.
- **Several regimes are still moving.** These include the AMLR (July 2027), the UK regime (October 2027), the US GENIUS Act rulemakings (OCC rule effective January 2027), the CLARITY Act and the proposal to centralize CASP supervision at ESMA.
- **Pull primary sources and record retrieval dates.** Registers lag and secondary counts vary.

**Conclusion**

For a forensic accountant, crypto regulation is both a compliance map and an evidence map. Licensing status, Travel Rule data, wallet-verification files and tax reports each show what a provider knew and when. Where those records are missing or inconsistent, they point to evasion or control failure. Because the regimes are still changing, anchor every opinion to the rule in force on the transaction date and to a documented, dated copy of the source.

**Next Steps**

- Obtain the live ESMA register extract and the relevant national register entries for the entities under review, and record retrieval dates.
- Build a threshold-and-timing matrix (EU €1,000 self-hosted trigger, US $3,000, UK no threshold) for the corridors in the engagement.
- Request Travel Rule message logs and wallet-verification files early, since retention periods are finite (five years under the EU rule).

**Related Topics**

- Blockchain analytics and address clustering for attribution
- DeFi, mixers and decentralised exchanges under MiCA and AMLR
- Sanctions compliance and crypto (OFAC, EU restrictive measures)
- Stablecoin reserve attestations and redemption testing
- Crypto custody audit procedures and proof of reserves
- Market manipulation detection in crypto markets (Title VI of MiCA)
- IVMS 101 and Travel Rule messaging protocols
- DAC8/CARF data reconciliation for tax investigations
- Cross-border asset recovery and freezing orders involving CASPs
- IFRS and US GAAP accounting for crypto-assets