## Case Studies in Physics Informed Predictive Maintenance

### Overview

This item surveys real-world and representative applications of physics-informed and hybrid modeling techniques in predictive maintenance, illustrating how the concepts introduced in Physics Informed Neural Network Fundamentals, Combining Physical Models with Data Driven Models, Digital Model Calibration with Sensor Data, and Hybrid Prognostics Approaches are applied to specific industrial assets. Each case study describes the physical system, the failure mechanism, the hybrid modeling approach used, and the practical outcomes and limitations reported.

### Case Study 1: Aircraft Turbofan Engine Degradation (NASA C-MAPSS)

**Context**: The NASA Commercial Modular Aero-Propulsion System Simulation (C-MAPSS) dataset is one of the most widely used public benchmarks in prognostics research, simulating turbofan engine degradation across multiple operating conditions and fault modes (e.g., High-Pressure Compressor degradation).

**Approach**: Because full engine thermodynamic cycle models are well established (based on Brayton cycle thermodynamics and component efficiency maps), many published approaches use a hybrid structure: a physics-based or semi-empirical degradation model establishes the expected relationship between sensor readings (temperatures, pressures, rotor speeds) and a latent health index, while deep learning models — commonly LSTM, CNN, or Transformer-based architectures — are trained on the resulting multivariate sensor time series to predict Remaining Useful Life directly, sometimes incorporating physics-informed loss terms that penalize non-monotonic or physically implausible degradation trajectories.

**Key Points**

- The C-MAPSS dataset is simulation-generated rather than from real aircraft, which means published results demonstrate the feasibility of hybrid architectures but should not be interpreted as validated real-world performance figures. [Unverified: real-world RUL prediction accuracy on physical turbofan fleets can differ meaningfully from benchmark results on simulated data due to sensor noise characteristics, unmodeled fault modes, and operational variability not captured in the simulation.]
- A common finding across the literature is that incorporating physics-derived features (e.g., estimated component efficiency, physics-informed health indices) as inputs to the deep learning model, rather than raw sensor values alone, generally improves prediction consistency and reduces the data volume required for training, aligning with the Physics-Guided Feature Engineering pattern.

### Case Study 2: Rolling-Element Bearing Remaining Useful Life

**Context**: Bearings are among the most common failure points in rotating machinery (motors, pumps, gearboxes, wind turbine drivetrains), and their degradation is well studied via vibration analysis.

**Approach**: A well-established physics foundation exists in the form of bearing characteristic defect frequencies (Ball Pass Frequency Outer race, Ball Pass Frequency Inner race, Ball Spin Frequency, Fundamental Train Frequency), computed directly from bearing geometry and shaft speed:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $n$ is the number of rolling elements, $f_r$ is shaft rotational frequency, $d$ is rolling element diameter, $D$ is pitch diameter, and $\phi$ is the contact angle. Typical hybrid pipelines extract spectral energy at and around these physics-derived characteristic frequencies as engineered features, combine them with statistical time-domain features (kurtosis, RMS, crest factor), and feed the combined feature set into a gradient boosted tree or LSTM model trained on run-to-failure vibration datasets (e.g., the widely used IMS bearing dataset or PRONOSTIA/FEMTO-ST dataset) to predict RUL.

**Key Points**

- This exemplifies the Physics-Guided Feature Engineering hybrid pattern: the physics informs which frequency bands are diagnostically meaningful, while the ML model learns the complex mapping from feature evolution to RUL, which is not reducible to a simple closed-form degradation equation due to the highly nonlinear, multi-stage nature of bearing spall progression.
- Published benchmark studies on datasets such as PRONOSTIA/FEMTO-ST report that combining physics-derived spectral features with data-driven trajectory modeling generally outperforms purely statistical feature sets in early fault detection sensitivity. [Inference: the magnitude of improvement is dataset- and model-specific and should not be assumed to generalize uniformly across all bearing types and operating conditions.]

### Case Study 3: Lithium-Ion Battery State-of-Health and RUL Estimation

**Context**: Battery degradation (capacity fade, internal resistance growth) is critical for electric vehicle fleets, grid storage, and industrial backup power systems, where premature failure has significant safety and cost implications.

**Approach**: Electrochemical models — ranging from simplified equivalent circuit models to more detailed Single Particle Models (SPM) or full Pseudo-2D (P2D) electrochemical models — provide a physics-based description of voltage/current/temperature relationships and capacity fade mechanisms (SEI layer growth, lithium plating). Because full P2D models are computationally expensive for real-time use, hybrid approaches commonly train neural network surrogates (in some cases physics-informed neural networks, as covered under Physics Informed Neural Network Fundamentals) to approximate electrochemical model outputs at a fraction of the computational cost, then combine this with a data-driven trajectory model (often an LSTM, Gaussian Process, or particle filter) to project capacity fade forward to the end-of-life threshold, commonly defined as 80% of rated capacity.

**Key Points**

- A well-documented nonlinear phenomenon in lithium-ion degradation is the "knee point" — a period of accelerated capacity fade after an initially near-linear degradation phase — which purely physics-based linear approximations tend to underpredict in severity, motivating the data-driven trajectory correction component of hybrid battery prognostics pipelines. [Inference: the exact onset and severity of the knee point is cell-chemistry- and usage-pattern-dependent, and hybrid models generally require calibration or retraining across distinct battery chemistries and duty cycles.]
- Parameter calibration of equivalent circuit or electrochemical model parameters (internal resistance, diffusion coefficients) from field voltage/current/temperature sensor data is a direct application of Digital Model Calibration with Sensor Data, often implemented via Kalman filter variants for online state-of-health tracking.

