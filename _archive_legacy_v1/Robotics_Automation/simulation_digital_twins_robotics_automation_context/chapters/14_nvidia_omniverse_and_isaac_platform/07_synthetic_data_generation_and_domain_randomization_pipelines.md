## Synthetic data generation and domain randomization pipelines


### Overview

Synthetic data generation (SDG) is the programmatic production of labeled training data — RGB images, depth maps, segmentation masks, bounding boxes, point clouds — from a simulated 3D scene rather than from captured real-world sensors. Domain randomization (DR) is the companion technique of systematically perturbing scene parameters (lighting, materials, textures, object pose, camera placement, background clutter) across many renders so that a perception model trained on the resulting dataset learns to ignore nuisance variation and generalize to the physical world. Because physical environments contain endless variables, perception models trained on limited data suffer from the "sim-to-real gap," failing when they encounter unpredictable conditions outside their specific training set. Within the NVIDIA Omniverse and Isaac ecosystem, this workflow is implemented primarily through **Replicator**, an Omniverse extension and Python API built on OpenUSD that drives scene randomization and ground-truth capture inside Isaac Sim. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/nvidia-omniverse-ai-research-randomize-synthetic-scenes/)

### Why Synthetic Data and Domain Randomization

- **Cost and safety** — manual data collection and labeling remain significant bottlenecks in developing autonomous robots, often resulting in biased or limited datasets. Simulated capture removes the need for physical hardware runs, human annotators, and hazardous edge-case staging (e.g., near-collision scenarios). [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/synthetic-data-pipeline-robot-perception/)
- **Perfect, automated ground truth** — a well-architected pipeline provides reliable ground truth annotations out of the box, and can simultaneously generate RGB, depth, semantic masks, and bounding boxes without requiring human labeling. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/synthetic-data-pipeline-robot-perception/)[nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/synthetic-data-pipeline-robot-perception/)
- **Controllable coverage** — synthetic data generation scales training by providing highly controllable, diverse environments without the enormous cost and danger of real-world data collection, allowing teams to test, iterate, and validate models across millions of variations before actual physical deployment. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/nvidia-omniverse-ai-research-randomize-synthetic-scenes/)[nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/nvidia-omniverse-ai-research-randomize-synthetic-scenes/)
- **Generalization via randomization** — by systematically randomizing parameters within a simulation—such as lighting, object textures, poses, and environmental factors—domain randomization forces machine learning models to focus on the essential features of the task at hand. As one industry summary puts it, this technique helps teach models what to ignore. [nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/03-domain-randomization-with-replicator.html)[designworldonline](https://www.designworldonline.com/?p=569580)

### Core Concept: Domain Randomization

Domain randomization deliberately widens the distribution of synthetic training data beyond the (unknown, unobservable) distribution of real-world deployment conditions, on the assumption that if a model performs well across a sufficiently broad randomized range, the real world will fall somewhere inside that range. Domain randomization is a powerful technique used to generate synthetic data that mimics the variability of real-world environments, and this approach helps bridge the gap between synthetic and real-world data, enabling models trained on synthetic data to generalize effectively to real-world scenarios. [nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/03-domain-randomization-with-replicator.html)[nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/03-domain-randomization-with-replicator.html)

Commonly randomized axes:

| Category | Parameters typically randomized |
| --- | --- |
| Lighting | Intensity, color temperature, direction, number of light sources, HDRI environment maps |
| Materials/Textures | Albedo, roughness, metallic value, texture swaps, MDL material assignment |
| Pose | Object position, rotation, scale, articulation joint states |
| Camera | Position, focal length, field of view, exposure, sensor noise |
| Scene composition | Distractor object count/placement, background swaps, occlusion level |
| Physics | Friction, mass, restitution (for physically-driven randomization) |

### Isaac Sim + Omniverse Replicator Architecture

Nvidia Omniverse Replicator[ is] a powerful synthetic-data-generation engine that produces physically simulated synthetic data for training deep neural networks, introduced at GTC with early applications for Nvidia DRIVE Sim, a virtual world for hosting the digital twin of autonomous vehicles, and another for Nvidia Isaac Sim, a virtual world for the digital twin of manipulation robots. [autonomousvehicleinternational](https://www.autonomousvehicleinternational.com/news/simulation/nvidia-launches-omniverse-replicator-synthetic-data-generation-engine.html)[autonomousvehicleinternational](https://www.autonomousvehicleinternational.com/news/simulation/nvidia-launches-omniverse-replicator-synthetic-data-generation-engine.html)

**Key architectural facts:**

- The pipeline is built on **OpenUSD**, giving scenes, materials, and randomization logic a common interchange format across DCC tools and simulators.
- Randomization and capture logic historically lived in an Isaac Sim "Synthetic Data" UI panel with a dedicated Domain Randomization tab; this has since been consolidated. The synthetic data generation has gone through some overhaul. The common features such as domain randomization are now available through OV Replicator, and you can use it in Isaac Sim and add features there. [Inference: exact UI availability varies by Isaac Sim release, so consult the version-specific Replicator documentation before assuming a given panel exists.] [nvidia](https://forums.developer.nvidia.com/t/unable-to-find-domain-randomization-extension-in-isaac-sim/217246)
- Replicator, part of NVIDIA Omniverse, offers powerful tools for performing domain randomization efficiently. It supports "on-the-fly" randomization of scene attributes without requiring asset reloading, saving time and computational resources. [nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/03-domain-randomization-with-replicator.html)
- Rendering is performed with the **Omniverse RTX Renderer**, producing physically accurate rendering data as the randomization script iterates through configurations. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)
- Asset interoperability across the pipeline relies on **SimReady** assets: a unified 3D standard — leverage SimReady, built on OpenUSD, to define rules for physics, collisions, and materials, facilitating effective interoperability across tools, assets, and simulation pipelines. Governance sits with an industry body: governed by the Alliance for OpenUSD (AOUSD), an industry standards body, SimReady assets carry accurate physics, collision properties, and material properties that can work across various simulation environments. These assets require careful authoring to achieve robust compatibility and function correctly during programmatic variation. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/synthetic-data-pipeline-robot-perception/)[nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)

### Sensor / Annotator Outputs

Isaac Sim has built-in support for a variety of sensor types that are important in training perception models. These sensors include RGB, depth, bounding boxes, and segmentation. Replicator exposes these as "annotators" attached to render products (virtual cameras), each producing one channel of ground truth per capture: [designworldonline](https://www.designworldonline.com/?p=569580)

- RGB (color image)
- Depth (linear or inverse depth buffer)
- Semantic segmentation (per-class mask)
- Instance segmentation (per-object mask)
- 2D/3D bounding boxes (tight and loose)
- Normals, motion vectors, occlusion
- Point cloud (from depth + camera intrinsics)

Historically, output could be written directly in standard ML dataset formats: in the open beta, we have the ability to output synthetic data in the KITTI format. This data can then be used directly with the NVIDIA Transfer Learning Toolkit to enhance model performance with use case-specific data. [Inference: current Isaac Sim releases support additional/updated writer formats — verify against the release-specific Replicator writer API before building a production export pipeline.] [designworldonline](https://www.designworldonline.com/?p=569580)

### Standard Pipeline Workflow

```mermaid
flowchart TD
    A[Author base OpenUSD scene: robot, environment, SimReady assets] --> B[Define semantic labels on prims]
    B --> C[Attach cameras / render products]
    C --> D[Register Replicator randomizer functions]
    D --> E[Register annotators: RGB, depth, segmentation, bbox]
    E --> F[Trigger loop: on_frame / randomize_and_render]
    F --> G[RTX render pass]
    G --> H[Writer: export images + labels to dataset format]
    H --> I{Enough frames?}
    I -- No --> F
    I -- Yes --> J[Dataset ready for training / fine-tuning]
```

The general sequence, consistent with published implementation guidance: building an automated domain randomization pipeline requires connecting your 3D assets, simulation environment, and programmatic scripts into a unified workflow. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)

1. **Set up the base scene** — step 1: set up the base OpenUSD scene, importing the robot (e.g., via URDF), target objects, and environment as SimReady assets. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)
2. **Author randomizers** — attach Python-defined randomization functions to scene parameters (lights, materials, camera transforms, object poses).
3. **Attach annotators/writers** — bind the desired ground-truth channels to each render product and select or implement a dataset writer.
4. **Run the capture loop** — the script uses Isaac Sim and Replicator to create diverse scenes with domain randomization, capturing images from different camera positions and configurations. [nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/04-generating-a-synthetic-dataset-using-a-replicator.html)
5. **Render at scale** — as the script iterates through different environmental configurations, utilize the Omniverse RTX Renderer to output physically accurate rendering data. This step produces the diverse, high-fidelity images needed for training. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)
6. **Export and consume** — write frames plus labels to disk in a training-framework-compatible format, then hand off to the downstream model training pipeline.

