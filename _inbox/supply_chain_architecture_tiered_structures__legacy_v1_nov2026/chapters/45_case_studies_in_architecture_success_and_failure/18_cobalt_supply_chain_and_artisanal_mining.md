## Cobalt Supply Chain and Artisanal Mining


Cobalt is a critical input for lithium-ion battery cathodes, superalloys, hard metals, and catalysts. Its supply chain is a textbook case of how a tiered structure can fail and how it can be partly repaired. Most mined cobalt is a by-product of copper and nickel production, supply is geographically concentrated, refining is concentrated in a different country from mining, and part of the ore at the bottom tier is dug by hand by informal miners. The chain therefore combines human-rights and provenance risk, geopolitical risk, and price volatility, and each has produced distinct architectural responses.

**Key Points**

- A **tiered supply chain** organizes suppliers by contractual distance from the final assembler. In cobalt, the deepest tiers (mine, trader, intermediate producer) are the least visible, and they are also where the highest-severity risks sit.
- Industrial mines and artisanal and small-scale mining (ASM) feed the same intermediate products. After hydroxide processing the two streams are physically commingled, so provenance cannot be recovered from the product itself.
- Supply is highly concentrated: the Democratic Republic of the Congo (DRC) dominates mining, and China dominates refining.
- State intervention is now a primary supply risk. The DRC replaced a cobalt export ban that ran from February through October 2025 with a quota system, and its regulator ARECOMS intends to keep the 2026 and 2027 quotas unchanged for now. [fastmarkets](https://www.fastmarkets.com/insights/drc-may-reduce-cobalt-quota-if-market-needs-rebalancing-arecoms-says-exclusive/)
- Effective responsible-sourcing architectures audit at the choke point (refiners and smelters), formalize rather than abandon ASM, and reduce dependence through chemistry change and recycling.

### Cobalt in the Value Chain

| Stage | Product | Notes |
| --- | --- | --- |
| Mining | Copper-cobalt ore | Cobalt is mostly a by-product of copper (DRC Copperbelt) or nickel (laterite processing in Indonesia and elsewhere) |
| Concentration and leaching | Cobalt hydroxide (mixed hydroxide precipitate, MHP, in nickel routes) | Main export intermediate from the DRC |
| Refining | Cobalt sulfate, oxide, metal | Chemical conversion is concentrated in China |
| Precursor and cathode manufacturing | Cathode active material (e.g., NMC, NCA) | Cobalt-free LFP cathodes bypass this demand |
| Cell, pack, and end-product assembly | Batteries in vehicles, electronics, storage | Brand owners carry reputational exposure |

Batteries are the largest end use, with the remainder going to superalloys, hard metals, catalysts, magnets, and pigments [Unverified: end-use shares vary by year and source].

Because cobalt is mostly a by-product, its supply responds weakly to cobalt prices in the short run. Output is driven by copper and nickel economics, which makes the cobalt market prone to sharp price swings when a policy or demand shock hits.

### Tiered Structure of the Cobalt Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 540" width="860" height="540" role="img" aria-labelledby="svgcob">
<title id="svgcob">Cobalt Supply Chain Tiers and Commingling Point (svg_diagram)</title>
<rect width="860" height="540" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Cobalt Supply Chain Tiers and Commingling Point (svg_diagram)</text>
<rect x="20" y="50" width="300" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="170" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Industrial Mining</text>
<text x="170" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Large-scale copper-cobalt operations</text>
<rect x="350" y="50" width="300" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="500" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Artisanal and Small-Scale Mining</text>
<text x="500" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Diggers, cooperatives, hand-dug ore</text>
<rect x="20" y="135" width="300" height="55" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="170" y="158" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">On-site Concentrators</text>
<text x="170" y="177" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Audited operator, known chain of custody</text>
<rect x="350" y="135" width="300" height="55" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="500" y="158" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Traders and Depots, or EGC Channel</text>
<text x="500" y="177" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Informal buyers vs. state-designated buyer</text>
<rect x="80" y="215" width="510" height="55" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="335" y="238" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Hydroxide and Intermediate Producers</text>
<text x="335" y="257" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Commingling point: ore streams blend, provenance blurs</text>
<rect x="80" y="295" width="510" height="55" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="335" y="318" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Refiners: Sulfate, Oxide, Metal</text>
<text x="335" y="337" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Chemical conversion concentrated in China</text>
<rect x="80" y="375" width="510" height="55" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="335" y="398" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Precursor and Cathode Manufacturers</text>
<text x="335" y="417" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Converts cobalt chemicals into cathode material</text>
<rect x="80" y="455" width="510" height="55" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="335" y="478" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Cell Makers, Pack Integrators, Brand Owners</text>
<text x="335" y="497" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Vehicle and electronics brands carry reputational exposure</text>
<line x1="170" y1="110" x2="170" y2="133" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="500" y1="110" x2="500" y2="133" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="170" y1="190" x2="170" y2="213" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="500" y1="190" x2="500" y2="213" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="335" y1="270" x2="335" y2="293" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="335" y1="350" x2="335" y2="373" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="335" y1="430" x2="335" y2="453" stroke="#374151" stroke-width="1.5" marker-end="url(#arrc)" />
<line x1="670" y1="50" x2="670" y2="190" stroke="#6b7280" stroke-width="3" />
<text x="682" y="95" font-family="sans-serif" font-size="12" font-weight="bold" fill="#374151">Deepest tiers</text>
<text x="682" y="112" font-family="sans-serif" font-size="11" fill="#1f2937">Industrial: auditable</text>
<text x="682" y="127" font-family="sans-serif" font-size="11" fill="#1f2937">Artisanal: weak visibility</text>
<line x1="670" y1="215" x2="670" y2="270" stroke="#b45309" stroke-width="3" stroke-dasharray="8 5" />
<text x="682" y="238" font-family="sans-serif" font-size="12" font-weight="bold" fill="#b45309">Commingling</text>
<text x="682" y="255" font-family="sans-serif" font-size="11" fill="#1f2937">Origin not recoverable</text>
<line x1="670" y1="295" x2="670" y2="350" stroke="#15803d" stroke-width="3" />
<text x="682" y="318" font-family="sans-serif" font-size="12" font-weight="bold" fill="#15803d">Audit choke point</text>
<text x="682" y="335" font-family="sans-serif" font-size="11" fill="#1f2937">Few refiners, many mines</text>
<line x1="670" y1="375" x2="670" y2="510" stroke="#0369a1" stroke-width="3" />
<text x="682" y="440" font-family="sans-serif" font-size="12" font-weight="bold" fill="#0369a1">Disclosure layer</text>
<text x="682" y="457" font-family="sans-serif" font-size="11" fill="#1f2937">Reporting and regulation</text>
</svg>

The structural lesson is that the number of nodes shrinks sharply toward the middle of the chain. A very large number of diggers and traders feed a small number of refiners. That bottleneck is both the place where provenance is lost and the most efficient place to enforce controls.

### Artisanal and Small-Scale Mining

**Artisanal and small-scale mining (ASM)** refers to low-mechanization mining, often hand-dug, carried out by individuals, families, or cooperatives, frequently outside formal concession arrangements. In the DRC Copperbelt (centered on Lualaba province and the town of Kolwezi), ASM miners dig copper-cobalt ore, often on or near industrial concessions.

**Scale and livelihoods.** EGC estimates that the artisanal sector employs 1.5 to 2 million people and supports more than 10 million others. Estimates of ASM's share of cobalt output differ widely by source and year. Historical estimates of ASM as a share of DRC cobalt mine production range from 15% to 30%, while a 2025 analysis put ASM at only about 2% of global cobalt output in 2024, mainly because large-scale output grew. More recent trade reporting cites roughly 15% to 25% of DRC output. [Unverified: the discrepancy reflects differing methodology; treat any single figure with caution.] [Facebook Bankable LinkedIn Bankable +2](https://bankable.africa/en/mining/1911-2017-drc-showcases-1-000-tons-of-artisanal-cobalt-as-egc-pushes-for-sector-reform)

**Typical risk profile.**

- **Safety:** unsupported tunnels, collapse risk, and dust and cobalt exposure.
- **Labor:** child labor, with a commonly cited 2014 UNICEF estimate of tens of thousands of children working in southern DRC mines across all minerals [Unverified: exact figures are contested].
- **Land and tenure:** diggers working on industrial concessions, creating conflict with licensed operators.
- **Commercial:** weak price power, informal buyers, and unpredictable access to formal markets.

**Why ASM enters formal chains.** ASM ore is sold to traders and depots, then processed by intermediate producers. At the hydroxide stage it is blended with industrial feedstock. Without controls, downstream buyers cannot distinguish the two streams.

**Formalization architecture in the DRC.**

- Entreprise Générale du Cobalt (EGC) was created in 2019 and is in principle the only company authorized to buy, process, and export artisanally mined cobalt. [ecofinagency](https://www.ecofinagency.com/news-industry/1302-52894-european-companies-expand-into-congo-s-artisanal-cobalt-industry)
- A 2018 decree designated cobalt, coltan, and germanium as strategic minerals, placing their production and export under enhanced state oversight. [africanminingmarket](https://africanminingmarket.com/congo-creates-strategic-cobalt-reserve-to-influence-supply-and-prices/25426/)
- EGC piloted sites around Kolwezi on parts of five mining permits belonging to its main shareholder, the state miner Gécamines. [mining](https://www.mining.com/web/congo-artisanal-cobalt-monopoly-can-launch-in-months-ceo-says/)
- By 2026 regulators moved ahead with designated artisanal mining zones (ZEA), and in July 2026 more than 5,000 artisanal miners were reportedly relocated to the first such zone, ZEA 786 at the Kasulo site in Kolwezi. [fastmarkets](https://www.fastmarkets.com/insights/drcs-artisanally-mined-cobalt-supplier-enters-top-5-exporters-in-h1-2026/)
- In the first half of 2026 EGC exported about 3,531 tonnes of contained cobalt, equivalent to roughly 9,948 tonnes of hydroxide, ranking as the fifth-largest hydroxide exporter among the country's operators. [metal](https://news.metal.com/newscontent/104103746-egc-becomes-drcs-fifth-largest-cobalt-hydroxide-exporter-in-h1)
- A government audit and a temporary ban on artisanal mining in December 2025 and January 2026 reportedly prompted civil unrest. [fastmarkets](https://www.fastmarkets.com/insights/drcs-artisanally-mined-cobalt-supplier-enters-top-5-exporters-in-h1-2026/)
- EGC has reported shipping 100% of its allocated export quota since the system began. [kitco](https://www.kitco.com/news/off-the-wire/2026-08-28/congos-egc-eyes-battery-maker-deals-after-filling-cobalt-quotas)

### DRC Export Controls and Market Shock

```mermaid
flowchart LR
    A["Feb 2025: export ban begins"] --> B["Mid 2025: suspension extended"]
    B --> C["16 Oct 2025: quota system starts"]
    C --> D["2026: annual quota 96,600 t including 9,600 t strategic"]
    D --> E["Jun 2026: unused H1 quotas forfeited to strategic pool"]
    E --> F["2027: same annual volume, subject to quarterly adjustment"]
    A --> G["Price rises, destocking, Indonesia and recycling ramp"]
    G --> D
```

**What happened**

- ARECOMS Decision 004/2025 extended the suspension of exports to 15 October 2025, applying to industrial, semi-industrial, small-scale, and artisanal output, with a quota-based system starting 16 October 2025. [iea](https://www.iea.org/policies/29138-drc-arecoms-decision-no-0042025-cobalt-quota-system)
- The 2026 annual quota is 96,600 tonnes, of which 87,000 tonnes is distributed pro rata to producers and 9,600 tonnes is retained under ARECOMS discretion. The base volume equates to 7,250 tonnes per month of contained cobalt in hydroxide. [benchmarkminerals](https://source.benchmarkminerals.com/article/drc-to-lift-cobalt-export-ban-and-impose-quotas-through-2027)
- Reporting describes the annual quota as less than half of the country's 2024 output, and a separate order bans exports of copper and cobalt concentrates to push processing into the country. [riotimesonline](https://www.riotimesonline.com/dr-congo-cobalt-export-quotas-2026/)
- ARECOMS ruled that first-half 2026 quotas unused by 30 June are forfeited and reassigned to the strategic quota, and that only shipments declared in the customs system by 5 July qualify. [metal](https://news.metal.com/newscontent/103980177-congo-withdraws-unused-cobalt-export-quotas)
- ARECOMS may withdraw quotas from companies that process third-party or artisanal cobalt outside the EGC channel. This makes EGC the de facto legal pathway for ASM cobalt. [iea](https://www.iea.org/policies/29138-drc-arecoms-decision-no-0042025-cobalt-quota-system?page=9)
- The state also created a strategic reserve for cobalt and other critical minerals, which lets it stockpile unused quota. [africanminingmarket](https://africanminingmarket.com/congo-creates-strategic-cobalt-reserve-to-influence-supply-and-prices/25426/)

**Market effect**

- The Fastmarkets standard-grade cobalt price rose from about $9.95 per lb on 20 February 2025, before the ban, to about $23.53 per lb in early November 2025. [mmta](https://mmta.co.uk/cobalt-beyond-the-congo-a-search-for-supply-alternatives/)
- Benchmark analysis projected that quotas would cut ex-DRC stocks to about one month of demand by the fourth quarter of 2026. [benchmarkminerals](https://source.benchmarkminerals.com/article/drc-to-lift-cobalt-export-ban-and-impose-quotas-through-2027)
- Prices later softened in some segments as demand weakened and alternative feedstocks grew [Unverified: trade reports in late 2026 indicate weak Chinese cobalt salt prices; verify current quotes].
- Both the DRC and Indonesia now treat output and export limits as ongoing policy tools for managing price rather than emergency measures. [environmentenergyleader](https://www.environmentenergyleader.com/articles/45518-indonesia-nickel-congo-cobalt-quotas-reset-battery-supply)

Quota rules, deadlines, and allocations have been revised repeatedly. Treat any specific number or date as a snapshot and verify it against the regulator's latest notices.

### Concentration and Structural Risk

**Concentration data**

- Global mined cobalt supply was flat at about 270 kt in 2025, with the DRC at 73% of mined supply, while refined output was about 240 kt with China at 79%. [cobaltinstitute](https://www.cobaltinstitute.org/wp-content/uploads/2026/05/Cobalt-Market-Report-2025.pdf)
- The DRC share fell from 77% in 2024 to 73% in 2025, while Indonesia rose to 14% from 11%. [cobaltinstitute](https://www.cobaltinstitute.org/?p=33002)
- S&P Global Market Intelligence data put Indonesia at 38,324 tonnes in 2025, or 18.3% of global output, up from 0.69% in 2020. The difference from the other source reflects methodology and definitions [Unverified]. [ima-api](https://ima-api.org/proposed-cobalt-reclassification-royalties-threaten-indonesian-ramp-up-experts/)

The Herfindahl–Hirschman Index (HHI) measures concentration from shares $s_i$ expressed in percent:

$$HHI = \sum_{i=1}^{n} s_i^2$$

**Example**

Using only the two largest shares gives lower bounds, because every remaining supplier adds a non-negative term:

- Mined supply: $HHI \ge 73^2 + 14^2 = 5329 + 196 = 5525$
- Refined supply: $HHI \ge 79^2 = 6241$

Both values far exceed the 2,500 level conventionally treated as highly concentrated in competition analysis [Inference: the threshold is borrowed from antitrust practice, not a supply-risk standard].

**Hidden Tier-N dependencies.** Indonesian nickel-cobalt output depends on high-pressure acid leaching, which consumes sulfur. Industry reporting linked a sulfur supply disruption connected to geopolitical conflict to reduced Indonesian HPAL output estimates. This is an example of a risk that sits several tiers below the buyer's visible suppliers. [cobaltinstitute](https://www.cobaltinstitute.org/wp-content/uploads/2026/07/Biannual-Cobalt-Market-report-H1-2026.pdf)

**Policy risk in the alternative source.** Proposals in Indonesia to reclassify cobalt and apply royalties could affect the expected ramp-up. [ima-api](https://ima-api.org/proposed-cobalt-reclassification-royalties-threaten-indonesian-ramp-up-experts/)

### Responsible Sourcing Frameworks and Regulation

```mermaid
flowchart TD
    S1["1. Establish management systems and supplier policy"] --> S2["2. Identify and assess risks in the chain"]
    S2 --> S3["3. Design and implement a risk-response strategy"]
    S3 --> S4["4. Independent third-party audit at chain choke points"]
    S4 --> S5["5. Publicly report on due diligence"]
    S5 --> S2
```

- **OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas.** The five-step framework above is the common reference model. Audits focus on refiners and smelters because they are the choke point.
- **Industry programs.** Examples include the Responsible Minerals Initiative's assurance process for refiners, the Cobalt Institute's assessment framework, and multi-stakeholder pilots such as the Fair Cobalt Alliance [Unverified: program scope and membership change over time]. In 2025, third-party responsible sourcing and due diligence assessments covered about 78% of global mined cobalt output and 88% of refined output. [cobaltinstitute](https://www.cobaltinstitute.org/?p=33002)
- **US conflict minerals rule.** Cobalt is not among the minerals (tin, tantalum, tungsten, gold) covered by Section 1502 of the Dodd-Frank Act, so there is no equivalent statutory reporting for cobalt in that regime.
- **EU Batteries Regulation (EU) 2023/1542.** Regulation (EU) 2025/1561, published on 30 July 2025, postponed the due diligence requirements to 18 August 2027. From that date operators must run due diligence policies covering cobalt, natural graphite, lithium, and nickel, verified by a notified body. The postponement did not change the substance of the due diligence framework. Recycled-content disclosure for cobalt, lead, lithium, and nickel applies from 18 August 2028 for EV, SLI, and specified industrial batteries. The Commission's deadline for publishing due diligence guidance was set for 26 July 2026. [Unverified: confirm whether the guidance has been published and any later amendments to scope or thresholds.] [blog 2025 eu postpones battery due diligence obligations to 2027 +4](https://greensofttech.com/fr/blog-2025-eu-postpones-battery-due-diligence-obligations-to-2027/)
- **Litigation and reputational pressure.** NGO reports from 2016 onward linked electronics and automotive brands to cobalt from artisanal mines. A US lawsuit filed in 2019 by a human-rights group against several technology companies was ultimately dismissed on standing and causation grounds [Unverified: procedural details]. The case shows that legal accountability is difficult to establish in deep, commingled chains, so reputational and contractual mechanisms carry more weight.

### Traceability Architecture

**Chain-of-custody models**

| Model | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| Identity preserved | Single origin tracked from source to product | Strongest provenance | Requires physical segregation; costly |
| Segregated | Material from verified sources kept apart from others | Strong claims | Needs dedicated lines or batches |
| Mass balance | Verified inputs are tracked as a ledger; outputs claimed cannot exceed verified inputs | Practical in commingled processes | Product is not physically traceable |
| Book and claim | Certificates traded independent of physical flow | Low operational cost | Weakest link to physical material |

**Data capture points**

- Bag or lot tags at the digging site or designated zone.
- Weighing and grading at buying centers.
- Lot-level records at the hydroxide producer.
- Batch records and assay results at the refiner.
- Linked records through precursor, cathode, and cell makers to the pack.

**Control weaknesses.** Tag laundering, falsified documents, bag swapping at depots, and mixing of unverified material into verified lots. Mitigations include random sampling and assay reconciliation, tamper-evident tags, independent audit, and (still largely at a research stage) geochemical origin fingerprinting. Distributed-ledger pilots have been run by technology providers and automotive firms to improve record integrity [Unverified: scope and results vary]. A ledger secures records after entry but cannot confirm that the physical input matches the first entry.

### Quantitative Models

#### Mass-Balance Rule

For a processing facility with recovery fraction $r$, verified input $V_{in}$, and total output sold as verified $V_{claim}$:

$$V_{claim} \le r \cdot V_{in}$$

**Example**

A refiner receives 300 t of verified feed and 700 t of unverified feed, with 95% recovery. Verified claim capacity is $0.95 \times 300 = 285$ t. Selling 250 t as verified leaves 35 t, so a later claim of 50 t must be rejected.

#### Price Pass-Through to Battery Cost

For cobalt content $c$ (kg per kWh), pack capacity $E$ (kWh), and a price change $\Delta P$ ($ per kg):

$$\Delta C_{pack} = c \cdot E \cdot \Delta P$$

**Example**

Assume (illustratively) $c=0.15$ kg per kWh and $E=75$ kWh. Take $10 per lb before the ban (about $22.05 per kg) and an assumed $25.4 per lb (about $56.00 per kg) as a mid-2026 level [Unverified: market quotes vary by grade and date]. Cobalt cost per kWh rises from about $3.31 to about $8.40, and pack cost rises by about $382. Cathode purchases price cobalt through intermediates with payables, so actual pass-through differs. The result shows why cobalt-rich chemistries are exposed to policy shocks and why designers shift toward lower-cobalt or cobalt-free cathodes.

#### Quota Arithmetic

Base quota of 87,000 t per year equals 7,250 t per month. Adding the 9,600 t strategic allocation gives the 96,600 t annual total. Because the strategic share (about 10%) is discretionary, buyers cannot treat the base quota as the whole of exportable supply.

### Practical Implementation

The following script implements the HHI bound, a mass-balance ledger, price pass-through, and quota arithmetic. Numeric output may vary slightly with Python version.

```python
LB_PER_KG = 2.20462


def hhi(shares_pct):
    """Herfindahl-Hirschman Index for shares expressed in percent."""
    return sum(s * s for s in shares_pct)


class MassBalanceLedger:
    """Mass-balance chain of custody: verified claims cannot exceed verified inputs."""

    def __init__(self, recovery=0.95):
        self.recovery = recovery
        self.verified_in = 0.0
        self.unverified_in = 0.0
        self.verified_sold = 0.0
        self.unverified_sold = 0.0

    def receive(self, tonnes, verified):
        if verified:
            self.verified_in += tonnes
        else:
            self.unverified_in += tonnes

    @property
    def verified_capacity(self):
        return self.verified_in * self.recovery - self.verified_sold

    @property
    def unverified_capacity(self):
        return self.unverified_in * self.recovery - self.unverified_sold

    def sell(self, tonnes, claim_verified):
        if claim_verified:
            if tonnes > self.verified_capacity + 1e-9:
                raise ValueError(
                    f"claim exceeds verified balance ({self.verified_capacity:.1f} t left)")
            self.verified_sold += tonnes
        else:
            if tonnes > self.unverified_capacity + 1e-9:
                raise ValueError("insufficient unverified balance")
            self.unverified_sold += tonnes


# 1) Concentration lower bounds (shares of mined and refined cobalt, percent)
print("mined HHI lower bound  :", hhi([73, 14]))
print("refined HHI lower bound:", hhi([79]))

# 2) Mass-balance ledger
led = MassBalanceLedger(recovery=0.95)
led.receive(300, verified=True)     # traceable artisanal feed
led.receive(700, verified=False)    # unverified feed
print("verified capacity (t)  :", led.verified_capacity)
led.sell(250, claim_verified=True)
try:
    led.sell(50, claim_verified=True)
except ValueError as e:
    print("rejected               :", e)
led.sell(665, claim_verified=False)
print("unverified left (t)    :", round(led.unverified_capacity, 1))

# 3) Cobalt price pass-through to a pack
co_kg_per_kwh, pack_kwh = 0.15, 75
for label, usd_per_lb in [("pre-ban", 10.0), ("mid-2026", 25.4)]:
    usd_per_kg = usd_per_lb * LB_PER_KG
    per_kwh = co_kg_per_kwh * usd_per_kg
    print(f"{label:8s} Co={usd_per_kg:6.2f}/kg  cost={per_kwh:5.2f}/kWh  pack={per_kwh * pack_kwh:7.2f}")
print("pack delta:", round((25.4 - 10.0) * LB_PER_KG * co_kg_per_kwh * pack_kwh, 2))

# 4) Quota arithmetic
base, strategic = 87_000, 9_600
print("monthly base quota:", base / 12, " annual total:", base + strategic)
```

**Output**

```text
mined HHI lower bound  : 5525
refined HHI lower bound: 6241
verified capacity (t)  : 285.0
rejected               : claim exceeds verified balance (35.0 t left)
unverified left (t)    : 0.0
pre-ban  Co= 22.05/kg  cost= 3.31/kWh  pack= 248.02
mid-2026 Co= 56.00/kg  cost= 8.40/kWh  pack= 629.97
pack delta: 381.95
monthly base quota: 7250.0  annual total: 96600
```

### Case Studies in Success and Failure

#### Failure: Opaque Tiers and Reputational Exposure

Before formal programs existed, brand owners typically knew their cell and cathode suppliers but not the mines. NGO investigations traced cobalt in consumer batteries back to artisanal sites with child labor and unsafe conditions. The architectural failure was that due diligence stopped at Tier 1 and Tier 2, while the risk sat at the deepest tier, beyond a commingling point that made provenance unrecoverable.

#### Partial Success: Choke-Point Audits

Industry assurance programs focused on a few hundred refiners and smelters rather than thousands of mines, leveraging the choke point. Coverage figures now show a large majority of mined and refined output assessed by third parties (see the 78% and 88% figures above). The limitation is that an audit of a refiner shows whether it runs a management system, not whether each lot is free of child labor, so residual risk remains at the artisanal end.

#### Formalization Experiment: EGC and Designated Zones

The EGC model tries to bring ASM into a traceable channel by designating zones, registering miners, and routing purchases through a single legal buyer. Evidence of scale exists: the first-half 2026 volumes and full use of its quota noted above. Open issues [Inference]:

- A single buyer can improve traceability but concentrates pricing power and governance risk.
- Relocating thousands of miners affects livelihoods, as the reported unrest around the 2025–2026 audit shows.
- Traceable volumes are small relative to total ASM output, so unformalized flows can persist.
- Downstream buyers must still verify the claims through audit rather than rely on state labeling alone.

#### Partnerships and Downstream Linkages

Eurasian Resources Group's African subsidiary signed a memorandum of understanding with EGC in February 2026 to support responsible artisanal cobalt mining. In December 2025, Mercuria formed a joint venture with EGC's parent Gécamines, backed by the US International Development Finance Corporation. EGC, EVelution Energy, and Trafigura announced a framework to route Congolese artisanal cobalt through Angola's Lobito rail corridor to a planned processing facility in Arizona, though that refinery was not yet processing at the time of the report. These moves show attempts to diversify away from single-country refining, but the refining gap persists until capacity is actually operating. [ERG Africa, EGC sign MoU to formalise responsible artisanal mining in the DRC +2](https://www.engineeringnews.co.za/article/erg-africa-egc-sign-mou-to-formalise-responsible-artisanal-mining-in-the-drc-2026-02-12)

#### Design-Out and Substitution

Chemistry change reduces exposure at the source. Cobalt-free LFP batteries reached an 82.4% share of China's battery production in August 2026, according to reported trade data. Analysts also expect recycled supply from retired batteries in China to cap price gains. [Unverified: figures are single-source trade statistics; verify against primary data.] Substitution moves risk from cobalt to other materials (such as lithium, iron, phosphate, and nickel) and does not eliminate supply-chain risk. [spglobal](https://www.spglobal.com/energy/en/news-research/latest-news/metals/101326-trade-review-asian-cobalt-market-to-remain-pressured-in-q4-amid-lackluster-demand)[spglobal](https://www.spglobal.com/energy/en/news-research/latest-news/metals/101326-trade-review-asian-cobalt-market-to-remain-pressured-in-q4-amid-lackluster-demand)

#### Success and Failure Factors

| Dimension | Success Pattern | Failure Pattern |
| --- | --- | --- |
| Visibility | Mapping to mine or zone, with lot-level records | Visibility ends at Tier 1 or Tier 2 |
| Audit placement | Third-party audit at the refiner choke point | Reliance on self-declaration |
| ASM engagement | Formalization with zones, buyers, and grievance channels | Blanket disengagement that pushes ASM to informal channels |
| Provenance integrity | Mass balance or segregation with reconciliation | Commingling without a ledger |
| Geographic risk | Multiple mining and refining sources | Single-country mining and refining dependence |
| Technology | Lower-cobalt and cobalt-free chemistries, recycling | Fixed high-cobalt designs |
| Policy readiness | Monitoring of quota and royalty changes | Static assumptions about export access |

### Risk Register and Mitigations

| Risk | Driver | Early Indicator | Mitigation |
| --- | --- | --- | --- |
| Human-rights exposure | ASM ore reaching formal chain | Unexplained volume growth at depots; refiners with weak audit status | Choke-point audit, mass balance, ASM formalization support |
| Export restriction | DRC quotas and bans | Regulator notices, quota forfeiture rules | Multi-source contracts, strategic stock, alternate feedstock |
| Price spike | Policy shock plus by-product inelasticity | Intermediate payables rising | Indexed long-term contracts, lower-cobalt design |
| Refining concentration | Chemical conversion in one country | Intermediate inventories at refiners | Qualify non-Chinese refining, recycle |
| Hidden Tier-N input | Reagents such as sulfur for HPAL | Reagent price or logistics disruption | Map inputs two tiers below material suppliers |
| Regulatory non-compliance | EU due diligence from August 2027 | Notified-body availability, guidance status | Gap assessment, supplier data collection, verification plan |
| Alternative-source policy | Indonesian royalties or quotas | Ministerial statements | Diversify across jurisdictions |

### Resilience and Sourcing Design Patterns

- **Choke-point enforcement.** Require refiner assurance status in supplier contracts and drop suppliers that fail or decline audit.
- **Lot-level data contracts.** Require suppliers to pass origin and chain-of-custody fields upstream, reconciled with assays.
- **Engage, do not simply exit.** Support formalization, safety, and price transparency at ASM sites; walking away can push ASM into informal channels where oversight is lower.
- **Multi-source and multi-region.** Qualify cobalt from industrial DRC, Indonesia, and recycled streams.
- **Chemistry flexibility.** Maintain cell designs that can switch between cobalt-bearing and cobalt-free cathodes.
- **Indexed long-term agreements.** Pair price formulas with ESG covenants and audit rights.
- **Closed-loop recycling.** Contract for end-of-life battery return to raise recycled share.
- **Regulatory readiness.** Align records to the EU due diligence requirements ahead of enforcement.

### Metrics and KPIs

| KPI | Definition | Purpose |
| --- | --- | --- |
| Mapped depth | Share of cobalt volume traced to mine or zone | Visibility |
| Audited refiner share | Share of cobalt purchased from refiners with current third-party assurance | Choke-point coverage |
| Mass-balance reconciliation variance | Verified claims vs. verified inputs | Provenance integrity |
| Source concentration (HHI) | HHI across mining and refining origin | Geographic risk |
| Cobalt intensity | kg cobalt per kWh across product portfolio | Exposure to price and policy |
| Recycled content share | Recycled cobalt as share of cobalt use | Substitution |
| Grievance cases resolved | Share of reported cases closed with remediation | Governance quality |
| Days of cover | Cobalt inventory vs. forecast use | Disruption buffer |

### Implementation Roadmap

1. **First 90 days.** Map cobalt-bearing products and suppliers to refiner level. Check refiner assurance status. Quantify cobalt intensity.
2. **3–12 months.** Require lot-level origin data from Tier 2 and Tier 3. Introduce mass-balance reconciliation. Set strategic stock targets. Begin supplier gap assessment against the EU due diligence timeline.
3. **1–3 years.** Qualify alternate sources and refiners. Contract with formalization programs. Increase recycled content. Develop chemistry flexibility in designs.
4. **Ongoing.** Monitor DRC and Indonesian policy notices, quota changes, and price signals, and refresh risk scoring each quarter.

### Trade-offs and Limitations

- **Mass balance is an accounting claim, not physical traceability.** It supports fair allocation of verified volume, but a given battery does not necessarily contain the verified atoms.
- **Formalization can displace people.** Zone relocation and licensing can exclude miners who lack registration or access.
- **Single-buyer models concentrate power.** They help enforcement but add pricing and governance risk [Inference].
- **Verification costs scale with depth.** Mapping to the mine for every lot is costly, so risk-based sampling is the pragmatic compromise.
- **Policy volatility.** Quotas, deadlines, and regulatory dates have changed repeatedly in 2025–2026, so figures here should be re-verified before use.
- **Substitution has limits.** Cobalt-free cathodes reduce one risk but not the broader battery-materials risk profile.

**Conclusion**

The cobalt chain shows both a classic failure mode and a partial repair. The failure was an architecture in which buyers saw only the upper tiers while the highest-severity risks sat at the artisanal base, hidden by commingling at the hydroxide stage. The repair has three layers: enforce controls at the refiner choke point, formalize artisanal mining instead of abandoning it, and reduce structural dependence through diversified sourcing, recycling, and chemistry change. Government quotas and export controls have now added a policy-driven supply risk that sits alongside the human-rights risk, so resilient architectures must track both.

**Related Topics**

- OECD due diligence guidance and the five-step framework
- Chain-of-custody models: identity preserved, segregated, mass balance, book and claim
- Resource nationalism and export controls in critical minerals
- By-product economics and supply inelasticity
- Battery chemistry transitions (NMC, NCA, LFP) and cobalt intensity
- Battery recycling and closed-loop supply
- EU Batteries Regulation and battery passports
- Indonesian nickel-cobalt processing and HPAL supply risks
- Lobito corridor and logistics diversification
- Conflict minerals frameworks (tin, tantalum, tungsten, gold) compared with cobalt
- Case studies of other deep-tier opacity failures (palm oil, cocoa, textiles)