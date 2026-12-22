## Cost Versus Availability Tradeoffs


### Overview

Every increment of availability in a PLC-based control system has a price: more hardware, more engineering, more testing, more maintenance, and more complexity. The relationship is not linear. Early investments (a spare module on the shelf, a redundant power supply) buy large availability gains cheaply. Later investments (full triple modular redundancy, geographically separated control rooms) buy progressively smaller gains at progressively higher cost. The engineering task is to find the point where the marginal cost of additional availability equals the marginal value of the downtime it avoids.

This topic covers how to quantify availability, how to price downtime, how to compare redundancy options economically, and how to avoid both under-investment (outages that cost more than the redundancy would have) and over-investment (redundancy that is never justified or never tested).

**Terminology refresher**

- **Availability ($A$)**: the fraction of time a system can perform its required function, $A = \frac{MTBF}{MTBF + MTTR}$, where $MTBF$ is mean time between failures and $MTTR$ is mean time to repair.
- **Downtime**: the time during which the function is unavailable, usually expressed per year.
- **Single point of failure (SPOF)**: a component whose failure alone stops the function.
- **Redundancy**: extra elements beyond the minimum needed, such as a hot standby controller, a duplicate power supply, or a second network path.
- **Hot / warm / cold standby**: a backup that is running and synchronized, running but not synchronized, or not running, respectively.
- **CAPEX / OPEX**: capital expenditure (purchase and installation) and operating expenditure (maintenance, energy, support contracts, staffing).
- **Total cost of ownership (TCO)**: all costs over the system's life, not only the purchase price.
- **Net present value (NPV)**: the sum of future cash flows discounted to today's value.
- **Spurious trip**: an unwanted process shutdown caused by a false or faulty signal, relevant when comparing voting architectures such as 1oo2 and 2oo3.
- **Recovery Time Objective (RTO)**: the maximum tolerable time to restore a function after a failure.

> All cost figures, failure rates, and prices in this material are illustrative. Actual values vary by vendor, region, contract terms, plant, and time. Use site data and vendor documents for real decisions.

### The Availability Cost Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" role="img">
<title>Availability Cost Curve and Optimum (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Availability Cost Curve and Optimum (svg_diagram)</text>
<line x1="80" y1="340" x2="640" y2="340" stroke="#333333" stroke-width="2" />
<line x1="80" y1="340" x2="80" y2="50" stroke="#333333" stroke-width="2" />
<text x="360" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Availability level (more nines to the right)</text>
<text x="28" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 28 195)">Annual cost</text>
<path d="M 100 310 C 250 290, 400 230, 450 170 S 560 80, 620 55" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="560" y="60" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Cost of redundancy</text>
<path d="M 100 60 C 220 90, 300 190, 400 260 S 540 320, 620 330" fill="none" stroke="#2874a6" stroke-width="3" />
<text x="190" y="64" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2874a6">Expected downtime loss</text>
<path d="M 100 200 C 200 210, 280 235, 340 245 S 420 235, 470 205 S 560 130, 620 100" fill="none" stroke="#1e8449" stroke-width="3" stroke-dasharray="7,4" />
<text x="520" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e8449">Total cost</text>
<line x1="340" y1="245" x2="340" y2="340" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<circle cx="340" cy="245" r="5" fill="#1e8449" />
<text x="340" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Economic optimum</text>
<text x="350" y="396" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Schematic only; shapes depend on process, architecture, and cost data</text>
</svg>

The total annual cost is the sum of the cost of redundancy (rising with availability) and the expected loss from downtime (falling with availability):

$$C_{total}(A) = C_{redundancy}(A) + C_{downtime}(A)$$

The economic optimum is where the marginal cost of one more increment of availability equals the marginal reduction in downtime loss:

$$\frac{dC_{redundancy}}{dA} = -\frac{dC_{downtime}}{dA}$$

In practice, discrete architecture options are compared rather than a continuous curve, but the logic is identical.

**Key Points**

