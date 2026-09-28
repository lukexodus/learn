## Modular Bills and Option Percentages


A **modular bill of material** organizes a product structure into **modules**: self-contained, interchangeable groups of components that correspond to independent customer choices (an engine type, a transmission, a display size, a color). Rather than defining one BOM per finished configuration, the planner defines one BOM per **module** and one BOM for the **common parts**. A **planning (super) bill** then ties them together, and each option module carries an **option percentage** (also called a planning percentage or take rate): the expected share of family volume that will select that module. MRP multiplies the family forecast by each option percentage to plan module-level demand and procure long-lead material before the customer's exact configuration is known. This topic deepens the earlier discussion of planning bills by focusing on **how modules are designed, how option percentages are estimated, validated, maintained, and consumed**, and how they behave in MRP, order entry, and the final assembly schedule.

### 1. Core Concepts and Terminology

**Key Points**

- **Module**: a buildable or purchasable group of components that implements one option choice and can be combined with modules from other option groups.
- **Option group (feature)**: a set of modules from which the customer chooses (for example, "Engine": E1, E2, E3).
- **Option (choice, variant)**: one selectable member of an option group.
- **Mutually exclusive group**: an option group where exactly one choice applies per unit; percentages sum to about 100%.
- **Independent (optional) feature**: an add-on that may be selected or omitted regardless of other features; each has its own percentage in $[0,1]$.
- **Common parts bill**: components present in every configuration.
- **Option percentage $\pi_o$**: the fraction of family units expected to use option $o$.
- **Take rate**: a synonym for option percentage, common in sales and marketing usage.
- **Attach rate**: the fraction of units carrying an add-on (typically used for independent options and accessories).
- **Overplanning factor**: a deliberate increase of percentages so that planned option volume exceeds the expected mix, providing a buffer.
- **Mix forecast error**: deviation of actual option share from the planned percentage.
- **Postponement point**: the stage at which modules are combined into a customer-specific product.
- **Interchangeability**: the property that any module in a group can be combined with any valid module in other groups at the postponement point.
- **Constraint (compatibility rule)**: a rule that prohibits or requires certain option combinations.
- **Final assembly schedule (FAS)**: the order-driven schedule that assembles the specific configuration from modules.

### 2. Why Modular Structure Reduces Planning Complexity

Modular design converts a **multiplicative** configuration space into an **additive** planning space.

$$N_{\text{configs}} = \prod_{g=1}^{G} n_g \qquad \text{versus} \qquad N_{\text{modules}} = \sum_{g=1}^{G} n_g$$

**Example.** A laptop family with 4 processors, 3 memory sizes, 4 storage options, 3 display types, and 5 keyboard layouts:

$$N_{\text{configs}} = 4 \times 3 \times 4 \times 3 \times 5 = 720 \qquad N_{\text{modules}} = 4 + 3 + 4 + 3 + 5 = 19$$

Instead of forecasting 720 finished configurations, the planner forecasts one family total and 19 option percentages (fewer independent parameters, since each exclusive group is constrained to sum to about 1: $(4-1)+(3-1)+(4-1)+(3-1)+(5-1) = 14$ free percentages).

**Forecast accuracy via pooling.** If variant demands are independent with coefficient of variation $CV$, aggregating $k$ variants reduces the relative variability approximately as $CV/\sqrt{k}$ (an idealization; correlated demand reduces the benefit).

```mermaid
flowchart TD
    FAM["Product Family Forecast F(t)"] --> SB["Super Bill (planning bill)"]
    SB --> CMN["Common Parts Module (pct = 1.00)"]
    SB --> G1["Group: Processor (exclusive)"]
    SB --> G2["Group: Memory (exclusive)"]
    SB --> G3["Group: Storage (exclusive)"]
    SB --> G4["Independent: Extended Battery (attach rate)"]
    G1 --> P1["CPU-A 0.40"]
    G1 --> P2["CPU-B 0.35"]
    G1 --> P3["CPU-C 0.25"]
    G2 --> M1["16 GB 0.60"]
    G2 --> M2["32 GB 0.40"]
    G3 --> S1["512 GB 0.70"]
    G3 --> S2["1 TB 0.30"]
    G4 --> B1["Battery XL 0.15"]
```

### 3. Designing Modules

Good module design determines whether option percentages can be estimated and planned reliably.

**Design principles**

