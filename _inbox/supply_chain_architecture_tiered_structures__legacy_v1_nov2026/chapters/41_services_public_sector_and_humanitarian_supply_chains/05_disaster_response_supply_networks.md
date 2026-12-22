## Disaster Response Supply Networks


### Prerequisites

Each concept below is used throughout the note, so it is defined first.

| Concept | Working definition |
| --- | --- |
| **Supply network** | A set of interconnected organizations, facilities, and flows (not a single linear chain) through which goods, services, information, and funds move to the point of use. |
| **Tier** | A position in the network. The focal response organization anchors it, Tier 1 suppliers sell directly to it, Tier 2 suppliers sell to Tier 1, and so on. |
| **Disaster** | A serious disruption of a community's functioning that exceeds its own capacity to cope, caused by a hazard (earthquake, flood, storm, epidemic, conflict) interacting with exposure and vulnerability. |
| **Disaster management cycle** | The four commonly described phases: mitigation, preparedness, response, and recovery. |
| **Response phase** | The period during and immediately after the event, when the priority is saving lives and meeting urgent needs. |
| **Lead time** | Elapsed time between a request and its fulfillment. |
| **Surge capacity** | The ability to rapidly increase output, transport, or staffing above normal levels. |
| **Pre-positioning** | Holding stock or capacity in advance, close to where it may be needed. |
| **Framework agreement** | A pre-negotiated contract with a supplier that fixes terms and prices so that orders can be placed quickly later. |
| **Critical infrastructure** | Systems whose failure causes severe public harm: power, water, telecommunications, transport, health care, fuel, and finance. |
| **Resilience** | The ability of a system to absorb disruption, adapt, and recover. |

We need these first because a disaster response supply network is built before the event but activated only after it. Its design therefore depends on preparedness decisions (stock, contracts, plans) and on how quickly those preparations can be turned into delivered goods when infrastructure is damaged and demand is uncertain.

### Concrete Walk-Through: A Cyclone Landfall

Start with one hypothetical case before generalizing. A tropical cyclone is forecast to hit a coastal province. About 300,000 people live in the likely impact zone.

1. **Forecast and early warning (about 3 days before landfall).** The national weather service issues warnings. Authorities order evacuation of low-lying areas, and response agencies review stock positions.
2. **Pre-landfall staging.** Trucks carrying water, shelter kits, and medical supplies move to depots outside the hazard zone but within reach of it.
3. **Impact.** Roads flood, power and mobile networks fail, and the port closes.
4. **Rapid assessment (hours to 2 days).** Teams, aerial surveys, and satellite imagery estimate damage and needs.
5. **Activation of the network.** Government stockpiles, humanitarian agency pre-positioned items, and private-sector partners release supplies.
6. **Corridor restoration.** Engineering crews clear roads, and the airport reopens for limited operations.
7. **Mobilization of surge supply.** Orders flow under framework agreements. Donated goods arrive and must be screened and sorted.
8. **Distribution.** Supplies move from forward depots to distribution points, and then to communities, sometimes by boat or helicopter.
9. **Transition.** Emergency relief gives way to shelter repair, restored markets, and recovery programs.

The network that performed these steps was assembled mostly before the cyclone. That fact drives the architecture described below. We now generalize.

### What Distinguishes Disaster Response Networks

**Key Points**

- **Temporary and rapidly formed.** A disaster response network is often a "network of networks" that combines permanent organizations with ad hoc arrangements formed after the event.
- **Demand shock with high uncertainty.** Timing, location, scale, and mix of needs are not known in advance and change rapidly.
- **Damaged supply side and infrastructure.** The event itself can destroy warehouses, roads, ports, and local suppliers, so the network must work even when its normal assets are impaired.
- **Time criticality.** Value is measured partly in hours. Late delivery of a life-saving item has a high cost that is not captured in its price.
- **No single controller.** Governments, military and civil protection forces, UN agencies, NGOs, volunteer groups, private firms, and communities all act, often without a common command.
- **Mixed motives and rules.** Humanitarian actors follow principles (humanity, neutrality, impartiality, independence), governments follow law and public accountability, and firms follow commercial incentives, so incentives must be reconciled.
- **Convergence.** Large numbers of unsolicited people, offers, and goods arrive, which can overwhelm handling capacity. [Inference] This pattern is widely reported in post-disaster reviews and is not a precise measurement.
- **Dual role of the affected area.** Local markets and suppliers are both victims and a major source of supply, so response choices affect recovery.

### Network Structure and Tiers

