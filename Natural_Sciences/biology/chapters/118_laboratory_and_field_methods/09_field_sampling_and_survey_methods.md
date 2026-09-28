## Field Sampling and Survey Methods


### Definition and Scope

Field sampling and survey methods encompass the systematic techniques used to collect biological data, organisms, or specimens from natural environments in a manner that yields statistically valid, representative, and reproducible information about populations, communities, or ecosystems. These methods underpin ecology, population biology, conservation biology, and environmental monitoring.

**Key Points**

- Sampling design must balance practical constraints (time, cost, accessibility) against the statistical requirement for representativeness and adequate sample size
- Method selection depends on the target organism's mobility, habitat, detectability, and the specific ecological question being addressed (abundance, distribution, diversity, behavior)
- Systematic bias in sampling design (e.g., non-random site selection, detection bias toward conspicuous species) can substantially distort conclusions if not explicitly addressed in study design

### Sampling Design Principles

**Random vs. Systematic vs. Stratified Sampling**

| Design | Description | Advantage | Limitation |
| --- | --- | --- | --- |
| Simple random | Sample locations/individuals selected with equal probability across the study area | Minimizes selection bias | May under-sample rare microhabitats by chance |
| Systematic | Samples taken at regular, fixed intervals (e.g., every 10 m along a transect) | Logistically simple, even spatial coverage | Risk of bias if environmental patterns align with sampling interval |
| Stratified random | Study area divided into subgroups (strata) by relevant characteristic (habitat type, elevation), with random sampling within each stratum | Ensures representation of all relevant subgroups | Requires prior knowledge to define meaningful strata |
| Cluster sampling | Random selection of clusters (e.g., plots), with all individuals within each selected cluster sampled | Efficient when complete enumeration within units is feasible | Reduced statistical power compared to equivalent simple random sample |

[Inference] Stratified random sampling is generally preferred over simple random sampling when a study area contains known heterogeneous habitat types relevant to the target organism, since it guards against the possibility that pure chance produces an under- or over-representation of an ecologically important subgroup.

### Illustration: Sampling Design Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="28" text-anchor="middle" font-size="18" font-weight="bold">Spatial Sampling Design Patterns (svg_diagram)</text>
<rect x="30" y="60" width="180" height="150" fill="#eef6ff" stroke="#4a90d9" stroke-width="2" />
<text x="120" y="230" text-anchor="middle" font-size="12">Simple Random</text>
<circle cx="60" cy="90" r="4" fill="#d9534f" /><circle cx="150" cy="80" r="4" fill="#d9534f" />
<circle cx="100" cy="150" r="4" fill="#d9534f" /><circle cx="180" cy="190" r="4" fill="#d9534f" />
<circle cx="50" cy="180" r="4" fill="#d9534f" />
<rect x="260" y="60" width="180" height="150" fill="#dcefdc" stroke="#4caf7d" stroke-width="2" />
<text x="350" y="230" text-anchor="middle" font-size="12">Systematic Grid</text>
<circle cx="290" cy="80" r="4" fill="#d9534f" /><circle cx="350" cy="80" r="4" fill="#d9534f" /><circle cx="410" cy="80" r="4" fill="#d9534f" />
<circle cx="290" cy="135" r="4" fill="#d9534f" /><circle cx="350" cy="135" r="4" fill="#d9534f" /><circle cx="410" cy="135" r="4" fill="#d9534f" />
<circle cx="290" cy="190" r="4" fill="#d9534f" /><circle cx="350" cy="190" r="4" fill="#d9534f" /><circle cx="410" cy="190" r="4" fill="#d9534f" />
<rect x="490" y="60" width="180" height="75" fill="#fff3d6" stroke="#e0a800" stroke-width="2" />
<text x="580" y="105" text-anchor="middle" font-size="11">Stratum A</text>
<rect x="490" y="135" width="180" height="75" fill="#ffe0e0" stroke="#d9534f" stroke-width="2" />
<text x="580" y="180" text-anchor="middle" font-size="11">Stratum B</text>
<text x="580" y="230" text-anchor="middle" font-size="12">Stratified Random</text>
</svg>

### Quadrat Sampling

Quadrat sampling involves placing a defined-area frame (commonly square or rectangular) at sample locations to count, measure, or characterize organisms within that bounded area, widely used for sessile or slow-moving organisms (plants, benthic invertebrates, coral cover).

**Key Considerations**

- **Quadrat size**: must be appropriately scaled to the target organism's size and density; too small a quadrat increases the proportion of edge-effect error, while too large a quadrat reduces the number of independent samples feasible within time/resource constraints
- **Species-area curve**: [Inference] a commonly recommended practice is constructing a species-area curve during pilot sampling — plotting cumulative species detected against cumulative area sampled — to identify the minimum quadrat size or number of quadrats at which the species accumulation curve begins to plateau, indicating adequate sampling effort
- **Density estimation**: organism counts within quadrats are extrapolated to population density estimates via:

$$\text{Density} = \frac{\text{Total individuals counted}}{\text{Total quadrat area sampled}} \times \text{Unit area}$$

### Transect Sampling

