## Image Processing with OpenCV


OpenCV (Open Source Computer Vision Library) is a C++ library with first-class Python bindings that provides optimized implementations of classical image processing, geometry, feature extraction, calibration, motion analysis, and neural network inference. In robotics and automation it typically forms the first software stage after a camera driver: it converts raw pixel arrays into measurements (positions, orientations, distances, defect flags) that planners, controllers, and PLC/ROS 2 layers can consume.

### Scope and Role in Robotic Perception

**Key Points**

- Image processing converts a sampled 2D (or 3D, for color) signal into task-relevant measurements; computer vision adds geometric interpretation (e.g., pixel to world coordinates).
- Typical robotics use cases: conveyor part localization, pick-and-place orientation estimation, bin-picking pre-segmentation, visual servoing, line/lane following, fiducial-marker localization, weld seam tracking, visual inspection, and camera-to-robot calibration.
- OpenCV is deterministic and CPU-friendly for classical operations, making it suitable for real-time loops with bounded latency, unlike many learned models whose latency depends on hardware accelerators.
- A frame budget at frame rate $f$ is $T_{frame} = 1/f$; at 30 FPS the full pipeline (capture, processing, publishing) must average below approximately 33.3 ms to avoid dropping frames.
- Software engineering concerns dominate production quality: reproducible configuration, unit-testable pure functions, headless operation, accurate timestamping, and clear coordinate-frame conventions.

### Library Architecture and Installation

OpenCV is organized into modules. The most commonly used in robotics are:

| Module | Python namespace | Purpose |
| --- | --- | --- |
| core | `cv2` | N-dimensional arrays (`Mat`), arithmetic, LUT, basic structures |
| imgproc | `cv2` | Filtering, color conversion, geometry, thresholding, morphology, contours |
| imgcodecs | `cv2` | `imread`, `imwrite`, `imencode`, `imdecode` |
| videoio | `cv2` | `VideoCapture`, `VideoWriter` (V4L2, GStreamer, FFmpeg backends) |
| highgui | `cv2` | `imshow`, `waitKey` (GUI, absent or non-functional in headless builds) |
| calib3d | `cv2` | Calibration, pose estimation, homography, stereo, PnP |
| features2d | `cv2` | ORB, AKAZE, SIFT, matchers |
| objdetect | `cv2`, `cv2.aruco` | Cascade detectors, QR, ArUco/fiducials (ArUco lives in `objdetect` in 4.7+) |
| video | `cv2` | Optical flow, background subtraction, Kalman filter |
| dnn | `cv2.dnn` | Inference for ONNX, Caffe, Darknet, TensorFlow models |

**Installation (Python)**

```bash
# Pick exactly ONE of these in a given environment; mixing them causes conflicts.
pip install opencv-python-headless        # servers, containers, robots (no GUI)
pip install opencv-python                 # desktop development with imshow
pip install opencv-contrib-python         # adds extra (contrib) modules
```

For ROS 2 and embedded targets, the system package (`python3-opencv`) or a source build (for CUDA, GStreamer, or specific camera SDK support) is common. The pip wheels do not include CUDA acceleration; behavior depends on build flags.

**Verification**

```python
import cv2
print(cv2.__version__)
print(cv2.getBuildInformation())     # shows enabled backends: GStreamer, FFmpeg, CUDA, OpenCL, threading
print(cv2.getNumThreads())
```

### Pipeline Architecture

A robust vision pipeline separates acquisition, rectification, preprocessing, segmentation, analysis, and publishing, with cross-cutting concerns (timing, logging, configuration, tests) applied around every stage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" role="img">
<title>Vision Pipeline Stages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" fill="#f8fafc" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Vision Pipeline Stages (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Acquire</text>
<text x="75" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">VideoCapture</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Rectify</text>
<text x="225" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">remap / undistort</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Preprocess</text>
<text x="375" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">blur / CLAHE / ROI</text>
<rect x="465" y="60" width="120" height="70" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="525" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Segment</text>
<text x="525" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">inRange / Otsu</text>
<rect x="615" y="60" width="120" height="70" rx="8" fill="#ffedd5" stroke="#c2410c" />
<text x="675" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Analyze</text>
<text x="675" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">contours / PnP</text>
<rect x="765" y="60" width="120" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="825" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Publish</text>
<text x="825" y="108" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">ROS 2 / OPC UA</text>
<line x1="135" y1="95" x2="163" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#arrow)" />
<line x1="285" y1="95" x2="313" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#arrow)" />
<line x1="435" y1="95" x2="463" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#arrow)" />
<line x1="585" y1="95" x2="613" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#arrow)" />
<line x1="735" y1="95" x2="763" y2="95" stroke="#475569" stroke-width="2" marker-end="url(#arrow)" />
<rect x="15" y="160" width="870" height="60" rx="8" fill="#f1f5f9" stroke="#64748b" stroke-dasharray="6 4" />
<text x="450" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Cross-cutting concerns</text>
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">timestamps • per-stage timing • configuration • logging • golden-image tests • error handling</text>
</svg>

```mermaid
flowchart TD
    A["Grab frame"] --> B{"Frame valid?"}
    B -- "No" --> C["Log warning and skip"]
    C --> A
    B -- "Yes" --> D["Undistort using calibration maps"]
    D --> E["Preprocess: blur, ROI, color convert"]
    E --> F["Segment: threshold or inRange"]
    F --> G["Morphology: open and close"]
    G --> H["Find contours and filter by area"]
    H --> I{"Any detections?"}
    I -- "No" --> J["Publish empty result with timestamp"]
    I -- "Yes" --> K["Compute centroid, angle, size"]
    K --> L["Transform pixels to world frame via homography"]
    L --> M["Publish detections"]
    J --> A
    M --> A
```

### Image Representation and Memory Model

In Python, an OpenCV image is a NumPy `ndarray`. Key conventions:

- **Shape** is `(rows, cols, channels)` = `(height, width, channels)`; grayscale images are `(H, W)`.
- **Default depth** is `uint8` (0 to 255). Other common depths: `uint16` (depth cameras, 12/16-bit sensors), `float32` (intermediate computations).
- **Channel order is BGR**, not RGB. Convert explicitly before passing images to libraries that expect RGB.
- **Indexing** is `img[y, x]` (row, column), while OpenCV drawing and geometry functions take points as `(x, y)`.
- **Slicing returns a view** (no copy). Modifying a slice modifies the original unless `.copy()` is used.
- Functions usually return a new array unless a destination (`dst=`) is supplied.

```python
import cv2
import numpy as np

img = cv2.imread("part.png", cv2.IMREAD_COLOR)
if img is None:                       # imread does not raise; it returns None on failure
    raise FileNotFoundError("part.png could not be read")

h, w, c = img.shape
print(img.dtype, img.shape)           # uint8 (H, W, 3)

b, g, r = img[100, 200]               # row 100 (y), column 200 (x)
roi_view = img[50:150, 80:240]        # view: edits propagate to img
roi_copy = img[50:150, 80:240].copy() # independent copy

rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
```

**Saturation versus wraparound**

```python
a = np.array([250], np.uint8)
print(cv2.add(a, 10))   # [255]  saturating arithmetic (OpenCV)
print(a + 10)           # [4]    modular wraparound (NumPy uint8)
```

### Image and Video I/O

#### Still Images

```python
cv2.imwrite("out.png", img)                                   # lossless
cv2.imwrite("out.jpg", img, [cv2.IMWRITE_JPEG_QUALITY, 90])   # lossy
raw16 = cv2.imread("depth.png", cv2.IMREAD_UNCHANGED)         # preserves 16-bit depth

ok, buf = cv2.imencode(".jpg", img)                           # in-memory encoding (network/ROS)
decoded = cv2.imdecode(buf, cv2.IMREAD_COLOR)
```

Use `IMREAD_UNCHANGED` for depth maps; the default flag converts to 8-bit BGR and discards precision.

#### Camera and Video Capture

```python
cap = cv2.VideoCapture(0, cv2.CAP_V4L2)       # Linux V4L2 backend
cap.set(cv2.CAP_PROP_FOURCC, cv2.VideoWriter_fourcc(*"MJPG"))
cap.set(cv2.CAP_PROP_FRAME_WIDTH, 1280)
cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 720)
cap.set(cv2.CAP_PROP_FPS, 30)
ok, frame = cap.read()
```

Property support is backend- and driver-dependent; always read the properties back (`cap.get(...)`) to confirm what the driver accepted. For network cameras, GStreamer pipelines (e.g., RTSP with hardware decoding) require OpenCV to be built with GStreamer support.

**Latest-frame capture thread**

Camera drivers buffer frames. If processing is slower than the camera rate, a naive `read()` loop returns stale frames. A dedicated reader thread that always keeps only the newest frame bounds latency.

```python
import threading
import time
import cv2


class LatestFrameCapture:
    """Continuously reads frames and exposes only the newest one."""

    def __init__(self, source, width=1280, height=720, fps=30):
        if isinstance(source, int):
            self._cap = cv2.VideoCapture(source, cv2.CAP_V4L2)
        else:
            self._cap = cv2.VideoCapture(source)
        if not self._cap.isOpened():
            raise RuntimeError(f"Cannot open video source: {source!r}")
        self._cap.set(cv2.CAP_PROP_FRAME_WIDTH, width)
        self._cap.set(cv2.CAP_PROP_FRAME_HEIGHT, height)
        self._cap.set(cv2.CAP_PROP_FPS, fps)
        self._cap.set(cv2.CAP_PROP_BUFFERSIZE, 1)   # honored only by some backends

        self._lock = threading.Lock()
        self._frame = None
        self._stamp = 0.0
        self._running = True
        self._thread = threading.Thread(target=self._loop, daemon=True)
        self._thread.start()

    def _loop(self):
        while self._running:
            ok, frame = self._cap.read()
            if not ok:
                time.sleep(0.005)
                continue
            stamp = time.monotonic()          # arrival time, not sensor exposure time
            with self._lock:
                self._frame, self._stamp = frame, stamp

    def read(self):
        with self._lock:
            if self._frame is None:
                return None, 0.0
            return self._frame.copy(), self._stamp

    def release(self):
        self._running = False
        self._thread.join(timeout=1.0)
        self._cap.release()
```

The timestamp above records software arrival time. For accurate sensor fusion, prefer hardware or driver timestamps when the camera API provides them.

**Headless note**: `cv2.imshow` raises an error with `opencv-python-headless`. Gate any display code behind a configuration flag and write debug images to disk or publish them on a topic instead.

### Color Spaces and Color Segmentation

| Space | Channels (8-bit range) | Typical use |
| --- | --- | --- |
| BGR | B, G, R (0–255) | OpenCV default; storage and display |
| Gray | Y (0–255) | Edges, feature detection, thresholding |
| HSV | H (0–179), S (0–255), V (0–255) | Color-based segmentation, lighting-robust thresholds |
| Lab | L, a, b (scaled to 0–255 for 8-bit) | Perceptual color distance, contrast enhancement on L |
| YCrCb | Y, Cr, Cb | Skin and color segmentation, luminance separation |

The grayscale conversion uses the luma weighting:

$$Y = 0.299\,R + 0.587\,G + 0.114\,B$$

In 8-bit HSV, the hue channel is stored in the range 0 to 179 (degrees divided by 2) so it fits in a byte. Red hue wraps around zero, so red segmentation needs two ranges.

```python
import cv2
import numpy as np

RED_RANGES = [((0, 120, 70), (10, 255, 255)),
              ((170, 120, 70), (179, 255, 255))]


def hsv_mask(bgr, ranges):
    hsv = cv2.cvtColor(bgr, cv2.COLOR_BGR2HSV)
    mask = np.zeros(hsv.shape[:2], np.uint8)
    for lo, hi in ranges:
        mask = cv2.bitwise_or(
            mask, cv2.inRange(hsv, np.array(lo, np.uint8), np.array(hi, np.uint8))
        )
    return mask
```

