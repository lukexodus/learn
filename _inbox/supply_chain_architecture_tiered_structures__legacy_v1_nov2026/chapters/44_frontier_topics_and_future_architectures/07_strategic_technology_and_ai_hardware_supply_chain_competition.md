## Strategic Technology and AI Hardware Supply Chain Competition


### Definition and Scope

**Strategic technology competition** is the contest between states, and the firms aligned with them, for control of technologies whose leadership yields compounding economic, military, and bargaining advantages. The **AI hardware supply chain** is the chain of design tools, intellectual property, fabrication equipment, materials, wafers, memory, packaging, systems, networking, power, and data centers that turns an accelerator design into deployed compute.

Competition happens on four fronts at once:

- **Capability:** who can design and manufacture the most capable accelerators and memory.
- **Capacity:** who can produce enough of them, given scarce packaging, memory, and power.
- **Access:** who is allowed to buy, host, or use them, set through export controls, tariffs, licensing, and investment screening.
- **Resilience:** who can keep producing when a chokepoint is disrupted by a policy decision, a disaster, or a conflict.

**Key Points**

- AI hardware is a serial chain, so output is limited by the scarcest stage, which is often not the one receiving the most attention.
- Chokepoints are held at different tiers by different actors. A Tier 3 equipment supplier can carry more leverage than a Tier 1 system builder.
- Policy is now a physical input. A licensing rule can change which chips a firm may ship, host, or buy, much as a factory outage can.
- Figures in this document are illustrative or drawn from news and analyst reporting available in November 2026. Policy, capacity, and market statuses change quickly, so verify against current official and primary sources. This is educational material, not legal advice.

### Why AI Hardware Is Strategic

