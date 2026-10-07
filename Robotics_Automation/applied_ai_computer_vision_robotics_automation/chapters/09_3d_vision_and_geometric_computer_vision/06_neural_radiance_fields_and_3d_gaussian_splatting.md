## Neural Radiance Fields and 3D Gaussian Splatting


### Overview

Neural Radiance Fields (NeRF) and 3D Gaussian Splatting (3DGS) are novel-view-synthesis techniques: given a set of images of a scene from known camera poses (typically recovered via Structure from Motion), both methods reconstruct a representation that can render photorealistic images of the scene from arbitrary new viewpoints not present in the original capture. They represent a departure from explicit geometric representations (point clouds, meshes) discussed elsewhere in this chapter, instead encoding scene appearance and geometry implicitly (NeRF) or via an explicit but continuous, differentiable primitive set (3DGS).

**Key Points**

- Both methods are **optimization-based per-scene representations**: a NeRF or 3DGS model is fit to one specific scene, not a generalizable predictive network applied across scenes (though generalizable variants exist).
- Both rely on **differentiable rendering**: the rendering process from the underlying representation to a 2D image is differentiable end-to-end, allowing gradient descent to directly optimize the scene representation against observed images.
- 3DGS was developed substantially as a response to NeRF's slow rendering speed, trading some representational elegance for dramatically faster training and real-time rendering.

### Neural Radiance Fields (NeRF)

#### Core Representation

A NeRF represents a scene as a continuous function, implemented as a multi-layer perceptron (MLP), mapping a 3D spatial position and a 2D viewing direction to a volume density and view-dependent color:

$$F_\Theta : (\mathbf{x}, \mathbf{d}) \mapsto (\sigma, \mathbf{c})$$

where $\mathbf{x} = (x,y,z)$ is a 3D point, $\mathbf{d}$ is a unit viewing direction, $\sigma$ is volume density (how much light is absorbed/emitted at that point, independent of viewing direction), and $\mathbf{c} = (r,g,b)$ is the emitted color (which *is* allowed to depend on viewing direction, enabling view-dependent effects like specular highlights).

**Positional encoding**: Raw $(x,y,z,\theta,\phi)$ coordinates are first mapped through a high-frequency sinusoidal encoding before being fed to the MLP:

$$\gamma(p) = \left(\sin(2^0\pi p), \cos(2^0\pi p), \dots, \sin(2^{L-1}\pi p), \cos(2^{L-1}\pi p)\right)$$

This is necessary because standard MLPs exhibit a well-documented "spectral bias" toward learning low-frequency functions; without positional encoding, the network cannot represent the high-frequency spatial detail needed for sharp scene geometry and texture.

#### Volume Rendering

To render a pixel, NeRF casts a ray $\mathbf{r}(t) = \mathbf{o} + t\mathbf{d}$ from the camera through that pixel, samples points along the ray, queries the MLP at each sample for $(\sigma, \mathbf{c})$, and composites these samples into a final pixel color via the classical volume rendering integral:

$$C(\mathbf{r}) = \int_{t_n}^{t_f} T(t)\, \sigma(\mathbf{r}(t))\, \mathbf{c}(\mathbf{r}(t), \mathbf{d})\, dt, \quad T(t) = \exp\left(-\int_{t_n}^{t} \sigma(\mathbf{r}(s))\,ds\right)$$

where $T(t)$ is accumulated transmittance (probability that light along the ray has *not* been absorbed before reaching $t$). This integral is approximated numerically via quadrature over discrete samples along the ray:

$$\hat{C}(\mathbf{r}) = \sum_{i=1}^{N} T_i (1 - \exp(-\sigma_i \delta_i)) \mathbf{c}_i, \quad T_i = \exp\left(-\sum_{j<i}\sigma_j \delta_j\right)$$

with $\delta_i$ the distance between adjacent samples. Because every step of this rendering process (MLP query, exponential weighting, summation) is differentiable, the total photometric loss between rendered and observed pixels can be backpropagated directly into the MLP weights.

$$\mathcal{L} = \sum_{\mathbf{r} \in \mathcal{R}} \left\| \hat{C}(\mathbf{r}) - C_{gt}(\mathbf{r}) \right\|_2^2$$

#### Hierarchical Sampling

