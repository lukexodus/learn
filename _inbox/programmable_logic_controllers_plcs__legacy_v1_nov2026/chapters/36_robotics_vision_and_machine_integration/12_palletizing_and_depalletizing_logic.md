## Palletizing and Depalletizing Logic


### Overview

Palletizing is the process of arranging products (cases, bags, trays, drums, or sacks) onto a pallet in a defined pattern so they can be stored and shipped as a stable unit load. Depalletizing is the reverse: removing products from a pallet one unit or one layer at a time and feeding them to a downstream process such as a conveyor, filler, or packing line.

In a PLC-based cell, the **palletizing logic** is the software that decides *where* each product goes (position, orientation, layer), *when* a layer or pallet is complete, *what* to do when something goes wrong, and *how* to coordinate the robot or palletizer, conveyors, pallet dispensers, stretch wrappers, safety devices, and the plant's supervisory systems.

**Key Points**

- A pallet pattern is data (a table of coordinates and orientations), not hard-coded motion. The PLC or robot indexes through the table with a counter.
- A palletizing cycle is a sequence of confirmed steps: product present, pick, move, place, release, count, layer check, pallet complete.
- Counters and pattern indices must survive power loss and restarts, otherwise a restart can cause collisions or mis-stacked loads.
- Depalletizing adds uncertainty: the true product position is not guaranteed, so sensing (layer height detection, vision, or both) is part of the logic.
- Pallet stability, not only speed, drives pattern design.

### System Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img">
<title>Palletizing Cell Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Palletizing Cell Architecture (svg_diagram)</text>
<rect x="30" y="60" width="170" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">PLC</text>
<text x="115" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Sequence, counters, recipes</text>
<rect x="320" y="60" width="170" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="405" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Robot / Palletizer</text>
<text x="405" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Motion and EOAT</text>
<rect x="610" y="60" width="170" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="695" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Safety Controller</text>
<text x="695" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Scanners, gates, E-stop</text>
<line x1="200" y1="95" x2="320" y2="95" stroke="#111111" stroke-width="2" />
<text x="260" y="86" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Fieldbus</text>
<line x1="490" y1="95" x2="610" y2="95" stroke="#111111" stroke-width="2" />
<text x="550" y="86" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Safe I/O</text>
<rect x="30" y="200" width="170" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="115" y="226" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Infeed Conveyor</text>
<text x="115" y="245" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Product, pick position sensor</text>
<line x1="115" y1="130" x2="115" y2="200" stroke="#111111" stroke-width="2" />
<rect x="320" y="200" width="170" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="405" y="226" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Pallet Station</text>
<text x="405" y="245" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Pallet present, height sensor</text>
<line x1="405" y1="130" x2="405" y2="200" stroke="#111111" stroke-width="2" />
<rect x="610" y="200" width="170" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="695" y="226" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Outfeed Conveyor</text>
<text x="695" y="245" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Full pallet, wrapper</text>
<line x1="490" y1="230" x2="610" y2="230" stroke="#111111" stroke-width="2" />
<line x1="200" y1="230" x2="320" y2="230" stroke="#111111" stroke-width="2" stroke-dasharray="6 4" />
<text x="260" y="222" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Product flow</text>
<rect x="30" y="320" width="170" height="70" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="115" y="348" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Pallet Dispenser</text>
<text x="115" y="368" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Empty pallet and slip sheet</text>
<line x1="200" y1="355" x2="405" y2="355" stroke="#111111" stroke-width="2" />
<line x1="405" y1="355" x2="405" y2="260" stroke="#111111" stroke-width="2" />
<rect x="610" y="320" width="170" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="695" y="348" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">HMI / MES</text>
<text x="695" y="368" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Recipes, labels, traceability</text>
<line x1="695" y1="320" x2="695" y2="260" stroke="#111111" stroke-width="2" stroke-dasharray="3 3" />
<line x1="610" y1="355" x2="200" y2="130" stroke="#7e22ce" stroke-width="1" stroke-dasharray="2 4" />
</svg>