- Availability gains follow diminishing returns: each additional "nine" typically costs far more than the previous one.
- The optimum depends on the cost of downtime, which varies by orders of magnitude between processes.
- Redundancy has a cost beyond purchase price: complexity, testing, and additional failure modes.

### Expressing Availability

#### Nines and Downtime

| Availability | Common name | Downtime per year | Downtime per month (30 d) |
| --- | --- | --- | --- |
| 99% | Two nines | 87.6 h | 7.2 h |
| 99.9% | Three nines | 8.76 h | 43.2 min |
| 99.99% | Four nines | 52.6 min | 4.32 min |
| 99.999% | Five nines | 5.26 min | 25.9 s |
| 99.9999% | Six nines | 31.5 s | 2.59 s |

The conversion is:

$$T_{down} = (1 - A) \times 8760\ \text{h/year}$$

#### Series and Parallel Combination

Components that are all required (a chain) combine in series. Components where any one suffices combine in parallel:

$$A_{series} = \prod_{i=1}^{n} A_i$$



$$A_{parallel} = 1 - \prod_{i=1}^{n} (1 - A_i)$$

**Example**

A control loop requires a sensor, an input module, a controller, an output module, and an actuator. Illustrative availabilities: sensor 0.9990, input module 0.99995, controller 0.9998, output module 0.99995, actuator 0.9985.

$$A_{loop} = 0.9990 \times 0.99995 \times 0.9998 \times 0.99995 \times 0.9985 \approx 0.99720$$

Annual downtime: $(1 - 0.99720) \times 8760 \approx 24.5$ h.

The controller contributes only about 1.75 h of that downtime. Duplicating it improves the total modestly, whereas the sensor and actuator dominate. This is the most important lesson of cost-effective design: improve the weakest, most expensive-to-lose links first, not the most technologically interesting ones.

### Pricing Downtime

#### Cost of Downtime Components

| Cost element | Description | Typical driver |
| --- | --- | --- |
| Lost production | Output not produced during the stoppage and recovery | Throughput times margin per unit |
| Scrap and rework | Product spoiled by an interrupted batch or run | Batch size, material value |
| Restart losses | Energy, time, and materials to return to steady state | Process type |
| Labor | Idle operators plus emergency repair crews | Headcount, overtime rates |
| Contractual penalties | Late delivery or service-level penalties | Contract terms |
| Equipment damage | Stress from abnormal shutdown (thermal cycling, water hammer) | Process hazards |
| Safety and environmental | Incident costs, regulatory exposure | Hazard class |
| Reputation and lost customers | Longer-term revenue effects | Market |

#### Downtime Cost Model

$$C_{downtime} = \lambda_{outage} \times (T_{outage} \times R_{loss} + C_{fixed})$$

where $\lambda_{outage}$ is the expected number of outages per year, $T_{outage}$ is the duration per outage (including restart), $R_{loss}$ is the loss rate per hour, and $C_{fixed}$ is the fixed cost per event (scrap, cleanup, call-out).

**Example**

A packaging line produces 12,000 units per hour with a contribution margin of $0.40 per unit, so $R_{loss} = \$4{,}800$ per hour. Each outage costs a fixed $3,000 in scrap and call-out, and the restart adds 30 minutes to the outage duration.

For a single-controller design with an expected 0.4 controller failures per year and a mean repair of 4 h plus 0.5 h restart, $T_{outage} = 4.5$ h:

$$C_{downtime} = 0.4 \times (4.5 \times 4800 + 3000) = 0.4 \times 24{,}600 = \$9{,}840\ \text{per year}$$

For a hot standby design where 97% of failures are covered by switchover with a 0.5 s interruption that causes no stoppage, only the uncovered 3% cause a 4.5 h outage:

$$C_{downtime} = 0.4 \times 0.03 \times 24{,}600 \approx \$295\ \text{per year}$$

The annual saving is about $9,545. If the redundancy premium (second controller, redundancy hardware, extra engineering, annualized) is less than this, the investment pays back on controller failures alone.

