## Color Spaces and Image Representations


### Overview

A color space defines how color is numerically encoded, and the choice of representation directly affects which downstream vision algorithms work reliably. Different color spaces separate color information along different axes (device-oriented channels, perceptual axes, or luminance/chrominance splits), and selecting the wrong space for a task is a common source of poor robustness in classical vision pipelines — particularly in robotics applications where lighting conditions vary (outdoor sunlight, factory floor illumination, shadows).

### RGB: The Device-Oriented Baseline

RGB represents color as additive combinations of red, green, and blue primaries, matching how most camera sensors (via a Bayer filter) and displays physically operate.

$$I(x,y) = \big(R(x,y), G(x,y), B(x,y)\big), \quad R,G,B \in [0, 255] \text{ (8-bit)}$$

**[Confirmed]** RGB tightly couples color and intensity information: scaling all three channels by a constant (e.g., a global brightness change from varying illumination) moves the pixel to a different point in RGB space entirely, even though the underlying surface color hasn't changed. This coupling is precisely why RGB is a poor space for illumination-invariant color-based segmentation or object detection, since a simple change in scene lighting can shift a color's RGB values enough to break a fixed threshold.

**sRGB gamma encoding**: most stored/displayed 8-bit RGB images are not linear in light intensity; they are gamma-encoded (approximately $V_{out} = V_{in}^{1/2.2}$) to better allocate bits perceptually (human vision is more sensitive to changes in dark tones than bright ones). **[Confirmed]** This means that pixel-wise arithmetic operations, such as directly averaging two RGB pixel values to blend images, occur in gamma space rather than physically linear light space unless the image is explicitly linearized first — this is a standard and often overlooked source of subtly incorrect results in image blending and lighting-based image processing operations.

### HSV / HSL: Perceptually Motivated Cylindrical Spaces

HSV (Hue, Saturation, Value) and the closely related HSL (Hue, Saturation, Lightness) reparameterize RGB into a cylindrical coordinate system separating chromatic content (hue, saturation) from intensity (value/lightness):

- **Hue** ($H \in [0°, 360°)$): the color's angular position on the color wheel (red, yellow, green, cyan, blue, magenta).
- **Saturation** ($S \in [0,1]$): colorfulness/purity — low saturation approaches grayscale.
- **Value/Lightness** ($V$ or $L \in [0,1]$): brightness.

The conversion from RGB (normalized to $[0,1]$) to HSV: with $M = \max(R,G,B)$, $m = \min(R,G,B)$, $\Delta = M - m$:

$$V = M, \qquad S = \begin{cases} 0 & M = 0 \\ \Delta/M & M \ne 0 \end{cases}$$



$$H = 60° \times \begin{cases} \frac{G-B}{\Delta} \bmod 6 & M = R \\ \frac{B-R}{\Delta} + 2 & M = G \\ \frac{R-G}{\Delta} + 4 & M = B \end{cases}$$

**Practical use**: separating hue from value makes HSV substantially more robust than RGB for color-based thresholding/segmentation under varying illumination, since a shadowed or brightly-lit version of the same colored object shifts primarily in $V$, with $H$ remaining comparatively stable. This is a standard technique in classical robotics vision — e.g., thresholding a colored fiducial marker, ball, or line on a factory floor under uneven lighting.

**[Inference]** HSV's hue channel becomes numerically unstable (small denominators, undefined at $S=0$) for near-grayscale or very dark pixels, so hue-based segmentation pipelines typically apply a minimum saturation/value threshold before trusting the hue channel — this is a common source of noisy segmentation masks if overlooked.

#### Diagram: HSV Cylindrical Color Space (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="250" y="24" font-size="16" text-anchor="middle" font-weight="bold">HSV Color Space (svg_diagram)</text>
<ellipse cx="250" cy="90" rx="140" ry="50" fill="none" stroke="black" stroke-width="1.5" />
<ellipse cx="250" cy="240" rx="140" ry="50" fill="none" stroke="black" stroke-width="1.5" />
<line x1="110" y1="90" x2="110" y2="240" stroke="black" stroke-width="1.5" />
<line x1="390" y1="90" x2="390" y2="240" stroke="black" stroke-width="1.5" />
<line x1="250" y1="90" x2="250" y2="240" stroke="#888" stroke-dasharray="4" />
<text x="270" y="270" font-size="11">Value axis (brightness: 0=black at bottom, 1=full color at top)</text>

<text x="250" y="70" font-size="11" text-anchor="middle">Hue (angle around rim, 0-360°)</text>

<line x1="250" y1="90" x2="380" y2="100" stroke="`#4A90D9`" stroke-width="2" />

<text x="395" y="105" font-size="10">Saturation (radius: 0=center/gray, 1=rim)</text>

<circle cx="250" cy="90" r="3" fill="black" />
<text x="250" y="105" font-size="9" text-anchor="middle">gray</text>
</svg>

### YUV / YCbCr: Luminance-Chrominance Separation

YUV (analog broadcast heritage) and YCbCr (its digital counterpart, used in JPEG and video codecs) separate a **luma** (brightness) channel from two **chroma** (color-difference) channels:

$$Y = 0.299R + 0.587G + 0.114B$$



$$C_b = 0.564(B - Y), \qquad C_r = 0.713(R - Y)$$

**[Confirmed]** The specific luma weighting coefficients (approximately 0.299, 0.587, 0.114 for R, G, B respectively in the ITU-R BT.601 standard) reflect the human visual system's greater sensitivity to green light relative to red and blue, and this weighting is the basis for standard grayscale conversion formulas used broadly in image processing libraries.

**Practical relevance**: because human vision is far less spatially sensitive to chroma than luma, chroma channels are frequently subsampled (e.g., 4:2:0 subsampling used in JPEG and most video codecs) to reduce data volume with minimal perceptual quality loss. In vision pipelines, converting to YCbCr and processing luma alone is standard for tasks that only need structural/intensity information (edge detection, feature matching), since it avoids color-channel noise while retaining accurate spatial content.

### CIELAB (Lab): Perceptually Uniform Color Space

Lab is designed so that Euclidean distance between two colors approximates human-perceived color difference — a property RGB and HSV do not have.

$$L^* \in [0, 100] \text{ (lightness)}, \qquad a^* \text{ (green-red axis)}, \qquad b^* \text{ (blue-yellow axis)}$$

Conversion from RGB to Lab requires an intermediate step through the device-independent CIE XYZ color space, followed by a nonlinear transform designed to approximate perceptual uniformity. **[Confirmed]** Lab's approximate perceptual uniformity is why it is the standard color space used for computing objective color-difference metrics (e.g., $\Delta E$, the Euclidean distance in Lab space) in applications like industrial color-quality inspection, where the numeric difference between two colors needs to correlate with how different they would look to a human inspector.

### Grayscale and Binary Representations

- **Grayscale**: a single intensity channel, typically derived via the luma-weighted RGB combination above (not a simple unweighted average, which would misrepresent perceived brightness).
- **Binary images**: single-bit-per-pixel representations produced by thresholding (global, e.g., Otsu's method, or adaptive/local thresholding), foundational for classical blob detection, contour extraction, and morphological operations (erosion, dilation).

### Color Space Selection Decision Flow

```mermaid
flowchart TD
    A[Vision Task] --> B{Task type?}
    B -->|Color-based segmentation under variable lighting| C[HSV: threshold on H, constrain S/V]
    B -->|Perceptual color-difference metric| D[CIELAB: Euclidean distance = Delta E]
    B -->|Compression / bandwidth-constrained transmission| E[YCbCr: subsample chroma channels]
    B -->|Edge detection / structural feature extraction| F[Grayscale / Luma channel only]
    B -->|Direct sensor I/O, display, standard CNN input| G[RGB]
    G --> H{Illumination varies significantly across dataset?}
    H -->|Yes| I[Consider converting to HSV or applying color/lighting augmentation]
    H -->|No| J[RGB sufficient as-is]
```

### Implications for Deep Learning Pipelines

**[Inference]** Most convolutional neural networks are trained and deployed directly on RGB (or occasionally grayscale) input, with the network expected to implicitly learn illumination invariance from data augmentation (random brightness/contrast/hue jitter) rather than through explicit color-space transformation — this is a departure from classical vision practice, where the explicit choice of color space was often the primary mechanism for achieving robustness. Whether explicit color-space transformation still provides benefit as CNN preprocessing (vs. relying purely on augmentation) is dataset- and architecture-dependent and not settled by a single universal result.

**[Confirmed]** Standard ImageNet-pretrained models expect RGB input normalized using specific per-channel mean/std statistics computed from the ImageNet training set; feeding a different color space (e.g., raw HSV) into such a pretrained backbone without retraining or adjusting these normalization statistics would produce meaningless activations, since the network's early filters were trained specifically to respond to RGB channel statistics.

### Practical Failure Modes

- **Hue wraparound**: hue is circular (0° and 360° represent the same red), so naive interval thresholding for a hue range that spans the wraparound point (e.g., isolating red, which straddles 0°/360°) requires special-casing (e.g., two threshold ranges combined with OR) rather than a single linear range check.
- **Gamma-unaware blending artifacts**: alpha-blending or resizing (bilinear/bicubic interpolation) performed directly on gamma-encoded sRGB values, rather than linearized values, produces subtly incorrect results at high-contrast edges — visible as slightly darker-than-expected blended regions. **[Unverified]** The practical visual significance of this effect varies by application; many production pipelines ignore it without a noticeable quality issue, while others (e.g., high-fidelity image compositing) explicitly linearize before blending.
- **Color constancy assumption failures**: any color-based recognition system implicitly assumes a level of color constancy across capture conditions; strong colored ambient lighting (e.g., sodium vapor lighting, colored LED strips) can shift the apparent hue of an object enough to break systems tuned under different illuminants, regardless of color space chosen.

**Related Topics**

- Illumination invariance and color constancy algorithms
- Otsu's method and adaptive thresholding
- White balance and color correction pipelines
- Chroma subsampling and image/video compression (JPEG, H.264)
- Data augmentation strategies for illumination robustness in CNNs
- Perceptual color-difference metrics ($\Delta E$) in quality inspection systems