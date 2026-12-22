## Japan Earthquake and Thailand Flood Disruptions


### Overview

In 2011, two unrelated natural disasters hit manufacturing clusters in Asia within eight months of each other and disrupted global production networks. The **Great East Japan (Tōhoku) Earthquake** struck on March 11, 2011. It damaged or cut off sub-tier suppliers of semiconductors, silicon wafers, specialty pigments, and chemicals, which stalled automotive and electronics assembly lines around the world. The **Thailand floods** ran from roughly late July 2011 to January 2012. They submerged industrial estates in the Chao Phraya River basin and caused a global shortage of hard disk drives (HDDs) and disrupted automotive and camera supply.

Both events showed that a supply chain that looks diversified at Tier-1 can hide **geographic concentration at deeper tiers**. A single hazard zone then becomes a common-cause failure point for many firms at once. They also showed that the same architectural weakness produces different recovery profiles depending on the hazard: a sudden earthquake that damages cleanrooms and equipment, versus a slow-onset flood that submerges whole estates for weeks.

**Key Points**

- Both disasters exposed **sub-tier visibility gaps**: many OEMs did not know which of their parts depended on a single plant or region until after the event.
- Specialized, qualified, low-substitutability components (automotive microcontrollers, HDD parts, pigments) had long time-to-recover (TTR) and short time-to-survive (TTS) under lean inventory policies.
- Industrial clustering in hazard-prone areas created **correlated failures** that multi-sourcing within the same region could not mitigate.
- Recovery relied heavily on **collaborative mobilization** (customers sending engineers to supplier sites) and on **alternate capacity** and **buffer inventory**.
- Figures in published accounts vary by source. Numbers here are approximate and flagged where uncertain.

---

### Concepts and Terminology

| Term | Definition |
| --- | --- |
| Tiered structure | OEM (final assembler) → Tier-1 (module and system suppliers) → Tier-2 and below (components, materials, processing) |
| Sub-tier visibility | The degree to which an OEM knows which suppliers and facilities exist at Tier-2 and deeper for each part |
| Common-cause failure | One underlying event (a hazard) that disables multiple nominally independent nodes simultaneously |
| Time-to-survive (TTS) | How long operations continue on buffer inventory after supply stops: $TTS = I/d$, where $I$ is inventory and $d$ is daily consumption |
| Time-to-recover (TTR) | The time until supply is restored, either by repairing the source or switching to an alternate |
| Herfindahl-Hirschman Index (HHI) | A concentration measure: $HHI_i = \sum_j s_{ij}^2$, where $s_{ij}$ is source $j$'s share of part $i$. A sole source has $HHI = 1$ |
| Just-in-time (JIT) | A replenishment approach that minimizes inventory by delivering parts in small, frequent lots timed to consumption |
| Business continuity plan (BCP) | Documented procedures, roles, and resources for sustaining or restoring operations after a disruption |
| Contingent business interruption (CBI) | Insurance cover for losses caused by damage at a supplier or customer site, not at the insured's own site |
| Accumulation risk | Aggregated exposure from many insured or dependent assets located in the same hazard zone |

---

### Event 1: Great East Japan Earthquake (2011)

#### Background

A magnitude 9.0 earthquake struck off the Pacific coast of Tōhoku at 14:46 JST on March 11, 2011. It triggered a large tsunami and the Fukushima Daiichi nuclear accident. Roughly 18,000 to 20,000 people were dead or missing. Manufacturing in Tōhoku and northern Kantō (including Ibaraki, Fukushima, and Miyagi prefectures) supplied a number of highly specialized inputs to global industry. The region's role was largely invisible in Tier-1 supplier lists because the affected firms sat at Tier-2 and deeper.

#### Approximate Timeline

Dates and durations differ across accounts, so treat them as approximate. [Unverified]

| Phase | Approximate timing | Event |
| --- | --- | --- |
| Shock | March 11 | Earthquake and tsunami. Plants stop. Power, water, roads, ports, and communications are disrupted. |
| Initial stoppages | March 11 to 14 | Major Japanese automakers suspend domestic production, initially for days, with extensions as parts shortages emerge. |
| Infrastructure strain | March to April | Planned rolling blackouts in the Kantō region, fuel shortages, and logistics constraints. |
| Part-level triage | Late March to April | OEMs and Tier-1 suppliers build lists of hard-to-obtain parts, trace them to sub-tier plants, and prioritize. |
| Supplier restart | April to June | Damaged fabs and plants restart in stages. Customers dispatch staff to help. |
| Recovery | Mid-2011 onward | Output recovers progressively. Many OEMs reach near-normal domestic production in the second half of 2011. |
| Reform | 2011 to 2013 | OEMs and suppliers build sub-tier databases, buffer policies, and BCP upgrades. |

