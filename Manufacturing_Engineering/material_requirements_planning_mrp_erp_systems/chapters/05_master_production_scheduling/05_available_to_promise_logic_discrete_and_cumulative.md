## Available to Promise Logic: Discrete and Cumulative

### Definition and Purpose

Available-to-Promise (ATP) is the calculation that determines how much of a scheduled MPS quantity, in any given period, remains uncommitted and can be promised to new customer orders without altering the master production schedule. ATP is derived directly from the MPS and existing customer order backlog, and it serves as the primary mechanism by which Sales and order entry functions make realistic, executable delivery commitments — distinct from the Projected On Hand calculation, which answers a different question (is there enough total supply over time) rather than ATP's question (how much of *this period's* scheduled supply is still free to sell).

Two principal ATP calculation methods exist — **Discrete ATP** and **Cumulative ATP** — differing in whether unused availability from earlier periods carries forward to later periods.

### Discrete ATP

**Key Points**

- Discrete ATP calculates availability **independently for each period**, based only on that period's own MPS quantity minus the customer orders due in that same period — it does **not** carry forward unused availability from a prior period.
- This method is generally used within the **frozen zone** (inside the Demand Time Fence) and in the near-term portion of the trading zone, where each period's MPS quantity is treated as committed specifically to that period's execution and not fungible with other periods.
- Discrete ATP is calculated only in periods that contain a new MPS quantity (a new production/receipt event); periods without a new MPS quantity typically show zero or are left blank in a pure discrete calculation, since there is no new supply to promise in that period.

**Discrete ATP Formula (for a period with an MPS quantity):**

