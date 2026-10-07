## Robotics Competitions and Standard Benchmarks


Robotics competitions and standard benchmarks are the two main mechanisms the field uses to compare systems objectively. **Competitions** put complete robots (or complete software stacks) into a shared, time-bounded task under common rules, so that end-to-end integration, robustness, and engineering pragmatism are tested. **Benchmarks** fix a dataset, simulator, task suite, and metric so that individual algorithms (detectors, SLAM systems, planners, policies) can be compared reproducibly across papers and teams. For a practitioner in Applied AI and Computer Vision for robotics, both serve as career assets: they generate externally validated results, force disciplined evaluation, and give portfolio evidence that is harder to fake than a self-reported demo.

Event names, rules, datasets, leaderboards, deadlines, and even the existence of specific competitions change frequently. The descriptions below reflect widely known, long-running formats; confirm current rules, schedules, eligibility, and dataset licenses on each official site before committing effort. Quantitative claims about specific leaderboard values are intentionally omitted because they change over time.

### Competitions vs. Benchmarks

| Dimension | Competitions | Benchmarks |
| --- | --- | --- |
| Unit under test | Whole system (hardware + software + operators) | Algorithm or model in a fixed protocol |
| Environment | Often physical, sometimes simulated, with unknown-at-design-time conditions | Fixed dataset, simulator, or recorded sequences |
| Time horizon | Event-based (days) with preparation over months | Persistent leaderboards or periodic challenges |
| Primary skills tested | Integration, reliability, debugging under pressure, teamwork | Modeling, evaluation rigor, generalization |
| Reproducibility | Limited (specific hardware, arena, and day conditions) | High, by design |
| Main risk | Overfitting to arena specifics, hardware failures | Overfitting to the benchmark, metric gaming |
| Typical output | Ranking, scored runs, video, team report | Metric tables, leaderboard entries, papers |

**Key Points**

- Competitions reward *robustness and integration*; benchmarks reward *measured algorithmic quality under a fixed protocol*. A balanced profile shows both.
- Neither is a complete measure of real-world readiness: arenas simplify the world, and benchmarks freeze a distribution.
- The most valuable takeaway is often the post-mortem: what failed, why, and what you changed.

### Landscape of Robotics Competitions

#### Categories and Representative Examples

| Category | Representative events (verify current status) | Emphasis |
| --- | --- | --- |
| Youth and educational | FIRST Robotics Competition, FIRST Tech Challenge, VEX Robotics, RoboCup Junior | Mechanical design, teamwork, rapid iteration |
| Soccer and multi-agent | RoboCup Soccer leagues (Standard Platform, Small Size, Middle Size, Humanoid, Simulation) | Real-time perception, multi-robot coordination, strategy |
| Service and domestic | RoboCup@Home, related domestic-assistant challenges | Human-robot interaction, object recognition, manipulation, natural language |
| Rescue and disaster | RoboCup Rescue, DARPA-style subterranean and disaster challenges | Mobility in degraded environments, mapping, autonomy under comms loss |
| Industrial and logistics | RoboCup@Work, Amazon-style picking challenges (historical), warehouse-oriented challenges | Grasping, bin picking, cell integration, throughput |
| Autonomous racing | F1TENTH, Formula Student Driverless, Indy Autonomous Challenge and related events | High-speed perception, state estimation, planning latency |
| Aerial | International Aerial Robotics Competition, drone racing leagues, AI-focused drone racing events | Agile flight, onboard vision, tight compute budgets |
| Underwater and marine | RoboSub, RoboBoat, MATE ROV | Vision in poor visibility, acoustic sensing, waterproof engineering |
| Field and agricultural | Field robotics challenges, agricultural robotics contests | Outdoor perception, GNSS-denied navigation, terrain variability |
| Space and planetary | University rover challenges, lunar-analog and sample-return style contests | Autonomy with limited comms, mapping, manipulation |
| Robot learning and embodied AI | Challenge tracks at major robotics and vision conferences (e.g., embodied navigation, manipulation, simulation-to-real tracks) | Learning-based policies, sim-to-real, evaluation protocol |
| Perception challenges | Workshop challenges attached to CVPR, ICCV/ECCV, ICRA, IROS, CoRL and similar venues | Detection, tracking, mapping, robustness on held-out data |

