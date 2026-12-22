## Contract Law, Liability Allocation and Force Majeure


A tiered supply chain is a chain of bilateral contracts. An OEM contracts with a Tier 1 supplier, the Tier 1 contracts with Tier 2 suppliers, and so on down to raw-material producers. Each contract is a separate legal relationship with its own price, remedies, liability ceiling and excuse provisions. When a disruption or defect travels through the chain, the commercial loss travels with it. Whether it can be recovered depends on how closely the contracts line up. This reference covers the contract-law foundations, the mechanisms that allocate liability, force majeure and related excuse doctrines, and how mismatches between tiers create unrecoverable "liability gaps".

**Key Points**

- Supply chains are held together by privity of contract. Only parties to a contract can enforce it, so a buyer usually cannot sue a sub-tier supplier in contract.
- Liability allocation uses a toolkit: warranties, indemnities, caps, exclusions, liquidated damages, insurance, credit support and set-off. Its quality is judged by consistency across tiers, not by any single clause.
- Force majeure is a creature of contract in common-law systems and of statute plus contract in civil-law systems. It is construed according to its wording, so drafting precision decides outcomes.
- The most damaging failure mode in a multi-tier chain is mismatch. A sub-tier supplier is excused by its force majeure clause while the Tier 1 supplier, whose clause is narrower, still owes liquidated damages to the OEM.
- Cost increases, such as tariffs, raw-material prices and freight rates, are generally not force majeure unless the clause says so. Price-adjustment and hardship clauses address that risk instead.

**Note**: This is an educational technical reference, not legal advice. Outcomes depend on governing law, exact wording and facts, and behavior may vary by jurisdiction. Contracts should be reviewed by qualified counsel.

### Tiered Supply Chains as Chains of Bilateral Contracts

**Privity of contract** is the doctrine that contractual rights and duties bind only the parties to the contract. In a tiered structure it has three consequences:

1. The OEM's contractual claim for defective or late goods runs only against its direct supplier (Tier 1).
2. The Tier 1 supplier can pass the loss upstream only to the extent its contract with Tier 2 allows.
3. Where no contractual route exists, the OEM must rely on tort, statute or product-liability regimes. These are often narrower, and in many jurisdictions the economic loss rule restricts recovery of purely financial loss in negligence.

Parties close the privity gap with contractual devices:

- **Flow-down clauses** oblige each supplier to impose specified terms (quality, IP, recall cooperation, audit, compliance) on its own suppliers.
- **Assignment of warranties or third-party beneficiary rights** let a buyer enforce a sub-tier supplier's promises directly. Examples are the Contracts (Rights of Third Parties) Act 1999 in England and Wales and third-party beneficiary doctrine in US states.
- **Direct or tripartite agreements** are used for directed-buy components, where the OEM nominates the sub-tier source.
- **Step-in and tooling-access rights** let the buyer take over production or access tooling and designs on supplier failure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-labelledby="t1" font-family="Arial, Helvetica, sans-serif">
<title id="t1">Tiered Contract Chain and Liability Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a237e">Tiered Contract Chain and Liability Flow (svg_diagram)</text>
<rect x="120" y="50" width="200" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="220" y="80" text-anchor="middle" font-size="14" fill="#0d47a1">OEM (Buyer)</text>
<rect x="120" y="140" width="200" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="220" y="170" text-anchor="middle" font-size="14" fill="#1b5e20">Tier 1 Supplier</text>
<rect x="120" y="230" width="200" height="50" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="220" y="260" text-anchor="middle" font-size="14" fill="#e65100">Tier 2 Supplier</text>
<rect x="120" y="320" width="200" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="220" y="350" text-anchor="middle" font-size="14" fill="#4a148c">Tier 3 / Raw Materials</text>
<line x1="220" y1="100" x2="220" y2="140" stroke="#37474f" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="220" y1="190" x2="220" y2="230" stroke="#37474f" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="220" y1="280" x2="220" y2="320" stroke="#37474f" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="232" y="125" font-size="11" fill="#37474f">Supply Agreement A</text>
<text x="232" y="215" font-size="11" fill="#37474f">Supply Agreement B</text>
<text x="232" y="305" font-size="11" fill="#37474f">Supply Agreement C</text>
<path d="M120,75 C40,75 40,255 120,255" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ah)" />
<text x="22" y="165" font-size="11" fill="#c62828" transform="rotate(-90 22 165)" text-anchor="middle">No privity: claim runs via Tier 1</text>
<line x1="320" y1="75" x2="420" y2="75" stroke="#90a4ae" />
<line x1="320" y1="165" x2="420" y2="165" stroke="#90a4ae" />
<line x1="320" y1="255" x2="420" y2="255" stroke="#90a4ae" />
<line x1="320" y1="345" x2="420" y2="345" stroke="#90a4ae" />
<rect x="420" y="50" width="320" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="430" y="72" font-size="11" fill="#263238">Buyer remedies: LDs, line-down charges,</text>
<text x="430" y="88" font-size="11" fill="#263238">recall chargebacks, termination rights</text>
<rect x="420" y="140" width="320" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="430" y="162" font-size="11" fill="#263238">Cap C1, indemnity I1, force majeure clause FM-1</text>
<text x="430" y="178" font-size="11" fill="#263238">Must flow down quality, IP, recall, audit terms</text>
<rect x="420" y="230" width="320" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="430" y="252" font-size="11" fill="#263238">Cap C2, indemnity I2, force majeure clause FM-2</text>
<text x="430" y="268" font-size="11" fill="#263238">Recovery limited by C2 and exclusions</text>
<rect x="420" y="320" width="320" height="50" rx="4" fill="#fafafa" stroke="#b0bec5" />
<text x="430" y="342" font-size="11" fill="#263238">Cap C3, force majeure clause FM-3</text>
<text x="430" y="358" font-size="11" fill="#263238">Commodity and raw-material exposure</text>
<line x1="60" y1="400" x2="110" y2="400" stroke="#37474f" stroke-width="2" />
<text x="120" y="404" font-size="12" fill="#263238">Contractual privity: claims run upstream, supply runs downstream</text>
<line x1="60" y1="425" x2="110" y2="425" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="120" y="429" font-size="12" fill="#263238">No contract: only tort, statute or product-liability routes</text>
</svg>

