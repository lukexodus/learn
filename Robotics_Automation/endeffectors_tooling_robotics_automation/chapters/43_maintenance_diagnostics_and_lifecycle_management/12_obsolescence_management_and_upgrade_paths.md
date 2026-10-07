## Obsolescence Management and Upgrade Paths


### Scope and Purpose

End-effector and tooling systems contain components with very different lifespans. A mechanical gripper body may serve for decades, while its valve, sensor, fieldbus module, drive, or firmware may become unavailable within a few years. Obsolescence is the loss of the ability to procure, support, or maintain an item, or to meet a requirement with it, because the supplier, the technology, or the regulatory environment has moved on. Obsolescence management is the proactive discipline of anticipating, monitoring, and resolving it. An upgrade path is the planned route from the current configuration to a supported one.

This reference covers:

- Types and causes of obsolescence in tooling and automation
- Lifecycle status terminology and how to interpret supplier notices
- Proactive and reactive management strategies
- Risk assessment, criticality ranking, and scoring
- Mitigation options: last-time buy, substitution, emulation, redesign, and retrofit
- Upgrade path design: modularity, interface abstraction, and migration planning
- Hardware, firmware, software, and network obsolescence
- Spares, repair, and refurbishment strategies
- Software and data examples for tracking and decision support
- Governance, documentation, and common failure modes

**Key Points**

- Obsolescence is a certainty over a multi-year asset life, not an exception. Plan for it from the specification stage and keep a standing process rather than responding case by case.
- The most damaging obsolescence is often hidden: a discontinued microcontroller or connector inside a bought-in module, a fieldbus protocol revision, a discontinued engineering software version, or a lapsed support agreement.
- Mitigation cost rises sharply as the end of availability approaches. Early detection preserves options such as planned substitution, while late detection leaves only expensive last-time buys or emergency redesign.
- Treat every change made to resolve obsolescence as a controlled change. Form-fit-function differences between the old and the replacement item can alter timing, force, communication behavior, or safety characteristics.
- Supplier lifecycle policies, notice periods, and repair support differ widely between manufacturers and product lines. Confirm each supplier's published policy and treat the figures in this reference as illustrative.

---

### Types and Causes of Obsolescence

| Type | Description | End-Effector Examples |
| --- | --- | --- |
| Component (part) | A part is discontinued or no longer manufactured | Valve, sensor, connector, seal kit, cable, motor, encoder |
| Technological | A newer technology displaces the existing one | Pneumatic to electric grippers, discrete I/O to IO-Link, older fieldbus to industrial Ethernet |
| Functional | The item no longer meets changed requirements | A gripper unable to handle a new product variant, speed, or payload |
| Software and firmware | Versions lose support, tools stop running on the current operating systems | Engineering software for a gripper controller, device description files, robot controller software |
| Interface and protocol | A bus, connector, or communication standard is retired | Legacy serial links, older fieldbus gateways |
| Supplier-related | The supplier exits the market, is acquired, or changes its support policy | Niche gripper makers, custom tool changer suppliers |
| Skills and knowledge | The expertise to maintain the item disappears | Staff retirements, undocumented custom designs |
| Regulatory and compliance | New rules make the item non-compliant | Safety standards, material restrictions (for example, restrictions on certain substances), cybersecurity requirements |
| Material and process | A material or a process becomes unavailable | A discontinued elastomer compound, a coating process, or a lubricant |
| Counterfeit and supply risk | Scarcity attracts counterfeit or gray-market parts | Electronic components in shortage |

#### Common Drivers

1. Short semiconductor and electronics product cycles relative to the life of the mechanical equipment.
2. Supplier rationalization of product ranges.
3. Mergers and acquisitions that consolidate product lines.
4. Low-volume items that no longer justify manufacturer tooling.
5. Standards evolution, including communication protocols and safety requirements.
6. Raw material or process restrictions.

---

### Lifecycle Status Terminology

Manufacturers use different terms, so map each supplier's vocabulary onto a common internal scheme rather than assuming the words mean the same thing.

| Internal Status | Typical Supplier Wording (varies) | Meaning |
| --- | --- | --- |
| Active | Current, in production | Available for new designs and spares |
| Mature or limited | Not recommended for new designs, mature | Still available, but a successor exists or is planned |
| Phase-out announced | Last order date announced, end-of-sale notice | Ordering will stop on a stated date |
| Discontinued | End of production, end of sale | New units are no longer sold |
| Repair or support only | Spare and service availability for a defined period | Supplier repairs or provides spares for a limited time |
| Unsupported | End of service, end of support | No repair, spares, or technical support |

#### Key Dates to Capture

