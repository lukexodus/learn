## Digital Sobriety and Frugal Computing


### Overview and Context

**Digital sobriety** (French: *sobriété numérique*) is the practice of deliberately limiting the volume, intensity, and kind of digital equipment, data, and services in line with ecological limits and real needs. It applies the general idea of **sufficiency** (reducing the absolute level of consumption) to information and communication technology (ICT).

**Frugal computing** is the engineering counterpart. It treats computation, storage, bandwidth, and hardware as scarce resources that must fit within a carbon, energy, and material budget, so systems are designed to be the smallest adequate solution for a justified need.

Both ideas respond to a limit of efficiency-only strategies. A **rebound effect** is the portion of expected efficiency savings lost when lower costs trigger additional consumption. **Embodied impact** is the environmental burden of manufacturing, transporting, and disposing of equipment, as opposed to its electricity use. Together they explain why per-unit efficiency, such as better chips or codecs, does not guarantee lower absolute impact. Sobriety and frugality act on volume and on hardware lifetime directly.

**Key Points**

- Sobriety asks *whether and how much*; efficiency asks *how to do the same with less*. Both are needed, but only a limit on volume bounds the total.
- For many end-user devices, manufacturing dominates lifecycle emissions, so buying fewer devices and keeping them longer is often the highest-leverage action.
- Frugal computing is a design discipline: define a justified need, set an absolute budget, build the smallest adequate system, and verify with measurement.
- Frugality overlaps with performance engineering, accessibility, and resilience. Lean systems usually run on older hardware and weaker networks, which supports inclusion.
- Frugality is not austerity or denial of digital access. It targets waste, forced obsolescence, and unexamined growth, while preserving a floor of useful, accessible service.
- Intensity gains (grams per request) must be reported with absolute totals, or sobriety claims cannot be verified.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| Digital sobriety | Limiting the absolute level of digital equipment, data, and usage to what is necessary and ecologically compatible |
| Frugal computing | Engineering approach that treats compute, storage, network, and hardware as budgeted scarce resources |
| Lean ICT | Name used by The Shift Project for its sobriety-oriented framework for reducing the footprint of digital systems |
| Eco-design (of digital services) | Integrating environmental criteria into the specification, design, development, and operation of a service |
| Green IT | Reducing the environmental impact of IT, often covering both the IT sector's own footprint and its use for other sectors' benefit |
| Permacomputing | Design philosophy (associated with Ville-Matias Heikkilä, "Viznut") that applies permaculture-style thinking to computing: longevity, low resource use, repairability, working with surplus rather than demand |
| Low-tech digital | Use of simple, robust, repairable, locally maintainable technologies for digital services |
| Frugal AI | Developing and operating AI systems with the smallest adequate model, data, and compute for the task |
| Necessity assessment | Structured test of whether a feature, device, dataset, or service is needed before building or buying it |
| Resource budget | Absolute cap on energy, emissions, data volume, page weight, or device count for a product or team |
| Sufficiency corridor | Range between a minimum level of adequate access and a maximum level that stays within limits |
| Energy proportionality | Property of a system whose power draw scales with load; most servers are not proportional and draw substantial idle power |

---

### Intellectual Lineage and Related Movements

| Movement or work | Core Idea | Typical Emphasis |
| --- | --- | --- |
| The Shift Project, *Lean ICT: Towards digital sobriety* (2018–2019) | Popularized "digital sobriety" in policy debate; argued digital energy demand was growing at a pace incompatible with climate goals | Device lifetime, usage reduction, policy |
| GreenIT.fr and related French eco-design community | Footprints dominated by device manufacturing; practical eco-design guidance | Hardware life, eco-design practices |
| Wim Vanderbauwhede, "Frugal Computing" (2022, preprint) | Computing should be treated as a scarce resource within a carbon budget, with emphasis on embodied emissions and low-power hardware | Carbon budget, lifetime, low-power design |
| Permacomputing community | Computing that works with long-lived hardware, intermittent power, and minimal complexity | Longevity, simplicity, resilience |
| Low-tech Magazine's solar-powered website | Static site, compressed dithered images, hosted on a solar-powered server that can go offline when energy is short | Demonstrating demand-follows-supply |
| Green Software Foundation | Software engineering principles and the Software Carbon Intensity specification | Energy efficiency, carbon awareness, hardware efficiency, measurement |
| Digital minimalism and data minimization (privacy and productivity literatures) | Collect and keep less | Privacy and attention, with environmental co-benefits |