### Contract Law Foundations

#### Sources of Governing Law

| Regime | Scope | Practical notes |
| --- | --- | --- |
| Common law (England and Wales, most US states, Commonwealth) | Contract formation, breach, remedies, frustration | Strong freedom of contract; clauses are construed by their wording; no general doctrine of force majeure |
| UCC Article 2 (United States) | Sale of goods | State-enacted with variations; adds implied warranties, battle-of-the-forms rules, impracticability (§2-615), adequate assurance (§2-609) |
| CISG (UN Convention on Contracts for the International Sale of Goods, 1980) | International sales between parties in different Contracting States | Applies automatically unless excluded (Art. 6); the UK is not a Contracting State, so parties often exclude it expressly |
| Civil-law codes (e.g., French Code civil, German BGB) | Contract and obligations | Statutory force majeure, good faith, and hardship or imprévision doctrines; more judicial adjustment power |
| UNIDROIT Principles (2016) and PECL | Soft law and model rules | Used when chosen by the parties or as interpretive guidance; contain force majeure and hardship rules |
| Incoterms 2020 (ICC) | Delivery, costs, risk transfer in trade terms | Incorporated by reference; they do not govern title, price, or remedies for breach |

#### Formation and the Battle of the Forms

A contract requires agreement (offer and acceptance), consideration or an equivalent cause, intention to be legally bound, capacity and legality. In supply chains, formation problems arise because a buyer's purchase order terms and a seller's acknowledgement terms routinely conflict:

- Under UCC §2-207, a response that states different terms can still operate as acceptance. Conflicting terms are resolved by statute, and many US courts apply a "knockout rule" that removes conflicting terms and substitutes gap-fillers.
- Under English common law, the "last shot" rule traditionally applied (*Butler Machine Tool v Ex-Cell-O* [1979]), so the party whose terms were last sent without objection prevailed.
- The standard defense is a master agreement with an **order of precedence** clause and an express exclusion of pre-printed terms on later documents.

**Example** (illustrative order-of-precedence clause):

```text
In the event of conflict, the following order of precedence applies:
(1) the Quality Agreement, as to product conformity and change control;
(2) the Master Supply Agreement;
(3) the applicable Schedule or Statement of Work;
(4) the Purchase Order, excluding any pre-printed terms;
(5) the Supplier Code of Conduct.
Terms printed on any acknowledgement, invoice or portal screen are excluded
and have no effect unless signed by an authorized representative of both Parties.
```

Related drafting points:

- **Entire-agreement and no-oral-modification clauses** limit disputes about informal side arrangements. English law enforces such clauses (*Rock Advertising v MWB* [2018] UKSC 24), though US doctrines such as waiver can limit their effect.
- **Implied warranties** under the UCC include merchantability (§2-314) and fitness for a particular purpose (§2-315). Disclaimers must satisfy conspicuousness requirements (§2-316).
- **Good faith** is an express statutory duty under the UCC and in many civil-law systems. English law has no general duty but implies it in some relational contexts.

#### Performance, Breach and Remedies

| Remedy | Description | Source or example |
| --- | --- | --- |
| Expectation damages | Put the innocent party in the position of full performance | Common law; UCC §2-713 (market price), §2-714 |
| Cover | Buyer purchases substitutes and recovers the difference | UCC §2-712 |
| Rejection, cure and revocation | Buyer may reject nonconforming goods; seller may cure within time limits | UCC §§2-601, 2-508, 2-608 |
| Specific performance | Order to deliver; available where goods are unique or "in other proper circumstances" | UCC §2-716 |
| Price reduction and avoidance | Proportionate price cut; termination for fundamental breach | CISG Arts. 50, 49, 25 |
| Suspension and adequate assurance | Demand assurance when insecurity arises; failure to give it within a reasonable time (not exceeding 30 days) is repudiation | UCC §2-609; CISG Art. 71 |
| Liquidated damages (LDs) | Pre-agreed sum for delay or breach | Enforceable if a reasonable forecast (UCC §2-718) or protecting a legitimate interest and not out of all proportion (*Cavendish v Makdessi* [2015] UKSC 67) |

