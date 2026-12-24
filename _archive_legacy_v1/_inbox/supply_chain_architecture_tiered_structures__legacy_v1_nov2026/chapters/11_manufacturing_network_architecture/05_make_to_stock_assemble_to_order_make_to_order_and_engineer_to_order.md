## Make to Stock, Assemble to Order, Make to Order and Engineer to Order


### Overview

Make to Stock (MTS), Assemble to Order (ATO), Make to Order (MTO) and Engineer to Order (ETO) are four order-fulfillment (production) strategies. Each answers one question: **how far down the value chain does production proceed on a forecast, and at what point does a committed customer order take over?**

That boundary is the **Customer Order Decoupling Point (CODP)**, also called the order penetration point or push-pull boundary. Upstream of the CODP, activities are planned from forecasts and held as inventory (speculative, "push"). Downstream of the CODP, activities are triggered by actual customer orders ("pull").

The choice of strategy drives manufacturing network architecture: plant footprint, where inventory is positioned, how many supplier tiers are involved and how they are integrated, which planning systems are needed, and how engineering capacity is organized.

**Key Points**

- The four strategies are positions along a continuum, not isolated categories. Real portfolios usually mix them by product family or by SKU segment.
- Moving the CODP **upstream** shortens inventory exposure and raises customization potential, but lengthens customer delivery lead time.
- Moving the CODP **downstream** shortens delivery lead time, but raises forecast risk, inventory investment and obsolescence exposure.
- The right CODP is the most upstream position that still satisfies the customer's tolerable lead time while supporting the required level of customization.

### The Customer Order Decoupling Point

Refresher: the CODP is the stage in the value chain (design, procurement, fabrication, assembly, delivery) where a specific customer order first affects the production flow. Everything before it is built to forecast; everything after it is built to a confirmed order.