| Layer | Typical actors | Roles |
| --- | --- | --- |
| **Demand and authority layer** | Affected population, local and national disaster agencies, civil protection authorities | Define needs, hold legal authority, control entry and priorities |
| **Funding layer** | National budgets, contingency and reserve funds, donors, insurers, pooled funds | Provide money and set conditions |
| **Coordination layer** | Emergency operations centers, UN and sector coordination bodies, civil-military coordination cells | Share information, assign responsibilities, prevent duplication |
| **Response integrators** | Government agencies, military logistics units, UN agencies, NGOs, Red Cross and Red Crescent societies, community groups | Plan, buy, move, and distribute |
| **Tier 1** | Pre-qualified suppliers, freight forwarders, airlines, trucking and shipping firms, warehouse and fuel providers | Supply goods and logistics services under contract |
| **Tier 2** | Manufacturers, sub-carriers, local transporters, equipment rental firms, utilities | Supply components and capacity to Tier 1 |
| **Tier 3 and below** | Raw material producers, local labor, base infrastructure operators | Provide inputs and underlying capacity |
| **Enabling infrastructure** | Ports, airports, roads, power, telecoms, fuel networks | Carry flows, and are often themselves damaged |

**Features specific to this domain**

- **Government is typically the lead actor.** The affected state usually holds primary responsibility, controls customs and entry rules, and runs national stockpiles and emergency operations centers.
- **Private sector is a major supplier and operator.** Retailers, logistics firms, telecoms, and fuel distributors often hold the capacity and data that response needs, and may be the fastest source of goods.
- **Local and community actors act first.** Neighbors and local organizations commonly provide most immediate assistance before external help arrives. [Inference] This is a widely repeated finding in disaster research and not a precise statistic.
- **Shared and concentration dependencies.** A single port, airport, fuel depot, or telecom operator can be a dependency for every actor at once.

```mermaid
flowchart TD
    FUND["Funding: budgets, reserve funds, donors, insurers"] --> INT["Response integrators: government agencies, military logistics, UN agencies, NGOs, community groups"]
    AUTH["Authority and coordination: national disaster agency, emergency operations center, sector coordination"] -. directs and coordinates .-> INT
    INT --> T1A["Tier 1: Pre-qualified goods suppliers"]
    INT --> T1B["Tier 1: Freight, fuel, and warehouse providers"]
    T1A --> T2A["Tier 2: Manufacturers and sub-suppliers"]
    T1B --> T2B["Tier 2: Local carriers, equipment rental, utilities"]
    T2A --> T3["Tier 3 and below: Raw materials and local labor"]
    INT --> POP["Affected population"]
    COMM["Community and local responders"] --> POP
    COMM -. partners with .-> INT
    INFRA["Enabling infrastructure: ports, airports, roads, power, telecoms"] -. carries flows for .-> INT
    INFRA -. carries flows for .-> T1B
```