$$ATP_t = MPS_t - \sum_{i=t}^{t'} CO_i$$

where $MPS_t$ is the MPS quantity due in period $t$, and $\sum_{i=t}^{t'} CO_i$ is the sum of customer orders already booked from period $t$ up to (but not including) the next period that has its own new MPS quantity, $t'$.

**Example — Discrete ATP:**

|  | Week 1 | Week 2 | Week 3 | Week 4 |
| --- | --- | --- | --- | --- |
| MPS Quantity | 500 | 0 | 500 | 0 |
| Customer Orders | 300 | 100 | 250 | 50 |
| **Discrete ATP** | 100 | — | 200 | — |

**Step-by-step for Week 1:** Week 1 has a new MPS quantity (500). The next period with its own MPS quantity is Week 3, so orders from Week 1 and Week 2 (300 + 100 = 400) are subtracted from the Week 1 MPS quantity:

$$ATP_1 = 500 - (300 + 100) = 100$$

**Step-by-step for Week 3:** Week 3 has a new MPS quantity (500). Orders from Week 3 and Week 4 (250 + 50 = 300) are subtracted:

$$ATP_3 = 500 - (250 + 50) = 200$$

Week 2 and Week 4 show no discrete ATP value because they contain no new MPS quantity of their own — any available quantity from Week 1's batch that wasn't consumed by orders is only reflected in Week 1's ATP figure, not carried forward as a separate Week 2 value under pure discrete logic.

### Cumulative ATP

**Key Points**

- Cumulative ATP **carries forward** any unused availability from earlier periods into later periods, reflecting the reality that unsold inventory from an earlier MPS quantity remains physically available to sell in subsequent periods.
- This method is generally used in the **liquid/flexible zone** (beyond the Planning Time Fence) and often throughout the trading zone as well, where flexibility in delivery timing is assumed and total available inventory across a horizon is more relevant than period-specific batch identity.
- Cumulative ATP is calculated period by period, with each period's ending ATP balance becoming the starting point added to the next period's own discrete calculation.

**Cumulative ATP Formula:**

$$CumATP_t = CumATP_{t-1} + MPS_t - CO_t$$

where $CumATP_{t-1}$ is the prior period's cumulative available balance, $MPS_t$ is any new MPS quantity due in period $t$ (zero if none), and $CO_t$ is customer orders due in period $t$.

**Example — Cumulative ATP (same data as above):**

|  | Week 1 | Week 2 | Week 3 | Week 4 |
| --- | --- | --- | --- | --- |
| MPS Quantity | 500 | 0 | 500 | 0 |
| Customer Orders | 300 | 100 | 250 | 50 |
| **Cumulative ATP** | 200 | 100 | 350 | 300 |

**Step-by-step:**

$$CumATP_1 = 0 + 500 - 300 = 200$$



$$CumATP_2 = 200 + 0 - 100 = 100$$



$$CumATP_3 = 100 + 500 - 250 = 350$$



$$CumATP_4 = 350 + 0 - 50 = 300$$

Notice that Week 2 and Week 4 now show meaningful ATP values (100 and 300 respectively), reflecting the carry-forward of unused availability — a striking contrast to the discrete method, which showed no value in those periods at all.

### Comparing the Two Methods Side by Side

```mermaid
flowchart TD
    A[New Customer Order Inquiry] --> B{Which ATP method applies to this period?}
    B -->|Inside Demand Time Fence / near-term| C[Discrete ATP: check only this period's own MPS batch]
    B -->|Beyond Planning Time Fence / flexible zone| D[Cumulative ATP: check running total including carried-forward availability]
    C --> E[Promise only if this period's discrete ATP covers the request]
    D --> F[Promise if cumulative ATP through the requested period covers the request]
```

| Aspect | Discrete ATP | Cumulative ATP |
| --- | --- | --- |
| Carry-forward of unused supply | No | Yes |
| Typical zone of use | Frozen zone / near-term trading zone | Trading zone / liquid zone |
| Reflects batch-specific commitment | Yes — ties availability to a specific production run | No — treats availability as fungible across periods |
| Risk if misapplied | Understates availability in periods without new MPS lines | Can overstate near-term promise-ability if used too close to execution |
| Typical system behavior | Often shown blank/zero in non-MPS periods | Always populated every period |

### Practical Order Promising Workflow

**Key Points**

- When a new customer order inquiry arrives, the order promising logic checks ATP starting from the requested delivery period and, depending on the applicable zone/method, either checks that single period's discrete ATP or checks the cumulative ATP running total through that period.
- If sufficient ATP does not exist at the requested date, the system (or planner) typically looks forward to the next period(s) with positive ATP to identify the earliest date the order can genuinely be promised — this is the basis of automated **Capable-to-Promise (CTP)** extensions in more advanced systems, which additionally check capacity and material feasibility rather than only existing MPS/ATP figures. [Inference: CTP functionality and its exact integration with ATP varies significantly across ERP/APS platforms and is generally considered a more advanced capability than basic ATP]
- Because Discrete and Cumulative ATP can produce materially different answers for the same period (as shown in the example, Week 2 shows 0 under discrete but 100 under cumulative), it is important that Sales and order entry teams understand which method governs the zone they are promising into, to avoid either over-promising (using cumulative logic too far inside the frozen zone) or under-promising (using discrete logic unnecessarily far into the liquid zone).

### Common Pitfalls

- **Applying cumulative ATP inside the frozen zone**: This can lead to over-promising against inventory that is not actually flexible or interchangeable with a specific committed production batch, undermining the very stability the Demand Time Fence is designed to protect.
- **Applying discrete ATP throughout the entire liquid zone**: Unnecessarily conservative order promising in periods where genuine flexibility exists, potentially causing lost sales opportunities that a cumulative view would have correctly identified as available.
- **Negative ATP values left unresolved**: A negative ATP figure indicates that customer orders already exceed available supply in that period — a signal requiring either an MPS increase, a demand negotiation with the customer, or escalation, rather than being allowed to persist unaddressed in the schedule.
- **Ignoring the interaction with lot sizing**: Because ATP is directly tied to MPS quantities, a lot sizing policy (as discussed in Projected On Hand Inventory Calculation) that clusters MPS quantities into infrequent large batches will produce a discrete ATP pattern with long stretches of zero availability between batches, which may not reflect actual customer-facing responsiveness expectations.

**Conclusion**

Discrete and Cumulative ATP represent two distinct philosophies for translating a master production schedule into actionable, customer-facing order promises: Discrete ATP ties availability strictly to specific production batches for stability in the near-term, while Cumulative ATP treats availability as a fungible running total appropriate for the more flexible portion of the planning horizon. Correctly matching the ATP method to the appropriate time fence zone is essential for making delivery commitments that are both competitive and genuinely executable.

### Related Topics

- Demand Time Fence and Planning Time Fence
- Projected On Hand Inventory Calculation
- Purpose and Role of the Master Production Schedule
- Capable-to-Promise (CTP) and Advanced Order Promising
- Forecast Consumption Logic and Order Promising
- Lot Sizing Techniques: Lot-for-Lot, FOQ, and POQ