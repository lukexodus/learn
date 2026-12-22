## Point Cloud Processing with PCL and Open3D


A point cloud is an unordered (or image-ordered) set of 3D samples of a surface, produced by LiDAR, RGB-D cameras, stereo rigs, or photogrammetry. PCL (Point Cloud Library, C++) and Open3D (C++ and Python) are the two most widely used open-source libraries for turning raw point clouds into robot-usable information: filtered clouds, ground and object segments, bounding boxes, surface normals, and rigid transforms between scans.

### Scope and Role in Robotic Perception

**Key Points**

- Typical robotics uses: obstacle detection from LiDAR, bin picking and depalletizing from RGB-D cameras, scan-to-map localization, workpiece pose estimation, mobile-robot terrain analysis, and 3D inspection.
- A point cloud is a set $P = \{p_i\}_{i=1}^{N}$ with $p_i \in \mathbb{R}^3$, optionally carrying per-point attributes (intensity, RGB color, normal, ring index, timestamp).
- Clouds are either **unorganized** (a flat list, `height == 1` in PCL) or **organized** (a 2D grid matching the sensor image, enabling fast neighbor lookup via pixel adjacency).
- Almost every pipeline follows the same order: acquire, transform to a common frame, crop, downsample, remove outliers, segment, estimate features or poses, publish.
- Memory and bandwidth scale linearly with point count: $M = N \cdot s_{pt}$, where $s_{pt}$ is bytes per point. One million points at 16 bytes each is 16 MB per frame, or 160 MB/s at 10 Hz, which is why early cropping and downsampling matter.
- A rigid transform maps points between coordinate frames: $p' = Rp + t$, with $R \in SO(3)$ and $t \in \mathbb{R}^3$, or equivalently a $4\times4$ homogeneous matrix $T \in SE(3)$.
- RGB-D back-projection from a depth pixel $(u, v)$ with depth $Z$ and intrinsics $(f_x, f_y, c_x, c_y)$:

$$X = \frac{(u - c_x)\,Z}{f_x}, \qquad Y = \frac{(v - c_y)\,Z}{f_y}$$

### Choosing Between PCL and Open3D

| Aspect | PCL | Open3D |
| --- | --- | --- |
| Primary language | C++ (templates) | Python and C++ |
| Core type | `pcl::PointCloud<PointT>` (e.g., `PointXYZ`, `PointXYZI`, `PointXYZRGB`) | `open3d.geometry.PointCloud` (legacy) and `open3d.t.geometry.PointCloud` (tensor API) |
| Numeric precision | Typically `float32` | Legacy API `float64`; tensor API selectable dtype |
| ROS integration | Mature (`pcl_conversions`, `pcl_ros`) | Via NumPy conversion of `PointCloud2` |
| Registration | ICP, GICP, NDT, FPFH + sample consensus | ICP (point-to-point, point-to-plane, GICP in newer releases), RANSAC + FPFH, Fast Global Registration, colored ICP |
| Segmentation | Rich: `SACSegmentation`, Euclidean/region-growing clustering, supervoxels | RANSAC plane, DBSCAN clustering |
| GPU | CUDA modules have historically been limited and their status varies by release [Unverified: check the target release] | Tensor API supports CUDA in CUDA-enabled builds; availability depends on platform and version |
| Visualization | `PCLVisualizer`, `CloudViewer` | `draw_geometries`, `O3DVisualizer`, offscreen rendering |
| Typical role | Production C++ nodes, real-time pipelines | Rapid prototyping, offline analysis, Python tooling, tests |

Practical guidance: many teams run PCL inside C++ ROS nodes with tight latency budgets and use Open3D for experimentation, dataset tooling, and Python-side services. Community Python bindings for PCL vary in maintenance status; verify before depending on them. Interoperation is straightforward through NumPy arrays or PCD/PLY files.

### Installation and Project Setup

**PCL (Ubuntu example)**

```bash
sudo apt install libpcl-dev pcl-tools          # system package; version depends on the distribution
```

```cmake
cmake_minimum_required(VERSION 3.10)
project(cloud_pipeline)
set(CMAKE_CXX_STANDARD 17)

find_package(PCL REQUIRED COMPONENTS common io filters segmentation search kdtree sample_consensus)

add_executable(cloud_pipeline src/main.cpp)
target_include_directories(cloud_pipeline PRIVATE ${PCL_INCLUDE_DIRS})
target_compile_definitions(cloud_pipeline PRIVATE ${PCL_DEFINITIONS})
target_link_libraries(cloud_pipeline PRIVATE ${PCL_LIBRARIES})
```

**Open3D**

```bash
pip install open3d                              # wheel availability depends on Python version and platform
python -c "import open3d as o3d; print(o3d.__version__)"
```

Interactive windows require a display; headless servers typically need an offscreen-rendering-capable build or configuration, whose details vary by version and graphics driver. Keep all algorithmic code independent of visualization so it can run in CI.

### Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" role="img">
<title>Point Cloud Pipeline Stages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" fill="#f8fafc" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Point Cloud Pipeline Stages (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Acquire</text>
<text x="75" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">PointCloud2 / depth</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Prepare</text>
<text x="225" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">TF / crop / NaN</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Reduce</text>
<text x="375" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">voxel / outliers</text>
<rect x="465" y="60" width="120" height="70" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="525" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Segment</text>
<text x="525" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">RANSAC / DBSCAN</text>
<rect x="615" y="60" width="120" height="70" rx="8" fill="#ffedd5" stroke="#c2410c" />
<text x="675" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Estimate</text>
<text x="675" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">ICP / OBB</text>
<rect x="765" y="60" width="120" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="825" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Publish</text>
<text x="825" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">ROS 2 / markers</text>
<line x1="135" y1="95" x2="163" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#pcarrow)" />
<line x1="285" y1="95" x2="313" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#pcarrow)" />
<line x1="435" y1="95" x2="463" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#pcarrow)" />
<line x1="585" y1="95" x2="613" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#pcarrow)" />
<line x1="735" y1="95" x2="763" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#pcarrow)" />
<rect x="15" y="160" width="870" height="60" rx="8" fill="#f1f5f9" stroke="#64748b" stroke-dasharray="6 4" />
<text x="450" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Cross-cutting concerns</text>
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">timestamps • frame IDs • per-stage timing • parameters • synthetic-cloud tests • rosbag replay</text>
</svg>

