## Bead Geometry Modeling, Overlap and Layer Height


### Overview

In **Directed Energy Deposition (DED)**, a focused energy source melts a small region of the workpiece while material (powder or wire) is fed into it. The solidified result along the travel direction is a **bead** (also called a track). Its cross-section is the basic building block of every wall, block, and cladded surface. Three connected questions govern the geometry of any DED part:

1. **Bead geometry**: what width $w$, height $h$, and cross-sectional area $A_b$ does a single bead have for a given set of process parameters?
2. **Overlap**: how far apart (center-to-center spacing $d$) should neighboring beads be so the layer is filled without voids or humps?
3. **Layer height**: how far must the deposition head move up ($\Delta z$) between layers so the standoff stays constant and the process remains stable?

These questions are coupled through conservation of volume. The material delivered per unit length of travel fixes the bead area, the bead width fixes the allowed spacing, and the area divided by the spacing fixes the layer height.

**Key Points**

- **Mass balance sets area**: the bead cross-section follows from feed rate, travel speed, and capture efficiency, almost independently of the bead's detailed shape.
- **Energy per unit length sets width**: bead width depends mainly on power, travel speed, and beam or arc size, together with the thermal and wetting behavior of the alloy.
- **Profile models trade accuracy for simplicity**: parabola, circular arc, cosine, and Gaussian models are used to link $w$, $h$, and $A_b$, and the choice changes the predicted area by around 10% or more for tall beads.
- **Flat-top spacing**: for a parabolic bead, area conservation gives $d = \tfrac{2}{3}w$ (an overlap of about one third of the width), and this spacing produces a layer height equal to the single-bead height.
- **Layer height is a derived quantity**: $t_{layer} = A_b / d$. It is not freely chosen, and the head's vertical increment $\Delta z$ must match it.
- **Stability of layer growth depends on the process**: some processes self-correct standoff errors, some leave them unchanged, and some amplify them. The last two need closed-loop height control.
- **All models are approximations**: measured bead profiles must be used to calibrate any model before building parts.

### Single-Bead Geometry

#### Cross-section parameters

| Symbol | Meaning |
| --- | --- |
| $w$ | Bead width at the substrate surface |
| $h$ | Bead height above the substrate (or previous layer) surface |
| $A_b$ | Cross-sectional area of deposited material above the original surface |
| $p$ | Penetration (remelt) depth below the original surface |
| $A_m$ | Cross-sectional area of remelted substrate below the original surface |
| $\alpha$ | Contact (wetting) angle between the bead edge and the surface |
| $D$ | Dilution (fraction of the final bead that came from the substrate) |

Dilution, in terms of the cross-sectional areas, is:

$$D = \frac{A_m}{A_m + A_b}$$

Low dilution preserves the feedstock composition (important for cladding and graded materials), while some remelt of the previous layer ($p > 0$) is needed to achieve fusion between layers. Typical targets for interlayer remelt are a fraction of the layer height, but the appropriate value depends on the alloy and the application. [Unverified: commonly quoted ranges vary between sources.]

#### Mass balance

Assuming negligible evaporation, the deposited area per unit length follows from the material delivered per unit length of travel.

For powder with feed rate $\dot{m}_{feed}$, catchment efficiency $\eta_c$ (the fraction of fed powder that ends up in the deposit), deposit density $\rho$, and travel speed $v_t$:

$$A_b = \frac{\eta_c\,\dot{m}_{feed}}{\rho\,v_t}$$

For wire of diameter $d_w$ and feed speed $v_{wf}$, with essentially complete capture ($\eta_d \approx 1$):

$$A_b = \frac{\pi d_w^2}{4}\,\frac{v_{wf}}{v_t}\,\eta_d$$

The ratio of feed rate to travel speed is therefore the primary control over area. Porosity and evaporation losses are second-order corrections.

#### Width scaling from heat input

The width of the melt pool, and therefore of the bead, depends on how much energy per unit length enters the surface. A classical estimate is the Rosenthal solution for a moving point source on a thick plate. In its high-speed form, the peak temperature at a lateral distance $y$ from the track centerline is:

$$T_p - T_0 = \frac{2\,\eta P}{\pi e\,\rho c_p\,v_t\,y^2}$$

Setting $T_p = T_m$ gives the half-width of the molten region, and the full width is:

$$w \approx \sqrt{\frac{8\,\eta P}{\pi e\,\rho c_p\,(T_m - T_0)\,v_t}}$$

where $\eta$ is the absorbed fraction of power $P$, $e$ is Euler's number, $\rho c_p$ is the volumetric heat capacity, $T_m$ is the melting temperature, and $T_0$ is the initial temperature. The key scaling is $w \propto \sqrt{\eta P / v_t}$. This estimate ignores latent heat, convection, beam size, and heat accumulation, and it is best used for trends and for checking the order of magnitude. [Inference: measured widths commonly differ from the Rosenthal estimate, particularly at low speeds and with large beams.]

#### Typical parameter effects

| Parameter increased | Width $w$ | Height $h$ | Area $A_b$ | Dilution $D$ |
| --- | --- | --- | --- | --- |
| Power (or arc current) | Increases | Slight decrease, as the bead flattens | Roughly unchanged at fixed feed | Increases |
| Travel speed | Decreases | Decreases | Decreases | Decreases |
| Feed rate (powder or wire) | Slight increase | Increases | Increases | Decreases |
| Beam or arc spot size | Increases | Decreases at fixed area | Unchanged at fixed feed | Decreases (lower intensity) |
| Standoff (powder processes) | Changes with focus position | Changes with catchment | Changes with catchment | Varies |
| Substrate preheat or interpass temperature | Increases | Decreases | Unchanged | Increases |

Because the area depends on the feed-to-speed ratio and the width on the energy-to-speed ratio, height follows from both: a high feed-to-speed ratio with a narrow pool gives tall beads, and a high energy input with the same feed gives wide, flat beads. For a given profile model, $h = A_b / (k_A\,w)$, where $k_A$ is the area coefficient listed in the table below.

### Bead Profile Models

A profile model describes the surface height $z(y)$ across the bead, where $y$ is the lateral coordinate measured from the bead centerline. Writing the area as $A_b = k_A\,w\,h$ gives a quick conversion between the three quantities.

| Model | Profile $z(y)$ | Area $A_b$ | $k_A$ | Notes |
| --- | --- | --- | --- | --- |
| Parabola | $h\left(1 - \dfrac{4y^2}{w^2}\right)$ | $\dfrac{2}{3}wh$ | 0.667 | Most common simple model, good for shallow beads with low contact angles |
| Circular arc | $\sqrt{R^2 - y^2} - (R - h)$ | $R^2(\alpha - \sin\alpha\cos\alpha)$ | 0.667 to 0.785 | Physically motivated by surface tension, with $R = \dfrac{h^2 + w^2/4}{2h}$ and $\alpha = 2\arctan\dfrac{2h}{w}$ |
| Cosine | $\dfrac{h}{2}\left[1 + \cos\dfrac{2\pi y}{w}\right]$ | $\dfrac{1}{2}wh$ | 0.500 | Smooth edges tangent to the surface, so it suits low-wetting-angle beads |
| Gaussian | $h\exp\left(-\dfrac{y^2}{2\sigma^2}\right)$ | $h\sigma\sqrt{2\pi}$ | about 0.63 if $w = 4\sigma$ | Convenient for fitting and for powder-stream and deposition-rate models, because the width definition is not unique |
| Half ellipse | $h\sqrt{1 - \dfrac{4y^2}{w^2}}$ | $\dfrac{\pi}{4}wh$ | 0.785 | Upper limit for tall, high-contact-angle beads |

For the circular-arc model, the geometry gives a direct link between aspect ratio and wetting angle:

$$\frac{h}{w} = \frac{1}{2}\tan\frac{\alpha}{2}, \qquad \alpha = 2\arctan\left(\frac{2h}{w}\right)$$

and for small $h/w$ the arc area approaches the parabola's $\tfrac{2}{3}wh$.

**Choosing a model**