**Damages limits**: Recoverable loss is limited by foreseeability (*Hadley v Baxendale* (1854)), mitigation and causation. Direct versus consequential loss is critical. Production-line stoppage charges, lost profits and recall costs are frequently contested as "indirect" or "consequential". Parties therefore define them expressly in the contract rather than relying on judicial characterization.

### Contract Architecture Across Tiers

A supply relationship is usually governed by a stack of documents, each with a distinct function:

| Document | Function | Typical liability or excuse content |
| --- | --- | --- |
| Master Supply Agreement (MSA) | Commercial terms, term, termination, general risk allocation | Caps, exclusions, indemnities, force majeure, governing law |
| Purchase order, release or call-off | Quantities, delivery dates, price | Delivery schedule that triggers LDs |
| Quality Agreement | Specifications, change control, PPAP/audits, containment | Warranty scope, recall cooperation, cost allocation |
| Logistics or 3PL agreement | Transport, warehousing, customs | Carrier liability limits, Incoterms, inventory loss |
| Tooling and IP agreement | Ownership and access to tools, designs, licenses | Step-in, escrow, release on insolvency |
| Service level agreement (SLA) | On-time-in-full, fill rate, response times | Service credits, termination triggers |
| Supplier Code of Conduct and compliance schedule | Labor, anti-corruption, sanctions, sustainability | Audit rights, remediation, termination for non-compliance |
| Direct or tripartite agreement | Links buyer to sub-tier source | Direct warranty, step-in, notice obligations |
| Credit support | Parent guarantee, standby letter of credit, performance bond | Security for payment of damages |

**Mandatory flow-down topics** are the terms a Tier 1 supplier should push to its own suppliers so that its upstream recourse matches its downstream exposure:

- Product specifications and traceability.
- Recall and field-action cooperation, including cost sharing.
- Audit, inspection and records access.
- Regulatory and sanctions compliance.
- Confidentiality and IP.
- Insurance minimums.
- Business continuity and notification duties.
- Change notification, such as site moves, sub-tier changes and process changes.
- Alignment of force majeure and liability regimes.

### Liability Allocation

#### Allocation Principles

Risk should lie with the party that is best able to (1) prevent it, (2) insure or diversify it, and (3) price it. Commercial negotiation then adds constraints. Risk transfer must be consistent with price: a supplier that accepts uncapped consequential-loss exposure must price it in. A buyer that imposes it on a low-margin sub-tier supplier is effectively unfunded, because the supplier's balance sheet and insurance become the real ceiling.

#### Heads of Liability

| Head | Basis | Notes |
| --- | --- | --- |
| Contractual | Breach of warranty, delivery, service levels | Governed by contract terms and caps |
| Tortious | Negligence, misrepresentation | May bypass privity; economic loss rule often restricts recovery |
| Product liability | Strict liability or statutory regimes | US: Restatement (Third) of Torts: Products Liability (manufacturing, design and warning defects; component sellers liable if the component is itself defective or they substantially participate in integration). EU: Directive (EU) 2024/2853 replaces Directive 85/374/EEC, extends to software and digital manufacturing files, and eases claimants' evidentiary burden. [Unverified: Member State transposition status and application date for products placed on the market after 9 December 2026 should be confirmed] |
| Statutory and regulatory | Customs, sanctions, safety, due diligence laws | Supply-chain due-diligence statutes vary on whether they create civil liability. [Unverified: the scope and timeline of EU Directive 2024/1760 on corporate sustainability due diligence have been subject to legislative amendment; verify current status] |
| Third-party | IP infringement, data protection | Typically addressed by indemnities with carve-outs from caps |

#### Core Allocation Mechanisms

- **Warranties**: Promises about conformity, workmanship, title and compliance. They specify warranty period, remedy (repair, replace, refund) and whether the remedy is exclusive.
- **Indemnities**: A promise to compensate for defined losses, usually third-party claims. Drafting points include defense duty, control of litigation, notice conditions and whether the indemnity extends to the indemnitee's own negligence. Some jurisdictions restrict this, so behavior varies.
- **Limitation of liability**: Financial caps, exclusion of categories of loss (indirect, consequential, lost profit), and time bars.
- **Liquidated damages and service credits**: Pre-agreed delay or performance remedies. They should be a genuine pre-estimate or protect a legitimate interest to avoid penalty challenges.
- **Recall and field-action cost allocation**: Detailed schedules apportion investigation, notification, logistics, replacement and regulatory costs according to fault and root cause.
- **Insurance**: Minimum cover requirements, additional-insured status, waiver of subrogation, and notice of cancellation.
- **Credit support and set-off**: Parent guarantees, bonds, retention of price, and rights to set damages against payments owed.
- **Retention of title**: The seller keeps title until payment. This protects against buyer insolvency but depends on local law for effectiveness.