#### Choosing a Competition

| Criterion | Questions to ask |
| --- | --- |
| Skill alignment | Does the task exercise vision, SLAM, manipulation, or planning skills you want to demonstrate? |
| Team structure | Solo, small team, or university-supported? Some events require institutional affiliation or teams of a minimum size. |
| Budget | Hardware costs, travel, registration fees, and shipping. Simulation-only tracks are cheaper. |
| Timeline | Registration deadlines, qualification videos, and integration windows. |
| Eligibility | Age, student status, and country restrictions vary. |
| Openness | Are results, code, and team descriptions published? Public reports amplify portfolio value. |
| Access to mentorship | Existing teams, past-participant reports, and community forums. |

### Anatomy of a Competition Season

```mermaid
flowchart TD
    A[Read rulebook and scoring sheet] --> B[Form team and assign roles]
    B --> C[Define system architecture and interfaces]
    C --> D[Baseline end-to-end pipeline in simulation]
    D --> E[Hardware build and sensor calibration]
    E --> F[Iterative integration testing]
    F --> G[Qualification submission: video, report, or sim run]
    G --> H[Pre-event freeze and packing checklist]
    H --> I[On-site setup, calibration, and practice runs]
    I --> J[Scored runs]
    J --> K[Post-mortem and public write-up]
    K --> A
```

**Practical guidance per phase**

1. **Rulebook analysis:** Extract every scoring rule, penalty, and constraint into a spreadsheet. Teams frequently lose points to rule misreadings rather than technical weakness.
2. **Architecture:** Define module boundaries early (perception, state estimation, planning, control, safety). Keep interfaces stable so members can work in parallel.
3. **Simulation-first:** Build a simulated arena as soon as possible to enable continuous integration and parallel development.
4. **Calibration discipline:** Store intrinsics, extrinsics, and hand-eye transforms in versioned files; recalibrate on site because transport and temperature change hardware.
5. **Freeze and rehearsal:** Stop feature work well before the event and rehearse full runs, including failure recovery and operator procedures.
6. **Safety:** Implement hardware and software emergency stops, current limits, and geofences; obey event safety inspections.

### Perception Under Competition Constraints

Competition perception must be fast, robust to lighting changes, and easy to recalibrate. Common design principles:

- Prefer simple, controllable sensing setups (fixed lighting, matte backgrounds, fiducials) when the rules allow, and use learned methods where variability demands it.
- Validate against worst-case lighting: on-site venues often differ sharply from your lab.
- Budget latency end to end (capture, transfer, preprocessing, inference, post-processing, publish).
- Provide graceful degradation: if the primary detector fails, fall back to a cheaper heuristic rather than halting.

