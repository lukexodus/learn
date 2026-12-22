## Color, Layout, and Human Factors


### Overview

**Human factors** (also called ergonomics) is the discipline that studies how people perceive, think, and act when using systems, and applies that knowledge to design. In HMI development, human factors governs how **color**, **layout**, **typography**, **symbols**, and **interaction** are chosen so that operators can detect abnormal conditions quickly, understand what is happening, and act correctly, under normal and abnormal conditions, for long shifts, in real lighting, and with real hands (gloves, vibration, moisture).

**Color** is the most powerful and the most misused visual variable. Used sparingly and consistently, it directs attention to what matters. Used decoratively, it removes that ability. **Layout** (the arrangement of information and controls on the screen) determines how quickly operators find what they need, how reliably they build a mental model of the process, and how well they maintain orientation. Both rest on human perception and cognition, which are the same for every operator regardless of the PLC brand behind the screen.

For PLC engineers, these topics are not only aesthetic. They influence what data the controller must provide (state, quality, limits, alarm priority), how HMI library objects are built, how screens are templated, and how the display is validated during commissioning.

**Refresher: HMI.** A Human-Machine Interface (HMI) is the software and hardware through which an operator observes and interacts with a machine or process. It reads and writes PLC data over a communication link and presents it as graphics, values, controls, alarms, and trends.

**Refresher: ISA-101.** ISA-101 is the ISA standard family for HMIs in process automation. It defines a lifecycle and work process (philosophy, style guide, toolkit, design, test, maintenance) and is the usual framework in which color and layout rules are formalized in a site style guide. [Unverified] for clause-specific details, so confirm against the current edition.

**Key Points**

- Human perception limits drive design: limited working memory, limited attention, a high sensitivity to contrast and salience, and a significant minority of operators with color vision deficiency.
- Color should **carry meaning**, not decorate. Reserve strong, saturated color for abnormal states and a small number of highlights.
- Never use color as the **only** cue. Add shape, text, position, or pattern.
- Layout should follow a **consistent template** with fixed zones, a clear visual hierarchy, and grouping that reflects the process or task.
- Numeric guidelines (sizes, contrast ratios, timings) are recommendations that depend on the application, the standard cited, the display, and the environment. [Unverified] for any value not tied to a named standard, so validate with operators.
- Safety functions remain hardwired or in certified safety systems. Color and layout choices never replace them.

### Human Perception and Cognition Foundations

#### The Visual System in Brief

| Concept | Description | Design implication |
| --- | --- | --- |
| **Foveal vs peripheral vision** | Detailed color and text vision is concentrated in a small central area, while the periphery is better at detecting motion and luminance change | Place critical information where operators look, and use peripheral-friendly cues (position, a persistent banner) for attention capture |
| **Pre-attentive attributes** | Features such as color, size, orientation, position, and motion are detected quickly before conscious attention | Reserve strong pre-attentive cues for abnormal conditions |
| **Luminance vs hue** | Shape and text legibility depend mostly on luminance contrast, not on hue differences | Check contrast in luminance terms, not only "different colors" |
| **Dark and light adaptation** | The eye adapts to ambient lighting. Large brightness differences between screen and room cause fatigue | Match screen brightness and background to the room, and provide dimming |
| **Glare and reflection** | Reflections reduce contrast and legibility | Use anti-glare treatments and avoid placing screens facing windows or strong lights |
| **Aging and acuity** | Visual acuity and contrast sensitivity decline with age | Provide larger text and higher contrast where the operator population is older |

#### Cognitive Concepts

| Concept | Description | Design implication |
| --- | --- | --- |
| **Working memory limits** | People hold only a small number of items at once | Show context directly instead of expecting operators to remember values |
| **Cognitive load** | Mental effort required to process information | Reduce clutter and unnecessary elements |
| **Visual search** | Search time grows with the number of competing items | Consistent layout and limited object count speed finding things |
| **Change blindness** | Changes can go unnoticed in busy displays | Make important changes salient and keep non-essential motion low |
| **Habituation** | Constant stimulation reduces response to it | Avoid permanent flashing and widespread bright color |
| **Mental models** | Operators form expectations of how the system works | Match screen structure to the plant or machine structure |
| **Stimulus-response compatibility** | Controls and responses work best when they match expectations | Place controls spatially related to what they affect, use standard directions |
| **Hick-Hyman law** | Decision time grows with the logarithm of the number of choices | Keep menus moderate, and avoid long unstructured lists |
| **Fitts's law** | Time to hit a target depends on distance and size | Make frequent or critical targets large and near |
| **Gestalt principles** | People perceive proximity, similarity, continuity, closure, and enclosure as grouping cues | Use them to group related items without extra lines or colors |

**Hick-Hyman law:**

$$T = a + b \log_2(n + 1)$$

where $n$ is the number of equally likely choices and $a$, $b$ are empirical constants.

**Fitts's law (Shannon formulation):**

$$MT = a + b \log_2\left(\frac{D}{W} + 1\right)$$

where $D$ is the distance to the target, $W$ is the target width, and $a$, $b$ are empirical constants. The practical lesson is that large, nearby targets are faster and less error-prone to hit.

[Inference] These laws describe simple, controlled tasks and should be read as design guidance, not as exact predictions of HMI task times.

### Color Fundamentals

#### Color Models

