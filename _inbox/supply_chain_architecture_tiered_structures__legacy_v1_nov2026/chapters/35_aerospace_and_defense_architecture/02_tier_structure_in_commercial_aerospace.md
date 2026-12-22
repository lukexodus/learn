## Tier Structure in Commercial Aerospace


### Definition and Scope

A **tier structure** describes how a commercial aircraft program organizes its suppliers by contractual proximity to the **airframer** (the original equipment manufacturer, or OEM, that holds the type certificate and delivers the aircraft to airlines and lessors). A supplier that sells directly to the airframer is Tier 1. A supplier that sells to a Tier 1 is Tier 2, and so on down to raw material producers.

Commercial aerospace is distinctive among manufacturing sectors for four reasons:

- **Extreme part counts.** A large twin-aisle aircraft contains several million parts (commonly cited figures run from about 2 to 6 million, including fasteners), sourced from thousands of companies in dozens of countries.
- **Long program lives.** Platforms are produced for 20 to 50 years and supported for longer, so supplier relationships are multi-decade.
- **Regulatory traceability.** Every flight-critical part must be traceable to its material heat lot, process, and certifying organization.
- **Concentrated tiers.** Many Tier 1 and Tier 2 positions are held by one or two qualified suppliers, and the airframer duopoly (Airbus and Boeing for large transport aircraft) shapes the whole structure.

**Key Points**

- Tiers are defined by **contract relationship**, not by technical importance. A Tier 3 casting supplier can halt final assembly as effectively as a Tier 1.
- The same company can sit at different tiers on different programs, or at several tiers on one program (for example, an engine maker that is Tier 1 to the airframer and also supplies parts to a Tier 1 landing gear company).
- Tier labels, work-share percentages, and contract terms vary by program, company, and source. Figures in this document are illustrative or approximate unless stated.

### Structural Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 520" width="100%" role="img" aria-labelledby="t2 d2">
<title id="t2">Commercial Aerospace Tier Pyramid (svg_diagram)</title>
<desc id="d2">Pyramid showing airframer at the top, then Tier 1 systems and structures integrators, Tier 2 component suppliers, Tier 3 detail parts and special processes, and raw material producers at the base, with approximate supplier counts increasing downward.</desc>
<rect width="800" height="520" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Commercial Aerospace Tier Pyramid (svg_diagram)</text>
<polygon points="400,50 480,50 500,100 300,100 320,50" fill="#c5cae9" stroke="#283593" />
<text x="400" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Airframer / OEM</text>
<text x="400" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Integration, certification</text>
<polygon points="300,106 500,106 540,176 260,176" fill="#ffe0b2" stroke="#e65100" />
<text x="400" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Tier 1</text>
<text x="400" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Engines, structures, avionics, landing gear</text>
<text x="400" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Tens to low hundreds of suppliers</text>
<polygon points="260,182 540,182 590,262 210,262" fill="#c8e6c9" stroke="#2e7d32" />
<text x="400" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Tier 2</text>
<text x="400" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Actuators, castings, forgings, harnesses, sensors</text>
<text x="400" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Hundreds of suppliers</text>
<polygon points="210,268 590,268 640,348 160,348" fill="#fff9c4" stroke="#f9a825" />
<text x="400" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Tier 3</text>
<text x="400" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Machined detail parts, fasteners, special processes</text>
<text x="400" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Thousands of suppliers</text>
<polygon points="160,354 640,354 700,434 100,434" fill="#f3e5f5" stroke="#8e24aa" />
<text x="400" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Tier 4 and Below</text>
<text x="400" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Distributors, sub-processors, electronics components</text>
<text x="400" y="416" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Many thousands of suppliers</text>
<polygon points="100,440 700,440 760,500 40,500" fill="#eceff1" stroke="#546e7a" />
<text x="400" y="466" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Raw Material and Mining</text>
<text x="400" y="484" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Titanium sponge, aluminum, nickel, carbon fiber precursor, rare earths</text>
</svg>