A minimal fiducial-based pose estimation snippet illustrating a common competition tool (AprilTag detection via OpenCV's ArUco module; API details vary by OpenCV version):

```python
import cv2
import numpy as np

# Tag-family and API names depend on the installed OpenCV version
dictionary = cv2.aruco.getPredefinedDictionary(cv2.aruco.DICT_APRILTAG_36h11)
params = cv2.aruco.DetectorParameters()
detector = cv2.aruco.ArucoDetector(dictionary, params)

K = np.array([[600.0, 0.0, 320.0],
              [0.0, 600.0, 240.0],
              [0.0, 0.0, 1.0]])
dist = np.zeros(5)
TAG_SIZE_M = 0.10  # physical tag edge length

# 3D corners of the tag in its own frame (z = 0 plane)
half = TAG_SIZE_M / 2.0
obj_pts = np.array([[-half,  half, 0],
                    [ half,  half, 0],
                    [ half, -half, 0],
                    [-half, -half, 0]], dtype=np.float32)


def estimate_tag_poses(frame_bgr):
    gray = cv2.cvtColor(frame_bgr, cv2.COLOR_BGR2GRAY)
    corners, ids, _ = detector.detectMarkers(gray)
    poses = {}
    if ids is None:
        return poses
    for tag_corners, tag_id in zip(corners, ids.flatten()):
        img_pts = tag_corners.reshape(4, 2).astype(np.float32)
        ok, rvec, tvec = cv2.solvePnP(
            obj_pts, img_pts, K, dist, flags=cv2.SOLVEPNP_IPPE_SQUARE
        )
        if ok:
            poses[int(tag_id)] = (rvec, tvec)
    return poses
```

The underlying geometry is the pinhole projection with a rigid transform, where $(R, \mathbf{t})$ maps tag-frame points into the camera frame:

$$s\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \mathbf{K}\,[\,\mathbf{R} \mid \mathbf{t}\,]\begin{bmatrix} X \\ Y \\ Z \\ 1 \end{bmatrix}$$

### Landscape of Standard Benchmarks

Benchmarks are organized by the capability under test. The list below names long-standing, widely cited resources; check each project's official page for current versions, splits, licenses, and submission rules.

| Capability | Representative benchmarks and datasets | Typical primary metrics |
| --- | --- | --- |
| Image classification and recognition | ImageNet-family datasets | Top-1 / Top-5 accuracy |
| 2D object detection and segmentation | COCO, Pascal VOC, LVIS, Cityscapes, ADE20K | mAP, mIoU, per-class AP |
| Autonomous driving perception | KITTI, nuScenes, Waymo Open Dataset, Argoverse | 3D mAP, NDS, tracking metrics, trajectory error |
| Multi-object tracking | MOTChallenge datasets, TAO-style benchmarks | MOTA, IDF1, HOTA |
| Depth estimation | KITTI depth, NYU Depth v2, DIODE | AbsRel, RMSE, threshold accuracy $\delta$ |
| Visual odometry and SLAM | KITTI Odometry, EuRoC MAV, TUM RGB-D, TUM VI, Hilti SLAM challenge datasets | ATE, RPE, drift per distance |
| Place recognition and localization | Oxford RobotCar, Mapillary datasets, Aachen Day-Night and similar visual localization benchmarks | Recall@N, pose recall within thresholds |
| 6-DoF object pose estimation | BOP Challenge datasets (LM-O, YCB-Video, T-LESS and others) | ADD/ADD-S, VSD, MSSD, MSPD |
| Point cloud and 3D understanding | ScanNet, ModelNet, ShapeNet, S3DIS | mIoU, accuracy, Chamfer distance |
| Grasping and manipulation | YCB Object and Model Set, GraspNet-style datasets, Dex-Net, RLBench, ManiSkill, robosuite, Meta-World, CALVIN | Grasp success, task success rate, generalization gap |
| Embodied navigation | Habitat challenges, iGibson-style environments, ProcTHOR/AI2-THOR-related tasks | Success rate, SPL |
| Robot learning and control | OpenAI Gym / Gymnasium suites, DeepMind Control Suite, D4RL for offline RL, Isaac-based task suites | Return, success rate, sample efficiency |
| Motion planning | MotionBenchMaker-style suites, OMPL benchmarking tools | Planning time, success rate, path length |
| Autonomous driving planning and closed-loop sim | CARLA leaderboard, nuPlan, related simulation benchmarks | Route completion, infraction score, collision rate |
| Robustness and corruption | ImageNet-C and COCO-C style corruption suites, weather and adverse-condition datasets | Accuracy retention under corruption |

Dataset names above are drawn from widely known community resources; verify current hosting, versioning, and license terms before use.

### Core Metrics and How to Compute Them

Understanding metric definitions is essential; misreported metrics are among the most common evaluation errors.

#### Detection: Intersection over Union and Average Precision

Intersection over Union between predicted box $B_p$ and ground-truth box $B_g$:

$$\text{IoU}(B_p, B_g) = \frac{|B_p \cap B_g|}{|B_p \cup B_g|}$$

Average Precision is the area under the precision-recall curve for a class, and mean Average Precision averages over classes (and, in COCO-style evaluation, over multiple IoU thresholds from 0.50 to 0.95):

$$\text{mAP} = \frac{1}{C}\sum_{c=1}^{C} \text{AP}_c$$

```python
import numpy as np


def iou_xyxy(a: np.ndarray, b: np.ndarray) -> float:
    """IoU for two boxes in [x1, y1, x2, y2] format."""
    ix1, iy1 = max(a[0], b[0]), max(a[1], b[1])
    ix2, iy2 = min(a[2], b[2]), min(a[3], b[3])
    iw, ih = max(0.0, ix2 - ix1), max(0.0, iy2 - iy1)
    inter = iw * ih
    area_a = max(0.0, a[2] - a[0]) * max(0.0, a[3] - a[1])
    area_b = max(0.0, b[2] - b[0]) * max(0.0, b[3] - b[1])
    union = area_a + area_b - inter
    return float(inter / union) if union > 0 else 0.0


print(iou_xyxy(np.array([0, 0, 10, 10]), np.array([5, 5, 15, 15])))
```

**Output**



```
0.14285714285714285
```

For production-grade evaluation, use the official evaluation toolkit for each benchmark (for example, `pycocotools` for COCO) rather than a custom implementation, since protocol details (area ranges, maximum detections, matching rules) affect results.

#### Trajectory and SLAM: Absolute Trajectory Error

After aligning an estimated trajectory to ground truth with a rigid (or similarity, for monocular) transform $\mathbf{S}$, the Absolute Trajectory Error RMSE over $N$ poses with translational components $\mathbf{p}_i^{est}$ and $\mathbf{p}_i^{gt}$ is:

$$\text{ATE}_{\text{RMSE}} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left\| \mathbf{p}_i^{gt} - \mathbf{S}\,\mathbf{p}_i^{est} \right\|^2}$$

