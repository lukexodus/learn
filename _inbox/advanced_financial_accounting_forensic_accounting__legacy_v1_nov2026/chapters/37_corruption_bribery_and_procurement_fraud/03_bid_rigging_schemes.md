## Bid Rigging Schemes


### Learning Progression

We need the prerequisite vocabulary first, because every scheme, red flag, and test below depends on separating two things: the *competitive process* (how a buyer is supposed to discover a fair price) and the *subversion of that process* (who corrupts it, and how the money is hidden afterward).

### Prerequisites

| Term | Concise definition |
| --- | --- |
| **Competitive bidding (tendering)** | A buying process in which independent suppliers submit sealed offers, and the buyer awards the contract by predefined criteria (usually lowest price or best value). |
| **Procurement lifecycle** | The ordered stages of a purchase: need identification, specification, solicitation, bid submission, evaluation, award, and contract performance and payment. |
| **Collusion** | A secret agreement between parties who should be competing, aimed at distorting an outcome for mutual gain. |
| **Cartel** | A group of independent firms that coordinate prices, bids, or markets instead of competing. |
| **Kickback** | A payment to an insider (often a percentage of the contract value) made in exchange for favorable treatment. |
| **Conflict of interest (COI)** | A situation in which a person's private interest could improperly influence their professional duties. |
| **Arm's-length transaction** | A transaction between independent parties acting in their own self-interest. |
| **Fraud triangle** | The model of fraud driven by pressure, opportunity, and rationalization. Bid rigging exploits *opportunity* (repeated, predictable contracts and weak oversight) and *rationalization* ("everyone in the industry does it"). |
| **Overcharge** | The difference between the price actually paid and the price that would have prevailed under genuine competition (the "but-for" price). |

### Core Concepts

#### Definition

**Bid rigging** is any scheme in which the outcome of a competitive tender is predetermined or manipulated, so that the buyer does not receive the benefit of genuine competition. The buyer may be a government agency, a state-owned enterprise, or a private company running a tender.

#### Two Families of Schemes

| Family | Who conspires | Typical goal | Primary legal frame |
| --- | --- | --- | --- |
| **Collusive (horizontal) bid rigging** | Competing bidders agree among themselves | Raise winning prices, share the work, and split the extra profit | Competition (antitrust) law; fraud statutes |
| **Corrupt (vertical, insider-assisted) bid rigging** | One or more bidders collude with a buyer-side insider | Ensure a chosen bidder wins, usually in return for kickbacks | Bribery, kickback, procurement-integrity, and fraud statutes |
| **Hybrid** | Cartel members *and* a buyer-side insider | Stabilize the cartel and share inflated profits with the insider | All of the above |

**Key Points**

- Bid rigging is an **agreement**, not merely a pattern. Similar prices or a small number of bidders may have innocent causes.
- Colluding bidders usually *appear* independent. The documents show competition while the substance is coordination.
- A procurement insider need not receive cash. Favors, jobs, or future employment can also be the consideration.

#### Position in the ACFE Fraud Tree

In the Association of Certified Fraud Examiners (ACFE) occupational fraud classification, bid rigging sits under **Corruption** (alongside bribery, illegal gratuities, economic extortion, and conflicts of interest). Within the bribery branch it belongs to the **invoice kickbacks and bid rigging** group of purchasing-related schemes. Cartel-only conspiracies without any insider are usually treated as competition-law violations rather than occupational fraud, but they still carry accounting and reporting consequences.

#### Procurement Lifecycle and Attack Surface

Each stage of the lifecycle exposes a different manipulation point.

```mermaid
flowchart LR
    A["1. Need identification"] --> B["2. Specification and cost estimate"]
    B --> C["3. Solicitation and bidder list"]
    C --> D["4. Bid submission"]
    D --> E["5. Bid opening and evaluation"]
    E --> F["6. Award and contract"]
    F --> G["7. Performance, change orders, payment"]

    A -.-> A1["Manufactured or inflated need"]
    B -.-> B1["Tailored specifications; leaked or inflated estimate"]
    C -.-> C1["Bidder list limited or pre-selected"]
    D -.-> D1["Cover bids; bid suppression; shell bidders"]
    E -.-> E1["Late bid acceptance; bid leak; biased scoring"]
    F -.-> F1["Subcontract side deals; bid rotation payoff"]
    G -.-> G1["Change orders; substandard work; kickbacks"]
```

### Concrete Example Before the Principles

**Example: The Resurfacing Program**

A municipal public-works department tenders road-resurfacing contracts every quarter. Five regional contractors (A to E) are the only regular bidders. Over five consecutive quarters:

- Each contractor wins exactly one contract.
- The winner's bid is consistently the lowest by roughly 5% to 8%, and the four losing bids are tightly clustered above it.
- Losing firms later appear as **subcontractors** on the very projects they lost.
- When a sixth, out-of-region contractor bids on one tender, the winning price falls noticeably.
- The department's estimate for each tender was drafted by one engineer, who was in contact with contractor C's owner and later bought a vacation property well beyond his salary.

