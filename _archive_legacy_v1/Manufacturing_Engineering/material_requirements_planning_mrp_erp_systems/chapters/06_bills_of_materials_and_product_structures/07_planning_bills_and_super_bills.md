## Planning Bills and Super Bills


A **planning bill** is a non-buildable, planning-only BOM whose purpose is to forecast and schedule the *mix* of options, features, or variants of a product family, rather than to describe a physical assembly. A **super bill** is a specific form of planning bill that sits at the top of a product family, combining a **common parts bill** (components present in every variant) with **option (modular) bills** whose quantities are expressed as **planning percentages** of the family forecast. Both constructs exist to solve one problem: when a product can be configured in a very large number of ways, forecasting each finished configuration is inaccurate and unmanageable, but forecasting a family total and the *proportion* of each option is comparatively stable. Planning bills let MRP convert a single family-level forecast (or master production schedule entry) into component-level requirements for common items and for each option, well ahead of customer orders, so that long-lead-time material can be procured before the exact configuration is known.

### 1. Core Concepts and Terminology

**Key Points**

- **Planning bill (pseudo-bill)**: a BOM used only for planning; it is never built, stocked, or costed as a physical item.
- **Super bill**: a planning bill at the top of a product family; its components are the common-parts bill and the option bills, each with a planning percentage.
- **Modular bill**: a BOM organized into modules (option groups) so each module can be forecast and planned independently.
- **Common parts bill (common bill)**: the grouping of components used in every variant of the family (a "kit" of common items).
- **Option bill (option module)**: a group of components that belong to one selectable option or feature choice.
- **Planning percentage (option percentage)**: the fraction of family volume expected to select a given option, stored as the usage quantity on the option's BOM line.
- **Family forecast**: the aggregate forecast for the product family (the quantity the super bill explodes).
- **Two-level master production schedule (MPS)**: an MPS scheme in which the super bill is scheduled at level 1 and the final assembly schedule (FAS) is scheduled at level 2 from actual orders.
- **Final assembly schedule (FAS)**: the schedule of the specific configured end items to be assembled once customer orders identify the configuration.
- **Assemble-to-order (ATO)**: a strategy where components and modules are stocked or forecast, and final assembly is triggered by the customer order.
- **Configure-to-order (CTO)**: a strategy in which a configuration engine resolves customer selections into a specific BOM at order entry.
- **Postponement point (decoupling point)**: the stage in the product structure where the product becomes customer-specific; planning bills forecast *upstream* of it.
- **Overplanning (planning for excess)**: deliberately setting option percentages so their sum exceeds 100% to build a protective buffer.
- **Forecast consumption**: the process of reducing the forecast as actual orders arrive.

### 2. The Problem Planning Bills Solve

Consider a product with several independent option groups. The number of distinct finished configurations grows multiplicatively:

$$N_{\text{configs}} = \prod_{g=1}^{G} n_g$$

where $G$ is the number of option groups and $n_g$ the number of choices in group $g$.

**Example.** A commercial truck offers 5 engines, 4 transmissions, 6 axle ratios, 8 cab styles, and 10 paint colors:

$$N_{\text{configs}} = 5 \times 4 \times 6 \times 8 \times 10 = 9{,}600$$

Forecasting 9,600 individual end items is impractical, and demand for each is very low and erratic, leading to huge forecast error. But the *family total* is stable, and the *engine mix* (for example, 40% of trucks use engine E1) is also comparatively stable.

**Forecast-accuracy intuition (statistical pooling).** If the demands for $k$ independent variants each have mean $\mu$ and standard deviation $\sigma$, the pooled family demand has mean $k\mu$ and standard deviation $\sqrt{k}\,\sigma$. The coefficient of variation therefore shrinks:

$$CV_{\text{pooled}} = \frac{\sqrt{k}\,\sigma}{k\,\mu} = \frac{CV_{\text{single}}}{\sqrt{k}}$$

This square-root pooling effect (which assumes independent, identically distributed variant demands; real data may deviate) is the quantitative justification for forecasting at the family and option level rather than at the configuration level.

