## Data Quality, Cleansing, and Contextualization


### Overview

Raw industrial data captured directly from sensors and control systems is rarely analysis-ready. Before it can support reliable descriptive, diagnostic, predictive, or prescriptive analytics, it must pass through data quality assessment, cleansing, and contextualization stages that transform disconnected numeric streams into semantically meaningful, trustworthy information tied to the physical asset hierarchy.

```mermaid
flowchart LR
    A[Raw Sensor Data] --> B[Quality Assessment]
    B --> C[Cleansing]
    C --> D[Contextualization]
    D --> E[Analytics-Ready Data]
```

### Data Quality Dimensions

**Key Points**

- **Accuracy**: Values correctly reflect the true physical state within sensor tolerance
- **Completeness**: No unexplained gaps in expected data coverage
- **Consistency**: Values agree across redundant sensors or related measurements
- **Timeliness**: Data arrives and is processed within a window relevant to its use case
- **Validity**: Values fall within physically plausible ranges and correct data types
- **Uniqueness**: No unintended duplicate records from retransmission or bridge/connector errors

| Dimension | Example Violation | Typical Detection Method |
| --- | --- | --- |
| Accuracy | Sensor drift causing systematic bias | Cross-validation against redundant sensor or calibration record |
| Completeness | Network outage causing a data gap | Expected-interval gap detection |
| Consistency | Two flow sensors on the same line disagree beyond tolerance | Cross-sensor reconciliation rules |
| Timeliness | Batch upload delayed 6 hours, stale for real-time alerting | Latency monitoring on ingestion pipeline |
| Validity | Temperature reading of -999 (sensor fault code) | Range/bounds checking |
| Uniqueness | Duplicate MQTT message from at-least-once delivery | Deduplication keys (timestamp + tag + source) |

### Common Data Quality Issues in Industrial Settings

**Key Points**

- **Sensor drift**: Gradual calibration loss producing a systematic, slowly increasing bias over time
- **Noise**: High-frequency random variation from electromagnetic interference or vibration coupling
- **Missing data**: Network partitions, sensor failure, or planned maintenance windows creating gaps
- **Stuck/frozen values**: A sensor or communication link fails in a way that repeats the last valid value indefinitely rather than failing visibly
- **Out-of-range/fault codes**: Sensors reporting reserved fault values (e.g., -999, NaN) rather than a true physical reading
- **Unit inconsistency**: The same physical quantity recorded in different units across systems (°C vs °F, bar vs psi)
- **Timestamp misalignment**: Clock drift across distributed PLCs causing events to appear out of sequence

### Cleansing Techniques

**Example**

```python
import pandas as pd
import numpy as np

# Range/validity check: flag physically implausible values
df['temp_valid'] = df['temperature'].between(-40, 200)

# Stuck-value detection: flag runs of identical values beyond expected variance
df['is_stuck'] = (df['value'].diff() == 0) & (
    df['value'].diff().rolling(10).sum() == 0
)

# Outlier detection via rolling z-score
rolling_mean = df['value'].rolling(window=60).mean()
rolling_std = df['value'].rolling(window=60).std()
df['z_score'] = (df['value'] - rolling_mean) / rolling_std
df['is_outlier'] = df['z_score'].abs() > 3

# Imputation for short gaps (bounded interpolation)
df['value_clean'] = df['value'].where(~df['is_outlier']).interpolate(
    method='linear', limit=5
)
```

| Technique | Purpose | Caveat |
| --- | --- | --- |
| Range/bounds checking | Reject physically implausible values | Requires accurate physical limits per sensor type |
| Rolling z-score / statistical outlier detection | Flag anomalous points relative to local trend | Sensitive to window size choice |
| Stuck-value detection | Identify frozen sensors reporting repeated values | Must distinguish from legitimately stable processes |
| Deadband filtering | Discard insignificant fluctuations | Can obscure genuine small trends if threshold is too coarse |
| Interpolation / imputation | Fill short gaps for continuity | Should not be applied across gaps exceeding a physically reasonable bound |
| Cross-sensor reconciliation | Validate against redundant measurements | Requires sensor redundancy to exist in the design |