#### Critical Nodes

| Node | Role | Why it mattered |
| --- | --- | --- |
| Renesas Electronics Naka plant (Ibaraki) | Automotive microcontrollers (MCUs) | MCUs run engine, brake, body, and driver-assist electronic control units. They are qualified per OEM and per application, so switching suppliers is slow. The firm was widely reported to hold a large share of the global automotive MCU market (figures near 40% are cited). [Unverified] |
| Silicon wafer plants (for example, those of Shin-Etsu and SUMCO in affected prefectures) | Silicon wafers, the substrate for semiconductor fabrication | Japanese firms held a large share of global wafer supply. [Unverified] Wafer shortages threatened downstream chip fabs. |
| Merck Onahama plant (Fukushima) | Specialty effect pigments used in automotive paints | Some paint colors depend on a single pigment source, and automakers reportedly limited color options. [Unverified] |
| Specialty resins and chemicals | Inputs to electronic substrates and packaging | Sole-source or few-source materials at sub-tier levels. [Unverified] |
| Mixed regional suppliers | Rubber, plastics, castings, electronics | Local infrastructure damage affected deliveries even where plants were intact. |

#### Propagation Mechanism

The shock traveled up the tiers. A fab or plant in the damaged zone stopped. Its Tier-1 customers (electronic control unit and module makers) ran out of chips or materials. The OEM then lost the module. Because JIT policies kept buffers short, the interval between the sub-tier failure and the OEM line stoppage was brief for several parts. Assembly plants **outside** Japan, including in North America and Europe, were affected when Japanese-made parts stopped arriving.

#### Response Features

Published accounts describe these features of the response. Details vary by source. [Unverified]

1. **Customer-assisted recovery.** Renesas received large numbers of workers and engineers from customers, equipment vendors, and partners. A peak of about 2,500 people per day on site is often cited. This compressed the recovery of the Naka facility, which was commonly cited as restored in roughly three months versus much longer initial estimates.
2. **Part-level triage.** Automakers identified the specific parts at risk, ranked them by production impact, and allocated scarce chips and materials to the highest-value models.
3. **Alternate capacity.** Suppliers moved some production to other fabs and external foundries where qualification allowed. The qualification time was a binding constraint.
4. **Inventory use.** Remaining stocks bought time but were insufficient for the longest-TTR parts.
5. **Product-level flexibility.** Some OEMs temporarily reduced options, such as paint colors, to preserve output.

#### Aftermath and Structural Changes

- **Sub-tier mapping.** Toyota's RESCUE system (Reinforce Supply Chain Under Emergency) is a database linking parts to suppliers and plant locations, including sub-tier suppliers, so that affected parts can be identified quickly after a regional disaster. It is widely reported to have been built after the 2011 earthquake. [Unverified]
- **Strategic buffers.** Several OEMs reportedly began holding larger inventories of designated critical chips for periods of weeks to months, rather than days. [Unverified]
- **Supplier BCP.** Semiconductor and materials suppliers reportedly strengthened seismic protection, spread production of key products over more than one fab, and built emergency inventory. [Unverified]
- **Design commonization.** Some firms pursued standardizing parts across models to widen the set of acceptable substitutes. [Inference]
- **JIT debate.** The event prompted debate about the resilience of lean systems. The reported response was to **add targeted buffers for critical parts** rather than abandon JIT. [Inference]

---

### Event 2: Thailand Floods (2011)

#### Background

Heavy monsoon rains and the landfall of Tropical Storm Nock-ten in late July 2011 began a long flood season. Water accumulated in the Chao Phraya River basin and moved south toward Bangkok over weeks. Thailand had become a major manufacturing base for automotive parts, electronics, and HDDs, concentrated in **industrial estates** in provinces such as Ayutthaya, Pathum Thani, and Nonthaburi. Several of those estates sat in the floodplain.

#### Approximate Timeline

Dates differ across accounts, so treat them as approximate. [Unverified]

