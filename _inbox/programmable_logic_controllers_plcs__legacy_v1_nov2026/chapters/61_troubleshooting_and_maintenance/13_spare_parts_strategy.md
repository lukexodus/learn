## Spare Parts Strategy


### Prerequisites and Learning Progression

A spare parts strategy for PLC-based systems depends on several foundations. Each is listed with a short refresher so the later sections rest on firm ground.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| PLC hardware architecture | Spares map onto specific module types (power supply, CPU, I/O, communication, memory cards, terminal blocks). | A PLC system is built from a rack or backplane, power supply, CPU, I/O modules, communication modules, and field wiring interfaces. |
| Failure rate and MTBF | Spares quantity depends on how often parts fail. | Failure rate $\lambda$ is failures per unit time. For a constant rate, Mean Time Between Failures is $MTBF = 1/\lambda$. |
| Mean Time To Repair (MTTR) | Spares availability directly shapes repair time. | MTTR is the average time to restore function after a failure. It includes diagnosis, parts acquisition, replacement, and testing. |
| Asset criticality | It determines which parts deserve stock. | Criticality ranks the consequence of an asset's failure on safety, environment, production, and cost. |
| Preventive and predictive maintenance | Planned replacements create predictable spares demand. | Preventive tasks occur at fixed intervals. Predictive tasks are triggered by measured condition. |
| Probability basics (Poisson distribution) | Stock-sufficiency calculations use it. | The Poisson distribution gives the probability of observing $k$ random events in an interval when events occur at a constant average rate. |
| Configuration backup and restore | A spare without its configuration is only half a spare. | A backup contains the program, hardware configuration, network settings, and parameters needed to bring a replacement module into service. |

**Learning progression used in this reference**

1. We need the spare categories and the consequence-of-stockout idea first, because every stocking decision is a trade between holding cost and downtime cost.
2. Then criticality classification and demand estimation, because they decide what to stock and how many.
3. Then PLC-specific spares lists, because they turn the method into concrete items.
4. Then storage, lifecycle, obsolescence, and replacement readiness, because a stocked part must still work when it is installed.
5. Then governance, metrics, and documentation, because they keep the strategy alive.

### Starting Concrete: One Failed Module, Two Outcomes

Consider a digital output module in a packaging line that fails at 02:00 on a Saturday.

**Outcome A: no spare on site.** The technician diagnoses the failure in 30 minutes. The part must be ordered, and the supplier quotes 5 business days for delivery. The line is down through the weekend and into the following week.

**Outcome B: spare on site.** The technician diagnoses the failure in 30 minutes, retrieves the spare, replaces it, restores the configuration, and tests it in another 45 minutes. The line restarts at roughly 03:15.

The module price is identical in both outcomes. The difference is the cost of holding one unit in stock versus the cost of days of lost production. A spare parts strategy is the structured method for deciding, for every part, which outcome the plant is choosing.

```mermaid
flowchart LR
    A["Part fails"] --> B{"Spare available on site?"}
    B -->|"Yes"| C["Replace, restore configuration, test"]
    B -->|"No"| D["Order, wait for lead time, ship, then replace"]
    C --> E["Short downtime: MTTR about hours"]
    D --> F["Long downtime: MTTR includes lead time"]
```

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Spare part** | A replacement item held in readiness to restore a function after a failure or planned replacement. |
| **Critical spare** | A spare whose absence would cause unacceptable downtime, safety, or environmental consequence. |
| **Insurance spare** | A low-use, high-consequence item held because its stockout consequence is severe, even though demand is rare. |
| **Consumable** | An item used up regularly in normal operation (fuses, batteries, filters, terminal markers). |
| **Rotable** | A repairable item that cycles between service, repair, and stock (for example, drive modules sent to a repair center and returned). |
| **Lead time ($L$)** | Time between placing an order and receiving the part. |
| **Reorder point (ROP)** | Stock level at which a replenishment order is triggered. |
| **Safety stock** | Extra stock held to cover demand or lead-time variability. |
| **Min/max levels** | Minimum stock that triggers reorder, and maximum stock to which a reorder brings the inventory. |
| **Service level** | Probability that demand is met from stock during the replenishment cycle. |
| **Stockout** | A demand event for which no stock is available. |
| **Holding (carrying) cost** | Cost of keeping stock, including capital, storage, insurance, handling, and obsolescence risk. |
| **Obsolescence** | Loss of availability of a part because the manufacturer has discontinued it or ended support. |
| **Lifecycle status** | The vendor's stage for a product (active, mature or phase-out, discontinued, end of support). Names vary by vendor. |
| **Form, fit, and function (FFF)** | The criteria for judging whether a substitute can replace the original. |
| **Interchangeability** | Ability of a part to substitute for another without modification. |
| **Last-time buy (LTB)** | A final purchase of a discontinued part, sized to cover expected future needs. |
| **Kitting** | Pre-assembling the parts, tools, and documents needed for a specific task into one package. |
| **Bill of materials (BOM)** | A structured list of the items that make up a system or panel. |
| **Cannibalization** | Taking parts from one asset to repair another, usually undesirable because it hides shortages and creates undocumented configuration changes. |
| **Pooled spares** | A common stock shared across multiple identical assets or sites. |

