## Exposure Calibration and Burn In Layers


### Scope and Definitions

Vat photopolymerization (VPP, as defined in ISO/ASTM 52900) builds parts by selectively curing a liquid photopolymer with light, layer by layer. The common implementations are SLA (laser scanning), DLP (projector) and LCD/MSLA (masked LCD panel). Every VPP process has to deliver the right light dose to each layer. Too little dose gives weak or delaminated parts, and too much gives oversized, distorted or brittle parts.

| Term | Meaning |
| --- | --- |
| Radiant exposure (dose), $H$ | Energy per unit area delivered to the resin, in mJ/cm². For a constant irradiance $I$ and exposure time $t$, $H = I\,t$ |
| Normal exposure | Dose used for the bulk of the layers in a print |
| Burn-in layers | The first layers printed on the build plate, given a much higher dose so they bond firmly to the plate. Also called bottom layers or base layers (slicers use these names interchangeably) |
| Transition layers | A short ramp of layers between the burn-in dose and the normal dose |
| Cure depth, $C_d$ | Depth below the illuminated surface at which the resin just gels |
| Elephant foot | Flared, oversized bottom edge of a part caused by overexposed burn-in layers |
| Exposure calibration | The procedure of measuring the resin and machine response and choosing exposure parameters that give accurate, strong and reliable parts |

"Burn-in" in this topic means bottom layers. It does not mean the display or image retention of an LCD panel, which is a separate phenomenon.

**Key Points**

- Cure depth grows with the logarithm of dose, so doubling the exposure does not double the cure depth. Lateral features are more sensitive to dose than depth is.
- Normal exposure is chosen so the cure depth exceeds the layer thickness by a controlled margin. That margin bonds layers together without overcuring.
- Burn-in layers trade accuracy for adhesion. They are deliberately overexposed, so they are kept few and thin, and the part design or slicer compensates for the flare they cause.
- A calibration holds only for one resin, one machine, one light source state, one temperature range and one layer thickness. Changing any of them can invalidate the settings.
- Measured irradiance is the most reliable way to carry a calibration across lamp aging, film wear or machine replacement.

### Exposure Fundamentals

#### Light Attenuation and Cure Threshold

Light entering a photopolymer is attenuated according to the Beer-Lambert law, with intensity at depth $z$:

$$I(z) = I_0\,e^{-z/D_p}$$

$D_p$ is the penetration depth (the depth where intensity falls to $1/e$). The resin gels where the accumulated dose reaches the critical exposure $E_c$. Setting $E_0 e^{-z/D_p} = E_c$ at $z = C_d$ gives the Jacobs working curve:

$$C_d = D_p \ln\left(\frac{E_0}{E_c}\right)$$

Here $E_0$ is the dose at the illuminated surface. Rearranged, the dose needed for a target cure depth is:

$$E_0 = E_c \exp\left(\frac{C_d}{D_p}\right)$$

Two useful consequences follow:

- **Dose ratio between two cure depths:** $\dfrac{E_2}{E_1} = \exp\left(\dfrac{C_{d2} - C_{d1}}{D_p}\right)$. A fixed increase in cure depth needs a fixed multiplicative increase in dose.
- **Sensitivity:** $\dfrac{dC_d}{dE_0} = \dfrac{D_p}{E_0}$. A relative dose error $\varepsilon$ changes cure depth by about $D_p\,\ln(1+\varepsilon)$, independent of the absolute dose. With $D_p = 100\ \mu m$, a 10% error shifts cure depth by about 9.5 µm.

$D_p$ is set by the resin's absorbers (photoinitiator, dyes and pigments) and by scattering from fillers. $E_c$ is set by photoinitiator efficiency, oxygen content, monomer reactivity and temperature. Both are properties of the resin at the printer's wavelength, so they must be measured on each printer family.

#### Dose from Time and Irradiance

For lamp- or LED-based systems (DLP, MSLA) exposure time sets the dose:

$$H = I\,t \qquad\Rightarrow\qquad t = \frac{H}{I}$$

This assumes reciprocity (equal dose gives equal result whether delivered as high intensity for a short time or low intensity for a long time). Reciprocity is a good approximation in a modest range, but it can fail at extremes because oxygen inhibition, radical termination and heating depend on intensity [Inference]. If irradiance changes substantially, re-validate instead of scaling blindly.

For laser systems the dose comes from power and scan speed. For a Gaussian beam with $1/e^2$ radius $W_0$, power $P$ and scan speed $v$, the peak surface exposure along the scan line is:

$$E_{max} = \sqrt{\frac{2}{\pi}}\,\frac{P}{W_0\,v}$$

