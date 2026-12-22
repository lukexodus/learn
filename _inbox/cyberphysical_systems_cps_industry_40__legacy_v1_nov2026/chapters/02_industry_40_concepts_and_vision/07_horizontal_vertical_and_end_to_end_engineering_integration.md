## Horizontal, Vertical, and End to End Engineering Integration


### Overview

The German **Industrie 4.0** implementation recommendations (Working Group, 2013) identify three dimensions of integration as the structural backbone of Industry 4.0. Together they describe how data, models, and decisions flow through an industrial enterprise and its partners:

- **Vertical integration** connects the hierarchical levels *within* a single factory or company, from sensors and actuators up to enterprise planning systems, so that networked manufacturing systems can be configured and reconfigured flexibly.
- **Horizontal integration** connects the value-creation stages *across* company boundaries, such as suppliers, manufacturers, logistics providers, and customers, forming value networks for cross-company information, material, and financial flows.
- **End-to-end engineering integration** ensures digital continuity of engineering data *across the whole product and production-system lifecycle*, from requirements and design through production, operation, service, and end of life.

A useful mental model is a three-axis space. Vertical integration runs *up and down the automation hierarchy*, horizontal integration runs *along the value chain*, and end-to-end engineering runs *along the lifecycle timeline*.

```mermaid
flowchart TD
    I40[Industry 4.0 Integration]
    I40 --> V[Vertical Integration: within the factory or company, across hierarchy levels]
    I40 --> H[Horizontal Integration: across companies, along the value network]
    I40 --> E[End-to-End Engineering Integration: across the lifecycle of product and plant]
    V --> V1[Sensors to ERP data flow]
    V --> V2[Flexible reconfiguration]
    H --> H1[Supplier-to-customer data exchange]
    H --> H2[Collaborative planning and traceability]
    E --> E1[Digital thread from design to service]
    E --> E2[Consistent engineering models]
```

**Key Points**

- The three dimensions are complementary, not alternatives. A mature Industry 4.0 implementation addresses all three.
- Each dimension has a different scope of trust: vertical integration is mostly inside one organization, horizontal integration spans organizations, and end-to-end engineering spans time and disciplines.
- The dimensions correspond to axes in the RAMI 4.0 reference model: hierarchy levels (vertical), the life cycle and value stream axis (end-to-end and horizontal), and layers (integration of asset, communication, information, functional, and business views).
- The vocabulary is used with some variation across literature, and some authors define the boundaries slightly differently.

### Foundations: Why Integration Is Hard

Industrial data originates in heterogeneous systems developed over decades, by different vendors, using different protocols, data models, identifiers, and time bases. Integration must therefore reconcile several layers of compatibility:

| Layer | Question | Typical Obstacles |
| --- | --- | --- |
| Physical/technical | Can signals and messages be transported? | Proprietary fieldbuses, air-gapped networks |
| Syntactic | Can the message be parsed? | Vendor-specific binary formats, incompatible encodings |
| Semantic | Is the meaning of the data shared? | Different units, tag naming, asset hierarchies, definitions of "downtime" |
| Pragmatic/organizational | Do processes, responsibilities, and rights align? | Data ownership disputes, differing quality regimes |
| Legal/commercial | Are sharing terms, IP, and liability agreed? | Confidentiality, competition law, jurisdiction differences |

A recurring failure mode is achieving connectivity (syntactic) without semantic alignment: two systems exchange values successfully, but they mean different things.

### Vertical Integration

#### Definition and Purpose

**Vertical integration** networks the hierarchical levels of the enterprise IT and automation landscape so that data flows continuously between the shop floor and the business level. The goal is a flexible and reconfigurable production system in which planning decisions reach the machines and process feedback reaches planning.

#### The Classical Automation Pyramid

The traditional model derives from ISA-95 (IEC 62264), which describes functional levels of enterprise-control integration:

| Level | Name | Typical Systems | Typical Time Scale | Main Function |
| --- | --- | --- | --- | --- |
| 4 | Business planning and logistics | ERP, SCM, PLM | Days to months | Orders, materials, finance, capacity |
| 3 | Manufacturing operations management | MES / MOM | Minutes to days | Scheduling, dispatch, tracking, quality, genealogy |
| 2 | Supervisory control | SCADA, HMI, DCS supervision | Seconds to minutes | Monitoring, alarms, batch control |
| 1 | Basic control | PLC, DCS, CNC, robot controllers | Milliseconds to seconds | Real-time control loops |
| 0 | Physical process | Sensors, actuators, machines | Continuous | The actual production process |

Data typically has to be aggregated, transformed, and contextualized as it moves upward, and commands are decomposed and specialized as they move downward.

#### From Pyramid to Network

Industry 4.0 loosens the rigid pyramid. Rather than every datum climbing level by level through vendor-specific interfaces, a networked architecture lets devices publish data directly to shared platforms and lets services on any level consume it, subject to security policy.