### Why a Strategy Is Needed

Without a deliberate strategy, plants usually drift toward one of two bad states:

- **Under-stocking.** Money is saved until a critical failure produces long downtime. The saved inventory cost is small compared to the lost production.
- **Over-stocking.** Shelves fill with parts "just in case," tying up capital, hiding obsolescence, and degrading in storage.

The aim is the lowest total cost across holding cost, downtime cost, and risk, subject to safety and regulatory constraints.

**Total cost view**

$$C_{total} = C_{holding} + C_{stockout} + C_{ordering}$$

Increasing stock raises $C_{holding}$ and lowers $C_{stockout}$. The minimum of the sum is the economic target. In practice, safety-critical and long-lead-time items are pushed above the cost minimum by policy.

**Key Points**

- Spares decisions are risk decisions, not purchasing decisions.
- The cost of a stockout is dominated by downtime and consequence, not by the part price.
- A good strategy is item-specific: different parts receive different treatment.

### Spare Parts Categories for PLC Systems

| Category | Examples | Typical treatment |
| --- | --- | --- |
| **Critical control hardware** | CPUs, safety CPUs, power supplies, backplanes or racks, communication processors | On-site spare, tested, configuration ready |
| **I/O modules** | Digital input, digital output, analog input, analog output, specialty modules | On-site spare per module type, pooled across identical modules |
| **Network hardware** | Industrial switches, media converters, gateways, fiber transceivers, patch cables | On-site spare per model, preconfigured where possible |
| **Operator interface** | HMI panels, industrial PCs, touch screens, SSDs | On-site spare for critical stations, with software image |
| **Power and protection** | 24 VDC supplies, redundancy modules, UPS batteries, circuit breakers, fuses, surge protection | Stock fuses and breakers by rating, supplies by model |
| **Switching and relays** | Interposing relays, contactors, solid-state relays, terminal relays | Stock by type, sized to expected wear |
| **Drives and motion** | Variable frequency drives, servo drives, motor feedback devices | Spare for critical drives, or rotable pool, with parameter backup |
| **Field devices** | Proximity sensors, photoelectric sensors, limit switches, pressure and temperature transmitters, encoders, solenoid valves | Stock high-use and critical types |
| **Wiring accessories** | Terminal blocks, connectors, plug-in cables, ferrules, labels | Stock as consumables |
| **Memory and media** | Memory cards, programming cables, license dongles, adapters | Stock for fast restore |
| **Consumables** | Batteries (battery-backed models), fan units, filters | Stock with scheduled replacement |
| **Tools and test gear** | Calibrators, meters, programming laptop with software | Not spares, but part of replacement readiness |

**Key Points**

- Memory cards, license keys, and programming cables are easily forgotten but can block a restore.
- Sensors and actuators in the field often account for more failures than the PLC itself, so they deserve equal attention in the spares plan. [Unverified] This is a widely reported practitioner observation, and site failure history should confirm it for a specific plant.

### Criticality Classification

The first decision for each part is how much protection it deserves.

**Factors**

| Factor | Question |
| --- | --- |
| Safety and environment | Could the failure, or an extended outage, create a hazard or release? |
| Production impact | How much output or revenue is lost per hour of downtime? |
| Lead time | How long does it take to obtain a replacement? |
| Substitutability | Can a different part or another asset's part cover the function? |
| Failure likelihood | How often does this part fail? |
| Repair option | Can it be repaired locally, or only replaced? |

**A simple classification scheme**

| Class | Definition | Stocking policy |
| --- | --- | --- |
| **A** | Failure stops a key process, creates a safety or environmental issue, or has a long lead time | Always on site; tested; documented; possibly redundant in service |
| **B** | Failure degrades production or has a workaround; moderate lead time | On site or in a regional pool |
| **C** | Failure has low impact; short lead time; cheap | Minimal stock, or order on demand from a local distributor |
| **D** | Non-essential; obsolete without use | Do not stock; review for disposal |

**Example scoring**

Score each factor from 1 (low) to 5 (high), then combine. One simple index is:

$$Score = Consequence \times Lead\ time\ factor \times Likelihood$$

