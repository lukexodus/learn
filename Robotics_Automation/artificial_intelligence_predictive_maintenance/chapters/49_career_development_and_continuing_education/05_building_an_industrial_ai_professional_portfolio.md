## Building an Industrial AI Professional Portfolio


### Purpose and Audience

A professional portfolio for industrial AI and predictive maintenance work targets three distinct evaluators: hiring managers at manufacturing or industrial IoT companies, technical interviewers assessing engineering depth, and potential clients or collaborators evaluating consulting credibility. Each audience weighs different signals — hiring managers scan for domain relevance and production experience, technical interviewers probe implementation correctness and tradeoff reasoning, and clients look for communication clarity and business-outcome framing. A single portfolio should serve all three by layering a high-level narrative over rigorous technical detail that can be drilled into.

Unlike general machine learning portfolios that emphasize novel model architectures, an industrial AI portfolio must demonstrate competence in three additional areas that pure ML roles do not test: sensor data engineering (handling noisy, missing, and asynchronous multivariate time-series), domain-informed feature construction (translating vibration, thermal, or acoustic signals into physically meaningful indicators), and deployment realism (edge constraints, latency budgets, and integration with existing SCADA/MES/CMMS systems).

### Core Portfolio Components

**Key Points**

- A curated set of 3-5 deep projects outperforms 15 shallow ones for hiring signal
- Each project should map to a recognizable industrial AI subproblem: anomaly detection, remaining useful life (RUL) estimation, fault classification, or maintenance scheduling optimization
- Code repositories must include reproducibility artifacts (environment files, seed control, data provenance notes)
- A written case study accompanies each project, separate from the code, explaining the decision process

The recommended structure per project:

```mermaid
flowchart TD
    A[Problem Framing] --> B[Data Acquisition and Provenance]
    B --> C[Exploratory Signal Analysis]
    C --> D[Feature Engineering]
    D --> E[Model Selection and Baseline]
    E --> F[Evaluation Under Realistic Constraints]
    F --> G[Deployment or Simulation Artifact]
    G --> H[Written Case Study]
```

### Project Archetype 1: Bearing Fault Diagnosis

This archetype demonstrates classical signal processing fused with machine learning, using a well-known public dataset such as the Case Western Reserve University (CWRU) bearing dataset or the PRONOSTIA/FEMTO-ST bearing degradation dataset.

**Technical depth to demonstrate:**

- Time-domain features: RMS, kurtosis, crest factor, skewness
- Frequency-domain features: FFT-derived spectral peaks aligned to bearing characteristic defect frequencies (BPFO, BPFI, BSF, FTF)
- Time-frequency features: Short-Time Fourier Transform (STFT) or Continuous Wavelet Transform (CWT) scalograms fed into a CNN
- A comparison table showing classical ML (SVM or Random Forest on handcrafted features) against a deep learning approach (1D-CNN or CNN-on-spectrogram), with discussion of when the added complexity of deep learning is or is not justified by accuracy gains

The bearing defect frequency for the outer race is commonly expressed as:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $n$ is the number of rolling elements, $f_r$ is the shaft rotational frequency, $d$ is the ball diameter, $D$ is the pitch diameter, and $\phi$ is the contact angle. Including this derivation in the portfolio signals genuine domain understanding rather than black-box model application.

### Project Archetype 2: Remaining Useful Life (RUL) Estimation

RUL estimation is one of the most sought-after skills in industrial AI hiring, commonly evaluated on datasets like NASA's C-MAPSS turbofan degradation simulation.

**Key Points**

- Frame RUL as a regression problem with censored/right-truncated targets, not naive supervised regression
- Demonstrate piecewise-linear RUL labeling (capping early-life RUL at a constant) to reflect the reality that degradation is often undetectable until a later onset point
- Show at least two model families: an LSTM/GRU sequence model and a gradient-boosted tree on window-aggregated features
- Report evaluation using an asymmetric scoring function (such as the official C-MAPSS scoring metric, which penalizes late predictions more heavily than early ones) rather than plain RMSE, since false late-warnings carry more real-world cost than conservative early warnings

**Example** asymmetric scoring function used in C-MAPSS-style evaluation:

$$s = \begin{cases}
\sum_i \left(e^{-d_i/13} - 1\right) & d_i < 0 \\
\sum_i \left(e^{d_i/10} - 1\right) & d_i \geq 0
\end{cases}$$

where $d_i = \hat{y}_i - y_i$ is the predicted-minus-actual RUL error. Portfolios that only report RMSE without acknowledging this asymmetry read as less domain-aware to technical reviewers.

### Project Archetype 3: Multivariate Anomaly Detection for Continuous Processes

