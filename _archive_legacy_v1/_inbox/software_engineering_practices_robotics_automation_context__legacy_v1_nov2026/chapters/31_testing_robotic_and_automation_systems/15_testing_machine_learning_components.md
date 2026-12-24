## Testing Machine Learning Components


### Scope and Characteristics

An ML component is any software unit whose behavior is determined partly by parameters learned from data rather than fully by hand-written logic. In robotics and automation this includes:

- Perception models (object detection, segmentation, depth estimation, pose estimation)
- State estimators with learned elements (learned odometry, sensor fusion networks)
- Learned policies and planners (imitation learning, reinforcement learning, learned cost maps)
- Anomaly and fault detectors (predictive maintenance, visual defect inspection)
- Language and speech front ends for human-robot interaction

Conventional testing assumes a specification, a deterministic oracle, and exact expected outputs. ML components break each assumption:

| Property | Conventional software | ML component |
| --- | --- | --- |
| Specification | Written requirements, code | Implicit in training data and objective |
| Correctness | Binary per input | Statistical over a distribution |
| Oracle | Exact expected value | Labels (noisy, expensive) or relations between outputs |
| Determinism | Usually deterministic | Seeds, hardware, kernels, and library versions affect results |
| Regression | Behavior changes only when code changes | Behavior changes when data, seeds, hyperparameters, or dependencies change |
| Failure surface | Code paths | Input space regions (slices), distribution shift, rare events |

**Key Points**

- Test the whole ML system: data, pre/post-processing code, training procedure, model behavior, exported artifact, runtime integration, and production monitoring. The model weights are only one part.
- Replace exact-match assertions with statistical gates (confidence intervals, paired tests) and relational assertions (invariance, metamorphic relations).
- Evaluate on slices, not only aggregates. A global metric hides failures on rare but safety-relevant conditions (night, rain, occlusion, reflective surfaces).
- Fix randomness where possible, and where it cannot be fixed, assert with tolerances or repeated trials.
- Safety-critical claims such as "collision rate below a bound" need sample-size reasoning, not a handful of passing runs.

### Failure Modes Specific to ML Components

| Failure mode | Example in a robotic system | Primary test layer |
| --- | --- | --- |
| Data leakage | Consecutive video frames from one recording session appear in both train and test splits | Data tests |
| Label noise / wrong labels | Mislabelled defect images on an inspection line | Data tests, label audits |
| Preprocessing mismatch | Training normalizes with ImageNet statistics; deployment omits the step or swaps RGB/BGR | Unit and integration tests |
| Train/serve skew | Offline features computed from batch logs differ from online features computed from live streams | Integration tests |
| Silent numerical failure | NaN/Inf outputs after quantization, exploding gradients | Training sanity, export parity |
| Distribution shift | New warehouse lighting, new camera firmware, seasonal changes | Robustness tests, drift monitoring |
| Spurious correlations | Detector keys on floor markings rather than the object | Behavioral and slice tests |
| Over-confidence | High-confidence wrong predictions pass a naive confidence threshold downstream | Calibration tests |
| Temporal instability | Detections flicker between frames, destabilizing the tracker | Metamorphic and sequence tests |
| Compounding closed-loop error | Small perception bias causes drift in a learned controller | Closed-loop simulation |
| Resource regressions | Larger model misses its real-time deadline on the embedded target | Latency and memory tests |

### Test Strategy

The ML test pyramid orders test types by cost, speed, and realism. Lower layers run on every commit; upper layers run less often and on specialized infrastructure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-label="ML Test Pyramid (svg_diagram)">
<title>ML Test Pyramid (svg_diagram)</title>
<text x="20" y="30" font-family="sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">ML Test Pyramid (svg_diagram)</text>
<polygon points="230,60 290,60 325,105 195,105" fill="#f4b6b6" stroke="#333" stroke-width="1" />
<polygon points="195,105 325,105 360,150 160,150" fill="#f8cfa8" stroke="#333" stroke-width="1" />
<polygon points="160,150 360,150 395,195 125,195" fill="#f7e3a1" stroke="#333" stroke-width="1" />
<polygon points="125,195 395,195 430,240 90,240" fill="#cfe8b0" stroke="#333" stroke-width="1" />
<polygon points="90,240 430,240 465,285 55,285" fill="#b4e0d0" stroke="#333" stroke-width="1" />
<polygon points="55,285 465,285 500,330 20,330" fill="#b7d4f0" stroke="#333" stroke-width="1" />
<g font-family="sans-serif" font-size="13" fill="#1a1a1a" text-anchor="middle">
<text x="260" y="87">Field</text>
<text x="260" y="132">Sim / HIL</text>
<text x="260" y="177">Integration</text>
<text x="260" y="222">Evaluation &amp; Behavioral</text>
<text x="260" y="267">Training Sanity</text>
<text x="260" y="312">Data &amp; Code Units</text>
</g>
<g font-family="sans-serif" font-size="13" fill="#1a1a1a">
<text x="540" y="87">Shadow mode, canary, drift monitors</text>
<text x="540" y="132">Scenario catalog, seeded closed-loop runs</text>
<text x="540" y="177">Export parity, latency, pipeline contracts</text>
<text x="540" y="222">Golden-set gates, slices, invariance, OOD</text>
<text x="540" y="267">Overfit-one-batch, gradients, determinism</text>
<text x="540" y="312">Schema, leakage, preprocessing, NMS properties</text>
</g>
<text x="20" y="352" font-family="sans-serif" font-size="12" fill="#444">Top: fewest tests, slowest, most realistic. Base: most tests, fastest, run on every commit.</text>
</svg>

