## Forecast Consumption and Order Netting


### Definition and Purpose

Forecast consumption is the process by which actual customer orders "consume" or reduce the statistical/forecasted demand within a demand management system, so that a planner can track how much of the originally forecasted demand remains unconsumed (not yet ordered) versus how much has already materialized as firm orders. Order netting is the closely related mechanism used to combine forecast and actual order data into a single net demand figure that feeds the Master Production Schedule (MPS) and, downstream, MRP — avoiding the error of planning production or procurement against forecast and actual orders as if they were entirely separate, additive demand streams.

### Why Forecast and Orders Cannot Simply Be Added Together

**Key Points**

- A forecast represents an *estimate* of what customers are expected to order over a future period; an actual customer order represents *realized* demand that has already occurred or been committed.
- As actual orders arrive, they are not new, additional demand on top of the forecast — they are typically the fulfillment of a portion of what was already anticipated by the forecast.
- If a planning system simply summed forecast quantity plus actual order quantity without netting, it would systematically **double-count demand**, leading to excessive planned production/procurement, inflated inventory, and distorted capacity requirements.
- Forecast consumption logic exists specifically to prevent this double-counting by determining, period by period, how much of the forecast has already been "used up" by firm orders.

### Basic Forecast Consumption Logic

**Key Points**

The simplest and most common forecast consumption rule replaces the forecast with the greater of the forecast or actual orders for a given period, and nets subsequent demand accordingly. A standard formulation for the net demand used in MPS/MRP planning for a given period:

$$Net\ Demand_t = \max(Forecast_t, \sum Actual\ Orders_t)$$

This "greater of" logic ensures:

- If actual orders for a period are less than the forecast, the system still plans to the forecast (since remaining forecast is presumed representative of yet-unplaced orders that will still arrive).
- If actual orders exceed the forecast, the system plans to the higher actual order quantity (since real, firm demand takes precedence over an estimate that has now been proven understated for that period).

**Example**

| Period | Original Forecast | Actual Orders Received | Net Demand (Greater-of Logic) |
| --- | --- | --- | --- |
| 1 | 500 | 480 | 500 |
| 2 | 500 | 520 | 520 |
| 3 | 500 | 150 (partial, period not yet complete) | 500 |
| 4 | 500 | 0 (future period) | 500 |

In Period 1, actual orders (480) fell short of forecast (500), so the system continues planning to 500, assuming the remaining 20 units of forecasted demand may still be realized as late-arriving orders within that period, or represents normal forecast variance. In Period 2, orders (520) exceeded the forecast, so planning shifts to the higher, firm number.

### Time Fences and the Forecast Consumption Window

**Key Points**

- Forecast consumption is typically bounded by **time fences** — defined points in the planning horizon that govern how forecast and order data interact.
- **Demand Time Fence (DTF)**: The point inside which actual customer orders are considered the primary/only driver of the MPS, and forecast is effectively ignored or heavily discounted, because there is presumed to be little or no remaining time for additional orders to materialize before production/shipment must occur.
- **Planning Time Fence (PTF)**: A further-out point beyond which the MPS is driven primarily by forecast, since firm orders this far out are typically sparse, and the planning system has more flexibility to adjust the schedule without disrupting committed production.
- Between the Demand Time Fence and the Planning Time Fence, both forecast and actual orders are typically combined using consumption logic (such as the greater-of rule above).

| Zone | Primary Demand Driver | Planner Flexibility |
| --- | --- | --- |
| Inside Demand Time Fence | Actual firm orders (forecast largely ignored) | Low — schedule changes are costly/disruptive |
| Between DTF and PTF | Consumed forecast + actual orders (netted) | Moderate |
| Beyond Planning Time Fence | Forecast (orders sparse or nonexistent) | High — schedule can be freely adjusted |

### Backward and Forward Consumption

**Key Points**

