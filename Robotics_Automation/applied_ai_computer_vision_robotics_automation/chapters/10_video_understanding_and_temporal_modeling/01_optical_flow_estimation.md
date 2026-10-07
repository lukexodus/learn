## Optical Flow Estimation


### Overview

Optical flow estimation recovers the apparent 2D motion field between two (typically consecutive) video frames — a per-pixel vector $(u, v)$ describing how each point in the first frame appears to have moved to the second frame. It is a foundational primitive for temporal video understanding, distinct from the depth-oriented multi-view geometry covered elsewhere (stereo disparity is a special case of flow constrained to horizontal motion under a rectified, static-scene assumption), since optical flow generally accommodates both camera motion and independently moving scene objects.

**Key Points**

- Optical flow measures **apparent** motion in the image plane, which is not always identical to true 3D motion projected onto the image — a classic distinction (illustrated by the "aperture problem" and by cases like a rotating textureless sphere producing zero apparent flow despite genuine 3D motion).
- The output is a dense (per-pixel) or sparse (per-tracked-point) 2D vector field, typically visualized via a color-coded flow map (hue encoding direction, saturation/value encoding magnitude).
- Optical flow underlies numerous downstream video tasks: action recognition (motion cues), video object segmentation, video frame interpolation, video stabilization, and motion-compensated video compression.

### The Brightness Constancy Assumption

Classical optical flow methods are built on the **brightness constancy assumption**: a point's intensity is assumed unchanged as it moves between frames:

$$I(x, y, t) = I(x + u, y + v, t + 1)$$

Applying a first-order Taylor expansion and dropping higher-order terms yields the **optical flow constraint equation**:

$$I_x u + I_y v + I_t = 0$$

where $I_x, I_y$ are spatial image gradients and $I_t$ is the temporal gradient. This single equation has two unknowns $(u,v)$ per pixel — an under-constrained system known as the **aperture problem**: a local intensity gradient alone can only constrain the flow component *along* the gradient direction, not the component tangent to a local edge (a straight edge viewed through a small aperture appears to move ambiguously along its own length).

Resolving this under-constraint requires an additional assumption or constraint, leading to the two classical algorithmic families below.

### Lucas-Kanade Method (Local, Sparse-Oriented)

Lucas-Kanade resolves the aperture problem by assuming flow is **locally constant** within a small window $W$ around each pixel, then solving a small overdetermined least-squares system using the optical flow constraint from every pixel in that window:

$$\begin{bmatrix} \sum I_x^2 & \sum I_x I_y \\ \sum I_x I_y & \sum I_y^2 \end{bmatrix} \begin{bmatrix} u \\ v \end{bmatrix} = -\begin{bmatrix} \sum I_x I_t \\ \sum I_y I_t \end{bmatrix}$$

This $2\times2$ system (the structure tensor, closely related to the second-moment matrix used in Harris corner detection) is only well-conditioned — and thus solvable — in regions with sufficient gradient variation in at least two directions, i.e., **corner-like** regions. This is precisely why Lucas-Kanade is classically paired with a **sparse** set of well-tracked feature points (e.g., Shi-Tomasi "good features to track" corners) rather than applied densely across every pixel, since flat or edge-only regions yield a singular or poorly-conditioned system.

**Pyramidal Lucas-Kanade**: To handle larger displacements than the linearization underlying the optical flow constraint equation can accurately support (the Taylor expansion is only valid for small motions), flow is estimated coarse-to-fine across a Gaussian image pyramid: estimate flow at the coarsest (smallest) pyramid level first, upsample and use it to warp the next finer level, then refine — progressively handling larger absolute pixel displacements while keeping the per-level residual displacement small enough for the linearized constraint to remain valid.

### Horn-Schunck Method (Global, Dense-Oriented)

Horn-Schunck instead resolves the aperture problem via a **global smoothness** assumption, formulating flow estimation as an energy minimization over the entire image:

$$E(u,v) = \iint \left[ (I_x u + I_y v + I_t)^2 + \lambda \left( |\nabla u|^2 + |\nabla v|^2 \right) \right] dx\, dy$$