Original NeRF uses a two-stage "coarse-to-fine" sampling strategy: a coarse network samples points roughly uniformly along the ray, and its predicted density distribution informs a second, more targeted sampling pass for a finer network — concentrating the more expensive fine-network evaluations near regions likely to contain actual surface content, rather than wasting samples in empty space.

#### Key Limitations and the Efficiency Problem

**Key Points**

- **Slow training**: Original NeRF required on the order of many hours to a day or more of training per scene on high-end GPU hardware, since rendering every pixel requires many MLP evaluations along its ray, repeated over many training iterations.
- **Slow rendering**: Because inference requires the same dense per-ray MLP sampling as training, real-time or interactive rendering was not achievable with the original formulation — a rendering-speed limitation that directly motivated subsequent efficiency-focused research, including 3D Gaussian Splatting.
- **Static scene assumption**: The base NeRF formulation assumes a static scene captured under fixed lighting; dynamic (time-varying) scenes and varying illumination require extended formulations (e.g., NeRF-W for varying illumination/transient occluders, dynamic NeRF variants incorporating a time or deformation input).

#### Efficiency-Focused NeRF Variants

- **Instant-NGP (Instant Neural Graphics Primitives)**: Replaces the pure positional-encoding-plus-MLP approach with a **multi-resolution hash encoding** — a small, learnable feature grid at multiple resolutions, indexed via a spatial hash function, feeding into a much smaller MLP. This dramatically reduces the computational burden per query, reducing training time from hours to on the order of seconds-to-minutes for comparable quality on many scenes.
- **Plenoxels and TensoRF**: Replace the implicit MLP representation with explicit, directly-optimized voxel grids or tensor-decomposition-based volumetric grids of density and color/spherical-harmonic coefficients, avoiding a neural network in the rendering path entirely (or using only a very lightweight one), substantially accelerating both training and rendering relative to the original MLP-only NeRF.
- **Mip-NeRF**: Addresses aliasing artifacts from NeRF's point-sampling-along-a-ray approach (which does not account for a pixel's footprint/solid-angle) by reasoning about conical frustums along the ray instead of infinitesimal points, improving quality especially at varying resolution/distance.

### 3D Gaussian Splatting (3DGS)

#### Core Representation

3D Gaussian Splatting represents a scene as an explicit, unstructured set of 3D Gaussian primitives, each parameterized by:

- **Position** $\boldsymbol{\mu} \in \mathbb{R}^3$ (the Gaussian's center).
- **Covariance** $\Sigma \in \mathbb{R}^{3\times 3}$ (defining the Gaussian's shape/orientation/scale as an ellipsoid), typically factorized as $\Sigma = R S S^T R^T$ where $R$ is a rotation (often stored as a quaternion) and $S$ is a diagonal scaling matrix — this factorization ensures $\Sigma$ remains a valid positive semi-definite covariance matrix throughout optimization.
- **Opacity** $\alpha \in [0,1]$.
- **Color**, typically represented via spherical harmonic (SH) coefficients to capture view-dependent appearance (similar in spirit to NeRF's view-dependent color output, but represented as an explicit per-Gaussian coefficient set rather than an implicit function).

Each 3D Gaussian is defined as:

$$G(\mathbf{x}) = \exp\left(-\frac{1}{2}(\mathbf{x}-\boldsymbol{\mu})^T \Sigma^{-1} (\mathbf{x}-\boldsymbol{\mu})\right)$$

#### Rasterization via Splatting

Rather than NeRF's ray-marching volume rendering, 3DGS renders via **differentiable rasterization** (splatting): each 3D Gaussian is projected ("splatted") onto the 2D image plane, producing a 2D Gaussian footprint (via an approximation of the projective transform applied to the covariance matrix, following the EWA splatting formulation from classical point-based rendering). Pixel colors are computed by alpha-compositing all Gaussians overlapping that pixel, sorted by depth (front-to-back):

$$C = \sum_{i \in \mathcal{N}} c_i \, \alpha_i \prod_{j=1}^{i-1}(1-\alpha_j)$$

This is structurally similar to NeRF's volume-rendering compositing equation, but operates over a sorted, finite set of explicit Gaussians affecting a given pixel rather than densely sampled points along a ray — since rasterization of explicit primitives is highly parallelizable and GPU-friendly (leveraging techniques from real-time graphics rasterization pipelines), this is the primary source of 3DGS's dramatic rendering-speed advantage, achieving real-time frame rates at high resolution on consumer GPU hardware.

#### Optimization and Adaptive Density Control

3DGS is initialized from a sparse point cloud, typically the output of Structure from Motion (each SfM sparse point becomes an initial Gaussian), then optimized via gradient descent on a photometric loss (combining $\ell_1$ loss and a structural similarity term, D-SSIM) between rendered and ground-truth training images, backpropagating through the differentiable rasterizer into each Gaussian's parameters.

A key component absent from purely gradient-based NeRF optimization is **adaptive density control**, applied periodically during training:

- **Densification**: Gaussians in regions with large positional gradients (indicating the current representation is inadequate — either under-reconstructed or over-reconstructed geometry) are cloned (small Gaussians, to fill gaps) or split (large Gaussians, to better capture fine detail), increasing local Gaussian density where needed.
- **Pruning**: Gaussians with very low opacity (contributing negligibly to any rendered view) are periodically removed, keeping the total Gaussian count and thus computational/memory cost bounded.

This adaptive mechanism allows the representation's complexity (number and distribution of primitives) to be learned rather than fixed a priori, addressing regions of the scene requiring finer detail without uniformly over-allocating capacity everywhere.

```mermaid
flowchart TD
    A[Multi-view Images + Camera Poses via SfM] --> B{Representation Choice}

    B -- NeRF --> C[MLP: position+direction to density,color]
    C --> D[Ray Marching / Volume Rendering Integral]
    D --> E[Rendered Pixel Colors]
    E --> F[Photometric Loss vs Ground Truth]
    F --> C

    B -- 3D Gaussian Splatting --> G[Init Gaussians from Sparse SfM Points]
    G --> H[Project - Splat - Gaussians to 2D]
    H --> I[Differentiable Rasterization / Alpha Compositing]
    I --> J[Rendered Pixel Colors]
    J --> K[Photometric Loss vs Ground Truth]
    K --> L[Adaptive Densification / Pruning]
    L --> G
```

### Comparison: NeRF vs. 3D Gaussian Splatting

| Aspect | NeRF (original / Instant-NGP) | 3D Gaussian Splatting |
| --- | --- | --- |
| Scene representation | Implicit (MLP or hybrid grid+MLP) | Explicit (set of 3D Gaussian primitives) |
| Rendering method | Ray marching / volumetric integration | Rasterization (splatting) with alpha compositing |
| Training time | Hours (original); seconds–minutes (Instant-NGP) | Minutes, broadly comparable to or faster than Instant-NGP-class methods on many scenes |
| Rendering speed | Not real-time (original); interactive with hybrid-grid variants | Real-time (commonly 100+ FPS at high resolution on consumer GPUs) |
| Memory footprint | Compact (MLP weights, or moderate for hybrid grids) | Can be large — millions of Gaussians, each with position/covariance/color/opacity parameters |
| Editability | Difficult (implicit function, not directly manipulable) | More directly editable/manipulable (explicit discrete primitives can be selected, moved, or removed) |
| Geometric extraction | Requires additional extraction step (e.g., marching cubes on a density field) | Explicit Gaussians provide some direct geometric proxy, though extracting clean surface meshes is still non-trivial |

[Inference] 3D Gaussian Splatting's rendering-speed advantage has made it the more common choice for interactive/real-time applications (real-time viewers, VR/AR, robotics simulation environments) since its introduction, while NeRF-family methods (particularly grid-hybrid variants) remain actively used and researched, especially where the underlying implicit representation's smoothness properties or memory compactness are advantageous. The relative merits continue to evolve rapidly as both lines of research progress, so current comparative benchmarks should be consulted for a given application's specific requirements.

### Practical Example: Training a 3DGS Model (Typical Workflow)

```bash
# Step 1: Recover camera poses and sparse point cloud via SfM (COLMAP)
colmap feature_extractor --database_path db.db --image_path images/
colmap exhaustive_matcher --database_path db.db
colmap mapper --database_path db.db --image_path images/ --output_path sparse/

# Step 2: Train 3D Gaussian Splatting model using the SfM output as initialization
python train.py \
    --source_path ./scene_data \
    --model_path ./output/scene_model \
    --iterations 30000

# Step 3: Render novel views / interactive viewer
python render.py --model_path ./output/scene_model
```

**Output**

- A trained 3DGS model directory containing a `point_cloud.ply`-style file storing the optimized Gaussian parameters (positions, covariances, opacities, SH coefficients) at specified training checkpoints.
- Rendered novel-view images or an interactive real-time viewer session, depending on the specific implementation/tooling used, typically achieving real-time frame rates on consumer GPU hardware once trained.

[Unverified] Exact command-line interfaces, flag names, and default hyperparameters vary across the original reference implementation and its numerous derivative/optimized codebases; consult the specific repository's current documentation before deployment rather than treating this example as universally applicable syntax.

### Failure Modes and Practical Considerations

**Key Points**

- **Pose accuracy dependency**: Both NeRF and 3DGS are highly sensitive to the accuracy of input camera poses (typically from SfM); pose errors propagate directly into reconstruction artifacts (ghosting, blurring, incorrect geometry), making robust upstream SfM a prerequisite rather than an optional preprocessing nicety.
- **View coverage requirements**: Both methods require reasonably dense, well-distributed viewpoint coverage of the target scene; sparse or narrow-baseline capture leaves regions under-constrained, producing floating artifacts ("floaters") or blurry/incorrect reconstruction in under-observed areas.
- **Dynamic/non-rigid scenes**: The base formulations of both methods assume a static scene; moving objects or people during capture violate this assumption and typically produce ghosting or blur artifacts unless a dynamic-scene-specific variant is used.
- **Reflective/transparent/specular surfaces**: View-dependent color modeling (via NeRF's directional MLP input or 3DGS's spherical harmonics) can capture *some* view-dependent effects, but highly specular or transparent materials remain a challenging case for both representations, similar to the analogous difficulty these material types pose for classical stereo and MVS reconstruction.
- **Memory scaling (3DGS)**: Large or highly detailed scenes can require millions of Gaussians, leading to substantial GPU memory consumption during both training and rendering; compression and pruning strategies are an active area of follow-up research addressing this scaling concern.
- **Extracting explicit geometry**: Neither representation directly outputs a clean, watertight mesh by default; extracting usable meshes (e.g., for downstream CAD/simulation/robotics-planning use) generally requires additional post-processing steps (marching cubes on a derived density/SDF field for NeRF; various point-cloud-to-mesh techniques applied to the Gaussian centers/geometry for 3DGS), and quality of the extracted mesh varies with scene content and reconstruction quality.

### Applied Robotics & Automation Context

- **Photorealistic simulation environment generation**: NeRF/3DGS reconstructions of real facilities (warehouses, factory floors) can populate simulation environments with photorealistic, real-world-derived visual content for training and testing perception systems, complementing or extending traditional CAD-based digital twins.
- **View synthesis for data augmentation**: Rendering synthetic novel viewpoints from a reconstructed scene can augment training data for downstream perception tasks (detection, segmentation) with viewpoints not present in the original capture, though the realism/fidelity of such augmented views for training purposes is an active area of investigation.
- **Facility/asset documentation and inspection**: Rapid, dense photorealistic 3D capture of equipment or environments supports remote inspection and as-built documentation workflows, complementing the explicit point-cloud/mesh outputs of classical SfM/MVS pipelines discussed elsewhere in this chapter.
- **Robot localization within a reconstructed scene**: Emerging research directions explore using a pre-built NeRF/3DGS scene representation as a map against which a robot's camera can localize (analogous in spirit to classical visual SLAM mapping, but leveraging a differentiable-rendering-based map representation), though [Speculation] the practical maturity and reliability of such approaches for real-time robotic localization relative to established SLAM techniques should be evaluated carefully against the specific deployment's requirements rather than assumed from research demonstrations alone.

**Next Steps**

- Structure from Motion as the pose/initialization prerequisite for NeRF and 3DGS
- Differentiable rendering fundamentals
- Point cloud representations and mesh extraction techniques
- Dynamic/non-rigid extensions of radiance-field methods
- Visual SLAM and its relationship to differentiable-map-based localization
- Multi-View Stereo as the classical alternative dense-reconstruction approach