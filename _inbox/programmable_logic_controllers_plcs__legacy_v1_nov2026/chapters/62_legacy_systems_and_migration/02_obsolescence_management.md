## Obsolescence Management


### Prerequisites and Learning Progression

Obsolescence management for PLC-based systems depends on several foundations. Each is listed with a short refresher so the later sections rest on firm ground.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| Product lifecycle stages | Obsolescence is a lifecycle event, and every management action is timed against lifecycle status. | A product is introduced, sold, matured, discontinued, and eventually withdrawn from support. Stage names and durations vary by vendor. |
| PLC system architecture | Obsolescence can hit any layer: CPU, I/O, networks, drives, HMI, software, or operating systems. | A PLC system includes controllers, I/O modules, communication modules, power supplies, field devices, engineering software, and supervisory computers. |
| Spare parts strategy | Spares are the first line of defense against obsolescence. | A spares strategy classifies parts by criticality, sizes stock using demand and lead time, and keeps spares ready to install. |
| Backup and restore | Software and configuration obsolescence is as dangerous as hardware obsolescence. | A backup is a verified, restorable copy of programs, configurations, and parameters. |
| Failure rate and MTBF | Replacement and last-time-buy quantities depend on expected failures. | Failure rate $\lambda$ is failures per unit time. For a constant rate, $MTBF = 1/\lambda$. |
| Risk assessment | Management effort must be prioritized by consequence and likelihood. | Risk combines how likely an event is with how severe its consequence would be. |
| Legacy system concepts | Legacy systems are where obsolescence has already arrived. | A legacy system is one whose spares, support, tools, or skills are scarce or at risk. |

**Learning progression used in this reference**

1. We need the vocabulary and the types of obsolescence first, because each type needs a different response.
2. Then the lifecycle and information sources, because management begins with knowing what is at risk and when.
3. Then risk assessment and prioritization, because effort is finite.
4. Then mitigation strategies (reactive, proactive, strategic), because they convert risk into action.
5. Then the quantitative tools, governance, and records, because they keep the process repeatable.

### Starting Concrete: One Notice, Two Outcomes

A manufacturer publishes a notice that a widely used analog input module will reach end of sale in 18 months. A plant has 42 of these modules installed across six lines.

**Outcome A: the notice is not seen.** Eighteen months later the module is unavailable from the manufacturer. Two modules have failed in the meantime, the stock on hand is one unit, and the nearest source is an unverified reseller. A failure on a critical line leads to a multi-day outage while a compatible replacement is engineered under pressure.

**Outcome B: the notice is tracked.** The lifecycle register flags the module within weeks. The team evaluates the successor module, calculates expected failures over the remaining service life, buys a justified last-time quantity, and schedules a phased migration with the notice period as lead time.

The hardware and the notice are identical in both outcomes. The difference is a managed process for noticing, assessing, and acting.

```mermaid
flowchart LR
    A["Vendor end-of-sale notice"] --> B{"Tracked in lifecycle register?"}
    B -->|"Yes"| C["Assess risk, calculate demand, plan action"]
    B -->|"No"| D["Discovered at failure or at purchase attempt"]
    C --> E["Planned buy or migration, controlled cost"]
    D --> F["Emergency sourcing, outage, rushed redesign"]
```

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Obsolescence** | Loss of the ability to obtain a part, service, tool, or skill needed to sustain a system, because the supplier has withdrawn it or the market no longer provides it. |
| **DMSMS** | Diminishing Manufacturing Sources and Material Shortages, a term used in defense and aerospace contexts for the same family of problems. |
| **Obsolescence management** | The coordinated set of activities that anticipates, assesses, and resolves obsolescence so that a system stays supportable. |
| **End of sale (EOS), discontinuation** | The date after which a manufacturer no longer sells a product as new. |
| **End of support (EOL or EOS-support)** | The date after which a manufacturer no longer provides repair, service, or technical help. Abbreviations are used inconsistently across vendors, so confirm the definition in each notice. |
| **Phase-out (mature) status** | A stage where the product is still sold but a successor has been announced. |
| **Last-time buy (LTB)** | A final purchase of a discontinued part, sized to cover expected future need. |
| **Lifetime buy** | Used interchangeably with last-time buy in many organizations. |
| **Successor product** | A manufacturer's designated replacement for a discontinued product. |
| **Form, fit, and function (FFF)** | The criteria for judging whether a substitute can replace the original: physical form, mounting and connection, and operation. |
| **Bill of materials (BOM)** | A structured list of the components that make up a system or panel. |
| **Lifecycle register** | A maintained record of every installed model with its lifecycle status, dates, and planned action. |
| **Counterfeit part** | A part that is misrepresented as genuine, including remarked, recycled, or cloned items. |
| **Gray market** | Sale of genuine products outside the manufacturer's authorized channels. |
| **Technology obsolescence** | The product is replaced because a better technology exists, even though it still works. |
| **Software obsolescence** | Loss of support for engineering tools, operating systems, drivers, or licenses. |
| **Skills obsolescence** | Loss of the people who know how to program or maintain a technology. |
| **Remaining service life** | The time the system is expected to stay in operation. |
| **Migration** | Moving a control function from an obsolete platform to a supported one. |
| **Emulation** | Using a newer product or software environment to imitate an older one's behavior or interfaces. |

