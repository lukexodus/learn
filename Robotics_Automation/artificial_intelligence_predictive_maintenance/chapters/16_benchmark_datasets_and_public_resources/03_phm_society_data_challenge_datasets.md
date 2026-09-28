## PHM Society Data Challenge Datasets


### Overview

The PHM Society (Prognostics and Health Management Society) has run an annual data challenge alongside its North America conference since 2008 (with additional challenges now run under PHM Europe and PHM Asia-Pacific), each releasing a real or realistically-simulated industrial dataset paired with a defined prognostics or diagnostics task. Unlike the single, fixed NASA CMAPSS Turbofan Degradation Dataset or Case Western Reserve Bearing Dataset, the PHM Data Challenge series is a **recurring, evolving benchmark family** spanning many distinct industrial domains, making it the primary source of fresh, less-overfit benchmark problems in the PdM research community relative to the handful of long-established datasets covered earlier in this chapter.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Annual PHM Society / IEEE RS Data Challenge] --> B[Released Industrial Dataset + Defined Task]
    B --> C[Detection / Diagnosis / Assessment / Prognosis Task]
    C --> D[Model Development Using Chapter Techniques: EDA, Feature Engineering, HI Construction]
    D --> E[Competition Leaderboard Scoring]
    E --> F[Post-Competition: Published Papers, Public Dataset Reuse as Standing Benchmark]
```

### Structure and Governance

Each competition is organized under a condensed naming convention combining year and organizing body/region — for example "2021 PHM NA" (PHM Society North America conference) or "2020 PHM EU" (PHM Europe conference) — with most challenges organized by the PHM Society and at least one instance organized by the IEEE Reliability Society. The PHM Society conducts an annual conference in North America, plus additional conferences in Europe and Asia-Pacific, and a data challenge is typically associated with each.

```mermaid
flowchart TD
    A[PHM Society / IEEE RS] --> B["PHM North America Conference + Data Challenge"]
    A --> C["PHM Europe Conference + Data Challenge"]
    A --> D["PHM Asia-Pacific Conference + Data Challenge"]
    B --> E[Annual dataset release, defined task, leaderboard]
    C --> E
    D --> E
    E --> F[Top teams present at conference / publish in IJPHM]
```

Competitions are typically fully open, encouraging collaboration among students, researchers, and industry professionals, with submissions ranked by the Data Challenge committee against a defined scoring procedure; top-performing teams are commonly invited to present at a special conference session or submit detailed technical papers, with the strongest submissions sometimes invited to the International Journal of Prognostics and Health Management (IJPHM).

### Representative Challenge Datasets by Year and Domain

From 2018 to 2023 alone, the PHM Society and IEEE Reliability Society initiated nine data challenge competitions spanning diverse industrial sectors and PHM task types:

| Competition | Industrial System | Research Task |
| --- | --- | --- |
| 2018 PHM NA | Ion Mill Etching System | Detection, Diagnosis, Assessment, Prognosis |
| 2019 PHM NA | Fatigue Crack | Assessment, Prognosis |
| 2020 PHM EU | Filtration System | Prognosis |
| 2021 PHM EU | Manufacturing Production Line | Detection, Diagnosis |
| 2021 PHM NA | Turbofan Engine | Prognosis |
| 2022 PHM EU | Printed Circuit Board | Detection, Diagnosis |
| 2022 PHM NA | Rock Drill | Detection, Diagnosis |
| 2023 PHM AP | Spacecraft Propulsion System | Detection, Diagnosis |
| 2023 IEEE | Gearbox | Detection, Diagnosis |

This range of problems covers PHM's core task categories — detection, diagnosis, assessment, and prognosis — reflecting PHM's overall goal of accurately evaluating and predicting system health, degradation, and eventual failure to improve reliability, safety, and operational efficiency. The 2013 and 2014 challenges (predating this table) focused on maintenance action recommendation from remote monitoring diagnostic codes, an early instance of a decision-support rather than pure signal-based prognostics task.

```mermaid
flowchart TD
    T[PHM Data Challenge Task Categories] --> T1["Detection: Is a fault present?"]
    T[PHM Data Challenge Task Categories] --> T2["Diagnosis: What type/location of fault?"]
    T --> T3["Assessment: What is the current degradation severity?"]
    T --> T4["Prognosis: What is the Remaining Useful Life?"]
