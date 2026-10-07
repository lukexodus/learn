## Automatic Ground-Truth Labeling and Dataset Generation

### Overview

Automatic ground-truth labeling is the process by which a simulator or synthetic-data pipeline produces exact, per-instance annotations (bounding boxes, segmentation masks, depth, surface normals, keypoints, 6-DoF poses, and semantic/instance IDs) alongside rendered sensor data, without human annotation effort. Because the simulation engine has privileged access to the full scene graph — object identities, materials, transforms, and physics state — labels can be derived analytically rather than inferred, eliminating annotation noise that plagues manually labeled real-world datasets.

This capability underpins synthetic dataset generation for training perception models (object detection, segmentation, pose estimation, SLAM front-ends) used in robotics and automation, particularly where real-world labeled data is expensive, unsafe, or impractical to collect (e.g., warehouse robots, autonomous inspection, industrial bin-picking).

### Key Points

- **Label fidelity**: Ground truth is pixel-exact and free of human annotation error (mislabeled boundaries, missed occlusions, inconsistent taxonomy).
- **Zero marginal annotation cost**: Once a scene and label extractors are configured, generating 1 or 1,000,000 labeled frames costs the same human effort.
- **Domain randomization compatibility**: Labels remain valid under randomized textures, lighting, poses, and sensor noise, enabling large-scale variation without re-annotation.
- **Multi-modal consistency**: RGB, depth, segmentation, and pose labels are generated from the same underlying scene state, guaranteeing cross-modal alignment (critical for sensor fusion training).
- **Sim-to-real gap**: Perfect labels do not imply perfect transfer; visual domain gap and physics/behavior gap must still be addressed separately (e.g., via domain randomization, GAN-based refinement, or photorealistic rendering).

### Core Label Types Generated

| Label Type | Derivation Method | Typical Use Case |
| --- | --- | --- |
| 2D bounding box | Projection of 3D object-oriented bounding box (OBB) into camera frame, clipped to visible extent | Object detection (YOLO, Faster R-CNN) |
| 3D bounding box | Direct extraction from physics/collision transform | Autonomous driving, AR/VR, grasping |
| Semantic segmentation | Per-pixel render pass using object class ID as color/index | Scene understanding, drivable-area detection |
| Instance segmentation | Per-pixel render pass using unique instance ID buffer | Multi-object tracking, bin-picking |
| Depth map | Z-buffer readout, linearized from projection matrix | Stereo/depth network training, SLAM |
| Surface normals | Per-fragment normal buffer from G-buffer | Photometric stereo, shape-from-shading research |
| Keypoints / skeleton | Projection of rigged joint transforms into image space | Human/robot pose estimation |
| 6-DoF object pose | Object's world transform relative to camera transform | Pose estimation networks (PoseCNN, DenseFusion-style) |
| Optical flow | Per-pixel motion vector between consecutive frames from object/camera velocity | Motion estimation, video-based perception |
| Occlusion / visibility ratio | Ratio of rendered instance-ID pixels vs. total projected silhouette pixels | Filtering low-quality training samples |

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Automatic Ground-Truth Labeling Pipeline (svg_diagram)</text>
<rect x="30" y="60" width="180" height="70" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="120" y="90" font-size="13" text-anchor="middle" font-weight="bold">Scene Graph</text>
<text x="120" y="108" font-size="11" text-anchor="middle">Objects, transforms,</text>
<text x="120" y="122" font-size="11" text-anchor="middle">class/instance IDs</text>
<rect x="30" y="170" width="180" height="70" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="120" y="200" font-size="13" text-anchor="middle" font-weight="bold">Domain Randomizer</text>
<text x="120" y="218" font-size="11" text-anchor="middle">Textures, lighting,</text>
<text x="120" y="232" font-size="11" text-anchor="middle">pose distributions</text>
<rect x="270" y="115" width="200" height="80" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="370" y="145" font-size="13" text-anchor="middle" font-weight="bold">Renderer / G-Buffer</text>
<text x="370" y="163" font-size="11" text-anchor="middle">RGB, depth, normals,</text>
<text x="370" y="177" font-size="11" text-anchor="middle">ID buffers (parallel passes)</text>
<rect x="530" y="60" width="180" height="60" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="620" y="88" font-size="12" text-anchor="middle" font-weight="bold">2D/3D BBox Extractor</text>
<text x="620" y="104" font-size="10" text-anchor="middle">OBB → camera projection</text>
<rect x="530" y="135" width="180" height="60" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="620" y="163" font-size="12" text-anchor="middle" font-weight="bold">Segmentation Extractor</text>
<text x="620" y="179" font-size="10" text-anchor="middle">Class/instance ID buffer</text>
<rect x="530" y="210" width="180" height="60" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="620" y="238" font-size="12" text-anchor="middle" font-weight="bold">Pose/Keypoint Extractor</text>
<text x="620" y="254" font-size="10" text-anchor="middle">World→camera transform</text>
<rect x="530" y="285" width="180" height="60" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="620" y="313" font-size="12" text-anchor="middle" font-weight="bold">Depth/Flow Extractor</text>
<text x="620" y="329" font-size="10" text-anchor="middle">Z-buffer / motion vectors</text>
<rect x="760" y="150" width="120" height="130" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="820" y="180" font-size="13" text-anchor="middle" font-weight="bold">Dataset</text>
<text x="820" y="200" font-size="11" text-anchor="middle">Writer</text>
<text x="820" y="222" font-size="10" text-anchor="middle">COCO /</text>
<text x="820" y="236" font-size="10" text-anchor="middle">KITTI /</text>
<text x="820" y="250" font-size="10" text-anchor="middle">TFRecord /</text>
<text x="820" y="264" font-size="10" text-anchor="middle">WebDataset</text>
<line x1="210" y1="95" x2="270" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="210" y1="205" x2="270" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="470" y1="140" x2="530" y2="95" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="470" y1="155" x2="530" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="470" y1="170" x2="530" y2="240" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="470" y1="185" x2="530" y2="310" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="710" y1="95" x2="760" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="710" y1="165" x2="760" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="710" y1="240" x2="760" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="710" y1="310" x2="760" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="30" y="380" width="860" height="60" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="460" y="405" font-size="12" text-anchor="middle" font-weight="bold">Loop Controller</text>
<text x="460" y="422" font-size="10" text-anchor="middle">Randomize → Step Physics → Render → Extract Labels → Write → Repeat N times</text>
</svg>

