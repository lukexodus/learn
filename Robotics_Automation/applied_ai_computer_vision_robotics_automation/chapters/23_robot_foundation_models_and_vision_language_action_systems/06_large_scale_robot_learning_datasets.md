## Large Scale Robot Learning Datasets


### Conceptual Overview

Large-scale robot learning datasets are aggregated or purpose-collected corpora of robot observation-action trajectories used to pretrain generalist manipulation policies, most notably Vision-Language-Action (VLA) models. These datasets are the robotics analogue of Common Crawl or ImageNet: they define the empirical basis for cross-embodiment generalization, and their design (scale, embodiment diversity, scene diversity, action-space standardization) directly determines what capabilities a downstream policy can acquire.

The central structural challenge distinguishing this domain from NLP or vision datasets is heterogeneity. Unlike text or images, robot data varies simultaneously in embodiment (arm geometry, degrees of freedom, gripper type), sensing modality (RGB, depth, point cloud, proprioception), action representation (joint-space vs. end-effector-space, absolute vs. delta), and collection method (human teleoperation vs. scripted/autonomous policies).

### The Data Aggregation Problem

Prior to large aggregation efforts, robot datasets were fragmented across individual labs, making cross-institution reuse difficult. Datasets are broadly categorized into two collection paradigms: those gathered autonomously via scripted and semi-random behaviors or learned agents, and those collected via human teleoperation.

A key limitation of early single-lab efforts was scene diversity: multiple works focus on increasing dataset diversity — for example RH20T collects data across 33 tasks in 7 tabletop scenes and BridgeData V2 collects data in 24 scenes — but most of this data is collected in a small number of scenes in a single research lab or building. This concentration limits the generalization a policy can learn, since visual context (background clutter, lighting, camera viewpoint) is a major source of distribution shift.

### Open X-Embodiment (OXE): The Foundational Aggregation

Open X-Embodiment (OXE) represents the most significant aggregation effort to date, pooling many independently-collected datasets into one standardized format.

- **Scale**: Open X-Embodiment is a real-world large-scale dataset assembled from 22 different robots collected through a collaboration between 21 institutions, demonstrating 527 skills and 160,266 tasks, with over 2M+ robot trajectories stored in RLDS format.
- **Format standardization**: RLDS stores data in serialized TFRecord files and supports diverse action spaces and input modalities across different robot setups, including varying configurations of RGB cameras, depth sensors, and point clouds.
- **Scene diversity limitation**: Even at this scale, the OXE dataset still consists of individual constituent datasets with relatively few scenes each, totaling around 300 scenes at the time of writing — this remains a known limitation motivating follow-on datasets like DROID.

