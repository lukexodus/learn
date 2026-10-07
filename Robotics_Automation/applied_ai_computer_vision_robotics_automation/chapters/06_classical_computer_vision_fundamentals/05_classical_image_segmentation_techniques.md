## Classical Image Segmentation Techniques


### Overview

Image segmentation partitions an image into regions corresponding to distinct objects, surfaces, or semantically meaningful areas, serving as a precursor to object recognition, measurement, and scene understanding. Classical (pre-deep-learning) segmentation methods rely on hand-crafted criteria — intensity, color, texture, or spatial proximity — rather than learned feature hierarchies, and remain relevant in robotics contexts requiring low-latency, interpretable, or training-data-free segmentation (industrial inspection with fixed lighting, embedded systems with limited compute).

### Thresholding-Based Segmentation

The simplest segmentation approach: classify each pixel by comparing intensity (or another scalar feature) against a threshold $T$:

$$g(x,y) = \begin{cases} 1 & f(x,y) > T \\ 0 & f(x,y) \le T \end{cases}$$

#### Global Thresholding: Otsu's Method

Rather than manually selecting $T$, Otsu's method automatically determines the threshold that best separates the image histogram into two classes by maximizing **between-class variance** (equivalently, minimizing within-class variance):

$$\sigma_B^2(T) = \omega_0(T)\omega_1(T)\big[\mu_0(T) - \mu_1(T)\big]^2$$

where $\omega_0, \omega_1$ are the class probabilities (fraction of pixels below/above $T$) and $\mu_0, \mu_1$ are the class means. **[Confirmed]** Otsu's method is optimal specifically for images whose histogram is well-approximated by a bimodal distribution (e.g., a distinct foreground object against a relatively uniform background); it degrades on images with more complex, multi-modal, or heavily overlapping intensity distributions, since the underlying two-class separability assumption no longer holds well.

#### Adaptive (Local) Thresholding

Global thresholding fails under non-uniform illumination (e.g., a shadow gradient across the image). Adaptive thresholding computes a separate threshold per pixel neighborhood, typically as a local mean or Gaussian-weighted local mean minus a constant offset $C$:

$$T(x,y) = \text{mean}_{\text{neighborhood}}(x,y) - C$$

**[Confirmed]** This local computation makes adaptive thresholding substantially more robust to spatially varying illumination than a single global threshold, at the cost of higher computational overhead and sensitivity to the chosen neighborhood window size — too small a window responds to noise, too large approaches global thresholding behavior.

### Region-Based Segmentation

#### Region Growing

Starts from one or more seed points and iteratively adds neighboring pixels that satisfy a similarity criterion (e.g., intensity difference below a threshold), growing the region outward:

```mermaid
flowchart TD
    A[Select seed point(s)] --> B[Examine unassigned neighboring pixels]
    B --> C{Similarity criterion satisfied? e.g., |intensity diff| < threshold}
    C -->|Yes| D[Add pixel to region, mark as visited]
    C -->|No| E[Exclude pixel from region]
    D --> F{More unvisited neighbors of region?}
    F -->|Yes| B
    F -->|No| G[Region growth complete]
```

**[Inference]** Region growing's output is highly sensitive to seed point selection and the similarity threshold; poor seed placement or overly permissive thresholds commonly cause "leaking" across weak object boundaries into adjacent regions, which is a well-known practical limitation requiring either careful manual seeding or a robust automatic seed-selection heuristic.

#### Watershed Algorithm

Treats the grayscale image as a topographic surface (pixel intensity = elevation) and simulates flooding from local minima; where floods from different minima would merge, a "watershed line" (segmentation boundary) is drawn. **[Confirmed]** Naive watershed applied directly to raw image gradients typically produces severe over-segmentation due to noise creating many spurious local minima; the standard mitigation is **marker-controlled watershed**, where flooding is seeded only from a reduced set of manually or algorithmically identified markers (e.g., local maxima of a distance transform for separating touching circular objects), constraining the number of resulting regions to the number of markers provided.

A common robotics/industrial use case: separating touching or overlapping objects (e.g., parts on a conveyor) using the distance transform of a binary mask as the watershed input, with markers placed at the distance transform's local maxima (approximate object centers).

#### Diagram: Marker-Controlled Watershed (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260">
<text x="300" y="24" font-size="16" text-anchor="middle" font-weight="bold">Marker-Controlled Watershed (svg_diagram)</text>
<ellipse cx="180" cy="140" rx="90" ry="70" fill="#B8D4E8" stroke="#4A90D9" stroke-width="2" />
<ellipse cx="330" cy="140" rx="90" ry="70" fill="#B8D4E8" stroke="#4A90D9" stroke-width="2" />
<circle cx="150" cy="140" r="6" fill="#E27D60" />
<circle cx="360" cy="140" r="6" fill="#E27D60" />
<text x="150" y="165" font-size="10" text-anchor="middle">marker 1</text>
<text x="360" y="165" font-size="10" text-anchor="middle">marker 2</text>
<line x1="255" y1="80" x2="255" y2="200" stroke="black" stroke-width="2" stroke-dasharray="5,3" />
<text x="255" y="220" font-size="11" text-anchor="middle">watershed line (separates touching objects)</text>
</svg>