(Direct links between CODP position and delivery lead time are developed in the formulas section.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 380" width="830" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="830" height="380" fill="#ffffff" />
<text x="415" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Customer Order Decoupling Point by Strategy (svg_diagram)</text>

<text x="240" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Design</text>

<text x="364" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Procure</text>

<text x="488" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Fabricate</text>

<text x="612" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Assemble</text>

<text x="736" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="`#222222`">Deliver</text>

<text x="10" y="107" font-size="13" font-weight="bold" fill="`#222222`">MTS</text>

<rect x="180" y="80" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="304" y="80" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="428" y="80" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="552" y="80" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="676" y="80" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<text x="240" y="107" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="364" y="107" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="488" y="107" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="612" y="107" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="736" y="107" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<line x1="674" y1="74" x2="674" y2="130" stroke="`#c0392b`" stroke-width="3" stroke-dasharray="6,3" />

<text x="10" y="167" font-size="13" font-weight="bold" fill="`#222222`">ATO</text>

<rect x="180" y="140" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="304" y="140" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="428" y="140" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="552" y="140" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="676" y="140" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<text x="240" y="167" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="364" y="167" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="488" y="167" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="612" y="167" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="736" y="167" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<line x1="550" y1="134" x2="550" y2="190" stroke="`#c0392b`" stroke-width="3" stroke-dasharray="6,3" />

<text x="10" y="227" font-size="13" font-weight="bold" fill="`#222222`">MTO</text>

<rect x="180" y="200" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="304" y="200" width="120" height="44" rx="4" fill="`#bcd9f5`" stroke="`#555555`" />

<rect x="428" y="200" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="552" y="200" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="676" y="200" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<text x="240" y="227" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="364" y="227" text-anchor="middle" font-size="12" fill="`#222222`">forecast</text>

<text x="488" y="227" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="612" y="227" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="736" y="227" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<line x1="426" y1="194" x2="426" y2="250" stroke="`#c0392b`" stroke-width="3" stroke-dasharray="6,3" />

<text x="10" y="287" font-size="13" font-weight="bold" fill="`#222222`">ETO</text>

<rect x="180" y="260" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="304" y="260" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="428" y="260" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="552" y="260" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<rect x="676" y="260" width="120" height="44" rx="4" fill="`#f9d3a3`" stroke="`#555555`" />

<text x="240" y="287" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="364" y="287" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="488" y="287" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="612" y="287" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<text x="736" y="287" text-anchor="middle" font-size="12" fill="`#222222`">order</text>

<line x1="178" y1="254" x2="178" y2="310" stroke="`#c0392b`" stroke-width="3" stroke-dasharray="6,3" />

<rect x="180" y="334" width="22" height="16" fill="#bcd9f5" stroke="#555555" />
<text x="208" y="347" font-size="12" fill="#222222">Forecast-driven (speculative)</text>
<rect x="400" y="334" width="22" height="16" fill="#f9d3a3" stroke="#555555" />
<text x="428" y="347" font-size="12" fill="#222222">Order-driven (customer-committed)</text>
<line x1="660" y1="332" x2="660" y2="352" stroke="#c0392b" stroke-width="3" stroke-dasharray="6,3" />
<text x="670" y="347" font-size="12" fill="#222222">CODP</text>
</svg>

In the diagram, "Design" for MTS, ATO and MTO denotes the already-completed standard product or platform design. Only ETO treats design itself as order-driven.

### Strategy Definitions

#### Make to Stock (MTS)

Finished goods are produced against a forecast and held in inventory (plants, regional distribution centers, or retail locations). Customer orders are filled from stock.

- **CODP:** at finished-goods inventory (or at the final shipment step).
- **Planning driver:** demand forecast, then Master Production Schedule (MPS), then Material Requirements Planning (MRP), plus Distribution Requirements Planning (DRP) for multi-echelon stock.
- **BOM:** one standard Bill of Materials (BOM) per finished SKU.
- **Typical products:** high-volume, standardized, predictable-demand goods such as packaged consumer goods, commodity chemicals, standard fasteners and many consumer electronics models.
- **Network pattern:** focused, scale-oriented plants; multi-echelon distribution (central DC to regional DC to local stock); long production runs; supplier contracts based on forecast and blanket purchase orders.

**Strengths**

- Fastest customer delivery lead time (often immediate).
- Economies of scale through long runs and level loading.
- Stable capacity utilization and predictable supplier schedules.

**Limitations**

- Forecast error translates directly into stock-outs or excess inventory.
- Obsolescence and markdown risk, especially for short life-cycle products.
- Limited customization: each variant multiplies SKUs and safety stock.
- Susceptible to demand-signal distortion (the bullwhip effect) across tiers.

#### Assemble to Order (ATO)

Components and subassemblies (modules) are produced or purchased to forecast and stocked. Final assembly, configuration, packaging or labeling starts only when a customer order arrives. ATO is closely related to Configure to Order (CTO), where customers select from a defined set of options.

- **CODP:** at the module/component inventory, just before final assembly.
- **Planning driver:** two-level planning. Forecasts drive modules and options; actual orders drive the Final Assembly Schedule (FAS).
- **BOM:** modular BOM or planning BOM with option percentages (for example, 60 percent of units use option A).
- **Typical products:** configurable computers, modular furniture, configurable industrial equipment, automotive derivatives built from shared platforms [commonly cited examples; practice varies by company].
- **Network pattern:** upstream module plants or supplier hubs, plus final-assembly sites located near markets (a form of postponement). Tier-1 suppliers often deliver modules into the assembly site on a just-in-time or just-in-sequence basis.

**Strengths**

- Offers high variety while holding inventory only at the module level.
- Risk pooling: module demand aggregated across many end-item variants is statistically easier to forecast.
- Short delivery lead time (only final assembly and shipping remain).

**Limitations**

- Requires modular product design and component commonality.
- Component shortages halt all orders that depend on them.
- Planning complexity: option-percentage forecasts, available-to-promise logic and mix management.
- Customization is limited to the option set.

#### Make to Order (MTO)

Production of the finished item starts only after a customer order is received. The product design is standard or stable, but the specific item (quantity, dimensions, finish, schedule) is order-specific. Raw materials and common components may be stocked on forecast; fabrication and assembly are order-driven.

- **CODP:** at raw material or purchased-component inventory (fabrication starts on order). A stricter variant, Purchase to Order or Buy to Order, places the CODP at procurement.
- **Planning driver:** customer orders and backlog; order-driven MRP; finite-capacity scheduling; order promising using Capable-to-Promise (CTP).
- **BOM:** standard BOM plus order-specific variants (configured or generated per order).
- **Typical products:** custom-cut metal parts, made-to-measure furniture, specialized industrial components, many B2B capital components [commonly cited examples].
- **Network pattern:** flexible, job-shop or cell-based plants; strategic raw-material buffers; supplier agreements with capacity reservations and short replenishment lead times; shorter transportation chains for responsiveness.

**Strengths**

- Little or no finished-goods inventory and low obsolescence risk.
- High product fit to customer requirements.
- Demand signals are real orders, not forecasts.

**Limitations**

- Longer and more variable delivery lead times.
- Capacity peaks and valleys; utilization is harder to level.
- Higher unit costs from smaller batches and more setups.
- Requires accurate lead-time quoting and order-promising discipline.

#### Engineer to Order (ETO)

Each customer order requires new or substantially modified engineering design before procurement and production. Products are often one-off or low-volume, project-based and tailored to site or specification.

- **CODP:** at the design stage.
- **Planning driver:** project management; Work Breakdown Structure (WBS); stage-gate milestones; critical path scheduling; long-lead item procurement.
- **BOM:** an Engineering BOM (EBOM) is created per project, then converted to a Manufacturing BOM (MBOM) as design matures. Product Lifecycle Management (PLM) systems manage revisions.
- **Typical products:** ships, power-generation equipment, large process plant equipment, bespoke production lines, specialized infrastructure components [commonly cited examples].
- **Network pattern:** engineering centers combined with fabrication and assembly sites; a specialized, often partnership-based supplier base; modular fabrication with site installation; strong early supplier involvement in design.

**Strengths**

- Maximum customization and ability to win unique, high-value contracts.
- Minimal finished-goods and speculative inventory.
- Premium pricing potential.

**Limitations**

- Longest lead times and the greatest schedule and cost uncertainty.
- Design change risk and scope creep; heavy configuration-management burden.
- Limited repeatability and learning-curve benefits.
- Cash-flow exposure: costs are incurred well before final delivery (milestone billing mitigates this).

### Comparison Summary

| Attribute | MTS | ATO | MTO | ETO |
| --- | --- | --- | --- | --- |
| CODP location | Finished goods | Modules/components | Raw materials/standard parts | Design |
| Demand driver | Forecast | Forecast (modules), orders (final assembly) | Customer orders | Customer orders and project contracts |
| Inventory held | Finished goods | Modules and components | Raw materials, common parts | Minimal; long-lead items per project |
| Delivery lead time | Shortest | Short | Medium to long | Longest |
| Product variety | Low (fixed SKUs) | High (combinatorial) | High (parametric) | Unlimited (unique) |
| Customization depth | None | Configuration | Specification/dimension | Design |
| Typical volume | High | Medium to high | Low to medium | Very low (one-off) |
| Forecast dependence | Very high | Moderate | Low | Very low |
| Core planning artifacts | MPS, MRP, DRP | Planning BOM, FAS, ATP | Backlog, CTP, finite scheduling | WBS, PLM, project schedule |
| Primary risk | Obsolescence, stock-outs | Component shortages, option-mix error | Capacity and lead-time variability | Cost/schedule overrun, design change |
| Key enabling systems | APS, DRP, S&OP | CPQ, APS, MES | CPQ, APS, MES | PLM, ERP project module |

### Delivery Lead Time as a Function of CODP

Let the stages of the value chain be indexed $s \in \{design, procure, fabricate, assemble, ship\}$ with stage lead times $L_s$. If the CODP is placed at stage $k$ (the first order-driven stage), the customer-visible delivery lead time is:

$$L_{delivery}(k) = \sum_{s \ge k} L_s$$

The CODP selection rule is: choose the most upstream $k$ such that

$$L_{delivery}(k) \le L_{customer}$$

where $L_{customer}$ is the lead time the customer tolerates, subject to the CODP lying at or upstream of the stage where customer-specific input enters the product.

**Example**

A configurable product family has stage lead times (days): design 120, procure 21, fabricate 7, assemble 3, ship 4.

| CODP placed at | Strategy | $L_{delivery}$ (days) |
| --- | --- | --- |
| Design | ETO | 155 |
| Procure | MTO (purchase to order) | 35 |
| Fabricate | MTO (materials stocked) | 14 |
| Assemble | ATO | 7 |
| Ship | MTS (central stock) | 4 |
| Local stock | MTS (forward-deployed) | 0 |

If the customer tolerates 7 days and wants configuration, the most upstream feasible position is the assembly stage, which means ATO.

### Strategy Selection Framework

Selection depends on four main factors:

- **Customer tolerance time:** how long the customer will wait.
- **Customization depth:** the stage at which customer-specific input must enter.
- **Demand volume and variability:** often expressed as the coefficient of variation $CV = \sigma / \mu$.
- **Economics:** setup costs, holding costs, product value density, obsolescence rate and capacity flexibility.

```mermaid
flowchart TD
    A["Define product family and customer tolerance lead time"] --> B{"Unique design engineering per order?"}
    B -- "Yes" --> ETO["Engineer to Order"]
    B -- "No" --> C{"Customer-specific fabrication to spec?"}
    C -- "Yes" --> D{"Tolerance covers fabricate-to-deliver lead time?"}
    D -- "Yes" --> MTO["Make to Order"]
    D -- "No" --> D2["Stock semi-finished goods or raw material; re-evaluate lead times"]
    C -- "No" --> E{"Configurable from standard modules?"}
    E -- "Yes" --> F{"Tolerance covers assemble-to-deliver lead time?"}
    F -- "Yes" --> ATO["Assemble to Order"]
    F -- "No" --> F2["Stock finished goods for top variants, ATO for the tail"]
    E -- "No" --> MTS["Make to Stock"]
```

#### Portfolio Segmentation by Volume and Variability

Large portfolios are usually segmented rather than assigned one strategy:

| Segment | Volume | Demand variability ($CV$) | Typical strategy |
| --- | --- | --- | --- |
| Runners | High | Low | MTS with level scheduling |
| Volatile bestsellers | High | High | MTS with buffer, or ATO via postponement |
| Slow stable items | Low | Low | MTS with consolidated stock, or MTO with stocked materials |
| Tail and specials | Low | High | MTO or ETO |

[Inference] Segmentation thresholds (for example, $CV < 0.5$ as "low") vary by industry and should be calibrated against the company's own demand history and service targets.

### Quantitative Foundations

#### Safety Stock and Risk Pooling (MTS versus ATO)

For demand per period with standard deviation $\sigma_d$, replenishment lead time $L$ (in periods), and service factor $z$, safety stock under independent, normally distributed demand is:

$$SS = z \cdot \sigma_d \cdot \sqrt{L}$$

If a stocked module is shared by $n$ end-item variants with independent, identically distributed demand, pooled demand has standard deviation $\sigma_d\sqrt{n}$, whereas holding stock for each variant separately costs $n \cdot z \sigma_d \sqrt{L}$. The ratio of total safety stock is:

$$\frac{SS_{pooled}}{SS_{separate}} = \frac{1}{\sqrt{n}}$$

When demands are correlated, the benefit shrinks; with perfect positive correlation there is no pooling gain.

**Example**

Twelve product variants each have weekly demand with $\sigma_d = 40$ units, lead time $L = 3$ weeks, target 95 percent cycle service ($z = 1.645$).

```python
import math

z = 1.645
sigma_weekly = 40
lead_time_weeks = 3
n_variants = 12

ss_variant = z * sigma_weekly * math.sqrt(lead_time_weeks)
ss_mts_total = n_variants * ss_variant

sigma_pooled = sigma_weekly * math.sqrt(n_variants)
ss_ato_module = z * sigma_pooled * math.sqrt(lead_time_weeks)

print(f"MTS safety stock per variant: {ss_variant:.1f}")
print(f"MTS total ({n_variants} variants): {ss_mts_total:.1f}")
print(f"ATO pooled module safety stock: {ss_ato_module:.1f}")
print(f"Reduction: {(1 - ss_ato_module / ss_mts_total) * 100:.1f}%")
```

**Output**

```plaintext
MTS safety stock per variant: 114.0
MTS total (12 variants): 1367.6
ATO pooled module safety stock: 394.8
Reduction: 71.1%
```

With an illustrative holding cost of $80 per unit per year, the roughly 973-unit reduction is worth about $77,840 per year. This is a simplified illustration: it ignores the safety stock of other modules, assumes independent demand and equal lead times, and actual results will vary.

#### Newsvendor Logic for Short-Life MTS Items

For a single-period MTS item with underage cost $C_u$ (lost margin per unit short) and overage cost $C_o$ (loss per unsold unit), the optimal stocking level targets the critical ratio:

$$CR = \frac{C_u}{C_u + C_o}$$

With $C_u = \$30$ and $C_o = \$20$, $CR = 0.6$, so the stock quantity should cover the 60th percentile of the demand distribution.

#### Economic Order/Production Quantity (MTS Batch Sizing)

$$Q^* = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is setup or order cost, and $H$ is annual holding cost per unit. For $D = 52{,}000$ units per year, $S = \$150$ and $H = \$2.50$ per unit per year, $Q^* \approx 2{,}498$ units. This explains why MTS plants favor long runs and why MTO plants, with small order-sized batches, bear higher setup cost per unit.

#### Bullwhip Effect (MTS Across Tiers)

For a retailer using a simple moving average of $p$ observations to forecast demand and an order-up-to policy with lead time $L$, a known lower bound on order-variance amplification is:

$$\frac{Var(q)}{Var(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

This result applies under specific assumptions (a particular policy and forecasting method). It illustrates why long-lead-time, forecast-driven tiers amplify variability, and why placing the CODP at an upstream shared module (ATO) or using order-driven flow (MTO) can dampen amplification.

#### Queueing and Capacity Buffers (MTO)

In order-driven production the waiting time before processing grows non-linearly with utilization. A common single-server approximation (Kingman) is:

$$E[W_q] \approx \frac{\rho}{1-\rho} \cdot \frac{c_a^2 + c_s^2}{2} \cdot E[S]$$

where $\rho$ is utilization, $c_a^2$ and $c_s^2$ are squared coefficients of variation of inter-arrival and service times, and $E[S]$ is mean service time.

**Example**

With $c_a^2 = c_s^2 = 1$ and $E[S] = 4$ hours:

| Utilization $\rho$ | Approx. queue wait (hours) |
| --- | --- |
| 0.70 | 9.3 |
| 0.85 | 22.7 |
| 0.95 | 76.0 |

This shows why MTO networks typically keep deliberate slack capacity. [Inference] Target utilization in the range of roughly 75 to 85 percent is a common heuristic, but suitable levels depend on variability, product mix and tolerable lead time.

#### Inventory Turns

$$T = \frac{COGS}{\bar{I}}$$

where $\bar{I}$ is average inventory value. MTS typically shows lower turns than ATO or MTO for comparable products, because finished-goods inventory is held to forecast.

#### Earned Value Indicators (ETO Projects)

$$SPI = \frac{EV}{PV}, \qquad CPI = \frac{EV}{AC}$$

where $EV$ is earned value, $PV$ planned value, $AC$ actual cost. For $EV = \$4.2$M, $PV = \$5.0$M and $AC = \$4.6$M: $SPI = 0.84$ (behind schedule) and $CPI \approx 0.91$ (over budget).

### Planning and Execution Mechanics by Strategy

#### MTS Planning

1. Forecast demand by SKU and location (statistical methods, collaborative inputs).
2. Net against on-hand and in-transit stock using DRP to generate replenishment plans per DC.
3. Build the MPS at plant level; run MRP to explode material needs.
4. Set inventory policies, for example reorder point and order quantity $(s, Q)$ or periodic review order-up-to $(R, S)$.
5. Monitor forecast accuracy (for example, weighted MAPE) and bias; run Sales and Operations Planning (S&OP) to align supply and demand.

#### ATO Planning

1. Forecast at the product-family level (more accurate than at variant level).
2. Apply option percentages from the planning BOM to derive forecasts for modules.
3. Build the module MPS; stock modules and components.
4. On customer order, schedule final assembly through the FAS and check Available-to-Promise (ATP) on modules.

ATP for a period is commonly computed as:

$$ATP = \text{On-hand} + \text{Scheduled receipts} - \text{Committed customer orders}$$

**Example**

Family forecast is 1,000 units per week. Memory option A is chosen by 60 percent of customers and option B by 40 percent. To protect service against mix error, planners often "overplan" options so percentages sum above 100 percent (for example, 110 percent). Planned module demand becomes 660 units of A and 440 units of B per week, with the extra 10 percent acting as a buffer. The overplan level is a tunable policy, and its effect varies with mix volatility.

#### MTO Planning

1. Capture the order with a configured price and quote (CPQ) and determine due date using CTP:

$$D_{promise} = \max(T_{materials}, T_{capacity}) + L_{process} + L_{ship}$$

2. Release the order to finite-capacity scheduling, sequencing against the backlog.
3. Purchase non-stocked materials against the order (or consume stocked raw material).
4. Track order progress and communicate changes; manage backlog as a leading indicator of delivery performance.

#### ETO Planning

1. Bid and contract: scope definition, cost estimate with risk contingency, milestone payment terms.
2. Engineering: requirements, conceptual and detailed design under stage gates; EBOM maintained in PLM with controlled change management.
3. Early procurement of long-lead items (forgings, large castings, specialized electrical equipment) in parallel with design to compress the schedule.
4. Fabrication, assembly and testing, followed by delivery and site installation or commissioning.
5. Project controls using earned value, risk registers and change-order management.

### Network Architecture Implications

The strategy chosen for a product family shapes where nodes exist in the network and how tiers interact. Refresher: a tiered supply structure organizes suppliers by their distance from the final assembler: Tier 1 supplies directly (typically modules and subsystems), Tier 2 supplies Tier 1 (components), and Tier 3 supplies raw materials and basic inputs.

| Design dimension | MTS | ATO | MTO | ETO |
| --- | --- | --- | --- | --- |
| Plant footprint | Few, large, scale-focused plants | Module plants plus market-proximate assembly sites | Flexible regional plants or cells | Engineering hubs plus fabrication yards or partner shops |
| Inventory location | Multi-echelon finished goods (central and regional DCs) | Module buffers at or near assembly sites | Raw material and common-part buffers at the plant | Minimal; project staging areas |
| Tier-1 role | Component supply to forecast; VMI common | Module supply; just-in-time/sequence into final assembly | Responsive material supply; capacity reservation | Design partners; co-engineering |
| Tier-2/3 integration | Long-term contracts, forecast sharing | Commodity and shared-component pooling | Spot and framework agreements | Specialist, qualified sources; early involvement |
| Logistics | Bulk outbound to DCs, then last-mile | Inbound module consolidation; fast final-mile | Order-specific shipments | Project logistics, oversized or heavy-lift, site delivery |
| Flexibility priority | Low-cost efficiency | Mix and volume flexibility | Capacity and routing flexibility | Engineering and project-management capability |

```mermaid
flowchart LR
    T3["Tier 3: raw materials"] --> T2["Tier 2: components"]
    T2 --> T1["Tier 1: modules and subassemblies"]
    T1 --> MH[("Module inventory buffer - CODP")]
    MH --> FA["Final assembly and configuration site"]
    FA --> CU["Customer"]
    CO["Customer order"] -.-> FA
    FC["Forecast"] -.-> T1
```

The diagram shows an ATO network: forecasts drive the push side (Tiers 3 to 1 and the module buffer), while customer orders trigger final assembly (the pull side).

#### Postponement as a Network Design Tool

Postponement delays differentiation to move the CODP downstream-neutral (upstream in effect) while keeping delivery fast. Three common forms:

- **Form postponement:** delay final shaping, configuration or customization (for example, stock undyed or unpackaged goods and finish on order).
- **Time postponement:** delay shipping or commitment of stock until demand is known.
- **Place postponement:** hold inventory centrally and ship to the destination only once the order is known.

### Hybrid and Mixed Strategies

- **Mixed MTS/MTO within a family:** stock fast-moving variants (MTS) and build the long tail to order (MTO).
- **MTS base load with MTO peaks:** forecast-driven plants run steadily while flexible capacity absorbs spikes.
- **ATO platforms underneath ETO products:** pre-engineered modules and design libraries reduce engineering hours for each project (sometimes called modular ETO or "engineer from modules").
- **Different strategies by region:** forward-deployed stock in high-density markets and ATO or MTO for distant or low-volume markets.

### Metrics

| Category | Metric | Typical relevance |
| --- | --- | --- |
| Service | Fill rate, On-Time-In-Full (OTIF), order lead time | All; fill rate dominant for MTS |
| Inventory | Inventory turns, days of supply, obsolescence rate | MTS and ATO |
| Forecast | WMAPE, bias | MTS and ATO (module/family level) |
| Capacity | Utilization, backlog size, schedule adherence | MTO and ETO |
| Project | SPI, CPI, change-order count, engineering hours per project | ETO |
| Complexity | Number of variants, option take rates, component commonality index | ATO |
| Financial | Gross margin, working capital, cash conversion cycle | All |

### Moving the CODP

Organizations often shift the CODP to improve cost or responsiveness:

1. Analyze customer tolerance time and order-winning criteria (what customers actually value: speed, price, fit).
2. Redesign products for modularity and commonality, so differentiation happens late.
3. Restructure processes so differentiating steps (final configuration, packaging) are last.
4. Reposition inventory: stock the common upstream elements, not the differentiated ones.
5. Align suppliers: share module forecasts, agree flexibility bands and lead times.
6. Update systems: planning BOMs, CPQ, advanced planning and scheduling, ATP/CTP logic.

[Inference] The expected benefit depends on the cost of added modularity, the degree of variety, and demand correlation across variants; business-case analysis should be done per family.

### Automated Strategy Selection Example

The following Python model applies the CODP rule: find the most upstream stage whose downstream lead time fits the customer's tolerance, then check that the product's customization entry point is not upstream of that choice.

```python
STAGES = ["design", "procure", "fabricate", "assemble", "ship", "stock"]
CUSTOM_ENTRY = {"design": 0, "fabricate": 2, "assemble": 3, "none": 5}
STRATEGY = {0: "ETO", 1: "MTO", 2: "MTO", 3: "ATO", 4: "MTS", 5: "MTS"}


def codp_index(lead_days, tolerance_days):
    for k in range(len(STAGES)):
        remaining = sum(lead_days.get(s, 0) for s in STAGES[k:])
        if remaining <= tolerance_days:
            return k, remaining
    raise ValueError("No feasible stage")


def select_strategy(name, lead_days, tolerance_days, customization):
    k_min, delivery_days = codp_index(lead_days, tolerance_days)
    k_max = CUSTOM_ENTRY[customization]
    if k_min > k_max:
        return (f"{name}: CONFLICT (customization enters at '{STAGES[k_max]}' "
                f"but a {tolerance_days} d tolerance only supports CODP at '{STAGES[k_min]}')")
    return (f"{name}: {STRATEGY[k_min]} (CODP at '{STAGES[k_min]}', "
            f"delivery lead time {delivery_days} d)")


items = [
    ("Detergent", dict(design=90, procure=20, fabricate=5, assemble=2, ship=3), 1, "none"),
    ("Configurable laptop", dict(design=120, procure=21, fabricate=7, assemble=3, ship=4), 7, "assemble"),
    ("Custom enclosure", dict(design=60, procure=14, fabricate=10, assemble=4, ship=5), 30, "fabricate"),
    ("Turbine skid", dict(design=120, procure=90, fabricate=60, assemble=30, ship=14), 365, "design"),
    ("Bespoke machine", dict(design=120, procure=90, fabricate=60, assemble=30, ship=14), 30, "design"),
]

for name, lead, tol, custom in items:
    print(select_strategy(name, lead, tol, custom))
```

**Output**

```plaintext
Detergent: MTS (CODP at 'stock', delivery lead time 0 d)
Configurable laptop: ATO (CODP at 'assemble', delivery lead time 7 d)
Custom enclosure: MTO (CODP at 'fabricate', delivery lead time 19 d)
Turbine skid: ETO (CODP at 'design', delivery lead time 314 d)
Bespoke machine: CONFLICT (customization enters at 'design' but a 30 d tolerance only supports CODP at 'ship')
```

The conflict case reveals a structural mismatch: the customer wants bespoke engineering within a delivery window the engineering lead time cannot meet. Typical resolutions are to negotiate lead time, build a pre-engineered modular platform (moving toward ATO or MTO), or stock long-lead modules.

This model is a simplified screening tool. It ignores setup costs, demand volume, variability, capacity and holding cost, so its output should be validated economically before adoption. For example, a standard product with a long tolerance would be flagged MTO purely on lead time even if MTS scale economics favor stocking.

### Common Pitfalls

- **One strategy for all SKUs:** applying MTS to the long tail inflates inventory; applying MTO to fast movers inflates cost and lead time.
- **Ignoring component commonality in ATO:** too many unique components erode the risk-pooling benefit.
- **Quoting unrealistic MTO lead times:** without capacity-aware order promising, backlog and late deliveries compound.
- **Uncontrolled ETO scope change:** missing configuration management and change-order discipline drives cost overruns.
- **Forecasting at the wrong level:** forecasting variants rather than families or modules produces avoidable error.
- **Supplier misalignment:** pushing forecast-based schedules to suppliers while operating order-driven internally transfers volatility upstream.

### Practical Examples by Industry

[Commonly cited characterizations; actual practices differ across companies and product lines.]

- **Packaged consumer goods:** predominantly MTS with multi-echelon distribution and promotions-driven forecasting.
- **Configurable computers:** ATO or CTO with stocked modules and rapid final assembly.
- **Industrial pumps and valves:** mix of MTS (standard models), ATO (configured variants) and MTO (special materials or dimensions).
- **Custom furniture and cabinetry:** MTO with stocked raw materials and standardized components.
- **Shipbuilding and heavy power equipment:** ETO, with long-lead procurement and project controls.
- **Large commercial aircraft:** typically described as MTO with ETO elements for customer-specific options and certification-driven changes.

**Conclusion**

MTS, ATO, MTO and ETO are best understood as positions of the Customer Order Decoupling Point along the value chain. MTS buys speed with forecast-driven inventory; ATO buys variety with modular design and pooled stock; MTO buys fit with capacity flexibility and longer lead times; ETO buys full customization with engineering capability and project risk. Effective manufacturing network architecture assigns each product family or demand segment the most upstream CODP that still meets customer tolerance time and customization needs, then designs plants, inventory buffers, supplier tiers and planning systems to match.

**Related Topics**

- Postponement and delayed differentiation strategies
- Product modularity and component commonality
- Sales and Operations Planning (S&OP) and Master Production Scheduling
- Multi-echelon inventory optimization
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) logic
- Configure-Price-Quote (CPQ) systems
- Bullwhip effect and demand signal sharing
- Vendor-Managed Inventory (VMI) and supplier integration across tiers
- Project controls and earned value management for ETO
- Engineering BOM to Manufacturing BOM conversion and PLM
- Plant focus, flexibility and network footprint design