> The coverage figure of 97% is an illustrative assumption. Real coverage depends on diagnostics and the failure mode distribution, and it is often lower for software faults and common-cause events.

### Cost Elements of a Redundant Design

#### CAPEX

| Element | Examples |
| --- | --- |
| Duplicate hardware | Second controller, redundant I/O modules, second power supply, extra switches |
| Redundancy-specific hardware | Synchronization modules and cables, redundancy decoupling modules, special racks |
| Software and licenses | Redundancy options, additional SCADA server licenses, historian licenses |
| Engineering | Design, FMEA, configuration of synchronization, takeover logic, alarms |
| Installation | Additional cabling, cabinet space, separate routing, power feeds |
| Testing | FAT and SAT fault-injection testing, measurement equipment |
| Training | Operator and maintenance staff |

#### OPEX

| Element | Examples |
| --- | --- |
| Maintenance | More components to inspect, replace, and update |
| Spares | Extra spare modules and matching firmware inventory |
| Support contracts | Vendor support, call-out agreements |
| Periodic testing | Proof tests, switchover exercises, resynchronization rehearsals |
| Energy and space | Additional power and cooling |
| Change management | Every change must be applied to and tested on both elements |
| Cybersecurity | More nodes to patch and monitor |

#### Annualized Cost

To compare one-off and recurring costs, convert CAPEX to an equivalent annual cost using the capital recovery factor:

$$CRF = \frac{i(1+i)^n}{(1+i)^n - 1}$$



$$C_{annual} = CAPEX \times CRF + OPEX_{annual}$$

where $i$ is the discount rate and $n$ is the system lifetime in years.

**Example**

CAPEX of $60,000 for redundancy, $i = 8\%$, $n = 15$ years, and OPEX of $4,000 per year:

$$CRF = \frac{0.08 \times 1.08^{15}}{1.08^{15} - 1} = \frac{0.08 \times 3.1722}{2.1722} \approx 0.1168$$



$$C_{annual} = 60000 \times 0.1168 + 4000 = 7008 + 4000 \approx \$11{,}008\ \text{per year}$$

This must be weighed against the expected annual downtime savings.

### Economic Decision Methods

#### Net Present Value and Payback

$$NPV = -CAPEX + \sum_{t=1}^{n} \frac{S_t - OPEX_t}{(1+i)^t}$$

where $S_t$ is the avoided downtime loss in year $t$. For constant annual values $S$ and $OPEX$:

$$NPV = -CAPEX + (S - OPEX)\cdot\frac{1 - (1+i)^{-n}}{i}$$

The simple payback period is:

$$T_{payback} = \frac{CAPEX}{S - OPEX}$$

**Example**

CAPEX = $60,000, annual avoided loss $S = \$25,000$, annual extra OPEX = $4,000, $i = 8\%$, $n = 15$:

$$\text{Annuity factor} = \frac{1 - 1.08^{-15}}{0.08} = \frac{1 - 0.3152}{0.08} = 8.559$$



$$NPV = -60000 + (25000 - 4000) \times 8.559 = -60000 + 179{,}739 \approx \$119{,}700$$



$$T_{payback} = \frac{60000}{21000} \approx 2.9\ \text{years}$$

The investment is strongly positive under these assumptions. If $S$ fell to $6,000, the NPV would be $-60000 + 2000 \times 8.559 = -\$42{,}900$, and the investment would not be justified on economic grounds alone.

#### Benefit-Cost Ratio

$$BCR = \frac{PV(\text{avoided losses})}{PV(\text{costs})}$$

A ratio above 1 indicates a favorable investment before considering risk and non-financial factors.

#### Marginal Analysis for Staged Upgrades

For an ordered list of upgrades, compute the incremental benefit per incremental cost and implement them in descending order of that ratio until it falls below the required threshold.

$$\text{Benefit-per-cost}_k = \frac{\Delta S_k}{\Delta C_k}$$

**Example (illustrative)**

