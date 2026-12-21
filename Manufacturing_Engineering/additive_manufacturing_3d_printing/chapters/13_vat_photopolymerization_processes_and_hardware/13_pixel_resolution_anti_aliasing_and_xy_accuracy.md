## Pixel Resolution, Anti Aliasing and XY Accuracy


### Overview and Scope

In pixel-based vat photopolymerization (DLP projection, LCD-masked SLA/MSLA), each layer is a raster image. The size of the pixels, the way edge pixels are shaded, and the way light spreads into the resin together decide how closely the cured part matches the CAD geometry in the XY plane.

This topic covers:

1. **Pixel resolution:** how pixel pitch, build area and feature size relate, and what sampling theory says about the smallest producible detail.
2. **Anti-aliasing (AA):** how gray-level edge pixels give sub-pixel edge placement, when it works, and when it does not.
3. **XY accuracy:** how scale, offset (bloom), distortion and random error add up, and how they are measured and compensated.

**Key Points**

- **Pixel pitch is addressability, not accuracy.** Pitch sets the sampling grid. The cured edge position is set by the *dose threshold crossing* of the blurred, exposed image.
- Resolution, accuracy and precision are different properties. A printer can have a 35 µm pixel yet show 0.3 mm dimensional error because of scale, bloom or distortion.
- Anti-aliasing works through the blur of the optical and resin system. If the point-spread function is much narrower than a pixel, gray levels behave almost like binary values. If it is comparable to a pixel, gray levels move the cured contour smoothly.
- Overexposure enlarges outer dimensions and shrinks holes. The bias depends on exposure, blur and resin, so it must be calibrated per resin and exposure setting.
- XY error should be decomposed into **scale** (proportional to size), **offset** (constant per edge) and **position-dependent distortion**, because each needs a different correction.
- Corrections are applied in the slicer or firmware as per-axis scale factors, polygon contour offsets before rasterization, image pre-warping and per-pixel dose (gray-mask) correction.
- All numerical values below are typical orders of magnitude. Actual behavior varies by printer, resin, optical condition and age, so measure on your own machine.

### Terminology: Resolution, Addressability, Accuracy, Precision

| Term | Meaning in VPP | Typical Figure of Merit |
| --- | --- | --- |
| Pixel pitch (build plane) | Center-to-center spacing of projected pixels in the resin plane | µm; $p=W_{bp}/N_x$ |
| Addressability | Smallest increment by which an edge position can be commanded | $p$ (binary), finer with gray levels or scanner steps |
| Feature resolution | Smallest feature the process actually reproduces (line pair, wall, hole, gap) | Smallest resolved width in µm or mm |
| Accuracy (trueness) | Closeness of the mean measured dimension to nominal | Mean error, mm or % |
| Precision (repeatability) | Spread of repeated measurements | Standard deviation, µm |
| Bias (offset) | Constant per-edge shift, mostly from overcure | µm per side |
| Scale error | Error proportional to dimension | % or ppm |
| Distortion | Position-dependent error across the build plane | µm map |

**Example:** A 4K-class MSLA printer has a 35 µm pixel pitch, so its addressability is 35 µm without gray shading. If the cured part is 0.6% undersized and oversized by 60 µm per edge from bloom, its dimensional *accuracy* can still be hundreds of micrometers off nominal on a 50 mm part, even though its pixel pitch is small.

### Pixel Geometry and Resolution Fundamentals

#### Pitch, Pixel Density and Build Area

The pixel pitch at the build plane is the projected panel pitch for LCD systems, and the DMD pitch times the projection magnification $m$ for DLP systems:

$$p_{bp}=m\,p_{DMD}\qquad A_{build}=(N_x\,p_{bp})\times(N_y\,p_{bp})$$

Pixel density in pixels per inch follows from $PPI=25400/p$ with $p$ in µm.

| Configuration (representative) | Pixels | Pitch | Approx. PPI | Build Area |
| --- | --- | --- | --- | --- |
| 2K-class mono LCD | 2560 × 1620 | 50 µm | 508 | 128.0 × 81.0 mm |
| 4K-class mono LCD | 4098 × 2560 | 35 µm | 726 | 143.4 × 89.6 mm |
| 8K-class mono LCD | 7680 × 4320 | 28.5 µm | 891 | 218.9 × 123.1 mm |
| DLP 1080p, high magnification | 1920 × 1080 | 50 µm | 508 | 96.0 × 54.0 mm |
| DLP 1080p, low magnification | 1920 × 1080 | 25 µm | 1016 | 48.0 × 27.0 mm |

These are representative values. Panel dimensions and pitches vary by vendor and model.

The core design trade-off is **resolution versus area**. With a fixed pixel count, halving the pitch halves each build dimension and quarters the area. It also raises irradiance, because the same optical power is spread over one quarter of the area. Larger areas at fine pitch need more pixels (higher-resolution panels), optical pixel shifting, or multi-projector tiling.