The Shift Project's quantitative claims, particularly those about online video, were challenged by other analysts (the International Energy Agency published a critique) and were later revised. [Unverified] Treat specific figures from early sobriety reports as contested and check the latest editions.

---

### Why Frugality: Structure of the Digital Footprint

Frugal strategy depends on where impacts arise. Published figures differ by scope, year, and method, so these values are indicative.

| Indicator | Indicative Value | Implication |
| --- | --- | --- |
| Share of global greenhouse gas emissions from ICT | Roughly 1.5% to 4% depending on scope and method | Material and growing, not dominant |
| Split of France's digital carbon footprint (ADEME–Arcep study, 2020 reference year) | About 79% end-user devices and other terminals, about 16% data centers, about 5% networks | Devices dominate in that national context |
| Share of lifecycle emissions from manufacturing for smartphones | Majority, often well above half | Longevity beats operational efficiency |
| Global e-waste (Global E-waste Monitor 2024, 2022 data) | About 62 million tonnes generated; roughly one fifth documented as formally collected and recycled | End-of-life is poorly controlled |
| Data center electricity (International Energy Agency, 2024 estimate) | Roughly 1.5% of global electricity, projected to grow strongly with AI | Operational demand is rising in absolute terms |

[Inference] The weight between devices and data centers differs by country, grid mix, and device ownership, so a frugal strategy for a consumer app (device-heavy) differs from one for a hyperscale AI service (compute-heavy).

---

### Mathematical Foundations

#### Annualized Footprint of a Digital Asset

For hardware with embodied impact $M$, service life $L$ in years, and annual use-phase impact $U$:

$$F(L)=\frac{M}{L}+U$$

The marginal benefit of one more year of life is $-\frac{M}{L^{2}}$, so early extensions matter most.

**Example (hypothetical numbers):** With $M=60$ kg CO2e and $U=6$ kg CO2e per year, extending life from 3 to 5 years lowers the annualized footprint from 26 to 18 kg CO2e, a reduction of about 30.8%. This assumes the longer-lived device is used equivalently and no rebound occurs.

#### Footprint of Data Transfer

For a service with $V$ views (or requests) per period, transfer size $b$ in GB per view, an end-to-end energy coefficient $k$ in kWh per GB, and grid carbon intensity $CI$ in kg CO2e per kWh:

$$C = V \cdot b \cdot k \cdot CI$$

Energy-per-byte coefficients are highly model-dependent (system boundary, allocation of idle power, network type), so coefficients should be treated as estimates with wide uncertainty.

#### Absolute Budget and Maximum Volume

Given an absolute budget $B$ and per-view footprint $\iota = b \cdot k \cdot CI$:

$$V_{max}=\frac{B}{\iota}$$

Reducing page weight $b$ raises the permissible volume $V_{max}$. Only a cap on $V$ guarantees $C \le B$, so a frugal design pairs a lean page with a budget.

#### Server Power and Energy Proportionality

A common first-order model of server power at utilization $u$ (between 0 and 1) is linear:

$$P(u)=P_{idle}+(P_{max}-P_{idle})\,u$$

The power drawn per unit of useful work, with one fully used server as the work unit, is:

$$e(u)=\frac{P_{idle}+(P_{max}-P_{idle})\,u}{u}$$

Here $e(u)$ approaches $P_{max}$ as $u\to 1$ and grows without bound as $u\to 0$. Low utilization is therefore very wasteful because idle power is paid regardless of load.

To move a fixed workload from $n_1$ servers at utilization $u_1$ to $n_2$ servers at utilization $u_2$:

$$n_2=\frac{n_1 u_1}{u_2}$$

Real servers do not scale linearly, and high utilization reduces headroom for spikes and resilience. Consolidation targets must reflect availability requirements.

#### Total Footprint with Amortized Embodied Impact

For a fleet of $n$ servers with per-server embodied emissions $m$, service life $L$, annual energy $E_{yr}$, and grid intensity $CI$:

$$F_{fleet}=E_{yr}\cdot CI+\frac{n\,m}{L}$$

Consolidation lowers both terms: operational energy through higher utilization, and embodied burden through fewer machines.

#### Necessity as Constrained Optimization

Let $x$ be the set of features or services, $B(x)$ their benefit, and $F(x)$ their footprint, subject to a budget $F(x)\le F_{max}$. The Lagrangian approach gives a shadow price $\lambda$ of the footprint constraint:

$$\max_{x}\; B(x)-\lambda\,F(x)$$