### Bounding Box Projection (2D)

Given an object-oriented 3D bounding box with 8 corner points $P_i$ in world space, the 2D pixel-space box is derived by projecting each corner through the camera's view-projection matrix and taking the axis-aligned min/max of the resulting screen coordinates.

$$p_i' = M_{proj} \cdot M_{view} \cdot P_i$$

u_i = \frac{p_i'_x}{p_i'_w} \cdot \frac{W}{2} + \frac{W}{2}, \quad v_i = \frac{p_i'_y}{p_i'_w} \cdot \frac{H}{2} + \frac{H}{2}

The final 2D box is:

$$x_{min} = \min_i(u_i), \; x_{max} = \max_i(u_i), \; y_{min} = \min_i(v_i), \; y_{max} = \max_i(v_i)$$

This naive projection produces the box of the full 3D extent, which overestimates the box when only part of the object is visible (truncation) or occluded. Production pipelines instead derive the **tight visible box** directly from the instance-ID segmentation mask by scanning for the min/max pixel coordinates where the mask equals the target instance ID — this correctly accounts for occlusion and image-plane clipping.

### Instance/Semantic Segmentation Buffers

Most simulators (NVIDIA Isaac Sim/Omniverse Replicator, Unity Perception, CARLA, Blender Cycles/EEVEE via compositor passes) render an auxiliary buffer in parallel with the color pass:

- **Semantic segmentation buffer**: each pixel encodes a class ID (e.g., "robot_arm" = 4, "conveyor" = 7).
- **Instance segmentation buffer**: each pixel encodes a unique per-object instance ID, distinguishing two objects of the same class.

These are typically implemented via a secondary render pass where each mesh is shaded with a flat, unlit color corresponding to its ID (an "ID pass" or "object index" AOV/G-buffer channel), avoiding any anti-aliasing/blending ambiguity by using nearest-neighbor sampling.

### Occlusion and Visibility Filtering

A common data-quality technique is computing a **visibility ratio**:

$$V = \frac{N_{visible\_pixels}}{N_{total\_projected\_pixels}}$$

where $N_{total\_projected\_pixels}$ is estimated by rendering the object's silhouette with all occluders disabled, and $N_{visible\_pixels}$ is the pixel count in the standard instance-ID pass. Objects below a threshold (e.g., $V < 0.1$) are commonly excluded from training labels or flagged as heavily-occluded, since networks trained on nearly-invisible instances tend to learn spurious correlations.

### Example: Isaac Sim / Omniverse Replicator Workflow

