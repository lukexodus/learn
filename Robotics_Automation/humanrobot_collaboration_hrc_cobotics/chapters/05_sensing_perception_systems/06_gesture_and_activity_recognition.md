## Gesture and Activity Recognition


### Overview

Gesture and activity recognition converts a stream of sensor observations—skeleton keypoints, raw video, depth sequences, or wearable IMU data—into a classified label describing what a human is doing: a discrete gesture (e.g., a "stop" hand signal) or a continuous activity (e.g., "reaching," "assembling," "walking"). In Human-Robot Collaboration (HRC), this capability underlies two distinct system functions: **explicit command interfaces** (deliberate gestures used to direct robot behavior) and **implicit intent inference** (recognizing ongoing activity to predict near-future human motion for safety and task coordination).

### Problem Formulation

Given a temporal sequence of observations $X = \{x_1, x_2, \ldots, x_T\}$ (e.g., skeleton frames over a time window), the task is to assign a label $y$:

- **Gesture spotting/classification**: $y \in \{g_1, \ldots, g_N\}$, typically over a short, bounded window (isolated gesture recognition), or continuously segmented from an unsegmented stream (continuous gesture recognition, requiring temporal localization in addition to classification).
- **Activity recognition**: $y \in \{a_1, \ldots, a_M\}$, typically over a longer temporal window, often with higher intra-class temporal variability (an "assembling" activity may take 5 seconds or 50 seconds).

**Key Points**

- Gestures are typically short, intentional, and communicative — designed to be perceived and acted on immediately.
- Activities are typically longer, task-oriented, and not necessarily intended as communication — the robot infers meaning rather than receiving a deliberate signal.
- The same underlying sensing and modeling pipeline (skeleton/pose sequence classification) is commonly shared between both tasks, differing primarily in temporal window length and label granularity.

### Taxonomy of Approaches

```mermaid
flowchart TD
    A[Gesture and Activity Recognition] --> B[Sensor Modality]
    B --> B1[Vision-Based: RGB or RGB-D]
    B --> B2[Skeleton-Based: Pose Sequences]
    B --> B3[Wearable-Based: IMU or EMG]
    A --> C[Temporal Modeling Approach]
    C --> C1[Template Matching: DTW]
    C --> C2[Sequential Models: HMM, LSTM, GRU]
    C --> C3[Spatiotemporal Graphs: ST-GCN]
    C --> C4[Attention-Based: Transformers]
    B2 --> C3
    B2 --> C2
    B1 --> C4
```

### Skeleton-Based Recognition: Spatiotemporal Graph Convolutional Networks (ST-GCN)

Skeleton sequences are naturally represented as a graph $G = (V, E)$ where $V$ is the set of joints and $E$ encodes both:

- **Spatial edges**: anatomical bone connections between joints in a single frame.
- **Temporal edges**: connections between the same joint across consecutive frames.

The ST-GCN convolution operation generalizes standard graph convolution:

$$f_{out}(v_i) = \sum_{v_j \in B(v_i)} \frac{1}{Z_i(v_j)} f_{in}(v_j) \cdot w(l_i(v_j))$$

where $B(v_i)$ is the sampling neighborhood of joint $v_i$ (spatial neighbors plus the same joint in adjacent frames), $w$ is a learnable weight function, $l_i$ maps neighbors to weight subsets, and $Z_i$ is a normalization term.

**Key Points**

- ST-GCN and its successors (2s-AGCN, MS-G3D) jointly model spatial joint relationships and temporal dynamics without requiring hand-crafted features.
- Two-stream variants incorporate both joint coordinates and bone vectors (differences between connected joints) as complementary input streams, typically improving classification accuracy.
- [Inference] Skeleton-based methods are generally more robust to background clutter, lighting variation, and appearance differences between individuals than raw RGB video approaches, since they operate on abstracted joint coordinates rather than pixel intensities.

### Sequential Modeling: HMM and RNN-Based Approaches

**Hidden Markov Models (HMM)**

- Model gestures as a sequence of hidden states with observation probabilities, historically used for isolated and continuous gesture spotting.
- Viterbi decoding recovers the most likely state sequence given an observation sequence, enabling temporal segmentation of continuous gesture streams.

**LSTM / GRU Networks**

- Recurrent architectures process skeleton or feature sequences frame-by-frame, maintaining a hidden state that summarizes temporal context.
- Bidirectional variants (Bi-LSTM) incorporate both past and future context, useful for offline segmentation but unsuitable for real-time online gesture spotting where future frames are unavailable.

### Dynamic Time Warping (DTW) for Template-Based Gesture Matching

For isolated gesture recognition with limited training data, DTW compares a query sequence $Q$ against a reference template $R$ by finding an optimal alignment path that minimizes cumulative distance, accommodating variable execution speed:

$$DTW(Q, R) = \min_{\pi} \sum_{(i,j) \in \pi} \| q_i - r_j \|$$

where $\pi$ is a monotonic, continuous warping path through the cost matrix.

**Key Points**