```mermaid
flowchart TD
    AIR["Airframer / OEM<br/>Airbus, Boeing, Embraer, COMAC"] --> ENG["Engine OEM<br/>CFM, Pratt and Whitney, Rolls-Royce"]
    AIR --> STR["Structures Tier 1<br/>Fuselage, wings, empennage"]
    AIR --> SYS["Systems Tier 1<br/>Avionics, flight controls, landing gear"]
    AIR --> INT["Interiors Tier 1<br/>Seats, galleys, lavatories, IFE"]
    ENG --> ET2["Engine Tier 2<br/>Blades, discs, bearings, FADEC parts"]
    STR --> ST2["Structures Tier 2<br/>Forgings, composites, machined parts"]
    SYS --> SYT2["Systems Tier 2<br/>Actuators, sensors, boards"]
    INT --> IT2["Interiors Tier 2<br/>Foam, textiles, electronics"]
    ET2 --> T3["Tier 3<br/>Castings, fasteners, special processes"]
    ST2 --> T3
    SYT2 --> T3
    IT2 --> T3
    T3 --> RAW["Raw Material<br/>Ti, Al, Ni alloys, carbon fiber, resins"]
```

### Tier-by-Tier Breakdown

#### Airframer (OEM)

The airframer defines top-level requirements, owns the type certificate, designs or integrates the aircraft, runs final assembly and flight test, and delivers to customers. Principal large-transport OEMs are Airbus and Boeing. Regional and narrowbody competitors include Embraer, COMAC, ATR, and De Havilland Canada, among others. Airframers typically retain design authority for aerodynamics, systems architecture, and certification, and outsource a large share of manufacturing value.

**Typical airframer responsibilities**

- Top-level requirements and certification basis
- System architecture and interface control
- Supplier selection and management
- Final assembly, ground and flight test
- Delivery, customer support, and continued airworthiness

#### Tier 1

Tier 1 suppliers contract directly with the airframer and usually deliver complete systems, major structures, or propulsion.

| Category | Examples of Product | Typical Characteristics |
| --- | --- | --- |
| Propulsion | Turbofan engines, nacelles, thrust reversers | Engine OEM may sell directly to airlines (buyer-furnished equipment) |
| Major structures | Fuselage sections, wing boxes, empennage, doors | Often risk-sharing partners with co-funded design |
| Avionics and flight systems | Flight management, displays, communications, flight controls | Software-intensive, DO-178C and DO-254 assurance |
| Landing gear and actuation | Main and nose gear, brakes, wheels | High-load, long-life, large aftermarket |
| Power and environmental | Electrical power generation, air conditioning, pressurization | Safety-critical systems integration |
| Interiors | Seats, galleys, lavatories, in-flight entertainment | Highly customer-configurable; lead times driven by airline selection |

**Buyer-furnished equipment (BFE) versus seller-furnished equipment (SFE).** For items such as engines, seats, and sometimes in-flight entertainment, the airline may select the supplier (BFE) while the airframer integrates it. For SFE, the airframer selects and purchases the item. This distinction changes which party manages the supplier relationship and carries delivery risk.

**Build-to-print versus build-to-specification versus risk sharing.** Tier 1 suppliers operate under three common models:

1. **Build-to-print:** the airframer provides the full design; the supplier manufactures.
2. **Build-to-specification:** the supplier designs to performance and interface requirements.
3. **Risk sharing:** the supplier also co-funds non-recurring costs and is paid through revenue share.

#### Tier 2

Tier 2 suppliers sell components and sub-assemblies to Tier 1 companies.

- Actuators, valves, pumps, and sensors
- Engine blades, vanes, discs, and combustor parts (often to an engine OEM)
- Large forgings and castings
- Composite layups and sub-structures
- Wire harnesses and electronic boards
- Machined structural fittings and ribs

Tier 2 suppliers frequently hold the **specialized process knowledge** (for example, investment casting of single-crystal turbine blades) that makes them difficult to replace.

#### Tier 3 and Below

Tier 3 suppliers provide detail parts and processes.

- Fasteners, bushings, seals, and standard hardware
- Machining, grinding, and surface finishing
- **Special processes** such as heat treatment, anodizing, plating, chemical conversion coating, welding, and non-destructive testing (NDT). Many require **Nadcap** accreditation, an industry audit program administered by the Performance Review Institute.
- Electronic components (passive parts, connectors, semiconductors) via distributors

#### Raw Material

At the base sit producers and processors of:

- **Titanium** (sponge, ingot, mill products)
- **Aluminum and aluminum-lithium alloys**
- **Nickel and cobalt superalloys**
- **Carbon fiber and resin systems**, including precursor chemicals
- **Specialty elements** such as rhenium, hafnium, and rare earths for engine and electronics applications

Supply of some materials is geographically concentrated, creating exposure to export controls, trade disputes, and sanctions. The specific shares for any material change over time and by source, so they should be verified for any real analysis.

### Tier Characteristics Compared

| Attribute | Airframer | Tier 1 | Tier 2 | Tier 3 | Raw Material |
| --- | --- | --- | --- | --- | --- |
| Customer | Airlines, lessors, governments | Airframer | Tier 1 | Tier 1 or 2 | Processors |
| Design authority | Aircraft-level | System or structure | Component | Usually none | Material specification |
| Regulatory role | Type certificate holder | Production or design approval, parts approval | Often supplier under Tier 1 quality system | Process or part supplier | Material certification |
| Capital intensity | Very high | High | Medium to high | Medium | High |
| Number of firms (relative) | Very few | Tens to low hundreds | Hundreds | Thousands | Fewer, concentrated |
| Typical contract | Sales contract with customer | Long-term agreement, risk-sharing, or PO | PO and LTA | PO | Supply agreement |
| Margin tendency | Varies with cycle and program | Moderate | Moderate | Thin to moderate | Cyclical |
| Visibility to airframer | Direct | Direct | Partial | Often low | Rare |

### Regulatory and Quality Framework

Commercial aerospace relies on a layered quality and certification system.

**Approvals and rules (varies by jurisdiction)**

- **FAA 14 CFR Part 21** and **EASA Part 21** govern design and production approvals. The type certificate holder is responsible for conformity and airworthiness, including the control of suppliers.
- **Production Organisation Approval (POA)** or **Production Certificate (PC)** covers manufacturing organizations.
- **Parts Manufacturer Approval (PMA)** and **EASA Part 21 Subpart K and Subpart G provisions** address replacement parts.
- Authorized release documents such as **EASA Form 1** and **FAA Form 8130-3** attest that a part conforms to approved data.

**Industry quality standards**

| Standard | Purpose |
| --- | --- |
| AS9100 / EN 9100 / JISQ 9100 | Aerospace quality management system built on ISO 9001 |
| AS9110 | Maintenance organizations |
| AS9120 | Stockist distributors |
| AS9102 | First Article Inspection |
| AS9145 | Advanced Product Quality Planning and Production Part Approval Process for aerospace |
| AS13100 | Aero engine supplier quality requirements |
| AS5553 / AS6174 | Counterfeit electronic and material avoidance |
| Nadcap | Special process accreditation |
| IAQG OASIS database | Shared registry of certified aerospace suppliers |

**Flowdown principle.** Requirements flow down the chain through purchase order clauses and quality agreements. A prime-level requirement (for example, a specific material specification, traceability, or cybersecurity control) is passed contractually to each subsequent tier. [Inference] In practice, flowdown quality tends to degrade with depth, which is why lower tiers often show higher rates of nonconformance and counterfeit exposure.

### Representative Programs and Their Structures

| Program | Airframer Approach | Notable Tier 1 or Partner Examples |
| --- | --- | --- |
| Boeing 787 | Global risk-sharing for major structures | Mitsubishi Heavy Industries (wing box), Kawasaki Heavy Industries (fuselage sections), Leonardo (fuselage and stabilizer sections), Spirit AeroSystems (forward fuselage) |
| Boeing 737 | Long-standing in-house integration with a major fuselage supplier | Spirit AeroSystems (fuselage), CFM International (LEAP-1B engines) |
| Airbus A320 family | Strong in-house structure plus European partners | Airbus sites in multiple countries; CFM and Pratt and Whitney engines |
| Airbus A350 | Mix of in-house and partner structures with extensive composites | Airbus sites and partners across Europe; Rolls-Royce Trent XWB engines |
| Embraer E2 | Risk-sharing with international partners | Pratt and Whitney (GTF engines), Collins Aerospace and others for systems |
| COMAC C919 | Domestic integration with Western-origin systems | CFM (LEAP-1C), Honeywell, Collins, Parker and other international suppliers |

Details of work-share and partner assignments change over time through acquisitions, divestitures, and program restructuring. For example, Airbus took over certain Spirit AeroSystems operations as part of the 2024 restructuring agreements announced between Boeing, Airbus, and Spirit. [Unverified] The final terms and status should be confirmed against current company disclosures.