| Model | Description | Use in HMI work |
| --- | --- | --- |
| **RGB** | Additive model of red, green, blue channels, native to displays | Style guide values, runtime color definitions |
| **Hex** | Hexadecimal RGB notation (for example `#D9D9D9`) | Common in HMI platform color pickers |
| **HSL / HSV** | Hue, saturation, lightness (or value) | Intuitive for defining "same hue, different lightness" families |
| **CIELAB** | Perceptually more uniform color space | Measuring color differences |
| **CMYK** | Subtractive model for print | Printed reports and labels, which can differ from screen color |

The words used by people ("red", "yellow") map to wide ranges of actual screen values. A style guide should specify **exact numeric values** so every object in every project renders identically.

#### Color Attributes

| Attribute | Meaning | HMI relevance |
| --- | --- | --- |
| **Hue** | The color family (red, blue, and so on) | Carries category meaning (for example alarm priority) |
| **Saturation** | Color intensity or purity | High saturation grabs attention, so reserve it for abnormal states |
| **Lightness / luminance** | Perceived brightness | Governs legibility and contrast |

#### Luminance and Contrast

The **relative luminance** of an sRGB color is computed from linearized channel values:

$$L = 0.2126\,R_{lin} + 0.7152\,G_{lin} + 0.0722\,B_{lin}$$

where each channel is first converted from its 8-bit value $c$ using $c_s = c/255$ and then:

$$c_{lin} = \begin{cases} \dfrac{c_s}{12.92} & c_s \le 0.04045 \\[2mm] \left(\dfrac{c_s + 0.055}{1.055}\right)^{2.4} & c_s > 0.04045 \end{cases}$$

The **contrast ratio** between two colors with relative luminances $L_1$ (lighter) and $L_2$ (darker) is:

$$CR = \frac{L_1 + 0.05}{L_2 + 0.05}$$

The WCAG guidelines (a general accessibility reference, not an industrial standard) use ratios of at least 4.5:1 for normal text and 3:1 for large text. Industrial control rooms often set their own targets in the style guide. [Unverified] for any specific required ratio in a process-industry standard, so define and verify it for the chosen display and room lighting.

**Example**

Dark gray text `#333333` on a light gray background `#D9D9D9`:

1. For `#333333`: $c_s = 51/255 = 0.2$, so $c_{lin} = ((0.2 + 0.055)/1.055)^{2.4} \approx 0.0331$ and $L_2 \approx 0.0331$.
2. For `#D9D9D9`: $c_s = 217/255 = 0.851$, so $c_{lin} = ((0.851 + 0.055)/1.055)^{2.4} \approx 0.694$ and $L_1 \approx 0.694$.
3. $CR = (0.694 + 0.05)/(0.0331 + 0.05) \approx 8.95$.

**Output**

A contrast ratio of about 9:1, comfortably above common text-legibility thresholds. Measured performance on the real display and under the real lighting can still differ, because screen gamma, brightness setting, and reflections change the effective contrast.

### Python Utility: Checking Palette Contrast

A small script helps verify a style-guide palette against a minimum contrast target before the palette is released.

**Example**

```python
def _lin(c8: int) -> float:
    cs = c8 / 255.0
    return cs / 12.92 if cs <= 0.04045 else ((cs + 0.055) / 1.055) ** 2.4

def luminance(hex_color: str) -> float:
    h = hex_color.lstrip("#")
    r, g, b = (int(h[i:i + 2], 16) for i in (0, 2, 4))
    return 0.2126 * _lin(r) + 0.7152 * _lin(g) + 0.0722 * _lin(b)

def contrast(fg: str, bg: str) -> float:
    l1, l2 = sorted((luminance(fg), luminance(bg)), reverse=True)
    return (l1 + 0.05) / (l2 + 0.05)

BACKGROUND = "#D9D9D9"
MIN_RATIO = 4.5            # project-defined target (illustrative)

palette = {
    "text_normal":      "#333333",
    "alarm_priority_1": "#C00000",
    "alarm_priority_2": "#B58900",
    "alarm_priority_3": "#E07000",
    "link_active":      "#1F4E9E",
    "disabled_text":    "#808080",
}

for name, color in palette.items():
    ratio = contrast(color, BACKGROUND)
    status = "OK" if ratio >= MIN_RATIO else "LOW"
    print(f"{name:18s} {color}  {ratio:5.2f}:1  {status}")
```

**Output**

```text
text_normal        #333333   8.95:1  OK
alarm_priority_1   #C00000   4.96:1  OK
alarm_priority_2   #B58900   2.56:1  LOW
alarm_priority_3   #E07000   2.71:1  LOW
link_active        #1F4E9E   5.52:1  OK
disabled_text      #808080   2.67:1  LOW
```

The output values are approximate and are shown to illustrate the workflow. Low-contrast results for alarm colors on a light background typically mean that the indicator relies on **shape and text** (a dark outline, a dark numeral, or a filled symbol with a contrasting border), not on the fill color alone. Disabled text is intentionally lower in emphasis, but must remain distinguishable. The palette values are illustrative and are not a recommended standard.

### Principles of Color Use in HMIs

#### 1. Color Carries Meaning, Not Decoration

