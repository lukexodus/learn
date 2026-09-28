## Software Engineering Best Practices for ML Code


### Overview

Machine learning code faces reliability challenges beyond typical software engineering: silent failures (a model that trains without errors but learns nothing useful), data-dependent bugs that don't manifest until deployment, and reproducibility demands that go beyond version-controlling source code. For predictive maintenance systems specifically, where model outputs may inform costly maintenance decisions or safety-critical shutdowns, disciplined software engineering practices are essential to producing trustworthy, maintainable, and auditable ML pipelines.

### Project Structure and Modularity

**Key Points**

A well-organized ML project separates concerns into distinct modules rather than monolithic notebooks or scripts, improving testability and reuse.



```
predictive_maintenance/
├── data/
│   ├── raw/
│   ├── processed/
├── src/
│   ├── data_loading.py
│   ├── feature_engineering.py
│   ├── models/
│   │   ├── lstm_rul.py
│   │   └── random_forest_classifier.py
│   ├── training.py
│   ├── evaluation.py
│   └── inference.py
├── tests/
│   ├── test_feature_engineering.py
│   └── test_data_loading.py
├── configs/
│   └── training_config.yaml
├── notebooks/
│   └── exploratory_analysis.ipynb
├── requirements.txt
└── README.md
```

[Inference] Separating exploratory notebook work from production-intended code (`src/`) is generally considered good practice because notebooks encourage out-of-order cell execution and hidden state that is difficult to reproduce reliably, whereas modular scripts/functions can be imported, tested, and version-controlled with clearer execution guarantees; the appropriate degree of separation depends on project maturity and team conventions.

### Configuration Management

Hardcoding hyperparameters, file paths, and thresholds directly in code makes experiments difficult to track and reproduce.

```yaml
# configs/training_config.yaml
model:
  type: lstm
  hidden_size: 64
  num_layers: 2
  dropout: 0.2

training:
  learning_rate: 0.001
  batch_size: 32
  num_epochs: 50
  early_stopping_patience: 5

data:
  window_size: 60
  horizon: 10
  train_split: 0.8
```

```python
import yaml

with open("configs/training_config.yaml") as f:
    config = yaml.safe_load(f)

model = RULPredictor(
    hidden_size=config["model"]["hidden_size"],
    num_layers=config["model"]["num_layers"]
)
```

### Testing ML Code

**Unit Tests for Data and Feature Logic**

Unlike model predictions themselves (which are inherently probabilistic and harder to assert against), the deterministic data-processing logic surrounding a model is straightforwardly unit-testable.

```python
import pytest
import pandas as pd
from src.feature_engineering import compute_rolling_features

def test_rolling_mean_computation():
    df = pd.DataFrame({"vibration_rms": [1.0, 2.0, 3.0, 4.0, 5.0]})
    result = compute_rolling_features(df, window=3)
    assert result["vib_roll_mean_3"].iloc[2] == pytest.approx(2.0)

def test_handles_missing_values():
    df = pd.DataFrame({"vibration_rms": [1.0, None, 3.0]})
    result = compute_rolling_features(df, window=2)
    assert not result["vib_roll_mean_2"].isna().all()

def test_empty_input_raises():
    with pytest.raises(ValueError):
        compute_rolling_features(pd.DataFrame(), window=3)
```

**Data Validation Tests**

```python
def test_schema_matches_expected(df):
    expected_columns = {"timestamp", "temperature", "vibration_rms", "pressure"}
    assert expected_columns.issubset(set(df.columns))

def test_no_unexpected_nulls(df):
    assert df["timestamp"].isnull().sum() == 0, "Timestamp column must never be null"

def test_value_ranges_physically_plausible(df):
    assert df["temperature"].between(-50, 300).all(), "Temperature outside plausible sensor range"
```

**Model Sanity Tests**

```python
def test_model_output_shape(trained_model, sample_batch):
    output = trained_model(sample_batch)
    assert output.shape == (sample_batch.shape[0], 1)

def test_model_overfits_tiny_dataset(model_factory, tiny_dataset):
    """A model that cannot overfit a handful of examples likely has a bug."""
    model = model_factory()
    loss = train_briefly(model, tiny_dataset, epochs=200)
    assert loss < 0.01
```

[Inference] The "overfit a tiny dataset" sanity check is a commonly cited debugging technique in the deep learning community for catching implementation bugs (incorrect loss computation, frozen gradients, data pipeline errors), on the reasoning that a correctly implemented model with sufficient capacity should be able to memorize a very small dataset; failure to do so strongly suggests a bug rather than a genuine capacity or data limitation.

### Reproducibility

```python
import random
import numpy as np
import torch

def set_seed(seed: int = 42):
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    # Some cuDNN operations are non-deterministic by default for performance;
    # disabling this trades some speed for determinism
    torch.backends.cudnn.deterministic = True
    torch.backends.cudnn.benchmark = False
```

[Unverified] Even with all seeds fixed, certain GPU floating-point operations may still produce run-to-run variation depending on hardware, driver, and library versions; the degree of achievable determinism is platform- and framework-version-specific rather than universally guaranteed by seed-setting alone.

Below is a Mermaid diagram (fenced per specification) illustrating a reproducible experiment tracking workflow:

```mermaid
flowchart TD
    A[Versioned Code: Git commit hash] --> D[Experiment Run]
    B[Versioned Config: YAML file] --> D
    C[Versioned Data: DVC hash or dataset snapshot] --> D
    D --> E[Fixed Random Seed]
    E --> F[Training Run]
    F --> G[Logged Metrics: MLflow/Weights and Biases]
    F --> H[Saved Model Artifact + Metadata]
    G --> I[Experiment Comparison Dashboard]
    H --> I
```