- Low aspect ratio ($h/w$ below about 0.3): the parabola and arc models agree closely, and the parabola is adequate.
- High aspect ratio (tall, narrow beads, steep contact angles): the arc or ellipse model is more accurate, and the parabola underestimates the area.
- Wire-arc beads on previous layers: the cosine and arc models are widely used, depending on the alloy and the wetting behavior.
- Any model: fit it to measured cross-sections (by least squares on a polished and etched section, or on a laser-scanned profile) before relying on it.

### Overlap Modeling

#### Geometry of overlapping parabolic beads

Consider two identical parabolic beads of width $w$ and height $h$, with center-to-center spacing $d < w$. The beads intersect at the midpoint between their centers, where the height is:

$$h_i = h\left(1 - \frac{d^2}{w^2}\right)$$

Two areas characterize the interaction:

- The **overlap area** $A_o$, the region under both beads' profiles (material that is deposited twice if the profiles are simply superimposed).
- The **valley area** $A_v$, the region between the beads' upper envelope and a flat line at the bead height $h$ (material that is missing if the layer is to be flat).

For parabolic profiles these evaluate to:

$$A_o = h\left(\frac{2w}{3} - d + \frac{d^3}{3w^2}\right), \qquad A_v = \frac{h\,d^3}{3w^2}$$

#### Flat-top (area-conservation) spacing

If the overlapped material exactly fills the valleys, the surface is flat at height $h$. Setting $A_o = A_v$ gives:

$$\frac{2w}{3} - d = 0 \quad\Rightarrow\quad d = \frac{2}{3}w \approx 0.667\,w$$

The corresponding overlap ratio, defined as $\lambda = (w - d)/w$, is $\lambda = 1/3$, or about 33%. The same result follows from a simple area argument: a flat layer of height $h$ and width $d$ must contain the bead area $\tfrac{2}{3}wh$, so $d = \tfrac{2}{3}w$.

#### Spacing other than the flat-top value

If volume is conserved and the layer ends up flat, the layer height follows from the area divided by the spacing:

$$t_{layer} = \frac{A_b}{d}$$

- **$d > \tfrac{2}{3}w$** (low overlap): the flat-layer height is below $h$. If the head still rises by $h$ per layer, the valleys remain unfilled, leaving voids and a rough surface, and lack of fusion between tracks becomes possible at large spacing.
- **$d < \tfrac{2}{3}w$** (high overlap): the layer is taller than a single bead. Excess material accumulates, the crowns rise, and the standoff drifts unless the head's vertical increment is increased to match $t_{layer}$.

Other overlap models in the literature (for example tangent-overlap and arc-profile models) report spacings of roughly 0.65 to 0.75 of the bead width. One commonly cited tangent-overlap value is about $0.738\,w$ for a parabolic bead. With the parabolic expressions above, spacing at $0.738\,w$ leaves a net unfilled valley of roughly 10% of the $d \times h$ rectangle. [Inference: such models rest on assumptions about how the second bead sits on the flank of the first, so the best spacing must be validated experimentally.]

Many laser-based DED studies report working overlaps in the range of about 30% to 50% of the track width. [Unverified: the preferred value depends on the process, the alloy, and the acceptable surface roughness.]

#### Corrections to the ideal model

- **Flank effects**: the second bead in a layer is deposited on the sloped flank of the first, which changes catchment (powder processes), melt pool shape, and bead height. The second and later beads often differ from an isolated single bead.
- **Edge beads**: the first and last beads of a layer have only one neighbor, so edges are typically higher or rounder than the interior.
- **Heat accumulation**: neighboring beads preheat each other, which widens later beads and reduces their height.
- **Wetting and surface tension**: molten material redistributes under surface tension, which tends to fill small valleys beyond what a purely geometric model predicts.

#### Illustrations

The first diagram shows two overlapping parabolic beads at the flat-top spacing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360" role="img" font-family="sans-serif">
<title>Parabolic Bead Overlap and Valley Geometry (svg_diagram)</title>
<text x="300" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Bead Overlap Geometry (svg_diagram)</text>

<rect x="60" y="250" width="480" height="24" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<path d="M100,250 Q220,70 340,250 Z" fill="orange" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<path d="M260,250 Q380,70 500,250 Z" fill="orange" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />

<polygon points="220,160 230,160.6 240,162.5 250,165.6 260,170 270,175.6 280,182.5 290,190.6 300,200 310,190.6 320,182.5 330,175.6 340,170 350,165.6 360,162.5 370,160.6 380,160" fill="blue" fill-opacity="0.35" stroke="none" />

<polygon points="260,250 270,235.6 280,222.5 290,210.6 300,200 310,210.6 320,222.5 330,235.6 340,250" fill="red" fill-opacity="0.4" stroke="none" />

<line x1="100" y1="160" x2="500" y2="160" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="110" y="150" font-size="11" fill="currentColor">flat-top line (height h)</text>


<text x="300" y="240" text-anchor="middle" font-size="11" fill="currentColor">overlap</text>

<text x="300" y="126" text-anchor="middle" font-size="11" fill="currentColor">valley area</text>

<line x1="300" y1="131" x2="300" y2="178" stroke="currentColor" stroke-width="1" />


<line x1="75" y1="160" x2="75" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="68" y1="160" x2="82" y2="160" stroke="currentColor" stroke-width="1.5" />
<line x1="68" y1="250" x2="82" y2="250" stroke="currentColor" stroke-width="1.5" />
<text x="66" y="210" text-anchor="end" font-size="12" fill="currentColor">h</text>

<line x1="100" y1="288" x2="340" y2="288" stroke="currentColor" stroke-width="1.5" />
<line x1="100" y1="281" x2="100" y2="295" stroke="currentColor" stroke-width="1.5" />
<line x1="340" y1="281" x2="340" y2="295" stroke="currentColor" stroke-width="1.5" />
<text x="220" y="304" text-anchor="middle" font-size="12" fill="currentColor">w (bead width)</text>

<line x1="220" y1="315" x2="380" y2="315" stroke="currentColor" stroke-width="1.5" />
<line x1="220" y1="308" x2="220" y2="322" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="308" x2="380" y2="322" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="334" text-anchor="middle" font-size="12" fill="currentColor">d = 2w/3 (center spacing)</text>
</svg>