A feature is justified only if its marginal benefit exceeds $\lambda$ times its marginal footprint. In practice this is a framing device, because benefit is rarely measured in comparable units. It still motivates explicit necessity tests and budgets.

---

### Visual Models

#### Frugal Design Loop

```mermaid
flowchart TD
    A["Need identified"] --> B{"Is it necessary, and for whom?"}
    B -- "No" --> C["Do not build, buy, or keep"]
    B -- "Yes" --> D["Set absolute budgets<br/>(page weight, energy, data, device count)"]
    D --> E["Design the smallest adequate solution"]
    E --> F["Build with budgets enforced in CI"]
    F --> G["Measure absolute totals and intensity"]
    G --> H{"Within budget?"}
    H -- "No" --> E
    H -- "Yes" --> I["Operate with retention limits,<br/>decommissioning, and long hardware life"]
    I --> J["Periodic necessity review"]
    J --> B
```

#### Energy per Unit of Work vs. Server Utilization

The chart uses the hypothetical power model $P(u)=100+200u$ watts, with one fully used server as the work unit. It shows why consolidating from 12 servers at 20% utilization to 4 servers at 60% reduces power per work unit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 400" width="680" height="400" role="img" aria-labelledby="fp_title fp_desc">
<title id="fp_title">Power per Work Unit vs. Server Utilization (svg_diagram)</title>
<desc id="fp_desc">Line chart for the model P(u) = 100 + 200u watts. Power per work unit is 1200 W at 10 percent utilization, 700 W at 20 percent, 366.7 W at 60 percent, and 300 W at 100 percent.</desc>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Power per Work Unit vs. Server Utilization (svg_diagram)</text>
<line x1="70" y1="330" x2="610" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="267.7" x2="610" y2="267.7" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="70" y1="205.4" x2="610" y2="205.4" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="70" y1="143.1" x2="610" y2="143.1" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="70" y1="80.8" x2="610" y2="80.8" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<text x="62" y="271.7" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">300</text>
<text x="62" y="209.4" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">600</text>
<text x="62" y="147.1" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">900</text>
<text x="62" y="84.8" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">1200</text>
<text x="62" y="334" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">0</text>
<text x="70" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">10%</text>
<text x="130" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">20%</text>
<text x="250" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">40%</text>
<text x="370" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">60%</text>
<text x="490" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">80%</text>
<text x="610" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">100%</text>
<text x="340" y="366" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Server utilization u</text>
<text x="20" y="195" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 20 195)">Power per work unit (W)</text>
<polyline points="70,80.8 130,184.6 190,219.2 250,236.5 310,246.9 370,253.8 430,258.8 490,262.5 550,265.4 610,267.7" fill="none" stroke="#2e9e6b" stroke-width="3" />
<circle cx="130" cy="184.6" r="5" fill="#c93c3c" />
<circle cx="370" cy="253.8" r="5" fill="#2e9e6b" />
<text x="150" y="165" font-size="11" font-family="sans-serif" fill="currentColor">20% utilization: 700 W per work unit (12 servers)</text>
<text x="380" y="235" font-size="11" font-family="sans-serif" fill="currentColor">60% utilization: 366.7 W (4 servers)</text>
<text x="340" y="388" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Model: P(u) = 100 W + 200 W x u; work unit = one fully used server</text>
</svg>

---

### Principles of Digital Sobriety and Frugal Computing

1. **Question the need first.** Avoid building, buying, collecting, or computing what is not required.
2. **Prefer reuse and longevity.** Repair, refurbish, share, and redeploy before buying new.
3. **Size to the task.** Choose the smallest adequate device, model, dataset, and infrastructure.
4. **Set absolute budgets.** Page weight, energy, data volume, accelerator-hours, and device counts need explicit caps.
5. **Design defaults for restraint.** Defaults shape aggregate behavior more than individual choice, so use lean defaults with easy opt-up.
6. **Degrade gracefully.** Support older hardware, slow networks, and offline use.
7. **Measure absolute totals alongside intensity.** Report both over the same boundary and period.
8. **Capture the dividend.** When optimization frees capacity, decommission it rather than reallocating it to new load by default.
9. **Preserve access.** Frugality protects adequate, inclusive digital participation.

---

### Frugal Practices by Layer

#### Devices and Hardware