Transect sampling involves recording organisms along a defined linear path, useful for characterizing spatial gradients and covering larger areas than point-based quadrat sampling alone.

**Common Transect Variants**

- **Line transect**: a line is laid through the habitat, and organisms intersecting or occurring at defined points along the line are recorded
- **Belt transect**: a transect with defined width, effectively a series of contiguous quadrats along a line, combining linear coverage with quadrat-style area sampling
- **Distance sampling**: perpendicular distance from the transect line to each detected individual is recorded, allowing statistical correction for the well-documented tendency for detection probability to decrease with increasing distance from the observer

### Illustration: Distance Sampling Detection Principle

```mermaid
flowchart LR
    A[Observer moves along transect line] --> B[Detect individual organism]
    B --> C[Record perpendicular distance from transect line]
    C --> D[Repeat across full transect]
    D --> E[Fit detection function: probability of detection vs distance]
    E --> F[Correct raw counts for declining detectability with distance]
    F --> G[Estimate true population density]
```

### Mark-Recapture Methods

Mark-recapture (capture-mark-recapture) methods estimate population size for mobile organisms by capturing, marking, releasing, and later recapturing individuals, using the proportion of marked individuals in subsequent samples to estimate total population size.

**Lincoln-Petersen Estimator**

The simplest mark-recapture model estimates population size as:

$$\hat{N} = \frac{M \times C}{R}$$

where $M$ is the number of individuals marked in the first sample, $C$ is the total number of individuals captured in the second sample, and $R$ is the number of marked (recaptured) individuals found in the second sample.

**Worked Example**

**Example**

A researcher marks 50 fish in an initial capture session. In a subsequent capture session, 60 fish are caught, of which 12 bear marks from the first session:

$$\hat{N} = \frac{50 \times 60}{12} = 250$$

The estimated total population is approximately 250 fish, assuming the model's underlying assumptions hold (closed population, equal catchability of marked and unmarked individuals, marks not lost or overlooked, and no significant time-related population change between samples).

**Key Assumptions and Limitations**

- **Closed population assumption**: no births, deaths, immigration, or emigration between marking and recapture sessions (violated in open populations, requiring more complex open-population models such as Jolly-Seber)
- **Equal catchability**: marked and unmarked individuals must have equal probability of capture; "trap-shy" or "trap-happy" behavior following initial capture can bias estimates
- **Mark permanence**: marks must persist and remain identifiable through the study period without affecting survival or behavior

### Point Count and Detection-Based Survey Methods

Widely used in ornithology and other vocal/visually conspicuous taxa: an observer records all individuals detected (by sight or sound) within a defined radius and time period at fixed survey points, often repeated across multiple points and visits.

**Occupancy Modeling**

Because detection probability is rarely 100%, occupancy modeling uses repeated survey visits to the same site to statistically separate true absence from non-detection (a species present but simply not detected during a given survey visit), yielding an estimate of the probability a site is truly occupied rather than a raw presence/absence tally.

### Comparative Method Selection

| Method | Best Suited For | Key Output |
| --- | --- | --- |
| Quadrat sampling | Sessile/slow-moving organisms, vegetation cover | Density, percent cover |
| Line/belt transect | Spatial gradient characterization | Distribution patterns, density |
| Distance sampling | Mobile animals with variable detectability | Density corrected for detection probability |
| Mark-recapture | Mobile animals, closed or open populations | Population size estimate |
| Point count / occupancy | Vocal or visually detectable species | Occupancy probability, relative abundance |

### Worked Example: Combined Field Survey Design

**Example**

A study assessing amphibian diversity across a wetland with distinct vegetation zones might combine multiple methods:

- **Stratified random quadrat placement**: strata defined by vegetation zone (open water, emergent vegetation, forest edge), with quadrats randomly placed within each stratum to characterize egg mass or larval density
- **Nocturnal call-count point surveys**: fixed listening points visited on multiple nights to estimate species occupancy via call detection, accounting for imperfect detection probability
- **Mark-recapture for adult population estimation**: toe-clipping or photographic identification (for species with unique individual markings) used to estimate adult population size for select focal species

[Inference] Combining multiple complementary methods within a single field study design is a widely recommended practice in ecological survey methodology, since different methods capture different life stages, activity patterns, or detectability profiles that no single method alone would fully characterize.

### Field Data Recording Best Practices

- Record standardized metadata for every sample: date, time, GPS coordinates, observer identity, weather conditions, and habitat descriptors
- Use consistent, pre-defined data sheets or digital data collection tools to minimize recording errors and ensure comparability across observers and sampling occasions
- [Inference] Recording detection/non-detection data (rather than only positive detections) is generally necessary groundwork for occupancy modeling and other detection-probability-based analyses, since these methods require explicit information about survey effort and non-detections, not just confirmed sightings

### Related Topics

- Mark-recapture models: Lincoln-Petersen and open-population Jolly-Seber estimators
- Occupancy modeling and imperfect detection probability
- Species-area curves and minimum sampling effort determination
- Distance sampling theory and detection function modeling
- Biodiversity indices calculated from field survey data (Shannon, Simpson)
- Camera trap and acoustic monitoring survey technologies
- Wildlife collection permits and field research ethics compliance