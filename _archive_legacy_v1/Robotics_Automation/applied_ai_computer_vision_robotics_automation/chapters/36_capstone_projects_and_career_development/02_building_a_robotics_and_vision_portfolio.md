## Building a Robotics and Vision Portfolio


A robotics and computer vision portfolio is a curated, verifiable body of work that demonstrates you can take a perception or autonomy problem from problem statement through data, modeling, integration, evaluation, and deployment on real or simulated hardware. Hiring managers, graduate admissions committees, and open-source maintainers judge portfolios on **evidence of engineering judgment**: reproducibility, quantitative evaluation, honest failure analysis, and system-level thinking, not only on whether a demo video looks impressive.

### Purpose and Audience

A portfolio serves several audiences, each scanning for different signals.

| Audience | What they look for | Time spent |
| --- | --- | --- |
| Recruiter / HR screen | Clear role fit, links that work, recognizable technologies | 30-90 seconds |
| Hiring engineer | Code quality, reproducibility, evaluation rigor, system integration | 10-30 minutes |
| Research lab / grad admissions | Problem framing, ablations, reading of prior work, writing clarity | 15-45 minutes |
| Open-source maintainer | Contribution hygiene, tests, communication style | Per-PR |
| Startup founder | Speed of execution, end-to-end ownership, hardware pragmatism | 5-15 minutes |

**Key Points**

- Optimize the first 60 seconds: a one-line summary, a hero GIF/video, and a metrics table per project.
- Depth beats breadth: 3-5 well-documented projects outperform 15 half-finished repositories.
- Every claim should be backed by an artifact: a metric, a video, a log, a dataset card, or a test.
- Show the failure modes. Engineers who can characterize where a system breaks are trusted more than those who only show successes.

### Portfolio Architecture

A portfolio typically has three layers: a landing page, project case studies, and the underlying repositories and artifacts.

```mermaid
flowchart TD
    A[Landing Page / README Profile] --> B[Project Case Study 1]
    A --> C[Project Case Study 2]
    A --> D[Project Case Study 3]
    A --> E[Writing / Talks / Papers]
    A --> F[Open-Source Contributions]
    B --> B1[Repository + CI]
    B --> B2[Demo Video / GIF]
    B --> B3[Dataset Card + Model Card]
    B --> B4[Evaluation Report]
    B --> B5[Hardware BOM + CAD/Wiring]
    C --> C1[Repository + CI]
    C --> C2[Sim + Real Results]
```

### Choosing the Right Project Mix

A strong portfolio covers a spread of competencies so that a reviewer can locate the skill they care about. Aim for coverage across these axes rather than five variations of the same classifier.

| Competency axis | Example project | Signals demonstrated |
| --- | --- | --- |
| Classical perception | Camera calibration + AprilTag pose estimation pipeline | Geometry, OpenCV, coordinate frames |
| Deep learning perception | Object detection or segmentation fine-tuned on a custom dataset | Data curation, training, evaluation |
| State estimation | Visual-inertial odometry or EKF sensor fusion | Probabilistic reasoning, filtering |
| SLAM / mapping | Monocular or RGB-D SLAM on a mobile robot | System integration, drift analysis |
| Planning and control | Visual servoing, grasp planning, or navigation stack | Closed-loop behavior |
| Systems and deployment | ROS 2 nodes, Jetson deployment, TensorRT optimization | Latency, throughput, profiling |
| Sim-to-real | Domain randomization in Isaac Sim / Gazebo, transferred to hardware | Robustness thinking |
| Data engineering | Auto-labeling, dataset versioning, active learning loop | MLOps maturity |

**Guideline for a 4-project portfolio**

1. One **flagship end-to-end system** (perception + planning/control on hardware or high-fidelity sim).
2. One **deep-dive perception project** with rigorous benchmarking and ablations.
3. One **systems/optimization project** (edge deployment, latency profiling, quantization).
4. One **reproduction or extension of a published paper**, showing you can read and validate research.

### Anatomy of a Project Case Study

Each project should follow a predictable template so reviewers can skim quickly.