```

### The 2021 PHM NA Turbofan Challenge as a CMAPSS-Adjacent Example

**Example**

The 2021 PHM North America challenge used a turbofan engine dataset for a prognosis task, positioning it directly alongside NASA CMAPSS as a benchmark for RUL estimation methods, though as a separately released, independently scored competition dataset rather than the original NASA-published CMAPSS files. This illustrates a recurring pattern in the PHM Data Challenge series: several challenges revisit a domain already covered by an established standing benchmark (turbofan engines, bearings, gearboxes) but introduce new data characteristics, a new task framing, or a stricter/updated scoring protocol, giving researchers a way to validate whether a method's strong performance on an older, heavily-studied benchmark like CMAPSS generalizes to a fresh dataset in the same domain — directly relevant to the same cross-dataset generalization concern raised for cross-load generalization under Case Western Reserve Bearing Dataset.

### Using PHM Data Challenge Datasets in Practice

```mermaid
flowchart TD
    A[Select relevant PHM Data Challenge year/domain] --> B["Access via PHM Society DATA portal (data.phmsociety.org)"]
    B --> C[Read the challenge's specific task definition and scoring metric]
    C --> D[Apply EDA: Visualizing Multivariate Time Series, Distribution Analysis, Change Point Detection]
    D --> E[Feature Engineering and Health Indicator Construction per chapter techniques]
    E --> F[Train model against the challenge's original task framing]
    F --> G["Compare to published post-competition papers / IJPHM submissions as an informal benchmark"]
```

Since many challenge datasets remain available after the competition closes (via the PHM Society's DATA portal, which also mirrors the NASA Prognostics Center of Excellence Data Set Repository), they function as standing public benchmarks much like CMAPSS or CWRU once the competition period ends, with published post-competition papers from top-ranking teams serving as a natural literature baseline for comparison, analogous to the CMAPSS RMSE/PHM08-score literature baseline described under NASA CMAPSS Turbofan Degradation Dataset.

### Comparative Guidance: PHM Data Challenge Datasets vs. Fixed Standing Benchmarks

| Property | PHM Data Challenge Series | NASA CMAPSS | CWRU Bearing |
| --- | --- | --- | --- |
| Release cadence | Annual, new dataset/domain each year | Fixed, single release | Fixed, single release |
| Domain diversity | High (etching, filtration, gearboxes, spacecraft, etc.) | Turbofan engines only | Bearings only |
| Task framing | Varies by year (detection/diagnosis/assessment/prognosis) | RUL regression | Fault classification |
| Competitive scoring | Yes, leaderboard-based during active challenge period | No (open benchmark) | No (open benchmark) |
| Literature maturity per dataset | Lower per individual year (fewer papers per dataset) | Very high (extensive published baselines) | Very high (extensive published baselines) |

### Common Pitfalls

- **Assuming a uniform data format or task structure across years**: because each year's challenge targets a different industrial system and PHM task category, the EDA and feature engineering approach appropriate for one year's dataset (e.g., a continuous-signal fatigue-crack assessment task) does not transfer directly to another (e.g., a discrete-event manufacturing-line diagnosis task); each dataset's specific documentation and task definition must be reviewed individually before applying the general techniques covered earlier in this chapter.
- **Treating an active-competition leaderboard score as a stable literature benchmark**: leaderboard scores during an open competition period can reflect a smaller or still-evolving test set, differing scoring windows, or later corrections; a settled, citable model of comparison typically requires waiting for post-competition published papers rather than citing an in-progress leaderboard position. [Inference: the degree to which any specific year's leaderboard scores are later revised or superseded varies by competition and should be checked against that year's official final-results announcement rather than assumed.]
- **Confusing the newer prognosis-focused challenge with the maintenance-action-recommendation-style challenges**: earlier challenges (e.g., 2013–2014) targeted decision-support recommendation tasks from diagnostic codes rather than raw sensor-based prognosis, so techniques built for signal-level Health Indicator Construction or RUL regression are not directly applicable without first confirming the specific year's task type.
- **Overlooking dataset availability changes over time**: not every past challenge dataset remains straightforwardly accessible or maintained identically to how it appeared during the original competition; current availability should be verified directly against the PHM Society's DATA portal rather than assumed from older secondary citations.

**Related Topics**

- NASA CMAPSS Turbofan Degradation Dataset
- Case Western Reserve Bearing Dataset
- Health Indicator Construction
- Remaining Useful Life (RUL) Estimation Models
- Other PdM Benchmark Datasets (PRONOSTIA/FEMTO, Paderborn PU, IMS Bearing)
- Identifying Data Leakage Risks in PdM Datasets