**Principles extracted from the example:**

1. **Pattern evidence** (rotation, tight clustering, subcontracting to losers) signals coordination.
2. **Entry effects** (a new bidder lowers prices) support the inference that prices were inflated by collusion.
3. **Insider evidence** (information advantage, unexplained wealth) suggests the cartel was assisted from inside.
4. **The money trail** (subcontract payments, side payments, kickbacks) is where an accountant converts suspicion into proof.

### Diagram: Bid Rotation Matrix

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 350" role="img" aria-label="Bid rotation matrix showing five firms taking turns winning five tenders">
<title>Bid Rotation Matrix (svg_diagram)</title>
<rect x="0" y="0" width="720" height="350" fill="#ffffff" />
<text x="360" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Bid Rotation Matrix (svg_diagram)</text>
<text x="167" y="58" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Tender 1</text>
<text x="267" y="58" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Tender 2</text>
<text x="367" y="58" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Tender 3</text>
<text x="467" y="58" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Tender 4</text>
<text x="567" y="58" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Tender 5</text>
<text x="108" y="93" font-family="Arial, sans-serif" font-size="13" text-anchor="end" fill="#111111">Firm A</text>
<text x="108" y="135" font-family="Arial, sans-serif" font-size="13" text-anchor="end" fill="#111111">Firm B</text>
<text x="108" y="177" font-family="Arial, sans-serif" font-size="13" text-anchor="end" fill="#111111">Firm C</text>
<text x="108" y="219" font-family="Arial, sans-serif" font-size="13" text-anchor="end" fill="#111111">Firm D</text>
<text x="108" y="261" font-family="Arial, sans-serif" font-size="13" text-anchor="end" fill="#111111">Firm E</text>
<rect x="120" y="70" width="94" height="36" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="167" y="93" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#14532d">100</text>
<rect x="220" y="70" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="267" y="93" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">107</text>
<rect x="320" y="70" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="367" y="93" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">106</text>
<rect x="420" y="70" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="467" y="93" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">105</text>
<rect x="520" y="70" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="567" y="93" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">108</text>
<rect x="120" y="112" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="167" y="135" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">106</text>
<rect x="220" y="112" width="94" height="36" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="267" y="135" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#14532d">100</text>
<rect x="320" y="112" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="367" y="135" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">108</text>
<rect x="420" y="112" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="467" y="135" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">107</text>
<rect x="520" y="112" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="567" y="135" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">105</text>
<rect x="120" y="154" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="167" y="177" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">108</text>
<rect x="220" y="154" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="267" y="177" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">105</text>
<rect x="320" y="154" width="94" height="36" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="367" y="177" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#14532d">100</text>
<rect x="420" y="154" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="467" y="177" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">106</text>
<rect x="520" y="154" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="567" y="177" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">107</text>
<rect x="120" y="196" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="167" y="219" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">105</text>
<rect x="220" y="196" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="267" y="219" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">108</text>
<rect x="320" y="196" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="367" y="219" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">107</text>
<rect x="420" y="196" width="94" height="36" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="467" y="219" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#14532d">100</text>
<rect x="520" y="196" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="567" y="219" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">106</text>
<rect x="120" y="238" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="167" y="261" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">107</text>
<rect x="220" y="238" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="267" y="261" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">106</text>
<rect x="320" y="238" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="367" y="261" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">105</text>
<rect x="420" y="238" width="94" height="36" rx="4" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="467" y="261" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#374151">108</text>
<rect x="520" y="238" width="94" height="36" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="567" y="261" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#14532d">100</text>
<rect x="120" y="292" width="18" height="14" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="146" y="304" font-family="Arial, sans-serif" font-size="12" fill="#111111">Designated winner (bid index 100)</text>
<rect x="380" y="292" width="18" height="14" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="406" y="304" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cover bid (index above 100)</text>
<text x="360" y="336" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#444444">Each firm wins once per cycle; cover bids stay within about 8% above the winner</text>
</svg>

### Taxonomy of Collusive Bidder Schemes