| Practice | Rationale | Caveat |
| --- | --- | --- |
| Extend service life (repair, battery replacement, software support) | Embodied impact is amortized over more years | Very old devices can be less secure if updates stop |
| Buy refurbished or second-hand | Avoids new manufacturing | Quality and warranty vary |
| Choose repairable, modular, upgradeable products | Enables life extension | Repairability depends on spare-part and tool availability |
| Reduce device count (shared devices, convergence, no unnecessary IoT) | Fewer units to manufacture and power | Convenience trade-offs |
| Redeploy internally before purchase | Uses existing assets | Needs asset tracking |
| Replace only when the lifecycle balance favors it | Efficiency upgrades rarely repay embodied impact for device types dominated by manufacturing | For high-load, always-on equipment, a more efficient replacement may pay back sooner |
| Right-size servers; prefer consolidation and high utilization | Idle power is a large fixed cost | Keep headroom for reliability |

#### Web and Front-End

| Practice | Effect | Caveat |
| --- | --- | --- |
| Set a page-weight and request-count budget | Bounds data transfer per view | Budgets need enforcement in CI |
| Use static site generation where dynamic rendering is unnecessary | Removes per-request server computation | Not suitable for highly personalized content |
| Compress and right-size images; use modern formats (WebP, AVIF) and responsive sizes | Large reduction in bytes for image-heavy pages | Encoding costs CPU once; support varies |
| Use `loading="lazy"` for below-the-fold media | Avoids transferring content users never reach | Poor use can harm layout stability |
| Avoid autoplay video, background video, and decorative animation | Prevents unrequested transfer | Possible product-owner pushback |
| Prefer system fonts or subsetted web fonts | Cuts font bytes | Brand constraints |
| Minimize JavaScript, frameworks, and third-party scripts (trackers, tag managers, widgets) | Lowers transfer and device CPU use | Features may need rework |
| Use HTTP caching with fingerprinted assets, plus compression | Avoids repeated transfers | Requires cache-busting discipline |
| Serve content from a nearby or cached location (CDN, edge) | Lowers network distance and latency | CDNs add their own infrastructure footprint |
| Offer text-first or low-bandwidth modes | Supports slow connections | Added maintenance |
| Dark mode | Can reduce display power only on emissive (OLED) screens | No meaningful effect on most LCD displays |

#### Back-End and Cloud

| Practice | Effect | Caveat |
| --- | --- | --- |
| Right-size instances; remove idle and "zombie" resources | Eliminates idle power | Needs inventory and ownership tags |
| Scale to zero or schedule non-production environments off-hours | Stops idle consumption | Cold-start latency |
| Batch and queue non-urgent workloads | Improves utilization | Delayed results |
| Prefer event-driven design over polling | Avoids repeated empty requests | Architectural change |
| Cache results and deduplicate computation | Avoids recomputation | Staleness trade-offs |
| Choose efficient languages, data structures, and algorithms for hot paths | Lowers CPU time | Developer productivity and maintainability trade-offs; performance does not map linearly to energy |
| Control logging and telemetry volume and level | Cuts storage and transfer | Reduced observability if overdone |
| Consolidate workloads; use higher utilization targets | Fewer machines | Resilience headroom |
| Carbon-aware scheduling of flexible jobs | Can shift load to lower-carbon times or regions | Shifting is not reduction; marginal versus average emissions matters [Inference] |

#### Data

| Practice | Effect |
| --- | --- |
| Collect only needed fields (data minimization) | Less to store, transfer, secure, and process |
| Retention limits and automatic deletion | Prevents unbounded growth |
| Deduplication and compression before archiving | Reduces stored volume |
| Tiering rarely accessed data to cold storage | Lowers energy per stored byte |
| Review "dark data" (stored but unused) on a schedule | Removes waste |
| Avoid copying datasets to many environments | Reduces replication |

#### AI and Machine Learning

| Practice | Effect | Caveat |
| --- | --- | --- |
| Ask whether AI is needed (rules, search, or simple statistics may suffice) | Avoids model compute entirely | Quality trade-offs vary by task |
| Use the smallest adequate model (task-specific small models rather than a general large model) | Lower training and inference cost | Accuracy must be validated |
| Distillation, quantization, pruning | Cuts inference compute and memory | Accuracy and energy effects vary by model and hardware |
| Cache repeated queries; batch requests | Avoids recomputation | Cache design affects privacy |
| Trim prompt and context length; limit generated output | Fewer tokens processed | May reduce quality |
| Cascade: cheap model first, escalate only when needed | Lowers average cost | Added routing complexity |
| Reuse and fine-tune pretrained models rather than training from scratch | Avoids repeated training | Licensing and fit |
| Cap automated agent calls and token budgets | Bounds machine-driven demand | Product impact |
| Track total inference calls and accelerator-hours, not only per-request cost | Reveals rebound | Needs instrumentation |
| Tools such as CodeCarbon provide software-level estimates | Visibility into training and inference energy | Estimates depend on hardware counters and assumptions |