```mermaid
flowchart TD
    A["Receive cloud message"] --> B{"Cloud empty or too small?"}
    B -- "Yes" --> C["Log warning, publish empty result"]
    B -- "No" --> D["Remove NaN and non-finite points"]
    D --> E["Transform to target frame via TF"]
    E --> F["Crop to region of interest"]
    F --> G["Voxel downsample"]
    G --> H["Remove statistical outliers"]
    H --> I["RANSAC plane fit: ground or table"]
    I --> J{"Plane inlier ratio acceptable?"}
    J -- "No" --> K["Flag degraded ground estimate"]
    J -- "Yes" --> L["Remove plane inliers"]
    K --> L
    L --> M["Cluster remaining points"]
    M --> N["Compute centroid and oriented box per cluster"]
    N --> O["Publish detections with original timestamp"]
```

### Data Structures and I/O

#### PCL

`pcl::PointCloud<PointT>` stores points in a contiguous vector with metadata: `width`, `height` (1 for unorganized clouds), `is_dense` (false if NaN or infinite points may be present), and `header` (frame ID and timestamp). Common point types: `PointXYZ`, `PointXYZI`, `PointXYZRGB`, `Normal`, `PointNormal`, `PointXYZRGBNormal`.

```cpp
#include <pcl/point_cloud.h>
#include <pcl/point_types.h>
#include <pcl/io/pcd_io.h>
#include <pcl/filters/filter.h>

pcl::PointCloud<pcl::PointXYZ>::Ptr cloud(new pcl::PointCloud<pcl::PointXYZ>);
if (pcl::io::loadPCDFile<pcl::PointXYZ>("scan.pcd", *cloud) < 0) {
    PCL_ERROR("Could not read scan.pcd\n");
    return 1;
}

std::vector<int> kept;                          // type may be pcl::Indices in newer releases
pcl::removeNaNFromPointCloud(*cloud, *cloud, kept);   // organized clouds from depth cameras contain NaNs
pcl::io::savePCDFileBinary("clean.pcd", *cloud);
```

#### Open3D

```python
import numpy as np
import open3d as o3d

pcd = o3d.io.read_point_cloud("scan.pcd")       # supports pcd, ply, xyz, xyzn, xyzrgb, pts
print(pcd)                                      # prints point count

pts = np.asarray(pcd.points)                    # (N, 3) float64; generally a view of internal memory
pcd2 = o3d.geometry.PointCloud()
pcd2.points = o3d.utility.Vector3dVector(pts)   # assignment requires Vector3dVector
pcd2.colors = o3d.utility.Vector3dVector(np.random.rand(len(pts), 3))   # RGB in [0, 1]

pcd = pcd.remove_non_finite_points()            # drop NaN / inf
o3d.io.write_point_cloud("clean.pcd", pcd)
```

The **tensor API** stores attributes as tensors with a selectable dtype and device, enabling GPU execution in CUDA-enabled builds:

```python
import open3d.core as o3c

dev = o3c.Device("CPU:0")                       # "CUDA:0" if available in this build
tpcd = o3d.t.geometry.PointCloud(dev)
tpcd.point.positions = o3c.Tensor(pts.astype(np.float32), device=dev)
down = tpcd.voxel_down_sample(voxel_size=0.02)
```

#### ROS 2 Message Conversion

`sensor_msgs/msg/PointCloud2` stores a packed byte buffer plus a field description. In C++, `pcl::fromROSMsg(*msg, *cloud)` and `pcl::toROSMsg(cloud, msg)` convert to and from PCL. In Python, `sensor_msgs_py.point_cloud2.read_points` returns a structured NumPy array in recent distributions (older distributions return a generator, so behavior is version-dependent).

```python
import numpy as np
from numpy.lib import recfunctions as rfn
from sensor_msgs_py import point_cloud2


def msg_to_xyz(msg):
    arr = point_cloud2.read_points(msg, field_names=("x", "y", "z"), skip_nans=True)
    if getattr(arr, "dtype", None) is not None and arr.dtype.names:
        return rfn.structured_to_unstructured(arr).astype(np.float64)
    return np.asarray(list(arr), dtype=np.float64).reshape(-1, 3)
```

### Coordinate Frames and Transforms

**TF2 refresher**: TF2 is the ROS library that maintains a time-indexed tree of coordinate-frame transforms, allowing a lookup of the transform between any two frames at a given timestamp.

Points should be transformed into one consistent frame (for example `base_link` or `map`) before fusion, cropping, or segmentation. Always use the transform valid at the cloud's acquisition time rather than the latest transform. For a spinning LiDAR, points within one sweep are captured at different times; motion compensation (deskewing) may be needed when the platform moves quickly.

```cpp
#include <pcl/common/transforms.h>

Eigen::Matrix4f T = Eigen::Matrix4f::Identity();
T.block<3,3>(0,0) = Eigen::AngleAxisf(M_PI / 6, Eigen::Vector3f::UnitZ()).toRotationMatrix();
T.block<3,1>(0,3) = Eigen::Vector3f(0.10f, 0.0f, 0.25f);

pcl::PointCloud<pcl::PointXYZ> out;
pcl::transformPointCloud(*cloud, out, T);
```

```python
theta = np.radians(30.0)
T = np.eye(4)
T[:3, :3] = [[np.cos(theta), -np.sin(theta), 0],
             [np.sin(theta),  np.cos(theta), 0],
             [0, 0, 1]]
T[:3, 3] = [0.10, 0.0, 0.25]
pcd.transform(T)                                # in place; returns the same object
```

### Cropping and Downsampling

#### Region-of-Interest Cropping

Cropping first is the cheapest way to reduce the cost of all later stages.

