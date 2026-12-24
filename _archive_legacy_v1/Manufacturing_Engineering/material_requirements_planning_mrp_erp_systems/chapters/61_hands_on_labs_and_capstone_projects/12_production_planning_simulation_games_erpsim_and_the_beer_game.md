## Production Planning Simulation Games: ERPsim and the Beer Game


### Overview

Production planning simulation games are experiential learning tools used in operations management and ERP education to demonstrate supply chain dynamics, the bullwhip effect, and integrated business process decision-making under uncertainty. Two dominant platforms in this space are **ERPsim** (a SAP-integrated business simulation) and the **Beer Distribution Game** ("Beer Game," originating from MIT Sloan). Both are used extensively in university curricula and corporate training to teach Material Requirements Planning (MRP) concepts, inventory dynamics, and cross-functional coordination.

### The Beer Distribution Game

#### Origins and Purpose

The Beer Game was developed at MIT Sloan School of Management in the 1960s to illustrate systemic supply chain instability arising from decentralized, locally-optimized decision-making. It remains one of the most widely used pedagogical tools for demonstrating the **bullwhip effect**.

#### Game Structure

The game models a four-tier linear supply chain:

$$\text{Retailer} \rightarrow \text{Wholesaler} \rightarrow \text{Distributor} \rightarrow \text{Factory}$$

Each tier is operated by a separate player (or team) with the following constraints:

- Players can only see orders and inventory at their own node
- Orders placed upstream take a fixed number of turns to arrive (**order delay** and **shipment delay**, typically 2 turns each)
- Each round represents one time period (commonly one week)
- Backorders accumulate and must eventually be filled — they cannot be canceled
- Customer demand (facing the Retailer) is typically stable or has a single unannounced step-change

#### Turn Sequence (per player, per round)

1. Receive inventory shipment from upstream
2. Fill incoming orders/backorders from current inventory
3. Record any unfilled demand as backorder
4. Review current inventory + backorder position
5. Place a new order to the upstream node
6. Advance to next round

#### Cost Structure

Players incur costs based on two penalties, typically:

- Holding cost: $0.50 per unit of inventory per round
- Backorder cost: $1.00 per unit backordered per round

$$C_i = h \cdot I_i + b \cdot B_i$$

Where $C_i$ is the cost for player $i$ in a given round, $I_i$ is on-hand inventory, $B_i$ is backorder quantity, $h$ is holding cost rate, and $b$ is backorder cost rate.

#### The Bullwhip Effect

The central pedagogical insight is that order variance amplifies as it propagates upstream, even when end-customer demand is relatively stable.

$$\text{Var}(\text{Orders}_{\text{Factory}}) \gg \text{Var}(\text{Orders}_{\text{Retailer}})$$

Root causes demonstrated by the game include:

- **Demand signal processing**: overreacting to short-term demand changes
- **Order batching**: placing large, infrequent orders to save on fixed ordering costs
- **Price fluctuations**: forward-buying during promotions
- **Rationing and shortage gaming**: over-ordering during perceived scarcity, worsened by lack of visibility into upstream inventory (informational latency)

[Inference] The magnitude of amplification observed in classroom play varies considerably with delay length, initial inventory settings, and player experience, so specific numeric bullwhip ratios from any one session should not be treated as universal constants.

#### Digital Implementations

Several digital versions exist that replace physical poker chips and paper order slips with software-tracked state:

- **MIT's original web-based Beer Game** (Forio-hosted)
- Various university-hosted or open-source JavaScript/web reimplementations
- Multiplayer versions supporting remote, asynchronous play with automated round advancement and chart generation

A minimal state model for a digital implementation, per player-node, per round:

```plaintext
PlayerState {
  inventory: integer
  backorder: integer
  incoming_shipments: Queue<integer>  // shipment pipeline (delayed)
  incoming_orders: Queue<integer>     // order pipeline (delayed)
  cumulative_cost: float
  order_history: integer[]
}
```

### ERPsim

#### Origins and Purpose

ERPsim was developed at HEC Montréal as a teaching tool that runs actual SAP ERP transactions (via SAP GUI or Fiori) inside a compressed, competitive simulation game. Unlike the Beer Game's simplified token-passing model, ERPsim requires students to execute real ERP transactions — sales order creation, procurement, production orders, material master maintenance — against a live SAP instance, compressed so that a full fiscal quarter can be simulated in a class session.

#### Game Modes

ERPsim offers multiple simulation modules, the most common being:

- **Distribution Game**: Focuses on sales, procurement, and distribution logistics without manufacturing — teams buy finished goods and resell them, competing on price and service level across multiple markets.
- **Manufacturing Game**: Adds a full production planning loop — teams must forecast demand, create production orders, procure raw materials via MRP, manage work centers/routings, and balance make-to-stock inventory against holding costs and stockouts.
- **Logistics Game**: Emphasizes multi-warehouse distribution and transportation planning.

#### Manufacturing Game Mechanics (MRP Focus)

In the Manufacturing variant, teams operate against core SAP ERP objects:

| SAP Object | Role in Simulation |
| --- | --- |
| Material Master (MM03/MM01) | Defines finished goods, semi-finished goods, raw materials |
| Bill of Materials (BOM) | Defines component structure for each finished product |
| Work Center | Defines production capacity constraints |
| Routing | Defines the sequence of operations to manufacture a product |
| Production Order | Authorizes and tracks manufacturing execution |
| Purchase Requisition/Order | Procures raw materials from vendors |
| MRP Run (MD01/MD02) | Calculates net requirements and generates planned orders |

Students must interpret **MRP list** outputs, distinguishing between:

- Gross requirements (forecasted/actual demand)
- Scheduled receipts (open POs/production orders)
- Projected available balance
- Net requirements triggering new planned orders

$$\text{Net Requirement}_t = \text{Gross Requirement}_t - \text{Scheduled Receipt}_t - \text{Available Inventory}_{t-1}$$

#### Compressed Time Mechanics

A defining feature of ERPsim is **simulation compression**: real-world business processes that normally span weeks (procurement lead time, production lead time, customer payment cycles) are compressed into minutes or hours of simulated time, with a "SIM Day" typically representing a full day of virtual business activity. The instructor-facing ERPsim server accelerates the game clock and periodically triggers automated customer demand and market events.

#### Scoring and Market Dynamics

Teams compete on a shared virtual market where:

- Selling too aggressively into a market segment depresses achievable prices in that segment
- Stockouts result in lost sales and market share erosion
- Excess inventory incurs holding costs that erode margin
- A real-time dashboard (ERPsim's "Data Warehouse" reporting layer) shows team rankings by profitability, market share, and inventory turns

#### Technical Architecture

```mermaid
flowchart LR
    subgraph Client
        A[Student Team - SAP GUI / Fiori]
    end
    subgraph SAPBackend[SAP ERP Backend]
        B[ERPsim Game Engine - ABAP add-on]
        C[Transactional Tables - VBAK, MSEG, AUFK, etc.]
    end
    subgraph Reporting
        D[ERPsim Data Warehouse]
        E[Instructor Dashboard]
    end
    A -->|Executes transactions| B
    B -->|Writes/reads| C
    B -->|Triggers demand events| A
    C -->|ETL/extraction| D
    D --> E
```

### Comparative Analysis

| Dimension | Beer Game | ERPsim |
| --- | --- | --- |
| Underlying system | Abstract token/spreadsheet model | Live SAP ERP transactions |
| Learning focus | Bullwhip effect, systems thinking, decentralized decision-making | ERP transaction fluency, integrated MRP execution, cross-functional tradeoffs |
| Setup complexity | Low (paper, spreadsheet, or lightweight web app) | High (requires SAP client access, instructor-configured game instance) |
| Realism of MRP mechanics | Low (abstracted into simple order/ship cycle) | High (real MRP run, BOM explosion, routing/work center constraints) |
| Typical session length | 20–50 rounds, 1–3 hours | Multiple "SIM Days" across a 2–3 hour session, sometimes multi-session |
| Competitive element | Often cooperative/team-cost minimization | Explicitly competitive (market share, profitability ranking) |

### Pedagogical Value for MRP/ERP Curricula

**Key Points**

- The Beer Game isolates the *systemic/behavioral* causes of supply chain instability (bullwhip effect) without requiring any ERP software literacy.
- ERPsim isolates the *procedural/technical* skill of operating an actual MRP-driven manufacturing loop inside a commercial ERP system.
- Curricula that sequence the Beer Game before ERPsim allow students to first internalize *why* MRP and safety stock policies matter before learning *how* to execute them in SAP.
- Both games use round/day-based compression to allow multi-period dynamics (lead times, order cycles, demand variability) to be experienced within a single class session, which real-world MRP timeframes would not otherwise permit.

### Example Debrief Metrics Instructors Collect

**Example**

For a Beer Game session, a typical post-game debrief chart compares order variance by tier:

```mermaid
xychart-beta
    title "Order Variance by Supply Chain Tier (svg_diagram)"
    x-axis [Retailer, Wholesaler, Distributor, Factory]
    y-axis "Order Variance" 0 --> 100
    bar [10, 28, 55, 90]
```

For ERPsim, instructors typically export team-level KPIs: revenue, cost of goods sold, inventory turnover ratio, and stockout frequency, to compare production planning effectiveness across teams.

### Setup Considerations for Instructors

- **Beer Game**: Choose between physical (chips/cards), spreadsheet-driven, or hosted web versions depending on class size and remote/in-person format; predetermine delay lengths and whether a demand shock will be introduced.
- **ERPsim**: Requires a licensed ERPsim game server connected to a training-instance SAP client, SAP GUI or Fiori access provisioned for each student, and instructor-side configuration of game parameters (number of SIM Days, market segments, starting inventory/cash).

**Next Steps**

- Bullwhip Effect: Causes, Quantification, and Mitigation Strategies
- Safety Stock and Reorder Point Calculation under Demand Uncertainty
- SAP MRP Run Mechanics: MD01 vs MD02 and Planning Strategies
- Bill of Materials (BOM) Structures and Explosion Logic
- Demand Forecasting Methods for Production Planning
- Designing a Custom Classroom Supply Chain Simulation