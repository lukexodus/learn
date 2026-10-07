## Feature Engineering for Structured and Visual Data


### Overview

Feature engineering transforms raw data into representations that make the underlying patterns a model needs to learn more accessible, directly affecting model accuracy, data efficiency, and interpretability — often more than the choice of model itself. In robotics, this spans two distinct data regimes: **structured/tabular data** (sensor readings, calibration values, extracted numeric measurements), where features are often manually engineered from domain knowledge, and **visual/high-dimensional data** (images, point clouds), where features are increasingly learned automatically by deep networks rather than hand-designed. Both regimes remain relevant in practice — many robotics pipelines combine hand-engineered features for structured sensor data with learned features for perception, and understanding both is necessary to build effective, efficient robotics ML pipelines.

### Feature Engineering for Structured/Tabular Data

#### Raw Feature Transformation

```mermaid
flowchart TD
    A[Raw sensor readings] --> B[Scaling/normalization]
    A --> C[Handling missing values]
    A --> D[Encoding categorical variables]
    A --> E[Derived/domain features]
    B --> F[Model-ready feature vector]
    C --> F
    D --> F
    E --> F
```

**Scaling and normalization:**

$$\text{Standardization (z-score): } x' = \frac{x - \mu}{\sigma}$$



$$\text{Min-max normalization: } x' = \frac{x - x_{min}}{x_{max} - x_{min}}$$

**Key Points**

- Standardization centers features at zero mean and unit variance, appropriate when a feature's distribution is roughly Gaussian or when the downstream model (e.g., gradient descent-based, distance-based methods) is sensitive to relative feature scale; min-max normalization instead bounds features to a fixed range (typically [0,1]), useful when a bounded input range is required (e.g., certain neural network activation functions) or when preserving zero as a meaningful value matters
- Scaling parameters ($\mu, \sigma$ or $x_{min}, x_{max}$) must be computed only from training data and then applied identically to validation/test data — computing them from the full dataset before splitting is a data leakage error covered under model evaluation
- Distance-based methods (k-NN, K-Means, SVM with RBF kernel) and gradient-based optimization are directly sensitive to feature scale; tree-based methods (decision trees, random forests, gradient boosting) are largely invariant to monotonic feature scaling, since they split on threshold comparisons rather than distances — this distinction affects how much scaling effort is actually necessary depending on the downstream model

#### Handling Missing Sensor Data

| Strategy | Approach | Consideration |
| --- | --- | --- |
| Deletion | Remove rows/features with missing values | Simple but discards potentially useful data; risky if missingness is not random |
| Mean/median imputation | Replace missing values with the feature's central tendency | Fast, but can distort variance and relationships between features |
| Forward-fill | Carry forward the last valid observation | Appropriate for time-series sensor streams with brief dropouts |
| Model-based imputation | Predict missing values from other features | More accurate but adds pipeline complexity and its own error source |
| Missingness indicator | Add a binary flag marking whether a value was originally missing | Preserves the signal that a value was missing, which can itself be informative (e.g., sensor fault) |

**Key Points**

- In robotics sensor pipelines, missingness is frequently **not random** — a dropped LiDAR return can indicate a highly reflective or highly absorptive surface, and a missing GPS fix can indicate poor sky visibility (e.g., indoors, tunnels, dense foliage) — in these cases, the fact of missingness itself carries information, motivating explicit missingness indicators rather than pure imputation, which would discard that signal
- Forward-fill and other time-aware imputation strategies respect the temporal/causal ordering constraint relevant to sequential robotics data, in the same way that time-series cross-validation must respect temporal ordering — naive imputation strategies that implicitly use future values to fill past gaps introduce a form of information leakage

#### Encoding Categorical Features

$$\text{One-hot encoding: category } c_k \rightarrow [0,\dots,1,\dots,0] \text{ (length } K\text{)}$$

**Key Points**

- One-hot encoding avoids imposing a spurious ordinal relationship on inherently unordered categories (e.g., sensor type, terrain class label) — using raw integer labels (0, 1, 2, ...) directly would incorrectly suggest a numeric ordering or distance relationship between categories that does not exist
- For high-cardinality categorical features (many distinct categories), one-hot encoding can produce very high-dimensional, sparse feature vectors; target encoding (replacing a category with a statistic of the target variable for that category, computed carefully to avoid leakage) or embedding-based approaches are common alternatives when cardinality is large

#### Domain-Derived Features in Robotics

Manually engineered features that encode physical or geometric domain knowledge often substantially outperform raw sensor readings alone, since they directly encode structure a generic model would otherwise need to learn from scratch.