| Upgrade | Added annual cost ($) | Avoided annual loss ($) | Ratio |
| --- | --- | --- | --- |
| Spare modules on shelf and procedure | 1,500 | 9,000 | 6.0 |
| Redundant power supplies and dual feeds | 2,500 | 7,500 | 3.0 |
| Redundant network ring | 3,000 | 6,000 | 2.0 |
| Hot standby controller pair | 9,000 | 12,000 | 1.3 |
| Redundant SCADA servers | 6,000 | 5,000 | 0.8 |
| Redundant I/O and field sensors on all loops | 20,000 | 8,000 | 0.4 |

With a threshold ratio of 1.0, the first four upgrades are justified, and the last two are not unless risk, safety, or contractual factors change the benefit.

### Cost-Availability Comparison of Redundancy Tiers

The following table gives a conceptual ladder from low to high cost. Availability ranges are illustrative and depend strongly on design quality, repair logistics, and operations.

| Tier | Description | Relative cost (single = 1.0) | Typical recovery | Illustrative availability range |
| --- | --- | --- | --- | --- |
| 0 | Single controller, no spares | 1.0 | Hours to days | 99% to 99.9% |
| 1 | Single controller, spares on site, backups, trained staff | 1.05 to 1.15 | Minutes to hours | 99.5% to 99.95% |
| 2 | Redundant power and network, single controller | 1.2 to 1.4 | Hours for controller, none for power/network | 99.9% to 99.95% |
| 3 | Warm standby or manual transfer controller | 1.5 to 1.8 | Seconds to minutes | 99.95% to 99.99% |
| 4 | Hot standby controllers with redundant supervisory servers | 1.8 to 2.5 | Milliseconds to seconds | 99.99% to 99.999% |
| 5 | Hot standby plus redundant I/O, sensors, and networks | 2.5 to 4.0 | Zero to seconds | 99.999% or higher |
| 6 | Triple modular redundancy or fault-tolerant platforms with diverse channels | 3.5 to 6.0 or more | Zero for covered faults | Above 99.999% (limited by common cause and systematic faults) |

The cost multipliers apply to the control system scope, not the entire project. The cost of the process equipment, civil work, and field devices often dwarfs the control system, which is why a modest percentage increase in the control budget can be justified by a small reduction in outage risk.

> The multipliers and availability ranges are rule-of-thumb illustrations [Inference]. They differ by vendor, size, region, and quoted configuration.

### Architecture Options and Their Tradeoffs

| Architecture | Availability benefit | Spurious trip behavior | Cost | Main weakness |
| --- | --- | --- | --- | --- |
| 1oo1 | Baseline | Baseline | Lowest | Any failure stops the function |
| 1oo2 (redundant, either sufficient) | High for availability of the function | Higher spurious operation if used as a trip voter | Roughly double the channel cost | Common cause failures, added complexity |
| 2oo2 (both required) | Lower availability than 1oo1 for the function | Fewest spurious trips | Roughly double | One failure disables the function |
| 2oo3 | Very high, masks one failure | Low spurious trip rate | About triple the channel cost plus voter | Cost, voter reliability, common cause |
| 1oo2D | High, with diagnostics improving safe and available behavior | Moderate | Roughly double plus diagnostics | Relies on diagnostic quality |
| Hot standby pair | High for controller faults | Not applicable | Roughly double the controller cost plus redundancy hardware | Does not protect against identical software faults |

For safety functions, availability and safety pull in opposite directions in some architectures. A 1oo2 trip function is safer but trips more often. A 2oo2 function trips less but fails dangerously on a single dangerous failure. A 2oo3 architecture usually offers the best balance when the process cost of spurious trips is high, which is a cost-based argument for its higher price.

#### Spurious Trip Cost

The cost of spurious trips should be included in the comparison, not only the cost of undetected dangerous failures:

$$C_{spurious} = \lambda_{ST} \times C_{trip}$$

where $\lambda_{ST}$ is the spurious trip rate per year and $C_{trip}$ is the cost of each trip including restart.

**Example**