```plaintext
project-name/
├── README.md               # Case study: problem, approach, results, lessons
├── docs/
│   ├── architecture.md     # System diagram, data flow, frame conventions
│   ├── evaluation.md       # Metrics, protocol, baselines, ablations
│   └── failure_analysis.md # Known failure modes with examples
├── src/                    # Library code (importable, typed, tested)
├── scripts/                # Train / eval / export / demo entry points
├── configs/                # YAML/Hydra configs, one per experiment
├── tests/                  # Unit + integration tests
├── data/
│   ├── README.md           # Dataset card: source, license, splits, stats
│   └── download.sh         # Reproducible data fetch (never commit large data)
├── models/
│   └── MODEL_CARD.md       # Intended use, training data, metrics, limits
├── hardware/               # BOM, wiring diagram, CAD, calibration files
├── docker/                 # Dockerfile + compose for reproducible runtime
├── media/                  # Hero GIF, plots, screenshots
├── pyproject.toml
└── .github/workflows/ci.yml
```

#### README Case Study Template

```markdown
# Project Title: One-line value statement

![hero](media/hero.gif)

## TL;DR
- Problem: What real task does this solve, and why is it hard?
- Approach: 2-3 sentence method summary.
- Result: Headline metric(s) vs. a baseline.
- Stack: ROS 2 Humble, PyTorch, TensorRT, Jetson Orin Nano, etc.

## Problem Statement
Constraints (latency budget, compute, sensor suite, environment).

## System Architecture
Diagram + explanation of each module and its interfaces.

## Data
Source, size, labeling protocol, splits, known biases.

## Method
Model/algorithm choices and *why* alternatives were rejected.

## Results
| Method | mAP@0.5 | Latency (ms) | Power (W) |
|---|---|---|---|
| Baseline | ... | ... | ... |
| Ours | ... | ... | ... |

## Ablations and Failure Analysis
What broke, why, and what you would do next.

## Reproduce
Exact commands, versions, hardware requirements.

## Lessons Learned / Future Work
```

### Demonstrating Engineering Rigor

#### Reproducibility

Reviewers frequently try to run your code. Make that painless and deterministic.

- Pin dependencies (`uv.lock`, `poetry.lock`, or `requirements.txt` with hashes) and container images by digest where practical.
- Provide a single-command path: `make setup && make demo`.
- Seed random number generators and log seeds, but note that GPU nondeterminism may still cause small metric variation across hardware and library versions.
- Version datasets with DVC, Hugging Face Datasets, or checksummed download scripts.

```python
import os
import random

import numpy as np
import torch


def seed_everything(seed: int = 42) -> None:
    """Seed Python, NumPy, and PyTorch RNGs for repeatable experiments.

    Note: full bitwise determinism on GPU may also require deterministic
    algorithms and can reduce throughput; behavior may vary by CUDA/cuDNN
    version and hardware.
    """
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    os.environ["PYTHONHASHSEED"] = str(seed)
    torch.backends.cudnn.benchmark = False
    torch.use_deterministic_algorithms(True, warn_only=True)
```

#### Quantitative Evaluation

Choose metrics that match the task and report them against baselines.

| Task | Common metrics |
| --- | --- |
| Classification | Accuracy, precision/recall, F1, confusion matrix, calibration (ECE) |
| Object detection | mAP@[.5:.95], AP50, per-class AP, latency |
| Segmentation | mIoU, Dice, boundary F-score |
| Pose estimation | ADD/ADD-S, translation/rotation error |
| Depth estimation | AbsRel, RMSE, $\delta < 1.25$ |
| Visual odometry / SLAM | ATE, RPE, drift per meter traveled |
| Tracking | MOTA, IDF1, HOTA |
| Grasping | Success rate over $N$ trials with confidence interval |
| Navigation | Success rate, SPL, collision count, path efficiency |

For robot trials with binary outcomes, report a confidence interval rather than a bare percentage. A Wilson score interval for $k$ successes in $n$ trials is:

$$\hat{p} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}$$

more precisely, the Wilson interval is

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

where $\hat{p} = k/n$ and $z = 1.96$ for a 95% interval.

