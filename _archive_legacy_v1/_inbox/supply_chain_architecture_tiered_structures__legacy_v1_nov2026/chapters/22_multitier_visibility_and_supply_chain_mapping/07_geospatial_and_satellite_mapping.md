## Geospatial and Satellite Mapping


### Overview

**Multitier visibility** is the ability to see beyond direct (Tier-1) suppliers into the suppliers of suppliers (Tier-2, Tier-3, ..., Tier-N), including raw-material origins. **Supply chain mapping** is the practice of building a structured model (nodes, edges, attributes) of those relationships.

Geospatial and satellite mapping adds a physical dimension to that model. Every node (a farm plot, mine, mill, factory, warehouse, port) and every edge (a road, rail line, sea lane, air route) is anchored to real coordinates and verified or enriched with Earth observation (EO) data. This anchoring provides:

- **Entity disambiguation:** two suppliers with similar names are different entities if their coordinates are kilometers apart.
- **Independent verification:** a supplier's declared facility or plot can be checked against imagery rather than relying only on self-reported data.
- **Risk overlay:** hazards (flood, wildfire, drought, earthquake, conflict, deforestation, protected areas) are spatial layers that can be intersected with node locations.
- **Concentration detection:** apparently independent suppliers may share one industrial park, floodplain, port or power grid.
- **Regulatory evidence:** some regimes, notably the EU Deforestation Regulation, require plot-level geolocation.

**Key Points**

- Geospatial mapping is a data-engineering discipline (coordinates, projections, geometries, indexes) combined with a remote-sensing discipline (imagery, indices, change detection).
- Satellite data usually validates and extends a supply network graph. It rarely discovers it from nothing, because imagery shows *what is on the ground*, not *who owns it or who buys from it*.
- Every geolocation should carry a method, a confidence level and a timestamp, not just a coordinate pair.
- Behavior of specific tools, APIs and datasets described here may vary by version, provider and region.

---

### Foundational Concepts

#### Coordinate Reference Systems and Geometry

| Concept | Description | Supply Chain Relevance |
| --- | --- | --- |
| WGS 84 (EPSG:4326) | Geographic latitude/longitude in degrees, the default for GPS, GeoJSON and most APIs | Storage and exchange format for node coordinates |
| Web Mercator (EPSG:3857) | Projected system used by web map tiles | Display only; it distorts area and distance, so do not use it for measurement |
| UTM zones (e.g., EPSG:32630) | Metric projections for local areas | Accurate plot area and buffer calculations |
| Point | One coordinate pair | Facility, port, warehouse |
| LineString | Ordered coordinate sequence | Route, pipeline, rail line |
| Polygon | Closed ring(s) | Farm plot, mine concession, industrial park, hazard zone |
| Raster | Gridded cells with values | Satellite imagery, elevation, flood depth |
| Vector | Discrete geometries with attributes | Facility locations, boundaries |

**Coordinate precision:** one degree of latitude is roughly 111.3 km, so decimal places translate to ground distance approximately as follows.

| Decimal places | Approximate ground resolution |
| --- | --- |
| 2 | ~1.1 km |
| 4 | ~11 m |
| 5 | ~1.1 m |
| 6 | ~0.11 m |

#### Great-Circle Distance

Distance between two nodes on a sphere uses the haversine formula, where $\varphi$ is latitude, $\lambda$ is longitude (both in radians), and $R \approx 6371\text{ km}$:

$$d = 2R\arcsin\left(\sqrt{\sin^2\left(\frac{\varphi_2-\varphi_1}{2}\right)+\cos\varphi_1\cos\varphi_2\sin^2\left(\frac{\lambda_2-\lambda_1}{2}\right)}\right)$$

For survey-grade work, ellipsoidal (geodesic) calculations such as Vincenty or Karney algorithms are more accurate than the spherical approximation.

#### Satellite Sensor Dimensions

Four resolution types govern whether a sensor is suitable for a supply chain question:

- **Spatial resolution:** ground size of one pixel.
- **Temporal resolution:** revisit interval.
- **Spectral resolution:** number and width of wavelength bands.
- **Radiometric resolution:** sensitivity to brightness differences.

#### Common Data Sources

Values are approximate and vary by product and processing level.

| Source | Type | Typical Resolution | Typical Revisit | Access |
| --- | --- | --- | --- | --- |
| Sentinel-2 | Optical multispectral | 10 m (visible/NIR), 20 m (SWIR) | ~5 days (constellation) | Free |
| Landsat 8/9 | Optical and thermal | 30 m multispectral | ~8 days (combined) | Free |
| Sentinel-1 | C-band radar (SAR) | ~5 × 20 m (IW mode) | ~6–12 days | Free |
| VIIRS | Night lights, active fire | ~375–750 m | Daily | Free |
| GEDI | Spaceborne LiDAR (canopy structure) | ~25 m footprints, sparse sampling | Irregular | Free |
| PlanetScope | Optical | ~3 m | Near-daily | Commercial |
| Very-high-resolution optical (e.g., Airbus Pléiades) | Optical | Sub-meter | Tasked on demand | Commercial |
| Commercial SAR (e.g., ICEYE, Capella, Umbra) | Radar | Sub-meter to several meters | Hours to days | Commercial |
| Satellite and terrestrial AIS | Vessel positions | Point reports | Seconds to minutes | Mostly commercial |
| OpenStreetMap | Crowdsourced vector map | Varies | Continuous | Free (ODbL license) |

