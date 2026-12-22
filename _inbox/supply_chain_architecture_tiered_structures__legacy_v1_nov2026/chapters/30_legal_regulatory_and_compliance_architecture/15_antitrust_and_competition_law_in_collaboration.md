## Antitrust and Competition Law in Collaboration


A tiered supply chain depends on cooperation. An OEM (original equipment manufacturer) co-designs with Tier 1 system suppliers, Tier 1 suppliers qualify Tier 2 component makers, competing suppliers pool purchases of scarce inputs, and industry groups set standards and run shared platforms. Each of these arrangements sits on a line between lawful integration and unlawful coordination. Competition law (called antitrust law in the United States) prohibits agreements, concerted practices and exercises of market power that restrict competition. The most severe penalties fall on collusion between competitors, but vertical restraints, information flows, shared platforms, labor-market agreements, minority stakes and joint ventures also attract scrutiny.

The tiered structure makes this harder in four ways:

- **Dual roles.** One firm can be a supplier to its customer and a competitor of that customer, or compete with a peer at one tier while buying from the same Tier 2 source.
- **Shared infrastructure.** Control towers, supplier-risk databases, logistics pools and trade associations let competitors exchange information through a common intermediary (hub-and-spoke).
- **Crisis cooperation.** Shortages, sanctions, pandemics and port closures push firms toward coordination that would otherwise be clearly unlawful.
- **Multi-jurisdiction exposure.** A single supply chain can be subject to US, EU, UK, Chinese and other regimes at once, with different tests and different consequences.

This reference covers the legal foundations, horizontal and vertical collaboration, information exchange, platforms and associations, labor markets, technology collaboration, mergers and minority stakes, cross-border reach, contract architecture, quantitative models, compliance design and a worked example.

**Key Points**

- Competition law treats agreements between competitors most severely. Price fixing, output limits, market or customer allocation, bid rigging and wage fixing are treated as per se illegal in the US and as restrictions "by object" in the EU and UK, with no need to prove market effects.
- Collaboration that is genuinely integrative (a real joint venture, R&D, specialization, or joint purchasing without downstream coordination) is judged by its effects. Safe harbors and block exemptions give legal certainty below market-share thresholds.
- Information exchange is the most common route to liability in legitimate collaborations. The risk depends on what is exchanged (future prices and strategies carry the most risk), how disaggregated it is, how current it is and how concentrated the market is.
- Vertical restraints are usually assessed under a rule of reason, but resale price maintenance, passive-sales bans and some exclusivity and parity terms are high-risk in the EU, the UK and several US states.
- A shared intermediary does not shield its users. Competitors who knowingly use a common platform, consultant or association to coordinate can be liable for the resulting concerted practice, and the facilitator can also be liable.
- Liability is severe and hard to shift by contract. EU fines can reach 10% of worldwide turnover, US criminal fines can reach twice the gain or loss, and US private plaintiffs can recover treble damages with joint and several liability and no right of contribution among co-conspirators.
- Compliance programs, clean-team procedures, counsel-reviewed meeting protocols and fast leniency decisions reduce exposure more reliably than after-the-fact defenses.

**Note**: This is an educational technical reference, not legal advice. Outcomes depend on the jurisdiction, the market definition, the exact conduct and the facts. Competition law is changing quickly, so items marked [Unverified] concern legislative or guidance status that should be confirmed against current official sources, and qualified counsel should review actual arrangements.

### Collaboration Types in Tiered Supply Chains

| Collaboration type | Typical example | Competitive relationship | Principal risk |
| --- | --- | --- | --- |
| Vertical supply agreement | OEM and Tier 1 supply contract with exclusivity or minimum purchase | Non-competitors (unless dual role) | Foreclosure; resale price control; parity or MFN (most-favored-nation) clauses |
| Dual distribution | Tier 1 supplier sells components to the OEM and also competes in the aftermarket | Vertical plus horizontal | Information flow from supplier to competing customer |
| Joint purchasing | Several Tier 1 suppliers buy a scarce input through a buying group | Horizontal (buyers) | Buyer-power effects; spillover into downstream markets |
| Joint production or specialization | Two component makers share a plant or split product lines | Horizontal | Output limits; market allocation; common cost spillover |
| R&D collaboration | Joint development of a new battery chemistry | Horizontal or vertical | Foreclosure of innovation; sharing of future product plans |
| Standardization and certification | Industry connector standard; sustainability certification | Horizontal | Exclusion of rivals; coordination on features or price |
| Information-sharing platform | Supplier-risk database; control tower; benchmarking club | Horizontal via hub | Exchange of sensitive data; hub-and-spoke |
| Crisis coordination | Allocation of a scarce material among competing manufacturers | Horizontal | Output restriction; customer allocation beyond what the crisis needs |
| Sustainability and due-diligence initiatives | Common supplier audits, supplier codes, joint boycott of non-compliant sources | Horizontal | Collective refusal to deal; coordination on non-price parameters |
| Technology licensing and pools | Patent pool for a communications standard; data licensing | Vertical or horizontal | Grant-back, no-challenge and royalty coordination terms |
| Joint venture and minority stake | Cross-shareholding among suppliers | Structural | Merger control; reduced independence; information leakage |
| Labor-market arrangements | No-poach clauses between customer and supplier or among suppliers | Horizontal for labor | Wage fixing and no-poach as hardcore restrictions |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 490" width="780" height="490" role="img" aria-labelledby="ct1" font-family="Arial, Helvetica, sans-serif">
<title id="ct1">Collaboration Channels and Antitrust Exposure Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="780" height="490" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a237e">Collaboration Channels and Antitrust Exposure Across Tiers (svg_diagram)</text>
<rect x="310" y="50" width="160" height="44" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="390" y="77" text-anchor="middle" font-size="14" fill="#0d47a1">OEM (Buyer)</text>
<rect x="100" y="150" width="140" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="170" y="177" text-anchor="middle" font-size="13" fill="#1b5e20">Tier 1 Supplier A</text>
<rect x="320" y="150" width="140" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="390" y="177" text-anchor="middle" font-size="13" fill="#1b5e20">Tier 1 Supplier B</text>
<rect x="540" y="150" width="140" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="610" y="177" text-anchor="middle" font-size="13" fill="#1b5e20">Tier 1 Supplier C</text>
<rect x="210" y="270" width="140" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="280" y="297" text-anchor="middle" font-size="13" fill="#e65100">Tier 2 Supplier X</text>
<rect x="430" y="270" width="140" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="500" y="297" text-anchor="middle" font-size="13" fill="#e65100">Tier 2 Supplier Y</text>
<line x1="390" y1="94" x2="170" y2="150" stroke="#37474f" stroke-width="2" />
<line x1="390" y1="94" x2="390" y2="150" stroke="#37474f" stroke-width="2" />
<line x1="390" y1="94" x2="610" y2="150" stroke="#37474f" stroke-width="2" />
<line x1="170" y1="194" x2="280" y2="270" stroke="#37474f" stroke-width="2" />
<line x1="390" y1="194" x2="280" y2="270" stroke="#37474f" stroke-width="2" />
<line x1="390" y1="194" x2="500" y2="270" stroke="#37474f" stroke-width="2" />
<line x1="610" y1="194" x2="500" y2="270" stroke="#37474f" stroke-width="2" />
<text x="20" y="122" font-size="11" fill="#37474f">Vertical: supply terms, exclusivity, MFN</text>
<line x1="240" y1="172" x2="320" y2="172" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<line x1="460" y1="172" x2="540" y2="172" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<line x1="350" y1="292" x2="430" y2="292" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="280" y="166" text-anchor="middle" font-size="10" fill="#c62828">competitors</text>
<text x="500" y="166" text-anchor="middle" font-size="10" fill="#c62828">competitors</text>
<text x="390" y="286" text-anchor="middle" font-size="10" fill="#c62828">competitors</text>
<rect x="250" y="380" width="280" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="390" y="402" text-anchor="middle" font-size="13" fill="#bf360c">Shared platform / trade association</text>
<text x="390" y="420" text-anchor="middle" font-size="11" fill="#bf360c">benchmarking, risk data, standards, consortium</text>
<line x1="320" y1="380" x2="280" y2="314" stroke="#ef6c00" stroke-width="2" stroke-dasharray="3,3" />
<line x1="460" y1="380" x2="500" y2="314" stroke="#ef6c00" stroke-width="2" stroke-dasharray="3,3" />
<path d="M250,405 C40,405 40,172 100,172" fill="none" stroke="#ef6c00" stroke-width="2" stroke-dasharray="3,3" />
<path d="M530,405 C740,405 740,172 680,172" fill="none" stroke="#ef6c00" stroke-width="2" stroke-dasharray="3,3" />
<line x1="40" y1="448" x2="90" y2="448" stroke="#37474f" stroke-width="2" />
<text x="100" y="452" font-size="12" fill="#263238">Vertical agreements: usually effects-based, with block exemptions below share caps</text>
<line x1="40" y1="468" x2="90" y2="468" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="100" y="472" font-size="12" fill="#263238">Horizontal links: strictest scrutiny; hardcore restrictions carry severe penalties</text>
<line x1="430" y1="448" x2="480" y2="448" stroke="#ef6c00" stroke-width="2" stroke-dasharray="3,3" />
<text x="490" y="452" font-size="12" fill="#263238">Hub-and-spoke conduit</text>
</svg>