```python
from math import sqrt


def wilson_interval(successes: int, trials: int, z: float = 1.96) -> tuple[float, float]:
    """Wilson score interval for a binomial proportion."""
    if trials == 0:
        return (0.0, 1.0)
    p = successes / trials
    denom = 1 + z**2 / trials
    center = (p + z**2 / (2 * trials)) / denom
    margin = (z * sqrt(p * (1 - p) / trials + z**2 / (4 * trials**2))) / denom
    return (center - margin, center + margin)


# 17 successful grasps out of 20 trials
low, high = wilson_interval(17, 20)
print(f"Success rate: {17/20:.2f}  (95% CI: {low:.2f} - {high:.2f})")
```

**Output**



```
Success rate: 0.85  (95% CI: 0.64 - 0.95)
```

The wide interval for $n = 20$ is itself informative: it tells the reader that 20 trials cannot distinguish an 85% system from a 70% one, which motivates running more trials.

#### Baselines and Ablations

- Always compare against a simple baseline (classical CV method, pretrained off-the-shelf model, or random policy).
- Ablate one component at a time: augmentation, loss term, backbone, sensor modality, resolution.
- Report compute cost alongside accuracy; edge deployment credibility depends on it.

#### Failure Analysis

Include a section with annotated failure cases: motion blur, specular reflections, low light, occlusion, calibration drift, sensor dropout, out-of-distribution objects. Categorize failures (perception vs. planning vs. actuation) so the reader can see you diagnose root causes rather than guess.

### Hardware and Simulation Strategy

Not every learner has access to a robot arm or a lab. A credible portfolio can be built across a spectrum.

| Tier | Platform examples | Cost profile | Portfolio value |
| --- | --- | --- | --- |
| Sim-only | Gazebo, Isaac Sim, MuJoCo, PyBullet, CARLA, Webots | Free / GPU required for some | Good if sim-to-real limits are discussed honestly |
| Low-cost hardware | Raspberry Pi + camera, ESP32-CAM, RC car chassis, hobby servo arms | Low | Shows practical integration |
| Mid-range | Jetson Orin Nano/NX, Intel RealSense / OAK-D camera, TurtleBot-class base | Moderate | Strong edge-deployment story |
| Lab / competition | Team robotics (FIRST, RoboCup, university teams), shared lab arms | Varies | Demonstrates teamwork and real constraints |

**Guidance**

- If sim-only, state the fidelity gap explicitly and include at least one robustness study (noise injection, domain randomization, sensor latency).
- If hardware-based, publish the bill of materials, wiring diagram, calibration procedure, and safety notes (e-stop, current limits).
- Document coordinate frames and transforms (e.g., `map -> odom -> base_link -> camera_link`) since frame confusion is the most common integration bug.

### Software Engineering Practices to Showcase

#### Repository Hygiene

- Meaningful commit history with descriptive messages (avoid single giant commits).
- Semantic issue and PR usage, even on solo projects.
- Type hints, linters, and formatters enforced in CI.
- Tests for geometric utilities, preprocessing, and metric computation.

```yaml
# .github/workflows/ci.yml
name: ci
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - name: Install
        run: |
          python -m pip install --upgrade pip
          pip install -e ".[dev]"
      - name: Lint and type-check
        run: |
          ruff check .
          mypy src
      - name: Unit tests
        run: pytest -q --maxfail=1 --disable-warnings
```

#### Testing Geometry and Perception Code

Test properties that are cheap to verify and catch expensive bugs.

```python
import numpy as np
import pytest


def rotation_z(theta: float) -> np.ndarray:
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])


def test_rotation_is_orthonormal():
    R = rotation_z(0.7)
    assert np.allclose(R @ R.T, np.eye(3), atol=1e-9)
    assert np.isclose(np.linalg.det(R), 1.0, atol=1e-9)


def test_projection_roundtrip():
    K = np.array([[600.0, 0, 320.0], [0, 600.0, 240.0], [0, 0, 1]])
    point_cam = np.array([0.5, -0.2, 2.0])
    uv_h = K @ point_cam
    uv = uv_h[:2] / uv_h[2]
    # back-project with known depth
    ray = np.linalg.inv(K) @ np.array([uv[0], uv[1], 1.0])
    recovered = ray * point_cam[2]
    assert np.allclose(recovered, point_cam, atol=1e-9)
```

#### ROS 2 Integration Pattern

If you use ROS 2, structure nodes as thin wrappers around testable library code.

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from vision_msgs.msg import Detection2DArray
from cv_bridge import CvBridge

