## Last Mile Delivery Structures


### Overview

Last-mile delivery refers to the final leg of the distribution network — moving a shipment from the last fulfillment or transfer node to the end customer's doorstep, pickup point, or final destination. It is structurally distinct from upstream transportation legs (line-haul, inter-facility transfer) because it involves the highest number of discrete stops relative to shipment volume, the least standardized delivery addresses/access conditions, and typically the highest cost per unit of any segment in the distribution network.

### Why Last Mile Is Structurally Different

**[Inference]** Last-mile delivery is generally the most expensive segment per unit shipped in the entire distribution network, disproportionate to the distance covered, because unlike line-haul transportation — which benefits from full-vehicle utilization and long, low-stop-density routes — last-mile delivery is defined by low per-stop volume (often a single package or small order) spread across a large number of discrete addresses, meaning the fixed cost of each stop (drive time, parking, walk-to-door time, delivery confirmation) is amortized over very little volume.

$$C_{\text{last-mile, per unit}} = \frac{C_{\text{fixed per stop}}}{\text{units per stop}} + C_{\text{variable per unit}}$$

Since units-per-stop in last-mile delivery is typically 1-2 orders (versus dozens or hundreds of units per stop in line-haul), the fixed-cost term dominates the per-unit economics far more than in upstream transportation legs.

### Core Last-Mile Delivery Structures

| Structure | Description | Typical Use Case |
| --- | --- | --- |
| Dedicated fleet delivery | Retailer/carrier-owned vehicles and employed drivers | High-volume, high-control networks (e.g., grocery, large retailers) |
| Third-party parcel carrier | National/regional carrier network (postal, courier) aggregating volume across many shippers | Standard e-commerce parcel delivery |
| Crowdsourced / gig delivery | Independent contractors dispatched per-delivery via a platform | On-demand, food delivery, same-day/instant delivery |
| Locker / pickup point networks | Customer retrieves order from a fixed unattended or staffed location rather than doorstep delivery | Dense urban areas, security-conscious delivery, cost reduction |
| Click-and-collect / BOPIS | Customer picks up at a retail store, eliminating the last-mile delivery leg entirely | Omnichannel networks with dense store footprint |
| Postal/mail network injection | Shipment injected into a national postal system for final delivery | Low-cost, non-urgent parcel delivery, especially international |

### Structural Tradeoffs Across Models

**Dedicated Fleet**

- **Control**: highest — full visibility and control over driver behavior, delivery timing, and customer experience
- **Cost structure**: high fixed cost (vehicles, employed labor, depot infrastructure), justified only at sufficient delivery density
- **Scalability**: capacity is step-function limited by fleet size; scaling requires capital investment, not just marginal cost increase

**Third-Party Parcel Carrier**

- **Control**: lower — shipper has limited influence over specific delivery experience, sortation priority, or exception handling
- **Cost structure**: variable, typically volume-tiered pricing; no fixed infrastructure investment required by the shipper
- **Scalability**: highly scalable, since the carrier aggregates volume across many shippers, achieving density economics the individual shipper could not achieve alone

**Crowdsourced/Gig Delivery**

- **Control**: moderate — platform-mediated, but individual driver behavior and availability are less predictable than employed fleets
- **Cost structure**: variable, often surge-priced based on real-time driver supply/demand balance
- **Scalability**: elastic in the short term (drivers can be recruited quickly relative to fleet purchase), but supply reliability can be volatile, especially during demand spikes

**Locker/Pickup Networks**

- **[Inference]** Locker and pickup-point networks fundamentally change the last-mile cost structure by converting a many-stops-low-volume-per-stop problem into a few-stops-high-volume-per-stop problem — a single locker location can receive dozens of parcels for different customers in one delivery stop, which is the same underlying economic principle as consolidation, applied to the final delivery leg rather than upstream freight.

**Mermaid Diagram: Last-Mile Structural Options**

```mermaid
flowchart TD
    NODE[Fulfillment Node<br/>DC, Store, or MFC] --> DECISION{Delivery Model Selection}
    DECISION -->|High volume, high control needs| FLEET[Dedicated Fleet]
    DECISION -->|Standard parcel, cost-optimized| CARRIER[Third-Party Parcel Carrier]
    DECISION -->|On-demand, urgent| GIG[Crowdsourced / Gig Delivery]
    DECISION -->|Cost reduction, dense urban| LOCKER[Locker / Pickup Point]
    DECISION -->|Store network available| BOPIS[Click-and-Collect]
    FLEET --> CUST[Customer]
    CARRIER --> CUST
    GIG --> CUST
    LOCKER --> CUST
    BOPIS --> CUST
```

### Route Density and the Delivery Density Curve

**[Inference]** Last-mile cost per delivery generally decreases as delivery density (number of deliveries per unit area) increases, because higher density allows more stops to be served per route-hour without proportionally increasing drive time between stops — this is the structural reason why last-mile delivery is generally more cost-efficient in dense urban areas than in sparse rural areas, and why delivery-model choice (dedicated fleet vs. carrier vs. gig) frequently varies by geography within the same network, rather than being a single uniform policy.

