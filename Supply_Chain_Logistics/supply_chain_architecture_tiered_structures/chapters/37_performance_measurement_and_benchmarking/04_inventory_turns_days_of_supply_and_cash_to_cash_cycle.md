## Inventory Turns, Days of Supply, and Cash to Cash Cycle

### Overview

Inventory turns, days of supply, and cash-to-cash cycle time are the three core financial-operational metrics used to evaluate how efficiently a supply chain converts capital into inventory and back into cash. They measure velocity, coverage, and liquidity respectively, and are used together because each one alone can mask problems the others reveal.

### Inventory Turnover (Turns)

**Definition**

Inventory turnover measures how many times inventory is sold and replaced over a given period, typically one year.

$$\text{Inventory Turns} = \frac{\text{Cost of Goods Sold (COGS)}}{\text{Average Inventory Value}}$$

Average inventory is typically computed as:

$$\text{Average Inventory} = \frac{\text{Beginning Inventory} + \text{Ending Inventory}}{2}$$

For seasonal or volatile businesses, a monthly average (13-point average using 12 month-end balances plus the opening balance) gives a more accurate figure than a simple beginning/ending average. [Inference: whether a simple two-point average is "accurate enough" depends on the seasonality profile of the specific business.]

**Why COGS and Not Revenue**

Turns should use COGS in the numerator, not sales revenue, because inventory is carried at cost, not at sales price. Using revenue instead of COGS inflates the turns ratio and is a common analytical error.

**Key Points**

- Higher turns generally indicate leaner inventory and lower carrying cost exposure
- Lower turns can indicate overstocking, obsolescence risk, or slow-moving SKUs
- Turns vary enormously by industry: grocery retailers often see 15–20+ turns/year, while aerospace or heavy-equipment manufacturers may see 2–4 turns/year
- Turns should always be benchmarked against industry peers, not an arbitrary universal target, since capital intensity and product life cycle differ by sector

**Example**

A distributor reports annual COGS of $12,000,000. Beginning inventory was $1,800,000 and ending inventory was $2,200,000.

$$\text{Average Inventory} = \frac{1{,}800{,}000 + 2{,}200{,}000}{2} = 2{,}000{,}000$$



$$\text{Inventory Turns} = \frac{12{,}000{,}000}{2{,}000{,}000} = 6.0 \text{ turns/year}$$

This means the entire inventory value is theoretically sold and replenished 6 times per year.

### Days of Supply (Days Inventory Outstanding, DIO)

**Definition**

Days of supply (also called Days Inventory Outstanding or DIO) converts turns into a time-based coverage metric: how many days the current inventory would last at the current usage rate.

$$\text{Days of Supply} = \frac{365}{\text{Inventory Turns}}$$

Equivalently, computed directly:

$$\text{Days of Supply} = \frac{\text{Average Inventory}}{\text{COGS}} \times 365$$

**Continuing the Example**

\text{Days of Supply} = \frac{365}{6.0} \approx 60.8 \text{ days}$}

The distributor holds roughly 61 days of inventory coverage on average.

**Key Points**

- Days of supply is more intuitive for operations and planning teams than turns, because it translates directly into "how many days until we run out"
- It is used at the SKU level for replenishment planning (comparing days of supply against lead time plus safety stock coverage) as well as at the aggregate financial level
- A declining days-of-supply trend combined with stable or improving service levels usually signals genuine efficiency gains; a declining trend combined with rising stockouts signals under-buffering, not efficiency

**SKU-Level Application**

At the SKU level, days of supply is typically calculated using a forward-looking demand forecast rather than trailing COGS:

$$\text{SKU Days of Supply} = \frac{\text{On-Hand Quantity}}{\text{Average Daily Forecasted Demand}}$$

This version is a planning signal, not an accounting metric, and is recalculated continuously (often daily) inside planning systems such as MRP/DRP engines.

### Cash-to-Cash Cycle Time (C2C)

**Definition**

The cash-to-cash cycle (also called the cash conversion cycle, CCC) measures the number of days between when a company pays cash out for inputs and when it collects cash in from customers. It combines three underlying metrics:

$$\text{C2C} = \text{DIO} + \text{DSO} - \text{DPO}$$

Where:

- **DIO** (Days Inventory Outstanding) = days of supply, as defined above
- **DSO** (Days Sales Outstanding) = average number of days to collect receivables after a sale
- **DPO** (Days Payable Outstanding) = average number of days the company takes to pay its own suppliers