| Use | Appropriate | Avoid |
| --- | --- | --- |
| Alarm priority | Yes, with shape and text | Using alarm colors for normal equipment states |
| Abnormal equipment state | Yes | Painting every pump a different color |
| Process fluid identification | Sparingly, via line style or label | A different bright color for each pipe |
| Selection, focus, active navigation | A single consistent highlight | Many highlight colors |
| Decoration, branding | Limited to header or logo area | Branded colors across the process area |

#### 2. Restrained Palette With Reserved Colors

A common approach is to limit the palette to:

- A **neutral background** (low saturation, mid-light or dark gray, depending on the environment).
- **Neutral foreground tones** (grays) for normal equipment and lines.
- A **small set of reserved alarm colors** (typically one per priority level) that appear only for abnormal conditions.
- **One or two accent colors** for interaction (selected item, link or active button).

Because strong color appears rarely, abnormal items attract attention automatically.

#### 3. Redundant Coding

Color should always be backed by at least one other cue.

| Cue type | Examples |
| --- | --- |
| **Shape** | Square, triangle, circle, diamond per alarm priority |
| **Text or numeral** | "1", "2", "3" or "HIGH", "LOW" |
| **Position** | Fixed alarm banner and consistent indicator location |
| **Pattern or texture** | Hatching for bad quality or out-of-service |
| **Size or weight** | Heavier outline for critical states |
| **Motion (limited)** | Flashing for unacknowledged alarms only |

Redundancy supports operators with color vision deficiency, helps under poor lighting, and keeps monochrome printouts legible.

#### 4. Consistency

The same color must always mean the same thing across every screen, faceplate, trend, and report. Inconsistent usage (red meaning "stopped" on one screen and "alarm" on another) produces errors under stress. A single central palette defined in the style guide and applied through library objects is the practical remedy.

#### 5. Limit the Number of Colors

Humans can reliably distinguish only a limited number of categories by color alone when the color must be recalled rather than compared side by side. A commonly cited guideline is to keep the number of **meaningful colors** small (often fewer than about six to eight). [Unverified] as a universal numeric rule, but the principle of restraint is widely accepted.

### Color Vision Deficiency

A significant fraction of people, predominantly men, have some form of color vision deficiency (CVD). Commonly cited prevalence for red-green deficiency in men of Northern European descent is around 8%, and it is much lower in women. [Unverified] for the exact figure in a specific population, so use it only as an order-of-magnitude reminder.

| Type | Description | Common confusion |
| --- | --- | --- |
| **Protanomaly / protanopia** | Reduced or missing sensitivity to long-wavelength (red) light | Red vs green, red vs dark gray, red vs brown |
| **Deuteranomaly / deuteranopia** | Reduced or missing sensitivity to medium-wavelength (green) light | Red vs green, green vs brown, orange vs yellow-green |
| **Tritanomaly / tritanopia** | Reduced sensitivity to short-wavelength (blue) light (rarer) | Blue vs green, yellow vs violet |
| **Achromatopsia** | Very rare complete color blindness | All hues appear as gray |

**Design rules**

- Do not distinguish states by **red versus green alone**. Add shape, text, or luminance difference.
- Prefer **luminance differences** between status colors, so they remain distinguishable in grayscale.
- Use **color-blind-safe palette checks** (simulation tools or filters) on screenshots before release.
- Include **text labels** on status indicators.
- Avoid placing saturated red and green **adjacent** with similar luminance.

A quick test is to convert the screen to **grayscale**: all critical distinctions should still be visible.

### Standard Meanings of Color: Conventions and Conflicts

Color meanings are partly cultural and partly standardized.

| Context | Conventional meaning | Notes |
| --- | --- | --- |
| **Safety signs (ISO 3864, ANSI Z535)** | Red: prohibition or danger. Yellow: warning or caution. Green: safe condition or safety equipment. Blue: mandatory action | Applies to safety signs and labels, not to HMI process states |
| **Machinery indicator lights (IEC 60204-1, IEC 60073)** | Red: emergency or alarm requiring immediate action. Yellow: abnormal condition. Green: normal condition. Blue: mandatory action. White or gray: neutral or general information | Widely used on panels and often mirrored in HMIs |
| **Pushbuttons (IEC 60204-1)** | Red: stop, emergency stop. Green: start. Black, white, or gray: other functions | Normative for physical controls on machines |
| **Process "running/stopped" colors** | Varies by industry, region, and company (for example red for running in some power and gas sectors, green for running in others) | The style guide must choose and enforce one convention |

**Conflict to manage:** many HMI conventions use green for "running" while alarm conventions use red for "alarm". If a running motor is green, a stopped motor is gray, and a fault is red, the scheme is consistent. If green means "valve open" in one area and "healthy" in another, operators misread under pressure. In HP-HMI style graphics, normal equipment is often shown in gray tones, so that **green and other bright colors are free for rare, meaningful exceptions** and no color implies "normal" by default.

Because colors on physical controls and on screens must coexist (a physical red e-stop and a red alarm on the HMI), the HMI should make clear that screen colors **do not substitute for hardwired indicators or controls**.

### Alarm Color and Priority Coding

Alarm presentation links to alarm management (ISA-18.2 / IEC 62682). Typical practice uses a small number of priority levels, commonly three or four.