A shutdown function using single sensors has $\lambda_{ST} = 0.5$ per year, with each trip costing $40,000, so $C_{spurious} = \$20{,}000$ per year. Moving to 2oo3 voting cuts the rate by an assumed factor of 20 [Inference: the actual reduction depends on the failure rates, diagnostics, and common cause], reducing the cost to $1,000 per year. The saving of $19,000 annually can justify the additional two transmitters and the voting logic.

### Where Availability Is Actually Lost

A common error is to spend heavily on controller redundancy while the largest sources of outages remain unaddressed. Field experience across industries often shows that the weighting differs from design intuition [Inference]: field devices, power, network infrastructure, human error, and software or configuration changes frequently outweigh controller hardware failures.

| Source of outage | Typical mitigation | Relative cost of mitigation |
| --- | --- | --- |
| Field sensors and actuators | Redundant or diagnostic-equipped devices, preventive maintenance, spares | Medium to high |
| Power supply and distribution | Redundant supplies, dual feeds, UPS | Low to medium |
| Network (switches, cables, connectors) | Ring or dual path, managed switches, monitoring | Low to medium |
| Controller hardware | Hot standby | Medium to high |
| Software defects and logic errors | Testing, simulation, code review, diversity for critical functions | Low to medium (labor) |
| Configuration and change errors | Change management, backups, regression tests | Low |
| Human error | Training, procedures, alarm management, interlocks | Low to medium |
| Cybersecurity incidents | Segmentation, patching, access control, backups | Low to medium |
| Environmental (heat, dust, moisture) | Enclosure design, climate control | Low to medium |
| Long repair time | On-site spares, support contracts, procedures | Low |

#### Mean Time To Repair as a Cost Lever

For a single unit, unavailability is approximately:

$$U = 1 - A \approx \frac{MTTR}{MTBF}\quad (MTTR \ll MTBF)$$

Reducing $MTTR$ by a factor of $k$ reduces unavailability by the same factor, often at much lower cost than adding redundancy.

**Example**

A controller has $MTBF = 80{,}000$ h. With $MTTR = 24$ h (spare not on site):

$$U = \frac{24}{80000} = 3.0 \times 10^{-4},\quad T_{down} \approx 2.6\ \text{h/year}$$

With a spare on site and a rehearsed procedure, $MTTR = 2$ h:

$$U = \frac{2}{80000} = 2.5 \times 10^{-5},\quad T_{down} \approx 0.22\ \text{h/year}$$

A reduction in annual downtime of about 12 times for the price of a spare module and some training. A hot standby pair reduces it further but at a much higher price.

### Redundancy Overhead and Hidden Costs

Redundancy adds components that can fail and operations that can go wrong. The net benefit is smaller than the idealized formulas suggest.

#### Imperfect Coverage and Common Cause

An idealized duplex availability is:

$$A_{pair} = 1 - (1 - A)^2$$

A more realistic first-order estimate accounting for imperfect failover coverage $C$ is:

$$A_{pair} \approx 1 - (1 - A)^2 - 2(1 - C)(1 - A)$$

and a common cause fraction $\beta$ (the share of failures affecting both elements) adds a term that behaves like a series element:

$$U_{CCF} \approx \beta\,(1 - A)$$

**Example**

For a unit with $A = 0.9996$ ($1 - A = 4 \times 10^{-4}$), coverage $C = 0.97$, and $\beta = 0.05$:

- Ideal pair: $1 - (4\times10^{-4})^2 = 0.99999984$
- Coverage term: $2 \times 0.03 \times 4\times10^{-4} = 2.4 \times 10^{-5}$
- Common cause term: $0.05 \times 4\times10^{-4} = 2.0 \times 10^{-5}$

$$A_{pair,real} \approx 1 - 1.6\times10^{-7} - 2.4\times10^{-5} - 2.0\times10^{-5} \approx 0.999956$$

The ideal pair predicts 0.8 s of downtime per year, whereas the realistic estimate gives about 23 minutes per year. Coverage and common cause dominate. Spending on diagnostics, separation, and diversity can therefore beat spending on a third identical unit.