```mermaid
flowchart TD
    F["Family Forecast (aggregate, stable)"] --> SB["Super Bill (planning bill)"]
    SB --> CB["Common Parts Bill (100%)"]
    SB --> OG1["Engine Options: E1 40%, E2 35%, E3 25%"]
    SB --> OG2["Transmission Options: T1 60%, T2 40%"]
    SB --> OG3["Color Options: Red 30%, Blue 45%, Silver 25%"]
    CB --> MRP["MRP explodes into component requirements"]
    OG1 --> MRP
    OG2 --> MRP
    OG3 --> MRP
    ORD["Actual customer orders"] --> FAS["Final Assembly Schedule (specific configurations)"]
    MRP -.->|"Materials ready in advance"| FAS
```

### 3. Anatomy of a Super Bill

A super bill has three kinds of lines:

1. **Common parts (quantity per = 1.0, or the natural usage)**: components required by every unit of the family.
2. **Option modules with planning percentages**: each option module is a line whose quantity is the fraction of units expected to use that option.
3. **Mutually exclusive option groups**: within a group, the percentages of exclusive choices should sum to 100% (or slightly more if overplanned).

**Explosion relationship.** For a family forecast $F(t)$ and an option module $o$ with planning percentage $\pi_o$, the planned requirement for that module is:

$$R_o(t) = \pi_o \times F(t)$$

and for any component $c$ used $Q_{c|o}$ times per option module:

$$GR_c(t) = \left[ Q_{c|\text{common}} + \sum_{o} \pi_o \, Q_{c|o} \right] \times F(t)$$

**Mutually exclusive group constraint.** For an exclusive option group $g$:

$$\sum_{o \in g} \pi_o = 1 \qquad (\text{exact}), \qquad \text{or} \qquad \sum_{o \in g} \pi_o = 1 + \delta_g \quad (\text{overplanned, } \delta_g \ge 0)$$

**Independent (non-exclusive) options.** For options that can be selected together (for example, an optional sunroof and an optional towing package), each has its own percentage in the range $0 \le \pi_o \le 1$, and the percentages need not sum to 1 because each is a separate yes/no choice.

**Example (super bill for a delivery van family "VAN-X")**

```plaintext
Super Bill: VAN-X   (Planning bill, non-buildable)

Level  Item        Description               Qty Per   Note
0      VAN-X       Van Family                1
.1     CMN-VAN     Common Parts Bill         1.00      100% of units
.1     ENG-DSL     Diesel Engine Module      0.70      Engine group (exclusive)
.1     ENG-EL      Electric Powertrain       0.30      Engine group (exclusive)
.1     TRN-AUT     Automatic Transmission    0.55      Transmission group (exclusive)
.1     TRN-MAN     Manual Transmission       0.45      Transmission group (exclusive)
.1     OPT-RCK     Roof Rack Kit             0.20      Independent option
.1     OPT-CAM     Rear Camera Kit           0.65      Independent option
```

Groups: Engine ($0.70 + 0.30 = 1.00$) and Transmission ($0.55 + 0.45 = 1.00$) are exclusive and sum to 100%. Roof rack and camera are independent options with their own take rates.

### 4. Worked Example: Explosion of a Super Bill

**Given.** Family forecast $F = 1{,}000$ vans in month 6. Sub-components:

| Module | Component | Qty per module |
| --- | --- | --- |
| CMN-VAN | Chassis frame (CHS-1) | 1 |
| CMN-VAN | Body shell (BDY-1) | 1 |
| ENG-DSL | Diesel engine (D-450) | 1 |
| ENG-EL | Battery pack (BAT-80) | 1 |
| TRN-AUT | Automatic gearbox (GBX-A) | 1 |
| TRN-MAN | Manual gearbox (GBX-M) | 1 |
| OPT-CAM | Camera unit (CAM-2) | 1 |

**Calculation.**

| Component | Formula | Planned gross requirement |
| --- | --- | --- |
| CHS-1 | $1.00 \times 1 \times 1{,}000$ | 1,000 |
| BDY-1 | $1.00 \times 1 \times 1{,}000$ | 1,000 |
| D-450 | $0.70 \times 1 \times 1{,}000$ | 700 |
| BAT-80 | $0.30 \times 1 \times 1{,}000$ | 300 |
| GBX-A | $0.55 \times 1 \times 1{,}000$ | 550 |
| GBX-M | $0.45 \times 1 \times 1{,}000$ | 450 |
| CAM-2 | $0.65 \times 1 \times 1{,}000$ | 650 |