| Layer | Trigger | Typical runtime | Typical infrastructure |
| --- | --- | --- | --- |
| Data and code units | Every commit | Seconds | CPU CI runner |
| Training sanity | Every commit / PR | Seconds to minutes | CPU or small GPU |
| Evaluation and behavioral | PR, nightly, model candidate | Minutes to hours | GPU runner, versioned golden data |
| Integration | Model candidate | Minutes | Target-like hardware |
| Closed-loop simulation / HIL | Model candidate, nightly | Hours | Simulator farm, hardware bench |
| Field monitoring | Continuous | Continuous | Fleet telemetry |

### Test Environment and Determinism

Reproducibility is a precondition for meaningful regression tests. Sources of nondeterminism include random seeds, multi-threaded reductions, non-deterministic GPU kernels, data-loader worker ordering, and dependency version changes. Behavior varies by framework version, driver, and hardware, so pin versions and record the environment alongside every result.

**Example**

```python
# conftest.py
import os
import random

# Must be set before CUDA initialization for deterministic cuBLAS (PyTorch docs).
os.environ.setdefault("CUBLAS_WORKSPACE_CONFIG", ":4096:8")

import numpy as np
import pytest
import torch

SEED = 1234


@pytest.fixture(autouse=True)
def deterministic_seed():
    random.seed(SEED)
    np.random.seed(SEED)
    torch.manual_seed(SEED)
    torch.cuda.manual_seed_all(SEED)
    # warn_only avoids hard failures for ops lacking deterministic implementations.
    torch.use_deterministic_algorithms(True, warn_only=True)
    yield


@pytest.fixture(scope="session")
def golden():
    """Versioned, frozen evaluation set. Loader is project-specific.
    Returns dict with 'x' (inputs), 'y' (labels), 'meta' (slice tags per sample)."""
    return load_golden(version="2026-09-01")  # noqa: F821
```

Even with seeds fixed, exact bitwise equality across different hardware is not guaranteed. Use tolerances for numeric comparisons and statistical assertions for metrics.

### Data Tests

Data is a first-class artifact. Test it as rigorously as code.

**Checks to automate**

- **Schema:** column names, dtypes, tensor shapes, value ranges, units (meters vs millimeters), coordinate frames
- **Completeness:** null rates, missing sensor streams, timestamp gaps
- **Duplicates and near-duplicates:** inflate metrics when they straddle splits
- **Split leakage:** group by the correlated unit (recording session, robot, site), not by frame
- **Label sanity:** class balance, impossible labels (bounding boxes outside image, negative sizes), inter-annotator agreement where available
- **Distribution:** compare feature distributions between train, validation, and test, and between releases of a dataset

**Example**

```python
import pandas as pd
import numpy as np
import pytest


@pytest.fixture(scope="module")
def manifest() -> pd.DataFrame:
    return pd.read_parquet("data/manifest.parquet")


def test_schema(manifest):
    expected = {"frame_id": "object", "session_id": "object", "split": "object",
                "label": "int64", "sensor_id": "object", "timestamp_ns": "int64"}
    assert set(expected) <= set(manifest.columns)
    for col, dtype in expected.items():
        assert str(manifest[col].dtype) == dtype, f"{col}: {manifest[col].dtype}"


def test_no_session_leakage_across_splits(manifest):
    sessions = manifest.groupby("split")["session_id"].agg(set)
    assert sessions["train"].isdisjoint(sessions["test"])
    assert sessions["train"].isdisjoint(sessions["val"])
    assert sessions["val"].isdisjoint(sessions["test"])


def test_no_duplicate_frames(manifest):
    assert not manifest.duplicated(subset=["frame_id"]).any()


def test_label_range_and_balance(manifest):
    assert manifest["label"].between(0, 9).all()
    freq = manifest.loc[manifest.split == "train", "label"].value_counts(normalize=True)
    assert freq.min() > 0.01, f"class below 1% of train data: {freq.idxmin()}"


def test_timestamps_monotonic_within_session(manifest):
    for sid, g in manifest.sort_values("timestamp_ns").groupby("session_id"):
        assert g["timestamp_ns"].is_monotonic_increasing, sid
```

Libraries such as Great Expectations, Pandera, and TensorFlow Data Validation provide declarative versions of these checks. Their APIs change between releases, so consult the version you pin.

### Unit Tests for Non-Model Code

