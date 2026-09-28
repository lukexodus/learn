## Transportation Mode Selection and Intermodal Network Design


### Overview

Transportation mode selection is the decision of which physical transport method — truck, rail, ocean, air, or a combination — moves freight between two points in a network, based on cost, speed, capacity, and reliability tradeoffs. Intermodal network design extends this to the architecture of moving a single shipment across multiple modes without unloading the goods themselves (typically using standardized containers), which introduces distinct handoff, equipment, and scheduling considerations beyond single-mode transportation planning.

### Core Transportation Modes

| Mode | Relative Cost | Relative Speed | Typical Capacity | Best-Fit Distance/Use |
| --- | --- | --- | --- | --- |
| Truck (FTL/LTL) | Medium | Medium-fast | Low-medium per unit | Short-to-medium distance, high flexibility, door-to-door |
| Rail | Low | Slow | Very high | Long distance, high-volume, non-urgent bulk or containerized freight |
| Ocean | Lowest | Slowest | Highest | International, long-distance, non-urgent bulk/containerized freight |
| Air | Highest | Fastest | Low | Time-critical, high-value, low-density goods |
| Intermodal (rail+truck, ocean+truck) | Low-medium | Medium-slow | High | Long-distance with door-to-door requirement at either end |

### Mode Selection Decision Factors

**[Inference]** Mode selection is generally modeled as a multi-criteria tradeoff rather than a single-variable (e.g., cost-only) decision, since the modes above rank inversely on cost versus speed — the dominant factors typically considered are:

- **Total transportation cost**: per-unit or per-shipment cost, including base freight rate, fuel surcharges, and accessorial fees
- **Transit time**: door-to-door time, including any intermodal handoff delay, weighed against the shipment's service-level requirement
- **Reliability/variability**: consistency of transit time — some modes (ocean, in particular) have wider variability due to port congestion, weather, and customs delays, which affects the safety stock needed to buffer against late arrival
- **Shipment characteristics**: weight, volume/density, value, perishability, and hazardous material classification all affect mode eligibility and relative cost-efficiency
- **Capacity availability**: especially relevant for rail and ocean, where equipment (railcars, containers, vessel space) availability can constrain mode choice independent of cost
- **Carbon/emissions considerations**: increasingly incorporated as an explicit decision factor alongside cost and speed in mode selection frameworks

### The Cost-Speed Tradeoff Curve

**Mermaid Diagram: Mode Selection Decision Flow**

```mermaid
flowchart TD
    SHIPMENT[Shipment Characteristics] --> URGENT{Time-critical?}
    URGENT -->|Yes, high value/low density| AIR[Air Freight]
    URGENT -->|No| DISTANCE{Distance / Border Crossing?}
    DISTANCE -->|International, non-urgent, high volume| OCEAN[Ocean Freight]
    DISTANCE -->|Domestic long-haul, high volume| RAIL[Rail]
    DISTANCE -->|Domestic short-medium, flexible| TRUCK[Truck FTL/LTL]
    RAIL --> DOORCHECK{Door-to-door required?}
    OCEAN --> DOORCHECK
    DOORCHECK -->|Yes| INTERMODAL[Intermodal: Rail/Ocean + Truck Drayage]
    DOORCHECK -->|No, facility has direct access| DIRECT[Direct Rail/Port Delivery]
```

