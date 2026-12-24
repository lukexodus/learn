## Zero Shot and Few Shot Forecasting with Pretrained Transformers

### Overview

Zero-shot and few-shot forecasting refer to the application of pretrained transformer-based time series foundation models to new forecasting tasks with either no task-specific training data (zero-shot) or a very small amount of task-specific data (few-shot), in contrast to the traditional paradigm of training a dedicated forecasting model from scratch for each individual time series or asset. This capability is a defining feature of the time series foundation models introduced under Foundation Models for Time Series Forecasting, and this topic examines the underlying mechanisms, practical implementation patterns, and performance characteristics that make zero-shot and few-shot forecasting viable for predictive maintenance applications.

### Why Pretrained Transformers Generalize to New Time Series

Zero-shot forecasting capability depends on a pretrained model having learned generalizable temporal patterns — trend, seasonality, level shifts, noise characteristics, autocorrelation structure — from a large and diverse pretraining corpus, such that these patterns transfer to a new, previously unseen time series without additional training. This relies on several architectural and training design choices common across the transformer-based foundation models discussed previously:

- **Scale-invariant preprocessing**: most TSFMs normalize or scale input time series (e.g., via instance normalization, or through quantization schemes as used in Chronos) so that the model learns shape and pattern characteristics independent of the absolute magnitude of a specific series, allowing a model trained on, for example, web traffic data to generalize its learned patterns to sensor data with entirely different units and value ranges.
- **Diverse, large-scale pretraining corpora**: pretraining on time series spanning many domains (finance, weather, energy, web analytics, and in some cases synthetic data) exposes the model to a broad range of temporal dynamics, increasing the likelihood that patterns relevant to a new domain (such as industrial sensor data) were represented, at least partially, during pretraining.
- **Patch-based or tokenized input representations**: processing time series as patches (TimesFM, Moirai) or quantized tokens (Chronos) rather than raw per-timestep values allows the transformer architecture to apply the same general sequence-modeling mechanisms — attention over patterns, positional relationships — that have proven effective in adjacent domains like natural language processing.

```mermaid
flowchart TD
    A["Diverse Pretraining Corpus<br/>(finance, weather, energy, web traffic, synthetic data)"] --> B["Pretrained Time Series Foundation Model"]
    B --> C{"Target Task Data Availability"}
    C -->|"None"| D["Zero-Shot Inference<br/>(apply directly to new series)"]
    C -->|"Small amount"| E["Few-Shot Fine-Tuning or<br/>In-Context Conditioning"]
    C -->|"Abundant"| F["Full Fine-Tuning<br/>(see Transfer Learning Fundamentals)"]
    D --> G["Forecast Output"]
    E --> G
    F --> G
```

### Zero-Shot Forecasting Mechanics

In the zero-shot setting, a pretrained model is applied directly to a new time series with no gradient updates at all. The model receives a context window of historical values from the new series and produces a forecast for a specified future horizon, relying entirely on patterns learned during pretraining.

**Key Points**