### Concentration, Visibility, and Risk

#### Supply Concentration

Many aerospace supply nodes have one or two qualified sources:

- **Large structural forgings and castings:** a small number of global producers can make the largest parts.
- **Turbine blade castings and discs:** specialized foundries and forge shops with multi-year qualification cycles.
- **Titanium and nickel superalloy mill products:** limited global capacity and geographic concentration.
- **Aerospace-grade fasteners and special coatings:** restricted by process accreditation.

Qualification of a new source commonly takes years because it requires material qualification, process validation, first-article inspection, and sometimes certification-authority approval. Specific durations depend on the part and program.

#### Visibility Problem

An airframer typically has direct visibility into Tier 1 and partial visibility into Tier 2. Below that, it often relies on the Tier 1's own supplier management. Disruptions at Tier 3 or Tier 4, such as a single plating shop or casting foundry, can be discovered only after delivery slips.

**Supply chain risk model.** A simple exposure estimate for a part $p$ combines the probability of disruption at each node it depends on. If node $i$ has independent disruption probability $q_i$ over a period, the probability that at least one required node fails is:

$$P_{\text{fail}}(p) = 1 - \prod_{i \in S(p)} (1 - q_i)$$

where $S(p)$ is the set of required single-source nodes in the part's supply path. [Inference] Real disruptions are correlated (shared region, shared raw material, shared process), so this independent-failure model tends to understate true risk.

**Illustrative example.** A wing fitting depends on a titanium forging supplier ($q=0.04$), a machining shop ($q=0.03$), a plating process shop ($q=0.05$), and a titanium mill ($q=0.02$). The probability that at least one disrupts delivery in the period is:

$$P_{\text{fail}} = 1 - (0.96)(0.97)(0.95)(0.98) \approx 1 - 0.8669 = 0.133$$

So even with individually small risks, the chain has roughly a 13% chance of at least one disruption (hypothetical values).

```python
from math import prod

def chain_failure_probability(node_probs):
    return 1 - prod(1 - q for q in node_probs)

nodes = {
    "titanium_forging": 0.04,
    "machining": 0.03,
    "plating": 0.05,
    "titanium_mill": 0.02,
}

p = chain_failure_probability(nodes.values())
print(f"Chain disruption probability: {p:.3f}")
```

**Output**

```text
Chain disruption probability: 0.133
```

#### Bullwhip Effect

Demand signals amplify as they move upstream. An airframer's rate change from, for example, 42 to 47 aircraft per month appears as larger order swings at Tier 2 and Tier 3 suppliers, who add safety stock and extend lead times. Upstream firms also carry long capacity-lead times (new furnaces, presses, and autoclaves can take years), making rate ramps and rate cuts both disruptive.

#### Typical Lead-Time Profile

The table below gives **illustrative ranges** only. Actual values depend on the part, supplier, and market conditions.

| Item | Illustrative Lead Time |
| --- | --- |
| Standard fasteners | Weeks to a few months |
| Machined detail parts | Months |
| Large castings and forgings | Many months to over a year |
| Engine turbine blades and discs | Many months to well over a year |
| Major structural assemblies | One to two years from order to delivery in constrained periods |
| New supplier qualification | Often multiple years |

### Consolidation and Vertical Integration

The tier structure is not static.

