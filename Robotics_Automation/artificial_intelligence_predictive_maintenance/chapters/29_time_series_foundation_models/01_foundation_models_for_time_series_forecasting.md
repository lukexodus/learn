## Foundation Models for Time Series Forecasting


### Overview

Time series foundation models (TSFMs) are large neural network models pretrained on massive, diverse collections of time series data — spanning finance, weather, energy, web traffic, and industrial domains — designed to produce accurate forecasts on new, previously unseen time series without task-specific training. This mirrors the "foundation model" paradigm popularized by large language models: rather than training a bespoke ARIMA, Prophet, or LSTM model for each individual sensor or asset, a single pretrained model is applied directly (zero-shot) or lightly adapted (few-shot fine-tuning) to a new forecasting task. In predictive maintenance, this shift is significant because industrial fleets can contain thousands of individual sensor streams (temperature, vibration, pressure, current draw), each of which traditionally required separate model development, tuning, and maintenance.

### Motivation for Predictive Maintenance

- **Scale of sensor streams**: a single industrial facility can generate thousands of individual univariate or multivariate time series, and building and maintaining a dedicated forecasting model per sensor or per asset is operationally expensive.
- **Cold-start forecasting for new assets**: newly commissioned equipment has no historical data to train a bespoke model on, whereas a pretrained foundation model can produce reasonable zero-shot forecasts immediately based on patterns learned from broadly similar time series during pretraining.
- **Reduced MLOps burden**: maintaining thousands of individually trained and retrained models is a substantial operational overhead; a shared foundation model, updated centrally, reduces the number of distinct model artifacts that must be versioned, monitored, and retrained.
- **Transfer of general temporal patterns**: many temporal patterns relevant to predictive maintenance — periodicity, trend, level shifts, gradual drift — are structurally similar across many types of time series, meaning that patterns learned from diverse pretraining data can meaningfully transfer to industrial sensor forecasting, even when the specific pretraining data did not include industrial sensor examples.

### Core Architectural Approaches

```mermaid
flowchart TD
    A["Time Series Foundation Models"] --> B["Patch-Based Transformer Encoders/Decoders"]
    A --> C["Tokenization + Language-Model-Style Architectures"]
    A --> D["LLM-Adapted Architectures"]
    A --> E["Mixture-of-Experts Architectures"]

    B --> B1["e.g., TimesFM, Moirai:<br/>time series split into patches,<br/>processed like transformer tokens"]
    C --> C1["e.g., Chronos:<br/>values quantized into a fixed<br/>vocabulary, trained via<br/>cross-entropy language modeling loss"]
    D --> D1["e.g., Time-LLM:<br/>reprograms a pretrained LLM's<br/>weights/embeddings for<br/>time series tasks"]
    E --> E1["e.g., Time-MoE:<br/>sparse expert activation<br/>for efficient scaling"]
```

**Patch-based transformer approaches** (e.g., TimesFM, Moirai) divide a time series into fixed-length patches (analogous to how vision transformers patchify images), which are linearly projected into an embedding space and processed with a transformer encoder or decoder. This reduces sequence length relative to processing every individual timestep as a separate token, improving computational efficiency for long time series.

**Tokenization/language-modeling approaches** (e.g., Chronos) treat forecasting as a discrete sequence modeling problem analogous to text generation: continuous time series values are quantized into a fixed vocabulary of discrete tokens via scaling and binning, and an off-the-shelf transformer language model architecture (such as T5) is trained on these token sequences using a standard cross-entropy loss, generating forecasts autoregressively token-by-token (or, in accelerated variants, in a single multi-step pass).

**LLM-adapted approaches** (e.g., Time-LLM) reprogram or fine-tune a pretrained large language model's existing weights and embedding space for time series inputs, aiming to leverage the general sequence-modeling and pattern-recognition capabilities already learned from natural language pretraining.

**Mixture-of-Experts architectures** (e.g., Time-MoE) use sparse expert activation, where only a subset of the model's parameters are activated for any given input, allowing the total model capacity to scale substantially while keeping per-inference computational cost comparatively low.

### Notable Time Series Foundation Models

**Key Points**