### Types of Obsolescence in PLC Systems

Obsolescence is broader than a discontinued module. Each type needs a different response.

| Type | Description | PLC-system example |
| --- | --- | --- |
| **Hardware obsolescence** | The physical part is no longer sold | CPU, I/O module, power supply, backplane |
| **Component-level obsolescence** | A component inside a module is no longer made, forcing vendor redesign or discontinuation | A chip used in many modules |
| **Software obsolescence** | Tools or runtime no longer supported | Programming software that runs only on an unsupported operating system |
| **Operating system obsolescence** | The supervisory or engineering computer's OS reaches end of support | HMI or engineering PC on an unsupported OS version |
| **Firmware and protocol obsolescence** | Firmware updates cease, or a protocol is no longer supported | A network module whose protocol the vendor stops maintaining |
| **Interface and connector obsolescence** | Physical or electrical interfaces vanish | Serial ports on laptops, proprietary programming cables |
| **Network obsolescence** | The communication network is no longer supported | A proprietary remote I/O link |
| **Media obsolescence** | The storage medium cannot be read | Floppy disks, proprietary memory cartridges |
| **Documentation obsolescence** | Drawings or manuals lost, or in unreadable formats | Scanned drawings no longer matching the plant |
| **Skills obsolescence** | The workforce loses expertise | Retirement of the only person who understands a platform |
| **Supplier obsolescence** | The vendor, distributor, or repair house ceases to operate | A small repair company closes |
| **Regulatory obsolescence** | New rules make existing equipment non-compliant | Safety or environmental requirements change |
| **Cybersecurity obsolescence** | No more security patches, and exposure grows | Unsupported firmware with known vulnerabilities |
| **Spare-pool obsolescence** | Stored spares degrade or become incompatible | Spare module with an old firmware or aged batteries |

**Key Points**

- Hardware gets the attention, but software, media, and skills obsolescence frequently cause the longest outages.
- A single dependency chain is only as supportable as its weakest element. A fully stocked module spares list is of limited use if the only programming laptop fails.

### Why Obsolescence Occurs

| Driver | Explanation |
| --- | --- |
| Component supply changes | Semiconductor and component makers discontinue parts, forcing module redesign |
| Technology cycles | Vendors shift to new platforms and concentrate support there |
| Market economics | Low-volume products become uneconomic to manufacture |
| Regulatory changes | New substance or safety rules require redesign |
| Standard changes | New communication standards displace older ones |
| Vendor strategy | Consolidation of product families reduces the product range |
| Supplier exits | Mergers, acquisitions, and closures remove sources |

The mismatch that creates the problem is one of time scales. Industrial plants are designed for lifetimes measured in decades, while the commercial life of an electronic product is often much shorter. [Unverified] The commercial life of many electronic products is commonly cited as notably shorter than the service life of industrial plants, though actual durations vary widely by product and vendor.

### Lifecycle Stages and Information Sources

**Typical vendor lifecycle stages**

Names and meanings vary by vendor, so read each vendor's own definitions.

| Stage | General meaning | Typical management response |
| --- | --- | --- |
| Active | Sold and fully supported | Normal procurement and spares |
| Mature / phase-out announced | Sold, successor named | Begin assessment; avoid new designs with this product |
| End of sale | Not sold as new | Last-time buy decision; plan migration |
| Limited support | Repair or exchange only | Rely on stock, repair, or exchange; accelerate migration |
| End of support | No service or help | Sustain only through stock, third parties, or migrate |

```mermaid
flowchart LR
    A["Active"] --> B["Mature or phase-out announced"]
    B --> C["End of sale"]
    C --> D["Limited support"]
    D --> E["End of support"]
    B -.-> F["Assess and plan"]
    C -.-> G["Last-time buy decision"]
    D -.-> H["Spares, repair, third party"]
    E -.-> I["Migrate or sustain at risk"]
```

**Information sources**

| Source | What it provides | Practice |
| --- | --- | --- |
| Manufacturer lifecycle notices | Official dates and successors | Subscribe to notices and check portals on a schedule |
| Manufacturer product lifecycle tools or pages | Status lookup by catalog number | Query the register's models on a schedule and record the date checked |
| Distributor and sales channel | Early warning and stock information | Maintain a relationship, and ask about stock and notices |
| Industry associations and user groups | Shared experience | Join and monitor |
| Component-level obsolescence databases and services | Component discontinuation forecasts | Consider for system-level or in-house designed equipment |
| Integrator and service partners | Field experience | Ask during routine visits |
| Operating system and software vendors | End-of-support dates | Track for engineering and supervisory computers |
| Security advisories | Unsupported products with vulnerabilities | Cross-check against the installed base |

**Key Points**

- Record the date a status was last checked. A lifecycle entry with no check date can be wrong by years.
- Notice periods differ between vendors and products. Do not assume a standard warning time.

### Building the Lifecycle Register

The lifecycle register is the core record of obsolescence management. It turns catalog numbers into decisions.

