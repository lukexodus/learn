## Requirements for Machine Learning Components


### Overview

Machine learning (ML) components differ from conventional software components because their behavior is learned from data rather than explicitly programmed. In robotics and automation systems, ML components commonly appear in perception (object detection, segmentation, pose estimation), state estimation, motion planning, grasp prediction, anomaly detection, and predictive maintenance. Requirements engineering for these components must therefore specify not only what the component does, but also the data it learns from, the operating conditions under which it must perform, how performance is measured, and how the surrounding system tolerates its errors.

Traditional requirements assume a deterministic mapping from inputs to outputs that can be verified against a specification. An ML component approximates a function from examples, so its correctness is statistical, its failure modes are often non-obvious, and its behavior can degrade when the input distribution shifts. Requirements must be written so they can be tested statistically and traced to system-level safety and performance goals.

**Key Points**

- ML requirements are statistical: they are stated as thresholds over metrics measured on defined datasets, not as pass/fail on individual inputs.
- Data is a first-class requirements artifact, alongside functional and non-functional requirements.
- The component's Operational Design Domain (ODD) bounds where the requirements apply.
- System-level requirements must be decomposed into component-level ML requirements, with explicit handling for residual error.
- Requirements continue past deployment through monitoring and retraining criteria.

### Why ML Requirements Are Different

| Aspect | Conventional Component | ML Component |
| --- | --- | --- |
| Specification source | Written logic | Training data plus objective function |
| Correctness | Deterministic, verifiable per input | Statistical, verified over distributions |
| Failure behavior | Usually traceable to a code defect | Often emergent; may be unexplainable |
| Change trigger | Code change | Code, data, hyperparameter, or retraining change |
| Degradation | Rare without change | Possible under distribution shift |
| Testing | Unit and integration tests | Dataset evaluation, slicing, stress and adversarial tests |

Because the specification is implicit in the data, an incomplete or biased dataset is effectively a requirements defect. This is why requirements engineering for ML spans data, model, and system layers.

### Requirement Categories

#### 1. Functional and Task Requirements

These define the task the model performs, its inputs and outputs, and the interface contract with neighboring components.

- **Task definition:** for example, "Detect and localize pallets in RGB-D frames and output 6-DoF pose."
- **Input specification:** sensor type, resolution, frame rate, coordinate frame, preprocessing assumptions.
- **Output specification:** classes, bounding boxes or poses, confidence scores, units, coordinate frames, message schema.
- **Interface timing:** output rate and staleness limits so downstream planners can rely on it.

#### 2. Performance Requirements

Performance requirements must name the metric, the dataset it is measured on, the threshold, and the condition slices.

- **Classification/detection:** precision, recall, F1, mean average precision (mAP) at a stated IoU threshold.
- **Regression/pose:** mean absolute error, root mean squared error, angular error, translation error.
- **Safety-relevant metrics:** false-negative rate for hazard detection, often with a stricter threshold than false-positive rate.
- **Per-slice performance:** thresholds for subgroups such as lighting conditions, object types, or occlusion levels, so aggregate metrics do not hide weak regions.

A useful pattern is to weight errors by consequence. For a detection component, requirements may set an expected cost:

$$C = c_{FN}\cdot FNR + c_{FP}\cdot FPR$$

where $c_{FN}$ and $c_{FP}$ are the costs of a missed detection and a false alarm, and $FNR$ and $FPR$ are the corresponding rates. In safety contexts $c_{FN} \gg c_{FP}$, which pushes the operating threshold toward higher recall.

#### 3. Data Requirements

Data requirements are among the most important for ML components.

- **Coverage:** the dataset must represent the ODD, including rare but critical conditions (glare, dust, motion blur, sensor noise).
- **Quantity:** minimum samples per class and per condition slice.
- **Quality:** labeling accuracy, inter-annotator agreement, label taxonomy, handling of ambiguous cases.
- **Representativeness:** collected with the deployed sensor configuration, not only public benchmarks.
- **Balance and bias:** limits on class imbalance and documented mitigation.
- **Provenance and governance:** source, licensing, consent where personal data is involved, versioning, and retention.
- **Separation:** disjoint train, validation, and test sets, with the test set frozen and protected from tuning. Sets should be split by scene or session, not random frame, to avoid leakage from temporally adjacent frames.

#### 4. Robustness and Safety Requirements

- **Distribution shift tolerance:** the component must meet stated performance under defined shifts (lighting, weather, sensor aging, new object variants).
- **Noise and perturbation tolerance:** performance bounds under sensor noise, compression, or calibration drift.
- **Out-of-distribution (OOD) detection:** the component should flag inputs outside its ODD rather than return a confident wrong answer.
- **Uncertainty reporting:** calibrated confidence so downstream logic can act on it.
- **Fail-safe behavior:** defined outputs and system responses when confidence is low or the component fails (stop, slow down, hand over to a human, fall back to a conservative algorithm).
- **Adversarial considerations:** where relevant, resistance to deliberate perturbation or spoofing. [Inference] The degree of adversarial robustness needed depends heavily on the threat model of the deployment.

Calibration can be stated as a requirement using Expected Calibration Error (ECE):