| Part | Consequence | Lead time factor | Likelihood | Score | Class |
| --- | --- | --- | --- | --- | --- |
| Main CPU | 5 | 4 | 2 | 40 | A |
| 24 VDC supply | 5 | 2 | 3 | 30 | A |
| Digital output module (shared type) | 4 | 3 | 3 | 36 | A |
| Proximity sensor (common type) | 2 | 1 | 4 | 8 | C |

**Arithmetic check:** $5 \times 4 \times 2 = 40$, $5 \times 2 \times 3 = 30$, $4 \times 3 \times 3 = 36$, $2 \times 1 \times 4 = 8$.

The thresholds that separate A, B, and C are local policy decisions. The scores are ordinal and subjective, so they should be set by a cross-functional group and reviewed against actual failure history. A part with a high safety consequence should be forced into Class A regardless of the numeric score.

**Checkpoint 1.** A part scores Consequence 3, Lead time factor 5, Likelihood 2. Compute the score and say whether it would rank above or below the 24 VDC supply in the table. (Answers at the end.)

### Estimating Demand

Spares quantities rest on an estimate of how many units will be needed during the period that matters, usually the supplier lead time.

**Sources of demand data**

- Work order history and failure records from the maintenance system
- Vendor failure rate data, expressed as MTBF or FIT (failures per $10^9$ device-hours)
- Planned replacements from preventive maintenance (battery changes, contactor replacement)
- Failure Mode and Effects Analysis results identifying high-wear and high-consequence items
- Installed base: the number of identical units in service

**Expected failures from failure rate**

For $n$ identical units each with constant failure rate $\lambda$ operating for time $t$, the expected number of failures is:

$$E[N] = n \cdot \lambda \cdot t$$

**Example**

A plant has 40 identical digital input modules. Each has $\lambda = 2000$ FIT $= 2\times10^{-6}$ per hour. Over one year (8760 h):

$$E[N] = 40 \times 2\times10^{-6} \times 8760 = 0.7008$$

So about 0.7 failures per year are expected from this module type. This is a statistical average, so actual failures in a given year may be zero, one, or several. Published failure rates are often optimistic compared with field experience. [Unverified] Practitioners commonly observe that field failure rates run higher than datasheet predictions because of environmental stress, installation defects, and operating conditions. Use site history to correct them.

**Demand during lead time**

If the failure rate of the population is $\Lambda = n\lambda$ per unit time and the replenishment lead time is $L$, the expected demand during lead time is:

$$\mu_L = \Lambda \cdot L$$

**Checkpoint 2.** A plant has 25 units of a module, each with $\lambda = 4\times10^{-6}$ per hour. What is the expected number of failures in one year of 8760 hours? (Answers at the end.)

### Sizing Stock with the Poisson Model

When failures occur randomly at a constant average rate, the number of failures $k$ during a period with mean $\mu$ follows a Poisson distribution:

$$P(k) = \frac{\mu^{k}\, e^{-\mu}}{k!}$$

The probability of needing no more than $s$ spares during that period is the cumulative sum:

$$P(N \le s) = \sum_{k=0}^{s} \frac{\mu^{k}\, e^{-\mu}}{k!}$$

This probability is the **service level** achieved by holding $s$ spares through that period. This model assumes independent failures at a constant rate. It does not hold well when failures are driven by a common cause (for example, a power surge hitting many modules at once) or by wear-out.

**Example**

Using the module population above, suppose the expected demand during the replenishment lead time is $\mu = 0.7$.

| Spares held $s$ | $P(N \le s)$ calculation | Service level |
| --- | --- | --- |
| 0 | $e^{-0.7}$ | 0.4966 |
| 1 | $e^{-0.7}(1 + 0.7)$ | 0.8442 |
| 2 | $e^{-0.7}(1 + 0.7 + 0.245)$ | 0.9659 |
| 3 | $e^{-0.7}(1 + 0.7 + 0.245 + 0.05717)$ | 0.9942 |

**Output**

With no spare, there is roughly a 50 percent chance of at least one stockout. One spare lifts coverage to about 84 percent, two to about 97 percent, and three to about 99 percent. Each additional spare gives a smaller improvement, which is the diminishing-returns pattern typical of spares sizing.

**Choosing the target**

| Class | Illustrative target service level |
| --- | --- |
| A | 99 percent or higher, or at least one tested spare regardless of calculation |
| B | About 90 to 95 percent |
| C | About 80 to 90 percent, or order on demand |

These targets are illustrative policy choices. For one unit of a critical single-point item, the calculation can show that even a very low expected demand justifies one spare, because the consequence of a stockout dominates.

**Pooling effect**

Holding spares as a shared pool across several identical assets reduces the total stock needed for the same service level, because random demand across assets partly cancels out. The benefit depends on the assets being truly identical and on the pool being physically reachable in time.

**Checkpoint 3.** Using $\mu = 0.7$, verify that $P(N \le 1) = e^{-0.7}(1 + 0.7)$ is about 0.844, given $e^{-0.7} \approx 0.4966$. (Answers at the end.)