| Scheme | Mechanism | Typical observable pattern |
| --- | --- | --- |
| **Cover (complementary, courtesy, or symbolic) bidding** | A firm submits a bid it knows will lose, because it is intentionally too high, contains unacceptable terms, or is a copy of the designated winner's pricing. | Losing bids tightly clustered above the winner; identical or closely related pricing structures. |
| **Bid suppression** | One or more firms agree to withdraw a bid or not bid at all. | Fewer bidders than expected; regular bidders absent from specific tenders. |
| **Bid rotation** | Firms bid, but take turns being the winner (by agreed sequence, contract value, or lunar or calendar rule). | Even distribution of wins over time; stable shares; predictable sequence. |
| **Market (customer or territory) allocation** | Firms divide customers, products, or geographic zones and agree not to compete in each other's allocation. | Firms win almost exclusively in "their" region or with "their" agencies. |
| **Subcontracting and side-deal compensation** | The designated winner subcontracts part of the work to losing bidders, or pays them directly, as compensation for losing. | Losing bidders appear as subcontractors or suppliers on the awarded project. |
| **Sham joint ventures or consortia** | Firms that could bid independently form a consortium to eliminate each other as competitors. | Consortium bids by firms with sufficient capacity to bid alone. |
| **Phantom (shell) bidders** | A fictitious or controlled entity submits a losing bid to meet minimum-bidder requirements. | Bidder without premises, track record, or staff; shared owner, address, phone, or bank account with another bidder. |
| **Bid manipulation by an insider** | A buyer-side official leaks competitors' bids, extends the deadline for the favored bidder, or allows post-opening revisions. | Late submissions accepted; winning bid just below the next-lowest bid; bid documents altered after receipt. |
| **Specification tailoring** | The buyer's specifications are written around one supplier's product. | Specifications copied from one supplier's brochure; unusually narrow technical requirements. |

### Insider-Assisted Schemes by Procurement Phase

| Phase | Corrupt act | Financial reporting effect on the buyer |
| --- | --- | --- |
| **Need identification** | Creating or inflating a requirement that benefits a chosen vendor. | Unnecessary expenditure capitalized or expensed. |
| **Specification and estimate** | Tailoring specifications; sharing the confidential cost estimate. | Contract price anchored high. |
| **Solicitation** | Restricting the invitation list; short submission windows; poor advertising. | Reduced competition, higher cost. |
| **Bid opening and evaluation** | Leaking bids; "re-opening" the process for a favored bidder; biased scoring; disqualifying low bidders on technicalities. | Overpayment; weak documentation. |
| **Award** | Splitting contracts to stay under competitive thresholds; sole-source justifications. | Cluster of awards just below thresholds. |
| **Performance and payment** | Winning on a low-ball bid, then recovering through repeated change orders; approving substandard work. | Cost overruns; capitalized costs inflated. |

**Low-ball and change-order scheme (important variant):** The favored bidder deliberately bids low to win, then recovers the margin (and a kickback share) through insider-approved change orders. A tender can therefore look highly competitive at award while the final contract cost far exceeds the competing bids.

### Economics of Why Bid Rigging Works

Collusion is easier and more durable under certain market conditions, which also help to focus risk assessment:

- **Few sellers and high concentration**, so coordination is cheap.
- **Homogeneous products or services** (asphalt, concrete, school supplies), which make price comparison and agreement straightforward.
- **Repeated, predictable tenders**, so firms can "take turns" and punish cheaters over time.
- **Entry barriers** (licensing, equipment, local presence, bonding capacity).
- **Industry associations and frequent contact**, which give firms opportunities to communicate.
- **Transparent bid results**, which let cartel members detect cheating.
- **Stable demand and little technological change.**
- **Buyer-side weaknesses**: poor market knowledge, no independent cost estimates, no data analytics.

**Conceptual refresher on the economics:** Under genuine competition, firms bid close to their costs plus a modest margin. A cartel substitutes an agreed price above that level, and the extra profit is shared. The buyer's loss equals the overcharge, and the cartel must hide both the agreement and the proceeds.

### Red Flags

**Bidder behavior and statements**

- Bidders know each other's bids, or say "it's not our turn" or "that's their territory."
- The same people deliver multiple bidders' proposals, or the bids arrive together.
- Bidders withdraw after bid opening and then reappear as subcontractors.
- A normally active bidder suddenly stops bidding, or bids only in one region.
- Bidders express a lack of interest in a project but remain on the list for future tenders.

**Bid pattern red flags**

- The same company wins repeatedly, or the same group of firms rotate wins with striking regularity.
- Winners' shares within a region remain stable over time.
- The winning bid is far below the other bids while the other bids are tightly clustered.
- Prices drop significantly when a new or out-of-area bidder enters.
- Bids are higher on tenders in markets with few bidders than in comparable markets with many.
- The winning bid is only marginally below the buyer's confidential estimate (suggesting leakage).
- Identical line-item pricing, errors, or arithmetic mistakes across different bids.

**Document red flags**

- Bids share the same handwriting, typography, spelling errors, document metadata (author, creation date, software), or template.
- Bid envelopes or documents carry fax or email headers of another bidder.
- Bid documents are altered or contain erasures.
- Cover letters or bid securities are drafted in similar language.
- A bidder's price sheet is clearly derived from another bidder's.

**Procurement-office red flags**

- Specifications unusually narrow or copied from one supplier's materials.
- The bidder list is restricted, or a small bidder pool is used repeatedly.
- Late bids accepted; deadline extensions that benefit a specific bidder.
- One official handles all aspects of a type of procurement with little oversight.
- Frequent sole-source awards or contract splitting to avoid thresholds.
- Large and frequent change orders after award.
- An official has a lifestyle beyond known income, close ties to a bidder, or accepts gifts and hospitality.