| Priority | Typical color | Shape | Text | Meaning |
| --- | --- | --- | --- | --- |
| **Critical / High** | Red | Rectangle or square | "1" or "HIGH" | Immediate action required |
| **Medium** | Yellow or amber | Triangle | "2" or "MED" | Prompt action required |
| **Low** | Orange or cyan or other distinct color | Circle | "3" or "LOW" | Awareness or planned action |
| **Advisory / Message** | Blue or white | Diamond or none | "i" | Information only |

The exact mapping above is illustrative and **site-specific**. What matters is that:

1. Each priority has a **unique, documented color, shape, and text**.
2. The colors are **reserved** and not reused for normal states.
3. **Unacknowledged versus acknowledged** states are distinguished (for example flashing versus steady), with flashing limited to the unacknowledged state.
4. **Return-to-normal** unacknowledged states have their own indication when the alarm philosophy requires it.
5. The coding is applied the same way in the **banner, summary, faceplates, symbols, and navigation roll-ups**.

**Example**

```yaml
alarm_coding:
  priority_1:
    name: Critical
    color_hex: "#C00000"        # illustrative
    shape: square
    text: "1"
    unacknowledged: { flash_hz: 1.0, sound: "high_tone" }
    acknowledged:   { flash_hz: 0,   sound: "off" }
  priority_2:
    name: Major
    color_hex: "#E0A800"        # illustrative
    shape: triangle
    text: "2"
    unacknowledged: { flash_hz: 1.0, sound: "medium_tone" }
    acknowledged:   { flash_hz: 0,   sound: "off" }
  priority_3:
    name: Minor
    color_hex: "#E07000"        # illustrative
    shape: circle
    text: "3"
    unacknowledged: { flash_hz: 0,   sound: "low_tone" }
    acknowledged:   { flash_hz: 0,   sound: "off" }
  rules:
    - "Color is never the only cue: shape and numeral are mandatory."
    - "Alarm colors are not used for normal equipment states."
    - "Flashing ends on acknowledgment."
```