- The length of the context window provided at inference time (how much recent history the model conditions on) is a critical practical parameter; most TSFMs specify a maximum supported context length, and providing more relevant recent history generally improves forecast quality up to that limit, though the specific relationship depends on the individual series' characteristics and the model's architecture.
- Zero-shot forecasts from strong TSFMs have been reported to consistently outperform tuned statistical models (such as properly configured ARIMA or exponential smoothing models) out of the box on various established forecasting benchmarks, which is a notable departure from the traditional expectation that per-series model tuning is necessary for strong forecasting performance. [Unverified: this relative performance advantage varies by dataset characteristics, and per-domain empirical validation is recommended rather than assuming zero-shot superiority in all cases, particularly for time series with structural characteristics that differ substantially from the model's pretraining distribution.]

### Few-Shot Adaptation Mechanisms

Several distinct mechanisms allow a pretrained TSFM to adapt using a small amount of target-domain data, differing in whether they involve updating model weights:

**In-Context Conditioning (No Weight Updates)**

Some model architectures and inference patterns allow the model to condition on a longer or more representative context window of target-domain historical data at inference time, without any gradient-based weight updates, analogous to in-context learning in large language models. The model's behavior effectively "adapts" through the additional context provided, rather than through parameter changes.

**Lightweight Fine-Tuning**

A small number of the pretrained model's parameters (or the full parameter set, using a low learning rate and few epochs) are updated using the limited available target-domain data, following the general fine-tuning principles introduced under Transfer Learning Fundamentals for Predictive Maintenance, applied here specifically to the forecasting task.

```python
# Illustrative pattern for lightweight fine-tuning of a pretrained TSFM
# (exact API varies significantly by specific model/library; verify against
# current documentation before implementation)

import torch

# Load pretrained foundation model
model = load_pretrained_tsfm("model-checkpoint-name")

# Freeze most of the pretrained backbone, fine-tune only final layers
for name, param in model.named_parameters():
    if "output_head" in name or "final_layer" in name:
        param.requires_grad = True
    else:
        param.requires_grad = False

optimizer = torch.optim.Adam(
    filter(lambda p: p.requires_grad, model.parameters()), lr=1e-5
)

# Fine-tune on limited target-domain historical data (e.g., a few hundred
# examples from a specific asset class or sensor type)
for epoch in range(num_fine_tune_epochs):
    for context, target in target_domain_dataloader:
        optimizer.zero_grad()
        forecast = model(context)
        loss = forecast_loss_fn(forecast, target)
        loss.backward()
        optimizer.step()
```

**Key Points**

- As with general transfer learning, using a small learning rate and updating only a subset of parameters (typically later/output layers) reduces the risk of catastrophic forgetting of useful general patterns learned during large-scale pretraining, consistent with the fine-tuning principles described under Transfer Learning Fundamentals for Predictive Maintenance.
- The appropriate balance between in-context conditioning and gradient-based fine-tuning depends on the specific model architecture (not all models support extended in-context adaptation equally well) and on how much target-domain data is actually available. [Inference: for very small amounts of target data — a handful of examples — in-context conditioning is often preferred to avoid overfitting risk from gradient updates, while fine-tuning becomes more viable as available target data grows, though the exact crossover point is architecture- and dataset-dependent.]

### Probabilistic Zero-Shot and Few-Shot Forecasts

Many leading TSFMs (Chronos, Lag-Llama, Moirai-2) are designed to produce probabilistic forecasts — quantile predictions or full predictive distributions — rather than only point forecasts, even in the zero-shot setting. This is particularly valuable for predictive maintenance applications, where uncertainty bounds around a forecasted health indicator or sensor trajectory directly support risk-informed maintenance decisions, as discussed under Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting.

```python
# Illustrative probabilistic zero-shot forecast pattern
forecast_quantiles = pipeline.predict(
    context=[recent_sensor_history],
    prediction_length=72,
    quantile_levels=[0.1, 0.5, 0.9],
)

median_forecast = forecast_quantiles[0][:, 1]  # 50th percentile
lower_bound = forecast_quantiles[0][:, 0]       # 10th percentile
upper_bound = forecast_quantiles[0][:, 2]       # 90th percentile
```

**Output**

The resulting quantile arrays provide a probabilistic envelope around the zero-shot point forecast, generated without any target-domain-specific training. This output structure can feed directly into the anomaly-flagging and threshold-crossing RUL estimation patterns described under Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting.

### Practical Considerations for Predictive Maintenance Deployment

**Context Window Selection**

Industrial sensor data often exhibits multiple overlapping periodicities (daily operational cycles, weekly maintenance schedules, seasonal load variation), and the context window provided to a TSFM should generally be long enough to span the relevant periodicity for the specific asset and health indicator being forecast, subject to the model's maximum supported context length.

**Handling Irregular Sampling and Missing Data**

Industrial sensor streams frequently include gaps (sensor downtime, communication interruptions, maintenance windows where equipment is offline), which can differ from the more regularly sampled data common in many TSFM pretraining corpora. Most production TSFM libraries provide preprocessing utilities for handling missing values or irregular sampling, but the appropriateness of a given imputation or resampling strategy should be validated against the specific characteristics of the target sensor data rather than assumed to work well by default. [Unverified: the robustness of specific foundation models to gaps and irregular sampling varies by model and has not been comprehensively benchmarked across all industrial sensor scenarios.]

**Covariate and Exogenous Variable Support**

Some TSFMs support incorporating exogenous covariates (known future information such as scheduled maintenance events, planned load changes, or weather forecasts) alongside the primary time series being forecast, which can be particularly valuable in industrial settings where operational schedules are known in advance and materially affect sensor behavior. Model-specific documentation should be consulted to determine covariate support, since this capability varies across the TSFM landscape and continues to evolve with new model releases.

### Comparison: Zero-Shot vs. Few-Shot vs. Full Fine-Tuning for Predictive Maintenance

| Approach | Target Data Required | Typical Use Case | Risk Profile |
| --- | --- | --- | --- |
| Zero-shot | None | New/newly instrumented assets, rapid deployment, cold-start scenarios | Risk of reduced accuracy if target domain diverges substantially from pretraining distribution |
| Few-shot (in-context or lightweight fine-tuning) | Small (dozens to low hundreds of examples) | Assets with limited but non-trivial operating history | Risk of overfitting if fine-tuning is too aggressive relative to available data |
| Full fine-tuning | Abundant (hundreds to thousands+ of examples) | Mature assets/fleets with substantial historical data, where maximizing accuracy justifies additional training investment | Lower overfitting risk given more data, but higher computational and engineering cost |

### Evaluation Practices

- **Benchmark against naive and classical baselines**: zero-shot and few-shot TSFM forecasts should be compared against simple baselines (naive persistence forecast, seasonal naive, classical exponential smoothing or ARIMA) to confirm the foundation model is providing genuine value for the specific target time series, rather than assuming superiority by default.
- **Backtesting with realistic context windows**: evaluation should replicate the actual deployment scenario, using context windows and forecast horizons consistent with what will be available at inference time in production, rather than evaluating under artificially favorable conditions (e.g., excessive context length not available in real-time deployment).
- **Domain-specific validation before broad rollout**: given that most TSFM pretraining corpora are not industrial-sensor-specific, validating zero-shot performance on a representative sample of the target asset population before broad deployment is important, consistent with the general domain shift considerations discussed under Cross Domain Generalization Challenges.

### Common Challenges

- **Overreliance on zero-shot performance without validation**: while several TSFMs report strong zero-shot benchmark results, applying this expectation uncritically to a new industrial domain without validation risks silently deploying an underperforming forecasting pipeline, since published benchmarks may not reflect the specific characteristics of industrial sensor data.
- **Context length constraints for long-memory processes**: some degradation processes unfold over timescales (weeks to months) that may exceed a given model's maximum supported context length, potentially limiting the model's ability to capture long-term trend information relevant to slow degradation processes.
- **Computational cost relative to model size**: larger foundation model variants generally offer improved accuracy but at increased inference computational cost, which may be a relevant constraint for edge deployment or very high-frequency forecasting needs across large industrial fleets.
- **Rapid model landscape evolution**: given how actively this field is developing, specific model capabilities, benchmark standings, and recommended usage patterns should be periodically reassessed against current documentation and literature rather than treated as fixed.

### Best Practices

- Always validate zero-shot forecast quality on a representative, held-out sample of the actual target industrial time series before broad production deployment, rather than relying solely on general-domain published benchmarks.
- Start with zero-shot inference for cold-start or newly instrumented assets, and transition toward few-shot or full fine-tuning as sufficient asset-specific historical data accumulates, mirroring the general transfer learning progression described under Transfer Learning Fundamentals for Predictive Maintenance.
- Prefer models with native probabilistic/quantile output support for predictive maintenance applications, given the direct value of uncertainty bounds for downstream anomaly detection and risk-informed maintenance decisions.
- Select context window length based on the relevant periodicities and degradation timescales of the specific health indicator being forecast, subject to the chosen model's maximum supported context length.
- Periodically re-benchmark model choice and configuration against current published literature and documentation, given the rapid pace of development in the time series foundation model space.

**Related Topics**

- Foundation Models for Time Series Forecasting
- Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting
- Transfer Learning Fundamentals for Predictive Maintenance
- Cross Domain Generalization Challenges
- Probabilistic Forecasting and Uncertainty Quantification
- Anomaly Detection Using Forecast Residuals
- In-Context Learning Mechanisms in Transformer Architectures
- MLOps for Foundation Model Deployment and Monitoring