```cpp
#include <pcl/filters/passthrough.h>
#include <pcl/filters/crop_box.h>

pcl::PassThrough<pcl::PointXYZ> pass;
pass.setInputCloud(cloud);
pass.setFilterFieldName("z");
pass.setFilterLimits(-0.2, 1.5);
pass.filter(*cloud);

pcl::CropBox<pcl::PointXYZ> box;
box.setInputCloud(cloud);
box.setMin(Eigen::Vector4f(0.0f, -1.0f, -0.2f, 1.0f));
box.setMax(Eigen::Vector4f(2.0f,  1.0f,  1.5f, 1.0f));
box.filter(*cloud);
```

```python
roi = o3d.geometry.AxisAlignedBoundingBox(min_bound=np.array([0.0, -1.0, -0.2]),
                                          max_bound=np.array([2.0,  1.0,  1.5]))
pcd = pcd.crop(roi)
```

#### Voxel Grid Downsampling

The space is divided into cubic voxels of edge length $v$; all points in a voxel are replaced by their centroid. This yields a roughly uniform density and a predictable point count.

```cpp
#include <pcl/filters/voxel_grid.h>

pcl::VoxelGrid<pcl::PointXYZ> vg;
vg.setInputCloud(cloud);
vg.setLeafSize(0.02f, 0.02f, 0.02f);
pcl::PointCloud<pcl::PointXYZ>::Ptr down(new pcl::PointCloud<pcl::PointXYZ>);
vg.filter(*down);
```

```python
down = pcd.voxel_down_sample(voxel_size=0.02)
```

PCL's `VoxelGrid` reports an error and returns an empty cloud when the leaf size is so small relative to the cloud extent that voxel indices would overflow; crop first or increase the leaf size. The voxel size trades detail against speed: it must be smaller than the smallest feature that needs to be resolved.

#### Statistical Outlier Removal

For each point, compute the mean distance $\bar d_i$ to its $k$ nearest neighbors. With the global mean $\mu_d$ and standard deviation $\sigma_d$ of those values, a point is rejected when:

$$\bar d_i > \mu_d + \alpha\,\sigma_d$$

```cpp
#include <pcl/filters/statistical_outlier_removal.h>

pcl::StatisticalOutlierRemoval<pcl::PointXYZ> sor;
sor.setInputCloud(down);
sor.setMeanK(20);
sor.setStddevMulThresh(2.0);
pcl::PointCloud<pcl::PointXYZ>::Ptr clean(new pcl::PointCloud<pcl::PointXYZ>);
sor.filter(*clean);
```

```python
clean, kept_idx = down.remove_statistical_outlier(nb_neighbors=20, std_ratio=2.0)
clean2, kept_idx2 = down.remove_radius_outlier(nb_points=8, radius=0.05)
```

Radius outlier removal instead requires a minimum number of neighbors within a fixed radius. Both filters assume reasonably uniform density; apply them after voxel downsampling so that the natural density falloff of LiDAR with range does not cause distant true points to be rejected.

### Spatial Search Structures

Neighbor queries underlie normals, outlier filters, clustering, and ICP. A KD-tree partitions space by axis-aligned splits and answers k-nearest-neighbor and radius queries in roughly $O(\log N)$ time per query on average, with $O(N\log N)$ build time. Organized clouds can instead use pixel adjacency, and octrees suit hierarchical or dynamic occupancy queries.

```python
tree = o3d.geometry.KDTreeFlann(pcd)
query = pcd.points[0]
k, idx, dist2 = tree.search_knn_vector_3d(query, 10)             # dist2 are squared distances
n, idx_r, dist2_r = tree.search_radius_vector_3d(query, 0.05)
```

```cpp
#include <pcl/kdtree/kdtree_flann.h>

pcl::KdTreeFLANN<pcl::PointXYZ> kdtree;
kdtree.setInputCloud(cloud);
std::vector<int> idx(10);
std::vector<float> sqr_dist(10);
kdtree.nearestKSearch(cloud->points[0], 10, idx, sqr_dist);
kdtree.radiusSearch(cloud->points[0], 0.05, idx, sqr_dist);
```

### Normal Estimation

For each point, the normal is estimated from its neighborhood. With neighbors $p_j$ and centroid $\bar p$, the covariance matrix is:

$$C = \frac{1}{k}\sum_{j=1}^{k}(p_j - \bar p)(p_j - \bar p)^{T}$$

The eigenvector of $C$ with the smallest eigenvalue is the surface normal estimate. The **surface variation** (a curvature proxy) is $\lambda_0 / (\lambda_0 + \lambda_1 + \lambda_2)$ with $\lambda_0 \le \lambda_1 \le \lambda_2$. The sign of the eigenvector is ambiguous, so normals are oriented toward the sensor viewpoint $v$: flip $n$ when $n \cdot (v - p) < 0$.

```cpp
#include <pcl/features/normal_3d_omp.h>
#include <pcl/search/kdtree.h>

pcl::NormalEstimationOMP<pcl::PointXYZ, pcl::Normal> ne;
ne.setInputCloud(clean);
pcl::search::KdTree<pcl::PointXYZ>::Ptr tree(new pcl::search::KdTree<pcl::PointXYZ>);
ne.setSearchMethod(tree);
ne.setRadiusSearch(0.05);
ne.setViewPoint(0.0f, 0.0f, 0.0f);                 // sensor origin in this cloud's frame
pcl::PointCloud<pcl::Normal>::Ptr normals(new pcl::PointCloud<pcl::Normal>);
ne.compute(*normals);
```

```python
clean.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=0.05, max_nn=30))
clean.orient_normals_towards_camera_location(camera_location=np.array([0.0, 0.0, 0.0]))
normals = np.asarray(clean.normals)
```

The search radius must be large enough to include a stable neighborhood but small enough not to smooth across edges; choose it as a small multiple of the point spacing after downsampling. Normals are required by point-to-plane ICP, FPFH features, and surface reconstruction.

### Segmentation

#### RANSAC Plane Fitting

**RANSAC refresher**: Random Sample Consensus repeatedly fits a model to a random minimal sample and keeps the model supported by the most inliers, making the fit robust to outliers.