| Raw signal | Derived feature | Physical rationale |
| --- | --- | --- |
| Accelerometer xyz | Magnitude $\sqrt{a_x^2+a_y^2+a_z^2}$ | Orientation-invariant vibration/impact intensity |
| Joint encoder positions | Joint velocity (finite difference), acceleration | Dynamics-relevant quantities not directly measured |
| Raw LiDAR range | Local point density, surface normal | Geometric structure informative for segmentation/classification |
| Time-series sensor window | Statistical features: mean, variance, spectral energy | Captures temporal pattern within a fixed window as a compact feature vector |
| Wheel encoder + IMU | Slip estimate (discrepancy between commanded and observed motion) | Directly relevant fault/traction indicator |

**Key Points**

- Domain-derived features frequently encode invariances relevant to the physical problem — e.g., accelerometer magnitude is invariant to the sensor's orientation, which raw per-axis readings are not, making the derived feature more directly informative for tasks where absolute orientation is not itself the quantity of interest
- [Inference] Even with modern deep learning's capacity to learn representations directly from raw signals, domain-derived features often remain valuable in robotics specifically because physical/geometric structure is frequently well-understood and cheap to encode explicitly, and doing so can substantially reduce the amount of training data needed relative to requiring a model to discover the same structure purely from raw data

### Feature Engineering for Visual and High-Dimensional Data

#### Classical Hand-Engineered Visual Features

Before deep learning's widespread adoption, computer vision relied on hand-designed feature extraction algorithms, several of which remain relevant in resource-constrained robotics contexts where a full deep network is impractical.

| Feature type | Algorithm | Captures |
| --- | --- | --- |
| Keypoint/corner detectors | Harris corners, FAST, ORB | Distinctive, repeatable image locations for matching/tracking |
| Local descriptors | SIFT, SURF, ORB descriptors | Local appearance patch encoding, designed for scale/rotation invariance |
| Edge/gradient features | Histogram of Oriented Gradients (HOG) | Shape information via local gradient direction distributions |
| Texture features | Local Binary Patterns (LBP) | Local texture pattern encoding |

```mermaid
flowchart LR
    A[Raw image] --> B[Keypoint detection:
    find distinctive locations]
    B --> C[Descriptor computation:
    encode local appearance
    at each keypoint]
    C --> D[Feature matching:
    compare descriptors
    across images/frames]
    D --> E[Downstream task:
    visual odometry, SLAM,
    object recognition]
```

**Key Points**

- These classical features remain directly relevant to robotics visual odometry and SLAM front-ends (feature-based SLAM), where computational efficiency and well-understood invariance properties (rotation, scale, moderate illumination change) are often prioritized over the accuracy ceiling deep learned features can offer, particularly on resource-constrained embedded compute
- [Inference] The choice between classical hand-engineered features and learned deep features in a given robotics vision pipeline generally reflects a tradeoff between computational budget/embedded-hardware constraints and achievable accuracy — classical features run efficiently on limited compute with predictable, well-characterized behavior, while learned features typically achieve higher accuracy but require more computation and, for on-device deployment, careful model optimization (quantization, pruning)

#### Learned Features via Convolutional Neural Networks

Modern computer vision predominantly uses convolutional neural networks (CNNs) to learn hierarchical feature representations directly from raw pixel data, rather than hand-designing feature extractors.

```mermaid
flowchart LR
    A[Raw pixels] --> B["Early layers:
    edges, colors,
    simple textures"]
    B --> C["Middle layers:
    shapes, parts,
    local patterns"]
    C --> D["Late layers:
    object-level,
    semantic features"]
    D --> E[Task-specific
    output layer]
```

**Key Points**

- CNN layers form an implicit feature hierarchy where early layers learn low-level, generic features (edges, color gradients) broadly transferable across visual tasks, while later layers learn increasingly task-specific, semantic features — this hierarchical structure is what enables **transfer learning**, where early/middle layers trained on one large dataset can be reused as a feature extractor for a different, often smaller, robotics-specific dataset
- Because learned CNN features are optimized end-to-end jointly with the downstream task's loss function, they can, given sufficient training data, outperform hand-engineered features by capturing task-relevant patterns that were not anticipated by a human feature designer — this is the central practical motivation behind deep learning's displacement of classical hand-engineered features in most modern visual perception pipelines where sufficient training data and compute are available

#### Point Cloud Feature Engineering

Point clouds (from LiDAR, depth cameras, stereo) present a distinct feature engineering challenge: unlike images, points are unordered and irregularly spaced, so standard grid-based convolution does not directly apply.