Thresholds must be tuned for the actual lighting. Fixed, diffuse, controlled illumination (and fixed exposure and white balance) is usually more effective than any software compensation.

### Point Operations and Contrast Enhancement

A point operation maps each pixel independently. The linear contrast/brightness model is:

$$g(x,y) = \alpha\, f(x,y) + \beta$$

Gamma correction is a nonlinear point operation that is efficiently implemented with a lookup table (LUT):

$$g = 255\left(\frac{f}{255}\right)^{\gamma}$$

Histogram equalization remaps intensities using the cumulative distribution of the histogram:

$$s_k = \text{round}\left((L-1)\sum_{j=0}^{k} p(r_j)\right)$$

where $L$ is the number of gray levels and $p(r_j)$ is the normalized histogram. CLAHE (Contrast Limited Adaptive Histogram Equalization) applies equalization per tile with a clip limit, which limits noise amplification.

```python
import cv2
import numpy as np


def adjust_linear(img, alpha=1.2, beta=10):
    return cv2.convertScaleAbs(img, alpha=alpha, beta=beta)   # saturates to uint8


def gamma_correct(img, gamma=0.6):
    table = (np.linspace(0, 1, 256) ** gamma * 255).astype(np.uint8)
    return cv2.LUT(img, table)


def clahe_color(bgr, clip=2.0, tiles=(8, 8)):
    lab = cv2.cvtColor(bgr, cv2.COLOR_BGR2LAB)
    l, a, b = cv2.split(lab)
    l = cv2.createCLAHE(clipLimit=clip, tileGridSize=tiles).apply(l)
    return cv2.cvtColor(cv2.merge((l, a, b)), cv2.COLOR_LAB2BGR)
```

Applying equalization to the L channel (not to each BGR channel independently) preserves hue relationships.

### Geometric Transformations

#### Resizing

```python
small = cv2.resize(img, None, fx=0.5, fy=0.5, interpolation=cv2.INTER_AREA)   # downscaling
large = cv2.resize(img, (1280, 720), interpolation=cv2.INTER_LINEAR)           # upscaling
```

`INTER_AREA` is generally preferred for downscaling (reduces aliasing); `INTER_LINEAR` is a fast default for upscaling; `INTER_NEAREST` preserves label values in masks.

#### Affine Transformations

An affine transform is a $2\times3$ matrix $M$ that preserves parallelism:

$$\begin{bmatrix} x' \\ y' \end{bmatrix} = M \begin{bmatrix} x \\ y \\ 1 \end{bmatrix}$$

```python
M = cv2.getRotationMatrix2D(center=(w / 2, h / 2), angle=30, scale=1.0)   # positive = counter-clockwise
rotated = cv2.warpAffine(img, M, (w, h), flags=cv2.INTER_LINEAR, borderMode=cv2.BORDER_REPLICATE)
```

#### Perspective Transformations and Homography

A homography $H$ ($3\times3$) maps points between two views of a plane, up to scale $s$:

$$s\begin{bmatrix} x' \\ y' \\ 1 \end{bmatrix} = H \begin{bmatrix} x \\ y \\ 1 \end{bmatrix}$$

For a camera observing a planar work surface (the plane $Z=0$ in world coordinates) with intrinsic matrix $K$ and extrinsics $[R\,|\,t]$, the world-to-image homography is $H = K\,[\,r_1\; r_2\; t\,]$, where $r_1, r_2$ are the first two columns of $R$.

**Example**: bird's-eye (top-down) view from four known reference points on a work surface.

```python
import cv2
import numpy as np

# Pixel coordinates of four reference corners (top-left, top-right, bottom-right, bottom-left)
src_px = np.float32([[212, 144], [1010, 150], [1105, 690], [118, 683]])
# Their known positions on the table in millimetres (a 400 x 300 mm rectangle)
dst_mm = np.float32([[0, 0], [400, 0], [400, 300], [0, 300]])

H_px_to_mm = cv2.getPerspectiveTransform(src_px, dst_mm)

# Metric top-down image at 2 px per mm
scale = 2.0
S = np.diag([scale, scale, 1.0])
top_down = cv2.warpPerspective(img, S @ H_px_to_mm, (int(400 * scale), int(300 * scale)))

# Map detected pixel points to millimetres
pts_px = np.float32([[[640, 400]], [[700, 420]]])           # shape (N, 1, 2)
pts_mm = cv2.perspectiveTransform(pts_px, H_px_to_mm)
```

This conversion is only valid for points lying on the calibrated plane. Objects with height above the plane project to shifted positions.

#### Remapping

`cv2.remap` applies arbitrary per-pixel lookup maps and is the efficient mechanism for undistortion because the maps are computed once and reused.

### Spatial Filtering

Spatial filtering convolves an image with a kernel $K$. OpenCV's `filter2D` technically computes correlation (the kernel is not flipped); for symmetric kernels the results are identical:

$$g(x,y) = \sum_{i}\sum_{j} K(i,j)\, f(x+i,\,y+j)$$

The Gaussian kernel is:

$$G(x,y) = \frac{1}{2\pi\sigma^2}\, e^{-\frac{x^2+y^2}{2\sigma^2}}$$

If `sigmaX=0` is passed to `GaussianBlur`, OpenCV derives it from the kernel size $k$:

$$\sigma = 0.3\left(\frac{k-1}{2} - 1\right) + 0.8$$

| Filter | Function | Best for | Notes |
| --- | --- | --- | --- |
| Box / mean | `cv2.blur` | Fast smoothing | Blurs edges equally |
| Gaussian | `cv2.GaussianBlur` | General denoising before edges | Separable, fast |
| Median | `cv2.medianBlur` | Salt-and-pepper noise, hot pixels | Preserves edges; kernel size must be odd |
| Bilateral | `cv2.bilateralFilter` | Edge-preserving smoothing | Slower; tune `sigmaColor`, `sigmaSpace` |
| Sharpen | `cv2.filter2D` with custom kernel | Enhance detail | Amplifies noise |