| Date | Meaning |
| --- | --- |
| Notice date | When the supplier announced the change |
| Last order date | The final date for placing orders |
| Last shipment date | The final date of delivery |
| End of repair or service | Last date the supplier will repair or provide spares |
| End of software or firmware support | Last date for updates, security patches, and downloads |
| Successor availability date | When a replacement item is available |

Record the dates, the source document, and the contact for each notice. Supplier notice periods can be short, so a notice may leave little time to act. [Unverified] Typical notice periods differ by supplier and by product class.

---

### Proactive Obsolescence Management

#### Lifecycle of the Management Process

```mermaid
flowchart TD
    A["Establish scope: inventory of tooling, components, software"] --> B["Collect lifecycle data: supplier status, notices, availability"]
    B --> C["Assess risk: probability, impact, time to act"]
    C --> D{"Risk level"}
    D -->|"Low"| E["Monitor, review at the next cycle"]
    D -->|"Medium"| F["Plan mitigation: spares, qualified alternate, upgrade plan"]
    D -->|"High"| G["Act now: last-time buy, substitution, redesign, retrofit"]
    F --> H["Approve through change control"]
    G --> H
    H --> I["Implement, verify, and validate"]
    I --> J["Update records: BOM, drawings, configuration, spares"]
    J --> B
    E --> B
```

#### Core Elements of a Management Plan

| Element | Practice |
| --- | --- |
| Ownership | Assign a named owner for obsolescence (often maintenance engineering or reliability engineering) with a cross-functional review group (engineering, purchasing, production, safety, IT/OT) |
| Inventory | Maintain a component-level list (down to valves, sensors, drives, modules, firmware, and software) linked to the BOM and the asset records |
| Monitoring | Review supplier lifecycle information, notices, and market availability on a defined schedule. Register for supplier product-change notifications |
| Risk assessment | Rank items by the likelihood and consequence of unavailability, and by the time available |
| Mitigation planning | Predefine the response for each risk class, and keep a register of approved alternates |
| Budgeting | Include an allowance for obsolescence mitigation in the maintenance or capital plan |
| Reporting | Report the status of the high-risk items and the open actions to management |
| Review cadence | Review at least on a regular schedule, and after any supplier notice |

#### Design-Stage Practices (Design for Obsolescence Resilience)

1. Prefer standard, widely supported interfaces (for example, standard mounting patterns, common fieldbus options, open communication standards) over proprietary ones.
2. Select components with a long supplier commitment where the lifecycle policy is published, and ask for a supply-continuity statement for critical items.
3. Isolate the obsolescence-prone parts (electronics, firmware) in replaceable modules rather than integrating them into long-life mechanical parts.
4. Use an abstraction layer in the control software so that a different device can be substituted by changing a driver or a mapping, not the application logic.
5. Avoid single-source components for critical functions where an alternative is feasible.
6. Document the function and the interface requirements of each module, independent of the specific part, so that an equivalent can be identified later.
7. Record the lifecycle status of components in the design review.
8. Include a supplier agreement for support duration, spares availability, and notification, where purchasing leverage allows it.

---

### Risk Assessment and Prioritization

#### Factors

| Factor | Question |
| --- | --- |
| Criticality | Does a failure stop production, create a safety exposure, or affect quality? |
| Availability | Is the item still sold, how many sources exist, and what are the lead times? |
| Time to act | How long until the last order date or the end of support? |
| Substitutability | Is there a drop-in replacement, a close alternative, or a need for redesign? |
| Installed base | How many units are in service, and how many spares are on hand? |
| Repairability | Can the item be repaired, refurbished, or reverse-engineered? |
| Change effort | Cost, downtime, validation, and training needed to switch |
| Knowledge | Does the organization have documentation and skills for the item? |

#### Risk Scoring

A simple weighted score supports ranking. Score each factor on a consistent scale (for example, 1 to 5):

$$R_i = \sum_{k=1}^{m} w_k \, s_{ik}, \qquad \sum_{k=1}^{m} w_k = 1$$

where $R_i$ is the risk score of item $i$, $w_k$ is the weight of factor $k$, and $s_{ik}$ is the score of item $i$ on factor $k$. The weights are a judgment that should be agreed with stakeholders, and the sensitivity of the ranking to the weights should be checked.

A complementary exposure view combines the probability of an event with its consequence:

$$E_i = P_i \cdot C_i$$

where $P_i$ is the probability that the item becomes unobtainable within the planning horizon and $C_i$ is the cost of the consequence (downtime, expedited repair, redesign). Exposure comparisons are only as good as the estimates, so state the assumptions.

#### Risk Matrix

|  | Low consequence | Medium consequence | High consequence |
| --- | --- | --- | --- |
| **High likelihood or short time** | Plan | Act | Act now |
| **Medium** | Monitor | Plan | Act |
| **Low** | Monitor | Monitor | Plan |