A plane is $ax + by + cz + d = 0$, and the distance from a point to the plane is:

$$\text{dist}(p) = \frac{|a x + b y + c z + d|}{\sqrt{a^2 + b^2 + c^2}}$$

With desired success probability $p_s$, inlier ratio $w$, and sample size $s$ (3 for a plane), the required number of iterations is:

$$N \ge \frac{\ln(1 - p_s)}{\ln(1 - w^{s})}$$

For $p_s = 0.99$, $w = 0.5$, and $s = 3$, this gives $N \approx 35$.

```cpp
#include <pcl/segmentation/sac_segmentation.h>
#include <pcl/filters/extract_indices.h>

pcl::ModelCoefficients::Ptr coeffs(new pcl::ModelCoefficients);
pcl::PointIndices::Ptr inliers(new pcl::PointIndices);

pcl::SACSegmentation<pcl::PointXYZ> seg;
seg.setOptimizeCoefficients(true);
seg.setModelType(pcl::SACMODEL_PLANE);
seg.setMethodType(pcl::SAC_RANSAC);
seg.setDistanceThreshold(0.01);
seg.setMaxIterations(500);
seg.setInputCloud(clean);
seg.segment(*inliers, *coeffs);

pcl::ExtractIndices<pcl::PointXYZ> extract;
extract.setInputCloud(clean);
extract.setIndices(inliers);
extract.setNegative(true);                          // keep everything except the plane
pcl::PointCloud<pcl::PointXYZ>::Ptr objects(new pcl::PointCloud<pcl::PointXYZ>);
extract.filter(*objects);
```

```python
plane_model, inlier_idx = clean.segment_plane(distance_threshold=0.01, ransac_n=3, num_iterations=500)
a, b, c, d = plane_model
objects = clean.select_by_index(inlier_idx, invert=True)
inlier_ratio = len(inlier_idx) / len(clean.points)
```

Other `SACMODEL_*` types in PCL include line, sphere, cylinder, and circle models. A single plane suits a flat table or floor; sloped or uneven outdoor ground generally needs piecewise or zone-based ground segmentation methods from the literature.

#### Euclidean Clustering and DBSCAN

**DBSCAN refresher**: Density-Based Spatial Clustering of Applications with Noise groups points that have at least `min_points` neighbors within radius `eps` and marks isolated points as noise (label $-1$ in Open3D).

PCL's Euclidean cluster extraction grows clusters by connecting points closer than a distance tolerance, using a KD-tree for neighbor lookup.

```cpp
#include <pcl/segmentation/extract_clusters.h>
#include <pcl/common/centroid.h>

pcl::search::KdTree<pcl::PointXYZ>::Ptr tree(new pcl::search::KdTree<pcl::PointXYZ>);
tree->setInputCloud(objects);

std::vector<pcl::PointIndices> clusters;
pcl::EuclideanClusterExtraction<pcl::PointXYZ> ec;
ec.setClusterTolerance(0.04);
ec.setMinClusterSize(15);
ec.setMaxClusterSize(25000);
ec.setSearchMethod(tree);
ec.setInputCloud(objects);
ec.extract(clusters);

for (size_t i = 0; i < clusters.size(); ++i) {
    Eigen::Vector4f centroid;
    pcl::compute3DCentroid(*objects, clusters[i].indices, centroid);
}
```

```python
labels = np.asarray(objects.cluster_dbscan(eps=0.04, min_points=15, print_progress=False))
n_clusters = labels.max() + 1 if labels.size else 0
for k in range(n_clusters):
    cluster = objects.select_by_index(np.where(labels == k)[0])
    obb = cluster.get_oriented_bounding_box()
    print(k, len(cluster.points), obb.center, obb.extent)
```

The tolerance should exceed the point spacing within an object and be smaller than the gap between distinct objects. LiDAR density decreases with range, so a single fixed tolerance can over-segment far objects; range-dependent tolerance or per-zone clustering is a common remedy.

#### Additional PCL Segmentation Tools

| Method | Idea | Typical use |
| --- | --- | --- |
| Region growing (`RegionGrowing`) | Grows regions by normal and curvature similarity | Smooth surfaces, CAD-like parts |
| Conditional Euclidean clustering | User-defined pairwise condition (color, normal, intensity) | Multi-attribute separation |
| Supervoxels (`SupervoxelClustering`) | Oversegmentation into voxel patches with adjacency graph | Preprocessing for object segmentation |
| Min-cut segmentation | Foreground/background graph cut around a seed | Interactive or seeded extraction |

### Bounding Volumes and Object Measurements

An axis-aligned bounding box (AABB) is cheap but loose for rotated objects; an oriented bounding box (OBB), typically computed from principal component analysis, fits tighter and yields an orientation estimate.

```python
aabb = cluster.get_axis_aligned_bounding_box()
obb = cluster.get_oriented_bounding_box()
R = np.asarray(obb.R)                      # columns are box axes in the cloud frame
extent = np.asarray(obb.extent)            # lengths along those axes
center = np.asarray(obb.center)
```

Fitting an OBB requires non-degenerate geometry; clusters with very few or coplanar-collinear points can fail, so enforce a minimum cluster size and handle exceptions. For top-down pick-and-place, projecting the cluster onto the table plane and fitting a 2D rotated rectangle often gives a more stable yaw than a full 3D OBB.

### Registration

**Registration** estimates the rigid transform that aligns a *source* cloud to a *target* cloud, used for scan matching, localization against a map, and model-based pose estimation.

**ICP refresher**: Iterative Closest Point alternates between (1) finding nearest-neighbor correspondences between the transformed source and the target and (2) re-estimating the rigid transform that minimizes the correspondence error, until convergence.

Point-to-point error:

$$E(T) = \sum_{i} \left\| T p_i - q_{c(i)} \right\|^2$$

Point-to-plane error, using target normals $n_{c(i)}$ (generally converges faster on planar structure):

$$E(T) = \sum_{i} \Big( (T p_i - q_{c(i)}) \cdot n_{c(i)} \Big)^2$$