Some DMDs use a diamond (45°-rotated) pixel array, whose effective Cartesian sampling differs from a square grid. Use the manufacturer's mapping when computing pitch along the X and Y axes.

#### Sampling Theory: Nyquist Limit

A raster of pitch $p$ can represent spatial frequencies up to the Nyquist frequency:

$$f_N=\frac{1}{2p}$$

For $p=35\,\mu m$, $f_N=1/(70\,\mu m)\approx14.3$ line pairs/mm. A line pair therefore needs at least two pixels (one exposed, one unexposed). In practice, resin bloom, blur and the dose threshold mean that reliably separated features need several pixels. Typical printable minimums are listed under Practical Feature-Size Guidance.

#### Pixel Aperture, Fill Factor and Blur (MTF)

Each pixel is a finite aperture, not a point. For a square aperture of width $a$, the modulation transfer function (MTF, the contrast retained at spatial frequency $f$) is a sinc function:

$$MTF_{pix}(f)=\left|\frac{\sin(\pi a f)}{\pi a f}\right|$$

Optical defocus, scattering in the vat window, film and resin, and lateral light spread add blur. If this blur is approximated by a Gaussian of standard deviation $\sigma$, its MTF is:

$$MTF_{blur}(f)=e^{-2\pi^2\sigma^2 f^2}$$

The system MTF is the product of the stage MTFs. At Nyquist for a fully filled aperture ($a=p$), $MTF_{pix}=2/\pi\approx0.64$ already. For a blur of $\sigma=0.5p$:

$$MTF_{blur}(f_N)=e^{-2\pi^2(0.25)/4}\approx0.29\qquad MTF_{sys}(f_N)\approx0.64\times0.29\approx0.19$$

So at the pixel-limited cutoff, only about one fifth of the contrast remains. A threshold process (resin) then has little margin, which is one reason practical feature sizes are larger than 2 pixels.

**Fill factor** is the fraction of the pixel area that transmits or reflects light. DMDs have a high fill factor (device-dependent). LCD panels have a black matrix and electrodes between pixels that lower the fill factor and can imprint a faint grid pattern ("screen-door" texture) on cured surfaces. Blur and AA reduce its visibility.

#### Laser Vector-Scan Contrast

Laser SLA has no pixel grid. Resolution is governed by the focused spot size, the cured line width (which depends on dose and resin) and scanner addressability. A 16-bit scanner command over a 300 mm field has a step of about $300/65536\approx4.6\,\mu m$, far finer than a typical 80–150 µm spot. Laser XY error therefore comes mostly from calibration (scale and distortion tables) and spot-size compensation, not from quantization.

### From Pixel Image to Cured Geometry

#### Process Chain

The cured contour is the set of locations where the accumulated dose at the bottom of the layer reaches the gelation threshold. The chain is:

1. Layer raster (gray values, 0–255)
2. Display or DMD transfer function (gamma, PWM) giving a relative dose per pixel
3. Optical blur (lens MTF, defocus, collimation spread, window and film thickness)
4. Resin scattering and lateral light spread
5. Threshold (Beer–Lambert attenuation and gelation threshold)

#### Edge Model with Gaussian Blur

Consider a straight edge, with the exposed half-plane at $x<0$. After Gaussian blur of standard deviation $\sigma$, the surface dose at position $x$ (positive outside the nominal edge) is:

$$E(x)=\frac{E_0}{2}\,\mathrm{erfc}\!\left(\frac{x}{\sqrt{2}\,\sigma}\right)$$

For a layer of thickness $h$, the surface dose that just gels the layer bottom is $E_{th}=E_c\,e^{h/D_p}$, where $E_c$ is the critical exposure and $D_p$ the penetration depth (resin properties). Define the overcure ratio:

$$r=\frac{E_0}{E_{th}}=e^{(C_d-h)/D_p}$$

with $C_d=D_p\ln(E_0/E_c)$ the cure depth. Setting $E(x)=E_{th}$ gives the contour offset:

$$x_c=\sqrt{2}\,\sigma\,\mathrm{erfc}^{-1}\!\left(\frac{2}{r}\right)$$

Key consequences of this first-order model (a simplification that ignores depth-dependent spreading and interlayer contributions [Inference]):

- At $r=2$, the contour sits exactly at the nominal edge ($x_c=0$). This corresponds to an overcure of $D_p\ln2$ beyond the layer thickness.
- For $r>2$ the part grows outward (bloom). For $1<r<2$ the part is undersized.
- The offset scales with $\sigma$, so blur converts overexposure into dimensional error.

**Example:** Offset for $\sigma=20\,\mu m$.

```python
import numpy as np
from scipy.special import erfcinv

def contour_offset_um(r, sigma_um):
    # positive = cured edge lies outside the nominal mask edge
    return sigma_um * np.sqrt(2.0) * erfcinv(2.0 / r)

for r in (1.5, 2.0, 4.0, 8.0):
    print(f"r = {r:>3}: offset = {contour_offset_um(r, 20.0):+6.1f} um")
```