### Clustering-Based Segmentation

#### K-Means Clustering

Partitions pixels into $k$ clusters based on feature similarity (typically color/intensity, optionally augmented with spatial coordinates), minimizing within-cluster variance:

$$\arg\min_{S} \sum_{i=1}^{k}\sum_{x \in S_i} \|x - \mu_i\|^2$$

iteratively assigning each pixel to its nearest cluster centroid and recomputing centroids until convergence. **[Confirmed]** K-means requires the number of clusters $k$ to be specified in advance and is sensitive to centroid initialization, converging to different local optima depending on starting conditions — a limitation commonly addressed with multiple random restarts (k-means++) or domain-informed choice of $k$.

#### Mean Shift

A mode-seeking clustering algorithm that does not require specifying the number of clusters in advance; instead, it iteratively shifts each point toward the local density maximum (mode) of the feature distribution within a bandwidth-defined kernel window, and points converging to the same mode form a cluster. **[Confirmed]** Mean shift's main practical trade-off relative to k-means is that it automatically determines cluster count from the data's density structure, at substantially higher computational cost, since each point's mode-seeking trajectory requires iterative kernel density estimation rather than a fixed small set of centroid updates.

### Graph-Based Segmentation

#### Graph Cuts / GrabCut

Formulates segmentation as an energy minimization over a graph where pixels are nodes, edges encode similarity between neighboring pixels (and to "source"/"sink" terminal nodes representing foreground/background), and the minimum cut of the graph yields the optimal foreground/background partition:

$$E(L) = \sum_p D_p(L_p) + \sum_{(p,q) \in \mathcal{N}} V_{p,q}(L_p, L_q)$$

where $D_p$ is the data cost (how well pixel $p$ fits foreground/background color models) and $V_{p,q}$ is the smoothness cost penalizing label discontinuities between similar neighboring pixels. **[Confirmed]** GrabCut, an interactive extension of graph cuts, iteratively refines foreground/background color models (typically Gaussian Mixture Models) using a user-provided bounding box or scribbles as initialization, alternating between updating the color models and re-solving the min-cut/max-flow graph problem — this iterative refinement is the specific contribution distinguishing GrabCut from a single-pass graph cut.

#### Superpixel Segmentation (SLIC)

Rather than a final semantic segmentation, superpixel algorithms over-segment the image into small, perceptually coherent regions that respect local boundaries, serving as a preprocessing step for more complex downstream segmentation or as a computational simplification (working with hundreds of superpixels instead of millions of pixels). SLIC (Simple Linear Iterative Clustering) applies k-means-style clustering in a combined color-spatial feature space $(L, a, b, x, y)$ (typically in CIELAB), with cluster search restricted to a local spatial neighborhood for efficiency. **[Confirmed]** SLIC's local search restriction (rather than searching the entire image for nearest cluster centers as in standard k-means) is the specific design choice that gives it its computational efficiency, at $O(N)$ complexity relative to the number of pixels, and its results are documented as adhering well to image boundaries compared to earlier superpixel methods.

### Segmentation Method Selection

```mermaid
flowchart TD
    A[Segmentation Task] --> B{Bimodal intensity, uniform lighting?}
    B -->|Yes| C[Global thresholding / Otsu]
    B -->|No, uneven illumination| D[Adaptive thresholding]
    A --> E{Touching/overlapping objects to separate?}
    E -->|Yes| F[Marker-controlled Watershed]
    A --> G{Color/texture-based region grouping, cluster count known?}
    G -->|Yes| H[K-Means clustering]
    G -->|No, unknown cluster count| I[Mean Shift]
    A --> J{Interactive foreground extraction with user input?}
    J -->|Yes| K[GrabCut / Graph Cuts]
    A --> L{Need efficient over-segmentation as preprocessing?}
    L -->|Yes| M[SLIC Superpixels]
```

### Practical Considerations for Robotics Applications

- **Fixed-illumination industrial settings** (controlled lighting on an inspection line) often favor simple, fast, and predictable thresholding or watershed pipelines over deep learning, since the operating conditions are stable enough that hand-tuned classical methods achieve reliable performance without training data collection or GPU inference cost.
- **Real-time constraints on embedded robotics platforms** favor lower-complexity methods (thresholding, watershed, K-means with capped iterations) over graph-cut-based methods, since min-cut/max-flow solvers, while polynomial-time, carry higher constant-factor computational cost than direct pixel classification.
- **[Inference]** Classical segmentation methods generally lack semantic understanding — they group pixels by low-level similarity (intensity, color, texture) rather than object identity, so two visually similar but semantically distinct regions (e.g., a shadow and a dark object) are not reliably distinguished without additional cues, which is a key motivation for learned semantic/instance segmentation (e.g., Mask R-CNN, U-Net) in tasks requiring true object-level understanding rather than low-level region grouping.

**Related Topics**

- Learned semantic and instance segmentation (U-Net, Mask R-CNN)
- Distance transforms and morphological preprocessing
- Gaussian Mixture Models for color-based foreground/background modeling
- Graph-based min-cut/max-flow algorithms
- Superpixel-based feature aggregation for downstream classification
- Active contours and level-set segmentation methods