**Key Points**

- **Optical** imagery is intuitive and supports vegetation indices, but clouds block it. This is a major limitation in humid tropical sourcing regions.
- **SAR** penetrates clouds and works day or night, which makes it valuable for tropical deforestation alerts, ship detection and flood mapping, but it is harder to interpret.
- **Nighttime lights and thermal anomalies** act as proxies for industrial activity, such as furnaces, flares and operating plants.
- **Very-high-resolution (VHR)** imagery is needed to identify buildings, stockpiles, vehicles and small facilities, but it is costly and usually tasked per area.

---

### Geospatial Data Model

#### Node and Edge Geometry by Supply Chain Entity

| Entity | Preferred Geometry | Typical Tier | Notes |
| --- | --- | --- | --- |
| Brand headquarters | Point | Tier 0 | Anchor of the network |
| Assembly plant, factory | Polygon (footprint) or point | Tier 1–2 | Store the footprint where possible |
| Smelter, refinery, mill, gin | Polygon or point | Tier 2–4 | High-priority nodes for due diligence |
| Mine or quarry | Polygon (concession and pit) | Tier 3–N | Concession boundary differs from the physical pit |
| Farm plot | Polygon (point only for small plots, where the applicable rules allow) | Tier N | Plot-level data supports compliance |
| Cooperative or aggregation depot | Point | Tier N−1 | Links plots to processors |
| Port, terminal, airport | Point or polygon | Logistics | Used for dwell time and geofencing |
| Transport lane | LineString | Logistics | Includes mode and transit time |
| Hazard zone | Polygon or raster | Overlay | Flood, fire, seismic, conflict, protected area |

#### Illustrative Spatial Schema

```sql
CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE supply_node (
    node_id        UUID PRIMARY KEY,
    legal_name     TEXT NOT NULL,
    node_type      TEXT NOT NULL,          -- plot, mill, factory, port, ...
    tier           SMALLINT NOT NULL CHECK (tier >= 0),
    geom           geometry(Geometry, 4326),
    geo_method     TEXT,                   -- gps_survey, geocoded_address, satellite_digitized, supplier_declared
    geo_confidence NUMERIC(3,2) CHECK (geo_confidence BETWEEN 0 AND 1),
    verified_at    TIMESTAMPTZ,
    source_ref     TEXT
);

CREATE TABLE supply_edge (
    parent_id UUID REFERENCES supply_node(node_id),  -- buyer
    child_id  UUID REFERENCES supply_node(node_id),  -- supplier
    material  TEXT,
    PRIMARY KEY (parent_id, child_id, material)
);

CREATE TABLE hazard_zone (
    hazard_id   SERIAL PRIMARY KEY,
    hazard_type TEXT NOT NULL,             -- flood_100yr, protected_area, forest_loss_2021_2025
    geom        geometry(MultiPolygon, 4326),
    source      TEXT,
    valid_from  DATE,
    valid_to    DATE
);

CREATE INDEX supply_node_geom_gix ON supply_node USING GIST (geom);
CREATE INDEX hazard_zone_geom_gix ON hazard_zone USING GIST (geom);
```

#### Interchange Format: GeoJSON Plot Example

GeoJSON uses `[longitude, latitude]` order. Swapping the order is one of the most common data-quality errors in supplier-submitted files. Values below are illustrative.

```json
{
  "type": "Feature",
  "properties": {
    "plot_id": "CI-PLOT-000123",
    "commodity": "cocoa",
    "country": "CI",
    "production_year": 2025,
    "supplier_ref": "COOP-0042",
    "geo_method": "gps_walk_polygon"
  },
  "geometry": {
    "type": "Polygon",
    "coordinates": [[
      [-5.123456, 6.812345],
      [-5.121956, 6.812345],
      [-5.121956, 6.813845],
      [-5.123456, 6.813845],
      [-5.123456, 6.812345]
    ]]
  }
}
```

---

### Mapping Workflow

A typical pipeline moves from declared data to verified, monitored geolocation.