For fixed correspondences, the point-to-point transform has a closed form (Kabsch/Umeyama via SVD): with centroids $\bar p, \bar q$ and cross-covariance $H = \sum_i (p_i - \bar p)(q_i - \bar q)^T = U\Sigma V^T$,

$$R = V\,\mathrm{diag}\big(1,\,1,\,\det(VU^T)\big)\,U^T, \qquad t = \bar q - R\,\bar p$$

ICP is a **local** method: it converges to the nearest local minimum, so it requires a reasonable initial guess (from odometry, a previous pose, or a global registration step). Geometrically degenerate scenes, such as long corridors or a single flat floor, leave some motion directions unconstrained and can produce drift.

#### Global Registration then ICP Refinement (Open3D)

**FPFH refresher**: Fast Point Feature Histograms are 33-dimensional descriptors that encode the distribution of angular relationships between a point's normal and those of its neighbors, enabling correspondence search between clouds without an initial pose.

```python
import numpy as np
import open3d as o3d

reg = o3d.pipelines.registration


def preprocess(pcd, voxel):
    down = pcd.voxel_down_sample(voxel)
    down.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2, max_nn=30))
    fpfh = reg.compute_fpfh_feature(
        down, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5, max_nn=100))
    return down, fpfh


def register(source, target, voxel=0.03):
    src_d, src_f = preprocess(source, voxel)
    tgt_d, tgt_f = preprocess(target, voxel)

    coarse = reg.registration_ransac_based_on_feature_matching(
        src_d, tgt_d, src_f, tgt_f, True, voxel * 1.5,
        reg.TransformationEstimationPointToPoint(False), 3,
        [reg.CorrespondenceCheckerBasedOnEdgeLength(0.9),
         reg.CorrespondenceCheckerBasedOnDistance(voxel * 1.5)],
        reg.RANSACConvergenceCriteria(100000, 0.999))

    fine = reg.registration_icp(
        src_d, tgt_d, voxel * 0.4, coarse.transformation,
        reg.TransformationEstimationPointToPlane(),
        reg.ICPConvergenceCriteria(max_iteration=50))
    return fine        # .transformation, .fitness, .inlier_rmse
```

`fitness` is the fraction of source points with a correspondence within the distance threshold, and `inlier_rmse` is the RMS error over those correspondences. Both should be checked before accepting a result.

#### ICP in PCL

```cpp
#include <pcl/registration/icp.h>

pcl::IterativeClosestPoint<pcl::PointXYZ, pcl::PointXYZ> icp;
icp.setInputSource(source);
icp.setInputTarget(target);
icp.setMaxCorrespondenceDistance(0.05);
icp.setMaximumIterations(50);
icp.setTransformationEpsilon(1e-8);
icp.setEuclideanFitnessEpsilon(1e-6);

pcl::PointCloud<pcl::PointXYZ> aligned;
icp.align(aligned, initial_guess);                   // initial_guess: Eigen::Matrix4f

if (icp.hasConverged()) {
    Eigen::Matrix4f T = icp.getFinalTransformation();
    double score = icp.getFitnessScore();            // mean squared distance of correspondences
}
```

#### Registration Method Overview

| Method | Library support | Notes |
| --- | --- | --- |
| Point-to-point ICP | PCL, Open3D | Simple, slower convergence, no normals needed |
| Point-to-plane ICP | PCL (with normals), Open3D | Faster on structured scenes; requires target normals |
| Generalized ICP (GICP) | PCL; newer Open3D releases | Models local surface covariance on both clouds |
| NDT | PCL (`NormalDistributionsTransform`) | Voxel-wise Gaussian model, no explicit correspondences, common for LiDAR localization |
| FPFH + RANSAC | PCL (`SampleConsensusInitialAlignment`), Open3D | Global initialization |
| Fast Global Registration | Open3D | Faster global alternative to RANSAC |
| Colored ICP | Open3D | Uses color to constrain sliding along surfaces |

### Keypoints, Descriptors, and Recognition

| Component | Examples | Purpose |
| --- | --- | --- |
| Keypoint detectors | ISS, Harris 3D, NARF (range images) | Select repeatable salient points |
| Local descriptors | FPFH, SHOT, PFH | Describe local geometry for matching |
| Global descriptors | VFH, CVFH, OUR-CVFH | Describe a whole segmented object for recognition and coarse pose |

A classical model-based recognition flow is: segment a cluster, compute a global descriptor, match against a database of model views, then refine the pose with ICP. Learned 3D detectors are an alternative when sufficient labeled data exists, and Open3D includes an ML extension for such models.

### Surface Reconstruction

Meshing converts a cloud into a surface, useful for collision checking, inspection, and simulation. Normals must be present and consistently oriented.

```python
mesh, densities = o3d.geometry.TriangleMesh.create_from_point_cloud_poisson(clean, depth=9)
densities = np.asarray(densities)
mesh.remove_vertices_by_mask(densities < np.quantile(densities, 0.02))   # trim low-support regions
```

Open3D also provides ball pivoting and alpha shapes. PCL provides greedy projection triangulation, marching cubes, and Poisson. Poisson reconstruction produces watertight surfaces and can invent geometry in unsampled regions, so trimming by density is a standard step.

### Depth Images to Point Clouds

```python
import numpy as np
import open3d as o3d

intrinsic = o3d.camera.PinholeCameraIntrinsic(width=640, height=480, fx=600.0, fy=600.0, cx=320.0, cy=240.0)

depth_np = np.ascontiguousarray(depth_mm.astype(np.uint16))       # millimetres from the sensor driver
color_np = np.ascontiguousarray(color_bgr[:, :, ::-1])            # OpenCV BGR -> RGB (Open3D expects RGB)

rgbd = o3d.geometry.RGBDImage.create_from_color_and_depth(
    o3d.geometry.Image(color_np), o3d.geometry.Image(depth_np),
    depth_scale=1000.0,                                           # millimetres -> metres
    depth_trunc=3.0,                                              # discard beyond 3 m
    convert_rgb_to_intensity=False)

pcd = o3d.geometry.PointCloud.create_from_rgbd_image(rgbd, intrinsic)
```