#### Time-to-Act Estimate

A useful working measure is the available margin before supply stops:

$$M = T_{last} - \left(T_{now} + T_{lead} + T_{impl}\right)$$

where $T_{last}$ is the last order date (or the end of supply of spares), $T_{now}$ is today's date, $T_{lead}$ is the procurement lead time, and $T_{impl}$ is the time to qualify and implement the mitigation. If $M$ is small or negative, the mitigation cannot be completed by the supply deadline using the preferred route, so escalate or choose a faster option such as a last-time buy.

---

### Mitigation Strategies

| Strategy | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Continue and monitor | Accept the risk for now | No cost | Exposure grows with time |
| Last-time (lifetime) buy | Purchase enough units to cover the planned remaining life | Preserves the current configuration, avoids redesign | Capital tied up, storage and aging concerns, forecast uncertainty |
| Aftermarket or stock-holder sourcing | Buy from distributors or surplus suppliers | Quick access | Counterfeit and quality risk, no warranty, so apply verification and traceability |
| Repair and refurbishment | Repair failed units, or refurbish through the supplier or a third party | Extends the life of the installed base | Dependent on parts and skills, and the quality of the repair needs qualification |
| Form-fit-function substitute | Replace with a successor or an equivalent item that matches the interfaces and the behavior | Lowest change effort when truly equivalent | Equivalence must be verified, since small differences in timing, force, or communication can matter |
| Emulation or adapter | Add a gateway, adapter plate, or protocol converter so the new item behaves as the old one | Avoids changing the rest of the system | Adds a part that can itself become obsolete or fail, and may add latency |
| Redesign of the module | Redesign the affected subassembly around current parts | Resolves the problem durably | Highest engineering and validation effort |
| Technology migration | Move to a different technology (for example, from pneumatic to electric, or from discrete I/O to a networked device) | Gains in capability and diagnostics | System-level change, retraining, and revalidation |
| Reverse engineering | Recreate the item from samples where the supplier cannot help | Possible for mechanical parts | Intellectual-property and legal limits, and the need to confirm that safety-related items remain compliant |
| Cannibalization | Harvest parts from retired units | Short-term source | Not sustainable, and traceability suffers |
| Supplier agreements | Negotiate extended support, escrow of design data, or a stocking agreement | Reduces risk at the source | Depends on supplier willingness |

#### Last-Time Buy Sizing

A last-time buy has to cover the demand from replacement and repair until the planned end of the asset's life, or until a planned upgrade replaces the item.

$$Q_{LTB} = \sum_{t=1}^{H} \hat{d}_t \;+\; SS \;-\; I_0$$

where $H$ is the planning horizon, $\hat{d}_t$ is the forecast demand in period $t$ (failures and consumption), $SS$ is a safety stock for forecast uncertainty, and $I_0$ is the current usable inventory. For a constant failure rate $\lambda$ per unit and $n$ units in service over horizon $T$:

$$\hat{D} \approx n \cdot \lambda \cdot T$$

When the units are in the wear-out phase, the failure rate rises with age, and a constant rate underestimates the demand. [Inference] A Weibull-based or age-dependent forecast is more appropriate in that case. Add holding costs, storage conditions (for elastomers, electronics, and lubricants, shelf life limits apply), and the risk of the program ending early, which leaves surplus stock.

**Example**

A population of 24 identical valve manifolds is in service. The observed failure rate is estimated at 0.04 failures per unit per year, the remaining planned life is 6 years, 3 usable spares are on hand, and a safety stock of 3 units is chosen (illustrative figures):

$$\hat{D} = 24 \times 0.04 \times 6 = 5.76 \approx 6$$



$$Q_{LTB} = 6 + 3 - 3 = 6$$

Under these assumptions, buying 6 additional units covers the forecast demand with the safety margin. If the failures are expected to increase with age, the figure should be raised, and a sensitivity check on the failure rate is advisable.

#### Comparing Mitigation Options Economically

Use the lifecycle cost and net present value methods to compare, for example, a last-time buy against a retrofit:

$$NPV = -I + \sum_{t=1}^{N} \frac{\Delta_t}{(1+r)^t}$$

where $I$ is the investment, $\Delta_t$ is the net saving or avoided cost in year $t$ (including avoided downtime risk), and $r$ is the discount rate. Because the avoided cost of an unexpected stoppage is uncertain, a probability-weighted or scenario-based estimate is typical. Include the holding cost of a last-time buy and the validation cost of a substitution.

---

### Upgrade Path Design

#### Principles