(svg_diagram) Disaster response supply network layers:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-label="Disaster Response Supply Network Layers (svg_diagram)">
<title>Disaster Response Supply Network Layers (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Disaster Response Supply Network Layers (svg_diagram)</text>
<rect x="90" y="45" width="580" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Funding, authority, and coordination</text>
<text x="380" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Budgets, reserve funds, emergency operations centers, sector coordination</text>
<rect x="90" y="110" width="580" height="52" rx="8" fill="#bfdbfe" stroke="#1d4ed8" />
<text x="380" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Response integrators</text>
<text x="380" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Government agencies, military logistics, UN agencies, NGOs, community groups</text>
<rect x="90" y="175" width="580" height="52" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 1: Direct suppliers and service providers</text>
<text x="380" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Pre-qualified vendors, freight, fuel, warehousing</text>
<rect x="90" y="240" width="580" height="52" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="380" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 2 and below</text>
<text x="380" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Manufacturers, local carriers, raw materials, labor</text>
<rect x="90" y="320" width="580" height="52" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="380" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Enabling infrastructure (cross-cutting)</text>
<text x="380" y="361" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ports, airports, roads, power, telecommunications, fuel</text>
<rect x="90" y="385" width="580" height="52" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="380" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Affected population and local actors</text>
<text x="380" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Recipients, local responders, local markets</text>
<line x1="40" y1="60" x2="40" y2="280" stroke="#374151" stroke-width="2" marker-end="url(#arrDnD)" />
<text x="28" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151" transform="rotate(-90 28 170)">Orders, funds, priorities</text>
<line x1="720" y1="280" x2="720" y2="60" stroke="#374151" stroke-width="2" marker-end="url(#arrUpD)" />
<text x="736" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151" transform="rotate(90 736 170)">Goods, status, reports</text>
</svg>

### Phases and Their Supply Implications

| Phase | Supply network activity | Key design concern |
| --- | --- | --- |
| **Mitigation** | Reduce exposure of supply assets (siting warehouses outside flood zones, hardening roads and ports) | Resilient infrastructure and facility location |
| **Preparedness** | Pre-position stock, sign framework agreements, pre-qualify suppliers, train staff, run exercises, map corridors | Investment before the event with uncertain payoff |
| **Early warning and activation** | Stage goods, alert suppliers, trigger funds | Speed of decision under forecast uncertainty |
| **Response** | Deliver life-saving items, restore access, coordinate | Speed, coverage, and avoiding duplication |
| **Recovery** | Rebuild markets, shift from relief to commercial supply, support reconstruction | Transition from emergency to normal supply |

**Key Points**

- Most supply network performance in response is determined by preparedness choices. [Inference] This is a widely held practitioner view and is not a precisely measured quantity.
- The response phase can be short, but recovery supply lasts months to years, so the network must plan for a change in goods (from relief items to building materials) and in actors (from emergency agencies to commercial firms and government programs).

```mermaid
flowchart LR
    M["Mitigation: resilient siting and infrastructure"] --> P["Preparedness: stock, contracts, plans, exercises"]
    P --> W["Early warning and activation"]
    W --> R["Response: life-saving delivery"]
    R --> C["Recovery: rebuilding and market transition"]
    C --> M
    R -. lessons learned .-> P
```

### Demand Characteristics and Needs Estimation

Disaster demand has three typical features: a sharp initial peak, a changing composition over time, and geographic concentration with uneven access.

**Typical sequence of needs (indicative)**

1. **First hours and days:** search and rescue, trauma care, emergency water, shelter, food, communications, and fuel for generators and vehicles.
2. **First weeks:** sanitation, hygiene supplies, medicines for chronic conditions, disease prevention, and temporary shelter improvement.
3. **Months:** repair materials, livelihood support, school and clinic restoration, and debris management.

[Unverified] The exact sequence and timing vary by hazard type, setting, and population, so use situation-specific assessments.

**Worked example: planning figure to requirement (hypothetical).** Suppose 60,000 people are displaced. A planning standard for the first phase is 15 liters of water per person per day and one hygiene kit per household of 5 people.

$$\text{Water per day} = 60{,}000 \times 15 = 900{,}000 \text{ liters}$$



$$\text{Hygiene kits} = \frac{60{,}000}{5} = 12{,}000$$

A 10,000-liter tanker would need $900{,}000 / 10{,}000 = 90$ loads per day if all water were trucked. This number shows why treating local water sources or deploying water treatment units is generally preferred over trucking. [Unverified] Planning standards come from sector guidance (for example the Sphere Handbook) and should be checked against the current edition and local context.

**Scenario-based planning (hypothetical).** A flood-prone district uses three scenarios:

| Scenario | Displaced people | Probability |
| --- | --- | --- |
| Minor | 10,000 | 0.55 |
| Moderate | 50,000 | 0.30 |
| Severe | 200,000 | 0.15 |

$$E = 0.55 \times 10{,}000 + 0.30 \times 50{,}000 + 0.15 \times 200{,}000 = 5{,}500 + 15{,}000 + 30{,}000 = 50{,}500$$

The expected value is about 50,500 people, close to the moderate scenario. Stocking to that figure would leave a major shortfall in a severe event and surplus in a minor one. A common approach is to hold stock for the moderate scenario and arrange surge supply (framework agreements, mutual aid) for the severe one. [Inference] The right stock level depends on the relative cost of shortage and surplus, which is a policy judgment as well as a calculation.

### Supply Sources

| Source | Strengths | Limits |
| --- | --- | --- |
| **National and local government stockpiles** | Controlled, quick to release domestically | Limited quantity, expiry, funding for maintenance |
| **Pre-positioned humanitarian stock** | Standardized, rapid dispatch | Holding cost, location mismatch, expiry |
| **Pre-qualified suppliers and framework agreements** | Prior competition, fixed terms, capacity commitments | Needs advance investment, suppliers may be affected by the same disaster |
| **Private-sector inventory and distribution networks** | Large scale, existing logistics, local presence | Commercial constraints, need for coordination and agreements |
| **Local and regional markets** | Short lead time, supports recovery | Damaged capacity, price inflation risk, quality checks needed |
| **International procurement** | Scale, standard quality | Long lead times, customs, transport cost |
| **Mutual aid (between regions or countries)** | Fast sharing of specialized resources | Requires pre-agreed rules and compatibility |
| **In-kind donations** | Free of charge to receivers | May be unsuitable, expired, or unsorted, and consume handling capacity |
| **Cash and voucher assistance** | Lets people buy what they need locally | Needs functioning markets and payment channels |

**Key Points**

- **Source diversification.** Relying on one source type is risky, because a disaster can disable it. Networks blend several.
- **Correlated failure.** Suppliers located in the affected area may be impaired at the same moment demand peaks. Pre-qualification should consider supplier location and backup capacity.
- **Donation management.** Unsolicited goods can clog ports and warehouses (sometimes called the "second disaster"). Clear public guidance on what to send, and screening at the entry point, reduces the burden.
- **Market effects.** Large purchases or imports can distort local prices and harm local traders, so market monitoring should accompany procurement.

### Facility Network Design: Stockpiles, Hubs, and Staging Areas

| Facility type | Role |
| --- | --- |
| **Central or national stockpile** | Holds core items for national response |
| **Regional depot** | Serves a hazard zone and reduces lead time |
| **Forward staging area** | Temporary site near the affected area for receiving and onward dispatch |
| **Logistics hub at entry point** | Receives international and inbound goods at an airport or port |
| **Distribution point** | Hands goods to recipients |
| **Mobile or modular storage** | Rapidly deployed tents or containers where fixed facilities are damaged |

**Siting principles**

- Place stock **outside the most exposed zones but within a reachable distance**, so the facility survives the hazard and can still serve the affected area.
- Choose sites with **multiple access routes**, backup power, communications, and security.
- Consider **multi-hazard exposure** (a site safe from flood may be exposed to earthquake).
- Balance **centralization (lower total inventory) against decentralization (shorter response time)**.

**Worked example: locating a depot by expected response distance (hypothetical).** Two candidate depots, A and B, serve three risk zones with demand weights 50, 30, and 20. Road distances (km) are:

| Zone | Weight | Distance from A | Distance from B |
| --- | --- | --- | --- |
| Zone 1 | 50 | 40 | 90 |
| Zone 2 | 30 | 80 | 30 |
| Zone 3 | 20 | 120 | 50 |

Weighted average distance for each depot:

$$D_A = \frac{50 \times 40 + 30 \times 80 + 20 \times 120}{100} = \frac{2{,}000 + 2{,}400 + 2{,}400}{100} = 68 \text{ km}$$



$$D_B = \frac{50 \times 90 + 30 \times 30 + 20 \times 50}{100} = \frac{4{,}500 + 900 + 1{,}000}{100} = 64 \text{ km}$$

Depot B has the lower average distance, by a small margin. If B lies in a flood plain that has a high chance of being cut off, the apparent advantage could be outweighed by resilience concerns. [Inference] Real siting uses travel time and risk exposure, not straight distance alone, and adds land, security, and cost considerations.

**Pooling logic.** Holding stock at fewer locations reduces total safety stock when demand across locations is independent. If $n$ locations each have demand standard deviation $\sigma$, safety stock for a service factor $z$ is $n \times z\sigma$ when separate and $z\sigma\sqrt{n}$ when pooled (assuming independence).

$$n = 4,\ z = 1.65,\ \sigma = 100: \quad 4 \times 165 = 660 \quad \text{vs.} \quad 1.65 \times 100 \times 2 = 330$$

Pooling halves the required safety stock in this example. [Unverified] In a regional disaster, demand across nearby locations is strongly correlated, which weakens the pooling benefit, and the longer delivery distance can offset the saving when roads are damaged.

### Transport and Access

| Mode | Advantages | Constraints in disasters |
| --- | --- | --- |
| **Road** | Flexible and high volume | Blocked, flooded, or damaged roads, checkpoints, fuel shortages |
| **Air (fixed wing)** | Fast, bypasses ground damage | Airport damage and capacity, congestion, high cost, small volumes |
| **Helicopter** | Reaches isolated sites without runways | Very low volume, high cost, weather and fuel limits |
| **Sea and inland waterway** | Large volumes at low cost | Port damage, slow, needs inland link |
| **Rail** | Large volumes where intact | Limited network, damage to tracks |
| **Boats, pack animals, porters** | Reach otherwise inaccessible areas | Low volume, labor-intensive |

**Key Points**

- **Access is often the binding constraint.** Goods may exist but cannot reach people. Early action focuses on **clearing corridors** (debris removal, temporary bridges), **opening entry points**, and **setting up airports for relief flights**.
- **Airport and port throughput.** The number of flights or ships an entry point can handle per day limits how fast goods can enter, regardless of how much is available abroad. Entry-point management, including slot coordination and cargo handling equipment, becomes a central function.
- **Customs facilitation.** Pre-agreed procedures for relief goods (waived duties, simplified documentation, expedited clearance) reduce delays at borders. [Unverified] The existence and detail of such arrangements vary by country.
- **Fuel.** Fuel supply for vehicles, generators, and aircraft is itself a critical flow, and shortages can halt every other operation.

**Worked example: truck fleet sizing (hypothetical).** A district needs 90 tonnes of relief goods per day delivered over a 60 km route. Each truck carries 10 tonnes, travels at an average 20 km/h on damaged roads, and spends 2 hours loading and unloading in total per round trip.

$$\text{Round-trip driving time} = \frac{2 \times 60}{20} = 6 \text{ hours}$$



$$\text{Cycle time} = 6 + 2 = 8 \text{ hours}$$

If trucks operate 10 hours per day, each can complete $\lfloor 10/8 \rfloor = 1$ round trip per day, delivering 10 tonnes. The number of trucks needed is:

$$\frac{90}{10} = 9 \text{ trucks}$$

If road repairs raise average speed to 30 km/h, driving time falls to 4 hours, cycle time becomes 6 hours, and still only 1 round trip fits in a 10-hour day, so the fleet stays at 9 trucks. If operating hours are extended to 12 (two drivers), 2 round trips become possible and the fleet falls to $90 / (10 \times 2) = 4.5$, rounded up to 5 trucks. [Unverified] Real planning would also include breakdown allowances, return loads, security constraints, and driver rest rules.

### Information Systems and Situational Awareness

Information determines where scarce supply is sent, so it is as critical as physical goods.

| Function | Purpose |
| --- | --- |
| **Early warning and hazard monitoring** | Trigger preparation and pre-positioning |
| **Rapid damage and needs assessment** | Estimate population affected, damage, and priority needs |
| **Common operating picture** | Shared maps and dashboards of needs, capacity, and activities |
| **Stock visibility** | Locations, quantities, and expiry of stock across organizations |
| **Resource tracking** | Position and status of vehicles, aircraft, teams, and shipments |
| **Supplier and capacity databases** | Pre-qualified vendors, prices, and availability |
| **Requests and tasking systems** | Record requests from the field and track fulfilment |
| **Feedback and complaints mechanisms** | Allow affected people to report problems |

**Design principles**

- **Resilient communications.** Mobile networks often fail, so satellite phones, radios, and offline-capable tools are part of the architecture.
- **Common data standards and shared platforms** make it possible to combine data from many organizations. [Unverified] Platforms and standards in use differ by country and organization, so verify which are active in a given response.
- **Data protection and "do no harm".** Personal data about vulnerable people can cause harm if exposed, so collect only what is needed, secure it, and share under clear protocols.
- **Speed versus accuracy.** Early information is rough. Decision rules should tolerate uncertainty and update as better information arrives.
- **Use of remote sensing and geospatial analysis.** Satellite and aerial imagery help assess damage and route conditions when ground access is limited, and require trained analysts and access arrangements.

### Coordination and Governance

| Mechanism | Description |
| --- | --- |
| **Emergency operations center (EOC)** | A physical or virtual hub where agencies share information and make joint decisions |
| **Incident command systems** | Standard structures that assign roles (command, operations, planning, logistics, finance) to organize response under a unified command. [Unverified] Naming and details differ among countries |
| **Sector or cluster coordination** | Sector leads (for example logistics, health, shelter, water) convene partners and address gaps |
| **Civil-military coordination** | Military assets (airlift, engineering, security) used under agreements that protect civilian and humanitarian character |
| **Public-private partnerships** | Pre-arranged agreements with firms for goods, transport, telecoms, and fuel |
| **Mutual aid agreements** | Reciprocal assistance between jurisdictions or countries |
| **Legal and regulatory frameworks** | Disaster laws that define emergency powers, procurement exceptions, and import rules |

**Key Points**

- **Clarity of decision rights.** Agreements must state who can commission vehicles, release stock, and approve exceptions, because delay in decision-making costs time as surely as lack of transport.
- **Coordination takes effort.** Too many meetings and overlapping bodies slow response, while too little coordination causes duplication and gaps. [Inference] This tension is widely described in post-disaster evaluations.
- **Interoperability.** Organizations with different procedures, radios, forms, and kits must work together, and pre-event exercises are the main way to reveal incompatibilities.

### Procurement and Financing Under Time Pressure

- **Emergency procurement rules.** Many jurisdictions allow shortened procedures or direct awards in genuine emergencies, provided the use is justified, scope-limited, and documented. [Unverified] Conditions differ by jurisdiction.
- **Framework agreements and pre-qualification.** Competition is completed in advance, so orders are placed quickly at agreed prices. This is a central preparedness investment.
- **Contingency and standby contracts.** Contracts for transport, warehousing, and equipment can include surge clauses, priority access, and standby fees.
- **Pre-arranged financing.** Contingency funds, insurance, risk pools, and anticipatory financing release money on a trigger (for example a forecast or a measured hazard), avoiding delay. [Unverified] Instruments and terms vary by country and program.
- **Transparency and anti-fraud controls.** Urgency and large flows of money raise integrity risk, so documentation, post-event audit, and monitoring remain essential. [Inference] Audit reviews of emergency spending often report elevated risk, but the extent varies by case.

**Worked example: value of a standby contract (hypothetical).** A government pays a standby fee of $30,000 per year to a trucking company to guarantee 20 trucks within 24 hours of activation. Without the contract, expected delay to obtain trucks in an emergency market is 4 days. Suppose a severe event occurs with probability 0.10 per year, and each day of delay in delivering supplies to 50,000 people carries an estimated social cost of $40,000.

$$\text{Expected annual cost of delay} = 0.10 \times 4 \times 40{,}000 = \$16{,}000$$

The expected avoided cost ($16,000) is lower than the standby fee ($30,000), so under these numbers the contract does not pay for itself on expected value alone. If the daily social cost were $80,000, the avoided cost would be $0.10 \times 4 \times 80{,}000 = \$32{,}000$, which exceeds the fee. [Unverified] Assigning a monetary value to delay in a disaster is judgmental, and agencies may also weigh equity and risk aversion (reducing the chance of catastrophic delay), which expected-value reasoning understates.

### Inventory Policy and Replenishment

For items with predictable consumption (such as water treatment tablets in a displacement site), standard logic applies.

$$ROP = d \times L + SS$$

where $d$ is daily demand, $L$ is replenishment lead time in days, and $SS$ is safety stock.

**Worked example (hypothetical).** A depot supplies 500 blankets per day, and lead time from the regional hub is 8 days. Safety stock covers 4 days of demand.

$$SS = 500 \times 4 = 2{,}000, \qquad ROP = 500 \times 8 + 2{,}000 = 6{,}000$$

If a damaged bridge lengthens lead time to 14 days, the reorder point becomes $500 \times 14 + 2{,}000 = 9{,}000$, so either the depot reorders earlier or accepts higher risk of shortage.

**Specific issues for disaster stock**

- **Shelf life and rotation.** Stockpiles of medicines, food, and some chemicals expire, so rotation, first-expiry-first-out, and periodic use in routine programs or donation before expiry reduce waste.
- **Cold chain.** Vaccines and some medicines require temperature control from source to patient, which in a disaster needs backup power and monitoring. [Unverified] Requirements are product-specific, so follow manufacturer and regulator guidance.
- **Kitting and standardization.** Pre-assembled kits with standard contents speed dispatch and reduce errors, but fixed contents may not fit all contexts.
- **Stock accountability.** Regular counts, seals, access control, and reconciliation of receipts and issues reduce loss and diversion.

### Last-Mile Distribution

The last mile combines poor access, dispersed recipients, security issues, and small shipment sizes, making it frequently the most difficult segment. [Inference] This is a widely reported pattern and not a precise cost figure.

**Design choices**

- **Fixed distribution points** are simple to control but may require people to travel far.
- **Mobile distribution** reaches dispersed or remote groups but needs more vehicles and staff.
- **Distribution through local partners or community committees** uses local knowledge and trust, with oversight to prevent bias or diversion.
- **Registration and targeting** reduce duplication but must respect privacy and protection of vulnerable groups.
- **Protection and inclusion.** Distribution times and locations should consider people with reduced mobility, women, children, and older people.
- **Third-party monitoring and feedback** confirm that goods reach intended recipients.

**Worked example: distribution point throughput (hypothetical).** A distribution point serves 3,000 households in one day. Each household takes an average of 4 minutes to process, and the site operates 8 hours with a number of parallel lanes $k$.

$$\text{Total processing time} = 3{,}000 \times 4 = 12{,}000 \text{ minutes} = 200 \text{ hours}$$



$$k = \frac{200}{8} = 25 \text{ lanes}$$

Twenty-five parallel lanes is impractical at most sites, so the plan is adjusted: reduce processing time per household (pre-registration, pre-packed kits) or spread distribution over several days or locations. If pre-registration cuts processing to 1.5 minutes, total time is $3{,}000 \times 1.5 = 4{,}500$ minutes $= 75$ hours, giving $k = 75/8 \approx 9.4$, rounded up to 10 lanes. This shows how process design changes the resources required.

### Performance Measurement

| Dimension | Example indicators |
| --- | --- |
| **Speed** | Time from event to first delivery, order-to-delivery lead time, time to reopen key corridors |
| **Coverage** | Share of affected people reached, share of affected areas served |
| **Reliability** | On-time, in-full delivery, stock-out frequency |
| **Cost efficiency** | Cost per beneficiary, cost per tonne delivered |
| **Quality and safety** | Share of goods meeting specification, damage rate, cold-chain breaches |
| **Accountability** | Reconciliation accuracy, loss rate, audit exceptions |
| **Equity** | Reach to vulnerable groups, complaint resolution rate |
| **Preparedness and resilience** | Share of critical items covered by stock or contracts, supplier diversity, exercise results |

**Worked example (hypothetical).** A response targets 120,000 people in 72 hours. By hour 72, goods have reached 90,000 people, at a total delivery cost of $1,350,000.

$$\text{Coverage} = \frac{90{,}000}{120{,}000} = 75\%$$



$$\text{Cost per person reached} = \frac{1{,}350{,}000}{90{,}000} = \$15$$

These figures should be read together with access conditions, because a lower coverage or higher cost per head may reflect harder terrain and not poor performance. After-action reviews compare performance with targets and feed lessons back into preparedness.

### Resilience and Risk

| Risk | Mechanism | Typical mitigation |
| --- | --- | --- |
| **Infrastructure loss** | Ports, airports, roads, power, or telecoms fail | Alternative corridors, multiple entry points, backup power, satellite communications |
| **Supplier or facility impairment** | Local suppliers and warehouses are themselves hit | Geographic diversification, pre-qualified backup suppliers, stock outside the hazard zone |
| **Fuel shortage** | Fuel supply is disrupted | Fuel reserves, priority supply agreements, fuel-efficient routing |
| **Demand surge beyond capacity** | Needs exceed stock and handling capacity | Surge contracts, mutual aid, scenario-based planning |
| **Convergence and unsolicited donations** | Excess unsuitable goods and people overwhelm sites | Public guidance, screening, designated reception points |
| **Access constraints and insecurity** | Checkpoints, conflict, or hazards block routes | Negotiation, security management, adapted routes, local partners |
| **Information gaps and rumors** | Poor data or misinformation misdirects supply | Multiple data sources, rapid assessments, verified communication channels |
| **Funding delay** | Money arrives late | Contingency funds, anticipatory triggers, pre-agreed credit lines |
| **Staff shortage and fatigue** | Limited trained logisticians, long shifts | Rosters, training, surge deployment, shift planning |
| **Cascading failures** | Failure in one system (power) disables others (telecom, water, fuel) | Interdependency mapping, joint planning with infrastructure operators |
| **Diversion, fraud, and quality failure** | Theft, corruption, substandard goods | Tracking, inspection, audits, supplier vetting |

**Worked example: redundancy and correlated failure (hypothetical).** Suppose each of two suppliers has a 15% probability of being unable to deliver after a given disaster. If their failures are independent:

$$P(\text{both fail}) = 0.15 \times 0.15 = 0.0225 = 2.25\%$$

If the suppliers are located in the same flooded city, their failures are strongly linked. In the extreme case of perfect dependence:

$$P(\text{both fail}) = 0.15 = 15\%$$

Real systems lie between these two values. Choosing backup suppliers in **different regions** moves the situation closer to independence, which is why geographic diversification matters more than the simple count of suppliers. [Unverified] Actual correlation depends on hazard footprint and shared dependencies such as the same port or fuel source.

**Interdependency analysis.** A simple practice is to list for each critical supply function (for example "deliver water to site X") the infrastructure it depends on (road, bridge, fuel, power for pumps, mobile network for dispatch) and test what happens if each fails, which identifies single points of failure.

### Technology and Innovation

- **Remote sensing and mapping** support damage assessment and route planning. Open and volunteer mapping communities can contribute, with data quality checks.
- **Drones (unmanned aircraft)** can survey damage and deliver small, urgent items, but payload, range, regulation, weather, and cost limit their scale. [Inference] They are generally viewed as a complement to conventional transport, based on commonly reported pilots and not on universal performance data.
- **Digital payments and cash assistance platforms** enable assistance through local markets when networks and regulation allow.
- **Tracking tools** (barcodes, QR codes, GPS) improve visibility of stock and shipments if connectivity and training are available.
- **Forecasting and analytics** (hazard forecasts, demand models, route optimization) can speed decisions. [Speculation] Benefits depend strongly on data quality and operator capacity, and improvement in real operations may be smaller than in pilots.
- **Social media and crowdsourced information** can reveal needs quickly but needs verification, because information may be inaccurate or unrepresentative.
- **Distributed ledger traceability.** [Unverified] Trials exist, but evidence of consistent advantage over conventional databases for aid tracking is limited.

### Design Trade-offs

| Decision | Option A | Option B | Considerations |
| --- | --- | --- | --- |
| **Stock approach** | Pre-positioned stock | On-demand procurement | Pre-positioning is faster but costs holding and risks mismatch |
| **Stock location** | Centralized | Distributed | Central reduces total inventory, distributed shortens response |
| **Sourcing** | Local and regional | International | Local is faster and supports recovery, international offers scale |
| **Delivery form** | Goods in kind | Cash and vouchers | Depends on market function, security, and preference |
| **Control model** | Single lead agency | Distributed network | Unified control is faster to decide, distributed is more flexible and resilient |
| **Supplier approach** | Few large partners | Many diverse partners | Few simplify management, many reduce dependence |
| **Standardization** | Standard kits | Context-specific items | Standard speeds action, context-specific improves fit |
| **Funding** | Reactive | Anticipatory | Anticipatory action can speed response if triggers are well designed |

### Common Misconceptions

- "A disaster response supply network is a standard commercial chain under stress." Its demand pattern, constraints, and objectives differ, and many components exist only because of preparedness work.
- "More donations always help." Unsolicited or unsuitable goods can consume scarce handling capacity.
- "Air transport is the main route for relief supplies." Air is fast and costly, so most tonnage generally moves by road, sea, or other bulk modes once corridors open.
- "Having many suppliers guarantees resilience." Suppliers in the same hazard zone can fail together.
- "Pre-positioning removes the need for procurement." Stock covers the early phase, while sustained response still needs replenishment.
- "Government and humanitarian agencies are the only actors." Private firms, community groups, and local responders carry a large share of real capacity.
- "Coordination means one organization controls everything." Most coordination depends on voluntary cooperation among independent organizations.
- "Technology fixes logistics." Tools require reliable data, staff capacity, connectivity, and agreed processes.
- "Recovery supply is the same as relief supply." Recovery involves different goods (construction materials), different actors, and longer horizons.

### Conclusion

Disaster response supply networks are temporary, multi-actor systems that connect funding, authority, response organizations, tiered suppliers, enabling infrastructure, and affected communities to deliver goods and services under sudden, uncertain demand and degraded conditions. Their performance depends mainly on preparedness: pre-positioned stock, framework and standby contracts, diversified and geographically separated sources, resilient facilities and corridors, interoperable information systems, clear coordination and decision rights, and exercised plans. Quantitative tools such as scenario planning, reorder points, pooling logic, fleet sizing, and throughput calculations support design, but their outputs rest on assumptions that disasters often violate, especially independence of failures. Effective networks therefore combine analysis with redundancy, interdependency mapping, local partnership, integrity controls, and a planned transition from emergency relief to recovery supply.

**Final Checkpoint**

1. Why can a larger number of suppliers still leave a disaster response network exposed, and what design step reduces this?
2. A depot supplies 250 water kits per day, lead time is 6 days, and safety stock is 3 days of demand. What is the reorder point, and what is it if lead time rises to 10 days?
3. A distribution point must serve 1,200 households in an 8-hour day, at 3 minutes per household. How many parallel lanes are needed?
4. Give two reasons the pooling benefit of central stock may be smaller in a real disaster than the formula suggests.

*Answers:* (1) Suppliers located in the same hazard zone, or dependent on the same port, road, or fuel source, can fail together, so the count overstates redundancy. Geographic diversification and interdependency mapping reduce this risk. (2) $SS = 250 \times 3 = 750$, so $ROP = 250 \times 6 + 750 = 2{,}250$ kits. With a 10-day lead time, $ROP = 250 \times 10 + 750 = 3{,}250$ kits. (3) Total processing time is $1{,}200 \times 3 = 3{,}600$ minutes $= 60$ hours, so $k = 60 / 8 = 7.5$, rounded up to 8 lanes. (4) Demand across nearby locations is strongly correlated in a regional disaster, which reduces the variance-pooling effect, and the longer delivery distances from a central location can erase the speed advantage when roads are damaged.

**Related Topics**

- Pre-positioning and stockpile network design
- Emergency operations centers and incident command systems
- Humanitarian and emergency procurement and framework agreements
- Entry-point and airport or port logistics management
- Cold chain logistics for emergency health supplies
- Cash and voucher assistance delivery architecture
- Civil-military coordination in disaster logistics
- Public-private partnerships in disaster supply
- Infrastructure interdependency and cascading failure analysis
- Forecast-based financing and anticipatory action
- Donation management and convergence control
- After-action review and disaster logistics performance measurement