- **Tier 1 consolidation.** Large mergers (for example, the combination of United Technologies and Raytheon, later renamed RTX, and Collins Aerospace's formation through combinations of Rockwell Collins and UTC Aerospace Systems) created mega-suppliers that span avionics, power, interiors, and actuation.
- **Insourcing by airframers.** After supply-chain problems, airframers have brought critical work back (for example, Boeing's acquisition of Vought's 787 operations in 2009, and its announced plan to acquire Spirit AeroSystems, as noted above). [Unverified] Current completion status should be checked.
- **Private-equity roll-ups at Tier 2 and Tier 3** of machining, castings, and special-process shops, which can change quality culture, capital investment, and pricing behavior.
- **Aftermarket as profit pool.** Suppliers accept thin initial margins on original equipment to secure decades of high-margin spares and repair revenue, particularly in engines, landing gear, and avionics. [Inference] This incentive shapes pricing and intellectual-property negotiations at every tier.

### Aftermarket and Lifecycle Considerations

The tier structure extends beyond production.

- **Original Equipment (OE)** work covers new aircraft build.
- **Aftermarket** covers spares, repairs, overhauls, and modifications over a 25 to 40 year service life.
- **Maintenance, Repair, and Overhaul (MRO)** providers are a parallel network that sources parts from the same Tier 1 and Tier 2 suppliers and from approved alternates (such as PMA part makers).
- **Material, parts, and service agreements** such as power-by-the-hour contracts in engines shift cost risk from the airline to the supplier and tie the supplier's financial performance to fleet reliability.
- **Obsolescence management** is critical for electronic parts. Component lifecycles are far shorter than airframe lifecycles, so avionics suppliers manage last-time buys, redesigns, and long-term storage.

### Digital Thread and Data Integration

Modern programs use a shared digital environment to coordinate tiers.

- **Product Lifecycle Management (PLM)** systems hold the authoritative product baseline.
- **Model-Based Definition (MBD)** embeds tolerances and requirements in 3D models rather than 2D drawings.
- **ARINC, ATA iSpec 2200, and S1000D** govern technical data for operations and maintenance.
- **Supplier portals and EDI** exchange forecasts, orders, and shipping data. Visibility is often poorest at lower tiers that lack digital integration.
- **Digital product passports and serialized part records** are emerging to improve traceability, though adoption maturity varies.
- **Cybersecurity** is a growing flowdown requirement, particularly where defense-adjacent technical data is exchanged. Frameworks such as NIST SP 800-171 and CMMC apply to U.S. defense contracts and increasingly influence commercial supply chains.

### Best Practices for Managing Tiered Structures

1. **Map beyond Tier 1.** Identify sole-source and single-process nodes at least to Tier 3 for flight-critical and long-lead items.
2. **Tier-specific supplier development.** Use APQP and AS9145 early, and place resident engineers at fragile suppliers.
3. **Align contract incentives** so that cost, quality, and delivery obligations are consistent across tiers.
4. **Qualify second sources early** for castings, forgings, and special processes, accepting the cost of dual qualification.
5. **Share demand forecasts** and rate plans transparently to reduce bullwhip amplification.
6. **Monitor financial health** with scorecards and early-warning indicators, especially at thin-margin lower tiers.
7. **Standardize data and PLM environments** to avoid late-discovered interface incompatibility.
8. **Control counterfeit and nonconforming material** with approved-source lists, authorized distributors, and test regimes.
9. **Review geopolitical exposure** by country of origin for materials and critical components, including export-control and sanctions risk.
10. **Plan for the aftermarket** by securing spares rights, data rights, and repair-development agreements in original contracts.

### Common Pitfalls

- Treating tier position as a proxy for criticality, and under-managing low-tier single-source suppliers.
- Assuming flowdown clauses guarantee compliance without audit or surveillance.
- Optimizing unit price at the expense of capacity and resilience.
- Under-investing in rate-ramp readiness at lower tiers before a production increase.
- Ignoring sub-tier insolvency risk during demand downturns, when suppliers lose skilled workforce that is slow to rehire.

**Conclusion**

Commercial aerospace organizes its supply base into a tiered pyramid in which the airframer integrates and certifies, Tier 1 suppliers deliver major systems and structures, and progressively more numerous and specialized suppliers provide components, processes, and raw materials. The structure enables global specialization and cost sharing, but it also creates concentrated chokepoints, limited visibility below Tier 1, and long qualification and capacity lead times. Effective management combines supply-chain mapping, aligned contracts, standardized quality systems, and resilience measures such as second sourcing and shared forecasting.

**Related Topics**

- Prime Contractors and Risk Sharing Partners
- Build-to-Print vs Build-to-Specification Supplier Models
- Sub-Tier Supply Chain Mapping and Visibility
- Special Process Control and Nadcap Accreditation
- Bullwhip Effect and Rate-Ramp Planning
- Aerospace Raw Material Supply (Titanium, Nickel, Carbon Fiber)
- Counterfeit Parts Prevention and Traceability
- Aftermarket, MRO, and PMA Parts Networks
- Supplier Qualification and First Article Inspection
- Supply Chain Resilience and Second-Source Strategy