```mermaid
flowchart LR
    A["Disclosed supplier lists, POs, customs and shipping records"] --> B["Address cleaning and geocoding"]
    B --> C["Entity resolution and tier assignment"]
    C --> D["Satellite validation and change detection"]
    D --> E["Hazard and risk overlays"]
    E --> F["Monitoring, alerts and mitigation workflow"]
    F -->|"Corrections and new findings"| B
    D -->|"Unmatched facilities discovered"| C
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 450" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Geolocated Multitier Supply Network (svg_diagram)</title>
<rect x="0" y="0" width="860" height="450" fill="#f5f7fa" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Geolocated Multitier Supply Network (svg_diagram)</text>
<rect x="545" y="335" width="255" height="90" rx="14" fill="#ef4444" fill-opacity="0.18" stroke="#dc2626" stroke-dasharray="6 4" />
<text x="560" y="355" font-family="Arial, sans-serif" font-size="12" fill="#991b1b">Flood hazard zone (overlay)</text>
<rect x="560" y="44" width="150" height="30" rx="6" fill="#0ea5e9" />
<text x="635" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Satellite / EO layer</text>
<line x1="580" y1="74" x2="430" y2="134" stroke="#0ea5e9" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="610" y1="74" x2="590" y2="172" stroke="#0ea5e9" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="680" y1="74" x2="760" y2="132" stroke="#0ea5e9" stroke-width="1.5" stroke-dasharray="5 4" />
<g font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#374151" text-anchor="middle">
<text x="90" y="108">Tier 0</text>
<text x="250" y="108">Tier 1</text>
<text x="420" y="108">Tier 2</text>
<text x="590" y="108">Tier 3</text>
<text x="760" y="108">Tier N (plots)</text>
</g>
<g stroke="#6b7280" stroke-width="1.8" fill="none">
<line x1="90" y1="250" x2="250" y2="190" />
<line x1="90" y1="250" x2="250" y2="310" />
<line x1="250" y1="190" x2="420" y2="150" />
<line x1="250" y1="190" x2="420" y2="250" />
<line x1="250" y1="310" x2="420" y2="250" />
<line x1="250" y1="310" x2="420" y2="350" />
<line x1="420" y1="150" x2="590" y2="190" />
<line x1="420" y1="250" x2="590" y2="190" />
<line x1="420" y1="250" x2="590" y2="290" />
<line x1="420" y1="350" x2="590" y2="370" />
<line x1="590" y1="190" x2="760" y2="150" />
<line x1="590" y1="190" x2="760" y2="230" />
<line x1="590" y1="290" x2="760" y2="310" />
<line x1="590" y1="370" x2="760" y2="390" />
</g>
<circle cx="90" cy="250" r="16" fill="#111827" stroke="#ffffff" stroke-width="2" />
<g fill="#2563eb" stroke="#ffffff" stroke-width="2">
<circle cx="250" cy="190" r="14" />
<circle cx="250" cy="310" r="14" />
<circle cx="420" cy="150" r="14" />
<circle cx="420" cy="250" r="14" />
<circle cx="420" cy="350" r="14" />
<circle cx="590" cy="190" r="14" />
<circle cx="590" cy="290" r="14" />
<circle cx="590" cy="370" r="14" />
</g>
<g fill="#16a34a" stroke="#ffffff" stroke-width="2">
<circle cx="760" cy="150" r="12" />
<circle cx="760" cy="230" r="12" />
<circle cx="760" cy="310" r="12" />
<circle cx="760" cy="390" r="12" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#1f2937" text-anchor="middle">
<text x="90" y="282">Brand HQ</text>
<text x="250" y="218">Factory A</text>
<text x="250" y="338">Factory B</text>
<text x="420" y="178">Processor</text>
<text x="420" y="278">Trader</text>
<text x="420" y="378">Export hub</text>
<text x="590" y="218">Collector</text>
<text x="590" y="318">Co-op</text>
<text x="590" y="398">Depot</text>
<text x="760" y="176">Plot</text>
<text x="760" y="256">Plot</text>
<text x="760" y="336">Plot</text>
<text x="760" y="416">Plot</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#1f2937">
<circle cx="30" cy="405" r="6" fill="#2563eb" />
<text x="42" y="409">Facility node</text>
<circle cx="140" cy="405" r="6" fill="#16a34a" />
<text x="152" y="409">Plot</text>
<line x1="200" y1="405" x2="232" y2="405" stroke="#0ea5e9" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="238" y="409">EO validation</text>
<rect x="330" y="399" width="14" height="12" fill="#ef4444" fill-opacity="0.3" stroke="#dc2626" />
<text x="350" y="409">Hazard overlay</text>
</g>
</svg>

#### Stage 1: Seed Data Collection

Starting inputs include supplier master data in ERP systems, purchase orders, bills of lading, customs declarations, certification registries (e.g., commodity roundtables), supplier questionnaires, and commercial supply chain intelligence feeds.

#### Stage 2: Geocoding

Geocoding converts an address or place name into coordinates. Quality varies by match level:

| Match Level | Typical Accuracy | Use |
| --- | --- | --- |
| Rooftop or parcel | Meters | Facility-level validation |
| Street interpolation | Tens of meters | Acceptable for most facilities |
| Postal code centroid | Hundreds of meters to kilometers | Screening only |
| Locality or city centroid | Kilometers | Not sufficient for site-level risk |
| Country or region centroid | Tens to hundreds of kilometers | Placeholder; flag as low-confidence |

Always store the match level. A city-centroid geocode must never be treated as a verified site location. Bulk geocoding with public services (e.g., the OpenStreetMap Nominatim public instance) is typically restricted by their usage policies, so use a licensed geocoder or self-hosted instance for large volumes.

#### Stage 3: Entity Resolution

Entity resolution matches records that refer to the same physical site despite spelling, language or ownership differences. Useful signals are normalized name similarity, address tokens, coordinate proximity (e.g., within 100 m), shared identifiers (tax ID, DUNS, LEI), and footprint overlap.

A simple rule: if two candidate records are within a distance threshold *and* share name or address similarity above a threshold, merge them. Otherwise, queue the pair for review. Thresholds require calibration against labeled data.

#### Stage 4: Satellite Validation

Imagery confirms that a declared site exists and is operating, and that its footprint matches the declaration. Typical checks:

- Is there a building, plot or industrial footprint at the coordinates?
- Does the footprint size match the declared capacity?
- Are there activity signals (vehicles, stockpiles, smoke, night lights, thermal anomalies)?
- Has the land changed (clearing, construction, flooding)?

#### Stage 5: Risk Overlay

Intersect node geometry with hazard layers. Each result should record the hazard dataset, version and date.

#### Stage 6: Monitoring

Subscribe to alerts (fire, forest loss, flood extents, vessel behavior) and re-run intersection logic when new data arrive.

---

### Spatial Analysis Techniques

#### Core Operations

| Operation | Question Answered | Example |
| --- | --- | --- |
| Point-in-polygon | Is the node inside a zone? | Is the factory in a 100-year floodplain? |
| Intersection and overlap | Does a plot overlap a protected area or forest loss? | Plot vs. forest-loss polygons after a cut-off date |
| Buffer | What lies within distance *d*? | All suppliers within 50 km of a port |
| Nearest neighbor | Which hub is closest? | Nearest port or airport per node |
| Spatial join | Attach attributes from one layer to another | Attach regional risk scores to nodes |
| Clustering (e.g., DBSCAN) | Where do nodes concentrate? | Supplier clusters in one industrial zone |
| Network routing | Travel time or path | Road or sea lane transit time |
| Isochrone | Reachable area in a given time | Supplier catchment within 4 hours |

#### Illustrative Risk Exposure Score

A node's exposure to hazard type $h$ can be modeled as follows, where $H_h(g_n)$ is hazard intensity at the node's geometry $g_n$, $V_n$ is node vulnerability (e.g., elevation, building resilience, backup capacity), and $I_n$ is node criticality (e.g., share of spend or single-source status). This is an illustrative design pattern, not a standardized formula.

$$E_n = \sum_{h} H_h(g_n)\cdot V_n \cdot I_n$$

Upstream risk can be propagated to a downstream node $i$ by combining the weighted probabilities $p_j$ of its upstream suppliers $j$, with $w_{ji}$ the dependency weight. This assumes independent events, which is often unrealistic for shared-hazard clusters.

$$R_i = 1 - \prod_{j\in \text{upstream}(i)}\left(1 - p_j\,w_{ji}\right)$$

#### PostGIS Query Examples

```sql
-- 1. Nodes located inside a flood hazard zone
SELECT n.node_id, n.legal_name, n.tier, h.hazard_type
FROM supply_node n
JOIN hazard_zone h
  ON ST_Intersects(n.geom, h.geom)