```python
import numpy as np


def umeyama_alignment(est: np.ndarray, gt: np.ndarray, with_scale: bool = False):
    """Least-squares similarity alignment of est -> gt (both N x 3)."""
    mu_e, mu_g = est.mean(0), gt.mean(0)
    E, G = est - mu_e, gt - mu_g
    cov = G.T @ E / est.shape[0]
    U, D, Vt = np.linalg.svd(cov)
    S = np.eye(3)
    if np.linalg.det(U) * np.linalg.det(Vt) < 0:
        S[2, 2] = -1
    R = U @ S @ Vt
    scale = 1.0
    if with_scale:
        var_e = (E ** 2).sum() / est.shape[0]
        scale = np.trace(np.diag(D) @ S) / var_e
    t = mu_g - scale * R @ mu_e
    return scale, R, t


def ate_rmse(est: np.ndarray, gt: np.ndarray, with_scale: bool = False) -> float:
    s, R, t = umeyama_alignment(est, gt, with_scale)
    aligned = (s * (R @ est.T)).T + t
    return float(np.sqrt(np.mean(np.sum((gt - aligned) ** 2, axis=1))))
```

Established tools such as the `evo` package implement ATE and RPE with standard conventions; using them improves comparability.

#### Navigation: Success weighted by Path Length

For embodied navigation, SPL combines success with path efficiency. With $S_i \in \{0, 1\}$ indicating success in episode $i$, $\ell_i$ the shortest-path length, and $p_i$ the length of the path the agent took:

$$\text{SPL} = \frac{1}{N}\sum_{i=1}^{N} S_i \frac{\ell_i}{\max(p_i, \ell_i)}$$

#### Tracking: Multi-Object Tracking Accuracy

$$\text{MOTA} = 1 - \frac{\sum_t (\text{FN}_t + \text{FP}_t + \text{IDSW}_t)}{\sum_t \text{GT}_t}$$

Newer benchmarks also report IDF1 and HOTA, which weigh association quality more explicitly.

#### Trial-Based Robot Success Rates

Physical trials are expensive and small-sample, so report uncertainty. For $k$ successes in $n$ trials, the Wilson score interval (with $z = 1.96$ for 95% coverage) is:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}, \qquad \hat{p} = \frac{k}{n}$$

```python
from math import sqrt


def wilson(k: int, n: int, z: float = 1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half


for k, n in [(8, 10), (80, 100)]:
    lo, hi = wilson(k, n)
    print(f"{k}/{n}: {k/n:.2f}  95% CI [{lo:.2f}, {hi:.2f}]")
```

**Output**



```
8/10: 0.80  95% CI [0.49, 0.94]
80/100: 0.80  95% CI [0.71, 0.87]
```

The identical 80% point estimates carry very different certainty, which is why trial counts should always be reported.

### Running a Rigorous Benchmark Evaluation

```mermaid
flowchart LR
    A[Select benchmark and read official protocol] --> B[Download data and verify checksums and license]
    B --> C[Use official train / val / test splits]
    C --> D[Train or configure method on train split only]
    D --> E[Tune hyperparameters on validation split]
    E --> F[Freeze method]
    F --> G[Run final evaluation with official toolkit]
    G --> H[Report metrics with seeds, variance, and compute cost]
    H --> I[Submit to leaderboard if applicable]
    I --> J[Publish code, configs, and failure analysis]
```

**Evaluation hygiene rules**

1. **Never tune on the test set.** Where the test labels are hidden behind a server, respect submission limits and do not probe the server to extract information.
2. **Use official splits and toolkits.** Custom splits or metric reimplementations make results non-comparable.
3. **Prevent leakage.** Split by sequence, scene, or location rather than by adjacent frames when data is temporally correlated.
4. **Report variance.** Use multiple seeds where training is stochastic and report mean and spread. GPU nondeterminism may still produce small differences across hardware and library versions.
5. **Report cost.** Include parameters, FLOPs or latency, memory, and hardware so that accuracy-versus-efficiency trade-offs are visible.
6. **Match pretraining rules.** Some benchmarks restrict external data or pretrained weights; state what you used.
7. **Document failure cases.** Slice metrics by condition (night, rain, small objects, occlusion) to expose where the method breaks.

A seeded, repeatable evaluation harness skeleton:

```python
import json
import random
import time
from pathlib import Path

import numpy as np
import torch


def set_seed(seed: int) -> None:
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)


def run_eval(model, loader, metric_fn, seeds=(0, 1, 2), out_dir="results"):
    Path(out_dir).mkdir(exist_ok=True)
    all_scores = []
    for seed in seeds:
        set_seed(seed)
        model.eval()
        preds, gts = [], []
        t0 = time.perf_counter()
        with torch.no_grad():
            for batch in loader:
                preds.extend(model(batch["image"]))
                gts.extend(batch["target"])
        elapsed = time.perf_counter() - t0
        score = metric_fn(preds, gts)
        all_scores.append(score)
        print(f"seed={seed} score={score:.4f} time={elapsed:.1f}s")

    summary = {
        "mean": float(np.mean(all_scores)),
        "std": float(np.std(all_scores, ddof=1)) if len(all_scores) > 1 else 0.0,
        "seeds": list(seeds),
    }
    Path(out_dir, "summary.json").write_text(json.dumps(summary, indent=2))
    return summary
```

The sample standard deviation with Bessel's correction ($\text{ddof}=1$) is used above because the number of seeds is small.