**Typical equipment**

| Equipment | Role |
| --- | --- |
| Articulated or SCARA robot, or gantry/Cartesian | Moves the product to the target position |
| Layer palletizer | Forms an entire layer on a staging table, then lifts it onto the pallet |
| Conventional high-level/low-level palletizer | Fixed-mechanism machine, high throughput |
| Infeed conveyor with accumulation and stop | Presents a single product or row at a known pick position |
| Case turner / row former | Orients and groups products before pick-up |
| Pallet dispenser | Supplies empty pallets |
| Slip-sheet or tier-sheet dispenser | Places sheets between layers |
| Stretch wrapper, strapper, labeler | Downstream pallet finishing |
| Safety light curtains, area scanners, gates | Protect the pallet exchange area |

### Pallet Fundamentals

| Parameter | Typical Value | Notes |
| --- | --- | --- |
| Pallet size (North America, GMA) | 1219 x 1016 mm (48 x 40 in) | Most common in the US |
| Pallet size (EUR/EPAL) | 1200 x 800 mm | Common in Europe |
| Pallet size (ISO) | 1200 x 1000 mm | Widely used internationally |
| Pallet deck height | About 140-160 mm | Varies by pallet type |
| Maximum stack height | Application-specific (often about 1.5-2.0 m including pallet) | Set by truck, racking, and stability limits |

Dimensions and limits vary by industry, customer, and region. Always take them from the actual specification.

### Pattern Concepts

#### Pattern Terminology

- **Pattern:** the arrangement of products within one layer.
- **Layer:** one complete level of products.
- **Tier / layer index:** the layer number counted from the pallet deck.
- **Overhang / underhang:** whether the products extend beyond or stay inside the pallet edges.
- **Interlocking (staggered) pattern:** alternate layers are rotated or mirrored so the joints do not line up, which improves load stability.
- **Column stack:** every layer is identical and aligned, which maximizes compression strength but is less stable laterally.

#### Common Pattern Families

| Pattern | Description | Use |
| --- | --- | --- |
| Column | Identical layers, directly stacked | Rigid boxes where compression strength matters |
| Brick (staggered) | Layers alternate by shifting half a product | Common general purpose |
| Pinwheel | Products rotate around a central void or block | Square-ish pallets with high stability |
| Split-row / row rotation | Rows alternate orientation | Mixed orientation fills |
| Mixed-case / mixed-SKU | Several product types, built by a mixing algorithm | Order picking, distribution centers |

#### Mermaid Illustration of a Layer Sequence

```mermaid
flowchart LR
    A[Layer 1: Pattern A] --> B[Layer 2: Pattern B - rotated 180 deg]
    B --> C[Layer 3: Pattern A]
    C --> D[Layer 4: Pattern B]
    D --> E[Slip sheet optional]
    E --> F[Top layer or top cap]
```

### Pattern Math

#### Products per Layer

Treating a simple grid layout, with product footprint $l \times w$ and usable pallet area $L \times W$:

$$N_{layer} = \left\lfloor \frac{L}{l} \right\rfloor \cdot \left\lfloor \frac{W}{w} \right\rfloor$$

The best orientation (product rotated 90 degrees) is whichever yields the larger $N_{layer}$. Mixed orientation patterns (pinwheel, split row) often exceed the simple grid.

**Example**

Pallet 1200 x 1000 mm, box 400 x 300 mm, no overhang.

Orientation A (400 along 1200, 300 along 1000):

$$N_A = \lfloor 1200/400 \rfloor \cdot \lfloor 1000/300 \rfloor = 3 \cdot 3 = 9$$

Orientation B (300 along 1200, 400 along 1000):

$$N_B = \lfloor 1200/300 \rfloor \cdot \lfloor 1000/400 \rfloor = 4 \cdot 2 = 8$$

Orientation A gives 9 per layer. A mixed pattern could potentially place more by using the leftover strip (1000 - 900 = 100 mm), but 100 mm is too narrow for a box, so 9 remains the practical answer for this pattern.

#### Area Utilization

