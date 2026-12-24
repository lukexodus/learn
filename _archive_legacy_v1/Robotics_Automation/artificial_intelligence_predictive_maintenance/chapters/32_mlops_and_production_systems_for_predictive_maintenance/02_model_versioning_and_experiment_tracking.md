## Model Versioning and Experiment Tracking


### Definition and Conceptual Overview

Model Versioning and Experiment Tracking refer to the practices and tooling used to systematically record, organize, and retrieve every artifact and metadata element associated with machine learning model development — training data versions, hyperparameters, code versions, evaluation metrics, and the resulting trained model artifacts themselves. In predictive maintenance, where models are frequently retrained as new failure data accumulates and must satisfy strict validation criteria before replacing a production model, rigorous versioning and tracking are foundational to reproducibility, auditability, and safe champion-challenger comparison across model iterations.

### Why This Matters Specifically for Predictive Maintenance

**Key Points**

- **Long retraining cycles with sparse ground truth**: Because confirmed failure labels accumulate slowly, a given model may be retrained only periodically over months or years, making it essential to precisely reconstruct exactly which data and configuration produced any historical model version when investigating a production issue that surfaces long after training.
- **Regulatory and safety auditability**: In regulated industrial contexts, being able to demonstrate exactly which model version, trained on which data snapshot, produced a specific historical prediction that informed a maintenance decision may be a compliance requirement, not merely a best practice. [Inference: specific regulatory requirements vary by industry and jurisdiction and should be verified against applicable current regulations.]
- **Champion-challenger comparison integrity**: Rigorously comparing a retrained candidate model against the current production model (as covered under MLOps lifecycle for industrial AI) requires confidence that both models' training conditions, data versions, and evaluation methodology are precisely known and comparable.
- **Multi-site, multi-asset-class complexity**: Large industrial deployments often maintain many model variants simultaneously — different models per asset class, per plant site, or per equipment manufacturer — multiplying the versioning and tracking burden relative to a single-model deployment.

### Core Components

```mermaid
flowchart TB
    A[Experiment Tracking & Versioning System (svg_diagram)] --> B[Data Versioning]
    A --> C[Code Versioning]
    A --> D[Experiment Metadata Tracking]
    A --> E[Model Artifact Registry]
    A --> F[Lineage Graph]

    B --> B1[Dataset snapshots, schema versions]
    C --> C1[Training script/pipeline commit hash]
    D --> D1[Hyperparameters, metrics, environment]
    E --> E1[Serialized model files, versioned]
    F --> F1[Data->Code->Model->Deployment traceability]
```

### Data Versioning

**Key Points**

- **Dataset snapshotting**: Capturing an immutable, retrievable snapshot of the exact training dataset (including any relabeling or correction events) used for each model training run, since predictive maintenance datasets are frequently revised as new failure confirmations arrive or mislabeled events are corrected.
- **Schema and feature versioning**: Tracking changes to feature engineering logic itself (e.g., a revised vibration feature extraction window or a newly added sensor channel) separately from raw data versioning, since a model trained on an updated feature schema is not directly comparable to one trained on a prior schema even if the underlying raw sensor data is identical.
- **Tools**: Data version control systems (DVC, LakeFS, Delta Lake with time-travel capabilities) provide Git-like versioning semantics for datasets, typically storing lightweight pointers/metadata in version control while the actual data resides in object storage or a data lake.

**Example**

A representative DVC workflow for versioning a predictive maintenance training dataset alongside code in Git:

```bash
# Initialize DVC in an existing Git repository
dvc init

# Track a large training dataset with DVC instead of Git directly
dvc add data/bearing_vibration_training_v3.parquet

# Commit the small .dvc pointer file to Git, not the large dataset itself
git add data/bearing_vibration_training_v3.parquet.dvc .gitignore
git commit -m "Add bearing vibration training dataset v3 with relabeled failures"

# Push the actual dataset to remote storage (e.g., S3, Azure Blob)
dvc push
```

This produces a reproducible link between a specific Git commit and the exact dataset version used, so that checking out any historical commit also retrieves the precisely corresponding dataset state via `dvc pull`.

### Experiment Tracking