from my_pkg.detector import Detector  # pure-Python, unit-tested


class DetectorNode(Node):
    def __init__(self) -> None:
        super().__init__("detector_node")
        self.declare_parameter("model_path", "models/detector.onnx")
        self.declare_parameter("score_threshold", 0.4)

        self.bridge = CvBridge()
        self.detector = Detector(
            self.get_parameter("model_path").value,
            self.get_parameter("score_threshold").value,
        )
        self.sub = self.create_subscription(Image, "image_raw", self.on_image, 10)
        self.pub = self.create_publisher(Detection2DArray, "detections", 10)

    def on_image(self, msg: Image) -> None:
        frame = self.bridge.imgmsg_to_cv2(msg, desired_encoding="bgr8")
        detections = self.detector(frame)
        self.pub.publish(detections.to_ros(msg.header))


def main() -> None:
    rclpy.init()
    node = DetectorNode()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()
```

### Edge Deployment and Performance Evidence

Perception on robots is constrained by latency, memory, and power. A portfolio that reports these numbers stands out.

Typical optimization path:

```mermaid
flowchart LR
    A[PyTorch Model] --> B[Export to ONNX]
    B --> C[Graph Simplification]
    C --> D[Quantization FP16 / INT8]
    D --> E[TensorRT / ONNX Runtime Engine]
    E --> F[Benchmark on Target Device]
    F --> G{Meets latency budget?}
    G -- No --> H[Prune / Distill / Reduce Resolution]
    H --> D
    G -- Yes --> I[Integrate into ROS 2 Node]
```

```python
import time
import numpy as np
import onnxruntime as ort


def benchmark(model_path: str, input_shape=(1, 3, 640, 640), warmup=20, iters=200):
    sess = ort.InferenceSession(
        model_path,
        providers=["CUDAExecutionProvider", "CPUExecutionProvider"],
    )
    name = sess.get_inputs()[0].name
    x = np.random.rand(*input_shape).astype(np.float32)

    for _ in range(warmup):
        sess.run(None, {name: x})

    times = []
    for _ in range(iters):
        t0 = time.perf_counter()
        sess.run(None, {name: x})
        times.append((time.perf_counter() - t0) * 1000)

    times = np.array(times)
    return {
        "mean_ms": float(times.mean()),
        "p50_ms": float(np.percentile(times, 50)),
        "p95_ms": float(np.percentile(times, 95)),
        "fps": float(1000.0 / times.mean()),
    }


if __name__ == "__main__":
    print(benchmark("models/detector.onnx"))
```

**Key Points**

- Report tail latency (p95/p99), not only the mean, since control loops fail on worst-case behavior.
- Report measurement conditions: device, power mode, batch size, precision, input resolution, and whether pre/post-processing is included. Results will vary by hardware, driver, and library versions.
- Separate model inference time from end-to-end pipeline latency (capture, transfer, preprocess, inference, postprocess, publish).

### Data-Centric Documentation

Data quality often dominates model choice in applied vision. Document it.

**Dataset card contents**

- Collection method, sensors, and environment conditions
- Number of images/sequences, class distribution, and annotation protocol
- Train/validation/test split strategy (split by sequence or scene to avoid leakage between near-duplicate frames)
- Known biases and coverage gaps (lighting, geography, object appearance)
- License and consent considerations, including privacy for images of people

```python
# Split by sequence, not by frame, to prevent temporal leakage
from sklearn.model_selection import GroupShuffleSplit