**Illustrative SVG: Cost vs. Speed Positioning by Mode (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Mode Positioning: Cost vs. Speed (svg_diagram)</text>
<line x1="70" y1="290" x2="590" y2="290" stroke="#333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="330" y="320" text-anchor="middle" font-size="12" fill="#333">Transit Speed (slow to fast)</text>
<text x="30" y="170" text-anchor="middle" font-size="12" fill="#333" transform="rotate(-90 30 170)">Cost per Unit (low to high)</text>
<circle cx="120" cy="260" r="12" fill="#cfe2f3" stroke="#333" />
<text x="120" y="285" text-anchor="middle" font-size="10">Ocean</text>
<circle cx="220" cy="220" r="12" fill="#d9ead3" stroke="#333" />
<text x="220" y="245" text-anchor="middle" font-size="10">Rail</text>
<circle cx="380" cy="150" r="12" fill="#fff2cc" stroke="#333" />
<text x="380" y="175" text-anchor="middle" font-size="10">Truck</text>
<circle cx="540" cy="80" r="12" fill="#f4cccc" stroke="#333" />
<text x="540" y="105" text-anchor="middle" font-size="10">Air</text>
</svg>

### Total Landed Cost as the Correct Comparison Basis

**[Inference]** A common analytical error is comparing modes on freight rate alone; the more complete comparison uses total landed cost, which incorporates inventory carrying cost incurred during the (longer) transit time of slower modes:

$$C_{\text{total}} = C_{\text{freight}} + C_{\text{inventory-in-transit}} + C_{\text{safety stock buffer for variability}}$$



$$C_{\text{inventory-in-transit}} = V \times r \times \frac{T}{365}$$

where $V$ is shipment value, $r$ is the annual holding cost rate, and $T$ is transit time in days. A slower, cheaper mode (e.g., ocean) can be more expensive on a total-landed-cost basis than a faster, nominally pricier mode (e.g., air) for high-value goods with short product lifecycles, since the inventory carrying cost accumulated over a long ocean transit can exceed the freight rate differential.

### Intermodal Network Design

**Primary Function**

Intermodal transportation moves freight using two or more modes (most commonly ocean-to-rail-to-truck, or rail-to-truck) within standardized containers that do not require the freight itself to be unloaded and reloaded at each mode transition — only the container is transferred between transport equipment. This preserves much of rail or ocean's cost efficiency for the long-haul leg while retaining truck's door-to-door flexibility for first-mile and last-mile legs.

**Structural Components**

- **Origin drayage**: short-haul truck movement from the shipper's facility to the rail ramp or port
- **Long-haul line-haul leg**: rail or ocean movement over the majority of the distance
- **Destination drayage**: short-haul truck movement from the rail ramp or port to the final destination
- **Intermodal terminals/ramps**: facilities where containers are transferred between transport modes (crane-lifted from railcar to truck chassis, or vice versa)

**Mermaid Diagram: Intermodal Movement Structure**

```mermaid
flowchart LR
    ORIGIN[Shipper Facility] -->|Origin drayage - truck| RAMP1[Rail Ramp / Port]
    RAMP1 -->|Long-haul - rail or ocean| RAMP2[Destination Rail Ramp / Port]
    RAMP2 -->|Destination drayage - truck| DEST[Final Destination]
```

**Key Design Considerations**

- **Drayage cost and availability**: drayage capacity at both ends is a frequent bottleneck, and drayage cost as a percentage of total intermodal cost can be disproportionately high relative to the distance covered, since it inherits the fixed-cost-per-stop economics of truck transportation
- **Terminal dwell time**: time a container spends at an intermodal terminal awaiting transfer adds to total transit time and is a common source of transit-time variability, particularly at congested ports or rail ramps
- **Equipment positioning**: containers and chassis must be repositioned to where they are needed, and imbalanced trade lanes (more freight moving one direction than the other) can create equipment shortages that constrain capacity independent of underlying transportation demand
- **Total transit time compounding**: similar to multi-echelon lead-time compounding, total intermodal transit time is the sum of drayage, terminal dwell, and long-haul transit time at each leg, meaning delay at any single leg propagates to the total

$$T_{\text{intermodal}} = T_{\text{origin drayage}} + T_{\text{dwell, origin}} + T_{\text{line-haul}} + T_{\text{dwell, destination}} + T_{\text{destination drayage}}$$

### Mode/Route Selection as an Optimization Problem

```typescript
interface TransportModeOption {
  mode: 'TRUCK' | 'RAIL' | 'OCEAN' | 'AIR' | 'INTERMODAL';
  freightCostPerUnit: number;
  transitTimeDays: number;
  transitTimeVariabilityDays: number; // standard deviation, for safety stock calc
}

interface ShipmentProfile {
  unitValue: number;
  annualHoldingCostRate: number; // e.g., 0.25 for 25%
  requiredServiceLevelDays: number; // max acceptable transit time
}

// Total landed cost comparison across mode options, incorporating
// in-transit inventory carrying cost rather than freight rate alone.
function calculateTotalLandedCost(
  option: TransportModeOption,
  shipment: ShipmentProfile
): number | null {
  if (option.transitTimeDays > shipment.requiredServiceLevelDays) {
    return null; // ineligible -- fails service-level requirement
  }

  const inTransitCarryingCost =
    shipment.unitValue *
    shipment.annualHoldingCostRate *
    (option.transitTimeDays / 365);

  return option.freightCostPerUnit + inTransitCarryingCost;
}

function selectOptimalMode(
  options: TransportModeOption[],
  shipment: ShipmentProfile
): TransportModeOption | null {
  const eligible = options
    .map(opt => ({ opt, cost: calculateTotalLandedCost(opt, shipment) }))
    .filter((entry): entry is { opt: TransportModeOption; cost: number } => entry.cost !== null);

  if (eligible.length === 0) return null;

  return eligible.sort((a, b) => a.cost - b.cost)[0].opt;
}
```

### Reliability and Buffer Stock Implications

**[Inference]** Transit-time variability, not just average transit time, directly determines the safety stock a receiving node must hold to protect against late arrival — a mode with a longer but more consistent transit time can require less safety stock than a nominally faster mode with higher variability, since safety stock formulas are typically driven by the standard deviation of lead time, not the mean:

$$SS = z \times \sigma_{LT} \times \bar{D}$$

where $z$ is the service-level factor, $\sigma_{LT}$ is the standard deviation of lead time, and $\bar{D}$ is average demand rate. This is a key reason ocean freight, despite its long average transit time, is sometimes paired with higher safety stock than its average transit time alone would suggest — port congestion and customs delay variability can be substantial relative to the base transit time.

### Common Design Pitfalls

- Comparing modes on freight rate alone without incorporating in-transit inventory carrying cost, leading to systematically undervaluing faster modes for high-value or short-lifecycle goods
- Underestimating drayage cost and availability constraints when evaluating intermodal options, since drayage economics do not scale down proportionally with distance the way long-haul rail/ocean costs do
- Treating average transit time as the only relevant timing metric, ignoring transit-time variability's direct impact on required safety stock
- Failing to account for trade-lane equipment imbalance when planning intermodal capacity, resulting in unexpected equipment shortages independent of underlying freight demand
- Applying a single mode-selection policy uniformly across all SKUs/shipments rather than segmenting by value, urgency, and service-level requirement, which are the primary drivers of which mode is actually cost-optimal for a given shipment

**Related Topics**

- Consolidation Centers and Milk Run Structures
- Facility Location and Network Footprint Decisions
- Safety Stock and Service-Level Modeling
- Customs Brokerage and Cross-Border Compliance
- Multi Echelon Distribution Structures
- Carbon Emissions Modeling in Transportation Network Design