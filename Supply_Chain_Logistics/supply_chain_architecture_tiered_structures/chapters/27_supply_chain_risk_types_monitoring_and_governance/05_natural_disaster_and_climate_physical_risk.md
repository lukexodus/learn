## Natural Disaster and Climate Physical Risk


### Overview

Natural disaster and climate physical risk is the risk that acute weather events (hurricanes, floods, earthquakes, wildfires) or chronic climate shifts (sea-level rise, changing precipitation patterns, rising average temperatures) disrupt physical supply chain assets, transportation infrastructure, or resource availability. It is conventionally split into **acute physical risk** (discrete, event-driven disruptions) and **chronic physical risk** (gradual, long-horizon shifts that alter the viability of a location over time), a distinction that shapes both how each is monitored and what mitigation is appropriate.

### Sources

#### Acute Physical Risk

- **Hydrometeorological events**: hurricanes/typhoons/cyclones, flooding, severe storms, and hailstorms, capable of damaging facilities and cutting transportation routes with days to weeks of warning at most.
- **Geophysical events**: earthquakes, tsunamis, and volcanic eruptions, typically with little to no advance warning.
- **Wildfires**, affecting both direct facility damage and indirect disruption through air quality, power shutoffs, and evacuation orders.
- **Extreme temperature events**, causing production slowdowns, cold-chain failures, or power grid strain.

#### Chronic Physical Risk

- **Sea-level rise**, progressively increasing flood exposure for coastal ports, warehouses, and manufacturing sites over a multi-decade horizon.
- **Shifting precipitation patterns**, affecting agricultural input reliability and water availability for water-intensive manufacturing processes.
- **Long-term temperature trend shifts**, altering the suitability of a region for certain crops, or increasing cooling costs and equipment stress for temperature-sensitive operations.
- **Water stress and scarcity**, increasingly relevant where a facility or its suppliers depend on consistent freshwater access for production.

### Monitoring Approaches

#### Acute Event Monitoring

- **Weather and seismic early-warning feeds**, integrated into supply chain control towers to flag active or forecast events against known facility and supplier locations.
- **Geospatial exposure mapping**, overlaying the physical location of Tier 1 and sub-tier facilities against hazard maps (flood plains, seismic zones, wildfire risk zones, hurricane historical tracks).
- **Real-time logistics disruption tracking**, monitoring port closures, road/rail infrastructure status, and carrier advisories during an active event.

#### Chronic Risk Assessment

- **Climate scenario modeling**, commonly aligned to the Task Force on Climate-related Financial Disclosures (TCFD) framework, assessing facility and supplier exposure under multiple future climate pathways (e.g., differing global warming trajectories) over 2030/2050 horizons.
- **Physical risk scoring platforms** (e.g., Moody's, S&P Global, or specialized climate risk analytics providers) that translate facility coordinates into quantified hazard scores across multiple peril categories.
- **Water risk assessment tools** (e.g., WRI Aqueduct), used specifically for water-intensive supplier and facility exposure.

```mermaid
flowchart TD
    A[Geocode all Tier 1 and known sub-tier facilities] --> B[Overlay acute hazard maps: flood, seismic, wildfire, storm track]
    A --> C[Overlay chronic climate scenario projections]
    B --> D[Identify high-exposure nodes]
    C --> D
    D --> E{Single-source or high criticality?}
    E -- Yes --> F[Prioritize for mitigation investment]
    E -- No --> G[Monitor; lower mitigation priority]
```

### Governance

#### Preparedness and Response

- **Business Continuity Plans (BCPs)** at both the buyer's own facilities and, where contractually obtainable, key suppliers' facilities, specifying recovery time objectives (RTO) and recovery point objectives (RPO) for critical operations.
- **Emergency response protocols**, defining activation triggers, communication trees, and pre-identified alternate sourcing or routing options for the highest-exposure nodes.
- **Insurance coverage**, including property, business interruption, and contingent business interruption (CBI) insurance, the last of which specifically covers loss from a supplier's disruption rather than the buyer's own facility.

#### Structural Mitigation

- **Geographic diversification**, avoiding concentration of Tier 1 or sub-tier capacity in a single hazard-prone region or a single climate zone.
- **Facility hardening investment**, such as flood barriers, seismic retrofitting, or backup power, prioritized for high-exposure, high-criticality nodes rather than applied uniformly.
- **Inventory buffer strategy**, sizing safety stock specifically against known seasonal or regional hazard windows (e.g., building buffer ahead of an established hurricane season for Gulf Coast-dependent supply).
- **Dual-region qualification**, maintaining a qualified alternate-region source for climate-exposed critical inputs, distinct from dual-sourcing for financial or capacity risk, since climate exposure may correlate across suppliers within the same region even if legally independent.

### Distinguishing Feature Relative to Other Risk Types

Natural disaster and climate physical risk is unique among supply chain risk types in combining a **short-horizon, high-uncertainty acute component** with a **long-horizon, comparatively more predictable chronic component**. This dual nature means governance frameworks typically require two parallel tracks: emergency response capability for acute events, and long-term capital planning and site-selection strategy for chronic exposure, rather than a single unified control framework. [Inference] The relative weighting between acute and chronic investment will vary by industry and asset lifespan.

**Next Steps**

- TCFD-Aligned Climate Scenario Analysis for Supply Chains
- Business Continuity Planning and Recovery Time Objectives
- Contingent Business Interruption Insurance Structuring
- Multi-Tier Geospatial Exposure Mapping
- Water Risk and Water-Intensive Supplier Assessment