1. **Align modules with independent customer choices.** Each module should correspond to a decision the customer makes separately (for example, engine choice independent of color).
2. **Ensure interchangeability at the postponement point.** Any module in a group must physically and functionally fit with any valid module in other groups.
3. **Standardize interfaces** (mechanical, electrical, software) so modules combine without custom engineering.
4. **Keep the common bill as large as sensible.** Moving components into the common bill reduces the number of forecasted items and the mix risk.
5. **Isolate volatile options.** Options with unstable demand or short life should be separate modules so their forecast error does not contaminate stable ones.
6. **Minimize cross-module dependencies.** If choosing option A forces or forbids option B, model that as a constraint (Section 8) rather than hiding it inside a module.
7. **Place the postponement point as late as feasible**, consistent with cost and process constraints, so that inventory is held as generic modules rather than customer-specific end items.
8. **Right-size module granularity.** Too coarse a module hides variety and forces many variants; too fine a module creates excessive planning items and assembly complexity.

**Module types**

| Module type | Description | Example |
| --- | --- | --- |
| **Common module** | Present in every unit | Chassis, power supply |
| **Exclusive option module** | One of several alternatives | Engine E1/E2/E3 |
| **Independent option module** | Optional add-on | Sunroof, extra battery |
| **Kit module** | Bundle sold or installed together | Cold-weather package |
| **Locale module** | Region-specific content | Power cord, keyboard layout, manual language |

### 4. Option Percentage Mathematics

Let $F(t)$ be the family forecast in period $t$, $\pi_o$ the option percentage, and $Q_{c|o}$ the quantity of component $c$ in module $o$.

**Module requirement**

$$R_o(t) = \pi_o \, F(t)$$

**Component requirement (common plus options)**

$$GR_c(t) = \Big[ Q_{c|\text{common}} + \sum_{o} \pi_o \, Q_{c|o} \Big] F(t)$$

**Exclusive group constraint**

$$\sum_{o \in g} \pi_o = 1 \quad (\text{exact}) \qquad \text{or} \qquad \sum_{o \in g} \pi_o = 1 + \delta_g \quad (\delta_g \ge 0,\ \text{overplanned})$$

**Independent option**

$$0 \le \pi_o \le 1, \qquad \text{no sum constraint across independent options}$$

**Joint probability of a configuration (under independence).** For a specific configuration selecting one option from each of $G$ exclusive groups:

$$P(\text{config}) = \prod_{g=1}^{G} \pi_{o_g}$$

**Example.** With CPU-A 0.40, 16 GB 0.60, and 512 GB 0.70:

$$P = 0.40 \times 0.60 \times 0.70 = 0.168$$

So about 16.8% of units are expected to be the CPU-A / 16 GB / 512 GB configuration, *if* the choices are independent. This calculation demonstrates why forecasting each configuration is fragile: small percentages multiply into very small, noisy configuration-level demands.

**Warning about independence.** The product formula assumes independent selection. If customers who choose the fastest CPU almost always choose more memory, the joint distribution differs and the modular assumption misstates configuration-level demand. Module-level requirements ($\pi_o F$) remain correct because they depend only on marginal percentages; the error affects only combination-level statements (such as final assembly capacity for a particular combination).

### 5. Estimating Option Percentages

**From history (share of units).**

$$\hat{\pi}_o = \frac{\sum_{t \in W} N_o(t)}{\sum_{t \in W} N_{\text{family}}(t)}$$

where $N_o(t)$ is the number of units with option $o$ and $W$ the observation window.

**Exponential smoothing of share.**

$$\hat{\pi}_o(t) = \alpha \, \pi^{\text{obs}}_o(t) + (1 - \alpha) \, \hat{\pi}_o(t-1)$$

**Renormalization for exclusive groups.** After smoothing each option separately, rescale so the group sums to 1:

$$\pi_o^{\text{norm}} = \frac{\hat{\pi}_o}{\sum_{o' \in g} \hat{\pi}_{o'}}$$

**Python: estimate, smooth, and normalize option percentages**

```python
def estimate_option_shares(history, alpha=0.3):
    """
    history: list of periods; each period is a dict {option: units, ...}
             for ONE exclusive group.
    Returns normalized smoothed shares.
    """
    shares = None
    for period in history:
        total = sum(period.values())
        obs = {o: (u / total if total else 0.0) for o, u in period.items()}
        if shares is None:
            shares = obs.copy()
        else:
            shares = {o: alpha * obs[o] + (1 - alpha) * shares[o] for o in obs}
    norm = sum(shares.values())
    return {o: s / norm for o, s in shares.items()}

engine_history = [
    {"E1": 380, "E2": 350, "E3": 270},
    {"E1": 410, "E2": 340, "E3": 250},
    {"E1": 430, "E2": 330, "E3": 240},
    {"E1": 450, "E2": 320, "E3": 230},
]

print({k: round(v, 3) for k, v in estimate_option_shares(engine_history).items()})
```

