## Transportation Procurement and Rate Structures


### Overview and Scope

Transportation procurement is the discipline of sourcing, contracting, allocating, and managing freight capacity across modes (truckload, less-than-truckload, parcel, ocean, air, rail, intermodal) so that a supply chain network meets service targets at controlled cost. A **rate structure** is the pricing logic a carrier or logistics provider uses to convert a shipment's attributes (origin, destination, weight, volume, commodity, service level, timing) into a charge.

Procurement answers who moves the freight, under what commercial terms, and with what allocation logic. Rate structures answer how each move is priced. Together they determine the largest controllable share of logistics cost and the resilience of the network when capacity tightens.

**Key Points**

- Transportation spend is commonly one of the largest line items in logistics cost. Its composition (contract vs. spot, base vs. accessorial, fixed vs. variable) is as important as its total.
- Procurement is a lifecycle (baseline, sourcing, award, execution, audit, performance review, re-sourcing), not a one-time bid.
- Rate structures differ fundamentally by mode. A per-mile truckload rate, a class-based LTL tariff, a zone-and-weight parcel rate, and a per-container ocean rate each have different cost drivers and negotiation levers.
- A low bid rate is not a low cost. Tender acceptance, accessorial leakage, service failures, and claims all change the realized cost.

### Position within Tiered Supply Chain Network Architecture

A **tiered structure** in supply chain architecture arranges the parties that supply goods or services in layers (for example, Tier 1 suppliers deliver directly to the manufacturer, Tier 2 suppliers feed Tier 1, and so on). Transportation procurement mirrors this with a tiered **carrier and provider structure**. It also determines who controls freight at each upstream tier, depending on the trade terms in force.

A shipper (or beneficial cargo owner) sits at the top, supported optionally by a lead logistics provider (3PL/4PL). Strategic contracted carriers receive primary allocations, secondary and intermediary providers add flexibility, and the spot market and subcontracted capacity serve as the last resort.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 540" width="820" height="540" font-family="Arial, Helvetica, sans-serif">
<rect width="820" height="540" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a237e">Tiered Transportation Procurement Structure (svg_diagram)</text>
<rect x="210" y="50" width="400" height="75" rx="8" fill="#e8eaf6" stroke="#3949ab" stroke-width="2" />
<text x="410" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#212121">Shipper / Beneficial Cargo Owner</text>
<text x="410" y="98" text-anchor="middle" font-size="11" fill="#212121">Freight strategy, RFP ownership, TMS, routing guide</text>
<text x="410" y="114" text-anchor="middle" font-size="11" fill="#212121">Sets rate structure, service levels, allocation rules</text>
<rect x="40" y="165" width="340" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="210" y="190" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 1: Strategic Asset Carriers</text>
<text x="210" y="209" text-anchor="middle" font-size="11" fill="#212121">Annual contract rates, volume commitments</text>
<text x="210" y="226" text-anchor="middle" font-size="11" fill="#212121">Primary routing guide position</text>
<rect x="440" y="165" width="340" height="80" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="610" y="190" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Lead Logistics Provider (3PL / 4PL)</text>
<text x="610" y="209" text-anchor="middle" font-size="11" fill="#212121">Managed transportation program</text>
<text x="610" y="226" text-anchor="middle" font-size="11" fill="#212121">Cost-plus, fixed fee, or gainshare</text>
<rect x="40" y="285" width="240" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="160" y="310" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 2: Regional Carriers</text>
<text x="160" y="329" text-anchor="middle" font-size="11" fill="#212121">Secondary routing guide slots</text>
<text x="160" y="346" text-anchor="middle" font-size="11" fill="#212121">Mini-bid and lane-level rates</text>
<rect x="290" y="285" width="240" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="410" y="310" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 2: Brokers and NVOCCs</text>
<text x="410" y="329" text-anchor="middle" font-size="11" fill="#212121">Margin-based buy/sell pricing</text>
<text x="410" y="346" text-anchor="middle" font-size="11" fill="#212121">Flex capacity, tendered overflow</text>
<rect x="540" y="285" width="240" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="660" y="310" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 2: Intermodal Providers</text>
<text x="660" y="329" text-anchor="middle" font-size="11" fill="#212121">Per-container / per-trailer rates</text>
<text x="660" y="346" text-anchor="middle" font-size="11" fill="#212121">Drayage, rail, chassis</text>
<rect x="40" y="405" width="360" height="80" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="220" y="430" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 3: Spot Market and Marketplaces</text>
<text x="220" y="449" text-anchor="middle" font-size="11" fill="#212121">Per-load, index-driven pricing</text>
<text x="220" y="466" text-anchor="middle" font-size="11" fill="#212121">Last-resort routing guide step</text>
<rect x="420" y="405" width="360" height="80" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="600" y="430" text-anchor="middle" font-size="13" font-weight="bold" fill="#212121">Tier 3: Subcontracted Capacity</text>
<text x="600" y="449" text-anchor="middle" font-size="11" fill="#212121">Owner-operators, local and surge capacity</text>
<text x="600" y="466" text-anchor="middle" font-size="11" fill="#212121">Priced per move; least rate control</text>
<line x1="350" y1="125" x2="210" y2="163" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="125" x2="610" y2="163" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="245" x2="160" y2="283" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="610" y1="245" x2="410" y2="283" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="610" y1="245" x2="660" y2="283" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="365" x2="160" y2="403" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="410" y1="365" x2="300" y2="403" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="660" y1="365" x2="660" y2="403" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />

<text x="410" y="518" text-anchor="middle" font-size="12" font-style="italic" fill="`#37474f`">Rate stability and control decrease; price volatility increases from Tier 1 toward Tier 3</text>

</svg>

#### Freight Control Across Supplier Tiers

Who procures transportation for inbound flows depends on the commercial terms between buyer and supplier. **Incoterms 2020** are the standard ICC trade terms that allocate transport responsibility, cost, and risk.