**Cap design.** A common structure sets the cap as the greater of a fixed sum and a multiple of annual contract value:

$$L_{cap} = \max\left(C_{fixed},\; k \cdot V_{annual}\right)$$

where $C_{fixed}$ is the floor, $k$ is the multiple (for example 0.25 to 2.0 depending on risk profile) and $V_{annual}$ is annual fees or purchases. Parties often add a "super-cap" for specific heads such as data breach or recall, plus uncapped categories.

**Typical carve-outs from caps and exclusions** include death or personal injury caused by negligence, fraud, wilful misconduct, deliberate abandonment, IP infringement indemnities, breach of confidentiality, and sometimes gross negligence. Statutory limits also apply. For example, the UK Unfair Contract Terms Act 1977 prohibits excluding liability for death or personal injury caused by negligence and subjects other exclusions to a reasonableness test. UCC §2-719 permits limitation of remedies but invalidates them if they fail of their essential purpose, and it treats limitation of consequential damages for personal injury in consumer goods as prima facie unconscionable.

#### Risk Transfer in Transit: Incoterms 2020

Incoterms allocate costs and the point at which risk of loss passes. They do not determine title or the consequences of breach.

| Rule | Mode | Risk passes from seller to buyer when |
| --- | --- | --- |
| EXW | Any | Goods placed at the buyer's disposal at the seller's premises (not loaded) |
| FCA | Any | Goods delivered to the buyer's carrier or other named person |
| CPT / CIP | Any | Goods handed to the first carrier (seller pays carriage; CIP also requires insurance, with Institute Cargo Clauses (A) cover) |
| DAP | Any | Goods placed at the buyer's disposal at the named destination, ready for unloading |
| DPU | Any | Goods unloaded at the named destination |
| DDP | Any | Goods at the named destination ready for unloading, import-cleared by the seller |
| FAS | Sea / inland waterway | Goods placed alongside the vessel |
| FOB | Sea / inland waterway | Goods on board the vessel |
| CFR / CIF | Sea / inland waterway | Goods on board the vessel (seller pays freight; CIF also requires insurance, with minimum Institute Cargo Clauses (C) cover) |

**Carrier liability regimes** typically cap compensation far below goods value, which is why cargo insurance matters:

| Regime | Typical limit | Scope |
| --- | --- | --- |
| Hague-Visby Rules | 666.67 SDR per package or 2 SDR per kg gross weight, whichever is higher | Carriage of goods by sea under bill of lading |
| CMR Convention | 8.33 SDR per kg gross weight | International road carriage in contracting states |
| Montreal Convention 1999 | 22 SDR per kg (revised limit) | International air cargo |
| US COGSA 1936 | $500 per package or customary freight unit | Sea carriage to or from US ports |
| Carmack Amendment | Actual loss, subject to permitted released-value limits | US domestic interstate motor carriage |

Limits are revised periodically and depend on the applicable convention version, so current values should be verified before reliance.

#### Insurance Interplay

- **Product liability, general liability and product recall** cover third-party injury, property damage and recall expenses.
- **Contingent business interruption (CBI)** covers loss from damage at a dependent supplier's or customer's site. Many policies require physical damage and limit cover to named dependent properties, so it often does not respond to non-damage events such as a regulatory shutdown. [Inference: some manuscript wordings extend to non-damage triggers; check each policy]
- **War, cyber and communicable-disease exclusions** can leave gaps precisely where force majeure events occur.
- **Contractual alignment**: Insurance minimums and waivers of subrogation should match the allocated risks. Otherwise a contract may place a liability on a party without funding it.

#### Liability Gap Analysis

A **liability gap** is the loss a party must absorb because its downstream exposure exceeds what it can recover upstream:

$$G = L_{down} - R_{up}$$



$$R_{up} = \min\left(L_{recoverable},\; L_{cap,up}\right)$$

Here $L_{down}$ is the loss the Tier 1 supplier owes to the OEM, $L_{recoverable}$ is the part of that loss that is legally recoverable from the sub-tier supplier (after exclusions and excuse provisions), and $L_{cap,up}$ is the sub-tier supplier's cap. Gaps arise from four sources:

1. **Cap mismatch**: the downstream cap is larger than the upstream cap.
2. **Exclusion mismatch**: indirect-loss categories recoverable downstream (such as line-down charges) are excluded upstream.
3. **Excuse mismatch**: the sub-tier supplier is excused by force majeure while the Tier 1 supplier is not.
4. **Time-bar and procedure mismatch**: notice periods or limitation periods are shorter upstream than downstream.

An expected-retained-loss view helps prioritize negotiation:

$$E[C_{ret}] = \sum_{i} p_i \cdot \max\left(0,\; L_i - R_i\right)$$

