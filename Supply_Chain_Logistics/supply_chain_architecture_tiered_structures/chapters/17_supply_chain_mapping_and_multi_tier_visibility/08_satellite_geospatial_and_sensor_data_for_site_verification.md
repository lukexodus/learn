## Satellite, Geospatial, and Sensor Data for Site Verification

### Definition and Scope

Satellite, geospatial, and sensor data for site verification refers to remote-sensing and location-based technologies used to independently verify physical facts about supply chain facilities and land use — confirming that a disclosed facility actually exists at a stated location, monitoring physical site activity or changes over time, and detecting land-use patterns relevant to specific compliance concerns (such as deforestation). This data source category is distinguished from the previous topics in this chapter by verifying physical, geospatial reality directly rather than relying on any form of reported or transactional information from suppliers or intermediaries — it provides an independent, non-cooperative-proof verification layer.

**Key Points**

- Unlike survey, cascaded-request, or trade-data methods, satellite and geospatial verification does not depend on any party's disclosure, cooperation, or transactional record-keeping — it observes physical reality directly
- This makes it particularly valuable for the non-cooperative and opaque sub-tier scenarios discussed earlier in this curriculum, where disclosure-based methods have failed or are unavailable
- Primary current use cases concentrate on facility existence/location verification and land-use/deforestation monitoring, reflecting both the current technical maturity of remote sensing for these specific applications and the significant regulatory drivers in the land-use domain

### Core Technology Categories

#### 1. Satellite Imagery Analysis

Optical and, increasingly, synthetic aperture radar (SAR) satellite imagery used to visually confirm facility existence, assess apparent facility scale, and detect land-use or vegetation change over time.

**Mapping-relevant applications:**

- Confirming a disclosed facility address corresponds to an actual physical structure of plausible scale for the claimed operation
- Detecting land clearing, deforestation, or land-use change in proximity to agricultural or forestry-linked supply chain sources
- Monitoring facility expansion or contraction over time as an indirect signal of capacity or activity changes
- Identifying undisclosed facilities in a region through broader area imagery analysis, where prior intelligence suggests activity not reflected in known disclosed sites

#### 2. Geospatial/GIS Data Integration

Geographic Information System tools combining location coordinates with layered data (land ownership records, protected area boundaries, environmental risk zones) to assess site-specific risk factors beyond what imagery alone reveals.

**Mapping-relevant applications:**

- Cross-referencing a disclosed facility's coordinates against protected area, indigenous land, or legally designated conservation zone boundaries
- Assessing proximity to water stress zones, flood risk areas, or other environmental risk indicators relevant to sustainability due diligence
- Validating that disclosed coordinates are geographically plausible (e.g., not located in clearly inconsistent terrain such as open ocean for a manufacturing facility)

#### 3. IoT and Sensor-Based Monitoring

Internet-of-Things sensors, where deployed (typically requiring supplier cooperation or OEM/Tier 1 installation), providing real-time or near-real-time data on facility activity, environmental conditions, or specific process parameters.

**Mapping-relevant applications:**

- Production activity monitoring at facilities where sensor deployment has been agreed upon, supporting capacity and continuity visibility
- Environmental condition monitoring (emissions, water usage) at facilities participating in sensor-based compliance programs
- Supply chain track-and-trace applications where sensors are attached to shipments or containers rather than fixed facilities

[Inference] Sensor-based monitoring, unlike satellite/geospatial analysis, generally requires some degree of supplier cooperation or physical access for deployment, meaning it functions more as a supplement to (rather than an independent alternative to) disclosure-based verification methods for most current applications — this is a reasonable characterization of the technology's practical deployment model rather than a documented universal constraint.

### Verification Workflow

```mermaid
flowchart TD
    A[Disclosed Facility Location/Coordinates] --> B[Satellite Imagery Retrieval]
    B --> C{Facility Visually Confirmed?}
    C -->|Yes| D[Assess Scale/Activity Plausibility]
    C -->|No/Discrepancy| E[Flag for Direct Follow-up Investigation]
    D --> F[GIS Cross-Reference: Protected Areas, Risk Zones]
    F --> G{Risk Indicators Present?}
    G -->|Yes| H[Escalate for Deeper Due Diligence]
    G -->|No| I[Verification Complete - Baseline Confidence]
    E --> J[Direct Engagement or Audit Follow-up]
```

### Primary Application Domains

#### 1. Facility Existence and Location Verification

The most foundational use case: confirming that a disclosed facility address corresponds to an actual, plausible physical operation — a check that can flag potentially fraudulent or erroneous disclosure without requiring on-site physical audit for every facility.

**Example**

A sub-tier supplier disclosure lists a manufacturing facility address in an industrial zone; satellite imagery review confirms a building of plausible scale and industrial character exists at the stated coordinates, providing baseline confidence before committing more resource-intensive on-site audit capacity to that facility — though this confirms facility existence, not the accuracy of disclosed operational or compliance claims, which typically still requires further verification methods.

#### 2. Deforestation and Land-Use Compliance

A significant and growing application area, particularly driven by regulatory requirements targeting deforestation-linked commodities (such as the EU Deforestation Regulation and similar frameworks), requiring supply chain participants to demonstrate that sourced materials did not originate from land deforested after a specified cutoff date.

**Example**

An organization sourcing a forestry-linked or agricultural commodity uses satellite-based deforestation monitoring to cross-reference the geographic coordinates of a disclosed production area against historical land-cover imagery, assessing whether forest clearing occurred at that location after the regulatory cutoff date — a verification approach that does not depend on the supplier's own land-use disclosure accuracy.

