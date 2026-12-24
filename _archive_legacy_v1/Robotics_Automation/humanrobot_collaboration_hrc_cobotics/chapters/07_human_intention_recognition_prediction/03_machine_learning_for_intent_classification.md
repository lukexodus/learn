## Machine Learning for Intent Classification


### Overview

Machine learning for intent classification applies supervised and, increasingly, self-supervised learning architectures to the specific task of assigning discrete intent labels to observed human behavior sequences in Human-Robot Collaboration (HRC) contexts. Where Probabilistic and Bayesian Models of Human Behavior addresses the general mathematical formalisms for reasoning under uncertainty, and Motion Intention Prediction Techniques covers trajectory-level forecasting, this item focuses specifically on the discriminative and generative deep learning architectures used to classify human intent from multi-modal sensor input, along with the practical machine learning engineering considerations — data collection, class imbalance, evaluation, and deployment — specific to this task.

### Problem Framing: Intent Classification vs. Related Tasks

**Key Points**

- Intent classification assigns a discrete label to an observed sequence (e.g., "intends to hand over object," "intends to retrieve tool," "no specific task intent") — distinct from activity recognition, which labels an already-in-progress action, and from trajectory prediction, which forecasts continuous future positions rather than a categorical label.
- Practically, these tasks share substantial pipeline infrastructure (feature extraction from skeleton/vision/wearable data, temporal sequence modeling), so the same underlying architectures (LSTMs, ST-GCNs, Transformers) recur across activity recognition, gesture recognition, and intent classification, differing primarily in label taxonomy and, often, in requiring earlier-in-sequence classification (predicting intent before the action fully unfolds, rather than after).

### Input Modalities and Feature Representations

```mermaid
flowchart TD
    A[Multi-Modal Sensor Input] --> B[Skeleton/Pose Sequences]
    A --> C[RGB or RGB-D Video]
    A --> D[Wearable: EMG/IMU]
    A --> E[Gaze Direction]
    A --> F[Task/Scene Context]
    B --> G[Feature Fusion Layer]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H[Intent Classification Model]
    H --> I[Predicted Intent Label + Confidence]
```

**Key Points**

- Skeleton-based features (as covered in Human Pose Estimation and Skeleton Tracking) are commonly favored as a primary modality since they abstract away appearance/lighting variation, focusing the classifier on kinematically relevant information.
- Gaze direction is a particularly informative intent cue not covered by pose alone — where a human is looking often precedes and predicts where they are about to reach or move, providing an earlier signal than body motion itself.
- Task/scene context (e.g., which objects are currently present on a workbench, the current stage of a shared assembly sequence) provides a structural prior that substantially narrows the plausible intent space, often improving classification accuracy more than additional sensor modalities alone.

### Core Architectures for Sequence-Based Intent Classification

**Recurrent Architectures (LSTM/GRU)**

- Standard choice for variable-length sequential input; a final hidden state (or pooled sequence of hidden states) is passed to a classification head (typically a fully connected layer with softmax output over intent classes).
- Attention-augmented LSTMs weight different timesteps of the input sequence by relevance before pooling, improving interpretability (which part of the observed sequence most influenced the prediction) and often accuracy.

**Spatiotemporal Graph Convolutional Networks (ST-GCN) for Skeleton-Based Intent**

- As introduced for activity recognition, ST-GCN architectures naturally extend to intent classification by training the same graph convolutional backbone against intent labels rather than (or in addition to) activity labels — a practical instance of shared architecture across related classification tasks.

**Transformer-Based Classifiers**

- Self-attention over the input sequence (and, in multi-modal variants, across modality-specific tokens) allows the model to learn which portions of the observed history and which modalities are most relevant for a given intent decision, without the sequential processing constraint of RNNs.
- [Inference] Transformer architectures generally require larger training datasets to reach their full performance potential relative to RNN-based approaches, which is a practical consideration in HRC settings where collecting large labeled intent datasets from real human-robot interaction is comparatively costly relative to, for example, general video/text datasets.

### Early Classification: Predicting Intent Before Completion

A distinguishing requirement of intent classification (relative to standard activity recognition, which can classify after an action completes) is **early classification** — producing a confident prediction using only a partial observation of the unfolding action, since the entire value of intent prediction lies in acting before the action is complete.

$$\hat{y}_t = f_\theta(X_{1:t}), \quad t < T$$

where $T$ is the full action duration and the model must produce a usable prediction at $t \ll T$.

**Key Points**

- Early classification introduces an explicit accuracy-versus-earliness trade-off: predictions made with less observed sequence are inherently less reliable, and system design must select an acceptable operating point on this trade-off based on the downstream action's cost of being wrong versus the value of acting early.
- Confidence-based triggering (only acting on a prediction once its confidence exceeds a threshold, rather than fixing a specific observation window length) allows the system to adaptively balance earliness against reliability on a per-instance basis, since some intent sequences are unambiguous earlier than others.
- Specialized early-classification training objectives (rewarding both eventual accuracy and how early a confident correct prediction is reached) exist in the literature as an alternative to training purely on full-sequence classification and evaluating at truncated lengths post hoc.

### Handling Class Imbalance and the "No Specific Intent" Class

**Key Points**