### Logging and Monitoring

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(name)s - %(levelname)s - %(message)s"
)
logger = logging.getLogger(__name__)

def train_epoch(model, dataloader, optimizer, criterion):
    total_loss = 0.0
    for batch_idx, (X, y) in enumerate(dataloader):
        optimizer.zero_grad()
        predictions = model(X)
        loss = criterion(predictions, y)
        loss.backward()
        optimizer.step()
        total_loss += loss.item()

        if batch_idx % 50 == 0:
            logger.info(f"Batch {batch_idx}: loss={loss.item():.4f}")

    avg_loss = total_loss / len(dataloader)
    logger.info(f"Epoch complete: avg_loss={avg_loss:.4f}")
    return avg_loss
```

**Avoiding `print()` for Production Code**: using the `logging` module instead of `print()` statements provides log levels (DEBUG/INFO/WARNING/ERROR), timestamps, and configurable output destinations (file, console, centralized logging service) — important when a predictive maintenance model runs unattended in production and issues must be diagnosed after the fact.

### Code Quality Tools

```bash
# Formatting: enforces consistent style automatically
black src/

# Linting: catches style issues and potential bugs
flake8 src/ --max-line-length=100

# Type checking: catches type errors before runtime
mypy src/

# Import sorting
isort src/
```

**Type Hints for ML Code**

```python
from typing import Optional
import pandas as pd
import numpy as np

def compute_rolling_features(
    df: pd.DataFrame,
    window: int,
    columns: Optional[list[str]] = None
) -> pd.DataFrame:
    """Compute rolling mean and std for specified columns.

    Args:
        df: Input DataFrame with sensor readings.
        window: Rolling window size in number of rows.
        columns: Columns to compute features for; defaults to all numeric columns.

    Returns:
        DataFrame with added rolling feature columns.

    Raises:
        ValueError: If df is empty.
    """
    if df.empty:
        raise ValueError("Input DataFrame cannot be empty")
    columns = columns or df.select_dtypes(include=np.number).columns.tolist()
    result = df.copy()
    for col in columns:
        result[f"{col}_roll_mean_{window}"] = df[col].rolling(window).mean()
    return result
```

[Fact] Type hints in Python are documented as optional, non-enforced-at-runtime annotations (unless explicitly validated by a library like `pydantic`) primarily intended to be checked statically by tools such as `mypy`, aiding readability and catching certain classes of bugs before execution rather than during it.

### Data and Model Validation Pipelines

```python
import great_expectations as ge  # example data validation framework

def validate_sensor_batch(df: pd.DataFrame) -> bool:
    checks = [
        df["vibration_rms"].between(0, 50).all(),
        df["temperature"].between(-50, 300).all(),
        df["timestamp"].is_monotonic_increasing,
        df.isnull().sum().sum() == 0,
    ]
    return all(checks)
```

**Model Validation Before Deployment**

```python
def validate_model_before_deploy(model, validation_set, min_f1_score=0.75):
    predictions = model.predict(validation_set.X)
    from sklearn.metrics import f1_score
    score = f1_score(validation_set.y, predictions)
    if score < min_f1_score:
        raise ValueError(f"Model F1={score:.3f} below deployment threshold {min_f1_score}")
    return score
```

### Dependency and Environment Management



```
# requirements.txt with pinned versions for reproducibility
numpy==1.26.4
pandas==2.2.1
scikit-learn==1.4.1
torch==2.2.1
pyyaml==6.0.1
```

```dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/ ./src/
COPY configs/ ./configs/
CMD ["python", "-m", "src.inference"]
```

[Inference] Pinning exact dependency versions (rather than using loose version ranges) is generally recommended for ML projects because subtle numerical differences between library versions (e.g., a change in a NumPy random number generator's default algorithm) can silently change model training results, though the appropriate strictness of pinning is a tradeoff against the maintenance burden of manually managing security updates.

### Code Review Considerations Specific to ML

**Key Points**

- **Data leakage review**: reviewers should specifically check that feature engineering and scaling are fit only on training data, never on validation/test data, and that time-series splits are chronological.
- **Metric appropriateness review**: for imbalanced fault-detection problems, reviewers should verify the reported metric (e.g., F1, precision-recall AUC) is appropriate rather than misleading accuracy on a heavily imbalanced dataset.
- **Randomness and reproducibility review**: verify random seeds are set and results are described with appropriate uncertainty (e.g., mean ± std over multiple runs) rather than a single run's result presented as definitive.

### Common Pitfalls

- **Notebook-only development with no corresponding tested modules**: logic that exists only in notebook cells is difficult to test, reuse, or review reliably, and hidden execution-order state can produce results that don't reproduce from a fresh run.
- **Fitting preprocessing statistics on the full dataset before splitting**: computing global mean/std for normalization on the entire dataset (rather than fitting only on the training set) leaks test-set information into training, inflating reported performance.
- **No data validation at pipeline boundaries**: silently accepting malformed, out-of-range, or missing sensor data without explicit validation checks allows corrupted data to propagate invisibly into model training or inference.
- **Overreliance on a single train/test split without cross-validation or multiple seeds**: reporting model performance from a single run can overstate confidence in results, particularly on smaller predictive maintenance datasets where fault events are rare.
- **Ignoring model staleness**: deploying a model once and never monitoring for data drift or performance degradation over time, even as equipment behavior, sensor calibration, or operating conditions change post-deployment.
- **Untracked manual changes to production configs or models**: modifying a deployed model's threshold or configuration directly without version control or a corresponding logged change makes later incident investigation difficult.

**Related Topics**

- Version Control with Git
- Experiment Tracking and Model Versioning (MLflow, DVC)
- CI/CD for Machine Learning Pipelines
- Model Deployment and Serving
- Data Cleaning and Preprocessing Techniques
- Monitoring and Drift Detection in Production ML Systems