### Legal Foundations

#### Principal Regimes

| Jurisdiction | Main instruments | Features relevant to collaboration |
| --- | --- | --- |
| United States | Sherman Act §1 (agreements in restraint of trade) and §2 (monopolization); Clayton Act §7 (mergers), §8 (interlocking directorates) and §4 (private damages); FTC Act §5; Robinson-Patman Act (price discrimination) | Per se and rule-of-reason tracks; criminal enforcement of hardcore cartels; treble damages; state antitrust laws and state attorneys general |
| European Union | Articles 101 and 102 TFEU; Regulation 1/2003; Merger Regulation 139/2004; block exemption regulations and guidelines; national laws | Object versus effect analysis; block exemptions; fines up to 10% of worldwide turnover; parent liability; private damages under Directive 2014/104/EU |
| United Kingdom | Competition Act 1998 (Chapter I and Chapter II prohibitions); Enterprise Act 2002 (cartel offense, markets regime, mergers) | CMA enforcement; fines up to 10% of worldwide turnover; criminal cartel offense for individuals; director disqualification; UK block exemption orders for vertical, R&D and specialization agreements |
| China | Anti-Monopoly Law (amended 2022) | Monopoly-agreement prohibition extends to organizing or substantially assisting others to reach such agreements; vertical safe harbor by market share; enforcement by SAMR |
| India | Competition Act 2002 (amended 2023) | Hub-and-spoke participation can be caught even for firms that are not direct competitors; penalties can be based on global turnover; settlement and commitment procedures |
| Japan, Korea, Brazil, Australia, Canada | Antimonopoly Act; Monopoly Regulation and Fair Trade Act; Law 12,529/2011; Competition and Consumer Act 2010; Competition Act | Cartel regimes with fines and in several cases criminal sanctions; wage-fixing and no-poach criminalization in Canada; concerted-practice prohibition in Australia |

#### Analytical Frameworks

| Concept | United States | European Union and United Kingdom |
| --- | --- | --- |
| Agreement requirement | Concerted action, shown by direct or circumstantial evidence; parallel conduct alone is not enough (*Bell Atlantic v. Twombly*, 550 U.S. 544 (2007)) | Agreement or concerted practice, which can be a single meeting or a one-way disclosure accepted without objection (*T-Mobile Netherlands*, C-8/08) |
| Per se versus rule of reason | Per se for naked price fixing, output limits, market allocation and bid rigging; rule of reason for most other restraints | Restrictions by object (no effects analysis needed, *Cartes Bancaires*, C-67/13 P) versus by effect |
| Single entity | Parent and wholly owned subsidiary are a single entity (*Copperweld*, 467 U.S. 752 (1984)); a joint venture's members can still be separate actors when it is a vehicle for their independent interests (*American Needle v. NFL*, 560 U.S. 183 (2010)) | Economic-unit doctrine; parent liability for subsidiary conduct (*Akzo Nobel*, C-97/08 P) |
| Joint venture core activities | Pricing within a legitimate integrated venture is judged under the rule of reason (*Texaco v. Dagher*, 547 U.S. 1 (2006)) | Full-function joint ventures fall under merger control; non-full-function joint ventures under Article 101 |
| Ancillary restraints | Restraint must be reasonably necessary to a legitimate collaboration | Restraint must be directly related and necessary to the main operation (Commission Notice on ancillary restraints) |
| Efficiencies | Cognizable procompetitive justifications weighed under rule of reason | Article 101(3): efficiencies, fair share to consumers, indispensability, no elimination of competition |
| Hub-and-spoke | A rim agreement among the spokes, in addition to the hub-to-spoke agreements, is needed (*Toys "R" Us v. FTC*, 221 F.3d 928 (7th Cir. 2000)); the *Apple* e-books case (791 F.3d 290 (2d Cir. 2015)) treated a hub's orchestration of a horizontal conspiracy as a per se violation | Knowing receipt of competitor information through an intermediary can create a concerted practice (*Eturas*, C-74/14); a consultant or facilitator can be liable (*AC-Treuhand*, C-194/14 P) |
| Extraterritorial reach | Foreign Trade Antitrust Improvements Act limits reach to conduct with a direct, substantial and reasonably foreseeable effect on US commerce | Qualified-effects test (*Intel*, C-413/14 P); implementation test for conduct implemented in the EU |

#### Consequences and Exposure

| Exposure | Description |
| --- | --- |
| Criminal (US) | Corporate fines up to the greater of $100 million or twice the gain or loss (18 U.S.C. §3571(d)); individuals face fines up to $1 million and up to 10 years in prison for Sherman Act §1 violations |
| Administrative fines (EU, UK) | Up to 10% of total worldwide turnover of the undertaking in the preceding business year; the parent company can be liable alongside the subsidiary |
| Private damages (US) | Treble damages and attorney's fees (Clayton Act §4); joint and several liability among co-conspirators; no contribution among them (*Texas Industries v. Radcliff Materials*, 451 U.S. 630 (1981)); leniency applicants who cooperate can be limited to actual damages under ACPERA |
| Private damages (EU) | Right to full compensation (*Courage v. Crehan*, C-453/99); Directive 2014/104/EU provides joint and several liability, a rebuttable presumption that cartels cause harm, a minimum five-year limitation period, and contribution rights among infringers |
| Individual sanctions | Imprisonment in the US and, for the cartel offense, the UK; director disqualification in the UK; individual fines in several jurisdictions |
| Nullity and unenforceability | Infringing contractual provisions are void under Article 101(2) TFEU and may be unenforceable under US law; parties lose the ability to rely on them |
| Collateral consequences | Debarment from public contracts; follow-on suits; reputational harm; customer termination rights; disclosure obligations |

**Fine calculation (EU).** The Commission's fining guidelines (2006) compute a basic amount from the value of sales affected by the infringement:

$$F_{basic} = v \cdot g \cdot y + v \cdot e$$

where $v$ is the value of the relevant sales in the last full year of participation, $g$ is the gravity percentage (up to 30%, typically 15% to 20% for hardcore cartels), $y$ is the number of years of participation, and $e$ is an additional "entry fee" amount (15% to 25% for hardcore cartels). The final fine is adjusted for aggravating and mitigating circumstances and capped by the statutory limit:

$$F \le 0.10 \cdot T$$

where $T$ is the total worldwide turnover of the undertaking in the preceding business year.