**Output**

```text
r = 1.5: offset =   -8.6 um
r = 2.0: offset =   +0.0 um
r = 4.0: offset =  +13.5 um
r = 8.0: offset =  +23.0 um
```

#### Thin Features and Gaps

- A narrow exposed line of width $w$ reaches a peak dose $E_0\,\mathrm{erf}\!\big(w/(2\sqrt{2}\sigma)\big)$. Narrow lines under-cure unless $r$ is large enough, which is why they are fragile and tend to be too wide when overexposed.
- A gap of width $w$ between two large exposed regions receives a center dose $E_0\,\mathrm{erfc}\!\big(w/(2\sqrt{2}\sigma)\big)$ and fuses when $r\,\mathrm{erfc}\!\big(w/(2\sqrt{2}\sigma)\big)\ge1$. For $r=4$ and $\sigma=20\,\mu m$, gaps narrower than about 46 µm close in this model, even if they span more than one pixel.
- Holes shrink by about twice the per-edge bloom. This is why holes are consistently undersized and outer dimensions oversized.

#### Blur and Bias Contributors

| Contributor | Effect on XY | Typical Control |
| --- | --- | --- |
| Lens defocus or low MTF (DLP) | Softer edges, larger $\sigma$ | Focus the projector; use a telecentric UV lens |
| Collimation spread (MSLA) | Blur and edge shift, $\delta\approx t\tan\theta_c/n$ | Better collimation, thinner glass stack |
| Window and film thickness | Added path length, spread | Thin film, flat window |
| Resin scattering (fillers, pigments) | Broad lateral halo, large $\sigma$ | UV absorber or dye, lower filler loading |
| Overexposure ($r\gg2$) | Outward bloom of outer edges | Exposure calibration, XY offset compensation |
| Light leakage (low contrast) | Background cure on flat areas | Lower irradiance, absorber |
| LCD pixel grid and black matrix | Screen-door texture | Slight blur, AA, correct focus |
| Polymerization and post-cure shrinkage | Proportional size loss | Scale factor |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Anti-aliased edge, blurred dose profile and cure contour">
<title>Anti-Aliased Edge, Dose Profile and Cure Contour (svg_diagram)</title>
<text x="10" y="24" font-size="15" font-weight="bold" fill="currentColor">Anti-Aliased Edge, Dose Profile and Cure Contour (svg_diagram)</text>
<text x="10" y="80" font-size="12" fill="currentColor">Layer image</text>
<rect x="140" y="50" width="80" height="50" fill="currentColor" fill-opacity="0" stroke="currentColor" stroke-width="1.5" />
<rect x="220" y="50" width="80" height="50" fill="currentColor" fill-opacity="0" stroke="currentColor" stroke-width="1.5" />
<rect x="300" y="50" width="80" height="50" fill="currentColor" fill-opacity="0.75" stroke="currentColor" stroke-width="1.5" />
<rect x="380" y="50" width="80" height="50" fill="currentColor" fill-opacity="1" stroke="currentColor" stroke-width="1.5" />
<rect x="460" y="50" width="80" height="50" fill="currentColor" fill-opacity="1" stroke="currentColor" stroke-width="1.5" />
<rect x="540" y="50" width="80" height="50" fill="currentColor" fill-opacity="1" stroke="currentColor" stroke-width="1.5" />
<text x="180" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=0</text>
<text x="260" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=0</text>
<text x="340" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=191</text>
<text x="420" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=255</text>
<text x="500" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=255</text>
<text x="580" y="118" font-size="11" text-anchor="middle" fill="currentColor">G=255</text>
<line x1="320" y1="44" x2="320" y2="305" stroke="currentColor" stroke-width="1.2" stroke-dasharray="5,4" />
<text x="326" y="42" font-size="11" fill="currentColor">true edge (75% coverage in pixel 3)</text>
<text x="10" y="225" font-size="12" fill="currentColor">Blurred dose</text>
<line x1="140" y1="265" x2="620" y2="265" stroke="currentColor" stroke-width="1" />
<line x1="140" y1="165" x2="140" y2="265" stroke="currentColor" stroke-width="1" />
<path d="M140,265 L240,265 C285,265 295,255 330,225 C365,195 375,175 420,175 L620,175" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="225" x2="620" y2="225" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="626" y="229" font-size="11" fill="currentColor">E_th</text>
<text x="626" y="179" font-size="11" fill="currentColor">E_0</text>
<circle cx="330" cy="225" r="4" fill="currentColor" />
<line x1="330" y1="225" x2="330" y2="305" stroke="currentColor" stroke-width="1.2" stroke-dasharray="2,3" />
<text x="338" y="300" font-size="11" fill="currentColor">cure contour (dose = E_th)</text>
<text x="10" y="322" font-size="11" fill="currentColor">Schematic: gray level of the edge pixel and the blur determine where the dose curve crosses the threshold.</text>
</svg>