Flash rates and sounds are subject to the applicable ergonomic guidance and alarm philosophy. Avoid flashing in the range of roughly 3 to 30 Hz because of photosensitive epilepsy risk, and prefer slow, limited flashing (commonly around 1 to 2 Hz) where flashing is used at all. [Unverified] for a specific standard requirement, so check the applicable guidance (for example WCAG's general flash threshold and local regulation).

### Background and Display Themes

| Choice | Advantages | Considerations |
| --- | --- | --- |
| **Light gray background** | Good for bright rooms, natural text appearance, matches paper-like contrast | Can cause glare in dark rooms. Strong colors may seem less vivid |
| **Mid or dark gray background** | Reduces glare in low-light control rooms, lets bright colors stand out | Text and symbol brightness must be balanced to avoid halation, and large bright areas can tire eyes |
| **Black background** | Historical convention in some systems, high contrast with bright colors | Heavy use of saturated colors on black encourages garish displays, and long-term fatigue may increase in bright rooms |
| **Pure white background** | Maximum luminance | Can be glaring, and low-saturation colors lose distinction |

[Unverified] as a universal rule that one background is superior. The right choice depends on room lighting, screen technology, operator preference, and the size of the screen. A practical approach is to **test candidate themes with operators under actual lighting** and to provide a dimmed or alternate theme for night shifts where needed.

Avoid large areas of **saturated color** on backgrounds and avoid **blue text on dark backgrounds**, as the eye has lower acuity for short-wavelength light and fine blue detail is hard to read.

### Typography

| Topic | Guidance |
| --- | --- |
| **Font style** | Use a clean sans-serif font with clear distinction between similar characters (0 and O, 1 and I and l). Use one or two font families at most |
| **Font size** | Size by viewing distance and the required visual angle, not by what "looks good" on the engineering PC |
| **Weight and case** | Use regular weight for normal text and bold sparingly. Avoid all caps for long text, as it is slower to read |
| **Numerals** | Use tabular (fixed-width) numerals for values so digits align and changes are easy to see |
| **Number format** | Consistent decimal places, units adjacent to the value, thousands separators per regional convention |
| **Units** | Always display the engineering unit with the value |
| **Line length and wrapping** | Keep labels short and avoid wrapping in dynamic fields |
| **Text expansion** | Allow room for translated text, which can be significantly longer than English |
| **Truncation** | Avoid truncating critical text. Use tooltips only for secondary information |

For a character height $h$ at viewing distance $D$, the visual angle is:

$$\theta = 2\arctan\left(\frac{h}{2D}\right)$$

Ergonomic guidance commonly recommends that important text subtends at least about 16 to 22 arc-minutes, with higher values for critical text or for aging operators. [Unverified] for the exact figure in a given standard (for example the ISO 9241 series, EN 894, and ISO 11064 give detailed guidance), so confirm against the applicable one.

**Example**

For an operator at $D = 700\,\text{mm}$ and a target angle of 20 arc-minutes ($0.00582\,\text{rad}$), the minimum character height is:

$$h \approx D \cdot \theta = 700 \cdot 0.00582 \approx 4.07\,\text{mm}$$

**Output**

A character height of about 4 mm (cap height). On a display with 149 PPI (about 5.87 pixels per mm), this is about 24 pixels of cap height. The minimum font size for primary text on that display would therefore be larger than the typographic point size suggests, because cap height is only a fraction of the font size.

### Layout Fundamentals

#### Visual Hierarchy

Visual hierarchy tells the eye where to look first, second, and third. It is built from:

| Variable | How it creates hierarchy |
| --- | --- |
| **Position** | Top-left and top-center areas are typically scanned first in left-to-right reading cultures. Adapt for right-to-left languages |
| **Size** | Larger elements attract attention first |
| **Contrast** | High-contrast elements stand out |
| **Color and saturation** | Reserved for exceptions |
| **Whitespace** | Isolates and emphasizes elements |
| **Grouping** | Related items placed together are processed as units |
| **Alignment** | Consistent alignment makes scanning easier |

#### Standard Screen Template

A fixed template places permanent elements in the same location on every screen so operators build muscle memory.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="100%" role="img" aria-label="Screen Layout Zones and Visual Hierarchy (svg_diagram)">
<title>Screen Layout Zones and Visual Hierarchy (svg_diagram)</title>
<rect width="900" height="540" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Screen Layout Zones and Visual Hierarchy (svg_diagram)</text>
<rect x="40" y="45" width="820" height="470" rx="8" fill="#f5f5f5" stroke="#455a64" stroke-width="2" />
<rect x="50" y="55" width="800" height="48" rx="4" fill="#e3f2fd" stroke="#1565c0" />
<text x="66" y="84" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">A. Header: title | path | user | time | mode</text>
<rect x="50" y="110" width="800" height="34" rx="4" fill="#ffebee" stroke="#c62828" />
<text x="66" y="132" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#b71c1c">B. Alarm banner (fixed, always visible)</text>
<rect x="50" y="151" width="150" height="300" rx="4" fill="#fffde7" stroke="#f9a825" />
<text x="125" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#795548">C. Secondary</text>
<text x="125" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#795548">navigation / KPIs</text>
<text x="125" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">(optional side zone)</text>
<rect x="208" y="151" width="642" height="300" rx="4" fill="#ffffff" stroke="#9e9e9e" />
<text x="529" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#424242">D. Content area</text>
<text x="529" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Primary process view, grouped by task and process flow</text>
<text x="529" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Key values near their related equipment, controls adjacent to feedback</text>
<text x="529" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Edges reserved for secondary information</text>
<rect x="50" y="458" width="800" height="48" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="66" y="487" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">E. Primary navigation bar (fixed position and order)</text>
</svg>

| Zone | Content | Rules |
| --- | --- | --- |
| **A. Header** | Screen title, breadcrumb, user and role, date and time, operating mode | Same position and style on every screen |
| **B. Alarm banner** | Highest-priority active alarms and counts | Never covered by popups where operators depend on it |
| **C. Secondary zone** | Section menu, KPIs, or context | Optional. Keep consistent |
| **D. Content area** | Process graphics, values, controls, trends | Group by task and process flow |
| **E. Navigation bar** | Primary navigation | Fixed order and position, active item highlighted |

#### Layout Rules for the Content Area

| Rule | Rationale |
| --- | --- |
| **Follow the process flow** (commonly left-to-right or top-to-bottom) | Matches the operator's mental model of the process |
| **Group related items** by proximity, shared background, or alignment | Gestalt grouping reduces cognitive load |
| **Place a value next to what it describes** | Avoids lookup and misreading |
| **Place controls near their feedback** | Operators see the result of an action immediately |
| **Align elements on a grid** | Tidy appearance and faster scanning |
| **Use whitespace deliberately** | Separates groups and avoids clutter |
| **Limit objects per screen** | Visual search time and render performance both benefit |
| **Keep consistent positions for common items** | Muscle memory and reduced search |
| **Use the edges for secondary information** | Primary area stays focused |
| **Avoid overlapping objects and tiny hotspots** | Mis-touches and visual confusion |
| **Keep critical information off the extreme edges** where bezel, parallax, or mounting angle may hinder viewing | Reliability of reading and touch |

#### Information Density

| Level | Description | Typical use |
| --- | --- | --- |
| **Low density** | Few objects, large and spaced | Overview, touch panels used at a distance |
| **Medium density** | Balanced content with clear grouping | Most operating screens |
| **High density** | Many values and objects | Diagnostic and engineering screens, used at close range by trained personnel |

There is no single correct density. The goal is to show **what is needed to perform the task**, not everything that is available. Move rarely needed details to a lower display level.

### Grouping, Alignment, and Spacing

| Technique | Use |
| --- | --- |
| **Proximity** | Related elements placed close together are seen as a group |
| **Common region** | A subtle background panel or thin border encloses a group |
| **Alignment** | Left-align labels and right-align numbers (or align decimal points) in columns |
| **Consistent spacing** | A spacing scale (for example multiples of a base unit) gives a regular rhythm |
| **Similarity** | Items of the same type look alike |
| **Whitespace** | Separation without lines reduces visual noise |

Avoid heavy borders around everything. When every element has a strong border, nothing stands out. Prefer grouping through spacing and subtle regions.

### Process Graphics and Symbol Design

| Principle | Application |
| --- | --- |
| **Simple, flat shapes** | Minimal detail reduces clutter and rendering load |
| **Consistent symbol set** | One library (for example ISA-5.1-style simplified symbols) used throughout |
| **Scale** | Make symbols large enough to see state and to touch, and small enough to preserve overall layout |
| **Line styles** | Use line style and weight (solid, dashed, thickness) to differentiate process, utility, and signal lines |
| **Flow direction** | Arrows or consistent direction conventions |
| **Labels** | Short, consistent equipment names near symbols |
| **State shown with more than color** | Fill pattern, icon, text |
| **No decorative 3D** | Shadows and gradients add noise and rendering cost |
| **Animation only when it conveys information** | For example a state change, not rotating fans |

### Controls and Interaction Layout

| Topic | Guidance |
| --- | --- |
| **Touch target size** | A commonly cited minimum for finger targets is roughly 9 to 10 mm, with larger sizes for gloved or vibrating environments. [Unverified] for a specific standard requirement |
| **Spacing between targets** | Enough to avoid adjacent mis-touches. Larger spacing for dangerous or irreversible actions |
| **Primary action placement** | Consistent location for confirm and cancel across dialogs |
| **Destructive or risky actions** | Separate from frequent actions, require confirmation, and label with the specific action |
| **Feedback** | Visible pressed state and, where useful, sound or haptic cue |
| **State visibility** | Show commanded state and actual state separately |
| **Disabled controls** | Clearly distinguishable, with an explanation of why disabled where practical |
| **Input fields** | Show current value, units, limits, and validate input |
| **Gestures** | Provide a visible alternative to any gesture |
| **Hardware keys** | Use for frequent or critical actions where tactile operation helps |

The pixel size of a touch target is:

$$p = s_{mm} \cdot \frac{\text{PPI}}{25.4}$$

For example, a 10 mm target on a 149 PPI display is about $10 \cdot 149 / 25.4 \approx 59$ pixels.

**Key Points**

- Locate frequently used controls where they are easy to reach and see, and place dangerous or rarely used controls behind deliberate steps.
- Touch behavior with gloves, moisture, and vibration should be tested on the real panel.

### Display of Process Values

| Element | Best practice |
| --- | --- |
| **Value, unit, and quality** | Show unit next to the value and indicate invalid or stale data distinctly |
| **Context** | Range bar with limits and setpoint beside the number |
| **Trend** | Small embedded trend for key variables |
| **Precision** | Show only meaningful decimal places, since extra digits add noise |
| **Alignment** | Align decimals in columns |
| **Change indication** | Subtle, informative, not flashing |
| **Out-of-range or invalid** | Distinct, non-color-only marker (for example hatching or "?") |

A normalized position for a range indicator is:

$$p = \frac{x - x_{min}}{x_{max} - x_{min}}$$

where $x$ is the value and $x_{min}$, $x_{max}$ are the display limits. For example, with a range of 0 to 200 and a value of 150, $p = 0.75$.

### Environment and Ergonomics

| Factor | Considerations |
| --- | --- |
| **Viewing distance** | Determines text size and object scale |
| **Viewing angle** | Keep the display roughly perpendicular to the line of sight where possible. Use wide-viewing-angle panels where operators view from the side |
| **Mounting height** | Place the screen so the operator can view it comfortably (commonly with the top of the screen at or slightly below eye level) and reach touch targets without strain. Follow regional ergonomic standards |
| **Lighting** | Control reflections and glare, provide dimming, and avoid very bright light sources in the field of view |
| **Noise and audio** | Alarm sounds must be audible and distinguishable over background noise but not startling or fatiguing |
| **Posture and duration** | Long-duration control-room work benefits from adjustable seating and monitor placement. Standing operators at machines need comfortable reach and viewing |
| **Gloves and PPE** | Test touch and visibility with the real gear (safety glasses, face shields, gloves) |
| **Vibration and motion** | Increase target size and spacing, and avoid fine gestures |
| **Fatigue and shift work** | Offer dimmed or night themes, and avoid unnecessary stimulation |

Relevant references include the ISO 9241 series (ergonomics of human-system interaction), ISO 11064 (ergonomic design of control centers), EN 894 (ergonomic requirements for displays and control actuators), and, for the process industries, ISA-101 and EEMUA 191 for alarms. Local regulations and customer specifications may impose additional requirements. [Unverified] for any specific clause, so check the current editions.

### Human Error and Design

| Error type | Description | Design countermeasure |
| --- | --- | --- |
| **Slip** | Correct intention, wrong action (mis-touch, wrong button) | Larger targets, spacing, confirmation for critical actions |
| **Lapse** | Forgetting a step | Checklists, guided sequences, state indication |
| **Mistake** | Wrong plan due to misunderstanding | Context display, clear status, "waiting for" messages |
| **Violation** | Deliberate deviation from procedure | Realistic procedures, access control, audit |
| **Mode error** | Action appropriate in one mode but wrong in another | Prominent mode indication, read-back from the controller |
| **Automation surprise** | System does something the operator did not expect | Show what automation is doing and why |

Design principles drawn from this: make **state visible**, make **actions reversible or confirmed**, provide **feedback** for every action, and show **commanded versus actual** values.

### Stress, Workload, and Abnormal Situations

Operators do not behave the same under stress. Under high workload or alarm floods, attention narrows, working memory degrades, and people revert to learned habits.

| Design implication | Practice |
| --- | --- |
| **Detect and respond within the same view** | The overview and area screens should show abnormal conditions and give access to the first responses |
| **Minimize navigation in emergencies** | Short, constant paths to alarm list and key equipment |
| **Avoid new, unfamiliar layouts at critical moments** | Consistency across displays and across shifts |
| **Reduce nuisance information** | Rationalized alarms and filtered views |
| **Make key actions findable** | Predictable locations, labeled clearly |
| **Support handover** | Visible mode, active overrides, bypasses, and shelved alarms |
| **Train and rehearse** | Simulator and scenario-based training |

An HMI that looks clean in steady state but fails during upsets does not meet its purpose, so **evaluate displays in abnormal scenarios**.

### PLC-Side Support for Human-Factors-Oriented Design

Many good display features depend on the quality of data supplied by the controller.

| HMI feature | Required PLC data |
| --- | --- |
| Analog indicator with range and limits | Value, engineering range, alarm limits, setpoint, unit |
| Quality indication | Validity or status for each value (good, uncertain, bad) |
| Redundant alarm coding | Alarm priority and acknowledgment state per alarm |
| Alarm roll-up on navigation | Summary status per area or unit, computed in the PLC |
| Command versus actual state | Separate command bits and feedback bits |
| "Waiting for" messages | Sequence step numbers or reason codes from the sequence logic |
| Mode display | Mode read back from the controller |
| Bypass and out-of-service visibility | Dedicated status bits |
| Consistent object behavior | Structured data types (UDTs) for each equipment type |

**Example**

The following Structured Text sketch derives a single "worst alarm priority" and a "waiting for" reason code in the PLC. The HMI then displays them with the standard coding, so no scripting is needed on the screen. Names are illustrative.

```iecst
TYPE E_WaitReason :
(
    None            := 0,
    GuardDoorOpen   := 1,
    InfeedSensor    := 2,
    AirPressureLow  := 3,
    OperatorAck     := 4
) INT;
END_TYPE

VAR_GLOBAL
    Machine_WorstAlarm : USINT;        // 0 = none, 1..3 priority (1 = most severe)
    Machine_WaitReason : E_WaitReason; // for the status line
END_VAR

VAR
    i : INT;
END_VAR

// Worst (lowest number = most severe) active alarm priority
Machine_WorstAlarm := 0;
FOR i := 1 TO 50 DO
    IF AlarmTable[i].Active THEN
        IF Machine_WorstAlarm = 0 OR AlarmTable[i].Priority < Machine_WorstAlarm THEN
            Machine_WorstAlarm := AlarmTable[i].Priority;
        END_IF
    END_IF
END_FOR

// Reason the machine is not advancing (priority order matters)
IF NOT GuardDoorClosed THEN
    Machine_WaitReason := E_WaitReason.GuardDoorOpen;
ELSIF NOT AirPressureOK THEN
    Machine_WaitReason := E_WaitReason.AirPressureLow;
ELSIF NOT InfeedPartPresent THEN
    Machine_WaitReason := E_WaitReason.InfeedSensor;
ELSIF StepNeedsAck THEN
    Machine_WaitReason := E_WaitReason.OperatorAck;
ELSE
    Machine_WaitReason := E_WaitReason.None;
END_IF
```

The HMI status line maps `Machine_WaitReason` to a text list (for example "Waiting for guard door to close") so operators see an actionable message instead of a bank of interlock bits. This mapping is also where localization is handled.

### Localization and Accessibility

| Topic | Guidance |
| --- | --- |
| **Language** | Use text lists with language switching, and size fields for text expansion |
| **Reading direction** | Plan mirrored layouts for right-to-left languages |
| **Icons** | Pair icons with text, since icon meaning varies by culture and training |
| **Color symbolism** | Color meanings differ across cultures. Rely on the site's documented convention and on redundant cues |
| **Number and date formats** | Follow regional conventions consistently |
| **Contrast and legibility** | Maintain adequate contrast in all themes |
| **Motion sensitivity** | Avoid flashing in the photosensitive range and avoid unnecessary motion |
| **Audio alternatives** | Provide visual equivalents for audio alarms and the reverse, since some operators may have hearing or vision limitations |
| **Keyboard or hardware alternatives** | Support operation without fine touch gestures |

### Design Process and Evaluation

```mermaid
flowchart TD
    A["1. Understand operators, tasks, environment, and lighting"] --> B["2. Define palette, typography, and layout in the style guide"]
    B --> C["3. Verify contrast and color-vision-deficiency safety"]
    C --> D["4. Build templates and library objects"]
    D --> E["5. Prototype key screens"]
    E --> F["6. Review with operators in the real environment"]
    F --> G["7. Test in normal and abnormal scenarios"]
    G --> H{"Legible, fast, error-tolerant?"}
    H -->|"No"| B
    H -->|"Yes"| I["8. Release, train, and monitor"]
    I --> J["9. Audit conformance and update the style guide"]
```

| Method | Purpose |
| --- | --- |
| **Palette and contrast check** | Verify contrast ratios and CVD distinguishability before building |
| **Grayscale test** | Confirm critical distinctions without color |
| **CVD simulation** | Check screenshots with color-blindness simulators |
| **Screenshot review in real lighting** | See the display as operators will |
| **Legibility test at distance** | Verify text readable at the real viewing distance |
| **Task-based usability test** | Measure time and errors on representative tasks |
| **Abnormal scenario test** | Alarm flood, instrument failure, communication loss |
| **Five-second test** | Show a screen briefly and ask what the operator understood, to test visual hierarchy |
| **Heuristic review** | Check against the style guide and human-factors principles |
| **Audit** | Periodically compare deployed screens against the style guide |

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Too many bright colors | Nothing stands out, habituation | Restrict to a reserved palette |
| Color as the only cue | Missed information for operators with CVD, poor printouts | Add shape, text, position |
| Alarm colors used for normal states | Confusion and false alarms in perception | Reserve alarm colors |
| Red-green only distinctions | CVD failure | Use luminance difference and redundant cues |
| Saturated blue text on dark background | Poor legibility | Use lighter, less saturated tones |
| Low-contrast gray on gray | Fatigue, errors in poor lighting | Check contrast ratios on the real display |
| Decorative gradients and 3D | Visual noise and rendering load | Flat, simple graphics |
| Continuous flashing | Habituation, distraction, photosensitivity risk | Flash only unacknowledged alarms, and slowly |
| Inconsistent layout between screens | Lost orientation | Shared template |
| Tiny touch targets | Mis-touches, especially with gloves | Size for the real conditions |
| Cluttered overview | Poor situational awareness | Show only key status and links |
| Values without units or context | Misinterpretation | Units, ranges, limits, trends |
| Screens designed on a desk monitor only | Unreadable at the machine | Test on the target panel and in the real environment |
| Style guide not enforced | Drift over years | Central library, change control, audits |
| Ignoring operator feedback | Rejection and workarounds | Co-design and pilot |

### Best Practices

- Start from **operators, tasks, and the environment**, and define a documented **style guide** with exact color values, typography, and layout rules.
- Use a **neutral background** and a **small, reserved set of meaningful colors**. Keep alarm colors exclusive to abnormal conditions.
- Apply **redundant coding** (color plus shape, text, or position) for every critical status.
- Verify **contrast** numerically and in the real environment, and test in **grayscale** and with **CVD simulation**.
- Size text and targets from the **viewing distance, display PPI, gloves, and vibration**, not from desktop impressions.
- Use a **fixed layout template** (header, alarm banner, content, navigation) and keep common items in constant positions.
- **Group** related items by proximity and alignment, place **values next to what they describe** and **controls near their feedback**.
- Prefer **simple, flat graphics** and animate only when motion conveys information.
- Show **information in context**: units, ranges, limits, setpoints, trends, and data quality.
- Show **commanded and actual** states separately, and read modes back from the controller.
- Provide **PLC-calculated summaries** (worst alarm, roll-ups, wait reasons) so the HMI stays a presentation layer.
- Design and test for **abnormal situations and stress**, not only for steady state.
- Provide **dimming or alternate themes** where lighting varies, and avoid flashing in photosensitive ranges.
- **Pilot with operators**, collect feedback, and audit conformance to the style guide over the life of the system.
- Keep **safety functions hardwired** or in certified systems, and never rely on color or layout for safety.

**Key Points**

- Human factors defines how perception, memory, attention, and error shape HMI effectiveness. Color and layout are the main design tools to support them.
- Color should carry meaning and be restrained. Reserve saturated colors for abnormal states, keep one meaning per color, and always add redundant cues such as shape and text.
- Account for color vision deficiency, verify luminance contrast numerically, and test in grayscale and in real lighting.
- Use a fixed screen template, visual hierarchy, grouping, alignment, and consistent placement so operators can orient and find information quickly.
- Size text and touch targets for the real viewing distance, display density, gloves, and vibration.
- Show information with context and quality, separate commanded from actual states, and support operators in abnormal and high-stress situations.
- The PLC supplies much of what good design needs (limits, quality, priorities, roll-ups, wait reasons), and the HMI presents it consistently through a library governed by a style guide.
- Numeric guidelines vary by standard and application, so validate with operators and the applicable standards, and keep safety functions independent of the HMI.

**Conclusion**

Color, layout, and human factors determine whether an HMI helps operators or hinders them. A restrained, meaningful palette with redundant cues, verified contrast, and color-vision-deficiency safety makes abnormal conditions stand out. A consistent layout template, clear visual hierarchy, and grouping that mirrors the process make information easy to find and act on. Considering the real environment (lighting, distance, gloves, vibration), the limits of perception and memory, and the conditions of stress and abnormal operation grounds these choices in how operators actually work. PLC engineers support this by supplying structured, quality-tagged data with limits, priorities, and derived summaries, and by maintaining a central library and style guide under change control. Evaluating the result with operators in realistic scenarios closes the loop and keeps the HMI effective over the life of the machine or plant.

**Related Topics**

- ISA-101 HMI lifecycle, philosophy, and style guide development
- High performance HMI design and situational awareness
- Alarm management (ISA-18.2 / IEC 62682) and alarm presentation
- Screen hierarchy and navigation design
- Faceplate and library object design against PLC data types
- Color vision deficiency simulation and accessible design
- Typography and numeric display conventions
- ISO 9241, ISO 11064, and EN 894 ergonomic standards
- Machine safety indicators and pushbutton color conventions (IEC 60204-1, IEC 60073)
- Touch interaction design for gloves and harsh environments
- Operator workload, fatigue, and shift-work considerations
- Human error models and error-tolerant design
- Operator task analysis and usability testing methods
- Localization and multi-language HMI layout
- HMI style guide governance and audit