The resulting cloud is in the camera optical frame (x right, y down, z forward). Depth and color images must be registered (aligned) to the same viewpoint, which most RGB-D drivers can do on request. Arrays passed to `o3d.geometry.Image` must be C-contiguous.

### Visualization and Debugging

```python
o3d.visualization.draw_geometries([clean, obb],
                                  zoom=0.6, front=[0, -1, 0], lookat=[0, 0, 0.5], up=[0, 0, 1])
```

```cpp
#include <pcl/visualization/pcl_visualizer.h>

pcl::visualization::PCLVisualizer viewer("debug");
viewer.addPointCloud<pcl::PointXYZ>(cloud, "cloud");
viewer.setPointCloudRenderingProperties(pcl::visualization::PCL_VISUALIZER_POINT_SIZE, 2, "cloud");
viewer.addCoordinateSystem(0.2);
while (!viewer.wasStopped()) viewer.spinOnce(50);
```

On robots, prefer publishing intermediate clouds and `visualization_msgs/Marker` boxes to RViz2 over local windows, and save problematic frames as PCD files (or record a rosbag2) for offline reproduction.

### Performance Engineering

- **Order matters**: crop, then downsample, then filter outliers, then segment. Each step shrinks the input to the next, more expensive step.
- **Parallelism**: PCL offers OpenMP variants (e.g., `NormalEstimationOMP`, `FPFHEstimationOMP`). Open3D's legacy CPU operations use multithreading internally. Thread oversubscription across nodes can hurt latency; tune empirically.
- **Avoid copies**: pass `ConstPtr` or references in PCL; in Open3D, prefer `select_by_index` over rebuilding clouds from NumPy arrays inside loops.
- **Precision**: `float32` halves memory versus `float64` and is typically adequate for sensor data in meters, but accumulate long-term maps in double precision or in a local frame to avoid large-coordinate precision loss.
- **GPU**: the Open3D tensor API can offload supported operations in CUDA-enabled builds. Speedups depend on the operation and on host-device transfer cost [Unverified: benchmark on the target hardware].
- **Budgeting**: a 10 Hz sensor leaves at most 100 ms per frame for the whole pipeline; measure each stage rather than estimating.
- **PCL alignment note**: custom structs containing fixed-size Eigen members stored in standard containers may require aligned allocators on older C++ standards; this requirement is relaxed under C++17 aligned allocation.

```python
import time
from contextlib import contextmanager

stage_ms = {}


@contextmanager
def stage(name):
    t0 = time.perf_counter()
    try:
        yield
    finally:
        stage_ms[name] = (time.perf_counter() - t0) * 1000.0
```

### Software Engineering Practices

#### Design Principles

1. **Keep the algorithm core free of ROS and visualization.** A function of the form `np.ndarray -> detections` is testable offline and reusable across ROS 2 nodes, batch tools, and notebooks.
2. **Use typed, immutable configuration** (frozen dataclasses or ROS 2 parameters) for voxel size, ROI, thresholds, and clustering parameters.
3. **Preserve metadata**: copy the input header (timestamp and `frame_id`) to every output so downstream TF lookups and fusion remain correct.
4. **Handle degenerate inputs**: empty clouds, all-NaN clouds, too few points for RANSAC, no plane found, and clusters too small for an oriented box.
5. **Expose health metrics**: points in and out per stage, plane inlier ratio, cluster count, stage latencies, and registration fitness.
6. **Control randomness**: RANSAC is stochastic, so results can differ between runs. Where the API supports seeding (for example `o3d.utility.random.seed(...)` in recent Open3D releases), fix the seed in tests.
7. **Pin versions** of PCL, Eigen, Boost, Open3D, and NumPy; binary compatibility and API details vary between releases.
8. **Do not rely on a single frame for safety-critical decisions**; combine temporal filtering and sensor redundancy, and treat the perception output as an estimate with uncertainty.

#### Reusable Core Module

```python
# cloud_core.py
from dataclasses import dataclass
import numpy as np
import open3d as o3d


@dataclass(frozen=True)
class CloudConfig:
    roi_min: tuple = (0.0, -1.0, -0.2)
    roi_max: tuple = (2.0, 1.0, 1.5)
    voxel_size: float = 0.02
    stat_nb: int = 20
    stat_std: float = 2.0
    plane_dist: float = 0.01
    plane_iters: int = 500
    eps: float = 0.04
    min_points: int = 15
    min_points_after_filter: int = 100


@dataclass(frozen=True)
class ObjectCluster:
    centroid: np.ndarray
    center_obb: np.ndarray
    extent: np.ndarray
    rotation: np.ndarray
    num_points: int


def segment_objects(xyz, cfg):
    """Return (clusters, stats) for an (N, 3) array in the configured frame."""
    stats = {"input": int(len(xyz))}
    if xyz.size == 0:
        return [], stats

    xyz = xyz[np.isfinite(xyz).all(axis=1)]
    pcd = o3d.geometry.PointCloud(o3d.utility.Vector3dVector(xyz))
    pcd = pcd.crop(o3d.geometry.AxisAlignedBoundingBox(np.array(cfg.roi_min), np.array(cfg.roi_max)))
    pcd = pcd.voxel_down_sample(cfg.voxel_size)
    if len(pcd.points) < cfg.min_points_after_filter:
        stats["after_reduce"] = len(pcd.points)
        return [], stats

    pcd, _ = pcd.remove_statistical_outlier(cfg.stat_nb, cfg.stat_std)
    stats["after_reduce"] = len(pcd.points)
    if len(pcd.points) < cfg.min_points_after_filter:
        return [], stats

    _, inliers = pcd.segment_plane(cfg.plane_dist, 3, cfg.plane_iters)
    stats["plane_inlier_ratio"] = len(inliers) / len(pcd.points)
    rest = pcd.select_by_index(inliers, invert=True)
    if len(rest.points) == 0:
        return [], stats

    labels = np.asarray(rest.cluster_dbscan(eps=cfg.eps, min_points=cfg.min_points))
    pts = np.asarray(rest.points)
    clusters = []
    for k in range(labels.max() + 1 if labels.size else 0):
        sel = pts[labels == k]
        if len(sel) < 4:
            continue
        c = o3d.geometry.PointCloud(o3d.utility.Vector3dVector(sel))
        try:
            obb = c.get_oriented_bounding_box()
        except RuntimeError:                      # degenerate geometry
            continue
        clusters.append(ObjectCluster(sel.mean(axis=0), np.asarray(obb.center),
                                      np.asarray(obb.extent), np.asarray(obb.R), len(sel)))
    stats["clusters"] = len(clusters)
    return clusters, stats
```