Pre-processing, post-processing, feature engineering, loss functions, and metric implementations are ordinary code and account for a large share of real-world ML defects. Test them conventionally and with property-based testing.

**Example: preprocessing contract**

```python
import numpy as np

MEAN = np.array([0.485, 0.456, 0.406], dtype=np.float32)
STD = np.array([0.229, 0.224, 0.225], dtype=np.float32)


def preprocess(img_u8: np.ndarray) -> np.ndarray:
    """HWC uint8 RGB -> CHW float32 normalized."""
    x = img_u8.astype(np.float32) / 255.0
    x = (x - MEAN) / STD
    return np.transpose(x, (2, 0, 1))


def test_preprocess_contract():
    img = np.random.default_rng(0).integers(0, 256, (480, 640, 3), dtype=np.uint8)
    out = preprocess(img)
    assert out.shape == (3, 480, 640)
    assert out.dtype == np.float32
    assert np.isfinite(out).all()


def test_preprocess_known_value():
    img = np.full((2, 2, 3), 255, dtype=np.uint8)
    out = preprocess(img)
    np.testing.assert_allclose(out[:, 0, 0], (1.0 - MEAN) / STD, rtol=1e-6)


def test_channel_order_matters():
    """Guards against silent RGB/BGR swaps."""
    img = np.zeros((1, 1, 3), dtype=np.uint8)
    img[..., 0] = 255  # pure red in RGB
    out = preprocess(img)
    assert out[0, 0, 0] > out[1, 0, 0]
```

**Example: property-based test for non-maximum suppression (NMS)**

NMS keeps the highest-scoring boxes and discards boxes that overlap a kept box above an IoU (intersection over union) threshold. Its invariants can be asserted for arbitrary inputs with the Hypothesis library. `nms` and `iou` are assumed to be project functions returning kept indices and a pairwise IoU.

```python
import numpy as np
from hypothesis import given, settings, strategies as st

from detector.postprocess import nms, iou  # project-specific

xywh = st.tuples(st.floats(0, 100), st.floats(0, 100), st.floats(1, 50), st.floats(1, 50))
detections = st.lists(st.tuples(xywh, st.floats(0, 1)), min_size=0, max_size=50)


@settings(max_examples=200, deadline=None)
@given(detections)
def test_nms_invariants(dets):
    boxes = np.array([[x, y, x + w, y + h] for (x, y, w, h), _ in dets],
                     dtype=np.float32).reshape(-1, 4)
    scores = np.array([s for _, s in dets], dtype=np.float32)
    thr = 0.5

    keep = list(nms(boxes, scores, iou_thr=thr))

    assert len(set(keep)) == len(keep)                       # no duplicates
    assert all(0 <= i < len(boxes) for i in keep)            # valid indices
    for a in range(len(keep)):                               # pairwise suppression holds
        for b in range(a + 1, len(keep)):
            assert iou(boxes[keep[a]], boxes[keep[b]]) <= thr + 1e-6
    if len(boxes):                                           # global top-scorer survives
        assert int(np.argmax(scores)) in keep or np.isclose(
            scores[keep].max(), scores.max())
```

### Training Sanity Tests

These are fast tests that catch broken training loops without full training runs.

| Test | What it detects |
| --- | --- |
| Overfit a single batch | Broken loss, label misalignment, frozen layers, optimizer misconfiguration |
| Gradient flow and finiteness | Detached graphs, dead layers, NaN/Inf |
| Output shape and dtype | Head/loss mismatch |
| Initial loss value | Wrong loss or label encoding; for $C$-class cross-entropy with uniform logits the expected initial loss is approximately $\ln C$ |
| Eval-mode determinism | Dropout or batch-norm left in training mode |
| Batch independence | Cross-sample leakage in eval mode (for example, batch statistics) |
| Parameter update | Parameters actually change after an optimizer step |

**Example**

```python
import math
import torch
import torch.nn.functional as F


def make_model(num_classes=10):
    return torch.nn.Sequential(
        torch.nn.Flatten(),
        torch.nn.Linear(3 * 32 * 32, 128),
        torch.nn.ReLU(),
        torch.nn.Linear(128, num_classes),
    )


def batch(n=16, c=10):
    g = torch.Generator().manual_seed(0)
    return torch.randn(n, 3, 32, 32, generator=g), torch.randint(0, c, (n,), generator=g)


def test_initial_loss_near_log_c():
    model, (x, y) = make_model(), batch()
    loss = F.cross_entropy(model(x), y).item()
    assert abs(loss - math.log(10)) < 0.7  # loose bound; depends on initialization


def test_overfit_single_batch():
    model, (x, y) = make_model(), batch()
    opt = torch.optim.Adam(model.parameters(), lr=1e-3)
    for _ in range(300):
        opt.zero_grad()
        loss = F.cross_entropy(model(x), y)
        loss.backward()
        opt.step()
    assert loss.item() < 0.05


def test_gradients_flow_and_are_finite():
    model, (x, y) = make_model(), batch()
    F.cross_entropy(model(x), y).backward()
    for name, p in model.named_parameters():
        assert p.grad is not None, f"no grad: {name}"
        assert torch.isfinite(p.grad).all(), f"non-finite grad: {name}"
        assert p.grad.abs().sum() > 0, f"zero grad: {name}"


def test_eval_mode_is_deterministic():
    model, (x, _) = make_model().eval(), batch()
    with torch.no_grad():
        torch.testing.assert_close(model(x), model(x))


def test_batch_independence_in_eval():
    model, (x, _) = make_model().eval(), batch()
    with torch.no_grad():
        full = model(x)
        single = torch.cat([model(x[i:i + 1]) for i in range(len(x))])
    torch.testing.assert_close(full, single, rtol=1e-4, atol=1e-5)
```

