## Active Ingredient Concentration Risk

<syllabot_broad_topic/>

Active ingredient concentration risk is the exposure of a medicine's supply to a small number of active pharmaceutical ingredient (API) manufacturers, key starting material (KSM) suppliers, geographies, corporate owners, process routes, or feedstock sources, so that one disruption removes a disproportionate share of supply. The risk is structural. Many finished-dose products and marketers draw on a few API sites, which in turn draw on fewer KSM and intermediate sites and an even narrower set of feedstocks. A shock at a deep, poorly visible tier can therefore propagate to hundreds of products at once.

> Regulatory requirements, program status, market shares, trade measures, and lead times vary by jurisdiction, product, and year. Figures in examples are illustrative. Verify against current official sources before operational, sourcing, or compliance use.

### Scope and Definitions

| Term | Definition |
| --- | --- |
| **Active ingredient / API / drug substance** | The component of a drug product that produces the intended pharmacological effect. |
| **KSM / RSM** | Key (or regulatory) starting material: the material designated in the regulatory filing where GMP expectations and formal change control begin for API manufacture. |
| **Intermediate** | A material formed during API synthesis that undergoes further chemical change before becoming the API. |
| **DMF / ASMF / CEP** | Regulatory dossiers for API information. The US Drug Master File (DMF) is referenced by an applicant through a Letter of Authorization. The EU Active Substance Master File (ASMF) and the EDQM Certificate of Suitability (CEP) serve a similar purpose. |
| **Concentration risk** | Loss exposure created when supply, in volume or value, is dominated by few nodes. |
| **Single source** | Only one qualified source is used or filed, even though others may exist in the market. |
| **Sole source** | Only one source exists globally. |
| **Dual-qualified but concentrated** | Two sources are filed, but both depend on the same KSM, owner, region, or utility, so they fail together. |
| **Common-cause failure** | A single underlying event that disables several supposedly independent sources. |
| **Look-through (n-th party) analysis** | Tracing supply through sub-tiers to find the ultimate shares of upstream nodes that are not direct suppliers. |
| **HHI** | Herfindahl–Hirschman Index, a sum of squared market shares used as a concentration measure. |
| **CRk** | Concentration ratio: the combined share of the largest $k$ suppliers. |
| **TTR** | Time to recover: the time for a node to return to full function after a disruption. |
| **TTS** | Time to survive: how long the downstream chain can keep supplying on inventory and unaffected sources after a disruption begins. |
| **Drug shortage** | A period in which demand for a medicine exceeds available supply, as defined by the relevant authority. |
| **Redundancy** | Qualified alternative capacity (sites, routes, inventory) that can substitute for a failed node. |