where $p_i$ is the probability of scenario $i$, $L_i$ its loss and $R_i$ the amount recoverable through contracts and insurance.

### Force Majeure

#### Nature and Legal Basis

**Force majeure** excuses or suspends performance when an event outside a party's control prevents or delays it. The legal basis differs by system:

- **English and most common-law systems**: no general doctrine. Relief exists only if the contract provides it. The clause is construed according to its terms, and the party invoking it bears the burden of proving that the event falls within it and caused the non-performance. The separate doctrine of frustration is a narrow fallback.
- **New York law**: force majeure clauses are narrowly construed, and relief is typically available only for events the clause specifically lists (*Kel Kim Corp v Central Markets*, 70 N.Y.2d 900 (1987)).
- **US UCC**: §2-615 excuses delay or non-delivery where performance has become impracticable through a contingency whose non-occurrence was a basic assumption of the contract. The seller must allocate production and deliveries among customers fairly and reasonably and give notice. §2-616 lets the buyer terminate or accept a reduced quota. Increased cost alone does not generally qualify.
- **Civil-law systems**: statutory rules apply by default. For example, French Code civil Art. 1218 requires an event beyond the debtor's control that could not reasonably have been foreseen at conclusion and whose effects cannot be avoided by appropriate measures. Temporary impediments suspend performance and permanent ones terminate it. Art. 1195 provides separate relief for unforeseeable change of circumstances making performance excessively onerous. German BGB §275 addresses impossibility and §313 addresses disturbance of the basis of the transaction.
- **CISG Art. 79**: a party is exempt from damages if the failure is due to an impediment beyond its control that it could not reasonably have been expected to take into account at conclusion or to avoid or overcome. Exemption lasts only while the impediment exists, notice must be given within a reasonable time, and other remedies (such as avoidance) remain available to the counterparty. If the failure is caused by a third party engaged to perform, the exemption applies only if both the party and the third party would be exempt (Art. 79(2)).

#### Doctrinal Comparison

| Doctrine | Source | Trigger | Effect | Notes |
| --- | --- | --- | --- | --- |
| Contractual force majeure | The clause | Defined events plus reasonable-control standard | As drafted: suspension, time extension, termination | Strictly construed; notice often a condition |
| Frustration | Common law (e.g., *Davis Contractors v Fareham UDC* [1956]) | Supervening event makes performance radically different or illegal | Automatic discharge | Rarely succeeds; increased cost insufficient |
| Commercial impracticability | UCC §2-615; Restatement (Second) of Contracts §261 | Contingency whose non-occurrence was a basic assumption | Excuse for delay or non-delivery; fair allocation; notice | Extreme cost increases may qualify in rare cases |
| Statutory force majeure | Civil-law codes | Unforeseeable, irresistible, beyond control | Suspension or termination | Default rule; clauses can modify |
| Hardship / imprévision | Clause; UNIDROIT Arts. 6.2.1 to 6.2.3; French Art. 1195 | Fundamental alteration of contractual equilibrium | Duty to renegotiate; adaptation or termination by court or by agreement | Does not by itself excuse performance |
| CISG Art. 79 | Treaty | Impediment beyond control, not reasonably foreseeable or avoidable | Exemption from damages only | Notice required; sub-contractor rule |

#### Judicial Interpretation: Signals for Drafting

- *Classic Maritime Inc v Limbungan Makmur Sdn Bhd* [2019] EWCA Civ 1102: where the clause requires the event to cause the failure, "but for" causation is needed. A party that would not have performed anyway cannot rely on the event.
- *MUR Shipping BV v RTI Ltd* [2024] UKSC 18: an obligation to use "reasonable endeavours" to overcome a force majeure event did not require a party to accept non-contractual performance (payment in a different currency under sanctions).
- *Tsakiroglou & Co Ltd v Noblee Thorl GmbH* [1962] AC 93: closure of the Suez Canal did not frustrate a CIF contract because shipping around the Cape was possible, though costlier. Increased cost or inconvenience alone is not enough.
- *Canary Wharf (BP4) T1 Ltd v European Medicines Agency* [2019] EWHC 335 (Ch): frustration was not established by the prospect of Brexit.

These decisions illustrate how outcomes turn on wording and causation. Different courts and arbitral tribunals can reach different results on similar facts.

#### Anatomy of a Well-Drafted Clause

