## Data Versioning and Lineage Tracking


### Overview

Data versioning and lineage tracking are complementary data governance practices essential to reproducible, auditable predictive maintenance (PdM) pipelines. **Data versioning** refers to systematically tracking changes to datasets over time — capturing snapshots or deltas so that any historical state of the data can be retrieved, compared, or restored. **Lineage tracking** refers to recording the provenance of data: which source systems, transformation steps, and code versions produced a given dataset, feature, or model output. Together, these practices allow a PdM organization to answer questions such as "what data and transformation logic produced this fault alert three months ago?" or "if I retrain this model on the same data version, do I get the same result?" — questions that are difficult or impossible to answer reliably without deliberate versioning and lineage infrastructure.

### Motivation: Why PdM Pipelines Need Versioning and Lineage

Predictive maintenance pipelines are particularly exposed to reproducibility and auditability risk for several reasons:

- **Evolving feature engineering logic**: Engineered condition indicators (e.g., envelope spectrum bands, wavelet features) are frequently refined; without versioning, it becomes unclear which version of a feature-extraction algorithm produced a historical dataset or model.
- **Regulatory and safety accountability**: In civic, industrial safety, or regulated contexts, a maintenance decision (or a missed fault detection) may need to be explained after the fact — requiring the ability to trace exactly what data and model version informed a given alert or lack thereof.
- **Model retraining and drift investigation**: When a deployed fault-classification or RUL model's performance degrades, diagnosing whether the cause is data drift, a labeling error, or a pipeline bug requires being able to reconstruct the exact training dataset and compare it against current data.
- **Multi-source data joins**: PdM datasets typically combine sensor data, maintenance records, and asset metadata from different systems with different update cadences; lineage tracking clarifies which source-system version contributed to a given derived record.

### Data Versioning Approaches

```mermaid
flowchart TD
    A[Raw Sensor Data] --> B[Versioned Ingestion]
    B --> C{Versioning Strategy}
    C --> D[Full Snapshot Versioning]
    C --> E[Delta / Incremental Versioning]
    C --> F[Table-Format Time Travel]
    D --> G[Versioned Dataset Store]
    E --> G
    F --> G
    G --> H[Reproducible Feature Extraction]
    H --> I[Versioned Feature Set]
    I --> J[Model Training with Recorded Data Version]
```

**Key Points**

- **Full snapshot versioning**: Storing a complete copy of a dataset at each versioned point in time; simplest to reason about but can be storage-intensive for large, frequently updated datasets such as high-frequency vibration waveforms.
- **Delta/incremental versioning**: Storing only the changes (additions, deletions, modifications) between versions, reducing storage overhead at the cost of increased complexity when reconstructing an arbitrary historical version.
- **Table-format time travel**: Modern lakehouse table formats such as Delta Lake and Apache Iceberg maintain an internal transaction log that allows querying a table as it existed at a specific past point in time or transaction version, without requiring a separate manual snapshot process.
- **Git-based data versioning**: Tools such as DVC (Data Version Control) apply Git-like version control semantics to datasets, tracking metadata and pointers to versioned data stored in object storage, while keeping the actual large binary data out of the Git repository itself.

### Lineage Tracking Concepts

**Key Points**

- **Column-level lineage**: Tracking which specific source columns and transformation logic contributed to each column in a derived dataset, useful for precisely understanding the impact of a source data quality issue on downstream features.
- **Table/dataset-level lineage**: A coarser-grained view showing which upstream tables or files fed into a given downstream table, generally easier to implement and often sufficient for pipeline debugging and impact analysis.
- **Job/pipeline-level lineage**: Recording which specific orchestrated job run (with its associated code version, configuration, and execution timestamp) produced a given dataset version, connecting data lineage to the code and infrastructure that generated it.
- **Model lineage**: Extending lineage tracking to the model training process itself — recording which dataset version, feature-extraction code version, hyperparameters, and training environment produced a specific deployed model artifact.

### Lineage Graph Example

```mermaid
flowchart TD
    A[Raw Vibration Waveform v1.3] --> B[Envelope Analysis Feature Extraction v2.1]
    C[Maintenance Work Order Log v4.0] --> D[Fault Label Join Job v1.0]
    B --> E[Feature Dataset v5.2]
    D --> E
    E --> F[Bearing Fault Classifier Training Run 2026-08-14]
    F --> G[Deployed Model v3.0]
    G --> H[Production Fault Alerts]
```

This graph representation makes explicit, for any deployed model or alert, exactly which upstream data versions, transformation code versions, and training runs are responsible for that output — the foundation of an auditable "explain this decision" capability.

### Tooling Landscape

| Category | Example Tools | Primary Function |
| --- | --- | --- |
| Data version control | DVC, lakeFS, Delta Lake / Iceberg time travel | Versioning datasets and enabling retrieval of historical states |
| Lineage tracking / metadata | Apache Atlas, OpenLineage, Marquez | Capturing and visualizing data lineage graphs across pipeline stages |
| Orchestration-integrated lineage | Apache Airflow (with OpenLineage integration), Dagster (native asset lineage) | Automatically capturing lineage as a byproduct of pipeline execution |
| ML experiment/model tracking | MLflow, Weights & Biases | Tracking model training runs, linked datasets, hyperparameters, and resulting model artifacts |