and the cured line width is:

$$L_w = B\sqrt{\frac{C_d}{2D_p}}, \qquad B = 2W_0$$

**Example**

Working-curve fit and exposure targets. The measured cure depths below are illustrative data from a test with a constant irradiance of 3 mW/cm².

```python
import math
import numpy as np

I = 3.0                                   # irradiance, mW/cm^2  (= mJ/cm^2 per second)
t = np.array([1.5, 3, 6, 12, 24])         # exposure times, s
H = I * t                                 # dose, mJ/cm^2
Cd = np.array([41, 110, 179, 249, 318.0]) # measured cure depth, um

# Cd = Dp*ln(H) - Dp*ln(Ec)  ->  linear fit of Cd against ln(H)
Dp, intercept = np.polyfit(np.log(H), Cd, 1)
Ec = math.exp(-intercept / Dp)
print(f"Dp = {Dp:.1f} um, Ec = {Ec:.2f} mJ/cm^2")

layer = 50.0                              # layer thickness, um
for name, cd in (("normal", 2 * layer), ("bottom", 300.0)):
    H_req = Ec * math.exp(cd / Dp)
    print(f"{name}: Cd={cd:.0f} um  H={H_req:.1f} mJ/cm^2  t={H_req / I:.2f} s")

print(f"bottom/normal dose ratio = {math.exp((300 - 100) / Dp):.2f}")
```

**Output**

```text
Dp = 100.0 um, Ec = 2.99 mJ/cm^2
normal: Cd=100 um  H=8.1 mJ/cm^2  t=2.71 s
bottom: Cd=300 um  H=60.1 mJ/cm^2  t=20.05 s
bottom/normal dose ratio = 7.39
```

The result shows why burn-in exposures are several times the normal exposure. Raising the target cure depth from 100 µm to 300 µm needs a dose ratio of $e^{2} \approx 7.4$ when $D_p = 100\ \mu m$.

**Example**

Laser dose and line width for a Gaussian beam (illustrative values: $P = 100\ \mathrm{mW}$, $W_0 = 75\ \mu m = 0.0075\ \mathrm{cm}$, $v = 3000\ \mathrm{mm/s} = 300\ \mathrm{cm/s}$, resin $D_p = 120\ \mu m$ and $E_c = 10\ \mathrm{mJ/cm^2}$):

$$E_{max} = 0.7979 \times \frac{100}{0.0075 \times 300} \approx 35.5\ \mathrm{mJ/cm^2}$$



$$C_d = 120\,\ln\left(\frac{35.46}{10}\right) \approx 151.9\ \mu m$$



$$L_w = 150\sqrt{\frac{151.9}{2 \times 120}} \approx 119\ \mu m$$

The cured line is narrower than the 150 µm spot diameter because only the central part of the beam exceeds the threshold. Line width grows with $\sqrt{C_d}$, so overexposure also widens features.

#### Oxygen Inhibition and the Dead Zone

Dissolved oxygen scavenges radicals, so resin near an oxygen-permeable surface cures later or not at all. In bottom-up printers the release film is partly permeable, so a thin inhibited layer can form against it. This helps release but raises the effective $E_c$ near the window [Inference]. In top-down open-vat systems, the exposed surface can remain tacky from air contact, which is why post-processing often includes a rinse or inert post-cure.

### Why Burn-In Layers Exist

#### Adhesion Mechanics

In bottom-up printing, each layer cures against a film at the bottom of the vat and must be peeled off the film while staying attached to the layers above. The weakest link is the interface between the first layer and the build plate. The plate must hold the whole part against peel forces that grow with the cross-sectional area of each layer.

A simple force balance gives the requirement for plate adhesion $F_{adh}$:

$$F_{adh} \ge S\,F_{peel}, \qquad F_{peel} \approx \sigma_{peel}\,A$$

where $A$ is the layer's cross-sectional area, $\sigma_{peel}$ is an effective peel stress (depends on film, resin viscosity, lift speed and geometry) and $S$ is a safety factor.

**Example**

A 25 cm² footprint ($A = 2.5\times10^{-3}\ \mathrm{m^2}$) with an illustrative effective peel stress of 20 kPa:

$$F_{peel} = 20\times10^{3}\ \mathrm{Pa} \times 2.5\times10^{-3}\ \mathrm{m^2} = 50\ \mathrm{N}$$

A safety factor of 2 requires about 100 N of holding force. The estimate assumes uniform stress. Real peel stress concentrates at edges and travels as a crack front, so these values are order-of-magnitude guidance only.

#### What Burn-In Does

