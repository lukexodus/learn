## Internal Transfer Pricing in Make Decisions

### Definition and Purpose

Internal transfer pricing is the accounting mechanism used to assign a monetary value to goods or services exchanged between two divisions, departments, or subsidiaries of the same organization. In the context of a make-or-buy analysis, transfer pricing becomes relevant whenever the "make" option relies on an upstream internal unit (e.g., a components division, a shared manufacturing plant, or an internal IT services group) supplying an intermediate good or service to the requesting division, rather than sourcing that input from an external market.

The core purpose of a transfer price in this setting is to convert an internal resource allocation into a comparable cost figure that can be placed on equal footing with an external supplier's quoted price. Without a defensible transfer price, a make-or-buy comparison is distorted: the "make" option may appear artificially cheap (if internal transfers are recorded at little more than raw material cost) or artificially expensive (if internal overhead allocations are added without discipline).

### Why Transfer Pricing Matters in Make-or-Buy Analysis

**Key Points**

- The transfer price determines the reported cost of the "make" alternative when internal divisions are involved in production.
- An improperly constructed transfer price can bias the decision toward "make" or "buy" regardless of true economic cost.
- Transfer prices affect divisional performance metrics (e.g., divisional profit, ROI, EVA), which can create incentive conflicts between the selling division and the buying division.
- [Inference] Because divisional managers are often evaluated on the profitability of their own unit, the transfer pricing method chosen can influence a manager's willingness to support an internal "make" arrangement even when it is optimal for the firm as a whole.

### Common Transfer Pricing Methods

#### 1. Market-Based Transfer Pricing

The transfer price is set equal to the price the supplying division could obtain by selling the good or service to an external customer, or equivalently, the price the buying division would pay to an external vendor.

$$TP_{market} = P_{external}$$

This method is generally considered the most economically sound when a competitive external market exists for the intermediate good, because it reflects the true opportunity cost of the internal transaction.

**[Confirmed]** Market-based transfer pricing is the method most consistent with decentralized decision-making, since it does not require the buying division to subsidize inefficiencies in the selling division.

#### 2. Cost-Based Transfer Pricing

The transfer price is derived from the supplying division's cost structure, typically using one of the following variants:

- **Variable cost transfer pricing**: $TP = VC_{unit}$
- **Full (absorption) cost transfer pricing**: $TP = VC_{unit} + FOH_{allocated}$
- **Cost-plus transfer pricing**: $TP = (VC_{unit} + FOH_{allocated}) \times (1 + markup)$

Where $VC_{unit}$ is the variable cost per unit and $FOH_{allocated}$ is the allocated fixed overhead per unit.

**[Unverified]** Cost-plus markups in practice commonly range from 5% to 25% depending on industry norms, but this is not a universal standard and varies by regulatory jurisdiction and internal policy.

#### 3. Negotiated Transfer Pricing

The buying and selling divisions negotiate a price within a bounded range, typically:

$$VC_{unit} \leq TP_{negotiated} \leq P_{external}$$

This range reflects the principle that the selling division should not accept a price below its variable cost (it would be better off not producing at all), and the buying division should not accept a price above the external market alternative.

#### 4. Dual-Rate (Dual) Transfer Pricing

Two different transfer prices are recorded simultaneously: the selling division is credited at a price closer to market or cost-plus (to preserve profit incentive), while the buying division is charged at a lower, often variable-cost-based, price (to avoid discouraging internal utilization). The difference is reconciled at the corporate level through an elimination entry in consolidated accounting.

### Transfer Pricing Formula Integration into Make-or-Buy Cost Models

In a standard make-or-buy quantitative model, the "make" cost per unit when sourcing an intermediate input internally is:

$$C_{make} = TP_{internal} + DL_{additional} + VOH_{additional} + \frac{FOH_{incremental}}{Q}$$

Where:

- $TP_{internal}$ = the transfer price charged by the supplying division for the intermediate good
- $DL_{additional}$ = additional direct labor incurred by the buying division after receiving the transferred good
- $VOH_{additional}$ = additional variable overhead incurred by the buying division
- $FOH_{incremental}$ = incremental fixed overhead attributable specifically to the make decision (avoidable if the buy option is chosen)
- $Q$ = quantity produced