The second diagram compares the effect of spacing on the finished layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" role="img" font-family="sans-serif">
<title>Effect of Bead Spacing on Layer Profile (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Effect of Bead Spacing (svg_diagram)</text>

<rect x="10" y="170" width="240" height="16" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<path d="M20,170 Q60,110 100,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M92,170 Q132,110 172,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M164,170 Q204,110 244,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="130" y="212" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">d &gt; 2w/3 (low overlap)</text>
<text x="130" y="229" text-anchor="middle" font-size="11" fill="currentColor">Valleys between beads</text>
<text x="130" y="244" text-anchor="middle" font-size="11" fill="currentColor">Risk of voids</text>

<rect x="270" y="170" width="240" height="16" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<path d="M280,170 Q320,110 360,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M333.3,170 Q373.3,110 413.3,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M386.7,170 Q426.7,110 466.7,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<line x1="280" y1="140" x2="467" y2="140" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="390" y="212" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">d = 2w/3 (flat-top)</text>
<text x="390" y="229" text-anchor="middle" font-size="11" fill="currentColor">Layer height equals bead height</text>
<text x="390" y="244" text-anchor="middle" font-size="11" fill="currentColor">Valleys filled by overlap</text>

<rect x="530" y="170" width="240" height="16" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<path d="M540,170 Q580,110 620,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M572,170 Q612,110 652,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<path d="M604,170 Q644,110 684,170 Z" fill="orange" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<line x1="540" y1="120" x2="684" y2="120" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="650" y="212" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">d &lt; 2w/3 (high overlap)</text>
<text x="650" y="229" text-anchor="middle" font-size="11" fill="currentColor">Taller layer, rising crowns</text>
<text x="650" y="244" text-anchor="middle" font-size="11" fill="currentColor">Head increment must increase</text>
</svg>

In the third panel, the dashed line shows the idealized flat layer height, $t_{layer} = A_b/d$, which is larger than the single-bead height.

### Layer Height

#### Layer height from volume conservation

For a flat top, the layer height is the bead area divided by the spacing, as above:

$$t_{layer} = \frac{A_b}{d} = \frac{\eta_c\,\dot{m}_{feed}}{\rho\,v_t\,d}$$

This expression can be used in two directions:

- **From process to height**: given feed rate, speed, and spacing, predict the layer height (used to set the head's vertical increment $\Delta z$).
- **From height to process**: given a target layer height and spacing, solve for the feed-to-speed ratio. For wire:

$$\frac{v_{wf}}{v_t} = \frac{4\,d\,\Delta z}{\pi d_w^2}$$

For a single-bead wall (one bead per layer), layer height and wall width are linked through the same area: the **effective wall width** that remains after machining the side waviness is the width of a rectangle of height $t_{layer}$ with the same area as the bead:

$$w_e = \frac{A_b}{t_{layer}}$$

For a parabolic bead at $t_{layer} = h$, $w_e = \tfrac{2}{3}w$. The material left to machine off each side is $(w - w_e)/2$.

For a wall or block built from $N$ parallel beads in each layer, the total width is:

$$W_{wall} = w + (N - 1)\,d$$

#### Fitting beads into a region

For a region of target width $W$ (center-to-center from the first to the last bead plus one bead width), the number of beads and the adjusted spacing are:

$$N = \left\lceil \frac{W - w}{d} \right\rceil + 1, \qquad d_{adj} = \frac{W - w}{N - 1}$$

Rounding the bead count up reduces the spacing slightly. The layer height then becomes $A_b / d_{adj}$, which is larger than the nominal value, so the head's vertical increment and the process parameters should be set from the adjusted spacing, not from the nominal one.

#### Layer height on inclined surfaces

When a surface is inclined, the layer thickness measured along the build direction and along the local surface normal differ. If the surface normal makes an angle $\phi$ with the build direction, a layer of build-direction thickness $t$ has a normal thickness of:

$$t_n = t\cos\phi$$

For non-planar (conformal) deposition, the layer thickness is specified along the local normal, and the head's increment must follow the surface. The bead cross-section also changes when gravity acts on the molten pool at an angle to the surface, which makes aligned or flat-position deposition preferable where it is possible. [Inference: the magnitude of the gravity effect depends on pool size and alloy.]

#### Stability of layer growth

The head advances by a fixed vertical increment $\Delta z$ per layer, but the actual layer height depends on the standoff $s$ (nozzle-to-surface distance) at the start of the layer. Let $t(s)$ be that dependence, and let $s^{*}$ be the standoff at which $t(s^{*}) = \Delta z$. The standoff evolves layer by layer as:

$$s_{k+1} = s_k + \Delta z - t(s_k)$$

Linearizing around $s^{*}$ with $k_t = dt/ds$ evaluated at $s^{*}$, the error $e_k = s_k - s^{*}$ obeys:

$$e_{k+1} = \left(1 - k_t\right) e_k$$

so the error decays when $0 < k_t < 2$, stays constant at $k_t = 0$, and grows when $k_t < 0$ (or $k_t > 2$).

| Case | $k_t$ | Behavior | Typical situation |
| --- | --- | --- | --- |
| Self-correcting | $0 < k_t < 2$ | A larger standoff gives a thicker layer, so the error shrinks | Powder processes where the surface lies on the nozzle side of the powder and beam focus, so a larger standoff moves it toward the focus |
| Neutral | $k_t \approx 0$ | Errors persist and accumulate from any disturbance | Wire-fed processes where the deposited volume is set by wire feed and speed, nearly independent of standoff |
| Unstable | $k_t < 0$ | A larger standoff gives a thinner layer, so the error grows | Powder processes where the surface lies beyond the focus, so a larger standoff moves it away from the focus |

[Inference: the sign of $k_t$ depends on the focus setting, the powder stream geometry, and the arc or beam behavior, so it should be measured for each setup.] Neutral and unstable cases need closed-loop height control. A simple proportional correction for the travel speed from a measured layer height $h_k$ against a target $h^{*}$ is:

$$v_{t,k+1} = v_{t,k}\,\frac{h_k}{h^{*}}$$

This is used together with limits that keep the process inside its stable window, and with feed-rate or power adjustment, since a speed change also changes the bead width.

#### Thermal effects on the layer height

- **Initial layers**: a cold, thick substrate removes heat quickly, so the first layers are narrower, with different remelt depth and often different height than later layers.
- **Heat accumulation**: as the part warms, beads in later layers widen and flatten (lower height for the same area). In thin walls this can be strong, and the layer height and wall width drift unless interpass temperature or dwell time is controlled.
- **Start and stop locations**: ramps and craters change the local bead area, so start and stop points should be staggered between layers to prevent height errors from stacking.
- **Corners and changes of direction**: slowing the head without scaling the feed rate overfills the corner. The feed rate (or energy) should follow the speed:

$$\dot{m}(t) = \dot{m}_0\,\frac{v(t)}{v_0}$$

### Calibration Procedure

```mermaid
flowchart TD
    A[Select alloy, feedstock,<br/>and process window] --> B[Single-track experiments<br/>vary feed, speed, power]
    B --> C[Measure width, height, area,<br/>penetration, dilution]
    C --> D[Fit profile model<br/>and parameter regressions]
    D --> E[Choose overlap ratio<br/>compute spacing d]
    E --> F[Compute layer height A/d<br/>set head increment]
    F --> G[Build test wall and block<br/>multiple layers]
    G --> H{Measured height per layer<br/>matches plan?}
    H -->|No| I[Adjust feed-to-speed ratio,<br/>spacing, or increment]
    I --> F
    H -->|Yes| J{Voids, humps, or<br/>excess waviness?}
    J -->|Yes| K[Adjust overlap,<br/>energy input, interpass temperature]
    K --> E
    J -->|No| L[Release parameter set<br/>with closed-loop monitoring]
```

**Key Points**

- **Single-track maps**: deposit short tracks across a grid of feed rate, speed, and power, section them, and record $w$, $h$, $A_b$, $p$, and $D$. Regression models (power-law or response-surface) then relate geometry to the parameters.
- **Check the mass balance**: the measured area should agree with the predicted $\eta_c\,\dot{m}/(\rho v_t)$. A large difference reveals a wrong catchment efficiency, feed calibration error, or porosity.
- **Build test walls and blocks**: measure the total height after $N$ layers and compute the actual layer height $H_N/N$. Compare it with $A_b/d$ and with the head increment.
- **Section multi-track blocks**: look for lack of fusion between tracks, voids in valleys, and surface waviness at the chosen overlap.
- **Re-validate on geometry**: corners, thin walls, and overhangs behave differently from straight, fully supported tracks.

#### Measurement and monitoring

| Method | Measures | Notes |
| --- | --- | --- |
| Metallographic cross-section | $w$, $h$, $A_b$, $p$, $D$, porosity, bonding | Gold standard but destructive and slow |
| Laser line scanner or profilometer | Bead profile and layer height | Can be used between layers or in-process for closed-loop control |
| Coaxial or off-axis camera | Melt pool width and position | Pool width correlates with bead width, so it is used for in-process width control |
| Pyrometer or thermal camera | Pool temperature, interpass temperature | Used to manage heat accumulation |
| Mass measurement | Powder feed and deposit mass | Verifies catchment efficiency |
| Arc voltage (arc processes) | Arc length, standoff | Used to hold the torch height |

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Voids or unfilled valleys between beads | Spacing wider than the flat-top value, low overlap, or low catchment | Reduce spacing, increase overlap, re-calibrate spacing against measured profiles |
| Lack of fusion between tracks | Insufficient overlap or energy at the track boundary | Increase overlap or energy density, check pool width against spacing |
| Rising crowns and humps | Spacing narrower than needed with an unchanged head increment | Increase the head increment to match $A_b/d$, or increase spacing |
| Layer height drift | Neutral or unstable standoff behavior, heat accumulation, feed instability | Use closed-loop height control, interpass temperature limits, stable feeder |
| Side-wall waviness | Layer pitch and bead shape, low overlap in the vertical direction | Reduce layer height, add machining allowance $(w - w_e)/2$ per side |
| Wall width variation | Heat accumulation, changing speed at corners | Control interpass temperature, scale energy and feed with speed |
| Humping and discontinuous beads | Excessive travel speed or energy input | Reduce speed, adjust energy per unit length, check wetting |
| Overfilled corners and junctions | Feed continues while the head slows or paths cross | Synchronize feed with speed, skip or reduce deposition at crossings |
| Edge sagging or collapse | Excessive pool size, low viscosity, steep overhang | Reduce energy input, reduce layer offset, tilt the part |
| Excess dilution | High energy input, low feed rate | Reduce power, increase feed rate or speed |
| Insufficient interlayer bonding | Low remelt depth | Increase energy, preheat, or reduce layer height |

### Example

**Example**: starting from a measured single bead, compute the area with two profile models, find the flat-top spacing, set the layer height for a chosen overlap, fit tracks into a region, estimate the powder feed rate, check the width with a Rosenthal-type estimate, compute the effective wall width, and show how standoff errors propagate over layers.

Assumptions: measured width 4.0 mm and height 1.5 mm; parabolic bead for the area and overlap calculations; a chosen overlap ratio of 40%; a region 30 mm wide; deposit density 7.9 g/cm³; catchment efficiency 0.6; travel speed 6 mm/s; absorbed power fraction 0.35 at 1500 W; volumetric heat capacity from $\rho = 7900\ \mathrm{kg/m^3}$ and $c_p = 500\ \mathrm{J/(kg\cdot K)}$; and $T_m - T_0 = 1400\ \mathrm{K}$. For the stability illustration, an initial standoff error of 1.0 mm is propagated for five layers with three assumed values of $k_t$. These material values are rounded, illustrative figures, not property data.

```python
import math

# Measured single-track geometry
w, h = 4.0, 1.5                      # width, height (mm)

# 1. Cross-sectional area from two profile models
A_par = 2/3*w*h                                      # parabolic profile
R = (h**2 + (w/2)**2)/(2*h)                          # arc radius
alpha = 2*math.atan(2*h/w)                           # contact angle (arc model)
A_arc = R**2*(alpha - math.sin(alpha)*math.cos(alpha))
slope_par = math.degrees(math.atan(4*h/w))           # edge slope of parabola

# 2. Flat-top spacing and overlap/valley areas (parabolic beads)
d_flat = 2*w/3
def overlap_area(d):  return h*(2*w/3 - d + d**3/(3*w**2))
def valley_area(d):   return h*d**3/(3*w**2)
d_t = 0.738*w
net_void = valley_area(d_t) - overlap_area(d_t)
void_frac = net_void/(d_t*h)

# 3. Layer height for a chosen overlap ratio
lam = 0.40
d_sel = (1 - lam)*w
H_sel = A_par/d_sel

# 4. Fit tracks into a region of width W
W = 30.0
N = math.ceil((W - w)/d_sel) + 1
d_adj = (W - w)/(N - 1)
H_adj = A_par/d_adj

# 5. Powder feed rate needed (mass balance)
rho, eta_c, v_t = 7.9e-3, 0.6, 6.0   # g/mm^3, catchment efficiency, travel speed mm/s
mdot = rho*A_par*v_t/eta_c           # g/s
mdot_min = mdot*60

# 6. Rosenthal-type width scaling (thick plate)
eta, P = 0.35, 1500.0
rho_m, cp, dT = 7900.0, 500.0, 1400.0
v = v_t*1e-3
w_est = math.sqrt(8*eta*P/(math.pi*math.e*rho_m*cp*dT*v))*1e3

# 7. Effective width of a single-track wall and machining allowance
w_e = A_par/h
allow = (w - w_e)/2

# 8. Layer growth error propagation: e_{k+1} = (1 - kt) e_k
def run(kt, e0=1.0, n=5):
    e, out = e0, [e0]
    for _ in range(n):
        e = (1 - kt)*e
        out.append(e)
    return out

print(f"Parabolic area:          {A_par:.3f} mm^2")
print(f"Arc-model area:          {A_arc:.3f} mm^2 (R = {R:.3f} mm, contact angle {math.degrees(alpha):.1f} deg)")
print(f"Parabola edge slope:     {slope_par:.1f} deg")
print(f"Flat-top spacing:        {d_flat:.3f} mm (overlap {100*(1-d_flat/w):.1f} %)")
print(f"d = 0.738 w:             net valley {net_void:.3f} mm^2 ({100*void_frac:.1f} % of d*h)")
print(f"Spacing at 40 % overlap: {d_sel:.2f} mm, layer height {H_sel:.3f} mm")
print(f"Tracks for {W:.0f} mm:        {N}, adjusted spacing {d_adj:.3f} mm, layer height {H_adj:.3f} mm")
print(f"Powder feed rate:        {mdot_min:.1f} g/min")
print(f"Width estimate:          {w_est:.2f} mm")
print(f"Effective wall width:    {w_e:.3f} mm, allowance {allow:.3f} mm per side")
for kt in (0.5, 0.0, -0.3):
    print(f"Error history kt={kt:+.1f}:  " + ", ".join(f"{x:.3f}" for x in run(kt)))
```

**Output**



```
Parabolic area:          4.000 mm^2
Arc-model area:          4.419 mm^2 (R = 2.083 mm, contact angle 73.7 deg)
Parabola edge slope:     56.3 deg
Flat-top spacing:        2.667 mm (overlap 33.3 %)
d = 0.738 w:             net valley 0.428 mm^2 (9.7 % of d*h)
Spacing at 40 % overlap: 2.40 mm, layer height 1.667 mm
Tracks for 30 mm:        12, adjusted spacing 2.364 mm, layer height 1.692 mm
Powder feed rate:        19.0 g/min
Width estimate:          3.85 mm
Effective wall width:    2.667 mm, allowance 0.667 mm per side
Error history kt=+0.5:  1.000, 0.500, 0.250, 0.125, 0.062, 0.031
Error history kt=+0.0:  1.000, 1.000, 1.000, 1.000, 1.000, 1.000
Error history kt=-0.3:  1.000, 1.300, 1.690, 2.197, 2.856, 3.713
```

Interpretation: this bead has a fairly steep aspect ratio ($h/w = 0.375$), so the arc model gives a 10% larger area than the parabola. The choice of model would change the feed rate needed for a given layer height by the same proportion, so the model must be checked against measured sections. A 40% overlap gives a spacing of 2.4 mm, tighter than the flat-top value of 2.67 mm, so the layer height rises from 1.5 mm to 1.67 mm. Fitting twelve tracks into 30 mm tightens the spacing further to 2.36 mm and raises the layer height to 1.69 mm, so the head's vertical increment must follow the adjusted spacing. The Rosenthal-type estimate of 3.85 mm is close to the assumed 4.0 mm width, which is consistent with the scaling but not a validation, since the estimate ignores latent heat, convection, and beam size. The last three lines show the standoff-error behavior: with $k_t = +0.5$ the error halves each layer, with $k_t = 0$ it persists indefinitely, and with $k_t = -0.3$ it grows by 30% each layer. All numbers rely on idealized profile and capture assumptions, so measured geometry will differ.

**Conclusion**

Bead geometry modeling connects the process parameters to the shape of a single track, overlap modeling connects that shape to the spacing between tracks, and the layer height closes the loop by tying spacing and bead area to the head's vertical increment. The volume balance $t_{layer} = A_b/d$ and the flat-top spacing $d = \tfrac{2}{3}w$ for a parabolic bead are useful starting points, but the profile model, the overlap ratio, and the standoff sensitivity must be calibrated for each alloy, feedstock, and machine. Reliable builds come from calibrating single tracks, setting spacing and head increment from the same measured area, checking multi-layer blocks for voids and drift, and using closed-loop height control wherever layer growth is neutral or unstable.

**Related Topics**

- Melt pool dynamics, surface tension, and wetting behavior
- Dilution control and interlayer remelt depth
- Powder catchment efficiency and standoff sensitivity
- Wire feed and arc length control in wire-based deposition
- Thin-wall deposition and effective wall width
- Surface waviness, machining allowance, and hybrid finishing
- Closed-loop layer height and melt pool width control
- Heat accumulation, interpass temperature, and dwell strategies
- Data-driven bead geometry prediction (regression and machine learning models)
- Non-planar layer thickness and deposition on curved surfaces