## Siemens, Petrobras, and 1MDB Corruption Matters


**Currency note:** This reference reflects sources retrieved as of 14 November 2026. Three of the matters are still live, namely the Malaysian appeals, the Brazilian evidence annulments and the US enforcement policy. Verify status against court dockets, regulators' releases and company filings before relying on any figure in an engagement. Claims that rest on one secondary source, or that I could not confirm, are tagged [Unverified], [Inference] or [Speculation]. Many dollar figures below are *allegations, settlement terms or court-ordered amounts*, not audited losses.

---

### Prerequisites

| Term | Working definition |
| --- | --- |
| **Foreign Corrupt Practices Act (FCPA)** | US law with two parts. The *anti-bribery provisions* prohibit paying foreign officials to obtain or retain business. The *accounting provisions* require US-listed companies ("issuers") to keep accurate books and records and maintain adequate internal accounting controls. |
| **Books-and-records and internal-controls charges** | Civil and criminal charges that do not require proof of a bribe. They apply when payments are mis-described (for example, recorded as "consulting fees") or when controls are too weak to detect improper payments. |
| **State-owned enterprise (SOE)** | A company controlled by a government. Its employees can be "foreign officials" under anti-bribery laws, and the SOE can also be the *victim* of kickbacks. |
| **Sovereign wealth fund** | A state-owned investment vehicle. Its money is public money, so diversion from it is both corruption and misappropriation. |
| **Slush fund / off-books account** | Money held outside the official ledger so that payments cannot be traced to approved transactions. |
| **Intermediary (agent, consultant)** | A third party paid to win business or move money. The most common conduit for bribes because the payer can claim ignorance. |
| **Layering, shell company, SPV** | Money-laundering techniques that move funds through a chain of companies, often offshore, to hide their source and owner. |
| **Politically exposed person (PEP)** | A person with a prominent public role, or a close associate or relative, who poses higher corruption risk for financial institutions. |
| **Deferred prosecution agreement (DPA) / non-prosecution agreement (NPA) / plea / leniency agreement** | Negotiated resolutions. A DPA files charges that are later dismissed if the company complies, and an NPA involves no filed charges. A leniency agreement is the Brazilian mechanism trading cooperation for reduced sanctions. |
| **Disgorgement** | Court- or agency-ordered repayment of the profits from wrongdoing, usually with interest. |
| **Compliance monitor** | An independent reviewer imposed by an enforcement resolution to test and report on remediation. |
| **Tracing** | Following funds from source through accounts to end use, forward or backward. |

**Why this order matters:** All three cases turn on the same chain. Value is extracted, recorded as something innocent, moved through intermediaries, and surfaces as personal assets. Each stage leaves different documentary evidence, and the accounting provisions let enforcement reach a company even when the bribe itself is hard to prove.

---

### Why These Three Cases Are Studied Together

| Dimension | Siemens (2001–2007 conduct; resolved 2008) | Petrobras (Operation Car Wash, from 2014) | 1MDB (2009–2015 conduct; litigation ongoing) |
| --- | --- | --- | --- |
| **Role of the main entity** | Corporate payer of bribes | SOE victim of a contractor cartel and a participant in political financing | Sovereign fund looted by insiders and facilitated by a bank |
| **Core mechanism** | Decentralized slush funds, shell companies, sham consulting agreements | Contractor "club" rigging bids, then kickbacks of a percentage of contract value | Bond proceeds diverted through layered offshore entities |
| **Accounting signature** | False "consulting fees"; reserves used to fund payments | Bribes embedded in inflated costs and asset values | Transfers booked as legitimate investments; abnormal underwriting fees |
| **US jurisdiction hook** | Issuer (NYSE-listed) | Issuer (NYSE-listed ADRs); Odebrecht and Braskem also pleaded | US dollar transfers, US-linked bank personnel and assets |
| **Resolution style** | Guilty pleas, monitor | NPA with DOJ, SEC order, Brazilian leniency agreements | DPA plus a subsidiary guilty plea for the bank; convictions of individuals |
| **Forensic teaching point** | Controls failure at scale in a decentralized company | Cartel economics and evidence integrity | Cross-border funds tracing and anomaly analysis |