[Unverified] Specific regulatory geolocation and deforestation-monitoring requirements, including applicable cutoff dates, covered commodities, and implementation timelines, vary by jurisdiction and are subject to legislative and regulatory change; current requirements should be verified against the applicable regulation's current text rather than assumed static.

#### 3. Environmental and Resource Risk Assessment

Using geospatial data layers (water stress indices, protected area boundaries, climate risk zones) to assess supply chain exposure to environmental risk factors at specific mapped facility locations, supporting the sustainability and ESG use cases discussed in the purposes-of-mapping topic.

#### 4. Disruption and Continuity Monitoring

Satellite imagery and geospatial weather/disaster data can support business continuity risk assessment by monitoring known facility locations for signs of natural disaster impact, enabling faster disruption detection than waiting for supplier self-reporting following an event.

### Advantages of Remote-Sensing and Geospatial Methods

**Key Points**

- **Independence from supplier cooperation** — directly addresses the non-cooperative and opaque sub-tier challenges discussed earlier in this curriculum, since verification does not require the supplier's active participation or honesty
- **Objective, non-self-reported data** — reduces the self-disclosure accuracy limitations discussed in the survey topic, since satellite and geospatial data reflect observed physical conditions rather than claimed status
- **Scalable area monitoring** — capable of monitoring broad geographic areas efficiently, useful for regional risk screening across many facilities simultaneously rather than only site-by-site verification
- **Historical and change-over-time analysis** — satellite imagery archives enable retrospective analysis (e.g., confirming land-use status at a specific historical date), which is valuable for regulatory compliance requiring point-in-time determinations

### Limitations of Remote-Sensing and Geospatial Methods

- **Limited scope of verifiable facts** — satellite and geospatial data can confirm physical existence, scale, and land-use characteristics, but cannot verify internal facility practices (labor conditions, quality management, process compliance) that require on-site or disclosure-based methods
- **Resolution and interpretation constraints** — imagery resolution and interpretive uncertainty can limit confident conclusions, particularly for smaller facilities, ambiguous land-use classifications, or where cloud cover and imaging frequency affect data availability
- **Requires accurate baseline coordinates** — this method depends on having accurate disclosed or inferred location coordinates to begin with; it verifies facilities at known/suspected locations rather than independently discovering undisclosed facilities across arbitrarily large areas without some starting signal
- **Technical expertise requirements** — meaningful geospatial analysis, particularly for regulatory-grade deforestation or land-use determinations, typically requires specialized analytical capability or third-party platform services rather than being a simple, off-the-shelf capability
- **Cost considerations** — high-resolution imagery, particularly for frequent or historical multi-date analysis across many facilities, can represent a meaningful cost factor, though costs and accessibility have generally been decreasing as the underlying technology and commercial platform market matures

[Inference] The cost and accessibility of satellite imagery and geospatial analysis capability has likely continued to improve as commercial satellite constellations and analytical platforms have expanded, though specific current pricing and capability details should be verified against current commercial provider offerings rather than assumed from general technology trend expectations.

### Integration with Broader Mapping and Verification Program

**Key Points**

- Satellite/geospatial verification functions most effectively as a complementary layer alongside disclosure-based and transactional data sources, providing independent cross-check value rather than serving as a comprehensive standalone mapping method
- Particularly valuable for verifying the highest-priority, highest-regulatory-exposure facilities identified through the prioritization framework discussed earlier in this chapter, where verification confidence justifies the specialized analytical investment
- Discrepancies identified through geospatial verification (e.g., a disclosed facility not visually confirmed, or land-use inconsistent with claimed practices) should trigger direct follow-up investigation or audit rather than being treated as conclusive on their own, given the interpretive limitations noted above

### Program Design Considerations

**Key Points**

- Deploy geospatial verification selectively for high-priority, high-regulatory-exposure segments (particularly land-use/deforestation-relevant commodities) rather than assuming uniform application across the entire mapped supply base is necessary or cost-effective
- Treat geospatial findings as one input requiring integration with other verification methods, since remote sensing confirms physical/land-use facts but cannot substitute for disclosure-based or audit-based verification of operational practices
- Build technical analytical capability or commercial platform partnerships deliberately, given the specialized expertise this data source category typically requires relative to more straightforward survey or transactional data analysis
- Stay current on evolving regulatory geolocation requirements (particularly for deforestation-linked commodities), since this is an area of active and evolving regulatory development affecting required verification methodology

### Common Pitfalls

- **Overextending scope of verifiable conclusions** — treating satellite confirmation of facility existence as verification of broader compliance claims (labor practices, quality systems) that remote sensing cannot actually assess
- **Underestimating interpretive uncertainty** — treating ambiguous or lower-resolution imagery findings as definitive conclusions rather than appropriately caveated indicators warranting further investigation
- **No baseline coordinate accuracy verification** — proceeding with geospatial analysis based on unverified or approximate disclosed coordinates, undermining the reliability of subsequent imagery-based conclusions
- **Standalone reliance for compliance determinations** — using geospatial data as the sole basis for regulatory compliance conclusions without appropriate integration with other verification methods and, where warranted, direct engagement
- **Static one-time verification** — treating a single point-in-time geospatial verification as permanently valid without periodic re-verification, particularly relevant for land-use monitoring where conditions can change over time

### Related Topics

- Managing Non Cooperative or Opaque Sub Tiers
- Purposes and Use Cases of Supply Chain Mapping
- Trade, Customs, and Bill of Lading Data
- Mapping Scope, Depth, and Product Prioritization
- Sub Tier Audit and Assessment Programs
- Legal Limits: Privity of Contract and Liability Exposure
- Scope 3 Emissions Accounting and Supply Chain Sustainability