$$U = \frac{N_{layer} \cdot l \cdot w}{L \cdot W}$$

For the example: $U = \dfrac{9 \cdot 400 \cdot 300}{1200 \cdot 1000} = \dfrac{1{,}080{,}000}{1{,}200{,}000} = 0.90$, or 90 percent.

#### Total Products and Stack Height

$$N_{total} = N_{layer} \cdot N_{layers}, \qquad H = H_{pallet} + N_{layers} \cdot h + N_{sheets} \cdot t_{sheet}$$

where $h$ is the product height, $H_{pallet}$ is the pallet height, and $t_{sheet}$ is the slip sheet thickness.

**Example**

Box height 250 mm, 8 layers, pallet height 150 mm, no slip sheets:

$$H = 150 + 8 \cdot 250 = 2150\ \text{mm}$$

If the maximum allowed height is 2000 mm, reduce to 7 layers: $H = 150 + 7 \cdot 250 = 1900$ mm. The PLC should compare the calculated height with the limit before the recipe is released.

#### Weight Check

$$W_{total} = W_{pallet} + N_{total} \cdot m_{box}$$

The result is compared with the pallet, racking, and truck load limit.

### Position Calculation

Pattern positions are normally stored as offsets from a pallet origin. The robot or PLC calculates the target for product index $i$ in layer $k$.

For a pallet origin $(X_0, Y_0, Z_0)$ and a stored pattern table with offsets $(x_i, y_i, \theta_i)$:

$$X = X_0 + x_i, \qquad Y = Y_0 + y_i, \qquad Z = Z_0 + (k-1) \cdot h + z_{approach}$$

The orientation about the vertical axis is $\theta_i$, and it is applied to the gripper rotation axis.

For a mirrored layer, the offsets are reflected across the pallet center lines:

$$x_i' = L - x_i - l, \qquad y_i' = y_i$$

(for a mirror about the pallet vertical center line, with the box footprint $l$ accounted for if the stored point is a corner rather than a center).

**Key Points**

- Store reference points consistently (box center versus corner), because mixing conventions is a common source of collision and overhang errors.
- Use an approach point above the target and a retract point after release, so motion into and out of the stack is vertical.
- Add compensation for product dimension tolerance, particularly on soft bags, where height varies.

### Pattern Data Structure in Structured Text

```iecst
TYPE ST_PatternPoint :
STRUCT
    rX      : REAL;   // mm, offset from pallet origin
    rY      : REAL;   // mm
    rRz     : REAL;   // deg, rotation about vertical
END_STRUCT
END_TYPE

TYPE ST_Layer :
STRUCT
    iCount  : INT;                            // products in this layer
    aPoints : ARRAY[1..30] OF ST_PatternPoint;
END_STRUCT
END_TYPE

TYPE ST_Recipe :
STRUCT
    sName          : STRING[30];
    rBoxLength     : REAL;     // mm
    rBoxWidth      : REAL;     // mm
    rBoxHeight     : REAL;     // mm
    rBoxMass       : REAL;     // kg
    iLayersTotal   : INT;
    iPatternOfLayer: ARRAY[1..20] OF INT;     // 1 = pattern A, 2 = pattern B
    aPatterns      : ARRAY[1..2] OF ST_Layer;
    xSlipSheet     : BOOL;     // slip sheet between layers
    rMaxHeight     : REAL;     // mm
END_STRUCT
END_TYPE
```

### Palletizing State Machine

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> WAIT_PALLET: Cell ready
    WAIT_PALLET --> WAIT_PRODUCT: Pallet present and verified
    WAIT_PRODUCT --> PICK: Product at pick position
    PICK --> MOVE_TO_PLACE: Grip confirmed
    MOVE_TO_PLACE --> PLACE: At approach point
    PLACE --> RELEASE: At place point
    RELEASE --> UPDATE_COUNT: Release confirmed
    UPDATE_COUNT --> WAIT_PRODUCT: More products in layer
    UPDATE_COUNT --> LAYER_DONE: Layer full
    LAYER_DONE --> SLIP_SHEET: Slip sheet required
    LAYER_DONE --> WAIT_PRODUCT: Next layer
    SLIP_SHEET --> WAIT_PRODUCT: Sheet placed
    LAYER_DONE --> PALLET_DONE: Last layer complete
    PALLET_DONE --> EXIT_PALLET: Pallet released to outfeed
    EXIT_PALLET --> WAIT_PALLET: Pallet cleared
    PICK --> FAULT: Grip timeout
    PLACE --> FAULT: Collision or position error
    FAULT --> INIT: Reset and recovery