WHERE h.hazard_type = 'flood_100yr';

-- 2. Nearest port for each node, with true geodesic distance in km
SELECT n.node_id,
       p.node_id AS nearest_port,
       ST_Distance(n.geom::geography, p.geom::geography) / 1000 AS km
FROM supply_node n
CROSS JOIN LATERAL (
    SELECT node_id, geom
    FROM supply_node
    WHERE node_type = 'port'
    ORDER BY geom <-> n.geom
    LIMIT 1
) p
WHERE n.node_type <> 'port';

-- 3. Trace hazard-exposed deep-tier nodes back to the Tier-1 suppliers they feed
WITH RECURSIVE exposed AS (
    SELECT n.node_id
    FROM supply_node n
    JOIN hazard_zone h ON ST_Intersects(n.geom, h.geom)
    WHERE h.hazard_type = 'flood_100yr' AND n.tier >= 2
),
downstream AS (
    SELECT e.parent_id, e.child_id, 1 AS depth
    FROM supply_edge e
    JOIN exposed x ON x.node_id = e.child_id
    UNION ALL
    SELECT e.parent_id, e.child_id, d.depth + 1
    FROM supply_edge e
    JOIN downstream d ON e.child_id = d.parent_id
)
SELECT DISTINCT n.node_id, n.legal_name
FROM downstream d
JOIN supply_node n ON n.node_id = d.parent_id
WHERE n.tier = 1;
```

The nearest-neighbor ordering (`<->`) uses planar distance on the stored coordinates, so it is an approximation. Distances are then recomputed on the `geography` type. Execution plans and performance vary by data volume and PostGIS version.

---

### Satellite Imagery Analytics

#### Spectral Indices

Spectral indices combine bands to highlight surface properties. For Sentinel-2, the near-infrared band is B8, red is B4, green is B3, and shortwave infrared bands are B11 and B12.

$$NDVI = \frac{NIR - Red}{NIR + Red}$$



$$NDWI = \frac{Green - NIR}{Green + NIR}$$



$$NBR = \frac{NIR - SWIR_2}{NIR + SWIR_2}$$

| Index | Detects | Supply Chain Use |
| --- | --- | --- |
| NDVI | Vegetation vigor and cover | Crop and forest monitoring; clearing detection |
| NDWI | Surface water | Flood extent; reservoir and irrigation monitoring |
| NBR | Burn severity | Fire scars after clearing or wildfires |
| NDBI (built-up) | Built-up and bare surfaces | Facility and urban expansion |

#### Change Detection

The simplest approach compares an index before and after a reference date:

$$\Delta NDVI = NDVI_{post} - NDVI_{pre}$$

Flag a pixel or plot when $\Delta NDVI$ falls below a negative threshold (for example, a drop of 0.2 or more) **[Inference: threshold values are crop-, season- and region-dependent and must be calibrated against labeled examples]**. More robust approaches use time-series methods that model seasonality and detect breaks, and radar-based alert systems that work through cloud cover.

Established deforestation-related datasets and alert systems include the Hansen/University of Maryland Global Forest Change dataset, GLAD alerts (optical), RADD alerts (radar, humid tropics), and the JRC Global Forest Cover map for 2020. These products have different resolutions, thresholds and definitions of "forest," so a plot flagged in one dataset may not be flagged in another. Treat them as screening evidence, not legal proof.

#### Example: Sentinel-2 NDVI Time Series via STAC

This example uses open-source Python libraries and a public STAC (SpatioTemporal Asset Catalog) endpoint. Asset names, scaling and offsets depend on the catalog and processing baseline, so verify against the item metadata for your version.

```python
from pystac_client import Client
from odc.stac import load