**Accounting red flags (from the perspective of a cartel participant or a buyer)**

- Payments to competitors for vague "consulting," "subcontracting," or "services."
- Payments to trade associations or intermediaries without clear deliverables.
- Subcontractors who deliver little or nothing.
- Round-dollar or percentage-based payments linked to won contracts.
- Journal entries that reclassify payments as "commissions" or "marketing."

### Legal and Regulatory Framework

| Instrument | Core relevance to bid rigging (summary) |
| --- | --- |
| **US Sherman Act §1** | Bid rigging is treated as a *per se* violation and prosecuted criminally by the Department of Justice Antitrust Division. Maximum penalties include imprisonment (up to 10 years for individuals), corporate fines up to $100 million, and individual fines up to $1 million, with the alternative fine provision allowing up to twice the gain or loss. |
| **US Clayton Act §4** | Allows private parties injured by antitrust violations to recover treble damages. |
| **US False Claims Act (31 U.S.C. §§3729-3733)** | Collusive bidding on government contracts can create liability for false claims, with treble damages and per-claim penalties. |
| **US Procurement Integrity Act (41 U.S.C. §§2101-2107)** | Prohibits disclosure of contractor bid or proposal information and source selection information during federal procurement. |
| **US Anti-Kickback Act (41 U.S.C. §§8701-8707)** | Prohibits kickbacks relating to federal contracts. |
| **18 U.S.C. §371 (conspiracy), §§1341/1343 (mail and wire fraud)** | Commonly used with antitrust charges. |
| **Foreign Corrupt Practices Act** | Applies where bribes are paid to foreign officials to obtain or retain business; its accounting provisions apply to issuers. |
| **EU Article 101 TFEU** | Prohibits agreements restricting competition, including bid rigging; fines can reach up to 10% of a firm's worldwide annual turnover under Regulation 1/2003. |
| **UK Competition Act 1998 (Chapter I) and Enterprise Act 2002 (cartel offence)** | Civil prohibition on anti-competitive agreements, and a criminal offence for individuals engaged in cartel conduct, which includes bid rigging. |
| **OECD Recommendation and Guidelines on Fighting Bid Rigging in Public Procurement** | International guidance on detection, tender design, and prevention. |
| **UN Convention against Corruption, Article 9** | Requires transparent, competitive, and objective public procurement systems. |
| **Leniency and immunity programs** (US, EU, UK, and many others) | Offer reduced or no penalties to the first cartel member that reports and cooperates. |
| **Debarment regimes** (for example, US Federal Acquisition Regulation Subpart 9.4) | Exclude implicated contractors from public contracts. |
| **ISA 240 / ISA 250; PCAOB AS 2405; AICPA AU-C 240 and AU-C 250** | Auditor responsibilities regarding fraud and non-compliance with laws and regulations. |
| **ASC 450-20 / IAS 37** | Accounting for loss contingencies and provisions (fines, damages, settlements). |

Penalty ceilings, statutory sections, leniency terms, and enforcement priorities differ by jurisdiction and change over time, so the current text of each instrument should be checked before it is relied upon. Many tax systems also deny deductions for bribes and fines, but the details vary by jurisdiction.

### Detection Methodology

#### Workflow

```mermaid
flowchart TD
    A["Define scope: agency, product category, period, bidders"] --> B["Collect data: tender records, all bids, estimates, awards, change orders, payments"]
    B --> C["Structural screens: win shares, rotation, market allocation, bidder participation"]
    C --> D["Price screens: coefficient of variation, relative distance, bid-to-estimate ratio, entry effects"]
    D --> E["Link analysis: shared addresses, phones, owners, bank accounts, document metadata"]
    E --> F{"Convergent indicators?"}
    F -- "No" --> G["Document results; refine screens; monitor"]
    F -- "Yes" --> H["Preserve evidence; restrict information; consult counsel"]
    H --> I["Targeted review: bid files, communications, interviews, financial tracing"]
    I --> J["Quantify overcharge and tainted contracts"]
    J --> K["Report; recover; remediate controls; refer to authorities or leniency channels"]
```

#### Structural Screens

| Screen | What it examines | What a hit suggests |
| --- | --- | --- |
| **Win concentration** | Each bidder's share of wins in a market, region, or year | Market allocation or dominance |
| **Rotation regularity** | Whether wins follow a repeating order or even split | Bid rotation |
| **Geographic or agency exclusivity** | Whether firms win only in specific areas or with specific buyers | Territory or customer allocation |
| **Participation patterns** | Frequency with which regular bidders decline to bid | Bid suppression |
| **Losing bidders as subcontractors** | Matching bid records with subcontract and vendor payments | Side-deal compensation |
| **Entry effect** | Price changes when an outsider bids | Collusive price premium |
| **Related bidders** | Shared owners, addresses, phone numbers, bank accounts, or document metadata | Phantom bidders, shell competitors, coordination |
| **Estimate leakage** | Winning bids clustering just under the confidential estimate | Insider information leak |