**Register fields**

| Field | Purpose |
| --- | --- |
| Asset tag, location, line | Where the item is installed |
| Manufacturer and catalog number | Identification |
| Hardware revision and firmware | Compatibility |
| Installed quantity | Demand sizing |
| On-hand spares and their locations | Resilience |
| Lifecycle status | Current stage |
| Announced dates (end of sale, end of support) | Timing |
| Date status last checked | Currency of data |
| Successor product and compatibility notes | Migration path |
| Criticality class | Priority |
| Lead time for spares or successor | Planning |
| Planned action and owner | Accountability |
| Decision date and review date | Governance |
| Cost estimate of the action | Budgeting |

**Building steps**

1. Start from the asset register and bill of materials.
2. Include every layer: controllers, I/O, communication modules, drives, HMI, networking, software, operating systems, field devices, and tools.
3. Look up each model's status from the manufacturer.
4. Record unknown status explicitly, rather than leaving a blank.
5. Link each entry to the spare parts record and the maintenance plan.
6. Review on a schedule, and after any plant change or vendor announcement.

**Aggregation: how much is at risk**

If a plant has $n_i$ units of model $i$ and the model's status is flagged, the exposure count is:

$$N_{exposed} = \sum_{i \in \text{flagged}} n_i$$

**Example**

| Model | Installed | Status |
| --- | --- | --- |
| CPU type A | 6 | End of sale |
| Analog input module | 42 | Phase-out announced |
| Digital output module | 80 | Active |
| Network module | 12 | End of support |

Flagged items (end of sale, phase-out, end of support): $6 + 42 + 12 = 60$ units, out of $6 + 42 + 80 + 12 = 140$ total.

$$\text{Fraction at risk} = \frac{60}{140} \approx 0.43$$

About 43 percent of installed units belong to models with a lifecycle flag, which gives a first indication of the scale of the program. The count alone ignores criticality, so it should be paired with the risk ranking below.

**Checkpoint 1.** If the digital output module also moves to phase-out, how many units are then flagged and what fraction of the 140 is that? (Answers at the end.)

### Risk Assessment and Prioritization

Not every obsolete item deserves the same effort. A structured ranking directs resources to the items that matter most.

**Factors**

| Factor | Question |
| --- | --- |
| Safety and environment | Could a failure or an extended outage create a hazard or release? |
| Production impact | How much is lost per hour of downtime? |
| Obsolescence status | How close is end of sale or end of support? |
| Spares position | How long would existing stock last? |
| Substitutability | Are compatible alternatives available? |
| Repair options | Can the item be repaired locally or by a qualified third party? |
| Installed quantity | How many units depend on the item? |
| Failure history | Have units been failing at a rising rate? |
| Migration complexity | How hard is it to replace this item? |
| Skills and tool availability | Can the item still be programmed and serviced? |

**Illustrative scoring**

Score each factor from 1 (low risk) to 5 (high risk) and combine.

$$Risk\ score = Consequence \times Obsolescence\ proximity \times Supportability\ gap$$

| Item | Consequence | Obsolescence proximity | Supportability gap | Score | Priority |
| --- | --- | --- | --- | --- | --- |
| Main CPU, end of sale | 5 | 4 | 4 | 80 | High |
| Analog input module, phase-out | 4 | 2 | 3 | 24 | Medium |
| Network module, end of support | 4 | 5 | 4 | 80 | High |
| Panel indicator lamp | 1 | 1 | 1 | 1 | Low |

**Arithmetic check:** $5 \times 4 \times 4 = 80$, $4 \times 2 \times 3 = 24$, $4 \times 5 \times 4 = 80$.

The scores are ordinal and subjective, and the thresholds that define high, medium, and low are local decisions. Teams should calibrate them across assets, and any item with a safety consequence should be treated as high priority regardless of the numeric score.

**Time-to-exhaustion of spares**

For a population with failure rate $\Lambda$ (failures per year) and $S$ spares on hand, the expected time until the spares are used up is approximately:

$$t_{exhaust} \approx \frac{S}{\Lambda}$$

**Example**

A module population of 42 units with $\lambda = 3\times10^{-6}$ per hour has:

$$\Lambda = 42 \times 3\times10^{-6} \times 8760 = 1.104\ \text{failures per year}$$

With $S = 2$ spares:

$$t_{exhaust} \approx \frac{2}{1.104} \approx 1.8\ \text{years}$$

This figure is an average. Failures occur randomly, so the spares could be exhausted much sooner or later, and field failure rates often differ from datasheet values.

**Checkpoint 2.** With the same population and failure rate, but $S = 5$ spares, what is the approximate time to exhaustion? (Answers at the end.)

### Obsolescence Management Process

```mermaid
flowchart TD
    A["1. Inventory and baseline: asset register, BOM"] --> B["2. Build lifecycle register"]
    B --> C["3. Monitor notices and status"]
    C --> D["4. Assess risk and prioritize"]
    D --> E["5. Select resolution per item"]
    E --> F["6. Fund and schedule"]
    F --> G["7. Execute: buy, qualify, migrate, redesign"]
    G --> H["8. Verify and update records"]
    H --> I["9. Review KPIs and lessons"]
    I -.-> C
```