### Anti-Aliasing

#### Why Aliasing Appears

Rasterizing a smooth boundary onto a binary pixel grid produces staircase edges ("jaggies"). On a curve or inclined edge, the error between the true boundary and the pixelized one is up to about half a pixel, and the edge position is quantized to the pixel grid. Aliasing has two main effects in VPP:

- **XY geometry:** visible stair-steps on diagonal and curved edges, and dimensional quantization of $\pm p/2$ per edge.
- **Surface texture:** periodic ridges that can interact with the LCD pixel grid (moiré-like patterns).

This is separate from the Z-direction staircase caused by finite layer thickness, which adds to it on inclined surfaces.

#### How Gray-Level Anti-Aliasing Works

Edge pixels are given a gray level proportional to the fraction of the pixel area covered by the part ("coverage" $c$ between 0 and 1). The dose of that pixel becomes about $c\,E_0$. After the blur described above, the cured contour moves continuously with $c$, which allows sub-pixel edge placement.

The edge position change per unit dose change follows from the dose slope at the contour. For a Gaussian-blurred edge:

$$\frac{dE}{dx}=-\frac{E_0}{\sqrt{2\pi}\,\sigma}\,e^{-x^2/(2\sigma^2)}$$

so $\Delta x\approx\Delta E/|dE/dx|$. A steeper slope (smaller $\sigma$) means a given gray-level step moves the contour by less in position but depends more strongly on dose noise. A shallower slope gives more gradual position control.

**Regimes**, depending on the ratio of blur to pixel pitch (boundaries are approximate [Inference]):

| Blur Regime | Behavior | Consequence |
| --- | --- | --- |
| $\sigma\ll p$ (very sharp) | The gray pixel cures fully or not at all depending on whether $cE_0$ exceeds $E_{th}$ | AA acts like a 1-bit decision; little sub-pixel benefit |
| $\sigma\approx0.3$–$1\,p$ | Contour moves smoothly with coverage | AA is most effective |
| $\sigma\gg p$ | Edges are soft regardless of AA | Small features smeared; AA unnecessary |

Because of the threshold, only gray levels above about $E_{th}/E_0$ (that is, $255/r$ in gray value) matter for the sharp-system limit. With strong overcure ($r$ large), a large share of the gray range is effectively unused, and edge pixels with modest coverage cure completely, dilating the part. AA therefore works best together with correct, not excessive, exposure.

#### AA Methods

| Method | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Exact area coverage | Compute analytic pixel coverage of the polygon | Accurate, no noise | More computation for complex contours |
| Supersampling (SSAA) | Render at $N\times N$ subsamples per pixel and average | Simple, robust; 4×–16× is common | Cost grows as $N^2$; finite coverage levels |
| Gaussian or box blur of binary image | Low-pass filter the 1-bit image | Cheap | Blurs everywhere, can close fine gaps and soften corners |
| Edge-only gradient | Gray applied only at boundary pixels | Preserves interior dose | Needs a reliable edge detector |
| Optical sub-pixel shifting | Multiple shifted sub-frames per layer | True higher addressability | Needs shifting hardware and sync |

Supersampling levels are expressed as sample counts per pixel. They give $N^2+1$ discrete coverage values per pixel. With 8×8 subsamples there are 65 levels, which is already finer than most practical dose repeatability.

#### Dose-Domain Gray Mapping

AA coverage is linear in dose, but displays are not. A relative transmission $T(G)$ of an LCD panel (or the DMD PWM response) is generally a nonlinear function of the gray value $G$. To place coverage $c$ at the correct dose, invert the measured response:

$$G=T^{-1}\!\big(c\cdot T(255)\big)$$

Measure $T(G)$ by projecting uniform patches at several gray levels and recording irradiance at the build plane (see the measurement guidance below). The same inversion should be used for flat-field gray-mask correction (a per-pixel gain map derived from a measured irradiance map to equalize dose across the build plane), and the two corrections must be combined in the dose domain rather than by multiplying gray values directly.

**Example:** Supersampled coverage of an arbitrary shape, converted to gray values.

```python
import numpy as np

def coverage(shape, inside, ss=8):
    """Fraction of each pixel covered by region `inside(X, Y)`.
    Pixel (row i, col j) spans [j, j+1] x [i, i+1]; subsamples at fine-grid centers."""
    rows, cols = shape
    off = (np.arange(ss) + 0.5) / ss
    xs = (np.arange(cols)[:, None] + off[None, :]).ravel()
    ys = (np.arange(rows)[:, None] + off[None, :]).ravel()
    Y, X = np.meshgrid(ys, xs, indexing="ij")
    return inside(X, Y).reshape(rows, ss, cols, ss).mean(axis=(1, 3))

def to_gray(cov, T_lut):
    """T_lut: length-256 relative transmission vs gray level, increasing, T_lut[255] = 1."""
    return np.rint(np.interp(cov, T_lut, np.arange(256))).astype(np.uint8)

# Straight vertical edge at x = 2.25 pixels, material on the right (x >= 2.25)
cov = coverage((1, 6), lambda X, Y: X >= 2.25, ss=8)
lin_lut = np.linspace(0.0, 1.0, 256)          # ideal linear display
print("coverage:", cov[0])
print("gray    :", to_gray(cov, lin_lut)[0])
```