```python
blur = cv2.GaussianBlur(gray, (5, 5), 0)
median = cv2.medianBlur(gray, 5)
bilateral = cv2.bilateralFilter(img, d=9, sigmaColor=75, sigmaSpace=75)

sharpen_kernel = np.array([[0, -1, 0],
                           [-1, 5, -1],
                           [0, -1, 0]], np.float32)
sharpened = cv2.filter2D(img, -1, sharpen_kernel)

# A common focus/blur quality metric: variance of the Laplacian (higher = sharper)
focus_score = cv2.Laplacian(gray, cv2.CV_64F).var()
```

The Laplacian variance is a heuristic sharpness indicator; any decision threshold must be calibrated on images from the actual camera and scene.

### Edges and Gradients

The Sobel operator estimates horizontal and vertical derivatives:

$$G_x = \begin{bmatrix} -1 & 0 & 1 \\ -2 & 0 & 2 \\ -1 & 0 & 1 \end{bmatrix} * I, \qquad G_y = G_x^{T} * I$$



$$G = \sqrt{G_x^2 + G_y^2}, \qquad \theta = \operatorname{atan2}(G_y, G_x)$$

The Canny edge detector performs: (1) Gaussian smoothing, (2) gradient computation, (3) non-maximum suppression along the gradient direction, and (4) hysteresis thresholding with a low and high threshold (strong edges are kept; weak edges are kept only if connected to strong ones). Typical high:low ratios are 2:1 to 3:1.

```python
import cv2
import numpy as np


def sobel_magnitude(gray):
    gx = cv2.Sobel(gray, cv2.CV_32F, 1, 0, ksize=3)   # use a float depth to avoid clipping negatives
    gy = cv2.Sobel(gray, cv2.CV_32F, 0, 1, ksize=3)
    mag, ang = cv2.cartToPolar(gx, gy, angleInDegrees=True)
    return mag, ang


def auto_canny(gray, sigma=0.33):
    """Derive Canny thresholds from the median intensity."""
    v = float(np.median(gray))
    lo = int(max(0, (1.0 - sigma) * v))
    hi = int(min(255, (1.0 + sigma) * v))
    return cv2.Canny(gray, lo, hi)


edges = auto_canny(cv2.GaussianBlur(gray, (5, 5), 0))
```

Using `cv2.CV_8U` as the output depth for Sobel clips negative gradients to zero; use a signed or float depth, then take the magnitude or absolute value.

### Thresholding and Binarization

Thresholding converts a grayscale image into a binary mask.

- **Global**: `cv2.threshold(gray, T, 255, cv2.THRESH_BINARY)`.
- **Otsu**: chooses $T$ automatically by maximizing the between-class variance of the histogram, effective for bimodal histograms:

$$\sigma_b^2(t) = \omega_0(t)\,\omega_1(t)\,\big[\mu_0(t) - \mu_1(t)\big]^2$$

- **Adaptive**: computes a local threshold per neighborhood (mean or Gaussian-weighted), useful with uneven illumination.

```python
blur = cv2.GaussianBlur(gray, (5, 5), 0)

T, otsu = cv2.threshold(blur, 0, 255, cv2.THRESH_BINARY + cv2.THRESH_OTSU)   # returns (threshold, image)

adaptive = cv2.adaptiveThreshold(
    blur, 255, cv2.ADAPTIVE_THRESH_GAUSSIAN_C, cv2.THRESH_BINARY_INV,
    blockSize=31, C=5,       # blockSize must be odd
)
```

Other segmentation tools in OpenCV include `cv2.watershed` (marker-controlled separation of touching objects), `cv2.grabCut` (interactive foreground extraction), and `cv2.connectedComponentsWithStats` (labeling blobs with area and bounding boxes).

```python
n, labels, stats, centroids = cv2.connectedComponentsWithStats(otsu, connectivity=8)
for i in range(1, n):                                   # label 0 is the background
    x, y, w_, h_, area = stats[i]
    if area > 300:
        print(i, centroids[i], area)
```

### Morphological Operations

Morphology processes binary (or grayscale) images using a structuring element.

| Operation | Definition | Typical use |
| --- | --- | --- |
| Erosion | Shrinks foreground | Remove small specks |
| Dilation | Grows foreground | Fill small gaps |
| Opening | Erosion then dilation | Remove isolated noise |
| Closing | Dilation then erosion | Fill holes inside objects |
| Gradient | Dilation minus erosion | Object outline |
| Top-hat | Image minus opening | Extract small bright features |
| Black-hat | Closing minus image | Extract small dark features |

```python
k_open = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (5, 5))
k_close = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (9, 9))

clean = cv2.morphologyEx(mask, cv2.MORPH_OPEN, k_open)
clean = cv2.morphologyEx(clean, cv2.MORPH_CLOSE, k_close)
```

Precompute structuring elements once at startup rather than per frame.

### Contours, Blobs, and Shape Analysis

`cv2.findContours` extracts boundaries from a binary image. In OpenCV 4.x it returns `(contours, hierarchy)`; older 3.x versions returned three values. Contour retrieval modes: `RETR_EXTERNAL` (outer boundaries only), `RETR_LIST`, `RETR_CCOMP`, `RETR_TREE` (full hierarchy).

Useful measurements:

- Area: `cv2.contourArea(c)`; perimeter: `cv2.arcLength(c, True)`.
- Centroid from image moments:

$$c_x = \frac{m_{10}}{m_{00}}, \qquad c_y = \frac{m_{01}}{m_{00}}$$

- Circularity (1.0 for a perfect circle):

$$C = \frac{4\pi A}{P^2}$$

- Bounding shapes: `boundingRect`, `minAreaRect` (rotated rectangle), `minEnclosingCircle`, `fitEllipse`, `convexHull`.
- Polygon simplification: `approxPolyDP(c, epsilon, True)`, where $\epsilon$ is typically a small fraction of the perimeter.