splitter = GroupShuffleSplit(n_splits=1, test_size=0.2, random_state=42)
train_idx, val_idx = next(splitter.split(frames, groups=sequence_ids))
```

**Model card contents**

- Intended use and out-of-scope use
- Training data and procedure summary
- Metrics broken down by condition (day/night, indoor/outdoor, object size)
- Limitations and safety considerations

### Presentation: Demos, Video, and Visuals

Visual evidence is disproportionately persuasive in robotics.

| Artifact | Guidelines |
| --- | --- |
| Hero GIF | 5-10 seconds, autoplay-friendly, under a few MB, shows the core behavior |
| Full demo video | 1-3 minutes; open with the task, show real-time operation, include a failure case, add captions |
| Side-by-side | Raw sensor input next to perception output next to robot behavior |
| Plots | Labeled axes, units, confidence intervals, consistent color scheme |
| Architecture diagram | Nodes, topics, message types, frames, and rates |
| Rosbag / log excerpt | Optional link so others can replay sensor data offline |

Overlay diagnostics (bounding boxes, depth colormaps, trajectory traces, covariance ellipses) in demo videos so viewers see what the system perceives, not only what the robot does.

A minimal inline architecture illustration can accompany a case study:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" role="img">
<title>Perception-to-Action Pipeline (svg_diagram)</title>
<rect x="10" y="80" width="110" height="60" rx="8" fill="#e8f0fe" stroke="#1a73e8" />
<text x="65" y="115" text-anchor="middle" font-size="13" font-family="sans-serif">Camera / IMU</text>
<rect x="150" y="80" width="110" height="60" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="205" y="115" text-anchor="middle" font-size="13" font-family="sans-serif">Perception</text>
<rect x="290" y="80" width="110" height="60" rx="8" fill="#fef7e0" stroke="#f9ab00" />
<text x="345" y="115" text-anchor="middle" font-size="13" font-family="sans-serif">State Estimate</text>
<rect x="430" y="80" width="90" height="60" rx="8" fill="#fce8e6" stroke="#d93025" />
<text x="475" y="115" text-anchor="middle" font-size="13" font-family="sans-serif">Planner</text>
<rect x="545" y="80" width="85" height="60" rx="8" fill="#f3e8fd" stroke="#9334e6" />
<text x="587" y="115" text-anchor="middle" font-size="13" font-family="sans-serif">Actuators</text>
<line x1="120" y1="110" x2="150" y2="110" stroke="#444" stroke-width="2" />
<line x1="260" y1="110" x2="290" y2="110" stroke="#444" stroke-width="2" />
<line x1="400" y1="110" x2="430" y2="110" stroke="#444" stroke-width="2" />
<line x1="520" y1="110" x2="545" y2="110" stroke="#444" stroke-width="2" />
<path d="M587 140 L587 190 L65 190 L65 140" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="6 4" />
<text x="326" y="185" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#666">closed-loop feedback</text>
</svg>

### Personal Website and GitHub Presence

**Landing page structure**

1. Name, headline (e.g., "Robotics perception engineer: SLAM, detection, edge deployment"), and contact links.
2. Three to four featured projects with hero media and one-line results.
3. Short "About" with focus areas and what you are seeking (internship, research, full-time).
4. Links: GitHub, LinkedIn, Google Scholar (if applicable), resume PDF, blog.

**GitHub practices**

- Pin your best 4-6 repositories; write a profile README summarizing focus areas.
- Give every repository a descriptive one-line "About", topics/tags, and a license.
- Archive or clearly label abandoned experiments so they do not dilute the signal.
- Enable GitHub Actions badges (build status) and, where appropriate, release tags with model weights attached.

**Blogging and technical writing**

Write 800-2000 word posts on lessons learned: debugging a calibration issue, comparing quantization strategies, analyzing why a tracker failed. Explaining a hard-won insight demonstrates depth and communication skill. Cite sources for factual and quantitative claims rather than relying on memory.

### Competitions, Open Source, and Research Signals

| Path | Examples | Signal |
| --- | --- | --- |
| Competitions | RoboCup, FIRST Robotics, Kaggle CV challenges, autonomous racing (F1TENTH), ICRA/IROS challenges, robotics hackathons | Performance under constraints, teamwork |
| Open-source contributions | ROS 2 packages, OpenCV, Open3D, Nav2, MoveIt 2, Ultralytics-style ecosystems, LeRobot-style projects | Code review readiness, community fit |
| Paper reproduction | Reimplement a published method, report gaps between reported and reproduced metrics | Research literacy |
| Workshop papers / posters | Regional or student workshops, arXiv technical reports | Formal communication |
| Benchmarks | Submit to public leaderboards (KITTI, nuScenes, COCO, TUM RGB-D, EuRoC) | External validation |

**Contribution ladder for open source**

1. Fix documentation or typos to learn the workflow.
2. Reproduce and report a bug with a minimal example.
3. Fix a labeled "good first issue".
4. Add a test, example, or small feature.
5. Maintain or co-maintain a package.

Before contributing, read the project's contribution guide and check current maintainers' expectations, as processes change over time.

### Resume and Narrative Alignment

The resume, portfolio site, and repositories should tell one consistent story.

**Bullet formula:** *Action verb + what you built + technique/stack + quantified outcome.*

- Weak: "Worked on object detection for a robot."
- Strong: "Fine-tuned a YOLO-family detector on a 4,200-image custom dataset and deployed via TensorRT FP16 to a Jetson Orin Nano, reaching 28 FPS end-to-end and 0.71 mAP@0.5 on a held-out scene split."

Only include numbers you can reproduce and defend in an interview. Be prepared to explain every metric: how it was computed, on which split, and against what baseline.

**Interview readiness checklist**

- Explain the coordinate frames and transforms in each project.
- Derive or explain the core math (pinhole projection, reprojection error, Kalman update, PnP, etc.).
- Justify design choices and name at least two alternatives you rejected.
- Describe your worst bug and how you found it.
- State what you would do with two more weeks and with unlimited compute.

The pinhole projection you should be able to derive on demand maps a 3D camera-frame point $(X, Y, Z)$ to pixel coordinates $(u, v)$:

$$\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \frac{1}{Z}\begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}\begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

and the reprojection error minimized in calibration and bundle adjustment is

$$E = \sum_i \left\| \mathbf{u}_i - \pi(\mathbf{K}, \mathbf{T}, \mathbf{X}_i) \right\|^2$$

### Example Capstone Project Blueprints

#### Blueprint 1: Vision-Guided Pick-and-Place

- **Goal:** Detect and grasp household objects with a low-cost arm and RGB-D camera.
- **Pipeline:** Hand-eye calibration -> object detection/segmentation -> 6-DoF pose estimation -> grasp candidate generation -> motion planning -> execution and verification.
- **Evidence:** Success rate over 50+ trials with Wilson intervals, per-object breakdown, failure taxonomy (perception miss, IK failure, slip).
- **Stretch:** Domain randomization in simulation, then sim-to-real comparison.

#### Blueprint 2: Autonomous Indoor Navigation with Semantic Mapping

- **Goal:** A mobile robot builds a map, labels rooms/objects, and navigates to natural-language or class-based goals.
- **Pipeline:** Sensor drivers -> SLAM (e.g., a standard 2D/3D SLAM package) -> semantic detector -> semantic map layer -> Nav2 goal execution.
- **Evidence:** ATE against ground truth (motion capture or fiducial markers), navigation success rate, map quality, latency budget.
- **Stretch:** Loop-closure stress tests and dynamic obstacle handling.

#### Blueprint 3: Real-Time Visual Inspection System

- **Goal:** Detect defects on a conveyor-like setup (mock line) with consistent lighting.
- **Pipeline:** Controlled illumination -> camera trigger sync -> anomaly detection/segmentation -> reject actuator signal -> logging dashboard.
- **Evidence:** Precision/recall at operating threshold, false-reject cost analysis, throughput in items per minute, drift monitoring over time.
- **Stretch:** Active learning loop that surfaces uncertain samples for relabeling.

#### Blueprint 4: Visual-Inertial Odometry Study

- **Goal:** Compare classical and learned VIO on public datasets and on your own recorded sequences.
- **Evidence:** ATE/RPE tables on EuRoC-style data, ablations on IMU noise and camera exposure, runtime on embedded hardware.
- **Stretch:** Robustness analysis under motion blur and rolling shutter.

### Ethics, Safety, and Licensing

- **Licensing:** Verify licenses of datasets, pretrained weights, and code before redistributing. Some models and datasets restrict commercial use; check the current terms directly from the source.
- **Privacy:** Blur or exclude identifiable people when publishing videos or datasets; obtain consent where required.
- **Safety:** Document e-stops, force/current limits, and testing procedures for any physical robot. Never demo unsafe behavior near people.
- **Honest reporting:** Do not cherry-pick demo runs. State the number of trials, the fraction shown, and known limitations.
- **Bias and fairness:** If a perception system involves people (pose, faces, pedestrians), evaluate performance across demographic and environmental subgroups where feasible, and document gaps.

### Common Portfolio Mistakes

| Mistake | Why it hurts | Fix |
| --- | --- | --- |
| Tutorial clones with no modification | No evidence of independent thinking | Change the problem, dataset, or constraints and evaluate rigorously |
| No metrics, only screenshots | Unverifiable | Add a results table with baseline comparison |
| Broken setup instructions | Reviewers give up | Test on a clean machine or container in CI |
| Huge notebooks as the only code | Hard to review and reuse | Extract library code, keep notebooks for exploration |
| Undisclosed test-set tuning | Inflated, invalid results | Use a strict validation/test protocol and state it |
| Hardware project with no documentation | Cannot be reproduced or assessed | Publish BOM, wiring, calibration, and safety notes |
| Too many shallow repos | Signal diluted | Pin best work, archive the rest |
| Overclaiming ("real-time", "state of the art") | Credibility loss | Give measured numbers under stated conditions |

### Timeline for Building the Portfolio

```mermaid
gantt
    title Portfolio Build Plan (16 weeks)
    dateFormat  YYYY-MM-DD
    section Foundations
    Environment, repo templates, CI       :a1, 2025-01-01, 14d
    Reproduction of one published paper   :a2, after a1, 21d
    section Flagship
    Flagship system design and data       :b1, after a2, 14d
    Implementation and integration        :b2, after b1, 28d
    Evaluation, ablations, failure study  :b3, after b2, 14d
    section Polish
    Demo video, case studies, website     :c1, after b3, 14d
    Resume alignment and mock interviews  :c2, after c1, 7d