#### Hidden Cost Categories

| Hidden cost | Mechanism |
| --- | --- |
| Complexity-induced failures | Synchronization faults, configuration drift, switchover bugs |
| Latent faults | Failed standby unit unnoticed until needed |
| Testing burden | Each redundant function requires periodic verification |
| Change burden | Every program, firmware, or configuration change must be coordinated across both units |
| Longer commissioning | Fault matrices and combined fault tests |
| Skills | Fewer staff comfortable with redundant system recovery |
| Vendor lock-in | Redundancy options are often platform-specific |

### Quantifying the Value of Risk Reduction

Where downtime has a safety or environmental dimension, financial costs alone understate the value. Risk-based methods express the benefit as a reduction in the frequency of an unwanted event:

$$f_{event} = f_{demand} \times PFD$$



$$\Delta Risk = f_{demand} \times (PFD_{before} - PFD_{after}) \times Consequence$$

**Example**

A hazardous event has a consequence valued at $5,000,000 (an illustrative aggregate figure including injury, environmental, repair, and downtime). The initiating demand rate is 0.1 per year. A safety function with $PFD_{before} = 0.05$ is upgraded to $PFD_{after} = 0.005$:

$$\Delta Risk = 0.1 \times (0.05 - 0.005) \times 5{,}000{,}000 = \$22{,}500\ \text{per year}$$

This avoided expected loss can be compared directly with the annualized cost of the upgrade. However, many jurisdictions and company policies set risk targets that must be met regardless of cost-benefit results. In those cases, the economic analysis selects the cheapest option that meets the mandatory target rather than deciding whether to meet it. The principle of reducing risk as low as reasonably practicable (ALARP) is commonly used in this context, and its interpretation depends on the applicable regulation.

### Decision Process

```mermaid
flowchart TD
    A[Define the function and consequence of loss] --> B[Quantify downtime cost per hour and per event]
    B --> C[Set targets: availability, RTO, safety requirements]
    C --> D[Model baseline availability with RBD or FMEA]
    D --> E[Identify dominant contributors to downtime]
    E --> F[List mitigation options with cost and benefit]
    F --> G[Rank by benefit per cost]
    G --> H{Meets mandatory safety and regulatory targets?}
    H -- No --> I[Add options required to comply]
    I --> J
    H -- Yes --> J[Select options with NPV greater than 0 or ratio above threshold]
    J --> K[Check hidden costs: coverage, common cause, complexity, testing]
    K --> L[Sensitivity analysis on failure rates, downtime cost, discount rate]
    L --> M{Decision robust?}
    M -- No --> F
    M -- Yes --> N[Implement, test, and monitor actual availability]
    N --> O[Review with operating data and adjust]
```

#### Sensitivity Analysis

Failure rates, repair times, and downtime costs are uncertain. Vary each input over a plausible range and see whether the decision changes.

| Parameter | Low | Base | High | Effect on decision |
| --- | --- | --- | --- | --- |
| Downtime cost per hour | $2,000 | $4,800 | $12,000 | Dominant driver |
| Controller failure rate | 0.2/yr | 0.4/yr | 0.8/yr | Moderate |
| Failover coverage | 90% | 97% | 99% | Moderate |
| Repair time | 2 h | 4 h | 24 h | Moderate to high without spares |
| Discount rate | 5% | 8% | 12% | Smaller |

If the decision flips within the plausible range of the dominant parameter, the justification is weak and the downtime cost estimate deserves more effort. If the decision holds across the full range, it is robust.

### Example: Comparing Options for a Utility Pump Station

**Scenario (illustrative):** A water pumping station controlled by a single PLC. An outage costs $6,000 per hour in emergency measures and compliance exposure, plus $5,000 per event in call-out and recovery. The baseline expects 0.5 controller-caused outages per year with a 6 h mean repair time (spare not on site), 0.3 power-related outages per year of 3 h, and 0.6 network or field-communication outages per year of 2 h.

