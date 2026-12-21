## Routing Engines for Distance and Time Matrices


### Overview

A **routing engine** is software that computes shortest or fastest paths on a road graph and exposes the results through a library or service interface. For location analysis, its most important function is generating **origin-destination (OD) cost matrices**: tables of road distance and travel time between demand points and candidate facilities.

Refresher on the **distance/time matrix**: a table $D \in \mathbb{R}^{m \times n}$ whose entry $d_{ij}$ is the network distance, travel time, or generalized cost $c_d D + c_t T$ from origin $i$ to destination $j$. Discrete location models (p-median, covering, fixed-charge) take this matrix as input, whereas the continuous Center-of-Gravity model works from coordinates and a straight-line or circuity-adjusted distance.

Refresher on the **circuity factor** $\kappa$: the ratio $d_{road}/d_E$ of road distance to straight-line distance, typically above 1, used when no routing engine is available.

A routing engine replaces the circuity approximation with distances computed on an actual network, and can add speed profiles, turn restrictions, vehicle constraints, and traffic effects.

**Key Points**

- Engines fall into three deployment classes: **self-hosted open source**, **commercial hosted APIs**, and **embedded libraries**.
- The choice depends on matrix size, traffic-awareness needs, budget, data licensing, and operational capacity.
- Engine outputs depend on the map data, the vehicle profile, and the time assumption. Two engines can return different values for the same pair.

---

### Core Architecture of a Routing Engine

```mermaid
flowchart LR
    A[Map data: OSM PBF or commercial network] --> B[Import and graph build]
    B --> C[Profile application: speeds, access rules, turn costs]
    C --> D[Preprocessing: CH, MLD, or CRP]
    D --> E[Serving index in RAM or memory-mapped]
    F[Client request: coordinates, profile, options] --> G[Snapping to nearest routable edge]
    G --> H[Matrix algorithm]
    E --> H
    H --> I[Response: durations, distances, unreachable flags]
```

The pipeline has five stages:

1. **Map ingestion.** Road geometry and attributes (road class, speed limit, one-way, surface, access tags, turn restrictions) are read from a source such as an OpenStreetMap extract in `.osm.pbf` format.
2. **Profile application.** A *profile* (car, truck, bike, foot) converts attributes into edge weights: speed per road class, penalties for turns and signals, and forbidden edges. The edge weight is usually travel time, but may be distance or a mixed cost.
3. **Preprocessing.** The graph is transformed into a structure that makes queries fast (Contraction Hierarchies or Multi-Level Dijkstra partitions).
4. **Snapping.** Each input coordinate is matched to the nearest suitable edge, with a possible snap distance.
5. **Matrix computation.** The algorithm fills the $m \times n$ table and returns durations, distances, or both.

---

### Matrix Algorithms Used by Engines

| Algorithm | Idea | Strength | Limitation |
| --- | --- | --- | --- |
| Repeated Dijkstra / A* | One search per origin | Simple, flexible weights | Slow for large matrices |
| Contraction Hierarchies with bucket many-to-many | Upward searches from sources and targets meet at buckets | Very fast static matrices | Weight changes require re-preprocessing |
| Multi-Level Dijkstra (MLD) / Customizable Route Planning | Partitioned graph with precomputed cell boundaries | Fast re-customization when weights change | Slower queries than CH |
| Bidirectional cost matrix | Bidirectional searches with pruning | Handles complex costing | Limited by search-distance thresholds |
| Time-distance matrix (one-to-many) | Forward search from each source until all targets are settled | Efficient for small target sets | Cost grows with search area |

Refresher on **Contraction Hierarchies (CH)**: a preprocessing method that orders nodes by importance and inserts shortcut arcs so a shortest path can be found by searching only upward in the hierarchy from both ends.

The matrix time for CH-based many-to-many is roughly proportional to $(m + n)$ small upward searches plus bucket scanning, which approaches the output size $m \cdot n$ for large matrices. Actual speeds depend on hardware, region, and profile.

---

### Engine Survey

#### OSRM (Open Source Routing Machine)

- **Type:** Self-hosted C++ engine with an HTTP server (`osrm-routed`).
- **Algorithms:** Contraction Hierarchies (CH) and Multi-Level Dijkstra (MLD) pipelines.
- **Matrix interface:** the **Table service**.
- **Data:** OpenStreetMap extracts. Profiles are written in Lua (`car.lua`, `bicycle.lua`, `foot.lua`) and can be customized.
- **Traffic:** There is no built-in live traffic. Speed updates can be applied from a CSV file during contraction (CH) or customization (MLD). Live time-of-day handling requires external orchestration.
- **Server limit:** `--max-table-size` caps the number of coordinates per Table request. The commonly cited default is 100, so large matrices need either a raised limit or client-side tiling.