| Incoterm | Mode Applicability | Who Typically Procures Main Carriage | Procurement Implication for Buyer |
| --- | --- | --- | --- |
| EXW (Ex Works) | Any | Buyer | Maximum control; buyer manages the full chain |
| FCA (Free Carrier) | Any | Buyer | Buyer nominates the carrier; handover at a named place |
| CPT / CIP | Any | Seller | Supplier-controlled freight; buyer has limited visibility |
| DAP / DPU | Any | Seller | Seller delivers to destination; buyer handles import and onward moves |
| DDP | Any | Seller | Seller bears nearly all cost and risk, including import duties |
| FAS / FOB | Sea and inland waterway | Buyer | Buyer controls ocean contract and typically owns the ocean spend |
| CFR / CIF | Sea and inland waterway | Seller | Supplier-controlled ocean freight |

Shifting from supplier-controlled (seller pays) to buyer-controlled (buyer pays) freight is a common procurement lever. It consolidates spend and leverages the buyer's contracted rates, but it shifts risk and administrative burden to the buyer.

### Core Terminology

| Term | Definition |
| --- | --- |
| Shipper / BCO | The entity that owns the goods and pays or controls the freight |
| Asset-based carrier | A carrier that owns and operates equipment (tractors, trailers, vessels, aircraft) |
| Non-asset provider / broker | An intermediary that arranges transport using third-party capacity and earns a margin |
| 3PL | Third-party logistics provider offering transportation, warehousing, or related services |
| 4PL / LLP | Fourth-party or lead logistics provider that orchestrates multiple providers and the technology layer |
| NVOCC | Non-vessel-operating common carrier; issues its own bills of lading without owning vessels |
| Lane | An origin-destination pair, optionally qualified by mode and equipment |
| Tender | A formal offer of a load to a carrier, which the carrier accepts or declines |
| Routing guide | A ranked list of carriers per lane that defines tender order and allocation |
| Linehaul | The base charge for moving freight between origin and destination, excluding surcharges |
| Accessorial | An extra charge for services or conditions beyond the base move (detention, liftgate, etc.) |
| FSC | Fuel surcharge, an adjustable component tied to a fuel price index |
| FAK | Freight All Kinds; a single rate class applied across commodities |
| Deadhead | Miles driven empty, without paying freight |
| Cwt | Hundredweight (100 lb in US usage), the standard LTL pricing unit |
| TEU / FEU | Twenty-foot / forty-foot equivalent unit; ocean container measures |
| SCAC | Standard Carrier Alpha Code; a 2-4 letter carrier identifier |

### Transportation Modes and Procurement Characteristics