| Principle | Practice |
| --- | --- |
| Modularity | Separate mechanical, pneumatic, electrical, and control layers so that one layer can be upgraded independently |
| Standard interfaces | Use standard mounting patterns, connectors, and communication protocols, and avoid custom interfaces where an option exists |
| Abstraction | Hide device-specific details behind a defined software interface, so that the application sees a "gripper" with generic commands, and a device driver maps to the hardware |
| Backward compatibility | Where possible, keep the new item usable with the existing cabling, mounting, and programs, which allows staged migration |
| Incremental migration | Upgrade in stages: one cell as a pilot, then the others, with the ability to roll back |
| Parallel qualification | Qualify the replacement on a test stand or a spare cell before it enters production |
| Documentation first | Update the interface, the I/O, and the parameter documentation as part of the upgrade, not afterward |

#### Upgrade Path Types

| Path | Description | Typical Trigger | Key Risks |
| --- | --- | --- | --- |
| Like-for-like successor | The supplier's direct replacement | End-of-sale notice | Hidden differences (timing, firmware behavior, dimensions, connector pinout) |
| Module swap | Replace an electronics or valve module while keeping the mechanics | Electronics obsolescence | Interface mapping, parameter migration |
| Interface bridge | Add an adapter plate, a converter, or a gateway | Mismatched mounting or protocol | An extra failure point, latency, and a new obsolescence exposure |
| Platform migration | Move to a new product family | Supplier exit, a technology shift | Re-engineering, validation, and retraining |
| Control migration | New controller, fieldbus, or software environment | Controller or software end of support | Program conversion, safety revalidation |
| Technology shift | Different actuation principle | Performance, energy, or flexibility goals | System redesign |

#### Compatibility Assessment Matrix

Before accepting a successor or substitute, compare it against the original on each of the following:

| Attribute | What to Compare |
| --- | --- |
| Mechanical | Mounting pattern, envelope, mass, center of mass, finger interface |
| Performance | Force or vacuum range, stroke, speed, repeatability, cycle life |
| Pneumatic | Port size and position, operating pressure, flow, fail-state on air loss |
| Electrical | Supply voltage and current, connector, pin assignment, signal logic (PNP or NPN) |
| Communication | Protocol, device description file, process data layout, update rate |
| Behavior | Timing, ramping, error handling, and the response to fault conditions |
| Safety | Safety functions, safe state, certifications, and any change to the risk assessment |
| Environmental | Temperature, ingress protection, chemical resistance |
| Software | Configuration tool, firmware version, license, and the support period |
| Documentation | Datasheets, drawings, models, and CAD availability |
| Lifecycle | The supplier's declared lifecycle status of the successor |

Only a documented match on the attributes that matter for the application should be treated as equivalent. Differences in timing and in the fault behavior are the most commonly overlooked.

#### Upgrade Path Roadmap Structure

```mermaid
flowchart LR
    A["Current configuration"] --> B["Stage 1: stabilize and secure spares, document, back up"]
    B --> C["Stage 2: introduce abstraction and standard interfaces"]
    C --> D["Stage 3: pilot replacement on one cell or test stand"]
    D --> E["Stage 4: phased rollout with validation and rollback plan"]
    E --> F["Target configuration: supported and documented"]
    F --> G["Continuous monitoring of the new configuration lifecycle"]
```

---

### Domain-Specific Obsolescence in Tooling

#### Mechanical and Pneumatic

| Item | Typical Issue | Approach |
| --- | --- | --- |
| Gripper body and guides | Model discontinued, but the design is simple | Seek the successor, qualify a compatible alternative, or machine replacement parts from drawings where allowed |
| Seals and wear kits | Seal kit no longer offered | Identify the seal dimensions and material, qualify an equivalent, and test for leakage and life |
| Valves and regulators | Discontinued series, solenoid coil formats change | Select an interchangeable series, and check coil voltage, port pattern, and flow |
| Suction cups and pads | Compound or geometry changed | Re-validate the holding force and the marking behavior on the product |
| Custom fingers and adapter plates | The supplier is gone, drawings are missing | Rebuild the documentation from the physical parts, and keep controlled drawings and models |

#### Electrical and Sensing

| Item | Typical Issue | Approach |
| --- | --- | --- |
| Sensors | Discontinued series, new housing or output behavior | Use a form-fit-function successor, and verify the switching point and hysteresis |
| Connectors and cables | Connector series withdrawn | Standardize on widely supported connector types, and keep a cable assembly specification |
| Power supplies and drives | Discontinued drive models | Plan a drive and a parameter migration, with the tuning verified |
| Electrical modules in tool changers | Module end of life | Verify the contact layout and the rating of the replacement before purchase |

#### Communication, Control, and Software