### Evaluation Gates and Statistical Assertions

A metric computed on a finite test set is an estimate. A gate such as `accuracy >= 0.92` with no uncertainty is either flaky or misleadingly lenient. Gate on confidence bounds, and compare candidate and baseline with paired tests.

#### Confidence intervals

For a pass/fail metric with $k$ successes in $n$ trials, the Wilson score interval has lower and upper bounds

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

where $\hat{p} = k/n$ and $z = 1.96$ for 95% confidence. For arbitrary metrics (mAP, F1, mean error), a bootstrap resampling interval is the general-purpose option.

```python
import numpy as np


def wilson_interval(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return 0.0, 1.0
    p = k / n
    denom = 1 + z**2 / n
    centre = p + z**2 / (2 * n)
    margin = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return (centre - margin) / denom, (centre + margin) / denom


def bootstrap_ci(per_sample: np.ndarray, stat=np.mean, n_boot=2000,
                 alpha=0.05, seed=0) -> tuple[float, float]:
    rng = np.random.default_rng(seed)
    n = len(per_sample)
    stats = np.empty(n_boot)
    for i in range(n_boot):
        idx = rng.integers(0, n, n)
        stats[i] = stat(per_sample[idx])
    return tuple(np.quantile(stats, [alpha / 2, 1 - alpha / 2]))
```

#### Absolute gate and paired regression test

Candidate and baseline are evaluated on the same samples, so the comparison is paired. McNemar's exact test examines only the discordant pairs: samples where exactly one model is correct.

```python
import numpy as np
from statsmodels.stats.contingency_tables import mcnemar


def test_absolute_accuracy_gate(golden_correct_candidate):
    k, n = int(golden_correct_candidate.sum()), len(golden_correct_candidate)
    lo, _ = wilson_interval(k, n)
    assert lo >= 0.92, f"95% lower bound {lo:.4f} below 0.92 (acc={k/n:.4f}, n={n})"


def test_no_significant_regression_vs_baseline(correct_baseline, correct_candidate):
    base_only = int(np.sum(correct_baseline & ~correct_candidate))   # candidate regressions
    cand_only = int(np.sum(~correct_baseline & correct_candidate))   # candidate improvements
    result = mcnemar([[0, base_only], [cand_only, 0]], exact=True)
    worse = base_only > cand_only and result.pvalue < 0.05
    assert not worse, (f"significant regression: base_only={base_only}, "
                       f"cand_only={cand_only}, p={result.pvalue:.4f}")
```

#### Slice-based gates

Aggregate metrics hide localized failures. Define slices from metadata (lighting, weather, object size, distance band, sensor) and gate each one. Slice thresholds below are illustrative and must come from requirements.

```python
import numpy as np
import pytest

SLICE_MIN_RECALL = {"night": 0.85, "rain": 0.88, "occluded": 0.80, "small_object": 0.75}


@pytest.mark.parametrize("slice_name,min_recall", SLICE_MIN_RECALL.items())
def test_slice_recall(slice_name, min_recall, golden, hits):
    mask = np.array([slice_name in tags for tags in golden["meta"]["tags"]])
    assert mask.sum() >= 100, f"slice '{slice_name}' too small to gate reliably"
    lo, _ = wilson_interval(int(hits[mask].sum()), int(mask.sum()))
    assert lo >= min_recall, f"{slice_name}: lower bound {lo:.3f} < {min_recall}"
```

#### Calibration

A calibrated model's confidence matches its empirical accuracy. Downstream logic (stop-if-uncertain, hand-off to a human, fallback planners) depends on this. Expected calibration error (ECE) with $M$ equal-width confidence bins $B_m$ over $n$ samples is