This is then compared against the external buy price:

$$C_{buy} = P_{external} + T_{transport} + T_{tariff} - S_{vendor\_discount}$$

The make-or-buy rule under this framework selects the alternative with lower total relevant cost, provided capacity and qualitative constraints are satisfied:

$$\text{Decision} = \begin{cases} \text{Make} & \text{if } C_{make} < C_{buy} \\ \text{Buy} & \text{if } C_{buy} < C_{make} \end{cases}$$

**[Inference]** When the transfer price is set using full absorption costing that includes fixed overhead the firm would incur regardless of the make/buy choice, $C_{make}$ can be artificially inflated, leading to a suboptimal "buy" decision from the standpoint of the overall enterprise. This is a frequently cited pitfall in cost accounting literature on transfer pricing distortions.

### Opportunity Cost Consideration

A more rigorous formulation incorporates the opportunity cost to the selling division of diverting capacity to the internal buyer instead of an external customer:

TP_{minimum} = VC_{unit} + \frac{\text{Opportunity Cost of Lost External Sales}}{\text{Units Transferred}}$}

If the selling division has idle capacity (no external sales are displaced), the opportunity cost term is zero, and the minimum acceptable transfer price collapses to variable cost. If the selling division is at full capacity and must forgo external sales to supply the internal buyer, the opportunity cost term becomes the contribution margin lost on the displaced external sale.

**Example**

A firm's Components Division produces a subassembly with a variable cost of $40 per unit. The division can sell the subassembly externally at $65 per unit. The Assembly Division wants to source 1,000 units internally for a "make" decision instead of buying an equivalent part from a third-party supplier at $58 per unit.

- If the Components Division has idle capacity: minimum transfer price = $40. Since $40 < $58, the "make" option (using internal transfer) is cheaper than buying externally, so the firm should transfer internally.
- If the Components Division is at full capacity: minimum transfer price = $40 + ($65 − $40) = $65. Since $65 > $58, the firm is better off having the Assembly Division buy externally at $58 and letting the Components Division continue selling externally at $65.

This example illustrates that the correct transfer pricing floor is capacity-dependent, and a make-or-buy decision can flip depending on whether the supplying division has spare capacity.

### Behavioral and Organizational Effects

**Key Points**

- **Goal congruence**: A transfer price should ideally motivate divisional managers to make decisions that are simultaneously good for their division and for the firm as a whole. Poorly designed transfer prices can create goal conflict.
- **Divisional autonomy vs. central control**: Highly centralized transfer pricing (dictated by corporate) preserves consistency but can undermine divisional manager buy-in; negotiated pricing preserves autonomy but can lead to prolonged disputes and suboptimal outcomes if bargaining power is unequal.
- **Performance evaluation distortion**: [Inference] If transfer prices are set above the selling division's cost, that division's reported profitability may look artificially strong while the buying division's reported profitability looks artificially weak, complicating cross-divisional performance comparisons.

### Tax and Regulatory Dimension (Multinational Context)

When the "make" decision involves divisions in different tax jurisdictions, transfer pricing is also subject to regulatory scrutiny beyond internal decision-making concerns.

**[Confirmed]** Tax authorities in most jurisdictions, including under OECD Transfer Pricing Guidelines and the U.S. Internal Revenue Code Section 482, require that intercompany transfer prices reflect an "arm's length" standard — approximating what unrelated parties would have agreed to in a comparable transaction.

Common arm's-length methods referenced in this regulatory context include:

- Comparable Uncontrolled Price (CUP) method
- Resale Price Method
- Cost Plus Method
- Transactional Net Margin Method (TNMM)
- Profit Split Method

**[Unverified]** Specific penalty structures and documentation thresholds for transfer pricing non-compliance vary significantly by country and change periodically with legislative updates, so any figures should be verified against current local tax code before being used for compliance purposes.

### Decision Framework Diagram

