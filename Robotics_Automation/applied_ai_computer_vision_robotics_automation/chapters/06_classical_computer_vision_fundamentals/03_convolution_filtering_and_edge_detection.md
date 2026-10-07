## Convolution, Filtering, and Edge Detection


### Overview

Convolution is the foundational operation underlying spatial image filtering: smoothing, sharpening, noise reduction, and edge detection. It is also the mathematical basis of convolutional neural network layers, making a solid grasp of classical convolution and filtering directly transferable to understanding learned feature extraction. Edge detection specifically identifies locations of rapid intensity change, which correspond to object boundaries, texture transitions, and other structurally significant image content used heavily in classical robotics vision (line following, marker detection, feature-based SLAM).

### Convolution: Mathematical Definition

For a 2D image $I$ and kernel $K$, discrete 2D convolution is defined as:

$$(I * K)(x, y) = \sum_{i}\sum_{j} I(x-i, y-j) \, K(i, j)$$

**[Confirmed]** True mathematical convolution flips the kernel both horizontally and vertically before sliding it across the image; most image processing libraries (including OpenCV's `filter2D`) actually implement **cross-correlation** by default (no kernel flip):

$$(I \star K)(x, y) = \sum_{i}\sum_{j} I(x+i, y+j) \, K(i, j)$$

For symmetric kernels (e.g., Gaussian, box blur), convolution and cross-correlation produce identical results since flipping a symmetric kernel doesn't change it. For asymmetric kernels (e.g., derivative/gradient kernels), the distinction matters and is a common source of confusion when porting classical filter definitions between references that assume true convolution and libraries that implement cross-correlation.

#### Diagram: Convolution Sliding Window Operation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 280">
<text x="325" y="24" font-size="16" text-anchor="middle" font-weight="bold">Convolution Operation (svg_diagram)</text>
<g transform="translate(20,50)">
<text x="80" y="-10" font-size="12" text-anchor="middle">Input Image</text>
<rect x="0" y="0" width="220" height="220" fill="none" stroke="black" />
<line x1="44" y1="0" x2="44" y2="220" stroke="#ccc" />
<line x1="88" y1="0" x2="88" y2="220" stroke="#ccc" />
<line x1="132" y1="0" x2="132" y2="220" stroke="#ccc" />
<line x1="176" y1="0" x2="176" y2="220" stroke="#ccc" />
<line x1="0" y1="44" x2="220" y2="44" stroke="#ccc" />
<line x1="0" y1="88" x2="220" y2="88" stroke="#ccc" />
<line x1="0" y1="132" x2="220" y2="132" stroke="#ccc" />
<line x1="0" y1="176" x2="220" y2="176" stroke="#ccc" />
<rect x="44" y="44" width="132" height="132" fill="#4A90D9" opacity="0.3" stroke="#4A90D9" stroke-width="2" />
</g>

<text x="290" y="160" font-size="20" text-anchor="middle">*</text>

<g transform="translate(320,120)">
<text x="45" y="-10" font-size="12" text-anchor="middle">Kernel</text>
<rect x="0" y="0" width="90" height="90" fill="#E27D60" opacity="0.4" stroke="black" />
<line x1="30" y1="0" x2="30" y2="90" stroke="#333" />
<line x1="60" y1="0" x2="60" y2="90" stroke="#333" />
<line x1="0" y1="30" x2="90" y2="30" stroke="#333" />
<line x1="0" y1="60" x2="90" y2="60" stroke="#333" />
</g>

<text x="470" y="160" font-size="20" text-anchor="middle">=</text>

<g transform="translate(500,50)">
<text x="55" y="-10" font-size="12" text-anchor="middle">Output</text>
<rect x="0" y="0" width="110" height="110" fill="none" stroke="black" />
<rect x="22" y="22" width="22" height="22" fill="#57A773" opacity="0.6" />
</g>
</svg>

### Kernel Properties: Size, Padding, and Stride

- **Kernel size**: larger kernels aggregate information over a wider spatial neighborhood, increasing smoothing/blur strength but also computational cost ($O(k^2)$ per pixel for a $k \times k$ kernel, naively).
- **Padding**: since a kernel centered near the image border would sample outside the image bounds, padding strategies determine border behavior — zero-padding, reflection padding, or replicate (edge-extend) padding. **[Confirmed]** Zero-padding at borders can introduce artificial dark-edge artifacts near image boundaries for filters sensitive to absolute intensity (e.g., a large blur near a bright image edge), which is why reflection or replicate padding is often preferred for filtering operations where border artifacts matter.
- **Stride**: the step size between kernel applications; stride 1 preserves the output's spatial resolution (with appropriate padding), while stride $>1$ downsamples the output — relevant in CNN convolutional layers used for spatial downsampling without a separate pooling operation.

### Common Smoothing Filters

#### Box (Mean) Filter

Uniform averaging kernel, e.g., normalized $3\times3$:

$$K_{box} = \frac{1}{9}\begin{bmatrix} 1&1&1 \\ 1&1&1 \\ 1&1&1 \end{bmatrix}$$

Fast to compute (can be implemented via integral images in $O(1)$ per pixel regardless of kernel size) but produces visible blocky artifacts and treats all neighboring pixels with equal weight regardless of distance from center.

#### Gaussian Filter

Weights decrease smoothly with distance from center, following the 2D Gaussian:

$$G(x,y) = \frac{1}{2\pi\sigma^2} e^{-\frac{x^2+y^2}{2\sigma^2}}$$

**[Confirmed]** The Gaussian kernel is separable — a 2D Gaussian convolution is mathematically equivalent to sequential 1D convolutions along rows then columns — which is a standard optimization reducing computational complexity from $O(k^2)$ to $O(2k)$ per pixel. $\sigma$ controls blur strength; kernel size is typically chosen as approximately $6\sigma$ (rounded to the nearest odd integer) to capture the effective support of the Gaussian without excessive truncation.

#### Median Filter

Non-linear filter replacing each pixel with the median of its neighborhood. **[Confirmed]** Unlike linear filters (box, Gaussian), median filtering is particularly effective against salt-and-pepper (impulse) noise because it is robust to outliers within the neighborhood window — a single extreme-value pixel does not significantly shift the median, whereas it would proportionally skew a mean-based filter.

### Edge Detection: Gradient-Based Methods

Edges correspond to local maxima in the magnitude of the image intensity gradient. The gradient is estimated via convolution with derivative approximation kernels.

#### Sobel Operator

Approximates the partial derivatives $\partial I/\partial x$ and $\partial I/\partial y$ using $3\times3$ kernels combining differentiation with smoothing:

$$G_x = \begin{bmatrix} -1&0&1 \\ -2&0&2 \\ -1&0&1 \end{bmatrix}, \qquad G_y = \begin{bmatrix} -1&-2&-1 \\ 0&0&0 \\ 1&2&1 \end{bmatrix}$$

Gradient magnitude and direction:

$$|\nabla I| = \sqrt{G_x^2 + G_y^2}, \qquad \theta = \arctan\left(\frac{G_y}{G_x}\right)$$

**[Confirmed]** The Sobel kernel's built-in smoothing (the $[1,2,1]$-style weighting perpendicular to the derivative direction) makes it more robust to noise than a naive finite-difference gradient kernel like $[-1, 0, 1]$ alone, at the cost of some edge localization precision.

#### Canny Edge Detector

A multi-stage algorithm that produces thin, well-localized edges rather than the thick gradient-magnitude response of Sobel alone:

```mermaid
flowchart TD
    A[Input grayscale image] --> B[Gaussian smoothing to reduce noise]
    B --> C[Compute gradient magnitude and direction via Sobel]
    C --> D[Non-maximum suppression: thin edges to 1-pixel width along gradient direction]
    D --> E[Double thresholding: classify pixels as strong / weak / non-edge]
    E --> F[Edge tracking by hysteresis: connect weak edges to strong edges]
    F --> G[Final thinned, connected edge map]
```

**[Confirmed]** The hysteresis thresholding step — using two thresholds where weak edge pixels are retained only if connected to a strong edge pixel — is Canny's key mechanism for both suppressing noise-induced false edges and avoiding fragmented true edges that a single fixed threshold would produce; this design was proposed by John Canny in 1986 and remains standard in classical edge detection.

**[Inference]** Canny's two threshold values are typically tuned per-application (a common heuristic sets the low threshold to roughly 0.4–0.5× the high threshold), since optimal values depend on image noise level and contrast, and no universal fixed value performs well across all imaging conditions.

#### Laplacian of Gaussian (LoG)

Detects edges via zero-crossings of the second derivative rather than peaks of the first derivative:

$$\nabla^2 G(x,y) = \frac{1}{\pi\sigma^4}\left(\frac{x^2+y^2}{2\sigma^2} - 1\right) e^{-\frac{x^2+y^2}{2\sigma^2}}$$

Gaussian smoothing is applied before the Laplacian to suppress the second derivative's high noise sensitivity (second derivatives amplify high-frequency noise more than first derivatives). The **Difference of Gaussians (DoG)** is a standard, cheaper approximation of LoG, computed as the difference between two Gaussian-blurred versions of the image at different $\sigma$ — this approximation is also the basis of the scale-space construction used in SIFT keypoint detection.

### Sharpening (Unsharp Masking)

Enhances edges by subtracting a blurred version of the image from the original, then adding the result back:

$$I_{sharp} = I + \alpha (I - I_{blurred})$$

This amplifies high-frequency content (edges, fine texture) while leaving low-frequency content (smooth regions) largely unchanged, since $(I - I_{blurred})$ isolates the high-frequency residual.

### Frequency-Domain Interpretation

**[Confirmed]** By the convolution theorem, convolution in the spatial domain corresponds to element-wise multiplication in the frequency domain (Fourier domain):

$$\mathcal{F}(I * K) = \mathcal{F}(I) \cdot \mathcal{F}(K)$$

This is the basis for understanding filters as frequency selectors: Gaussian/box blurs are low-pass filters (attenuating high spatial frequencies, i.e., fine detail and noise), while Sobel/Laplacian-style derivative kernels are high-pass filters (attenuating low frequencies, i.e., smooth regions, while emphasizing rapid intensity changes). For very large kernels, FFT-based convolution ($O(N\log N)$) can be more efficient than direct spatial convolution ($O(N \cdot k^2)$).

### Filter Selection Guide

```mermaid
flowchart TD
    A[Filtering Goal] --> B{Noise reduction?}
    B -->|Yes, Gaussian/general noise| C[Gaussian Blur]
    B -->|Yes, salt-and-pepper/impulse noise| D[Median Filter]
    B -->|No| E{Edge/boundary detection?}
    E -->|Yes, need thin connected edges| F[Canny Edge Detector]
    E -->|Yes, need gradient magnitude/direction only| G[Sobel Operator]
    E -->|Yes, need scale-invariant blob/edge detection| H[Laplacian of Gaussian / DoG]
    E -->|No| I{Enhance perceived sharpness?}
    I -->|Yes| J[Unsharp Masking]
```

### Relevance to Robotics Vision Pipelines

Classical edge and gradient-based filtering remains directly relevant even in deep-learning-dominant pipelines: Canny edges feed classical line/circle detection (Hough transforms) used in lane-following and fiducial marker detection; Sobel-derived gradients underlie feature descriptors (HOG, SIFT) still used in some low-compute embedded robotics contexts where a full CNN inference pipeline is infeasible; and Gaussian pyramids (repeated blur-and-downsample) underlie multi-scale image processing used in classical optical flow and stereo matching algorithms.

**Related Topics**

- Hough transform for line and circle detection
- Feature descriptors: SIFT, SURF, ORB, HOG
- Image pyramids and multi-scale representations
- Morphological operations (erosion, dilation, opening, closing)
- Frequency-domain image processing and the Fourier transform
- Non-maximum suppression in object detection vs. edge thinning