| Element | Design question | Risk if poorly specified |
| --- | --- | --- |
| Trigger events | Enumerated list plus a catch-all? Is the catch-all limited by *ejusdem generis*? | Event falls outside the list; or catch-all is read narrowly |
| Standard | Beyond reasonable control? Unforeseeable? Unavoidable by reasonable measures? | Foreseeable events (known pandemics, recurring weather) denied relief |
| Causation | "Prevented", "hindered" or "delayed"? Sole or contributing cause? | Disputes on whether the event or a pre-existing problem caused the failure |
| Notice | Deadline, form, content, evidence; condition precedent or not? | Relief forfeited for late or defective notice |
| Mitigation | Reasonable or best endeavours? Duty to source alternatives? | Party accused of not trying; or forced into uneconomic efforts |
| Relief | Suspension, time extension, excused LDs, excused damages? | Unclear whether liability is suspended or only delay penalties |
| Payment obligations | Excluded from relief? | Debtors claim excuse for money obligations |
| Duration long-stop | After what period may either party terminate, wholly or partly? | Indefinite suspension with no exit |
| Scarce-supply allocation | How is limited output shared among customers? | Favoritism disputes; competition-law concerns |
| Cost allocation | Who bears costs during the event? | Each party assumes the other will pay |
| Sub-tier events | Is a supplier's own force majeure relief enough? | Mismatch across tiers |
| Recovery plan | Reporting cadence and restart notice | Opaque restart timing |
| Dispute path | Expert determination or escalation for disputes about validity | Prolonged litigation during disruption |

#### Typical Treatment of Event Categories

| Event | Typical treatment | Drafting note |
| --- | --- | --- |
| Natural disasters (earthquake, flood, fire) | Usually listed | Specify "not caused by the party's negligence"; fire at a supplier site is often contested |
| Epidemic or pandemic | Commonly listed after 2020 | Say whether government measures or workforce absence count |
| War, terrorism, embargo, sanctions | Listed | Define sanctions as change in law; address unwinding and alternative performance |
| Strikes and labor disputes | Own workforce excluded; industry-wide or third-party disputes included | Define "own workforce" to include sub-contractor labor |
| Sub-supplier failure | Excluded unless the sub-supplier itself suffers a qualifying event and no alternative source is reasonably available | Central to tier alignment |
| Cyberattack | Contested | Make relief conditional on compliance with agreed security standards |
| Utility, power or telecom outage | Included if not caused by lack of backup | Require reasonable resilience |
| Government action and change in law | Listed | Tariffs and duties are usually pure cost increases and not excused unless expressly stated. [Inference: tribunals rarely treat pure cost increases as force majeure absent explicit wording] |
| Transport disruption (port closure, canal blockage, rerouting) | Subject to alternatives | Cost increase alone is generally not enough (*Tsakiroglou*) |
| Raw-material shortage or price increase | Usually excluded unless caused by a listed event | Use price-adjustment clauses instead |
| Economic downturn, labor shortage | Excluded | Address through hardship or volume flexibility |

#### Decision Flow for Invoking Force Majeure

```mermaid
flowchart TD
    A["Disruption event occurs"] --> B{"Event within FM definition or catch-all?"}
    B -- No --> B1["No contractual excuse: assess frustration, impracticability or hardship"]
    B -- Yes --> C{"Beyond reasonable control and unavoidable?"}
    C -- No --> B1
    C -- Yes --> D{"Causation: event prevents or delays performance?"}
    D -- No --> B1
    D -- Yes --> E{"Notice served within contractual deadline?"}
    E -- No --> F["Relief may be forfeited or reduced"]
    E -- Yes --> G["Mitigation duty: alternate sourcing, allocation, reporting"]
    G --> H{"Duration exceeds long-stop threshold?"}
    H -- No --> I["Suspension plus time extension"]
    H -- Yes --> J["Termination rights or volume reduction"]
```

#### Force Majeure Cascading Across Tiers

When an event hits a sub-tier supplier, each upstream and downstream contract is tested independently. Each party must serve notice under its own clause and test whether its own relief conditions are satisfied.

```mermaid
sequenceDiagram
    participant T3 as Tier 3 Supplier
    participant T2 as Tier 2 Supplier
    participant T1 as Tier 1 Supplier
    participant OEM as OEM
    T3->>T2: Event notice under FM-3
    T2->>T1: FM notice under FM-2 within deadline
    T1->>T1: Test own FM-1 clause for sub-tier relief conditions
    T1->>OEM: FM or delay notice with mitigation plan
    OEM->>T1: Allocation decision, alternate sourcing or directed buy
    T1->>T2: Reservation of rights and evidence request
```

**Alignment practices** reduce mismatch:

- Use the same definition of force majeure, notice periods and long-stop thresholds across tiers.
- Make a Tier 1 supplier's relief for sub-tier failure conditional on (a) the sub-tier supplier itself being excused and (b) no reasonably available alternative source, as CISG Art. 79(2) does by default.
- Require sub-tier suppliers to maintain business continuity plans, safety stock and disclosure of single-source dependencies.
- Reserve buyer rights to qualify alternative sources and to reduce committed volumes during the event.

#### Scarce-Supply Allocation

When a supplier can deliver only part of its output, an **allocation clause** states how supply is divided: pro rata to orders, by historical share, or by priority tiers. Points to address:

- UCC §2-615 requires fair and reasonable allocation but allows including regular customers not under contract.
- **Government-rated orders** can override commercial allocation. For example, under the US Defense Priorities and Allocation System (DPAS), rated orders must generally be accepted and given priority over unrated orders.
- Where competitors share a supplier, exchanges of allocation information can raise competition-law concerns, so information flows should be structured through the supplier.