#### ROS 2 Node

```python
import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import PointCloud2
from visualization_msgs.msg import Marker, MarkerArray

from cloud_core import CloudConfig, segment_objects
from cloud_io import msg_to_xyz          # the conversion helper shown earlier


class ObjectSegmenterNode(Node):
    def __init__(self):
        super().__init__("object_segmenter")
        self.declare_parameter("voxel_size", 0.02)
        self.declare_parameter("eps", 0.04)
        self.sub = self.create_subscription(PointCloud2, "points", self.on_cloud, qos_profile_sensor_data)
        self.pub = self.create_publisher(MarkerArray, "object_boxes", 1)

    def on_cloud(self, msg: PointCloud2):
        cfg = CloudConfig(voxel_size=self.get_parameter("voxel_size").value,
                          eps=self.get_parameter("eps").value)
        try:
            clusters, stats = segment_objects(msg_to_xyz(msg), cfg)
        except Exception as exc:                  # a bad frame must not kill the node
            self.get_logger().error(f"processing failed: {exc}")
            return

        markers = MarkerArray()
        for i, c in enumerate(clusters):
            m = Marker()
            m.header = msg.header                 # preserve timestamp and frame_id
            m.ns, m.id, m.type = "objects", i, Marker.CUBE
            m.pose.position.x, m.pose.position.y, m.pose.position.z = map(float, c.center_obb)
            m.pose.orientation.w = 1.0            # box rotation omitted for brevity
            m.scale.x, m.scale.y, m.scale.z = map(float, c.extent)
            m.color.r, m.color.g, m.color.b, m.color.a = 0.1, 0.8, 0.2, 0.5
            markers.markers.append(m)
        self.pub.publish(markers)
        self.get_logger().debug(str(stats))


def main():
    rclpy.init()
    node = ObjectSegmenterNode()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

The input cloud is assumed to be in the frame in which the ROI and ground-plane assumptions were configured. When the sensor frame differs, transform the cloud first using TF2.

#### Testing Strategy

- **Synthetic scenes**: generate a plane plus boxes with known geometry and add noise, so expected plane normals, cluster counts, and centroids are analytically known.
- **Registration tests**: apply a known transform and check rotation error $\theta = \arccos\!\big((\operatorname{tr}(R_{gt}^{T}R_{est}) - 1)/2\big)$ and translation error against tolerances.
- **Recorded data**: keep short rosbag2 or PCD sequences from the real cell, covering lighting or weather extremes, reflective surfaces, and sensor dropouts, with expected-output tolerances.
- **CI**: run headless, pin library versions, and avoid any test that opens a window.

```python
# test_cloud_core.py
import numpy as np
import open3d as o3d
from cloud_core import CloudConfig, segment_objects


def make_scene(seed=0):
    rng = np.random.default_rng(seed)
    xy = rng.uniform(-1.0, 1.0, (20000, 2))
    plane = np.column_stack([xy + 0.5, rng.normal(0.0, 0.003, 20000)])
    box = rng.uniform([0.2, 0.2, 0.05], [0.5, 0.5, 0.35], (3000, 3))
    return np.vstack([plane, box])


def rot_err_deg(R_gt, R_est):
    c = (np.trace(R_gt.T @ R_est) - 1.0) / 2.0
    return np.degrees(np.arccos(np.clip(c, -1.0, 1.0)))


def test_single_object_found_above_plane():
    cfg = CloudConfig(roi_min=(-1.0, -1.0, -0.2), roi_max=(2.0, 2.0, 1.0), voxel_size=0.02)
    clusters, stats = segment_objects(make_scene(), cfg)
    assert len(clusters) == 1
    np.testing.assert_allclose(clusters[0].centroid, [0.35, 0.35, 0.20], atol=0.05)


def test_empty_cloud_is_handled():
    clusters, _ = segment_objects(np.empty((0, 3)), CloudConfig())
    assert clusters == []


def test_icp_recovers_small_transform():
    pts = make_scene()
    th = np.radians(3.0)
    R = np.array([[np.cos(th), -np.sin(th), 0], [np.sin(th), np.cos(th), 0], [0, 0, 1]])
    t = np.array([0.02, -0.01, 0.0])
    src = o3d.geometry.PointCloud(o3d.utility.Vector3dVector(pts))
    tgt = o3d.geometry.PointCloud(o3d.utility.Vector3dVector(pts @ R.T + t))
    res = o3d.pipelines.registration.registration_icp(
        src, tgt, 0.1, np.eye(4),
        o3d.pipelines.registration.TransformationEstimationPointToPoint())
    assert rot_err_deg(R, res.transformation[:3, :3]) < 1.0       # tolerances may need tuning per scene
```

The test tolerances are illustrative; scene geometry, noise, and library version affect convergence, so tune them against your own data.

### Complete Example: C++ Object Segmentation with PCL

**Example**

```cpp
// src/main.cpp
#include <iostream>
#include <pcl/io/pcd_io.h>
#include <pcl/point_types.h>
#include <pcl/filters/voxel_grid.h>
#include <pcl/filters/statistical_outlier_removal.h>
#include <pcl/filters/extract_indices.h>
#include <pcl/segmentation/sac_segmentation.h>
#include <pcl/segmentation/extract_clusters.h>
#include <pcl/search/kdtree.h>
#include <pcl/common/centroid.h>

using PointT = pcl::PointXYZ;
using Cloud = pcl::PointCloud<PointT>;

