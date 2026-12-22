## Perception Evaluation Metrics and Benchmarks


Perception evaluation is the discipline of measuring how well a perception system (sensors, algorithms, fusion, and runtime software) represents the world and how that quality affects the robot's task. A **metric** is a quantitative definition of "good" (for example, average precision or absolute trajectory error). A **benchmark** couples a dataset, ground truth, a protocol, and one or more metrics so that results are comparable. A **protocol** fixes the details that change the number: matching rules, thresholds, ignore regions, range limits, and aggregation. Most evaluation errors come from protocol mismatches, leaked data, weak ground truth, or averages that hide the failures that matter, rather than from the formulas.

**Key Points**

- Evaluate at several levels (sensor, algorithm, estimation and fusion, subsystem, closed loop). A strong score at one level does not imply task success at the next.
- Derive metrics from requirements (range, recall for critical classes, false-stop rate, latency, availability) instead of picking whichever metric a leaderboard uses.
- Report threshold-free metrics (AP, ATE) for model comparison and operating-point metrics (precision and recall at the deployed score threshold, false positives per hour) for deployment decisions.
- Slice results by class, range, occlusion, lighting, weather, speed, and site. A single global average is the most common way to hide a safety-relevant weakness.
- Ground truth has error and uncertainty. The reference should be substantially more accurate than the system under test, and its timestamps must be synchronized with the data.
- Quantify statistical uncertainty. Resample at the level of independent units (sequences, scenes, sites), not correlated frames.
- Calibration (do confidences and covariances mean what they claim) and runtime behavior (latency percentiles, deadline misses) are first-class evaluation targets.
- Automate evaluation in CI with versioned datasets and regression gates, and verify gates with deliberately degraded builds.
- Metric definitions, official devkits, leaderboard rules, and dataset versions change over time. Verify details against the official documentation of the version you use.

---

### Purpose and Scope

| Question | Typical Evidence |
| --- | --- |
| Is the output accurate? | Detection AP, segmentation mIoU, depth error, trajectory error |
| Is it complete for the critical cases? | Recall by class and range, miss rate at fixed false positives per image |
| Are false alarms tolerable? | False positives per hour or per km, phantom-stop rate |
| Can I trust its confidence? | Calibration error, NEES and NIS, negative log-likelihood |
| Is it robust? | Performance under weather, lighting, sensor degradation, domain shift |
| Is it fast and stable enough? | Latency percentiles, jitter, deadline-miss rate, throughput |
| Does it help the robot do its job? | Collision rate, intervention rate, mission success, cycle time |
| Is the new build better than the old one? | Paired comparison with confidence intervals on the same data |

---