**Baseline downtime cost**

| Source | Events/yr | Hours/event | Cost per event ($) | Annual cost ($) |
| --- | --- | --- | --- | --- |
| Controller | 0.5 | 6 | $6 \times 6000 + 5000 = 41{,}000$ | 20,500 |
| Power | 0.3 | 3 | $3 \times 6000 + 5000 = 23{,}000$ | 6,900 |
| Network/comms | 0.6 | 2 | $2 \times 6000 + 5000 = 17{,}000$ | 10,200 |
| **Total** |  |  |  | **37,600** |

**Options**

| Option | Annualized cost ($) | Effect (assumed) | Remaining annual loss ($) | Net annual benefit ($) |
| --- | --- | --- | --- | --- |
| A. Spares on site, procedures, backups | 1,200 | Controller repair time to 1.5 h | Controller: $0.5 \times (1.5\times6000+5000) = 7{,}000$; others unchanged: 17,100; total 24,100 | $37{,}600 - 24{,}100 - 1{,}200 = 12{,}300$ |
| B. A plus redundant power supplies and dual feeds | 3,000 | Power outages reduced by 90% | Power: 690; total 7,000 + 690 + 10,200 = 17,890 | $37{,}600 - 17{,}890 - 3{,}000 = 16{,}710$ |
| C. B plus redundant network ring | 5,500 | Network outages reduced by 80% | Network: 2,040; total 7,000 + 690 + 2,040 = 9,730 | $37{,}600 - 9{,}730 - 5{,}500 = 22{,}370$ |
| D. C plus hot standby PLC | 12,500 | 97% of controller failures covered | Controller: 210; total 210 + 690 + 2,040 = 2,940 | $37{,}600 - 2{,}940 - 12{,}500 = 22{,}160$ |

**Reading the result**

Option C gives the highest net annual benefit (about $22,370). Option D reduces residual loss further but costs more than it saves beyond C, so the net benefit is slightly lower (about $22,160), which is within the uncertainty of the inputs. A decision maker may still choose D if the station has regulatory or public-health consequences that are not fully captured in the dollar values, or if the repair-time assumption in C (spares and fast response) is not reliable in practice. The key point is that the cheapest measures (A, B, C) capture most of the benefit.

### Cost-Effective Design Practices

- **Fix the cheapest large contributors first**: spares, procedures, power, and network redundancy usually come before controller redundancy in the benefit-per-cost ranking [Inference: confirm with site data].
- **Redundancy where the consequence is highest**: apply higher tiers to critical loops and keep non-critical loops simple.
- **Share infrastructure intelligently**: one redundant controller pair can serve many loops, so the per-loop cost of controller redundancy drops with plant size, whereas per-loop sensor redundancy does not.
- **Choose a fail-safe state that is cheap**: if a safe shutdown is acceptable, a simpler fail-safe design may replace expensive fault tolerance.
- **Design in graceful degradation**: define manual and local fallback modes so loss of automation reduces rather than stops production.
- **Use diagnostics to convert latent faults into repairable ones**: high diagnostic coverage makes each redundant element count.
- **Reduce $MTTR$ systematically**: stock spares, standardize hardware, keep documented restore procedures, and test them.
- **Standardize platforms**: common spares, skills, and tools reduce lifecycle cost.
- **Stage the investment**: install the infrastructure (cabling, racks, power capacity) to allow later addition of redundancy at lower marginal cost.
- **Do not neglect testing budget**: redundancy that is never tested is a cost without a guaranteed benefit.

### Staged Implementation

| Stage | Action | Rationale |
| --- | --- | --- |
| 1 | Baseline: backups, spares, documentation, alarms on all power and network health | Lowest cost, highest ratio |
| 2 | Redundant power and network paths | Common failure sources, modest cost |
| 3 | Redundant supervisory servers | Preserves visibility and operator control |
| 4 | Controller redundancy | Largest cost step, justified where the process cannot tolerate repair time |
| 5 | Redundant I/O and field devices on critical loops only | Highest cost per loop, applied selectively |
| 6 | Diverse or fault-tolerant architectures for the most critical functions | Reserved for the highest consequences |