### Reorder Logic and Inventory Policy

**Reorder point**

$$ROP = d \times L + S_{safety}$$

where $d$ is average demand per time unit, $L$ is lead time in the same time units, and $S_{safety}$ is safety stock.

**Safety stock for variable demand**

For approximately normal demand variation during lead time with standard deviation $\sigma_L$, safety stock for a chosen service level is:

$$S_{safety} = z \cdot \sigma_L$$

where $z$ is the standard normal quantile for the target service level, for example $z \approx 1.28$ for 90 percent and $z \approx 1.65$ for 95 percent. For very slow-moving parts, the normal approximation is poor, and the Poisson method above is preferable.

**Example**

A fuse type is used at 6 per month, lead time is 0.5 months, and $\sigma_L = 1.5$ units for a 95 percent target:

$$S_{safety} = 1.65 \times 1.5 \approx 2.5 \quad\Rightarrow\quad \text{round up to 3}$$



$$ROP = 6 \times 0.5 + 3 = 6$$

Reorder when stock reaches 6 units.

**Economic order quantity for consumables**

For steady-demand items, the classic EOQ formula balances ordering cost and holding cost:

$$Q^{*} = \sqrt{\frac{2 D S}{H}}$$

where $D$ is annual demand, $S$ is cost per order, and $H$ is annual holding cost per unit.

**Example**

With $D = 600$ units per year, $S = 25$ per order, and $H = 2$ per unit per year:

$$Q^{*} = \sqrt{\frac{2 \times 600 \times 25}{2}} = \sqrt{15000} \approx 122.5 \approx 123\ \text{units}$$

**Applicability:** EOQ suits regular consumables such as fuses, terminal blocks, and ferrules. It does not suit insurance spares with rare, high-consequence demand.

**Policy types**

| Policy | Description | Suited to |
| --- | --- | --- |
| **Min/max** | Reorder up to the max level when stock falls to the min level | General consumables |
| **Periodic review** | Check stock on a schedule and order what is needed | Low-value items on a regular round |
| **Two-bin or kanban** | When the first bin empties, reorder while using the second | Fuses, terminals, small parts |
| **One-for-one replenishment** | Every part used triggers an immediate reorder | Slow-moving, high-value critical spares |
| **Vendor-managed or consignment** | Supplier holds stock on site or nearby and charges on use | Items where the supplier supports it |

### PLC-Specific Spares List and Quantities

The table below illustrates a starting approach. Actual quantities depend on installed base, criticality, lead times, and site history.

| Item | Suggested approach | Notes |
| --- | --- | --- |
| CPU | One spare per CPU family used, tested | Match hardware revision and firmware; keep the matching program backup |
| Safety CPU or safety modules | One spare per type, handled per vendor and safety-standard procedures | Replacement in safety systems often requires validation steps; follow the safety manual |
| Power supplies (24 VDC) | One spare per model; more where many are in service | Include redundancy modules if used |
| Digital I/O modules | One spare per module type, shared across all identical modules | Confirm voltage rating, sinking or sourcing, and output type |
| Analog I/O modules | One spare per type | Confirm signal type and range configuration |
| Specialty modules (counter, motion, thermocouple) | One spare each | Often longer lead times |
| Communication modules | One spare per type | Keep network settings documented |
| Backplane or rack | One spare for racks that would stop a system if failed | Bulky but critical for some architectures |
| Memory cards | At least one blank, formatted, and one loaded with the current program, where used | Confirm card type is accepted by the CPU |
| Network switches | One spare per model, preconfigured | Store the configuration file |
| HMI | One spare for critical stations, or a spare SSD or image | Keep the software image current |
| Fuses | Stock all ratings in use, at least two to three times the largest typical use | Include both field and panel fuses |
| Interposing relays | Stock a number proportional to installed count | Include sockets |
| Contactors | Stock for critical drives and high-cycle loads | Plan with usage counters |
| Terminal blocks and connectors | Stock by type | Often needed during repair |
| Cables | Pre-made communication and sensor cables | Long cables suit a lead-time-driven stock |
| Programming cable and adapter | Keep one in a known location | Test periodically |
| Batteries | Stock as per replacement schedule (battery-backed models only) | Rotate by date; observe shelf life |

**Key Points**

- Match hardware revision and firmware before replacement. Some modules are backward compatible only within certain revisions, and firmware mismatches can prevent operation.
- Spare quantities for I/O modules are driven mainly by the number of module types, not by the number of channels.

### Replacement Readiness: Making a Spare Actually Usable

A spare on the shelf is only an asset if it can be installed and put into service quickly. A strategy should address everything between the shelf and a running system.

**Readiness checklist**