$$ECE = \sum_{m=1}^{M} \frac{|B_m|}{n}\,\left|\text{acc}(B_m) - \text{conf}(B_m)\right|$$

where predictions are grouped into $M$ confidence bins $B_m$, $n$ is the total number of samples, $\text{acc}(B_m)$ is the empirical accuracy in the bin, and $\text{conf}(B_m)$ is the mean predicted confidence. A requirement might state $ECE \le 0.05$ on the test set.

#### 5. Resource and Real-Time Requirements

- **Latency:** end-to-end inference latency budget, including preprocessing and postprocessing, often stated at a percentile (for example, p99 under 50 ms).
- **Throughput:** frames or inferences per second on target hardware.
- **Compute and memory:** limits on GPU/NPU/CPU use, memory footprint, power draw and thermal budget.
- **Determinism and jitter:** bounds on timing variance where real-time scheduling matters.
- **Deployment target:** the specific accelerator, runtime, and quantization level, since quantization or pruning can change accuracy.

#### 6. Explainability and Transparency Requirements

- **Interpretability needs:** whether operators, auditors, or regulators need explanations.
- **Logging:** capture of inputs, outputs, confidence, and model version for incident analysis.
- **Model documentation:** model cards and datasheets describing intended use, limits, and known failure modes.

#### 7. Lifecycle and Maintainability Requirements

- **Versioning and traceability:** each deployed model traceable to its training data version, code commit, and hyperparameters.
- **Monitoring:** runtime metrics for input drift, confidence distribution, and downstream error signals.
- **Retraining triggers:** explicit criteria (drift threshold, performance drop, new environment) that initiate retraining.
- **Validation gates:** regression tests that a new model must pass before release, including comparison against the current model.
- **Rollback:** the ability to revert to a previous model version.

#### 8. Ethical, Legal, and Regulatory Requirements

- **Privacy:** handling of camera or personal data captured by robots operating around people.
- **Fairness:** for components that interact with or make decisions about people, checks for disparate performance.
- **Standards alignment:** [Inference] depending on domain, relevant frameworks may include ISO 26262 and SOTIF (ISO 21448) for automotive, ISO 10218 and ISO/TS 15066 for industrial and collaborative robots, and emerging ML-specific guidance such as ISO/IEC TR 5469 and the EU AI Act. Applicability and obligations should be confirmed for the specific product and jurisdiction.

### Operational Design Domain (ODD)

The ODD is the explicit description of the conditions under which the ML component is required to work. It anchors every other requirement.

**Example ODD for a warehouse pallet-detection component:**

- Environment: indoor warehouse, floor markings present
- Lighting: 100 to 1000 lux, no direct sunlight through dock doors
- Objects: standard EUR and GMA pallets, wrapped or unwrapped, stacked up to 2 high
- Distance: 0.5 to 6 m from sensor
- Speed: vehicle speed up to 1.5 m/s
- Exclusions: outdoor use, heavy fog or steam, damaged pallets beyond a stated deformation

Requirements are only valid inside the ODD. Outside it, the system must detect the excursion and enter a safe state.

### Decomposing System Requirements into ML Requirements

A system-level safety goal cannot be assigned to an ML component directly. It must be decomposed.

```mermaid
flowchart TD
    A[System Goal: No collision with humans] --> B[Safety Requirement: Detect humans within 5 m]
    B --> C[ML Requirement: Person detection recall >= 99.5% in ODD]
    B --> D[ML Requirement: Latency p99 <= 40 ms]
    B --> E[ML Requirement: OOD flag on low-confidence inputs]
    B --> F[Architecture: Redundant LiDAR-based safety monitor]
    C --> G[Data Requirement: Coverage of posture, clothing, occlusion slices]
    E --> H[Fail-safe: Reduce speed or stop]
    F --> H
```

Key decomposition principles:

- **Architectural mitigation:** because ML errors cannot be fully eliminated, the architecture often adds independent monitors, redundant sensing modalities, or conventional safety layers that bound the impact of ML mistakes.
- **Error budgeting:** allocate a portion of the acceptable system failure rate to the ML component, given the mitigations around it.
- **Traceability:** each ML requirement links up to a system requirement and down to datasets, tests, and monitoring.

### Writing Testable ML Requirements

A well-formed ML requirement includes:

1. The component and task
2. The metric
3. The threshold
4. The evaluation dataset or protocol
5. The condition or slice
6. The confidence level of the estimate, where applicable

**Weak requirement:** "The detector shall be accurate."

**Improved requirement:** "Within the ODD, the pallet detector shall achieve recall of at least 98% at IoU 0.5 on the frozen validation-site test set, with no condition slice (lighting, occlusion, stacking height) falling below 95%, with the lower bound of the 95% confidence interval above the stated threshold."

For a metric estimated from $n$ test samples with observed proportion $\hat{p}$, a normal-approximation confidence interval is:

$$\hat{p} \pm z_{\alpha/2}\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

This shows why test set size is itself a requirement: demonstrating a very high recall with narrow uncertainty requires a large number of positive examples. For rare-event thresholds, the normal approximation is poor, and exact or Wilson intervals are generally preferred.