**Output**

```text
coverage: [0.   0.   0.75 1.   1.   1.  ]
gray    : [  0   0 191 255 255 255]
```

For a real panel, replace `lin_lut` with the measured response. A strongly nonlinear $T(G)$ would otherwise place the edge pixel at the wrong dose.

#### AA Pipeline in the Slicer

```mermaid
flowchart LR
    A["Mesh slice contours<br/>(vector polygons)"] --> B["Contour offset<br/>(XY bias compensation)"]
    B --> C["Scale and geometric<br/>pre-warp"]
    C --> D["Rasterize with<br/>area coverage or SSAA"]
    D --> E["Gray mapping<br/>(inverse T(G) LUT)"]
    E --> F["Flat-field gray-mask<br/>in dose domain"]
    F --> G["Encode layer image<br/>(slice file format)"]
```

Doing the bias offset and warp on vector contours *before* rasterization keeps sub-pixel precision. Offsetting a raster image by whole pixels (morphological erosion or dilation) forces compensation to be quantized to the pixel pitch.

#### Limitations and Pitfalls

- **Bit depth:** some displays or file formats store fewer than 8 bits per pixel, and some firmware re-quantizes images. Check the file-format specification and verify with a gray ramp test print.
- **Firmware processing:** some printers apply their own image blur or gray conversion. Combining slicer AA and firmware AA can over-blur small features (behavior varies by machine).
- **Display leakage and nonlinearity:** low gray values may transmit more or less light than linear scaling suggests, particularly at the dark end.
- **Excess AA:** strong blur-based AA closes small holes, rounds sharp corners and bloats thin text.
- **Edge pixels in thin features:** a feature narrower than about two pixels may never reach threshold, regardless of its coverage values.
- **Dose noise:** LED power ripple, PWM aliasing and temperature drift limit how finely sub-pixel position can actually be repeated. In practice, repeatable positioning is a fraction of a pixel rather than $p/255$ [Inference].

### XY Accuracy

#### Error Model

For a nominal dimension $L_n$ measured as $L_m$, a useful decomposition is:

$$L_m=s\,L_n+b+\epsilon(x,y)+\eta$$

where $s$ is the scale factor (from magnification error and shrinkage), $b$ is the total offset (twice the per-edge bloom for an external dimension), $\epsilon(x,y)$ is the position-dependent distortion, and $\eta$ is random error. Systematic terms are corrected by calibration. Random terms set the achievable tolerance after calibration.

**Quantization error without AA.** If each edge position is uniformly distributed within $\pm p/2$, the standard deviation per edge is $p/\sqrt{12}\approx0.29p$. A dimension spanning two edges then has:

$$\sigma_L=\sqrt{2}\,\frac{p}{\sqrt{12}}=\frac{p}{\sqrt{6}}\approx0.41\,p$$

For $p=35\,\mu m$, $\sigma_L\approx14\,\mu m$. Anti-aliasing reduces this term substantially, to the extent that the process can repeat sub-pixel contour placement.

#### Sources of XY Error

| Source | Nature | Signature | Compensation |
| --- | --- | --- | --- |
| Pixel quantization | Random-like, bounded | $\pm p/2$ jitter on edges | Anti-aliasing |
| Overcure and bloom | Systematic offset | Outer larger, holes smaller | Contour offset, exposure tuning |
| Magnification or pitch error | Scale | Error proportional to size | Per-axis scale factor |
| Resin shrinkage (cure and post-cure) | Scale (can be anisotropic) | Parts undersized | Scale factor per resin |
| Lens distortion, keystone | Distortion | Barrel, pincushion, trapezoid | Pre-warp (polynomial or homography) |
| MSLA collimation and parallax | Distortion and scale | Radial shift growing toward edges | Pre-warp, better collimation |
| Irradiance non-uniformity | Position-dependent bias | Bloom varies across plate | Flat-field gray-mask |
| Panel or window flatness, film wrinkles | Distortion, local | Local distortion or blur | Replace or re-tension film |
| Thermal drift | Scale (small), dose drift | Changes after warm-up | Warm-up, closed-loop power |
| Peel forces, support compliance | Distortion (part deformation) | Warp, sags, tilt | Supports, orientation, lift speed |
| Washing and post-cure | Swelling, shrinkage | Dimensions change over time | Standardize post-process |

#### MSLA Parallax Sensitivity