**Step guidance**

1. **Inventory and baseline.** Establish a complete, verified inventory by physical inspection, not only from drawings.
2. **Lifecycle register.** Populate it as described above.
3. **Monitor.** Assign someone to check notices and statuses on a defined schedule.
4. **Assess and prioritize.** Apply the risk ranking, and review it with operations and safety.
5. **Select resolution.** Choose among the strategies in the next section.
6. **Fund and schedule.** Obsolescence work competes for budget, so tie the justification to risk and expected cost.
7. **Execute.** Perform purchases, qualification, migration, or redesign under change control.
8. **Verify and update.** Confirm the outcome, and update the register, spares record, and documentation.
9. **Review.** Use KPIs, failures, and lessons to adjust the process.

### Resolution Strategies

Strategies fall into three groups: reactive, proactive, and strategic. The right choice depends on criticality, remaining service life, available options, and cost.

**Reactive (act when the problem occurs)**

| Strategy | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Existing stock** | Use parts already on hand | Immediate | Finite |
| **Aftermarket or surplus sourcing** | Buy remaining stock from distributors or brokers | Quick | Counterfeit and quality risk, unknown history |
| **Authorized refurbished parts** | Parts reconditioned and warranted by the manufacturer or a qualified provider | Better traceability than gray market | Limited supply |
| **Repair** | Repair failed modules | Extends life | Depends on repair capacity and component availability |
| **Cannibalization** | Take parts from other equipment | Last resort | Hides shortage, creates undocumented configuration drift |

**Proactive (act before the problem)**

| Strategy | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Lifecycle monitoring** | Track notices and status | Early warning | Needs discipline |
| **Last-time buy** | Final purchase sized to future need | Preserves the existing system | Capital tied up, storage risk, demand uncertainty |
| **Bridge buy** | A smaller purchase to cover the interval until migration | Lower capital than a full lifetime buy | Needs an accurate migration schedule |
| **Qualified substitutes** | Evaluate and approve equivalent parts under form, fit, and function | Wider sourcing | Needs engineering effort and testing |
| **Third-party repair or reverse engineering** | Qualify a provider that maintains or reproduces modules | Extends supply | Quality assurance and intellectual property considerations |
| **Spare preparation** | Hold tested, firmware-matched, configuration-ready spares | Faster restore | Storage and testing effort |
| **Standardization** | Reduce part variety | Fewer items to manage | Supplier concentration risk |
| **Design for supportability** | Choose products with long, published support commitments for new designs | Fewer future problems | Cannot fix the installed base |

**Strategic (change the system)**

| Strategy | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Like-for-like replacement** | Replace with the equivalent still sold | Minimal change | Available only while stock exists |
| **Successor product with adapters** | Use the vendor's successor family, sometimes with conversion adapters | Keeps wiring and some logic | Compatibility and behavior must be verified |
| **Wiring-preserving migration** | New controllers and I/O with interfaces that reuse field wiring | Reduces rewiring cost and outage | Mapping effort |
| **Phased migration** | Replace section by section | Spreads cost and risk | Needs bridges between old and new |
| **Full replacement** | Replace controllers, I/O, and wiring | Resets the lifecycle | Highest cost and project effort |
| **Gateway integration** | Keep legacy control, add gateways for data | Cheap integration | Does not solve hardware obsolescence |
| **Virtualization or emulation** | Run legacy workloads in an emulated environment | Can preserve software | Applicability and support are product-specific |

**Choosing a strategy**

```mermaid
flowchart TD
    A["Item flagged"] --> B{"Remaining service life short?"}
    B -->|"Yes, system retires soon"| C["Lifetime or bridge buy, repair, sustain"]
    B -->|"No, long life expected"| D{"Successor with acceptable FFF?"}
    D -->|"Yes"| E["Plan successor migration, phased where possible"]
    D -->|"No"| F{"Third-party repair or qualified substitute?"}
    F -->|"Yes"| G["Qualify and extend, with a review date"]
    F -->|"No"| H["Plan full replacement or redesign"]
    C --> I["Review at defined interval"]
```

**Key Points**

- The cheapest short-term option is often the most expensive over the long term. Compare total cost over the remaining service life.
- Strategies combine. A common pattern is a bridge buy to protect operations while a phased migration is engineered.

### Last-Time Buy Analysis

A last-time buy has to estimate future demand over a long period with limited certainty.

**Demand estimate**

$$Q_{LTB} = n \cdot \lambda \cdot T_{remaining} + S_{safety} - Q_{onhand}$$

where $n$ is the installed count, $\lambda$ is the failure rate per unit time, $T_{remaining}$ is the remaining service life, $S_{safety}$ is the safety stock, and $Q_{onhand}$ is the existing stock.

**Example**

A discontinued module has $n = 30$ installed, $\lambda = 3\times10^{-6}$ per hour, a planned remaining life of 8 years ($T_{remaining} = 70{,}080$ h), a safety stock of 2, and 1 unit on hand:

$$n\lambda T_{remaining} = 30 \times 3\times10^{-6} \times 70{,}080 = 6.3072$$