| Factor | Why it matters |
| --- | --- |
| Demand growth | AI accelerator wafer demand is projected by TSMC to rise about eleven-fold between 2022 and 2026 according to its own presentation materials |
| Dual use | The same compute serves commercial AI, scientific simulation, intelligence analysis, and military applications |
| Concentration | A few firms and sites control lithography, leading-edge logic, high-bandwidth memory, and advanced packaging |
| Long lead times | New fabs, memory plants, and power infrastructure take years, so shortages persist after demand spikes |
| Capital intensity | Leading-edge fabs and advanced packaging plants cost tens of billions of dollars per site |
| Compounding returns | Compute capacity feeds model capability, which feeds revenue and further investment [thestandard](https://www.thestandard.com.hk/finance/article/331983/TSMC-says-global-chip-market-to-hit-US15-trillion-by-2030-as-AI-drives-growth) |

Compute capacity is commonly expressed in terms of devices, per-device throughput, and utilization. For a training run:

$$FLOP_{train} = N \cdot P \cdot u \cdot t$$

where $N$ is the number of accelerators, $P$ is peak throughput per device (FLOP/s), $u$ is realized utilization, and $t$ is duration in seconds.

**Example:** 100,000 accelerators, each 1 PFLOP/s (low-precision dense peak), at $u = 0.35$ for 30 days ($t = 2.592 \times 10^{6}$ s):

$$FLOP_{train} = 10^{5} \times 10^{15} \times 0.35 \times 2.592 \times 10^{6} \approx 9.07 \times 10^{25}$$

Every factor in this product traces back to a supply chain stage: $N$ to wafers, memory, and packaging, $P$ to process node and design, and $u$ to networking, software, and power.

### Position in Tiered Supply Chain Structures

A conventional tiered structure places raw materials at the bottom (Tier 3), components and processes in the middle (Tier 2), modules and systems above them (Tier 1), and the brand owner or OEM at the top. AI hardware follows this pattern with some unusual inversions.

| Tier | Role | Examples |
| --- | --- | --- |
| Tier 3 (and deeper) | Materials, gases, chemicals, minerals, tools | Silicon wafers, photoresists, specialty gases, high-purity quartz, rare earths, gallium and germanium, lithography and etch equipment, EDA software, processor and interconnect IP |
| Tier 2 | Fabrication, memory, packaging, substrates, optics | Leading-edge foundries, DRAM and HBM makers, 2.5D and 3D packaging, interposers, ABF build-up substrates, optical transceivers |
| Tier 1 | Modules and systems | Accelerator boards, server and rack integrators, networking switches, liquid cooling, power distribution |
| OEM / brand owner | Product definition and demand | Fabless chip designers, and hyperscalers that increasingly design their own silicon |
| Customer | Deployment | Cloud providers, enterprises, governments, sovereign compute programs |

**Structural features that make this chain unusual**

- **The fabless OEM owns the design but not the factory.** The chip designer depends on a Tier 2 foundry, a Tier 2 memory supplier, and a Tier 2 packager for essentially all manufacturing.
- **Tier inversion.** A single lithography vendor sits at Tier 3 yet gates every leading-edge fab above it.
- **Hidden shared dependencies.** Competing designers often use the same foundry, the same HBM suppliers, and the same packaging lines, so a buyer that looks diversified at the design level can be concentrated at Tier 2.
- **Demand-side integration.** Large buyers sign prepayment, take-or-pay, and capacity reservation agreements with suppliers several tiers below them. Memory makers report that customers are seeking long-term agreements and placing prepurchase orders for 2026, and are co-developing customized memory with chip designers from early in the design process. [mobileworldlive](https://www.mobileworldlive.com/ai-cloud/feature-how-the-move-to-custom-hbm-boosts-supply-visibility/)

```mermaid
flowchart LR
    EDA[EDA and IP Licensing] --> DESIGN[Chip Design - GPU and ASIC]
    EQUIP[Lithography and Fab Tools] --> FAB[Leading-Edge Foundry]
    MAT[Wafers Gases Chemicals Photoresist] --> FAB
    DESIGN --> FAB
    DRAM[DRAM Dies] --> HBM[HBM Stacking]
    FAB --> PKG[2.5D and 3D Advanced Packaging]
    HBM --> PKG
    SUB[Substrates and Interposers] --> PKG
    PKG --> SYS[Servers Networking Optics]
    SYS --> DC[Data Centers]
    PWR[Grid Power and Cooling] --> DC
    DC --> CLOUD[Cloud and AI Services]
    POL[Export Controls Tariffs Subsidies] -.-> EQUIP
    POL -.-> FAB
    POL -.-> HBM
    POL -.-> SYS
    POL -.-> DC
```

(svg_diagram) The illustration below lists the stages and the typical chokepoint at each.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="Arial, Helvetica, sans-serif">
<title>AI Hardware Chokepoint Map (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">AI Hardware Chokepoint Map (svg_diagram)</text>
<rect x="20" y="52" width="300" height="40" rx="4" fill="#e8dff5" stroke="#6c3fa0" stroke-width="2" />
<text x="170" y="77" text-anchor="middle" font-size="13" fill="#111111">Design Tools and IP</text>
<line x1="320" y1="72" x2="332" y2="72" stroke="#555555" stroke-width="2" />
<text x="338" y="76" font-size="12" fill="#222222">EDA software and core IP licensing</text>
<rect x="20" y="102" width="300" height="40" rx="4" fill="#dbe7f5" stroke="#2b5c9a" stroke-width="2" />
<text x="170" y="127" text-anchor="middle" font-size="13" fill="#111111">Lithography and Fab Equipment</text>
<line x1="320" y1="122" x2="332" y2="122" stroke="#555555" stroke-width="2" />
<text x="338" y="126" font-size="12" fill="#222222">EUV tools from a single supplier</text>
<rect x="20" y="152" width="300" height="40" rx="4" fill="#d6f0f0" stroke="#17808a" stroke-width="2" />
<text x="170" y="177" text-anchor="middle" font-size="13" fill="#111111">Leading-Edge Wafer Fabrication</text>
<line x1="320" y1="172" x2="332" y2="172" stroke="#555555" stroke-width="2" />
<text x="338" y="176" font-size="12" fill="#222222">Few sites, heavily concentrated geography</text>
<rect x="20" y="202" width="300" height="40" rx="4" fill="#fdf1d6" stroke="#b9770e" stroke-width="2" />
<text x="170" y="227" text-anchor="middle" font-size="13" fill="#111111">High-Bandwidth Memory</text>
<line x1="320" y1="222" x2="332" y2="222" stroke="#555555" stroke-width="2" />
<text x="338" y="226" font-size="12" fill="#222222">Three suppliers, volumes sold out in advance</text>
<rect x="20" y="252" width="300" height="40" rx="4" fill="#e8f6ee" stroke="#1e8449" stroke-width="2" />
<text x="170" y="277" text-anchor="middle" font-size="13" fill="#111111">Advanced Packaging and Substrates</text>
<line x1="320" y1="272" x2="332" y2="272" stroke="#555555" stroke-width="2" />
<text x="338" y="276" font-size="12" fill="#222222">CoWoS-class capacity gates accelerator output</text>
<rect x="20" y="302" width="300" height="40" rx="4" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="170" y="327" text-anchor="middle" font-size="13" fill="#111111">Systems, Networking, Optics</text>
<line x1="320" y1="322" x2="332" y2="322" stroke="#555555" stroke-width="2" />
<text x="338" y="326" font-size="12" fill="#222222">Racks, switches, transceivers, liquid cooling</text>
<rect x="20" y="352" width="300" height="40" rx="4" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="170" y="377" text-anchor="middle" font-size="13" fill="#111111">Power and Data Center Sites</text>
<line x1="320" y1="372" x2="332" y2="372" stroke="#555555" stroke-width="2" />
<text x="338" y="376" font-size="12" fill="#222222">Grid interconnection, permitting, transformers</text>
<text x="360" y="410" text-anchor="middle" font-size="11" fill="#444444">Output is capped by the scarcest stage, and policy can add a constraint at any stage</text>
</svg>

### Chokepoint Analysis

The table below is a qualitative screening [Inference: assessments are judgment-based and change over time].

| Stage | Concentration | Replacement lead time | Main exposure |
| --- | --- | --- | --- |
| EUV lithography | Single supplier for EUV systems | Years | Tool export rules, service and parts access |
| Leading-edge logic fabrication | One firm leads, two challengers trail | Years to build and qualify a fab | Geographic concentration, geopolitical risk |
| HBM | Three suppliers | Years for new capacity, months to qualify a new stack with a customer | Sold-out allocation, yield on new generations |
| Advanced packaging (CoWoS-class) | One firm dominant, challengers growing | 1 to 3 years for new lines | Capacity allocation, location of packaging relative to fabs |
| ABF substrates and interposers | Few suppliers, dominant materials supplier in build-up film | 1 to 2 years | Materials and substrate capacity |
| Optical and networking components | Moderately concentrated | 6 to 24 months | Transceiver supply, silicon photonics ramp |
| Specialty materials and gases | Concentrated by geography | Months to years | Export licensing, single-country processing |
| Power equipment and sites | Utility- and region-specific | Multi-year | Grid interconnection queues, transformer and turbine availability |

#### The bottleneck model

Treat the chain as a set of stages, each with a capacity measured in finished-accelerator equivalents per period. Output is the minimum:

$$Q = \min_i C_i$$

Expanding a non-binding stage adds nothing. Expanding the binding stage raises output only until the next stage binds.

**Example**

```python
base = {
    "Leading-edge wafers": 1.40,   # million accelerator-equivalents per quarter (illustrative)
    "HBM": 1.05,
    "Advanced packaging": 0.95,
    "Substrates": 1.30,
    "Test and integration": 1.60,
}

def output(caps):
    stage = min(caps, key=caps.get)
    return caps[stage], stage

base_q, _ = output(base)
scenarios = {
    "Baseline": {},
    "Packaging +30%": {"Advanced packaging": 1.30},
    "Packaging +30% and HBM +20%": {"Advanced packaging": 1.30, "HBM": 1.20},
}

for name, mult in scenarios.items():
    caps = {k: v * mult.get(k, 1.0) for k, v in base.items()}
    q, stage = output(caps)
    print(f"{name}: {q:.3f}M/qtr, binding stage = {stage}, change = {(q / base_q - 1) * 100:+.1f}%")
```

**Output**



```
Baseline: 0.950M/qtr, binding stage = Advanced packaging, change = +0.0%
Packaging +30%: 1.050M/qtr, binding stage = HBM, change = +10.5%
Packaging +30% and HBM +20%: 1.235M/qtr, binding stage = Advanced packaging, change = +30.0%
```

Raising packaging by 30% yields only a 10.5% gain because HBM then binds. Capacity must be expanded in the right sequence across stages. The same logic explains why a firm that secures wafers but not memory or packaging cannot ship product.

#### Concentration and series availability

Concentration at a stage is measured with the Herfindahl-Hirschman Index:

$$HHI = \sum_{i=1}^{N} s_i^2$$

where $s_i$ is supplier $i$'s share as a fraction. For example, a three-supplier stage with shares of 0.55, 0.25, and 0.20 has $HHI = 0.3025 + 0.0625 + 0.04 = 0.405$, and a single-source stage has $HHI = 1$.

If each stage $i$ is independently available with probability $A_i$, then the chain is available with:

$$A = \prod_i A_i$$

**Example:** five stages, each with $A_i = 0.97$, give $A = 0.97^5 \approx 0.859$. Adding an independent second source at one stage gives that stage $1 - (1 - 0.97)^2 = 0.9991$, so $A = 0.97^4 \times 0.9991 \approx 0.8845$, a gain of about 2.6 percentage points. The independence assumption is optimistic: two sources that share a foundry, a region, or an upstream material fail together, so apparent redundancy can overstate true resilience.

### Current Landscape (as of mid-November 2026)

The points below are drawn from news and analyst reporting retrieved in November 2026. Some rest on secondary sources, so verify specifics against primary documents.

#### Leading-edge logic and advanced packaging

- Reported plans have TSMC's CoWoS capacity roughly doubling, from about 130,000 wafers per month at the end of 2026 to about 260,000 by the end of 2028. [Unverified: reported figures from supply chain sources] [trendforce](https://www.trendforce.com/news/2026-09-14/news-tsmc-reportedly-targets-22-2nm-16-3nm-capacity-boost-by-mid-2027-cowos-to-double-by-2028/)
- Advanced packaging, rather than wafer output, remains the binding constraint on AI accelerator production, and TSMC announced a further $100 billion for Arizona fabs and packaging facilities. [tomshardware](https://www.tomshardware.com/tech-industry/tsmc-commits-another-100-billion-to-arizona-for-at-least-four-more-2nm-fabs)
- TSMC raised its 2026 capital spending range to $60 billion to $64 billion, with most going to advanced process technologies. [datacenterknowledge](https://www.datacenterknowledge.com/infrastructure/tsmc-expands-arizona-campus-to-265b-as-ai-demand-surges)
- Advanced chips made in Arizona may still need to be shipped to Taiwan for packaging until U.S. packaging capacity comes online, and other packaging firms such as Amkor, UMC, and ASE are drawing interest as alternatives to TSMC's limited capacity. [digitalcitizen](https://www.digitalcitizen.life/tsmc-reportedly-plans-to-double-cowos-capacity-by-2028-as-ai-packaging-demand-keeps-rising/)
- Analysts estimate that Intel's EMIB-T packaging capacity could grow substantially between 2027 and 2028, giving customers an alternative route. [Unverified: analyst estimates] [trendforce](https://www.trendforce.com/news/?p=64011)

#### High-bandwidth memory

- The three merchant DRAM suppliers describe their 2026 HBM output as effectively committed, and new capacity under construction is not expected to reach volume production until 2028 to 2029. [intuitionlabs](https://intuitionlabs.ai/articles/hbm-dram-ai-memory-demand)
- Samsung and SK hynix were reported to hold about 90% of global HBM production, with HBM4 mass production beginning in February 2026. [Inference: share figures differ by source and period; Micron is the third supplier] [introl](https://introl.com/blog/south-korea-hbm4-stargate-memory-supercycle-2026)
- HBM4 raises manufacturing complexity, and its price premium over the prior generation was expected to exceed 30%. [iconnect007](https://iconnect007.com/article/148794/hbm4-validation-expected-in-2q26-three-major-suppliers-poised-to-shape-nvidia-supply-landscape/148791/ein)
- One report said that the leading buyer might relax HBM4 performance requirements to secure stable supply, because suppliers faced capacity and yield limits. [Unverified: single secondary report] [trendforce](https://www.trendforce.com/news/2026/02/13/news-nvidia-may-relax-hbm4-specs-as-samsung-and-sk-hynix-reportedly-face-capacity-yield-limits/)
- As of September 2026, analysts described a multi-quarter memory shortage driven mainly by AI accelerator demand for HBM. The shortage has spread to conventional DRAM, because capacity moved to HBM. [intuitionlabs](https://intuitionlabs.ai/pdfs/hbm-dram-ai-memory-demand.pdf)

#### Export controls and enforcement

- The U.S. approved sales of Nvidia's H200 and AMD's MI308 to China, with reporting indicating this was in effect by May 2026. [builtin](https://builtin.com/articles/trump-lifts-ai-chip-ban-china-nvidia)
- Blackwell-generation GPUs remain barred from export to China, while the H200 is allowed subject to a prescribed shipping route. [Unverified: details of the arrangement] [TechCrunch](https://techcrunch.com/2026/11/13/export-banned-nvidia-chips-are-behind-chinas-most-powerful-ai-models-uh-oh-jensen/)
- Epoch AI estimated that about two million advanced chips entered China in 2024 and 2025 through schemes that hid their final destination. [Unverified: estimate; allegations of specific misuse are contested by named parties] [TechCrunch](https://techcrunch.com/2026/11/13/export-banned-nvidia-chips-are-behind-chinas-most-powerful-ai-models-uh-oh-jensen/)
- On November 16, 2026, the Commerce Department announced that exports of high-performance chips to Malaysia, Singapore, Indonesia, Thailand, and Brazil would require licenses, targeting both smuggling and Chinese use of computing capacity in other countries. [yahoo](https://www.yahoo.com/news/politics/articles/us-tightens-ai-chip-export-023324720.html)
- Reporting says the rule works by attaching license conditions to chip shipments rather than declaring remote cloud access itself an export, with a threshold of about 12 million in total processing performance, estimated at around 750 H100-class chips. [Unverified: secondary reporting on a newly issued rule; confirm against the Federal Register text] [techtimes](https://www.techtimes.com/articles/330858/20261116/ai-chip-export-rule-sets-cloud-license-line-roughly-750-nvidia-h100s-china-linked-tenants.htm)
- The same package was reported to formally rescind the earlier global AI diffusion rule. [yournews](https://yournews.com/2026/11/16/7269420/us-tightens-ai-chip-export-controls-on-china-as-trump/)

#### Tariffs

- A Section 232 proclamation imposed a 25% tariff on certain advanced computing chips, including the Nvidia H200 and AMD MI325X, effective January 15, 2026. [thomsonreuters](https://www.thomsonreuters.com/en-us/help/onesource-global-trade/regulatory-insights/2026/january-15th/trump-admin-tariffs-advanced-ai-chips-232.html)
- The tariff carries exemptions for chips used in U.S. data centers, repairs, research and development, and startups. It excludes memory chips, and a broader second phase of semiconductor tariffs was left open. [kpmg](https://kpmg.com/us/en/taxnewsflash/news/2026/01/united-states-imposes-tariff-advanced-computing-chips.html)[ibselectronics](https://www.ibselectronics.com/resources/news/u-s-imposes-25-tariff-on-select-ai-chips-with-key-exemptions/)
- Tariffs on Chinese semiconductor imports were reported as postponed until June 2027. [Unverified: verify current status] [mexicobusiness](https://mexicobusiness.news/trade-and-investment/news/trump-slaps-25-section-232-tariff-nvidia-amd-ai-chips)

#### China's response and self-sufficiency push

- Huawei was reported to plan about 600,000 Ascend 910C chips in 2026, and to have introduced the UnifiedBus protocol, which can link up to 15,488 Ascend chips. Interconnect scale can partly offset lower per-chip performance, at the cost of power and complexity [Inference]. [gulfnews](https://gulfnews.com/technology/huawei-to-double-output-of-top-ai-chip-as-nvidia-wavers-in-china-1.500287469)
- One analysis suggested Huawei would produce only a small fraction of equivalent U.S. AI compute through 2026, while domestic chips could reach about half of China's high-end AI chip segment by year end, and SMIC planned to double its 7nm capacity. [Unverified: analyst projections] [chozan](https://chozan.co/?p=43477)
- Reporting identifies HBM supply and domestic fab capacity as towering bottlenecks for China's chip champions. [tomshardware](https://www.tomshardware.com/tech-industry/artificial-intelligence/chinas-chip-champions-ramp-up-production-of-ai-accelerators-at-domestic-fabs-but-hbm-and-fab-production-capacity-are-towering-bottlenecks)
- Huawei expected AI processor revenue of roughly $12 billion in 2026, up from $7.5 billion the year before. [Unverified] [tomshardware](https://www.tomshardware.com/tech-industry/huawei-expects-12-billion-in-ai-chip-revenue-this-year-as-nvidias-china-market-share-hits-zero)

#### Critical minerals and materials

- China extended the suspension of its October 2025 export controls to January 10, 2027, while controls announced in April 2025 on seven medium and heavy rare earth elements remain in force. [spglobal](https://www.spglobal.com/energy/en/news-research/latest-news/metals/110926-china-extends-rare-earth-export-suspension-to-january-2027)
- The suspended measures include a rule that would require licenses for foreign-made products containing a small share of China-origin rare earths. [strtrade](https://www.strtrade.com/trade-news-resources/str-trade-report/november/china-moves-to-implement-commitments-under-trade-deal-with-u-s)
- Analysts note the suspension left a licensing architecture intact, which gives Beijing a standing view into foreign supply chains and the ability to tighten again. [shapingtomorrow](https://decision-intel.shapingtomorrow.com/scans/supply-chains-critical-minerals/2026-07-07-extraterritorial-mineral-licensing/scan.html)
- China is estimated to hold about 75% of rare earth mining output and about 85% of processing capacity, with shares above 95% for some heavy elements. [Inference: estimates vary by source] [skillings](https://www.skillings.net/?p=99262)

Rare earths matter to AI hardware less through the chips themselves and more through magnets in motors, fans, and power equipment, and through materials used in fab tools and chambers (for example yttrium-based ceramics in plasma etch equipment) [Inference]. Gallium and germanium, also subject to Chinese export licensing since 2023, feed power electronics and optical components [Unverified: current licensing status; verify].

### Strategic Instruments

| Instrument | Mechanism | Who uses it | Typical effect on supply chains |
| --- | --- | --- | --- |
| Chip-level export controls | License requirements based on performance metrics and destination | U.S. and aligned governments | Splits product lines by market, creates compliance overhead, drives diversion risk |
| Equipment and technology controls | Restrict tools, software, and know-how for advanced fabrication | U.S., Netherlands, Japan and others | Slows capability growth at the targeted foundry tier |
| Foreign direct product rules | Control foreign-made items built with controlled technology | U.S. | Extends reach to non-U.S. firms |
| Entity listings | Bar named firms from receiving controlled items | U.S., China | Requires counterparty screening across tiers |
| Tariffs and offset programs | Tax imports, with relief for domestic investment | U.S. and others | Shifts sourcing and capital location; exemptions shape behavior |
| Subsidies and tax credits | Fund fabs, packaging, and R&D | U.S. CHIPS program, EU, Japan, Korea, India, China | Adds capacity outside incumbent clusters; can create overcapacity |
| State-backed investment funds | Direct equity into national champions | China (national semiconductor funds), others | Accelerates domestic substitution |
| Mineral and materials export licensing | License or restrict exports of processed materials | China | Creates leverage over magnets, power, and fab inputs |
| Investment screening | Review foreign acquisitions and outbound investment | U.S., EU, China | Limits cross-border capital flows into strategic firms |
| Procurement preferences | Require domestic or trusted suppliers for public-sector buyers | China, U.S., EU | Creates protected demand |
| Equity stakes and golden shares | Government ownership in strategic firms | U.S., others [Unverified: scope varies] | Aligns firm decisions with national priorities |

**Key Points**

- Instruments interact. A subsidy can fund the same fab that a tariff protects, while an export control can push the controlled party to fund domestic substitution.
- Every instrument has a lag between announcement and effect, and a loophole or leakage rate. Diversion through third countries is the most frequently cited leakage for chip controls.
- Policy tends to oscillate. The same chip can move from banned to licensed to licensed-with-conditions in a year, so supply chain plans should model several regimes and not one.

### Measuring Controlled Compute

Performance-based controls need a metric. A widely used one is **Total Processing Performance (TPP)**, which reporting defines as two times the multiply-accumulate rate times the bit length, aggregated across the chip's processing units. Because one multiply-accumulate counts as two operations, TPP reduces to dense throughput in TFLOP/s multiplied by operand bit length: [techtimes](https://www.techtimes.com/articles/330858/20261116/ai-chip-export-rule-sets-cloud-license-line-roughly-750-nvidia-h100s-china-linked-tenants.htm)

$$TPP = 2 \times MacTOPS \times b = TFLOPS_{dense} \times b$$

**Example:** an H100-class accelerator with about 989 TFLOP/s dense at 16-bit precision has:

$$TPP \approx 989.4 \times 16 \approx 15{,}830$$

An aggregate threshold of 12 million TPP then corresponds to $12{,}000{,}000 / 15{,}830 \approx 758$ devices, consistent with the "roughly 750" estimate cited in reporting. TPP is a regulatory construct. It rewards low-precision throughput, ignores memory bandwidth and interconnect, and can be gamed by chip redesign or by clustering many smaller devices. Real rules add further criteria such as performance density, so confirm the current definitions in the official text.

### Compliance Architecture for Controlled Shipments

Firms that design, make, ship, host, or resell AI hardware need export compliance built into operations. The decision flow below is a teaching model, not the actual regulation.

```mermaid
flowchart TD
    A[Shipment or Hosting Request] --> B{Item above control level?}
    B -- No --> C[Standard screening]
    B -- Yes --> D{Destination or end user restricted?}
    D -- Yes --> E[Deny or license with presumption of denial]
    D -- No --> F{Aggregate volume above review threshold?}
    F -- Yes --> G[License required with conditions]
    F -- No --> H[Ship under screening and recordkeeping]
    C --> I[Record and monitor]
    H --> I
    G --> I
```

**Example**

```python
from dataclasses import dataclass

# Illustrative teaching parameters only; real thresholds and rules differ and change.
CONTROL_TPP = 4800
AGG_REVIEW_TPP = 12_000_000

def tpp(dense_tflops, bits):
    return 2 * (dense_tflops / 2) * bits

CHIP_TPP = tpp(989.4, 16)   # about 15,830

@dataclass
class Shipment:
    label: str
    units: int
    destination_group: str   # "A" trusted, "B" higher-diversion-risk, "D" restricted
    end_user_listed: bool

def decide(s):
    agg = CHIP_TPP * s.units
    if s.end_user_listed:
        return "DENY - listed end user", agg
    if CHIP_TPP < CONTROL_TPP:
        return "NO LICENSE REQUIRED", agg
    if s.destination_group == "D":
        return "LICENSE REQUIRED - restricted destination", agg
    if s.destination_group == "B" and agg >= AGG_REVIEW_TPP:
        return "LICENSE REQUIRED - aggregate threshold", agg
    return "NO LICENSE REQUIRED WITH SCREENING", agg

cases = [
    Shipment("A", 500, "B", False),
    Shipment("B", 800, "B", False),
    Shipment("C", 100, "D", False),
    Shipment("D", 50, "A", True),
]
for c in cases:
    decision, agg = decide(c)
    print(f"{c.label}: {decision} (aggregate TPP = {agg:,.0f})")
```

**Output**



```
A: NO LICENSE REQUIRED WITH SCREENING (aggregate TPP = 7,915,200)
B: LICENSE REQUIRED - aggregate threshold (aggregate TPP = 12,664,320)
C: LICENSE REQUIRED - restricted destination (aggregate TPP = 1,583,040)
D: DENY - listed end user (aggregate TPP = 791,520)
```

**Operational controls commonly used** [Inference: practices vary by firm and jurisdiction]

- Classify every SKU against the current control lists, and re-classify when firmware, clocking, or configuration changes.
- Screen end users, ultimate consignees, and data center operators against restricted-party lists, and apply ownership look-through (affiliates and beneficial owners).
- Maintain serial-number-level traceability from factory to installed site, and audit installed locations.
- Watch for diversion red flags: buyers with no plausible need for the volume, unusual payment or routing patterns, resellers that avoid end-use statements, and sudden demand from transshipment hubs.
- Write end-use and re-export restrictions into contracts, with audit rights and termination for violations.
- Treat hosting as an exposure. Rules increasingly reach compute provided from third countries to restricted customers.

### Demand-Side and Supply-Side Strategies

| Actor | Strategy | Rationale | Trade-off |
| --- | --- | --- | --- |
| Hyperscaler | Custom silicon alongside merchant GPUs | Reduces dependence on one vendor and tunes cost per workload [Inference] | Heavy design investment; still shares foundry, HBM, and packaging chokepoints |
| Hyperscaler | Prepayments and multi-year capacity agreements | Secures scarce memory and packaging | Locks in volume and price; stranded commitment if demand falls |
| Chip designer | Multi-foundry and multi-packager qualification | Reduces single-site risk | Re-qualification cost, possible performance divergence |
| Memory maker | Customer-specific HBM and long-term contracts | Improves demand visibility and margins | Concentrates exposure on a few customers |
| Foundry | Regionalize fabs and packaging | Meets customer and policy demands | Higher cost, ramp complexity |
| Government | Subsidies, tax credits, equity | Builds domestic capacity | Fiscal cost; uneven ramp; overcapacity risk |
| Government | Sovereign compute programs | Ensures national access to compute | Dependence on imported hardware remains |
| China-based firms | Domestic accelerators, large interconnected clusters, software porting | Reduces exposure to U.S. policy | Lower per-chip performance, dependence on 7nm-class capacity and limited HBM |
| Allied governments | Coordinated equipment controls and licensing | Prevents leakage via non-U.S. tools | Diplomatic cost, enforcement gaps |

Demand-side custom silicon matters but does not remove the chain's chokepoints. Memory supply for Google's seventh-generation TPUs, for example, comes from the same small set of HBM suppliers. Competing merchant platforms such as AMD's MI450 Helios generation draw on the same advanced memory ecosystem. [introl](https://introl.com/blog/south-korea-hbm4-stargate-memory-supercycle-2026)[iconnect007](https://iconnect007.com/article/148794/hbm4-validation-expected-in-2q26-three-major-suppliers-poised-to-shape-nvidia-supply-landscape/148791/ein)

### Power and Data Centers as a Strategic Constraint

Even with chips in hand, compute must be powered and cooled. The facility-level power for a cluster is:

$$P_{facility} = N \cdot p_{acc} \cdot k_{sys} \cdot PUE$$

where $p_{acc}$ is average accelerator power, $k_{sys}$ is the multiplier for host CPUs, networking, and storage, and $PUE$ is power usage effectiveness.

**Example (illustrative):** $N = 100{,}000$, $p_{acc} = 1.2$ kW, $k_{sys} = 1.4$, $PUE = 1.25$:

$$P_{IT} = 100{,}000 \times 1.2 \times 1.4 = 168 \text{ MW}$$



$$P_{facility} = 168 \times 1.25 = 210 \text{ MW}$$

At 80% utilization over a year, energy use is $210 \times 8760 \times 0.8 \approx 1{,}471{,}680$ MWh. At $70/MWh that is about $103 million per year. Against roughly $3 billion of accelerators at an assumed $30,000 each, annual energy is about 3.4% of hardware cost. The real constraint is the availability of 200+ MW of grid capacity in a specific location, not the energy bill. Interconnection queues, transformer and switchgear lead times, turbine supply, cooling water, and permitting can each delay deployment by years [Inference: lead times vary widely by region]. Power is therefore both a supply chain stage and a siting criterion that interacts with export rules, since location and ownership of the site determine which shipments are permitted.

### Quantifying Risk and the Value of Diversification

Expected annual loss from a stage disruption is:

$$EAL = p \times D \times L$$

with $p$ the annual probability, $D$ the duration in days, and $L$ the daily loss.

**Example (illustrative):** a firm depends on one advanced packaging site cluster. $p = 0.02$ per year for a serious disruption, $D = 120$ days, $L = \$30$ million per day:

- Single source: $0.02 \times 120 \times 30 = \$72$ million per year.
- With a pre-qualified second packager that cuts recovery to 45 days: $0.02 \times 45 \times 30 = \$27$ million per year.
- Reduction in expected loss: $45 million per year. If the second source costs $20 million per year (qualification, premium, held capacity), the net benefit is $25 million per year.

Expected value understates tail risk, and a regional event can disrupt both sources together. The more useful comparison for an exposed stage is time to recover versus time to survive:

$$Gap = \max(0,\; TTR - TTS)$$

where $TTR$ is the time to restore or replace the stage and $TTS$ is how long inventory, work in process, and alternate supply can sustain operations.

### Scenarios and Signposts

| Scenario | Description | Supply chain effect | Signposts to watch |
| --- | --- | --- | --- |
| Managed tightening | Controls extended to hosting and transshipment, enforcement strengthened | Higher compliance cost, shifts in where capacity is hosted | New licensing rules, enforcement actions, hub-country policy |
| Selective loosening | Licensed sales of older-generation chips permitted under conditions | Revenue returns for suppliers; domestic substitution slows or continues | License approvals, conditions attached, tariff or revenue-sharing terms |
| Bifurcated stacks | Two largely separate ecosystems with different standards, chips, and software | Duplicate supply chains, loss of scale economies | Domestic chip share in China, software framework divergence |
| Packaging and memory shortage persists | Demand outpaces HBM and CoWoS-class expansion | Allocation, price increases, delayed deployments | Contract price changes, supplier capex, qualification of alternates |
| Materials escalation | Mineral and materials licensing tightens again | Costs and delays at tool, magnet, and power supply tiers | Expiry of suspensions (currently January 2027), new entity listings |
| Concentrated-site disruption | Natural disaster, accident, or conflict affecting a key cluster | Multi-quarter outage at a chokepoint | Insurance pricing, government stockpiling, relocation announcements |
| Demand reversal | AI spending slows or efficiency gains reduce chip demand | Idle capacity, stranded take-or-pay commitments | Utilization, spot pricing, hyperscaler capex guidance |

### Risks and Failure Modes

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Single-site concentration | One region hosts leading-edge fabrication and much of packaging | Regional fabs and packaging, inventory buffers, multi-site qualification |
| Policy whiplash | Rules change quickly and sometimes reverse | Scenario planning, modular product configurations, contract clauses for regulatory change |
| Diversion and compliance failure | Controlled chips reach restricted users through third parties | End-user screening, serialized tracking, audit rights, hub-country diligence |
| Memory allocation shocks | HBM sold out in advance, new generations yield poorly | Long-term agreements, multi-supplier qualification, design flexibility on memory spec |
| Upstream materials leverage | Processing concentrated in one country | Diversified sourcing, recycling, stockpiles, substitution |
| Overbuild | Subsidized capacity outruns demand | Stage-gated investment, flexible lines |
| Stranded commitments | Prepayments and take-or-pay deals outlast demand | Staggered contracts, resale rights, capacity swaps |
| IP and talent leakage | Know-how shared through joint ventures or hiring | Access control, compartmentalization, legal protections |
| Power and siting delays | Grid and permitting hold back deployments | Early interconnection requests, on-site generation, flexible siting |
| Legacy chip dependency | Mature-node components (automotive, power) disrupted by a dispute at one supplier | Map mature-node exposure, qualify second sources [Inference: a 2025 dispute at a Dutch-Chinese chipmaker disrupted automotive supply; verify details] |
| Ecosystem lock-in | Software stack ties customers to one vendor | Portability layers, open frameworks, multi-vendor testing |
| Technology disruption | New architectures or packaging methods change chokepoints | Technology watch, R&D partnerships |

### Implementation Roadmap

1. **Map the chain to deep tiers.** Identify foundry, memory, packaging, substrate, optics, and power dependencies for every product, including shared suppliers across your supposedly separate vendors.
2. **Locate the binding stage.** Use the bottleneck model to find which stage limits output now and which will limit it after the next expansion.
3. **Score exposure.** Combine concentration, replacement lead time, and policy risk for each critical stage, and compute the $TTR$ versus $TTS$ gap.
4. **Build a regulatory model.** Track export controls, tariffs, and licensing in every jurisdiction you ship from, host in, or sell to, and design product variants and contracts to survive regime changes.
5. **Secure capacity.** Negotiate multi-year allocations for memory and packaging, with flexibility clauses and clear remedies for supply shortfalls.
6. **Qualify alternates.** Pre-qualify second sources and second sites for the stages with the largest exposure gap, accepting the performance and cost trade-offs.
7. **Embed compliance.** Automate classification, screening, and traceability, and run diversion-risk reviews for resellers and hosting partners.
8. **Plan power and siting early.** Secure grid capacity and permits before hardware is ordered.
9. **Stress test.** Run exercises for policy shocks, site outages, and demand reversals, and measure actual recovery times.
10. **Review continuously.** Refresh the map, the model, and the compliance rules on a fixed cadence and after any major policy event.

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Binding-stage headroom | Capacity of the next-scarcest stage divided by the binding stage |
| Supplier concentration | $HHI$ by critical stage and by jurisdiction |
| Single-source share | Share of critical inputs with only one qualified source |
| Exposure gap | $\max(0, TTR - TTS)$ per critical stage |
| Allocation coverage | Share of forecast memory and packaging demand under committed supply |
| Qualified-alternate coverage | Share of critical stages with a qualified second source or site |
| Regulatory readiness | Share of SKUs with current export classification and documented license decisions |
| Screening coverage | Share of shipments and hosting customers screened against restricted-party lists with ownership look-through |
| Traceability | Share of accelerators tracked by serial number to installed location |
| Power readiness | Megawatts of secured, energized capacity relative to planned deployments |
| Commitment exposure | Value of prepayments and take-or-pay obligations relative to revenue |
| Cost of resilience | Incremental cost of dual sourcing, inventory, and compliance as a share of hardware cost |
| Time to deploy | Delay from hardware order to productive cluster use |

**Conclusion**

AI hardware competition is a contest over a serial chain whose output is limited by its scarcest stage, and whose chokepoints (lithography, leading-edge fabrication, high-bandwidth memory, advanced packaging, materials, and power) are held by a small number of firms and places. Governments now treat those chokepoints as instruments of policy, using export controls, tariffs, subsidies, and mineral licensing, and the rules shift quickly. The practical response combines supply chain analysis and compliance engineering. Firms need to map dependencies to deep tiers, find the binding stage, expand capacity in sequence, qualify alternates before they are needed, and build export compliance into operations. Plans should assume that policy, capacity, and technology will all keep changing.

**Related Topics**

- Semiconductor export control regimes and compliance engineering
- High-bandwidth memory architecture and supply dynamics
- Advanced packaging (2.5D, 3D, chiplets) and substrate supply
- Foundry geography, fab siting, and regional semiconductor subsidies
- Critical minerals, rare earths, and materials processing chokepoints
- Data center power, grid interconnection, and cooling supply chains
- Custom silicon and hyperscaler vertical integration
- Sovereign compute programs and national AI infrastructure
- Time-to-recover and time-to-survive resilience modeling
- Sanctions screening, ownership look-through, and diversion-risk analytics