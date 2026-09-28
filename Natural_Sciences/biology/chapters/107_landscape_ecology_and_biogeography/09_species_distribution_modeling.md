## Species Distribution Modeling


### Overview

Species distribution modeling (SDM) — also termed ecological niche modeling (ENM) or habitat suitability modeling — is a quantitative, statistical/machine-learning approach relating known species occurrence records to environmental covariates in order to predict habitat suitability across geographic space, including into unsampled locations or future/past time periods. SDMs are among the most widely applied quantitative tools in contemporary biogeography, conservation planning, and climate change impact assessment.

### Conceptual Foundation: Niche Theory

SDMs are grounded in Hutchinson's n-dimensional hypervolume concept of the ecological niche, formalizing a species' niche as a region within multidimensional environmental space (temperature, precipitation, soil type, etc.) within which the species can maintain a viable population.

```mermaid
flowchart TD
    A[Fundamental Niche] --> B[Realized Niche - after biotic interactions]
    B --> C[Occupied Distribution - after dispersal constraints]
    C --> D[Sampled Occurrence Records]
    D --> E[SDM Estimates: Correlative Approximation of Niche/Distribution]
```

**Key Points**

- SDMs fitted directly from occurrence data estimate an approximation of the realized, occupied distribution rather than the full fundamental niche, since biotic interactions and dispersal limitation both constrain which portions of the fundamental niche are actually occupied and therefore sampled — a foundational conceptual limitation underlying all correlative SDM approaches, distinct from any specific algorithmic choice.
- This distinction matters directly for interpretation: an SDM projected into a novel region or future time period implicitly assumes that the same combination of biotic interactions, dispersal access, and abiotic tolerance relationships captured in the original training data will hold in the new context — an assumption that is frequently violated to an unknown degree, particularly for large temporal or geographic extrapolations.

### General Modeling Workflow

```mermaid
flowchart LR
    A[Species Occurrence Records] --> D[Model Fitting]
    B[Environmental Covariate Layers] --> D
    C[Background/Pseudo-Absence Points] --> D
    D --> E[Model Evaluation]
    E --> F{Adequate Performance?}
    F -->|No| G[Revise Covariates/Algorithm]
    G --> D
    F -->|Yes| H[Spatial Prediction]
    H --> I[Project to Current, Future, or Past Conditions]
```

**Key Points**

- Occurrence data typically derive from museum specimen records, citizen-science databases (e.g., GBIF-aggregated observation platforms), structured field surveys, or increasingly camera-trap and acoustic monitoring data, each carrying distinct and well-documented sampling bias characteristics (geographic bias toward accessible/populated areas, taxonomic bias toward charismatic or easily identified species) that can substantially affect model output if not explicitly addressed.
- Environmental covariates are typically drawn from standardized global climate datasets (e.g., WorldClim, CHELSA), remote-sensing-derived land cover and vegetation indices, soil databases, and topographic derivatives, selected based on hypothesized physiological or ecological relevance to the focal species rather than included purely for statistical convenience, since excessive, ecologically unjustified covariate inclusion increases overfitting risk.

### Presence-Only vs. Presence-Absence Data

**Key Points**

- True absence data (confirmed non-occurrence following adequate survey effort) are frequently unavailable, particularly for museum/citizen-science-derived datasets, leading many SDM approaches to instead use presence-only data combined with randomly or systematically sampled "background points" or algorithmically generated "pseudo-absences" as a statistical contrast to presence locations, rather than true confirmed absences.
- This distinction has direct methodological consequences: presence-only methods (e.g., MaxEnt) estimate relative habitat suitability (a relative ranking of environmental favorability) rather than true occurrence probability, whereas presence-absence methods (e.g., standard logistic regression/GLM with true absence data) can, under appropriate sampling design, estimate actual occurrence probability directly.

### Major Modeling Algorithms

| Algorithm | Data Requirement | Characteristics |
| --- | --- | --- |
| Generalized Linear Model (GLM) / Generalized Additive Model (GAM) | Presence-absence (or presence-background) | Interpretable, flexible response shapes (GAM), well-established statistical inference framework |
| MaxEnt (Maximum Entropy) | Presence-only + background | Widely used, generally strong predictive performance, requires careful regularization tuning to avoid overfitting |
| BIOCLIM | Presence-only | Simple climate envelope/rectilinear approach, conceptually straightforward but generally lower predictive performance than more flexible methods |
| Random Forest / Boosted Regression Trees | Presence-absence or presence-background | Machine learning ensemble methods, strong predictive performance, less directly interpretable, prone to overfitting without careful tuning |
| Ensemble/Consensus Modeling | Combines multiple algorithms | Averages or otherwise combines predictions across several algorithms (e.g., via the widely used BIOMOD2 framework) to reduce sensitivity to any single algorithm's specific assumptions/biases |

**Key Points**

- No single algorithm is universally superior across all taxa, datasets, and prediction objectives; algorithm performance is context-dependent, and ensemble approaches combining multiple algorithms are increasingly recommended as a way to explicitly characterize and partially mitigate algorithm-specific uncertainty rather than relying on the output of any single method as though it were uniquely correct. [Inference] The degree to which ensemble averaging genuinely improves predictive accuracy versus simply averaging out both good and poor individual model performance remains a point of methodological discussion, and results appear to vary by specific dataset and taxon.

### Model Evaluation

$$\text{AUC (Area Under the ROC Curve)}$$

The most widely reported evaluation metric, quantifying a model's ability to discriminate presence from absence/background locations across all possible classification thresholds, with values ranging from 0.5 (no better than random) to 1.0 (perfect discrimination).