### Simulation Benchmarks and Sim-to-Real

Simulation-based benchmarks make manipulation, navigation, and driving evaluation accessible without hardware.

| Simulator / suite | Typical use | Notes |
| --- | --- | --- |
| Gazebo (Ignition/Harmonic lineage) | ROS-integrated robot simulation | Strong ROS ecosystem integration |
| NVIDIA Isaac Sim / Isaac Lab | GPU-accelerated robot learning and photorealistic sensors | Requires compatible NVIDIA GPU; licensing and packaging change over time |
| MuJoCo | Fast, accurate contact dynamics for control and RL | Open-source; widely used for control benchmarks |
| PyBullet | Lightweight physics for prototyping | Easy Python API |
| Habitat / iGibson / AI2-THOR | Embodied navigation and interaction in indoor scenes | Scene datasets carry their own licenses |
| CARLA | Autonomous driving closed-loop evaluation | Leaderboard-style challenges |
| RLBench / ManiSkill / robosuite / Meta-World | Manipulation task suites | Standardized tasks and success metrics |

Sim-only results should be presented with explicit statements about the *reality gap*. Techniques commonly used to narrow it include domain randomization (varying textures, lighting, physics parameters, sensor noise), system identification, and fine-tuning on limited real data. Whether a particular technique transfers depends on the task, robot, and simulator, so validate on hardware where possible rather than assuming transfer.

### Example: End-to-End Benchmarking Workflow for a Visual Odometry System

**Goal:** Compare a classical monocular VO baseline against a learned method on a public sequence set.

1. Select the dataset and read its evaluation protocol (for example, EuRoC MAV or TUM RGB-D, each with published ground truth and recommended metrics).
2. Convert the dataset to a uniform format (timestamps, images, IMU if used, ground-truth poses).
3. Run each method with identical inputs and record trajectories in a standard format (for example, TUM or KITTI pose format).
4. Evaluate with an established tool, aligning appropriately (SE(3) for stereo/RGB-D or inertial; Sim(3) for scale-ambiguous monocular).
5. Report ATE and RPE per sequence, plus runtime and memory on stated hardware.
6. Analyze failure sequences and correlate with conditions such as fast rotation, low texture, or exposure changes.

Illustrative command-line flow using the `evo` tool (available options depend on the installed version):

```bash
# Absolute trajectory error with SE(3) alignment
evo_ape tum groundtruth.txt estimate.txt --align --plot --save_results results/ate.zip

# Relative pose error over 1-meter segments
evo_rpe tum groundtruth.txt estimate.txt --align --delta 1 --delta_unit m
```

**Example results table structure** (values are placeholders to be replaced by your own measurements):

| Sequence | Method A ATE (m) | Method B ATE (m) | Method A ms/frame | Method B ms/frame |
| --- | --- | --- | --- | --- |
| Seq 1 | measured | measured | measured | measured |
| Seq 2 | measured | measured | measured | measured |
| Seq 3 | measured | measured | measured | measured |