#### Quantitative Thresholds: Time-to-Survive and Long-Stop Design

**Time-to-survive (TTS)** is the duration a buyer can keep serving demand after a supply disruption. With usable buffer inventory $S$, daily demand $d$ and alternative supply rate $a$ (where $d > a$):

$$TTS = \frac{S}{d - a}$$

If re-sourcing requires qualification lead time $T_{qual}$, the force majeure long-stop $T_{LS}$ (after which the buyer may terminate or re-source) should satisfy:

$$T_{LS} + T_{qual} \le TTS$$

**Example**: A buyer holds $S = 18{,}000$ units, has daily demand $d = 1{,}000$ and no alternative supply ($a = 0$), so $TTS = 18$ days. Qualifying a second foundry takes $T_{qual} = 60$ days. The inequality cannot be satisfied by any positive long-stop. The contract therefore cannot protect the buyer, and the real mitigation lies outside the clause: pre-qualify a second source, increase buffer stock, or secure a right to directed buy.

#### Price-Adjustment and Hardship Mechanisms

Because cost shocks generally fall outside force majeure, supply contracts use separate tools:

- **Indexation clauses** tied to published indices (e.g., metal exchange prices, energy or freight indices).
- **Surcharge and pass-through mechanisms** with caps, collars and review windows.
- **Hardship clauses** (such as the ICC Hardship Clause 2020 or UNIDROIT Principles Arts. 6.2.1 to 6.2.3) that require renegotiation and permit adaptation or termination if the equilibrium is fundamentally altered.
- **Tariff and change-in-law clauses** that state who bears new duties.

The ICC Force Majeure and Hardship Clauses 2020 provide model text, including a rebuttable list of presumed force majeure events, and can be incorporated by reference.

**Example** (illustrative force majeure clause, to be adapted to governing law and commercial context):

```text
1. Force Majeure Event means an event or circumstance beyond the reasonable control of
   the affected Party that prevents or delays performance of its obligations and that
   could not have been prevented or overcome by reasonable measures, including natural
   disaster, epidemic declared by a competent authority, war, terrorism, embargo, change
   in law, and industry-wide labor disputes, but excluding (a) strikes or labor
   disputes limited to the affected Party's or its subcontractors' workforce,
   (b) increases in cost, price or tariffs, (c) shortage of materials or labor unless
   itself caused by a Force Majeure Event, and (d) failure of a subcontractor unless that
   subcontractor is itself affected by a Force Majeure Event and no alternative source is
   reasonably available.
2. The affected Party shall give written notice within five (5) business days of becoming
   aware, describing the event, affected obligations, expected duration and mitigation
   plan, and shall provide updates every seven (7) days.
3. The affected Party shall use reasonable endeavours to mitigate, including sourcing
   from alternative suppliers where commercially reasonable.
4. During the event, the affected Party shall allocate available supply among its
   customers in a fair and reasonable manner and shall not prioritize customers on
   the basis of price alone.
5. Relief is limited to the period of prevention or delay and does not extend to
   payment obligations. The Buyer may reduce committed volumes or procure from
   alternative sources during the event.
6. If a Force Majeure Event continues for more than sixty (60) consecutive days, the
   unaffected Party may terminate the affected Purchase Orders on written notice
   without liability for such termination.
```

### Worked Example: Foundry Fire Across Three Tiers

**Example**

A Tier 2 foundry supplies a casting used by a Tier 1 supplier, which supplies an OEM. A fire at the foundry stops production for 45 days, and no alternative source is qualified.

Contract terms (all figures illustrative):

- **OEM to Tier 1 agreement**: annual value $120M, $C_{fixed} = 20$M, $k = 0.25$, so $L_{cap} = \max(20, 30) = 30$M. LDs of $50,000 per day of late delivery and line-down charges of $40,000 per hour.
- **Tier 1 to Tier 2 agreement**: annual value $24M, $C_{fixed} = 2$M, $k = 0.25$, so $L_{cap,up} = \max(2, 6) = 6$M. Consequential loss is excluded.

Tier 1's downstream exposure:

| Item | Calculation | Amount ($M) |
| --- | --- | --- |
| Delay LDs | 45 days × $50,000 | 2.25 |
| Line-down charges | 36 hours × $40,000 | 1.44 |
| Premium freight and expedite | Estimated | 0.60 |
| Re-sourcing and validation | Estimated | 0.90 |
| **Total $L_{down}$** |  | **5.19** |

**Output**

| Scenario | Contract position | Tier 1 retained loss |
| --- | --- | --- |
| A. Aligned force majeure | Tier 2 is excused for fire. Tier 1's clause excuses sub-tier failure where the sub-supplier is itself excused and no alternative exists, so LDs and line-down charges are excused. Tier 1 absorbs its own mitigation costs. | $1.50M (expedite plus re-sourcing) |
| B. Tier 1 clause excludes sub-supplier failure; Tier 2 excused for fire | Tier 1 owes the full downstream loss and has no recourse because Tier 2 is excused. $G = 5.19 - 0 = 5.19$ | $5.19M |
| C. Tier 2 clause does not cover fire, so Tier 2 is liable; consequential loss excluded | Only direct cover costs ($1.50M) are recoverable, so $R_{up} = \min(1.50, 6) = 1.50$ and $G = 5.19 - 1.50 = 3.69$ | $3.69M |