**Python implementation**

```python
def explode_super_bill(super_bill, family_forecast):
    """
    super_bill: list of (module, planning_pct, [(component, qty_per_module), ...])
    Returns dict: component -> planned gross requirement.
    """
    requirements = {}
    for module, pct, components in super_bill:
        module_qty = pct * family_forecast
        for comp, qty_per in components:
            requirements[comp] = requirements.get(comp, 0) + module_qty * qty_per
    return requirements

van_x = [
    ("CMN-VAN", 1.00, [("CHS-1", 1), ("BDY-1", 1)]),
    ("ENG-DSL", 0.70, [("D-450", 1)]),
    ("ENG-EL",  0.30, [("BAT-80", 1)]),
    ("TRN-AUT", 0.55, [("GBX-A", 1)]),
    ("TRN-MAN", 0.45, [("GBX-M", 1)]),
    ("OPT-CAM", 0.65, [("CAM-2", 1)]),
]

result = explode_super_bill(van_x, 1000)
for comp, qty in result.items():
    print(f"{comp:8s} {qty:8.1f}")
```

**Output**

```plaintext
CHS-1      1000.0
BDY-1      1000.0
D-450       700.0
BAT-80      300.0
GBX-A       550.0
GBX-M       450.0
CAM-2       650.0
```

### 5. Planning Percentages: Setting and Maintaining

Planning percentages are **forecasts of mix**, and they require ongoing governance.

**Sources of percentage estimates**

- Historical sales mix by option (trailing periods, seasonally adjusted).
- Marketing plans, promotions, and launch of new options.
- Customer segment mix and regional variations.
- Backlog analysis: the option mix of confirmed orders often signals shifts.

**Estimating a percentage from history.**

$$\hat{\pi}_o = \frac{\sum_{t \in W} \text{Units with option } o \text{ in period } t}{\sum_{t \in W} \text{Total family units in period } t}$$

where $W$ is the observation window. Exponential smoothing may be applied to the option share so recent behavior receives more weight:

$$\hat{\pi}_o(t) = \alpha \, \pi^{\text{obs}}_o(t) + (1 - \alpha)\, \hat{\pi}_o(t-1), \quad 0 < \alpha \le 1$$

**Time-phased percentages.** Options may have different percentages in different periods (a new option ramping up, a seasonal option, a phase-out). Many ERP systems support effectivity-dated planning percentages; otherwise separate planning-bill versions are maintained.

**Maintenance discipline**

- Review percentages on a fixed cadence (monthly, in the sales and operations planning cycle).
- Track the **mix forecast error** by option, separate from total-volume error.
- Adjust percentages when actual mix drifts persistently rather than reacting to single-period noise.

### 6. Overplanning and Safety in the Mix

Because the option mix is uncertain, planners often **overplan** the options so that enough material exists if an option sells above its expected share.

**Overplanning rule.** For an exclusive group with expected shares $\pi_o$ (summing to 1), set:

$$\pi'_o = \pi_o \,(1 + \delta_o), \qquad \sum_{o \in g} \pi'_o > 1$$

The planning percentages then sum to more than 100%, so the total planned option material exceeds the family forecast by design.

**Example.** For the engine group, $\pi_{\text{DSL}} = 0.70$, $\pi_{\text{EL}} = 0.30$. If planners apply a 10% cushion to each: $\pi'_{\text{DSL}} = 0.77$, $\pi'_{\text{EL}} = 0.33$, summing to $1.10$. The 1,000-van forecast now plans 770 diesel engines and 330 battery packs, for a total of 1,100 powertrains against 1,000 vans.

**Trade-off.**

| Effect | Consequence |
| --- | --- |
| Higher service level for popular or uncertain options | Yes |
| Lower risk of option shortage delaying final assembly | Yes |
| Excess inventory if the cushion is not consumed | Yes (carrying cost and obsolescence risk) |
| Distortion of cost and capacity plans | Possible if overplanned materials are stocked |

Alternatively, a safety-stock-based approach sizes buffer from mix-forecast variance, for example for an option with mix standard deviation $\sigma_\pi$ over lead time $L$ and family volume $F$:

$$SS_o \approx z \cdot \sigma_{\pi,o} \cdot F \cdot \sqrt{L}$$

where $z$ is the service-level factor (an approximation that assumes independent periods; treat as [Inference] for a specific environment and validate against observed data).

### 7. Two-Level Master Production Schedule and the Final Assembly Schedule

Super bills are the foundation of the **two-level MPS** used in assemble-to-order environments.

**Level 1 (the planning-bill MPS).** The super bill's family is scheduled in the MPS with the family forecast. MRP explodes it to procure and produce common parts and option modules (long-lead items).

**Level 2 (the FAS).** As customer orders arrive with specific configurations, the FAS schedules the *actual* end items. Their requirements are matched against the material planned through the super bill.

**Forecast consumption.** Incoming orders consume the family forecast, so demand is not double-counted:

$$F_{\text{remaining}}(t) = \max\left(0,\; F(t) - \sum \text{Orders}_{\text{family}}(t)\right)$$

and the option-level consumption follows the configuration selected on each order.

```mermaid
flowchart LR
    subgraph L1["Level 1: Planning (forecast-driven)"]
        FC["Family Forecast"] --> SBM["Super Bill MPS"]
        SBM --> MRP1["MRP: common parts and option modules"]
    end
    subgraph L2["Level 2: Final Assembly (order-driven)"]
        CO["Customer Orders (specific configurations)"] --> FAS["Final Assembly Schedule"]
        FAS --> ASM["Assemble configured end items"]
    end
    MRP1 -->|"Stocked common and option modules"| ASM
    CO -.->|"Consumes forecast"| FC
```

**Benefits of the two-level approach**

- Long-lead components and modules are procured from the family forecast.
- The delivery lead time to the customer is only the final-assembly lead time.
- The forecast risk is confined to aggregate volume and option mix rather than each configuration.

### 8. Modular Bills of Material

A **modular bill** organizes the product into interchangeable modules so that the number of items requiring forecasts is the **sum** of module choices, not the **product**:

$$N_{\text{planning items}} = \sum_{g=1}^{G} n_g \quad \text{versus} \quad N_{\text{configs}} = \prod_{g=1}^{G} n_g$$

For the truck example above: $5 + 4 + 6 + 8 + 10 = 33$ planning items instead of $9{,}600$ configurations. This compression is what makes modular BOMs and super bills workable in practice.

**Design principles for modularity**

- Group components into modules that correspond to *independent* customer choices.
- Make modules **interchangeable** at the postponement point so any option combination is buildable.
- Define clear interfaces between modules (mechanical and electrical compatibility) so combinations are valid.
- Model **constraints** (incompatible option pairs) in the configurator or in validation rules, since the planning bill assumes independence.

### 9. Planning Bill Variants and Related Constructs

| Construct | Description | Typical use |
| --- | --- | --- |
| **Super bill** | Family-level planning bill with common parts and percentage-weighted options | ATO families with many options |
| **Modular (option) bill** | BOM of a single option module, buildable or stocked | Building blocks of a super bill |
| **Percentage bill** | Any BOM whose component quantities are planning percentages | Forecasting a mix of alternatives |
| **Pseudo-bill (phantom-like planning item)** | Non-stocked grouping used only for planning | Grouping common parts |
| **Kit / pick-to-order bill** | Physical group of items picked and shipped together | Sales kits (see the Sales BOM) |
| **Configurable BOM (variant BOM)** | BOM generated from selections at order entry | Configure-to-order |
| **Family / product-group BOM** | Aggregate BOM built from an average or representative mix for capacity planning | Rough-cut capacity planning |

**Distinguishing a planning bill from a phantom assembly.** Both are non-stocked structural nodes that MRP explodes through, but they differ in intent:

| Dimension | Phantom Assembly | Planning Bill |
| --- | --- | --- |
| Physically built? | Yes (transient) | No (never buildable) |
| Quantity meaning | Physical usage quantity | Planning percentage or aggregate quantity |
| Purpose | Skip stocking of a real subassembly | Forecast mix and family demand |
| Demand source | Parent's planned order | Family forecast or MPS |
| Appears in shop orders | Components issued to the parent order | Never on a shop order |
| Sum constraints | None | Exclusive groups sum to about 100% |