**[Inference]** Reported trajectory counts for OXE vary across papers (roughly 1.4M in the DROID paper's comparison table versus "over 2M+" in later surveys) — this discrepancy most likely reflects the dataset's continued growth over time and different snapshot dates being cited, rather than a factual conflict.

### DROID: Addressing Scene Diversity Directly

DROID (Distributed Robot Interaction Dataset) was designed explicitly to solve the scene-diversity gap left by OXE.

DROID is a real-world, large-scale, in-the-wild robot manipulation dataset comprising 76k teleoperated trajectories (approximately 350 hours) collected across 564 scenes, 86 tasks, and 52 buildings. Each episode records synchronized observations from three RGB stereo camera streams (two external ZED 2 cameras and one wrist-mounted ZED Mini), depth maps, camera calibration, low-level robot states, and crowd-sourced natural language instructions. It is collected with a standardized Franka Panda platform with a Robotiq 2F-85 gripper via VR-based teleoperation, providing diverse scenes and viewpoints that support reproducibility, 3D reasoning, and robust policy generalization.

The dataset's design goal is stated directly against its predecessors: the goal with DROID is to significantly increase scene diversity as well as task and viewpoint diversity relative to prior aggregations.

### Comparative Dataset Landscape

| Dataset | Trajectories | Scenes | Tasks | Depth Sensing | Multi-View | Collection Method |
| --- | --- | --- | --- | --- | --- | --- |
| RoboNet | 162k | 10 | n/a | ✗ | ✗ | Scripted |
| MT-Opt | 800k | 1 | 2 | ✗ | ✗ | Scripted & learned |
| BridgeData | 7.2k | 12 | 4 | ✓ | ✗ | Human teleop |
| BC-Z | 26k | 1 | 3 | ✓ | ✗ | Human teleop |
| RT-1 | 130k | 2 | 2 | ✓ | ✗ | Human teleop |
| RH20T | 13k | 7 | 33 | ✓ | ✓ | Human teleop |
| RoboSet | 98.5k | 11 | 9 | ✓ | ✗ | 30% human / 70% scripted |
| BridgeData V2 | 60.1k | 24 | 82 | ✓ | ✗ | 85% human / 15% scripted |
| Open X-Embodiment | 1.4M–2M+ | ~300 | 217–311 | Partial | ✗ | Dataset aggregation |
| DROID | 76k | 564 | 86 | ✓ | ✓ | Human teleop |

This table follows the comparison structure used in the DROID paper, which notes that the "# Scenes" column refers to the number of unique robot workspaces (e.g., different kitchens count as different scenes, but rearrangement of objects within one kitchen does not).

### Newer Multi-Embodiment and Humanoid Datasets

Beyond tabletop single-arm manipulation, recent large-scale pretraining corpora incorporate bimanual and humanoid platforms:

- **AgiBotWorld-Beta**: a large-scale real-world humanoid manipulation dataset collected on the AgiBot G1 bimanual platform, covering about 200 task types and 2,400 hours of demonstration, using grippers.
- **RoboMIND / RoboMIND 2.0**: large-scale real-world datasets covering single-arm, dual-arm, ALOHA, and humanoid robots. RoboMIND spans four embodiments (Franka Emika Panda, UR5e, AgileX Cobot Magic V2.0, Tien Kung humanoid), while RoboMIND 2.0 extends to six platforms, together contributing about 1,400 hours.
- **Galaxea Open-World Dataset**: approximately 500 hours of real-world bimanual mobile manipulation demonstrations collected on Galaxea dual-arm robots across diverse household tasks.
- **RoboCOIN**: a large-scale multi-embodiment real-world dataset spanning 10 embodiment types including AgiBot G1, Airbot MMK2, Alpha Bot 2, AgileX Cobot Magic, Unitree G1edu, and ALOHA, among others.

**[Inference]** The shift from single-arm tabletop datasets (RT-1, Bridge, RoboSet) toward bimanual and humanoid corpora (AgiBotWorld, RoboMIND 2.0, RoboCOIN) reflects the field's move toward loco-manipulation and dexterous whole-body control as a research priority, following the earlier success of single-arm generalist policies.

### Synthetic and Simulation-Augmented Data

Some pipelines supplement real-world corpora with simulation-generated trajectories to fill embodiment or scene gaps cheaply.

To broaden embodiment and task diversity, some pipelines incorporate large-scale publicly available robot datasets including components of Open X-Embodiment, BridgeData V2, and DROID, further augmented with synthetic data generated in simulation using frameworks such as RoboCasa to increase environmental diversity and trajectory variability across a broad set of manipulation tasks.

**[Speculation]** Synthetic augmentation is likely to grow as a proportion of total pretraining volume relative to real teleoperated data, since simulation trajectories are far cheaper to generate at scale — though sim-to-real transfer gap remains an open constraint on how much of this data can substitute for real demonstrations without degrading real-world policy performance.

### Standard Data Schema (RLDS-style)

```mermaid
flowchart LR
    subgraph Episode["Single Episode / Trajectory"]
        direction TB
        S1[Step t: image_primary, image_wrist, depth, proprioception]
        S2[Step t: language_instruction]
        S3[Step t: action 7-DoF delta pose]
        S4[Step t: reward / is_terminal flag]
    end

    subgraph Dataset["Constituent Dataset"]
        E1[Episode 1]
        E2[Episode 2]
        E3[Episode N]
    end

    subgraph OXE["OXE-style Aggregation"]
        D1[Bridge]
        D2[RT-1 / Fractal]
        D3[DROID]
        D4[RoboMIND]
        D5[N other institution datasets]
    end

    S1 --> Episode
    S2 --> Episode
    S3 --> Episode
    S4 --> Episode
    Episode --> Dataset
    Dataset --> OXE
    OXE --> Mixture[Weighted Mixture Sampler]
    Mixture --> Policy[VLA / Generalist Policy Pretraining]
```

### Action Space Standardization

Because constituent datasets use different native action representations (joint angles, Cartesian velocities, absolute end-effector pose), aggregation pipelines typically normalize to a common 7-dimensional convention.

$$a_t = \left[\, \Delta x,\ \Delta y,\ \Delta z,\ \Delta\text{roll},\ \Delta\text{pitch},\ \Delta\text{yaw},\ g \,\right]$$

where $g$ denotes gripper open/close state, and for datasets where some of these dimensions are not exercised by the robot, the corresponding dimensions are set to a fixed default value during training rather than left undefined.

### Curation Requirements for Practical Use

Raw aggregated data is rarely training-ready without additional processing steps. Practical pipelines apply multiple steps of data curation to the raw dataset, including:

- Filtering degenerate transitions (e.g., episodes where the action vector is all-zero, indicating idle teleoperation)
- Stratified sampling across embodiments and task types to avoid over-representing high-volume constituent datasets
- Explicit dataset registration and mixture-weight configuration so custom or newly added data can be combined with existing sources without destabilizing training

### Emerging Data Collection Paradigms

Beyond static dataset releases, some recent efforts aim at continuously scaling collection itself, drawing an explicit analogy to internet-scale text/image data collection:

Recent systems propose growable, community-driven data engines for scalable robot manipulation, and internet-scale robot data collection frameworks aim to lower the barrier for distributed, crowd-sourced demonstration gathering rather than relying solely on centralized lab collection.

**[Unverified]** The degree to which crowd-sourced or community-driven collection (as opposed to standardized lab-based teleoperation with calibrated hardware, as in DROID) can match data quality and reproducibility at comparable scale is an open empirical question not yet settled by large published benchmarks.

### Practical Selection Criteria

| Priority | Dataset Class to Favor | Rationale |
| --- | --- | --- |
| Maximum scene/background diversity | DROID | Highest scene count (564) relative to trajectory count |
| Maximum raw trajectory volume | Open X-Embodiment | Largest aggregate trajectory count via pooling |
| Bimanual / humanoid coverage | AgiBotWorld, RoboMIND 2.0, RoboCOIN | Purpose-built for multi-arm and loco-manipulation embodiments |
| Reproducible, standardized hardware | DROID | Single robot platform (Franka Panda + Robotiq 2F-85) across all sites |
| Cross-embodiment transfer research | Open X-Embodiment | Widest embodiment count (22 robots, 21 institutions) |

**Related Topics / Next Steps:**

- RLDS data format internals and TFRecord serialization
- Internet-scale co-training approaches (mixing these datasets with web VQA/captioning data)
- Action-space normalization and cross-embodiment tokenization
- Simulation-to-real transfer and synthetic data augmentation (e.g., RoboCasa)
- Data curation pipelines: degenerate-transition filtering and stratified sampling
- Humanoid and bimanual manipulation benchmarks (AgiBotWorld, RoboMIND)
- Teleoperation hardware standardization (VR-based teleop, DROID's Franka + Robotiq setup)
- Community-driven / crowd-sourced robot data collection engines