| Element | Why it matters |
| --- | --- |
| Matching firmware and hardware revision | Prevents incompatibility |
| Current program and configuration backup | Allows fast restore |
| Documented module addressing, node names, and network settings | Many modules need an address or name assigned on replacement |
| Licenses and software versions | A replacement CPU or HMI may need a license transfer or reactivation |
| Spare memory cards loaded and tested | Allows card-based restore |
| Replacement procedure written and tested | Removes guesswork during an outage |
| Required tools and cables nearby | Prevents delays |
| Authorization and passwords available through a controlled process | Allows access during an outage |
| Verified restore test | Proves the whole chain works |

**Replacement procedure sketch (generic)**

1. Confirm the failure and identify the faulty module from diagnostics.
2. Check lockout/tagout requirements and isolate energy sources as required.
3. Record or photograph wiring and switch settings if they are not already documented.
4. Remove the faulty module and install the spare of identical type and revision.
5. Restore address, name, or configuration as the platform requires.
6. Restore power, verify diagnostics are clear, and perform a functional test of the affected I/O.
7. Confirm no forced I/O or temporary changes remain.
8. Update the work order, spare inventory, and documentation.
9. Start the replenishment of the used spare.

```mermaid
flowchart TD
    A["Failure detected"] --> B["Diagnose: confirm module fault"]
    B --> C["Isolate and lock out"]
    C --> D["Retrieve matching spare"]
    D --> E["Install and restore configuration"]
    E --> F["Functional test"]
    F --> G{"Test passed?"}
    G -->|"Yes"| H["Return to service"]
    G -->|"No"| I["Re-diagnose: wiring, config, or second fault"]
    H --> J["Update records and trigger replenishment"]
    I --> B
```

**Key Points**

- Many replacement delays come from missing configuration, licenses, or passwords, not from a missing module.
- A restore test on a spare or test rig proves the process before a real outage depends on it.

### Storage and Handling

| Concern | Practice |
| --- | --- |
| **Electrostatic discharge (ESD)** | Keep modules in anti-static packaging; handle at an ESD-safe workstation or with a wrist strap |
| **Temperature and humidity** | Store within the manufacturer's storage ranges, avoiding condensation |
| **Dust and contamination** | Keep sealed in original packaging or clean cabinets |
| **Battery shelf life** | Store batteries as the manufacturer recommends and rotate by date code |
| **Electrolytic capacitor aging** | [Unverified] Long-stored electronics with electrolytic capacitors may need periodic powering to maintain capacitor condition. Follow vendor guidance. |
| **Labeling** | Label with part number, description, revision, firmware version, location, and date received |
| **Organization** | Use defined shelf locations and bin labels so parts can be found quickly in an emergency |
| **Security and access** | Control access and log withdrawals so stock accuracy is maintained |
| **Fire and environmental protection** | Store in appropriate cabinets with fire protection per site policy |
| **First in, first out** | Use older stock first for date-sensitive items |

**Spare part testing**

Where practical, test spares at defined intervals:

- Power-up checks of CPUs and communication modules
- Functional I/O tests using a test rig
- Inspection of packaging, labels, and visible condition

Testing intervals depend on the part type and vendor guidance. Excessive handling can itself cause damage, so the interval should balance risk and benefit.

### Lifecycle and Obsolescence Management

Industrial automation products have finite commercial lives. A part available today may become hard to obtain within years, while the installed system may be expected to run for decades.

**Typical vendor lifecycle stages**

Stage names vary between vendors, but the general pattern is:

| Stage | General meaning | Planning response |
| --- | --- | --- |
| Active | Product is sold and fully supported | Normal stocking |
| Mature or phase-out | Product still sold, with successor announced | Begin planning migration; evaluate stock increases for installed base |
| Discontinued or end of sale | Product no longer sold | Last-time buy decision; accelerate migration |
| End of support | Vendor no longer provides service or repairs | Rely on stock, third-party repair, or migration |

Check the specific vendor's lifecycle notices for exact terms and dates.

```mermaid
flowchart LR
    A["Active"] --> B["Mature or phase-out announced"]
    B --> C["End of sale"]
    C --> D["End of support"]
    B -.-> E["Plan: evaluate migration and stock"]
    C -.-> F["Plan: last-time buy and migration schedule"]
    D -.-> G["Plan: stock, third-party repair, or replace system"]
```

**Lifecycle register**

Maintain a register listing, for every part model in service:

- Vendor and model
- Installed quantity and locations
- Current lifecycle status and announced dates
- Successor product and compatibility notes
- On-hand spares
- Planned action and responsible owner
- Date last reviewed

**Last-time buy sizing**

A last-time buy estimates future demand over the intended remaining service life:

$$Q_{LTB} = n \cdot \lambda \cdot T_{remaining} + S_{safety} - Q_{onhand}$$