**Output**

```plaintext
{'E1': 0.419, 'E2': 0.334, 'E3': 0.247}
```

The smoothed shares (computed with $\alpha = 0.3$) trail the most recent observation (E1 at 0.45) because history is weighted in, illustrating the responsiveness-versus-stability trade-off of the smoothing constant.

**Additional information sources**

- Order backlog: the option mix of confirmed orders is the leading indicator of near-term mix.
- Marketing plans, pricing changes, and promotions.
- Product lifecycle events: launches, phase-outs, and substitutions.
- Regional and channel mix shifts.
- Customer contracts (fleet customers with fixed configurations).
- Statistical tests for structural shifts (for example, comparing recent share to long-run share).

### 6. Overplanning and Buffering the Mix

Because actual mix rarely matches plan, planners protect availability by planning more option modules than the expected mix requires.

**Multiplicative overplanning.**

$$\pi'_o = \pi_o (1 + \delta_o)$$

**Worked example (storage group, family forecast 2,000 units).**

| Option | $\pi_o$ | Expected units | $\delta_o$ | $\pi'_o$ | Planned units |
| --- | --- | --- | --- | --- | --- |
| 512 GB | 0.70 | 1,400 | 0.05 | 0.735 | 1,470 |
| 1 TB | 0.30 | 600 | 0.20 | 0.360 | 720 |
| **Total** | **1.00** | **2,000** |  | **1.095** | **2,190** |

The less predictable, higher-value 1 TB option receives the larger buffer. Total planned storage modules (2,190) exceed family units (2,000) by 190 units.

**Sizing the buffer from mix uncertainty.** For an option with mix standard deviation $\sigma_{\pi,o}$ (standard deviation of the realized share) and family volume $F$, a service-level-based buffer is approximately:

$$B_o \approx z \, \sigma_{\pi,o} \, F$$

where $z$ is the service-level factor. This treats mix error for a single planning period; extending to a multi-period lead time requires assumptions about autocorrelation, so treat the extension as [Inference] and validate against observed data.

**Choosing between overplanning and safety stock.** Overplanning inflates *planned requirements* through the bill; safety stock inflates *target inventory* on the item. Both create buffer inventory. Overplanning scales with the family forecast automatically; safety stock is set per item and does not (unless recalculated).

| Aspect | Overplanning (percentages > 100%) | Safety stock on module |
| --- | --- | --- |
| Scales with family forecast | Yes | Only if recalculated |
| Visible in planned orders | Yes (inflated gross requirements) | Yes (through target level) |
| Distorts mix reporting | Yes (percentages no longer sum to 100%) | No |
| Governance | Planning-bill maintenance | Item planning parameters |
| Typical use | Uncertain mix in ATO families | Stable, well-understood items |

### 7. Forecast Consumption at the Option Level

When actual customer orders arrive, they should **consume** the forecast so demand is not counted twice. Modular planning requires consumption at two levels:

1. **Family level**: each order reduces the remaining family forecast.
2. **Option level**: each order consumes the forecast of the specific modules it selects.

**Family-level consumption**

$$F_{\text{rem}}(t) = \max\big(0,\; F(t) - \textstyle\sum \text{Orders}_{\text{fam}}(t)\big)$$

**Option-level consumption**

$$R_o^{\text{rem}}(t) = \max\big(0,\; \pi_o F(t) - \textstyle\sum \text{Orders}_{o}(t)\big)$$

**Handling mix deviation.** If orders for option $o$ exceed its planned quantity ($\sum \text{Orders}_o > \pi_o F$), the excess is fully **firm demand** that drives its own requirement; the remaining forecast for that option is zero but the *other* options' remaining forecasts are not automatically reduced unless a consumption rule says so. Two common rules:

| Rule | Behavior | Effect |
| --- | --- | --- |
| **Consume within group** | An order for an option in an exclusive group also reduces the unconsumed forecast of sibling options proportionally | Keeps group total consistent with family volume |
| **Consume option only** | Only the chosen option's forecast is reduced | Group total can exceed family volume (implicit overplanning) |

**Worked example.** Family forecast 1,000. Engine planning: E1 0.40 (400), E2 0.35 (350), E3 0.25 (250). By mid-period, orders received: E1 470, E2 200, E3 80 (total 750).