### Illustration: Competition and Benchmark Ecosystem

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" role="img">
<title>Evaluation Ecosystem (svg_diagram)</title>
<rect x="10" y="20" width="200" height="120" rx="10" fill="#e8f0fe" stroke="#1a73e8" />
<text x="110" y="45" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Benchmarks</text>
<text x="110" y="70" text-anchor="middle" font-size="12" font-family="sans-serif">Fixed data + protocol</text>
<text x="110" y="90" text-anchor="middle" font-size="12" font-family="sans-serif">Algorithm-level metrics</text>
<text x="110" y="110" text-anchor="middle" font-size="12" font-family="sans-serif">Reproducible leaderboards</text>
<rect x="240" y="20" width="200" height="120" rx="10" fill="#e6f4ea" stroke="#188038" />
<text x="340" y="45" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Simulators</text>
<text x="340" y="70" text-anchor="middle" font-size="12" font-family="sans-serif">Closed-loop tasks</text>
<text x="340" y="90" text-anchor="middle" font-size="12" font-family="sans-serif">Scalable trials</text>
<text x="340" y="110" text-anchor="middle" font-size="12" font-family="sans-serif">Sim-to-real studies</text>
<rect x="470" y="20" width="200" height="120" rx="10" fill="#fef7e0" stroke="#f9ab00" />
<text x="570" y="45" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Competitions</text>
<text x="570" y="70" text-anchor="middle" font-size="12" font-family="sans-serif">Whole-system integration</text>
<text x="570" y="90" text-anchor="middle" font-size="12" font-family="sans-serif">Robustness under pressure</text>
<text x="570" y="110" text-anchor="middle" font-size="12" font-family="sans-serif">Teamwork + hardware</text>
<rect x="190" y="200" width="300" height="70" rx="10" fill="#fce8e6" stroke="#d93025" />
<text x="340" y="228" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Portfolio Evidence</text>
<text x="340" y="250" text-anchor="middle" font-size="12" font-family="sans-serif">Metrics, videos, reports, code, post-mortems</text>
<line x1="110" y1="140" x2="250" y2="200" stroke="#555" stroke-width="2" />
<line x1="340" y1="140" x2="340" y2="200" stroke="#555" stroke-width="2" />
<line x1="570" y1="140" x2="430" y2="200" stroke="#555" stroke-width="2" />
<line x1="210" y1="80" x2="240" y2="80" stroke="#888" stroke-width="2" stroke-dasharray="5 3" />
<line x1="440" y1="80" x2="470" y2="80" stroke="#888" stroke-width="2" stroke-dasharray="5 3" />
</svg>

### Participating Effectively

#### Team and Role Structure

| Role | Responsibilities |
| --- | --- |
| Team lead / systems integrator | Architecture, schedule, rulebook compliance, integration decisions |
| Perception lead | Sensors, calibration, detection/tracking, latency |
| State estimation and mapping | Localization, SLAM, sensor fusion |
| Planning and control | Trajectory generation, controllers, safety limits |
| Hardware / electronics | Mechanical build, power, wiring, reliability |
| Simulation and DevOps | Simulated arena, CI, containers, data logging |
| Documentation and outreach | Team report, video, sponsorship, public write-up |

Small teams combine roles, but naming an owner for each area reduces integration surprises.

#### Engineering Practices That Win Events

- **Log everything:** Record rosbags or equivalent logs for every run, with synchronized timestamps, so failures can be replayed offline.
- **Automate the checklist:** Pre-run scripts that verify sensor streams, calibration files, battery levels, and parameter versions catch avoidable errors.
- **Design for recovery:** Timeouts, retries, and re-localization behaviors often matter more than peak performance.
- **Test at speed and at scale of the real task:** Many failures appear only at full speed or after long runtime (thermal throttling, memory growth, clock drift).
- **Version control hardware config:** Camera exposure, gains, and mounting positions are part of the system and should be recorded.
- **Practice operator procedures:** Under time pressure, unrehearsed startup sequences produce mistakes.

#### Documenting Results for a Portfolio

- Publish a team or personal write-up covering approach, architecture, results, and lessons learned.
- Include the rulebook version, run counts, scores, and honest discussion of failures.
- Provide a cleaned code release and reproducible simulation environment where the rules allow.
- Link to official result pages or organizer announcements as verification.
- On a resume, cite the event, year, division, your specific role, and a quantified outcome you can defend, for example: "Led perception for a university team; developed a fiducial-plus-learned-detector pipeline achieving stable pose estimates at a stated frame rate on onboard compute; placed at a stated rank in a stated division."