### Example: Minimal Replicator Randomization Script

```python
import omni.replicator.core as rep

with rep.new_layer():
    # Camera used to capture the scene
    camera = rep.create.camera(position=(0, 0, 500))
    render_product = rep.create.render_product(camera, (1024, 1024))

    # Load a SimReady object of interest
    target = rep.create.from_usd(
        "omniverse://localhost/Assets/Props/pallet_jack.usd",
        semantics=[("class", "pallet_jack")]
    )

    # Domain-randomized lighting
    def randomize_lights():
        lights = rep.create.light(
            light_type="Dome",
            temperature=rep.distribution.uniform(4000, 9000),
            intensity=rep.distribution.uniform(200, 2000),
            rotation=rep.distribution.uniform((0, -180, 0), (0, 180, 0)),
        )
        return lights.node

    rep.randomizer.register(randomize_lights)

    # Domain-randomized object pose and material
    def randomize_object():
        with target:
            rep.modify.pose(
                position=rep.distribution.uniform((-50, -50, 0), (50, 50, 0)),
                rotation=rep.distribution.uniform((0, 0, 0), (0, 0, 360)),
            )
            rep.randomizer.materials(
                materials=rep.get.material(),
            )
        return target.node

    rep.randomizer.register(randomize_object)

    # Attach annotators for ground truth
    rgb = rep.AnnotatorRegistry.get_annotator("rgb")
    bbox = rep.AnnotatorRegistry.get_annotator("bounding_box_2d_tight")
    seg = rep.AnnotatorRegistry.get_annotator("semantic_segmentation")
    for annotator in (rgb, bbox, seg):
        annotator.attach(render_product)

    # Writer to export dataset
    writer = rep.WriterRegistry.get("BasicWriter")
    writer.initialize(output_dir="/data/synthetic_pallet_jack", rgb=True,
                       bounding_box_2d_tight=True, semantic_segmentation=True)
    writer.attach(render_product)

    # Trigger 5000-frame randomized capture
    with rep.trigger.on_frame(num_frames=5000):
        rep.randomizer.randomize_lights()
        rep.randomizer.randomize_object()
```