- **Mechanical interlock:** Heavily exposed first layers cure deeply into the micro-roughness of the plate surface. Smooth plates adhere poorly, so many plates are bead-blasted or abraded.
- **Strength margin:** High conversion in the first layers makes them stiff and strong enough to survive repeated peel cycles.
- **Tolerance of leveling error:** Slight plate tilt or Z-zero error changes the first-layer gap, and extra dose compensates for uneven squeeze-out.
- **Raft support:** If a raft is used, burn-in layers build the raft, and the part itself starts on a normally exposed layer above it.

#### The Cost: Elephant Foot

Overexposure increases lateral cure through scattering and optical blur, so the bottom edge grows beyond the nominal outline. The flared edge, called an elephant foot, is also wider the more bottom layers there are and the higher their dose.

The flare per side is measured as:

$$\delta_{foot} = \frac{W_{base} - W_{nominal}}{2}$$

where $W_{base}$ is the measured width at the bottom of the part and $W_{nominal}$ is the designed width.

**Key trade-off:** a higher burn-in dose improves plate adhesion and worsens dimensional accuracy at the part's base. Calibration looks for the lowest burn-in dose that still holds the part reliably.

### Burn-In and Transition Parameters

| Parameter | Role | Calibration guidance |
| --- | --- | --- |
| Bottom layer count | Sets how much thickness is overexposed | Typically thin overall: a total bottom thickness of a few tenths of a millimeter [Unverified; varies by printer and resin] |
| Bottom layer exposure | Sets dose for burn-in layers | Several times normal exposure. Start from the working-curve ratio and verify on test prints |
| Transition layer count | Number of ramp layers between burn-in and normal exposure | A few layers. Avoids an abrupt jump in cure depth and stress |
| Transition type | Shape of the ramp (linear, geometric/exponential, or none) | Geometric ramps produce an even decrease in cure depth (see below) |
| Bottom light-off delay | Wait before the light turns on after motion (some firmware) | Lets resin settle after the plate descends |
| Bottom lift height and speed | Peel motion on the burn-in layers | Slower and longer than for normal layers |
| Layer thickness | Gap between layers | Affects the dose needed to keep $C_d$ above layer height |
| Z-zero offset or plate gap | First-layer squeeze | Too small crushes resin and widens the base; too large weakens adhesion |

Vendors and slicers use different names for these parameters, and some expose only a subset. Treat the names above as functional descriptions.

#### Transition Schedules

With $N_t$ transition layers, bottom exposure $E_b$ and normal exposure $E_n$, a linear ramp for transition layer $i = 1, \dots, N_t$ is:

$$E_i = E_n + (E_b - E_n)\left(1 - \frac{i}{N_t + 1}\right)$$

A geometric ramp is:

$$E_i = E_n \left(\frac{E_b}{E_n}\right)^{1 - \frac{i}{N_t+1}}$$

Because $C_d = D_p \ln(E/E_c)$, a geometric dose sequence makes the cure depth decrease by a constant amount from layer to layer. A linear dose ramp removes most of the extra cure depth in the last few layers. Both are accepted practice, so choose based on test results.

**Example**

```python
def exposure_schedule(n_layers, n_bottom, n_trans, e_bottom, e_normal, geometric=False):
    """Exposure per layer for burn-in, transition and normal layers."""
    schedule = []
    for layer in range(1, n_layers + 1):
        if layer <= n_bottom:
            e = e_bottom
        elif layer <= n_bottom + n_trans:
            i = layer - n_bottom
            frac = 1 - i / (n_trans + 1)
            if geometric:
                e = e_normal * (e_bottom / e_normal) ** frac
            else:
                e = e_normal + (e_bottom - e_normal) * frac
        else:
            e = e_normal
        schedule.append(round(e, 2))
    return schedule

print(exposure_schedule(12, 5, 4, 25.0, 2.5))
```

**Output**

```text
[25.0, 25.0, 25.0, 25.0, 25.0, 20.5, 16.0, 11.5, 7.0, 2.5, 2.5, 2.5]
```

