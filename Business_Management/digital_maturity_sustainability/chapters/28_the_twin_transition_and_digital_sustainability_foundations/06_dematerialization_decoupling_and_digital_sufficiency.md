## Dematerialization, Decoupling and Digital Sufficiency


### Overview and Context

The **twin transition** is the strategic idea that digital transformation and ecological transformation should be pursued together, with digital technologies helping the economy use fewer resources and emit less. Three concepts determine whether that promise holds:

- **Dematerialization** is the reduction of material and energy throughput associated with delivering a unit of service or economic value.
- **Decoupling** is the break of the historical link between economic activity (or service volume) and environmental pressure.
- **Digital sufficiency** is the strategy of keeping the *level* of digital resource consumption within ecological limits through design, regulation, and culture, rather than relying only on per-unit efficiency.

A **rebound effect** is the portion of expected efficiency savings that is lost because lower costs and added convenience trigger more consumption. Rebound is the main reason dematerialization claims often fail at system level and why sufficiency is treated as a necessary complement to efficiency.

**Key Points**

- Dematerialization can be *relative* (less resource per unit of output) or *absolute* (less total resource use). Only absolute reductions matter for staying within planetary limits.
- Decoupling comes in relative and absolute forms. Evidence for absolute decoupling of economic growth from material use is limited, and for emissions it is real but usually too slow in many assessments.
- Digital technologies substitute for physical flows (paper, discs, trips, buildings), but they add their own footprint (devices, networks, data centers, e-waste) and often induce additional demand.
- Efficiency and consistency (shifting to renewable or circular inputs) change the *intensity* of service delivery. Sufficiency addresses the *volume*, which is the only lever that acts directly on absolute totals.
- Digital sufficiency is commonly structured along four dimensions: hardware, software, data, and use.
- Sufficiency is not deprivation. It includes a floor (adequate digital access and participation) as well as a ceiling (limits on excess).

---

### Core Definitions

| Term | Definition |
| --- | --- |
| Dematerialization | Decline in material or energy use per unit of service or value |
| Relative dematerialization | Material intensity falls, but total material use may still rise |
| Absolute dematerialization | Total material use falls |
| Transmaterialization | Shift from one material or resource class to another (e.g., paper to electronics, bulk materials to critical metals) |
| Relative decoupling | Environmental pressure grows, but more slowly than activity |
| Absolute decoupling | Environmental pressure stays flat or falls while activity grows |
| Resource decoupling | Decoupling of economic activity from resource extraction or use |
| Impact decoupling | Decoupling of economic activity from environmental damage (emissions, toxicity, biodiversity loss) |
| Efficiency | Less resource per unit of service |
| Consistency | Resource flows that are compatible with natural cycles (renewable energy, circular materials) |
| Sufficiency | Limiting or reducing the absolute level and kind of consumption |
| Digital sufficiency | Sufficiency applied to hardware, software, data, and usage of information and communication technology (ICT) |
| Embodied impact | Environmental impact from manufacturing, transport, and end-of-life of a product, as opposed to its use phase |
| Sustainable consumption corridor | A range between a minimum standard (enough for a good life) and a maximum standard (not at others' or the planet's expense) |

---

### Mathematical Foundations

#### Impact Identity

The classic IPAT identity decomposes environmental impact into population, affluence, and technology:

$$I = P \cdot A \cdot T$$

where $P$ is population, $A$ is activity per person, and $T$ is impact per unit of activity. For a digital service, define resource use (energy, materials, or emissions) as:

$$R = S \cdot \iota$$

where $S$ is the volume of service (queries, GB delivered, devices in use) and $\iota$ is resource use per unit of service. For small changes, growth rates add:

$$g_R \approx g_S + g_\iota$$

Exactly, over one period:

$$1+g_R = (1+g_S)(1+g_\iota)$$

#### Condition for Absolute Decoupling

Absolute decoupling requires $g_S>0$ and $g_R\le 0$. The intensity must therefore fall at least as fast as activity grows:

$$(1+g_\iota)(1+g_S)\le 1 \quad\Rightarrow\quad g_\iota \le \frac{1}{1+g_S}-1$$

To achieve a target change in total resource use $g_R$ given activity growth $g_S$, the required intensity change is:

$$g_\iota = \frac{1+g_R}{1+g_S}-1$$

**Example (hypothetical numbers):** Activity grows 3% per year and the target is a 5% annual reduction in resource use. Then $g_\iota = \frac{0.95}{1.03}-1 \approx -7.8\%$ per year. The approximation $g_S + g_R$ would suggest 8%, which is close for small rates but diverges for large ones. Sustaining such declines for decades is a strong requirement because every efficiency frontier has physical and economic limits.

#### Decoupling Measures

The OECD-style decoupling factor compares pressure $P$ to its driving force $D$ between a start and end period:

$$\Phi = 1-\frac{(P/D)_{end}}{(P/D)_{start}}$$

$\Phi>0$ indicates decoupling, but it does not by itself distinguish relative from absolute decoupling. The trend in $P$ must be checked separately.

The Tapio elasticity classifies decoupling states using the ratio of percentage changes:

$$\varepsilon_T = \frac{\Delta P/P_0}{\Delta D/D_0}$$

| State | Output change | Pressure change | Elasticity |
| --- | --- | --- | --- |
| Strong decoupling | Up | Down | $\varepsilon_T<0$ |
| Weak decoupling | Up | Up, slower | $0\le\varepsilon_T<0.8$ |
| Expansive coupling | Up | Up, similar | $0.8\le\varepsilon_T<1.2$ |
| Expansive negative decoupling | Up | Up, faster | $\varepsilon_T\ge1.2$ |
| Strong negative decoupling | Down | Up | $\varepsilon_T<0$ |
| Weak negative decoupling | Down | Down, slower | $0\le\varepsilon_T<0.8$ |
| Recessive coupling | Down | Down, similar | $0.8\le\varepsilon_T<1.2$ |
| Recessive decoupling | Down | Down, faster | $\varepsilon_T\ge1.2$ |

The 0.8 and 1.2 thresholds are conventional; other studies use different cutoffs.

#### Net Dematerialization Balance

A digital substitution is dematerializing only if the avoided physical flows exceed the new digital and induced flows:

$$\Delta M_{net} = -M_{avoided} + M_{devices} + M_{infrastructure} + M_{induced}$$

where $M_{avoided}$ is the material or emissions flow displaced by the substitute, $M_{devices}$ is the allocated embodied impact of end-user devices, $M_{infrastructure}$ covers networks and data centers, and $M_{induced}$ captures additional consumption triggered by the substitution (rebound, new usage).

**Example (hypothetical numbers):** An e-reader has an embodied footprint of 40 kg CO2e, a paper book costs 2.5 kg CO2e, and an e-book costs 0.1 kg CO2e to deliver and read. The break-even number of books is:

$$N_{BE}=\frac{M_{device}}{m_{book}-m_{ebook}}=\frac{40}{2.5-0.1}\approx 16.7$$

Life cycle studies report widely varying break-even points depending on assumptions about device lifetime, reading volume, printing and distribution, and electricity mix. If the e-reader is replaced often or little used, the substitution may never break even.

#### Annualized Hardware Footprint

For a device with embodied impact $M$, service life $L$ (years), and annual use-phase impact $U$:

$$F(L)=\frac{M}{L}+U$$

The marginal benefit of extending life is $-\frac{M}{L^{2}}$, which shows diminishing returns: the first extra years matter most.