int main(int argc, char** argv) {
    if (argc < 2) { std::cerr << "usage: cloud_pipeline scan.pcd\n"; return 1; }

    Cloud::Ptr cloud(new Cloud);
    if (pcl::io::loadPCDFile<PointT>(argv[1], *cloud) < 0) {
        std::cerr << "cannot read " << argv[1] << "\n";
        return 1;
    }

    // 1. Downsample
    Cloud::Ptr down(new Cloud);
    pcl::VoxelGrid<PointT> vg;
    vg.setInputCloud(cloud);
    vg.setLeafSize(0.02f, 0.02f, 0.02f);
    vg.filter(*down);

    // 2. Remove outliers
    Cloud::Ptr clean(new Cloud);
    pcl::StatisticalOutlierRemoval<PointT> sor;
    sor.setInputCloud(down);
    sor.setMeanK(20);
    sor.setStddevMulThresh(2.0);
    sor.filter(*clean);

    // 3. Fit and remove the dominant plane
    pcl::ModelCoefficients::Ptr coeffs(new pcl::ModelCoefficients);
    pcl::PointIndices::Ptr inliers(new pcl::PointIndices);
    pcl::SACSegmentation<PointT> seg;
    seg.setOptimizeCoefficients(true);
    seg.setModelType(pcl::SACMODEL_PLANE);
    seg.setMethodType(pcl::SAC_RANSAC);
    seg.setDistanceThreshold(0.01);
    seg.setMaxIterations(500);
    seg.setInputCloud(clean);
    seg.segment(*inliers, *coeffs);
    if (inliers->indices.empty()) { std::cerr << "no plane found\n"; return 2; }

    Cloud::Ptr objects(new Cloud);
    pcl::ExtractIndices<PointT> extract;
    extract.setInputCloud(clean);
    extract.setIndices(inliers);
    extract.setNegative(true);
    extract.filter(*objects);

    // 4. Cluster
    pcl::search::KdTree<PointT>::Ptr tree(new pcl::search::KdTree<PointT>);
    tree->setInputCloud(objects);
    std::vector<pcl::PointIndices> clusters;
    pcl::EuclideanClusterExtraction<PointT> ec;
    ec.setClusterTolerance(0.04);
    ec.setMinClusterSize(15);
    ec.setMaxClusterSize(25000);
    ec.setSearchMethod(tree);
    ec.setInputCloud(objects);
    ec.extract(clusters);

    // 5. Report
    std::cout << "plane: " << coeffs->values[0] << "x + " << coeffs->values[1] << "y + "
              << coeffs->values[2] << "z + " << coeffs->values[3] << " = 0\n";
    for (size_t i = 0; i < clusters.size(); ++i) {
        Eigen::Vector4f c;
        pcl::compute3DCentroid(*objects, clusters[i].indices, c);
        std::cout << "cluster " << i << ": " << clusters[i].indices.size()
                  << " points, centroid (" << c[0] << ", " << c[1] << ", " << c[2] << ")\n";
    }
    return 0;
}
```

**Output** (illustrative; values depend on the input scan, parameters, and library version)

```text
plane: 0.0012x + -0.0008y + 0.9999z + -0.0021 = 0
cluster 0: 1432 points, centroid (0.61, -0.12, 0.09)
cluster 1: 388 points, centroid (0.94, 0.27, 0.05)
```

**Conclusion**: Both libraries implement the same conceptual pipeline (reduce, remove the support surface, cluster, measure). The C++ PCL version suits low-latency nodes; the Open3D core module suits rapid iteration, scripting, and Python-based testing.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Not removing NaN points from organized clouds | Exceptions, wrong KD-tree results | `removeNaNFromPointCloud` / `remove_non_finite_points` |
| Clustering before cropping and downsampling | Latency spikes | Crop, downsample, then segment |
| Wrong coordinate frame for ROI or ground assumptions | Missed objects, wrong plane | Transform with TF2 first; log `frame_id` |
| Using the latest transform instead of the acquisition-time transform | Smeared or misplaced points when moving | TF lookup at message timestamp |
| One fixed cluster tolerance for all ranges | Over-segmentation of distant objects | Range-dependent tolerance or zoned clustering |
| Voxel size larger than the smallest feature | Features vanish | Choose voxel size from feature scale |
| ICP without an initial guess | Local-minimum convergence | Odometry guess or global registration first |
| ICP on geometrically degenerate scenes | Drift along unconstrained directions | Add constraints (other sensors, features) |
| Accepting ICP output without checking fitness and RMSE | Silent misalignment | Gate on `fitness`, `inlier_rmse`, and pose-change limits |
| Unoriented normals | Wrong point-to-plane ICP, bad meshes | Orient toward the viewpoint |
| BGR color passed to Open3D | Wrong colors | Convert to RGB |
| Non-contiguous NumPy arrays passed to `o3d.geometry.Image` | Errors or garbage | `np.ascontiguousarray` |
| Assigning NumPy arrays directly to `pcd.points` | Type error | Wrap with `o3d.utility.Vector3dVector` |
| Double-precision large-coordinate maps stored as `float32` | Precision loss far from origin | Use local frames or double precision |
| Non-seeded RANSAC in tests | Flaky tests | Seed where supported; test with tolerances |
| Opening a viewer in CI or on a robot | Hangs or failures | Keep visualization optional; publish markers |

**Related Topics**

- LiDAR Driver Integration and Motion Compensation (deskewing, timestamp handling)
- Depth Camera Calibration and Registration (RGB-D alignment, intrinsics, depth distortion)
- Scan Matching and LiDAR Odometry (ICP, NDT, GICP in localization)
- SLAM and Map Building (pose graphs, loop closure, voxel maps)
- Ground Segmentation Methods (zone-based and learned approaches)
- 3D Object Detection with Deep Learning (PointNet-style and voxel-based networks)
- Occupancy Grids, Voxel Maps, and Octrees (OctoMap, TSDF)
- Multi-Sensor Fusion (camera-LiDAR extrinsic calibration, projection)
- Object Tracking and State Estimation (Kalman filters, data association)
- Bin Picking and Grasp Planning from Point Clouds
- Real-Time Point Cloud Pipelines on GPUs and Embedded Platforms