Frugal AI has formal references in some jurisdictions. For example, AFNOR (the French standards body) published a frugal AI reference specification, AFNOR SPEC 2314, in 2024. Check the current document for scope and status.

#### Mobile and Software Design

| Practice | Effect |
| --- | --- |
| Long-term security updates and backward compatibility | Prevents software-driven device obsolescence |
| Avoid background polling and unnecessary push traffic | Lower device and network energy |
| Limit bundled features (feature creep) and app size | Smaller downloads and storage |
| Support offline-first operation | Less repeated transfer |
| Avoid forced upgrades that require new hardware | Extends device life |

#### Usage and Behavior

| Practice | Effect |
| --- | --- |
| Wired connections for fixed devices (where practical) | Lower energy per byte than mobile networks in many cases |
| Audio-only calls where video is unnecessary | Fewer bytes per minute |
| Lower default streaming resolution on small screens | Less data with little perceived quality loss |
| Unsubscribe, delete unused accounts, files, and apps | Reduces stored data and background activity |
| Turn off devices and avoid unneeded always-on equipment | Cuts standby power |

---

### Configuration Examples

The values below are illustrative and should be set from an organization's own baseline measurements.

**Example: Lighthouse performance budget**

Lighthouse budget files express sizes in kilobytes. This file caps transferred resources per page type.

```json
[
  {
    "path": "/*",
    "resourceSizes": [
      { "resourceType": "document",   "budget": 30 },
      { "resourceType": "script",     "budget": 100 },
      { "resourceType": "stylesheet", "budget": 30 },
      { "resourceType": "image",      "budget": 300 },
      { "resourceType": "font",       "budget": 60 },
      { "resourceType": "total",      "budget": 600 }
    ],
    "resourceCounts": [
      { "resourceType": "third-party", "budget": 3 }
    ]
  }
]
```

**Example: Static-site compression and caching (nginx)**

```nginx
# Illustrative settings for a static site with fingerprinted asset names.
gzip on;
gzip_comp_level 5;
gzip_types text/css application/javascript application/json image/svg+xml text/plain;

# Long-lived caching only for assets whose filenames change when content changes.
location ~* \.(?:css|js|woff2|avif|webp|svg)$ {
    add_header Cache-Control "public, max-age=31536000, immutable";
}

# Always revalidate HTML so updates propagate.
location / {
    add_header Cache-Control "no-cache";
}
```

**Example: Sobriety policy as reviewable configuration**

```yaml
frugal_computing_policy:
  version: 1
  necessity_review:
    required_for: ["new_feature", "new_dataset", "new_model", "new_device_class"]
    cadence_months: 6
  budgets:
    page_weight_kb_max: 600
    third_party_scripts_max: 3
    energy_kwh_per_product_per_year: "set from baseline minus target"
    inference_calls_per_month_per_team: "configured per team"
  hardware:
    target_service_life_years: 5
    repair_before_replace: true
    refurbished_first_procurement: true
  data:
    retention_days:
      telemetry: 90
      application_logs: 30
    cold_data_review_after_days: 365
  operations:
    non_production_schedule: "off outside working hours"
    freed_capacity_policy: "decommission"
```

---

### Worked Example: Page Weight, Budgets, and Server Consolidation

The script uses placeholder coefficients (not measured values) to compare a heavy and a frugal page, show the effect of traffic growth, compute how many views fit under an absolute budget, and compare two server fleets using the linear power model.

**Example**