Build and serve pattern (MLD):

```bash
osrm-extract -p profiles/car.lua region-latest.osm.pbf
osrm-partition region-latest.osrm
osrm-customize region-latest.osrm
osrm-routed --algorithm mld --max-table-size 10000 region-latest.osrm
```

Build and serve pattern (CH):

```bash
osrm-extract -p profiles/car.lua region-latest.osm.pbf
osrm-contract region-latest.osrm
osrm-routed --algorithm ch --max-table-size 10000 region-latest.osrm
```

Table request (sources and destinations are indices into the coordinate list):



```
GET /table/v1/driving/{lon,lat;lon,lat;...}?sources=0;1&destinations=2;3;4&annotations=duration,distance
```

Response fields include `durations` and `distances` as nested arrays (rows = sources), plus `sources` and `destinations` arrays describing snapped locations. Unroutable pairs return `null`. Parameter names and defaults may vary by version, so confirm against the documentation of the installed release.

#### Valhalla

- **Type:** Self-hosted C++ engine with tiled graph data, suited to multi-modal and dynamic costing.
- **Matrix interface:** `POST /sources_to_targets`, taking ordered lists of sources and targets.
- **Matrix shapes:** one-to-many, many-to-one, and many-to-many.
- **Algorithms:** it selects between a **time-distance matrix** algorithm (efficient for small sets) and a **cost matrix** algorithm (bidirectional, better for larger sets), depending on request characteristics.
- **Costing models:** `auto`, `truck`, `bicycle`, `pedestrian`, and others, with per-request costing options (for example avoiding tolls or highways). Multimodal costing is not supported for the matrix service.
- **Service limits:** configurable per costing, including `max_matrix_distance` (meters) and `max_matrix_location_pairs` (source-target pairs). Defaults are documented as varying by costing, so inspect the active configuration.
- **Time awareness:** supports a `date_time` input for historical or predicted speeds when the corresponding data is loaded, with documented limitations for matrix requests compared to single routes.
- **Output formats:** Valhalla JSON (default), OSRM-compatible JSON, and protocol buffer.

Example request body:

```json
{
  "sources": [{"lat": 14.5995, "lon": 120.9842}],
  "targets": [
    {"lat": 14.6760, "lon": 121.0437},
    {"lat": 14.5547, "lon": 121.0244}
  ],
  "costing": "truck",
  "costing_options": {"truck": {"weight": 18.0, "height": 3.8}}
}
```

#### GraphHopper

- **Type:** Java engine under the Apache License, usable as a library or as a standalone server.
- **Strengths:** custom models (JSON-defined rules that modify speed and priority per request), flexible vehicle profiles, isochrones, map matching.
- **Matrix availability:** The hosted **GraphHopper Directions API** includes a dedicated Matrix API. Per GraphHopper's own documentation and forum statements, the open-source server provides routing and related functions but not the Matrix API. Matrix-like workloads in self-hosted deployments are typically built on the Java API's shortest-path-tree or one-to-many functionality, or by repeated routing calls. Check the current release notes, since capabilities change between versions.
- **Hosted pricing:** credit-based tiers, with a free tier limited to non-commercial use (verify current terms).

#### OpenRouteService (ORS)

- **Type:** Open source, Java-based engine built on the GraphHopper codebase lineage, with its own matrix endpoint and extended profiles (heavy goods vehicle with dimensional restrictions, wheelchair, and so on).
- **Use:** available as a public hosted API with quotas, and as a self-hosted Docker deployment.
- [Unverified] Matrix size limits and available metrics depend on the deployment configuration and version.

#### Commercial Hosted APIs

| Service family | Matrix endpoint concept | Billing basis | Traffic-aware |
| --- | --- | --- | --- |
| Google Maps Platform | Routes API **Compute Route Matrix** (successor to the legacy Distance Matrix API) | Per **element** returned, with SKU tiers (Essentials, Pro, Enterprise) depending on features used | Yes, via traffic-aware routing preferences, at higher SKU cost |
| HERE, TomTom, Mapbox, Azure Maps, others | Matrix routing endpoints | Typically per element or per request, tiered | Generally yes, with provider-specific options |