catalog = Client.open("https://earth-search.aws.element84.com/v1")

# Bounding box around a plot: [min_lon, min_lat, max_lon, max_lat]
bbox = [-5.1250, 6.8110, -5.1200, 6.8150]

search = catalog.search(
    collections=["sentinel-2-l2a"],
    bbox=bbox,
    datetime="2025-01-01/2025-12-31",
    query={"eo:cloud_cover": {"lt": 30}},
)
items = list(search.items())

ds = load(
    items,
    bands=["red", "nir", "scl"],
    bbox=bbox,
    resolution=10,
    groupby="solar_day",
    chunks={},
)

# Keep vegetation (4), not-vegetated (5) and water (6) pixels; drop clouds and shadows
valid = ds.scl.isin([4, 5, 6])
red = ds.red.where(valid).astype("float32")
nir = ds.nir.where(valid).astype("float32")

ndvi = (nir - red) / (nir + red)
series = ndvi.mean(dim=["x", "y"]).compute()
print(series.to_series().dropna())
```

**Output** (illustrative form only; actual values depend on location, season and processing)

```text
time
2025-01-12    0.71
2025-02-06    0.69
2025-03-03    0.66
...
2025-10-19    0.18
```

A sustained drop such as the final value would trigger review. It could indicate clearing, harvest, seasonal dormancy, or cloud-masking artifacts, so it needs analyst confirmation.

#### Object and Activity Detection

| Target | Method | Notes |
| --- | --- | --- |
| Buildings, industrial footprints | Semantic segmentation (e.g., U-Net family) on VHR or 10 m imagery | Training data and region transfer strongly affect accuracy |
| Storage tanks, stockpiles, container yards | Object detection (e.g., YOLO or Faster R-CNN families) on VHR | Stockpile volume needs stereo or LiDAR-based estimates |
| Vessels at sea | SAR ship detection and AIS matching | Vessels without AIS signals ("dark") are candidates for further review |
| Active furnaces, flares, fires | Thermal and fire products (e.g., VIIRS) | Heat signatures are indirect activity proxies |
| Operating status | Night lights, vehicle counts, smoke plumes | Weak individually; stronger when combined |
| Artisanal or illegal mining | Change detection on bare ground and water turbidity | Often needs VHR confirmation |

General-purpose geospatial foundation models (pretrained on large EO archives, such as IBM/NASA Prithvi or the Clay model) are increasingly used as feature extractors, but their performance on a specific supply chain task should be benchmarked before use **[Inference: reported gains are task-specific and not guaranteed]**.

---

### Logistics and Transit Mapping

Geospatial data also traces the flow of goods between nodes.

- **Maritime:** AIS transponder data gives vessel position, speed and destination. Satellite AIS fills coverage gaps beyond coastal receivers. Port calls, anchorage dwell time and ship-to-ship transfer patterns are derived from the track.
- **Air and land:** ADS-B, GPS and telematics from carriers provide positions; rail operators may provide wagon-level tracking.
- **Geofences:** polygons around ports, borders, depots and facilities trigger entry and exit events, from which dwell time and lead-time metrics are computed.

AIS data is subject to spoofing, gaps and manipulation, so treat vessel identity and position as probabilistic evidence and cross-check with SAR where stakes are high.

```python
from shapely.geometry import Point, Polygon