$$Q_{LTB} = 6.3072 + 2 - 1 = 7.3072 \quad\Rightarrow\quad \text{buy 8}$$

**Using the Poisson model for service level**

Because failures are random, the number of failures over the remaining life follows approximately a Poisson distribution with mean $\mu = n\lambda T_{remaining}$:

$$P(N \le s) = \sum_{k=0}^{s} \frac{\mu^{k} e^{-\mu}}{k!}$$

This is the probability that $s$ spares are enough. This model assumes independent failures at a constant rate. It ignores wear-out, which is a common reason for failure rates to climb late in life, and common-cause events, so a margin above the computed figure is normal.

**Example (using $\mu = 6.3072$, so $e^{-\mu} \approx 0.001815$)**

| Spares $s$ | Cumulative probability (approximate) |
| --- | --- |
| 4 | about 0.19 |
| 6 | about 0.56 |
| 8 | about 0.83 |
| 10 | about 0.95 |

[Inference] These cumulative values are computed from the Poisson formula with $\mu = 6.3072$ and are rounded. Recompute them with software before using them in a decision.

The table shows that buying exactly the expected demand (about 6 or 7) gives only roughly even odds of covering the demand over the whole period, while about 10 spares gives roughly 95 percent coverage. This is the diminishing-returns pattern typical of spares sizing, and the trade-off is against capital cost and storage degradation.

**Factors that adjust the quantity**

| Factor | Effect on quantity |
| --- | --- |
| Rising failure rate with age | Increase |
| Planned partial migration reducing installed base | Decrease |
| Harsh environment | Increase |
| Uncertainty about remaining life | Widen the range |
| Cannibalization potential from decommissioned equipment | Decrease |
| Storage degradation (batteries, capacitors) | Increase, or schedule testing |
| Budget and shelf-life limits | Decrease, supported by repair options |

**Cost of holding a last-time buy**

$$C_{hold} = V \times h \times T_{years}$$

where $V$ is the value of stock held, $h$ is the annual holding rate, and $T_{years}$ is the holding duration. With $V = 8 \times 2000 = 16{,}000$, $h = 0.20$, and $T_{years} = 8$, the simplified holding cost is $16{,}000 \times 0.20 \times 8 = 25{,}600$. This is a simplified figure, since stock is consumed over time and the holding value declines. It is useful as an upper-bound comparison against the cost of migration or outage.

**Checkpoint 3.** For $n = 20$, $\lambda = 2\times10^{-6}$ per hour, and $T_{remaining} = 5$ years (43,800 h), what is $n\lambda T_{remaining}$? (Answers at the end.)

### Evaluating Substitute and Successor Products

A substitute is acceptable only if it meets form, fit, and function, and the supporting ecosystem works.

| Criterion | Questions |
| --- | --- |
| **Form** | Does it fit the same mounting, rack, enclosure, and clearances? |
| **Fit** | Do connectors, terminals, wiring, and bus interfaces match? |
| **Function** | Does it provide the same signals, ranges, resolution, timing, and diagnostics? |
| **Electrical** | Are voltage, current, isolation, and surge ratings equivalent? |
| **Environmental** | Are temperature, vibration, humidity, and certification ratings equivalent? |
| **Firmware and software** | Is it supported by the engineering software and compatible with firmware elsewhere in the system? |
| **Configuration** | Can existing configuration be reused or converted? |
| **Timing and behavior** | Are update rates, scan effects, startup behavior, and fault states equivalent? |
| **Safety and certification** | Does it keep required safety ratings and approvals? |
| **Lifecycle** | Is the substitute itself at a safe lifecycle stage, or already near its own end? |
| **Support and cost** | Is support available, and what is the full cost to implement? |

**Substitute evaluation steps**

1. List requirements from the original datasheet and from how the item is used in the plant.
2. Compare the candidate against each criterion, and note gaps.
3. Review vendor-stated compatibility, and treat claims as inputs rather than proof.
4. Test on a bench or spare rig, with realistic signals.
5. Verify timing-sensitive behavior and fault states.
6. Run a trial in a low-risk location, if possible.
7. Approve through change control, update documentation, and add the substitute to the register.

**Key Points**

- A successor named by a vendor may differ in small ways, such as default fault behavior, diagnostic data layout, or timing. Test behavior rather than relying on a catalog description.
- Check the substitute's own lifecycle status. Replacing one near-obsolete item with another only moves the problem.

### Counterfeit and Gray-Market Risk

When original parts disappear, brokers and unverified sellers fill the gap, and counterfeiting becomes a real risk.

| Type of problem | Description |
| --- | --- |
| **Counterfeit** | Parts misrepresented as genuine, including remarked labels, cloned electronics, and recycled units |
| **Refurbished sold as new** | Used or reconditioned units sold as new |
| **Unauthorized resale** | Genuine product with unknown storage history |
| **Altered firmware or configuration** | Devices with tampered software |
| **Mislabeled revision** | Wrong hardware revision shown on the label |

**Controls**