```mermaid
flowchart TD
    A["Value source: public contracts, state-company spending, or sovereign bond proceeds"] --> B["Extraction mechanism"]
    B --> B1["Siemens: sham consulting agreements and cash desks"]
    B --> B2["Petrobras: contractor cartel and inflated contract prices"]
    B --> B3["1MDB: bond proceeds routed to affiliated entities"]
    B1 --> C["Intermediary layer: agents, shell companies, offshore accounts"]
    B2 --> C
    B3 --> C
    C --> D["Books record the payment as consulting, cost, or investment"]
    D --> E["Funds reach officials, politicians, insiders or their nominees"]
    E --> F["Use of funds: political financing, assets, lifestyle"]
    D --> G["Detection points: audit, bank compliance, whistleblower, search warrant"]
    G --> H["Investigation, tracing and negotiated or litigated outcome"]
```

---

### Siemens

#### Facts and scale

Siemens AG, then a German industrial group listed on the NYSE, resolved bribery investigations in December 2008 across the US and Germany.

- **Magnitude.** The DOJ said more than $800 million in bribes were paid by Siemens and its various entities from 2001 to 2007. Of a larger set of questionable payments, DOJ said $805.5 million was intended in whole or in part as corrupt payments to foreign officials through payment mechanisms that included cash desks and slush funds. [justice](https://www.justice.gov/archive/opa/pr/2008/December/08-opa-1112.html)[justice](https://www.justice.gov/opa/pr/2008/December/08-crm-1105.html)
- **Examples of target contracts.** A $340 million Venezuela contract to build two city rail systems, a $40 million Bangladesh mobile phone project, and a billion-dollar Argentina national identity card contract. [justice](https://www.justice.gov/archive/opa/pr/2008/December/08-opa-1112.html)
- **Mechanics.** Executives used off-the-books slush fund accounts and shell companies, falsely recorded bribes as consulting fees, and accumulated profit reserves as a liability on the books and then used those funds to facilitate bribe payments. Siemens executives were also described as using "suit cases filled with cash." [justice](https://www.justice.gov/archive/opa/pr/2008/December/08-opa-1112.html)[secactions](https://www.secactions.com/the-siemen-fcpa-case-a-record-settlement-and-a-warning-to-all/)
- **Detection and cooperation.** DOJ credited Siemens and its audit committee with disclosing potential FCPA violations after the Munich Public Prosecutor's Office initiated searches of multiple Siemens offices and employees' homes. [justice](https://www.justice.gov/opa/pr/2008/December/08-crm-1105.html)

#### Resolution terms

| Component | Amount or term |
| --- | --- |
| US criminal fine | $448.5 million for Siemens AG and $500,000 for each of the Argentina, Bangladesh and Venezuela subsidiaries, a combined $450 million. |
| SEC disgorgement | $350 million in profits, separate from the Munich payment. |
| Munich public prosecutor | A fine of €395 million for failure of the former managing board to fulfil supervisory duties. An earlier €201 million Munich settlement over the Telecommunications group came in 2007. |
| Worldwide total | Over $1.6 billion. |
| Pleas | Siemens AG pleaded guilty to internal controls and books-and-records violations, and three subsidiaries pleaded guilty to conspiracy charges. |
| Monitor | An independent monitor for four years. Theo Waigel, a former German finance minister, was the first non-US national appointed as a compliance monitor. |
| Provision | Siemens accrued roughly €1 billion in the fourth quarter of fiscal 2008 in connection with discussions with the Munich prosecutor and US authorities. [Department of Justice SealDepartment of Justice +8](https://www.justice.gov/opa/pr/2008/December/08-crm-1105.html) |

#### Why Siemens matters to forensic accountants

- **The failure was control design, not one rogue transaction.** Germany's penalty was for *failure to supervise*. The settlement framed the problem as management and board oversight of a decentralized business.
- **Accounting records were the vehicle.** Fake consulting agreements and liability reserves converted bribes into apparently ordinary payables and provisions.
- **The size of the accrual is itself a data point.** A ~€1 billion provision recorded before final settlement shows how management estimates loss contingencies when negotiations are under way (see the contingency discussion below).
- **Remediation became a template.** [Unverified, from memory] The post-settlement program included centralized approval of business consultants, a larger compliance function and an employee amnesty programme. Check Siemens' monitor reports before citing specifics.
- **Director accountability.** [Unverified, from memory] Siemens also pursued claims against former managers, and a German court in 2013 held a former CFO liable to the company. Confirm the case details before relying on this.

---

### Petrobras and Operation Car Wash (Lava Jato)

#### Facts and scale

Operation Car Wash began in Brazil in 2014 as a money-laundering investigation and expanded to a scheme centred on Petrobras, Brazil's state-controlled oil company. A contractor "club" of large construction firms allegedly rigged bids on Petrobras contracts and paid kickbacks to Petrobras executives and political operatives.

- **Kickback structure.** One reference source describes Petrobras directors negotiating with contractors to receive illegal kickbacks ranging from 1% to 5% of disbursements. [Wikipedia](https://en.wikipedia.org/wiki/Operation_Car_Wash)
- **Scale of corrupt payments.** The DOJ non-prosecution agreement estimated that more than $2 billion in corrupt payments were made under the scheme. [willkie](https://complianceconcourse.willkie.com/articles/insights-2018-20181001-petrobras-settles-largest/)
- **How Petrobras' books were affected.** According to the allegations, the bribe-related amounts were recorded as legitimate costs, which falsely inflated the value of certain Petrobras assets. In other words, kickback-inflated costs were capitalized into property, plant and equipment instead of being expensed or recognized as losses. [paulweiss](https://www.paulweiss.com/media/bo0gcnxx/2oct18-petrobras.pdf)
- **Admissions.** Petrobras admitted it failed to account for the bribes in its books and records and that some executives signed false Sarbanes-Oxley 302 certifications. [fcpablog](https://fcpablog.com/2018/9/27/petrobras-reaches-178-billion-fcpa-resolution/)

#### Contractor-side resolutions

Odebrecht and Braskem pleaded guilty in the US and agreed to pay at least $3.5 billion in a global resolution. Braskem's filings describe a December 2016 leniency agreement with the Brazilian federal prosecution office alongside US and Swiss resolutions, with a portion of the Brazilian amount allocated to redress third parties. Odebrecht's separate unit that processed off-books payments used internal systems, called Drousys and My Web Day B in the Brazilian rulings, which later became legally contentious (see below). [steptoe](https://www.steptoe.com/a/web/194825/Steptoe-FCPA-Anti-Corruption-Developments-2018-Year-in-Revie.pdf&gsessionid=AUNJIvOk1wb4JDTo4NfPJ5hdH69rslAFknRsCrQ523oJ0kU1MQYb0A)[sec](https://www.sec.gov/Archives/edgar/data/0001071438/000129281418002730/bakitr2q18_6k.htm)

#### Petrobras' own US resolution (September 2018)

| Component | Detail |
| --- | --- |
| DOJ NPA criminal penalty | $853.2 million for failing to keep accurate books and records and implement appropriate internal controls. |
| SEC order | $933.47 million in disgorgement, including over $222 million of prejudgment interest, reduced by amounts paid in a related shareholder class action settled for $2.95 billion. |
| Headline total | $1.78 billion combined with DOJ and SEC. |
| Allocation | Penalties were split roughly 80% to Brazil and 20% to US authorities. |
| Cooperation credit | Petrobras did not voluntarily disclose but was credited for full cooperation and remediation. [Brazilian Oil Giant Petrobras Settles Largest- Ever FCPA Enforcement Action for $1.78 Billion +4](https://complianceconcourse.willkie.com/articles/insights-2018-20181001-petrobras-settles-largest/) |

**Forensic note on crediting.** Multi-agency resolutions often credit payments to one authority against another's claim, which avoids duplicative penalties. When reconciling "total paid" for a client or a damages model, separate gross headline numbers from net cash and credits.

#### The current legal status: evidence invalidation

The Brazilian prosecutions have been substantially unwound on evidence grounds.

- In 2023 a Supreme Federal Tribunal justice, Dias Toffoli, declared unusable the evidence derived from Odebrecht's leniency agreement, the Drousys system, the My Web Day B system and elements obtained from those databases. [jurinews](https://jurinews.com.br/en/destaque-nacional/federal-court-locks-lava-jato-action-for-use-of-evidence-involving-petrobras-annulled-by-stf)
- Toffoli pointed to flaws in how the data was obtained and shared internationally and said elements used in Lava Jato proceedings had been contaminated. [band](https://www.band.com.br/band-parana/noticias/justica-anula-denuncia-da-lava-jato-em-caso-de-propina-na-petrobras-202607231412)
- In July 2026 a Curitiba federal court annulled an indictment and stopped a criminal case involving alleged corruption and money laundering in Petrobras contracts, benefiting six defendants. [gustavonegreiros](https://gustavonegreiros.com.br/2026/7/22/justica-federal-anula-denuncia-da-lava-jato-que-apurava-corrupcao-na-petrobras/165079)
- The judge stressed that this was not an acquittal, and the case could be refiled if new evidence is lawfully obtained and the facts are not time-barred. The decision applied the "fruits of the poisonous tree" doctrine. [agendadopoder](https://agendadopoder.com.br/lava-jato-justica-federal-anula-denuncia-sobre-corrupcao-na-petrobras/)[jurinews](https://jurinews.com.br/en/destaque-nacional/federal-court-locks-lava-jato-action-for-use-of-evidence-involving-petrobras-annulled-by-stf)
- Related headlines list other reversals, including the annulment of a former House speaker's roughly 16-year conviction and an appellate court annulling a conviction based on Odebrecht-system evidence. [Unverified] I did not review the underlying rulings. [agendadopoder](https://agendadopoder.com.br/lava-jato-justica-federal-anula-denuncia-sobre-corrupcao-na-petrobras/)

**Lessons for evidence handling.**

1. *Provenance and chain of custody* decide whether a perfect-looking spreadsheet is usable. Document where each dataset came from, who handled it and how it crossed borders.
2. *Cross-border data transfers* need a legal channel (treaty request, court order or valid consent). An informal transfer can taint everything built on it.
3. *Corroborate with independent records* (bank statements, contracts, filings) so a case does not rest on a single contested system.
4. *Annulment is not exoneration*. Describe such outcomes precisely in any report.

---

### 1MDB

#### Facts and scale

1Malaysia Development Berhad (1MDB) was a Malaysian state investment fund. US and Malaysian authorities have said about $4.5 billion was siphoned from it. The DOJ found in 2018 that Jho Low and conspirators including officials from Malaysia, Saudi Arabia and the UAE diverted more than $4.5 billion from 1MDB. [Wikipedia](https://en.wikipedia.org/wiki/1MDB_scandal)

**The Goldman Sachs bond deals.** Goldman facilitated three bond offerings for 1MDB between 2012 and 2013 totalling $6.5 billion, and much of the money was allegedly siphoned off. Goldman collected an estimated $600 million in fees. [malaymail](https://www.malaymail.com/news/malaysia/2025/05/07/malaysia-seeks-extradition-of-ex-goldman-sachs-partner-tim-leissner-over-1mdb-scandal/175850)[thestar](https://www.thestar.com.my/news/world/2026/04/23/goldman-sachs-settles-shareholder-lawsuit-over-1mdb-scandal)

##### Worked example 1: fee outlier analysis (hypothetical benchmark)

$$\text{Fee rate}=\frac{600}{6{,}500}=9.2\%$$

For illustration, assume a benchmark underwriting fee range of 0.5% to 2.0% for comparable large sovereign-linked bonds. [Inference] The correct benchmark depends on market, rating, structure and year, so source it from comparable deal data.

| Benchmark fee rate | Benchmark fee on $6.5B | Excess over actual $600M |
| --- | --- | --- |
| 0.5% | $32.5M | $567.5M |
| 2.0% | $130.0M | $470.0M |

**Interpretation.** A fee several times the plausible benchmark is a *red flag that warrants explanation*, not proof of bribery. The investigator then asks what else the fee compensated (risk-taking, a guaranteed purchase, other services) and who ultimately received portions.

#### Criminal and civil outcomes (as of mid-November 2026)

**Najib Razak, former Malaysian prime minister.**

- *SRC International case.* He was found guilty in 2020 and sentenced to 12 years over about $9.9 million of 1MDB-linked funds, later commuted to six years. [Al Jazeera](https://www.aljazeera.com/news/2025/12/26/court-finds-malaysias-former-pm-najib-razak-guilty-of-abuse-of-power)
- *Main 1MDB trial.* On 26 December 2025 the High Court found him guilty of four counts of abuse of power and 21 counts of money laundering related to more than $700 million channelled into his personal accounts. The sentence was 15 years, plus a total fine of RM11.4 billion, to begin after he completes the six-year SRC term. The court also imposed a separate RM2.081 billion penalty on the money-laundering counts. [Malaysian court sentences ex-Prime Minister Razak to 15 years and big fine in corruption case +2](https://www.pbs.org/newshour/world/malaysian-court-sentences-ex-prime-minister-razak-to-15-years-and-big-fine-in-corruption-case)
- *Appeal.* He appealed on 29 December 2025, and on 14 October 2026 the High Court rejected his application to stay the sentence pending appeal. [Unverified] Reports about his custody arrangements (house arrest, pardons) conflict across secondary sources, so check Malaysian court and prison-department records. [graftcasetracker](https://graftcasetracker.org/case/najib-razak-1mdb-main-trial/)

**Goldman Sachs and bankers.**

- *Corporate resolution (October 2020).* Goldman Sachs entered a deferred prosecution agreement and its Malaysian subsidiary pleaded guilty to conspiracy to violate the FCPA, with Goldman paying over $2.9 billion in criminal penalty and disgorgement. The Malaysia settlement included a $2.5 billion cash payment and a guarantee of at least $1.4 billion in proceeds from seized assets. The DPA charge was dismissed on 6 May 2024. [Eastern District of New York +2](https://www.justice.gov/usao-edny/pr/goldman-sachs-resolves-foreign-bribery-case-and-agrees-pay-over-29-billion)
- *Continuing disputes.* Goldman's 10-Q refers to arbitration proceedings over the guarantee. A shareholder securities class action reached a settlement in principle on 20 April 2026. [Unverified] One secondary source puts the settlement at $500 million. Verify against the court approval documents. [GOLDMAN SACHS GROUP INC - Form 10-Q - FY2026 +2](https://www.sec.gov/Archives/edgar/data/0000886982/000088698226000118/gs-20260331.htm)
- *Individuals.* Tim Leissner pleaded guilty in 2018, and Roger Ng was found guilty on all counts on 8 April 2022. Ng received a 10-year sentence, and one secondary source reports Leissner's two-year sentence. Ng returned to Malaysia under a bilateral agreement after sentencing and has been reported as assisting Malaysian authorities. [GOLDMAN SACHS GROUP INC - Form 10-Q - FY2022 +2](https://www.sec.gov/Archives/edgar/data/886982/000119312522211433/d347183d10q.htm)

**Jho Low.** He was charged in the US in 2018 and remained at large, with Singapore's warrant standing in June 2026. [Unverified] A secondary source reports that a pardon request filed with the US President was listed as pending as of May 2026. [Substack](https://apacsignal.substack.com/p/oil-slides-as-trump-signals-an-iran)[amlnetwork](https://amlnetwork.org/aml-news/fugitive-1mdb-financier-jho-low-files-pardon-request-with-us-president-donald-trump/)

**Recoveries (sources differ).**

- The US had returned about $1.4 billion to Malaysia by 13 June 2024. [Substack](https://apacsignal.substack.com/p/oil-slides-as-trump-signals-an-iran)
- Malaysia's anti-graft agency puts the amount allegedly taken at RM42 billion (about $10.3 billion) and says RM31.3 billion (about $7.7 billion) had been recovered by 2025. Secondary tallies differ in scope and currency, so state the source, date and what the recovery number includes. [Substack](https://apacsignal.substack.com/p/oil-slides-as-trump-signals-an-iran)

#### Forensic points from 1MDB

1. **Name and structure similarity.** [Verify against DOJ filings] The DOJ alleged that offshore entities with names resembling legitimate counterparties received bond proceeds. Screen counterparty names for near-duplicates of known partners and check incorporation dates, registered agents and beneficial owners.
2. **Funds tracing across jurisdictions.** The case involved US, Swiss, Singaporean and Malaysian accounts, so a tracing schedule must record account holder, jurisdiction, date, amount, currency and legal source for each hop.
3. **Bank due-diligence failures.** [Unverified, from memory] Regulators in Singapore and Switzerland sanctioned several banks for deficient controls. Review the specific supervisory findings if the engagement involves a financial institution.
4. **Individual and corporate accountability diverge.** The corporate settlement closed with no executive-level US conviction beyond named bankers, while a former prime minister was convicted domestically.

---

### Legal and Regulatory Frameworks

| Regime | Relevance |
| --- | --- |
| **US FCPA** | Anti-bribery (issuers, domestic concerns, acts within US territory) and accounting provisions (issuers). Used in all three matters. |
| **US money laundering statutes** | Applied in the 1MDB prosecutions (for example, conspiracy to launder money). |
| **OECD Anti-Bribery Convention; UN Convention against Corruption** | International treaty framework underpinning cooperation and cross-border assistance. |
| **UK Bribery Act 2010** | Includes a corporate "failure to prevent bribery" offence. |
| **Brazilian Clean Company Act (Law 12,846/2013)** | Corporate strict liability and leniency agreements, central to Car Wash. |
| **Malaysian Anti-Corruption Commission Act, s.17A** | [Unverified, from memory] Corporate liability for corruption by associated persons, in force since 2020. |
| **German supervisory-duty liability** | Basis of the Munich fine against Siemens. |

#### The current US enforcement environment

A February 2025 executive order directed the DOJ to cease initiating new FCPA investigations or enforcement actions unless an exception was made, and the DOJ issued new FCPA guidelines on 9 June 2025. Enforcement in the first half of 2026 continued under that framework, with national security, cartels and competitiveness prioritized, and any new FCPA investigation requires authorization from the Assistant Attorney General for the Criminal Division or a more senior official. The 2026 corporate enforcement policy replaced a fixed 75% reduction with a discretionary range of 50% to 75% for the relevant cooperation benefit. Commentators note the DOJ has signalled a move away from corporate monitors, and no FCPA monitorships have been imposed since 2022. [DOJ Focuses FCPA Enforcement With New Guidelines +3](https://www.lw.com/en/insights/doj-focuses-fcpa-enforcement-with-new-guidelines)

**Implications.**

- [Inference] The very large US-led resolutions of the Siemens and Petrobras type may be less frequent. Non-US authorities and private litigation may fill part of the gap.
- A law-firm update cautions that the taper is not a repeal and limitation periods outlast administrations. [legal500](https://www.legal500.com/intelligence/united-states/criminal-law/2026-mid-year-update-on-doj-corporate-and-white-collar-enforcement)
- For forensic work, the evidence standards, tracing methods and control expectations remain the same regardless of enforcement intensity.

---

### Forensic Accounting Methods

#### The accounting signature of each scheme

| Scheme | Where it shows in the records | Typical tests |
| --- | --- | --- |
| **Sham consulting (Siemens)** | Vendor master, consulting contracts, invoices, payment approvals, bank country | Vendors with no deliverables; payments to offshore accounts; round amounts; split payments below approval limits; approvals by a few people |
| **Reserve-funded payments (Siemens)** | Liability and provision accounts with irregular debits | Reserve roll-forwards; unusual releases to cash; approvals outside finance |
| **Cartel pricing and kickbacks (Petrobras)** | Tender files, award prices, change orders, capitalized costs | Bid-rotation analysis; price-to-estimate premia; cost per unit comparisons; payments to consultants after awards |
| **Cost inflation capitalized into assets (Petrobras)** | PP&E additions and impairment tests | Compare capitalized costs with engineering benchmarks; test impairment triggers |
| **Fund diversion through SPVs (1MDB)** | Bond proceeds, intercompany or "investment" transfers, offshore bank statements | Counterparty KYC; funds tracing; fee benchmarking; round-tripping tests |
| **Personal enrichment** | Property, art, yachts, luxury purchases, political donations | Asset tracing and net-worth analysis |

#### Investigation workflow

```mermaid
flowchart TD
    A["Allegation, audit finding, whistleblower or regulator inquiry"] --> B["Scope and privilege: define questions, engage counsel, issue legal hold"]
    B --> C["Preserve data: ledgers, bank files, emails, messaging, systems, with hashes and chain of custody"]
    C --> D["Data analytics: vendor, payment, tender and fee screens"]
    D --> E["Targeted document review and interviews"]
    E --> F["Funds tracing and beneficial ownership mapping across jurisdictions"]
    F --> G["Quantify: payments, ill-gotten profits, losses, recoveries"]
    G --> H["Report: facts, assumptions, limitations, alternative explanations"]
    H --> I["Remediation: controls, discipline, disclosure and recovery actions"]
```

#### Worked example 2: decomposing an overcharge (hypothetical, Petrobras-style)

A contract has an engineer's estimate of R$1,000 million. The cartel-influenced award is R$1,150 million. A later competitive rebid for the same scope produces R$1,060 million.

$$\text{Overcharge}=\frac{1{,}150-1{,}060}{1{,}060}=8.49\%$$

Total overcharge is $1{,}150-1{,}060=90$ million. If kickbacks equal 3% of the awarded value, that is $0.03\times1{,}150=34.5$ million. The remaining $90-34.5=55.5$ million is attributable to the cartel's excess margin or inefficiency.

**Reading the result.** The competitive rebid is an imperfect benchmark (scope, timing and market conditions change), so present a range and state the assumption. The decomposition shows that a kickback share of a few percent can sit inside a much larger overpricing figure.

#### Worked example 3: bid-rotation screen (hypothetical)

Four firms bid on four tenders (values in R$ millions).

| Tender | Winner | Lowest | Second lowest | Relative distance (RD) |
| --- | --- | --- | --- | --- |
| T1 | A | 100.0 | 100.4 | 0.40% |
| T2 | B | 200.0 | 200.6 | 0.30% |
| T3 | C | 150.0 | 150.5 | 0.33% |
| T4 | D | 80.0 | 80.3 | 0.38% |

$$\text{RD}=\frac{b_{(2)}-b_{(1)}}{b_{(1)}}$$

The average RD is about 0.35%, and each of the four firms wins once. Independent competition among unrelated firms typically produces wider gaps between the lowest and second-lowest bids. [Inference] The benchmark depends on the market, so calibrate against tenders where collusion is not suspected. Rotation plus tight spreads is a classic screen for bid rigging that then points to documents and communications, not a conclusion.

#### Worked example 4: disgorgement-style profit calculation (hypothetical)

A company won contracts worth $500 million after paying bribes, with a net profit margin of 12\%. Net profit is $500\times12\%=60$ million. Prejudgment interest at 4\% for three years is $60\times(1.04^3-1)=60\times0.1249=7.49$ million.

$$\text{Disgorgement}\approx60+7.49=\$67.49\text{ million}$$

Actual agency calculations depend on which costs are deductible, the period, the interest rate and negotiation. Disclose each assumption and show sensitivities.

#### Screening queries (illustrative)

Adapt to the entity's schema and test on known cases first.

```sql
-- 1. Intermediary payments with weak support or higher-risk bank locations
SELECT v.vendor_id, v.vendor_name, v.vendor_type, v.bank_country,
       COUNT(*)            AS payments,
       SUM(p.amount_usd)   AS total_paid_usd,
       SUM(CASE WHEN c.deliverable_evidence = 0 THEN 1 ELSE 0 END) AS payments_without_deliverables
FROM payments p
JOIN vendors v   ON v.vendor_id = p.vendor_id
JOIN contracts c ON c.contract_id = p.contract_id
WHERE v.vendor_type IN ('CONSULTANT', 'AGENT', 'INTERMEDIARY')
  AND (v.bank_country IN (SELECT country FROM high_risk_countries)
       OR c.deliverable_evidence = 0)
GROUP BY v.vendor_id, v.vendor_name, v.vendor_type, v.bank_country
HAVING SUM(p.amount_usd) > 100000
ORDER BY total_paid_usd DESC;
```

```sql
-- 2. Tender screen: gap between the two lowest bids and winner rotation
WITH ranked AS (
  SELECT tender_id, bidder_id, bid_amount,
         ROW_NUMBER() OVER (PARTITION BY tender_id ORDER BY bid_amount) AS rn
  FROM bids
),
gaps AS (
  SELECT tender_id,
         MAX(CASE WHEN rn = 1 THEN bid_amount END) AS low_bid,
         MAX(CASE WHEN rn = 2 THEN bid_amount END) AS second_bid
  FROM ranked
  GROUP BY tender_id
)
SELECT tender_id, low_bid, second_bid,
       (second_bid - low_bid) / low_bid AS relative_distance
FROM gaps
WHERE (second_bid - low_bid) / low_bid < 0.005
ORDER BY relative_distance;
```

The 0.5% cutoff and the high-risk country list are screening choices, not legal tests. Document the rationale and false-positive rates.

#### Evidence sources

| Source | Why it matters |
| --- | --- |
| ERP vendor master, payment runs, approvals | Identify intermediaries and overrides |
| Tender files, bids, award memos, change orders | Reconstruct pricing and rotation |
| Bank statements and wire records (all jurisdictions) | Trace payments to end recipients |
| Corporate registries and beneficial ownership records | Map shells and nominees |
| Email, chat and messaging systems | Show knowledge and intent |
| Board and audit committee minutes | Test oversight claims |
| Regulatory filings and settlement documents | Establish admitted facts |
| Company provisions and disclosures | Show when management concluded a loss was probable |
| Mutual legal assistance and leniency-agreement materials | Require careful provenance review (see the Brazilian annulments) |

---

### Accounting and Disclosure Consequences

- **Loss contingencies.** Under US GAAP (ASC 450) and IFRS (IAS 37), a company recognizes a liability when a loss is probable and estimable. Siemens' ~€1 billion accrual in fiscal 2008 shows how negotiations can trigger recognition before a final settlement. A reviewer tests the timing, the range and whether later adjustments were consistent with the facts known at each date.
- **Asset valuation and impairment.** Capitalized costs inflated by kickbacks can overstate PP&E. Test for impairment indicators and for whether costs were "necessary and directly attributable" to the asset.
- **Internal control reporting.** Petrobras' admitted failure to keep accurate records and the false SOX 302 certifications illustrate how corruption becomes a financial reporting and certification issue.
- **Related-party and counterparty disclosure.** SPV transfers presented as investments require scrutiny of counterparty existence, ownership and purpose.
- **Settlement accounting.** Net cash effects can differ from headline figures because of credits among authorities and offsets against class action payments.

---

### Cross-Case Red Flags

| Red flag | Where it appeared |
| --- | --- |
| Consultants or agents with vague scopes and success-based or round-sum fees | Siemens |
| Cash desks, off-book accounts, liability reserves used for payouts | Siemens |
| Stable group of bidders winning in rotation; tight bid spreads | Petrobras |
| Costs rising through change orders after award | Petrobras |
| Dedicated internal unit or system for off-books payments | Odebrecht (Petrobras matter) |
| Unusually high financing or underwriting fees | 1MDB |
| Proceeds sent to entities with names resembling legitimate partners | 1MDB |
| Transfers to personal accounts of officials, relatives or nominees | 1MDB |
| Compliance flags raised and then overridden or not escalated | 1MDB (alleged in the Goldman resolution context) |
| Subsidiaries in high-risk countries with autonomy and little oversight | Siemens |

---

**Key Points**

- The three matters show three corruption models: corporate bribery (Siemens), a contractor cartel with an SOE (Petrobras) and sovereign fund looting facilitated through a bank (1MDB).
- The accounting provisions let authorities charge companies even when proof of the underlying bribe is difficult, so *record accuracy and control design* are central.
- Siemens pleaded guilty to internal controls and books-and-records violations, with total worldwide payments over $1.6 billion, and Petrobras' US resolution of $1.78 billion rested on books-and-records and internal-controls charges. [justice](https://www.justice.gov/opa/pr/2008/December/08-crm-1105.html)
- 1MDB shows how fee anomalies, entity-name resemblance and cross-border tracing drive an investigation, and how outcomes differ for companies, bankers and a former prime minister.
- Brazilian prosecutions have been undermined by evidence-provenance rulings, so *chain of custody and lawful cross-border sharing* are as important as the analysis.
- Annulled convictions and dismissed indictments are not acquittals, and settlement amounts are not audited losses. Label every figure by type and date.
- US FCPA enforcement has tapered under 2025–2026 policy but limitation periods outlast administrations, and non-US enforcement and private litigation continue.

**Conclusion**

Siemens, Petrobras and 1MDB give a forensic accountant a complete set of fact patterns: how value is extracted, how it is disguised in the books, how it is tracked across borders, and how it is resolved in law. The common thread is that records can be made to look normal while control design fails. A reliable engagement therefore pairs analytics (vendor, tender, fee and funds-flow screens) with strict evidence handling, independent corroboration and careful wording about what has been alleged, admitted, adjudicated or annulled.

**Next Steps**

- Read the primary resolution documents: the 2008 DOJ and SEC Siemens releases, the 2018 Petrobras NPA and SEC order, and the 2020 Goldman DPA and statement of facts.
- Build a reusable intermediary-payment screen and a tender-rotation screen, and test them on public datasets.
- Practice a multi-jurisdiction tracing schedule with source, hop, date, currency and legal basis for every transfer.
- Check the latest dockets before citing status: Najib's Court of Appeal proceedings, Goldman's shareholder settlement approval and arbitration, Jho Low's status and the Brazilian Supreme Court annulments.

**Related Topics**

- FCPA enforcement policy, declinations and corporate self-disclosure
- Third-party due diligence and agent management
- Bid rigging and procurement fraud analytics
- Beneficial ownership and shell-company investigations
- Asset tracing and recovery (civil forfeiture, mutual legal assistance)
- Compliance monitorships and remediation testing
- Loss contingency accounting for investigations and settlements
- Whistleblower and leniency programs
- Politically exposed persons and bank AML failures
- Digital forensics and chain of custody in cross-border investigations