```python
import cv2
import math

contours, _ = cv2.findContours(clean, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)

for c in contours:
    area = cv2.contourArea(c)
    if area < 400:
        continue
    peri = cv2.arcLength(c, True)
    circularity = 4 * math.pi * area / (peri * peri)
    m = cv2.moments(c)
    cx, cy = m["m10"] / m["m00"], m["m01"] / m["m00"]
    (rx, ry), (rw, rh), angle = cv2.minAreaRect(c)
    approx = cv2.approxPolyDP(c, 0.02 * peri, True)
    shape = {3: "triangle", 4: "quad"}.get(len(approx), "circle-like" if circularity > 0.8 else "polygon")
    print(shape, (cx, cy), angle)
```

The angle and width/height ordering returned by `minAreaRect` changed between OpenCV versions (the angle convention was revised in the 4.5.x series). Behavior may vary by version, so normalize the angle in application code and cover it with a test that pins the installed version's behavior.

### Classical Detectors

**Template matching** slides a template over the image and scores similarity; it is sensitive to scale and rotation.

```python
res = cv2.matchTemplate(gray, template, cv2.TM_CCOEFF_NORMED)
_, max_val, _, max_loc = cv2.minMaxLoc(res)
if max_val > 0.8:
    th, tw = template.shape[:2]
    center = (max_loc[0] + tw // 2, max_loc[1] + th // 2)
```

**Hough transforms** detect parametric shapes:

```python
lines = cv2.HoughLinesP(edges, rho=1, theta=np.pi / 180, threshold=80,
                        minLineLength=60, maxLineGap=10)
circles = cv2.HoughCircles(blur, cv2.HOUGH_GRADIENT, dp=1.2, minDist=30,
                           param1=120, param2=40, minRadius=10, maxRadius=80)
```

`HoughCircles` is sensitive to `param1`/`param2` and requires per-scene tuning.

### Feature Detection and Matching

Local features support image registration, object recognition, visual odometry, and loop closure.

| Detector/Descriptor | Descriptor type | Matching norm | Notes |
| --- | --- | --- | --- |
| Shi-Tomasi (`goodFeaturesToTrack`) | none (corner points) | n/a | Used with optical flow |
| ORB | Binary (256-bit) | `NORM_HAMMING` | Fast, free, suitable for embedded |
| AKAZE | Binary or float | `NORM_HAMMING` (binary) | More scale/rotation robust than ORB |
| SIFT | Float (128-D) | `NORM_L2` | In the main module since OpenCV 4.4.0 |

**RANSAC refresher**: Random Sample Consensus repeatedly fits a model (here, a homography) to random minimal subsets of correspondences and keeps the model supported by the most inliers, making estimation robust to bad matches.

```python
import cv2
import numpy as np

orb = cv2.ORB_create(nfeatures=1500)
kp1, des1 = orb.detectAndCompute(ref_gray, None)
kp2, des2 = orb.detectAndCompute(cur_gray, None)

bf = cv2.BFMatcher(cv2.NORM_HAMMING, crossCheck=False)
knn = bf.knnMatch(des1, des2, k=2)
good = [m for m, n in (p for p in knn if len(p) == 2) if m.distance < 0.75 * n.distance]   # Lowe ratio test

if len(good) >= 12:
    src = np.float32([kp1[m.queryIdx].pt for m in good]).reshape(-1, 1, 2)
    dst = np.float32([kp2[m.trainIdx].pt for m in good]).reshape(-1, 1, 2)
    H, inlier_mask = cv2.findHomography(src, dst, cv2.RANSAC, ransacReprojThreshold=5.0)
```

Check `H is not None` and the inlier ratio before trusting the result. Textureless or repetitive surfaces (common on factory floors) produce unreliable matches.

### Camera Calibration and Undistortion

The pinhole model projects a 3D point $\mathbf{P}$ in world coordinates to pixel coordinates:

$$s\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = K\,[\,R\,|\,t\,]\begin{bmatrix} X \\ Y \\ Z \\ 1 \end{bmatrix}, \qquad K = \begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}$$

Lens distortion for normalized coordinates $(x, y)$ with $r^2 = x^2 + y^2$ (radial coefficients $k_1, k_2, k_3$ and tangential coefficients $p_1, p_2$):

$$x_d = x\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2p_1 xy + p_2 (r^2 + 2x^2)$$



$$y_d = y\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1 (r^2 + 2y^2) + 2p_2 xy$$

OpenCV stores the distortion vector as `(k1, k2, p1, p2, k3, ...)`.

**Example**: chessboard calibration, saving, and fast undistortion with precomputed maps.

```python
import glob
import cv2
import numpy as np

pattern = (9, 6)          # inner corners (columns, rows)
square_mm = 25.0

objp = np.zeros((pattern[0] * pattern[1], 3), np.float32)
objp[:, :2] = np.mgrid[0:pattern[0], 0:pattern[1]].T.reshape(-1, 2) * square_mm

obj_pts, img_pts = [], []
criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.001)

for path in sorted(glob.glob("calib/*.png")):
    gray = cv2.imread(path, cv2.IMREAD_GRAYSCALE)
    found, corners = cv2.findChessboardCorners(gray, pattern, None)
    if not found:
        continue
    corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)
    obj_pts.append(objp)
    img_pts.append(corners)

size = gray.shape[::-1]                                   # (width, height)
rms, K, dist, rvecs, tvecs = cv2.calibrateCamera(obj_pts, img_pts, size, None, None)

# Per-view RMS reprojection error in pixels
for op, ip, rv, tv in zip(obj_pts, img_pts, rvecs, tvecs):
    proj, _ = cv2.projectPoints(op, rv, tv, K, dist)
    err = np.sqrt(np.mean(np.sum((ip.reshape(-1, 2) - proj.reshape(-1, 2)) ** 2, axis=1)))
    print(f"view RMS error: {err:.3f} px")

np.savez("calib.npz", K=K, dist=dist, size=size)

# Undistortion: compute maps once, remap every frame
new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, size, alpha=0, newImgSize=size)
map1, map2 = cv2.initUndistortRectifyMap(K, dist, None, new_K, size, cv2.CV_16SC2)
undistorted = cv2.remap(frame, map1, map2, cv2.INTER_LINEAR)
```