Experiment tracking systematically logs the configuration and results of each individual training run, enabling systematic comparison across many experimental iterations (different architectures, hyperparameters, feature sets) during model development.

**Example**

A representative experiment tracking workflow using MLflow for a bearing fault classifier:

```python
import mlflow
import mlflow.sklearn
from sklearn.ensemble import GradientBoostingClassifier
from sklearn.metrics import precision_score, recall_score, f1_score

mlflow.set_experiment("bearing_fault_classification")

with mlflow.start_run(run_name="gbm_v4_relabeled_data"):
    params = {
        "n_estimators": 300,
        "max_depth": 5,
        "learning_rate": 0.05
    }
    mlflow.log_params(params)
    mlflow.log_param("dataset_version", "bearing_vibration_training_v3")
    mlflow.log_param("feature_schema_version", "fft_features_v2")

    model = GradientBoostingClassifier(**params)
    model.fit(X_train, y_train)

    y_pred = model.predict(X_val)
    mlflow.log_metric("precision_fault_class", precision_score(y_val, y_pred, pos_label=1))
    mlflow.log_metric("recall_fault_class", recall_score(y_val, y_pred, pos_label=1))
    mlflow.log_metric("f1_fault_class", f1_score(y_val, y_pred, pos_label=1))

    mlflow.sklearn.log_model(model, "model", registered_model_name="bearing_fault_gbm")
```

**Key Points**

- **Log fault-class-specific metrics explicitly, not just aggregate accuracy**: Given severe class imbalance typical of failure detection datasets, experiment tracking should record precision/recall/F1 on the minority failure class as first-class tracked metrics, since aggregate accuracy across imbalanced classes can mask meaningful differences in the metric that actually matters operationally.
- **Log dataset and feature schema versions as experiment parameters**: Recording the exact dataset version identifier and feature schema version alongside conventional hyperparameters ensures that later comparison across experiments accounts for data changes, not just model configuration changes.
- **Log environment/dependency information**: Capturing library versions and computational environment details (e.g., via a logged `requirements.txt` snapshot or container image tag) supports reproducing a specific historical experiment's exact behavior, since library version differences can occasionally produce subtly different results even with identical code and data.

### Model Registry

A model registry centralizes storage and lifecycle management of trained model artifacts, distinct from experiment tracking's broader logging of all experimental runs — the registry specifically manages promoted, production-relevant model versions and their deployment lifecycle stage.

```mermaid
flowchart LR
    A[Experiment Run Produces Model (svg_diagram)] --> B{Meets Promotion Criteria?}
    B -->|No| C[Remains in Experiment Log Only]
    B -->|Yes| D[Register in Model Registry]
    D --> E[Stage: Staging/Candidate]
    E --> F{Passes Shadow-Mode Validation?}
    F -->|No| G[Archive/Reject]
    F -->|Yes| H[Stage: Production]
    H --> I{New Candidate Outperforms?}
    I -->|Yes| J[Stage: Archived]
    I -->|No| H
```

**Key Points**

- **Lifecycle stage tracking**: Model registries typically support explicit lifecycle stages (e.g., staging, production, archived), allowing clear tracking of which specific model version is currently live in production versus under evaluation versus retired.
- **Metadata linkage**: Each registered model version should retain linkage back to the exact experiment run, dataset version, and code commit that produced it, enabling full traceability from a production prediction back to its originating training conditions.
- **Deployment target association**: For predictive maintenance deployments spanning cloud and edge targets (as covered under edge cloud hybrid architectures), the registry should track which compiled/compressed artifact variant (e.g., an INT8-quantized `.tflite` file) corresponds to which underlying full-precision registered model, since the deployed edge artifact is a derived transformation of the registered model rather than an identical copy.

**Example**

Registering and promoting a model version using the MLflow Model Registry API:

```python
from mlflow.tracking import MlflowClient

client = MlflowClient()

# Register a specific run's model into the registry
model_uri = "runs:/<run_id>/model"
registered_model = mlflow.register_model(model_uri, "bearing_fault_gbm")

# Transition through lifecycle stages after validation
client.transition_model_version_stage(
    name="bearing_fault_gbm",
    version=registered_model.version,
    stage="Staging"
)

# After shadow-mode validation confirms improvement over current production model
client.transition_model_version_stage(
    name="bearing_fault_gbm",
    version=registered_model.version,
    stage="Production",
    archive_existing_versions=True
)
```