Designing the foundations (rack space, power capacity, network ports, software options, address plans) to allow later stages avoids expensive rework.

### Operating Phase and Lifecycle Considerations

- **Measure actual availability**: record outages, causes, and repair times, and compare them with the design model. The results refine failure rates and downtime cost.
- **Track degraded time**: time running with lost redundancy is exposure time, and its cost is real even when no outage occurs.
- **Obsolescence**: control platforms have finite lifecycles. Redundant systems need matching modules and firmware, so end-of-life planning affects long-term cost.
- **Upgrades**: rolling upgrades are a benefit of redundancy, but they need rehearsed procedures and compatible versions.
- **Review after changes**: process changes, throughput increases, or new contracts alter the cost of downtime, so the economic basis must be revisited.

### Common Pitfalls

- **Buying controller redundancy while ignoring larger contributors**: sensors, power, network, and human error often dominate.
- **Using idealized formulas**: ignoring coverage, common cause, and latent faults overstates the benefit.
- **Undervaluing downtime**: using only direct production loss and omitting scrap, penalties, restart, and reputation.
- **Overvaluing availability**: paying for five nines on a process that can tolerate hours of interruption.
- **Ignoring lifecycle costs**: comparing purchase prices only.
- **Redundancy without testing**: the benefit is assumed, not demonstrated.
- **Complexity creep**: each added mechanism creates new failure modes and training needs.
- **Fixing the number, not the problem**: setting an availability target without understanding the failure modes that threaten it.
- **Not revisiting decisions**: assumptions change, yet the design is never re-evaluated.
- **Treating safety as an economic variable only**: mandatory risk targets must be met independent of cost-benefit results.

### Decision Checklist

- [ ] Cost of downtime per hour and per event is quantified, with all major elements.
- [ ] Availability and recovery time targets are tied to process and safety needs.
- [ ] Baseline availability is modeled and the dominant outage contributors are identified.
- [ ] Low-cost measures (spares, procedures, power, network, backups) were evaluated first.
- [ ] Each option has CAPEX, OPEX, annualized cost, and an estimated benefit.
- [ ] Options are ranked by benefit per cost and compared using NPV or payback.
- [ ] Imperfect coverage, common cause, and testing costs are included.
- [ ] Spurious trip costs are included where voting architectures are compared.
- [ ] Mandatory safety and regulatory requirements are satisfied regardless of economics.
- [ ] Sensitivity analysis shows the decision is robust to input uncertainty.
- [ ] The investment can be staged, and the infrastructure allows later upgrades.
- [ ] A plan exists to measure actual availability and to review the decision periodically.

**Conclusion**

Cost versus availability tradeoffs are resolved by comparing the lifecycle cost of each redundancy option with the expected loss it avoids. The relationship has strong diminishing returns, so the best investments are usually the cheap ones: shorter repair times, spares, redundant power and networks, disciplined change management, and targeted redundancy on the most critical loops. Controller and I/O redundancy, triple modular redundancy, and diverse architectures are justified where the consequence of loss is high, the process cannot wait for repair, or safety targets require them. Realistic models must include imperfect coverage, common cause failures, and the testing and complexity burden of redundancy. Results depend on site-specific failure data, downtime costs, and vendor pricing, so every figure should be validated against actual conditions and re-evaluated as the plant evolves.

**Related Topics**

- Reliability block diagrams and availability modeling
- FMEA, FMEDA, and fault tree analysis for control systems
- Safety integrity level selection and cost-benefit analysis (IEC 61508, IEC 61511)
- Total cost of ownership analysis for automation systems
- Spare parts strategy and mean time to repair reduction
- Fault tolerant system design principles
- Redundancy testing and proof test planning
- Controller, network, and supervisory redundancy architectures
- Risk assessment methods (HAZOP, LOPA) and ALARP
- Lifecycle management and obsolescence planning for PLC platforms