Replacing a working device with a more efficient one pays off only if the annual use-phase saving exceeds the annualized embodied impact of the replacement (treating the old device's embodied impact as sunk):

$$U_{old}-U_{new} > \frac{M_{new}}{L_{new}}$$

For most consumer electronics, where embodied impact dominates lifecycle emissions, this condition is rarely met on efficiency grounds alone.

#### Sufficiency as a Constraint on Volume

Let $B$ be an absolute budget (energy, carbon, or material). Meeting the budget requires:

$$S\cdot\iota\le B \quad\Rightarrow\quad S\le S_{max}=\frac{B}{\iota}$$

Efficiency lowers $\iota$ and raises the permissible volume $S_{max}$, but only a cap on $S$ guarantees $R\le B$. Sufficiency formalizes this as a corridor:

$$S_{min}\le S\le S_{max}$$

where $S_{min}$ is the level required for adequate participation and access.

---

### Dematerialization in Digital Systems

#### Mechanisms

| Mechanism | Description | Examples |
| --- | --- | --- |
| Product convergence | One device replaces many | Smartphone absorbing camera, GPS unit, music player, flashlight, scanner |
| Service substitution | Digital service replaces physical good or travel | Streaming, e-books, video conferencing, online banking |
| Process digitization | Paper-based or manual process becomes digital | E-invoicing, e-government, digital signatures |
| Optimization | Software reduces waste in physical systems | Logistics routing, building energy management, precision agriculture |
| Sharing and platform models | Higher utilization of existing assets | Car sharing, tool libraries, shared workspaces |
| Virtualization and consolidation | Fewer physical machines serve more workloads | Virtual machines, hyperscale cloud, containers |

#### Counterforces

| Counterforce | Mechanism |
| --- | --- |
| Embodied hardware impacts | Devices, servers, and networks require energy-intensive manufacturing and critical raw materials (e.g., cobalt, lithium, rare earth elements, gold, copper) |
| Rebound effects | Lower cost and higher convenience increase usage and unlock new demand |
| Device proliferation | More devices per person (phones, tablets, wearables, IoT sensors) offsets convergence |
| Short replacement cycles | Software obsolescence, marketing, and subsidies shorten service life |
| Transmaterialization | Paper decline is partly offset by packaging from e-commerce and by electronics and metals |
| Induced demand | Optimization can lower costs in carbon-intensive industries, expanding their output |
| E-waste | Complex, hazardous end-of-life streams with low formal recycling rates |
| Offshoring of impacts | Domestic dematerialization may reflect relocated manufacturing and extraction |

**Facts and indicative figures.** The Global E-waste Monitor 2024 reported roughly 62 million tonnes of e-waste generated in 2022, with only around one fifth documented as formally collected and recycled. Estimates of the ICT sector's share of global greenhouse gas emissions generally fall in a range of roughly 1.5% to 4%, depending on scope and method. For many consumer devices such as smartphones, manufacturing accounts for the majority of lifecycle emissions. These figures are revised across editions and methods, so verify against current releases.

#### Evidence Patterns

- Graphic paper consumption has declined in many high-income markets since the mid-2000s as communication moved online, while packaging and tissue paper grew, partly linked to e-commerce. This is a case of partial dematerialization combined with transmaterialization.
- Streaming largely replaced physical media such as discs, but increased energy use in data centers, networks, and a larger number of larger screens. The net effect varies by region, grid mix, and device mix.
- Remote work and video conferencing can avoid commuting and business trips. Studies find that outcomes depend on whether avoided trips are replaced by additional leisure travel, longer-distance housing choices, or increased home energy use. Results vary by study and region.
- Digital optimization of buildings and logistics can reduce waste per unit of service, while lowering freight costs can increase freight volume.

---

### Decoupling: Evidence and Debate

#### Distinctions That Matter

1. **Relative vs. absolute.** Relative decoupling is common and nearly guaranteed by technological progress. Absolute decoupling is much rarer.
2. **Territorial vs. consumption-based accounting.** Production-based (territorial) accounts can show decoupling that disappears when imported embodied emissions and materials are included, as in consumption-based footprints.
3. **Domestic material consumption vs. material footprint.** Domestic material consumption excludes materials embodied in imports, while material footprint attributes upstream material use to final consumption.
4. **Resource vs. impact.** Emissions can decouple from GDP through fuel switching, even where material extraction does not.
5. **Speed vs. direction.** Decoupling that is real but too slow to meet a carbon budget or planetary boundary is insufficient.

#### Research Positions

- Systematic reviews of the decoupling literature (for example, Haberl and colleagues, 2020) found that absolute decoupling of GDP from resource use is rare and often temporary, and that decoupling of GDP from CO2 emissions has occurred in some countries but generally at rates below those needed for ambitious climate goals.
- Critical syntheses (for example, the European Environmental Bureau's *Decoupling Debunked*, 2019, and work by Hickel and Kallis) argue that green growth is unlikely to deliver sufficient absolute decoupling in time.
- Other researchers (for example, authors associated with the "green growth" and "more from less" perspectives) argue that technology, substitution, and policy can produce substantial absolute declines in material use per capita in rich countries and should be scaled.
- The International Resource Panel's *Global Resources Outlook* reports show that global resource extraction has continued to rise strongly over past decades, with material use of the order of about 100 billion tonnes per year in the early 2020s.

[Inference] The empirical picture suggests that dematerialization and decoupling happen in specific sectors and countries, but that economy-wide, global absolute reductions at the required speed have not been robustly demonstrated. Whether future policy can change that remains debated. The topic is politically and academically contested, so evaluate claims by accounting boundary, time horizon, and metric.

---

### Visual Models

#### Net Outcome of a Digital Substitution

```mermaid
flowchart TD
    A["Digital substitute or optimization<br/>(e-book, streaming, video call, e-commerce)"] --> B["Avoided physical flows<br/>(paper, discs, trips, buildings)"]
    A --> C["New digital footprint<br/>(devices, networks, data centers, e-waste)"]
    A --> D["Lower cost and added convenience"]
    D --> E["Induced demand and rebound"]
    B --> F["Net material and energy change"]
    C --> F
    E --> F
    F --> G{"Absolute decline<br/>in total impact?"}
    G -- "Yes" --> H["Absolute dematerialization<br/>(supports absolute decoupling)"]
    G -- "No, but grows slower than activity" --> I["Relative dematerialization<br/>(relative decoupling only)"]
    G -- "No, grows as fast or faster" --> J["No dematerialization<br/>(coupling or backfire)"]
```

#### Decoupling Trajectories

The chart below uses an index of 100 at year 0 and shows three illustrative resource-use paths against service activity growing 5% per year. The paths are hypothetical: full coupling (resource use grows 5% per year), relative decoupling (resource use grows 2% per year), and absolute decoupling (resource use falls 3% per year).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 420" width="680" height="420" role="img" aria-labelledby="dc_title dc_desc">
<title id="dc_title">Coupling, Relative Decoupling and Absolute Decoupling Trajectories (svg_diagram)</title>
<desc id="dc_desc">Line chart over 10 years, index 100 at year 0. Service activity and a fully coupled resource path reach about 163. A relatively decoupled path reaches about 122. An absolutely decoupled path falls to about 74.</desc>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Coupling, Relative Decoupling and Absolute Decoupling Trajectories (svg_diagram)</text>
<line x1="70" y1="330" x2="610" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="250" x2="610" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="62" y="254" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">100</text>
<text x="62" y="334" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">60</text>
<text x="62" y="174" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">140</text>
<line x1="70" y1="170" x2="610" y2="170" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<text x="62" y="94" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">180</text>
<line x1="70" y1="90" x2="610" y2="90" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<text x="70" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0</text>
<text x="178" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">2</text>
<text x="286" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">4</text>
<text x="394" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">6</text>
<text x="502" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">8</text>
<text x="610" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">10</text>
<text x="340" y="364" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Years</text>
<polyline points="70,250 178,229.5 286,206.9 394,182 502,154.5 610,124.2" fill="none" stroke="#c93c3c" stroke-width="3" />
<polyline points="70,250 178,241.9 286,233.5 394,224.8 502,215.7 610,206.2" fill="none" stroke="#d9a21b" stroke-width="3" />
<polyline points="70,250 178,261.8 286,273 394,283.5 502,293.4 610,302.5" fill="none" stroke="#2e9e6b" stroke-width="3" />
<text x="604" y="118" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">163</text>
<text x="604" y="200" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">122</text>
<text x="604" y="318" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">74</text>
<rect x="90" y="378" width="14" height="4" fill="#c93c3c" />
<text x="110" y="383" font-size="11" font-family="sans-serif" fill="currentColor">Activity and fully coupled resource use (+5% per year)</text>
<rect x="90" y="394" width="14" height="4" fill="#d9a21b" />
<text x="110" y="399" font-size="11" font-family="sans-serif" fill="currentColor">Relative decoupling (+2% per year)</text>
<rect x="400" y="394" width="14" height="4" fill="#2e9e6b" />
<text x="420" y="399" font-size="11" font-family="sans-serif" fill="currentColor">Absolute decoupling (-3% per year)</text>
</svg>

---

### From Efficiency to Sufficiency

#### Three Strategies Compared

| Strategy | Acts on | Question asked | Digital example | Typical limitation |
| --- | --- | --- | --- | --- |
| Efficiency | Intensity $\iota$ (or $T$) | How can the same service use less? | More efficient chips, better video codecs, higher server utilization | Vulnerable to rebound; does not bound total volume |
| Consistency | Nature of inputs | Can the service run on compatible resource flows? | Renewable-powered data centers, recycled metals, circular hardware | Limited by supply of clean energy and materials; may not reduce volume |
| Sufficiency | Volume $S$ (or $A$, sometimes $P$) | How much is enough, and for what? | Longer device life, fewer devices, lower default quality, data minimization, avoiding unneeded AI features | Requires norms, regulation, and design changes; can conflict with growth-oriented business models |

A **sufficiency-first hierarchy** orders action as avoid, reuse, then improve:

```mermaid
flowchart TD
    A["Need or service requirement"] --> B{"Is the service necessary at this level?"}
    B -- "No" --> C["Sufficiency: avoid or limit<br/>(do not build, cap, default off)"]
    B -- "Yes" --> D{"Can existing assets deliver it?"}
    D -- "Yes" --> E["Sufficiency: reuse, repair, extend life, share"]
    D -- "No" --> F["Efficiency: smallest adequate hardware, model, data volume"]
    F --> G["Consistency: low-carbon energy, circular materials"]
    C --> H["Verify with absolute KPIs and caps"]
    E --> H
    G --> H
```

#### Digital Sufficiency: Four Dimensions

Scholarship on digital sufficiency (for example, work by Santarius, Pohl, and Lange) commonly distinguishes four dimensions. Labels and groupings vary across authors.

| Dimension | Principle | Example Measures |
| --- | --- | --- |
| Hardware | Fewer, longer-lived, more repairable devices; right-sized infrastructure | Extending device life, repair and refurbishment, shared devices, modular design, avoiding unnecessary IoT devices, buying second-hand, decommissioning idle servers |
| Software | Lean, long-supported, backward-compatible software that does not force hardware obsolescence | Avoiding bloat, long security-update support, supporting older hardware, energy-aware defaults, avoiding feature creep, open interfaces |
| Data | Collect, transmit, and store only what is needed | Retention limits, deletion of dark data, deduplication, compression, lower default resolution, minimizing telemetry and tracking, cold-storage tiering |
| Use | Mindful, proportionate use of digital services | Autoplay off, limits on infinite scroll and notification volume, audio-only calls where video is not needed, choosing small models for simple AI tasks, wired connections for fixed devices |

#### Sufficiency for Organizations

| Area | Sufficiency Practice | Absolute KPI |
| --- | --- | --- |
| Product design | Necessity test for each new feature, data type, and automated workflow | Number of features retired per release; data fields collected per user |
| Defaults | Choose lower-impact defaults (resolution, autoplay, background refresh) with easy opt-up | Share of sessions at default settings; traffic per user |
| AI and compute | Use the smallest adequate model, cache results, set token and call budgets, avoid AI where deterministic logic suffices | Total inference calls per month; total accelerator-hours |
| Data lifecycle | Retention limits, automatic deletion, tiering | Total stored volume; share of data unused for over 12 months |
| Devices | Extended refresh cycles, repair first, internal redeployment, refurbished procurement | Median device age; devices purchased per employee per year |
| Procurement | Repairability, spare-part availability, software-support duration as criteria | Share of purchases meeting repairability and support criteria |
| Infrastructure | Decommission freed capacity after optimization instead of reallocating it by default | Total provisioned capacity; total deployed server count |
| Governance | Absolute budgets (energy, carbon, materials) per team or product | Budget attainment against cap |

#### Illustrative Policy as Configuration

The following generic example shows how sufficiency rules can be written as reviewable configuration. All values are illustrative and should be set from an organization's own measurements and risk assessment.

```yaml
digital_sufficiency_policy:
  version: 1
  hardware:
    target_service_life_years: 5          # example target, adjust per device class
    repair_before_replace: true
    redeploy_internally_before_purchase: true
    procurement_criteria:
      min_software_support_years: 5
      spare_parts_availability_years: 7
      repairability_score_min: 6.0        # on a 0-10 scale, example only
  data:
    retention:
      telemetry_days: 90
      application_logs_days: 30
      backups_days: 365
    cold_data_review_after_days: 365
    deduplicate_before_archive: true
  use:
    defaults:
      video_autoplay: false
      mobile_video_max_resolution: "720p"  # users can opt up
    automated_demand:
      api_rate_limit_per_client: "configured per tenant"
      ai_token_budget_per_team_per_month: "configured per team"
  governance:
    absolute_budgets:
      energy_kwh_per_product_per_year: "set from baseline minus target"
    review_cadence_months: 6
    freed_capacity_policy: "decommission"  # do not reallocate by default
```

---

### Worked Example: Classifying Decoupling and Sizing the Required Efficiency

The script below classifies three hypothetical scenarios for a digital service over five years using the Tapio elasticity, computes the intensity improvement needed to achieve an absolute reduction, and compares annualized device footprints for different service lives. All inputs are hypothetical.

**Example**

```python
def tapio_class(delta_p_pct: float, delta_d_pct: float):
    """
    delta_p_pct: % change in environmental pressure (e.g., energy)
    delta_d_pct: % change in driving force (e.g., service volume)
    Returns (elasticity, label) using the conventional 0.8 / 1.2 thresholds.
    """
    eps = delta_p_pct / delta_d_pct
    if delta_d_pct > 0:
        if eps < 0:
            label = "strong decoupling"
        elif eps < 0.8:
            label = "weak decoupling"
        elif eps < 1.2:
            label = "expansive coupling"
        else:
            label = "expansive negative decoupling"
    else:
        if eps < 0:
            label = "strong negative decoupling"
        elif eps < 0.8:
            label = "weak negative decoupling"
        elif eps < 1.2:
            label = "recessive coupling"
        else:
            label = "recessive decoupling"
    return eps, label


def required_annual_intensity_change(activity_change: float,
                                     resource_change: float,
                                     years: int) -> float:
    """
    activity_change, resource_change: total fractional changes over the period
    (0.40 means +40%). Returns the required annual change in intensity.
    """
    ratio = (1 + resource_change) / (1 + activity_change)
    return ratio ** (1 / years) - 1


def annualized_footprint(embodied: float, lifetime: float, annual_use: float):
    return embodied / lifetime + annual_use


if __name__ == "__main__":
    scenarios = {
        "A: efficiency, no cap": (12.0, 40.0),
        "B: efficiency + cap": (-5.0, 40.0),
        "C: no efficiency gain": (45.0, 40.0),
    }
    print("scenario                   eps    classification")
    for name, (dp, dd) in scenarios.items():
        eps, label = tapio_class(dp, dd)
        print(f"{name:<24} {eps:>6.3f}   {label}")

    g = required_annual_intensity_change(0.40, -0.30, 5)
    print(f"\nRequired intensity change for -30% resource use at +40% activity "
          f"over 5 years: {g * 100:.1f}% per year")

    M, U = 60.0, 6.0  # kg CO2e embodied; kg CO2e per year in use (hypothetical)
    base = annualized_footprint(M, 2.5, U)
    print("\nlifetime_years  annualized_kgCO2e  change_vs_2.5y")
    for L in (2.5, 4.0, 6.0):
        f = annualized_footprint(M, L, U)
        print(f"{L:>14.1f} {f:>18.1f} {(f / base - 1) * 100:>13.1f}%")

    saving_per_year = 1.0  # kg CO2e per year saved by a more efficient replacement
    print(f"\nBreak-even of replacing a working device: "
          f"{M / saving_per_year:.0f} years")
```

**Output**

Values are approximate and may differ slightly in formatting.



```
scenario                   eps    classification
A: efficiency, no cap     0.300   weak decoupling
B: efficiency + cap      -0.125   strong decoupling
C: no efficiency gain     1.125   expansive coupling

Required intensity change for -30% resource use at +40% activity over 5 years: -12.9% per year

lifetime_years  annualized_kgCO2e  change_vs_2.5y
           2.5               30.0           0.0%
           4.0               21.0         -30.0%
           6.0               16.0         -46.7%

Break-even of replacing a working device: 60 years
```

**Interpretation.** Scenario A achieves only relative decoupling because activity growth absorbs most of the efficiency gain. Scenario B reaches absolute decoupling, which requires intensity to fall about 12.9% per year in the sizing case. Extending device life from 2.5 to 6 years cuts the annualized footprint by almost half in the hypothetical case, while a replacement that saves only 1 kg CO2e per year would need an implausibly long period to repay its embodied impact.

---

### Policy and Regulatory Context

Several instruments embed sufficiency-oriented requirements. Obligations, thresholds, and application dates change, so consult current legal texts.

| Instrument | Relevance |
| --- | --- |
| EU Ecodesign for Sustainable Products Regulation (ESPR, Regulation (EU) 2024/1781) | Framework for durability, reparability, recyclability, and recycled content requirements, including digital product passports |
| EU Right to Repair Directive (Directive (EU) 2024/1799) | Obligations to offer repair and promote repair over replacement in the warranty context |
| EU ecodesign and energy labelling rules for smartphones and tablets (applying from June 2025) | Requirements on repairability, spare parts, software update duration, battery endurance, and labelling |
| French REEN law (Law no. 2021-1485 of 2021) | Measures to reduce the environmental footprint of digital technology, including device lifetime and awareness measures |
| Repairability and durability indices (for example in France) | Consumer-facing scores that shift purchasing toward longer-lived products |
| Data center energy reporting obligations in the EU energy efficiency framework | Transparency on absolute energy use that supports absolute rather than intensity-only assessment |
| Corporate sustainability reporting regimes | Reporting of absolute emissions and resource use, including value-chain categories where digital hardware appears |

[Inference] Instruments that regulate product lifetime, repair, and absolute reporting address volume and durability directly, so they function as sufficiency measures even when not labeled as such.

---

### Measuring Whether Dematerialization Is Real

| Question | Method |
| --- | --- |
| Does the substitute avoid physical flows at all? | Substitution studies with realistic usage baselines |
| What is the full footprint of the digital alternative? | Life cycle assessment (LCA) including embodied hardware, networks, data centers, and end-of-life |
| What happens to total demand? | Before-and-after telemetry or market data with controls for growth and seasonality |
| Are impacts relocated? | Consumption-based accounting and multi-regional input–output analysis |
| Is the result absolute or relative? | Report both intensity and absolute totals across the same boundary and period |
| Does the effect persist? | Longitudinal tracking and post-implementation review |

**Reporting rule of thumb.** Every intensity metric should be paired with an absolute metric measured over the same boundary.

| Intensity Metric | Paired Absolute Metric |
| --- | --- |
| Energy per query | Total energy per month |
| Emissions per streamed hour | Total streamed hours and total emissions |
| Cost per GB stored | Total stored volume and share of unused data |
| Emissions per device-year | Number of devices in service and purchase rate |
| Material per unit of service | Total material flow including imports and embodied hardware |

---

### Equity and the Floor of Sufficiency

Sufficiency has a social dimension. A corridor approach sets limits on excess while safeguarding minimum access.

- Digital inclusion (affordable connectivity, accessible devices, digital skills) is part of the floor in many policy frameworks.
- Global and within-country inequalities mean that reductions in usage are not equally appropriate for all groups. [Inference] Sufficiency measures generally target high-volume, high-income, and corporate consumption patterns and default designs rather than basic access.
- Device longevity and repairability can improve affordability and access, so some measures support environmental and social goals simultaneously.
- Rules that depend on voluntary individual restraint tend to be weaker than changes to defaults, infrastructure, and regulation. Sufficiency should therefore be designed at the system level and not only as personal responsibility.

---

### Limitations and Uncertainty

- Quantitative results for specific substitutions (e-books, streaming, remote work) are highly sensitive to assumptions about device life, usage intensity, grid mix, and boundaries, and published studies disagree.
- Elasticities and rebound magnitudes are context-specific and may differ from the illustrative numbers used here.
- Estimates for ICT sector emissions, e-waste, and data center demand differ across methodologies and are updated regularly.
- Measuring sufficiency effects is difficult because the counterfactual (what would have been consumed) is unobserved.
- Behavior of real production systems under sufficiency policies may vary with architecture, incentives, regulation, and user population.
- The decoupling debate depends partly on value judgments, such as the weight placed on growth, and not only on empirical evidence.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Going digital is automatically dematerializing." | Digital substitutes add device, network, and data center footprints and can induce more consumption |
| "Decoupling means growth is environmentally harmless." | Relative decoupling still allows total impact to rise; absolute decoupling must be shown and must be fast enough |
| "Efficiency alone will deliver absolute reductions." | Efficiency lowers intensity, but total impact depends on volume, which efficiency can increase through rebound |
| "Sufficiency means giving up digital services." | Sufficiency targets excess, waste, and forced obsolescence while protecting adequate access |
| "Recycling solves the hardware problem." | Recycling recovers only part of the material value, formal rates are low, and avoiding manufacturing through longevity has larger benefits for most devices |
| "Replacing old devices with efficient ones always saves energy." | For devices dominated by embodied impact, replacement rarely repays its manufacturing footprint |
| "Domestic dematerialization proves global dematerialization." | Impacts may be relocated through trade and offshored manufacturing |

---

**Conclusion**

Dematerialization and decoupling describe what must happen for the twin transition to succeed: economic and service value must grow, or at least hold, while absolute resource use and emissions fall. Digital technologies enable substitution and optimization, but their own footprint and the demand they induce can erase those gains. Efficiency and consistency reduce impact per unit, whereas digital sufficiency acts on volume through longer-lived hardware, leaner software, data minimization, and proportionate use. Credible digital sustainability combines all three strategies, sets absolute budgets, reports intensity alongside absolute totals over a wide boundary, and preserves an inclusive floor of access.

**Related Topics**

- Rebound effects and the Jevons Paradox in digital systems
- Life cycle assessment of ICT and embodied emissions
- Planetary boundaries and absolute environmental sustainability
- Degrowth, post-growth, and green growth debates
- Circular economy, repairability, and device lifetime extension
- Critical raw materials and e-waste management
- Digital product passports and ecodesign regulation
- Software Carbon Intensity and green software engineering
- GreenOps, FinOps, and absolute carbon budgets for cloud workloads
- Responsible AI compute and right-sizing models
- Digital inclusion and sustainable consumption corridors
- Material flow analysis and multi-regional input–output footprinting