Key facts for the Google example: Compute Route Matrix requests are billed per element, where elements equal origins multiplied by destinations. Requests using traffic-aware modifiers fall in a higher-priced SKU category. Usage limits (maximum origins, destinations, and elements per request, plus per-minute quotas) apply and can be managed in the cloud console. Provider terms also govern whether results may be cached or stored, so verify before building a persistent matrix.

#### Specialized and Research Engines

- **R5 (Conveyal)** and **OpenTripPlanner**: multimodal and transit accessibility matrices.
- **RoutingKit, CH implementations in research code**: algorithm-focused libraries for custom pipelines.
- **pgRouting (PostGIS extension)**: SQL-based routing, useful when the network already resides in a database; `pgr_dijkstraCost` produces cost matrices but is generally slower than CH-based engines for very large matrices.
- **Network analysis libraries** such as OSMnx with NetworkX, or igraph: practical for small-to-medium studies and research, not intended for national-scale matrices.

---

### Comparison Matrix

| Criterion | OSRM | Valhalla | GraphHopper (open source) | OpenRouteService | Commercial API |
| --- | --- | --- | --- | --- | --- |
| Native matrix endpoint | Yes (Table) | Yes (`sources_to_targets`) | Not in open-source server; yes in hosted API | Yes | Yes |
| Typical algorithm | CH or MLD | Time-distance and cost matrix | CH, landmarks, flexible | Engine-specific | Proprietary |
| Profile flexibility | Lua profiles | Costing options per request | Custom models | Profiles and restrictions | Provider options |
| Truck restrictions | Via custom profile | Built-in truck costing | Via custom model | Built-in HGV profile | Usually built in |
| Live traffic | No (external speed updates) | Limited (historical or predicted speeds) | Limited in open source | Limited | Yes |
| Hosting effort | Moderate | Moderate to high | Moderate | Moderate | None |
| Cost model | Infrastructure | Infrastructure | Infrastructure or credits | Infrastructure or quota | Per element or request |
| License | BSD-2-Clause | MIT | Apache 2.0 | GPL-licensed [Unverified: verify current license] | Proprietary terms |

[Inference] Relative speed rankings between engines depend heavily on region size, profile, and hardware, so benchmark on a representative sample before committing to one.

---

### Matrix Inputs and Outputs

**Inputs**

- Coordinates in the engine's expected order (OSRM uses longitude, latitude; many other tools use latitude, longitude).
- A **profile or costing** identifying the vehicle (car, truck with weight and height, bicycle).
- Optional **departure time** for traffic-aware or time-dependent engines.
- Optional **exclusions** (tolls, ferries, motorways) and **route preferences**.
- Optional **snapping parameters** such as search radius, approach side, and road-class filters.

**Outputs**

- Durations (seconds) and distances (meters), possibly both.
- Snapped coordinates and **snap distances**.
- Missing or `null` entries for unroutable pairs.

**Key Points**

- Duration and distance can come from different shortest paths. The fastest route is not necessarily the shortest. Engines that return both generally report the distance *along the fastest path*, so a "distance matrix" from a time-optimized profile is not a shortest-distance matrix. If the model needs minimum distance, use a distance-weighted profile or request that cost explicitly.
- Diagonal entries should be zero, but snapping can create small non-zero values.

---

### Choosing an Engine: Decision Flow

```mermaid
flowchart TD
    A[Need OD matrix for location model] --> B{Need live or predictive traffic?}
    B -->|Yes| C{Budget for per-element fees acceptable?}
    C -->|Yes| D[Commercial matrix API]
    C -->|No| E[Self-host with external speed profiles or time-sliced updates]
    B -->|No| F{Matrix size}
    F -->|Under about 10 thousand elements| G[Public or small hosted API, or any engine]
    F -->|Millions or more elements| H{Frequent weight changes?}
    H -->|No| I[OSRM with CH]
    H -->|Yes| J[OSRM MLD or Valhalla]
    E --> K{Truck restrictions needed?}
    I --> K
    J --> K
    K -->|Yes| L[Valhalla truck costing or custom profile]
    K -->|No| M[Standard car profile]
```

---

### Self-Hosting Considerations

**Hardware**

- Memory is the main constraint: the processed graph is loaded into RAM or memory-mapped. Large regions (continental extracts) can need tens of gigabytes or more [Unverified: exact figures vary by engine, algorithm, and extract].
- Preprocessing (contraction or partitioning) is CPU- and memory-intensive but done once per map and profile.
- Serving scales with cores since requests are independent.

**Data**