| Control | Practice |
| --- | --- |
| Authorized sources | Prefer the manufacturer and authorized distributors |
| Supplier qualification | Evaluate brokers, and keep an approved supplier list |
| Traceability | Request documentation of origin and chain of custody |
| Receiving inspection | Examine labeling, packaging, markings, serial numbers, and physical condition |
| Functional testing | Power up and test on a rig before accepting into stock |
| Firmware verification | Check firmware version and integrity against vendor information where available |
| Verification with the manufacturer | Ask whether the serial number is genuine, where the manufacturer offers this |
| Quarantine | Hold unverified parts in a separate area until tested |
| Records | Record supplier, date, lot, and test results |
| Policy | Prohibit unverified parts in safety-related or critical installations |

**Key Points**

- Price well below the market for a scarce part is a warning sign.
- A part that passes a power-up test can still fail early, so risk is reduced rather than eliminated. For critical applications, prefer authorized or manufacturer-refurbished sources.

### Software, Operating System, and Media Obsolescence

Engineering software and supervisory computers become obsolete on a separate clock from the PLCs.

| Dependency | Typical problem | Mitigation |
| --- | --- | --- |
| Programming software | Runs only on specific OS versions, requires licenses | Archive installers and license information, and keep a documented working computer |
| Operating system | Reaches end of support, no security patches | Plan upgrades, isolate unsupported systems, or run them in controlled virtual machines where the software allows |
| Interface hardware | Serial, parallel, or proprietary interface cards no longer available | Stock spare interface hardware, or qualify adapters |
| Licensing mechanism | Dongles or activation servers no longer supported | Record the licensing method, and verify transfer rules with the vendor |
| Drivers | Drivers unavailable for new computers | Archive drivers, keep legacy-capable computers |
| Document formats | Drawings in obsolete formats | Convert to open or maintained formats, and keep originals |
| Storage media | Floppy disks, tapes, proprietary cartridges unreadable | Migrate to maintained media, and verify readability |
| Database and runtime versions | HMI or historian components unsupported | Track versions in the lifecycle register |

**Engineering workstation preservation**

A practical approach is to keep:

- A physical engineering computer in working order, with a documented configuration and a spare.
- A disk image or virtual machine copy of that configuration where licensing allows it.
- The installers, licenses, drivers, and manuals needed to rebuild it.
- A tested procedure to restore the workstation and open the project.

**Security of unsupported software**

Unsupported operating systems no longer receive security fixes, so exposure increases over time. Mitigations include network segmentation, removing internet access, restricting removable media, application allow-listing, and monitoring. [Unverified] These controls reduce risk but do not remove the underlying vulnerability, so migration remains the long-term solution.

**Key Points**

- Treat engineering software, licenses, and computers as spare parts, with their own register entries and tests.
- Test the ability to open and download each critical project on the preserved workstation on a schedule.

### Skills and Knowledge Obsolescence

| Risk | Mitigation |
| --- | --- |
| Few staff understand the platform | Cross-train, pair experienced and newer staff |
| Retirement of the key person | Capture knowledge in interviews and walk-throughs |
| Documentation gaps | Reconstruct I/O lists, network maps, and program descriptions |
| Training no longer offered | Use manuals, vendor support, or qualified integrators |
| Reliance on one integrator | Qualify more than one provider |
| Tacit process knowledge | Record operator workarounds and process dependencies |

**Knowledge capture methods**

| Method | Output |
| --- | --- |
| Recorded walk-through of the system with experienced staff | Video and notes tied to assets |
| Annotated programs | Comments added to the program during review |
| I/O verification | Verified cross-reference of address, description, and field device |
| Behavior logging | Recorded signals showing timing and sequence |
| Failure and repair history | Lessons by asset |

### Spare Parts and Obsolescence Together

Obsolescence changes how spares should be managed.

| Practice | Reason |
| --- | --- |
| Raise stock targets for flagged items | Resupply may disappear |
| Test and condition-check spares periodically | Long storage degrades parts |
| Match spare firmware to the installed level in advance | Avoids work during an outage |
| Label spares with revision and firmware | Prevents mismatch |
| Pool spares across identical installations | Improves coverage for the same stock |
| Track consumption and update demand estimates | Improves later buy decisions |
| Include accessories (memory cards, cables, adapters, license keys) | These often become obsolete first |
| Define a trigger to migrate when stock falls to a stated level | Avoids indefinite deferral |

**Migration trigger example**

A policy might state: *migrate or arrange a qualified alternative when spares for a Class A item fall to one unit with no confirmed resupply.* The trigger level is a local decision, based on lead time for the migration project.

**Lead-time check**

If a migration project needs $T_{project}$ to complete, and spares will last $t_{exhaust}$, the decision must start no later than:

$$t_{start} \le t_{exhaust} - T_{project}$$

**Example**

If spares are expected to last 1.8 years and the project needs 1.0 year, the project must start within roughly $1.8 - 1.0 = 0.8$ years (about 9 to 10 months), and sooner if the failure rate is uncertain. An earlier start is prudent, since $t_{exhaust}$ is an average.

**Checkpoint 4.** If spares are expected to last 2.5 years and the migration project needs 1.5 years, what is the latest start time under this simple rule? (Answers at the end.)