#### Price Screens: Formulas

For a single tender with $n$ bids $b_{(1)} \le b_{(2)} \le \dots \le b_{(n)}$, mean $\bar{b}$ and sample standard deviation $s$:

**Coefficient of variation (CV)**, a measure of how widely the bids are spread relative to their average:

$$CV = \frac{s}{\bar{b}}$$

**Relative distance (RD)**, the gap between the two lowest bids scaled by the spread of the losing bids (with $s_L$ the sample standard deviation of $b_{(2)},\dots,b_{(n)}$):

$$RD = \frac{b_{(2)} - b_{(1)}}{s_L}$$

**Percentage gap** between the two lowest bids:

$$Gap = \frac{b_{(2)} - b_{(1)}}{b_{(1)}}$$

**Win share and concentration** for bidder $i$ with $W_i$ wins out of $N$ tenders, plus the Herfindahl-Hirschman Index (HHI):

$$s_i = \frac{W_i}{N}, \qquad HHI = \sum_i s_i^2$$

**Bid-to-estimate ratio** for winning bid $b_w$ and buyer estimate $E$:

$$\frac{b_w}{E}$$

**Entry effect**, comparing the average winning price without ($\bar{P}_{0}$) and with ($\bar{P}_{1}$) an outsider bidder:

$$\Delta = \frac{\bar{P}_{0} - \bar{P}_{1}}{\bar{P}_{0}}$$

[Inference] In research on cartel screening, collusive tenders often show a lower CV and a higher RD than competitive tenders, because cover bids cluster tightly above a pre-agreed winner. The direction and magnitude depend on how the cartel is organized and on the market, so the screens should be calibrated against known-competitive tenders from the same market. They are screening aids and not proof of an agreement.

#### Example: Computing Screens in Python

```python
import numpy as np
import pandas as pd

def tender_screens(bids):
    """Return CV, relative distance, and gap for one tender.
    Requires at least 4 bids so the losers' standard deviation is meaningful."""
    b = np.sort(np.asarray(bids, dtype=float))
    if len(b) < 4:
        return {"n_bids": len(b), "cv": np.nan, "rd": np.nan, "gap_pct": np.nan}
    cv = b.std(ddof=1) / b.mean()
    s_losers = b[1:].std(ddof=1)
    rd = (b[1] - b[0]) / s_losers if s_losers > 0 else np.nan
    gap = (b[1] - b[0]) / b[0]
    return {"n_bids": len(b),
            "cv": round(cv, 4),
            "rd": round(rd, 3),
            "gap_pct": round(100 * gap, 2)}

tenders = {
    "T1": [100, 106, 108, 105, 107],   # tightly clustered cover bids
    "T2": [92, 95, 101, 108, 117],     # widely dispersed bids
}

print(pd.DataFrame({k: tender_screens(v) for k, v in tenders.items()}).T)
```

**Output** (hand-computed for this hypothetical data; formatting may differ by pandas version):

| Tender | n_bids | cv | rd | gap_pct |
| --- | --- | --- | --- | --- |
| T1 | 5 | 0.0296 | 3.873 | 5.00 |
| T2 | 5 | 0.0986 | 0.317 | 3.26 |

**Interpretation:** T1 has a low CV and a high RD, which is the pattern expected from a rotation-style tender with cover bids. T2 looks like a dispersed, competitive tender. Neither result proves anything alone, and thresholds must be calibrated on comparable data.

#### Example: SQL for Related Bidders in the Same Tender

```sql
-- Behavior may vary by database dialect; normalize text fields first.
SELECT
    a.tender_id,
    a.bidder_id AS bidder_1,
    b.bidder_id AS bidder_2,
    CASE
        WHEN ma.bank_account_no = mb.bank_account_no               THEN 'BANK_ACCOUNT'
        WHEN ma.phone_no        = mb.phone_no                      THEN 'PHONE'
        WHEN UPPER(TRIM(ma.address)) = UPPER(TRIM(mb.address))     THEN 'ADDRESS'
        WHEN ma.director_tax_id = mb.director_tax_id               THEN 'COMMON_DIRECTOR'
    END AS match_type
FROM bids a
JOIN bids b
  ON  a.tender_id = b.tender_id
  AND a.bidder_id < b.bidder_id           -- avoids self-pairs and duplicates
JOIN bidder_master ma ON ma.bidder_id = a.bidder_id
JOIN bidder_master mb ON mb.bidder_id = b.bidder_id
WHERE ma.bank_account_no = mb.bank_account_no
   OR ma.phone_no        = mb.phone_no
   OR UPPER(TRIM(ma.address)) = UPPER(TRIM(mb.address))
   OR ma.director_tax_id = mb.director_tax_id;
```

A match is a lead and not a conclusion. Shared business addresses (office buildings, registered agents) can be innocent, so each hit needs corroboration.