**Leniency.** Most regimes reward the first participant to report a cartel and cooperate. The EU Leniency Notice (2006), the US DOJ Leniency Policy and the UK CMA leniency program grant immunity from fines, or reductions, depending on the order and value of cooperation. Because only the first applicant normally obtains full immunity, internal detection and a rapid decision process have direct financial value.

#### Recent Developments

- The European Commission adopted a revised Technology Transfer Block Exemption Regulation, Regulation (EU) 2026/877, on 16 April 2026, replacing the 2014 regime, and it has applied since 1 May 2026 together with new accompanying guidelines. [cuatrecasas](https://www.cuatrecasas.com/en/spain/competition-eu-law/art/technology-transfer-agreements)
- The new regulation applies until 30 April 2038, and agreements that qualified under the 2014 rules but do not meet the new ones keep protection only until 30 April 2027. [ssw](https://ssw.solutions/en/?p=43492)
- The 20% market-share ceiling for competing parties and the 30% ceiling for non-competing parties were retained, as were the excluded restrictions on exclusive grant-backs and no-challenge clauses. [jdsupra](https://www.jdsupra.com/legalnews/future-proofing-your-licenses-key-4187010/)
- The new framework introduces a dedicated analytical framework for data licensing agreements, gives detailed guidance on licensing negotiation groups, and addresses the safe harbor for technology pools. [concurrences](https://www.concurrences.com/en/bulletin/news-issues/april-2026/the-eu-commission-adopts-a-revised-technology-transfer-block-exemption)
- Changes to UK law affecting technology transfer agreements also took effect on 1 May 2026. [Unverified: confirm the content of the UK changes before relying on them] [lewissilkin](https://www.lewissilkin.com/passle/102mvut)
- The US agencies withdrew their 2000 Antitrust Guidelines for Collaborations Among Competitors in 2024 without issuing a replacement. On 23 February 2026 the DOJ and FTC announced a joint public inquiry on potential new guidance about competitor collaborations. The inquiry sought input on algorithmic pricing, data and information sharing, AI and technological collaboration, labor-market coordination and joint licensing. As of mid-2026 reporting, no timeline for issuing the new guidance had been announced. [Unverified: confirm whether new US guidance has since been issued] [doj ftc seek public comment on restoring guidelines governing competitor collaborations +3](https://webiis08.mondaq.com/unitedstates/antitrust-eu-competition/1753352/doj-ftc-seek-public-comment-on-restoring-guidelines-governing-competitor-collaborations)
- The previous US healthcare information-exchange safety zones were withdrawn in 2023, so numerical US safe harbors for information exchange should not be assumed. [Unverified: confirm any replacement guidance]

#### Decision Flow for Assessing a Proposed Collaboration

```mermaid
flowchart TD
    A["Proposed collaboration or exchange"] --> B{"Parties are actual or potential competitors?"}
    B -- "Yes" --> C{"Includes hardcore terms: prices, output, allocation, bids, wages, future pricing intentions?"}
    C -- "Yes" --> D["Stop: likely per se or by-object infringement. Redesign or abandon"]
    C -- "No" --> E{"Inside a safe harbour or block exemption?"}
    E -- "Yes" --> F["Proceed with written conditions, firewalls and periodic share checks"]
    E -- "No" --> G{"Integration or efficiency genuine, and each restraint necessary?"}
    G -- "No" --> H["Narrow scope or drop ancillary restraints"]
    G -- "Yes" --> I["Full effects analysis: shares, concentration, spillover, foreclosure, counsel sign-off"]
    B -- "No" --> J{"Vertical hardcore: resale price, passive sales ban, parity or exclusivity beyond limits?"}
    J -- "Yes" --> K["Remove or justify restriction. High risk"]
    J -- "No" --> L{"Either party above 30 percent share or dominant?"}
    L -- "Yes" --> M["Individual assessment: foreclosure and abuse analysis"]
    L -- "No" --> N["Proceed with standard vertical terms and record rationale"]
```

### Horizontal Collaboration

#### Hardcore Restrictions Between Competitors

| Restriction | Examples in supply chains | Typical treatment |
| --- | --- | --- |
| Price fixing | Agreeing surcharges, discounts, price formulas or pass-through of tariffs and freight costs | Per se (US); by object (EU and UK) |
| Output and capacity limits | Agreeing to cut production, withhold capacity or "allocate" shortages beyond a crisis need | Per se or by object |
| Market, customer or territory allocation | Dividing OEM customers, regions or product lines among Tier 1 suppliers | Per se or by object |
| Bid rigging | Coordinating quotes to an OEM request for quotation (RFQ) | Per se or by object; also a criminal priority in many jurisdictions |
| Group boycott or collective refusal to deal | Suppliers jointly refusing to supply a new entrant or a customer; buyers jointly excluding a supplier | Per se in some US contexts; by object in the EU when aimed at excluding rivals |
| Exchange of future prices, output or strategic plans | Sharing planned price increases or capacity decisions | By object in the EU; potentially a Sherman §1 agreement in the US |
| Wage fixing and no-poach | Agreeing not to hire each other's engineers or to cap pay | Per se or by object; criminal prosecution in some jurisdictions |
| Collective resale price control | Industry-level price lists or recommended price coordination | Restriction by object |

**Legitimate collaboration versus a cartel.** A restriction is more likely to be treated as lawful when it is reasonably necessary to a genuine integration of resources (shared assets, shared risk or new capabilities), is no broader than needed, and leaves the parties competing independently on parameters outside the collaboration. A restriction that merely suppresses rivalry between parties is treated as a cartel, whatever it is called.

#### Research and Development

R&D collaboration is generally procompetitive. It spreads cost and risk, speeds up innovation and can bring new products to market. Risks arise where the parties are competitors in innovation, where results are not accessible, where the parties restrict independent R&D, or where the collaboration spills into product pricing or output.

- **EU.** The R&D Block Exemption Regulation (Regulation (EU) 2023/1066) exempts qualifying agreements where the parties' combined market share on the relevant market does not exceed a threshold (25% for competitors), for the R&D period and a limited period afterward, with conditions on access to results and exclusion of hardcore restrictions. The 2023 Horizontal Guidelines explain the analysis outside the exemption.
- **US.** The National Cooperative Research and Production Act (NCRPA, 15 U.S.C. §§4301 to 4306) provides that qualifying joint R&D and production ventures are judged under the rule of reason. A venture that files a notification gains protection from treble damages in later private suits. [Unverified: confirm the current notification requirements and scope of the damages limitation]
- **Design rules.** Define the field of collaboration precisely, grant each party access to results, keep the parties free to pursue independent R&D, avoid agreements on product prices, output or customers, and firewall competitively sensitive downstream data.

#### Production, Specialization and Subcontracting

Joint production and specialization agreements (one party stops making product A and buys from the other, or both produce through a shared plant) can produce efficiencies but may restrict output or lead to customer allocation.

- **EU.** The Specialisation Block Exemption Regulation (Regulation (EU) 2023/1067) applies below a combined 20% market share. The 2023 Horizontal Guidelines address production agreements in detail, including the risk that shared costs reduce independent price competition.
- **Common cost risk.** If the jointly produced component makes up a large share of the final product's variable cost, coordination on the component can facilitate coordination on the final product price. A common-cost ratio is a useful screening measure:

$$\kappa = \frac{C_{joint}}{C_{unit}}$$

where $C_{joint}$ is the unit cost of the jointly purchased or produced input and $C_{unit}$ is the total variable cost per unit of the downstream product. Higher values of $\kappa$ increase the chance of spillover coordination. [Inference: no fixed legal threshold exists, and regulators assess this case by case.]

- **Subcontracting.** Vertical subcontracting between non-competitors is typically assessed under the vertical rules. Where the contractor and subcontractor compete, the horizontal analysis applies.

#### Joint Purchasing

Joint purchasing lets smaller suppliers obtain better terms, and can offset supplier market power. It can also harm competition by creating buyer power that depresses supplier output, by foreclosing rival buyers, or by serving as a cover for coordination on the downstream market.

| Factor | Safer design | Riskier design |
| --- | --- | --- |
| Combined shares | Low on both the purchasing and the selling markets (the EU Horizontal Guidelines treat 15% on both as a safe harbor) | High on either market |
| Common cost ratio | Small share of downstream cost | Large share of downstream cost |
| Commitment | Members are free to buy outside the group | Exclusive or minimum-volume obligations |
| Information | Group handles only input purchasing data; downstream prices, output and customer data are not exchanged | Members share downstream strategy or sales data |
| Structure | Independent agent or clean team negotiates | Members negotiate together and discuss each other's plans |
| Market effect | Credible alternative suppliers and no exclusion of rival buyers | Narrow supplier base, risk of squeezing suppliers below sustainable levels |

In the US, joint purchasing arrangements are generally judged under the rule of reason (see *Northwest Wholesale Stationers v. Pacific Stationery*, 472 U.S. 284 (1985), on cooperative buying groups). Critical raw materials and other strategic supply initiatives, such as the EU Critical Raw Materials Act (Regulation (EU) 2024/1252), include demand aggregation and joint purchasing mechanisms that remain subject to competition rules. [Unverified: confirm the exact competition-law safeguards in implementing measures]

#### Commercialization and Joint Selling

Joint selling or distribution among competitors is more dangerous than joint purchasing because it eliminates competition on price and output. It requires a real integration of functions and is generally scrutinized under the 15% market-share safe harbor in the EU's guidelines or a rule-of-reason analysis elsewhere. Joint selling that fixes price among suppliers who could sell independently is a price-fixing risk.

#### Standardization and Industry Certification

Standards promote interoperability, safety and scale across tiers. Risks include exclusion of rivals through biased participation, agreements on prices or volumes, collective refusal to deal, and disclosure of sensitive data in standards committees.

- **EU.** The 2023 Horizontal Guidelines describe conditions that standardization agreements should meet (including open and non-discriminatory participation, transparency, no obligation to comply, and access to the standard on fair, reasonable and non-discriminatory terms for essential IP).
- **US.** Standard-setting bodies can be liable for conduct controlled by interested market participants (see *Allied Tube v. Indian Head*, 486 U.S. 492 (1988)). The Standards Development Organization Advancement Act of 2004 extends rule-of-reason treatment to qualifying bodies.
- **Practice.** Use published procedures, antitrust guidelines at meetings, counsel-reviewed agendas and exclusion of price and capacity discussion.

#### Sustainability and Due-Diligence Collaboration

Joint supplier codes, shared audits, collective sourcing standards and industry decarbonization pledges serve public-policy goals, but competition law still applies.

- **EU.** The 2023 Horizontal Guidelines include a section on sustainability agreements, including a conditional soft safe harbor for sustainability standardization agreements. The conditions include open and transparent standard-setting, voluntary adherence, no exchange of competitively sensitive information and no significant price increase or loss of quality. [Unverified: confirm the exact cumulative conditions]
- **Enforcement signal.** In April 2025 the European Commission fined fifteen vehicle manufacturers and their trade association (about EUR 458 million in total) for coordinating on end-of-life vehicle recycling, including agreeing not to compete on recycled content. The decision shows that a sustainability objective does not remove the need to compete on the parameters involved.
- **UK.** The CMA published guidance on environmental sustainability agreements in 2023, including an approach to climate-change agreements.
- **US.** Collective action on environmental, social and governance (ESG) matters has drawn increased scrutiny from federal and state enforcers. [Inference: risk is highest where the agreement restricts output or supply, or involves boycotts.]
- **Design rules.** Frame commitments as non-binding standards, allow independent action, keep price and cost data out of the discussion, use a neutral secretariat, and be wary of coordinated refusal to deal with non-compliant suppliers.

#### Crisis and Shortage Cooperation

Disruptions create legitimate reasons to coordinate, but the legal framework does not suspend itself.

- **Unilateral allocation.** A single supplier deciding how to allocate scarce supply among its customers is generally a unilateral decision. A dominant supplier should use objective, non-discriminatory criteria.
- **Competitor coordination.** Competitors coordinating production, inventory or allocation need a specific, time-limited and necessary scheme, preferably cleared by an authority.
- **Pathways:**

| Pathway | Description |
| --- | --- |
| US business review letters and advisory opinions | DOJ business review (28 C.F.R. §50.6) and FTC advisory opinions give a statement of enforcement intention for a described proposal |
| US Defense Production Act §708 | Voluntary agreements developed under statutory procedures can provide a defense to antitrust claims for acts within an approved agreement (50 U.S.C. §4558) |
| EU informal guidance | The Commission has published a notice on informal guidance for novel questions (2022), and issued temporary crisis frameworks and comfort letters during the COVID-19 pandemic |
| Joint agency statements | During emergencies the US agencies have issued joint statements describing the analytical approach |
| UK CMA | The CMA can give guidance on crisis cooperation and, under the Competition Act, public-policy exclusions exist for specific cases [Unverified: confirm current exclusion routes] |

- **Safeguards.** Restrict the cooperation to what the crisis requires, use a third-party coordinator or clean team, record the justification, avoid exchanging price and cost data, set a sunset date, and keep competitors independent in pricing and customer relationships.

#### Joint Ventures

- **EU.** A full-function joint venture that performs on a lasting basis all the functions of an autonomous economic entity is a concentration under the Merger Regulation. Any coordination of the parents' competitive behavior is assessed under Article 101 in the same procedure.
- **US.** Joint ventures can be reviewed under the HSR Act (15 U.S.C. §18a), Clayton Act §7 and Sherman Act §1, depending on structure.
- **Design rules.** Define the venture's scope, avoid spillover restraints on the parents' independent businesses, firewall parent-level competitively sensitive data, limit non-competes to those ancillary to the venture and no longer than needed, and structure governance so that board representation does not leak sensitive information.

### Information Exchange

#### Why Exchange Is Dangerous

Exchanging information can reduce strategic uncertainty and make coordination easier to reach and monitor, even without an explicit agreement on price. Authorities and courts have long treated exchanges of competitively sensitive information as a standalone risk (see *United States v. Container Corp.*, 393 U.S. 333 (1969)). Exchange of future pricing or output intentions is treated as a restriction by object in the EU.

The risk depends on:

1. **Content.** Prices, costs, capacity, customers, bids and strategic plans are sensitive; public or genuinely aggregated historical data is less so.
2. **Granularity.** Company-specific, transaction-level or customer-level data is more sensitive than aggregated, anonymized statistics.
3. **Timing.** Current and forward-looking data is more sensitive than old data.
4. **Market structure.** Concentrated, transparent, stable markets with homogeneous products are more vulnerable.
5. **Frequency and channel.** Regular exchange through a platform has a larger effect than an isolated, incidental one.
6. **Purpose and necessity.** An exchange necessary for a legitimate joint project (for example, a specific R&D task) is treated differently from a general benchmarking club.

#### Sensitivity Classification

| Information category | Risk | Handling guidance |
| --- | --- | --- |
| Current or future prices, discounts, surcharges | Very high | Do not exchange between competitors, including via third parties |
| Future output, capacity decisions, expansion plans | Very high | Do not exchange; use authority-cleared mechanisms in crises |
| Individual customer or supplier terms and volumes | High | Clean team or independent agent only, and only where needed |
| Non-public costs and margins | High | Aggregate and anonymize; avoid unit-level data |
| Bids, tenders, product roadmaps, M&A plans | Very high | Do not exchange |
| Allocation proposals during shortages | High | Third-party coordinator; record necessity |
| Facts about common supplier disruptions (status, lead times) | Medium | Share through a neutral channel; limit to facts needed to manage the disruption |
| Aggregated, historical, anonymized industry statistics (large sample, no company-identifiable data) | Low to medium | Permitted with a neutral aggregator and documented design |
| Public information | Low | Permitted, though systematic exchange of public data can still raise questions where it reduces uncertainty |
| Technical, quality and safety specifications for a standard | Low to medium | Handle within a transparent standard-setting process |

**Exposure heuristic.** A screening score can help prioritize review. A simple weighted model is:

$$R_{info} = w_1 S + w_2 F + w_3 D + w_4 C$$

where $S$ is content sensitivity (0 to 1), $F$ is forward-looking character (0 to 1), $D$ is disaggregation or identifiability (0 to 1), $C$ is market concentration and transparency (0 to 1), and the weights $w_i$ sum to 1. [Inference: this is an internal triage tool and not a legal test. The weights are subjective, and a low score does not establish legality.]

#### Design Patterns

- **Clean team.** A small group (outside counsel, an independent consultant or restricted employees with no pricing, sales or sourcing role) receives sensitive data, aggregates it and returns only the outputs needed.
- **Third-party aggregator.** An independent agent collects data, anonymizes and aggregates it, and publishes statistics with a sufficient number of contributors and thresholds that no participant's data can be inferred.
- **Data minimization and purpose limitation.** Exchange only what a defined project requires, with a written purpose, a stated retention period and deletion at the end.
- **Meeting protocol.** Agenda reviewed by counsel in advance, a competition law statement read at the start, counsel present for sensitive topics, accurate minutes, and a right and duty to stop discussion that moves into sensitive territory.
- **Technical firewalls.** Segregated repositories, role-based access, logging and prohibition on use of exchanged data outside the agreed purpose.

```mermaid
sequenceDiagram
    participant A as Member A
    participant B as Member B
    participant CT as Clean Team
    participant JC as Joint Committee
    A->>CT: Submit input data under clean team agreement
    B->>CT: Submit input data under clean team agreement
    CT->>CT: Aggregate, anonymize and test for identifiability
    CT->>JC: Release approved aggregate outputs only
    JC->>A: Decisions on joint purchasing terms
    JC->>B: Decisions on joint purchasing terms
    CT-->>A: Confirm deletion of raw data at project end
    CT-->>B: Confirm deletion of raw data at project end
```

#### Algorithms, Platforms and Data Pools

Shared pricing or planning software and data pools raise distinct questions:

- A common algorithm fed with competitors' non-public data and used to set or recommend prices can facilitate coordination, even if no human agrees on price. Competition authorities in the US and EU have identified algorithmic pricing and hub-and-spoke arrangements as enforcement priorities, and the EU Horizontal Guidelines address the issue. Courts in the US have reached different outcomes on pleading standards in algorithmic-pricing cases. [Inference: the law is developing and the result depends strongly on whether competitors' confidential data feeds the tool and whether recommendations are followed.]
- Control towers and visibility platforms that serve competing manufacturers should be configured so that one customer's inventory, forecast or supplier-allocation data is not visible to its competitors.
- A neutral operator should have contractual duties of confidentiality, data segregation and audit.
- Supplier-side risk databases shared by competing buyers can raise concerns where entries include pricing, allocation or exclusion of suppliers.

### Vertical Arrangements and Supplier-Buyer Power

#### Framework

| Topic | EU and UK | United States |
| --- | --- | --- |
| Governing instrument | EU Vertical Block Exemption Regulation (Regulation (EU) 2022/720), in force from 1 June 2022 until 31 May 2034, and the Vertical Guidelines; UK Vertical Agreements Block Exemption Order 2022 | Rule of reason for most restraints (*Continental T.V. v. GTE Sylvania*, 433 U.S. 36 (1977)); Clayton Act §3 for exclusive dealing and tying in goods; Robinson-Patman Act for price discrimination |
| Safe harbor | Supplier and buyer market shares each at or below 30%, and no hardcore restriction | No general numerical safe harbor; courts weigh foreclosure, market power and justification |
| Resale price maintenance (RPM) | Hardcore restriction; the Court of Justice has confirmed it can be a restriction by object (*Super Bock*, C-211/22) | Rule of reason since *Leegin Creative Leather v. PSKS*, 551 U.S. 877 (2007); some states apply stricter rules |
| Passive sales | Restrictions on passive sales are generally hardcore, subject to specific exceptions | Territorial and customer restrictions generally judged under the rule of reason |
| Non-compete | Block exemption excludes non-compete obligations exceeding five years or tacitly renewable beyond five years and generally excludes post-termination non-competes | Exclusive dealing judged on foreclosure |
| Parity and MFN clauses | Wide retail-parity obligations for online intermediation services are excluded from the block exemption | Assessed under the rule of reason; platform MFNs have drawn state and federal scrutiny |

#### Supply-Contract Terms and Their Risks

| Clause | Competition concern | Risk-reducing practice |
| --- | --- | --- |
| Exclusive supply or single sourcing | Foreclosure of rival buyers or suppliers where the party has market power | Limit duration, keep volume obligations proportionate, avoid exclusivity where the buyer or seller is dominant |
| Minimum purchase or requirements commitments | Loyalty effects; foreclosure | Reasonable levels and duration; allow termination for competing offers where justified |
| MFN or price-parity clause | Raises rivals' costs; softens price competition | Narrow scope; avoid between competitors; check share thresholds |
| Resale price maintenance, minimum advertised price | Price coordination in resale | Limit to non-binding recommendations and maximum prices, within local law |
| Territorial or customer restrictions on resale | Market partitioning | Preserve passive sales; use only restrictions the block exemption permits |
| Tying or bundling | Leveraging market power | Avoid unless justified by technical necessity or efficiency |
| Loyalty rebates and conditional discounts | Foreclosure by a dominant firm | Cost-based, volume-linked and transparent structure; legal review for dominant suppliers |
| Directed buy (OEM requires Tier 1 to use a named Tier 2 source) | Can foreclose other Tier 2 suppliers where the OEM has strong buyer power | Technical or quality justification; limited scope and duration |
| Information flow in dual distribution | Supplier learns a competing customer's data | Firewall; limit information to what the supply relationship requires |
| No-poach or non-solicitation between supplier and customer | Labor-market restraint | Narrow, necessary to a legitimate collaboration, time-limited; avoid naked no-poach |
| Exclusive grant-back and no-challenge terms in licenses | Reduces innovation and deters challenges | Non-exclusive grant-back; avoid no-challenge terms or use carve-outs allowed by the applicable rules |

#### Dual Distribution and Dual-Role Firms

Where a Tier 1 supplier also competes with its customer, the vertical block exemption in the EU covers the vertical aspects only if the exchange of information between the parties is directly related to the implementation of the vertical agreement and necessary to improve its production or distribution. Information that gives each side a competitive advantage in the competing market falls outside that protection. Operational rules should limit shared data to what the supply relationship needs and prevent transfer to sales and pricing teams on the competing side.

#### Buyer Power, Dependency and Unfair Practices

- **Monopsony and buyer power.** A buyer with market power that depresses input prices below competitive levels and causes input output to fall can violate Sherman Act §2 or Article 102 TFEU. Courts require proof of harm to competition, and not merely a hard bargain.
- **Abuse of economic dependence.** Several European national laws (for example in Germany and France) prohibit abuse of relative market power or economic dependence over suppliers or customers, with lower thresholds than general dominance rules.
- **Unfair trading practices.** The EU Unfair Trading Practices Directive (Directive (EU) 2019/633) prohibits specified practices such as late payment and unilateral contract changes in the agricultural and food supply chain. [Unverified: confirm any extension of the scope of the directive beyond agri-food.]
- **Robinson-Patman Act.** Price discrimination between competing purchasers of commodities, and knowingly inducing or receiving a discriminatory price, can violate the Act (15 U.S.C. §13), subject to defenses such as cost justification and meeting competition. It is enforced infrequently and unevenly, but remains relevant to tiered pricing, rebates and promotional allowances. [Inference: current federal enforcement priorities may change.]

### Hub-and-Spoke, Associations and Facilitators

#### Hub-and-Spoke Liability

In a hub-and-spoke arrangement, a central party (a customer, platform, association or consultant) conveys information or coordinates behavior among competitors (the spokes). Liability can attach to:

- **The spokes**, if they knew or should have known about the coordination and joined or accepted it (*Eturas*, C-74/14, on a booking-platform message that travel agents did not publicly distance themselves from).
- **The hub**, for orchestrating or facilitating the arrangement (*Apple*, 791 F.3d 290; *AC-Treuhand*, C-194/14 P).
- **Customers or buyers**, where a buyer facilitates supplier coordination, for example by passing one supplier's price to another during negotiations. [Inference: the analysis turns on knowledge, purpose and effect.]
- **Minority shareholders and cross-holders**, where a shareholding is used to exchange sensitive information or to coordinate. The Commission's June 2025 decision against Delivery Hero and Glovo (about EUR 329 million) involved information exchange and a no-poach element in connection with a minority shareholding. [Unverified: confirm the details of the decision]

In India, the Competition Act as amended in 2023 expressly extends to enterprises that actively participate in or intend to further an agreement even if they are not engaged in the same trade. China's amended Anti-Monopoly Law prohibits organizing other undertakings to reach monopoly agreements or providing substantial assistance.

#### Trade Associations

Associations are lawful and useful for standards, lobbying and safety, but are classic venues for cartel conduct. Typical risk areas include statistics programs that reveal company-level data, recommended prices or surcharge formulas, discussions of capacity, membership rules that exclude rivals, and collective boycotts. Associations and their members can be jointly liable. Good practice includes written antitrust guidelines, a standing counsel presence, pre-approved agendas, third-party administration of statistical programs, and a clear withdrawal protocol when discussion drifts.

### Labor Markets

Competition for workers is competition in its own right. Agreements among employers not to hire or solicit each other's staff (no-poach) or to fix compensation are treated as hardcore restrictions in many jurisdictions, even where the employers sell different products. In supply chains, risk arises in:

- Supplier-customer agreements restricting hiring of each other's engineers, especially where the restriction extends beyond the project or lacks a time limit.
- Franchise-style or staffing arrangements across tiers, and agreements among labor-intensive suppliers or logistics providers.
- Exchanges of wage and benefit data among competing employers.

Enforcement approaches differ. US criminal prosecution of naked no-poach agreements has had mixed results in court, while civil actions and agency guidance remain active. The EU and several national authorities have treated no-poach as a restriction by object and have opened labor-market investigations. Canada has criminalized wage-fixing and no-poach agreements since 2023. A narrow, project-related and time-limited non-solicitation clause that is genuinely ancillary to a legitimate collaboration is lower risk than a general no-hire agreement.

### Technology, IP and Data Collaboration

#### Technology Transfer and Licensing

Technology licensing between non-competitors is usually procompetitive. Between competitors it can facilitate coordination. In the EU, the TTBER (Regulation (EU) 2026/877) exempts qualifying technology transfer agreements within market-share limits (20% for competitors and 30% for non-competitors, per the revision described above), and excludes hardcore restrictions such as price fixing, output limits and market or customer allocation between competitors, with specific exceptions. Excluded restrictions, including exclusive grant-back obligations and no-challenge clauses, lose exemption for those clauses only.

In the US, the DOJ/FTC Antitrust Guidelines for the Licensing of Intellectual Property (2017) set out the analytical approach. [Unverified: confirm any revisions under the current agencies]

#### Patent Pools and Licensing Negotiation Groups

- **Pools.** A pool combines essential patents from multiple owners for a single license. Procompetitive features include a limited set of essential patents, independent expert selection, non-exclusive licensing, fair and non-discriminatory terms, and firewalls for sensitive information. Risks include inclusion of non-essential patents, exclusion of rivals and anticompetitive royalty setting.
- **Licensing negotiation groups (LNGs).** Implementers (for example, manufacturers in the supply chain who need the same standard-essential patent licenses) sometimes negotiate jointly. The 2026 EU guidelines now include detailed guidance on how the Commission distinguishes permissible joint negotiation from prohibited coordination. [Unverified: confirm the exact criteria and any safe-harbor features in the final guidelines]
- **Standard-essential patents (SEPs).** Commitments to license on fair, reasonable and non-discriminatory (FRAND) terms interact with competition law, especially on injunctions (*Huawei v ZTE*, C-170/13) and on the level at which licenses are granted in a multi-tier chain.

#### Data Sharing

Data collaboration raises its own competition concerns: foreclosure of rivals through exclusive data access, collusion through shared datasets, and refusal to grant access. The revised EU framework includes a dedicated analytical approach for data licensing agreements. The EU Data Act (Regulation (EU) 2023/2854) creates data-access rights for connected-product data, and competition law continues to apply alongside it.

### Mergers, Minority Stakes and Interlocks

- **Merger control.** Acquisitions of suppliers or customers (vertical integration) can raise foreclosure and information-access concerns. The 2023 US Merger Guidelines treat markets with a post-merger Herfindahl-Hirschman Index (HHI) above 1,800 as highly concentrated, and presume harm where the change in HHI exceeds 100 in such markets, or where the merged firm's share exceeds 30% with a change above 100. The EU applies the Merger Regulation and its guidelines.
- **Gun-jumping.** Parties must not coordinate or integrate before clearance. In the EU, the Commission has fined companies for implementing a transaction early or exercising control before approval (for example, the 2018 Altice decision of EUR 124.5 million). In the US, premature transfer of beneficial ownership or coordination of competitive behavior before HSR waiting periods expire can lead to civil penalties.
- **Minority stakes and cross-shareholdings.** Non-controlling stakes can create competitive concern, in particular where combined with board seats, information rights or veto rights. EU and UK regimes can review some minority acquisitions, and US law can reach them under Clayton Act §7.
- **Interlocking directorates.** Clayton Act §8 prohibits the same person from serving as director or officer of competing corporations above thresholds. Directors appointed by suppliers, customers or investors across tiers require checks.

### Cross-Border Reach

- **Effects and implementation tests.** Conduct outside a jurisdiction can be reached if it has qualifying effects there or is implemented there. The US Foreign Trade Antitrust Improvements Act and the EU qualified-effects test illustrate this.
- **Foreign government involvement.** Where a foreign government compels conduct, defenses such as foreign sovereign compulsion may arise, but they are narrow and fact-dependent. US courts have given weight to a foreign government's statement of its law in the *Vitamin C* litigation.
- **Multi-agency coordination.** Authorities share information and run parallel investigations. Leniency applications and waivers should be coordinated across jurisdictions.
- **Regulatory divergence.** Safe harbors, thresholds and criminal exposure differ across jurisdictions, so a collaboration plan must meet the strictest relevant regime.
- **Merger and filing triggers.** Joint ventures and acquisitions can trigger multiple filings. Failure to notify is itself sanctionable.

### Contract Architecture and Liability Allocation

#### Document Stack

| Document | Competition-law function |
| --- | --- |
| Master supply agreement competition schedule | Compliance representations, restrictions on exchange, audit and termination rights |
| Joint purchasing or consortium agreement | Scope, governance, information firewalls, free-to-buy-elsewhere, exit |
| Clean-team agreement | Roles, permitted outputs, access controls, deletion |
| Joint venture or collaboration agreement | Scope, ancillary restraints, parent-level firewalls, governance |
| Data-sharing and platform terms | Data segregation, aggregation thresholds, permitted use, neutral operator duties |
| Trade association or standards participation rules | Meeting protocol, membership terms, antitrust policy |
| Technology license and pool terms | Field of use, grant-back, no-challenge, FRAND commitments |
| Employee and contractor terms | Antitrust training, confidentiality, restrictions on sharing sensitive data |

**Example** (illustrative competition-law compliance clause for a supply agreement or joint-purchasing consortium, to be adapted to governing law and the actual structure):

```text
1. Independence. Each Party shall determine independently its prices, output,
   capacity, customers, bids and commercial strategy, and nothing in this Agreement
   restricts that independence except as expressly set out in Schedule 1 and only to
   the extent necessary for the Permitted Purpose.
2. Permitted Purpose. The Parties may exchange information only to the extent
   necessary for the Permitted Purpose described in Schedule 1. The Parties shall not
   exchange current or future prices, discounts, costs, margins, output or capacity
   plans, bids, customer-specific terms or other competitively sensitive information
   relating to products in which they compete, except through the Clean Team under
   Schedule 2.
3. Clean Team. Information designated Restricted shall be handled only by the
   Clean Team, which shall release only aggregated or anonymized outputs approved
   by counsel. Members of the Clean Team shall not hold pricing, sales or sourcing
   responsibilities for the relevant products.
4. Freedom to purchase and sell. Nothing in this Agreement obliges a Party to
   purchase or sell exclusively through the Joint Purchasing Group or to refrain
   from dealing with any third party.
5. Meetings. Meetings between competing Parties shall follow a written agenda
   reviewed in advance by counsel, be minuted, and be stopped if discussion enters
   a prohibited topic.
6. Labor markets. No Party is restricted from hiring or soliciting the personnel of
   another Party, except for the narrow non-solicitation of named project personnel
   in Schedule 3 for the duration of the project plus [six (6)] months.
7. Compliance. Each Party shall maintain a competition-law compliance program,
   train relevant personnel annually, and promptly notify the other Parties of any
   regulatory inquiry related to the subject matter of this Agreement, to the extent
   legally permitted.
8. Audit and termination. A Party may audit compliance with this Clause on reasonable
   notice through an independent auditor bound by confidentiality, and may suspend
   participation or terminate if another Party breaches this Clause.
9. Severability and regulatory change. If any provision is found to infringe
   applicable competition law, the Parties shall amend it to the minimum extent
   necessary, and the remainder continues in effect.
```

#### Liability Allocation

Competition-law liability is largely non-transferable:

- **Fines.** Fines are personal to the infringer. Indemnities for regulatory fines are often unenforceable or contrary to public policy, and insurance for fines is restricted in many jurisdictions. [Inference: courts vary, so contracts should not assume recovery.]
- **Damages.** Between co-infringers, contribution rights exist in the EU (Directive 2014/104/EU) but not in US federal antitrust law, where co-conspirators are jointly and severally liable for the full trebled damages.
- **Contract remedies.** Parties can allocate cost between a collaborator and its counterparties for breaches of compliance covenants, for example through termination rights, audit rights, representations and cooperation duties, subject to local law.
- **Liability gap.** A liability gap is the portion of a loss that a party must absorb because its downstream exposure exceeds what it can recover upstream:

$$G = L_{down} - R_{up}$$

where $L_{down}$ is the loss owed downstream (for example, customer damages claims after a cartel finding) and $R_{up}$ is the amount recoverable from upstream parties after caps, exclusions and public-policy limits. For fines, $R_{up}$ is often close to zero, so the gap is large and structural controls matter more than indemnities.

### Quantitative Models

#### Market Concentration

The Herfindahl-Hirschman Index is the sum of squared market shares (in percentage points):

$$HHI = \sum_{i=1}^{n} s_i^2$$

If two firms with shares $s_a$ and $s_b$ are combined, for example in a joint selling arrangement or merger, the change in the index is:

$$\Delta HHI = 2 \cdot s_a \cdot s_b$$

For $s_a = 12$ and $s_b = 9$, $\Delta HHI = 2 \times 12 \times 9 = 216$. This exceeds the 100-point threshold in the US 2023 Merger Guidelines, so concentration in the relevant market would receive close scrutiny if the market is already highly concentrated.

#### Damages (US Private Action)

With affected purchases $S$ and an overcharge rate $o$ (the fraction by which the cartel price exceeds the competitive price):

$$D_{single} = o \cdot S, \qquad D_{treble} = 3 \cdot o \cdot S$$

Defendants in a joint conspiracy are jointly and severally liable for $D_{treble}$, subject to leniency limits and settlement credits.

#### Expected-Value Screening of a Collaboration

For a collaboration with annual benefit $B$, annual control cost $K$, probability of an adverse finding $p$ and exposure $E$ (fines plus damages), the expected net annual value is:

$$V = B - K - p \cdot E$$

[Inference: the probability $p$ is subjective and uncertain, so the model is useful for comparing designs and not for predicting outcomes. Exposure should include non-monetary consequences such as management distraction, debarment and reputation.]

### Compliance Architecture

#### Program Components

| Component | Content |
| --- | --- |
| Risk assessment | Map collaborations, trade-association memberships, platforms, no-poach terms, dual-role relationships and crisis arrangements; rate by market share and information sensitivity |
| Policy and code | Plain-language rules on contacts with competitors, information exchange, pricing signals, meetings, vertical restraints and labor markets |
| Training | Targeted sessions for sales, procurement, engineering, logistics and executives; scenario-based, repeated and documented |
| Pre-clearance | Counsel review for new collaborations, joint purchasing, standards work, data-sharing, JV and M&A activity |
| Meeting protocol | Agenda, counsel presence, minutes, stop-and-report rule, and a standard opening statement |
| Document guidance | Careful language in emails and chats; avoid speculation about "dominance" or "coordination"; respect privilege |
| Monitoring and audit | Periodic review of association participation, data flows, share calculations and contract terms; screening of pricing patterns |
| Reporting and whistleblowing | Confidential internal channels, non-retaliation, response timelines (ISO 37002 provides guidance on whistleblowing systems) |
| Incident response | Legal hold, privileged review, leniency analysis, remediation |
| Discipline and incentives | Consequences for violations and alignment of incentives and bonuses with compliance |
| Third-party management | Competition clauses in supplier agreements; due diligence on consortium partners and platform operators |
| Governance | Board oversight, senior owner, reporting and resources; alignment with ISO 37301 (compliance management systems) |

Prosecutors and authorities take compliance programs into account to different extents. The US DOJ Antitrust Division has published guidance on evaluating corporate compliance programs in criminal antitrust investigations, which affects charging and sentencing decisions. EU fining practice generally does not give a discount merely for having a compliance program, although genuine compliance still reduces the likelihood and scale of infringement. [Unverified: confirm current guidance and policy in each jurisdiction]

#### Incident Response and Leniency

```mermaid
flowchart TD
    A["Concern raised: suspected contact or exchange"] --> B["Preserve documents and issue legal hold"]
    B --> C["Counsel-led privileged review"]
    C --> D{"Credible evidence of infringement?"}
    D -- "No" --> E["Document finding, remediate controls, train"]
    D -- "Yes" --> F["Stop the conduct and isolate involved staff"]
    F --> G{"Leniency or self-report advantageous?"}
    G -- "Yes" --> H["Approach authorities promptly: first-in race and marker"]
    G -- "No" --> I["Remediate, assess damages exposure, prepare defence"]
    H --> J["Cooperate, preserve privilege, manage follow-on claims"]
    I --> J
```

#### Unannounced Inspections (Dawn Raids)

Authorities in the EU, UK and many other jurisdictions can inspect premises without notice, and the US can execute search warrants and issue grand jury subpoenas. A response protocol should designate a coordinator, give reception staff instructions, require immediate contact with counsel, ensure cooperation without obstruction, preserve all documents (obstruction and destruction attract separate penalties), and track what is copied. Privilege differs across jurisdictions. For example, in the EU, communications with in-house counsel are generally not privileged in Commission proceedings (*Akzo Nobel*, C-550/07 P), while communications with external EU-qualified counsel are.

### Worked Example: Joint Purchasing Group for a Scarce Magnet Component

**Example**

Three competing Tier 1 suppliers of seat-frame assemblies (A, B and C) sell to several OEMs. They all buy the same rare-earth magnet from a small number of Tier 2 suppliers, and a shortage is raising prices. They propose a joint purchasing group (JPG) to negotiate volume terms with Tier 2 suppliers. All figures are illustrative.

Market data:

| Item | A | B | C | Combined |
| --- | --- | --- | --- | --- |
| Share of the magnet purchasing market | 7% | 5% | 4% | 16% |
| Share of the seat-frame selling market | 12% | 9% | 6% | 27% |

- The combined purchasing share of 16% exceeds the 15% safe harbor used in the EU guidelines, and the selling share of 27% also exceeds it, so the arrangement is outside the safe harbor and requires an individual effects assessment.
- The magnet makes up 18% of the unit variable cost of a seat frame, so $\kappa = 0.18$. This is a meaningful common cost, and spillover coordination on the downstream market is a risk that must be controlled.
- Assume the group saves 4% on a combined annual magnet spend of $80 million, giving a benefit of $B = 0.04 \times 80 = \$3.2$ million per year.

**Scenario A: Unstructured JPG.** The three firms meet monthly to discuss volumes and prices. They also share forecast demand, seat-frame order books and planned price increases to "size the purchase correctly". They sign exclusivity commitments to the group.

**Scenario B: Structured JPG.** An independent purchasing agent negotiates on behalf of the group. Members submit only magnet volume requirements to a clean team. No downstream price, output, order-book or customer data is exchanged. Members remain free to buy outside the group, commitments are non-exclusive and reviewed annually, and the arrangement is documented with counsel's analysis and a compliance schedule.

**Exposure if the group is treated as a cover for downstream coordination.** Assume one participant has relevant EU sales of $v = \$120$ million in the last full year, gravity $g = 16\%$, duration $y = 3$ years and entry fee $e = 16\%$:

$$F_{basic} = 120 \times 0.16 \times 3 + 120 \times 0.16 = 57.6 + 19.2 = 76.8$$

The basic fine is $76.8 million. If that participant's group turnover is $900 million, the 10% cap is $90 million, which the basic amount does not exceed.

For US private damages, assume combined affected US sales of $120 million per year over 3 years ($S = 360$) and an overcharge rate of $o = 6\%$:

$$D_{single} = 0.06 \times 360 = 21.6, \qquad D_{treble} = 3 \times 21.6 = 64.8$$

Treble damages are $64.8 million, for which the participants are jointly and severally liable. Total modeled exposure is $E = 76.8 + 64.8 = \$141.6$ million.

**Output**

| Metric | Scenario A (unstructured) | Scenario B (structured) |
| --- | --- | --- |
| Safe-harbor status | Outside (16% and 27%) | Outside, but assessed individually with safeguards |
| Hardcore risk | High: downstream price and output information exchanged | Low: purchasing only, firewalls in place |
| Annual benefit $B$ | $3.2M | $3.2M |
| Annual control cost $K$ | $0.05M | $0.40M |
| Assumed probability of an adverse finding $p$ (illustrative) | 3% | 0.5% |
| Expected annual exposure $p \cdot E$ | $0.03 \times 141.6 = $4.25$M | $0.005 \times 141.6 = $0.71$M |
| Expected net annual value $V = B - K - p \cdot E$ | $3.2 - 0.05 - 4.25 = -$1.10$M | $3.2 - 0.40 - 0.71 = +$2.09$M |

**Conclusion**: The structured group has a positive expected value and the unstructured group has a negative one, even though both capture the same purchasing benefit. The difference comes from the exposure created by downstream information exchange and exclusivity, which turns a potentially lawful buying group into a possible cartel cover. Probabilities in this example are illustrative, and the qualitative result (firewalls, an independent agent and freedom to buy elsewhere lower exposure at modest cost) holds across a wide range of assumptions. Because shares exceed the safe harbor, counsel should also assess the purchasing market for buyer-power effects and consider informal guidance from the relevant authority where the arrangement is novel or significant.

### Governance and Operating Practice

- **Collaboration register.** Maintain an inventory of consortia, JVs, standards bodies, trade associations, shared platforms and no-poach or non-solicit terms, with owner, purpose, market shares, safeguards and review dates.
- **Share monitoring.** Recalculate market shares periodically, because safe-harbor and block-exemption protection depends on them. The revised EU technology rules, for example, contain provisions on fluctuating shares.
- **Dual-role mapping.** Identify counterparties that are both customers and competitors, and set data rules for each.
- **Pre-clearance and sunset.** Require counsel approval for new collaborations and a sunset or review date for crisis arrangements.
- **Evidence discipline.** Keep records of the legitimate purpose, necessity analysis and approvals. Contemporaneous documentation is key evidence of independence.
- **Regulatory monitoring.** Track changes in guidance, block exemptions, case law and agency priorities in each relevant jurisdiction.
- **Contract analytics.** Tools can extract and compare competition-sensitive clauses across supplier and customer contracts. [Inference: extraction accuracy varies, and results should be reviewed by legal staff.]

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a collaboration label as protection (for example, "benchmarking" or "sustainability") | Hardcore conduct is still hardcore | Analyze actual conduct, not the label |
| Exchanging future price, output or bid information | Restriction by object; possible criminal exposure | Prohibit; route legitimate needs through clean teams |
| Joint purchasing group that also shares downstream data | Cover for downstream coordination | Firewall downstream information; limit to purchasing inputs |
| Assuming a safe harbor without recalculating shares | Loss of protection when shares change | Periodic share review and documented market definition |
| Using a platform or consultant to pass information indirectly | Hub-and-spoke liability for hub and spokes | Neutral operator, aggregation thresholds and distancing protocols |
| Failing to distance from a suspicious communication | Tacit acceptance can be treated as participation | Written public distancing or report to counsel |
| Dual-role data leakage | Competitive information flows to a rival's sales team | Information firewalls and role-based access |
| Naked no-poach or wage coordination | Hardcore labor-market infringement | Narrow, ancillary, time-limited restrictions only |
| Resale price or passive-sales restrictions in vertical terms | Hardcore vertical infringement in the EU and UK | Remove or restrict to permitted forms |
| Overlong exclusivity or non-compete terms | Loss of block-exemption cover; foreclosure | Cap duration; assess shares |
| Crisis cooperation with no sunset or authority engagement | Unprotected output or allocation restrictions | Seek guidance; limit scope and duration; document necessity |
| Assuming indemnities will cover fines | Large unrecovered loss | Treat fines as non-transferable; invest in prevention |
| Ignoring leniency timing | Loss of immunity to a faster applicant | Rapid internal escalation and decision protocol |
| Gun-jumping before merger clearance | Fines for early implementation | Standalone conduct protocols and clean teams during review |
| Poor document hygiene | Misread language becomes evidence | Training, privilege awareness and review of sensitive communications |

**Conclusion**

Antitrust and competition law in collaboration is a discipline of boundaries. Competitors may integrate resources, share risk, set standards and cooperate in emergencies, but they must keep price, output, customers, bids and strategy independent, and every restraint must be necessary to a real collaboration. In a tiered supply chain, risk comes from dual roles, shared platforms and intermediaries, labor-market clauses, vertical terms with foreclosure effects, and crisis arrangements. Exposure is severe and largely non-transferable, so the most effective controls are structural: narrow scope, clean teams, neutral operators, documented necessity, monitored market shares, trained staff, pre-clearance and a fast response when a problem is suspected.

**Related Topics**

- Merger control, gun-jumping and foreign investment review in supplier integration
- Information governance, clean teams and data-room design
- Standard-essential patents, FRAND licensing and licensing negotiation groups
- Algorithmic pricing, platform design and competition law
- Sustainability agreements, ESG collaboration and collective-action risk
- Labor-market antitrust: no-poach, non-solicit and wage data exchange
- Buyer power, unfair trading practices and economic dependence rules
- Export controls, sanctions and trade compliance in joint ventures
- Data protection and privacy law in supplier data sharing
- Contract law, liability allocation and force majeure
- Dawn-raid readiness, privilege and leniency strategy
- Public procurement, bid-rigging detection and consortium bidding