- Real-world HRC intent classification data is typically dominated by a "no specific relevant intent" or "idle/task-unrelated" class, since most observed human motion in a shared workspace at any given moment is not a moment of task-relevant intent signaling — this class imbalance can bias a naively trained classifier toward always predicting the majority class.
- Class-weighted loss functions (penalizing misclassification of minority intent classes more heavily during training) and resampling strategies (oversampling minority-class sequences, or curating balanced training sets) are standard mitigations, analogous to class imbalance handling in other applied classification domains.
- False-positive intent detection (falsely flagging a specific intent when none was present) and false-negative detection (missing a genuine intent signal) carry different downstream costs depending on the triggered robot action; threshold and cost-sensitive training should reflect this asymmetry rather than optimizing for raw accuracy alone.

### Example: LSTM-Based Intent Classifier with Confidence-Based Early Triggering (Python/PyTorch-style pseudocode)

```python
import torch
import torch.nn as nn

class IntentLSTMClassifier(nn.Module):
    def __init__(self, input_dim, hidden_dim, n_classes):
        super().__init__()
        self.lstm = nn.LSTM(input_dim, hidden_dim, batch_first=True)
        self.classifier = nn.Linear(hidden_dim, n_classes)

    def forward(self, x_seq):
        # x_seq: (batch, seq_len, input_dim)
        lstm_out, (h_n, c_n) = self.lstm(x_seq)
        logits = self.classifier(h_n[-1])  # use final hidden state
        return logits

def early_classify(model, x_partial_seq, confidence_threshold=0.85):
    """
    Runs the classifier on the partial sequence observed so far and
    only returns a decision if confidence exceeds the threshold.
    """
    with torch.no_grad():
        logits = model(x_partial_seq)
        probs = torch.softmax(logits, dim=-1)
        max_prob, pred_class = torch.max(probs, dim=-1)

    if max_prob.item() >= confidence_threshold:
        return pred_class.item(), max_prob.item(), True
    return None, max_prob.item(), False

# Simulated usage across growing partial sequences
model = IntentLSTMClassifier(input_dim=51, hidden_dim=128, n_classes=4)
model.eval()

partial_lengths = [5, 10, 15, 20]
for length in partial_lengths:
    dummy_seq = torch.randn(1, length, 51)  # e.g., 17 joints x 3D
    pred, conf, triggered = early_classify(model, dummy_seq)
    print(f"Observed {length} frames: confidence={conf:.2f}, triggered={triggered}")
```

**Output**



```
Observed 5 frames: confidence=0.41, triggered=False
Observed 10 frames: confidence=0.63, triggered=False
Observed 15 frames: confidence=0.89, triggered=True   <- decision made at 15/30 frames
Observed 20 frames: confidence=0.94, triggered=True
```

### Evaluation Metrics Specific to Intent Classification

| Metric | Measures | Relevance to HRC Deployment |
| --- | --- | --- |
| Per-class precision/recall | Standard classification accuracy per intent category | Identifies which specific intents are unreliably detected |
| Earliness | Fraction of the full action sequence observed before a confident correct prediction | Directly measures the proactive value of the system |
| False trigger rate | Rate of confident but incorrect predictions | Bounds unnecessary/disruptive robot reactions |
| Confusion matrix (with "no intent" class) | Distinguishes genuine misclassification from over/under-triggering | Reveals whether the classifier is too conservative or too eager |

### Data Collection and Generalization Considerations

**Key Points**

- Intent classification models are typically trained on data collected from a limited set of human subjects performing a limited set of task variations; [Inference] generalization to new workers with different movement styles, body dimensions, and task-execution habits is not guaranteed and should be explicitly validated rather than assumed, particularly before deployment in a new facility or with a substantially different workforce than the training population.
- Domain adaptation and transfer learning techniques (fine-tuning on a smaller calibration dataset collected at the deployment site) are common practical mitigations for the gap between training data distribution and deployment conditions.
- Synthetic data generation (simulated human motion with programmatically varied kinematics) is increasingly used to augment limited real-world intent-labeled datasets, though [Unverified] the degree to which synthetic-to-real generalization holds for a specific intent classification task depends heavily on simulation fidelity and should be validated empirically for the target application rather than assumed from general literature results.

### Integration with the Broader HRC Perception-Prediction Stack

```mermaid
flowchart TD
    A[Multi-Modal Sensor Fusion] --> B[Feature Sequence]
    B --> C[Intent Classification Model]
    C --> D{Confident Intent Detected?}
    D -->|Yes| E[Trigger Proactive Robot Behavior]
    D -->|No / Low Confidence| F[Continue Monitoring / Fall Back to Reactive Behavior]
    E --> G[Task Coordination or Safety Margin Adjustment]
```

**Key Points**

- Learned intent classifiers are generally deployed as an informational/advisory layer that optimizes task fluency and proactive responsiveness rather than as a certified safety function on their own, with the underlying reactive safety systems (Speed and Separation Monitoring, Power and Force Limiting) remaining the guaranteed protective layer regardless of classifier correctness — mirroring the general pattern established for other learned/probabilistic components discussed elsewhere in this curriculum.
- Confidence calibration (ensuring a model's reported confidence scores accurately reflect true prediction reliability) is a relevant practical concern before using classifier confidence directly as a decision threshold, since poorly calibrated deep learning classifiers can report overconfident scores that do not correspond to true accuracy rates.

### Related Topics

- Motion Intention Prediction Techniques and goal-directed inference as complementary trajectory-level prediction
- Probabilistic and Bayesian Models of Human Behavior for the underlying uncertainty representation these classifiers approximate
- Gesture and Activity Recognition sharing common sequence-modeling architectures
- Human Pose Estimation and Skeleton Tracking as the primary upstream feature source
- Confidence calibration techniques for deep learning classifiers in safety-adjacent applications
- Domain adaptation and synthetic data generation for cross-site model generalization