- OpenStreetMap data is licensed under the ODbL, which carries attribution and share-alike requirements for derived databases. Review obligations before redistributing derived matrices.
- Use regional extracts that include a **buffer** around the study area so routes that leave the area and return are not artificially blocked.
- Refresh extracts on a schedule; stale maps cause missing roads and wrong restrictions.

**Operations**

- Run engines behind a queue or throttle so batch jobs do not starve interactive queries.
- Version the combination of *map extract date + engine version + profile file hash* and store it with every matrix.
- Monitor error rates for "no route", which often indicate snapping or connectivity problems.

---

### Handling Large Requests

When $m \cdot n$ exceeds server limits, split the job into tiles:

$$N_{req} = \left\lceil \frac{m}{b_r} \right\rceil \cdot \left\lceil \frac{n}{b_c} \right\rceil$$

Refresher on **tiling**: partitioning the matrix into row-block by column-block sub-requests that respect a per-request limit on the number of coordinates or elements.

Python example for an OSRM Table service with tiling and basic retry:

```python
import time
import numpy as np
import requests

BASE = "http://localhost:5000"
MAX_COORDS = 1000          # must be <= server --max-table-size

def table_block(src_pts, dst_pts, profile="driving", retries=3):
    coords = src_pts + dst_pts
    coord_str = ";".join(f"{lon:.6f},{lat:.6f}" for lon, lat in coords)
    sources = ";".join(str(i) for i in range(len(src_pts)))
    dests = ";".join(str(len(src_pts) + j) for j in range(len(dst_pts)))
    url = (f"{BASE}/table/v1/{profile}/{coord_str}"
           f"?sources={sources}&destinations={dests}"
           f"&annotations=duration,distance")
    for attempt in range(retries):
        r = requests.get(url, timeout=120)
        if r.status_code == 200:
            js = r.json()
            return js["durations"], js["distances"]
        time.sleep(2 ** attempt)
    raise RuntimeError(f"Block failed: HTTP {r.status_code}")

def build_matrix(origins, dests, block=400):
    # origins and dests are lists of (lon, lat); block*2 must be <= MAX_COORDS
    m, n = len(origins), len(dests)
    T = np.full((m, n), np.nan, dtype=np.float32)
    D = np.full((m, n), np.nan, dtype=np.float32)
    for i in range(0, m, block):
        for j in range(0, n, block):
            dur, dist = table_block(origins[i:i+block], dests[j:j+block])
            T[i:i+block, j:j+block] = np.array(dur, dtype=np.float32)
            D[i:i+block, j:j+block] = np.array(dist, dtype=np.float32)
    return T, D
```

Notes on the example:

- A single request contains `len(src) + len(dst)` coordinates, so the coordinate cap applies to the **sum**, which is why `block * 2 <= MAX_COORDS`. `null` values convert to `NaN`.
- URL length can become the practical limit for GET requests; large coordinate lists may require POST or a server configured for longer URLs [Unverified: limits vary by server and proxy].
- Persist completed tiles so interrupted jobs can resume.

---

### Accuracy, Calibration, and Bias

Sources of difference between engine output and observed travel:

| Source | Effect | Mitigation |
| --- | --- | --- |
| Free-flow profile speeds | Underestimates time in congestion | Apply time-of-day multipliers or traffic-aware API for finalists |
| Passenger-car profile used for trucks | Underestimates time, ignores restrictions | Use truck costing or custom profile |
| Missing or incorrect map attributes | Wrong routes or speeds | Spot-check, update data, fix tags |
| Snapping to wrong road | Large local error | Use radius limits, road-class filters, snap-distance QC |
| No dwell, loading, or rest time | Underestimates long-haul time | Add fixed service times and hours-of-service rules |
| Toll or ferry behavior | Route and time differ from reality | Set exclusions and model ferry schedules |

**Calibration approach.** Collect a sample of observed trip times $t^{obs}_k$ (from telematics or dispatch records) and compare with engine times $t^{eng}_k$. Fit a correction:

$$t^{obs} = \alpha + \beta \, t^{eng} + \varepsilon$$

and examine the ratio distribution. A systematic $\beta > 1$ indicates the profile is too optimistic. [Inference: a single global correction can hide region- or road-class-specific bias, so stratify the sample where possible.]

**Validation metrics:** mean absolute percentage error (MAPE), median ratio, and the 85th/95th percentile of $t^{obs}/t^{eng}$ for buffering.

---

### Worked Example

**Problem.** A distributor evaluates 40 candidate warehouse sites and 800 customer clusters. The model is a p-median with weights equal to weekly truck trips. Management wants truck travel time, with costs of $c_d = \$1.10$ per km and $c_t = \$35$ per hour.