```

### Structured Text: Palletizing Sequence

The following program shows a PLC-supervised palletizing sequence with a pattern index, layer counter, and robot handshake. Signal names are illustrative.

```iecst
PROGRAM PRG_Palletize
VAR
    stRecipe     : ST_Recipe;          // active recipe, loaded from HMI
    iStep        : INT := 0;
    iBoxInLayer  : INT := 0;           // 0-based count of boxes placed in current layer
    iLayer       : INT := 1;           // current layer number (1-based)
    iPatternId   : INT;
    rTargetX     : REAL;
    rTargetY     : REAL;
    rTargetZ     : REAL;
    rTargetRz    : REAL;

    xStart       : BOOL;
    xStop        : BOOL;
    xReset       : BOOL;
    xPalletOk    : BOOL;     // pallet present sensor
    xProductAtPick : BOOL;   // product present at pick position
    xRobBusy     : BOOL;     // from robot
    xRobDone     : BOOL;     // from robot: current motion complete
    xRobFault    : BOOL;
    xRobPick     : BOOL;     // to robot
    xRobPlace    : BOOL;     // to robot
    xPalletFull  : BOOL;
    xFault       : BOOL;
END_VAR

iPatternId := stRecipe.iPatternOfLayer[iLayer];

CASE iStep OF

    0: // IDLE
        xPalletFull := FALSE;
        IF xStart AND xPalletOk AND NOT xFault THEN
            iBoxInLayer := 0;
            iLayer := 1;
            iStep := 10;
        END_IF

    10: // WAIT FOR PRODUCT
        IF xProductAtPick AND NOT xRobBusy THEN
            // compute target for the next product
            rTargetX  := stRecipe.aPatterns[iPatternId].aPoints[iBoxInLayer + 1].rX;
            rTargetY  := stRecipe.aPatterns[iPatternId].aPoints[iBoxInLayer + 1].rY;
            rTargetRz := stRecipe.aPatterns[iPatternId].aPoints[iBoxInLayer + 1].rRz;
            rTargetZ  := REAL_TO_REAL(iLayer - 1) * stRecipe.rBoxHeight;
            xRobPick  := TRUE;
            iStep := 20;
        END_IF

    20: // ROBOT PICKS
        IF xRobDone THEN
            xRobPick  := FALSE;
            xRobPlace := TRUE;
            iStep := 30;
        ELSIF xRobFault THEN
            iStep := 99;
        END_IF

    30: // ROBOT PLACES
        IF xRobDone THEN
            xRobPlace := FALSE;
            iBoxInLayer := iBoxInLayer + 1;
            iStep := 40;
        ELSIF xRobFault THEN
            iStep := 99;
        END_IF

    40: // COUNT CHECK
        IF iBoxInLayer >= stRecipe.aPatterns[iPatternId].iCount THEN
            iBoxInLayer := 0;
            iLayer := iLayer + 1;
            IF iLayer > stRecipe.iLayersTotal THEN
                iStep := 50;       // pallet complete
            ELSE
                iStep := 10;
            END_IF
        ELSE
            iStep := 10;
        END_IF

    50: // PALLET COMPLETE
        xPalletFull := TRUE;
        IF NOT xPalletOk THEN       // pallet removed by outfeed
            iStep := 0;
        END_IF

    99: // FAULT
        xFault := TRUE;
        xRobPick := FALSE;
        xRobPlace := FALSE;
        IF xReset THEN
            xFault := FALSE;
            iStep := 0;            // recovery strategy should be defined per application
        END_IF