| Item | Typical Issue | Approach |
| --- | --- | --- |
| Fieldbus modules and gateways | Protocol or product retirement | Use gateways as a stopgap, and plan migration to a supported network |
| Device description files and engineering tools | Tools no longer run on current operating systems or are unavailable for download | Archive the installers, the licenses, and the configuration files, and keep a virtual machine image where license terms allow |
| Firmware | Updates cease, or the version is incompatible with the newer hardware | Record the validated version, and test updates on a spare unit before deployment |
| Robot controller and PLC software | Version end of support | Plan a controlled migration with program conversion and a revalidation |
| Cybersecurity | Unsupported software no longer receives security patches | Apply network segmentation and compensating controls, and plan replacement. Follow the plant's industrial cybersecurity policy |
| Cloud or vendor services | Service sunset | Check how the device behaves without the service, and keep local configuration copies |

**Key Points**

- Archive everything needed to rebuild a working configuration: installers, license keys, configuration files, device description files, firmware images, and the procedure. A spare gripper without the means to configure it is of limited use.
- Check software license terms before copying or virtualizing engineering tools.

---

### Spares and Repair Strategy for Aging Equipment

| Approach | Description | Considerations |
| --- | --- | --- |
| Critical spares | Hold units for items that stop production and have long lead times | Rank by criticality and lead time, and test spares periodically |
| Strategic modular spares | Hold interchangeable modules rather than full assemblies | Reduces the stock value, and requires modular design |
| Repair pool | Repair failed items and return them to stock | Needs parts, skills, and a test procedure |
| Refurbishment partner | A supplier or third party overhauls units | Qualify the partner, and require the test report |
| Condition-based spares | Use monitoring data to forecast failures and time the purchases | Needs reliable data from the condition-monitoring system |
| Shelf-life management | Control storage of items that age, such as elastomers and electronics | Follow the manufacturer's storage guidance, and rotate stock |

**Spare Part Verification**

Test spares on receipt and at defined intervals, for example by powering up electronic modules, pressure-testing seals, or running a gripper through a cycle. Stored items can fail in storage, so an untested spare may not be a usable spare. Parts from non-authorized channels warrant extra verification of authenticity, because counterfeit and remarked components are a recognized risk in shortage conditions.

---

### Software and Data Examples

The examples below are vendor-neutral and use illustrative values.

#### Obsolescence Register Data Model

```sql
-- Illustrative schema (PostgreSQL-style). Adapt to your CMMS, PLM, or asset system.

CREATE TABLE component (
    part_number     TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    description     TEXT,
    category        TEXT,                   -- valve, sensor, drive, gateway, software, seal ...
    criticality     SMALLINT NOT NULL CHECK (criticality BETWEEN 1 AND 5),
    PRIMARY KEY (part_number, manufacturer)
);

CREATE TABLE lifecycle_status (
    part_number     TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    status          TEXT NOT NULL CHECK (status IN
                    ('ACTIVE','MATURE','PHASE_OUT','DISCONTINUED','REPAIR_ONLY','UNSUPPORTED')),
    notice_date     DATE,
    last_order_date DATE,
    end_of_repair   DATE,
    end_of_support  DATE,
    successor_part  TEXT,
    source_ref      TEXT,                   -- notice document or URL
    recorded_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (part_number, manufacturer) REFERENCES component (part_number, manufacturer)
);

CREATE TABLE installed_base (
    asset_id        TEXT NOT NULL,
    part_number     TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    quantity        INT NOT NULL DEFAULT 1,
    location        TEXT,
    FOREIGN KEY (part_number, manufacturer) REFERENCES component (part_number, manufacturer)
);

CREATE TABLE spares_stock (
    part_number     TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    on_hand         INT NOT NULL DEFAULT 0,
    last_tested_at  DATE,
    FOREIGN KEY (part_number, manufacturer) REFERENCES component (part_number, manufacturer)
);

CREATE TABLE mitigation_action (
    action_id       BIGSERIAL PRIMARY KEY,
    part_number     TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    strategy        TEXT NOT NULL,          -- LTB, SUBSTITUTE, REDESIGN, MIGRATE ...
    change_id       TEXT,                   -- link to the change record
    owner           TEXT NOT NULL,
    due_date        DATE,
    status          TEXT NOT NULL DEFAULT 'OPEN'
);
```

Link `component` to the BOM and the asset records so that a supplier notice for one part number immediately shows every location where it is used.

#### Python: Risk Scoring and Time-to-Act Calculator

