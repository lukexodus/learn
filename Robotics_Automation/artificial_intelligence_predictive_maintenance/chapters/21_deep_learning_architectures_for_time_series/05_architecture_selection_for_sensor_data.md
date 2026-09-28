## Architecture Selection for Sensor Data


### Overview

Selecting an appropriate deep learning architecture for sensor-based predictive maintenance is not a matter of choosing the most sophisticated or recent model, but of matching architectural properties to the specific characteristics of the data and deployment constraints at hand: sequence length, sampling rate, number of sensor channels, presence of multi-scale structure, real-time versus offline operation, available compute, and dataset size. This reference consolidates the decision factors spanning recurrent (LSTM/GRU), convolutional (1D-CNN, TCN), attention-based (Transformer), multi-scale, and hybrid CNN-RNN architectures into a practical selection framework.

### Key Decision Factors

**Key Points**

- **Sequence length and sampling rate**: Raw high-frequency vibration/acoustic data (kHz-range sampling) produces very long sequences per window, favoring architectures with efficient long-sequence handling (TCN, CNN front-ends, or downsampling strategies) over naive RNN application to the full raw stream.
- **Real-time vs. offline deployment**: Real-time RUL/fault prediction requires strictly causal architectures (unidirectional LSTM/GRU, causal TCN, causally-masked attention); offline/retrospective analysis can use bidirectional variants that exploit full-sequence context.
- **Dataset size**: Larger, more sophisticated architectures (deep Transformers, wide multi-scale networks) generally require more training data to avoid overfitting; smaller PdM datasets (a common constraint, since failure data is inherently scarce) often favor simpler architectures (moderate-depth LSTM, TCN, or even classical ML on engineered features) with fewer parameters.
- **Presence of multi-scale degradation signatures**: If domain knowledge or exploratory analysis indicates degradation signal manifests at multiple distinct temporal/frequency scales, multi-scale architectures (Inception-style, wavelet-based) are more directly justified than single-scale alternatives.
- **Compute and latency budget**: Edge deployment on resource-constrained hardware (embedded PdM systems on machinery) favors lighter architectures (1D-CNN, small TCN) over compute-intensive Transformers with quadratic attention cost.
- **Interpretability requirements**: Regulatory or maintenance-team trust requirements may favor architectures with more interpretable intermediate representations (attention weights, wavelet decomposition) over black-box deep stacks, though no architecture in this family is fully interpretable without additional explainability tooling (see SHAP/LIME-based approaches).

### Architecture Selection Matrix

| Data Characteristic | Recommended Architecture(s) | Rationale |
| --- | --- | --- |
| Short-to-moderate sequences, tabular-derived features | Gradient boosted trees (XGBoost/LightGBM) or shallow MLP | Deep sequence architectures offer little benefit when temporal structure is already collapsed into engineered features |
| Moderate-length raw sequences, real-time required | Causal TCN or unidirectional LSTM/GRU | Both natively support causal, online operation |
| Very long raw high-frequency sequences | TCN with dilation, or CNN-LSTM hybrid with CNN downsampling front-end | Avoids prohibitive RNN sequential cost on very long sequences |
| Multi-scale degradation signatures (local + global) | Multi-resolution pyramid, Inception-style multi-kernel CNN, or wavelet-preprocessed input | Explicitly captures patterns at multiple characteristic scales |
| Multivariate sensor fusion with cross-channel structure | ConvLSTM, or attention-based fusion across channels | Preserves or explicitly models cross-sensor relationships |
| Long-range dependencies, ample compute/data available | Transformer with positional encoding | Best long-range dependency modeling, at higher computational cost |
| Small dataset (data-scarce PdM scenario) | Simpler architectures: shallow LSTM/GRU, small TCN, or classical ML on engineered features | Reduces overfitting risk relative to large-parameter architectures |
| Edge/embedded deployment | Lightweight 1D-CNN or compact TCN | Lower inference latency and memory footprint than RNN or Transformer |

### Decision Framework

The selection process is best approached as a sequence of increasingly specific questions rather than a single lookup, since real deployments typically combine several constraints simultaneously (e.g., real-time AND edge-deployed AND small-dataset).