| Mode | Typical Pricing Unit | Primary Cost Drivers | Rate Volatility | Typical Procurement Instrument |
| --- | --- | --- | --- | --- |
| Truckload (TL) | Per mile or flat per lane | Distance, lane balance, equipment, fuel, driver supply | High (spot), moderate (contract) | Annual RFP plus mini-bids; routing guide |
| LTL | Per cwt by class and weight break, with discount | Freight class, weight, density, lane, accessorials | Low to moderate; annual general rate increases | Negotiated discount off a base tariff |
| Parcel | Per package by zone and billable weight | Zone, weight or dimensional weight, surcharges | Low; annual list-price increases | Carrier agreement with tiered discounts |
| Ocean FCL | Per container (20', 40', 40' high-cube) | Trade lane, bunker costs, equipment balance, congestion | High | Annual or semi-annual service contract |
| Ocean LCL | Per cubic meter or ton (whichever is greater) | Consolidator rates, handling, destination fees | Moderate | Forwarder or consolidator agreement |
| Air | Per kilogram of chargeable weight | Weight breaks, capacity, fuel, security | High | Forwarder rate agreements, block space agreements |
| Rail carload | Per car or per ton | Commodity, distance, equipment, private vs. railroad-owned cars | Low to moderate | Rail contract or tariff |
| Intermodal | Per container or trailer, plus drayage | Rail linehaul, drayage at each end, chassis, per diem | Moderate | Intermodal marketing company contract |
| Dedicated contract carriage | Fixed fee plus variable per mile | Fleet size, utilization, driver cost | Low | Multi-year contract |

### Procurement Strategy

#### Spend Analysis and Lane Baseline

Before sourcing, a shipper builds a baseline from historical shipment and invoice data:

1. **Shipment-level data:** origin, destination, ship date, weight, volume, equipment, mode, carrier, accessorials, actual cost.
2. **Lane aggregation:** group by origin-destination (ZIP3 or ZIP5 in the US; port pair or city pair internationally), mode, and equipment.
3. **Segmentation:** identify high-volume lanes, low-volume long-tail lanes, seasonal lanes, and imbalanced lanes.
4. **Cost decomposition:** split spend into linehaul, fuel, accessorials, and exceptions to find leakage.
5. **Service baseline:** tender acceptance rate, on-time pickup and delivery, claims ratio.

The baseline is the reference against which bid savings, rate compliance, and contract performance are measured.

#### Contract vs. Spot Sourcing

| Dimension | Contract (Committed) | Spot (Transactional) |
| --- | --- | --- |
| Price | Fixed or index-linked for the contract term | Market price at time of move |
| Capacity assurance | Stronger, but not guaranteed | None; depends on market |
| Volatility exposure | Reduced | High |
| Administrative effort | High upfront, low per load | Low upfront, high per load |
| Best suited to | Predictable, recurring volume | Surge, one-off, or imbalanced lanes |

Most mature programs combine both, and the right mix depends on market conditions, network predictability, and risk tolerance. [Inference] Typical enterprise programs keep the large majority of volume under contract, but the exact share varies widely by industry and market cycle.

**Expected cost with tender rejection.** When a contracted carrier declines some tenders, rejected loads fall to a costlier alternative. For tender acceptance probability $p$, contract rate $R_c$, and fallback (spot) rate $R_s$, the expected cost per load is:

$$E[C] = p \cdot R_c + (1 - p) \cdot R_s$$

**Example:** With $R_c = \$2.10$ per mile, $R_s = \$2.60$ per mile, and $p = 0.85$:

$E[C] = 0.85 \times 2.10 + 0.15 \times 2.60 = 1.785 + 0.39 = \$2.175$ per mile.

The effective cost is about 3.6% above the nominal contract rate, which is why bids should be evaluated for reliability as well as price.

#### Sourcing Event Types

| Event | Description | Cadence |
| --- | --- | --- |
| Full RFP | Comprehensive bid across most lanes and carriers | Typically every 1-3 years |
| Mini-bid | Targeted bid on a subset of lanes or a new service | Quarterly or as needed |
| Reverse auction | Carriers bid down in real time against a price | Ad hoc, commodity-like lanes |
| Spot quote request | Single-load quote from multiple providers | Per load |
| Continuous procurement | Rolling bid process fed by TMS rate-shopping | Ongoing |
| RFI | Information request used to explore the market before RFP | Pre-sourcing |

### Procurement Lifecycle

```mermaid
flowchart LR
    A[Spend and Lane Baseline] --> B[Sourcing Strategy]
    B --> C[Bid Package Design]
    C --> D[Carrier Qualification]
    D --> E[RFP or Mini-Bid Execution]
    E --> F[Scenario Optimization]
    F --> G[Award and Contract]
    G --> H[Routing Guide Load in TMS]
    H --> I[Execution and Freight Audit]
    I --> J[Scorecards and Reviews]
    J --> B
```

### Bid Package Design

A well-formed bid package reduces carrier uncertainty and therefore reduces risk premiums embedded in rates.

**Lane-level data to provide:**

- Origin and destination (ZIP3/ZIP5, city, or port), annual loads or shipments, and weekly or seasonal distribution.
- Equipment type (dry van, reefer, flatbed, container size) and typical weight and cube.
- Pickup and delivery windows, appointment requirements, and typical dwell (loading and unloading) time.
- Special requirements (hazmat, temperature control, security, team drivers).
- Tender lead time (how far in advance loads are offered).

**Commercial terms to specify:**

- Rate structure expected (per mile, flat per lane, per cwt discount, per container) and whether fuel is bundled or separate.
- Accessorial schedule (a shipper-defined list with standard rates avoids ad hoc charges).
- Bid validity period, fuel surcharge methodology, general rate increase (GRI) limits, and payment terms.
- Service level requirements and penalty or credit structure.

**Evaluation criteria:** weighted across cost, service reliability, capacity commitment, safety, financial stability, technology integration, and sustainability.

### Carrier Qualification and Selection

#### Qualification Checks

| Check | Purpose |
| --- | --- |
| Operating authority (for US motor carriers: FMCSA authority and active status) | Confirms legal ability to haul regulated freight |
| Insurance (auto liability, cargo, general liability) | Risk transfer. In the US the federal minimum for general freight for-hire carriers is $750,000, while many shippers require $1,000,000 or more. [Verify current regulation and your risk policy] |
| Safety record (e.g., safety ratings and inspection history) | Reduces incident and liability risk |
| Financial stability | Reduces exposure to carrier insolvency mid-contract |
| Technology readiness (EDI/API, tracking) | Enables automated tendering, visibility, and invoicing |
| Broker bond (US property brokers) | Financial security for broker obligations (federal minimum $75,000). [Verify current regulation] |
| Fraud and double-brokering screening | Protects against identity theft and unauthorized sub-contracting |

#### Weighted Scorecard

The overall score for carrier $c$ is:

$$S_c = \sum_{k=1}^{K} w_k \, s_{ck}, \qquad \sum_{k=1}^{K} w_k = 1$$

where $w_k$ is the weight of criterion $k$ and $s_{ck}$ is the normalized score of carrier $c$ on that criterion.

| Criterion | Example Weight | Example Metric |
| --- | --- | --- |
| Cost | 35% | Total expected cost per load including fuel and accessorials |
| Service reliability | 25% | On-time pickup and delivery, tender acceptance |
| Capacity | 15% | Committed weekly loads, surge capability |
| Safety and compliance | 10% | Safety score, claims ratio |
| Financial and operational stability | 5% | Credit indicators, tenure |
| Technology | 5% | EDI/API readiness, tracking quality |
| Sustainability | 5% | Emissions intensity, program participation |

Weights are illustrative and should reflect the shipper's strategy.

### Bid Optimization

Bid evaluation is typically solved as an assignment problem that minimizes total cost subject to business constraints.

**Notation:** $L$ is the set of lanes, $C$ the set of carriers, $r_{lc}$ the all-in cost per load for carrier $c$ on lane $l$, $v_l$ the annual loads on lane $l$, $x_{lc} \in [0,1]$ the share of lane $l$ awarded to carrier $c$, and $y_{lc} \in \{0,1\}$ indicating whether carrier $c$ is awarded any share of lane $l$.

$$\min \sum_{l \in L} \sum_{c \in C} r_{lc} \, v_l \, x_{lc}$$

Subject to:

- Full coverage: $\sum_{c} x_{lc} = 1$ for every lane $l$.
- Carrier capacity: $\sum_{l} v_l \, x_{lc} \le K_c$ for every carrier $c$.
- Maximum share per carrier per lane: $x_{lc} \le s^{\max} \, y_{lc}$.
- Minimum award size: $v_l \, x_{lc} \ge q^{\min} \, y_{lc}$.
- Carrier count limit per lane: $\sum_{c} y_{lc} \le N^{\max}$.

Additional business constraints include incumbent protection, minority or small-business participation targets, maximum carrier concentration per region, and service-level floors.

**Example (Python, PuLP):**

```python
import pulp

lanes = {"CHI-DAL": 520, "CHI-ATL": 300}      # annual loads per lane
carriers = ["A", "B", "C"]
rate = {                                       # all-in cost per load
    ("CHI-DAL", "A"): 2112, ("CHI-DAL", "B"): 2150, ("CHI-DAL", "C"): 2230,
    ("CHI-ATL", "A"): 1890, ("CHI-ATL", "B"): 1840, ("CHI-ATL", "C"): 1950,
}
capacity = {"A": 500, "B": 450, "C": 400}      # annual loads each carrier can take
max_share = 0.6
min_award_loads = 50
max_carriers_per_lane = 2

model = pulp.LpProblem("Lane_Award", pulp.LpMinimize)
x = {(l, c): pulp.LpVariable(f"x_{l}_{c}", lowBound=0, upBound=1)
     for l in lanes for c in carriers}
y = {(l, c): pulp.LpVariable(f"y_{l}_{c}", cat="Binary")
     for l in lanes for c in carriers}

model += pulp.lpSum(rate[l, c] * lanes[l] * x[l, c] for l in lanes for c in carriers)

for l in lanes:
    model += pulp.lpSum(x[l, c] for c in carriers) == 1
    model += pulp.lpSum(y[l, c] for c in carriers) <= max_carriers_per_lane
for c in carriers:
    model += pulp.lpSum(lanes[l] * x[l, c] for l in lanes) <= capacity[c]
for l in lanes:
    for c in carriers:
        model += x[l, c] <= max_share * y[l, c]
        model += lanes[l] * x[l, c] >= min_award_loads * y[l, c]

model.solve(pulp.PULP_CBC_CMD(msg=False))

for (l, c), var in x.items():
    if var.value() and var.value() > 1e-6:
        print(l, c, round(var.value(), 3))
```

Solver output depends on the solver, version, and input data. Production bid optimization tools add many more constraints and scenario comparison features.

### Routing Guides and Tendering

A **routing guide** is the operational expression of the procurement award. For each lane, it ranks carriers and defines how loads cascade when a carrier declines.

| Tier | Typical Allocation Concept | Rate Basis |
| --- | --- | --- |
| Primary | Largest share, first tender | Awarded contract rate |
| Secondary | Overflow when primary declines | Awarded or mini-bid rate |
| Tertiary / backup | Further overflow | Awarded or pre-agreed rate |
| Spot / broker | Last resort | Market rate at time of move |

```mermaid
flowchart TD
    A[Load Created in TMS] --> B{Contract Lane Match?}
    B -- No --> G[Spot or Broker Quote]
    B -- Yes --> C[Tender to Primary Carrier]
    C --> D{Accepted within Timeout?}
    D -- Yes --> Z[Dispatch and Track]
    D -- No --> E[Tender to Secondary Carrier]
    E --> F{Accepted within Timeout?}
    F -- Yes --> Z
    F -- No --> H[Tender to Tertiary Carrier]
    H --> I{Accepted within Timeout?}
    I -- Yes --> Z
    I -- No --> G
    G --> Z
```

**Allocation methods:**

- **Strict waterfall:** every load goes to the primary carrier first.
- **Percentage-based (share) allocation:** loads are distributed by target share (for example 60/25/15) to maintain relationships and diversify risk.
- **Cost-optimized dynamic routing:** the TMS picks among eligible carriers based on current cost and service data.

Tender timeouts, re-tender rules, and lead times are parameters that significantly affect acceptance rates.

#### Electronic Tender and Billing Flow

```mermaid
sequenceDiagram
    participant S as Shipper TMS
    participant C as Carrier
    participant A as Freight Audit and Pay
    S->>C: EDI 204 Load Tender
    C-->>S: EDI 990 Accept or Decline
    C-->>S: EDI 214 Shipment Status Updates
    C->>S: EDI 210 Freight Invoice
    S->>A: Invoice and load data
    A-->>S: Audited and approved payment
```

EDI X12 transaction sets 204 (load tender), 990 (response to tender), 214 (shipment status), and 210 (freight invoice) are widely used in North American motor freight. Many carriers and platforms now also offer API-based equivalents.

### Rate Structures

#### Anatomy of a Freight Bill

$$\text{Freight Charge} = \text{Base Rate} + \text{Fuel Surcharge} + \sum \text{Accessorials} + \text{Taxes and Fees}$$

| Component | Description | Negotiation Lever |
| --- | --- | --- |
| Base rate (linehaul) | Core charge for the move | Bid price, discount percentage, volume commitments |
| Fuel surcharge | Adjusts for fuel price movement | Peg price, index source, miles-per-gallon assumption, update frequency |
| Accessorials | Extra services or conditions | Schedule negotiation, caps, free time |
| Minimums | Minimum charge per shipment or per lane | Minimum charge level |
| Taxes, duties, fees | Regulatory or port-level fees | Mostly pass-through |

#### Truckload (TL) Rate Structures

**Per-mile rate.** Price equals loaded miles multiplied by the rate per mile. Common for variable-distance lanes.

**Flat (lane) rate.** A fixed charge per load on a defined lane, regardless of small mileage variation. It is simpler to bid and audit.

**Fuel surcharge (FSC).** A common mileage-based formula, where $P_{DOE}$ is the published fuel index price, $P_{peg}$ the base price at which fuel is assumed to be included in the linehaul, and $MPG$ the assumed fuel economy:

$$\text{FSC per mile} = \max\left(0, \frac{P_{DOE} - P_{peg}}{MPG}\right)$$

**Example:** With $P_{DOE} = \$3.80$, $P_{peg} = \$1.20$, and $MPG = 6$:

FSC per mile $= (3.80 - 1.20) / 6 = \$0.4333$

The peg, MPG, and index source vary by contract. These values are illustrative.

**Worked lane evaluation (Chicago to Dallas, 925 miles):**

|  | Carrier A | Carrier B |
| --- | --- | --- |
| Rate basis | $1.85 per mile linehaul plus FSC | Flat $2,150, fuel included |
| Linehaul | 925 × $1.85 = $1,711.25 | n/a |
| Fuel surcharge | 925 × $0.4333 = $400.83 | n/a |
| Nominal total | $2,112.08 | $2,150.00 |
| Tender acceptance | 80% | 90% |
| Spot fallback rate | $2,500 | $2,500 |
| Expected cost | 0.80 × 2,112.08 + 0.20 × 2,500 = $2,189.66 | 0.90 × 2,150 + 0.10 × 2,500 = $2,185.00 |

Carrier A has the lower nominal price, but Carrier B has the lower expected cost once reliability is included. Carrier A's cost also moves with fuel prices, while Carrier B's is fixed for its validity period.

**Other TL components:**

- **Minimum charge** per move for short hauls.
- **Stop-off charges** for multi-stop loads.
- **Detention** (time beyond free time at a facility), **layover**, **truck ordered not used (TONU)**, **lumper** and **driver assist** fees.

#### LTL Rate Structures

LTL carriers price by a **base tariff** and offer shippers a **discount** off it. The structure includes:

- **Freight class:** a standardized classification (in North America, the NMFC classes run from 50 to 500 across 18 values) reflecting density, stowability, handling, and liability. Lower classes are cheaper. NMFTA has been revising classification rules, including moving more commodities toward density-based classification during 2025. [Version-dependent: verify against the current NMFC edition]
- **Weight breaks:** the rate per cwt decreases as shipment weight increases across brackets.
- **Discount:** a percentage off the base tariff (for example 70-80%). [Inference: typical discount ranges vary widely by carrier, lane, and market]
- **Minimum charge:** the lowest billable amount per shipment.
- **FAK agreements:** a single class (or limited classes) applied across commodities to simplify pricing.
- **Fuel surcharge:** usually a percentage of the net charge, tied to a fuel index schedule.
- **Accessorials:** liftgate, residential, limited access, inside delivery, appointment, reweigh and reclass fees.

**Weight-break optimization.** A shipment can sometimes be rated at the next weight bracket if that produces a lower charge. Carrier tariff rules determine whether this is allowed.

**Worked example.** A shipment weighs 1,800 lb. Base rates per cwt are $62 for 1,000-1,999 lb and $55 for 2,000-4,999 lb. Discount is 72%, fuel surcharge is 28% of the net charge, and a liftgate fee is $85.

| Step | Calculation | Result |
| --- | --- | --- |
| Gross at actual weight | 18 cwt × $62 | $1,116.00 |
| Gross at next break | 20 cwt × $55 | $1,100.00 (lower; use 2,000 lb) |
| Net after discount | $1,100 × (1 − 0.72) | $308.00 |
| Fuel surcharge | $308.00 × 0.28 | $86.24 |
| Liftgate |  | $85.00 |
| Total |  | $479.24 |

#### Parcel Rate Structures

Parcel pricing is by **zone** (distance band) and **billable weight**, which is the greater of actual weight and dimensional weight:

$$\text{DIM weight} = \frac{L \times W \times H}{\text{Divisor}}$$

Divisors of 139 (cubic inches per pound) are commonly applied by major carriers on published rates, and some negotiated agreements use other values. [Verify in the carrier agreement]

**Example:** A box of 18 × 14 × 12 inches has a volume of 3,024 in³. DIM weight $= 3{,}024 / 139 = 21.76$ lb, rounded up to 22 lb. If the actual weight is 9 lb, the billable weight is 22 lb.

**Typical parcel cost levers:**

- Tiered discounts based on volume or revenue, and incentive discounts per service type.
- Surcharges (residential, delivery area, additional handling, oversize, fuel, peak-season, address correction).
- Annual general rate increases (GRIs), with negotiated caps or offsets.
- Minimum net charges per package, and earned discount tiers tied to volume.
- Packaging optimization, which reduces dimensional weight.

#### Ocean Freight Rate Structures

Ocean pricing is built from a base ocean rate plus numerous surcharges, typically quoted per container.

| Component | Description |
| --- | --- |
| Base ocean freight | Per-container rate on a trade lane (port-to-port) |
| BAF / bunker surcharge | Compensates for fuel cost changes |
| THC (origin / destination) | Terminal handling charges |
| PSS | Peak season surcharge |
| GRI | General rate increase |
| Congestion and disruption surcharges | Applied during port congestion or rerouting events |
| Emissions-related surcharges | Applied by many carriers (for example EU ETS-linked charges). [Regulation-dependent; verify current rules] |
| Documentation, security, and other fees | Per-bill-of-lading fees |
| Demurrage and detention | Charges for container or terminal time beyond free time |

**Illustrative 40' container build-up (not market data):**

| Item | Amount |
| --- | --- |
| Base ocean freight | $1,800 |
| Bunker surcharge | $250 |
| Origin THC | $150 |
| Destination THC | $200 |
| Documentation | $50 |
| **Total** | **$2,450** |

**Contract structures:**

- **Service contract:** a negotiated rate with a **minimum quantity commitment (MQC)** over a defined term, with the shipper's volume obligation and the carrier's rate and space commitment.
- **FAK rates:** generic rates available to many shippers.
- **Spot (short-term) rates:** priced at current market levels and typically valid for a short window.
- **Index references:** many market participants track published indices such as the Drewry World Container Index, Freightos Baltic Index, or Shanghai Containerized Freight Index for benchmarking.

#### Air Freight Rate Structures

Air freight is priced per kilogram of **chargeable weight**, the greater of actual and volumetric weight. The IATA standard volumetric divisor is 6,000 cm³ per kg.

**Example:** A 60 × 40 × 40 cm package is 96,000 cm³, so volumetric weight is 16 kg. If actual weight is 12 kg, chargeable weight is 16 kg.

**Rate types and structure:**

- **General cargo rate (GCR)** with weight breaks (minimum charge, normal rate, and rates for increasing weight bands such as 45 kg, 100 kg, 300 kg, 500 kg, and 1,000 kg).
- **Specific commodity rates (SCR)** and **class rates** for particular goods.
- **Surcharges:** fuel, security, and other per-kg charges.
- **Block space agreements (BSA)** and allotments for committed capacity.

#### Rail and Intermodal Rate Structures

- **Rail carload:** priced per car or per ton, depending on commodity, distance, and equipment ownership, via tariff or contract. Demurrage and detention apply for equipment held beyond free time.
- **Intermodal:** a bundled or unbundled price composed of origin drayage, rail linehaul, destination drayage, chassis fees, and per diem. Intermodal is typically cheaper than truckload on long lanes but slower and with different reliability characteristics.

#### Dedicated and Cost-Plus Structures

**Dedicated contract carriage (DCC):** a carrier provides a fixed set of equipment and drivers exclusively for the shipper. A common cost structure is:

$$C = F + v \cdot M$$

where $F$ is the fixed charge per period (equipment, driver, overhead), $v$ the variable rate per mile, and $M$ the miles driven.

**Pricing models for 3PL and managed transportation services:**

| Model | Description | Risk Allocation |
| --- | --- | --- |
| Transactional | Per-shipment fee or margin on carrier cost | Shipper bears market risk |
| Cost-plus / open book | Actual carrier cost plus an agreed fee | Transparent; shipper bears cost variance |
| Fixed management fee | Flat fee for managing the program | Provider has incentive to cut cost only if shared |
| Gainshare / painshare | Savings or overruns shared by formula | Shared risk and reward |

### Fuel and Index-Linked Pricing

**Index-linked rate.** A contract rate that adjusts when a reference index moves:

$$R_t = R_0 \left(1 + \beta \, \frac{I_t - I_0}{I_0}\right)$$

where $R_0$ is the base rate, $I_0$ the base index value, $I_t$ the current index value, and $\beta$ the pass-through factor between 0 and 1.

**Example:** With $R_0 = \$2{,}000$, $I_0 = 100$, $I_t = 110$, and $\beta = 0.5$: $R_t = 2000 \times (1 + 0.5 \times 0.10) = \$2{,}100$.

**Common index sources:**

- Fuel: government-published retail diesel averages (for example the US DOE weekly on-highway diesel price) for trucking.
- Truckload market rates: published spot and contract rate indices from freight data providers.
- Ocean and air: published container and air freight indices.

Indexation transfers market risk to the shipper but aligns pricing with cost reality and reduces the risk premium carriers embed in fixed rates.

### Accessorial Charges

| Accessorial | Typical Mode | Trigger | Control Strategy |
| --- | --- | --- | --- |
| Detention | TL, intermodal | Waiting beyond free time (often a couple of hours) | Appointment scheduling, dock efficiency, negotiated free time |
| Layover | TL | Driver held overnight due to shipper delay | Dock readiness |
| TONU | TL | Load cancelled after truck dispatched | Cancellation cutoffs |
| Stop-off | TL | Additional pickup or delivery stops | Consolidation design |
| Liftgate | LTL, TL | No dock at the delivery site | Pre-notify, negotiated flat fee |
| Residential delivery | LTL, parcel | Non-commercial address | Address validation |
| Reweigh / reclass | LTL | Carrier inspection changes weight or class | Accurate data, dimensioners |
| Additional handling / oversize | Parcel | Size or weight beyond limits | Packaging redesign |
| Demurrage | Ocean, rail | Container held beyond free time at terminal | Pickup planning, free-time negotiation |
| Detention (container) | Ocean | Container held outside terminal beyond free time | Return planning |

Accessorials are a frequent source of cost leakage, so mature programs include a standard accessorial schedule in the contract, with caps and free-time allowances.

### Carrier Cost Economics

Understanding carrier cost structure helps in negotiating realistic rates and in assessing lane attractiveness.

**Deadhead adjustment.** Let $c$ be the carrier's operating cost per mile and $d$ the deadhead ratio (empty miles divided by total miles). The loaded rate per mile the carrier needs to break even is:

$$r_{loaded} = \frac{c}{1 - d}$$

**Example:** With $c = \$1.80$ and $d = 0.15$, $r_{loaded} = 1.80 / 0.85 \approx \$2.12$ per loaded mile before margin.

**Lane balance and rate asymmetry.** Headhaul lanes (high-demand direction) are typically more expensive than backhaul lanes (low-demand direction) because carriers price the round-trip economics. Shippers can reduce cost by pairing or bundling lanes that create balanced round trips for carriers, such as continuous moves or dedicated lane pairs.

**Shipper attractiveness.** Carriers prefer shippers with predictable volume, short dwell times, accurate load data, fast payment, and few accessorial disputes. [Inference] Better shipper-of-choice status often translates into better acceptance rates and more competitive rates, but the effect size varies by market.

### Total Cost Evaluation

Selecting on freight rate alone ignores downstream costs. A total cost view adds in-transit inventory, service failures, and administration:

$$TC = R_{freight} + C_{transit\ inventory} + C_{service\ failure} + C_{claims} + C_{admin}$$

**In-transit inventory carrying cost** for a shipment of value $V$, annual carrying cost rate $h$, and transit time $t$ days:

$$C_{transit\ inventory} = V \cdot h \cdot \frac{t}{365}$$

**Example:** A $50,000 shipment, 20% annual carrying cost, and 30 days of ocean transit:

$C = 50{,}000 \times 0.20 \times 30 / 365 \approx \$821.92$.

For high-value goods, faster modes such as air may be cheaper on a total-cost basis even with a much higher freight rate, because inventory carrying cost and stockout risk fall. The tradeoff should be modeled lane by lane.

### Contract Terms and Risk Allocation

| Clause Area | Typical Provisions |
| --- | --- |
| Term and renewal | Duration, rate validity, renewal and re-opener triggers |
| Rate adjustment | Fuel schedule, index linkage, GRI caps, negotiation windows |
| Volume | Minimum volume commitments, tolerance bands, surge handling |
| Service levels | Tender acceptance, on-time performance, penalties or credits |
| Liability | Carrier liability limits and released value. In the US, the Carmack Amendment (49 U.S.C. § 14706) governs interstate motor carrier liability for loss or damage [consult counsel] |
| Insurance | Minimum coverage levels and proof of insurance |
| Accessorials | Defined schedule, free time, caps |
| Payment | Payment terms, quick-pay options, dispute process |
| Termination | Notice period, cause, transition support |
| Compliance | Safety, subcontracting restrictions (anti-double-brokering), data security, sustainability reporting |

### Freight Audit and Payment

Freight audit verifies that each invoice matches the contracted rate and the actual shipment before payment. A typical three-way match compares the **contract rate**, the **shipment record (BOL, tender, delivery data)**, and the **carrier invoice**.

**Audit checks:**

- Rate and discount match the contract in effect on the ship date.
- Fuel surcharge matches the schedule and index for the period.
- Accessorials are authorized by the schedule and documented.
- No duplicate invoices; weights, classes, and mileage are consistent.
- Tolerance thresholds define auto-approval versus exception review.

**Example rate table data model (SQL):**

```sql
CREATE TABLE carrier_rate (
    rate_id          BIGINT PRIMARY KEY,
    contract_id      VARCHAR(40) NOT NULL,
    carrier_scac     VARCHAR(4)  NOT NULL,
    mode             VARCHAR(10) NOT NULL,   -- TL, LTL, PARCEL, OCEAN, AIR
    origin_geo       VARCHAR(20) NOT NULL,   -- ZIP3, ZIP5, port code
    dest_geo         VARCHAR(20) NOT NULL,
    equipment        VARCHAR(20),
    rate_basis       VARCHAR(20) NOT NULL,   -- PER_MILE, FLAT, PER_CWT, PER_KG, PER_CONTAINER
    rate_value       NUMERIC(12,4) NOT NULL,
    min_charge       NUMERIC(12,2),
    fuel_schedule_id BIGINT,
    effective_from   DATE NOT NULL,
    effective_to     DATE NOT NULL,
    routing_rank     SMALLINT,               -- 1 = primary
    share_target_pct NUMERIC(5,2)
);
```

This is an illustrative schema. Real TMS platforms use more normalized models with separate tables for accessorials, fuel schedules, and weight-break tiers.

**Example rate-calculation code (Python):**

```python
import math

def tl_fuel_surcharge_per_mile(doe_price, peg_price=1.20, mpg=6.0):
    return max(0.0, (doe_price - peg_price) / mpg)

def tl_total(miles, linehaul_per_mile, doe_price, peg_price=1.20, mpg=6.0,
             accessorials=0.0, min_charge=0.0):
    linehaul = miles * linehaul_per_mile
    fsc = miles * tl_fuel_surcharge_per_mile(doe_price, peg_price, mpg)
    return round(max(min_charge, linehaul + fsc) + accessorials, 2)

def ltl_total(weight_lb, brackets, discount, fsc_pct, accessorials=0.0, min_charge=0.0):
    def gross_at(w):
        rate = [r for lo, r in brackets if w >= lo][-1]
        return (w / 100.0) * rate
    options = [(weight_lb, gross_at(weight_lb))]
    options += [(lo, gross_at(lo)) for lo, _ in brackets if lo > weight_lb]
    rated_weight, gross = min(options, key=lambda t: t[1])   # weight-break bumping
    net = max(min_charge, gross * (1.0 - discount))
    fsc = net * fsc_pct
    return rated_weight, round(net, 2), round(fsc, 2), round(net + fsc + accessorials, 2)

def parcel_billable_weight(l, w, h, actual_lb, divisor=139):
    return math.ceil(max(actual_lb, (l * w * h) / divisor))

def air_chargeable_kg(l_cm, w_cm, h_cm, actual_kg, divisor=6000):
    return max(actual_kg, (l_cm * w_cm * h_cm) / divisor)

print(tl_total(925, 1.85, 3.80))
brackets = [(0, 80.0), (500, 70.0), (1000, 62.0), (2000, 55.0)]
print(ltl_total(1800, brackets, 0.72, 0.28, accessorials=85.0, min_charge=60.0))
print(parcel_billable_weight(18, 14, 12, 9))
print(air_chargeable_kg(60, 40, 40, 12))
```

**Output**

```plaintext
2112.08
(2000, 308.0, 86.24, 479.24)
22
16.0
```

Real carrier tariffs include rules (such as whether weight-break bumping is allowed, rounding conventions, and surcharge triggers) that vary by carrier and agreement. These functions are simplified models.

### Technology and Data

| Capability | Function |
| --- | --- |
| Transportation Management System (TMS) | Rate storage, rate shopping, tendering, routing guide execution, tracking, settlement |
| Bid and sourcing platform | RFP design, carrier response collection, scenario optimization |
| Rate management and benchmarking | Contract rate repository, market index comparison |
| Freight audit and payment | Invoice matching, exception management, payment |
| Visibility platform | Real-time shipment tracking, ETA prediction |
| Digital freight marketplaces and APIs | Instant quotes and booking for spot and overflow capacity |
| Analytics and data warehouse | Spend cubes, KPI dashboards, forecasting |

**Data quality dependencies:** accurate lane definitions, normalized accessorial codes, consistent weight and dimension data, and timely invoice-to-shipment linkage underpin every analytic and optimization step.

### Performance Management and KPIs

| KPI | Definition |
| --- | --- |
| Cost per mile / per cwt / per unit | Total freight cost divided by the relevant volume measure |
| Contract rate compliance | Share of loads moved at the contracted rate or rank |
| Tender acceptance rate | Accepted tenders divided by total tenders |
| Routing guide depth | Average tier at which loads are accepted |
| On-time pickup / delivery | Share of shipments meeting appointment windows |
| Claims ratio | Claims value divided by freight spend or loads |
| Spot exposure | Share of spend or loads moved off-contract |
| Invoice accuracy | Share of invoices passing audit without adjustment |
| Savings realization | Realized savings divided by bid-projected savings |
| Carrier concentration | Measured, for example, by the Herfindahl-Hirschman Index |

**Concentration measure.** With carrier shares $s_i$ expressed in percent:

$$HHI = \sum_{i} s_i^2$$

**Example:** Shares of 50%, 30%, and 20% give $HHI = 2500 + 900 + 400 = 3800$. Higher values indicate greater dependence on fewer carriers.

**Governance cadence:** weekly operational reviews (tender and service exceptions), monthly commercial reviews (rate compliance, spot spend), quarterly business reviews with strategic carriers, and annual strategy reviews that drive the next sourcing event.

### Risk, Compliance, and Sustainability

| Risk | Description | Mitigation |
| --- | --- | --- |
| Capacity risk | Carriers decline tenders during tight markets | Multi-carrier routing guides, dedicated capacity, shipper-of-choice practices |
| Price volatility | Spot and fuel price swings | Index-linked contracts, fuel schedules, partial hedging, mix of contract and spot |
| Counterparty risk | Carrier insolvency or fraud (including double brokering and identity theft) | Qualification, ongoing monitoring, verified carrier onboarding |
| Cargo loss and theft | Physical loss or damage | Insurance, security requirements, route and stop controls |
| Regulatory risk | Safety, driver hours, trade compliance, customs, sanctions | Compliance screening, contract clauses, trade compliance processes |
| Geopolitical and disruption risk | Rerouting, port congestion, canal or strait disruptions | Alternate routings, multi-port strategies, surcharge clauses |
| Data and cyber risk | Compromised credentials or invoicing fraud | Access controls, verification of payment changes |

**Sustainability.** Many shippers include emissions in carrier evaluation. ISO 14083:2023 specifies methodology for quantifying greenhouse gas emissions of transport chain operations, and the GLEC Framework is aligned to it. Programs such as the US EPA SmartWay provide carrier emission benchmarking. Emissions data quality and methodology differences (well-to-wheel vs. tank-to-wheel, allocation rules) affect comparability. [Methodology-dependent]

### Emerging Practices

- **Continuous and dynamic procurement:** TMS-integrated rate shopping that blends contract and spot pricing in real time.
- **Digital freight brokerage and API quoting:** instant quotes and booking for overflow capacity.
- **Predictive pricing and tender-acceptance models:** statistical or machine-learning models estimate the probability a carrier will accept a tender, allowing procurement and routing to account for it. [Inference: accuracy depends heavily on data quality and market stability]
- **Freight derivatives:** forward freight agreements and futures exist for some ocean and trucking benchmarks. [Inference: adoption by shippers is limited and varies by segment]
- **Network-level optimization:** combining procurement with network design (for example, shifting inventory placement to reduce lane volumes on expensive lanes).
- **Collaborative logistics:** shared-load and pooled distribution to improve utilization and reduce deadhead.

### Implementation Roadmap

| Phase | Duration (Indicative) | Activities |
| --- | --- | --- |
| 1. Baseline | 4-8 weeks | Collect shipment and invoice data, normalize lanes, measure spend and service |
| 2. Strategy | 2-4 weeks | Define sourcing segments, contract/spot mix, evaluation criteria, constraints |
| 3. Sourcing event | 6-10 weeks | Build bid package, qualify carriers, run RFP, optimize scenarios, negotiate |
| 4. Award and onboarding | 4-6 weeks | Contract signature, load rates and routing guides to TMS, test EDI/API |
| 5. Execution | Ongoing | Tendering, tracking, audit, exception management |
| 6. Performance review | Quarterly | Scorecards, mini-bids, rate adjustments, carrier development |

Durations are indicative and depend on network size and data readiness.

### Common Pitfalls

- **Bidding on price alone.** Low-ball bids lead to rejected tenders and costly spot fallback.
- **Incomplete or inaccurate bid data.** Missing dwell times, accessorial profiles, or volume variability cause carriers to price in risk or to renegotiate later.
- **Ignoring accessorials.** Base rate savings can be erased by uncontrolled detention and ancillary fees.
- **Over-fragmented awards.** Spreading volume too thinly weakens leverage and increases administrative cost.
- **Over-concentration.** Relying on one or two carriers creates capacity and failure risk.
- **Static routing guides.** Failing to update routing guides when carrier performance changes wastes awarded savings.
- **No feedback loop.** Not comparing realized cost to bid projections hides leakage.
- **Neglecting service and total cost.** Cheaper modes or carriers may raise inventory, stockout, and claims costs.

**Conclusion**

Transportation procurement and rate structures form the commercial layer of a logistics network. Procurement determines how capacity is sourced, tiered, allocated, and governed. Rate structures define how each move is priced and where cost hides in surcharges, accessorials, and reliability gaps. Effective programs establish a clean data baseline, design bids that reflect operational reality, optimize awards under business constraints, execute through routing guides, and audit and measure continuously. They compare options on total expected cost, because the lowest quoted rate rarely equals the lowest realized cost.

**Related Topics**

- Transportation Management System (TMS) design and integration
- Freight audit and payment processes
- Network design and facility location optimization
- Mode selection and intermodal strategy
- Carrier relationship management and scorecard design
- Incoterms and international freight responsibilities
- Fuel surcharge and index-linked contract design
- Dedicated fleet and private fleet economics
- Transportation risk management and capacity planning
- Logistics sustainability reporting and emissions accounting
- Cross-docking, consolidation, and pooled distribution strategies
- Third-party and fourth-party logistics operating models