**Output** (illustrative; values depend on lens and capture quality)

```text
view RMS error: 0.21 px
view RMS error: 0.18 px
...
```

**Key Points**

- Capture roughly 15 to 30 views with the board at varied positions, tilts, and distances, covering the image corners.
- Sub-pixel RMS reprojection error is a commonly used heuristic for an acceptable calibration, but low error on training views does not guarantee accuracy elsewhere; validate with held-out views.
- Recalibrate if focus, zoom, resolution, or lens mounting changes. Calibration is valid only for the exact resolution and optical configuration used.
- For eye-in-hand or eye-to-hand setups, `cv2.calibrateHandEye` estimates the camera-to-gripper transform from paired robot poses and target poses.

### Fiducial Markers and Pose Estimation

ArUco markers are square binary-coded fiducials that provide robust identification and, with known size and camera intrinsics, full 6-DoF pose. The detector API was refactored in OpenCV 4.7 (class `ArucoDetector`); older code uses `cv2.aruco.detectMarkers` directly. Check the installed version.

**PnP refresher**: Perspective-n-Point estimates the camera pose (rotation and translation) from $n$ known 3D points and their 2D image projections.

```python
import cv2
import numpy as np

marker_len = 0.05                                          # meters
dictionary = cv2.aruco.getPredefinedDictionary(cv2.aruco.DICT_4X4_50)
detector = cv2.aruco.ArucoDetector(dictionary, cv2.aruco.DetectorParameters())

# 3D corners in the marker frame (order matches detected corner order)
h = marker_len / 2
obj = np.array([[-h,  h, 0], [h,  h, 0], [h, -h, 0], [-h, -h, 0]], np.float32)

corners, ids, rejected = detector.detectMarkers(gray)
if ids is not None:
    for c, marker_id in zip(corners, ids.flatten()):
        ok, rvec, tvec = cv2.solvePnP(obj, c.reshape(4, 2), K, dist, flags=cv2.SOLVEPNP_IPPE_SQUARE)
        if ok:
            R, _ = cv2.Rodrigues(rvec)                     # 3x3 rotation matrix
            T_cam_marker = np.eye(4)
            T_cam_marker[:3, :3] = R
            T_cam_marker[:3, 3] = tvec.ravel()
```

`T_cam_marker` is the homogeneous transform of the marker expressed in the camera frame. Chain it with a calibrated camera-to-robot transform to obtain the marker pose in the robot base frame.

### Motion Analysis

**Lucas-Kanade sparse optical flow** tracks feature points between frames under a small-motion and brightness-constancy assumption, using image pyramids for larger motion.

```python
p0 = cv2.goodFeaturesToTrack(prev_gray, maxCorners=200, qualityLevel=0.01, minDistance=8)
p1, status, err = cv2.calcOpticalFlowPyrLK(
    prev_gray, gray, p0, None, winSize=(21, 21), maxLevel=3,
    criteria=(cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_COUNT, 30, 0.01),
)
tracked_old = p0[status.ravel() == 1]
tracked_new = p1[status.ravel() == 1]
```

**Background subtraction** (static camera) separates moving objects:

```python
bg = cv2.createBackgroundSubtractorMOG2(history=500, varThreshold=16, detectShadows=True)
fg = bg.apply(frame)
_, fg = cv2.threshold(fg, 200, 255, cv2.THRESH_BINARY)    # shadows are marked 127; remove them
```

**Kalman filter refresher**: a recursive estimator that fuses a motion model with noisy measurements to produce smoothed state estimates and short-horizon predictions, useful for bridging missed detections on a moving conveyor.

```python
kf = cv2.KalmanFilter(4, 2)                                # state: [x, y, vx, vy]; measurement: [x, y]
dt = 1 / 30
kf.transitionMatrix = np.array([[1, 0, dt, 0], [0, 1, 0, dt], [0, 0, 1, 0], [0, 0, 0, 1]], np.float32)
kf.measurementMatrix = np.array([[1, 0, 0, 0], [0, 1, 0, 0]], np.float32)
kf.processNoiseCov = np.eye(4, dtype=np.float32) * 1e-2
kf.measurementNoiseCov = np.eye(2, dtype=np.float32) * 1e-1

pred = kf.predict()
kf.correct(np.array([[cx], [cy]], np.float32))
```

Object tracker classes (e.g., KCF, CSRT) are available in OpenCV, but their module location (main versus `contrib`/`legacy`) varies by version.

### DNN Inference

The `cv2.dnn` module runs pretrained networks (ONNX, Darknet, TensorFlow, Caffe) without a separate framework, which simplifies deployment on constrained devices.

```python
net = cv2.dnn.readNetFromONNX("detector.onnx")
net.setPreferableBackend(cv2.dnn.DNN_BACKEND_OPENCV)
net.setPreferableTarget(cv2.dnn.DNN_TARGET_CPU)            # CUDA/OpenCL targets require appropriate builds

blob = cv2.dnn.blobFromImage(bgr, scalefactor=1 / 255.0, size=(640, 640),
                             mean=(0, 0, 0), swapRB=True, crop=False)
net.setInput(blob)
outputs = net.forward()                                    # output layout is model-specific
```

`swapRB=True` converts BGR to RGB, which matches most training pipelines. Pre- and post-processing (normalization, letterboxing, non-maximum suppression via `cv2.dnn.NMSBoxes`) must match the model's training configuration.

### Performance Engineering