```mermaid
flowchart TD
    subgraph CLASSIC[Classical Pyramid: layered and point-to-point]
        direction TB
        C4[ERP] --> C3[MES] --> C2[SCADA] --> C1[PLC] --> C0[Sensors and Actuators]
    end
    subgraph NETWORKED[Networked Architecture: shared information layer]
        direction TB
        N0[Sensors and Actuators]
        N1[PLC and Edge Devices]
        NP[Unified Namespace / IIoT Platform / Data Hub]
        N3[MES]
        N4[ERP]
        NA[Analytics and Twin Services]
        N0 --> N1
        N1 <--> NP
        N3 <--> NP
        N4 <--> NP
        NA <--> NP
    end
```

**Key Points**

- Real-time control still remains local; only information and supervisory functions become networked.
- A shared information layer (for example a broker-based data hub) reduces the number of point-to-point interfaces from roughly $N(N-1)/2$ in a full mesh to $N$ connections to a hub.
- The hub approach shifts the challenge to governing the shared data model and namespace.

For $N$ systems, the count of pairwise interfaces required without a hub is:

$$I_{p2p} = \frac{N(N-1)}{2}$$

whereas a hub-centered design needs $I_{hub} = N$ adapters. With $N = 12$ systems, point-to-point needs 66 interfaces versus 12 adapters, illustrating why integration effort scales poorly without a common layer.

#### Vertical Data Flow: Two Directions

**Upward (feedback and aggregation):** measurements, events, and states flow from machines to MES and ERP.

**Downward (instructions and configuration):** production orders, recipes, work instructions, and parameters flow from planning systems to machines.

```mermaid
sequenceDiagram
    participant ERP as ERP (Level 4)
    participant MES as MES (Level 3)
    participant SCADA as SCADA (Level 2)
    participant PLC as PLC (Level 1)
    participant M as Machine (Level 0)
    ERP->>MES: Production order (product, quantity, due date)
    MES->>MES: Schedule and allocate resources
    MES->>SCADA: Work order with recipe reference
    SCADA->>PLC: Download recipe parameters and start command
    PLC->>M: Control signals
    M-->>PLC: Process measurements
    PLC-->>SCADA: Status, alarms, counts
    SCADA-->>MES: Production counts, downtime events, quality results
    MES-->>ERP: Order confirmation, actual consumption, actual time
```

#### Standards Supporting Vertical Integration

| Standard / Technology | Role |
| --- | --- |
| ISA-95 / IEC 62264 | Functional hierarchy and object models for enterprise-control integration |
| OPC UA (IEC 62541) | Secure, platform-independent communication with an information modeling framework |
| MQTT (with Sparkplug) | Lightweight publish/subscribe transport, commonly used for shop-floor-to-platform telemetry |
| B2MML | XML schemas implementing ISA-95 models for ERP-MES exchange |
| PackML (ISA-TR88) | Standard machine states and modes for packaging machinery |
| MTConnect | Read-only vocabulary and interface for machine tool data |
| Umati (universal machine tool interface) | OPC UA companion specification effort for machine tools |
| Asset Administration Shell | Standardized digital representation of assets across levels |

#### Semantic Contextualization

Raw values become useful only when contextualized with asset identity, product, order, and time. A minimal contextualized record includes:

$$\text{Record} = (\text{asset ID},\ \text{quantity},\ \text{value},\ \text{unit},\ \text{timestamp},\ \text{order ID},\ \text{product ID})$$

**Example: Contextualizing Raw PLC Tags for MES Consumption**

```python
from dataclasses import dataclass
from datetime import datetime, timezone

@dataclass(frozen=True)
class ContextualRecord:
    asset_id: str
    quantity: str
    value: float
    unit: str
    timestamp: str
    order_id: str
    product_id: str

# Mapping table: raw PLC tag -> semantic description
TAG_MAP = {
    "DB10.DBD4": {"asset_id": "Press-07", "quantity": "hydraulic.pressure", "unit": "bar", "scale": 0.1},
    "DB10.DBD8": {"asset_id": "Press-07", "quantity": "cycle.count",        "unit": "1",   "scale": 1.0},
}

def contextualize(tag, raw_value, order_id, product_id):
    m = TAG_MAP[tag]
    return ContextualRecord(
        asset_id=m["asset_id"],
        quantity=m["quantity"],
        value=raw_value * m["scale"],
        unit=m["unit"],
        timestamp=datetime(2025, 6, 2, 8, 30, 0, tzinfo=timezone.utc).isoformat(),
        order_id=order_id,
        product_id=product_id,
    )

print(contextualize("DB10.DBD4", 1873, "PO-55021", "HOUSING-A12"))
```

**Output**



```
ContextualRecord(asset_id='Press-07', quantity='hydraulic.pressure', value=187.3, unit='bar', timestamp='2025-06-02T08:30:00+00:00', order_id='PO-55021', product_id='HOUSING-A12')
```

The raw integer `1873` on an opaque address becomes a scaled, unit-bearing pressure attributed to a known asset, order, and product.

#### Vertical Integration Design Considerations