With the same inputs and `geometric=True`, the four transition layers become approximately 15.8, 10.0, 6.3 and 4.0 seconds.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img" aria-labelledby="exTitle">
<title id="exTitle">Burn-In, Transition and Normal Layer Exposure Schedule (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Burn-In, Transition and Normal Layer Exposure Schedule (svg_diagram)</text>
<line x1="70" y1="40" x2="600" y2="40" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="120" x2="600" y2="120" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="200" x2="600" y2="200" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="280" x2="600" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="280" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="284" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="62" y="204" text-anchor="end" font-size="11" fill="currentColor">10</text>
<text x="62" y="124" text-anchor="end" font-size="11" fill="currentColor">20</text>
<text x="62" y="44" text-anchor="end" font-size="11" fill="currentColor">30</text>
<rect x="73.5" y="80" width="28" height="200" fill="#d9534f" />
<rect x="108.5" y="80" width="28" height="200" fill="#d9534f" />
<rect x="143.5" y="80" width="28" height="200" fill="#d9534f" />
<rect x="178.5" y="80" width="28" height="200" fill="#d9534f" />
<rect x="213.5" y="80" width="28" height="200" fill="#d9534f" />
<rect x="248.5" y="116" width="28" height="164" fill="#f0ad4e" />
<rect x="283.5" y="152" width="28" height="128" fill="#f0ad4e" />
<rect x="318.5" y="188" width="28" height="92" fill="#f0ad4e" />
<rect x="353.5" y="224" width="28" height="56" fill="#f0ad4e" />
<rect x="388.5" y="260" width="28" height="20" fill="#5b8def" />
<rect x="423.5" y="260" width="28" height="20" fill="#5b8def" />
<rect x="458.5" y="260" width="28" height="20" fill="#5b8def" />
<rect x="493.5" y="260" width="28" height="20" fill="#5b8def" />
<rect x="528.5" y="260" width="28" height="20" fill="#5b8def" />
<rect x="563.5" y="260" width="28" height="20" fill="#5b8def" />
<text x="87.5" y="74" text-anchor="middle" font-size="10" fill="currentColor">25 s</text>
<text x="262.5" y="112" text-anchor="middle" font-size="10" fill="currentColor">20.5</text>
<text x="297.5" y="148" text-anchor="middle" font-size="10" fill="currentColor">16</text>
<text x="332.5" y="184" text-anchor="middle" font-size="10" fill="currentColor">11.5</text>
<text x="367.5" y="220" text-anchor="middle" font-size="10" fill="currentColor">7</text>
<text x="402.5" y="254" text-anchor="middle" font-size="10" fill="currentColor">2.5 s</text>
<text x="157.5" y="62" text-anchor="middle" font-size="12" fill="currentColor">Bottom (burn-in) layers</text>
<text x="315" y="100" text-anchor="middle" font-size="12" fill="currentColor">Transition</text>
<text x="490" y="240" text-anchor="middle" font-size="12" fill="currentColor">Normal layers</text>
<text x="87.5" y="298" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="227.5" y="298" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<text x="402.5" y="298" text-anchor="middle" font-size="11" fill="currentColor">10</text>
<text x="577.5" y="298" text-anchor="middle" font-size="11" fill="currentColor">15</text>
<text x="335" y="320" text-anchor="middle" font-size="12" fill="currentColor">Layer number</text>
<text transform="rotate(-90 20 160)" x="20" y="160" text-anchor="middle" font-size="12" fill="currentColor">Exposure time (s)</text>
<text x="335" y="342" text-anchor="middle" font-size="11" fill="currentColor">Schematic: 5 bottom layers, 4 linear transition layers, normal layers at 2.5 s</text>
</svg>

### Calibration Workflow

```mermaid
flowchart TD
    A["Prepare: clean vat and film, level plate, mix resin, stabilize temperature"] --> B["Record machine state: irradiance, LED or laser setting, film age"]
    B --> C["Normal exposure test: exposure ladder or working curve"]
    C --> D["Select normal exposure: cure depth about 1.5 to 3 times layer thickness"]
    D --> E["Dimensional test: calibration cube, pin and hole gauges"]
    E --> F{"XY and Z accuracy acceptable?"}
    F -->|"No"| G["Adjust exposure or apply XY compensation"]
    G --> C
    F -->|"Yes"| H["Burn-in test: vary bottom exposure and layer count"]
    H --> I{"Part holds on plate without large elephant foot?"}
    I -->|"No: detaches"| J["Raise bottom dose or count, check plate surface and Z-zero"]
    I -->|"No: large flare"| K["Lower bottom dose or count, add base chamfer or raft"]
    J --> H
    K --> H
    I -->|"Yes"| L["Tune lift, delay and transition layers"]
    L --> M["Validate on real part and verify mechanical properties"]
    M --> N["Record profile with resin lot, irradiance, temperature and printer"]
```

### Calibrating Normal Exposure

#### Choosing a Cure-Depth Target

The cure depth must exceed the layer thickness so each layer bonds to the previous one. A ratio of roughly 1.5 to 3 times the layer height is a common practical range [Inference; confirm per resin and printer]. The trade-offs are:

| Target $C_d$ relative to layer height | Likely result |
| --- | --- |
| Below about 1× | Weak or no interlayer bonding, delamination, missing features |
| About 1.5-2× | Typical working range for detailed parts |
| Above about 3× | Overcured features, loss of fine gaps, thicker overhangs, higher peel force |

**Overhang overcure.** In a bottom-up printer, a downward-facing surface is formed where a new layer is exposed beneath empty liquid. The cured thickness there can approach $C_d$ instead of the layer height, so overhangs and bridges come out thicker than designed when exposure is too high. This is the basis for the overhang test method below.

#### Test Methods

| Method | What it measures | Procedure summary |
| --- | --- | --- |
| Working curve (window-pane) | $D_p$, $E_c$, $C_d$ versus dose | Expose single patches at a ladder of doses through a window into a resin layer thicker than the cure depth, remove uncured resin, measure patch thickness, and fit $C_d$ against $\ln H$ |
| Exposure ladder print | Practical normal exposure | A single print contains regions exposed at stepped doses, often by varying exposure by region or by layer group. Inspect fine detail and measure features per step |
| Overhang or bridge thickness | In-situ $C_d$ | Print flat downward-facing surfaces at several exposures, then measure their thickness and compare with the layer height |
| Resolution and accuracy models | Minimum feature size, XY error | Positive pins, negative holes, gaps and line widths of known size; measure with calipers, microscope or optical comparator |
| Calibration cube | Overall XY and Z scale | Cube of known edge (for example 20 mm); measure each axis after post-processing and cure |
| Community test models | Combined detail and exposure check | Widely used examples include the Ameralabs Town model, a validation matrix, and a resin exposure range finder. Compare results against the model's documentation [Unverified for current versions] |

Some test models were designed for specific printer families, so confirm that feature sizes suit the pixel size and optics of your printer.

**Ladder design.** Use geometric spacing so each step changes cure depth by a constant amount. For ratio $r$ between consecutive exposures $t_k = t_0\,r^k$, the cure depth step is:

$$\Delta C_d = D_p \ln r$$

**Example**

Nine exposures with $t_0 = 1.5\ \mathrm{s}$ and $r = 1.25$ give about 1.5, 1.9, 2.3, 2.9, 3.7, 4.6, 5.7, 7.2 and 8.9 seconds, spanning a dose range of about 6×. With $D_p = 100\ \mu m$, each step changes cure depth by about $100\ln 1.25 \approx 22\ \mu m$.

#### Reading the Result

| Observation | Interpretation |
| --- | --- |
| Fine features missing or fragmented | Underexposed or poor adhesion between layers |
| Features correct and gaps open | Good exposure window |
| Small holes closed, gaps filled, features oversized | Overexposed |
| Surfaces soft or tacky after wash | Underexposed or oxygen-inhibited |
| Rough, ridged overhang undersides | Possible overcure into voids; reduce exposure or adjust layer thickness |

Choose a dose near the middle of the acceptable window, not at its edge, because lamp output, temperature and resin batch will drift.

#### XY Compensation

If exposure is correct but dimensions remain biased (for example 0.1 mm oversize), apply an XY compensation or "inset" in the slicer rather than lowering the dose below the strength threshold. For a small, uniform error, the correction per feature is half the measured total error on each side of the outline, but outside dimensions and holes usually need opposite signs. Measure both external and internal features before applying a correction.

### Calibrating Burn-In Layers

#### Procedure

1. **Prepare the plate.** Clean it with solvent, check that the surface has some roughness, and make sure it is flat and level to the film.
2. **Set Z-zero.** Follow the printer's leveling procedure. An excessively small first-layer gap squeezes resin outward and enlarges the base footprint.
3. **Start from a ratio.** Use the working-curve ratio $\exp\left(\dfrac{C_{d,bottom} - C_{d,normal}}{D_p}\right)$ for an estimate, or begin from the resin supplier's profile.
4. **Print a base test.** Use a part with a large flat footprint and a grid of small posts. Vary one parameter at a time: bottom exposure, then bottom layer count, then transition layers.
5. **Check adhesion.** Detachment during printing, a part left on the film, or a thin skin left on the plate means adhesion is insufficient or peel forces are too high.
6. **Measure the foot.** Use calipers or a microscope to measure the width at the base versus higher up, and compute $\delta_{foot}$.
7. **Adjust.** Reduce the dose or the layer count until the foot is acceptable and adhesion margin remains. A part that barely holds in a test will fail in production, so keep a margin.
8. **Confirm with a worst-case part.** Print the largest-footprint part (highest peel force) you expect to run.

#### Reducing Elephant Foot

| Strategy | How it helps | Cost |
| --- | --- | --- |
| Lower bottom dose | Reduces lateral overcure | Weaker adhesion; check margin |
| Fewer bottom layers | Less overexposed height | Less margin against peel |
| Chamfer or fillet the part base | Flare is absorbed by a designed 45° edge, typically a few tenths of a millimeter | Alters the part design |
| Use a raft | Burn-in layers form on the raft, and the part starts on a separate layer | Rafts add post-processing and material |
| Slicer erosion of first layers | Shrinks the outline of bottom layers so the foot matches the nominal edge [Unverified; slicer-dependent] | Needs calibration for each resin |
| Moderate Z-zero offset | Prevents squeeze-out | Too large a gap reduces adhesion |

#### Plate Preparation

- **Surface texture:** a lightly roughened plate bonds better than a polished one. Bead-blasting or abrasive scuffing is common.
- **Cleanliness:** residual resin, oils and isopropyl alcohol film reduce adhesion, so clean and dry the plate before each print.
- **Flatness and leveling:** a tilted plate gives a gradient in first-layer thickness and adhesion.
- **Temperature:** a cold plate or cold resin can reduce adhesion and cure rate, so let the machine and resin reach working temperature.

```mermaid
flowchart TD
    A["Print fails at the plate"] --> B{"Part stays on film or falls off plate?"}
    B -->|"Yes"| C{"Plate clean and roughened?"}
    C -->|"No"| D["Clean, degrease and abrade plate"]
    C -->|"Yes"| E{"Z-zero and leveling correct?"}
    E -->|"No"| F["Re-level and re-zero"]
    E -->|"Yes"| G["Increase bottom exposure or bottom layer count"]
    G --> H{"Still failing?"}
    H -->|"Yes"| I["Slow bottom lift, reduce footprint per layer, tilt or add supports"]
    H -->|"No"| J["Done: keep a margin and record settings"]
    B -->|"No: part prints but base is flared"| K["Lower bottom dose or count, add chamfer or raft, adjust Z-zero"]
```

### Motion and Delay Settings That Interact with Exposure

Exposure is not the only setting that determines whether a layer succeeds. The following parameters affect peel force, resin refill and dose consistency.

| Setting | Function | Calibration note |
| --- | --- | --- |
| Light-off delay | Time between motion stopping and light turning on | Lets resin and plate settle; too short can blur the first moments of exposure |
| Rest time before lift | Pause after exposure before peeling | Gives the layer time to gain strength; reduces early-peel damage |
| Rest time after lift or retract | Pause before next exposure | Allows resin to flow back under the part, especially for viscous resin |
| Lift height and speed | Peel distance and speed | Slower, multi-stage lifts reduce peel force; test for each resin |
| Retract speed | Return motion | Too fast can create suction and bubbles |
| Bottom-layer lift values | Same, for burn-in layers | Usually slower and longer than for normal layers |
| Anti-aliasing | Gray-level edges in the mask image | Smooths layer edges but changes effective dose at edges |

Total layer time is the sum of exposure, delays and motion, so slower and gentler settings extend print time. Tune them for parts with large cross-sections first.

### Irradiance Measurement and Dose Normalization

A radiometer or UV power meter measures irradiance at the resin plane, in mW/cm². Because exposure depends on delivered dose, measured irradiance lets you rescale exposure after lamp aging, a film change or a machine swap.

**Rescaling rule** for equal dose with a new irradiance $I_{new}$:

$$t_{new} = t_{old}\,\frac{I_{old}}{I_{new}}$$

**Example**

Irradiance falls from 4.2 to 3.5 mW/cm²:

$$\frac{I_{old}}{I_{new}} = \frac{4.2}{3.5} = 1.2$$

A normal exposure of 2.5 s becomes 3.0 s and a bottom exposure of 25 s becomes 30 s.

**Measurement practice**

- Measure at the same position and through the same optical path as the resin sees (film, window, any protective layer). A sensor placed on the plate over the film is a common approach.
- Check the radiometer's spectral response at the printer wavelength (commonly 385-405 nm for LCD and DLP printers). Different sensors report different absolute values for the same source, so use a single meter for comparisons [Inference].
- Map irradiance on a grid. LCD printers can show a significant variation between center and edge, so parts at the edges may be underexposed. Some printers allow uniformity compensation or a mask correction.
- Record irradiance together with each profile. Because LEDs, lenses and LCD polarizers degrade with use, irradiance usually falls with time.
- Re-measure on a schedule, and always after replacing the light source or the film.

### Platform Differences

| Platform | Dose control | Calibration specifics |
| --- | --- | --- |
| Laser SLA | Laser power, scan speed, spot size, hatch spacing | Resin parameters $D_p$ and $E_c$ are used directly in dose equations. Beam profile and power are verified with a power meter and beam profiler. Hatch overlap adds dose beyond a single line |
| DLP | Exposure time and projector irradiance | Pixel size and focus matter. Irradiance uniformity across the image, lens aging and projector brightness setting affect dose |
| LCD/MSLA | Exposure time, LED power and LCD transmittance | Panel transmittance at the wavelength, polarizer aging and light-source uniformity vary. A monochrome LCD generally transmits more UV than an RGB panel, so it needs shorter exposures [Inference] |
| Open-vat top-down | Exposure at the resin surface | Oxygen at the surface and recoating thickness affect results; burn-in layers are less important because parts attach to a platform below the surface |

Layer lines, pixel size and light-spreading differ by platform, so a profile from one printer type does not transfer directly to another.

### Resin, Temperature and Environmental Variables

| Factor | Effect on calibration | Action |
| --- | --- | --- |
| Resin temperature | Changes viscosity and reactivity; cold resin often needs more dose and increases peel force | Bring resin and vat to a stable working temperature (often a room temperature of about 25 °C or a heated vat, per the datasheet) before calibrating |
| Resin color and pigment | Absorbers and pigments shorten $D_p$ | Calibrate each color separately |
| Resin batch and age | Photoinitiator and inhibitor levels can shift | Recheck exposure with a quick test on a new lot |
| Settling | Pigments and fillers sediment | Mix well before use and after long idle periods |
| Film condition | Cloudy or scratched film scatters light and raises peel force | Replace on schedule; recalibrate afterward |
| Light-source aging | Irradiance falls over time | Track irradiance and rescale |
| Resin mixing | Mixed resins have different reactivity | Treat any mixture as a new resin and calibrate it |
| Layer thickness | Changes the required cure depth and peel conditions | Keep separate profiles per layer height |
| Humidity and contamination | Water or solvent in resin changes cure and clarity | Keep resin sealed; avoid contamination from wash solvent |

**Recalibration triggers:** new resin or new lot, different color, new film or window, replaced LED, laser or LCD, new layer height, a large temperature change, a firmware change, or a trend of failures or dimensional drift.

### Verifying Calibration Beyond Appearance

A print that looks good can still be under-cured inside. Verification should cover both geometry and material state.

| Check | Method | Purpose |
| --- | --- | --- |
| Dimensional accuracy | Calipers, micrometer, CMM or optical measurement on calibration parts | Confirms XY and Z accuracy after the whole workflow |
| Degree of conversion | FTIR: compare the methacrylate or acrylate C=C band with an internal reference band | Indicates how complete the cure is; compare green and post-cured parts |
| Mechanical properties | Tensile (ISO 527-2 or ASTM D638) or flexural (ISO 178 or ASTM D790) on printed coupons | Detects under-cure or overcure embrittlement; check orientation effects |
| Layer adhesion | Specimens printed with layers perpendicular to the load | Detects weak interlayer bonding from low dose |
| Surface tack and cleanliness | Visual and touch check after wash and cure | Flags oxygen inhibition and incomplete wash |
| Geometric capability | Test artifacts as described in ISO/ASTM 52902 [verify current edition] | Standardized assessment of printer capability |

The degree of conversion from FTIR is:

$$DC = \left(1 - \frac{(A_{C=C}/A_{ref})_{cured}}{(A_{C=C}/A_{ref})_{uncured}}\right) \times 100\%$$

For regulated applications such as dental or medical parts, the exposure profile is part of the validated process. Do not change it unless the manufacturer's instructions allow it and the change is re-validated.

### Recording the Profile

Store a profile record with each validated resin and printer pairing so that settings can be repeated and audited.

```yaml
profile_id: "<printer>-<resin>-<layer_um>"
printer:
  model: "<model>"
  serial: "<serial>"
  light_source: "LCD/MSLA"
  wavelength_nm: 405
resin:
  product: "<resin name>"
  lot: "<lot number>"
  color: "<color>"
  temperature_c: 25
measured:
  irradiance_mw_cm2: 3.0
  Dp_um: 100
  Ec_mj_cm2: 2.99
  film_age_prints: 120
layers:
  layer_thickness_um: 50
  normal_exposure_s: 2.7
  bottom_layer_count: 5
  bottom_exposure_s: 20.0
  transition_layers: 4
  transition_type: "geometric"
motion:
  light_off_delay_s: 1.0
  bottom_lift_mm_and_speed: "<values>"
  normal_lift_mm_and_speed: "<values>"
results:
  elephant_foot_mm_per_side: "<value>"
  cube_xy_error_pct: "<value>"
  validation_date: "<yyyy-mm-dd>"
  operator: "<initials>"
```

### Typical Starting Ranges

These values are only orientation. Resin supplier profiles and your own tests always take precedence, and ranges vary widely with resin, light source, film and layer height [Unverified].

| Parameter | Common starting range | Comment |
| --- | --- | --- |
| Layer thickness | 25-100 µm | Thinner layers need higher detail control; thicker layers reduce print time |
| Normal exposure | A few seconds on typical monochrome LCD printers | Depends strongly on irradiance and resin pigment |
| Bottom exposure | About 5-12× normal exposure | Check elephant foot and adhesion |
| Bottom layers | 3-8 layers | Total bottom thickness of a few tenths of a millimeter |
| Transition layers | 0-10 layers | More layers give a gentler change but extend print time |
| Cure depth target | 1.5-3× layer thickness | Lower for fine detail, higher for large strong parts |
| Elephant foot | Aim for a small fraction of a millimeter per side | Compensate with chamfer or raft |

### Troubleshooting

| Symptom | Likely cause | Corrective direction |
| --- | --- | --- |
| Part detaches from plate mid-print | Weak burn-in, smooth plate, poor leveling, high peel force | Raise bottom exposure or count; roughen and clean plate; re-level; slow lift |
| Part stays on film at the start | Plate gap too large, plate not level, bottom exposure too low | Re-zero; raise bottom dose |
| Large elephant foot | Bottom dose or count too high; Z-zero too tight | Lower dose or count; chamfer base; use raft; adjust Z offset |
| Small holes closed and features oversized | Overexposure | Lower normal exposure; use XY compensation |
| Missing fine details, rough surfaces | Underexposure, dirty film, uneven irradiance | Raise exposure; clean or replace film; map irradiance |
| Layer delamination or banding | Low cure depth, cold resin, resin not refilling | Raise exposure; warm resin; add rest time; adjust lift |
| Soft or tacky parts after wash | Underexposure; oxygen inhibition | Raise exposure; verify wash and post-cure |
| Brittle parts or cracking | Overexposure, over-cure after printing | Lower exposure; follow post-cure instructions |
| Visible step between bottom and normal layers | Abrupt transition | Add transition layers; try a geometric ramp |
| Edge of build plate prints badly | Irradiance non-uniformity or tilt | Map irradiance; level plate; use uniformity correction; place parts toward center |
| Exposure suddenly needs to be longer | Light-source aging, film clouding, cold resin | Measure irradiance; replace film; check temperature |
| Parts too thick on overhang undersides | Cure depth much greater than layer thickness | Lower exposure; use thicker layers; adjust orientation |

### Safety and Handling

- **Eye and skin protection:** wear eye protection suited to UV and 405 nm sources when servicing or running tests without the cover. Uncured acrylate and methacrylate resins are skin sensitizers, so wear suitable gloves and change them often.
- **Radiometer use:** do not look at the light source while measuring, and follow the printer's safety interlocks.
- **Solvents:** isopropyl alcohol is flammable, so use ventilation and appropriate storage.
- **Test prints and waste:** cure leftover resin and failed test prints fully before disposal, and follow local regulations.
- **Heated resin:** warm vats and resin can increase vapor emission, so keep the space ventilated.

**Conclusion**

Exposure calibration turns a resin's optical response into reliable layer cure. The working curve links dose to cure depth, so a small set of measurements ($D_p$ and $E_c$) predicts exposures for any target depth. Burn-in layers solve the opposite problem to normal layers: they favor adhesion over accuracy, so their dose, count and transition must be tuned to the lowest level that still holds the part. Reliable calibration depends on a stable machine state (measured irradiance, clean film, controlled temperature), on tests that read both geometry and material state, and on a recorded profile that can be re-checked when anything changes. Results vary with the printer, resin lot, film, light source and operator practice, so supplier profiles and your own validation take precedence over generic guidance.

**Related Topics**

- Jacobs working curve measurement and fitting methods
- Resin exposure range finder and validation matrix test models
- Irradiance mapping and LCD or projector uniformity correction
- Peel force measurement and release film selection
- Raft design, support strategy and orientation for plate adhesion
- XY and Z dimensional compensation workflows
- Oxygen inhibition, dead zones and post-cure atmosphere
- Degree of conversion measurement by FTIR
- Laser SLA beam profiling and hatch strategy
- Resin temperature control and heated vats
- Post-processing and post-cure dose validation