- **Avoid Python-level pixel loops**; use vectorized OpenCV or NumPy operations.
- **Reduce data early**: crop to a region of interest and downscale before expensive stages.
- **Preallocate and reuse buffers** with the `dst=` argument to reduce allocations.
- **Precompute** kernels, LUTs, and undistortion maps at initialization.
- **Threading**: OpenCV parallelizes many functions internally (`cv2.setNumThreads`). On multi-camera systems, oversubscription between OpenCV threads and application threads can hurt latency; tune empirically.
- **OpenCL (T-API)**: wrapping arrays in `cv2.UMat` lets supported functions run on an OpenCL device when available. Speedups depend on the hardware and the operation, and transfers can dominate for small images [Unverified: benchmark on the target device].
- **CUDA** modules (`cv2.cuda`) require a source build with CUDA enabled; they are absent from the standard pip wheels.
- **Measure per-stage latency** instead of guessing.

```python
import cv2

_FREQ = cv2.getTickFrequency()


def timed(fn):
    def wrapper(*args, **kwargs):
        t0 = cv2.getTickCount()
        out = fn(*args, **kwargs)
        wrapper.last_ms = (cv2.getTickCount() - t0) * 1000.0 / _FREQ
        return out
    wrapper.last_ms = 0.0
    return wrapper


# T-API example
u = cv2.UMat(frame)
g = cv2.cvtColor(u, cv2.COLOR_BGR2GRAY)
g = cv2.GaussianBlur(g, (5, 5), 0)
result = g.get()                                           # download back to a NumPy array
```

### Software Engineering Practices

#### Design Principles

1. **Pure, stateless stage functions** (`image in, result out`) are easy to unit test and reuse; keep I/O (camera, ROS) at the edges.
2. **Typed configuration objects** (e.g., frozen dataclasses loaded from YAML/ROS parameters) keep thresholds, kernel sizes, and calibration paths out of code.
3. **Explicit coordinate frames**: document pixel convention (origin top-left, x right, y down), camera frame (OpenCV: x right, y down, z forward), and world/robot frames. Mixing conventions is a leading cause of robot misplacement bugs.
4. **Fail loudly on bad inputs**: validate `imread`/`read` results, shapes, dtypes, and non-empty masks.
5. **Pin dependencies** (OpenCV and NumPy versions) because function behavior (for example, contour return values, `minAreaRect` angles, ArUco API) varies by version.
6. **Separate debug output** (annotated images) from production output; make visualization optional and cheap when disabled.

#### ROS 2 Integration

**cv_bridge refresher**: `cv_bridge` converts between `sensor_msgs/msg/Image` messages and OpenCV `ndarray` images. **QoS refresher**: Quality of Service profiles control reliability and queue depth; `qos_profile_sensor_data` uses best-effort delivery with a small queue, appropriate for high-rate sensor streams.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Image
from cv_bridge import CvBridge


class VisionNode(Node):
    def __init__(self):
        super().__init__("vision_node")
        self.bridge = CvBridge()
        self.sub = self.create_subscription(Image, "image_raw", self.on_image, qos_profile_sensor_data)
        self.pub = self.create_publisher(Image, "image_debug", 1)

    def on_image(self, msg: Image):
        try:
            bgr = self.bridge.imgmsg_to_cv2(msg, desired_encoding="bgr8")
        except Exception as exc:                            # conversion failure must not kill the node
            self.get_logger().error(f"cv_bridge conversion failed: {exc}")
            return

        debug = bgr.copy()                                  # ...run pipeline, draw annotations on debug...

        out = self.bridge.cv2_to_imgmsg(debug, encoding="bgr8")
        out.header = msg.header                             # preserve acquisition timestamp and frame_id
        self.pub.publish(out)


def main():
    rclpy.init()
    node = VisionNode()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

Preserving `msg.header` keeps the original timestamp so downstream consumers (TF lookups, sensor fusion) can align results to the correct time.

#### Testing Strategy

- **Synthetic images**: generate frames with known geometry using drawing functions, so expected outputs are analytically known.
- **Golden images**: store small reference inputs and expected masks; compare with tolerances (`np.testing.assert_allclose`) because codecs and library versions can cause small differences.
- **Property checks**: output within image bounds, areas non-negative, outputs invariant to small noise.
- **Regression datasets** captured from the real cell (various lighting, shifts, occlusion) with labeled expectations.
- **CI** runs headless (`opencv-python-headless`) in a pinned container.

```python
# test_part_detector.py
import cv2
import numpy as np
import numpy.testing as npt
from part_detector import DetectorConfig, PartDetector


def make_frame(center=(320, 240), size=(120, 60), angle=30.0):
    frame = np.zeros((480, 640, 3), np.uint8)
    box = cv2.boxPoints((center, size, angle)).astype(np.int32)
    cv2.fillPoly(frame, [box], (0, 0, 255))                # pure red in BGR
    return frame


def make_detector():
    K = np.array([[600, 0, 320], [0, 600, 240], [0, 0, 1]], np.float64)
    dist = np.zeros(5)
    H = np.diag([0.5, 0.5, 1.0])                           # 0.5 mm per pixel
    cfg = DetectorConfig(hsv_ranges=(((0, 120, 70), (10, 255, 255)),
                                     ((170, 120, 70), (179, 255, 255))))
    return PartDetector(cfg, K, dist, (640, 480), H)


def test_detects_single_part_centroid():
    dets, _ = make_detector().detect(make_frame())
    assert len(dets) == 1
    npt.assert_allclose(dets[0].centroid_px, (320, 240), atol=2.0)
    npt.assert_allclose(dets[0].centroid_mm, (160, 120), atol=1.0)


def test_blank_frame_yields_no_detections():
    dets, _ = make_detector().detect(np.zeros((480, 640, 3), np.uint8))
    assert dets == []
```

### Complete Example: Conveyor Part Detector

This module implements a reusable detector: undistortion, smoothing, HSV segmentation, morphological cleaning, contour filtering, and pixel-to-millimetre conversion using a plane homography.

**Example**

