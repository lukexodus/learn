## Monocular and Stereo Depth Estimation


### Overview

Depth estimation recovers per-pixel distance from the camera to scene surfaces, producing a depth map $D(u,v)$ aligned with an input image. The problem is fundamentally different depending on whether one or multiple camera views are available: **stereo depth estimation** exploits explicit multi-view geometric constraints (triangulation) between two calibrated cameras, while **monocular depth estimation** must infer depth from a single image using learned or assumed priors, since a single 2D projection is geometrically under-constrained with respect to scale and absolute depth.

**Key Points**

- Stereo depth is geometrically well-posed given calibration (up to matching ambiguity); monocular depth is an inherently ill-posed inverse problem resolved primarily through learned priors.
- Stereo depth naturally recovers metric scale from the known camera baseline; classical monocular depth is scale-ambiguous unless additional information (learned priors trained on metric data, sensor fusion) is introduced.
- Both approaches produce a dense depth map as output, but differ substantially in underlying algorithmic assumptions, failure modes, and hardware requirements.

### Stereo Depth Estimation Recap

Stereo depth estimation was covered in depth under epipolar geometry and stereo vision; this section summarizes the core relationship and contrasts it against monocular methods.

Given a rectified stereo pair with baseline $b$ and focal length $f$, depth relates to disparity $d$ (the horizontal pixel shift between corresponding points) via:

$$Z = \frac{f \cdot b}{d}$$

Correspondence is established via local matching costs (SAD/SSD/NCC), semi-global optimization (SGM), or learned cost-volume architectures (GC-Net, PSMNet, RAFT-Stereo), following rectification to reduce the search to a 1D scan-line problem.

**Key Points**

- Stereo depth accuracy and range are governed by the baseline-to-depth ratio: wider baselines improve far-range precision but reduce common field of view and increase occlusion mismatches.
- Depth resolution degrades quadratically with distance ($\partial Z / \partial d \propto Z^2$), an intrinsic geometric limitation shared by all triangulation-based depth methods, monocular or stereo.
- Textureless, repetitive, and specular surfaces remain fundamental stereo-matching failure modes, motivating either active stereo (projected pattern) or a shift toward learned monocular priors in such conditions.

### The Monocular Depth Estimation Problem

A single image alone provides no explicit geometric triangulation cue; the mapping from a 2D pixel to a 3D depth value is fundamentally one-to-many without additional constraints. Monocular depth estimation is solved by learning statistical regularities between image appearance and depth from large annotated or self-supervised datasets — effectively learning priors such as: relative object sizes, known object categories and their typical scale, perspective/vanishing-point cues, texture gradient density, occlusion boundaries, and atmospheric/haze cues for distant regions.

**Key Points**

- Because no explicit geometric constraint is available, monocular depth networks are trained end-to-end on data where ground-truth depth (or a suitable proxy signal) is available at training time.
- Output is frequently only **relative depth** (correct up to an unknown global scale and shift) unless the training data and architecture explicitly target metric depth.

### Supervised Monocular Depth Estimation

Trained directly against ground-truth depth maps, typically obtained from LiDAR, structured-light sensors (Kinect-style), or stereo/SfM-derived pseudo-ground-truth.

#### Representative Architectures