1. **Is the input already feature-engineered (tabular) or raw/lightly-processed sequential data?** Tabular engineered features often make classical ML (gradient boosting, Random Forest) competitive with or superior to deep sequence architectures, particularly on smaller datasets — deep architectures earn their added complexity primarily when raw sequential structure carries information that engineered features would discard.
2. **Is real-time/online prediction required?** This immediately rules out bidirectional architectures and non-causal attention, narrowing the field to causal TCN, unidirectional LSTM/GRU, or causally-masked Transformer variants.
3. **What is the raw sequence length and sampling rate?** Very long raw sequences favor TCN (parallelizable, efficient long receptive fields) or CNN-front-end hybrids over pure RNN approaches, primarily for computational tractability rather than accuracy alone.
4. **Is there evidence of multi-scale structure?** Domain knowledge (known fault frequency bands, known short-transient + long-trend failure signatures) or exploratory spectral analysis should inform whether multi-scale architectural components are warranted, rather than defaulting to them without justification.
5. **What is the available training data volume?** Smaller datasets favor architectural simplicity and regularization (dropout, weight decay, simpler models) over large-parameter architectures prone to overfitting.
6. **What are compute and latency constraints at inference time?** Edge/embedded deployment constraints can override otherwise-preferred architecture choices in favor of lighter alternatives, even if a larger model would perform marginally better in isolation.

### Mermaid: Architecture Selection Decision Tree

```mermaid
flowchart TD
    A[Sensor data + task] --> B{Raw sequential data or engineered tabular features?}
    B -->|Tabular features| C[Consider gradient boosted trees / classical ML first]
    B -->|Raw/lightly-processed sequence| D{Real-time deployment required?}
    D -->|Yes| E[Causal architectures only: TCN, unidirectional LSTM/GRU, causal Transformer]
    D -->|No| F[Bidirectional or full-context architectures acceptable]
    E --> G{Sequence very long / high sampling rate?}
    F --> G
    G -->|Yes| H[TCN with dilation, or CNN front-end + RNN hybrid]
    G -->|No| I{Multi-scale degradation evidence?}
    H --> I
    I -->|Yes| J[Multi-resolution / Inception-style / wavelet-based]
    I -->|No| K{Dataset size}
    J --> K
    K -->|Small| L[Favor simpler, regularized architecture]
    K -->|Large| M{Compute/latency constrained?}
    M -->|Yes, edge deployment| N[Lightweight CNN/TCN]
    M -->|No, ample compute| O[Transformer or larger hybrid architecture viable]
```

### Empirical Validation Is Non-Negotiable

**Key Points**

- Architecture selection guidance provides a reasonable starting point, but relative performance across architectures on any specific PdM dataset is ultimately an empirical question that should be validated through direct comparison rather than assumed from general principles or published benchmarks on different datasets [Inference — this is a general caution in applied deep learning, not specific to any single architecture family].
- Simple baselines (shallow LSTM, small TCN, or even gradient-boosted trees on engineered features) should be established early and compared against more complex candidate architectures — a common finding across the applied deep learning literature is that added architectural complexity does not automatically translate into proportional performance gains, particularly on the moderate-sized datasets typical of PdM research.
- Ablation studies (removing or simplifying specific architectural components — multi-scale branches, attention layers, hybrid CNN front-ends) help establish which components are genuinely contributing to performance versus adding complexity without corresponding benefit.

### Common Architecture Combinations by PdM Task Type

| Task | Common Architecture Choices |
| --- | --- |
| RUL regression, engineered health indicators | Gradient boosted trees, shallow MLP, or LSTM if sequential structure remains in features |
| RUL regression, raw multivariate sensor sequences | LSTM/GRU, TCN, or CNN-LSTM hybrid |
| Fault classification from vibration/acoustic signals | 1D-CNN, CNN-LSTM hybrid, or spectrogram + 2D CNN |
| Multi-sensor fusion with cross-channel dependencies | ConvLSTM, attention-based fusion, or multi-branch CNN |
| Long-horizon degradation trajectories | TCN with large dilation depth, or Transformer with positional encoding |
| Edge-deployed real-time fault detection | Lightweight causal 1D-CNN or compact TCN |

### Common Pitfalls

- Defaulting to the most architecturally sophisticated option (e.g., Transformer) without first establishing whether simpler baselines are competitive — added complexity should be justified by measured performance gain on the specific task, not assumed from an architecture's general reputation or performance on unrelated benchmark domains.
- Selecting an architecture based solely on published results on a different dataset (e.g., NLP or vision benchmarks) without accounting for how differently structured PdM sensor data is from those domains — cross-domain architectural trends transfer unevenly and should be validated locally.
- Ignoring real-time deployment constraints during architecture selection and only discovering the causality mismatch (bidirectional dependency) after a model has already been trained and validated offline, requiring costly rework.
- Choosing architecture complexity independent of available training data volume, risking overfitting on data-scarce PdM datasets where failure events are inherently rare and total available training examples are limited relative to typical deep learning dataset sizes.
- Neglecting inference-time compute/latency/memory constraints during architecture selection, only to discover a well-performing model is infeasible for the target deployment hardware after development is largely complete.

**Related Topics**

- Sequence Modeling Fundamentals
- Temporal Convolutional Networks
- Multi Scale Feature Extraction Architectures
- Hybrid CNN RNN Architectures
- Model Robustness Testing
- Evaluation Metrics for RUL Prediction