```

**Suggested cadence**

1. Weeks 1-2: Set up templates (repo, CI, dataset/model card, README skeleton).
2. Weeks 3-5: Reproduce a paper or classical pipeline to build baseline competence.
3. Weeks 6-12: Build and iterate on the flagship system with weekly recorded progress.
4. Weeks 13-14: Formal evaluation, ablations, and failure documentation.
5. Weeks 15-16: Media production, site publishing, feedback from peers and mentors.

### Feedback and Iteration Loop

- Ask two or three peers or mentors to attempt a cold run of your setup instructions and record where they get stuck.
- Have someone unfamiliar with the project read only the TL;DR and tell you what they think it does; revise until it matches your intent.
- Track your portfolio like a product: maintain a changelog, update metrics when you improve models, and retire outdated projects.
- Solicit code review through open-source PRs or study groups; incorporate feedback visibly in commit history.

### Portfolio Quality Checklist

**Per project**

- [ ] One-sentence value statement and hero media
- [ ] Problem constraints and success criteria stated up front
- [ ] Architecture diagram with frames, topics, and rates
- [ ] Dataset card and model card
- [ ] Results table with baselines and confidence intervals where applicable
- [ ] Ablations and annotated failure cases
- [ ] Latency/throughput/power measurements on target hardware
- [ ] One-command reproduction path, tested in CI or a clean container
- [ ] Licenses and privacy considerations addressed
- [ ] Lessons learned and future work

**Overall**

- [ ] Landing page loads fast and works on mobile
- [ ] Pinned repositories are the strongest, most recent work
- [ ] Resume bullets match repository evidence and numbers
- [ ] Contact information and resume PDF are current
- [ ] All external links verified

**Conclusion**

A robotics and vision portfolio succeeds when it makes verification easy: a reviewer can see what you built, run it, inspect the numbers, and understand why you made each decision. Treat every project as a small research-and-engineering deliverable with a problem statement, method, evaluation protocol, honest limitations, and reproducible artifacts. A handful of such projects, presented consistently across GitHub, a personal site, and a resume, is a stronger career asset than a large collection of unfinished demos.

**Related Topics**

- Writing technical case studies and engineering blog posts
- Reproducing and extending robotics/vision research papers
- Benchmarking on public datasets (KITTI, nuScenes, EuRoC, TUM RGB-D, COCO)
- MLOps for perception: dataset versioning, experiment tracking, model registries
- Edge AI deployment with TensorRT, ONNX Runtime, and quantization
- ROS 2 package design, launch systems, and testing
- Sim-to-real transfer and domain randomization
- Robotics competitions and team-based project workflows
- Interview preparation for perception, SLAM, and robot learning roles
- Open-source contribution workflows for robotics ecosystems