**Example**

A discontinued module has 30 units installed, $\lambda = 3\times10^{-6}$ per hour, and the plant plans to keep the system for 8 more years ($T_{remaining} = 8 \times 8760 = 70080$ h). The plant keeps a safety stock of 2 and has 1 on hand:

$$n\lambda T = 30 \times 3\times10^{-6} \times 70080 = 6.3072$$



$$Q_{LTB} = 6.3072 + 2 - 1 \approx 7.3 \quad\Rightarrow\quad \text{buy 8}$$

Because failure rates tend to rise as equipment ages, and because field rates often exceed datasheet predictions, a margin above the computed figure is common. The margin is a judgment call, and it must be weighed against holding cost and storage degradation over the period.

**Options when a part becomes obsolete**

| Option | Benefit | Risk or cost |
| --- | --- | --- |
| Last-time buy | Preserves the existing system | Capital tied up; storage degradation; demand uncertainty |
| Direct successor module | Minimal change if vendor states compatibility | Verify electrical, mechanical, and software compatibility |
| Third-party repair | Extends life of existing modules | Quality varies; check warranties and testing |
| Refurbished or surplus parts | Lower cost, immediate availability | Unknown history; counterfeit risk; limited warranty |
| Partial migration | Spreads cost over time | Mixed-generation systems increase complexity |
| Full system migration | Resets the lifecycle | Highest cost and project effort |

**Key Points**

- Migration planning should begin when a part reaches the mature or phase-out stage, not after the last-time buy window closes.
- Counterfeit and gray-market parts are a recognized risk in industrial electronics. Prefer authorized distributors, and verify authenticity for critical parts.
- A migration project needs lead time for design, procurement, programming, testing, and commissioning, so waiting until the last spare is used is too late.

### Sourcing and Supplier Strategy

| Consideration | Practice |
| --- | --- |
| **Authorized distributors** | Prefer them for authenticity, warranty, and technical support |
| **Multiple sources** | Identify an alternative supplier for critical parts where possible |
| **Lead time agreements** | Negotiate stated lead times and expedite options for critical items |
| **Emergency supply** | Know the vendor's emergency or after-hours supply route, and test the contact process |
| **Local stock** | Identify local distributors who hold common parts |
| **Vendor-managed inventory or consignment** | Consider where the volume and relationship justify it |
| **Repair services** | Qualify repair vendors for items where repair is cost-effective |
| **Service contracts** | Evaluate support agreements that include spare parts or response times |
| **Standardization** | Reduce the number of different part types in the plant |
| **Warranty tracking** | Record warranty periods so failures within the term are claimed |
| **Counterfeit controls** | Inspect incoming parts for labeling, packaging, and serial number consistency |

**Standardization**

Standardizing on fewer module types, vendors, and platforms reduces the number of distinct spares needed. A plant with 5 module types needs fewer spares than one with 25, even if the total channel count is the same. Standardization has trade-offs, since a single-vendor approach increases dependence on that vendor, so the decision should consider supplier risk as well.

### Make, Repair, or Replace: Repair Economics

Some items can be repaired rather than replaced.

**Repair versus replace comparison**

$$\text{Repair is favored when } C_{repair} + C_{downtime,repair} < C_{new} + C_{downtime,new}$$

Where each side includes cost and the downtime consequence of the turnaround time.

**Example**

A drive module costs 4800 new, with 3 days lead time. Repair costs 1500 with a 10 day turnaround. If a spare is on hand, downtime is the same for both options, so the comparison reduces to repair cost versus replacement cost: 1500 versus 4800, favoring repair and keeping the repaired unit as the replacement spare.

**Rotable pool**

For repairable high-value items, maintain a rotable pool. The failed unit goes to repair while a spare enters service, and the repaired unit returns to the pool. Pool size depends on repair turnaround time and failure frequency:

$$\mu_{repair} = \Lambda \cdot T_{turnaround}$$

where $\Lambda$ is the failure rate of the population and $T_{turnaround}$ is the total repair cycle time. The Poisson sizing method then applies to $\mu_{repair}$.

### Cost Analysis and Justification

**Cost elements**

| Cost | Components |
| --- | --- |
| **Holding cost** | Capital cost (the cost of money tied up), storage space, handling, insurance, obsolescence risk, shrinkage |
| **Ordering cost** | Purchase processing, shipping, receiving inspection |
| **Stockout cost** | Lost production, overtime, expedited shipping, quality issues, safety or regulatory consequences |

A commonly cited rule of thumb is that annual holding cost is a substantial fraction of unit value, often quoted in the range of 15 to 30 percent of inventory value per year. [Unverified] This range varies by organization and industry, so use the organization's own figures.

**Justifying a critical spare**

$$\text{Expected annual stockout cost without spare} = P_{fail} \times C_{downtime}$$