### Stakeholder Perspectives

| Stakeholder | Typical Concerns | Example Requirement Input |
| --- | --- | --- |
| Operators | Reliability, nuisance stops, ease of override | Maximum false-stop rate per shift |
| Safety engineers | Hazard coverage, failure modes | Recall thresholds, fail-safe behavior |
| Data scientists | Data availability, metric feasibility | Dataset size, labeling protocol |
| Systems architects | Interfaces, latency, redundancy | Timing budget, message schema |
| Maintenance teams | Diagnosis, updates | Logging, versioning, rollback |
| Regulators/auditors | Traceability, documentation | Model cards, validation evidence |
| Customers/product owners | Throughput, cost | Cycle time, hardware cost limits |

Eliciting requirements from these groups often reveals conflicts, such as a safety team wanting high recall while operators want fewer false stops. Requirements should make the tradeoff explicit through the cost-weighted metric and operating point.

### Example: Requirements Specification Fragment

**Example**

Component: `PalletPoseEstimator` (vision-based pose estimation for an autonomous forklift)

| ID | Category | Requirement |
| --- | --- | --- |
| ML-FUN-01 | Functional | Output 6-DoF pallet pose in the vehicle base frame at 15 Hz with a confidence value in $[0,1]$. |
| ML-PERF-01 | Performance | Translation error ≤ 2 cm and yaw error ≤ 2° for at least 95% of test samples within 0.5 to 3 m. |
| ML-PERF-02 | Performance | Pallet detection recall ≥ 98% in the ODD; per-slice recall ≥ 95%. |
| ML-DATA-01 | Data | Training and test data collected with the production sensor at ≥ 3 sites, split by site and session. |
| ML-DATA-02 | Data | ≥ 500 annotated samples per lighting slice in the test set; label agreement (Cohen's kappa) ≥ 0.85. |
| ML-ROB-01 | Robustness | Meet ML-PERF-02 under injected Gaussian sensor noise up to a defined standard deviation. |
| ML-ROB-02 | Robustness | Flag inputs with OOD score above threshold $\tau$ and report low-confidence status. |
| ML-CAL-01 | Calibration | ECE ≤ 0.05 on the test set. |
| ML-RES-01 | Resource | p99 inference latency ≤ 50 ms on the target embedded GPU at the deployed quantization. |
| ML-SAF-01 | Safety | On low-confidence or OOD status, the vehicle shall reduce speed to ≤ 0.3 m/s and request confirmation. |
| ML-LIFE-01 | Lifecycle | Each model release is traceable to dataset version, commit hash, and training configuration. |
| ML-LIFE-02 | Lifecycle | Trigger retraining review if the 7-day mean confidence drops by more than a defined margin or input drift exceeds a set threshold. |

The numeric values here are illustrative. Actual thresholds must be derived from hazard analysis and system-level targets, and validated for the specific deployment.

### Verification and Validation Implications

Requirements should be written with the verification method in mind.

- **Offline evaluation:** metrics on held-out test sets, sliced by condition.
- **Stress and robustness testing:** synthetic perturbations, simulated edge cases, domain randomization.
- **Simulation testing:** closed-loop tests in a simulator for scenarios that are dangerous or rare in reality. [Inference] Simulation fidelity limits how far results transfer to real hardware, so a sim-to-real gap analysis is usually needed.
- **Field and shadow-mode testing:** running the model in parallel with the production system without acting on its output, to compare against ground truth or the incumbent.
- **Runtime monitoring:** ongoing checks against the same requirements after deployment.

Behavior may vary with hardware, runtime version, and quantization, so validation should be repeated on the actual deployment target.

### Common Pitfalls

- Specifying only aggregate accuracy and ignoring rare, high-consequence slices.
- Treating public benchmark performance as evidence of ODD performance.
- Leaking test data into training through random frame splits of continuous recordings.
- Omitting the fail-safe path and assuming the model will never be wrong.
- Leaving data quality and coverage unspecified.
- Not defining retraining and rollback criteria, leaving the model unmanaged after release.
- Setting thresholds without linking them to a hazard analysis or system goal.
- Requiring perfection (for example, 100% recall), which is not statistically demonstrable and encourages misleading tests.

### Conclusion

Requirements for machine learning components extend conventional requirements engineering to cover data, statistical performance, uncertainty, robustness, operating domain, and lifecycle. The central practice is to bound the component with an explicit ODD, decompose system-level goals into measurable ML requirements, treat data as a specified artifact, and design the surrounding architecture so residual ML error is contained. Testable, traceable, stakeholder-informed requirements make ML components verifiable and maintainable within robotics and automation systems.

**Related Topics**

- Operational Design Domain definition and scenario coverage
- Safety of the Intended Functionality (SOTIF) and hazard analysis for ML
- Dataset specification, datasheets, and model cards
- Uncertainty estimation and calibration methods
- Out-of-distribution detection techniques
- Runtime monitoring and safety-monitor architectures
- Sim-to-real validation and simulation-based testing
- MLOps, model versioning, and continuous validation pipelines
- Verification and validation strategies for learned components