This archetype targets process industries (chemical, oil & gas, power generation) where labeled failure data is scarce and unsupervised or semi-supervised approaches dominate.

**Technical depth to demonstrate:**

- Autoencoder-based reconstruction error thresholding, with explicit discussion of threshold selection (e.g., using extreme value theory (EVT) or percentile-based thresholds on a validation window) rather than an arbitrarily chosen cutoff
- Comparison against simpler baselines: PCA-based Hotelling's T² and SPE (Q-statistic) control charts, which are still standard in industrial process monitoring and demonstrate awareness of pre-deep-learning practice
- Discussion of concept drift: how the model handles legitimate process regime changes (e.g., a planned setpoint change) versus true anomalies, since naive anomaly detectors flag both identically

### Deployment and Systems-Awareness Artifacts

**Key Points**

- Include at least one project with an edge-deployment or latency-constrained component (e.g., model exported to ONNX or TensorFlow Lite, benchmarked for inference time on a resource-constrained target such as a Raspberry Pi or an industrial PC)
- Document the full data pipeline, not just the model: ingestion (MQTT/OPC-UA simulation), buffering, feature computation windowing, and inference serving
- Include a simple architecture diagram showing how the model would integrate with existing plant systems

```mermaid
flowchart LR
    S[Sensors / PLC] --> OPC[OPC-UA Server]
    OPC --> MQTT[MQTT Broker]
    MQTT --> FE[Feature Engineering Service]
    FE --> INF[Inference Service]
    INF --> ALERT[Alerting / CMMS Integration]
    INF --> DASH[Monitoring Dashboard]
```

This diagram-level artifact matters because hiring managers in industrial settings are frequently evaluating whether a candidate understands that a model is one component in a larger operational technology (OT) stack, not a standalone deliverable.

### Written Case Studies: Structure and Content

Each project's case study should follow a consistent, scannable structure so a reviewer can extract signal in under five minutes:

1. **Problem Statement** — one paragraph, framed in business/operational terms (e.g., "unplanned downtime cost" rather than "classification accuracy")
2. **Data** — source, size, sampling rate, known limitations, and how those limitations were handled
3. **Approach** — modeling choices and, critically, the alternatives that were considered and rejected, with reasoning
4. **Results** — quantitative metrics appropriate to the task (precision/recall/F1 for fault detection with class imbalance noted; asymmetric scoring for RUL; not accuracy alone)
5. **Limitations** — an explicit, honest section. [Inference] Reviewers in this domain tend to trust portfolios more when limitations are stated candidly, since overstated claims are a common red flag in junior candidates' work
6. **What I'd Do With More Resources** — signals seniority and awareness of the gap between a portfolio project and a production system

### Communication Artifacts Beyond Code

**Key Points**

- A short (5-10 minute) recorded walkthrough of one flagship project, explaining the reasoning aloud — useful for asynchronous technical screening
- A one-page visual summary (not a slide deck) per project usable as a leave-behind after interviews
- A blog-style write-up of one non-obvious lesson learned (e.g., "why reconstruction-error thresholding failed on our data and what fixed it") — demonstrates critical thinking more than a polished success story does

### Repository Hygiene and Reproducibility

- Pin dependency versions (`requirements.txt` with exact versions, or a lockfile) so reviewers can reproduce results months later
- Separate notebooks (exploration) from production-style modules (`src/` with functions and classes, tested)
- Include a `README.md` per project with: problem summary, setup instructions, how to reproduce headline results, and a link to the full case study
- Avoid committing raw proprietary or large datasets; instead document the data source and provide a download/preprocessing script

### Positioning for Different Audiences

| Audience | What to Emphasize | Portfolio Element |
| --- | --- | --- |
| Hiring manager (manufacturing/IIoT) | Domain relevance, business framing | Case study problem statements, ROI language |
| Technical interviewer | Correctness, tradeoff reasoning | Code quality, "alternatives considered" sections |
| Consulting client | Clarity, communication | One-page visual summaries, recorded walkthroughs |

**Next Steps**

- Select one flagship project and take it through full deployment simulation (edge export + latency benchmark) rather than stopping at model training
- Draft the "Limitations" and "What I'd Do With More Resources" sections for existing projects retroactively if missing
- Build the systems-integration architecture diagram even for projects that were only trained offline, to demonstrate deployment awareness
- Pursue a domain-recognized certification (e.g., vibration analysis certification such as ISO 18436-2 Category I/II) if pursuing a role emphasizing mechanical fault diagnosis, as this credential is frequently checked by hiring managers in this specific niche
- Contribute one non-trivial pull request to an open-source industrial AI or time-series library (e.g., `tsfresh`, `sktime`, or a PdM-specific toolkit) to demonstrate collaborative engineering ability beyond solo projects