**Conclusion**: Scenario C shows that an adequate cap does not protect against a gap when the exclusion of consequential loss removes the very heads of loss (LDs and line-down charges) that the downstream contract imposes. Scenario B shows the cost of mismatched force majeure definitions. The remedy is to align cap, exclusion and excuse clauses across tiers, or to obtain business-interruption insurance that responds to the contingent event.

### Dispute Resolution, Evidence and Time Limits

- **Governing law and forum**: Choose law and forum for each contract. Mismatched dispute clauses across tiers cause parallel proceedings and inconsistent outcomes. Arbitration rules with joinder and consolidation powers (for example, the ICC Rules of Arbitration 2021) can help where several related contracts share a dispute.
- **Enforcement**: The New York Convention (1958) supports enforcement of arbitral awards in more than 170 states. The Hague Choice of Court Convention (2005) and the Hague Judgments Convention (2019, in force since 1 September 2023) support enforcement of court judgments between participating states.
- **Escalation and expert determination**: Tiered clauses (operational escalation, executive negotiation, mediation, then arbitration) and expert determination for technical quality disputes accelerate resolution.
- **Continuity during disputes**: A "continue to perform" clause prevents stop-ship leverage when a production line depends on the supply.
- **Evidence**: Preserve production records, force majeure notices, supplier communications, inspection records and traceability data. Causation disputes are won on records.
- **Limitation periods**: A UK simple contract claim generally has a six-year limit (Limitation Act 1980). UCC §2-725 sets four years for sales of goods, which parties may shorten to not less than one year but may not extend. Product liability regimes have their own limits, so downstream and upstream time bars should be aligned.

### Governance and Operating Practice

- **Clause library and playbook**: Standard positions and approved fallbacks for caps, exclusions, force majeure and flow-down by supplier criticality.
- **Tier mapping**: Maintain visibility of critical sub-tier suppliers, single-source parts and directed-buy relationships, with the contractual route to each.
- **Obligation tracking**: Calendar notice deadlines, insurance certificates, audit rights, warranty periods and long-stop dates.
- **Early-warning duties**: Contractual obligation to notify financial distress, site moves, sub-tier changes and capacity constraints.
- **Exercise and review**: Run scenario drills of force majeure events through the contract stack to detect gaps before a real event.
- **Contract analytics**: Tooling can extract clauses and compare terms across tiers. [Inference: extraction accuracy varies and should be validated by legal review]

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Relying on common-law "implied" force majeure | No excuse where no clause exists | Draft an express clause; understand frustration limits |
| Mismatched force majeure across tiers | Unrecoverable loss at the Tier 1 supplier | Align definitions, notice periods and conditions on sub-tier relief |
| Cap and exclusion mismatch | Gap even when the cap is large | Review heads of loss, not only cap amounts |
| Missing or late notice | Relief forfeited | Treat notice as a controlled process with templates and deadlines |
| Treating cost increases as force majeure | Claims fail | Use indexation, tariff and hardship clauses |
| Ignoring insurance triggers | Physical-damage requirements leave gaps | Map contract risks to policy triggers and exclusions |
| Pre-printed terms conflicting with the master agreement | Unclear governing terms | Order of precedence and exclusion of pre-printed terms |
| No exit from prolonged force majeure | Indefinite suspension | Long-stop with termination and volume-reduction rights |
| Inconsistent governing law or forum across tiers | Parallel, inconsistent proceedings | Harmonize dispute clauses; use consolidation provisions |
| Unfunded indemnities | Promise exceeds balance sheet | Require insurance and credit support proportionate to the exposure |

**Conclusion**

Contract law, liability allocation and force majeure work as one system in a tiered supply chain. Contract law fixes who can claim against whom through privity and remedies. Liability allocation determines how much loss each party can recover. Force majeure determines when performance is excused. Their combined effect is visible only when the contracts at every tier are read together, so gap analysis across tiers, aligned definitions and funded risk transfer are the core practical disciplines.

**Related Topics**

- Incoterms 2020 and risk transfer in international trade
- CISG exclusion and governing-law selection strategies
- Warranty, recall and field-action cost allocation in automotive supply chains
- Contingent business interruption and parametric supply chain insurance
- Sanctions, export controls and trade-compliance clauses
- Supply chain due diligence legislation and contractual flow-down
- Hardship, indexation and tariff-adjustment clauses
- Directed-buy and tripartite agreements
- Tooling, IP escrow and step-in rights
- Business continuity requirements and supplier resilience metrics
- International arbitration and multi-contract dispute management
- Product liability regimes (US Restatement, EU Directive (EU) 2024/2853)