**Key Points**

- `rep.distribution.*` functions (uniform, normal, choice) are the core primitive for expressing randomization ranges.
- `rep.randomizer.register()` turns a scene-mutation function into a reusable, triggerable randomizer.
- Annotators and writers are decoupled: the same render product can feed multiple ground-truth channels simultaneously.
- `rep.trigger.on_frame()` drives the capture loop, re-randomizing and re-rendering each iteration.

### Runtime and Scaling Considerations

- **Generation time scales with GPU class and frame count.** A representative benchmark: the time taken depends on your GPU and dataset size. Using an NVIDIA RTX A6000 GPU with default settings (5000 images), data generation takes approximately one hour. [Unverified: throughput will vary substantially with resolution, annotator count, and scene complexity relative to this benchmark configuration.] [nvidia](https://docs.nvidia.com/learning/physical-ai/getting-started-with-isaac-sim/latest/synthetic-data-generation-for-perception-model-training-in-isaac-sim/04-generating-a-synthetic-dataset-using-a-replicator.html)
- **Distributed/batch generation** across multiple GPU nodes is commonly used to scale dataset size for production perception models; Isaac Sim supports headless/batch execution modes for this purpose. [Inference based on standard Isaac Sim deployment patterns.]
- **Asset path and material configuration are common failure points.** Confirm that all material templates are properly configured and that your MDL search paths are correctly set within your Omniverse environment. Failing to configure these paths beforehand will result in missing textures or rendering errors when the randomization script attempts to swap materials during the automated data generation process. [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/add-domain-randomization-synthetic-data-robot-perception/)

### Sim-to-Real Validation and Physically-Aligned Simulation

Domain randomization is a distribution-widening strategy, but an emerging complementary direction is *physical alignment* — making the simulator's physics and rendering closely match reality rather than only randomizing around it. Research into physically-aligned simulators shows they act as zero-shot data scalers. When a simulator properly aligns with real-world physics, models trained entirely on synthetic data can operate effectively in deformable physical worlds. [Inference: this reflects an active research direction rather than a fully standardized production workflow; treat specific claims of zero-shot transfer as dependent on the fidelity of the given simulator and task.] [nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/task/blog/nvidia-omniverse-ai-research-randomize-synthetic-scenes/)

### Common Pitfalls

- **Over-randomization**: randomizing so aggressively that the synthetic distribution no longer resembles plausible real-world scenes, wasting model capacity on implausible variation.
- **Under-randomization**: too narrow a randomization range leaves genuine sim-to-real gaps unaddressed (lighting or texture regimes the model never sees in training).
- **Semantic label drift**: forgetting to propagate `semantics=[...]` tags onto randomized/instanced object variants, producing unlabeled or mislabeled ground truth.
- **Missing MDL/material paths**: as above, broken material search paths silently degrade texture randomization quality.
- **Ignoring annotator/render cost**: attaching many high-cost annotators (e.g., dense normals, motion vectors) at high resolution multiplies render time per frame; profile before scaling to full dataset size.

**Next Steps**

- OpenUSD scene authoring and SimReady asset preparation for Isaac Sim
- Semantics Schema Editor and structured class-label taxonomies for SDG
- Isaac Sim sensor simulation (LIDAR, stereo depth, IMU) for multimodal synthetic datasets
- Isaac ROS integration for consuming synthetic-trained perception models on real robots
- Dataset format writers (KITTI, COCO, custom) and export pipeline automation
- Distributed/headless batch rendering for large-scale dataset generation
- Sim-to-real transfer evaluation methodology and benchmark design