```python
KWH_PER_GB = 0.6   # placeholder end-to-end energy coefficient (kWh per GB)
GRID_CI = 0.45     # placeholder grid intensity (kg CO2e per kWh)


def page_footprint(page_mb: float, views: int):
    gb = page_mb * views / 1000.0
    kwh = gb * KWH_PER_GB
    return gb, kwh, kwh * GRID_CI


def server_power(u: float, p_idle: float = 100.0, p_max: float = 300.0):
    return p_idle + (p_max - p_idle) * u


def fleet(n: int, u: float, hours: int = 8760,
          embodied_kg: float = 1200.0, life_years: float = 5.0):
    power_w = n * server_power(u)
    kwh = power_w / 1000.0 * hours
    operational = kwh * GRID_CI
    embodied = n * embodied_kg / life_years
    return power_w, kwh, operational, embodied, operational + embodied


if __name__ == "__main__":
    scenarios = [
        ("baseline (3.0 MB)", 3.0, 1_000_000),
        ("frugal (0.8 MB)", 0.8, 1_000_000),
        ("frugal + 50% growth", 0.8, 1_500_000),
    ]
    print(f"{'scenario':<22}{'GB/month':>10}{'kWh/month':>11}{'kgCO2e/month':>14}")
    for name, mb, views in scenarios:
        gb, kwh, kg = page_footprint(mb, views)
        print(f"{name:<22}{gb:>10.1f}{kwh:>11.1f}{kg:>14.1f}")

    budget = 400.0
    for label, mb in (("3.0 MB", 3.0), ("0.8 MB", 0.8)):
        per_view = mb / 1000.0 * KWH_PER_GB * GRID_CI
        print(f"Cap of {budget} kgCO2e/month allows {int(budget / per_view):,} views at {label}")

    print()
    work_units = 12 * 0.20  # total workload in full-server equivalents
    for n, u in ((12, 0.20), (4, 0.60)):
        p, kwh, op, emb, tot = fleet(n, u)
        print(f"{n:>2} servers @ {u:.0%} util: {p:.0f} W, {kwh:.1f} kWh/yr, "
              f"operational {op:.1f} kg, embodied {emb:.1f} kg, total {tot:.1f} kg, "
              f"{p / work_units:.1f} W per work unit")

    t_before = fleet(12, 0.20)[4]
    t_after = fleet(4, 0.60)[4]
    print(f"Total footprint reduction: {(1 - t_after / t_before) * 100:.1f}%")
```

**Output**

Values are approximate and formatting may differ slightly.



```
scenario              GB/month  kWh/month  kgCO2e/month
baseline (3.0 MB)       3000.0     1800.0         810.0
frugal (0.8 MB)          800.0      480.0         216.0
frugal + 50% growth     1200.0      720.0         324.0
Cap of 400.0 kgCO2e/month allows 493,827 views at 3.0 MB
Cap of 400.0 kgCO2e/month allows 1,851,851 views at 0.8 MB

12 servers @ 20% util: 1680 W, 14716.8 kWh/yr, operational 6622.6 kg, embodied 2880.0 kg, total 9502.6 kg, 700.0 W per work unit
 4 servers @ 60% util: 880 W, 7708.8 kWh/yr, operational 3469.0 kg, embodied 960.0 kg, total 4429.0 kg, 366.7 W per work unit
Total footprint reduction: 53.4%
```

**Interpretation.** Cutting page weight from 3.0 MB to 0.8 MB reduces the per-month footprint by about 73% at constant traffic. With 50% traffic growth, the saving falls to 60%, a partial rebound that a budget of 400 kg CO2e per month would bound. Consolidating the same workload onto fewer, busier servers lowers both operational and embodied impact in this hypothetical case, with the caveat that production systems need headroom for spikes and failures.

---

### Standards, Frameworks, and Tooling