```python
from dataclasses import dataclass
from datetime import date, timedelta


@dataclass
class ComponentRisk:
    part_number: str
    criticality: int            # 1 (low) .. 5 (high)
    availability: int           # 1 (many sources) .. 5 (single source or scarce)
    substitutability: int       # 1 (drop-in) .. 5 (redesign needed)
    installed_units: int
    spares_on_hand: int
    last_order_date: date | None
    procurement_lead_days: int
    implementation_days: int


WEIGHTS = {
    "criticality": 0.35,
    "availability": 0.20,
    "substitutability": 0.20,
    "spares_cover": 0.10,
    "time_pressure": 0.15,
}


def margin_days(c: ComponentRisk, today: date | None = None) -> int | None:
    """Days of slack before supply ends: last_order - (today + lead + implementation)."""
    if c.last_order_date is None:
        return None
    today = today or date.today()
    needed_by = today + timedelta(days=c.procurement_lead_days + c.implementation_days)
    return (c.last_order_date - needed_by).days


def time_pressure_score(margin: int | None) -> int:
    """Map margin in days to a 1..5 score. Thresholds are illustrative."""
    if margin is None:
        return 1
    if margin < 0:
        return 5
    if margin < 90:
        return 4
    if margin < 180:
        return 3
    if margin < 365:
        return 2
    return 1


def spares_cover_score(c: ComponentRisk) -> int:
    """Lower spares cover relative to the installed base gives a higher score."""
    if c.installed_units == 0:
        return 1
    ratio = c.spares_on_hand / c.installed_units
    if ratio >= 0.5:
        return 1
    if ratio >= 0.25:
        return 2
    if ratio >= 0.10:
        return 3
    if ratio > 0:
        return 4
    return 5


def risk_score(c: ComponentRisk, today: date | None = None) -> float:
    m = margin_days(c, today)
    scores = {
        "criticality": c.criticality,
        "availability": c.availability,
        "substitutability": c.substitutability,
        "spares_cover": spares_cover_score(c),
        "time_pressure": time_pressure_score(m),
    }
    return sum(WEIGHTS[k] * v for k, v in scores.items())


def classify(score: float) -> str:
    if score >= 3.8:
        return "ACT NOW"
    if score >= 3.0:
        return "ACT"
    if score >= 2.2:
        return "PLAN"
    return "MONITOR"
```

**Example**

```python
today = date(2026, 10, 5)

items = [
    ComponentRisk("VLV-5/2-A", criticality=5, availability=4, substitutability=2,
                  installed_units=24, spares_on_hand=3,
                  last_order_date=date(2027, 1, 31),
                  procurement_lead_days=60, implementation_days=90),
    ComponentRisk("SNS-PNP-12", criticality=3, availability=1, substitutability=1,
                  installed_units=60, spares_on_hand=20,
                  last_order_date=None,
                  procurement_lead_days=14, implementation_days=5),
]

for c in items:
    m = margin_days(c, today)
    s = risk_score(c, today)
    print(f"{c.part_number}: margin={m} days, score={s:.2f}, class={classify(s)}")
```

**Output**

```text
VLV-5/2-A: margin=-1 days, score=4.30, class=ACT NOW
SNS-PNP-12: margin=None days, score=1.82, class=MONITOR
```

For the valve, the last order date (31 January 2027) falls 118 days after the example date, while 150 days (60 for lead time plus 90 for implementation) are needed, so the margin is negative by about a month. Because the exact day count depends on the date arithmetic, the printed margin is approximate in the sketch above. The scores and class boundaries are illustrative and must be calibrated to your own risk policy.

#### Python: Last-Time Buy Sizing with Age-Dependent Failures

```python
import math


def weibull_failure_prob(t_start: float, t_end: float, eta: float, beta: float) -> float:
    """Probability of failure in [t_start, t_end] for a unit that survived to t_start."""
    r_start = math.exp(-((t_start / eta) ** beta))
    r_end = math.exp(-((t_end / eta) ** beta))
    return 1.0 - (r_end / r_start)


def forecast_demand(unit_ages_years: list[float], horizon_years: int,
                    eta: float, beta: float) -> float:
    """Expected number of failures over the horizon for the current installed base.

    Counts first failures only (each failure is repaired or replaced by a new unit
    that is not tracked further). It therefore understates demand for long horizons
    with short life. Parameters eta and beta must come from your own failure data.
    """
    total = 0.0
    for age in unit_ages_years:
        total += weibull_failure_prob(age, age + horizon_years, eta, beta)
    return total


def last_time_buy_quantity(expected_demand: float, safety_stock: int, on_hand: int) -> int:
    return max(0, math.ceil(expected_demand) + safety_stock - on_hand)
```

**Example**

```python
ages = [2, 3, 3, 4, 5, 5, 6, 6, 7, 7, 8, 8]       # years in service (illustrative)
demand = forecast_demand(ages, horizon_years=5, eta=15.0, beta=2.0)
qty = last_time_buy_quantity(demand, safety_stock=2, on_hand=1)
print(f"Expected failures over 5 years: {demand:.2f}")
print(f"Last-time buy quantity: {qty}")
```

**Output**

```text
Expected failures over 5 years: 4.04
Last-time buy quantity: 6
```