**Step 1: Matrix size.**

$$800 \times 40 = 32{,}000 \text{ elements}$$

Self-hosted: trivially small. A hosted API at a hypothetical price of $0.005 per element would cost:

$$32{,}000 \times 0.005 = \$160$$

**Step 2: Request plan (self-hosted OSRM, limit of 1,000 coordinates).**

Using blocks of 400 customers by 40 candidates gives 440 coordinates per request:

$$N_{req} = \left\lceil \frac{800}{400} \right\rceil \cdot \left\lceil \frac{40}{40} \right\rceil = 2$$

**Step 3: Generalized cost matrix.** For each pair, with duration $T_{ij}$ in hours and distance $D_{ij}$ in kilometers:

$$C_{ij} = 1.10\, D_{ij} + 35\, T_{ij}$$

For a sample pair with $D_{ij} = 62.4$ km and $T_{ij} = 1.05$ h:

$$C_{ij} = 1.10(62.4) + 35(1.05) = 68.64 + 36.75 = \$105.39 \text{ per trip}$$

**Step 4: Calibration with observed data.** Suppose 200 observed truck trips show a median ratio of $t^{obs}/t^{eng} = 1.18$. Adjusting durations by 1.18 for this pair:

$$T^{adj}_{ij} = 1.05 \times 1.18 = 1.239 \text{ h}$$



$$C^{adj}_{ij} = 68.64 + 35(1.239) = 68.64 + 43.37 = \$112.01$$

The adjustment raises the pair's cost by about 6.3 percent:

$$\frac{112.01 - 105.39}{105.39} \approx 0.063$$

**Step 5: Validation checks.** Verify that $D_{ij} \ge d_E(i,j)$ for all pairs, count `null` entries, and confirm that no customer has a snap distance beyond the agreed threshold.

**Output.** A $800 \times 40$ cost matrix of calibrated generalized costs, stored with a metadata record (map extract date, engine version, profile, calibration factor), ready for the p-median solver.

**Conclusion.** With 32,000 elements, engine choice is driven by profile realism (truck restrictions, calibration) rather than computational scale. At millions of elements, throughput, request limits, and per-element fees begin to dominate.

---

### Engine Selection Checklist

1. **Scale:** number of elements now and in sensitivity scenarios.
2. **Vehicle realism:** truck dimensions, hazardous goods, urban access rules.
3. **Time realism:** free-flow, historical profiles, or live traffic.
4. **Reproducibility:** can the exact map and profile be frozen and rerun?
5. **Licensing:** map data terms, API storage restrictions, redistribution of derived matrices.
6. **Cost:** infrastructure and staff time versus per-element fees.
7. **Coverage:** quality of map data in the study region (rural and developing-region networks can have gaps).
8. **Integration:** language bindings, output formats, and support for batch jobs.

---

### Common Pitfalls

- Swapping latitude and longitude, particularly when moving between engines that use different orders.
- Assuming the distance returned alongside a duration is the minimum distance.
- Hitting silent request limits and receiving a truncated or error response, then loading partial data as if complete.
- Treating `null` or unreachable pairs as zeros.
- Using a car profile for a truck fleet and then comparing against truck-based service times.
- Mixing matrices generated at different times of day or from different map versions in one model.
- Skipping a snapping check, so customers inside a gated or pedestrian-only area snap to a distant road.
- Storing commercial API results in violation of their terms.
- Treating engine output as ground truth without calibrating against observed trips.

---

**Conclusion**

Routing engines turn a road network into the OD matrices that discrete location models require. Self-hosted engines such as OSRM and Valhalla offer control, reproducibility, and low marginal cost at scale. Commercial APIs offer traffic awareness and zero infrastructure at a per-element price. The choice rests on matrix size, vehicle and time realism, licensing, and budget. Regardless of the engine, a defensible study documents the map version and profile, validates the matrix against geometric lower bounds, and calibrates durations against observed trips.

**Related Topics**

- Contraction Hierarchies, Multi-Level Dijkstra, and Customizable Route Planning internals
- Custom vehicle profiles for trucks: weight, height, hazardous materials, urban restrictions
- Time-dependent matrices and speed profile management
- Snapping, map matching, and network connectivity diagnostics
- Calibration of engine travel times against telematics data
- Cost and licensing of commercial matrix APIs, including caching restrictions
- OpenStreetMap data quality and extract management
- Isochrone and service-area generation for coverage models
- Generalized cost matrices combining distance, time, and tolls
- Integrating routing-engine matrices with p-median and covering solvers