$$\text{DSO} = \frac{\text{Average Accounts Receivable}}{\text{Revenue}} \times 365$$



$$\text{DPO} = \frac{\text{Average Accounts Payable}}{\text{COGS}} \times 365$$

**Interpretation**

C2C represents the length of time cash is tied up funding operations before it comes back in the door. A shorter (or even negative) C2C means the company is effectively financing itself using supplier credit and fast collections rather than its own working capital.

**Example**

Using the distributor above (DIO ≈ 61 days), assume:

- Average Accounts Receivable = $1,500,000, Revenue = $15,000,000 → DSO = $\frac{1{,}500{,}000}{15{,}000{,}000} \times 365 = 36.5$ days
- Average Accounts Payable = $1,000,000, COGS = $12,000,000 → DPO = $\frac{1{,}000{,}000}{12{,}000{,}000} \times 365 = 30.4$ days

$$\text{C2C} = 61 + 36.5 - 30.4 = 67.1 \text{ days}$$

The company has cash tied up for roughly 67 days between paying suppliers and collecting from customers.

**Key Points**

- Negative C2C is common in high-turn retail and direct-to-consumer models (e.g., extended DPO through supplier terms combined with immediate customer payment) and is generally viewed favorably by investors, since it means the business is partly funded by suppliers rather than by its own capital
- C2C is a cross-functional metric: reducing it requires coordination across procurement (extend DPO), planning/logistics (reduce DIO), and finance/sales (reduce DSO); optimizing DIO alone in isolation can shift cost rather than remove it if it damages supplier or customer terms
- C2C is a standard component of working capital analysis and is frequently reported in annual reports and analyst coverage for public companies

### Relationship Between the Three Metrics (svg_diagram)

```mermaid
flowchart LR
    A["Inventory Turns
    (COGS / Avg Inventory)"] --> B["Days of Supply / DIO
    (365 / Turns)"]
    B --> C["Cash-to-Cash Cycle
    (DIO + DSO - DPO)"]
    D["Days Sales Outstanding
    (DSO)"] --> C
    E["Days Payable Outstanding
    (DPO)"] --> C
    C --> F["Working Capital
    Requirement"]
```

### Tiered Supply Chain Considerations

In multi-tier structures, these metrics compound across the chain rather than existing in isolation at a single node.

- **Tier-by-tier DIO stacking**: Raw material inventory at a Tier 2 supplier, WIP/component inventory at a Tier 1 supplier, and finished-goods inventory at the OEM/brand owner each carry their own DIO. The sum of these, adjusted for overlap, approximates the total inventory-days embedded across the extended supply chain, not just the days visible on the focal company's own balance sheet.
- **Bullwhip interaction**: Poor visibility across tiers tends to inflate DIO upstream even when downstream demand is stable, because each tier buffers against uncertainty in the tier below it. This is a structural driver of excess days of supply in deep multi-tier networks, distinct from single-node inefficiency.
- **C2C asymmetry across tiers**: Large OEMs frequently extend their own DPO (paying Tier 1 suppliers slowly) while requiring fast payment from customers, which improves the OEM's own C2C at the direct expense of the Tier 1 supplier's C2C. This shifts working-capital burden down the chain rather than eliminating it network-wide. [Inference: the degree of shift depends on relative negotiating power between tiers, which varies by industry and contract structure.]
- **Vendor-Managed Inventory (VMI) and consignment stock**: These arrangements are often used specifically to relocate DIO off the OEM's balance sheet and onto the supplier's, which improves the OEM's reported turns and days of supply without necessarily changing total physical inventory in the network.

### Common Pitfalls

- Mixing revenue-based and cost-based inputs (using COGS for DIO/DPO but revenue for DSO is correct; using revenue everywhere is not)
- Comparing turns/DIO across companies with different accounting policies for inventory valuation (FIFO vs. weighted average vs. standard cost) without adjusting for the distortion this introduces
- Treating C2C improvement as purely a supply chain metric when in aggregate-financial form it is jointly owned by finance, sales, and procurement
- Using annual average inventory for turns calculations in businesses with strong seasonality, which can materially understate or overstate true turnover

**Related Topics**

- Economic Order Quantity (EOQ) and reorder point calculations
- Safety stock modeling under demand and lead time variability
- Working capital optimization strategies across supply chain tiers
- Vendor-Managed Inventory (VMI) and consignment inventory models
- Bullwhip effect and demand signal distortion in multi-tier networks
- Total Landed Cost and its relationship to inventory carrying cost
- ABC/XYZ inventory classification for differentiated turn targets by SKU segment