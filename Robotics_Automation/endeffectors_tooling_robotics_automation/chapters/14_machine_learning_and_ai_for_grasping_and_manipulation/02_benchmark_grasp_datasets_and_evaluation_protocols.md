## Benchmark Grasp Datasets and Evaluation Protocols

### Overview

Benchmark grasp datasets and their associated evaluation protocols provide the standardized training data and scoring methodologies that enable fair comparison across grasp detection and synthesis algorithms. Because real-robot physical trials are expensive and slow to run at scale, the field has developed a mix of manually-labeled real-image datasets, large-scale simulation-generated datasets, and analytically-computed evaluation metrics that approximate physical grasp success without requiring exhaustive hardware testing for every candidate algorithm.

### Foundational Planar Grasp Datasets

#### Cornell Grasping Dataset

The earliest widely-adopted benchmark, which established the oriented-rectangle grasp representation still used by many planar grasp detectors.

**Key Points:**

- Contains 885 RGB-D images of 240 graspable objects annotated with 8,019 ground-truth grasp rectangles, captured from a top-down imaging perspective [codesota](https://www.codesota.com/robotics/grasping/cornell-grasp)
- It provides manually annotated positive and negative grasp samples, and was the first dataset to introduce oriented rectangles to represent grasps, enabling efficient training of grasp detection network models on images [arxiv](https://arxiv.org/pdf/2408.11537)
- Due to its small size, data augmentation (random cropping, zooming, rotation) is commonly applied during training to expand the effective dataset — one reported augmentation approach resulted in approximately 51,000 grasps after augmentation, from an original total of 5,110 positive grasps and 2,909 negative grasps [arxiv](https://arxiv.org/pdf/2308.11590)
- The benchmark is now effectively saturated, with modern detectors reporting roughly 99% image-wise accuracy — a figure that reflects detection quality against the labeled rectangles, not real-robot physical pick success rate [codesota](https://www.codesota.com/robotics/grasping/cornell-grasp)

#### Jacquard Dataset

A large-scale simulation-generated successor designed to overcome the Cornell dataset's limited scale.

**Key Points:**

- Contains 54K images of 11K objects and provides 1.1 million grasping positions, represented by 2D rectangles, with all data generated through simulations on CAD models [arxiv](https://arxiv.org/pdf/2408.11537)
- Supports evaluation via Simulated Grasp Trials (SGT), where a scene is rebuilt in a simulation environment and a grasp is performed by a simulated robot; a grasp is considered successful if the object is correctly lifted, moved away, and dropped at a given location [arxiv](https://arxiv.org/pdf/2108.01527)
- Because it is image-based rather than 3D-model-based like the Cornell dataset, it remains limited to training for top-down, tabletop grasping rather than full 6-DOF grasp scenarios [arxiv](https://arxiv.org/pdf/2003.01314)

### Large-Scale Cluttered-Scene and 6-DOF Datasets

#### GraspNet-1Billion

The current de-facto standard benchmark for cluttered-scene, 6-DOF parallel-jaw grasp detection, notable for combining real captured imagery with analytically-computed dense grasp annotations rather than purely manual or purely simulated labeling.

**Key Points:**

- Pairs 97,280 real RGB-D images of 190 cluttered tabletop scenes (88 objects, captured from two cameras) with roughly 1.1 billion densely annotated parallel-jaw grasp poses generated analytically and verified in simulation [codesota](https://www.codesota.com/robotics/grasping/graspnet-1billion)
- Its lasting contribution is a uniform evaluation protocol — an Average Precision (AP) metric over predicted 6-DoF grasps that let the field compare grasp-detection models on the same footing, and most modern point-cloud grasp detectors, including Graspness, GSNet, and AnyGrasp, report results on it [codesota](https://www.codesota.com/robotics/grasping/graspnet-1billion)[codesota](https://www.codesota.com/robotics/grasping/graspnet-1billion)
- The evaluation system directly reports whether a grasp is successful via analytic computation, avoiding the need to exhaustively hand-label ground-truth for every possible grasp candidate [paperswithcode](https://astro.paperswithcode.com/paper/graspnet-1billion-a-large-scale-benchmark-for)
- Test scenes are divided into three splits according to object familiarity — seen, similar, and novel object categories — providing a structured measure of generalization beyond the training distribution [arxiv](https://arxiv.org/pdf/2406.11142)

```mermaid
flowchart TD
    A[GraspNet-1Billion Raw Data] --> B[97280 Real RGB-D Images]
    B --> C[190 Cluttered Scenes, 88 Objects]
    C --> D[Analytic Grasp Pose Annotation]
    D --> E[~1.1 Billion Grasp Pose Labels]
    E --> F[Evaluation Protocol]
    F --> G[Grasp Pose NMS - remove duplicates]
    G --> H[Collision Filtering vs Reconstructed Scene]
    H --> I[Force-Closure Labeling at Multiple Friction Coefficients]
    I --> J[Precision at k / AP metric]
    J --> K[AP_seen, AP_similar, AP_novel splits]
```

#### GraspNet-1Billion Evaluation Metric Detail

**Key Points:**

- The metric first conducts grasp pose non-maximum suppression (GPNMS) to avoid duplicated grasp poses in a small region, then for the top-k candidates, labels collided grasp poses as negative predictions based on the reconstructed scene [arxiv](https://arxiv.org/pdf/2103.02184)
- A binary label is assigned to remaining grasp poses at different friction coefficients using the force-closure metric, and the final AP is calculated as the mean average precision across different friction coefficients and different k values ranging from 1 to 50 [arxiv](https://arxiv.org/pdf/2103.02184)
- The AP under a specific friction coefficient $\mu$ is denoted $AP_\mu$, and the overall AP is the average of $AP_\mu$ values with $\mu$ ranging from 0.2 to 1.2 at 0.2 intervals; Precision@k, typically evaluated at k=50, measures the percentage of true positive grasps among the top-k ranked predictions in a scene [arxiv](https://arxiv.org/pdf/2312.03345)
- This friction-coefficient-sweep design directly reflects the friction-cone sensitivity inherent to force-closure evaluation, allowing the benchmark to report grasp quality across a range of assumed surface friction properties rather than committing to a single nominal value

### Large-Scale Simulation-Only Datasets

#### ACRONYM

**Key Points:**

- Constructed based on simulation, comprising 8,872 objects across 262 categories from the ShapeNetSem dataset, and provides data on 17.7 million parallel-jaw grasping poses, making it one of the largest simulation-based grasp pose datasets used for training learning-based grasp detection algorithms [arxiv](https://arxiv.org/pdf/2408.11537)

#### EGAD (Evolved Grasping Analysis Dataset)

**Key Points:**

- Contains 2,331 objects represented by 3D meshes, with each object annotated with 100 antipodal grasps [arxiv](https://arxiv.org/pdf/2408.11537)
- Distinguished by its focus on generated object diversity and reproducibility for robotic manipulation research, using an evolutionary/procedural generation approach to object shapes rather than relying solely on existing 3D model repositories

#### Dex-Net Family

**Key Points:**

- Compiled from 1500 3D meshes drawn from 3DNet and the KIT object database, and has proven vital for training machine-learning-based grasp detection algorithms [arxiv](https://arxiv.org/pdf/2003.01314)
- Reported physical hardware results on the Dex-Net 2.0 benchmark include roughly 93% success on adversarially-designed test objects and approximately 99% precision on a set of 40 novel objects tested with a physical robot arm, illustrating the gap that can exist between simulation-trained performance and real hardware validation [Inference: exact figures for any specific Dex-Net version depend on the particular evaluation protocol and object set used and should be checked against the specific paper version being cited]

### Multi-Object and Clutter-Specific Datasets

#### Multi-Object Dataset

**Key Points:**

- Comprises 96 real-world images, each containing 3-5 objects, amounting to approximately 400 objects in total, with multiple grasps annotated per object and 2,904 total grasps included, making it suitable specifically for evaluating multi-object and multi-grasp detection tasks rather than single-object grasp detection [arxiv](https://arxiv.org/pdf/2408.11537)

#### VR-Grasping-101

**Key Points:**

- Includes 101 daily objects across 7 categories and synthesizes approximately 150K grasping samples based on human demonstrations collected in Virtual Reality, and is particularly suited to 6-DOF parallel-jaw grasping tasks given its human-demonstration-derived grasp poses [arxiv](https://arxiv.org/pdf/2408.11537)

### Object Model Repositories Underlying Grasp Datasets

Several widely-used grasp datasets are built atop general-purpose 3D object repositories rather than being independently collected object sets.

**Key Points:**

- The **YCB Object and Model Set** provides a standardized, physically-available set of common household objects with high-resolution 3D scans specifically intended to establish common benchmarks for manipulation research across different labs — its physical nature means it is limited in scale for training purposes but valuable for reproducible physical robot evaluation
- **ShapeNet/ShapeNetSem** and **3DNet** provide the large-scale 3D mesh repositories that simulation-based grasp datasets (ACRONYM, Dex-Net) draw from and annotate with computed grasp poses, since collecting large numbers of unique physical 3D-scanned objects is far more costly than generating grasp poses on existing digital mesh collections

### Evaluation Protocol Categories

#### Image-Wise / Rectangle-Metric Evaluation

**Key Points:**

- The rectangle metric, used for Cornell-style datasets, applies standard threshold values of 30° for angle deviation and 25% Intersection-over-Union (IoU) between the predicted and ground-truth grasp rectangles to determine a correct match [arxiv](https://arxiv.org/pdf/2108.01527)
- This protocol evaluates detection accuracy against labeled rectangles rather than actual physical execution outcome, making it a proxy metric — a limitation increasingly recognized as datasets like Cornell approach saturation with near-ceiling accuracy scores that no longer meaningfully differentiate algorithm quality

#### Simulated Grasp Trial (SGT) Evaluation

As used for Jacquard, this protocol executes the predicted grasp within a physics simulator against the reconstructed scene and reports binary success/failure based on whether the object is successfully lifted and transported, providing a closer approximation to physical execution outcome than pure rectangle-overlap metrics while remaining computationally tractable at dataset scale.

#### Analytic Force-Closure-Based Evaluation

As used in GraspNet-1Billion, this protocol avoids requiring either exhaustive manual labeling or full physics simulation for every candidate grasp by directly computing force-closure satisfaction (given an assumed friction coefficient and the reconstructed scene geometry) for arbitrary predicted grasp poses, enabling evaluation of grasp predictions that were never explicitly present in the original manual/simulated annotation set.

#### Physical Robot Trial Evaluation

The most representative but most expensive protocol: executing predicted grasps on real robot hardware against physical objects and directly measuring pick success rate. Commonly used as a final validation step (often on a smaller object/trial count than the full dataset scale) to confirm that a benchmark's proxy metric (rectangle accuracy, SGT, or analytic force-closure AP) correlates meaningfully with real-world grasp success, since a persistent concern across all proxy metrics is potential divergence between benchmark score and physical outcome.

### Comparative Summary

| Dataset | Scale | Data Source | Primary Evaluation |
| --- | --- | --- | --- |
| Cornell | 885 images, 8,019 grasps | Real, manually labeled | Rectangle metric (IoU + angle) |
| Jacquard | 54K images, 1.1M grasps | Simulated (CAD models) | Simulated Grasp Trial |
| GraspNet-1Billion | 97,280 real images, ~1.1B grasp poses | Real images + analytic annotation | Force-closure AP across friction sweep |
| ACRONYM | 8,872 objects, 17.7M grasp poses | Simulated (ShapeNetSem) | Analytic/simulation-based |
| EGAD | 2,331 objects, ~233K grasps | Simulated (evolved meshes) | Antipodal grasp analysis |
| YCB | Physical object set | Real 3D scans | Cross-lab physical reproducibility |

### Practical Considerations in Benchmark Selection

**Key Points:**

- **Saturation risk**: as with the Cornell dataset reaching near-ceiling accuracy, benchmarks can lose discriminative power over time as algorithms improve, motivating the field's progression toward larger, more challenging cluttered-scene benchmarks like GraspNet-1Billion
- **Seen/similar/novel splits**: modern benchmarks increasingly report performance broken down by object familiarity relative to the training set, since aggregate accuracy alone can mask substantially weaker generalization to genuinely novel object categories
- **Proxy-metric fidelity**: because none of the large-scale automated evaluation protocols (rectangle metric, SGT, analytic force-closure) constitute actual physical execution, benchmark rankings should be interpreted as approximations, with physical robot validation remaining the ultimate but most costly ground truth
- **Gripper-type specificity**: nearly all discussed benchmarks target parallel-jaw grippers specifically; benchmarks and evaluation protocols for multi-fingered/dexterous hand grasping remain comparatively less standardized [Inference: the relative maturity gap between parallel-jaw and dexterous-hand benchmarking reflects the current state of the field's dataset development and may narrow as dexterous manipulation research matures further]

### Conclusion

Benchmark grasp datasets have evolved from small, manually-labeled real-image collections (Cornell) through large-scale simulation-generated datasets (Jacquard, ACRONYM, EGAD) to comprehensive real-image, analytically-annotated cluttered-scene benchmarks (GraspNet-1Billion) that provide both massive annotation scale and a unified, friction-aware evaluation protocol. Each evaluation methodology — rectangle-metric, simulated grasp trial, and analytic force-closure — trades off computational cost against fidelity to actual physical grasp outcomes, with physical robot trials remaining the ultimate but most expensive validation standard against which all proxy benchmarks are ultimately judged.

**Related Topics:**

- Vision-based grasp detection with convolutional neural networks
- Grasp synthesis for known versus unknown object geometry
- Analytical grasp-quality metrics
- Sim-to-real transfer and domain randomization
- 6-DOF grasp pose estimation architectures
- Point-cloud-based grasp detection networks (Graspness, GSNet, AnyGrasp)
- Force-closure and form-closure stability conditions