END_CASE
```

**Key Points**

- The index of the next target (`iBoxInLayer`, `iLayer`) should be stored in retentive (persistent) memory, so a power loss mid-pallet does not reset the count to zero while the pallet is physically half full.
- Use array bounds checks. An index beyond `iCount` should raise a fault, not read garbage.
- A recovery step after a fault is application-specific: options are resuming at the same index, re-verifying the layer with a sensor, or manually clearing the pallet.

### Handshaking with the Robot

The PLC-to-robot interface is typically a small set of command and status bits plus a data block for the target.

| Signal | Direction | Meaning |
| --- | --- | --- |
| `Cmd_Pick` | PLC to robot | Start a pick cycle |
| `Cmd_Place` | PLC to robot | Move to the target and place |
| `Target_X/Y/Z/Rz` | PLC to robot | Place coordinates, if the PLC drives positions |
| `Pattern_Index` | PLC to robot | Alternative: robot looks up the pattern stored in its own controller |
| `Rob_Ready` | Robot to PLC | Robot is able to accept a command |
| `Rob_Busy` | Robot to PLC | Motion in progress |
| `Rob_Done` | Robot to PLC | Motion or action complete |
| `Rob_Fault` | Robot to PLC | Robot error |
| `Grip_Ok` | Robot or tool to PLC | Part gripped (confirmed) |
| `Pallet_Ready` | PLC to robot | Safe to enter pallet zone |

**Two common design choices**

| Approach | How it works | Advantages | Drawbacks |
| --- | --- | --- | --- |
| PLC-driven positions | PLC computes and sends coordinates each cycle | Central pattern logic, easy recipe management | Needs data exchange per pick, more commissioning on the robot |
| Robot-driven palletizing | Robot built-in palletizing function or program holds patterns | Fast, vendor-supported motion optimization | Vendor-specific, harder to standardize across robot brands |

The right choice depends on the robot brand, the line speed, and the plant's standardization policy.

### Layer Formation and Layer Palletizers

A layer palletizer assembles a full layer on a table, then lifts it as a unit.

1. Products arrive in rows from the conveyor.
2. A row former and turner position products according to the pattern.
3. A pusher compresses rows into a layer.
4. The layer is picked by a clamp or vacuum head and lowered onto the pallet.

PLC logic is count-based per row, with sensors confirming the layer size before the lift. A key interlock: never lift a layer unless the sensor shows the expected product count and the gripping head confirms the grip.

### Slip Sheets, Tier Sheets, and Top Caps

- A **slip sheet** is a sheet of cardboard or plastic between layers that improves stability and protects the product.
- A **top cap** or top frame is placed on the last layer.
- Logic: after `LAYER_DONE`, if the recipe requires a sheet, pick and place a sheet using vacuum, then verify with a sensor that the sheet is on the stack. Count sheets to detect an empty magazine and raise a low-stock warning.

### Depalletizing Logic

Depalletizing removes products from the pallet. It is more complex than palletizing because pallets can be mis-built, product positions vary, and layers can shift.

```mermaid
stateDiagram-v2
    [*] --> WAIT_PALLET
    WAIT_PALLET --> MEASURE_LAYER: Pallet present
    MEASURE_LAYER --> PICK_PRODUCT: Layer height and positions known
    MEASURE_LAYER --> FAULT: Height out of range
    PICK_PRODUCT --> PLACE_ON_CONVEYOR: Grip confirmed
    PLACE_ON_CONVEYOR --> CHECK_LAYER: Product released
    CHECK_LAYER --> MEASURE_LAYER: Layer not empty
    CHECK_LAYER --> REMOVE_SHEET: Layer empty and sheet present
    REMOVE_SHEET --> MEASURE_LAYER: Sheet removed
    CHECK_LAYER --> PALLET_EMPTY: Last layer removed
    PALLET_EMPTY --> EXIT_EMPTY: Pallet released to dispenser stack
    EXIT_EMPTY --> WAIT_PALLET
    PICK_PRODUCT --> FAULT: Grip failed