| Approach | Feature representation |
| --- | --- |
| Hand-engineered geometric features | Surface normals, curvature, local point density, FPFH (Fast Point Feature Histograms) |
| Voxelization | Discretize into a regular 3D grid, apply 3D convolution |
| Point-based learned features (e.g., PointNet-style architectures) | Learn features directly from raw, unordered point sets via permutation-invariant operations |
| Range image projection | Project 3D LiDAR points to a 2D range image, apply standard 2D CNN techniques |

**Key Points**

- The permutation invariance of raw point sets — the same set of points listed in a different order represents the identical physical geometry — is a defining constraint on point cloud feature learning; architectures must be explicitly designed to be invariant to input point ordering, unlike image CNNs where pixel grid ordering is fixed and meaningful
- Voxelization trades geometric precision for compatibility with standard convolutional architectures, and the chosen voxel resolution directly trades off memory/computational cost against the fineness of geometric detail preserved — a common practical constraint in real-time robotics point cloud processing pipelines

### Time-Series and Sequential Feature Engineering

Robotics sensor streams are frequently temporal, requiring features that capture patterns across a time window rather than a single instantaneous reading.

**Windowed statistical features:**

$$\bar{x}_{window} = \frac{1}{w}\sum_{i=t-w+1}^{t} x_i, \qquad \sigma_{window} = \sqrt{\frac{1}{w}\sum_{i=t-w+1}^{t}(x_i - \bar{x}_{window})^2}$$

**Frequency-domain features:** applying a Fourier transform to a windowed signal and extracting spectral energy in specific frequency bands is common for vibration-based fault detection, where fault signatures often manifest as energy concentrated at characteristic frequencies (e.g., bearing defect frequencies related to rotation speed).

**Key Points**

- Window size selection directly trades off responsiveness (shorter windows react faster to genuine changes) against noise robustness (longer windows average out transient noise) — this is analogous to, though mechanistically distinct from, the bias-variance tradeoff in model complexity selection
- Frequency-domain features are particularly valuable for periodic or quasi-periodic robotics signals (motor vibration, gait cycles, wheel rotation) where the time-domain signal alone poorly separates normal operation from fault conditions that manifest primarily as shifts in frequency content rather than raw amplitude

### Feature Selection

Distinct from feature *construction*, feature selection identifies which already-available features are actually useful, discarding irrelevant or redundant ones.

| Method | Approach |
| --- | --- |
| Filter methods | Rank features by a statistic (correlation with target, mutual information) independent of any specific model |
| Wrapper methods | Evaluate feature subsets by actually training and validating a model on each candidate subset |
| Embedded methods | Feature selection occurs as part of model training itself (e.g., L1 regularization's sparsity, tree-based feature importance) |

**Key Points**

- Filter methods are computationally cheap and model-agnostic but ignore feature interactions (a feature that is uninformative alone but highly informative in combination with another would be discarded by many filter methods); wrapper methods directly account for the actual downstream model's behavior but are computationally expensive, since they require training a model for each candidate feature subset considered
- Reducing feature count via selection provides benefits beyond mitigating the curse of dimensionality: fewer features generally mean faster inference (relevant for real-time robotics control loops), reduced sensor/computation requirements (potentially allowing a cheaper sensor suite), and improved model interpretability

### Common Pitfalls

- **Computing feature engineering statistics (scaling parameters, imputation values) on the full dataset before train/test splitting:** as with model evaluation generally, this leaks test-set information into feature preprocessing, producing an overoptimistic performance estimate not representative of genuine deployment conditions
- **Ignoring that missingness itself can be informative in robotics sensor data:** naive imputation that treats all missing values as simply "unknown, fill with the mean" discards a potentially meaningful signal when the pattern of missingness correlates with an underlying physical cause (sensor occlusion, environmental interference)
- **Applying image-domain feature engineering intuitions directly to point clouds:** since point clouds lack a fixed grid structure and are permutation-invariant, directly porting 2D CNN-style feature extraction without accounting for these structural differences produces representations that are not actually invariant to arbitrary point ordering, a correctness issue rather than merely a performance one
- **Over-engineering features when sufficient data and compute are available for representation learning:** extensive hand-engineered feature pipelines can sometimes underperform a well-trained deep model that learns superior task-specific features directly from raw data — the appropriate balance between hand-engineering and learned representations depends on available training data volume, computational budget, and deployment constraints, rather than defaulting universally to one approach

**Related Topics**

- Convolutional neural networks for robotics perception
- Point cloud processing and 3D deep learning architectures
- Dimensionality reduction techniques (PCA, autoencoders)
- Sensor fusion architectures combining structured and visual features
- Anomaly and fault detection from time-series sensor features