**Illustrative SVG: Delivery Cost per Stop vs. Route Density (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Cost per Delivery vs. Density (svg_diagram)</text>
<line x1="70" y1="270" x2="590" y2="270" stroke="#333" stroke-width="2" />
<line x1="70" y1="270" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="330" y="300" text-anchor="middle" font-size="12" fill="#333">Delivery Density (stops per route-hour)</text>
<text x="30" y="160" text-anchor="middle" font-size="12" fill="#333" transform="rotate(-90 30 160)">Cost per Delivery</text>
<path d="M 90 80 Q 200 220 350 250 Q 480 262 570 265" fill="none" stroke="#1a73e8" stroke-width="3" />
<text x="130" y="70" font-size="10" fill="#333">Rural / Sparse</text>
<text x="470" y="255" font-size="10" fill="#333">Dense Urban</text>
</svg>

### Delivery Routing Architecture

Last-mile routing shares algorithmic foundations with milk run routing (Vehicle Routing Problem with Time Windows) but typically operates at much higher stop counts per route and with tighter, more granular time windows (often customer-selected delivery windows rather than operationally convenient ones).

```typescript
interface DeliveryStop {
  orderId: string;
  address: { lat: number; lng: number };
  customerTimeWindowStart: number; // minutes from route start of day
  customerTimeWindowEnd: number;
  packageCount: number;
}

interface DeliveryRoute {
  routeId: string;
  vehicleCapacityUnits: number;
  driverShiftMinutes: number;
  stops: DeliveryStop[]; // in planned visit order
}

// Simplified route load/time feasibility check, structurally similar
// to milk run feasibility but typically evaluated against far more
// stops and customer-specific (not operationally chosen) windows.
function validateLastMileRoute(
  route: DeliveryRoute,
  travelTimesMinutes: number[] // travel time between consecutive stops
): { feasible: boolean; reason?: string } {
  let totalLoad = 0;
  let elapsedMinutes = 0;

  for (let i = 0; i < route.stops.length; i++) {
    const stop = route.stops[i];
    totalLoad += stop.packageCount;

    if (totalLoad > route.vehicleCapacityUnits) {
      return { feasible: false, reason: `Capacity exceeded at stop ${i}` };
    }

    if (i > 0) elapsedMinutes += travelTimesMinutes[i - 1];

    if (elapsedMinutes < stop.customerTimeWindowStart) {
      elapsedMinutes = stop.customerTimeWindowStart;
    }
    if (elapsedMinutes > stop.customerTimeWindowEnd) {
      return { feasible: false, reason: `Missed customer window at stop ${i}` };
    }
    if (elapsedMinutes > route.driverShiftMinutes) {
      return { feasible: false, reason: `Exceeds driver shift at stop ${i}` };
    }
  }

  return { feasible: true };
}
```

### Failed Delivery and Exception Handling

**[Inference]** Last-mile networks generally require a distinct exception-handling architecture not needed at upstream network tiers, because delivery failure modes are specific to the final, customer-facing leg — failed delivery attempts (customer not present), address errors, access restrictions (gated communities, apartment buildings without delivery access), and refused/returned-at-door packages all require a re-attempt or return-to-node workflow that has no equivalent in inter-facility transportation, where every leg has a controlled, staffed receiving point.

**Common Exception Categories**

- **Failed delivery attempt**: re-queued for next-day redelivery or redirected to a pickup point/locker
- **Address/access failure**: flagged for customer contact or address correction before re-routing
- **Damage/refusal at delivery**: triggers reverse logistics intake rather than standard delivery completion
- **Proof-of-delivery disputes**: requires photo/signature/geolocation evidence capture at the point of delivery to resolve customer claims

### Common Design Pitfalls

- Applying a single delivery model (e.g., dedicated fleet) uniformly across both dense urban and sparse rural geographies, ignoring the density-driven cost curve that generally favors different models at different densities
- Underinvesting in exception-handling workflows, treating failed-delivery and redelivery as an edge case rather than a structurally recurring cost driver
- Using operationally convenient (rather than customer-selected) time windows in cost models, understating the routing complexity and cost impact of narrow customer-chosen delivery windows
- Ignoring proof-of-delivery capture requirements until after a dispute volume problem emerges, rather than designing it into the initial delivery execution workflow
- Failing to model locker/pickup-point consolidation economics against doorstep delivery when evaluating cost-reduction levers, missing a comparatively low-capital way to improve last-mile unit economics in dense areas

**Related Topics**

- Consolidation Centers and Milk Run Structures
- Vehicle Routing Problem (VRP) and Its Variants
- Ship From Store and Micro Fulfillment
- Reverse Logistics Network Architecture
- Omnichannel Fulfillment Architectures
- Proof-of-Delivery and Exception Management Systems