In an MSLA stack, light crossing a transparent layer of thickness $t$ and refractive index $n$ at incidence angle $\theta$ is displaced laterally by:

$$\Delta x=t\,\tan\!\left(\arcsin\frac{\sin\theta}{n}\right)$$

For $t=2\,\mathrm{mm}$ of glass ($n\approx1.5$) and $\theta=5^\circ$:

$$\Delta x\approx2\times\tan(3.33^\circ)\approx0.116\,\mathrm{mm}$$

If the chief ray angle grows with distance from the optical axis, this shift acts like a position-dependent magnification, which appears as scale and distortion error. This first-order geometric estimate ignores diffraction and the exact stack. It shows why a collimated, uniform-angle light source and a thin glass stack matter for accuracy.

#### Error Budget Example

Consider an external dimension of 50 mm on a 35 µm pixel printer.

**Before compensation** (systematic terms):

- Scale error: $-0.3\%$ of 50 mm $=-150\,\mu m$
- Bloom: $+60\,\mu m$ per edge $=+120\,\mu m$ total
- Net systematic error: $-30\,\mu m$

The two terms nearly cancel at 50 mm. The same printer would be $+120\,\mu m$ off at a very small dimension and about $-180\,\mu m$ off at 100 mm ($-300+120$). A single-size calibration cube can therefore hide a large error that appears at other sizes. Scale and offset must be separated by measuring features of several sizes.

**After compensation** (residual random-like terms, 1σ):

| Residual Term | σ (µm) |
| --- | --- |
| Scale residual (0.05% of 50 mm) | 25 |
| Bias residual | 10 |
| Distortion residual | 15 |
| Process random variation | 25 |
| Quantization (with AA) | 5 |

Treating these as independent, the root-sum-square is:

$$\sigma_{tot}=\sqrt{25^2+10^2+15^2+25^2+5^2}=\sqrt{1600}=40\,\mu m$$

A $\pm2\sigma$ interval is about $\pm80\,\mu m$ for this dimension. These figures are an illustrative budget, not a measurement of any specific machine.

#### Laser SLA Accuracy Notes

- Scanner scale, orthogonality and field distortion are corrected with a measured grid lookup table.
- **Beam (spot) compensation:** because the cured line has finite width $L_w$, border vectors are offset inward by about half the line width so the part is not oversized. The line width depends on dose and resin ($L_w=B\sqrt{C_d/(2D_p)}$ in the Jacobs model, with $B$ the $1/e^2$ beam diameter), so the offset is only valid for the exposure it was calibrated at.
- Spot size and obliquity vary with scan angle, so accuracy may degrade toward the corners of the field unless dynamic focus and position-dependent power compensation are used.

### Compensation Strategies

#### Overall Calibration Workflow

```mermaid
flowchart TD
    A["Print calibration plate<br/>multi-size features and grid"] --> B["Post-process and measure<br/>caliper, microscope or scanner"]
    B --> C["Fit scale and offset<br/>L_meas = s x L_nom + b"]
    B --> D["Fit position error field<br/>polynomial or homography"]
    C --> E["Apply per-axis scale and<br/>contour offset in slicer"]
    D --> F["Apply image pre-warp"]
    E --> G["Re-print validation part"]
    F --> G
    G --> H{"Within tolerance?"}
    H -- "No" --> A
    H -- "Yes" --> I["Log baseline with resin lot"]
```

#### 1. Exposure and Process Tuning (reduce the problem first)

- Choose an exposure that gives acceptable layer adhesion without large $r$ (excess overcure).
- Add or increase a UV absorber or dye to reduce lateral light spread and $D_p$, which reduces bloom at the cost of longer exposure.
- Maintain focus and clean, flat optics, and keep a stable operating temperature.
- Standardize washing and post-cure, because swelling and shrinkage change dimensions.

#### 2. Separating Scale and Offset

Print features of several sizes (for example, widths of 5, 10, 20 and 40 mm), measure after the standard post-process, and fit a straight line of measured versus nominal:

```python
import numpy as np

nominal  = np.array([5.0, 10.0, 20.0, 40.0])      # mm, CAD values
measured = np.array([5.08, 10.04, 19.96, 39.80])  # mm, measured after post-cure

s, b = np.polyfit(nominal, measured, 1)
print(f"scale = {s:.4f}, offset = {b:.3f} mm")
print(f"slicer scale factor = {1/s:.4f}")
print(f"per-side XY bias = {b/2:.3f} mm")
```

**Output**

```text
scale = 0.9920, offset = 0.120 mm
slicer scale factor = 1.0081
per-side XY bias = 0.060 mm
```

To print a target dimension $D$, the slice width should satisfy $s\,w+b=D$, which gives:

$$w=\frac{D-b}{s}$$

Fit X and Y separately. Differences between axes point to non-square projection, anisotropic shrinkage or direction-dependent distortion. External dimensions (positive bias) and internal dimensions such as holes and slots (negative bias) should be fitted separately, since their offsets often differ.