#### Bid Document Forensics

- Compare **file metadata** (author, creator software, creation and modification timestamps) across competing bids.
- Look for **shared typographical errors, formatting, and calculation mistakes**.
- Check whether **price build-ups** (labor, material, overhead) use identical or proportionally scaled figures.
- Examine **bid envelopes, stamps, fax headers, and submission logs** for evidence that one party handled several bids.
- Compare **bid security instruments** (issuer, sequential numbers, same signatory).

### Forensic Accounting Evidence: Following the Money

Bid rigging is an agreement, so proof often comes from tracing the consideration that holds it together.

| Where to look | What to look for |
| --- | --- |
| **Subcontract and supplier payments** by a winning bidder | Payments to losing bidders for work not performed, duplicated, or priced above market |
| **Direct compensation payments** | Transfers to competitors timed shortly after awards, often calculated as a percentage of contract value |
| **Consulting and commission accounts** | Payments to intermediaries with no deliverables, or to entities linked to an insider |
| **Trade association and "dues" accounts** | Unusual fees or cash flows to associations used as cover for meetings or payments |
| **Cash withdrawals and petty cash** | Cash used to fund kickbacks |
| **Expense reports and gifts** | Hospitality for procurement staff, travel for competitors' meetings |
| **Journal entries and reclassifications** | Payments relabeled to disguise their purpose, or accruals reversed after award |
| **Insider's finances** | Deposits, asset purchases, and property transfers that the person's income cannot explain |
| **Bank records of the cartel participants** | Reciprocal transfers, round-tripping, and offshore intermediaries |
| **Contract performance records** | Delivered quantity and quality versus paid quantity; change-order approvals |

**Key Points**

- A payment from a winner to a loser is not itself unlawful, since genuine subcontracting exists. The test is whether the work was real, priced at market, and independently negotiated.
- The accountant's contribution is **quantification**: the size of the side payments, the cash flows to insiders, and the overcharge.

### Worked Example: Quantifying the Overcharge

**Facts:** A municipality awarded 20 resurfacing contracts during a period in which five contractors rotated wins. The average awarded price was $2.4 million per contract. After the arrangement was exposed and new bidders entered, a comparable set of contracts (adjusted for inflation, scope, and location) averaged $2.0 million. A cartel side-payment of 1% of each contract price was paid by the winner to each of the four losing members.

**Step 1: Total paid during the cartel period**

$$20 \times 2.4 = 48.0 \text{ (millions)}$$

**Step 2: But-for (competitive) price for the same contracts**

$$20 \times 2.0 = 40.0 \text{ (millions)}$$

**Step 3: Estimated overcharge**

$$48.0 - 40.0 = 8.0 \text{ (millions)}$$

**Step 4: Overcharge as a percentage of the but-for price**

$$\frac{2.4 - 2.0}{2.0} = 0.20 \;(20\%)$$

**Step 5: Overcharge as a share of the amount paid**

$$\frac{8.0}{48.0} \approx 0.1667 \;(16.67\%)$$

**Step 6: Side payments to losing members (1% of price to each of 4 losers per contract)**

$$0.01 \times 2.4 \times 4 = 0.096 \text{ per contract (millions)}$$



$$0.096 \times 20 = 1.92 \text{ (millions)}$$

**Step 7: Potential statutory multiplier (illustrative)**

Where trebling of damages applies (for example, a private civil antitrust claim by a direct purchaser in the US), the starting exposure is:

$$3 \times 8.0 = 24.0 \text{ (millions)}$$

**Interpretation:**

- The **overcharge estimate ($8.0 million)** depends on a defensible but-for benchmark. The benchmark approach shown is a **before-and-after** comparison. Other accepted methods include a **yardstick** comparison with comparable unaffected markets and **regression models** that control for cost and demand factors. Adverse experts will challenge the benchmark, so adjustments for input costs, scope, timing, and location must be documented.
- The **side payments ($1.92 million)** are not the buyer's loss. They show how the cartel shared its gains and are evidence of the agreement.
- Trebling, offsets, settlement credits, and the treatment of indirect purchasers differ by jurisdiction and claim type, so the multiplier above is illustrative and must be confirmed with counsel.
- [Unverified] Published reviews of cartel overcharges often report median figures in the range of roughly 20% to 30%, with wide variation by case and method. These figures should be checked against the primary studies before being cited.

**Insider-assisted variant:** If a procurement official received a kickback of 3% of contract value, the amount would be $0.03 \times 48.0 = 1.44$ million. Tracing that amount to the official's accounts or assets is the key to proving the corrupt link.

### Financial Reporting and Audit Consequences