| Consideration | Detail |
| --- | --- |
| Real-time boundary | Keep closed-loop control local to PLCs and controllers; do not make control depend on cloud round trips |
| Latency and determinism | Use deterministic transport (industrial Ethernet, TSN) for control traffic and separate it from bulk data |
| Security zoning | Use zones and conduits (IEC 62443); allow only defined, authenticated flows between levels |
| Data governance | Assign ownership of tag definitions and namespaces; version them |
| Brownfield reality | Legacy devices may need protocol gateways and retrofit sensors |
| Change management | A shop floor reconfiguration should update the information model as well as the hardware |
| Safety separation | Safety functions should remain independent of network-exposed IT components where feasible |

### Horizontal Integration

#### Definition and Purpose

**Horizontal integration** connects the IT systems used in different stages of the value creation and business planning process, both within a company (for example from goods receipt through production to shipping) and, critically, *between* companies across the value network. The goal is seamless material, information, and financial flow through supplier, manufacturer, logistics, and customer relationships, enabling collaborative planning, transparency, and faster response.

Two scopes are often distinguished:

| Scope | Description | Example |
| --- | --- | --- |
| Intra-company horizontal | Integration across production stages, sites, and departments | Linking incoming inspection, machining, assembly, and shipping systems in one enterprise |
| Inter-company horizontal | Integration across organizational boundaries | A supplier's production status visible to the manufacturer's planning system |

#### Value Network Structure

```mermaid
flowchart LR
    S2[Tier-2 Supplier] --> S1[Tier-1 Supplier]
    S1 --> OEM[Manufacturer / OEM]
    OEM --> LOG[Logistics Provider]
    LOG --> DIST[Distributor / Retailer]
    DIST --> CUST[Customer]
    CUST -. demand signals .-> DIST
    DIST -. orders and forecasts .-> OEM
    OEM -. orders and forecasts .-> S1
    S1 -. orders and forecasts .-> S2
    OEM <-. product usage and service data .-> CUST
```

Material flows downstream toward the customer, while demand information flows upstream. A well-known phenomenon in poorly integrated chains is the **bullwhip effect**, in which small fluctuations in consumer demand are amplified into large order swings at upstream stages because each stage acts only on its neighbor's orders. Sharing demand and inventory information across stages is a standard countermeasure.

#### Bullwhip Illustration

A simple order-up-to policy with a moving-average forecast produces order variance greater than demand variance. The amplification factor for a single stage with lead time $L$ and forecast window $p$ is commonly given (under standard assumptions of independent identically distributed demand) as:

$$\frac{\text{Var}(q)}{\text{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $q$ is the order quantity and $D$ is demand. Longer lead times and shorter forecast windows increase amplification, and the effect compounds across multiple stages. This formula follows the classical Chen et al. (2000) analysis and rests on stated modeling assumptions; real supply chains deviate from them.

**Example: Numeric Amplification Bound**

```python
def bullwhip_lower_bound(L, p):
    return 1 + 2 * L / p + 2 * (L ** 2) / (p ** 2)

for L, p in [(1, 5), (2, 5), (4, 5)]:
    print(f"L={L}, p={p} -> amplification >= {bullwhip_lower_bound(L, p):.2f}")
```

**Output**



```
L=1, p=5 -> amplification >= 1.52
L=2, p=5 -> amplification >= 2.28
L=4, p=5 -> amplification >= 4.52
```

Tripling lead time from 1 to 4 periods (with a 5-period window) raises the lower bound on order-variance amplification from about 1.5 to about 4.5, motivating information sharing to shorten effective reaction time.

#### Horizontal Integration Capabilities

| Capability | Description |
| --- | --- |
| Collaborative planning | Shared forecasts, capacity, and inventory visibility (for example CPFR practices) |
| Track and trace | Serial- or batch-level genealogy across organizations |
| Digital product passports | Standardized product information for compliance, repair, and circularity (regulatory drivers vary by region) |
| Supplier quality integration | Exchange of inspection data, certificates, and nonconformance records |
| Dynamic partner selection | Discovering and engaging suppliers or manufacturing capacity on demand, in Manufacturing-as-a-Service models |
| Logistics synchronization | Coordinated shipment status, just-in-time and just-in-sequence delivery |
| Financial integration | Automated invoicing, payment, and contract execution |

#### Data Spaces and Sovereign Data Sharing

Inter-company exchange raises a trust problem: partners must share data without surrendering control over it. **Data space** concepts address this by combining standardized connectors, identity, and usage policies.

| Initiative | Focus |
| --- | --- |
| International Data Spaces (IDS) / IDSA | Reference architecture for sovereign data exchange with policy enforcement |
| Gaia-X | European framework for federated, trusted data infrastructure and services |
| Catena-X | Automotive-industry data ecosystem building on data-space concepts |
| Manufacturing-X | Broader initiative extending data-space ideas across manufacturing sectors |
| Eclipse Dataspace Components | Open-source connector implementations |

Maturity, scope, and adoption of these initiatives vary and evolve, and they should not be assumed to be universal standards [Unverified as universally adopted].

```mermaid
flowchart LR
    subgraph A[Company A]
        DA[Data Source] --> CA[Connector A]
    end
    subgraph B[Company B]
        CB[Connector B] --> DB[Data Consumer]
    end
    subgraph TRUST[Trust Services]
        ID[Identity Provider]
        CAT[Catalog / Broker]
        POL[Policy Definition]
    end
    CA <-->|encrypted transfer with usage policy| CB
    CA --- ID
    CB --- ID
    CA --- CAT
    CB --- CAT
    POL -.usage constraints.-> CA
    POL -.usage constraints.-> CB
```

#### Standards for Business-to-Business Exchange

| Standard / Technology | Role |
| --- | --- |
| GS1 identifiers and EPCIS | Product identification and event-based supply chain visibility |
| EDI (EDIFACT, ANSI X12) | Long-established structured business document exchange |
| ebXML / UBL | XML-based business document standards |
| eCl@ss and ETIM | Product classification and property standards for semantic alignment |
| IEC 61360 / ISO 13584 (PLIB) | Data element types for product property dictionaries |
| Asset Administration Shell | Cross-company representation of assets and product data |
| OPC UA and MQTT over secured links | Real-time status sharing where appropriate |

**Example: Simple Supplier Delivery Status Exchange Payload**

```python
import json

shipment_event = {
    "eventType": "ShipmentDeparted",
    "eventTime": "2025-06-02T06:15:00Z",
    "supplier": {"id": "SUP-0417"},
    "consignee": {"id": "OEM-PLANT-2"},
    "items": [
        {"gtin": "04012345678901", "lot": "L2506-A", "quantity": 480}
    ],
    "transport": {"carrier": "CARRIER-99", "expectedArrival": "2025-06-03T14:00:00Z"},
}

print(json.dumps(shipment_event, indent=2)[:220] + "...")
```

**Output**



```
{
  "eventType": "ShipmentDeparted",
  "eventTime": "2025-06-02T06:15:00Z",
  "supplier": {
    "id": "SUP-0417"
  },
  "consignee": {
    "id": "OEM-PLANT-2"
  },
  "items": [
    {
      "gtin": "04012345678901",
   ...
```

Real deployments follow established schemas (for example EPCIS event structures) instead of ad hoc payloads.

#### Horizontal Integration Design Considerations

| Consideration | Detail |
| --- | --- |
| Trust and confidentiality | Share only what is needed; enforce usage policies and access control |
| Competitive sensitivity | Partners may compete elsewhere; anonymization and aggregation may be required |
| Semantic alignment | Agree on classification, identifiers, and property definitions |
| Heterogeneous partner maturity | Small suppliers may lack IT capability; offer lightweight onboarding options |
| Legal and regulatory | Contracts, liability, data protection, and cross-border rules vary by jurisdiction |
| Standard selection | Prefer open standards to avoid lock-in to one partner's platform |
| Resilience | Design for partner outages and degraded data quality |

### End-to-End Engineering Integration

#### Definition and Purpose

**End-to-end engineering integration** (sometimes called end-to-end digital integration across the entire value chain, or lifecycle integration) means consistent, continuous digital engineering data across all phases of the product life cycle and the production-system life cycle, and across the engineering disciplines involved. The objective is to eliminate media breaks (manual re-entry, paper, disconnected spreadsheets) so that a change made once propagates consistently, and information generated downstream (in production or field use) returns to inform earlier phases.

The concept is closely related to the **digital thread**, a connected data flow linking a product's information across its lifecycle, and to the **digital twin**, a virtual representation synchronized with a physical asset.

#### Two Lifecycles

End-to-end engineering concerns two interacting lifecycles:

| Lifecycle | Phases | Primary Stakeholders |
| --- | --- | --- |
| Product lifecycle | Concept, requirements, design, simulation, prototyping, industrialization, production, distribution, use, service, end of life | Product engineering, quality, service, customers |
| Production-system (plant) lifecycle | Planning, engineering, virtual commissioning, commissioning, operation, maintenance, modernization, decommissioning | Plant engineering, automation, operations, maintenance |

The product lifecycle and the plant lifecycle meet in production: product data determines what the plant must do, and plant capabilities constrain what can be designed.

```mermaid
flowchart LR
    subgraph PROD[Product Lifecycle]
        R[Requirements] --> D[Design and Simulation] --> I[Industrialization] --> M[Manufacturing] --> U[Use and Service] --> EOL[End of Life]
    end
    subgraph PLANT[Production-System Lifecycle]
        PL[Plant Planning] --> EN[Engineering] --> VC[Virtual Commissioning] --> OP[Operation] --> MA[Maintenance and Modernization]
    end
    I <-->|manufacturability and process data| EN
    M <-->|orders, recipes, as-built data| OP
    U -.field data feedback.-> D
    MA -.plant performance feedback.-> PL
    EOL -.recycling and reuse data.-> D
```

#### The Digital Thread

The digital thread links authoritative data across systems so that each artifact can be traced to its sources and consumers.

| Phase | Typical Tools and Data | Key Handover |
| --- | --- | --- |
| Requirements | Requirements management, MBSE tools | Requirements to design |
| Mechanical/electrical/software design | CAD, EDA, software repositories | Design models to simulation and manufacturing |
| Simulation and validation | CAE, multiphysics, system simulation | Verified design to release |
| Product data management | PLM / PDM, BOM management | Engineering BOM to manufacturing BOM |
| Process planning | CAM, process planning, MES setup | Routings, NC programs, work instructions |
| Plant engineering | Plant design, P&ID, electrical CAD, automation engineering | Plant model to control code |
| Commissioning | Virtual commissioning, PLC programming tools | Validated control software |
| Operation | MES, SCADA, historian | As-built and process data |
| Service | Field service, asset management | As-maintained configuration |

A central consistency requirement is **BOM alignment**: the engineering BOM (as designed), manufacturing BOM (as planned to be built), as-built BOM (as actually built), and as-maintained BOM (as currently configured in the field) must be traceably linked.

#### Model-Based Approaches

**Model-Based Systems Engineering (MBSE)** places formal system models (commonly in SysML) at the center of engineering, so requirements, structure, behavior, and verification are linked and machine-readable. **Model-Based Definition (MBD)** carries product and manufacturing information inside the 3D model instead of on separate drawings. These approaches support end-to-end integration by making engineering artifacts computable and traceable rather than static documents.

**Traceability** can be viewed as a graph in which artifacts are nodes and links (satisfies, verifies, derives from, implemented by) are edges. A change-impact query is a reachability problem: find all nodes reachable from a changed node.

**Example: Change Impact Analysis over a Traceability Graph**

```python
from collections import defaultdict, deque

links = defaultdict(list)   # source artifact -> dependent artifacts

def add_link(src, dst):
    links[src].append(dst)

# Requirement -> design -> verification and manufacturing artifacts
add_link("REQ-12: max housing temp 85C", "DES-CAD-Housing-v3")
add_link("REQ-12: max housing temp 85C", "SIM-Thermal-Case-4")
add_link("DES-CAD-Housing-v3",          "MBOM-Housing-Assembly")
add_link("DES-CAD-Housing-v3",          "CAM-Milling-Program-77")
add_link("MBOM-Housing-Assembly",       "MES-WorkInstruction-A12")
add_link("CAM-Milling-Program-77",      "PLC-Recipe-Mill-07")

def impacted(changed):
    seen, queue = set(), deque([changed])
    while queue:
        node = queue.popleft()
        for nxt in links[node]:
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
    return sorted(seen)

for item in impacted("REQ-12: max housing temp 85C"):
    print(item)
```

**Output**



```
CAM-Milling-Program-77
DES-CAD-Housing-v3
MBOM-Housing-Assembly
MES-WorkInstruction-A12
PLC-Recipe-Mill-07
SIM-Thermal-Case-4
```

Changing one requirement surfaces every downstream design, simulation, manufacturing, and control artifact that needs review, which is precisely the value of maintaining links rather than disconnected files.

#### Engineering Data Exchange Standards

| Standard / Technology | Role |
| --- | --- |
| STEP (ISO 10303, AP203/AP214/AP242) | Neutral exchange of 3D product data, including product manufacturing information |
| JT (ISO 14306) and other lightweight formats | Visualization and lightweight 3D exchange |
| AutomationML (IEC 62714) | Neutral XML-based exchange of plant engineering data (topology, geometry, kinematics, logic) across disciplines |
| ISO 15926 | Data integration for process plant lifecycle information |
| CAEX (IEC 62424) | Data model for plant topology and P&ID-related exchange, underlying AutomationML |
| SysML / SysML v2 and OSLC | System modeling and lifecycle tool integration links |
| ReqIF | Requirements exchange between tools |
| FMI / FMU | Co-simulation and model exchange across simulation tools |
| Asset Administration Shell | Carrying engineering and operational data of an asset across its life |
| IEC 61131-3 and PLCopen XML | Control program languages and tool-neutral exchange |
| IEC 61499 | Function-block architecture for distributed, reconfigurable control software |
| ECLASS | Product classification and semantic property definitions |

Tool support for these standards varies by vendor and version, and round-trip fidelity between tools should be validated rather than assumed.

#### Virtual Commissioning

**Virtual commissioning** tests real control software against a simulated plant model before physical startup, using engineering data that flows from plant design into simulation and control. Benefits include earlier error detection and shorter physical commissioning time. Its effectiveness depends on model fidelity and on the continuity of engineering data.

```mermaid
flowchart LR
    PD[Plant Design Data: topology, kinematics, I/O list] --> SM[Simulation Model of the Plant]
    PD --> CS[Control Software Engineering]
    CS -->|control code| VC{Virtual Commissioning Loop}
    SM -->|simulated signals| VC
    VC -->|defects and change requests| CS
    VC -->|validated software| RC[Real Commissioning]
    RC --> OPS[Operation]
    OPS -.as-built deviations.-> SM
```

**Example: Automated I/O List Consistency Check Between Engineering and Control Views**

```python
# Engineering view (from plant design) versus control view (from PLC project)
engineering_io = {
    "S101": {"type": "DI", "desc": "Part present sensor"},
    "S102": {"type": "DI", "desc": "Door closed sensor"},
    "Y201": {"type": "DO", "desc": "Clamp valve"},
    "M301": {"type": "DO", "desc": "Conveyor motor contactor"},
}
plc_io = {
    "S101": {"type": "DI"},
    "S102": {"type": "DI"},
    "Y201": {"type": "DO"},
    "Y202": {"type": "DO"},      # exists in PLC only
    # M301 missing in PLC
}

def compare(eng, plc):
    missing_in_plc = sorted(set(eng) - set(plc))
    missing_in_eng = sorted(set(plc) - set(eng))
    type_mismatch = sorted(k for k in set(eng) & set(plc) if eng[k]["type"] != plc[k]["type"])
    return missing_in_plc, missing_in_eng, type_mismatch

mp, me, tm = compare(engineering_io, plc_io)
print("Missing in PLC:", mp)
print("Missing in engineering:", me)
print("Type mismatches:", tm)
```

**Output**



```
Missing in PLC: ['M301']
Missing in engineering: ['Y202']
Type mismatches: []
```

Automated cross-checks like this catch inconsistencies between disciplines early, which is a practical payoff of end-to-end engineering data continuity.

#### Closing the Loop: Feedback from Operation

End-to-end integration is not only forward-flowing. Field and production data feed back to earlier phases:

| Feedback | Source | Destination | Use |
| --- | --- | --- | --- |
| Failure modes and usage profiles | Service and field data | Design and requirements | Improve reliability and requirements realism |
| Process capability data | Production | Design and process planning | Adjust tolerances and process parameters |
| Plant performance data | Operation | Plant planning and modernization | Justify retrofits and layout changes |
| As-built and as-maintained configuration | Production and service | PLM and service | Maintain accurate configuration records |
| Recycling and material data | End of life | Design | Support circular design |

#### End-to-End Engineering Design Considerations

| Consideration | Detail |
| --- | --- |
| Single source of truth | Define authoritative sources per data type to prevent divergent copies |
| Configuration management | Version, baseline, and release control across disciplines |
| Tool landscape heterogeneity | Multiple vendors and formats; plan for neutral exchange and APIs |
| Interdisciplinary semantics | Mechanical, electrical, and software teams use different vocabularies; align on shared models |
| Long-term data availability | Product lifetimes exceed software lifetimes; plan format archival and migration |
| Access control and IP | Engineering data is sensitive; control external sharing (for example with suppliers) |
| Change governance | Change requests should propagate with impact analysis and approval workflows |

### Comparing the Three Dimensions

| Aspect | Vertical | Horizontal | End-to-End Engineering |
| --- | --- | --- | --- |
| Direction | Across hierarchy levels (shop floor to enterprise) | Across the value network (supplier to customer) | Across the lifecycle (concept to end of life) |
| Primary scope | Within one company or site | Between companies (and across intra-company stages) | Across disciplines and phases, spanning both product and plant |
| Main goal | Flexible, transparent, reconfigurable production | Collaborative, responsive value networks | Consistent, traceable engineering data without media breaks |
| Typical systems | PLC, SCADA, MES, ERP | ERP, SCM, logistics, partner platforms, marketplaces | CAD, MBSE, PLM, plant engineering, simulation, MES, service |
| Key standards | ISA-95, OPC UA, MQTT, PackML | GS1/EPCIS, EDI, ECLASS, data-space specifications, AAS | STEP, AutomationML, SysML, FMI, ReqIF, AAS |
| Main challenge | Legacy heterogeneity, latency, security zoning | Trust, confidentiality, semantic alignment across firms | Tool heterogeneity, configuration consistency, organizational silos |
| Typical benefit | Adaptive production and better decisions | Reduced bullwhip, faster response, transparency | Fewer errors, faster engineering changes, closed-loop learning |

```mermaid
flowchart TD
    subgraph HORIZ[Horizontal: value network]
        direction LR
        SUP[Supplier] --> FAC[Factory] --> CUS[Customer]
    end
    subgraph VERT[Vertical: inside the Factory]
        direction TB
        ERP2[ERP] --> MES2[MES] --> SC2[SCADA] --> PLC2[PLC] --> DEV2[Devices]
    end
    subgraph LIFE[End-to-End: lifecycle]
        direction LR
        DES[Design] --> PRD[Production] --> SRV[Service] --> EOL2[End of Life]
    end
    FAC --- VERT
    FAC --- LIFE
```

### RAMI 4.0 and the Three Dimensions

The **Reference Architectural Model Industrie 4.0 (RAMI 4.0)**, specified in DIN SPEC 91345 (and IEC PAS 63088), provides a structured way to locate integration concerns:

- The **Hierarchy Levels axis** (Product, Field Device, Control Device, Station, Work Centers, Enterprise, Connected World) captures the vertical dimension and extends it outward to the connected world, touching the horizontal dimension.
- The **Life Cycle and Value Stream axis**, separating **type** from **instance** (following IEC 62890), captures the end-to-end engineering dimension.
- The **Layers axis** (Asset, Integration, Communication, Information, Functional, Business) shows what must be aligned at each point, from the physical asset up to business processes.

Any component can be positioned in this space, and integration gaps become visible as places where adjacent positions do not share compatible layers or data.

### Enabling Architecture: Putting the Dimensions Together

A pragmatic reference implementation combines all three integration dimensions on a common information backbone:

```mermaid
flowchart TD
    subgraph EXT[Value Network: horizontal]
        SUPP[Supplier Systems]
        CUST2[Customer and Service Systems]
        DS[Data Space Connector]
    end
    subgraph ENT[Enterprise Layer: vertical top]
        ERP3[ERP]
        PLM[PLM / Engineering Data Backbone]
    end
    subgraph OPS[Operations Layer]
        MES3[MES / MOM]
        TWIN[Digital Twin and Analytics]
    end
    subgraph DATA[Information Backbone]
        UNS[Unified Namespace / IIoT Platform]
        AAS[Asset Administration Shells]
    end
    subgraph FLOOR[Shop Floor: vertical bottom]
        EDGE2[Edge Gateways]
        CTRL[PLC / CNC / Robots]
        FIELD[Sensors and Actuators]
    end
    SUPP <--> DS
    CUST2 <--> DS
    DS <--> ERP3
    DS <--> AAS
    ERP3 <--> MES3
    PLM <--> MES3
    PLM <--> AAS
    MES3 <--> UNS
    TWIN <--> UNS
    UNS <--> AAS
    UNS <--> EDGE2
    EDGE2 <--> CTRL
    CTRL <--> FIELD
    PLM -. type data, recipes, programs .-> CTRL
    TWIN -. field feedback .-> PLM
```

**Key Points**

- The Asset Administration Shell and information backbone act as the common semantic carrier connecting vertical, horizontal, and lifecycle flows.
- PLM or an engineering data backbone anchors the end-to-end dimension, while the data-space connector governs the horizontal boundary.
- Safety-critical control remains local and independent of the shared backbone.

### Implementation Methodology

#### Stepwise Approach

1. **Define integration objectives and use cases.** Tie them to measurable goals such as reducing changeover time, improving on-time delivery, or shortening engineering change cycles.
2. **Inventory systems, data, and interfaces.** Record protocols, data owners, update rates, and quality for each system and partner.
3. **Establish identifiers.** Define unique, persistent identifiers for assets, products, orders, materials, and partners, since integration fails without stable identity.
4. **Define the information model.** Choose semantic standards (for example ISA-95 object models, OPC UA companion specifications, AAS submodels, ECLASS properties) and document mapping rules.
5. **Build the vertical foundation.** Connect shop floor devices through gateways, contextualize data, and establish the shared information layer with security zoning.
6. **Connect engineering to operations.** Link PLM and plant engineering data to MES and control (recipes, routings, programs, I/O lists), and start closing feedback loops.
7. **Extend horizontally.** Onboard priority suppliers and customers with defined data sets, policies, and standards, beginning with track-and-trace or shared forecasts.
8. **Govern and scale.** Assign data stewardship, version models, monitor data quality, and expand incrementally.

#### Data Quality and Governance

Integration multiplies the impact of bad data. Useful data quality dimensions:

| Dimension | Meaning | Example Check |
| --- | --- | --- |
| Completeness | Required fields present | Every production record has order and product IDs |
| Consistency | Same fact agrees across systems | Engineering BOM and manufacturing BOM reconcile |
| Timeliness | Data available when needed | Machine state latency within agreed bound |
| Accuracy | Values reflect reality | Calibrated sensors, verified counts |
| Uniqueness | No duplicate entities | One master record per material |
| Validity | Conforms to format and range | Units and ranges match the information model |

A simple completeness metric over $n$ records with $m$ required fields, where $f_{ij}$ equals 1 if field $j$ of record $i$ is populated, is:

$$C = \frac{1}{nm}\sum_{i=1}^{n}\sum_{j=1}^{m} f_{ij}$$

**Example: Completeness Check on Integrated Records**

```python
records = [
    {"order_id": "PO-1", "product_id": "P-A", "asset_id": "M-1", "timestamp": "2025-06-02T08:00:00Z"},
    {"order_id": "PO-1", "product_id": None,  "asset_id": "M-1", "timestamp": "2025-06-02T08:05:00Z"},
    {"order_id": None,   "product_id": "P-A", "asset_id": "M-2", "timestamp": None},
]
required = ["order_id", "product_id", "asset_id", "timestamp"]

filled = sum(1 for r in records for f in required if r.get(f) is not None)
total = len(records) * len(required)
print(f"Completeness = {filled}/{total} = {filled/total:.2f}")
```

**Output**



```
Completeness = 9/12 = 0.75
```

#### Maturity Perspective

Maturity models such as the acatech Industrie 4.0 Maturity Index and the Smart Industry Readiness Index (SIRI) treat integration as a progression from isolated systems, through connectivity and visibility, toward transparency, prediction, and adaptability. Integration maturity is commonly assessed separately for each dimension, since a company can be advanced vertically while remaining weak horizontally or in engineering continuity. Stage definitions differ between models and should be taken from current primary publications.

### Worked Example: Configure-to-Order Machinery Manufacturer

Consider a manufacturer of customizable packaging machines with a global supplier base and service contracts.

| Dimension | Design Decision |
| --- | --- |
| Vertical | Machines on the assembly line publish status via OPC UA to an edge gateway, then to a unified namespace; MES consumes it, and ERP receives confirmations. Tags follow a documented naming and unit model. Control loops stay on PLCs |
| Horizontal | Key suppliers share shipment events and lot data through a data-space connector; forecast sharing reduces upstream order swings; a digital product passport is generated at shipment |
| End-to-end engineering | A customer configuration in the sales configurator drives MBSE and CAD variant generation; the PLM system releases synchronized engineering and manufacturing BOMs; automation engineering generates PLC code from plant models via AutomationML; virtual commissioning validates the control software; the delivered machine ships with an AAS holding as-built data; field service data returns to PLM for design improvement |

**Traceable Flow for a Single Order**

```mermaid
sequenceDiagram
    participant Cust as Customer
    participant Conf as Configurator
    participant PLM as PLM / Engineering
    participant ERP as ERP
    participant Sup as Supplier
    participant MES as MES / Shop Floor
    participant Field as Service and Field Data
    Cust->>Conf: Select machine options
    Conf->>PLM: Configuration request
    PLM->>PLM: Generate variant design, EBOM, and MBOM
    PLM->>ERP: Release BOM and routing
    ERP->>Sup: Purchase order for long-lead components
    Sup-->>ERP: Shipment events with lot data
    ERP->>MES: Production order with released data
    MES->>MES: Build with recorded as-built data
    MES-->>PLM: As-built configuration
    MES->>Cust: Delivery with AAS and product passport
    Cust->>Field: Operate machine
    Field-->>PLM: Failure and usage feedback for next design revision
```

Expected effects, stated as design intents rather than guaranteed results, include fewer manual data re-entries, faster engineering changes, better supplier synchronization, and traceable as-built records. Actual outcomes depend on implementation quality and organizational factors.

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Connectivity without semantics | Data flows but meanings differ | Adopt shared information models and enforce units and identifiers |
| Point-to-point sprawl | Custom interface for every system pair | Introduce a shared information layer and adapters |
| Cloud-dependent control | Control loop requires a wide-area round trip | Keep closed-loop control at the controller or edge |
| Ignoring the engineering side | Shop floor data integrated, but design data remains in silos | Extend integration to PLM, plant engineering, and BOM continuity |
| Conflicting sources of truth | Multiple systems each claim authority | Define authoritative sources and synchronization rules |
| Partner exclusion | Only large suppliers can join the network | Provide lightweight onboarding and standard templates |
| Trust and IP fear | Partners refuse to share data | Use policy-enforced sharing and data-minimization |
| Security as an afterthought | Wider integration enlarges the attack surface | Zone and conduit design, device identity, and monitoring from the start |
| Long-lived data loss | Engineering data unreadable after tool changes | Archive neutral formats and plan migration |
| Big-bang programs | Attempting all three dimensions at once | Deliver incrementally against prioritized use cases |

### Conclusion

Vertical, horizontal, and end-to-end engineering integration together describe how an Industry 4.0 enterprise becomes digitally continuous: vertically through its own automation and business hierarchy, horizontally across the partners in its value network, and end to end across the lifecycle of its products and production systems. Realizing them depends on stable identifiers, shared semantic models, standardized and secure interfaces, clear data governance, and feedback loops that carry operational knowledge back into design. No single technology delivers integration; rather it emerges from consistent architecture, standards adoption, and organizational alignment. Terminology, standards versions, tool capabilities, and reported benefits vary by source and change over time, so specifics should be verified against current primary references before use in design or procurement decisions.

### Related Topics

- Reference Architectural Model Industrie 4.0 (RAMI 4.0) and the Asset Administration Shell submodels
- ISA-95 (IEC 62264) object models and B2MML
- OPC UA information modeling and companion specifications
- Unified Namespace and MQTT Sparkplug architectures
- Digital thread, digital twin, and product lifecycle management (PLM)
- Model-Based Systems Engineering (MBSE) with SysML and requirements traceability
- AutomationML, CAEX, and plant engineering data exchange
- Virtual commissioning and co-simulation with FMI
- Data spaces: International Data Spaces, Gaia-X, Catena-X, and Manufacturing-X
- Supply chain visibility, EPCIS, and digital product passports
- Master data management and semantic standards (ECLASS, IEC 61360)
- Industrial cybersecurity zoning with IEC 62443 for integrated environments