The first term enforces the brightness constancy/data fidelity constraint; the second (regularization) term penalizes spatial variation in the flow field itself, encouraging smoothly varying flow across neighboring pixels — effectively propagating flow information from well-constrained (high-gradient) regions into poorly-constrained (flat) regions via this smoothness coupling. The weighting parameter $\lambda$ controls the trade-off between fidelity to the (possibly noisy/under-constrained) per-pixel data term and overall field smoothness.

**Key Points**

- Horn-Schunck naturally produces a dense flow field (every pixel receives an estimate, unlike Lucas-Kanade's per-corner sparse estimates), but the global smoothness assumption tends to over-smooth genuine motion discontinuities at object boundaries, where true flow legitimately varies sharply between foreground and background.
- Classical variational refinements (e.g., using robust penalty functions such as the Charbonnier or Lorentzian loss instead of the raw quadratic smoothness term, which are less aggressive in penalizing large — potentially genuine — flow gradients) partially address this over-smoothing tendency while retaining the global energy-minimization framework.

### Coarse-to-Fine and Large-Displacement Handling

Both classical families face the same fundamental limitation: the linearized brightness constancy constraint is only accurate for small pixel displacements between frames. Standard mitigations:

- **Image pyramids** (as in pyramidal Lucas-Kanade above): Estimate flow at progressively finer resolutions, using each coarser estimate to initialize/warp the next level.
- **Warping-based iterative refinement**: At each pyramid level, warp one frame toward the other using the current flow estimate, then re-estimate a smaller residual flow correction on the warped pair — repeated until convergence, reducing each individual estimation step to a small-motion regime where linearization remains valid.

### Learned Optical Flow Estimation

Modern optical flow is dominated by learned, end-to-end trainable architectures, which have substantially outperformed classical variational methods on standard benchmarks while also generalizing better to complex real-world motion, occlusion, and appearance-change scenarios that classical brightness-constancy-based methods struggle with.

#### FlowNet and FlowNet2

FlowNet was among the first end-to-end CNN architectures for optical flow, posed as a supervised regression problem (predicting a dense flow field directly from a stacked or correlated pair of input frames), trained on synthetic datasets with known ground-truth flow (since real-world dense ground-truth flow is extremely difficult to obtain directly). FlowNet introduced two architectural variants:

- **FlowNetSimple**: Stacks the two input frames channel-wise and processes them through a single CNN encoder-decoder.
- **FlowNetCorr**: Processes each frame through a shared-weight encoder separately, then explicitly computes a **correlation layer** — a learned analog of classical block-matching, computing similarity scores between feature patches at displaced locations — before the decoder, providing an explicit matching-cost-like signal rather than relying entirely on the network to implicitly learn correspondence from stacked raw inputs.

FlowNet2 improved accuracy substantially by stacking multiple FlowNet sub-networks in a cascaded refinement architecture, with later stages correcting the residual error of earlier stages, alongside a specialized sub-network for handling small-displacement flow (a known FlowNet weakness).

#### PWC-Net (Pyramid, Warping, Cost volume)

PWC-Net integrates classical coarse-to-fine principles directly into the learned architecture, combining three components at each pyramid level:

1. **Pyramid**: A learned (rather than fixed Gaussian) feature pyramid extracted by the CNN encoder.
2. **Warping**: The current flow estimate warps the second frame's features toward the first frame's features at that pyramid level.
3. **Cost volume**: A correlation-based cost volume is computed between the first frame's features and the warped second-frame features, providing an explicit matching signal to a small per-level CNN that predicts a flow refinement.

This architecture is significantly more compact and computationally efficient than FlowNet2's cascade while achieving comparable or superior accuracy, largely attributed to explicitly encoding the classical coarse-to-fine/warping inductive bias into the network design rather than requiring the network to learn this strategy implicitly from data alone.

#### RAFT (Recurrent All-Pairs Field Transforms)

RAFT represented a substantial architectural shift, foregoing the coarse-to-fine pyramid strategy in favor of:

1. Extracting a single, high-resolution feature map per frame (no pyramid).
2. Constructing a full **4D all-pairs correlation volume**, storing feature similarity between every pixel in frame 1 and every pixel in frame 2 (computed efficiently via a matrix multiplication, then pooled at multiple scales to allow efficient lookup at multiple effective search radii).
3. Iteratively refining a flow field estimate via a **recurrent GRU-based update operator**, which at each iteration looks up relevant entries from the correlation volume (based on the current flow estimate) and produces an incremental flow update — repeated for a fixed number of iterations (more iterations at inference time generally improving accuracy, offering a runtime/accuracy trade-off not available in single-pass architectures).

RAFT's all-pairs correlation volume, computed once and repeatedly queried across iterations, combined with the recurrent refinement scheme, produced substantial accuracy improvements over PWC-Net-style pyramidal approaches and established the recurrent-refinement-plus-all-pairs-correlation paradigm as the basis for numerous subsequent state-of-the-art flow architectures.

#### Transformer-Based Flow Estimation

More recent architectures (e.g., FlowFormer, GMFlow) incorporate transformer/attention mechanisms into the correlation and refinement stages, using global self-attention or cross-attention between the two frames' features as an alternative or complement to RAFT's explicit correlation-volume lookup, aiming to better capture long-range correspondence and improve robustness in cases such as large displacements or repetitive texture where fixed local correlation lookup radii can struggle. [Inference] The comparative advantages of attention-based versus explicit correlation-volume approaches continue to be an active area of benchmark competition, and the current state-of-the-art architecture shifts frequently enough that specific leaderboard standings should be verified against up-to-date benchmark results rather than treated as fixed.

### Training Data for Learned Optical Flow

**Key Points**

- **Synthetic datasets**: Since dense, pixel-accurate ground-truth flow is essentially impossible to obtain directly from real-world video, most supervised flow networks are trained substantially or entirely on synthetic data with known, rendered ground truth — e.g., **FlyingChairs** (simple 2D affine-transformed chair objects composited over background images, an early and deliberately simple synthetic dataset), **FlyingThings3D** (more complex 3D rendered scenes with realistic object motion), and **MPI-Sintel** (a benchmark derived from an open-source animated film, offering more naturalistic motion, motion blur, and complex textures than the FlyingChairs/FlyingThings3D synthetic-object datasets).
- **Domain gap and fine-tuning**: Networks trained purely on synthetic data are commonly fine-tuned on smaller amounts of more realistic or target-domain data (e.g., KITTI's real-world driving-scene flow, obtained via LiDAR-assisted semi-automated annotation) to improve generalization to the intended real-world deployment domain.
- **Self-supervised approaches**: As with monocular depth estimation, self-supervised optical flow methods use photometric consistency (warping one frame toward the other using the predicted flow, penalizing the resulting reconstruction error) as a training signal without requiring ground-truth flow annotation, often combined with smoothness regularization and occlusion-aware masking (excluding photometric loss contributions in regions where a point is occluded/disoccluded between frames, since brightness constancy is invalid there by definition).

```mermaid
flowchart TD
    A[Frame t and Frame t+1] --> B{Classical or Learned?}

    B -- Classical Local --> C[Lucas-Kanade: local window least-squares]
    B -- Classical Global --> D[Horn-Schunck: global smoothness energy minimization]

    B -- Learned --> E[CNN Feature Extraction per Frame]
    E --> F[Correlation / Cost Volume Computation]
    F --> G{Architecture Style}
    G -- Pyramidal --> H[PWC-Net style: coarse-to-fine warping and refinement]
    G -- All-Pairs + Recurrent --> I[RAFT style: 4D correlation volume + GRU iterative updates]
    H --> J[Dense Flow Field u,v]
    I --> J
    C --> K[Sparse Flow at Tracked Corners]
    D --> J
```

### Evaluation Metrics

- **End-Point Error (EPE)**: The Euclidean distance between predicted and ground-truth flow vectors at each pixel, averaged over all evaluated pixels — the most standard flow accuracy metric.



  $$EPE = \sqrt{(u_{pred} - u_{gt})^2 + (v_{pred} - v_{gt})^2}$$
- **Fl (Flow outlier percentage)**: Used in the KITTI benchmark, the percentage of pixels where the flow error exceeds both an absolute threshold (e.g., 3 pixels) and a relative threshold (e.g., 5% of the ground-truth flow magnitude) — accounting for the fact that a fixed pixel-error threshold is more or less significant depending on the local flow magnitude.
- **Angular Error**: An older metric measuring the angular deviation between predicted and ground-truth flow vectors in $(u,v,1)$ space, less commonly reported in current literature relative to EPE-based metrics.

### Practical Example: RAFT Inference via a Common Library Interface

```python
import torch
from torchvision.models.optical_flow import raft_large
from torchvision.models.optical_flow import Raft_Large_Weights
from torchvision.utils import flow_to_image

weights = Raft_Large_Weights.DEFAULT
transforms = weights.transforms()

model = raft_large(weights=weights).eval()

img1_batch, img2_batch = transforms(frame_t, frame_t1)  # preprocessing: resize/normalize

with torch.no_grad():
    flow_predictions = model(img1_batch, img2_batch)

final_flow = flow_predictions[-1]  # last iteration's refined flow estimate
flow_image = flow_to_image(final_flow)  # color-coded visualization
```

**Output**

- `flow_predictions`: a list of flow field estimates, one per RAFT recurrent refinement iteration (typical usage takes the final, most-refined estimate, though intermediate iterations are available for diagnostic inspection or early-exit efficiency trade-offs).
- `final_flow`: a tensor of shape `(B, 2, H, W)` containing per-pixel $(u,v)$ displacement in pixels.
- `flow_image`: an RGB tensor visualizing flow direction as hue and magnitude as saturation/brightness according to the standard Middlebury flow color-coding convention.

### Failure Modes and Practical Considerations

**Key Points**

- **Brightness constancy violations**: Specular highlights, shadows, and illumination changes between frames violate the core assumption underlying both classical variational methods and, to a lesser but still present extent, the photometric losses used in self-supervised learned flow — producing systematic errors in affected regions.
- **Occlusion and disocclusion**: Points visible in one frame but not the other have no valid correspondence by definition; classical methods generally have no explicit occlusion handling (producing arbitrary, unreliable flow in occluded regions), while modern learned methods increasingly incorporate explicit occlusion estimation/masking to flag or down-weight unreliable predictions in these regions.
- **Textureless regions**: As with stereo matching, uniform, texture-poor regions provide insufficient local signal for reliable correspondence estimation, addressed in learned methods primarily through the network's learned contextual/global reasoning rather than purely local matching cues, though residual unreliability in large flat regions remains a general limitation.
- **Large/fast motion**: Extremely large inter-frame displacements can exceed even a coarse-to-fine pyramid's or a correlation volume's effective search radius, producing degraded accuracy or complete correspondence failure — a consideration when selecting frame rate/sampling strategy for a given application's expected motion magnitudes.
- **Motion blur**: Fast relative motion during a single frame's exposure time produces blur that itself violates the implicit assumption of a sharp, well-localized image at each discrete timestep, degrading flow accuracy independent of the inter-frame displacement magnitude itself.

### Applied Robotics & Automation Context

- **Visual odometry and SLAM front-ends**: Sparse optical flow (Lucas-Kanade-style corner tracking) is a classical, computationally efficient front-end for visual odometry, providing frame-to-frame correspondence without the full geometric machinery of feature matching plus descriptor computation used in some SfM/SLAM pipelines.
- **Moving object detection and segmentation**: Optical flow inconsistent with the expected flow pattern induced by pure camera ego-motion (a known model given the platform's own motion and scene depth) flags independently moving objects — a classical technique for detecting dynamic obstacles from a moving robot/vehicle platform.
- **Action and gesture recognition**: Optical flow fields (or flow-derived features) have historically served, and in some architectures continue to serve, as an explicit motion-representing input stream (often as a "two-stream" architecture alongside raw RGB frames) for video action recognition tasks, discussed further under video action recognition architectures.
- **Video stabilization and motion compensation**: Estimated flow (or a simplified global-motion model derived from it) supports digital video stabilization by identifying and compensating for unwanted camera-motion-induced frame-to-frame displacement, relevant to robot-mounted camera systems experiencing vibration or platform motion.
- **Visual servoing**: Real-time optical flow can provide direct feedback signals for closed-loop robotic control tasks (e.g., maintaining a fixed relative position to a moving target) without requiring an explicit intermediate 3D reconstruction step.

**Next Steps**

- Video action recognition architectures (two-stream and 3D CNN approaches)
- Visual SLAM and odometry front-ends
- Stereo vision as a constrained special case of optical flow
- Video object segmentation and tracking
- Motion segmentation and moving object detection from a moving platform
- Video frame interpolation using estimated flow fields