#### 3. Contour Offset (Bloom Compensation)

- Offset external contours inward and internal contours (holes) outward by the per-edge bias, applied to the vector polygons before rasterization.
- The needed offset is typically a fraction of a pixel to a few pixels. For a 60 µm bias on a 35 µm pitch, that is about 1.7 pixels, so sub-pixel precision matters.
- Thin walls and small features may need a different offset than large surfaces, because the effective bias depends on feature size (see the thin feature and gap model above).

#### 4. Geometric Pre-Warp (Distortion Compensation)

Print or project a regular grid of marks, measure their positions, and fit a mapping from commanded position to printed position. Pre-warp the layer image so the printed result lands at the desired position. Common models are a homography (8 parameters, for keystone and tilt) and a low-order 2D polynomial (for barrel, pincushion and collimation effects). Use at least as many well-spread control points as model terms. A 3rd-order polynomial has 10 terms per axis, so a 9×9 grid is a comfortable choice.

```python
import numpy as np
from scipy.ndimage import map_coordinates

S = 1000.0  # coordinate scale (pixels) for numerical conditioning

def _terms(x, y, order):
    x, y = x / S, y / S
    return np.stack([x**i * y**j for i in range(order + 1)
                     for j in range(order + 1 - i)], axis=-1)

def fit_warp(cmd_xy, meas_xy, order=3):
    """Fit F: commanded pixel position -> printed (measured) pixel position.
    cmd_xy, meas_xy: (N, 2) arrays in pixel units."""
    A = _terms(cmd_xy[:, 0], cmd_xy[:, 1], order)
    cx, *_ = np.linalg.lstsq(A, meas_xy[:, 0], rcond=None)
    cy, *_ = np.linalg.lstsq(A, meas_xy[:, 1], rcond=None)
    return cx, cy

def prewarp(layer, cx, cy, order=3):
    """Display image D(c) = desired(F(c)): each displayed pixel shows the content
    that should land where that pixel actually prints."""
    rows, cols = layer.shape
    Y, X = np.mgrid[0:rows, 0:cols].astype(float)
    A = _terms(X.ravel(), Y.ravel(), order)
    Xm = (A @ cx).reshape(rows, cols)
    Ym = (A @ cy).reshape(rows, cols)
    return map_coordinates(layer, [Ym, Xm], order=1, mode="constant", cval=0)
```

Resample gray (anti-aliased) data with bilinear interpolation or better, and apply the warp in the dose domain. Warping a binary image and then anti-aliasing is preferable to warping a pre-quantized binary raster, because it avoids adding a second layer of quantization. Always validate by re-printing and re-measuring.

#### 5. Dose Uniformity

Because bloom depends on dose, irradiance non-uniformity across the plate produces position-dependent XY bias. Flat-field gray-mask correction (see the gray mapping section) equalizes dose across the plate and should be applied before final bias calibration, so that the fitted offset is valid everywhere.

#### 6. Design-for-Print Guidelines

- Orient critical dimensions along pixel axes where possible, since features aligned with the grid have the least aliasing.
- Place critical features near the plate center where irradiance, collimation and distortion are best.
- Add compensation for holes (larger CAD diameter), and design press-fit or clearance with calibrated offsets rather than nominal values.
- Allow for thin-feature behavior: very small gaps may fuse and very thin walls may not form.
- Avoid very large flat areas at a single height when bloom, peel forces or suction are a concern.

### Metrology and Calibration Test Prints

#### Test Patterns

| Pattern | Measures | Notes |
| --- | --- | --- |
| Line-pair ladder (decreasing width and spacing) | Feature resolution, bloom, fused gaps | Examine under magnification |
| Hole array (decreasing diameter) | Minimum open hole, hole bias | Check that holes are clear of resin |
| Pin and wall arrays | Minimum standing feature, strength | Use consistent supports and orientation |
| Multi-size rectangles or cubes | Scale and offset (regression) | At least four sizes, X and Y separately |
| Grid of marks or crosses | Distortion field | Larger plate coverage improves the fit |
| Gray ramp or step patches | Display response $T(G)$ and AA effect | Compare cured height or width vs gray level |
| Circles and diagonals | AA quality, stair-stepping | Inspect surface texture |

#### Measurement Practice

1. Use a consistent, fully defined post-process (wash, dry, post-cure) and measure after a fixed rest time, because dimensions can change with cure state and temperature.
2. Choose an instrument with resolution well below the tolerance. Digital calipers are adequate for coarse checks, while a calibrated microscope, optical comparator, CMM or structured-light scanner is better for sub-100 µm work.
3. Measure each feature in multiple places, repeat prints, and compute mean and standard deviation. Include print position on the plate as a recorded variable.
4. Separate measurement uncertainty from process variation (for example, with a repeatability study of the instrument).
5. Record machine state: resin lot, temperature, exposure settings, operating hours and film or window age.
6. Re-run calibration after changing resin, exposure, optics, window or film.