| Phase | Approximate timing | Event |
| --- | --- | --- |
| Onset | Late July to September 2011 | Rainfall and upstream flooding. Northern and central provinces are affected. |
| Estate inundation | Early to mid-October 2011 | Perimeter defenses at several industrial estates are overtopped or breached. Seven major estates in the central region are flooded. Factories are submerged for weeks. |
| Peak | October to mid-November 2011 | Flooding spreads to areas around Bangkok. Parts shortages spread to assembly lines in Thailand and abroad. |
| Dewatering and cleanup | November 2011 to early 2012 | Pumping, cleaning, drying, corrosion removal, equipment repair or replacement, and utility restoration. |
| Restart | Late 2011 to mid-2012 | Phased restarts. Some sites take months to return to normal output. |
| Normalization | 2012 to 2013 | HDD supply and prices gradually recover as capacity is rebuilt and expanded elsewhere. |

#### Critical Nodes

| Node | Role | Why it mattered |
| --- | --- | --- |
| HDD assembly plants (for example, those of Western Digital and Toshiba in flooded estates) | Hard disk drive production | Thailand was commonly reported to account for roughly a quarter or more of global HDD production. [Unverified] Flooded plants cut supply to PC, server, and storage makers. |
| HDD component makers | Spindle motors, suspension assemblies, heads, and other parts | Component plants were also located in affected estates, which constrained drive makers whose own plants were dry. [Unverified] |
| Automotive plants and parts suppliers (for example, Honda's Ayutthaya site) | Vehicle assembly and parts | Flooded assembly lines and wiring, electronic, and metal parts suppliers disrupted production in Thailand and in other countries that relied on Thai parts. [Unverified] |
| Camera and consumer electronics plants | Cameras, modules, and electronics | Some major makers had flooded sites in the affected estates. [Unverified] |
| Local logistics | Roads and port access | Flooding blocked transport, which affected even sites that remained dry. |

#### Propagation Mechanism

Flooding affected **clusters** of firms in the same estate at once. HDD makers, their component suppliers, and their logistics providers shared one flood zone, so redundancy among local suppliers offered little protection. The loss of a few component plants lowered output of finished drives, which lowered shipments of PCs and storage systems worldwide. Analysts estimated several million fewer PC shipments in late 2011, and HDD prices rose sharply, with reports ranging from tens of percent to roughly doubling for some consumer drives. [Unverified]

#### Response Features

Published accounts describe these features of the response. Details vary by source. [Unverified]

1. **Dewatering and restoration.** Estates and firms pumped out water, cleaned and dried facilities, removed corrosion, and repaired or replaced machines. Electronic and precision equipment often required replacement rather than repair.
2. **Production shifts.** Firms moved output to unaffected plants in Thailand and other countries, including HDD and electronics lines, where capacity and qualification allowed.
3. **Allocation.** Drive makers rationed supply across customers and product lines, and OEMs reprioritized models.
4. **Government and industry action.** Thailand's government introduced flood-management measures, investment incentives for rebuilding and relocating, and estate-level upgrades such as higher perimeter walls and improved pumping. [Unverified]
5. **Insurance impact.** Insurers and reinsurers faced very large claims, including **contingent business interruption** losses for firms whose suppliers flooded. The event was widely seen as exposing underestimated accumulation risk in industrial clusters. [Unverified]

#### Aftermath and Structural Changes

- **Geographic diversification.** HDD makers and electronics firms reportedly expanded or shifted capacity to other countries and sites, reducing dependence on a single flood zone. [Unverified]
- **Site hardening.** Estates and firms raised flood defenses, elevated critical equipment, and revised site selection criteria. [Unverified]
- **Risk modeling.** Insurers and corporate risk teams added supply-chain and cluster-level scenarios to catastrophe models. [Inference]
- **Supplier mapping.** More firms asked suppliers to disclose the locations of their own critical suppliers. [Inference]

---

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img" aria-label="Japan earthquake and Thailand flood disruption propagation through supply tiers (svg_diagram)">
<title>Japan Earthquake vs Thailand Flood: Disruption Propagation Through Tiers (svg_diagram)</title>
<rect width="800" height="470" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Japan Earthquake vs Thailand Flood: Disruption Propagation Through Tiers (svg_diagram)</text>
<line x1="400" y1="36" x2="400" y2="450" stroke="#999999" stroke-dasharray="5,4" />
<text x="200" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Great East Japan Earthquake (Mar 2011)</text>
<text x="600" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Thailand Floods (Jul 2011 to Jan 2012)</text>
<rect x="40" y="65" width="320" height="46" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="200" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hazard: Mw 9.0 quake, tsunami,</text>
<text x="200" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">power outages, nuclear accident</text>
<rect x="40" y="140" width="320" height="46" rx="6" fill="#fed7aa" stroke="#9a3412" />
<text x="200" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sub-tier nodes damaged or cut off:</text>
<text x="200" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MCU fab, wafers, pigments, resins</text>
<rect x="40" y="215" width="320" height="46" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="200" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 suppliers: control units,</text>
<text x="200" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">electronics, paint and coating systems</text>
<rect x="40" y="290" width="320" height="46" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="200" y="309" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OEMs: automotive and electronics</text>
<text x="200" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">assembly lines worldwide</text>
<rect x="40" y="365" width="320" height="46" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="200" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Effect: stoppages at plants outside</text>
<text x="200" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">the damage zone; recovery in months</text>
<line x1="200" y1="111" x2="200" y2="138" stroke="#333333" marker-end="url(#arw)" />
<line x1="200" y1="186" x2="200" y2="213" stroke="#333333" marker-end="url(#arw)" />
<line x1="200" y1="261" x2="200" y2="288" stroke="#333333" marker-end="url(#arw)" />
<line x1="200" y1="336" x2="200" y2="363" stroke="#333333" marker-end="url(#arw)" />
<rect x="440" y="65" width="320" height="46" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="600" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hazard: monsoon flooding of the</text>
<text x="600" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Chao Phraya basin, slow onset</text>
<rect x="440" y="140" width="320" height="46" rx="6" fill="#fed7aa" stroke="#9a3412" />
<text x="600" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Flooded industrial estates:</text>
<text x="600" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HDD, electronics, auto parts makers</text>
<rect x="440" y="215" width="320" height="46" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="600" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 and Tier-2: motors, heads,</text>
<text x="600" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">wiring, camera and PC modules</text>
<rect x="440" y="290" width="320" height="46" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="600" y="309" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OEMs: PCs, cameras, autos</text>
<text x="600" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">assembled in many countries</text>
<rect x="440" y="365" width="320" height="46" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="600" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Effect: HDD shortage, price spikes,</text>
<text x="600" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">weeks to months of lost output</text>
<line x1="600" y1="111" x2="600" y2="138" stroke="#333333" marker-end="url(#arw)" />
<line x1="600" y1="186" x2="600" y2="213" stroke="#333333" marker-end="url(#arw)" />
<line x1="600" y1="261" x2="600" y2="288" stroke="#333333" marker-end="url(#arw)" />
<line x1="600" y1="336" x2="600" y2="363" stroke="#333333" marker-end="url(#arw)" />
<text x="400" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Shared pattern: clustered sub-tier nodes behind a diversified-looking Tier-1 base</text>
</svg>

#### Common-Cause Structure and Mitigation Points

```mermaid
flowchart TD
    CC["Common cause: clustered sub-tier nodes with low visibility"]
    subgraph JP["Japan 2011"]
        J1["Mw 9.0 quake and tsunami"] --> J2["MCU fab, wafer, pigment, and resin plants impaired"]
        J2 --> J3["Tier-1 module shortages"]
        J3 --> J4["OEM line stoppages worldwide"]
    end
    subgraph TH["Thailand 2011"]
        T1["Monsoon flood of Chao Phraya basin"] --> T2["Industrial estates inundated"]
        T2 --> T3["HDD, component, and parts plants offline"]
        T3 --> T4["PC, camera, and auto output reduced"]
    end
    CC --> J2
    CC --> T2
    M1["Sub-tier mapping and hazard overlay"] -.-> J2
    M1 -.-> T2
    M2["Buffers sized to TTR"] -.-> J3
    M2 -.-> T3
    M3["Geographically separated alternates"] -.-> J3
    M3 -.-> T3
    M4["Supplier BCP and site hardening"] -.-> J2
    M4 -.-> T2
```

#### Disruption Response Playbook

```mermaid
flowchart LR
    A["Event detected"] --> B["Query sub-tier database for affected sites"]
    B --> C["Rank parts by production impact and TTR"]
    C --> D["Compare TTS to TTR per part"]
    D --> E{"TTR greater than TTS?"}
    E -- "Yes" --> F["Escalate: alternates, allocation, recovery support"]
    E -- "No" --> G["Monitor and manage inventory"]
    F --> H["Dispatch engineers and equipment to supplier sites"]
    F --> I["Qualify alternate sources or redesigns"]
    F --> J["Allocate scarce parts to priority products"]
    H --> K["Restart and ramp-up"]
    I --> K
    J --> K
    K --> L["Post-event review and architecture changes"]
```

---

### Comparative Analysis

| Dimension | Japan earthquake | Thailand floods |
| --- | --- | --- |
| Hazard type | Seismic shaking, tsunami, power and infrastructure loss | Riverine and monsoon flooding |
| Onset | Sudden, essentially without usable warning | Slow, with days to weeks of warning |
| Duration of the hazard | Minutes for the shock, with aftershocks and infrastructure effects over weeks | Weeks to months of standing water |
| Footprint | Broad regional area, plus a secondary nuclear zone | Basin-scale, concentrated in low-lying industrial estates |
| Typical damage | Cleanroom and equipment damage, utility loss, logistics breakdown | Submerged machinery, corrosion, contamination, utility and access loss |
| Most exposed assets | Precision fabs, materials plants, cleanrooms | Ground-level equipment, electronics, tooling, inventory |
| Critical nodes | Sub-tier chips, wafers, pigments, and resins | HDD assembly, component clusters, auto parts |
| Main propagation channel | Sub-tier specialty inputs with few qualified sources | Clustering of many suppliers in one flood zone |
| Warning time for action | Little | Some time to protect or move assets, which was often underused |
| Recovery character | Equipment restart and requalification, accelerated by customer engineers | Dewatering, cleaning, and equipment replacement |
| Key architectural lesson | Know your sub-tier and hold buffers for long-TTR parts | Do not co-locate redundant nodes in one hazard zone |

**Key Points**

- **Similar vulnerability, different dynamics.** Both events involved single points of failure at sub-tier or cluster level, but a flood allows partial mitigation through early warning, while an earthquake allows none.
- **Hazard overlap matters more than supplier count.** Having several suppliers does not reduce risk if they share a flood zone or seismic zone.
- **TTR depends on damage mode.** Cleanroom contamination, corroded electronics, and requalification can dominate recovery time more than physical repair.

---

### Quantitative Models

The following models are illustrative simplifications. Real behavior varies with qualification requirements, yields, demand shifts, and allocation decisions.

#### Survival Gap and Loss

For part $i$, with inventory $I_i$ and daily consumption $d_i$:

$$TTS_i = \frac{I_i}{d_i}$$

With $TTR_i$ as the time to restore supply and $V$ as daily output value that depends on the part, a simple stockout-loss estimate is

$$L_i = V \cdot \max(0,\ TTR_i - TTS_i)$$

A ramp-aware version accounts for gradual restoration, where $r(t)$ is the fraction of normal supply available at time $t$ and $T_{full}$ is the time of full restoration:

$$L_i = V\int_{TTS_i}^{T_{full}} \bigl(1 - r(t)\bigr)\,dt$$

#### Common-Cause (Beta-Factor) Model

A standard reliability approach for redundant nodes exposed to a shared hazard is the beta-factor model. Let $p$ be the annual probability that a single site is disrupted, $n$ the number of sites, and $\beta$ the fraction of failures caused by a common cause that disables all sites together:

$$P_{all} \approx \beta p + (1-\beta)\,p^{n}$$

**Example**

Take $p = 0.02$, $n = 2$, and $\beta = 0.2$ (two sites in the same hazard zone):

$$P_{all} \approx 0.2 \times 0.02 + 0.8 \times 0.02^2 = 0.004 + 0.00032 = 0.00432$$

If the sites were fully independent, $P_{all} = 0.02^2 = 0.0004$. The shared hazard therefore raises the joint-outage probability by a factor of about 10.8. Geographic separation reduces $\beta$ toward zero. The parameter values are illustrative, not historical.

#### Probability That Some Sub-Tier Node Is Disrupted

For a product with $N$ critical sub-tier nodes, each with independent annual disruption probability $p_k$:

$$P_{any} = 1 - \prod_{k=1}^{N}\bigl(1 - p_k\bigr)$$

**Example**

With $N = 200$ and $p_k = 0.01$ for every node:

$$P_{any} = 1 - 0.99^{200} \approx 0.866$$

A complex product is therefore very likely to face a disruption somewhere in its sub-tier network in any given year. This is a reason to use mapping and triage to focus attention on high-impact nodes.

#### Buffer Sizing and Breakeven

Choose a buffer so that $TTS_i$ covers a target quantile $q$ of the recovery-time distribution:

$$TTS_i \ge Q_q(TTR_i)$$

Annual holding cost is $h \cdot c \cdot d \cdot TTS$, where $h$ is the annual holding-cost rate, $c$ the unit cost, and $d$ daily demand. The buffer is justified in expectation when

$$h\, c\, d\, TTS < \lambda \cdot L_{avoided}$$

where $\lambda$ is the annual disruption probability and $L_{avoided}$ is the loss the buffer prevents.

**Example**

Assume unit cost $5, daily demand of 10,000 units, a 60-day buffer, and a 20\% annual holding rate. Inventory value is $5 \times 10{,}000 \times 60 = \$3$ million, and annual holding cost is $600,000. If a disruption would cause $50 million of avoidable loss:

$$\lambda_{breakeven} = \frac{600{,}000}{50{,}000{,}000} = 0.012$$

A 1.2% annual chance of such a disruption makes the buffer break even. Real decisions also weigh obsolescence, quality shelf life, risk appetite, and non-financial impacts.

#### Python Sketch: Hazard-Zone Exposure Screen

This script overlays a hazard footprint on a part-to-site mapping and flags parts whose surviving supply cannot cover the recovery time. The data are illustrative.

```python
from dataclasses import dataclass


@dataclass
class Source:
    supplier: str
    region: str
    share: float


@dataclass
class Part:
    name: str
    tts_days: float
    sources: list


def assess(parts, ttr_by_region):
    hazard = set(ttr_by_region)
    rows = []
    for p in parts:
        hit = [s for s in p.sources if s.region in hazard]
        affected = sum(s.share for s in hit)
        if affected == 0:
            rows.append((p.name, 0.0, p.tts_days, None, None, "unaffected"))
            continue
        ttr = max(ttr_by_region[s.region] for s in hit)
        if affected < 1.0:
            rows.append((p.name, affected, p.tts_days, ttr, None, "partial"))
        else:
            stockout = max(0.0, ttr - p.tts_days)
            rows.append((p.name, affected, p.tts_days, ttr, stockout, "full_outage"))
    return rows


parts = [
    Part("MCU-A", 10, [Source("FabX", "Ibaraki", 1.0)]),
    Part("Pigment-P", 20, [Source("PlantY", "Fukushima", 1.0)]),
    Part("Wafer-W", 30, [Source("S1", "Fukushima", 0.5), Source("S2", "Kyushu", 0.5)]),
    Part("Harness-H", 14, [Source("H1", "Ayutthaya", 0.6), Source("H2", "Vietnam", 0.4)]),
    Part("Valve-V", 5, [Source("V1", "Aichi", 1.0)]),
]

# Hazard overlay: regions in the footprint and assumed recovery time (days)
ttr_by_region = {"Ibaraki": 90, "Fukushima": 60}

rows = assess(parts, ttr_by_region)
for name, a, tts, ttr, so, status in rows:
    ttr_s = "-" if ttr is None else f"{ttr:.0f}"
    so_s = "-" if so is None else f"{so:.0f}"
    print(f"{name:<10} affected={a:>4.0%} TTS={tts:>3.0f} TTR={ttr_s:>3} stockout_days={so_s:>3} {status}")

risk = [r[0] for r in rows if r[4]]
print("Stockout risk:", ", ".join(risk))
```

**Output**

```text
MCU-A      affected=100% TTS= 10 TTR= 90 stockout_days= 80 full_outage
Pigment-P  affected=100% TTS= 20 TTR= 60 stockout_days= 40 full_outage
Wafer-W    affected= 50% TTS= 30 TTR= 60 stockout_days=  - partial
Harness-H  affected=  0% TTS= 14 TTR=  - stockout_days=  - unaffected
Valve-V    affected=  0% TTS=  5 TTR=  - stockout_days=  - unaffected
Stockout risk: MCU-A, Pigment-P
```

The screen is a simplification. It ignores partial-rate production, alternate-source qualification, demand changes, and indirect logistics effects. A partially affected part such as Wafer-W still needs a separate capacity analysis. Real behavior varies.

---

### Architectural Lessons and Mitigation Patterns

| Pattern | Description | Addresses |
| --- | --- | --- |
| Multi-tier mapping | Maintain a database linking each part to its suppliers and plant locations at Tier-2 and deeper, and overlay hazard maps | Visibility gap |
| Criticality ranking | Rank parts by production impact, substitutability, and TTR, not by spend | Underinvestment in low-value, high-impact parts |
| Strategic buffers | Hold inventory for designated critical parts sized to a quantile of TTR | Short TTS |
| Geographic separation | Place alternate sources outside a shared hazard footprint, which lowers $\beta$ | Common-cause failure |
| Pre-qualified alternates | Qualify second sources or alternate fabs before an event, since qualification time adds to TTR | Long switching time |
| Design commonization | Use standardized parts and interfaces so more suppliers can substitute | Specialized lock-in |
| Supplier site hardening | Seismic retrofit, elevated equipment, flood walls, pumping, backup power | Damage severity |
| Early-warning protocols | Use hazard forecasts for slow-onset events to protect or relocate inventory and equipment | Flood preparedness |
| Recovery support agreements | Pre-agree how customers dispatch engineers, equipment, and funds to a stricken supplier | Recovery time |
| Allocation rules | Define how scarce output is distributed across products and customers | Decision latency |
| Insurance and accumulation analysis | Review contingent business interruption cover and aggregate exposures by hazard zone | Financial resilience |
| Rehearsal | Run scenario exercises for a sub-tier loss in a hazard zone | Response speed |

#### Practitioner Checklist

1. Build or update the part-to-site map to the deepest tier feasible for critical parts.
2. Overlay seismic, flood, and other hazard layers on supplier and sub-supplier locations.
3. Compute $HHI_i$ and the share of supply inside each hazard footprint for every critical part.
4. Estimate $TTS_i$ and a distribution of $TTR_i$ that includes cleanroom or equipment recovery and requalification.
5. Rank parts by expected loss $E_i = \lambda_i \times L_i$ and by the gap between $TTR_i$ and $TTS_i$.
6. Choose mitigations (buffers, separated alternates, redesign, supplier hardening) using the breakeven comparison.
7. Pre-agree recovery support, allocation, and escalation procedures.
8. Test the plan with a scenario exercise and revise it.

#### Example: Site Risk Register Schema

An illustrative configuration for tracking critical parts against hazard footprints. Field names and values are examples, not recommendations.

```yaml
critical_part:
  id: MCU-A
  criticality: A
  tts_days: 10
  sources:
    - supplier: FabX
      site: Naka
      region: Ibaraki
      share: 1.0
      qualified_alternate: false
      hazards:
        seismic: high
        flood: low
      ttr_days:
        p50: 60
        p90: 120
  mitigations:
    - type: buffer
      target_days: 90
    - type: alternate_source
      status: qualification_in_progress
      region_separation_km: 500
  recovery_support:
    customer_engineers_on_call: true
    pre_agreed_allocation_rule: highest_margin_models_first
```

---

### Data Caveats

- Quantities such as vehicles lost, revenue impact, market shares, worker counts, HDD price changes, insured losses, and exact dates differ among published accounts and are marked [Unverified] where uncertain.
- Statements about the internal decisions of specific firms rely on press reports, company disclosures, and academic case studies, so details may be incomplete or simplified.
- Model results in this document use illustrative parameters and should not be read as historical estimates.

**Conclusion**

The 2011 Japan earthquake and Thailand floods showed that Tier-1 diversification does not protect an OEM when deeper-tier nodes cluster inside one hazard zone. Both events turned sub-tier concentration, short buffers, and long recovery times into global production stoppages. The effective responses combined **visibility** (mapping parts to sites and hazards), **time buffers** (inventory sized against realistic TTR), **geographic and design flexibility** (separated, pre-qualified alternates), and **collaborative recovery** (customers supporting suppliers). The hazard shapes the tactics: earthquakes require pre-built resilience because warning is minimal, while floods reward early warning and site hardening.

**Related Topics**

- Sub-tier visibility and multi-tier supplier mapping
- Common-cause failure and hazard-correlation modeling
- Time-to-survive and time-to-recover analysis
- Strategic inventory and buffer sizing for critical parts
- Dual sourcing and geographic diversification
- Automotive semiconductor supply concentration
- Industrial estate and cluster risk, including flood defense design
- Contingent business interruption insurance and accumulation risk
- Supplier-assisted recovery and customer mobilization
- Business continuity planning and disruption simulation