### Structure of the Risk

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Concentration Funnel Across Pharmaceutical Supply Tiers (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Concentration Funnel Across Pharmaceutical Supply Tiers (svg_diagram)</text>
<text x="300" y="46" text-anchor="middle" font-size="11" font-style="italic" fill="#374151">Supply tier (fewer nodes toward the bottom)</text>
<text x="750" y="46" text-anchor="middle" font-size="11" font-style="italic" fill="#374151">Typical sponsor visibility</text>
<rect x="20" y="56" width="560" height="60" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="300" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Finished-dose products and marketers</text>
<text x="300" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">Many products, many labelers</text>
<rect x="80" y="136" width="440" height="60" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="300" y="162" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">API manufacturing sites</text>
<text x="300" y="180" text-anchor="middle" font-size="11" fill="#1a1a1a">Fewer sites per molecule</text>
<rect x="140" y="216" width="320" height="60" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="300" y="242" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">KSM and intermediate sites</text>
<text x="300" y="260" text-anchor="middle" font-size="11" fill="#1a1a1a">Fewer still, often shared across API makers</text>
<rect x="180" y="296" width="240" height="64" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="300" y="316" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a1a1a">Feedstocks, solvents,</text>
<text x="300" y="332" text-anchor="middle" font-size="12" fill="#1a1a1a">fermentation and biological</text>
<text x="300" y="348" text-anchor="middle" font-size="12" fill="#1a1a1a">source materials</text>
<path d="M300,116 V135" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#dn)" />
<path d="M300,196 V215" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#dn)" />
<path d="M300,276 V295" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#dn)" />
<path d="M580,86 H620" fill="none" stroke="#9ca3af" stroke-dasharray="4,3" />
<path d="M520,166 H620" fill="none" stroke="#9ca3af" stroke-dasharray="4,3" />
<path d="M460,246 H620" fill="none" stroke="#9ca3af" stroke-dasharray="4,3" />
<path d="M420,328 H620" fill="none" stroke="#9ca3af" stroke-dasharray="4,3" />
<rect x="620" y="56" width="260" height="60" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="750" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a1a1a">Visibility: high</text>
<text x="750" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">Contracts and labels are known</text>
<rect x="620" y="136" width="260" height="60" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="750" y="162" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a1a1a">Visibility: medium</text>
<text x="750" y="180" text-anchor="middle" font-size="11" fill="#1a1a1a">DMF, ASMF, CEP, audits</text>
<rect x="620" y="216" width="260" height="60" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="750" y="242" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a1a1a">Visibility: low</text>
<text x="750" y="260" text-anchor="middle" font-size="11" fill="#1a1a1a">Often outside direct contracts</text>
<rect x="620" y="296" width="260" height="64" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="750" y="324" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a1a1a">Visibility: very low</text>
<text x="750" y="342" text-anchor="middle" font-size="11" fill="#1a1a1a">Origin often not documented</text>
<rect x="20" y="380" width="860" height="50" rx="6" fill="#fff7ed" stroke="#ea580c" stroke-dasharray="6,4" />
<text x="450" y="399" text-anchor="middle" font-size="12" fill="#1a1a1a">Common-cause triggers: regulatory action at one site, fire or flood, environmental shutdown,</text>
<text x="450" y="417" text-anchor="middle" font-size="12" fill="#1a1a1a">export restriction, shared KSM source, shared corporate parent, shared utility or logistics lane</text>
</svg>

```mermaid
flowchart TD
    P1["Product 1"] --> A["API Site A"]
    P2["Product 2"] --> A
    P3["Product 3"] --> B["API Site B"]
    P4["Product 4"] --> C["API Site C"]
    A -->|"100%"| K1["KSM Site 1"]
    B -->|"70%"| K1
    B -->|"30%"| K2["KSM Site 2"]
    C -->|"50%"| K1
    C -->|"50%"| K3["KSM Site 3"]
    K1 --> F["Shared Feedstock or Fermentation Input"]
    K2 --> F
    K3 --> F
```

**Key Points**

- A portfolio can look diversified at the API tier and still be heavily concentrated at the KSM tier. The diagram shows three API sites that all depend on KSM Site 1.
- Concentration is not inherently harmful. Scale, learning curves, and specialized capability often improve cost and quality. The aim is concentration that is known, measured, and within tolerance.
- Visibility falls as you move upstream, which is why the most concentrated tiers are usually the least monitored.
- Concentration has several independent dimensions (site, owner, region, route, filing, logistics). Diversifying along one dimension does not diversify the others.

### Dimensions of Concentration

| Dimension | Description | Example Failure Mode |
| --- | --- | --- |
| **Site** | One plant supplies a large share of a molecule | Inspection outcome halts shipments |
| **Corporate owner** | Several sites, or several "different" suppliers, share a parent | Group-level financial or regulatory event hits all of them |
| **Geographic** | Supply clusters in one country, province, or industrial park | Export restriction, lockdown, environmental curbs, natural disaster |
| **KSM / intermediate** | Many API makers buy from the same few fine-chemical sites | One KSM plant outage cascades to many API lines |
| **Feedstock / biological source** | Shared solvents, reagents, fermentation substrates, or animal-derived raw material | Shortage or adulteration of a commodity input |
| **Process route / technology** | Most suppliers use the same synthesis or fermentation route | A route-level impurity issue affects every source |
| **Regulatory filing** | Many applications reference one DMF or one ASMF | A filing-level compliance problem affects all dependent products |
| **Logistics lane** | Shipments share the same port, lane, or carrier | Port closure or freight disruption |
| **Capacity / equipment** | Specialized assets (HPAPI containment, large fermenters, hydrogenation) are scarce | No alternative site can run the process |
| **Demand-side (buyer)** | Few purchasers or tenders set prices and volumes | Price pressure pushes out marginal suppliers, raising supplier concentration over time |
| **Molecule / therapeutic** | One molecule underpins a care pathway | No clinical substitute exists |

### Root Causes

#### Economic Drivers

- **Price erosion in multisource markets.** Intense price competition on generics pushes suppliers toward the lowest-cost sites, and marginal producers exit.
- **Scale and learning curves.** API unit costs fall with volume, which rewards a few high-volume producers.
- **Weak incentive for redundancy.** Buyers purchasing on lowest price do not pay for resilience, and suppliers cannot recover the cost of idle backup capacity.
- **Environmental and labor cost differentials.** Chemical synthesis and fermentation generate solvent and waste burdens. Regional differences in compliance cost have shifted production over time.

#### Technical Drivers

- **Fermentation-derived products.** Antibiotics and other fermentation APIs require specialized strains, large fermenters, and long process-development histories. New entrants face high barriers.
- **Multi-step synthesis.** A long route multiplies KSM, intermediate, and reagent dependencies.
- **Specialized containment and handling.** HPAPI, cytotoxic, and controlled-substance APIs need purpose-built facilities.
- **Biologics inputs.** Cell lines, single-use systems, chromatography resins, and specialty lipids or enzymes may come from very few vendors. [Inference] The specific bottleneck varies by modality and year.

#### Regulatory Drivers

- **Qualification cost and time.** Adding an API source typically requires process validation, stability data, and a regulatory filing or variation. Timelines depend on the region and the type of change. [Inference] Second-source qualification commonly takes many months to a few years.
- **Filing lock-in.** An application that references one API source cannot freely switch to another without regulatory action.
- **Controlled-substance quotas.** For some APIs, national production quotas and registration regimes limit the number of licensed producers by design.

### Evidence and Landscape

Public analyses have repeatedly reported the following. These are qualitative statements, and no figures are given because shares differ by source, year, and definition. **[Unverified]** for any specific percentage.

- A large share of API manufacturing sites supplying the US and EU markets are located outside those regions, with India and China prominent.
- Indian API and generic producers depend on China for a significant portion of KSMs and intermediates, which creates a second-order geographic dependency.
- Some fermentation-derived antibiotic precursors (for example, penicillin-class intermediates such as 6-APA) are concentrated among few producers, with China prominent.
- For certain APIs there is only a handful of globally qualified sources, and for some there may be one dominant supplier.

**Data limitations.** Regulatory registrations list sites, not volumes, so a registered site is not necessarily an active source. KSM and feedstock sites are usually not registered with drug regulators and are rarely visible in public data. DMF and ASMF listings show who holds a dossier, but not how much volume flows through it. These gaps are why companies need their own look-through mapping, and why regulators have moved to require volume reporting, as described below.

### Measurement and Quantitative Modeling

#### Concentration Indices

For supplier shares $s_i$ (fractions summing to 1) across $n$ suppliers:

$$HHI=10^4\sum_{i=1}^{n}s_i^2,\qquad N_{eff}=\frac{1}{\sum_i s_i^2}$$



$$HHI^{*}=\frac{\sum_i s_i^2-1/n}{1-1/n},\qquad CR_k=\sum_{i=1}^{k}s_{(i)}$$



$$H=-\sum_{i}s_i\ln s_i,\qquad N_H=e^{H}$$

Here $N_{eff}$ is the number of equal-sized suppliers that would give the same HHI, $HHI^{*}$ is normalized to the 0–1 range, and $N_H$ is the exponential of Shannon entropy.

**Example.** Shares of 0.50, 0.30, and 0.20:

- $HHI=10^4(0.25+0.09+0.04)=3800$
- $CR_1=0.50$
- $N_{eff}=1/0.38\approx2.63$
- $H=-(0.5\ln0.5+0.3\ln0.3+0.2\ln0.2)\approx1.030$, so $N_H=e^{1.030}\approx2.80$

Antitrust agencies use HHI bands to judge market concentration, and thresholds differ by agency and guideline edition. Those bands are reference points only. No standard defines a "safe" HHI for supply resilience, so each organization should set its own risk-appetite thresholds.

#### Look-Through (Multi-Tier) Shares

Let $s_j$ be the share of API supplier $j$ and $m_{jk}$ the fraction of supplier $j$'s KSM sourced from KSM site $k$, with $\sum_k m_{jk}=1$. The ultimate share of KSM site $k$ is

$$u_k=\sum_{j}s_j\,m_{jk}\quad\Longleftrightarrow\quad \mathbf{u}=\mathbf{M}^{\top}\mathbf{s}$$

Deeper tiers chain the same operation: $\mathbf{u}^{(3)}=\mathbf{M}_2^{\top}\mathbf{u}^{(2)}$. Summing $u_k$ over nodes with the same owner or country gives corporate and geographic concentration.

**Example.** Using the mix in the Mermaid diagram above (A: 100% KSM-1; B: 70% KSM-1, 30% KSM-2; C: 50% KSM-1, 50% KSM-3):

| KSM Site | Calculation | Ultimate Share |
| --- | --- | --- |
| KSM-1 | $0.5(1.0)+0.3(0.7)+0.2(0.5)$ | 0.81 |
| KSM-2 | $0.3(0.3)$ | 0.09 |
| KSM-3 | $0.2(0.5)$ | 0.10 |

The API tier has $HHI=3800$, but the KSM tier has $HHI=10^4(0.6561+0.0081+0.0100)=6742$ and $N_{eff}\approx1.48$. The portfolio behaves as though it has about one and a half KSM sources.

#### Portfolio Exposure per Node

For a portfolio of products $i$ with value (or patient-days) $v_i$ and supply share $s_{ij}$ from node $j$:

$$E_j=\sum_{i\in P_j}v_i\,s_{ij}$$

Ranking nodes by $E_j$ identifies which single site or KSM source matters most across the whole portfolio, not just for one product.

#### Common-Cause Failure (Beta-Factor Model)

Treating two sources as independent understates the chance of total loss. In the beta-factor model from reliability engineering, a fraction $\beta$ of each source's disruption probability $p$ arises from a common cause, and the rest is independent. The probability that both sources are out is

$$P_{both}=1-\bigl(1-\beta p\bigr)\bigl(1-[(1-\beta)p]^2\bigr)\approx\beta p+(1-\beta)^2p^2$$

**Example.** With $p=0.05$ per year for a disruption long enough to matter:

| Case | $P_{both}$ |
| --- | --- |
| Single source | 0.0500 |
| Two sources, independent ($\beta=0$) | 0.0025 |
| Two sources, $\beta=0.2$ | 0.0116 |
| Two sources, $\beta=0.5$ | 0.0256 |

At $\beta=0.2$, assuming independence understates the joint outage probability by about 4.6 times. **[Inference]** $\beta$ is a judgment parameter. It is higher where sources share a KSM, owner, region, or utility, and it should be estimated from the dependency map rather than assumed.

#### Time to Recover vs Time to Survive

For node $j$ with on-hand plus pipeline inventory $I_j$ and average daily demand $d$:

$$TTS_j=\frac{I_j}{d},\qquad Gap_j=\max(0,\;TTR_j-TTS_j)$$



$$E[L_j]=p_j\cdot Gap_j\cdot V\cdot s_j$$

where $V$ is product value per day at full supply and $s_j$ is the share of supply that node $j$ controls. This simplified form assumes other sources cannot backfill during the gap. Replace $s_j$ with the unrecovered share to relax that assumption.

**Example.** The Python section below evaluates three API sites (TTR 150 days, TTS 90 days, annual disruption probability 0.04) and three KSM sites (TTR 240 days, TTS 90 days, probability 0.03), with $V=0.25$ USD million per day. KSM-1 has the largest expected loss even though the API tier appears reasonably diversified, because it carries 81% of look-through supply and has a long recovery time.

#### Buffer Sizing and Carrying Cost

To close the gap with inventory:

$$I_{req}=d\cdot Gap,\qquad C_{carry}=h\cdot c\cdot I_{req}$$

with unit cost $c$ and annual holding-cost rate $h$.

**Example (illustrative).** $d=50$ kg per day, $Gap=150$ days, $c=400$ USD per kg, $h=0.20$:

- $I_{req}=7{,}500$ kg
- Inventory value $=3.0$ million USD
- Annual carrying cost $=0.6$ million USD

Check that the buffer fits within the material's retest or shelf-life period, and that holding stock does not mask quality degradation. Buffering at an upstream tier (KSM or intermediate) usually ties up less capital per day of cover than holding finished product, because less value has been added. It requires that the material can be stored and that the downstream process can use it.

#### Dual-Source Economics

Dual sourcing is worth its cost when the expected-loss reduction exceeds its annual cost:

$$\Delta E=L\,[\,p-P_{both}(p,\beta)\,],\qquad C_{dual}=\pi S+\frac{Q}{T}$$

where $L$ is loss given a total outage, $S$ is annual API spend, $\pi$ is the price premium, $Q$ is one-time qualification cost, and $T$ is the amortization period in years.

**Example (illustrative).** $L=40$ million USD, $p=0.05$, $S=20$ million USD, $\pi=3\%$, $Q=1.2$ million USD over $T=6$ years, so $C_{dual}=0.6+0.2=0.8$ million USD per year.

| $\beta$ | $P_{both}$ | $\Delta E$ (USD M) | Verdict |
| --- | --- | --- | --- |
| 0.2 | 0.0116 | 1.54 | Justified |
| 0.5 | 0.0256 | 0.98 | Justified |
| 0.8 | 0.0401 | 0.40 | Not justified |

A second source that shares the same KSM, owner, or region (high $\beta$) delivers little of the benefit, so independence has to be verified before a dual-sourcing premium is paid.

#### Stress-Test Scenarios

| Scenario | Mechanism | What to Compute |
| --- | --- | --- |
| Loss of largest API site | Regulatory action, fire, strike | Share lost, TTS, days to ramp alternates |
| Loss of one country | Export restriction, lockdown, trade measure | Look-through share by country, products with no alternative outside it |
| Loss of top KSM source | Plant outage or environmental closure | Look-through share, TTR vs TTS gap, number of API sites affected |
| Loss of one corporate group | Insolvency or sanctions | Combined share of all sites under the owner |
| Filing-level failure | Compliance issue at a DMF holder | Number of applications referencing the dossier |
| Demand surge | Epidemic, guideline change | Spare capacity at each tier vs surge multiple |
| Logistics lane closure | Port or air freight disruption | Share routed through the lane, rerouting time |

### Regulatory and Policy Context

| Domain | Instrument or Concept | Relevance |
| --- | --- | --- |
| Risk management | ICH Q9(R1) quality risk management; ISO 31000 | ICH Q9(R1) addresses product availability risk as part of quality risk management. |
| Quality system | ICH Q10 pharmaceutical quality system | Covers oversight of outsourced activities and purchased materials. |
| API GMP | ICH Q7; EU Directive 2001/83/EC (active substance GMP and import requirements) | Sets quality expectations for API sites and, for EU imports, written confirmation from third-country regulators unless exempt. |
| Dossiers | US DMF, EU ASMF, EDQM CEP | Define which sites are filed and how changes are handled. |
| US supply notification | FD&C Act section 506C, as amended by the CARES Act (2020) | Requires manufacturers to notify FDA of certain permanent discontinuances or interruptions, and extends the scope to APIs. The Act also introduced a redundancy risk management plan requirement. **[Unverified]** Confirm current section numbering and scope. |
| US volume reporting | CARES Act amendments to drug establishment reporting | Establishments report annual manufacturing volumes, including API, which improves regulator visibility. |
| EU continuity of supply | Directive 2001/83/EC Article 81; Regulation (EU) 2022/123 | Obligations to ensure appropriate and continued supply, and a stronger EMA role in shortage coordination. The EU also maintains a Union list of critical medicines. |
| EU policy | Proposed Critical Medicines Act | **[Unverified]** Legislative status and final content must be checked against official EU sources. |
| US policy | Executive actions on essential medicines and a strategic API reserve | **[Unverified]** Details, scope, and implementation status change over time. |
| Industrial policy | National incentive schemes for domestic API and KSM capacity (for example, India's production-linked incentives for bulk drugs) | **[Unverified]** Terms and outcomes should be confirmed from official sources. |
| Trade | Tariffs, export controls, and national-security trade investigations affecting APIs | **[Unverified]** Current status varies and can change quickly. |

**Change-control constraint.** Adding or switching an API source generally requires a regulatory filing or variation, and the category and review timeline depend on the region, the change type, and the supporting data. This is the main reason resilience must be built before a disruption.

### Early-Warning Indicators

| Indicator | Where to Look | Interpretation |
| --- | --- | --- |
| Inspection outcomes and enforcement | FDA Form 483 and warning letters, import alerts, EU GMP non-compliance statements, PIC/S member authority notices | A site under enforcement can lose export ability suddenly. |
| Dossier dependency | Count of applications referencing a single DMF or ASMF | Filing-level concentration. |
| Lead-time and allocation signals | Supplier notices, rising quoted lead times | Capacity tightening. |
| Price movements | Spot vs contract prices for API and KSM | Rising spot prices can indicate scarcity, and collapsing prices can precede supplier exit. |
| Supplier financial distress | Credit indicators, ownership changes | Exit or underinvestment risk. |
| Environmental and energy events | Regional closure orders, utility curtailments | Temporary shutdown of chemical clusters. |
| Trade and policy actions | Export restrictions, tariff announcements, sanctions | Geographic and owner-level risk. |
| Shortage databases | Regulator shortage lists, professional-society lists, EMA reports | Downstream manifestation of upstream concentration. |
| Demand signals | Epidemiology, guideline changes, tender awards | Surges that exceed spare capacity. |

### Mitigation Strategies

| Strategy | How It Reduces Risk | Trade-offs |
| --- | --- | --- |
| **True dual sourcing** | Independent sources lower joint outage probability | Qualification cost, price premium, split volume reduces scale leverage |
| **Independent-source criteria** | Requires different site, KSM source, owner, region, and utility | Fewer eligible candidates |
| **Pre-filed alternate sources** | Alternate API site is already in the regulatory filing, so activation is fast | Ongoing maintenance of unused filings |
| **Strategic buffer inventory** | Extends TTS to match TTR | Carrying cost, shelf-life and retest limits |
| **Upstream (KSM) buffering** | Cheaper cover per day, protects the hidden tier | Needs storage stability and process compatibility |
| **Backward integration or KSM qualification** | Reduces dependency on shared KSM sources | Capital, technical capability |
| **Long-term supply agreements** | Volume commitments and capacity reservation stabilize suppliers | Lock-in, take-or-pay exposure |
| **Contract clauses** | Change-notification, last-time-buy rights, discontinuation notice, step-in and technology-transfer rights | Negotiating leverage required |
| **Geographic diversification** | Spreads exposure to regional shocks | Higher cost, new regulatory dependencies |
| **Process redesign** | Alternate routes, biocatalysis, flow or continuous manufacturing, and modular plants can reduce dependence on scarce inputs and shorten chains | Development cost and regulatory change management. [Inference] Benefit varies by product. |
| **Demand-side flexibility** | Therapeutic alternatives, formulary flexibility, and dose or presentation conservation guidance | Clinical acceptability |
| **Public-sector measures** | Stockpiles, advance purchase commitments, domestic capacity incentives, resilience-weighted procurement criteria | Fiscal cost, market distortion risk |

**Independence checklist for a second source**

1. Different manufacturing site and utilities.
2. Different KSM and intermediate suppliers, verified by look-through mapping.
3. Different corporate parent.
4. Different country or at least a different region and port.
5. Different route or technology, where feasible.
6. Both sources filed and approved for the product.
7. Capacity of each source sufficient to absorb a meaningful share of the other's volume.

### Operating Model and Governance

#### Criticality-Based Policy (Illustrative)

**[Inference]** The thresholds below are examples for discussion. Each organization sets its own risk appetite.

| Class | Criteria | Sourcing Rule | Cover Rule | Mapping Depth |
| --- | --- | --- | --- | --- |
| A | Life-sustaining, no clinical alternative, high patient impact | At least two independent filed sources, no source above an agreed share cap | Cover at least equal to the expected recovery time of the dominant node | Through KSM and key feedstock |
| B | Important, alternatives exist but with clinical or logistical cost | Two qualified sources preferred | Moderate cover | Through KSM |
| C | Low criticality, readily substitutable | Single source acceptable with monitoring | Minimal cover | API site |

#### Key Risk Indicators

| KRI | Definition |
| --- | --- |
| Max single-site share | Largest look-through share of any API or KSM site |
| Effective suppliers | $N_{eff}$ at each tier |
| Unmapped volume | Share of supply whose KSM source is unknown |
| Cover-to-recovery ratio | $TTS/TTR$ for the dominant node |
| Single-dossier dependency | Share of products relying on a single DMF or ASMF |
| Country concentration | Largest look-through share by country |
| Owner concentration | Largest look-through share by corporate group |
| Supplier compliance status | Open enforcement actions among suppliers |
| Lead-time trend | Change in quoted lead times over a rolling window |

**Governance mechanisms.** Procurement, quality, regulatory affairs, supply planning, finance, and medical teams jointly own the risk register. Concentration metrics belong in the regular sales and operations planning cycle, with defined escalation when a KRI crosses its threshold. Risk appetite should be approved at executive level, since mitigation cost is paid by one function while the benefit accrues to another.

```mermaid
flowchart LR
    M["Map tiers to KSM and feedstock"] --> Q["Quantify concentration and exposure"]
    Q --> P["Prioritize by criticality and gap"]
    P --> T["Treat: diversify, buffer, contract, redesign"]
    T --> W["Monitor indicators"]
    W --> R["Respond to events"]
    R --> L["Review and learn"]
    L --> M
```

```mermaid
flowchart TD
    S["Early-warning signal"] --> TR["Triage: affected products, share, days of cover"]
    TR --> D{"Days of cover exceed expected recovery time?"}
    D -- "Yes" --> MON["Monitor and prepare contingency"]
    D -- "No" --> ACT["Activate response plan"]
    ACT --> A1["Draw down buffer and allocate by clinical priority"]
    ACT --> A2["Expedite alternate source and regulatory variation"]
    ACT --> A3["Notify regulators and customers as required"]
    A1 --> REC["Recovery and root cause review"]
    A2 --> REC
    A3 --> REC
```

### Data Architecture

Look-through analysis requires a graph of product, API, KSM, and feedstock nodes with sourcing shares on the edges.

```sql
CREATE TABLE node (
  node_id     TEXT PRIMARY KEY,
  node_type   TEXT NOT NULL,   -- PRODUCT, API_SITE, KSM_SITE, FEEDSTOCK_SOURCE
  legal_owner TEXT,
  country     TEXT
);

CREATE TABLE supply_edge (
  consumer_id TEXT REFERENCES node(node_id),
  supplier_id TEXT REFERENCES node(node_id),
  share       NUMERIC NOT NULL CHECK (share > 0 AND share <= 1),
  PRIMARY KEY (consumer_id, supplier_id)
);

-- Ultimate share of every upstream node for one product
WITH RECURSIVE trace AS (
  SELECT consumer_id AS product_id,
         supplier_id AS node_id,
         share       AS cum_share,
         1           AS depth
  FROM supply_edge
  WHERE consumer_id = 'PROD-1001'
  UNION ALL
  SELECT t.product_id, e.supplier_id, t.cum_share * e.share, t.depth + 1
  FROM trace t
  JOIN supply_edge e ON e.consumer_id = t.node_id
  WHERE t.depth < 6            -- guard against malformed cyclic data
)
SELECT n.node_type, t.node_id, n.legal_owner, n.country,
       SUM(t.cum_share) AS ultimate_share
FROM trace t
JOIN node n ON n.node_id = t.node_id
GROUP BY n.node_type, t.node_id, n.legal_owner, n.country
ORDER BY n.node_type, ultimate_share DESC;
```

Wrapping the final query in a second aggregation that groups by `legal_owner` or `country` yields owner-level and geographic concentration. Shares on each consumer's outgoing edges should sum to 1 for the multiplication to be meaningful, and the data model should record the date and source of each share, since sourcing mixes change.

**Data quality practices.** Require suppliers to disclose KSM sources and sites as a contract condition. Version-control the mapping and reconcile it against purchase and receiving records. Flag edges with unknown suppliers explicitly instead of omitting them, so that "unmapped volume" is measurable.

### Python Example: Multi-Tier Concentration and Exposure

```python
from collections import defaultdict

API_SHARE = {"API-A": 0.50, "API-B": 0.30, "API-C": 0.20}
KSM_MIX = {
    "API-A": {"KSM-1": 1.0},
    "API-B": {"KSM-1": 0.7, "KSM-2": 0.3},
    "API-C": {"KSM-1": 0.5, "KSM-3": 0.5},
}
DAILY_VALUE = 0.25   # USD M of product value per day at full supply

def metrics(shares):
    hhi = sum(s * s for s in shares.values())
    n = len(shares)
    norm = (hhi - 1 / n) / (1 - 1 / n) if n > 1 else 1.0
    return hhi * 1e4, max(shares.values()), 1 / hhi, norm

def look_through(shares, mix):
    ult = defaultdict(float)
    for src, s in shares.items():
        for up, m in mix[src].items():
            ult[up] += s * m
    return dict(ult)

def p_both_fail(p, beta):
    common = beta * p
    indep = ((1 - beta) * p) ** 2
    return 1 - (1 - common) * (1 - indep)

def expected_loss(p, ttr, tts, share):
    return p * max(0, ttr - tts) * DAILY_VALUE * share

ksm_share = look_through(API_SHARE, KSM_MIX)

for label, shares in (("API tier (reported)", API_SHARE),
                      ("KSM tier (look-through)", ksm_share)):
    hhi, cr1, n_eff, norm = metrics(shares)
    print(f"{label}: HHI={hhi:.0f}, CR1={cr1:.2f}, "
          f"effective suppliers={n_eff:.2f}, normalized HHI={norm:.3f}")
print("KSM look-through shares:",
      ", ".join(f"{k}={v:.2f}" for k, v in ksm_share.items()))

P = 0.05
print(f"Single source outage probability: {P:.4f}")
for beta in (0.0, 0.2, 0.5):
    print(f"Two sources, beta={beta}: {p_both_fail(P, beta):.4f}")
print("Underestimate factor at beta=0.2 under independence: "
      f"{p_both_fail(P, 0.2) / P ** 2:.1f}x")

NODES = [  # name, annual disruption probability, TTR days, TTS days, exposed share
    ("API-A site", 0.04, 150, 90, API_SHARE["API-A"]),
    ("API-B site", 0.04, 150, 90, API_SHARE["API-B"]),
    ("API-C site", 0.04, 150, 90, API_SHARE["API-C"]),
    ("KSM-1 site", 0.03, 240, 90, ksm_share["KSM-1"]),
    ("KSM-2 site", 0.03, 240, 90, ksm_share["KSM-2"]),
    ("KSM-3 site", 0.03, 240, 90, ksm_share["KSM-3"]),
]
rows = sorted(((expected_loss(p, ttr, tts, sh), name, ttr - tts, sh)
               for name, p, ttr, tts, sh in NODES), reverse=True)
total = sum(row[0] for row in rows)
for loss, name, gap, sh in rows:
    print(f"{name}: gap={gap:>3} d, exposed={sh:.2f}, E[loss]={loss:.2f} USD M")
top = rows[0]
print(f"Total expected annual loss: {total:.3f} USD M; "
      f"top node {top[1]} = {top[0] / total:.1%}")

L, S, PI, Q, T = 40.0, 20.0, 0.03, 1.2, 6
cost = PI * S + Q / T
for beta in (0.2, 0.5, 0.8):
    benefit = L * (P - p_both_fail(P, beta))
    verdict = "justified" if benefit > cost else "not justified"
    print(f"beta={beta}: benefit={benefit:.2f} vs cost={cost:.2f} USD M/yr -> {verdict}")
```

**Output**

```text
API tier (reported): HHI=3800, CR1=0.50, effective suppliers=2.63, normalized HHI=0.070
KSM tier (look-through): HHI=6742, CR1=0.81, effective suppliers=1.48, normalized HHI=0.511
KSM look-through shares: KSM-1=0.81, KSM-2=0.09, KSM-3=0.10
Single source outage probability: 0.0500
Two sources, beta=0.0: 0.0025
Two sources, beta=0.2: 0.0116
Two sources, beta=0.5: 0.0256
Underestimate factor at beta=0.2 under independence: 4.6x
KSM-1 site: gap=150 d, exposed=0.81, E[loss]=0.91 USD M
API-A site: gap= 60 d, exposed=0.50, E[loss]=0.30 USD M
API-B site: gap= 60 d, exposed=0.30, E[loss]=0.18 USD M
API-C site: gap= 60 d, exposed=0.20, E[loss]=0.12 USD M
KSM-3 site: gap=150 d, exposed=0.10, E[loss]=0.11 USD M
KSM-2 site: gap=150 d, exposed=0.09, E[loss]=0.10 USD M
Total expected annual loss: 1.725 USD M; top node KSM-1 site = 52.8%
beta=0.2: benefit=1.54 vs cost=0.80 USD M/yr -> justified
beta=0.5: benefit=0.98 vs cost=0.80 USD M/yr -> justified
beta=0.8: benefit=0.40 vs cost=0.80 USD M/yr -> not justified
```

The three API sites look balanced, but one KSM site carries 81% of look-through supply and accounts for more than half of the modeled expected loss. The final block shows that the value of a second source collapses as common-cause dependence grows.

### Case Studies

The case descriptions below summarize publicly reported events. **[Unverified]** for the specific figures, dates, and causal details, which should be confirmed from regulator and company sources.

**Cisplatin and carboplatin shortages (2023).** Reports linked a nationwide shortage of these platinum chemotherapy agents in the US to the production halt at a major supplier's site following regulatory inspection findings. Other manufacturers could not immediately make up the volume, and regulators permitted temporary imports from alternate sources. The lesson is that site-level concentration at one tier can produce clinically significant shortages even for long-established generics, and that the time to recover (regulatory remediation) can exceed available inventory by a wide margin.

**API export restrictions and early-pandemic disruption (2020).** Early in the COVID-19 pandemic, lockdowns in a major Chinese industrial region and subsequent Indian export restrictions on a list of APIs and formulations were reported to raise concerns about downstream shortages. India's reliance on Chinese KSMs and intermediates became widely discussed. The lesson is that policy actions and regional shocks propagate through second-order dependencies, and that country-level look-through mapping is a distinct analysis from supplier-level mapping.

**Amoxicillin and penicillin-class shortages (2022–2023).** Shortages of oral amoxicillin products in several countries coincided with a surge in respiratory infections. Commentary pointed to limited spare capacity and a concentrated base of penicillin-class intermediate and API producers, with multiple contributing factors. The lesson is that a demand surge converts latent concentration into a shortage when spare capacity at the narrowest tier is thin, and that fermentation-derived products have long lead times to add capacity.

**Sartan nitrosamine recalls (2018 onward).** Detection of the impurity NDMA in valsartan was traced to a manufacturing process at one API site whose material was used by many finished-product marketers across several countries. The resulting recalls affected numerous products simultaneously. The lesson is that one API source can sit behind many brands, so a quality event at a single site becomes a multi-product supply event, and regulators responded with industry-wide impurity risk assessments.

### Implementation Checklist

1. Define the product portfolio and classify criticality (clinical impact, availability of alternatives).
2. Map every product from finished dose through API, KSM, and key feedstock, recording site, owner, country, and sourcing share.
3. Compute concentration indices at each tier using look-through shares, plus owner and country views.
4. Estimate disruption probability, TTR, and TTS for dominant nodes, and calculate the gap and expected loss.
5. Rank nodes by portfolio exposure and select candidates for mitigation.
6. Verify independence of existing "dual" sources using the independence checklist, and estimate $\beta$.
7. Decide among inventory, second source, contract changes, process redesign, or acceptance for each priority node, using the cost-benefit comparison.
8. Pre-file alternate sources where justified, and maintain those filings.
9. Add supplier disclosure, change-notification, and discontinuation-notice clauses to agreements.
10. Establish KRIs, thresholds, and escalation paths, and integrate them into regular supply planning.
11. Run stress-test scenarios and response drills at least periodically.
12. Re-map and re-measure after any supplier, route, or filing change.

### Common Pitfalls

- Measuring concentration only at the direct-supplier tier and missing the shared KSM or feedstock source.
- Counting two sources as redundant without testing for shared owner, region, KSM, or utility.
- Equating "qualified" with "filed and approved" for every market the product serves.
- Holding inventory that exceeds retest or shelf-life limits, or too little to cover realistic recovery times.
- Treating registered sites as active suppliers, or ignoring that registration data do not show volume.
- Using antitrust HHI thresholds as if they were supply-risk standards.
- Optimizing purchase price without pricing resilience, so the lowest-cost source becomes the only source.
- Failing to update the dependency map after supplier route or sourcing changes.
- Ignoring buyer-side concentration, where tender and pricing practices push marginal suppliers out.
- Assuming that diversification along one dimension (for example, site) also diversifies others (for example, country or owner).

**Conclusion**

Active ingredient concentration risk arises from the funnel shape of pharmaceutical supply: many products rest on fewer API sites, fewer KSM sites, and fewer feedstock sources, with visibility declining at each step. Managing it requires look-through mapping to the hidden tiers, quantitative measures such as HHI, effective supplier counts, and time-to-recover versus time-to-survive gaps, and a realistic treatment of common-cause dependence. Mitigation then becomes an economic decision about buffers, genuinely independent sources, contractual rights, and process options. It is supported by regulatory filings prepared before a disruption and by monitoring that converts early signals into action.

**Related Topics**

- Key starting material designation and sub-tier supplier mapping
- DMF, ASMF, and CEP lifecycle management
- Dual-sourcing and second-site qualification strategy
- Strategic inventory policy and retest-period management
- Drug shortage analytics and early-warning systems
- Common-cause failure modeling and Monte Carlo supply simulation
- Regulatory variation strategy for API source changes
- Geopolitical and trade risk in pharmaceutical sourcing
- Biologics raw material and single-use component concentration
- Resilience-based procurement and contracting models