Imputation and interpolation should be applied conservatively: filling large gaps risks fabricating plausible-looking but false data, and downstream models or digital twin state reconstructions that consume imputed values without a data-quality flag may treat fabricated continuity as ground truth. [Inference: acceptable gap-fill duration thresholds are generally set per sensor type and process dynamics rather than following a universal rule.]

### Contextualization

**Key Points**

- Contextualization attaches semantic meaning and hierarchical position to otherwise opaque raw tag data
- The ISA-95 equipment hierarchy (Enterprise → Site → Area → Line → Cell → Equipment) is the standard reference model for industrial asset context
- Without contextualization, a value like `Tag_4471 = 78.4` conveys nothing; with it, the same value becomes "Motor 7 bearing temperature, Line 3, Plant A, 78.4°C"
- Contextualization typically requires joining raw time-series data against an asset registry or metadata catalog maintained separately from the historian

```mermaid
flowchart TD
    A[Enterprise] --> B[Site: Plant A]
    B --> C[Area: Assembly]
    C --> D[Line: Line 3]
    D --> E[Cell: Station 2]
    E --> F[Equipment: Motor7]
    F --> G[Tag: vibration_rms]
```

**Example**

Contextualization via metadata join:

```sql
SELECT
  s.timestamp,
  s.value,
  a.plant,
  a.line,
  a.equipment_name,
  a.equipment_type,
  a.criticality_tier
FROM raw_sensor_data s
JOIN asset_metadata a ON s.tag_id = a.tag_id
WHERE a.line = 'Line3';
```

OPC UA is often used at the source to carry contextual metadata natively (node hierarchy, engineering units, data type) rather than relying solely on downstream joins, reducing the contextualization burden on later pipeline stages. Semantic standards such as ISA-95, MTConnect, and vendor-specific asset information models are commonly used to structure this metadata consistently across a plant or enterprise.

### Data Quality Framework in the Pipeline

```mermaid
flowchart LR
    A[Ingest Raw Data] --> B{Quality Checks}
    B -->|Pass| C[Tag as Good Quality]
    B -->|Fail Range Check| D[Tag as Bad/Fault]
    B -->|Fail Freshness Check| E[Tag as Stale]
    C --> F[Contextualize with Asset Metadata]
    D --> G[Quarantine/Alert]
    E --> G
    F --> H[Analytics-Ready Silver Layer]
```

A widely used pattern is to persist a quality flag alongside every stored value (e.g., `good`, `uncertain`, `bad`) rather than silently discarding suspect data, preserving the option for downstream consumers to apply their own tolerance thresholds rather than inheriting an upstream cleansing decision they cannot inspect.

### Relationship to the Medallion Architecture

| Layer | Data Quality Role |
| --- | --- |
| Bronze | Raw data as received, quality flags attached but values unmodified |
| Silver | Cleansed (outliers handled, gaps addressed) and contextualized against asset metadata |
| Gold | Aggregated, business-ready data assumed to meet quality standards for reporting/ML |

### Impact on Digital Twin Fidelity

A digital twin's state accuracy is bounded by the quality and contextualization completeness of its input data: undetected sensor drift silently biases the twin's representation of physical state, unresolved unit inconsistencies can cause outright incorrect calculations in twin-side physics models, and missing contextualization prevents the twin from correctly attributing a data point to the right asset node in its state graph. Data quality and contextualization are therefore treated as foundational, non-optional pipeline stages rather than optional refinements in twin-based architectures.

### Common Pitfalls

- Applying cleansing/imputation without persisting a quality flag, making it impossible for downstream consumers to distinguish real from imputed values
- Contextualizing at query time only, repeating expensive joins on every analysis rather than persisting the enriched Silver layer
- Using a single global outlier threshold across sensors with very different normal operating ranges and variances
- Treating unit conversion as a one-time migration task rather than an ongoing validation check as new sources are onboarded

**Related Topics**

- ISA-95 equipment hierarchy and asset metadata modeling
- OPC UA information modeling for native contextual metadata
- Statistical outlier detection methods (z-score, IQR, isolation forest)
- Medallion architecture (Bronze/Silver/Gold) data pipelines
- Data quality flagging conventions (good/uncertain/bad)
- Master data management for industrial asset registries