### Evaluation Levels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 440" width="100%" role="img">
<title>Perception Evaluation Levels (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="440" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Perception Evaluation Levels (svg_diagram)</text>
<rect x="40" y="55" width="700" height="62" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="60" y="80" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L1 Sensor and Calibration</text>
<text x="60" y="100" font-family="sans-serif" font-size="12" fill="#111111">range noise, reprojection error, extrinsic error, time-sync error, dropout rate</text>
<rect x="40" y="127" width="700" height="62" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="60" y="152" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L2 Algorithm and Model</text>
<text x="60" y="172" font-family="sans-serif" font-size="12" fill="#111111">AP / mAP, mIoU, depth AbsRel, flow EPE, 6D pose ADD-S, place-recognition recall</text>
<rect x="40" y="199" width="700" height="62" rx="6" fill="#fff4e5" stroke="#333333" />
<text x="60" y="224" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L3 Estimation and Fusion</text>
<text x="60" y="244" font-family="sans-serif" font-size="12" fill="#111111">ATE / RPE, NEES / NIS, tracking HOTA / AMOTA, covariance credibility</text>
<rect x="40" y="271" width="700" height="62" rx="6" fill="#fde7e9" stroke="#333333" />
<text x="60" y="296" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L4 Subsystem and Runtime</text>
<text x="60" y="316" font-family="sans-serif" font-size="12" fill="#111111">range-binned recall, false positives per hour, latency p99, availability, deadline misses</text>
<rect x="40" y="343" width="700" height="62" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="60" y="368" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L5 Closed-Loop Task Outcome</text>
<text x="60" y="388" font-family="sans-serif" font-size="12" fill="#111111">collision rate, interventions per km, mission success, cycle time, pick success</text>
<line x1="800" y1="70" x2="800" y2="395" stroke="#333333" stroke-width="1.5" marker-end="url(#ev_arrow)" />
<text x="815" y="90" font-family="sans-serif" font-size="12" fill="#111111">cheaper, faster,</text>
<text x="815" y="106" font-family="sans-serif" font-size="12" fill="#111111">easier to diagnose</text>
<text x="815" y="375" font-family="sans-serif" font-size="12" fill="#111111">closer to task value,</text>
<text x="815" y="391" font-family="sans-serif" font-size="12" fill="#111111">costlier, noisier</text>
</svg>

Lower levels localize the cause of a problem. Higher levels determine whether the problem matters. A practical program uses all levels: fast offline metrics for iteration, subsystem metrics for release decisions, and closed-loop tests for validation.

---

### Ground Truth and Reference Data

| Reference Source | Typical Use | Caveats |
| --- | --- | --- |
| Human annotation | Boxes, masks, tracks, semantic labels | Inconsistent boundaries, missed small or distant objects, annotator disagreement |
| Auto-labeling with offline models | Large-scale labeling | Inherits model bias; needs human audit on a sample |
| Motion capture | Indoor pose and trajectory truth | Limited volume, marker occlusion, requires time sync |
| RTK-GNSS plus INS | Outdoor trajectory truth | Degrades under canopy, urban canyons, and tunnels |
| Total station or laser tracker | Survey-grade positions | Sparse, slow, requires line of sight |
| Survey-grade 3D scan | Map and reconstruction truth | Registration error, scene changes since the scan |
| Simulation | Perfect labels, scripted fault cases | Sim-to-real gap in sensor physics and appearance |
| Instrumented targets | Range accuracy, detection range tests | Does not represent the full scene diversity |

Rules for reference data:

1. The reference should be substantially more accurate than the system under test. A common rule of thumb is a factor of several or more [Inference]. Otherwise reference error contaminates the metric.
2. Synchronize timestamps between the reference and the evaluated data. A 20 ms offset at 5 m/s is 10 cm of apparent error.
3. Record the annotation protocol: minimum object size, visibility and occlusion rules, ignore regions, how partially visible objects are treated, class definitions.
4. Audit label quality with inter-annotator agreement on a sample and review the worst disagreements between model and labels, since many "false positives" are missed labels.
5. Freeze and version the test set. Keep a separate development set for tuning.

---

### Core Building Blocks

#### Outcomes and Basic Rates

Predictions are compared with ground truth through a matching step that yields true positives (TP), false positives (FP), and false negatives (FN).

$$\text{Precision}=\frac{TP}{TP+FP},\qquad \text{Recall}=\frac{TP}{TP+FN},\qquad F_1=\frac{2\,\text{Precision}\cdot\text{Recall}}{\text{Precision}+\text{Recall}}$$

Detection has no meaningful count of true negatives, so ROC-style metrics are rarely used. Instead, report **false positives per image** (FPPI), per frame, per km, or per hour, and **miss rate** $=1-\text{Recall}$. The log-average miss rate (the average miss rate at several FPPI values on a log scale) is a pedestrian-detection convention that emphasizes the low-false-alarm regime.

#### Matching Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| IoU threshold, greedy by score | Highest-confidence prediction takes the best unmatched ground-truth object above the IoU threshold | Dominant in 2D detection (COCO-style) |
| Center-distance threshold | Match by distance between centers on the ground plane | Used by nuScenes; less sensitive to box size and orientation |
| Hungarian (optimal) assignment | Global minimum-cost one-to-one assignment | Common in tracking and panoptic metrics |
| Class-aware vs class-agnostic | Match only within a class, or ignore labels | Class-agnostic exposes localization quality separately |
| Ignore regions | Predictions on "don't care" objects are neither TP nor FP | Must be identical across compared methods |

#### Overlap Measures

$$\text{IoU}(A,B)=\frac{\lvert A\cap B\rvert}{\lvert A\cup B\rvert}$$

| Variant | Use |
| --- | --- |
| 2D box IoU | Image-space detection |
| BEV IoU | Axis-aligned or rotated boxes projected on the ground plane |
| 3D IoU | Full oriented 3D boxes; sensitive to height and pitch errors |
| Mask IoU | Instance segmentation |
| Generalized IoU (GIoU) | Mainly a training loss, occasionally a diagnostic |

IoU thresholds embed a requirement. For a small pedestrian, a few centimeters of offset can drop 3D IoU below 0.5 even though the localization is operationally fine, which is why center-distance matching is popular for robots whose planners need position rather than exact box overlap.

---

### Object Detection Metrics

#### Average Precision

Sort predictions of one class by confidence, sweep the threshold, and trace the precision-recall curve $p(r)$. With the interpolated precision $p_{\text{interp}}(r)=\max_{r'\ge r}p(r')$:

$$AP=\int_0^1 p_{\text{interp}}(r)\,dr$$

Mean average precision (mAP) averages AP over classes (and sometimes over thresholds).

| Variant | Definition | Where Used |
| --- | --- | --- |
| 11-point AP | Average of $p_{\text{interp}}$ at recalls $0,0.1,\dots,1$ | Older PASCAL VOC, early KITTI |
| All-point AP | Exact area under the monotone precision envelope | Later PASCAL VOC |
| 101-point AP | Interpolated precision sampled at 101 recall levels | COCO |
| R40 AP | 40 recall positions (excluding recall 0) | Current KITTI protocol |
| AP@[.5:.95] | AP averaged over IoU thresholds 0.50 to 0.95 in steps of 0.05 | COCO headline metric |
| AP50, AP75 | AP at fixed IoU threshold | Loose vs strict localization |
| APs, APm, APl | AP by object area (COCO: small below $32^2$ px, large above $96^2$ px) | Size analysis |
| AR@k | Average recall given at most $k$ detections | Proposal quality |

Numbers from different AP variants are not comparable. Always state which one is reported.

#### KITTI-Style 3D Detection

- Evaluates cars at IoU 0.7 and pedestrians and cyclists at IoU 0.5 (2D, BEV, and 3D variants), plus average orientation similarity (AOS) for heading.
- Objects are split into Easy, Moderate, and Hard by box height, occlusion level, and truncation. Objects that fall outside these categories are ignored rather than counted as misses.

#### nuScenes Detection

nuScenes matches by 2D center distance on the ground plane at thresholds $\{0.5, 1, 2, 4\}$ m, computes AP per class and threshold, and reports five true-positive error metrics for matched objects (at a fixed distance threshold, per the official devkit):

| Metric | Meaning |
| --- | --- |
| mATE | Mean translation error (Euclidean center distance, m) |
| mASE | Mean scale error ($1-\text{IoU}$ after aligning center and orientation) |
| mAOE | Mean orientation error (smallest yaw difference, rad) |
| mAVE | Mean absolute velocity error (m/s) |
| mAAE | Mean attribute error ($1-$ attribute classification accuracy) |

The nuScenes Detection Score combines them. With $\text{mTP}$ the five error means:

$$\text{NDS}=\frac{1}{10}\left[\,5\,\text{mAP}+\sum_{\text{mTP}}\bigl(1-\min(1,\text{mTP})\bigr)\right]$$

The devkit also restricts AP to the region of the precision-recall curve above a minimum precision and recall, so operating points with very low recall do not contribute. Check the exact rule in the devkit version you use.

```python
def nds(mAP, mATE, mASE, mAOE, mAVE, mAAE):
    tp_errors = [mATE, mASE, mAOE, mAVE, mAAE]
    return (5.0 * mAP + sum(1.0 - min(1.0, e) for e in tp_errors)) / 10.0
```

#### Waymo-Style Detection

- AP with IoU thresholds commonly 0.7 for vehicles and 0.5 for pedestrians and cyclists.
- **APH** weights each true positive by heading accuracy, so a correctly localized box with a flipped heading is penalized.
- Difficulty levels (LEVEL_1, LEVEL_2) depend on the number of LiDAR points inside the ground-truth box.
- Camera-only variants (the LET-3D-AP family) were introduced to tolerate longitudinal (depth) error, since monocular depth is inherently the weakest dimension. Check the current challenge definition before using them.

#### Argoverse 2-Style Composite Score

The composite detection score (CDS) multiplies AP-like quality by terms that reward low translation, scale, and orientation error, in the same spirit as NDS.

#### Operating-Point Metrics

Threshold-free AP rates the whole ranking, but a deployed system uses one threshold per class. For deployment decisions report:

| Metric | Why |
| --- | --- |
| Precision and recall at the deployed threshold | Actual behavior in the field |
| FPPI or false positives per hour | Maps directly to nuisance stops |
| Miss rate at a fixed FPPI | Fair comparison under an alarm budget |
| Recall by distance bin | Ties to stopping distance |
| Recall for objects intersecting the planned path | Focuses on safety-relevant objects |
| Time to first detection | Tracks how early an object is perceived |

#### Distance, Size, and Occlusion Slicing

A single mAP averages easy near-range objects with the hard far-range ones that determine safe speed. Use range bins (for example 0 to 10 m, 10 to 20 m, 20 to 40 m, beyond), size bins, occlusion bins, and lighting or weather tags. The bin edges should come from requirements (stopping distance, workspace size).

---

### Segmentation Metrics

| Metric | Formula or Definition | Notes |
| --- | --- | --- |
| Pixel (point) accuracy | Correct labels over all labels | Dominated by large classes |
| IoU per class | $\dfrac{TP_c}{TP_c+FP_c+FN_c}$ | Standard semantic segmentation measure |
| mIoU | Mean of per-class IoU over $C$ classes | Report whether rare classes are included |
| Dice (F1) | $\dfrac{2TP}{2TP+FP+FN}$ | Common in medical imaging |
| Boundary IoU / boundary F-score | Overlap restricted to a band near object contours | Exposes boundary errors that mask IoU hides |
| Instance AP | Mask-IoU-based AP | Instance segmentation |
| Panoptic Quality (PQ) | See below | Unified "things and stuff" metric |

$$\text{PQ}=\underbrace{\frac{\sum_{(p,g)\in TP}\text{IoU}(p,g)}{\lvert TP\rvert}}_{\text{SQ (segmentation quality)}}\times\underbrace{\frac{\lvert TP\rvert}{\lvert TP\rvert+\tfrac12\lvert FP\rvert+\tfrac12\lvert FN\rvert}}_{\text{RQ (recognition quality)}}$$

In PQ, a prediction and ground-truth segment match when their IoU exceeds 0.5, which makes the assignment unique.

For robots, also compute **traversability or free-space IoU** and the rate of **dangerous confusions** (for example, labeling an obstacle as drivable), which a mean over all classes can hide.

---

### Multi-Object Tracking Metrics

Tracking adds identity consistency over time. Refresher: a track is a sequence of detections associated to one object identity across frames. An **ID switch** occurs when the identity assigned to a ground-truth object changes.

$$\text{MOTA}=1-\frac{FN+FP+IDSW}{GT}$$

MOTA can be negative and is dominated by detection errors. MOTP averages localization quality over matches.

**IDF1** measures identity-level agreement over the whole sequence:

$$\text{IDF1}=\frac{2\,IDTP}{2\,IDTP+IDFP+IDFN}$$

**HOTA** balances detection and association at each localization threshold $\alpha$:

$$\text{HOTA}_\alpha=\sqrt{\text{DetA}_\alpha\cdot\text{AssA}_\alpha},\qquad \text{DetA}_\alpha=\frac{TP}{TP+FN+FP}$$



$$\text{AssA}_\alpha=\frac{1}{\lvert TP\rvert}\sum_{c\in TP}\frac{TPA(c)}{TPA(c)+FNA(c)+FPA(c)}$$

The final HOTA averages over $\alpha\in\{0.05,0.10,\dots,0.95\}$. It also decomposes into detection accuracy (DetA), association accuracy (AssA), and localization accuracy (LocA), which helps diagnose whether a tracker fails at finding or at linking objects.

**nuScenes-style AMOTA** averages a recall-normalized MOTA over several recall thresholds so that the score does not depend on one confidence cutoff:

$$\text{MOTAR}_r=\max\!\left(0,\;1-\frac{IDS_r+FP_r+FN_r-(1-r)P}{rP}\right),\qquad \text{AMOTA}=\frac{1}{n-1}\sum_{r}\text{MOTAR}_r$$

Here $P$ is the number of ground-truth positives and $r$ runs over $n-1$ recall levels in $(0,1]$ (commonly $n=40$).

Additional tracking diagnostics: mostly-tracked and mostly-lost fractions, track fragmentation count, track initialization delay, and track purity. For robots that react to moving objects, **velocity error** and **time to confirm** a new track often matter more than ID-switch counts.

---

### Depth, Stereo, and Optical Flow Metrics

With predicted depth $d_i$, ground truth $d_i^*$, and $N$ valid pixels:

| Metric | Definition |
| --- | --- |
| AbsRel | $\dfrac{1}{N}\sum\dfrac{\lvert d_i-d_i^*\rvert}{d_i^*}$ |
| SqRel | $\dfrac{1}{N}\sum\dfrac{(d_i-d_i^*)^2}{d_i^*}$ |
| RMSE | $\sqrt{\dfrac{1}{N}\sum(d_i-d_i^*)^2}$ |
| RMSE(log) | RMSE of $\log d_i-\log d_i^*$ |
| $\delta<1.25^k$ | Fraction of pixels with $\max(d_i/d_i^*,\,d_i^*/d_i)<1.25^k$, for $k=1,2,3$ |
| SILog | Scale-invariant log error: $\dfrac{1}{N}\sum g_i^2-\dfrac{\lambda}{N^2}\left(\sum g_i\right)^2$ with $g_i=\log d_i-\log d_i^*$ |
| Stereo EPE | Mean absolute disparity error (px) |
| D1-all | Fraction of pixels with disparity error above 3 px and above 5% of ground-truth disparity (KITTI convention) |
| Flow EPE | Mean Euclidean endpoint error of flow vectors |
| Fl-all | Fraction of flow outliers (error above 3 px and above 5% of magnitude, KITTI convention) |

Practical notes:

- Monocular depth is often evaluated after median or least-squares scale alignment because absolute scale is ambiguous. Robot applications that need metric depth must evaluate **without** alignment.
- Evaluate with a depth cap (for example 80 m) and state it. Error statistics change substantially with the cap.
- Sparse LiDAR ground truth is itself noisy at depth discontinuities and on reflective or transparent surfaces. Report separately on edges if boundaries matter.
- Depth error that grows with distance is expected. Prefer relative-error and range-binned views alongside absolute RMSE.

---

### Localization, Odometry, SLAM, and Mapping Metrics

#### Trajectory Error

Let $P_i$ be estimated poses, $Q_i$ ground-truth poses, and $S$ the rigid-body (or similarity) alignment between the two trajectories.

**Absolute Trajectory Error (ATE)** measures global consistency after alignment:

$$F_i=Q_i^{-1}\,S\,P_i,\qquad \text{ATE}_{\text{RMSE}}=\sqrt{\frac{1}{n}\sum_{i=1}^{n}\bigl\lVert\text{trans}(F_i)\bigr\rVert^2}$$

**Relative Pose Error (RPE)** measures local drift over an interval $\Delta$ and needs no global alignment:

$$E_i=\bigl(Q_i^{-1}Q_{i+\Delta}\bigr)^{-1}\bigl(P_i^{-1}P_{i+\Delta}\bigr),\qquad \text{RPE}_{\text{trans}}=\sqrt{\frac{1}{m}\sum_{i=1}^{m}\bigl\lVert\text{trans}(E_i)\bigr\rVert^2}$$

| Aspect | Guidance |
| --- | --- |
| Alignment | Use SE(3) alignment for metric sensors, Sim(3) for monocular systems with unknown scale. Visual-inertial systems with observable gravity may only need a 4-DoF (yaw plus translation) alignment. State what you used |
| Alignment window | Aligning over the whole trajectory can hide early drift or smear late errors across the path |
| Interval $\Delta$ | Report RPE at several intervals (time or distance) since drift grows with horizon |
| KITTI odometry | Reports average translational error (%) and rotational error (deg/m) over subsequences of 100 m to 800 m |
| Timestamp association | Associate estimated and reference poses by timestamp with a tolerance, interpolating the reference when needed |
| Rotation error | Report separately from translation. Use the angle of the relative rotation, not Euler differences |

#### Localization-System Metrics (Map-Based Robots)

| Metric | Meaning |
| --- | --- |
| Position and heading error vs. reference | Accuracy (report percentiles, not only mean) |
| Initialization success rate and time | Convergence from unknown pose |
| Relocalization success rate | Fraction within tolerance (for example 0.25 m and 2 degrees) after recovery |
| Kidnapped-robot recovery time | Robustness |
| Availability | Fraction of time the estimate meets its accuracy bound |
| Covariance credibility | See the NEES and NIS section |
| Loop-closure precision and recall | Wrong closures are far more harmful than missed ones |

#### Place Recognition

Report Recall@N (the correct place appears within the top $N$ retrievals within a distance tolerance), precision-recall curves, and maximum F1. Evaluate across revisits with appearance change (season, lighting, viewpoint) separately.

#### Map and Reconstruction Quality

$$d_{CD}(X,Y)=\frac{1}{\lvert X\rvert}\sum_{x\in X}\min_{y\in Y}\lVert x-y\rVert+\frac{1}{\lvert Y\rvert}\sum_{y\in Y}\min_{x\in X}\lVert x-y\rVert$$

| Metric | Definition |
| --- | --- |
| Accuracy | Mean distance from reconstructed points to the reference surface |
| Completeness | Mean distance from reference points to the reconstruction |
| Chamfer distance | Symmetric combination (formula above) |
| F-score at threshold $\tau$ | Harmonic mean of precision (fraction of reconstructed points within $\tau$ of the reference) and recall (fraction of reference points within $\tau$ of the reconstruction) |
| Map consistency | Variance of repeated observations of the same surface; "ghosting" from moving objects |
| Occupancy map error | Cell-wise precision and recall of occupied and free space |

---

### Pose Estimation and Manipulation Perception

For object pose $(R,t)$ against ground truth $(\hat R,\hat t)$ and model points $M$:

$$\text{ADD}=\frac{1}{\lvert M\rvert}\sum_{x\in M}\bigl\lVert(Rx+t)-(\hat Rx+\hat t)\bigr\rVert$$



$$\text{ADD-S}=\frac{1}{\lvert M\rvert}\sum_{x_1\in M}\min_{x_2\in M}\bigl\lVert(Rx_1+t)-(\hat Rx_2+\hat t)\bigr\rVert$$

ADD-S uses the closest model point and is appropriate for symmetric objects. A pose is commonly counted as correct if the value is below 10% of the model diameter, and curves of accuracy versus threshold (area under the curve) are also reported. The BOP benchmark family uses error functions such as VSD (visible surface discrepancy), MSSD (maximum symmetry-aware surface distance), and MSPD (maximum symmetry-aware projection distance), averaged into a recall score.

For automation cells, the application-level metrics are usually decisive:

| Metric | Meaning |
| --- | --- |
| Pick or grasp success rate | Fraction of attempts that succeed (with confidence interval) |
| Mean time between failures | Reliability of the perception-driven cycle |
| Cycle time | Perception latency plus motion |
| Positioning repeatability and accuracy (mm) | Vision-guided placement quality, from repeated trials |
| Read rate (barcode, OCR) | Fraction of successful reads, with false-read rate reported separately |
| Measurement system analysis (gauge repeatability and reproducibility) | Whether a vision measurement is trustworthy relative to part tolerance |

---

### Occupancy, Prediction, and Planning-Relevant Metrics

| Output | Metrics |
| --- | --- |
| Voxel occupancy | Voxel IoU or mIoU per semantic class; ray-based variants that penalize depth-inconsistent predictions; Chamfer distance for surfaces |
| Motion forecasting | ADE and FDE (average and final displacement error), minADE$_k$ and minFDE$_k$ over $k$ hypotheses, miss rate at a distance threshold |
| Planning-aware | Planner KL divergence (compares a planner's output when fed perception results vs. ground truth), collision rate of plans |
| Free space | Precision of drivable-area prediction (false free space is the dangerous error) |

Metrics that propagate perception output through a fixed planner measure the *consequence* of errors and often rank models differently than AP does.

---

### Uncertainty and Calibration Metrics

#### Estimator Consistency (NEES and NIS)

Refresher: a state estimator reports a mean $\hat{x}$ and covariance $P$. The **Normalized Estimation Error Squared** (NEES) uses ground truth, and the **Normalized Innovation Squared** (NIS) uses only the measurement residual $y$ and its covariance $S$:

$$\text{NEES}=(x-\hat x)^\top P^{-1}(x-\hat x),\qquad \text{NIS}=y^\top S^{-1}y$$

For a consistent estimator with state dimension $n$ (NEES) or measurement dimension $m$ (NIS), the expected values are $n$ and $m$, with a chi-square distribution under Gaussian assumptions. A mean well above the expectation indicates overconfidence; well below indicates conservatism.

#### Classification and Detection Confidence

$$\text{ECE}=\sum_{b=1}^{B}\frac{n_b}{N}\,\bigl\lvert\text{acc}(b)-\text{conf}(b)\bigr\rvert$$

| Metric | Use |
| --- | --- |
| ECE and reliability diagrams | Are 0.8-confidence detections correct about 80% of the time? |
| Negative log-likelihood, Brier score | Proper scoring rules sensitive to both ranking and calibration |
| Detection-calibration variants | Calibration that also conditions on box position or size |
| Predictive variance calibration (regression) | Compare predicted variance with squared error across bins |
| Sparsification curves (for depth) | Remove the most uncertain pixels first and check whether error falls |

Calibration matters because downstream consumers (trackers, fusion, planners) weight inputs by confidence and covariance. Miscalibrated detections degrade fusion even when AP is high.

---

### Robustness, Generalization, and Out-of-Distribution Evaluation

| Dimension | How to Evaluate |
| --- | --- |
| Environmental shift | Slice by weather, lighting, season, site. Hold out entire sites or time periods |
| Synthetic corruption | Apply blur, noise, fog, rain, brightness changes to images and beam dropout, jitter, or fog models to point clouds (public corruption suites exist for classification, 2D detection, and 3D detection) |
| Sensor degradation | Drop one camera or LiDAR, reduce beam count, add calibration perturbation, add time offset |
| Adversarial and spoofing | Patch attacks, LiDAR spoofing, specular and reflective traps (security-oriented) |
| Long tail | Per-class and rare-class reporting (for example frequent, common, and rare category breakdowns in long-tail benchmarks) |
| Out-of-distribution (OOD) | Treat unknown objects as a task: AUROC, AUPR, and FPR at 95% TPR for OOD detectors; unknown-object recall in open-set detection |
| Temporal stability | Flicker rate of detections, track fragmentation, frame-to-frame prediction variance |

A simple robustness summary is the retention ratio $\text{metric}_{\text{perturbed}}/\text{metric}_{\text{clean}}$, reported per perturbation type and severity. Always show the clean baseline alongside.

| Perturbation | Injection Method |
| --- | --- |
| Camera dropout | Zero the frame or hold the previous frame |
| LiDAR beam reduction | Subsample rings |
| Fog or rain | Physics-inspired point removal and intensity attenuation, or image augmentation |
| Extrinsic error | Rotate or translate the sensor transform by a bounded random amount |
| Time offset | Shift timestamps by a fixed or growing offset |
| Motion blur and exposure | Image filters or sensor settings |

---

### Runtime and Systems Metrics

Accuracy at unlimited latency is not accuracy in a robot. Evaluate the running system on target hardware.

| Metric | Notes |
| --- | --- |
| End-to-end latency | From sensor acquisition time to published result. Report p50, p95, p99, and max |
| Jitter | Variation of latency and of output period |
| Throughput | Sustained frames or scans per second |
| Deadline-miss rate | Fraction of cycles exceeding the budget |
| Staleness | Age of data at consumption time |
| Dropped-frame and queue-overflow counts | Overload indicators |
| CPU, GPU, and memory use; power and thermal behavior | Include sustained operation, since throttling changes results |
| Cold-start time | Time to first valid output |

```python
import numpy as np

def latency_report(latencies_s, deadline_s):
    x = np.asarray(latencies_s)
    return {
        "p50_ms": 1e3 * np.percentile(x, 50),
        "p95_ms": 1e3 * np.percentile(x, 95),
        "p99_ms": 1e3 * np.percentile(x, 99),
        "max_ms": 1e3 * x.max(),
        "deadline_miss_rate": float(np.mean(x > deadline_s)),
    }
```

**Streaming evaluation.** An offline evaluator that compares each output with the ground truth of the *same* frame ignores that the world moves while the model computes. Streaming-style evaluation compares the output available at time $t$ (which may be stale) with the ground truth at time $t$, so slow but accurate models are penalized appropriately. Streaming accuracy metrics for detection exist in the literature and are worth adopting for latency-sensitive robots.

Measure latency with hardware timestamps and the real middleware, not only with a model benchmark loop, because serialization, copies, and scheduling often dominate.

---

### Safety-Oriented and Requirement-Driven Metrics

Generic benchmark metrics weight all objects and frames equally. Safety cases do not.

| Metric | Definition |
| --- | --- |
| Critical-zone recall | Recall for objects inside the stopping-distance corridor of the planned path |
| Distance-to-first-detection | Range at which an object is first confirmed vs. range at which it first became visible |
| Phantom-stop rate | Spurious emergency stops or slowdowns per hour or km |
| Ghost-object rate | Persistent false tracks per hour |
| Perception availability | Fraction of time the perception status is nominal and meets its accuracy claim |
| Mean time between perception faults | Reliability metric |
| Fault detection coverage and delay | How often and how quickly injected faults are flagged |

#### Statistics for Rare Events

For rare failures, sample size dominates what can be claimed. If $n$ independent trials show zero failures, the approximate 95% upper confidence bound on the failure probability is

$$p_{\text{upper}}\approx\frac{3}{n}$$

so demonstrating a failure probability below $10^{-4}$ with 95% confidence needs about 30,000 failure-free independent trials. For observed proportions, use the Wilson interval rather than the normal approximation:

$$\frac{\hat p+\dfrac{z^2}{2n}\pm z\sqrt{\dfrac{\hat p(1-\hat p)}{n}+\dfrac{z^2}{4n^2}}}{1+\dfrac{z^2}{n}}$$

with $z\approx1.96$ for 95%. The independence assumption is strong: consecutive frames are highly correlated, so count independent *events* (encounters, scenes), not frames.

```python
import math

def wilson_interval(successes, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = successes / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (max(0.0, center - half), min(1.0, center + half))
```

Perception metrics support, but do not replace, a safety argument. For safety-rated applications, follow the relevant functional-safety and safety-of-the-intended-function standards for your domain, which define their own verification and validation requirements.

---

### System-Level and Closed-Loop Evaluation

| Mode | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Open-loop (log replay) | Run the stack on recorded data, compare outputs with labels | Cheap, reproducible, large coverage | The robot's actions do not influence the data, so compounding errors are invisible |
| Closed-loop in simulation | Simulated sensors and world respond to the robot | Safe, scriptable rare scenarios, exact ground truth | Sim-to-real gap in sensor physics and behavior |
| Hardware-in-the-loop | Real compute and sensors, simulated or replayed world | Real timing and integration | Setup cost |
| Closed-loop on test track or in a test cell | Real robot in a controlled environment | High realism | Limited coverage, cost |
| Field pilot | Real operation | True task relevance | Slow, risky, confounded by environment |

Techniques that connect perception metrics to task outcomes:

- **Error injection.** Perturb perception outputs in a controlled way (shift positions, drop objects, delay messages) and measure the effect on planner behavior to derive an *error budget*: how much perception error the task tolerates.
- **Counterfactual replay.** Feed ground-truth perception to the downstream system to measure how much task failure is attributable to perception versus planning or control.
- **Scenario-based testing.** Define a catalog of scenarios (crossing pedestrian, occluded forklift, glare, reflective floor) with parameter sweeps and pass criteria, run in simulation and replicate a subset physically.
- **Outcome metrics.** Collisions or near misses, minimum distance to obstacles, interventions per distance or time, mission completion, throughput.

A high mAP does not guarantee good closed-loop behavior, and a modest mAP can be sufficient when errors fall on irrelevant objects. Validate the correlation between your offline metric and closed-loop outcomes on your own system.

---

### Benchmarks and Datasets

Dataset sizes, annotation versions, and leaderboard rules change. The table lists purpose and headline metrics only. Verify details on the official sites.

| Benchmark | Domain and Sensors | Tasks | Headline Metrics |
| --- | --- | --- | --- |
| KITTI | Driving; stereo cameras, LiDAR, GNSS/INS | 2D/3D/BEV detection, tracking, stereo, flow, depth, odometry | AP (R40) per difficulty, HOTA/MOTA, D1 and Fl, odometry drift |
| nuScenes | Urban driving; 6 cameras, LiDAR, radars | Detection, tracking, prediction, LiDAR segmentation, panoptic | NDS, mAP, AMOTA, minADE |
| Waymo Open Dataset | Driving; multiple LiDARs and cameras | Detection, tracking, motion forecasting, segmentation, occupancy and flow | AP and APH (LEVEL_1 and LEVEL_2), MOTA, motion metrics |
| Argoverse 2 | Driving; ring cameras, LiDAR, HD maps | Detection, forecasting, map-related tasks | CDS, forecasting metrics |
| Other driving datasets (e.g., ONCE, Lyft Level 5, A2D2, PandaSet, KITTI-360) | Driving | Detection, segmentation, mapping | Varies |
| COCO | Everyday images | 2D detection, instance and panoptic segmentation, keypoints | AP@[.5:.95], AP50, AP75, APs/m/l |
| LVIS | Everyday images, long tail | Instance segmentation | AP with rare, common, frequent breakdown |
| Cityscapes | Urban street images | Semantic, instance, panoptic segmentation | mIoU, instance AP, PQ |
| ADE20K | Scene parsing | Semantic segmentation | mIoU |
| SemanticKITTI | LiDAR sequences | Semantic, panoptic, scene completion | mIoU, PQ, completion IoU |
| MOTChallenge | Pedestrian video | Tracking | HOTA, MOTA, IDF1 |
| TUM RGB-D | Indoor RGB-D | SLAM, odometry | ATE, RPE |
| EuRoC MAV | Visual-inertial, micro aerial vehicle | VIO, SLAM | ATE |
| Hilti SLAM Challenge | Construction and indoor multi-sensor | SLAM | Accuracy score vs. reference |
| ScanNet, Replica | Indoor 3D scenes | Reconstruction, 3D semantic segmentation | Chamfer, F-score, mIoU |
| Oxford RobotCar, MulRan, Mapillary SLS | Long-term, repeated routes | Place recognition, localization | Recall@N |
| NYU Depth v2, Middlebury, ETH3D, Sintel | Depth, stereo, flow | Depth and correspondence | AbsRel, $\delta$, EPE, bad-pixel rates |
| YCB-Video, LineMOD, BOP | Tabletop objects | 6D pose estimation | ADD(-S), BOP recall |
| GraspNet-1Billion, Dex-Net, ARMBench | Manipulation, warehouse picking | Grasp and object perception | Grasp success, task metrics |
| Corruption-robustness suites | Image and point-cloud variants | Robustness | Retention ratio, mean corruption error |

#### Using Public Benchmarks Responsibly

1. A benchmark encodes its operational domain (sensor layout, geography, class taxonomy, annotation rules). Strong results show competence on that distribution, not on your site.
2. Compare methods under matching constraints: backbone, pretraining data, extra data, test-time augmentation, ensembling, and compute budget.
3. Tune on validation data only. Repeated test-server submissions leak information and inflate results.
4. Cross-dataset evaluation requires explicit class mapping and box-convention conversion (axis conventions, box center vs. rear axle, size ordering, yaw definition).
5. Build a **private benchmark** from your own sites, sensors, and failure cases. Use public benchmarks for sanity checks and comparisons, and the private one for decisions.

---

### Evaluation Methodology and Statistical Rigor

#### Dataset Design

| Practice | Reason |
| --- | --- |
| Split by sequence, scene, or site, never by random frame | Adjacent frames are near-duplicates; random splits leak |
| Keep a frozen golden test set and a rolling "hard cases" set | Stable comparison plus coverage of new failures |
| Define a coverage matrix (class by range by lighting by weather by site) | Makes gaps in evaluation explicit |
| Document label taxonomy, ignore rules, and version | Reproducibility |
| Audit labels, especially for the worst model-label disagreements | Improves ground-truth quality |
| Version datasets and evaluation code together | Prevents silent metric drift |

#### Aggregation Choices

| Choice | Effect |
| --- | --- |
| Micro vs. macro averaging | Micro favors frequent classes, macro treats classes equally |
| Per-frame vs. per-dataset | Per-frame averages emphasize sparse frames; pooled metrics emphasize busy ones |
| Average over thresholds | Rewards localization precision (COCO-style) but hides single-threshold behavior |
| Mean vs. percentile | Means hide tails; report p90, p95, p99 for errors |
| Weighted by criticality | Aligns the score with risk (for example distance-weighted recall) |

#### Confidence Intervals and Comparisons

Resample independent units (sequences or scenes) with the bootstrap, and compare two models on the **same** resamples to obtain a paired confidence interval for the difference. If the interval comfortably includes zero, the data do not support a claim of improvement.

```python
import numpy as np

def bootstrap_ci(per_unit_values, stat=np.mean, n_boot=2000, alpha=0.05, seed=0):
    """per_unit_values: one value per independent unit (sequence/scene)."""
    rng = np.random.default_rng(seed)
    v = np.asarray(per_unit_values, dtype=float)
    stats = [stat(v[rng.integers(0, len(v), len(v))]) for _ in range(n_boot)]
    return tuple(np.percentile(stats, [100 * alpha / 2, 100 * (1 - alpha / 2)]))

def paired_bootstrap_diff(a, b, n_boot=2000, alpha=0.05, seed=0):
    """a, b: per-unit metrics for two models on the SAME units."""
    rng = np.random.default_rng(seed)
    d = np.asarray(a, dtype=float) - np.asarray(b, dtype=float)
    diffs = [d[rng.integers(0, len(d), len(d))].mean() for _ in range(n_boot)]
    return tuple(np.percentile(diffs, [100 * alpha / 2, 100 * (1 - alpha / 2)]))
```

For metrics that are not simple per-unit means (such as AP), compute the metric on each resampled set of sequences rather than averaging per-sequence AP values, since AP over pooled detections differs from the average of per-sequence APs.

Also control run-to-run variability: set seeds, repeat training with several seeds, and report the spread. Differences smaller than seed noise are not evidence of improvement.

#### Error Analysis

Metrics say *how much*; error analysis says *why*. Cluster false negatives and false positives by attribute (class, range, occlusion, lighting, sensor, site) and inspect samples. Maintain a failure taxonomy (missed due to occlusion, class confusion, localization error, duplicate detection, label error) and track its distribution across releases.

---

### Evaluation Pipeline Architecture

```mermaid
flowchart LR
    A["Versioned dataset and ground truth"] --> C["Matching and assignment"]
    B["Model or stack predictions (standard schema)"] --> V{"Schema and timestamp validation"}
    V -- ok --> C
    V -- invalid --> X["Reject run and report errors"]
    C --> D["Per-sample outcomes: TP, FP, FN, errors"]
    D --> E["Aggregation by class, slice, and range"]
    E --> F["Statistics: confidence intervals and paired comparison"]
    F --> G["Reports and dashboards"]
    F --> H{"Regression gates pass?"}
    H -- yes --> I["Promote build"]
    H -- no --> J["Block merge and attach failure cases"]
    D --> K["Failure-case mining and error analysis"]
```

#### Prediction Schema (Example)

A stable, tool-agnostic prediction format decouples the evaluator from model code.

```yaml
# One record per predicted object (illustrative schema)
frame_id: "seq0042_000317"
timestamp_ns: 1718200000123456789
sensor: "lidar_top"
class: "person"
score: 0.87
box:                       # center-based 3D box in the ego/base frame
  center: [12.4, -1.8, 0.9]
  size: [0.6, 0.6, 1.8]    # length, width, height (meters)
  yaw: 1.57                # radians, counter-clockwise about +z
velocity: [0.3, 1.1]       # optional, m/s in the same frame
covariance_diag: [0.04, 0.04, 0.09]   # optional, for calibration analysis
track_id: 17               # optional, for tracking metrics
```

Evaluator requirements: explicit frame and unit declarations, timestamps on the same clock as the reference, rejection of non-finite values and malformed boxes, and deterministic ordering.

#### CI Regression Gates (Example)

```yaml
evaluation:
  dataset: site_a_val_v7            # versioned, frozen
  matching: {type: center_distance, thresholds_m: [0.5, 1.0, 2.0]}
  slices:
    - {name: person_near, class: person, range_m: [0, 15]}
    - {name: person_far,  class: person, range_m: [15, 40]}
    - {name: night,       tag: lighting_night}
gates:                              # thresholds below are illustrative
  - {metric: recall,      slice: person_near, operating_point: deployed, min: 0.98}
  - {metric: fp_per_hour, slice: all,         operating_point: deployed, max: 2.0}
  - {metric: ap,          slice: person_far,  max_drop_vs_baseline: 0.01}
  - {metric: latency_p99_ms, slice: all,      max: 80}
statistics:
  bootstrap_units: sequence
  require_ci_excludes_regression: true
```

Gates should be validated by feeding the pipeline a deliberately degraded build and confirming that it fails. Store every evaluation run with the code commit, dataset version, configuration, and hardware so that results can be reproduced.

---

### Worked Example: Detection Evaluator

The following self-contained program implements COCO-style matching (greedy by score, one-to-one) and all-point AP for 2D boxes, evaluates AP at several IoU thresholds on synthetic data, and reports AP50, AP75, and AP averaged over IoU 0.50 to 0.95.

```python
import numpy as np
from collections import defaultdict


def iou_xyxy(box, boxes):
    """IoU between one box (4,) and many boxes (M,4); format [x1,y1,x2,y2]."""
    if len(boxes) == 0:
        return np.zeros(0)
    x1 = np.maximum(box[0], boxes[:, 0])
    y1 = np.maximum(box[1], boxes[:, 1])
    x2 = np.minimum(box[2], boxes[:, 2])
    y2 = np.minimum(box[3], boxes[:, 3])
    inter = np.clip(x2 - x1, 0, None) * np.clip(y2 - y1, 0, None)
    area_a = (box[2] - box[0]) * (box[3] - box[1])
    area_b = (boxes[:, 2] - boxes[:, 0]) * (boxes[:, 3] - boxes[:, 1])
    return inter / (area_a + area_b - inter + 1e-12)


def average_precision(rec, prec):
    """All-point interpolated AP: area under the monotone precision envelope."""
    mrec = np.concatenate(([0.0], rec, [1.0]))
    mpre = np.concatenate(([0.0], prec, [0.0]))
    mpre = np.maximum.accumulate(mpre[::-1])[::-1]
    idx = np.where(mrec[1:] != mrec[:-1])[0]
    return float(np.sum((mrec[idx + 1] - mrec[idx]) * mpre[idx + 1]))


def evaluate_class(dets, gts, iou_thr):
    """dets: list of (image_id, score, box); gts: dict image_id -> (K,4) array."""
    n_gt = sum(len(v) for v in gts.values())
    if n_gt == 0:
        return float("nan")
    dets = sorted(dets, key=lambda d: -d[1])
    used = {img: np.zeros(len(b), dtype=bool) for img, b in gts.items()}
    tp = np.zeros(len(dets))
    fp = np.zeros(len(dets))
    for i, (img, _score, box) in enumerate(dets):
        if img in gts and len(gts[img]) > 0:
            ious = iou_xyxy(np.asarray(box, dtype=float), gts[img])
            ious = np.where(used[img], -1.0, ious)      # only unmatched GT eligible
            j = int(np.argmax(ious))
            if ious[j] >= iou_thr:
                used[img][j] = True
                tp[i] = 1.0
                continue
        fp[i] = 1.0
    ctp, cfp = np.cumsum(tp), np.cumsum(fp)
    rec = ctp / n_gt
    prec = ctp / np.maximum(ctp + cfp, 1e-12)
    return average_precision(rec, prec)


def evaluate_map(all_dets, all_gts, classes, thresholds):
    out = {}
    for c in classes:
        gts = defaultdict(list)
        for g in all_gts:
            if g["cls"] == c:
                gts[g["image_id"]].append(g["box"])
        gts = {k: np.asarray(v, dtype=float) for k, v in gts.items()}
        dets = [(d["image_id"], d["score"], d["box"]) for d in all_dets if d["cls"] == c]
        for t in thresholds:
            out[(c, round(t, 2))] = evaluate_class(dets, gts, t)
    return out


def make_synthetic(rng, n_images=200, classes=("person", "forklift")):
    gts, dets = [], []
    for img in range(n_images):
        for c in classes:
            for _ in range(int(rng.integers(0, 4))):
                x, y = rng.uniform(0, 600, 2)
                w, h = rng.uniform(30, 120, 2)
                box = np.array([x, y, x + w, y + h])
                gts.append(dict(image_id=img, cls=c, box=box))
                if rng.random() < 0.9:                       # 90% are detected
                    jitter = rng.normal(0, 0.06 * np.array([w, h, w, h]))
                    score = float(np.clip(rng.normal(0.8, 0.1), 0.01, 0.99))
                    dets.append(dict(image_id=img, cls=c, score=score, box=box + jitter))
            for _ in range(int(rng.integers(0, 2))):         # spurious detections
                x, y = rng.uniform(0, 600, 2)
                w, h = rng.uniform(30, 120, 2)
                score = float(np.clip(rng.normal(0.4, 0.15), 0.01, 0.99))
                dets.append(dict(image_id=img, cls=c, score=score,
                                 box=np.array([x, y, x + w, y + h])))
    return dets, gts


def main():
    rng = np.random.default_rng(0)
    classes = ("person", "forklift")
    dets, gts = make_synthetic(rng, classes=classes)
    thresholds = np.arange(0.50, 0.96, 0.05)
    res = evaluate_map(dets, gts, classes, thresholds)

    def m(t):  # mean over classes at one threshold
        return np.nanmean([res[(c, round(t, 2))] for c in classes])

    print(f"AP50          : {m(0.50):.3f}")
    print(f"AP75          : {m(0.75):.3f}")
    print(f"AP@[.5:.95]   : {np.nanmean([m(t) for t in thresholds]):.3f}")
    for c in classes:
        print(f"{c:<10} AP50 = {res[(c, 0.5)]:.3f}   AP75 = {res[(c, 0.75)]:.3f}")


if __name__ == "__main__":
    main()
```

**Output**

The program prints AP50, AP75, AP averaged over IoU 0.50 to 0.95, and per-class AP50 and AP75. Qualitatively, AP50 is highest and AP falls as the IoU threshold tightens, because the localization jitter that is acceptable at IoU 0.5 produces misses at IoU 0.9. Recall is capped near the simulated detection rate of 90%, so AP stays below 1.0 even at the loosest threshold. Exact values depend on the random seed and the jitter model.

**What the example demonstrates:**

- Greedy score-ordered matching with one-to-one assignment and the effect of the IoU threshold.
- Construction of precision-recall curves and all-point interpolated AP.
- Why headline AP over a threshold range punishes imprecise localization.
- Per-class reporting alongside the mean.

---

### Worked Example: Trajectory Evaluation (ATE and RPE)

```python
import numpy as np


def umeyama(src, dst, with_scale=False):
    """Least-squares transform with dst ~ s * R @ src + t. src, dst: (N,3)."""
    mu_s, mu_d = src.mean(0), dst.mean(0)
    xs, xd = src - mu_s, dst - mu_d
    cov = xd.T @ xs / len(src)
    U, D, Vt = np.linalg.svd(cov)
    S = np.eye(3)
    if np.linalg.det(U) * np.linalg.det(Vt) < 0:
        S[2, 2] = -1.0
    R = U @ S @ Vt
    var_s = (xs ** 2).sum() / len(src)
    s = float((D * np.diag(S)).sum() / var_s) if with_scale else 1.0
    t = mu_d - s * R @ mu_s
    return s, R, t


def ate_rmse(gt_xyz, est_xyz, with_scale=False):
    s, R, t = umeyama(est_xyz, gt_xyz, with_scale)
    aligned = s * (R @ est_xyz.T).T + t
    return float(np.sqrt(np.mean(np.sum((aligned - gt_xyz) ** 2, axis=1))))


def rpe_trans_rmse(gt_T, est_T, delta=1):
    errs = []
    for i in range(len(gt_T) - delta):
        d_gt = np.linalg.inv(gt_T[i]) @ gt_T[i + delta]
        d_es = np.linalg.inv(est_T[i]) @ est_T[i + delta]
        E = np.linalg.inv(d_gt) @ d_es
        errs.append(np.linalg.norm(E[:3, 3]))
    return float(np.sqrt(np.mean(np.square(errs))))


def se2_as_se3(yaw, t):
    c, s = np.cos(yaw), np.sin(yaw)
    T = np.eye(4)
    T[:2, :2] = [[c, -s], [s, c]]
    T[:3, 3] = t
    return T


def main():
    rng = np.random.default_rng(1)
    n_steps = 500
    gt, est = [np.eye(4)], [np.eye(4)]
    for _ in range(n_steps):
        inc = se2_as_se3(0.01, [0.2, 0.0, 0.0])          # 0.2 m per step, gentle turn
        noise = se2_as_se3(rng.normal(0, 5e-4),
                           [rng.normal(0, 2e-3), rng.normal(0, 2e-3), 0.0])
        gt.append(gt[-1] @ inc)
        est.append(est[-1] @ inc @ noise)                # drift accumulates
    gt, est = np.array(gt), np.array(est)

    gt_xyz, est_xyz = gt[:, :3, 3], est[:, :3, 3]
    path_len = float(np.sum(np.linalg.norm(np.diff(gt_xyz, axis=0), axis=1)))

    print(f"path length        : {path_len:.1f} m")
    print(f"ATE RMSE (aligned) : {ate_rmse(gt_xyz, est_xyz):.3f} m")
    print(f"RPE trans (1 step) : {rpe_trans_rmse(gt, est, 1):.4f} m")
    print(f"RPE trans (50 step): {rpe_trans_rmse(gt, est, 50):.4f} m")
    print(f"final error / path : {100 * np.linalg.norm(est_xyz[-1] - gt_xyz[-1]) / path_len:.2f} %")


if __name__ == "__main__":
    main()
```

**Output**

The program prints the path length, the aligned ATE, the relative pose error at a short and a long interval, and the final-position error as a percentage of path length. The expected qualitative pattern is that RPE grows with the interval length because errors accumulate, the ATE reflects accumulated drift after best-fit alignment, and the final-position drift percentage can exceed the ATE-based impression because alignment spreads error along the path. Values depend on the seed and noise parameters.

---

### Tooling

| Tool | Purpose |
| --- | --- |
| pycocotools | Reference COCO evaluation (AP, AR) |
| nuscenes-devkit | nuScenes detection, tracking, prediction evaluation |
| waymo-open-dataset metrics | Waymo detection, tracking, and motion metrics |
| KITTI evaluation code | Official KITTI detection, odometry, and stereo scripts |
| TrackEval | HOTA, MOTA, IDF1 and related tracking metrics |
| evo | Trajectory evaluation (ATE, RPE, alignment, plotting) |
| mmdetection3d and similar frameworks | Dataset-specific evaluators integrated with training |
| torchmetrics, scikit-learn | General metric implementations (precision, recall, calibration helpers) |
| Open3D | Point-cloud distance utilities for Chamfer and F-score |
| BOP toolkit | 6D pose evaluation |

Different library versions may implement subtle protocol differences (matching rules, interpolation, ignore handling). Pin versions, and when comparing to published numbers use the official evaluator.

---

### Metric Selection Guide

| Task | Primary Metrics | Diagnostic Metrics | Deployment Metrics |
| --- | --- | --- | --- |
| 2D/3D object detection | mAP, NDS or APH where defined | TP-error metrics, range and size slices, calibration | Recall and precision at deployed threshold, false positives per hour |
| Semantic/panoptic segmentation | mIoU, PQ | Boundary IoU, per-class IoU, confusion matrix | Dangerous-confusion rate, free-space precision |
| Tracking | HOTA, AMOTA | DetA, AssA, IDF1, fragmentation | Time to confirm, track continuity for critical objects |
| Depth / stereo / flow | AbsRel and $\delta$, EPE, bad-pixel rate | Range-binned error, edge error | Metric (unaligned) error at working range |
| Odometry / SLAM | ATE, RPE, drift percentage | Per-segment error, loop-closure precision | Failure rate, recovery time, availability |
| Mapping / reconstruction | Chamfer, F-score | Accuracy and completeness | Dynamic-object ghosting rate |
| Place recognition / relocalization | Recall@N | PR curve, appearance-change slices | Relocalization success within tolerance |
| Pose estimation / grasping | ADD(-S) or BOP recall | Per-object and symmetry breakdown | Pick success rate, cycle time |
| Fusion / state estimation | Position and heading error percentiles | NEES, NIS | Availability, covariance credibility |
| Runtime | Latency percentiles | Jitter, queue depth | Deadline-miss rate |
| Closed-loop system | Task success, collisions, interventions | Error-injection sensitivity | Mean time between failures |

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Reporting one global mAP | Hides far-range, rare-class, and night failures | Slice by range, class, lighting, and weather |
| Random frame-level train/test split | Leakage through near-duplicate frames | Split by sequence, scene, or site |
| Comparing different AP variants | Misleading rankings | State variant and use official evaluators |
| Different ignore or filtering rules across methods | Apples-to-oranges comparison | Fix ground-truth filtering once |
| Evaluating only threshold-free AP for deployment | Operating behavior unknown | Add operating-point metrics at the deployed threshold |
| Ignoring latency | Accurate but too slow to be useful | Streaming evaluation and latency percentiles on target hardware |
| Treating labels as perfect | Noise in metrics, false "false positives" | Audit labels, estimate annotation uncertainty |
| Reference no better than system under test | Metric dominated by reference error | Use a substantially more accurate reference |
| Unsynchronized reference timestamps | Apparent error proportional to speed | Calibrate and verify time offsets |
| Alignment hides error (ATE) or inflates it | Misleading drift picture | Report RPE at multiple intervals and state alignment type |
| Scale-aligned depth reported for metric needs | Overstated usefulness | Evaluate unaligned depth when metric scale matters |
| Frame-level bootstrap on correlated data | Overconfident intervals | Resample sequences or scenes |
| Declaring improvement within noise | False progress | Paired confidence intervals and multiple seeds |
| Tuning on the test set or repeated leaderboard submissions | Inflated results | Separate validation set, limited test access |
| Averaging away rare critical failures | Safety-relevant misses invisible | Criticality-weighted slices and failure-case review |
| Benchmark-only validation | Poor transfer to the deployment domain | Private benchmark from target sites and failure cases |
| Ignoring calibration | Fusion and planning mis-weight inputs | Track ECE, NEES, NIS alongside accuracy |
| Metric drift from silent library upgrades | Irreproducible regressions | Pin evaluator versions, store configs with results |
| Offline-only evaluation | Compounding errors and feedback effects missed | Add closed-loop and scenario-based tests |

---

**Conclusion**

Perception evaluation is a layered measurement system. Metrics at the sensor, algorithm, estimation, subsystem, and closed-loop levels answer different questions, and each needs a documented protocol: ground truth with known quality, explicit matching and ignore rules, slices aligned to requirements, and statistics that respect data correlation. Public benchmarks (KITTI, nuScenes, Waymo Open Dataset, COCO, Cityscapes, SemanticKITTI, TUM RGB-D, EuRoC, BOP, and others) provide comparable baselines, but deployment decisions rest on operating-point metrics, calibration, latency, robustness under degradation, and a private benchmark that reflects the real operating domain. Automating the whole process with versioned datasets, standard prediction schemas, confidence intervals, and regression gates turns evaluation from a one-time report into a continuous safeguard against regressions.

**Related Topics**

- Dataset curation, annotation quality management, and auto-labeling pipelines
- Sensor calibration evaluation (intrinsic, extrinsic, and temporal) and online calibration monitoring
- Uncertainty estimation methods (ensembles, Monte Carlo dropout, evidential approaches) and their calibration
- Open-set recognition and out-of-distribution detection for robotics
- Simulation-based testing, scenario description languages, and sim-to-real validation
- Safety assurance for machine-learning perception (safety cases, SOTIF-style analysis, functional-safety standards)
- Streaming and latency-aware perception evaluation
- Sensor health monitoring, fault injection, and degradation handling
- Learning-based vs. classical SLAM evaluation and long-term localization benchmarks
- MLOps for perception: experiment tracking, data versioning (for example DVC-style tooling), and continuous evaluation
- Active learning and hard-case mining driven by evaluation failures
- Statistical methods for rare-event estimation and reliability demonstration