- **TimesFM** (Google Research): a decoder-only, patch-based transformer foundation model trained for high-accuracy univariate forecasting across diverse domains and frequencies. It is described as battle-tested through extensive use in Google's production environments, and as of early 2026, the 2.0 series (available in checkpoints such as the 500M-parameter pytorch version) is a large-scale pretrained decoder-only model, with a newer 2.5 generation also available at smaller parameter counts. [Unverified: exact benchmark performance figures and version-specific capabilities should be checked against current Google Research documentation, as this is an actively developed model family.] [MachineLearningMastery](https://machinelearningmastery.com/the-2026-time-series-toolkit-5-foundation-models-for-autonomous-forecasting/)[arxiv](https://arxiv.org/pdf/2602.20677)
- **Chronos / Chronos-2** (Amazon): a probabilistic forecaster that tokenizes time series values using scaling and quantization and trains using the cross-entropy loss function on off-the-shelf transformer architectures such as T5, with parameter counts across published checkpoints ranging from roughly 8 million (Tiny) up to 710 million (Large). A newer variant, Chronos-Bolt, improves inference speed by generating multiple forecast steps in a single pass rather than through step-by-step autoregressive decoding. Chronos-2 is reported to deliver zero-shot forecasting that consistently outperforms tuned statistical models out of the box, with throughput cited at over 300 forecasts per second on a single GPU, and has the largest Hugging Face download base and community support among these foundation models, along with native integration with AWS tools such as SageMaker and AutoGluon. [The 2026 Time Series Toolkit: 5 Foundation Models for Autonomous Forecasting - MachineLearningMastery.com +4](https://machinelearningmastery.com/the-2026-time-series-toolkit-5-foundation-models-for-autonomous-forecasting/)
- **Moirai / Moirai-2** (Salesforce AI Research): designed for universal forecasting across diverse sampling frequencies, dimensionalities, and data distributions, with the original Moirai-1 using a multi-patch-size projection scheme and supporting pretraining in an "any-variate" setting by flattening all channels of a multivariate time series. Moirai-2 simplifies this into a decoder-only architecture with quantile forecasting, removing the masked-token objective, multi-patch inputs, and mixture-distribution outputs of Moirai-1 in favor of improved data efficiency and scalability. Moirai-2 is positioned for handling complex multivariate data and messy, real-world time series through a single framework adapting to any data frequency, variable count, and prediction length. [StarEmbed: Benchmarking Time Series Foundation Models on Astronomical Observations of Variable Stars +4](https://arxiv.org/pdf/2510.06200)
- **Lag-Llama** (ServiceNow): provides probabilistic forecasting outputs, offering uncertainty quantification around point forecasts rather than deterministic predictions alone. [MachineLearningMastery](https://machinelearningmastery.com/the-2026-time-series-toolkit-5-foundation-models-for-autonomous-forecasting/)
- **Time-MoE**: a scalable forecasting foundation model using a sparse Mixture-of-Experts architecture that dynamically activates only a subset of experts per prediction, reducing inference costs while maintaining high model capacity, and validating the scalability of sparse models by achieving better forecasting accuracy compared to dense counterparts using comparable computational resources. [arxiv](https://arxiv.org/pdf/2602.20677)[arxiv](https://arxiv.org/pdf/2412.19286)
- **TimeGPT** (Nixtla) and **Timer-XL** (THUML) are additional notable entrants in this space, though comparatively less benchmarking detail is available in current sources relative to the models above. [Unverified: given how actively this field is developing, practitioners should consult current documentation and leaderboards for the latest model versions and comparative benchmarks before selecting a production model.]

### Zero-Shot vs. Fine-Tuned Application

| Mode | Description | Typical Predictive Maintenance Use Case |
| --- | --- | --- |
| Zero-shot | The pretrained model is applied directly to new time series data with no additional training | Rapid deployment for newly instrumented assets with no historical failure or sensor training data |
| Fine-tuning | The pretrained model's weights are further updated using a smaller amount of task-specific historical data | Improving forecast accuracy for a specific asset class once sufficient local historical data accumulates |
| In-context/few-shot | Some model architectures can condition on a short context window of recent target-domain data without weight updates, adapting behavior at inference time | Rapid adaptation to a specific machine's baseline behavior using only its recent operating history |

**Key Points**

- As of 2026, the zero-shot forecasting approach delivered by these models with no task-specific training, applied directly to new data the model has never seen, is described as production-viable, representing a meaningful shift from the traditional per-series model development workflow. [Spheron](https://www.spheron.network/blog/deploy-time-series-foundation-models-gpu-cloud/)
- Fine-tuning a pretrained TSFM generally requires substantially less asset-specific historical data than training a comparable model from scratch, following the same general transfer learning principles introduced under Transfer Learning Fundamentals for Predictive Maintenance, applied here specifically to the forecasting task rather than classification or RUL regression.

### Application to Predictive Maintenance Tasks

- **Sensor value forecasting for anomaly detection**: a foundation model forecasts expected future sensor readings (temperature, vibration amplitude, pressure) under normal operation; significant deviation between the forecast and actual observed values serves as an anomaly signal, without requiring a dedicated anomaly detection model to be trained per sensor.
- **Health indicator trajectory forecasting**: rather than forecasting raw sensor values, a foundation model can be applied to forecast a derived health indicator or degradation trend, feeding into downstream Remaining Useful Life estimation as covered under Hybrid Prognostics Approaches.
- **Multivariate cross-sensor forecasting**: models supporting multivariate inputs (such as Moirai's any-variate design) can jointly forecast multiple correlated sensor streams from a single asset, potentially capturing cross-sensor relationships (e.g., temperature and current draw moving together under a specific fault precursor) that independent univariate models would miss.
- **Probabilistic forecasting for maintenance risk scoring**: models providing probabilistic or quantile outputs (Chronos, Lag-Llama, Moirai-2) allow maintenance decisions to be informed by forecast uncertainty bounds rather than point estimates alone, supporting more risk-aware scheduling decisions.

### Worked Example: Zero-Shot Sensor Forecasting Workflow (Illustrative)

```python
import pandas as pd
import numpy as np

# Load recent historical sensor readings for a specific asset
sensor_history = pd.read_csv("bearing_temperature_history.csv")
context = sensor_history["temperature"].values[-512:]  # recent context window

# Illustrative zero-shot forecasting call pattern common across
# several TSFM libraries (exact API differs by model/library)
from chronos import ChronosPipeline  # example library import

pipeline = ChronosPipeline.from_pretrained(
    "amazon/chronos-bolt-base",
    device_map="cuda",
)

forecast = pipeline.predict(
    context=[context],
    prediction_length=48,  # forecast next 48 timesteps
)

# forecast typically returns quantile predictions (e.g., 10th, 50th, 90th percentile)
median_forecast = np.median(forecast[0], axis=0)
lower_bound = np.quantile(forecast[0], 0.1, axis=0)
upper_bound = np.quantile(forecast[0], 0.9, axis=0)

# Flag anomaly if actual future reading falls outside forecast interval
def check_anomaly(actual_value, lower, upper):
    return actual_value < lower or actual_value > upper
```

**Output**

The `median_forecast`, `lower_bound`, and `upper_bound` arrays provide a probabilistic forecast of expected bearing temperature over the next 48 timesteps, generated without any bearing-specific model training. The `check_anomaly` function then compares newly arriving actual readings against this forecast interval to flag unexpected deviations. [Unverified: exact API calls, method names, and default parameters vary across TSFM libraries and versions; consult the specific library's current documentation before implementation, as this code illustrates a representative pattern rather than a guaranteed-current interface.]

### Comparison of Approaches for Predictive Maintenance Deployment

| Consideration | Foundation Model (Zero-Shot/Fine-Tuned) | Traditional Per-Asset Model (ARIMA, Prophet, bespoke LSTM) |
| --- | --- | --- |
| Setup effort per new asset | Low (zero-shot) to moderate (fine-tuning) | High — requires dedicated model training per asset/sensor |
| Performance with abundant asset-specific history | Fine-tuned foundation models generally competitive or superior | Can be highly accurate if enough clean historical data exists |
| Cold-start capability | Strong | Weak — little to no historical data available |
| Operational/MLOps overhead | Lower — shared model artifact across many series | Higher — many individually versioned and retrained models |
| Compute cost at inference | Generally higher per forecast (larger model) than lightweight statistical models | Generally lower for simple statistical models (ARIMA, exponential smoothing) |
| Interpretability | Generally lower (large neural architecture) | Statistical models (ARIMA) offer more interpretable parameters |

### Common Challenges

- **Domain gap from pretraining data**: most published TSFMs are pretrained on broad, general-purpose time series corpora that may not include substantial representation of industrial sensor data specifically, meaning zero-shot performance on predictive maintenance data should be empirically validated rather than assumed, connecting to the domain shift considerations discussed under Cross Domain Generalization Challenges.
- **Computational cost relative to lightweight statistical baselines**: for simple, well-behaved time series, classical statistical methods (exponential smoothing, ARIMA) may match foundation model accuracy at a fraction of the inference cost, and foundation models should be benchmarked against these lightweight baselines rather than assumed superior by default.
- **Rapidly evolving model landscape**: this is an unusually fast-moving area of the field, with major new model versions released frequently; production deployment decisions should be based on current benchmarks and documentation rather than any fixed point-in-time comparison. [Unverified: given the pace of releases in this space, specific performance claims and model rankings should be independently re-verified against current sources at the time of implementation.]
- **Fine-tuning data leakage risk**: as with any pretrained model adaptation, care must be taken to ensure fine-tuning and evaluation splits do not overlap temporally in ways that would allow the model to see future information during training, particularly relevant for time series where standard random train/test splitting is generally inappropriate.

### Best Practices

- Benchmark zero-shot foundation model forecasts against both simple statistical baselines and any existing bespoke models before committing to a foundation-model-based forecasting pipeline, since foundation models are not universally superior for every time series characteristic.
- Use fine-tuning rather than pure zero-shot inference once sufficient asset-specific historical data accumulates, to capture asset-specific patterns not represented in the general pretraining corpus.
- Prefer models offering probabilistic or quantile outputs over point-forecast-only models for predictive maintenance applications, since uncertainty bounds are directly useful for anomaly flagging and risk-informed maintenance decisions.
- Validate forecast reliability specifically under the operating conditions and sensor characteristics relevant to the target industrial deployment, rather than relying solely on published general-domain benchmark results.
- Track this field's fast pace of development and periodically reassess model choice, since newer model versions or entirely new architectures may offer meaningfully improved accuracy, efficiency, or licensing terms relative to models selected even a few months prior.

**Related Topics**

- Transfer Learning Fundamentals for Predictive Maintenance
- Cross Domain Generalization Challenges
- Hybrid Prognostics Approaches
- Anomaly Detection Using Forecast Residuals
- Probabilistic Forecasting and Uncertainty Quantification
- Transformer Architectures for Time-Series Data
- Fine-Tuning Strategies for Pretrained Sequence Models
- MLOps for Foundation Model Deployment and Monitoring