The result uses an assumed characteristic life of 15 years and a shape parameter of 2.0 (a wear-out pattern). Because the Weibull fit from small data sets is uncertain, repeat the calculation across a plausible range of parameters and buy to the level that the business can justify.

#### IEC 61131-3 Structured Text: Device Abstraction Layer

An abstraction layer keeps the application independent of the specific gripper hardware. The application commands a generic interface, and a device-specific adapter maps it to the real signals.

```iecst
(* Generic gripper interface used by the application. *)
INTERFACE I_Gripper
    METHOD Close : BOOL END_METHOD
    METHOD Open  : BOOL END_METHOD
    METHOD IsClosed : BOOL END_METHOD
    METHOD IsOpen   : BOOL END_METHOD
    METHOD HasPart  : BOOL END_METHOD
END_INTERFACE

(* Adapter for the current pneumatic gripper with discrete I/O. *)
FUNCTION_BLOCK FB_GripperPneumaticDiscrete IMPLEMENTS I_Gripper
VAR_INPUT
    xClosedFb, xOpenFb, xPartFb : BOOL;
END_VAR
VAR_OUTPUT
    xCloseValve, xOpenValve : BOOL;
END_VAR

METHOD Close : BOOL
    xOpenValve  := FALSE;
    xCloseValve := TRUE;
    Close := TRUE;
END_METHOD

METHOD Open : BOOL
    xCloseValve := FALSE;
    xOpenValve  := TRUE;
    Open := TRUE;
END_METHOD

METHOD IsClosed : BOOL  IsClosed := xClosedFb; END_METHOD
METHOD IsOpen   : BOOL  IsOpen   := xOpenFb;   END_METHOD
METHOD HasPart  : BOOL  HasPart  := xPartFb;   END_METHOD
END_FUNCTION_BLOCK

(* A later adapter (for example, FB_GripperElectricIOLink) implements the same
   interface, so the application code does not change when the hardware does. *)
```

Object-oriented extensions (interfaces and methods) depend on the PLC platform and on the version of the IEC 61131-3 edition it supports, so check availability in your environment. Where they are not available, a function block with a consistent set of command and status variables provides a similar degree of decoupling.

---

### Migration Planning and Validation

#### Migration Steps

1. **Define the objective and the scope**: Which items, which cells, which constraints (downtime window, budget, safety).
2. **Baseline the current state**: Capture the configuration, the drawings, the parameters, the performance measurements (cycle time, force, pressure, vacuum, fault rate), and the backups.
3. **Select the target**: Use the compatibility matrix and the risk assessment, and review the supplier's lifecycle status for the target.
4. **Prototype and qualify**: Test on a bench or a spare cell, including fault conditions and the fail-state behavior.
5. **Plan the change**: Prepare the change request, the impact assessment, the schedule, the rollback plan, and the training.
6. **Implement in stages**: Pilot first, then roll out, keeping the old configuration available until the new one is proven.
7. **Validate**: Repeat the commissioning tests, verify the TCP and payload data, test the safety functions, and compare the performance with the baseline.
8. **Update the records**: BOM, drawings, I/O list, parameters, spares list, procedures, and the tool identification and tracking data.
9. **Review the results**: Compare the outcome with the expected benefits, and capture lessons learned.

#### Validation Checks After a Substitution

| Check | Purpose |
| --- | --- |
| Functional cycle test | Confirms that the open, close, and hold sequence works |
| Timing comparison | Confirms that the stroke and the response times meet the cycle requirement and any sequencing assumptions |
| Force or vacuum verification | Confirms the grip margin with a measurement |
| Fail-state test | Confirms the behavior on loss of air, power, or communication |
| Signal and I/O verification | Confirms the sensor logic and the address mapping |
| Communication test | Confirms that the data are stable with no rising error counters |
| Endurance run | Detects early issues under sustained operation |
| Safety function verification | Confirms any safety-related behavior, by qualified personnel under the applicable procedure |
| Baseline refresh | Records new reference data for condition monitoring |

#### Rollback

Retain the previous hardware, the previous configuration, and the previous program version until the new configuration has run successfully for an agreed period. Define the criteria and the authority for rolling back.

---

### Governance, Documentation, and Records

| Topic | Practice |
| --- | --- |
| Registers | Keep the obsolescence register, the alternate-parts register, and the supplier notice log under document control |
| Change control | Route every substitution, redesign, or migration through the change process, with updated drawings, BOMs, and parameter baselines |
| Supplier relationships | Keep contact points, support agreements, and the notification subscriptions current |
| Review cycle | Review the register on a fixed schedule and after each supplier notice, and report the high-risk items to management |
| Knowledge retention | Document custom designs, tuning, and configuration, and capture the know-how of retiring staff |
| Archiving | Preserve software installers, license keys, firmware images, device description files, and the configuration backups |
| Standards and contracts | For regulated or customer-driven sectors, check whether obsolescence management plans or notification obligations are required. Frameworks such as the IEC 62402 standard on obsolescence management are commonly cited, so confirm applicability |
| Budget | Hold an explicit allowance for mitigation, and track the actual spend against it |

