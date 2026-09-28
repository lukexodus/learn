## LNG and Pipeline Infrastructure Chains


### Overview

Natural gas moves to market through two structurally distinct infrastructure chains: **pipeline transmission**, which moves gaseous methane through continuous, largely fixed-geography networks, and **liquefied natural gas (LNG)** chains, which convert gas to a liquid state to enable long-distance maritime transport where pipelines are not economically or physically feasible. These two chains share upstream production sources but diverge entirely in capital structure, contract duration, and physical asset design.

### Pipeline Infrastructure Chain

**Gathering Systems**

Low-pressure pipelines that collect raw gas from individual wellheads and transport it to a central processing point. Typically owned by upstream producers or dedicated gathering/processing companies (midstream).

**Processing Plants**

Remove NGLs, water, and impurities (CO2, H2S) to bring gas to pipeline-quality specification (typically defined by a **pipeline tariff's gas quality specification**, covering heating value, water dew point, and contaminant thresholds).

**Transmission Pipelines**

High-pressure, large-diameter trunk lines moving processed gas over long distances, typically regulated as **common carriers** with tariff-based, non-discriminatory access (in jurisdictions such as the US under FERC oversight). [Confirmed]

**Compressor Stations**

Positioned at intervals along transmission lines to maintain pressure and offset frictional losses over distance.

**City Gate Stations / Distribution**

Pressure-reduction points where gas transitions from transmission pressure to local distribution company (LDC) networks for end-user delivery.

### LNG Chain

**Liquefaction Terminal**

Cools natural gas to approximately -162°C (-260°F), reducing its volume roughly 600-fold for maritime transport. Liquefaction is capital-intensive and represents the largest single cost component of the LNG chain. [Confirmed]

**LNG Carriers**

Specialized cryogenic tankers (membrane or moss-type containment systems) transporting LNG at atmospheric pressure and cryogenic temperature.

**Regasification Terminal**

Receives LNG and warms it back to gaseous state for injection into a receiving pipeline network. Can be land-based or floating (FSRU — Floating Storage and Regasification Unit).

### Combined Chain Topology

```mermaid
flowchart TD
    WELL["Wellhead Production"]
    GATH["Gathering System"]
    PROC["Gas Processing Plant<br/>(NGL Removal, Dehydration)"]
    TRANS["Transmission Pipeline Network"]
    CITYGATE["City Gate / LDC Distribution"]

    LIQ["Liquefaction Terminal"]
    SHIP["LNG Carrier Fleet"]
    REGAS["Regasification Terminal<br/>(Land-based or FSRU)"]

    WELL --> GATH --> PROC
    PROC --> TRANS --> CITYGATE
    PROC --> LIQ --> SHIP --> REGAS --> TRANS
```



```
### Key Points

- **Pipelines: fixed geography, continuous flow.** Pipeline infrastructure represents sunk, immobile capital tied to a specific corridor; capacity is sold via firm or interruptible transportation contracts, typically under regulated tariff structures. [Confirmed]
- **LNG: flexible geography, batch/voyage-based flow.** LNG decouples supply source from demand destination — a single liquefaction terminal can serve multiple importing countries by redirecting cargoes, which is the core structural advantage over pipeline-only gas trade.
- **Contract duration divergence**: Historically, LNG liquefaction projects were underpinned by 20+ year **Sale and Purchase Agreements (SPAs)** with take-or-pay clauses to secure project financing; the market has been shifting toward shorter-term and spot-indexed cargoes. [Inference] The precise pace of this shift toward shorter tenors and spot volume share varies by year and by exporting basin, so current LNG contracting trends should be checked against up-to-date market reporting.
- **Boil-off gas (BOG) management**: LNG naturally vaporizes during storage and transport due to heat ingress; carriers and terminals must manage BOG through reliquefaction systems or use as ship propulsion fuel — a technical consideration absent from pipeline gas transport. [Confirmed]
- **Capital intensity asymmetry**: Liquefaction trains represent a disproportionately large share of total LNG chain capital cost relative to shipping or regasification, making liquefaction capacity the primary bottleneck/rate-limiting asset in global LNG supply growth. [Confirmed]

### Pipeline Contract Structures

| Contract Type | Description | Typical Use Case |
|---|---|---|
| Firm Transportation (FT) | Guaranteed capacity, priority scheduling | LDCs, power generators requiring reliability |
| Interruptible Transportation (IT) | Lower-cost, subject to curtailment during congestion | Flexible industrial users, price-sensitive shippers |
| Capacity Release | Firm shipper temporarily resells unused capacity | Secondary market capacity optimization |

### LNG Contract Structures

| Contract Type | Description | Typical Tenor |
|---|---|---|
| Long-term SPA (Take-or-Pay) | Underpins project financing; buyer pays for contracted volume whether lifted or not | 15–20+ years |
| Medium-term SPA | Shorter commitment, often with destination flexibility | 3–10 years |
| Spot/Short-term Cargo | Single or few-cargo transactions, priced against spot indices (e.g., JKM, TTF) | Single voyage to ~2 years |

### Example: LNG Cargo Journey (Simplified)

1. Processed natural gas is delivered via feed-gas pipeline to a **liquefaction terminal**.
2. Gas is cooled through a multi-stage refrigeration cycle (e.g., propane precooled mixed refrigerant, or a similar liquefaction process) to cryogenic liquid state.
3. LNG is loaded onto a carrier at the terminal's marine loading facility.
4. The carrier transits to the destination market, managing boil-off gas en route (used as fuel or reliquefied).
5. At the destination, the carrier offloads to a **regasification terminal**, where LNG is warmed (typically using seawater or ambient air heat exchangers) back to gaseous form.
6. Regasified gas is injected into the domestic transmission pipeline network for distribution to end users.

### Supply Chain Risk Characteristics

- **Pipeline chokepoints**: Compressor station outages, right-of-way disputes, or permitting delays for new pipeline segments can create persistent regional basis differentials (price gaps between supply basin and demand hub).
- **LNG shipping availability**: The LNG carrier fleet is a specialized, capital-intensive asset class; shipping tightness (insufficient vessel availability relative to liquefaction capacity growth) can bottleneck cargo delivery independent of terminal capacity. [Inference] Fleet balance (surplus vs. shortage) shifts significantly across market cycles and should be checked against current shipping market data rather than assumed static.
- **Geopolitical exposure**: Pipeline networks crossing multiple jurisdictions carry transit-country political risk (tariff disputes, supply interruption used as leverage); LNG's ship-based flexibility partially mitigates this by enabling cargo redirection, though liquefaction/regasification terminal siting still carries its own jurisdictional risk.
- **Weather and seasonal demand variability**: Both chains face seasonal demand swings (winter heating, summer cooling-driven power generation), managed through underground storage (pipeline networks) or floating storage/cargo timing flexibility (LNG).

### Conclusion

Pipeline and LNG infrastructure chains represent two structurally distinct solutions to natural gas transport: pipelines offer continuous, tariff-regulated flow along fixed corridors, while LNG chains trade higher capital intensity (particularly at liquefaction) for geographic flexibility and access to markets unreachable by pipeline. Understanding the contract structures, physical bottlenecks, and risk profiles of each chain is essential for supply chain design in the natural gas sector, particularly as global gas trade increasingly blends both infrastructure types within a single supply portfolio.

**Related Topics**
- FERC Regulation and Open-Access Pipeline Tariff Design (US Context)
- LNG Liquefaction Process Technologies (C3MR, Cascade, Linde Process)
- Take-or-Pay Contract Mechanics and Project Finance in LNG Development
- Floating Storage and Regasification Units (FSRUs) as Rapid-Deployment Import Infrastructure
- Natural Gas Storage: Underground Salt Caverns vs. Depleted Reservoirs
- Global LNG Price Indexation: JKM, TTF, and Henry Hub Linkage


```