```python
# part_detector.py
from dataclasses import dataclass
import cv2
import numpy as np


@dataclass(frozen=True)
class DetectorConfig:
    hsv_ranges: tuple                      # tuple of (lo, hi) HSV triplets
    min_area_px: float = 400.0
    max_area_px: float = 50_000.0
    blur_ksize: int = 5
    open_ksize: int = 5
    close_ksize: int = 9


@dataclass(frozen=True)
class Detection:
    centroid_px: tuple
    centroid_mm: tuple
    angle_deg: float
    size_px: tuple
    area_px: float


class PartDetector:
    def __init__(self, cfg, camera_matrix, dist_coeffs, image_size, H_px_to_mm):
        self.cfg = cfg
        self.H = np.asarray(H_px_to_mm, np.float64)
        # Undistortion maps are computed once; here the intrinsics are reused as the new matrix.
        self._map1, self._map2 = cv2.initUndistortRectifyMap(
            camera_matrix, dist_coeffs, None, camera_matrix, image_size, cv2.CV_16SC2
        )
        self._k_open = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (cfg.open_ksize,) * 2)
        self._k_close = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (cfg.close_ksize,) * 2)
        self._los = [(np.array(lo, np.uint8), np.array(hi, np.uint8)) for lo, hi in cfg.hsv_ranges]

    def detect(self, bgr):
        if bgr is None or bgr.ndim != 3 or bgr.dtype != np.uint8:
            raise ValueError("Expected a non-empty 3-channel uint8 BGR image")

        und = cv2.remap(bgr, self._map1, self._map2, cv2.INTER_LINEAR)
        blur = cv2.GaussianBlur(und, (self.cfg.blur_ksize,) * 2, 0)
        hsv = cv2.cvtColor(blur, cv2.COLOR_BGR2HSV)

        mask = np.zeros(hsv.shape[:2], np.uint8)
        for lo, hi in self._los:
            mask = cv2.bitwise_or(mask, cv2.inRange(hsv, lo, hi))

        mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, self._k_open)
        mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, self._k_close)

        contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)

        detections = []
        for c in contours:
            area = cv2.contourArea(c)
            if not (self.cfg.min_area_px <= area <= self.cfg.max_area_px):
                continue
            m = cv2.moments(c)
            if m["m00"] == 0:
                continue
            cx, cy = m["m10"] / m["m00"], m["m01"] / m["m00"]
            _, (rw, rh), angle = cv2.minAreaRect(c)
            xy_mm = cv2.perspectiveTransform(np.array([[[cx, cy]]], np.float32), self.H)[0, 0]
            detections.append(Detection(
                centroid_px=(float(cx), float(cy)),
                centroid_mm=(float(xy_mm[0]), float(xy_mm[1])),
                angle_deg=float(angle),
                size_px=(float(rw), float(rh)),
                area_px=float(area),
            ))

        detections.sort(key=lambda d: d.centroid_px[0], reverse=True)   # e.g., downstream-most first
        return detections, mask


if __name__ == "__main__":
    K = np.array([[600, 0, 320], [0, 600, 240], [0, 0, 1]], np.float64)
    cfg = DetectorConfig(hsv_ranges=(((0, 120, 70), (10, 255, 255)),
                                     ((170, 120, 70), (179, 255, 255))))
    det = PartDetector(cfg, K, np.zeros(5), (640, 480), np.diag([0.5, 0.5, 1.0]))

    frame = np.zeros((480, 640, 3), np.uint8)
    box = cv2.boxPoints(((320, 240), (120, 60), 30.0)).astype(np.int32)
    cv2.fillPoly(frame, [box], (0, 0, 255))

    results, _ = det.detect(frame)
    for r in results:
        print(r)
```

**Output** (illustrative; exact values vary slightly with rasterization, morphology, and OpenCV version, and the reported angle and size ordering depend on the version's `minAreaRect` convention)

```text
Detection(centroid_px=(320.0, 240.0), centroid_mm=(160.0, 120.0), angle_deg=30.0, size_px=(60.0, 120.0), area_px=7100.0)
```

**Conclusion**: The detector's I/O-free design lets the same class run in a ROS 2 node, a PLC gateway process, an offline replay tool, and a CI test.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating BGR as RGB | Swapped colors, wrong HSV hues | Convert explicitly; use `swapRB` for DNNs |
| `img[x, y]` instead of `img[y, x]` | Transposed coordinates | Name variables `row`/`col`; wrap in helper functions |
| Ignoring `None` from `imread` / `ok` from `read` | Crashes or silent garbage | Validate every acquisition |
| Using `uint8` arithmetic with NumPy operators | Wraparound artifacts | Use `cv2.add`, `cv2.subtract`, or cast to a wider type |
| Stale frames from buffered capture | Latency of hundreds of ms | Latest-frame thread, small buffers, check timestamps |
| Thresholds tuned under one lighting condition | Failure in production | Controlled lighting, fixed exposure/white balance, regression images |
| Applying a plane homography to elevated objects | Position error proportional to height | Calibrate at object height or use depth/stereo |
| Reusing calibration after changing resolution or focus | Biased geometry | Recalibrate; store resolution with calibration |
| Mixing `opencv-python` variants | Import errors or conflicts | One variant per environment |
| Version-dependent APIs (`findContours`, `minAreaRect`, ArUco) | Different results across machines | Pin versions and test |
| Drawing on the original frame | Annotations contaminate later processing | Draw on a copy |
| Calling `imshow` on a headless server | Exception | Configuration flag; save or publish debug images |

**Related Topics**

- Camera Calibration and Hand-Eye Calibration (extrinsic calibration, robot-to-camera transforms)
- Stereo Vision and Depth Estimation (disparity, rectification, point clouds)
- Depth Camera Processing (RGB-D alignment, depth filtering, point cloud generation)
- Visual Servoing (image-based and position-based control loops)
- Object Detection and Segmentation with Deep Learning (ONNX, TensorRT deployment)
- Sensor Timestamping and Synchronization (hardware triggers, time alignment)
- Real-Time Image Pipelines on Embedded Hardware (GStreamer, NVIDIA Jetson, CUDA)
- Machine Vision Lighting and Optics (illumination design, lens selection)
- Visual Odometry and SLAM (feature tracking, pose graph optimization)
- Vision Testing and Dataset Management (golden images, regression suites)