### Lineage and Traceability

**Key Points**

- **End-to-end lineage graph**: A complete lineage record connects raw sensor data ingestion, dataset versioning, feature engineering code, training code, experiment run, registered model version, and deployment instance into a single traceable chain, so that any production prediction can in principle be traced back to every upstream artifact that contributed to it.
- **Supporting incident investigation**: When a production model's behavior is questioned (e.g., a missed failure or an unexpected spike in false alarms), lineage traceability allows investigators to quickly determine exactly what data and configuration produced the currently deployed model, rather than reconstructing this information manually from scattered records.
- **Cross-referencing with MLOps monitoring**: Lineage tracking connects naturally to the production monitoring and retraining trigger mechanisms covered under the MLOps lifecycle for industrial AI, since a detected drift or performance degradation event should be traceable to a specific model version and, from there, back to its training lineage for root-cause investigation.

### Comparing Model Versions

| Comparison Dimension | What to Track | Why It Matters for Predictive Maintenance |
| --- | --- | --- |
| Fault-class recall/precision | Per-version metric values on a common held-out test set | Aggregate accuracy can obscure regression on the rare failure class |
| Training data version | Exact dataset snapshot identifier | New relabeled failures between versions can materially shift learned decision boundaries |
| Feature schema version | Feature engineering code version | A metric improvement may stem from feature changes rather than model architecture changes |
| Inference latency/model size | Measured on representative target hardware | Relevant when a new version must also satisfy edge deployment constraints |
| Shadow-mode agreement rate | Agreement between candidate and current production model on live data | Surfaces real-world behavioral differences beyond static validation set performance |

**Key Points**

- Comparisons across model versions should hold the evaluation dataset and methodology constant wherever possible, since comparing metrics computed on different test sets or with different evaluation code can produce misleading conclusions about genuine model improvement.
- When a new model version's headline metric improves but its training data has also changed, attributing the improvement specifically to the model change versus the data change requires either an ablation (evaluating the new model architecture on the old data version, and vice versa) or explicit acknowledgment that the comparison conflates both factors. [Inference: this decomposition is good experimental practice for isolating causal factors but is not always performed in practice due to the additional experiments required.]

### Common Pitfalls

- **Tracking only the winning experiment**: Failing to log failed or underperforming experimental runs discards valuable information about what was already tried, risking redundant future experimentation and losing insight into why certain approaches did not work.
- **Versioning code without versioning data**: Relying solely on Git commit history for reproducibility while treating datasets as mutable, unversioned files makes it impossible to exactly reconstruct historical training conditions once a dataset has been subsequently modified or relabeled.
- **Registry promotion without shadow-mode validation**: Promoting a new model version directly to production based solely on offline validation metrics, without a shadow-mode comparison period against live production data, risks deploying a model whose offline metrics do not translate to real-world performance.
- **Inconsistent metric definitions across experiments**: Changing how a metric is calculated (e.g., redefining what counts as a "true positive" failure window) between experiment logging sessions without clearly versioning that definitional change can make historical experiment comparisons silently invalid.

### Conclusion

Model Versioning and Experiment Tracking provide the reproducibility, auditability, and comparability foundation that the broader MLOps lifecycle for industrial AI depends on, particularly given predictive maintenance's characteristic long retraining cycles, sparse and evolving ground-truth labels, and potential regulatory scrutiny. Effective practice requires versioning data and feature schemas alongside code, systematically logging fault-class-specific metrics for every experimental run, maintaining a model registry with clear lifecycle stages and full lineage traceability, and performing rigorous, methodologically consistent comparisons across model versions before any production promotion decision.

**Related Topics**

- MLOps Lifecycle for Industrial AI
- Digital Twin Driven Prognostics
- Class Imbalance Handling in Fault Detection Datasets
- Champion-Challenger Model Evaluation Strategies
- Data Version Control Tools (DVC, LakeFS, Delta Lake)
- Shadow-Mode Deployment and Validation
- Regulatory Compliance and Auditability in Industrial AI
- Edge Model Artifact Management and Deployment Traceability