### Cost Analysis and Justification

**Cost elements**

| Cost | Components |
| --- | --- |
| Monitoring | Staff time, subscriptions, and register upkeep |
| Last-time buy | Purchase price, storage, testing, holding cost, and risk of unused stock |
| Repair and third-party | Repair fees, qualification, and transport |
| Substitute qualification | Engineering, testing, and documentation |
| Migration | Hardware, engineering, software, wiring, testing, commissioning, training, outage |
| Outage risk | Expected downtime cost if the item fails with no resolution |
| Safety and compliance | Costs of incidents or non-compliance |

**Comparing options over remaining life**

$$C_{option} = C_{upfront} + C_{annual} \times T_{years} + P_{event} \times C_{event}$$

where $C_{upfront}$ is the initial cost, $C_{annual}$ is the recurring cost, $T_{years}$ is the horizon, $P_{event}$ is the probability of an adverse event (extended outage), and $C_{event}$ is its cost.

**Example (horizon of 8 years)**

| Option | Upfront | Annual | $P_{event}$ | $C_{event}$ | Total |
| --- | --- | --- | --- | --- | --- |
| Sustain with limited spares | 5,000 | 2,000 | 0.60 | 150,000 | $5{,}000 + 16{,}000 + 90{,}000 = 111{,}000$ |
| Last-time buy plus monitoring | 25,000 | 3,000 | 0.15 | 150,000 | $25{,}000 + 24{,}000 + 22{,}500 = 71{,}500$ |
| Phased migration | 180,000 | 1,000 | 0.05 | 150,000 | $180{,}000 + 8{,}000 + 7{,}500 = 195{,}500$ |

The values in this table are hypothetical and chosen to show the structure of the comparison. Here the last-time buy has the lowest expected total over the horizon, while migration has the highest cost but the lowest event probability and resets the lifecycle. The result depends strongly on the remaining service life, the estimated probabilities, and non-financial factors such as safety, skills risk, and integration needs, so a cost comparison alone does not decide the question.

**Discounting**

For long horizons, future costs may be discounted to present value:

$$PV = \sum_{t=1}^{T} \frac{C_t}{(1+r)^t}$$

where $r$ is the discount rate set by the organization.

**Checkpoint 5.** For the "Last-time buy plus monitoring" row, recompute the total if $P_{event}$ rises to 0.25. (Answers at the end.)

### Governance, Roles, and Process Ownership

| Role | Responsibility |
| --- | --- |
| **Obsolescence owner (coordinator)** | Maintains the register, monitors notices, and runs the review cycle |
| **Controls engineer** | Evaluates technical substitutes and migration options |
| **Maintenance and reliability** | Provides failure history and spares status |
| **Operations** | Provides downtime cost and acceptable outage windows |
| **Purchasing** | Manages suppliers, buys, and supplier qualification |
| **IT or OT security** | Reviews unsupported software and network exposure |
| **Safety representative** | Reviews items with safety consequence and certification impact |
| **Finance** | Supports budgeting and cost comparison |
| **Management** | Approves funding and risk acceptance |

**Review cadence (illustrative)**

| Activity | Frequency |
| --- | --- |
| Check manufacturer notices | Monthly or on receipt |
| Update lifecycle register status | Quarterly |
| Review risk ranking and plans | Semiannually or annually |
| Review spares against flagged items | Quarterly |
| Test preserved engineering workstation | Annually |
| Management risk review | Annually |

The cadence is a starting point and should be adjusted to the plant's size, criticality, and rate of change.

**Risk acceptance**

When the decision is to defer action on a flagged item, record it as an explicit risk acceptance, with the decision-maker, the reasoning, the conditions that would change the decision, and a review date. A documented deferral differs from silent neglect.

### Documentation and Records

**Obsolescence plan contents**

| Section | Content |
| --- | --- |
| Scope | Systems and layers covered |
| Register | Link to the lifecycle register |
| Risk ranking | Method and current ranking |
| Strategies per item | Chosen resolution with justification |
| Schedule and budget | Timeline and funding |
| Triggers | Conditions that change the plan |
| Roles | Owners and contacts |
| Review dates | Governance cadence |

**Decision record fields**

| Field | Purpose |
| --- | --- |
| Item and catalog number | Identification |
| Date and trigger | Why the decision arose |
| Options considered | Evidence of evaluation |
| Chosen option and reason | Traceability |
| Approver | Accountability |
| Cost and schedule | Budget link |
| Review date | Follow-up |

**Records that should accompany each flagged item:** vendor notices (saved copies), spares and last-time-buy purchase records, substitute evaluation reports, supplier qualification files, and test results.

### Key Performance Indicators