- **Encoder-decoder CNNs** (e.g., early approaches building on Eigen et al.'s multi-scale CNN): An encoder extracts hierarchical features; a decoder upsamples back to full resolution predicting per-pixel depth, often using skip connections (U-Net-style) to preserve fine spatial detail lost during downsampling.
- **DPT (Dense Prediction Transformer) / MiDaS**: Use a Vision Transformer (ViT) backbone as the encoder, with tokens from multiple transformer stages reassembled into feature maps at different resolutions and fused via a convolutional decoder — leveraging ViT's larger effective receptive field for improved global scene-layout consistency compared to purely convolutional encoders. MiDaS is trained on a mixture of many heterogeneous datasets using a scale- and shift-invariant loss to handle inconsistent depth conventions/ranges across sources.
- **Depth Anything (and Depth Anything V2)**: Extends the MiDaS-style mixed-dataset training paradigm to much larger scale, combining labeled data with large-scale pseudo-labeled unlabeled images (a teacher model generates pseudo-depth on massive unlabeled image collections, and a student model is trained on this expanded set), aiming for strong zero-shot generalization across diverse, in-the-wild image domains.

#### Loss Functions for Supervised Monocular Depth

- **Scale-invariant loss** (originating from Eigen et al.): Explicitly penalizes only the pattern of relative depth differences across the image, factoring out a global scale mismatch, since absolute scale is often unreliable or inconsistent across mixed training sources.

$$\mathcal{L}_{si} = \frac{1}{n}\sum_i d_i^2 - \frac{\lambda}{n^2}\left(\sum_i d_i\right)^2, \quad d_i = \log \hat{Z}_i - \log Z_i$$

- **Scale-and-shift-invariant loss** (used in MiDaS): Further factors out an additive shift ambiguity, appropriate when training data may not even share a consistent depth origin/convention (e.g., mixing metric LiDAR depth with disparity-derived relative depth from stereo/SfM sources).
- **Berhu (reverse Huber) loss**: Combines $\ell_1$ behavior for small residuals with $\ell_2$ behavior for large residuals, empirically found in some monocular depth literature to balance sensitivity to fine depth detail against robustness to large outlier errors.

### Self-Supervised Monocular Depth Estimation

Self-supervised approaches avoid the need for expensive ground-truth depth annotation entirely by using **view synthesis** as the training signal: the network predicts a depth map, which is then used to warp a nearby view (stereo pair or adjacent video frame) into the target view; the photometric discrepancy between the warped and true target image becomes the training loss.

#### Stereo-Supervised Self-Supervision

Given a stereo pair with known (or assumed) baseline during training only, a network predicts depth (or disparity) from a single image, which is used to warp the right image into the left image's viewpoint via the standard stereo disparity relationship. The photometric reconstruction error between the warped and true left image drives training, with structural similarity (SSIM) commonly combined with raw pixel-wise loss for improved robustness to illumination variation:

$$\mathcal{L}_{photo} = \alpha \cdot \frac{1 - \text{SSIM}(I, \hat{I})}{2} + (1-\alpha) \cdot \|I - \hat{I}\|_1$$

Because training uses stereo pairs, the resulting monocular depth predictions are metrically scaled at training time (baseline is known), though a single stereo-supervised monocular network still only requires one image at test/inference time.

#### Monocular Video Self-Supervision (Structure-from-Motion Style)

When only monocular video is available (no stereo rig), a second network branch jointly predicts the relative camera pose between adjacent frames, alongside the depth network. The predicted depth and predicted pose together enable warping an adjacent frame into the current frame's view (an application of the same projective geometry underlying SfM), with photometric consistency again serving as the training signal. Representative architecture: **Monodepth2**, which additionally introduces:

- **Minimum reprojection loss**: Takes the per-pixel minimum photometric error across multiple source frames (rather than averaging), which better handles occlusion/disocclusion regions that are only visible in some source frames.
- **Auto-masking**: Identifies and down-weights static pixels (e.g., objects moving at the same apparent velocity as the camera, or the ego-vehicle's own hood) that violate the static-scene assumption underlying the reprojection warp.

**Key Points**

- Monocular-video self-supervision inherits the same scale ambiguity as classical monocular SfM (translation is recovered only up to an unknown scale factor unless external metric information, such as known camera height above ground in driving scenarios, is introduced).
- [Inference] Self-supervised methods generally underperform supervised methods on absolute accuracy metrics when evaluated against high-quality LiDAR ground truth, but remain attractive where dense depth annotation is prohibitively expensive to collect, and performance gaps have narrowed considerably with improved architectures and loss formulations.

### Relative vs. Metric Depth Estimation

**Key Points**

- **Relative depth models** (many MiDaS/DPT/Depth Anything variants by default) predict depth correct only up to an unknown affine transform (scale and shift) — useful for tasks relying on depth *ordering* or *relative structure* (e.g., depth-aware image editing, bokeh/relighting effects) but not directly usable for metric measurement without calibration.
- **Metric depth models**: Explicitly trained/fine-tuned to output depth in real-world units (meters), typically requiring training data with reliable absolute-scale ground truth (LiDAR, structured light) and often incorporating camera intrinsics as an explicit input or conditioning signal, since the same image content at different focal lengths implies different absolute depths for a fixed disparity pattern. Recent metric-depth-focused variants (e.g., Depth Anything's metric fine-tuned checkpoints, ZoeDepth) explicitly separate a relative-depth backbone from a metric-scale prediction head, sometimes specialized per-domain (indoor vs. outdoor) since typical depth ranges differ substantially.
- For robotics/automation applications requiring physical measurements, a relative-depth-only model is generally insufficient without an additional metric calibration step; this is a critical practical distinction when selecting a monocular depth model for a given deployment.

### Comparison: Stereo vs. Monocular Depth Estimation

| Aspect | Stereo Depth | Monocular Depth |
| --- | --- | --- |
| Hardware | Requires calibrated dual-camera rig | Single camera |
| Geometric basis | Explicit triangulation | Learned appearance priors |
| Metric scale | Directly recovered from baseline | Ambiguous unless explicitly trained/calibrated for metric output |
| Textureless surface handling | Fails without active illumination | Can succeed via learned context/priors, though not guaranteed |
| Computational cost at inference | Rectification + correspondence search (or learned cost volume) | Single forward pass through a depth network |
| Generalization to novel scenes | Depends on matching robustness, largely scene-agnostic | Strongly dependent on similarity to training data distribution |
| Failure modes | Occlusion, repetitive texture, specular surfaces | Unfamiliar object scales, ambiguous monocular cues, domain shift |

[Inference] In practice, many production robotics systems favor stereo or active depth sensors (structured light, LiDAR) specifically to sidestep the scale ambiguity and domain-shift risks inherent to monocular methods, reserving monocular depth estimation for applications where a second camera or active sensor is impractical (cost, size, power constraints) or where only relative/qualitative depth structure is required.

```mermaid
flowchart TD
    A[Input] --> B{Single Image or Stereo Pair?}
    B -- Stereo Pair --> C[Rectification]
    C --> D[Correspondence Matching / Cost Volume]
    D --> E[Disparity Map]
    E --> F[Z = f*b/d]
    F --> G[Metric Depth Map]

    B -- Single Image --> H[Learned Depth Network - CNN/ViT Encoder-Decoder]
    H --> I{Relative or Metric Model?}
    I -- Relative --> J[Scale/Shift-Ambiguous Depth Map]
    I -- Metric --> K[Metric Depth Map via Scale Head / Fine-tuning]
```

### Practical Example: Monocular Depth Inference with Depth Anything

```python
import torch
from transformers import pipeline
from PIL import Image

depth_pipe = pipeline(
    task="depth-estimation",
    model="depth-anything/Depth-Anything-V2-Small-hf"
)

image = Image.open("warehouse_aisle.jpg")
result = depth_pipe(image)

depth_map = result["predicted_depth"]   # relative depth tensor, per-pixel
depth_image = result["depth"]           # normalized PIL image for visualization
```

**Output**

- `predicted_depth`: a tensor of per-pixel relative depth values, typically requiring normalization/inversion depending on convention (some models output inverse depth/disparity-like values rather than direct depth).
- `depth_image`: a normalized grayscale visualization where relative intensity encodes near/far ordering; without a metric fine-tuning step or external calibration, absolute distances cannot be read directly from this output.

**Note**: For metric-scale requirements, either use a metric-depth-specific checkpoint/fine-tune, or calibrate the relative output against a known reference distance in the scene (e.g., a reference object of known size, or fusion with a sparse metric sensor such as a single LiDAR point or ultrasonic rangefinder).

### Depth Completion (Sensor Fusion Middle Ground)

A related and increasingly common hybrid task: given a **sparse** but metrically accurate depth signal (e.g., sparse LiDAR returns or sparse SfM points) alongside a dense RGB image, predict a dense, metrically accurate depth map. This combines the metric reliability of active/geometric sensors with the dense spatial coverage learned monocular networks provide, and is common in autonomous-driving perception stacks where LiDAR is sparse relative to camera resolution.

### Failure Modes and Practical Considerations

**Key Points**

- **Domain shift**: Monocular depth models trained predominantly on outdoor driving or indoor room-scale datasets may generalize poorly to substantially different domains (e.g., close-up industrial machinery, cluttered warehouse shelving) without fine-tuning; behavior on out-of-distribution imagery should be empirically validated rather than assumed.
- **Reflective and transparent surfaces**: Both stereo and monocular methods can produce erroneous depth on glass, mirrors, and highly specular metal surfaces — stereo violates the Lambertian matching assumption, while monocular networks may be confounded by unfamiliar or ambiguous appearance cues at such surfaces.
- **Thin structures**: Fine structures (wiring, thin railings, mesh grating) are frequently under-represented or smoothed over in learned monocular depth predictions due to limited effective resolution/receptive field trade-offs in the network, and can also be missed or poorly matched in stereo correspondence.
- **Temporal instability**: Frame-independent monocular depth inference on video can produce flickering/inconsistent depth between consecutive frames since no temporal constraint is enforced by default; video-specific extensions or explicit temporal smoothing/consistency losses are used to address this where stable video depth is required.
- **Baseline/calibration drift (stereo)**: As with general stereo vision, mechanical drift in a rigid stereo rig degrades depth accuracy over time in field-deployed robotics systems, motivating periodic recalibration or self-calibration routines. Behavior is highly dependent on rig construction and operating conditions.

### Applied Robotics & Automation Context

- **Low-cost obstacle avoidance**: Where a full stereo rig or LiDAR is cost/weight/power-prohibitive (e.g., small mobile robots, drones), monocular depth estimation offers an approximate, single-camera obstacle-detection signal, generally best treated as complementary to (rather than a full replacement for) more geometrically reliable sensors in safety-critical navigation.
- **Bin-picking and manipulation**: Stereo or active depth sensors remain the dominant choice where precise metric depth is required for grasp planning, since monocular relative-depth ambiguity is generally unacceptable for physical manipulation accuracy requirements.
- **Sensor redundancy and fusion**: Combining stereo/LiDAR depth (accurate but sparse or range-limited) with monocular depth priors (dense but scale-ambiguous) via depth completion techniques is an increasingly common strategy in perception stacks balancing density, accuracy, and cost.
- **Simulation-to-real transfer**: Monocular depth models are also used to generate depth pseudo-labels for training other perception modules (segmentation, detection) where real depth sensors were not present during data collection, functioning as an auxiliary annotation tool within a broader robotics perception pipeline.

**Next Steps**

- Epipolar geometry and classical stereo matching algorithms in depth
- Depth completion and multi-sensor fusion (camera + sparse LiDAR)
- Self-supervised learning via view synthesis (link to Structure from Motion)
- 3D object detection from RGB-D and depth-augmented inputs
- Vision Transformers (ViT) as backbones for dense prediction tasks
- Neural implicit and radiance-field-based depth/geometry representations (NeRF, Gaussian Splatting)