- **Forward consumption**: Actual orders received in a given period consume the forecast for that same period going forward, and if orders exceed the forecast in that period, the excess may also draw down (consume) forecast allocated to future periods, depending on the system's consumption rules.
- **Backward consumption**: Some forecast consumption logic allows an order received slightly after its originally forecasted period to still consume forecast from a prior period that was not fully used, rather than being treated purely as new demand in the period it was actually received — accommodating minor timing variance between when demand was forecast to occur and when the order was actually placed.
- The specific consumption window (how many periods forward and backward an order is permitted to draw against) is a configurable parameter in most ERP/MRP demand management modules, and the appropriate setting depends on typical order lead times and customer ordering behavior for the business.

### Order Netting in the Broader MRP Context

**Key Points**

Order netting, in the context of forecast consumption, refers specifically to the calculation of independent (top-level) demand feeding the MPS/MRP process. This is distinct from, but conceptually related to, the general MRP "netting" logic that calculates net requirements at each BOM level from gross requirements minus on-hand inventory and scheduled receipts (see standard MRP logic). The forecast/order netting discussed here occurs *upstream* of that BOM-level netting, determining what the correct top-level independent demand figure should be before it is exploded through the BOM.

### Illustrative Diagram: Forecast Consumption and Order Netting Flow (svg_diagram)

```mermaid
flowchart TD
    A[Statistical/Judgmental Forecast] --> D[Forecast Consumption Logic]
    B[Actual Customer Orders] --> D
    C[Time Fence Rules - DTF and PTF] --> D
    D --> E{Net Demand = greater of Forecast or Orders, per time zone}
    E --> F[Net Independent Demand]
    F --> G[Master Production Schedule - MPS]
    G --> H[MRP Explosion - BOM-level netting]
```

### Consequences of Poor Forecast Consumption Logic

**Key Points**

- **Overplanning (double-counting)**: If forecast is not properly reduced as actual orders arrive, both remain in the system as separate demand signals, inflating the MPS and cascading excess planned orders through MRP, leading to overproduction and excess inventory.
- **Underplanning**: Conversely, if consumption logic too aggressively reduces forecast the moment any order is received (rather than netting to the greater of the two), genuine remaining forecasted demand can be inadvertently dropped from the plan, risking stockouts for demand that materializes later in the period.
- **Nervousness**: Poorly tuned time fences or consumption windows can cause the MPS to shift erratically as new orders arrive, creating schedule instability that propagates disruptive change signals through MRP to purchasing and the shop floor (see MPS stability and time fence discussions).
- **Loss of visibility into forecast accuracy**: Without proper consumption tracking, it becomes difficult to separately monitor "how much of what we forecasted actually turned into real orders" — a metric relevant to ongoing forecast accuracy and Forecast Value Added analysis, since consumed-versus-unconsumed forecast is itself a diagnostic data point.

### Comparison: Consumption Logic Variants

| Consumption Rule | Formula/Logic | Typical Use Case |
| --- | --- | --- |
| Greater-of (Max) | $\max(Forecast, Orders)$ | Most common default; balances risk of over- and under-planning |
| Additive (no consumption) | $Forecast + Orders$ | Rarely appropriate; risks systematic double-counting |
| Orders-only inside DTF | Orders replace forecast entirely | Standard within the demand time fence, where forecast is presumed stale |
| Forecast-only beyond PTF | Forecast used regardless of (sparse) orders | Standard beyond the planning time fence |

### Practical Implementation Notes

- Most ERP/MRP systems implement forecast consumption as a configurable module tied to the demand management and MPS functions, with parameters for time fence lengths, consumption window (forward/backward periods), and the specific netting rule (greater-of being the most common default).
- Effective forecast consumption configuration requires alignment between the demand planning function (which owns the forecast) and the master scheduling function (which owns the MPS and time fence settings), since poorly coordinated settings between these two roles are a common source of the overplanning/underplanning/nervousness failure modes described above.
- Accurate forecast consumption tracking is a prerequisite for meaningful forecast accuracy measurement at the SKU level, since without it, it can be difficult to isolate "forecast error" from simple order-timing variance within a period.

**Related Topics**

- Master Production Scheduling (MPS)
- Time Fences and Planning Horizons
- MRP Logic: Netting, Lot-Sizing, and Time-Phasing
- Forecast Accuracy Metrics: MAD, MAPE, WMAPE, Bias, and Tracking Signal
- Forecast Value Added Analysis
- Available-to-Promise (ATP) and Order Promising
- Demand Management Process Design