#### Statistics for Reporting

Report the mean error (accuracy), standard deviation (precision), and the number of samples. For tolerance-driven work, a process capability index such as $C_{pk}=\min\!\big(\frac{USL-\mu}{3\sigma},\frac{\mu-LSL}{3\sigma}\big)$ states whether the compensated process fits within upper and lower specification limits.

### Practical Feature-Size Guidance

These are typical ranges for 30–50 µm pitch MSLA and similar DLP systems with a standard 25–100 µm layer height. They depend strongly on resin, exposure, supports and orientation [Inference]:

| Feature | Typical Practical Minimum | Dominant Limitation |
| --- | --- | --- |
| Free-standing wall | About 0.3–0.6 mm | Dose threshold, strength, peel |
| Gap or slot between features | About 0.2–0.4 mm | Fusing from bloom and scatter |
| Open vertical hole diameter | About 0.3–0.6 mm | Hole shrinkage from bloom, resin drainage |
| Pin diameter | About 0.3–0.8 mm | Strength, aspect ratio |
| Embossed or engraved detail | About 0.2–0.4 mm line width | Pixel pitch, bloom, AA |

Laser vector-scan SLA has a cured line width often on the order of 100–300 µm in standard resins and is limited by spot size and dose. Two-photon polymerization achieves sub-micrometer voxels by a different mechanism.

### Troubleshooting Matrix

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Holes undersized, outer dimensions oversized | Bloom from overexposure and blur | Reduce exposure; apply contour offset; add absorber |
| Error grows with part size | Scale error (magnification, shrinkage) | Fit and apply per-axis scale factor |
| Error varies with plate location | Distortion, parallax or irradiance non-uniformity | Pre-warp; flat-field gray-mask; check collimation |
| X and Y errors differ | Non-square projection, anisotropic shrinkage | Separate X and Y scale factors |
| Jagged diagonals and curves | AA off or too coarse | Enable AA at 4×–8× or exact coverage; verify bit depth |
| AA has little visible effect | Sharp system (small $\sigma$), heavy overcure, or firmware discarding gray | Run a gray ramp test; reduce exposure; check file format |
| Corners rounded, small text filled | Too much blur or over-exposure | Reduce AA blur and exposure; check focus |
| Fine gaps fused | Bloom exceeds gap width | Widen gap in CAD; reduce exposure |
| Visible LCD pixel grid on surfaces | Black-matrix pattern, little blur | Enable AA; small optical blur; check focus |
| Dimensions drift with time or temperature | Thermal or source drift, film wear | Warm-up; closed-loop power; recalibrate |
| Dimensions change after storage | Incomplete cure, swelling, creep | Standardize post-cure and measure after rest time |

### Selection and Trade-offs

| Decision | Favors | Cost |
| --- | --- | --- |
| Smaller pixel pitch | Finer detail, less quantization | Smaller build area, longer print time for the same part, tighter focus and blur requirements |
| Higher AA level | Smoother edges, finer edge placement | Small feature softening, more computation, depends on blur regime |
| Lower exposure | Less bloom, better small features | Weaker adhesion, higher risk of under-cure and delamination |
| UV absorber or dye | Less lateral spread, sharper features | Longer exposure, reduced cure depth |
| Strong calibration (scale, offset, warp) | Accuracy over the plate | Calibration effort per resin and exposure; must be repeated after changes |
| Collimated high-quality optics | Lower distortion and blur | Cost and complexity |

**Conclusion**

Pixel pitch sets how finely a boundary can be placed, but XY accuracy is determined by the full chain from raster to cured part: the display transfer function, optical blur, the cure threshold, resin shrinkage and geometric distortion. Anti-aliasing recovers sub-pixel edge placement only when the system blur is comparable to the pixel size and the exposure is not heavily overcured. Dimensional accuracy is achieved by decomposing the error into scale, offset and distortion terms, measuring them with multi-size and grid test prints, and correcting them on vector contours before rasterization. Residual error is then dominated by process repeatability. Treat all numbers here as starting points and validate on your own machine and resin.

**Related Topics**

- Working curve calibration (cure depth, critical exposure, penetration depth) and exposure ladders
- Irradiance uniformity mapping and flat-field gray-mask correction
- Light source, collimation and telecentric projection optics design
- DMD architecture, PWM gray-scale and optical pixel shifting
- LCD panel characterization (transmission, gamma, ageing) for MSLA
- Resin shrinkage, post-cure behavior and anisotropic dimensional change
- Slicer contour offsetting, vector rasterization and slice file formats
- Layer thickness, Z-staircase effect and surface finish
- Design for vat photopolymerization (hole compensation, tolerances, wall thickness)
- Dimensional metrology: calipers, optical comparators, CMM and 3D scanning