```python
import omni.replicator.core as rep

# Define camera and render product
camera = rep.create.camera(position=(0, 0, 5), look_at=(0, 0, 0))
render_product = rep.create.render_product(camera, (1024, 768))

# Randomize scene each frame
with rep.trigger.on_frame(num_frames=5000):
    lights = rep.create.light(
        light_type="Sphere",
        intensity=rep.distribution.uniform(500, 2000),
        position=rep.distribution.uniform((-2, -2, 2), (2, 2, 4)),
    )
    rep.randomizer.materials(
        input_prims=rep.get.prims(path_pattern="/World/Robot/*"),
        material_paths=["/World/Looks/Steel", "/World/Looks/Painted"],
    )

# Attach ground-truth writers
writer = rep.WriterRegistry.get("BasicWriter")
writer.initialize(
    output_dir="/data/synthetic_dataset",
    rgb=True,
    bounding_box_2d_tight=True,
    semantic_segmentation=True,
    instance_segmentation=True,
    distance_to_image_plane=True,   # depth
)
writer.attach([render_product])

rep.orchestrator.run()
```

This produces a dataset directory containing paired RGB images, tight 2D bounding boxes, per-pixel semantic/instance masks, and metric depth — all inherently aligned to a common camera and frame index.

### Example: Blender Compositor-Based Labeling

```python
import bpy

scene = bpy.context.scene
scene.view_layers["ViewLayer"].use_pass_object_index = True
scene.view_layers["ViewLayer"].use_pass_z = True

# Assign a unique pass_index per object for instance segmentation
for i, obj in enumerate(bpy.data.objects):
    if obj.type == 'MESH':
        obj.pass_index = i + 1

# Compositor node setup to output ID mask and depth to separate files
tree = scene.node_tree
render_layers = tree.nodes["Render Layers"]
id_output = tree.nodes.new("CompositorNodeOutputFile")
id_output.base_path = "/data/labels/instance_id"
tree.links.new(render_layers.outputs["IndexOB"], id_output.inputs[0])

depth_output = tree.nodes.new("CompositorNodeOutputFile")
depth_output.base_path = "/data/labels/depth"
tree.links.new(render_layers.outputs["Depth"], depth_output.inputs[0])
```

### Dataset Export Formats

| Format | Typical Fields | Common Consumers |
| --- | --- | --- |
| COCO JSON | image_id, category_id, bbox [x,y,w,h], segmentation polygon/RLE | Detectron2, MMDetection |
| KITTI | Per-object text lines: class, truncation, occlusion, bbox, 3D dims, location, rotation_y | 3D detection benchmarks (PointPillars, etc.) |
| YOLO txt | class_id, x_center, y_center, w, h (normalized) | YOLOv5/v8/v10 training |
| TFRecord | Serialized protobuf with image + label tensors | TensorFlow Object Detection API |
| WebDataset (tar shards) | Sharded key-value samples for streaming | Large-scale PyTorch pipelines |

### Pipeline Loop (Mermaid)

```mermaid
flowchart TD
    A[Load base scene / assets] --> B[Domain randomization step]
    B --> C[Step physics simulation]
    C --> D[Render RGB + auxiliary G-buffer passes]
    D --> E[Extract 2D/3D bboxes]
    D --> F[Extract semantic/instance masks]
    D --> G[Extract depth/normals/flow]
    D --> H[Extract 6-DoF poses/keypoints]
    E --> I[Visibility/occlusion filter]
    F --> I
    G --> I
    H --> I
    I --> J[Serialize to dataset format]
    J --> K{N frames reached?}
    K -- No --> B
    K -- Yes --> L[Dataset ready for training]
```

### Design Considerations

- **Render pass overhead**: Auxiliary buffers (depth, normals, ID) add GPU cost per frame; batching multiple cameras/environments in parallel (as in Isaac Sim's multi-environment replicator or Unity's parallel scenario execution) amortizes this cost for large-scale generation.
- **Label-render synchronization**: All label extractors must sample the exact same simulation/render tick as the color image to avoid temporal misalignment, particularly for dynamic scenes (moving robots, conveyor belts).
- **Class imbalance control**: Programmatic scene composition allows explicit control over object frequency, pose diversity, and occlusion patterns — directly counteracting the long-tail distribution problems common in real-world captured datasets.
- **Validation against real data**: [Inference] Even with analytically perfect labels, downstream model accuracy should be validated against a held-out real-world labeled set to detect sim-to-real distribution shift before deployment.

### Related Topics

- Domain randomization strategies (texture, lighting, physics parameter randomization)
- Photorealistic rendering and sim-to-real gap reduction (ray tracing, path tracing pipelines)
- Sensor noise modeling for RGB-D and LiDAR synthetic data
- 6-DoF pose estimation training pipelines
- Synthetic-to-real transfer learning and fine-tuning strategies
- Multi-camera/multi-environment parallel simulation for dataset scaling