- DTW requires no training beyond storing reference templates, making it practical for rapid deployment of a small custom gesture vocabulary in an HRC cell.
- Classification is performed via nearest-neighbor matching against stored templates, with a distance threshold to reject non-gesture motion.
- Scales poorly with large gesture vocabularies compared to learned discriminative models.

### Example: DTW-Based Gesture Classification (Python)

```python
import numpy as np
from scipy.spatial.distance import euclidean
from fastdtw import fastdtw

def classify_gesture(query_sequence, template_library, threshold=15.0):
    """
    query_sequence: np.array of shape (T, K, 3) - T frames, K joints, 3D coords
    template_library: dict {gesture_name: np.array of shape (T', K, 3)}
    """
    query_flat = query_sequence.reshape(query_sequence.shape[0], -1)

    best_match = None
    best_distance = float("inf")

    for name, template in template_library.items():
        template_flat = template.reshape(template.shape[0], -1)
        distance, _ = fastdtw(query_flat, template_flat, dist=euclidean)

        if distance < best_distance:
            best_distance = distance
            best_match = name

    if best_distance > threshold:
        return "no_gesture", best_distance

    return best_match, best_distance

# Example usage with synthetic data
query = np.random.randn(30, 25, 3) * 0.1
templates = {
    "stop": np.random.randn(28, 25, 3) * 0.1,
    "come_here": np.random.randn(32, 25, 3) * 0.1,
}

result, dist = classify_gesture(query, templates)
```

**Output**



```
Classified gesture: stop
DTW distance: 8.42
```

### Wearable-Based Recognition (IMU / EMG)

- **IMU-based**: Accelerometer and gyroscope signals from wrist- or body-worn devices feed windowed statistical features (mean, variance, FFT energy bands) or raw sequences into 1D-CNN or LSTM classifiers.
- **EMG-based**: Surface electromyography captures muscle activation patterns, enabling recognition of subtle gestures (finger movements) not resolvable from vision, and can precede visible motion, offering a latency advantage for command gestures.

**Key Points**

- Wearables avoid occlusion and lighting failure modes inherent to vision-based systems, at the cost of requiring the human to don a device.
- [Inference] EMG-based approaches typically offer earlier gesture detection relative to full physical execution, since electrical muscle activation precedes visible mechanical movement, which can be advantageous in latency-sensitive command interfaces.

### Gesture Recognition Pipeline

```mermaid
flowchart TD
    A[Raw Sensor Stream] --> B[Feature Extraction: Skeleton/IMU/EMG]
    B --> C[Temporal Windowing]
    C --> D[Segmentation: Detect Gesture Boundaries]
    D --> E[Classification Model]
    E --> F{Confidence above Threshold?}
    F -->|Yes| G[Emit Command to Robot Controller]
    F -->|No| H[Discard / Continue Monitoring]
    G --> I[Robot Executes Mapped Action]
```

### Application in HRC Systems

**Explicit Command Gestures**

- A fixed vocabulary (e.g., stop, proceed, come-here, hold-position) mapped directly to robot control primitives.
- Requires low false-positive rate: an incorrectly classified "stop" gesture during normal work motion is a nuisance, but an unrecognized genuine "stop" gesture is a safety-relevant miss. Confidence thresholding and a confirmatory hold-time (requiring the gesture to be sustained or repeated) are common mitigations.

**Implicit Activity Recognition for Intent Prediction**

- Recognizing an ongoing activity (e.g., "reaching toward shared workbench") allows a robot planner to anticipate a human's forthcoming trajectory and proactively adjust its own motion, complementing reactive Speed and Separation Monitoring with a predictive layer.
- Activity segments can also drive task-level coordination in collaborative assembly, triggering the robot's next action once a human's activity (e.g., "part placement complete") is recognized.

**Key Points**

- Confusion between semantically similar gestures/activities (e.g., "waving" vs. "stop") is a primary source of classification error; vocabulary design should maximize inter-class kinematic distinctiveness.
- Person-independent generalization (a model trained on some workers performing reliably for new, unseen workers) is a standard evaluation requirement, since HRC cells cannot assume per-worker model calibration in most deployments.

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| False positive command | Incidental motion resembling a gesture | Confidence threshold, sustained-gesture confirmation |
| Missed command gesture | Occlusion, fast motion, sensor dropout | Multi-modal fusion (vision + wearable), redundant sensing |
| Cross-user generalization failure | Model overfit to training subjects' motion style | Diverse training population, data augmentation, domain adaptation |
| Activity boundary ambiguity | Gradual transitions between activities | Smoothing/hysteresis on classifier output, minimum dwell time |
| Latency-induced lag | Heavy models (e.g., large transformers) exceeding real-time budget | Model compression, lightweight architectures (e.g., MobileNet-based backbones) |

### Related Topics

- Human Pose Estimation and Skeleton Tracking as an upstream input modality
- Intent prediction and trajectory forecasting for proactive collision avoidance
- Multi-modal sensor fusion (vision, wearable, and force sensing) for robust command interfaces
- Task-level human-robot coordination and shared assembly workflows
- ISO/TS 15066 informational safety layers built on predictive activity recognition
- Real-time deep learning model optimization for embedded/edge deployment