### Leaderboard Ethics and Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Test-set overfitting | Repeated submissions tuned to the hidden test set | Respect submission limits; tune on validation only |
| Data leakage | Near-duplicate frames or scenes across splits | Split by sequence/scene; verify with hashing or similarity checks |
| Undisclosed extra data | Using external data or pretrained weights when disallowed | Read rules; disclose training data and pretraining |
| Metric gaming | Exploiting metric quirks without genuine improvement | Complement with qualitative analysis and multiple metrics |
| Non-comparable protocols | Custom preprocessing, resolution, or evaluation code | Use official toolkits and report deviations |
| Cherry-picked demos | Showing only successful runs | Report full trial counts and failure cases |
| Hardware disparity | Comparing a large-GPU result to an embedded result without context | Report compute, latency, and power |
| Benchmark saturation | Marginal gains on a saturated benchmark do not imply real-world progress | Add out-of-distribution and robustness evaluation |
| Ignoring licenses | Redistributing data or weights against terms | Verify license terms before sharing derived assets |

**Key Points**

- Benchmark improvements are evidence about performance on a specific distribution; claims about general capability require additional out-of-distribution testing. [Inference] The practical size of the gap between benchmark scores and field performance varies by task and is often significant, so treat benchmark rank as one signal among several.
- Publicly stated rankings should always cite the leaderboard version and date, since standings change.

### Designing Your Own Benchmark or Challenge

Creating a small, well-specified benchmark is itself a strong portfolio contribution, particularly for niche applications.

```mermaid
flowchart TD
    A[Define task and real-world objective] --> B[Choose measurable metrics tied to the objective]
    B --> C[Collect or generate data with documented protocol]
    C --> D[Define splits that prevent leakage]
    D --> E[Implement baselines and reference evaluation code]
    E --> F[Write dataset card and license]
    F --> G[Release with versioning and checksums]
    G --> H[Maintain: fix label errors, publish changelog]
```

Design checklist:

- The metric should correlate with what the deployed system actually needs (for example, penalizing missed detections more than false alarms for safety-critical use).
- Provide an official evaluation script and a small set of baselines with results.
- Include difficulty slices (lighting, occlusion, distance) so users can diagnose weaknesses.
- Document annotation guidelines and estimated label noise.
- Keep a hidden test set or a clearly documented protocol if you want leaderboard integrity.
- Address privacy, consent, and licensing for any imagery of people or private spaces.

### Strategic Roadmap for Learners

| Stage | Suggested activity | Output |
| --- | --- | --- |
| Beginner | Reproduce a published baseline on a small benchmark (e.g., a standard detection or odometry dataset) using the official toolkit | Reproducibility report with metrics and compute cost |
| Intermediate | Enter a simulation-based challenge or a workshop perception challenge | Leaderboard entry, code release, short paper or blog post |
| Advanced | Join or lead a hardware team in a physical competition | Integrated system, team report, demo video, post-mortem |
| Expert | Propose or maintain a benchmark; publish analysis of benchmark weaknesses | Dataset release, evaluation toolkit, workshop paper |

**Conclusion**

Competitions and standard benchmarks give the robotics and vision community shared yardsticks: competitions stress complete systems under pressure and uncertainty, while benchmarks provide controlled, reproducible comparisons of individual methods. The strongest practitioners use both, respect the official protocols, report uncertainty and cost honestly, and treat every result as the start of a failure analysis rather than the end of a project. Because events, datasets, rules, and leaderboards change over time, always verify current details at the official source before planning participation.

**Related Topics**

- Building a robotics and vision portfolio from competition and benchmark results
- Contributing to open source robotics frameworks and evaluation toolkits
- Visual SLAM and odometry evaluation with ATE and RPE
- COCO-style detection evaluation and error analysis
- Sim-to-real transfer and domain randomization
- Statistical testing and confidence intervals for robot trials
- ROS 2 data logging with rosbag for post-run analysis
- Team project management and integration practices for robotics
- Dataset design, annotation quality, and dataset cards
- Robustness evaluation under corruptions and distribution shift