$$\text{Expected annual holding cost with spare} = V \times h$$

where $P_{fail}$ is the probability of at least one failure per year, $C_{downtime}$ is the cost of the resulting outage, $V$ is the spare value, and $h$ is the annual holding rate.

**Example**

A CPU spare costs $V = 3000$. A line outage with a long lead time costs $C_{downtime} = 80000$. The annual probability of a CPU failure is estimated at $P_{fail} = 0.05$. The annual holding rate is $h = 0.25$.

$$P_{fail} \times C_{downtime} = 0.05 \times 80000 = 4000$$



$$V \times h = 3000 \times 0.25 = 750$$

The expected annual cost of having no spare (4000) is well above the annual cost of holding it (750), so the spare is justified. If a safety or environmental consequence is involved, the case is stronger still.

**Counter-example for a low-value item**

A proximity sensor costs 40, can be bought locally the same day, and a stoppage of one hour costs 500 with a failure probability of 0.3 per year. Expected annual cost of no spare, assuming a same-day purchase adds roughly one hour of downtime, is $0.3 \times 500 = 150$, versus holding cost of $40 \times 0.25 = 10$. Here a spare is still cheap enough to justify. The decision changes only when the part is almost never used or can be obtained in minutes.

**Checkpoint 4.** Using the CPU example, if holding cost rises to $V \times h = 3000 \times 0.40 = 1200$, is the spare still justified? (Answers at the end.)

### Governance, Roles, and Process

| Role | Responsibility |
| --- | --- |
| **Maintenance or reliability engineer** | Owns the criticality analysis and stocking rules |
| **Storeroom or inventory lead** | Maintains stock accuracy, storage conditions, and issue logs |
| **Controls engineer** | Maintains configuration backups, compatibility notes, and replacement procedures |
| **Purchasing** | Manages suppliers, lead times, and ordering |
| **Operations or production** | Provides downtime cost and priority input |
| **Safety representative** | Reviews spares for safety-related functions |
| **IT or OT security** | Reviews license, account, and access handling for replacement devices |

**Process loop**

```mermaid
flowchart TD
    A["Maintain asset register and BOM"] --> B["Classify criticality"]
    B --> C["Estimate demand and lead time"]
    C --> D["Set stock levels and policies"]
    D --> E["Procure, receive, inspect, store"]
    E --> F["Issue against work orders"]
    F --> G["Replenish used stock"]
    G --> H["Review KPIs, failure history, lifecycle notices"]
    H --> I{"Changes needed?"}
    I -->|"Yes"| B
    I -->|"No"| F
```

**Control practices**

- Issue every part against a work order so consumption data is accurate.
- Perform cycle counts, counting a portion of stock regularly to catch discrepancies.
- Set a policy for returning unused parts and handling parts removed from service.
- Review the spares list after plant modifications, new equipment installations, and vendor lifecycle announcements.
- Review slow-moving and no-movement items on a defined schedule to decide on retention or disposal.
- Define a controlled process for emergency withdrawals outside normal hours.

**Handling removed (failed) parts**

- Label failed parts clearly and segregate them from good stock.
- Record the failure symptoms and the context to feed failure analysis.
- Decide whether to repair, return under warranty, or scrap.
- Wipe or protect any stored data, such as program data on memory cards or removable media, before sending parts externally.

### Key Performance Indicators

| KPI | Formula or definition | What it shows |
| --- | --- | --- |
| **Fill rate (service level)** | $\dfrac{\text{demands met from stock}}{\text{total demands}} \times 100\%$ | How often a needed part was available |
| **Stockout count** | Number of events with no stock | Strategy gaps |
| **Inventory accuracy** | $\dfrac{\text{items with count matching record}}{\text{items counted}} \times 100\%$ | Record reliability |
| **Inventory turnover** | $\dfrac{\text{annual cost of parts issued}}{\text{average inventory value}}$ | How actively stock is used |
| **Inventory value** | Total value of stock held | Capital commitment |
| **Obsolete or non-moving stock** | Value or count of items with no movement for a defined period | Excess and risk |
| **Downtime attributed to part unavailability** | Hours of outage waiting for parts | Direct business impact |
| **Mean time to repair** | Average repair time, including parts wait | Overall responsiveness |
| **Emergency purchase rate** | Share of purchases made as expedited orders | Planning quality |
| **Spares restore test pass rate** | Share of tested spares that restored successfully | Readiness |

**Example**

Over a year, 50 demands arrived and 46 were met from stock:

$$\text{Fill rate} = \frac{46}{50} \times 100\% = 92\%$$

Annual cost of parts issued was 60000, and average inventory value was 150000:

$$\text{Turnover} = \frac{60000}{150000} = 0.4$$

**Interpreting turnover**