port_geofence = Polygon([
    (103.80, 1.26), (103.86, 1.26), (103.86, 1.30), (103.80, 1.30)
])  # illustrative bounding area (lon, lat)

def in_port(lon: float, lat: float) -> bool:
    return port_geofence.contains(Point(lon, lat))

positions = [(103.82, 1.28), (104.20, 1.40)]
print([in_port(lon, lat) for lon, lat in positions])  # [True, False]
```

**Output**

```text
[True, False]
```

---

### Discovering Deep-Tier Nodes

Imagery cannot name a supplier's supplier. It can, however, reveal *candidate* upstream sites and constrain *plausible* sourcing areas. Common techniques:

1. **Catalog matching:** compare detected facilities against curated registries (e.g., mill lists, smelter and refiner lists, energy and mining infrastructure trackers, OpenStreetMap features) to name candidate sites.
2. **Customs and shipping linkage:** connect bills of lading and customs records to port-of-loading geographies, then to inland catchments.
3. **Catchment modeling:** estimate the area from which a processor plausibly sources, using road network travel time, perishability limits and observed land use. Catchment radii are commodity- and region-specific **[Inference: no universal radius applies]**.
4. **Probabilistic assignment:** where a plot's buyer is unknown, assign probabilities across nearby aggregators or mills and carry that uncertainty forward rather than forcing a single answer.
5. **Supplier-declared plus verified:** require suppliers to submit plot or site coordinates, then verify them with imagery and field audits.

| Commodity Group | Key Geospatial Objects | Typical Satellite Signals |
| --- | --- | --- |
| Agricultural (cocoa, coffee, palm, soy, rubber) | Plots, mills, cooperatives, depots | Canopy loss, land-cover change, fire |
| Wood and paper | Concessions, sawmills, log yards | Canopy loss, road networks, log stockpiles |
| Metals and minerals | Mines, tailings, smelters, refineries | Pit expansion, tailings, thermal signatures, water turbidity |
| Textiles and apparel | Gins, spinning mills, factories | Built-up footprint, activity proxies |
| Electronics | Fabs, assembly and test sites, industrial parks | Facility construction, power and heat signals |
| Seafood | Vessels, ports, processing plants | AIS, SAR ship detection |
| Automotive | Tiered component plants, logistics hubs | Flood and seismic exposure at clusters |

---

### Regulatory Drivers

Several regimes make geolocation a compliance requirement. The most operationally demanding example is the EU Deforestation Regulation (EUDR, Regulation (EU) 2023/1115). The following reflects sources reviewed in November 2026. Regulatory dates and scope have changed more than once, so verify against the Official Journal and current Commission guidance.

- Regulation (EU) 2025/2650 sets the application date at 30 December 2026 for large and medium operators and traders, with micro and small enterprises following on 30 June 2027. [coolset](https://www.coolset.com/academy/eudr-compliance-roadmap-a-phased-plan-from-july-to-december-2026)
- Geolocation is required for all plots of land, with polygon geolocation required for plots over four hectares for commodities other than cattle. [coolset](https://www.coolset.com/academy/eu-deforestation-regulation)
- Plot geolocation is expressed as latitude and longitude with at least six decimal digits. [greensutra](https://greensutra.in/news/eudr-explained-2026/)
- The relevant deforestation cut-off date is 31 December 2020; a May 2026 simplification package kept the 30 December 2026 application date and no third postponement was planned. [gerlach-customs](https://gerlach-customs.com/?p=144897)
- Information is collected per product and per batch rather than per supplier, including description, HS code, quantity, plot geolocation, country of production and production date. [dcycle](https://dcycle.io/eudr/)

The seven regulated commodity groups are cattle, cocoa, coffee, oil palm, rubber, soya and wood, plus derived products. Other regimes also rely on origin and location evidence, such as forced-labor import enforcement in the United States and supply chain due diligence laws in Germany and other jurisdictions. Their scope and status change over time, so confirm current requirements before building compliance logic.

#### Example: Plot Validation Logic

The following validates supplier-submitted plots against typical geolocation rules (valid geometry, coordinate range, six-decimal precision, polygon for plots above four hectares).

```python
from shapely.geometry import shape
from shapely.validation import explain_validity
from pyproj import Geod

geod = Geod(ellps="WGS84")
HECTARE_M2 = 10_000.0

def decimals(x: float) -> int:
    s = f"{x:.10f}".rstrip("0")
    return len(s.split(".")[1]) if "." in s else 0