| KPI | Formula or definition | What it shows |
| --- | --- | --- |
| **Register coverage** | $\dfrac{\text{models with known lifecycle status}}{\text{total models}} \times 100\%$ | Completeness of knowledge |
| **Register currency** | Share of entries checked within the target interval | Data freshness |
| **Exposure** | Count or percentage of installed units on flagged models | Scale of the problem |
| **High-risk items without a plan** | Count | Governance gaps |
| **Spares coverage** | $\dfrac{\text{spares on hand}}{\text{target spares}} \times 100\%$ for flagged items | Resilience |
| **Estimated spares exhaustion time** | $S/\Lambda$ per critical item | Urgency |
| **Downtime caused by unavailable parts** | Hours per year | Business impact |
| **Emergency purchase rate** | Share of purchases made as expedited orders | Planning quality |
| **Unverified-source purchases** | Count | Counterfeit exposure |
| **Migration progress** | Percentage of planned migrations completed on schedule | Execution |

**Example**

Of 60 models in the register, 54 have a known lifecycle status:

$$\text{Register coverage} = \frac{54}{60} \times 100\% = 90\%$$

For flagged items with a target of 12 spares, if 9 are on hand:

$$\text{Spares coverage} = \frac{9}{12} \times 100\% = 75\%$$

**Using KPIs well**

- A high register coverage with low register currency indicates data that was gathered once and then left to age.
- Falling downtime from part unavailability alongside rising spares coverage is a better indicator of effectiveness than any single count.

### Common Pitfalls and Best Practices

**Pitfalls**

- Learning about obsolescence when a purchase order fails.
- Tracking only hardware, and ignoring software, operating systems, media, and skills.
- A lifecycle register with no check dates, so entries cannot be trusted.
- Using an unverified broker for a critical part, and receiving counterfeits.
- Sizing a last-time buy from datasheet failure rates without checking site history.
- Buying a large last-time stock and never testing or storing it properly.
- Accepting a vendor's successor as equivalent without testing timing and fault behavior.
- Replacing an obsolete item with another that is also near end of life.
- Deferring indefinitely, with no trigger and no documented risk acceptance.
- Depending on a single engineering computer or a single knowledgeable person.
- Cannibalizing parts, which hides the shortage and creates configuration drift.
- Treating obsolescence as a purchasing task, and leaving engineering and operations out of it.
- Delaying migration planning until the last spare is used.

**Best practices**

- Build and maintain a lifecycle register that covers every layer, with check dates.
- Assign a named owner and a review cadence.
- Rank items by consequence and proximity, and force safety-relevant items to high priority.
- Estimate demand from site failure history, corrected against vendor data, and use the Poisson model for slow-moving items.
- Size last-time buys against remaining service life and migration schedule, and test and store them correctly.
- Qualify substitutes through form, fit, function, and behavior testing on a rig.
- Source from authorized channels, inspect and test incoming parts, and keep an approved supplier list.
- Preserve engineering software, licenses, interface hardware, and a tested workstation.
- Capture knowledge from experienced staff early.
- Compare options by total cost over the remaining service life, including outage risk.
- Define migration triggers and start migration planning with enough lead time.
- Record deferrals as explicit risk acceptances with review dates.
- Choose long-supported products for new designs, and record their expected support horizon.
- Keep safety procedures, including lockout/tagout and validation of safety functions, central to every replacement.

### Understanding Checkpoints Recap

**Checkpoint Answers**

1. With the digital output module (80 units) also flagged, flagged units are $60 + 80 = 140$, which is all 140 installed units, so the fraction is $140/140 = 1.0$, or 100 percent.
2. $t_{exhaust} \approx 5 / 1.104 \approx 4.5$ years.
3. $n\lambda T_{remaining} = 20 \times 2\times10^{-6} \times 43{,}800 = 1.752$ expected failures over the period.
4. $t_{start} \le 2.5 - 1.5 = 1.0$ year, so the project should begin within about one year, and earlier if the failure rate is uncertain.
5. $25{,}000 + 24{,}000 + 0.25 \times 150{,}000 = 25{,}000 + 24{,}000 + 37{,}500 = 86{,}500$. This is still below the 111,000 of the sustain option under these hypothetical figures, but the gap has narrowed, which shows how sensitive the comparison is to the estimated event probability.

**Conclusion**

Obsolescence management keeps a long-lived PLC installation supportable while its technology, suppliers, software, and skills age around it. It begins with knowing what is installed and what its lifecycle status is, held in a register with check dates that covers every layer from modules to engineering computers. It continues with risk-based prioritization, a deliberate choice among reactive, proactive, and strategic resolutions, and quantitative support from failure rates, Poisson sizing, and total-cost comparisons over the remaining service life. It depends on controls against counterfeit parts, preservation of software and knowledge, clear governance with named owners, explicit risk acceptance when action is deferred, and triggers that start migration with enough lead time. Its effectiveness shows in fewer emergency purchases, less downtime from unavailable parts, and migrations that are planned rather than forced.

**Related Topics**

- Legacy PLC inventory and lifecycle assessment
- Spare Parts Strategy and last-time buy sizing
- Migration planning and phased cutover
- Wiring-preserving I/O replacement
- Ladder logic conversion and behavior verification after migration
- Counterfeit and gray-market parts detection
- Preservation of engineering workstations and licenses
- Cybersecurity for unsupported control systems
- Third-party repair qualification
- Knowledge capture and training for legacy platforms
- Total cost of ownership and risk-based investment planning
- Poisson and reliability-based inventory modeling
- Selecting long-lifecycle products for new designs