| Resource | Purpose | Notes |
| --- | --- | --- |
| RGESN (*Référentiel général d'écoconception de services numériques*) | French general eco-design reference for digital services, with roughly 80 criteria in thematic families such as strategy, specifications, architecture, UX/UI, content, front-end, back-end, hosting, and algorithms | Published by French public bodies including the digital directorate and environmental agencies; version and criteria count vary, so check the current edition |
| GR491 | Reference guide for responsible digital service design by the Institut du Numérique Responsable | Large criteria catalog covering sustainability and ethics |
| W3C Web Sustainability Guidelines (WSG) | Guidelines for sustainable web design, covering user experience, hosting, business strategy, and more | Under development by W3C groups; status may have changed |
| Sustainable Web Design Model | Estimation model for emissions of web pages by segment (data centers, networks, devices, production) | Coefficients differ by version |
| Software Carbon Intensity (ISO/IEC 21031) | Rate-based metric: emissions per functional unit, including embodied emissions | Report alongside absolute totals |
| EcoIndex | Page-level environmental score based on DOM size, request count, and page weight | Relative scoring tool, not an absolute emissions measure |
| Lighthouse, WebPageTest, sitespeed.io | Page weight and performance auditing; budgets in CI | Performance proxies for footprint |
| Website carbon calculators and APIs | Quick page-level estimates | Rely on generic coefficients |
| Scaphandre, Kepler, PowerAPI | Power estimation agents for hosts, containers, and processes | Often rely on hardware counters such as RAPL that cover only parts of system power |
| CodeCarbon, Green Algorithms | Energy and emission estimates for compute jobs, notably ML | Estimates depend on hardware and grid data |
| Boavizta and BoaviztAPI | Open data and API for embodied impact of IT equipment | Coverage varies by model |
| Cloud Carbon Footprint and cloud-provider carbon reports | Cloud usage-based emission estimates | Method and granularity vary by provider |

Capabilities, coverage, and maintenance status of open-source tools change over time, so verify against current documentation.

---

### Measuring Frugality

| Question | Method |
| --- | --- |
| How heavy is each user journey? | Page weight, request count, and DOM size per journey, with budgets in CI |
| How much energy does the service use? | Direct power measurement where possible, otherwise models; separate idle from load-dependent power |
| How many devices are in use, and for how long? | Asset inventory, median device age, purchase rate |
| Is infrastructure utilized? | Utilization distributions, idle share, provisioned versus used capacity |
| How much data is stored and unused? | Storage inventory by age and last access |
| What is the AI footprint? | Total inference calls, accelerator-hours, and model sizes in use |
| Did savings hold after rollout? | Before-and-after telemetry with controls for growth and seasonality; post-implementation review |
| Did impacts move elsewhere? | Wider boundary including suppliers, customers, devices, and embodied emissions |

**Reporting rule of thumb.** Pair each intensity metric with an absolute metric over the same boundary.

| Intensity Metric | Paired Absolute Metric |
| --- | --- |
| Grams CO2e per page view | Total views and total emissions per month |
| Energy per request | Total energy and total request count |
| Cost per GB stored | Total stored volume and share unused for over 12 months |
| Emissions per device-year | Devices in service and purchases per year |
| Energy per inference | Total inferences and total accelerator-hours |

---

### Organizational Adoption

#### Illustrative Maturity Model

This model is an illustrative synthesis, not a published standard.

| Level | Description | Typical Evidence |
| --- | --- | --- |
| 0. Unaware | No footprint view; growth is unconstrained | No metrics |
| 1. Measured | Baseline of devices, energy, data, and page weight | Inventory and dashboards |
| 2. Efficient | Optimization projects (right-sizing, compression) | Intensity improvements |
| 3. Budgeted | Absolute caps per product or team; necessity reviews | Budgets in CI and governance |
| 4. Sufficiency by design | Lean defaults, long device life, decommissioning policy, inclusive floor | Absolute totals decline while service quality holds |

#### Roles and Practices

| Role | Frugal Practice |
| --- | --- |
| Product management | Necessity test per feature; retire low-value features; define user-need-based scope |
| Design and UX | Lean defaults, text-first modes, avoid dark patterns that drive engagement for its own sake |
| Engineering | Budgets in CI, efficient algorithms, caching, logging discipline |
| Operations and platform | Right-sizing, decommissioning, scheduling, utilization targets |
| Data and AI teams | Retention limits, smallest adequate model, call and token budgets |
| Procurement | Repairability, spare parts, software-support duration, refurbished options |
| Leadership | Absolute budgets, incentives not tied solely to growth in usage |

---

### Trade-offs, Pitfalls, and Greenwashing Risks

| Pitfall | Explanation |
| --- | --- |
| Rebound after optimization | Faster, lighter services can attract more usage; budgets and capacity retirement counter this |
| Burden shifting | Compression or caching can move cost to device CPU or storage; check the whole boundary |
| Shifting versus reducing | Scheduling jobs in cleaner regions or times reduces emissions only if the total workload and marginal grid effects are handled carefully [Inference] |
| Intensity-only reporting | Falling grams per request can coexist with rising total emissions |
| Offsetting as a substitute | Offsets do not reduce the underlying resource use and are not frugality |
| "Green hosting" as a substitute for volume control | Renewable supply helps but does not remove embodied impact or demand growth |
| Premature device replacement | New "efficient" hardware may never repay its embodied impact for devices dominated by manufacturing |
| Under-provisioning | Excessive consolidation can reduce resilience, causing outages and retries |
| Accessibility regression | Aggressive restriction (for example, removing captions or alternatives) can harm users; frugality should preserve access |
| Small-scale fixes with large-scale blind spots | Optimizing a page while ignoring the video, ad, or tracker load it carries |

---

### Policy and Regulatory Context

Obligations, thresholds, and application dates change by jurisdiction, so consult current legal texts.

| Instrument | Relevance |
| --- | --- |
| French REEN law (Law no. 2021-1485 of 2021) | Measures to reduce the environmental footprint of digital technology, including device lifetime and awareness |
| EU Ecodesign for Sustainable Products Regulation (Regulation (EU) 2024/1781) | Framework for durability, reparability, recyclability, and digital product passports |
| EU ecodesign rules for smartphones and tablets (Commission Regulation (EU) 2023/1670, applying from June 2025) | Requirements on repairability, spare parts, update duration, and battery endurance |
| EU Right to Repair Directive (Directive (EU) 2024/1799) | Repair obligations in the warranty context |
| EU energy efficiency framework (including data center reporting) | Transparency on absolute energy use |
| Corporate sustainability reporting regimes | Reporting of absolute emissions, including value-chain categories where digital hardware appears |
| Public-sector eco-design references (such as RGESN) | Criteria that public bodies can use in procurement and design |

[Inference] Measures that regulate lifetime, repair, and absolute reporting act on volume and durability, so they function as sobriety measures even when not labeled that way.

---

### Equity and the Floor of Sufficiency

- Digital sobriety is not meant to restrict basic access. Affordable connectivity, accessible devices, and digital skills are part of the floor in many policy frameworks.
- Lean, offline-capable, backward-compatible services often serve users with older devices and weaker networks better, so frugality and inclusion can reinforce each other.
- [Inference] Sobriety measures are most defensible when they target high-volume corporate and consumer patterns and default designs, rather than basic participation.
- Measures that depend only on individual restraint tend to be weaker than changes to defaults, infrastructure, and regulation, so frugality should be designed at the system level.

---

### Limitations and Uncertainty

- Energy-per-byte and energy-per-request coefficients vary widely across models and boundaries, so results should be read as ranges.
- Estimates for the ICT sector's emissions, data center demand, and e-waste differ across studies and are revised regularly.
- Early sobriety reports contain figures that were later challenged or revised, so cite current editions.
- Server power is not strictly linear, and the benefits of consolidation depend on workload shape, redundancy, and hardware.
- Measuring sobriety effects is difficult because the counterfactual (what would have been consumed) is not observed.
- Behavior of production systems under frugal policies may vary with architecture, incentives, regulation, and user population.
- Some design recommendations (for example, lazy loading, dark mode, or compression) have context-dependent effects that should be measured, not assumed.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Digital sobriety means giving up digital services." | It targets excess, waste, and forced obsolescence while protecting adequate access |
| "A faster, more efficient system is automatically more sustainable." | Efficiency can induce more usage; absolute totals decide |
| "Operational electricity is the main impact of ICT." | For many end-user devices, manufacturing dominates |
| "Replacing old equipment with efficient models always saves energy." | For manufacturing-dominated devices, replacement rarely repays embodied impact |
| "Renewable-powered hosting makes volume irrelevant." | Embodied impacts, grid-matching limits, and demand growth remain |
| "Dark mode always saves energy." | It matters mainly on OLED displays |
| "Frugal computing is only about code optimization." | It also covers need, hardware life, data, defaults, and governance |
| "Cloud is inherently greener than on-premises." | Impact depends on utilization, hardware, grid, and workload growth; cloud can also enable overprovisioning and sprawl |

---

**Conclusion**

Digital sobriety and frugal computing reframe sustainability from "how efficiently can we deliver more" to "how much is enough, and what is the smallest adequate way to deliver it." The strategy combines necessity assessment, absolute budgets, long-lived and right-sized hardware, lean software and data practices, and measurement that pairs intensity with absolute totals. Because rebound and embodied impact can erase efficiency gains, durable results require governance mechanisms such as caps, lean defaults, capacity decommissioning, and procurement criteria, while keeping an inclusive floor of digital access.

**Related Topics**

- Rebound effects and Jevons Paradox in digital systems
- Dematerialization, decoupling, and digital sufficiency
- Life cycle assessment of ICT and embodied emissions
- Software Carbon Intensity and green software engineering
- Eco-design of digital services (RGESN, GR491, W3C Web Sustainability Guidelines)
- Frugal AI and model right-sizing
- Permacomputing and low-tech digital design
- Device longevity, repairability, and right-to-repair regulation
- GreenOps and absolute carbon budgets for cloud workloads
- Data minimization, retention policy, and dark data management
- Carbon-aware computing and marginal versus average emissions
- Digital inclusion and sustainable consumption corridors