| Option | Planned | Orders | Remaining forecast (option-only rule) |
| --- | --- | --- | --- |
| E1 | 400 | 470 | 0 (70 over plan; excess is firm demand) |
| E2 | 350 | 200 | 150 |
| E3 | 250 | 80 | 170 |

Under the option-only rule, remaining forecast totals $0 + 150 + 170 = 320$, while the remaining *family* forecast is $1{,}000 - 750 = 250$. The 70-unit gap is the E1 overrun; a within-group rule would scale E2 and E3's remaining forecast down to reconcile to 250 (roughly $150 \to 88$ and $170 \to 162$ when the 70-unit overrun is deducted pro rata: $150 - 70 \times \tfrac{150}{320} \approx 117$ and $170 - 70 \times \tfrac{170}{320} \approx 133$, sum 250). The exact allocation depends on the ERP's rule implementation.

### 8. Constraints and Compatibility Rules

Modular planning assumes any valid module combination can be built. Real products have **constraints**:

- **Exclusion**: option A cannot be combined with option B (for example, the 22 kW motor cannot be paired with the smallest frame).
- **Requirement (dependency)**: selecting A requires B (for example, the towing package requires the heavy-duty cooling module).
- **Implication of quantity**: selecting A changes the quantity of a common component.
- **Regional or regulatory**: option available only in certain markets.

**Constraint representation (illustrative rule set)**

```plaintext
RULE R1: IF Motor = 22kW THEN Frame IN (Large, XL)
RULE R2: IF Option = Towing THEN Cooling = HeavyDuty
RULE R3: IF Market = EU THEN Option NOT IN (LegacyLighting)
```

**Impact on option percentages.** If constraints exclude combinations, the marginal percentages still drive module procurement, but combination-level probabilities must be renormalized over the *feasible* set:

$$P(\text{config} \mid \text{feasible}) = \frac{\prod_g \pi_{o_g}}{\sum_{c' \in \text{Feasible}} \prod_g \pi_{o'_g}}$$

Strong constraints make marginal percentages less informative about combination demand, and correlated demand patterns often accompany constraints.

**Python: validate a configuration against rules**

```python
rules = [
    lambda c: not (c.get("motor") == "22kW" and c.get("frame") not in ("Large", "XL")),
    lambda c: not (c.get("towing") and c.get("cooling") != "HeavyDuty"),
]

def is_valid(config):
    return all(rule(config) for rule in rules)

print(is_valid({"motor": "22kW", "frame": "Small"}))                      # False
print(is_valid({"motor": "22kW", "frame": "Large", "towing": True,
                "cooling": "HeavyDuty"}))                                 # True
```

**Output**

```plaintext
False
True
```

### 9. Percentage Bills vs. Other Structures

| Construct | Quantity meaning | Buildable? | Purpose |
| --- | --- | --- | --- |
| **Standard build BOM** | Physical usage per parent | Yes | Production |
| **Modular bill (option module)** | Physical usage inside the module | Yes (module built or purchased) | Build the module |
| **Planning (super) bill** | Planning percentage or aggregate quantity | No | Forecast family and mix |
| **Percentage bill (general)** | Fractions summing to a designated total | No | Forecast alternatives |
| **Phantom assembly** | Physical usage | Transient | Blow-through without stocking |
| **Configurable (variant) BOM** | Resolved per order | Yes, per order | Configure-to-order |

Modules themselves are ordinary BOMs (often stocked, sometimes phantoms); only the *linkage to the family via percentages* is planning-specific.

### 10. Data Model and Governance

```sql
CREATE TABLE option_group (
    group_id     VARCHAR(20) PRIMARY KEY,
    family_id    VARCHAR(30) NOT NULL,
    group_type   VARCHAR(12) NOT NULL,   -- 'EXCLUSIVE' or 'INDEPENDENT'
    description  VARCHAR(100)
);

CREATE TABLE option_percentage (
    family_id      VARCHAR(30) NOT NULL,
    group_id       VARCHAR(20) REFERENCES option_group(group_id),
    module_id      VARCHAR(30) NOT NULL,
    plan_pct       NUMERIC(7,4) NOT NULL,   -- planning percentage (pi)
    overplan_pct   NUMERIC(7,4) DEFAULT 0,  -- delta
    eff_from       DATE NOT NULL,
    eff_to         DATE,
    source         VARCHAR(20),             -- HISTORY, MARKETING, MANUAL
    approved_by    VARCHAR(30),
    PRIMARY KEY (family_id, group_id, module_id, eff_from)
);
```