def validate_plot(feature: dict) -> dict:
    geom = shape(feature["geometry"])
    issues = []

    if not geom.is_valid:
        issues.append(f"invalid geometry: {explain_validity(geom)}")

    if geom.geom_type == "Point":
        coords = [(geom.x, geom.y)]
        area_ha = None
    elif geom.geom_type == "Polygon":
        coords = list(geom.exterior.coords)
        area_ha = abs(geod.geometry_area_perimeter(geom)[0]) / HECTARE_M2
    else:
        return {"ok": False, "issues": [f"unsupported geometry: {geom.geom_type}"]}

    for lon, lat in coords:
        if not (-180 <= lon <= 180 and -90 <= lat <= 90):
            issues.append("coordinate out of range (possible lat/lon swap)")
            break
        if min(decimals(lon), decimals(lat)) < 6:
            issues.append("fewer than 6 decimal places")
            break

    if geom.geom_type == "Point":
        issues.append("point geometry: confirm plot is within the point-eligible size rule")
    elif area_ha is not None and area_ha > 4 and geom.geom_type != "Polygon":
        issues.append("plot over 4 ha requires polygon")

    return {"ok": not issues, "area_ha": area_ha, "issues": issues}
```

Additional checks belong in the data pipeline: overlap between plots submitted by different suppliers, overlap with protected areas, plot location versus declared country, and intersection with post-cut-off forest-loss polygons. Whether a Point geometry is acceptable depends on the applicable legal text, so confirm the current rule.

---

### Reference Architecture

| Layer | Components | Purpose |
| --- | --- | --- |
| Ingestion | ERP and supplier portals, file upload, APIs, STAC catalogs, AIS feeds | Bring in node data, imagery and tracks |
| Storage | PostGIS or similar (vectors), Cloud-Optimized GeoTIFF and Zarr (rasters), GeoParquet (large tables), object storage | Efficient spatial storage |
| Catalog | STAC | Discoverable, versioned imagery and derived products |
| Processing | Python (GeoPandas, Rasterio, xarray), Dask or Apache Sedona, Google Earth Engine or similar cloud platforms | Indices, change detection, spatial joins |
| ML | Segmentation and detection models; experiment tracking | Facility, activity and land-cover detection |
| Graph layer | Graph database or relational edge tables | Multitier relationships plus spatial attributes |
| Serving | Vector tiles, tile servers for rasters, REST or GraphQL APIs | Map interfaces and integration |
| Visualization | QGIS, MapLibre GL JS, deck.gl, Kepler.gl, BI tools | Analyst and executive views |
| Alerting | Event rules on hazard and change layers | Notify and open tasks |
| Governance | Access control, lineage, licensing records | Auditability and data-sharing compliance |

**Key Points**

- Keep **raw imagery**, **derived products** and **human decisions** separate and versioned so an audit can reproduce any conclusion.
- Store geometry in WGS 84 and compute areas and buffers in a suitable local projection or on a geodesic basis.
- Preserve provenance: source, method, date, analyst and confidence for every coordinate.

---

### Data Quality and Uncertainty

#### Quality Dimensions

- **Positional accuracy:** consumer GPS typically has errors of a few meters under open sky; geocoding errors can be much larger.
- **Thematic accuracy:** classification errors in land cover or detected objects.
- **Temporal currency:** imagery may be days to years old, and a site may have changed.
- **Completeness:** the map covers only known nodes; unseen sub-tier nodes are absent, not safe.
- **Consistency:** datum, CRS and axis-order errors.

#### Illustrative Node Confidence Score

A weighted score helps prioritize which nodes need field verification, where $q_{geo}$ is location precision, $q_{ver}$ is independent verification strength, $q_{rec}$ is recency, and the weights satisfy $\alpha+\beta+\gamma=1$. The weights are a policy choice, not a standard.

$$C_n = \alpha\,q_{geo} + \beta\,q_{ver} + \gamma\,q_{rec}$$

#### Coverage Metrics

$$\text{Coverage}_t = \frac{N_t^{\text{geolocated}}}{N_t}$$

where $N_t$ is the number of known nodes at tier $t$. Reporting coverage by tier shows how visibility typically degrades with depth.

| KPI | Definition |
| --- | --- |
| Geolocation coverage by tier | Share of known nodes with coordinates, reported per tier |
| Verified coverage | Share of geolocated nodes confirmed by imagery or audit |
| Mean positional error | Average distance between declared and verified location |
| Polygon coverage | Share of plots supplied as polygons where required |
| Detection latency | Time from a ground event (clearing, flood) to an alert |
| Alert-to-action time | Time from alert to a documented decision |

#### Common Pitfalls

1. **Latitude/longitude swapped,** which places a Brazilian farm in the ocean off Somalia.
2. **City-centroid geocodes treated as site locations,** which makes all suppliers in a city appear co-located.
3. **Clouds and seasonality misread as change.** Dry-season dips in NDVI are not necessarily clearing.
4. **Resolution mismatch.** 10 m pixels cannot reliably resolve very small plots or small structures.
5. **Dataset definition mismatch.** "Forest" and "deforestation" differ across datasets and legal texts.
6. **Single-source reliance.** One hazard or alert dataset can miss events; use several where possible.
7. **Map staleness.** Facilities open, close and move; schedule re-verification.
8. **Over-reading imagery.** A building footprint is not proof of ownership, production volume or a buyer relationship.

#### Governance, Privacy and Licensing

- Supplier coordinates and facility data are often commercially sensitive. Define who can see which tiers and at what precision.
- Smallholder plot data can be personal or community data under some privacy and data-protection regimes. Review consent and data-protection obligations.
- Imagery licenses may restrict redistribution and derivative products. Confirm terms for each provider.
- Retain evidence trails. Regulators and auditors may ask how a coordinate was obtained and verified.

---

### Worked Example: Cocoa Supply Chain Verification

**Example**

A chocolate manufacturer (Tier 0) sources through the following chain.

| Tier | Entity | Location Evidence |
| --- | --- | --- |
| 0 | Brand | HQ coordinates (survey) |
| 1 | Chocolate factory (Europe) | Rooftop geocode, imagery confirms plant |
| 2 | Cocoa processor and exporter (port city, West Africa) | Geocoded address plus VHR confirmation |
| 3 | Aggregation depot / cooperative | GPS point supplied by cooperative |
| 4 | 640 farm plots | GPS walk polygons supplied by cooperative |

Steps:

1. **Ingest** the 640 plot polygons as GeoJSON.
2. **Validate** each with the plot-validation logic: geometry validity, coordinate precision, polygon where required, area computation.
3. **Overlay** plots against forest-loss polygons dated after the cut-off and against protected-area boundaries (spatial intersection).
4. **Verify** plots with imagery: compute NDVI time series, confirm tree-crop signatures, and check for clearing near plot edges.
5. **Triage** flagged plots: review with VHR imagery, request supplier explanation, schedule field audit.
6. **Link** each verified plot to the cooperative and processor through the supply edge table, so that a batch can be traced to its plots.
7. **Monitor** with alert subscriptions and re-run overlays when new forest-loss data publish.

**Output** (illustrative summary; numbers are invented for demonstration)

| Check | Plots | Result |
| --- | --- | --- |
| Passed geometry and precision validation | 618 | OK |
| Failed validation (swap, precision, invalid ring) | 22 | Returned to supplier |
| Overlap with post-cut-off forest loss | 9 | Escalated for review |
| Overlap with protected area | 3 | Escalated, shipment held pending review |
| Cleared after imagery review | 6 of 12 flagged | Documented and released |
| Remaining open | 6 | Field audit scheduled |

The result is a documented, per-batch evidence trail instead of a supplier-level assertion. The remaining uncertainty (plots with unresolved flags, plots not yet declared) is recorded explicitly.

---

### Maturity Model

| Level | Description | Typical Capability |
| --- | --- | --- |
| 0 | No geospatial data | Supplier names only |
| 1 | Address-level | Geocoded Tier-1 and some Tier-2 sites |
| 2 | Site-level | Verified Tier 1–2 coordinates, basic hazard overlay |
| 3 | Deep-tier and plot-level | Tier-N polygons for priority commodities, imagery validation |
| 4 | Continuous monitoring | Automated alerts, change detection, integrated mitigation workflow |
| 5 | Predictive and shared | Risk forecasting, probabilistic sourcing models, secure multi-party data sharing |

---

### Tooling Summary

| Need | Examples |
| --- | --- |
| Desktop GIS | QGIS |
| Vector processing | GeoPandas, Shapely, PostGIS |
| Raster processing | Rasterio, xarray, GDAL |
| Imagery discovery | STAC clients (pystac-client), odc-stac, stackstac |
| Cloud EO platforms | Google Earth Engine, Microsoft Planetary Computer |
| Scalable spatial SQL | Apache Sedona, DuckDB spatial, BigQuery GIS |
| Web mapping | MapLibre GL JS, deck.gl, Leaflet |
| Geocoding | Licensed geocoding APIs, self-hosted Nominatim or Pelias |

Availability, licensing and pricing change, so confirm current terms with each provider.

---

**Conclusion**

Geospatial and satellite mapping turns a multitier supply chain from an abstract graph into a physically grounded, verifiable and monitorable system. Accurate coordinates, careful geometry handling and provenance tracking anchor nodes to the real world. Satellite imagery then validates declared sites, detects change and reveals risk concentrations that supplier lists alone cannot show. The approach is limited by what imagery can observe, how current the data are, and the confidence attached to each location. Mature programs therefore treat location as an attribute with a method, a confidence and an expiry date, and combine imagery with documents, audits and supplier engagement.

**Related Topics**

- Multitier supplier discovery and entity resolution methods
- Geocoding quality management and address standardization
- Deforestation-free sourcing due diligence and traceability to plot
- Hazard and climate risk modeling for supply networks
- Vessel tracking, AIS analytics and port performance metrics
- Remote sensing machine learning for facility and land-cover detection
- Supply chain knowledge graphs with spatial attributes
- Blockchain and digital product passports for origin traceability
- Data sharing, privacy and confidentiality in supplier networks
- Field verification and third-party audit integration with EO evidence