### 10. Data Model Considerations

```sql
CREATE TABLE bom_header (
    bom_id        BIGINT PRIMARY KEY,
    item_id       VARCHAR(30) NOT NULL,
    bom_class     VARCHAR(10) NOT NULL,   -- 'BUILD' or 'PLANNING'
    planning_type VARCHAR(12),            -- 'SUPERBILL', 'MODULE', 'COMMON'
    status        VARCHAR(12)
);

CREATE TABLE bom_line (
    bom_id            BIGINT REFERENCES bom_header(bom_id),
    line_no           INT,
    component_id      VARCHAR(30) NOT NULL,
    qty_per           NUMERIC(14,5),       -- physical qty or planning pct
    pct_flag          BOOLEAN DEFAULT FALSE, -- TRUE: qty_per is a planning percentage
    option_group      VARCHAR(20),         -- exclusive group identifier
    overplan_pct      NUMERIC(6,3) DEFAULT 0,
    eff_from          DATE,
    eff_to            DATE,
    PRIMARY KEY (bom_id, line_no)
);
```

**Validation query: exclusive groups should sum to about 100%**

```sql
SELECT bom_id, option_group,
       SUM(qty_per) AS pct_total
FROM bom_line
WHERE pct_flag = TRUE
  AND option_group IS NOT NULL
GROUP BY bom_id, option_group
HAVING SUM(qty_per) < 1.0 - 0.0001;   -- flag groups that under-plan (sum < 100%)
```

Overplanned groups (sum above 1.0) are intentional and should be reviewed separately, not flagged as errors.

### 11. Interaction with MRP and Order Promising

- **MRP treats the super bill like a BOM.** The family forecast in the MPS is exploded, with each line multiplied by its planning percentage; the resulting requirements enter normal netting, lot sizing, and lead-time offsetting.
- **Non-buildable flag.** The planning bill item itself receives no planned orders; only its components (common bill and option modules) are planned. This is why planning bills are sometimes called *pseudo-bills*.
- **Available-to-promise (ATP).** Stocked common parts and option modules enable ATP checks at the module level, allowing a promise date to be computed from the availability of the required modules and the final-assembly lead time.
- **Forecast consumption logic.** Rules define whether an order consumes the family forecast, the option-level forecast, or both, and over what time window (backward or forward consumption). Behavior varies by ERP.
- **Pegging.** Requirements generated from a planning bill are pegged to the *forecast* rather than to a customer order; when orders arrive and consume forecast, pegging shifts to the order (see Where-Used Reports and Pegging).
- **Capacity planning.** Rough-cut capacity uses the family forecast and aggregate resource profiles; the planning percentages influence load on option-specific work centers.

### 12. Practical Scenario: Configurable Industrial Compressor

**Situation.** A compressor manufacturer sells a family "CMP-50" with 4 motor sizes, 3 control-panel types, 2 tank capacities, and a set of independent options (dryer, extended warranty kit, remote monitoring). Customers expect delivery within 5 days of order. Component lead times range from 4 to 12 weeks, so material cannot wait for orders. Final assembly takes 3 days.

**Approach.**

1. Define a **super bill** CMP-50 with a common parts bill (frame, compressor block, wiring harness).
2. Create option modules for each motor size, panel type, and tank capacity; assign planning percentages from the trailing 12-month mix.
3. Define independent option kits (dryer, monitoring) with their own take rates.
4. Schedule the family forecast in the level 1 MPS; MRP explodes the super bill, placing purchase and production orders for common and option modules ahead of demand.
5. As customer orders arrive, enter them in the FAS (level 2); each order consumes forecast and pulls the actual modules needed.
6. Monthly, review actual option mix against planning percentages and adjust.

**Numerical illustration.** Family forecast: 400 units per month. Motor mix planning percentages: 7.5 kW 20%, 11 kW 45%, 15 kW 25%, 22 kW 10%.

| Motor | Planning % | Planned demand per month | With 10% overplan |
| --- | --- | --- | --- |
| 7.5 kW | 0.20 | 80 | 88 |
| 11 kW | 0.45 | 180 | 198 |
| 15 kW | 0.25 | 100 | 110 |
| 22 kW | 0.10 | 40 | 44 |
| **Total** | **1.00** | **400** | **440** |