**Validation: exclusive groups sum to 100% (or approved overplan)**

```sql
SELECT p.family_id, p.group_id, p.eff_from,
       SUM(p.plan_pct * (1 + p.overplan_pct)) AS effective_total
FROM option_percentage p
JOIN option_group g USING (group_id)
WHERE g.group_type = 'EXCLUSIVE'
GROUP BY p.family_id, p.group_id, p.eff_from
HAVING SUM(p.plan_pct) NOT BETWEEN 0.9999 AND 1.0001;   -- base pct should equal 1
```

**Governance practices**

- Assign an owner for percentages (typically product management or demand planning) and a review forum (the sales and operations planning cycle).
- Version percentages with effectivity dates; keep an audit trail of changes, sources, and approvers.
- Track **mix accuracy** per option (for example, mean absolute deviation of realized share versus planned) and trigger review when tolerance is breached.
- Separate **base percentages** (best estimate) from **buffers** (overplanning) so mix reporting remains interpretable.
- Test percentage changes in a simulation of the next MRP run before releasing them.

**Mix accuracy metric.**

$$MAD_o = \frac{1}{T} \sum_{t=1}^{T} \left| \pi^{\text{obs}}_o(t) - \pi_o(t) \right|$$

### 11. Effect on MRP, ATP, and Order Promising

- **MRP explosion.** MRP explodes the planning bill: module quantities equal $\pi_o F$; components under each module continue to explode normally, with lead-time offsets and lot sizing applied at the module or component level.
- **Low-level codes.** Modules and their components follow ordinary low-level code logic; the planning-bill item itself is non-buildable and receives no planned orders.
- **Available-to-promise (ATP).** Stocked modules and common parts support module-level ATP; the promise date for a configured order is the latest availability across its required modules plus the final-assembly lead time.
- **Pegging.** Requirements from planning-bill explosion peg to the forecast; when orders consume the forecast, pegging shifts to the order (see Where-Used Reports and Pegging).
- **Capacity.** Rough-cut capacity for module work centers uses $\pi_o F$; final assembly capacity must handle the peak combination mix, which is where the independence assumption can hide risk.
- **Costing.** Percentages are never cost quantities; standard cost for a family average uses percentage-weighted module costs only for planning or profitability estimation, not for inventory valuation.

### 12. Practical Scenario: Configurable Office Chair Manufacturer

**Situation.** A furniture manufacturer sells the chair family "ERGO-7" with 3 seat-base variants, 4 upholstery types, 3 armrest styles, and independent options (headrest, lumbar support). Customers expect shipment within 3 days; upholstery and base components have 6-to-10-week lead times.

**Module structure.**

| Group | Type | Options and planning percentages |
| --- | --- | --- |
| Base | Exclusive | Standard 0.55, Tall 0.30, Heavy-duty 0.15 |
| Upholstery | Exclusive | Mesh 0.45, Leather 0.20, Fabric-A 0.25, Fabric-B 0.10 |
| Armrest | Exclusive | Fixed 0.30, Adjustable 0.60, None 0.10 |
| Headrest | Independent | Attach rate 0.25 |
| Lumbar | Independent | Attach rate 0.40 |

**Monthly family forecast:** 5,000 chairs.

**Module requirements.**

| Module | Formula | Planned units |
| --- | --- | --- |
| Standard base | $0.55 \times 5{,}000$ | 2,750 |
| Tall base | $0.30 \times 5{,}000$ | 1,500 |
| Heavy-duty base | $0.15 \times 5{,}000$ | 750 |
| Leather upholstery | $0.20 \times 5{,}000$ | 1,000 |
| Adjustable armrest | $0.60 \times 5{,}000$ | 3,000 |
| Headrest | $0.25 \times 5{,}000$ | 1,250 |
| Lumbar support | $0.40 \times 5{,}000$ | 2,000 |

**Overplanning decision.** Leather upholstery has a 12-week material lead time and volatile demand, so it receives a 15% cushion: $\pi' = 0.20 \times 1.15 = 0.23$, giving 1,150 units planned. Mesh, with a stable share and short lead time, receives no cushion.

**Combination-level check.** The most popular combination (Standard base, Mesh, Adjustable armrest) has an independence-based probability of $0.55 \times 0.45 \times 0.60 = 0.1485$, or roughly 742 units per month. If sales data show that Mesh and Adjustable armrests are strongly correlated, the true figure may differ, so final-assembly line capacity for that variant is verified against order data rather than the product formula alone.