**Key Points**

- AUC and related discrimination metrics have drawn substantial methodological criticism when applied to presence-background (rather than true presence-absence) data, since AUC in this context is sensitive to the specific extent and characteristics of the background sampling region in ways that can make cross-study AUC comparisons misleading; alternative metrics (e.g., Boyce index, specifically designed for presence-background evaluation) are increasingly recommended as more appropriate in this common data context.
- Spatial cross-validation (partitioning training/testing data by geographic block rather than simple random partitioning) is increasingly emphasized as necessary for honest model evaluation, since standard random cross-validation can substantially overestimate true predictive performance when occurrence data show strong spatial autocorrelation (nearby points being non-independent), a nearly universal characteristic of ecological occurrence data.

### Extrapolation to Novel Conditions

A central and consequential application of SDMs is projection beyond the conditions represented in the original training data — into future climate scenarios, past (paleoclimatic) conditions, or geographically novel regions (e.g., predicting invasive species potential range in a newly colonized continent).

```mermaid
flowchart TD
    A[SDM Fitted on Current Occurrence Data] --> B[Project onto Future Climate Scenario]
    B --> C{Novel Environmental Combinations Present?}
    C -->|Yes| D[Extrapolation Beyond Training Data Range]
    C -->|No| E[Interpolation Within Training Data Range]
    D --> F[Substantially Higher Prediction Uncertainty]
    E --> G[Comparatively More Reliable Prediction]
```

**Key Points**

- Extrapolation into genuinely novel environmental combinations (conditions not represented anywhere in the training data's environmental space) is inherently less reliable than interpolation within the range of conditions the model was trained on, since the model's fitted response curve in the novel region is unconstrained by any actual training data and can behave unpredictably depending on the specific algorithm's extrapolation behavior — a limitation that is frequently under-communicated in applied SDM outputs presented to non-specialist audiences.
- Climate change projections specifically raise this concern acutely, since future climate in many regions is projected to include combinations of temperature, precipitation, and seasonality not currently observed anywhere on the landscape (termed "novel climates" or "no-analog climates"), for which SDM extrapolation reliability is fundamentally difficult to validate in advance. [Inference] Best practice recommends explicitly flagging and reporting the spatial extent of extrapolation versus interpolation in any future-projected SDM output, though this practice is not universally followed in the applied literature.

### Incorporating Biotic Interactions and Dispersal

**Key Points**

- Standard correlative SDMs generally do not explicitly incorporate species interactions (competition, predation, mutualism/pollinator dependency) or dispersal constraints, an acknowledged limitation given that realized distributions are jointly shaped by abiotic tolerance, biotic interaction, and dispersal access (per the ecological biogeography niche framework).
- More advanced hybrid approaches address this gap through joint species distribution models (jSDMs, statistically incorporating co-occurrence patterns among multiple species simultaneously), explicitly dispersal-constrained SDMs (incorporating species-specific dispersal kernels to limit predicted suitable habitat to reachable areas within a given projection time horizon), and process-based/mechanistic niche models (incorporating explicit physiological tolerance data rather than relying solely on statistical correlation with occurrence records) — though these more mechanistically explicit approaches typically require substantially more input data and are correspondingly less broadly applied than standard correlative SDMs across the full breadth of taxa for which distribution predictions are sought.

### Applications

| Application Domain | Typical Use |
| --- | --- |
| Climate change impact assessment | Projecting future range shifts, contraction, or expansion under climate scenarios |
| Invasive species risk assessment | Predicting potential invasive range in newly colonized regions |
| Conservation reserve design | Identifying currently unsampled or unprotected areas of predicted high habitat suitability |
| Reintroduction/translocation planning | Identifying candidate release sites matching a species' predicted suitable habitat |
| Disease vector and pathogen range prediction | Modeling suitable habitat for disease vectors (e.g., mosquito species) under current and projected future climate |
| Paleodistribution reconstruction | Projecting current-calibrated SDMs onto paleoclimate reconstructions to infer historical range/refugia location |

**Example**

Refugial hypothesis testing: An SDM calibrated on present-day occurrence and climate data can be projected onto Last Glacial Maximum paleoclimate reconstructions to generate a spatially explicit prediction of where suitable climate likely persisted during the last glacial period, providing an independent, quantitative cross-check against phylogeographic genetic evidence (discussed under Historical Biogeography) for the location of Pleistocene glacial refugia — a widely used integrative approach combining SDM and phylogeographic methods.

### Coupling to Broader Biogeographic and Conservation Frameworks

Species distribution modeling operationalizes core ecological biogeography concepts (niche theory, climate-distribution relationships) into a spatially explicit, quantitatively predictive tool, and its outputs directly inform landscape connectivity planning (identifying current and future suitable habitat patches for corridor/reserve design), biodiversity hotspot and endemism assessment (predicting the geographic extent of range-restricted taxa), and climate-adaptive conservation planning more broadly, illustrating SDMs' role as a key methodological bridge connecting the conceptual biogeographic frameworks covered elsewhere in this chapter to applied, spatially explicit conservation decision-making.

**Related Topics**

- Ecological Niche Theory and the Fundamental/Realized Niche Distinction
- MaxEnt and Presence-Background Modeling Methodology
- Spatial Cross-Validation and Model Evaluation Metrics
- No-Analog Climates and Extrapolation Uncertainty
- Joint Species Distribution Models and Biotic Interaction Incorporation
- Phylogeography and Paleoclimatic Refugia Cross-Validation
- Climate-Adaptive Corridor Design and Connectivity Planning