```mermaid
flowchart TD
    A[Identify Internal Supplying Division] --> B{Does Selling Division<br/>Have Idle Capacity?}
    B -->|Yes| C[Minimum Transfer Price = Variable Cost]
    B -->|No| D[Minimum Transfer Price = Variable Cost + Opportunity Cost of Lost External Sale]
    C --> E{Compare Transfer Price<br/>to External Buy Price}
    D --> E
    E -->|Transfer Price < External Price| F[Favor MAKE via Internal Transfer]
    E -->|Transfer Price > External Price| G[Favor BUY from External Supplier]
    F --> H[Validate Against Capacity, Quality, Strategic Constraints]
    G --> H
```

### Cost Comparison Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Transfer Pricing in Make-or-Buy Cost Comparison (svg_diagram)</text>
<rect x="30" y="60" width="280" height="220" fill="none" stroke="#333" stroke-width="2" />
<text x="170" y="85" text-anchor="middle" font-size="14" font-weight="bold">MAKE (Internal Transfer)</text>
<text x="45" y="115" font-size="12">Transfer Price (TP)</text>
<rect x="45" y="125" width="250" height="20" fill="#a8d5ba" stroke="#333" />
<text x="45" y="160" font-size="12">+ Additional Direct Labor</text>
<rect x="45" y="170" width="180" height="20" fill="#c9e4ca" stroke="#333" />
<text x="45" y="205" font-size="12">+ Additional Variable Overhead</text>
<rect x="45" y="215" width="140" height="20" fill="#e3f2e1" stroke="#333" />
<text x="45" y="250" font-size="12">+ Incremental Fixed Overhead</text>
<rect x="45" y="260" width="100" height="20" fill="#f1f8ef" stroke="#333" />
<rect x="410" y="60" width="280" height="220" fill="none" stroke="#333" stroke-width="2" />
<text x="550" y="85" text-anchor="middle" font-size="14" font-weight="bold">BUY (External Supplier)</text>
<text x="425" y="115" font-size="12">External Purchase Price</text>
<rect x="425" y="125" width="250" height="20" fill="#a8c6d5" stroke="#333" />
<text x="425" y="160" font-size="12">+ Transportation / Logistics</text>
<rect x="425" y="170" width="160" height="20" fill="#c9dce4" stroke="#333" />
<text x="425" y="205" font-size="12">+ Tariffs / Duties</text>
<rect x="425" y="215" width="100" height="20" fill="#e3edf2" stroke="#333" />
<text x="425" y="250" font-size="12">− Vendor Discounts</text>
<rect x="425" y="260" width="60" height="20" fill="#f1f6f8" stroke="#333" />

<text x="360" y="170" text-anchor="middle" font-size="18" font-weight="bold">VS</text>

</svg>

### Common Pitfalls

- **Including unavoidable fixed costs in the transfer price**: Allocating corporate-level fixed overhead that would exist regardless of the make/buy decision into the transfer price overstates the true incremental cost of "make."
- **Ignoring capacity constraints**: Using a flat variable-cost transfer price even when the supplying division is capacity-constrained ignores real opportunity costs and can lead to systematically under-costing the "make" option.
- **Static pricing in dynamic markets**: [Inference] Relying on a transfer price set at the start of a fiscal year without adjustment can misrepresent make-or-buy economics if external market prices for the comparable good shift materially during the period.
- **Conflating financial reporting transfer prices with decision-relevant transfer prices**: A transfer price used for divisional performance reporting or tax compliance may not equal the marginal/opportunity-cost-based figure that should be used for an incremental make-or-buy decision; using the reporting figure in a decision model can introduce bias.

### Next Steps

- Contribution Margin Analysis in Buy Decisions
- Opportunity Cost Quantification for Idle vs. Full Capacity Scenarios
- Full Absorption Costing vs. Variable Costing in Relevant Cost Analysis
- Arm's-Length Standard and OECD Transfer Pricing Guidelines
- Divisional Performance Metrics: ROI, Residual Income, and Economic Value Added (EVA)
- Sensitivity Analysis on Make-or-Buy Break-Even Volume