| Issue | Consequence |
| --- | --- |
| **Buyer: inflated purchase costs** | Overstated expense or capitalized asset cost; possible impairment of assets built at inflated prices |
| **Buyer: recoveries** | Potential gain contingency (recognized only when realized under US GAAP; IFRS recognizes when virtually certain) |
| **Cartel participant: fines, damages, settlements** | Provision or accrual if a loss is probable and reasonably estimable (ASC 450-20) or if an outflow is probable and reliably estimable (IAS 37); otherwise disclosure of the contingency |
| **Cartel participant: revenue from tainted contracts** | Questions about collectibility, contract enforceability, and the risk of clawback |
| **Cartel participant: side payments and kickbacks** | Misclassified as cost of sales, consulting, or subcontracting; possible books-and-records violations |
| **Tax** | Fines, bribes, and illegal payments are non-deductible in many jurisdictions (verify local rules) |
| **Internal control over financial reporting** | Possible significant deficiency or material weakness if management override or inadequate procurement controls enabled the scheme |
| **Debarment risk** | Loss of public-sector revenue; going-concern and disclosure implications |
| **Disclosure** | Subsequent-events and legal-proceedings disclosure; management representation issues |

**Auditor responsibilities (summary):**

- Under fraud standards (for example, ISA 240), consider bid rigging and procurement corruption in the fraud risk assessment where procurement is significant.
- Under non-compliance standards (for example, ISA 250, PCAOB AS 2405, AU-C 250), if the auditor becomes aware of possible illegal acts such as antitrust violations, the auditor evaluates their effect on the financial statements, communicates with those charged with governance, and considers the implications for the audit.
- Management and governance communications should be documented, and legal counsel should be consulted regarding reporting obligations.

### Investigation and Evidence

**Evidence hierarchy for establishing a bid-rigging agreement**

1. **Direct evidence**: recordings, emails, texts, meeting notes, and bid-allocation schedules, or testimony from a cooperating participant (often a leniency applicant).
2. **Financial tracing**: side payments, subcontract flows, and kickbacks that connect cartel members or a buyer-side insider.
3. **Document evidence**: identical errors, shared metadata, shared handling of bid documents.
4. **Procurement records**: leaked estimates, altered bids, accepted late submissions, unexplained specification changes.
5. **Economic and statistical evidence**: rotation patterns, clustering, entry effects. This is supportive and rarely sufficient alone.

**Sequence of work (general principle):** secure and preserve data before any party is alerted, analyze the data to develop leads, trace money, and conduct interviews last, beginning with neutral process witnesses and ending with the subjects.

**Legal cautions:**

- Competition authorities often have powers (such as unannounced inspections) that private investigators lack. Self-reporting through a **leniency or immunity program** can be time-critical, since benefits generally go to the first applicant, so counsel should be involved at the earliest stage.
- Employment, privacy, data-protection, and privilege rules vary by jurisdiction. Interview warnings (such as *Upjohn* warnings in the US) and the handling of personal data require legal advice.
- Evidence must be preserved with documented chain of custody.

### Prevention and Control Design