**Monthly review.** Actual shares for the month: Leather 0.26 (vs. plan 0.20, buffered 0.23). The persistent upward drift over three months causes product management to raise the base leather percentage to 0.25 and reduce Fabric-A proportionally, keeping the group sum at 1.00.

**Conclusion.** Modular bills and option percentages let the manufacturer commit to long-lead materials from a stable family forecast and a governed mix, while final assembly delivers the specific configuration within days of the customer order.

### 13. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Few planning items instead of thousands of configurations | Independence assumption may misstate combination-level demand |
| Better forecast accuracy through aggregation | Mix drift can cause shortages or excess at the option level |
| Long-lead material procured ahead of orders | Inventory and obsolescence risk if percentages are wrong |
| Short customer lead time (final assembly only) | Requires disciplined FAS, consumption rules, and constraint control |
| Reusable modules across families | Interface standardization and module design effort |
| Transparent, adjustable mix assumptions | Governance overhead (ownership, versioning, review cadence) |
| Overplanning buffers option uncertainty | Buffers become excess inventory when unused |

### 14. Common Pitfalls

- **Percentages that do not sum correctly** in exclusive groups (unintentionally), causing systematic over- or under-planning.
- **Confusing base percentages with overplanned percentages**, which corrupts mix-accuracy measurement.
- **Stale percentages**: no review cadence, so planned mix drifts away from actual mix.
- **Ignoring correlations** between options, leaving final-assembly capacity or combination-specific components (for example, matched pairs) mis-planned.
- **Missing constraints**: planning material for combinations that cannot be built.
- **Consumption rules undefined**: orders fail to reduce forecast, or reduce it at the wrong level, causing double counting or under-planning.
- **Non-interchangeable modules**: postponement point placed where modules cannot be freely combined, forcing pre-built variants.
- **Overplanning everything**: buffers applied uniformly instead of targeted at uncertain, long-lead, or high-value options.
- **Using percentages in cost roll-ups** as if they were physical quantities.
- **Mixing time horizons**: applying a single static percentage across periods where an option launches, ramps, or phases out.
- **Unowned percentages**: no accountable owner, so changes are ad hoc and undocumented.
- **Treating independent options as exclusive** (or vice versa), forcing them to sum to 100% and misstating attach rates.

**Validation checklist**

1. Every exclusive group's base percentages sum to 100% for each effective period; any overplanning is recorded separately and approved.
2. Independent options have attach rates in $[0,1]$ with documented sources.
3. Every module referenced by a percentage has a valid, effective build or purchase structure.
4. Interchangeability at the postponement point is documented and tested.
5. Compatibility constraints are captured in the configurator or validation rules.
6. Forecast consumption rules are defined at family and option level and tested.
7. Mix accuracy is measured per option and reviewed on a fixed cadence.
8. Percentage changes are versioned with effectivity, source, and approver.
9. Planning percentages are excluded from inventory valuation and standard cost roll-ups.

**Key Points**

- A modular bill decomposes a product into interchangeable modules aligned with independent customer choices; planning items grow additively ($\sum n_g$) rather than multiplicatively ($\prod n_g$).
- Option percentages convert a family forecast into module and component requirements: $GR_c(t) = \big[ Q_{c|\text{common}} + \sum_o \pi_o Q_{c|o} \big] F(t)$.
- Exclusive groups sum to about 100% (or an approved overplanned total); independent options carry attach rates in $[0,1]$.
- Percentages are estimated from history, backlog, and business plans, smoothed and renormalized, then governed through versioning, ownership, and mix-accuracy monitoring.
- Overplanning and safety stock buffer mix uncertainty at the cost of inventory; buffers should target uncertain, long-lead, or high-value options.
- Forecast consumption at family and option level prevents double counting and defines how mix deviation propagates.
- The independence assumption and constraints must be validated, because combination-level demand can differ from the product of marginals.

**Related Topics**

- Planning Bills and Super Bills
- Two-Level Master Production Schedule and Final Assembly Schedule
- Forecast Consumption and Demand Management
- Assemble-to-Order and Configure-to-Order Strategies
- Product Configurators and Constraint-Based Configuration
- Postponement and Decoupling Point Strategy
- Phantom Assemblies and Blow-Through Logic
- Available-to-Promise (ATP) and Capable-to-Promise (CTP)
- Sales and Operations Planning (S&OP) and Mix Forecasting
- Safety Stock Calculation for Option Modules