## Single and Multi Object Tracking


### Overview

Object tracking recovers the trajectory of one or more objects across a video sequence, associating detections or appearance templates over time to maintain object identity. **Single Object Tracking (SOT)** follows one user-specified target (initialized by a bounding box in the first frame) with no predefined object class, generally requiring robustness to appearance change without knowledge of the object's category. **Multi Object Tracking (MOT)** simultaneously tracks many objects, typically of known classes (people, vehicles), and must additionally solve a data-association problem — determining which detection in the current frame corresponds to which existing track — alongside handling track initiation, termination, and occlusion.

**Key Points**

- SOT is a **model-free, class-agnostic** appearance-tracking problem: the tracker is told nothing about the target except its initial bounding box, and must build an internal appearance model on the fly.
- MOT is typically a **detection-driven, class-aware** problem built on top of a per-frame object detector (as covered under general object detection), with tracking's central algorithmic challenge being robust data association and identity preservation across occlusions and detector noise, rather than raw target localization.
- Both tasks build directly on optical flow (motion cues), object detection (per-frame localization), and, in 3D settings, point cloud/LiDAR processing techniques covered elsewhere in this curriculum.

### Single Object Tracking (SOT)

#### Problem Formulation

Given a bounding box specifying the target in frame 1, an SOT tracker must predict the target's bounding box in every subsequent frame, continuously adapting to changes in the target's scale, pose, and appearance, and ideally recognizing when the target becomes occluded or leaves the frame.

#### Correlation Filter-Based Trackers

An influential classical family formulates tracking as learning a filter that produces a strong correlation peak at the target's location:

- **MOSSE (Minimum Output Sum of Squared Error)**: Learns a correlation filter in the Fourier domain (exploiting the convolution theorem, so that correlation in the spatial domain becomes efficient element-wise multiplication in the frequency domain) that maps an input patch to a desired Gaussian-shaped response peak centered on the target. Highly computationally efficient, enabling very high frame rates on modest hardware.
- **KCF (Kernelized Correlation Filters)**: Extends the correlation filter approach with kernel methods (exploiting the circulant structure of shifted training samples for efficient closed-form kernel-space solving) and, in common variants, HOG features rather than raw pixels, improving robustness over MOSSE's simpler raw-intensity formulation while retaining substantial computational efficiency via the same FFT-based acceleration.

**Key Points**

- Correlation filter trackers are fast and effective for short-term tracking with limited appearance change, but generally lack robust mechanisms for handling significant scale change, out-of-plane rotation, or full re-detection after complete occlusion, since the learned filter is typically updated only incrementally frame-to-frame and has no separate long-term re-identification capability.

#### Siamese Network Trackers

Siamese-network-based trackers reformulate SOT as a similarity-learning/matching problem, offline-trained on large video datasets and requiring no online per-video learning at test time:

- **SiamFC (Fully-Convolutional Siamese Networks)**: Uses two identical (shared-weight) CNN branches — one processing a fixed "template" patch of the target from frame 1, the other processing a larger "search region" in the current frame — and computes a cross-correlation between the two resulting feature maps, producing a response map whose peak indicates the target's most likely location in the search region. Because the network is trained entirely offline on large labeled video datasets to produce a general similarity-matching function, no online model updates are required during tracking, distinguishing this family from the continuously-adapting correlation filter approaches above.
- **SiamRPN and successors**: Add a Region Proposal Network-style head on top of the Siamese similarity computation, directly regressing bounding box scale/aspect-ratio adjustments (as in 2D object detection's anchor-based regression) rather than relying solely on the coarse correlation response map's peak location — substantially improving bounding box precision, particularly for scale and aspect-ratio changes.
- **Transformer-based Siamese trackers** (e.g., TransT, STARK): Replace or augment the cross-correlation matching step with cross-attention between template and search-region features, aiming to capture richer, more global template-to-search relationships than a fixed-size correlation operation permits.

#### Handling Appearance Change and Re-Detection

**Key Points**

- **Template updating**: Some trackers periodically update their internal target appearance template using recent high-confidence tracking results, improving adaptation to gradual appearance change (lighting, pose) at the risk of "template drift" — an update erroneously incorporating background or distractor content, progressively corrupting the tracker's model of the true target.
- **Long-term tracking and re-detection**: Trackers designed for long video sequences (where full occlusion or the target briefly leaving the frame is likely) often incorporate a separate re-detection/verification module that can re-acquire the target across the full frame after a tracking failure is detected (e.g., via a low correlation-response confidence score), rather than relying solely on local search-region tracking that assumes the target remains near its previous location.

### Multi Object Tracking (MOT)

#### Tracking-by-Detection Paradigm

The dominant MOT paradigm runs an independent per-frame object detector (any of the 2D or 3D detection architectures covered elsewhere in this curriculum), then solves a **data association** problem linking detections across frames into consistent identity-preserving tracks. This decouples the (well-studied) detection problem from the (comparatively distinct) association/tracking problem, allowing independent improvement of either component.

```mermaid
flowchart TD
    A[Video Frame t] --> B[Per-Frame Object Detector]
    B --> C[Detections at Frame t]
    D[Existing Tracks from Frame t-1] --> E[Motion Prediction - Kalman Filter]
    E --> F[Predicted Track Locations at Frame t]
    C --> G[Data Association: Cost Matrix + Hungarian Algorithm]
    F --> G
    G --> H{Matched?}
    H -- Yes --> I[Update Track with Matched Detection]
    H -- No, Unmatched Detection --> J[Initiate New Track]
    H -- No, Unmatched Track --> K[Increment Track Age / Consider Termination]
    I --> L[Updated Tracks at Frame t]
    J --> L
    K --> L
```

#### Motion Prediction

Between detections, a motion model predicts each existing track's expected position in the next frame, both to guide association and to bridge brief gaps in detection:

- **Kalman filter**: The standard choice, typically using a constant-velocity (or constant-acceleration) motion model over a state vector including position, size, and their derivatives. Provides a principled, recursive Bayesian estimate combining the motion-model prediction with new detection measurements, weighted according to their respective uncertainties.
- **Learned motion models**: Some modern trackers replace or augment the fixed-form Kalman filter motion model with a learned predictor (e.g., an RNN/LSTM over track history), aiming to better capture non-linear or context-dependent motion patterns than a fixed constant-velocity assumption permits.

#### Data Association

Given predicted track locations and new-frame detections, a **cost matrix** is constructed (rows = tracks, columns = detections) using one or more similarity/distance measures, and an optimal (or near-optimal) assignment is computed:

- **IoU-based cost**: Uses the (negative) Intersection-over-Union between a track's predicted bounding box and each candidate detection — computationally trivial and effective when detections are frequent and motion is smooth relative to the frame rate, but less discriminative when multiple objects are spatially close or when detection gaps are large.
- **Appearance-based cost (Re-ID features)**: Extracts a learned appearance embedding (e.g., from a person re-identification network) per detection and per existing track, using embedding distance (e.g., cosine distance) as an association cost — considerably more robust to brief occlusions and to scenarios with many spatially proximate objects, at the cost of requiring an additional appearance-embedding network and its associated inference overhead.
- **Combined motion + appearance cost**: Many modern trackers (e.g., DeepSORT and its many derivatives) combine both an IoU/Mahalanobis-distance motion-based cost and an appearance-embedding cost into a single weighted association metric, gaining the computational efficiency of motion-based gating with the identity-preservation robustness of appearance matching.
- **Hungarian algorithm**: The standard method for solving the resulting assignment problem optimally in polynomial time, minimizing total assignment cost across the full track-detection cost matrix (equivalently framed as maximizing total similarity) — used across nearly all tracking-by-detection MOT systems for the core matching step.

#### Representative Architectures

- **SORT (Simple Online and Realtime Tracking)**: A deliberately minimal baseline combining a Kalman filter motion model with IoU-based association via the Hungarian algorithm — no appearance modeling at all. Extremely fast, but prone to identity switches during occlusion or when multiple objects cross paths closely, since it has no mechanism to distinguish visually similar co-located objects beyond their (potentially ambiguous, post-occlusion) predicted positions.
- **DeepSORT**: Extends SORT by adding a learned appearance-embedding network (typically a small CNN trained for person re-identification-style embedding) and incorporating this embedding into the association cost alongside the original motion-based (Mahalanobis distance) cost — substantially reducing identity switches relative to SORT, particularly through brief occlusions where appearance remains a reliable cue even when position prediction becomes uncertain.
- **ByteTrack**: Introduces a key insight regarding detection confidence thresholding: rather than discarding all low-confidence detections (a common practice to reduce false positives, but one that also discards genuine low-confidence detections of heavily occluded or motion-blurred true objects), ByteTrack performs a **two-stage association**: first associate high-confidence detections normally, then perform a second association pass matching remaining unmatched tracks against the previously-discarded low-confidence detections — recovering many otherwise-lost occluded-object tracks without the added complexity of a separate appearance-embedding network.
- **FairMOT and joint detection-and-tracking architectures**: Rather than the strict two-stage tracking-by-detection pipeline (separate detector, then separate association), these architectures jointly train a single network to output both object detections and appearance re-identification embeddings from a shared backbone in one forward pass — improving computational efficiency and, since both tasks share learned features, potentially improving the quality of the learned appearance embeddings relative to training them as a fully separate downstream task.
- **Transformer-based end-to-end tracking** (e.g., TrackFormer, MOTR): Extend the DETR-style set-prediction detection paradigm directly to tracking, using persistent "track queries" that carry identity information across frames within the transformer's attention mechanism itself, aiming to learn data association implicitly within the network rather than via an explicit post-hoc Hungarian-algorithm matching step.

### Evaluation Metrics for MOT

**Key Points**

- **MOTA (Multi-Object Tracking Accuracy)**: A composite metric combining false positives, false negatives (missed detections), and identity switches into a single score, historically the most widely reported MOT summary metric, though criticized for being dominated by detection quality (false positives/negatives) rather than sensitively reflecting association/identity-preservation quality specifically.
- **IDF1**: The F1 score computed over correctly identity-matched detections specifically, giving a more identity-preservation-focused metric than MOTA's detection-dominated composite.
- **HOTA (Higher Order Tracking Accuracy)**: A more recent metric explicitly designed to balance detection accuracy and association accuracy as separate, more interpretable sub-components, addressing known limitations in how MOTA and IDF1 individually over- or under-weight detection versus association quality.
- **ID switches**: A direct count of how many times a tracked object's assigned identity changes erroneously during a sequence — a simple, interpretable diagnostic though not by itself a complete summary metric.

### 3D Multi-Object Tracking

Extending MOT into 3D (building directly on 3D object detection from LiDAR/camera, covered earlier in this chapter) follows the same overall tracking-by-detection structure, with domain-specific adaptations:

- Motion models operate over 3D state (position, velocity, heading) rather than 2D image-plane state.
- Association costs use 3D IoU (or BEV IoU) or 3D center-distance rather than 2D image-plane IoU.
- Common in autonomous-driving perception stacks, where consistent 3D object identity and velocity estimation over time directly feeds downstream trajectory prediction and motion planning modules.

### Practical Example: DeepSORT-Style Tracking Loop (Conceptual)

```python
from filterpy.kalman import KalmanFilter
from scipy.optimize import linear_sum_assignment
import numpy as np

class Track:
    def __init__(self, detection, embedding, track_id):
        self.kf = KalmanFilter(dim_x=8, dim_z=4)  # position, size, velocities
        self.kf.x[:4] = detection.reshape(4, 1)
        self.embedding = embedding
        self.id = track_id
        self.age = 0
        self.hits = 0

def compute_cost_matrix(tracks, detections, embeddings, appearance_weight=0.7):
    n_tracks, n_dets = len(tracks), len(detections)
    cost = np.zeros((n_tracks, n_dets))
    for i, trk in enumerate(tracks):
        predicted_box = trk.kf.x[:4].flatten()
        for j, det in enumerate(detections):
            iou_cost = 1 - compute_iou(predicted_box, det)
            appearance_cost = cosine_distance(trk.embedding, embeddings[j])
            cost[i, j] = (1 - appearance_weight) * iou_cost + appearance_weight * appearance_cost
    return cost

# Per-frame update loop
cost_matrix = compute_cost_matrix(active_tracks, frame_detections, frame_embeddings)
track_indices, det_indices = linear_sum_assignment(cost_matrix)

for t_idx, d_idx in zip(track_indices, det_indices):
    if cost_matrix[t_idx, d_idx] < MATCH_THRESHOLD:
        active_tracks[t_idx].kf.update(frame_detections[d_idx])
        active_tracks[t_idx].hits += 1
```

**Output**

- `track_indices, det_indices`: the optimal assignment pairing existing tracks to current-frame detections, minimizing total association cost.
- Matched tracks have their Kalman filter state updated with the new detection (correcting the motion-model prediction); unmatched detections spawn new candidate tracks, and unmatched tracks are aged and eventually terminated if unmatched for too many consecutive frames.

### Failure Modes and Practical Considerations

**Key Points**

- **Identity switches under occlusion**: The central, persistent MOT challenge — when two tracked objects visually overlap or one is briefly fully occluded, motion-only association can easily swap identities upon re-emergence; appearance-embedding-based association substantially mitigates but does not eliminate this failure mode, particularly for visually similar objects (e.g., people wearing similar clothing).
- **Detector-dependent performance ceiling**: Since tracking-by-detection is fundamentally bounded by upstream detector quality, systematic detector failures (missed detections in crowded scenes, false positives on background clutter) directly propagate into tracking errors regardless of association algorithm sophistication — motivating the joint detection-and-tracking architectures discussed above as one mitigation direction.
- **SOT template drift**: As noted above, online-updating SOT trackers risk progressively corrupting their target appearance model if updates incorporate background or distractor content, a failure mode that compounds over long sequences without a re-detection/verification safeguard.
- **Crowded scene scalability**: Dense crowds (many spatially close, mutually occluding objects) stress both detection (overlapping instances) and association (many plausible near-cost matches in the cost matrix) simultaneously, representing a persistently challenging regime for both SOT (distractor objects near the target) and MOT (association ambiguity) alike.
- **Real-time constraints**: Robotics and autonomous-vehicle deployments generally require the full detection-plus-tracking pipeline to run within a strict per-frame latency budget, favoring computationally efficient association strategies (e.g., ByteTrack's minimal-overhead two-stage association) over heavier appearance-embedding-based approaches where compute is constrained, analogous to the real-time trade-offs discussed under LiDAR pipeline design.

### Applied Robotics & Automation Context

- **Human tracking for safety-rated collaborative workspaces**: MOT of personnel around robotic work cells supports speed-and-separation-monitoring safety functions, requiring reliable identity persistence to correctly associate a tracked person's trajectory with appropriate safety-zone logic over time.
- **AGV/AMR dynamic obstacle tracking**: 3D MOT of other vehicles, personnel, and moving equipment in a warehouse or factory environment feeds directly into motion prediction and path-planning modules, where consistent object identity over time enables velocity/trajectory estimation rather than treating each frame's detections as independent, unconnected observations.
- **Visual servoing and pick-and-place tracking**: SOT techniques support tracking a specific target object (e.g., an item on a moving conveyor) for real-time robotic grasp-timing and trajectory adjustment, without requiring the object to belong to a predefined detectable class.
- **Autonomous vehicle perception and prediction**: 3D MOT of surrounding vehicles and pedestrians provides the consistent per-object trajectory history that downstream motion-prediction and planning modules require, forming a critical link between raw per-frame 3D detection and higher-level autonomous decision-making.

**Next Steps**

- 3D object detection and pose estimation (the detection foundation for 3D MOT)
- Optical flow estimation (motion cues underlying some association and motion-model approaches)
- Kalman filtering and state estimation in depth
- Person re-identification and appearance embedding learning
- Video action recognition (leveraging tracked object trajectories)
- Trajectory prediction and motion planning in autonomous systems