| Control | Purpose |
| --- | --- |
| **Independent cost estimates**, kept confidential and prepared before bids are received | Provide a benchmark and reduce estimate leakage |
| **Certificates of independent bid determination** (non-collusion declarations), signed by bidders | Create a documented representation that a false statement later contradicts |
| **Broader solicitation** and attracting new or out-of-area bidders | Raise competition and disrupt rotation |
| **Randomized or varied tender timing, size, and structure** | Make rotation and allocation harder to coordinate |
| **Limiting information disclosed at bid opening** (for example, publishing the winner and price but not every bidder's line items, where permitted) | Reduce the ability to monitor and punish cheating |
| **E-procurement with audit trails** | Preserve timestamps, access logs, and document metadata |
| **Segregation of duties** across needs definition, specification, evaluation, award, and payment | Prevent a single insider from controlling the process |
| **Evaluation committees with rotating membership and conflict declarations** | Reduce the risk of captured evaluators |
| **Subcontractor disclosure and approval** | Reveal side deals with losing bidders |
| **Change-order controls** (independent review, caps, pricing against the original bid) | Counter low-ball and change-order schemes |
| **Procurement data analytics** (screens and link analysis on all tenders) | Detect patterns early and deter participants |
| **Anti-collusion and right-to-audit clauses**, termination rights, and liquidated damages | Provide contractual remedies and access to records |
| **Whistleblower channels with anti-retaliation protection**, and awareness of leniency programs | Tips are consistently a leading detection source in occupational fraud studies |
| **Training** of procurement staff on indicators and reporting duties | Improve recognition and escalation |

### Case Illustrations

These cases are summarized at a high level to illustrate patterns. Specific facts, dates, and amounts should be confirmed against primary sources (court records, regulator decisions) before being cited.

- **Heavy electrical equipment conspiracy (US, 1950s to 1961):** Executives of major manufacturers coordinated bids on electrical equipment sold to utilities and government buyers. The conspiracy reportedly used a rotation scheme based on a rule tied to the phases of the moon, and led to convictions and prison sentences for several executives. *Pattern: systematic rotation by senior managers, and a landmark for criminal enforcement.*
- **Operation Ill Wind (US, from the late 1980s):** An investigation into defense procurement found that officials and consultants had traded confidential bidding and source-selection information in return for payments, resulting in many convictions. *Pattern: insider-assisted bid manipulation through information leaks.*
- **UK construction cover pricing (2009):** The UK Office of Fair Trading found that more than 100 construction firms had engaged in cover pricing (submitting bids intended to lose) in tenders, and imposed fines in the region of £129 million. *Pattern: widespread cover bidding across many tenders.*
- **Petrobras and Operation Car Wash (Brazil, from 2014):** Investigators alleged that a group of construction and engineering firms coordinated bids for contracts with a state-owned oil company and paid kickbacks to officials and intermediaries. *Pattern: hybrid cartel plus corrupt insiders, with proceeds routed through intermediaries and offshore accounts.*

### Common Pitfalls

- **Treating a small number of bidders as proof of collusion.** Thin markets can produce few bidders for legitimate reasons (specialization, capacity, geography).
- **Confusing parallel pricing with an agreement.** In many jurisdictions, similar prices alone, without evidence of an agreement, do not establish a violation.
- **Relying on one screen.** Each screen has false positives, so convergent indicators are needed.
- **Ignoring legitimate teaming.** Joint bids, subcontracting, and consortia can be pro-competitive when bidders lack capacity to bid alone.
- **Weak but-for benchmarks.** Failing to adjust for input costs, scope, location, timing, and market conditions undermines the overcharge estimate.
- **Missing the insider.** Focusing only on the bidders can overlook a buyer-side official who supplied information or protection.
- **Tipping off.** Confronting suspects or alerting the buyer's staff before evidence is preserved can lead to destruction of documents.
- **Overlooking the accounting evidence.** Side payments are often disguised as subcontracts, consulting, or association dues.
- **Misapplying statutory multipliers.** Trebling, offsets, and indirect-purchaser rules vary, so exposure estimates need legal review.

### Checkpoints

Before advancing, test whether you can explain and apply each of the following.

1. **Distinguish:** What is the difference between cover bidding and bid suppression, and why would a cartel often use both?
2. **Explain:** Why is the appearance of losing bidders as subcontractors on the winner's project a significant red flag, and what must be tested before concluding it is improper?
3. **Compute:** Twelve contracts were awarded during a rotation period at an average price of $3.2 million. A defensible but-for average price is $2.8 million. Calculate the total paid, the estimated overcharge, the overcharge as a percentage of the but-for price, and as a share of the amount paid.
4. **Compute:** A tender produced bids of 90, 96, 97, 98, and 99. Calculate the percentage gap and the relative distance.
5. **Apply:** Name three types of accounting evidence that could show a winning bidder compensated competitors for losing, and one control the buyer could introduce to make the arrangement harder to conceal.
6. **Link:** Which accounting standards govern the recognition of fines and damages arising from a cartel, and what is the recognition threshold under each?

**Answer key (brief):**

1. Cover bidding is submitting a bid designed to lose, while bid suppression is withholding or withdrawing a bid. A cartel may use both: some members suppress bids while others submit cover bids so that the tender still appears competitive and meets minimum-bidder requirements.
2. It suggests that the losing bidder was compensated through the subcontract. It must be tested for whether the work was genuinely performed, priced at market, necessary, and independently negotiated.
3. Total paid is $12 \times 3.2 = 38.4$ million. The but-for amount is $12 \times 2.8 = 33.6$ million. The overcharge is $4.8$ million. As a percentage of the but-for price it is $\frac{0.4}{2.8} \approx 14.29\%$, and as a share of the amount paid it is $\frac{4.8}{38.4} = 12.5\%$.
4. The gap is $\frac{96-90}{90} \approx 6.67\%$. The losing bids are 96, 97, 98, and 99, with standard deviation $s_L = \sqrt{\frac{5}{3}} \approx 1.291$. Relative distance is $\frac{6}{1.291} \approx 4.65$.
5. Examples: payments to competitors for vague subcontract or consulting services, payments calculated as a percentage of contract value, and journal entries reclassifying payments. Controls: subcontractor disclosure and approval, right-to-audit clauses, or certificates of independent bid determination.
6. ASC 450-20 (US GAAP) requires accrual when a loss is probable and reasonably estimable, with disclosure otherwise for reasonably possible losses. IAS 37 (IFRS) requires a provision when an outflow is probable and can be reliably estimated, with disclosure of contingent liabilities otherwise.

### Related Topics

- Conflicts of interest and undisclosed related parties
- Kickback schemes and bribery red flags in procurement
- Shell companies and phantom vendors
- Procurement data analytics and statistical screening
- Cartel damages estimation and expert economic evidence
- Leniency programs and cooperation in competition enforcement
- Contract change-order abuse and cost overrun fraud
- Foreign Corrupt Practices Act and anti-bribery compliance programs
- Asset tracing and recovery from corrupt insiders
- Audit responses to non-compliance with laws and regulations