Low turnover is expected for insurance spares, since they are held for rare events. A low turnover figure alone does not prove over-stocking. It should be reviewed alongside criticality and lead time. A high fill rate on Class A items, together with falling downtime from part unavailability, is a better sign of strategy effectiveness than turnover alone.

### Documentation and Records

**Spare parts record fields**

| Field | Purpose |
| --- | --- |
| Part number and description | Identification |
| Manufacturer and revision or firmware | Compatibility |
| Compatible and substitute parts | Alternatives |
| Used in (asset tags) | Links spare to installed equipment |
| Criticality class | Policy driver |
| Min, max, reorder point | Inventory rules |
| Lead time and preferred suppliers | Replenishment |
| Location and bin | Retrieval |
| Quantity on hand | Availability |
| Unit cost | Valuation |
| Lifecycle status and dates | Obsolescence planning |
| Last tested date and result | Readiness |
| Replacement procedure reference | Execution |
| Warranty information | Claims |

**Link to maintenance records**

- Link each spare to the assets and failure modes it covers.
- Link replacement procedures and configuration backups to each spare entry.
- Record consumption against work orders so demand data feeds back into stock levels.

### Common Pitfalls and Best Practices

**Pitfalls**

- Basing stock on part price rather than consequence of stockout.
- Holding a spare module without the matching firmware, configuration, license, or memory card.
- Never testing spares, or never testing the restore process.
- Ignoring vendor lifecycle notices until parts are unobtainable.
- Cannibalizing parts from other assets, which hides shortages and creates undocumented configuration drift.
- Stocking many unique part types because of weak standardization.
- Counting on a single supplier with no alternative for critical parts.
- Buying from unverified sources and receiving counterfeit parts.
- Poor storage conditions causing ESD damage, corrosion, or degraded batteries.
- Not recording consumption, so demand data is unreliable.
- Treating all parts equally, which wastes money on trivial items and under-protects critical ones.
- Forgetting accessories such as programming cables, adapters, memory cards, and license keys.
- Using the Poisson or normal model blindly when failures are actually driven by common causes or wear-out.
- Assuming the datasheet failure rate reflects field conditions.

**Best practices**

- Classify parts by criticality and set service-level targets per class.
- Estimate demand from site history, corrected against vendor data.
- Keep one tested, configuration-ready spare for every single-point critical module type.
- Maintain firmware, revision, and compatibility records for every spare.
- Keep configuration backups and restore-test them on spares or a test rig.
- Maintain a lifecycle register and plan migration when parts reach the mature stage.
- Use authorized sources, and inspect incoming critical parts.
- Standardize part types where it makes technical and commercial sense.
- Store parts correctly, with ESD protection and date-controlled rotation.
- Issue every part against a work order and run regular cycle counts.
- Review the strategy against KPIs, failures, and plant changes at least annually.
- Include spares readiness in shutdown and disaster-recovery planning.
- Keep safety procedures central, including lockout/tagout and validation steps for safety-related replacements.

### Understanding Checkpoints Recap

**Checkpoint Answers**

1. Score: $3 \times 5 \times 2 = 30$. It equals the 24 VDC supply score of 30, so it ranks the same, not above or below. Whether it is Class A depends on the local thresholds, and the long lead time factor of 5 would be a reason to review it carefully.
2. $E[N] = 25 \times 4\times10^{-6} \times 8760 = 0.876$ failures per year.
3. $e^{-0.7}(1 + 0.7) = 0.4966 \times 1.7 = 0.8442$, which is about 0.844, matching the table.
4. Expected annual cost without a spare is 4000, versus holding cost of 1200. The spare is still justified because 4000 is greater than 1200.

**Conclusion**

A spare parts strategy for PLC systems converts a list of installed equipment into a risk-based stocking plan. It begins with criticality and demand, sizes stock using lead time and probability, and treats readiness as more than shelf presence by covering firmware, configuration, licenses, storage, and tested restore procedures. It accounts for the full lifecycle of each part, including obsolescence and migration, and it is sustained by governance, accurate records, and KPI review. The strategy is only as good as its data and feedback: consumption records, failure history, vendor notices, and restore-test results continuously refine what is stocked, how much, and where.

**Related Topics**

- Failure Mode and Effects Analysis for identifying critical parts
- Preventive and Predictive Maintenance Planning for demand forecasting
- Asset criticality assessment methods
- Lifecycle management and obsolescence planning for automation platforms
- PLC program backup, restore, and version control
- Controller and module replacement procedures
- Redundant controller architectures and hot-swappable modules
- Poisson and reliability-based inventory modeling
- CMMS and inventory management configuration
- Counterfeit electronic component detection
- Repair and refurbishment of industrial automation modules
- Migration planning between PLC platform generations
- Electrostatic discharge control for electronic spares