### Case Study 4: Wind Turbine Gearbox and Drivetrain Monitoring

**Context**: Wind turbine gearboxes operate under highly variable, stochastic wind-driven loading, making purely physics-based fatigue life prediction (based on nominal design load spectra) frequently inaccurate for individual turbines subject to site-specific wind conditions and turbulence.

**Approach**: A common hybrid pattern combines a physics-based fatigue damage accumulation model — typically Miner's rule applied to a stress-cycle (S-N) curve derived from gear and bearing material properties — with data-driven load estimation from SCADA (Supervisory Control and Data Acquisition) sensor data, since direct strain/torque measurement is often impractical at scale across a wind farm. Machine learning models are trained to estimate effective loading and damage accumulation rates from more readily available signals (rotor speed, pitch angle, power output, vibration), which are then fed into the physics-based cumulative damage calculation:

$$D = \sum_{i} \frac{n_i}{N_i}$$

where $n_i$ is the number of cycles experienced at stress level $i$ (estimated via the ML load model) and $N_i$ is the number of cycles to failure at that stress level (from the material S-N curve).

**Key Points**

- This is an example of Series Model Coupling (ML → Physics), where the machine learning component estimates an input to the physics-based damage model rather than replacing it, preserving the physically interpretable cumulative damage framework valued in structural engineering contexts.
- Site-specific and turbine-specific recalibration is often necessary because wind resource characteristics (turbulence intensity, wind shear) vary substantially between installation sites, directly affecting the load distribution feeding into the fatigue model.

### Case Study Comparison Summary

| Case Study | Physical Domain | Primary Hybrid Pattern | Key Physics Component | Key ML Component |
| --- | --- | --- | --- | --- |
| Turbofan engine (C-MAPSS) | Thermodynamics, gas turbine cycle | Physics-guided features + physics-informed loss | Thermodynamic cycle relationships | LSTM/CNN/Transformer RUL prediction |
| Rolling-element bearings | Rotating machinery vibration | Physics-guided feature engineering | Characteristic defect frequencies | Gradient boosted trees / LSTM on spectral features |
| Lithium-ion batteries | Electrochemistry | Surrogate modeling + trajectory correction | Equivalent circuit / electrochemical models | Neural surrogate + LSTM/Gaussian Process trajectory model |
| Wind turbine gearboxes | Structural fatigue | Series coupling (ML load estimation → physics damage model) | Miner's rule, S-N fatigue curves | ML-based effective load estimation from SCADA data |

### Cross-Cutting Lessons

- **Physics reduces data requirements consistently across domains**: in all four case studies, the physics component substantially reduces the volume of labeled failure data required, either by providing informative features, a computationally efficient surrogate, or a structurally constrained damage/degradation model.
- **Data-driven components address what physics cannot capture cleanly**: nonlinear "knee point" battery degradation, complex multi-stage bearing spall progression, and site-specific wind turbine loading all represent phenomena that simplified physics equations alone do not adequately capture, motivating the data-driven correction or estimation layer.
- **Calibration is a recurring necessity, not a one-time step**: across turbofan, bearing, battery, and wind turbine case studies, asset-specific and site-specific recalibration of physical model parameters is repeatedly required, reinforcing the centrality of Digital Model Calibration with Sensor Data as an ongoing operational process rather than a one-time setup task.
- **Benchmark performance is not a substitute for field validation**: several of the most-cited results in this domain, particularly for C-MAPSS, are derived from simulation or laboratory-controlled degradation datasets; deployment to real, operationally diverse fleets typically requires additional validation against field failure data before predictions can be trusted for maintenance decision-making. [Unverified: the transferability gap between benchmark and field performance varies by domain and has not been comprehensively quantified across these case studies.]

### Best Practices Drawn from Case Studies

- When available, favor domain-established physics-derived features (defect frequencies, thermodynamic health indices, fatigue damage accumulation) as inputs to data-driven models, rather than relying solely on raw or generic statistical sensor features.
- Use neural surrogate models to accelerate computationally expensive physics simulations (electrochemical, thermodynamic, finite-element) when real-time or near-real-time inference is required, validating surrogate accuracy periodically against the full-fidelity model.
- Treat publicly available benchmark datasets (C-MAPSS, IMS, PRONOSTIA/FEMTO-ST) as useful for method development and comparison, but plan for a separate field validation phase before operational deployment, given the frequent gap between simulated/laboratory conditions and real-world variability.
- Build in mechanisms for ongoing, asset- and site-specific recalibration, since case studies across multiple domains show that generic or population-level physics parameters consistently underperform relative to calibrated, asset-specific parameters.

**Related Topics**

- Physics Informed Neural Network Fundamentals
- Combining Physical Models with Data Driven Models
- Digital Model Calibration with Sensor Data
- Hybrid Prognostics Approaches
- Model Based versus Data Driven Tradeoffs
- Vibration Analysis and Spectral Feature Extraction
- Benchmark Datasets for Prognostics and Health Management (C-MAPSS, IMS, FEMTO-ST)
- Surrogate Modeling for Computationally Expensive Simulations