[Inference] Orchestration frameworks with native or well-integrated lineage support (such as Dagster's asset-centric model, or Airflow combined with an OpenLineage integration) are often preferred over bolting on a separate lineage-tracking system after the fact, since lineage capture that is automatic and built into the pipeline execution itself is less prone to becoming stale or inconsistent compared to manually maintained documentation.

### Practical Implementation Sketch (Lightweight Metadata-Based Lineage)

```python
import json
import hashlib
from datetime import datetime, timezone

def compute_data_hash(file_path):
    """Compute a content hash to uniquely identify a dataset version."""
    hasher = hashlib.sha256()
    with open(file_path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            hasher.update(chunk)
    return hasher.hexdigest()


def record_lineage_entry(output_path, input_paths, transform_name, transform_version):
    """
    Record a lineage metadata entry describing which inputs and
    transformation logic produced a given output dataset.
    """
    lineage_record = {
        'output_dataset': output_path,
        'output_hash': compute_data_hash(output_path),
        'inputs': [
            {'path': p, 'hash': compute_data_hash(p)} for p in input_paths
        ],
        'transform_name': transform_name,
        'transform_version': transform_version,
        'executed_at': datetime.now(timezone.utc).isoformat()
    }

    lineage_log_path = output_path + '.lineage.json'
    with open(lineage_log_path, 'w') as f:
        json.dump(lineage_record, f, indent=2)

    return lineage_record

# Example usage
# record_lineage_entry(
#     output_path='gold_layer/asset_123_features_v5.parquet',
#     input_paths=['bronze_layer/asset_123_raw_v1.parquet',
#                  'warehouse/maintenance_log_v4.parquet'],
#     transform_name='envelope_analysis_feature_extraction',
#     transform_version='2.1'
# )
```

[Unverified] This sketch illustrates the conceptual structure of a lineage record; production-grade lineage systems generally use a dedicated metadata store and standardized schema (such as OpenLineage's specification) rather than per-file JSON sidecar files, to support querying and visualizing lineage graphs across an entire pipeline rather than inspecting individual file pairs manually.

### Versioning and Lineage for Model Training Data

A specific and high-value application in PdM is ensuring that a trained fault-classification or RUL model can always be traced back to an exact, reproducible training dataset:

- Recording the exact dataset version (via content hash, snapshot ID, or table-format version number) used for each training run.
- Recording the exact feature-extraction code version (e.g., a Git commit hash) applied to produce the training features.
- Storing this metadata alongside the resulting model artifact (commonly via an ML experiment tracking tool), so that any deployed model can be traced back to its precise data and code lineage on demand.

### Applications in Predictive Maintenance

- **Regulatory and safety audit trails**: Demonstrating, after an incident investigation, exactly what data and model version informed (or failed to trigger) a maintenance alert.
- **Debugging model performance degradation**: Determining whether a drop in model accuracy stems from a data schema change, a labeling process change, or genuine machinery behavior drift, by comparing lineage-tracked dataset versions across time.
- **Safe historical reprocessing**: When a bug is found in a feature-extraction algorithm, lineage tracking identifies precisely which downstream datasets, features, and models were derived from the affected version, enabling targeted reprocessing rather than a full pipeline re-run.
- **Cross-team collaboration and handoff**: In organizations where data engineering, data science, and maintenance engineering teams operate somewhat independently, lineage documentation reduces ambiguity about what a given dataset represents and where it originated.

### Limitations and Practical Considerations

- Comprehensive column-level lineage tracking can introduce meaningful engineering overhead and may not be justified for all datasets; many organizations start with coarser table/job-level lineage and add finer granularity only where audit or debugging needs demand it.
- Versioning large, high-frequency raw waveform datasets via full snapshots can become storage-prohibitive; delta-based or table-format time-travel approaches are generally more practical at scale.
- Lineage tracking is only as reliable as its integration into the actual pipeline execution; manually maintained lineage documentation that is not automatically generated as a byproduct of pipeline runs tends to drift out of sync with the real system over time.
- [Inference] The appropriate level of versioning and lineage rigor is generally proportional to the stakes of the decisions the data informs — a civic or safety-critical PdM deployment is likely to warrant more rigorous, automated lineage tracking than a lower-stakes, exploratory internal analytics project, though establishing good practices early is often easier than retrofitting them later.

### Next Steps

- ML Experiment Tracking and Model Registry Design (MLflow, Weights & Biases)
- Lakehouse Table Formats and Native Time-Travel Capabilities (Delta Lake, Apache Iceberg)
- OpenLineage Standard and Integration with Orchestration Frameworks
- Data Quality Validation and Sensor Fault Detection in Ingestion Pipelines
- Reproducible Machine Learning Pipeline Design for Regulated Industrial Contexts