If actual orders in a month show 22 kW motors at 14% (56 units) instead of 10% (40 units), the overplanned buffer of 44 units covers most of the deviation; the residual shortfall of 12 units triggers an expedite or an ATP-driven delay, and the planner adjusts the 22 kW percentage upward if the shift persists.

**Conclusion.** The super bill converts a stable family forecast and a monitored mix into advance material coverage, reducing customer lead time to final assembly while limiting the forecast to aggregate and mix accuracy.

### 13. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Forecast at family and option level improves accuracy through pooling | Mix drift not detected leads to option shortages or excess |
| Long-lead material procured before orders, shortening delivery lead time | Inventory risk if forecast or mix is wrong |
| Fewer planning items than configurations | Independence assumption may hide option correlations |
| Simplified master scheduling (two-level MPS) | Requires disciplined forecast consumption and FAS control |
| Reuse of modules across products | Module design constraints and interface standardization effort |
| Overplanning buffers option uncertainty | Buffer becomes inventory when not consumed |
| Clear separation of planning and buildable structures | Additional master data to maintain and govern |

### 14. Common Pitfalls

- **Treating percentages as static**: not reviewing planning percentages leads to persistent mix error.
- **Exclusive groups that do not sum to 100%** (unintentionally), causing systematic under- or over-planning.
- **Ignoring option correlations**: two options that are frequently ordered together (or never together) violate the independence assumption, so the joint requirement is mis-planned.
- **Buildable and planning bills confused**: producing a planning bill item, or letting it accumulate stock or receive planned orders.
- **Double counting demand**: forecast not consumed by customer orders, so both the family forecast and the actual orders drive requirements.
- **Excessive overplanning** without a review of obsolescence, leaving stranded option inventory.
- **No constraint modeling**: the planning bill allows combinations that cannot be built, leaving material for impossible configurations.
- **Long-lead options not identified**: applying planning bills to short-lead items where make-to-order would avoid inventory risk.
- **Time-phasing neglected**: a single static percentage applied to a period in which an option is launched or discontinued.
- **Costing errors**: including planning-bill percentages in standard cost roll-ups as if they were physical quantities.
- **Weak ownership**: no clear owner (typically product management or demand planning) for percentage maintenance.

**Validation checklist**

1. Every super bill is flagged non-buildable and receives no planned orders on its own header item.
2. Exclusive option groups sum to 100% (or an approved overplan value) for every effective period.
3. Independent options carry percentages between 0 and 1 with documented sources.
4. Every option module referenced by the super bill has a valid, effective build or purchase structure.
5. Forecast consumption rules are defined and tested so orders reduce the correct forecast.
6. Mix forecast error is tracked by option and reviewed on a fixed cadence.
7. The postponement point is documented, and all modules are interchangeable at that point.
8. Costing and reporting exclude planning-bill percentages from physical cost roll-ups unless explicitly intended.

**Key Points**

- A planning bill is a non-buildable BOM used to forecast and plan material by family and option mix; a super bill combines a common parts bill with percentage-weighted option modules.
- Planning percentages convert one family forecast into component requirements: $GR_c(t) = \left[ Q_{c|\text{common}} + \sum_o \pi_o Q_{c|o} \right] F(t)$.
- Forecasting the family and the mix is more accurate than forecasting individual configurations because of statistical pooling, and modular design reduces planning items from a product to a sum.
- The two-level MPS pairs a forecast-driven super bill schedule with an order-driven final assembly schedule, connected by forecast consumption.
- Overplanning and safety stock buffer mix uncertainty at the cost of inventory risk.
- Governance of percentages, exclusive-group validation, and constraint handling determine whether planning bills perform reliably.

**Related Topics**

- Modular BOMs and Product Modularity Design
- Two-Level Master Production Schedule and Final Assembly Schedule
- Assemble-to-Order and Configure-to-Order Strategies
- Forecast Consumption and Demand Management
- Product Configurators and Variant BOMs
- Phantom Assemblies and Blow-Through Logic
- Available-to-Promise (ATP) and Capable-to-Promise (CTP)
- Postponement and Decoupling Point Strategy
- Rough-Cut Capacity Planning with Family Bills
- Sales and Operations Planning (S&OP) and Mix Forecasting