```

#### Layer Height Detection

The robot or a fixed sensor must know the Z position of the top layer. Common methods:

| Method | How | Pros | Cons |
| --- | --- | --- | --- |
| Counting layers | Z computed from the layer count in the recipe | Simple | Breaks if the pallet was not full or the count is wrong |
| Touch-down (probe) | Gripper descends slowly until contact or vacuum | Works with unknown height | Slower, risk of crushing |
| Photoelectric or light curtain | Beam height scanned on layer removal | Fast | Needs clean mounting and alignment |
| Laser distance sensor | Measures distance to the top surface | Continuous reading | Reflection issues on shiny surfaces |
| 2D/3D vision | Camera computes top surface pose | Flexible, handles mixed or shifted loads | Cost, lighting, calibration |

#### Depalletizing Pick Position

With a known pattern, the PLC reverses the palletizing index (highest layer, last position first). With real products that may be shifted or rotated, a vision system supplies each pick pose, and the PLC validates that the pose lies inside the pallet envelope and inside the robot's reach before sending it.

#### Depalletizing Counter Logic

$$N_{remaining} = N_{total} - N_{picked}$$

The layer is considered empty when $N_{picked}$ for the layer equals the layer count or when the sensor shows no product at the layer height, whichever the application defines as authoritative. A disagreement between the counter and the sensor should raise a warning, because it can mean a missed pick, a double pick, or a mis-built pallet.

**Key Points**

- Never trust the count alone. Cross-check with a sensor at layer boundaries.
- Handle slip sheets and tier sheets as separate pick actions with their own vacuum tool or gripper section.
- Add detection for tilted or collapsed layers before the robot enters the stack.

### Mixed-Case Palletizing

Mixed-case (mixed-SKU) palletizing builds a pallet from several product types in the order picked or according to an order list. The logic is more algorithmic:

1. Receive the order list: SKU, quantity, dimensions, weight, fragility, stacking limit.
2. Sort products by rules: heaviest and sturdiest at the bottom, fragile on top, grouped by store or zone if required.
3. Place each item at a free position using a packing algorithm (for example, a layer-by-layer greedy fit with a 2D or 3D placement search).
4. Validate stability: center of gravity, support area under each box, and overall height.
5. Output a placement list (SKU, X, Y, Z, rotation) to the robot.

The planning algorithm commonly runs on a higher-level controller or software (for example, a WMS or an industrial PC), while the PLC supervises execution, safety, and confirmation. Support-area rules (for example, requiring a minimum percentage of the box base to be supported by the layer below) are application specific, so set them from the customer's loading standard [Inference].

### Stability Considerations

A simple check on the center of gravity of the stack:

$$x_{cg} = \frac{\sum m_i x_i}{\sum m_i}, \qquad y_{cg} = \frac{\sum m_i y_i}{\sum m_i}$$

The center of gravity should lie close to the pallet center and well within the pallet footprint. Pallets that are tall relative to their base need additional measures: interlocking patterns, stretch wrap, corner boards, strapping, or glue (adhesive) between layers.

A basic tipping consideration for a lateral acceleration $a_{lat}$ (for example, during transport or braking) is that tipping begins when:

$$\frac{a_{lat}}{g} > \frac{B/2}{H_{cg}}$$

where $B$ is the pallet base dimension in the direction of the acceleration and $H_{cg}$ is the height of the center of gravity above the support surface. This is a simplified rigid-body model that ignores friction, load shift, and wrap effects, so actual stability is validated by testing against the relevant transport standard.

### Pallet Presence, Quality, and Verification

| Check | Sensor | Logic |
| --- | --- | --- |
| Pallet present | Photoelectric or inductive | Do not start without a pallet |
| Pallet position | Centering fixtures plus sensors | Reject misaligned pallets |
| Pallet type / size | Sensor array or recipe selection | Compare to the recipe |
| Pallet damage | Vision or manual inspection | Optional, reject broken boards |
| Product present at pick | Photoelectric | Gate the pick command |
| Product dimension | Light curtain or laser | Reject oversize or crushed cases |
| Product weight | Checkweigher upstream | Reject if outside tolerance |
| Layer complete | Count and sensor | Confirm before layer transfer |
| Pallet height | Light curtain at the exit | Check against the recipe |
| Label | Label printer or scanner | Verify the pallet label content |

### Recipe Management and Changeover

A recipe contains all the data for one product and pattern. Typical content:

- Product dimensions, mass, and gripper selection
- Pattern definitions (one or more layer patterns and the layer sequence)
- Slip sheet rules
- Speed and acceleration profile
- Pallet type and height limits
- Label and traceability settings

**Changeover logic**

1. Block new picks.
2. Finish or clear the current pallet according to policy.
3. Load the new recipe and validate it (dimensions, height, weight, array bounds).
4. Confirm the gripper or tool matches the recipe, or trigger a tool change.
5. Reset counters and set the pallet origin.
6. Require operator confirmation for the first pallet, if the plant procedure demands it.

### Safety

Palletizing cells often need a pallet exchange area where people enter while the robot continues working on another station.

- **Standards:** ISO 10218-1 and ISO 10218-2 cover robot and robot system safety, and ISO 13849-1 (performance level) or IEC 62061 (SIL) govern the safety functions. For palletizers there are also machinery-specific standards (for example, ANSI/RIA R15.06 in North America, and EN 415-4 for palletisers in Europe), and the exact requirement depends on region and machine type [Inference: confirm with the current published version of each standard].
- **Common safeguards:** fixed guarding, light curtains with muting for pallet entry, area scanners, interlocked gates, and two-station layouts where one station is safeguarded while the robot works the other.
- **Muting:** muting must be implemented in a safety-rated device and logic, not in standard PLC code.
- **Restart:** after a protective stop, require a deliberate reset and verification that the zone is clear.
- **Emergency recovery:** define how to remove the product from the gripper and how to restore the robot to a position from which the cycle can resume.

A risk assessment by a qualified person determines the actual safety design, and requirements vary by jurisdiction and application.

### Fault Handling and Recovery

| Fault | Typical Cause | Recommended Response |
| --- | --- | --- |
| Grip failure | Vacuum leak, wrong product, damaged case | Retry limited times, then alarm |
| Product dropped | Insufficient grip, high acceleration | Stop, clear the area, verify the layer before resuming |
| Pallet missing | Dispenser empty, sensor failure | Hold, call operator, show the cause |
| Pattern index error | Counter corruption, wrong recipe | Stop, require operator verification of the layer |
| Collision or over-torque | Misplaced product, shifted layer | Stop, retract, inspect the layer |
| Height out of range | Wrong layer count, missing slip sheet | Alarm, reject the pallet |
| Communication loss (PLC/robot) | Network failure | Safe stop and a controlled restart |
| Power loss mid-cycle | Outage | On restart, restore the counters from retentive memory and have the operator verify the pallet |

**Recovery strategy:** after any interruption in which the pallet state may be uncertain, provide a *pallet verification* mode. The operator or a sensor confirms the number of boxes in the current layer, and the PLC sets `iBoxInLayer` accordingly before automatic mode resumes.

### Throughput and Cycle Time

The cycle time per product is the sum of its motion and action segments:

$$t_{cycle} = t_{pick} + t_{transfer} + t_{place} + t_{return} + t_{wait}$$

Throughput:

$$R = \frac{3600}{t_{cycle}}\ \text{products per hour}$$

**Example**

A cycle of 6 s per case gives $R = 3600/6 = 600$ cases per hour. For a pallet with 9 cases per layer and 8 layers (72 cases), the pallet build time is $72 \times 6 = 432$ s, or 7.2 minutes, excluding pallet exchange time.

Multi-case grippers (picking 2, 4, or a full row per cycle) increase throughput, because the effective rate becomes $R \cdot n_{pick}$. The PLC logic must then handle several simultaneous products per pick, including the pattern table's grouped placements.

### Traceability and Data Integration

- **Pallet ID:** generate a serial number (for example, an SSCC for logistics labels) for each completed pallet.
- **Label printing:** after `PALLET_DONE`, print and apply the label and confirm with a scanner.
- **Data exchange:** send the SKU, the quantity, the lot or batch, and the time stamp to the MES or WMS (for example, via OPC UA or a database interface).
- **Counters:** keep total counts per shift, per SKU, and per fault type for OEE calculation.

### Commissioning Checklist

1. Verify pallet dimensions, pallet origin, and robot frame calibration.
2. Verify product dimensions and weights against the recipe.
3. Dry-run the pattern with no product to check reach and collisions.
4. Run with a single product at reduced speed and check each placement position against the pallet layout.
5. Check the layer alternation and the mirrored coordinates.
6. Test the slip sheet function.
7. Test fault paths: grip loss, missing pallet, blocked conveyor, power cycle mid-layer.
8. Validate the retentive counters by cycling power.
9. Validate the safety functions and the pallet exchange procedure.
10. Run a full-speed endurance test and check the stability of the finished pallet (including transport or tilt tests if required).

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Products placed with gaps or overlap | Wrong product dimension, wrong pattern offsets, calibration | Measure the product, verify offsets and the pallet frame |
| Layers shift or lean | Poor interlock, high acceleration at release, slick surfaces | Change the pattern, reduce speed, add slip sheets or glue |
| Robot crashes into the stack | Wrong layer height, counter error, product taller than set | Check `rBoxHeight`, retentive counters, and sensor data |
| Pallet counted full but is not | Missed pick counted, double count | Compare the pick confirmation with the count logic |
| Restart places on top of a placed box | Counter not retained, or operator changed pallet contents | Use retentive memory and a verification step |
| Depalletizer picks air | Layer shifted, wrong layer height | Add vision or a sensor check before the pick |
| Throughput lower than expected | Conservative motion profile, waiting for the infeed, long handshake | Analyze the state times, optimize the handshake, pre-position the robot |
| Intermittent grip loss on one corner | Worn vacuum cups, dirty surface, filter clogging | Inspect the tool, check the vacuum levels |

### Best Practices

- Keep patterns and recipes as data, and validate them before use (bounds, height, weight, collisions).
- Store critical counters in retentive memory and add a verification step after any uncertain restart.
- Use one reusable palletizing function block with a standardized interface for all cells.
- Separate responsibilities: the robot handles motion, and the PLC handles sequence, recipes, safety logic, and diagnostics.
- Confirm every physical action (grip, release, layer present, pallet present) with a sensor.
- Add timeouts to every wait state and give each a unique fault code.
- Log events with time stamps, step numbers, and indices for faster diagnosis.
- Design for stability first (interlocking patterns, stretch wrap, slip sheets), then optimize speed.
- Design the pallet exchange so that people never need to enter the robot's working envelope.
- Revalidate after changing any product, packaging, pallet type, or gripper.

**Conclusion**

Palletizing and depalletizing logic combines pattern data, indexed position calculation, sensor-confirmed sequencing, and careful fault recovery. A robust implementation stores patterns as recipes, keeps counters in retentive memory, uses clear PLC-to-robot handshakes, and verifies physical states at every important step. Depalletizing adds the need to sense layer heights and product poses. Stability checks, a documented risk assessment, and thorough commissioning turn the logic into a safe, productive, and maintainable cell.

**Related Topics**

- Robot-to-PLC handshake and fieldbus data mapping
- Vision-guided depalletizing and 3D point cloud pose estimation
- End of Arm Tooling selection and multi-case gripper control
- Mixed-case palletizing algorithms and load planning
- Pallet exchange safety: light curtain muting and area scanners
- Recipe management, HMI design, and changeover automation
- Stretch wrapping, strapping, and pallet labeling integration
- OPC UA integration with MES and WMS for pallet traceability
- OEE and throughput analysis for palletizing lines
- Autonomous mobile robot (AMR) pallet transport integration