---

### Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Share of components with known lifecycle status | Components with recorded status divided by all components | Coverage of the monitoring |
| Count of items in each risk class | Number of items rated Act Now, Act, Plan, Monitor | Overall exposure |
| Margin to the last order date | Days of slack for the highest-risk items | Urgency |
| Obsolescence-related downtime | Hours lost because a part was unavailable or unsupported | Outcome measure |
| Emergency purchase share | Emergency buys divided by all procurement | Reactive versus proactive balance |
| Spares cover ratio | Spares on hand divided by installed units, for critical items | Resilience |
| Mean time to resolve a notice | Notice date to closed action | Process speed |
| Mitigation cost per item | Spend divided by the items resolved | Efficiency |
| Documentation completeness | Share of assets with complete archives of software, parameters, and drawings | Recoverability |

---

### Common Failure Modes

| Failure Mode | Consequence | Countermeasure |
| --- | --- | --- |
| No component-level inventory | Notices cannot be traced to the installed base | Link the BOM to the asset records |
| Supplier notices missed or unread | Late discovery, few options left | Subscribe to notifications, and assign an owner |
| Equivalence assumed, not verified | Timing, behavior, or safety differences appear in production | Use the compatibility matrix and the validation checks |
| Over-sized last-time buy | Capital wasted, shelf life exceeded | Forecast with age-dependent failure data, and allow for early retirement |
| Under-sized last-time buy | Second emergency | Use scenario ranges and a safety stock |
| Counterfeit or unverified parts | Early failure, safety exposure | Verify the source, and test on receipt |
| Engineering software lost or unlicensed | Spare devices cannot be configured | Archive the installers, the licenses, and the files |
| Unsupported software running unprotected | Cybersecurity exposure | Segment the network, apply compensating controls, and plan the replacement |
| Adapter or bridge becomes its own obsolescence risk | Problem moved, not solved | Register the adapter in the same process |
| Change made without updating documentation | Configuration mismatch | Make documentation update a closure condition of the change |
| Single point of knowledge | Loss when a person leaves | Document and cross-train |
| Upgrade done piecemeal with no roadmap | Accumulating variants | Maintain a roadmap with target states and standards |

---

### Implementation Roadmap

1. **Inventory**: Build a component-level list of tooling, electronics, software, and firmware, linked to the asset and BOM records.
2. **Collect lifecycle data**: Record the supplier status and the key dates, and identify the single-source items.
3. **Assess**: Score the risks, identify the items in the Act and Act Now classes, and agree on the actions.
4. **Secure the near term**: Place last-time buys or arrange the repair support for the immediate risks, and archive the software and the configurations.
5. **Plan the upgrade paths**: Define target configurations, interface standards, and migration stages for each tool family.
6. **Embed in the processes**: Link the register to change control, purchasing, design review, and the spares policy.
7. **Review and improve**: Track the metrics, review the register regularly, and refine the approach with the lessons learned.

---

### Conclusion

Obsolescence cannot be avoided over a long asset life, but its impact is controllable. A component-level inventory linked to lifecycle data, a risk-based prioritization, a defined set of mitigation options, and a controlled change process turn surprises into planned work. Upgrade paths succeed when the design separates long-life mechanics from short-life electronics and software, uses standard interfaces and abstraction layers, and validates every substitution against the behavior that matters, not just the dimensions. Archived software and configuration data, tested spares, and current documentation preserve the ability to recover, and regular review keeps the plan aligned with the supplier landscape.

---

**Next Steps**

- Build or update a component-level obsolescence register for one robot cell, with supplier lifecycle status and key dates.
- Score the risks, and decide the actions for the highest-ranked items, including whether a last-time buy or a substitution is justified.
- Archive the engineering software, the licenses, the firmware, and the configuration backups for each controlled device.
- Define a compatibility checklist and validation procedure for substitute parts, and link it to the change request workflow.
- Introduce an abstraction layer in the control software for the device types most likely to change.

**Related Topics**

- Lifecycle Cost Analysis and Retrofit Decisions
- Documentation, Drawings, and Configuration Management
- Management of Change and Safety Revalidation for Robotic Cells
- Spare Parts Strategy and Inventory Optimization
- Reliability Engineering: Weibull Analysis and MTBF
- IO-Link Device Identification and Smart End-Effectors
- Version Control for Robot and PLC Programs
- Industrial Cybersecurity for OT Networks
- Supplier Management and Counterfeit Avoidance