$$\text{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{n}\,\bigl|\text{acc}(B_m) - \text{conf}(B_m)\bigr|$$

```python
import numpy as np


def expected_calibration_error(conf: np.ndarray, correct: np.ndarray, n_bins: int = 15) -> float:
    edges = np.linspace(0, 1, n_bins + 1)
    idx = np.digitize(conf, edges[1:-1])  # bin index 0..n_bins-1
    ece = 0.0
    for b in range(n_bins):
        m = idx == b
        if m.any():
            ece += m.mean() * abs(correct[m].mean() - conf[m].mean())
    return float(ece)


def test_calibration(conf, correct):
    assert expected_calibration_error(conf, correct) < 0.05  # illustrative threshold
```

ECE depends on binning and sample size, so compare it across model versions using identical binning.

### Behavioral Testing

Behavioral testing (popularized for NLP as CheckList) specifies expected behavior through capability-oriented tests without requiring a label for every input.

| Test type | Definition | Robotics example |
| --- | --- | --- |
| Minimum Functionality Test (MFT) | Small curated set the model must essentially always get right | Detect a standard-size pallet in clean, well-lit, unoccluded scenes |
| Invariance (INV) | Label-preserving perturbation must not change the prediction | Small brightness shift, sensor noise, JPEG re-compression |
| Directional expectation (DIR) | Perturbation must move output in a known direction | Moving an obstacle closer must not decrease predicted collision risk |

**Example**

```python
import torch


@torch.no_grad()
def predict(model, x):
    return model(x).argmax(dim=1)


def test_invariance_to_small_brightness_shift(model, images):
    model.eval()
    base = predict(model, images)
    for delta in (-0.08, 0.08):
        shifted = torch.clamp(images + delta, 0.0, 1.0)
        agreement = (predict(model, shifted) == base).float().mean().item()
        assert agreement >= 0.97, f"delta={delta}: agreement {agreement:.3f}"


@torch.no_grad()
def test_risk_is_monotone_in_obstacle_distance(risk_model, scenes_by_distance):
    """scenes_by_distance: list of tensors, same scene with obstacle at decreasing range."""
    risks = [risk_model(s).mean().item() for s in scenes_by_distance]
    violations = sum(r2 < r1 - 0.02 for r1, r2 in zip(risks, risks[1:]))
    assert violations == 0, f"non-monotone risk sequence: {risks}"
```

### Metamorphic Testing

A metamorphic relation (MR) is a known relationship between the outputs of related inputs. It addresses the oracle problem: the correct output for a given input may be unknown, but how the output must change under a transformation is known.

| Component | Transformation | Expected relation |
| --- | --- | --- |
| Image classifier | Small rotation, crop, color jitter | Same class |
| Object detector | Horizontal flip | Boxes mirrored: $x \mapsto W - x$ |
| Steering regressor (symmetric training data) | Horizontal flip | $\hat{s}(\text{flip}(x)) \approx -\hat{s}(x)$ |
| Point-cloud detector | Rigid rotation about the vertical axis | Boxes rotate by the same angle |
| Odometry model | Reverse the frame order | Estimated motion approximately negated |
| Speech command model | Add low-level background noise | Same command |
| Temporal tracker | Drop one frame from a sequence | Track identity preserved |

An MR holds only under preconditions (for example, a flip relation applies if the training distribution is mirror-symmetric). Assert MRs as a statistical bound across a dataset, not on every sample.

```python
import torch


@torch.no_grad()
def test_flip_negates_steering(steer_model, images):
    """Precondition: training data and augmentation are left/right symmetric."""
    steer_model.eval()
    s = steer_model(images).squeeze(-1)
    s_flip = steer_model(torch.flip(images, dims=[-1])).squeeze(-1)
    err = (s + s_flip).abs()
    assert err.quantile(0.95).item() < 0.05      # 95th percentile within tolerance (radians)
    assert err.mean().item() < 0.02
```

Metamorphic tests need no labels, so they can run over large unlabeled corpora, including data collected from the field.

### Robustness and Out-of-Distribution Testing

#### Corruption sweeps

Evaluate degradation curves over a severity parameter instead of a single pass/fail point. The expected curve should be monotone and graceful, without a cliff.

```python
import numpy as np
import pytest
import torch

MIN_ACC_BY_SIGMA = {0.00: 0.93, 0.02: 0.91, 0.05: 0.86, 0.10: 0.75}  # illustrative requirements


@pytest.mark.parametrize("sigma,min_acc", MIN_ACC_BY_SIGMA.items())
@torch.no_grad()
def test_gaussian_noise_degradation(model, golden, sigma, min_acc):
    model.eval()
    x, y = golden["x"], golden["y"]
    g = torch.Generator().manual_seed(7)
    noisy = torch.clamp(x + sigma * torch.randn(x.shape, generator=g), 0, 1)
    correct = (model(noisy).argmax(1) == y).numpy()
    lo, _ = wilson_interval(int(correct.sum()), len(correct))
    assert lo >= min_acc
```

#### Sensor degradation and faults

Robotic perception stacks face failures that benchmark datasets rarely contain. Include fault-injection tests:

- Frozen frame (repeated timestamp and content)
- Dropped modality (camera black, LiDAR returns missing)
- Lens contamination (occluding blob), glare, motion blur
- Timestamp jitter and inter-sensor desynchronization
- Calibration drift (extrinsic perturbation of a few degrees)

The assertion for these tests is usually **safe degradation** rather than accuracy: confidence drops, an uncertainty or health flag is raised, or the system falls back to a conservative mode.

#### Out-of-distribution (OOD) detection

If the system relies on an OOD or uncertainty monitor, test the monitor as a component. Measure the area under the ROC curve (AUROC) separating in-distribution validation data from curated OOD data, and report the true-positive rate at a fixed false-positive rate, since the operating point is what matters downstream.

```python
from sklearn.metrics import roc_auc_score
import numpy as np


def test_ood_detector_separates_known_ood(scores_id, scores_ood):
    y = np.r_[np.zeros(len(scores_id)), np.ones(len(scores_ood))]
    s = np.r_[scores_id, scores_ood]  # higher = more OOD
    assert roc_auc_score(y, s) >= 0.95  # illustrative threshold


def test_ood_detector_tpr_at_fixed_fpr(scores_id, scores_ood):
    thr = np.quantile(scores_id, 0.95)       # 5% false-positive rate on ID data
    tpr = float((scores_ood > thr).mean())
    assert tpr >= 0.80
```

#### Adversarial robustness

Adversarial perturbations (for example, projected gradient descent attacks) probe worst-case sensitivity. For physical systems, physically realizable perturbations (stickers, patterns, lighting) are more relevant than pixel-level perturbations. Whether adversarial testing is in scope depends on the threat model; include it when an adversary can influence the sensed environment.

#### Coverage criteria

Structural coverage metrics for neural networks (for example, neuron coverage) have been proposed as analogues to code coverage. Their correlation with fault detection and with real-world input diversity is contested in the research literature, so treat them as exploratory diagnostics and not as release criteria. Scenario and requirement coverage (the operational design domain dimensions exercised by tests) is generally the more defensible measure for robotic systems.

### Integration Testing of the Exported Model

The artifact that runs on the robot is typically not the framework checkpoint that was evaluated. Conversion (ONNX, TensorRT, TFLite, OpenVINO), quantization, and runtime differences can change outputs. Test the deployed artifact itself.

#### Export parity

```python
import numpy as np
import onnxruntime as ort
import torch


def test_onnx_export_parity(model, tmp_path):
    model.eval()
    sample = torch.randn(1, 3, 224, 224)
    path = tmp_path / "model.onnx"
    torch.onnx.export(model, sample, str(path),
                      input_names=["input"], output_names=["output"],
                      dynamic_axes={"input": {0: "batch"}, "output": {0: "batch"}},
                      opset_version=17)  # opset support varies by exporter/runtime version

    sess = ort.InferenceSession(str(path), providers=["CPUExecutionProvider"])
    with torch.no_grad():
        ref = model(sample).numpy()
    out = sess.run(None, {"input": sample.numpy()})[0]
    np.testing.assert_allclose(ref, out, rtol=1e-3, atol=1e-5)  # tolerances are empirical per model


def test_onnx_dynamic_batch(model, tmp_path):
    """Exercise batch sizes other than the one traced during export."""
    ...
```

#### Quantized and compiled models

Raw output tensors will differ after quantization, so assertions on elementwise closeness are usually too strict. Instead:

- Re-run the full evaluation gate (task metric with confidence bounds) on the quantized artifact
- Gate on the maximum allowed metric drop relative to the full-precision model
- Compare per-slice drops, because quantization damage is often concentrated in rare slices
- Check for non-finite outputs on adversarial-range inputs (saturated pixels, zero images)

#### Latency, memory, and throughput

Real-time constraints are functional requirements. Measure on the target hardware with warm-up, many iterations, and tail percentiles. Results on CI hardware are only proxies for the robot's computer.

```python
import time
import numpy as np


def test_p99_latency_budget(session, sample_input):
    for _ in range(20):                         # warm-up: caches, lazy init, clocks
        session.run(None, sample_input)
    times_ms = []
    for _ in range(500):
        t0 = time.perf_counter()
        session.run(None, sample_input)
        times_ms.append((time.perf_counter() - t0) * 1e3)
    p50, p99 = np.percentile(times_ms, [50, 99])
    assert p99 < 25.0, f"p99={p99:.2f} ms exceeds 25 ms budget (p50={p50:.2f} ms)"
```

#### Pipeline contract tests

- Input contract: image resolution, color space, normalization, tensor layout, frame rate
- Output contract: coordinate frame, units, confidence semantics, class-index mapping
- Version contract: model file hash, label map hash, and preprocessing version recorded together and checked at load time
- Failure contract: behavior on empty, malformed, or late input (the component must return a defined error state, not crash or emit stale data)

### Simulation-Based and Hardware-in-the-Loop Testing

Offline metrics measure open-loop prediction quality. A robot acts on predictions, and its actions change future inputs, so errors compound. Closed-loop testing in simulation (for example Gazebo, NVIDIA Isaac Sim, CARLA, or a custom simulator) and hardware-in-the-loop (HIL) benches evaluate system-level outcomes.

**Key elements**

- **Scenario catalog:** declarative, versioned scenario definitions (map, actors, lighting, sensor noise, initial conditions, fault injections) with parameter ranges
- **Seeded randomization:** every run records its seed so failures can be replayed
- **System-level metrics:** task success rate, collision count, minimum clearance, time-to-goal, intervention rate, deadline misses
- **Replay of field logs:** convert recorded failures into regression scenarios
- **Sim-to-real gap awareness:** a simulator is a model of the world; passing in simulation does not establish real-world safety [Inference: gap magnitude depends on simulator fidelity and the specific sensor modalities].

**Example: seeded scenario sweep with statistical gating**

```python
import numpy as np
import pytest

SCENARIOS = ["aisle_clear", "aisle_pedestrian_crossing", "low_light_dock", "reflective_floor"]
SEEDS = range(200)


def run_scenario(name: str, seed: int) -> dict:
    """Project-specific: launches the simulator + full stack, returns outcome metrics, e.g.
    {'success': bool, 'collisions': int, 'min_clearance_m': float}."""
    ...


@pytest.mark.slow
@pytest.mark.parametrize("scenario", SCENARIOS)
def test_closed_loop_success_rate(scenario):
    results = [run_scenario(scenario, s) for s in SEEDS]
    successes = sum(r["success"] for r in results)
    lo, _ = wilson_interval(successes, len(results))
    assert lo >= 0.95, f"{scenario}: success lower bound {lo:.3f}"
    assert sum(r["collisions"] for r in results) == 0
    assert min(r["min_clearance_m"] for r in results) > 0.30  # illustrative safety margin
```

**Sample-size reasoning for rare failures.** If $n$ independent trials contain zero failures, the one-sided 95% upper bound on the failure probability is approximately $3/n$ (the "rule of three"). Demonstrating a failure rate below $10^{-3}$ at 95% confidence therefore requires roughly $3000$ failure-free independent trials. Simulated trials are only as independent and representative as the scenario sampling, so this is a lower bound on the evidence needed. For ROS 2 systems, the `launch_testing` package can orchestrate node launches and assertions around live processes; consult the documentation for the distribution in use.

**Standards context.** Safety assurance of ML-enabled robotic and automotive systems is addressed by standards and guidance such as ISO 10218 and ISO/TS 15066 (industrial and collaborative robots), ISO 26262 and ISO 21448 (SOTIF) and UL 4600 (autonomous products), and ISO/PAS 8800 (AI in road vehicles). Applicability and required evidence depend on the domain and jurisdiction; verify against the current edition before relying on any of them.

### Production Monitoring and Drift Detection

Pre-deployment tests sample a past distribution. Production monitoring tests the assumption that the future resembles it.

**Signals to monitor**

- Input statistics (brightness histogram, point density, sensor noise floor)
- Embedding or feature distributions
- Output statistics (class frequencies, confidence histogram, detection counts per frame)
- Downstream outcomes (intervention rate, task failures, human overrides)
- Delayed ground truth, when obtainable (operator corrections, QA inspection results)

**Drift statistics**

The Population Stability Index (PSI) over bins $i$ with reference proportion $e_i$ and live proportion $a_i$ is

$$\text{PSI} = \sum_{i}(a_i - e_i)\ln\frac{a_i}{e_i}$$

Common rules of thumb treat PSI below 0.1 as stable and above 0.25 as significant shift. These cutoffs are conventions, not statistical guarantees, and should be calibrated against the system's observed sensitivity. The two-sample Kolmogorov-Smirnov test is a nonparametric alternative for one-dimensional features.

```python
import numpy as np
from scipy.stats import ks_2samp


def psi(expected: np.ndarray, actual: np.ndarray, bins: int = 10, eps: float = 1e-6) -> float:
    edges = np.quantile(expected, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    e = np.histogram(expected, edges)[0] / len(expected)
    a = np.histogram(actual, edges)[0] / len(actual)
    e, a = np.clip(e, eps, None), np.clip(a, eps, None)
    return float(np.sum((a - e) * np.log(a / e)))


def check_drift(reference: np.ndarray, live: np.ndarray) -> dict:
    stat, p = ks_2samp(reference, live)
    return {"psi": psi(reference, live), "ks_stat": float(stat), "ks_p": float(p)}


def test_drift_detector_flags_synthetic_shift():
    rng = np.random.default_rng(0)
    ref = rng.normal(0.0, 1.0, 20_000)
    assert check_drift(ref, rng.normal(0.0, 1.0, 5_000))["psi"] < 0.1
    assert check_drift(ref, rng.normal(0.8, 1.0, 5_000))["psi"] > 0.25
```

Test the monitor itself with synthetic shifts, as above, so that alert thresholds are validated before they are needed.

**Deployment strategies**

- **Shadow mode:** the new model runs on live inputs but its outputs are logged and not acted on; compare against the incumbent model and, where available, ground truth
- **Canary:** a small fraction of the fleet or a low-risk site runs the new model with automatic rollback criteria
- **Data flywheel:** low-confidence, disagreement, and intervention cases are routed to labeling and added to the golden set and scenario catalog

### Continuous Integration Pipeline

```mermaid
flowchart TD
    A["Commit / PR"] --> B["Static checks and code unit tests"]
    B --> C["Data validation: schema, leakage, drift vs reference"]
    C --> D["Training sanity: overfit batch, gradients, determinism"]
    D --> E["Evaluation gate: golden set, slices, calibration, paired regression test"]
    E --> F["Behavioral suite: invariance, metamorphic, robustness, OOD"]
    F --> G["Export and integration: parity, quantized metrics, latency, memory"]
    G --> H["Closed-loop simulation: seeded scenario sweep"]
    H --> I["Hardware-in-the-loop bench"]
    I --> J["Shadow mode on fleet"]
    J --> K["Canary rollout"]
    K --> L["Production monitoring"]
    L -->|"failures, low-confidence cases"| M["Triage, labeling, new scenarios"]
    M --> C
    E -->|"gate fails"| X["Block and report"]
    F -->|"gate fails"| X
    G -->|"gate fails"| X
    H -->|"gate fails"| X
```

**Recommended CI configuration**

- Mark tests by cost (`@pytest.mark.slow`, `@pytest.mark.gpu`, `@pytest.mark.hil`) and select subsets per trigger
- Store every evaluation result (metrics, confidence bounds, slice tables, seeds, data version, code commit, environment hash) as a versioned report so regressions can be bisected
- Version datasets and golden sets immutably; changing a golden set is a reviewed change with a recorded reason
- Treat gate thresholds as requirements with owners, not as numbers tuned until the build passes

**Output**

Illustrative pytest summary for a failing candidate (values are examples, not measurements):

```text
tests/test_data.py ......................                                  [ 18%]
tests/test_training_sanity.py ......                                       [ 23%]
tests/test_eval_gates.py ..F...F.                                          [ 41%]
tests/test_behavioral.py ......                                            [ 53%]
tests/test_export.py ...                                                   [ 61%]

FAILED tests/test_eval_gates.py::test_slice_recall[night-0.85] -
  AssertionError: night: lower bound 0.812 < 0.85
FAILED tests/test_eval_gates.py::test_no_significant_regression_vs_baseline -
  AssertionError: significant regression: base_only=41, cand_only=19, p=0.0054
```

The aggregate accuracy may have improved while the night slice and paired comparison fail, which is the case these gates are designed to catch.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Splitting by frame instead of session | Inflated test metrics from near-duplicate frames | Group-aware splits; leakage tests |
| Tuning thresholds on the test set | Optimistic estimates, hidden overfitting to the benchmark | Separate validation set for tuning; refresh or rotate the golden set |
| Single aggregate metric | Slice failures go unnoticed | Slice gates with minimum slice sizes |
| Point estimates as gates | Flaky or leniently passing builds | Confidence-bound and paired-test gates |
| Evaluating only the framework checkpoint | Deployed artifact differs from tested model | Test the exported, quantized, runtime-loaded artifact |
| CI hardware latency as proxy | Misses real deadline violations | Benchmark on target hardware; budget with margin |
| Tests that depend on unseeded randomness | Flaky pipeline, ignored failures | Seed control, tolerances, repeated trials with statistical assertions |
| Only open-loop evaluation | Misses compounding closed-loop errors | Closed-loop simulation and HIL |
| Stale golden set | Metrics no longer reflect field conditions | Data flywheel; periodic review of slices and scenarios |
| Assuming metamorphic relations hold unconditionally | False failures | Document preconditions; assert as statistical bounds |

### Test Planning Checklist

1. Define requirements as measurable statements per slice and per scenario (metric, threshold, confidence level, sample size).
2. Assemble versioned golden sets with slice metadata, and a scenario catalog with seeded generators.
3. Automate data, unit, and training sanity tests in the commit-level pipeline.
4. Implement evaluation gates with confidence bounds, paired baseline comparison, calibration, and slice thresholds.
5. Add behavioral, metamorphic, robustness, and fault-injection suites.
6. Test the deployed artifact for parity, quantized-task metrics, latency, and memory on target hardware.
7. Run seeded closed-loop simulation and HIL, with sample sizes justified by the failure rates to be bounded.
8. Instrument production with drift, output, and outcome monitors; validate the monitors with synthetic shifts.
9. Feed field failures back into datasets, golden sets, and scenarios.

**Related Topics**

- Test oracle problem and metamorphic relation discovery
- Property-based testing with Hypothesis
- Dataset versioning and data contracts
- Model cards and evaluation reports
- Uncertainty estimation (ensembles, MC dropout, conformal prediction) and its validation
- Simulation fidelity and sim-to-real gap analysis
- ROS 2 `launch_testing` and integration test orchestration
- Hardware-in-the-loop bench design
- Safety cases and assurance arguments for ML components
- Shadow deployment, canary release, and rollback automation
- Concept drift handling and retraining triggers
- Adversarial and physically realizable attack testing