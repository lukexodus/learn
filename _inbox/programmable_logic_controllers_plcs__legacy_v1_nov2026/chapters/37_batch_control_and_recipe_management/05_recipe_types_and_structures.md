## Recipe Types and Structures


### Overview

A **recipe** is the set of information that uniquely defines the production requirements for a specific product. In ISA-88 (ANSI/ISA-88, adopted internationally as IEC 61512), recipes are the carrier of *product knowledge*. Equipment carries *capability knowledge*. Keeping the two separate lets one plant make many products on the same equipment, and lets one recipe run on different equipment that offers the same capabilities.

ISA-88 defines **four recipe types**, arranged from the enterprise level down to a single batch, and **five categories of recipe content** that every recipe type draws from. The recipe types differ in *how much equipment detail* they contain and *who owns them*.

| Recipe Type | Level | Equipment Dependency | Typical Owner |
| --- | --- | --- | --- |
| General recipe | Enterprise | None | Corporate process development |
| Site recipe | Site | Site-level constraints only | Site process engineering |
| Master recipe | Process cell | Equipment classes or specific units | Process and automation engineering |
| Control recipe | Single batch | Actual allocated equipment | Batch manager (generated at run time) |

**Key Points**

- Recipe types describe a **derivation chain**: general, then site, then master, then control. Each step adds information (site specifics, equipment, and batch specifics).
- The **master recipe** is the type most PLC and batch engineers build and maintain, because it is the first type that can be executed by equipment.
- The **control recipe** is a **copy** of a master recipe, scaled and bound for one batch. It is modified during execution to record what actually happened.
- Every recipe, regardless of type, is organized into five content categories: header, formula, equipment requirements, procedure, and other information.
- Recipes should be **data**. Changing a product should mean changing recipe data under change control, not editing PLC logic.

### Recipe Derivation Chain

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 440" width="860" height="440" role="img">
<title>Recipe Type Derivation Chain (svg_diagram)</title>
<rect x="0" y="0" width="860" height="440" fill="#ffffff" />
<text x="430" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Recipe Type Derivation Chain (svg_diagram)</text>
<rect x="30" y="70" width="170" height="90" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="115" y="100" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">General Recipe</text>
<text x="115" y="120" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Enterprise level</text>
<text x="115" y="138" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Process terms only</text>
<rect x="250" y="70" width="170" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="335" y="100" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Site Recipe</text>
<text x="335" y="120" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Site level</text>
<text x="335" y="138" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Local materials, rules</text>
<rect x="470" y="70" width="170" height="90" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="555" y="100" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Master Recipe</text>
<text x="555" y="120" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Process cell level</text>
<text x="555" y="138" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Equipment classes</text>
<rect x="690" y="70" width="150" height="90" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="765" y="100" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Control Recipe</text>
<text x="765" y="120" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">One batch</text>
<text x="765" y="138" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Bound equipment</text>
<line x1="200" y1="115" x2="250" y2="115" stroke="#111111" stroke-width="2" marker-end="url(#arr5)" />
<line x1="420" y1="115" x2="470" y2="115" stroke="#111111" stroke-width="2" marker-end="url(#arr5)" />
<line x1="640" y1="115" x2="690" y2="115" stroke="#111111" stroke-width="2" marker-end="url(#arr5)" />
<text x="225" y="104" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">adapt</text>
<text x="445" y="104" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">bind</text>
<text x="665" y="104" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">copy</text>
<rect x="30" y="220" width="810" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="1" />
<text x="435" y="245" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Increasing equipment detail and execution readiness, left to right.</text>
<text x="435" y="264" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Only master and control recipes can be executed by a batch manager.</text>
<text x="435" y="320" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">General and site recipes: defined with the Process Model (stages, operations, actions).</text>
<text x="435" y="340" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Master and control recipes: defined with the Procedural Control Model (procedure to phase).</text>
<text x="435" y="380" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Process knowledge enters on the left. Equipment and batch specifics are added to the right.</text>
</svg>

```mermaid
flowchart LR
    G[General Recipe: Enterprise] --> S[Site Recipe: Site]
    S --> M[Master Recipe: Process Cell]
    M --> C1[Control Recipe: Batch 4711]
    M --> C2[Control Recipe: Batch 4712]
    M --> C3[Control Recipe: Batch 4713]
```

One master recipe can spawn many control recipes. Each control recipe is independent once created, so a later change to the master recipe does not alter a batch already in progress.

### Recipe Types in Detail

#### General Recipe

The general recipe is created at the enterprise level and expresses process requirements in **equipment-independent and site-independent terms**. It is the corporate statement of how a product is made.

| Aspect | Description |
| --- | --- |
| Purpose | Common basis for manufacturing a product at any site |
| Described with | The Process Model (process, stages, operations, actions) |
| Contains | Raw materials and quantities (generic), process stages, target conditions, quality requirements |
| Does not contain | Site-specific materials, site equipment, local regulations |
| Executable | No |

#### Site Recipe

The site recipe adapts the general recipe to a specific site. It reflects local conditions such as available raw material grades, language, regulatory demands, and site practices, but it still does not name specific equipment.

| Aspect | Description |
| --- | --- |
| Purpose | Make the general recipe applicable at one site |
| Typical changes | Local material codes, unit conventions, language, regulatory content, site quality limits |
| Does not contain | Equipment-specific instructions |
| Executable | No |

#### Master Recipe

The master recipe is the first type that has enough equipment information to drive batch control. It is defined for a process cell and contains the procedural elements (procedure, unit procedures, operations, phases) and **equipment requirements** that tell the batch manager what kind of equipment is needed.

| Aspect | Description |
| --- | --- |
| Purpose | Provide the executable template for making a product in a process cell |
| Described with | Procedural Control Model: procedure, unit procedure, operation, phase |
| Equipment link | Equipment requirements, usually expressed as equipment classes (a specific unit may be named where only one exists) |
| Parameters | Nominal values with allowed ranges, plus scaling rules |
| Phase links | Each recipe phase refers to an equipment phase by identifier |
| Lifecycle | Authored, verified, approved, released, and versioned under change control |
| Executable | Yes, after a control recipe is created from it |

#### Control Recipe

The control recipe is created for **one batch**. It starts as a copy of a master recipe and is then customized.

| Aspect | Description |
| --- | --- |
| Created when | The batch is scheduled or started |
| Initial content | Copy of the master recipe |
| Added or changed | Batch ID, scaled quantities, resolved equipment binding, material lot assignments, operator-entered values |
| Changed during execution | Report values (actuals), timestamps, operator actions, and deviations are recorded |
| Fate | Becomes the primary source for the batch production record |
| Executable | Yes |

**Master versus control recipe**

| Question | Master Recipe | Control Recipe |
| --- | --- | --- |
| How many exist per product? | One (per version) | One per batch |
| Quantities | Nominal batch size | Scaled to the actual batch size |
| Equipment | Classes or candidate units | Actual allocated units |
| Material lots | Generic material | Specific lot numbers |
| Edited during a run? | No | Yes (actuals and events recorded) |
| Under change control? | Yes | Generated automatically, not hand-edited |

### Recipe Content Categories

Every recipe type is organized into the same five categories. The depth of each category grows as the recipe moves from general to control.

```mermaid
flowchart TD
    R[Recipe] --> H[Header]
    R --> F[Formula]
    R --> E[Equipment Requirements]
    R --> P[Procedure]
    R --> O[Other Information]
    F --> F1[Process Inputs]
    F --> F2[Process Parameters]
    F --> F3[Process Outputs]
```

| Category | Purpose | Typical Content |
| --- | --- | --- |
| Header | Identification and administration | Recipe ID, name, version, product ID, recipe type, author, approval status and date, effective dates, batch size limits, status (draft, approved, obsolete) |
| Formula | Process inputs, process parameters, and process outputs | Material identities and quantities, setpoints, times, rates, expected yield, quality targets |
| Equipment Requirements | Constraints on the equipment that may run the recipe | Equipment class, minimum and maximum capacity, required features (jacket, load cell, vacuum), material compatibility |
| Procedure | The sequence of steps that carries out the process | Procedure, unit procedures, operations, phases, transitions, parameter assignments |
| Other Information | Anything else the recipe needs | Safety and handling notes, regulatory references, labeling data, sampling and quality instructions, special instructions |

#### How Content Evolves by Recipe Type

| Category | General | Site | Master | Control |
| --- | --- | --- | --- | --- |
| Header | Product and corporate ID | Adds site ID | Adds process cell, version, approval | Adds batch ID, schedule data |
| Formula | Generic materials and conditions | Local materials and limits | Nominal formula with ranges | Scaled formula, actual lots |
| Equipment requirements | General capability (for example "agitated vessel") | General site capability | Equipment classes and constraints | Allocated unit IDs |
| Procedure | Process stages, operations, actions | Same, adapted | Procedure, unit procedures, operations, phases | Same, with execution status and actuals |
| Other information | General notes | Local regulations | Cell-specific instructions | Operator comments, deviations |

### Formula Structure

The formula holds the quantitative recipe data. ISA-88 groups formula values into three categories, and the equipment reports a fourth kind of value back during execution.

| Category | Direction | Meaning | Examples |
| --- | --- | --- | --- |
| Process input | Into the process | Identity and quantity of material or energy entering | Water 650 kg, Surfactant A 250 kg |
| Process parameter | Control setting | Information that does not directly enter or leave the process but defines how it runs | Temperature 60 °C, agitator 120 rpm, hold time 30 min |
| Process output | Out of the process | Identity and expected quantity of material produced | Product 1000 kg, yield target |
| Report parameter | Equipment to recipe | Actual values recorded during execution | Actual mass added, actual time, peak temperature |

#### Parameter Attributes

Each formula parameter carries metadata so the batch manager and the equipment can handle it correctly.

| Attribute | Purpose |
| --- | --- |
| Name and ID | Unique reference used by the recipe phase |
| Engineering units | Prevents unit mix-ups (kg versus lb, °C versus °F) |
| Nominal value | Default value in the master recipe |
| Low and high limits | Allowed range, enforced at recipe approval and at download |
| Scalable flag | Whether the value scales with batch size |
| Scaling rule | Linear, fixed, or custom expression |
| Tolerance | Acceptable deviation of the actual from the target |
| Data type | Real, integer, enumeration, string, time |
| Source | Fixed in recipe, operator entry, or supplied by another system |

#### Scaling

Material quantities in a master recipe are scaled to the actual batch size:

$$Q_i^{batch} = Q_i^{master} \cdot \frac{S_{batch}}{S_{master}}$$

where $S_{master}$ is the nominal batch size and $S_{batch}$ is the requested batch size. Temperatures, speeds, and many time values do not scale linearly, so each is marked scalable or fixed.

**Example**

Master recipe DET-100, nominal size 1000 kg, scaled to 1500 kg:

| Item | Master | Scalable | Batch Value |
| --- | --- | --- | --- |
| Water | 650 kg | Yes | 975 kg |
| Surfactant A | 250 kg | Yes | 375 kg |
| Additive B | 80 kg | Yes | 120 kg |
| Fragrance C | 20 kg | Yes | 30 kg |
| Reaction temperature | 60 °C | No | 60 °C |
| Agitator speed | 120 rpm | No | 120 rpm |
| Hold time | 30 min | Rule-dependent | 30 min |

The scaled batch must satisfy the recipe and equipment limits:

$$S_{min} \le S_{batch} \le S_{max}$$

where the limits come from the equipment requirements (vessel working volume, minimum agitation level, load cell range) and the recipe header.

#### Yield and Deviation

Yield and deviation relative to a target are computed from the process output and report values:

$$Y = \frac{m_{actual}}{m_{theoretical}} \times 100\%, \qquad \varepsilon = \frac{A - T}{T} \times 100\%$$

where $A$ is the actual value and $T$ is the target. A value outside tolerance triggers a Hold, an alarm, or a deviation record, depending on the recipe rules.

### Equipment Requirements

Equipment requirements connect a recipe to the Physical Model without naming specific equipment, unless only one choice exists.

| Requirement Type | Example |
| --- | --- |
| Equipment class | Unit class "Jacketed Reactor with Load Cell" |
| Capacity | Working volume of at least 2000 L |
| Feature | Vacuum capable, glass-lined, explosion-proof |
| Material compatibility | Suitable for corrosive service |
| Specific unit | R101 (used when only one qualified unit exists) |
| Shared resource | Transfer header, CIP skid |

**Binding strategies**

| Strategy | Binding Time | Use |
| --- | --- | --- |
| Fixed | At recipe design | Single-unit process cells |
| Batch-start binding | When the control recipe is created | Pools of similar units |
| Dynamic binding | When the unit procedure starts | Flexible utilization of parallel equipment |

### Procedure Structure

The recipe procedure uses the Procedural Control Model. General and site recipes describe the same activities with the Process Model (stage, operation, action), and the master recipe maps them onto procedural elements.

| Process Model Element | Master Recipe Element |
| --- | --- |
| Process | Procedure |
| Process stage | Unit procedure |
| Process operation | Operation |
| Process action | Phase |

```mermaid
flowchart TD
    PR[Procedure: Make Detergent Base] --> UP1[Unit Procedure: React in Reactor class]
    PR --> UP2[Unit Procedure: Finish in Blender class]
    UP1 --> OP1[Operation: Charge]
    UP1 --> OP2[Operation: Heat and React]
    UP2 --> OP3[Operation: Blend]
    UP2 --> OP4[Operation: Discharge]
    OP1 --> PH1[Phase: Add Material]
    OP2 --> PH2[Phase: Heat to Setpoint]
    OP2 --> PH3[Phase: Agitate and Hold]
```

#### Procedure Elements

| Element | Content in the Recipe |
| --- | --- |
| Phase reference | Equipment phase identifier |
| Parameter assignments | Value, or a reference to a formula entry, for each phase parameter |
| Report requirements | Which report parameters to capture and store |
| Transitions | Conditions that allow the sequence to advance |
| Branches | Parallel and selection paths |
| Prompts | Operator confirmations or data entry steps |
| Exceptions | Recovery paths for defined failures |

Recipe procedures are commonly drawn as **procedural function charts**, a graphical form related to sequential function charts (IEC 61131-3 SFC).

### Example: Master Recipe

#### Header

| Field | Value |
| --- | --- |
| Recipe ID | DET-100 |
| Recipe type | Master |
| Version | 3.2 |
| Product ID | LIQ-DET-BASE |
| Process cell | Detergent Production |
| Nominal batch size | 1000 kg |
| Batch size range | 500 to 1500 kg |
| Status | Approved |
| Approved by / date | Process engineering, quality assurance (per site procedure) |

#### Equipment Requirements

| Requirement | Value |
| --- | --- |
| Unit class | Reactor |
| Minimum working volume | 2000 L |
| Features | Jacketed, load cell, agitator |
| Downstream unit class | Blender |

#### Formula

| Name | Category | Value | Units | Scalable |
| --- | --- | --- | --- | --- |
| Water | Process input | 650 | kg | Yes |
| Surfactant A | Process input | 250 | kg | Yes |
| Additive B | Process input | 80 | kg | Yes |
| Fragrance C | Process input | 20 | kg | Yes |
| Reaction temperature | Process parameter | 60 | °C | No |
| Agitator speed | Process parameter | 120 | rpm | No |
| Hold time | Process parameter | 30 | min | No |
| Product | Process output | 1000 | kg | Yes |

#### Procedure

| Step | Unit Procedure | Operation | Phase | Parameters |
| --- | --- | --- | --- | --- |
| 1 | React | Charge | Add Material | Material = Water, Target = 650 kg |
| 2 | React | Charge | Add Material | Material = Surfactant A, Target = 250 kg |
| 3 | React | Charge | Add Material | Material = Additive B, Target = 80 kg |
| 4 | React | Heat and React | Heat to Setpoint | Setpoint = 60 °C |
| 5 | React | Heat and React | Agitate and Hold | Speed = 120 rpm, Time = 30 min |
| 6 | Finish | Blend | Add Material | Material = Fragrance C, Target = 20 kg |
| 7 | Finish | Discharge | Transfer Out | Destination = Tank T201 |

#### Control Recipe Created from It

| Field | Master Value | Control Recipe Value |
| --- | --- | --- |
| Batch ID | (none) | 4711 |
| Batch size | 1000 kg nominal | 1500 kg |
| Water target | 650 kg | 975 kg |
| Reactor | Class Reactor | R101 |
| Blender | Class Blender | B201 |
| Water lot | Generic | Lot W-2026-1180 |
| Actual water added | (none) | 974.6 kg (recorded at run time) |

### Recipe Data Structures in Structured Text

The following types show a table-driven representation that a PLC-based recipe executor can use. They are a teaching pattern, and a production design needs more fields (versioning, approval, units, validation).

```iecst
TYPE E_ParamCategory :
(
    PCAT_INPUT   := 0,   // process input
    PCAT_PARAM   := 1,   // process parameter
    PCAT_OUTPUT  := 2,   // process output
    PCAT_REPORT  := 3    // report parameter
);
END_TYPE

TYPE ST_FormulaItem :
STRUCT
    sName      : STRING[24];
    eCategory  : E_ParamCategory;
    rNominal   : REAL;
    rLow       : REAL;
    rHigh      : REAL;
    rTolerance : REAL;     // percent
    xScalable  : BOOL;
    sUnits     : STRING[8];
END_STRUCT
END_TYPE

TYPE ST_RecipeHeader :
STRUCT
    sRecipeId    : STRING[16];
    sName        : STRING[40];
    iVersion     : INT;
    iType        : INT;       // 1 general, 2 site, 3 master, 4 control
    rNominalSize : REAL;      // kg
    rMinSize     : REAL;
    rMaxSize     : REAL;
    iStatus      : INT;       // 0 draft, 1 approved, 2 obsolete
END_STRUCT
END_TYPE

TYPE ST_RecipeStep :
STRUCT
    iPhaseId    : INT;                         // equipment phase to call
    iFormulaRef : ARRAY[1..4] OF INT;          // index into the formula table, 0 = unused
END_STRUCT
END_TYPE

TYPE ST_MasterRecipe :
STRUCT
    stHeader    : ST_RecipeHeader;
    iUnitClass  : INT;                         // equipment requirement (class code)
    rMinVolume  : REAL;                        // L
    iFormulaCnt : INT;
    aFormula    : ARRAY[1..20] OF ST_FormulaItem;
    iStepCnt    : INT;
    aSteps      : ARRAY[1..20] OF ST_RecipeStep;
END_STRUCT
END_TYPE

TYPE ST_ControlRecipe :
STRUCT
    dBatchId    : DINT;
    rBatchSize  : REAL;                        // kg
    iUnitId     : INT;                         // allocated unit
    iFormulaCnt : INT;
    rScaled     : ARRAY[1..20] OF REAL;        // scaled values
    rActual     : ARRAY[1..20] OF REAL;        // report values
    iStepCnt    : INT;
    aSteps      : ARRAY[1..20] OF ST_RecipeStep;
    iStepIdx    : INT;                         // retentive execution position
END_STRUCT
END_TYPE
```

#### Creating a Control Recipe from a Master Recipe

This function block validates the batch size, copies the master recipe, scales the formula, and reports a status code. It does not allocate equipment, which the batch manager does separately.

```iecst
FUNCTION_BLOCK FB_CreateControlRecipe
VAR_INPUT
    xCreate    : BOOL;                  // request (rising edge)
    dBatchId   : DINT;
    rBatchSize : REAL;
END_VAR

VAR_IN_OUT
    stMaster   : ST_MasterRecipe;
    stControl  : ST_ControlRecipe;
END_VAR

VAR_OUTPUT
    xDone      : BOOL;
    iResult    : INT;   // 0 = busy or none, 1 = OK, 2 = size out of range, 3 = recipe not approved,
                        // 4 = recipe not a master, 5 = bad formula limits
END_VAR

VAR
    rtCreate   : R_TRIG;
    i          : INT;
    rFactor    : REAL;
    rValue     : REAL;
END_VAR

rtCreate(CLK := xCreate);

IF rtCreate.Q THEN
    xDone   := FALSE;
    iResult := 0;

    IF stMaster.stHeader.iType <> 3 THEN
        iResult := 4;
    ELSIF stMaster.stHeader.iStatus <> 1 THEN
        iResult := 3;
    ELSIF (rBatchSize < stMaster.stHeader.rMinSize) OR (rBatchSize > stMaster.stHeader.rMaxSize) THEN
        iResult := 2;
    ELSE
        rFactor := rBatchSize / stMaster.stHeader.rNominalSize;
        iResult := 1;

        stControl.dBatchId   := dBatchId;
        stControl.rBatchSize := rBatchSize;
        stControl.iFormulaCnt := stMaster.iFormulaCnt;
        stControl.iStepCnt   := stMaster.iStepCnt;
        stControl.iStepIdx   := 1;

        FOR i := 1 TO stMaster.iFormulaCnt DO
            IF stMaster.aFormula[i].xScalable THEN
                rValue := stMaster.aFormula[i].rNominal * rFactor;
            ELSE
                rValue := stMaster.aFormula[i].rNominal;
            END_IF

            // the scaled value must still respect the item's own limits
            IF (rValue < stMaster.aFormula[i].rLow) OR (rValue > stMaster.aFormula[i].rHigh) THEN
                iResult := 5;
            END_IF

            stControl.rScaled[i] := rValue;
            stControl.rActual[i] := 0.0;
        END_FOR

        FOR i := 1 TO stMaster.iStepCnt DO
            stControl.aSteps[i] := stMaster.aSteps[i];
        END_FOR
    END_IF

    xDone := TRUE;
END_IF
```

**Key Points**

- The function validates the **recipe type**, the **approval status**, and the **batch size** before creating anything. A batch must never be started from a draft or obsolete recipe.
- The scaled value is checked against the formula item's own limits, because a size inside the recipe range can still push one item outside its allowed range (for example a very small additive quantity below the minimum weighing resolution).
- On a failure result (`iResult` of 5), the control recipe should be discarded and not executed. A production implementation clears the control recipe on any non-OK result.
- The control recipe is stored in **retentive** memory (or a database), including `iStepIdx`, so execution can be recovered after a controller restart.

#### Resolving a Phase Parameter from the Formula Table

Steps reference formula entries by index, so one formula value can feed more than one step and a change is made in one place.

```iecst
FUNCTION F_GetStepParam : REAL
VAR_INPUT
    stCtl    : ST_ControlRecipe;
    iStep    : INT;
    iSlot    : INT;     // 1..4 parameter slot of the phase
END_VAR
VAR
    iRef     : INT;
END_VAR

F_GetStepParam := 0.0;

IF (iStep >= 1) AND (iStep <= stCtl.iStepCnt) AND (iSlot >= 1) AND (iSlot <= 4) THEN
    iRef := stCtl.aSteps[iStep].iFormulaRef[iSlot];
    IF (iRef >= 1) AND (iRef <= stCtl.iFormulaCnt) THEN
        F_GetStepParam := stCtl.rScaled[iRef];
    END_IF
END_IF
```

The batch manager or unit procedure executor calls this function to fill each phase's `rParam` array before issuing the Start command.

### Recipe Lifecycle and Change Control

Recipes are controlled records, especially in regulated industries.

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview: Submit
    InReview --> Draft: Rejected
    InReview --> Approved: Approved
    Approved --> Released: Released to production
    Released --> Obsolete: Superseded
    Released --> InReview: Change request
    Obsolete --> [*]
```

| Stage | Activities |
| --- | --- |
| Draft | Authoring, simulation, equipment requirement checks |
| In review | Process, quality, and automation review; test results attached |
| Approved | Signed off by the required roles |
| Released | Available to the scheduler and batch manager |
| Obsolete | Replaced by a newer version; kept for the records of past batches |

**Versioning rules**

- Every released change produces a **new version**. Released versions are never edited in place.
- A control recipe stores the **master recipe ID and version** it was created from, so a batch record can always be traced to the exact recipe.
- Regulated industries (for example pharmaceutical manufacturing) apply requirements for electronic records and signatures, such as 21 CFR Part 11 and EU GMP Annex 11, which affect audit trails, access control, and approval workflows. Requirements vary by jurisdiction and product, so consult a qualified compliance specialist.

### Recipe Validation Checks

Validation can run at approval time and again when a control recipe is created.

| Check | Question |
| --- | --- |
| Header | Are recipe ID, version, type, status, and size limits present and valid? |
| Units | Do all parameters use consistent engineering units? |
| Ranges | Is every nominal value inside its low and high limits? |
| Scaling | Does every scalable item remain valid across the whole batch size range? |
| Phase references | Does every referenced phase exist in the equipment phase library of the target class? |
| Parameter match | Does each phase receive all of its required parameters with the right data types? |
| Equipment fit | Does at least one unit satisfy the equipment requirements? |
| Material balance | Do inputs and outputs agree with the expected yield? |
| Sequence integrity | Are all transitions reachable, with no step that can never complete? |
| Reports | Does every phase that the batch record needs report its actuals? |

A simple material balance check compares the sum of scaled inputs with the expected output and accounts for allowed losses:

$$\left| \sum m_{in} - m_{out,expected} \right| \le \delta \cdot \sum m_{in}$$

where $\delta$ is the allowed fractional difference defined by process engineering. For the DET-100 example, $650 + 250 + 80 + 20 = 1000$ kg of inputs matches a 1000 kg output, which implies no loss in the formula. Real processes often include evaporation, filter loss, or rework, so the allowed difference is process-specific.

### Storage and Architecture Options

| Option | Where Recipes Live | Typical Fit | Considerations |
| --- | --- | --- | --- |
| PLC data tables | Controller memory (UDT arrays) | Small systems with few recipes | Limited capacity, weak audit trail, careful download and retention needed |
| HMI or SCADA recipe tool | HMI recipe database, downloaded to the PLC | Single-line systems | Version control and approval are tool dependent |
| Batch server database | Dedicated batch software | Multi-unit, regulated plants | Strong versioning, approval, and records; more engineering effort |
| MES or recipe management system | Plant-level system, exchanging recipes with the batch layer | Enterprise-wide product management | Integration through ISA-95-style interfaces |

Common exchange formats include **BatchML** (XML for ISA-88 recipe and record data) and **B2MML** (XML for ISA-95 data). Several vendors provide recipe and batch tools aligned with ISA-88 (for example Rockwell FactoryTalk Batch, Siemens SIMATIC BATCH, and AVEVA Batch Management). Features and terminology vary by product and version, so check the vendor documentation.

#### Recipe Download Handshake

When recipe data is transferred to a PLC, use a handshake so a partial or corrupted download is never executed.

```mermaid
sequenceDiagram
    participant BM as Batch Manager or HMI
    participant PLC as PLC
    BM->>PLC: Write recipe data to a staging area
    BM->>PLC: Write checksum and version, set Download Ready
    PLC->>PLC: Validate ranges, units, checksum
    PLC-->>BM: Validation OK (or error code)
    BM->>PLC: Command Activate
    PLC->>PLC: Copy staging area to active recipe, latch version
    PLC-->>BM: Active version confirmed
```

Using a staging area and an explicit Activate command prevents a running batch from being affected by a recipe write in progress.

### Recipe Types in Related Contexts

| Context | Use of the Model |
| --- | --- |
| Discrete or hybrid plants | Recipes can describe product-dependent machine settings, with the same separation of product data from machine code |
| Continuous processes | Product grade change recipes (setpoints and transitions) follow similar structures, though without batch identity |
| Packaging lines | Format and product recipes hold dimensions, speeds, and tool settings |
| Cleaning and sanitation | CIP programs are recipes with their own parameters and reports |

The ISA-88 structure is most strictly defined for batch processes, but the principle of recipe data separate from equipment logic applies widely.

### Design Procedure

1. **Define the product** in process terms (general recipe): materials, stages, operations, target conditions.
2. **Adapt for the site** (site recipe): local materials, units, language, and regulatory content.
3. **Define equipment classes** and the equipment phase library available in the process cell.
4. **Write the master recipe**: header, formula with limits and scaling flags, equipment requirements, and the procedure that maps operations onto phases.
5. **Validate** the master recipe with the checks above, then simulate it.
6. **Approve and release** under change control.
7. **Implement control recipe creation**: scaling, binding, lot assignment, and retentive storage.
8. **Define reports** and the batch record content.
9. **Test** with water or a surrogate material, then with product.
10. **Maintain**: version every change, retire old versions, and keep them available for the records.

### Common Mistakes

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Hard-coding recipe values in PLC logic | Every product change requires programming | Store values in recipe data and pass them as phase parameters |
| Naming specific units in master recipes | Recipes cannot move to other equipment | Use equipment classes, bind at run time |
| Editing a released recipe in place | No traceability, risk of changing running batches | Create a new version and keep the old one |
| Executing the master recipe directly | No batch-specific data, no record of actuals | Always create a control recipe per batch |
| Missing units or limits on parameters | Out-of-range or mis-scaled values reach the equipment | Require units, limits, and scalable flags on every item |
| Scaling every parameter linearly | Wrong temperatures, speeds, or times | Mark non-scalable items and define rules for time |
| Downloading directly into the active recipe | Partial or corrupted data can start a batch | Use a staging area, checksum, and an Activate command |
| Recipe procedures that contain equipment logic | Recipes become tied to one machine | Keep the recipe to phase calls and parameters |
| No link from batch to recipe version | Batch records cannot be reproduced | Store master recipe ID and version in the control recipe |
| Control recipe held only in volatile memory | Position lost after restart | Keep the control recipe and step index retentive, or in a database |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Control recipe creation fails with size error | Batch size outside the header range | Compare the requested size with min and max |
| Control recipe fails with a limits error | Scaled value outside an item's range | Review the item's limits and scalable flag |
| Wrong quantity in a phase | Wrong formula reference, wrong units, scaling flag | Check the step's formula index and the item's units |
| Phase receives zero for a parameter | Formula reference of zero or out of range | Check the step table and the reference resolution |
| Batch started with an old recipe | Old version still released, or no activation step | Check recipe status and the activation handshake |
| Recipe cannot find a unit | Equipment requirements too narrow, units allocated or in cleaning | Check requirements and unit status |
| Actual values missing in the record | Reports not captured at Hold or Abort | Capture reports at Complete, Hold, and Abort |
| Different results between sites | Site recipe differences, material grades | Compare site recipes and material codes |

### Best Practices

- Keep general and site recipes in process terms, and bind to equipment only in the master recipe.
- Express equipment requirements as classes and capabilities, and bind to units at run time.
- Give every formula parameter a name, units, limits, a scalable flag, and a tolerance.
- Always create a control recipe for each batch, and store the master recipe ID and version inside it.
- Treat released recipes as immutable. Change them only by releasing a new version.
- Validate recipes at approval and again at control recipe creation.
- Use a staging area, a checksum, and an explicit activation step for recipe downloads.
- Keep recipe procedures free of equipment logic: phase calls and parameters only.
- Retain the control recipe and the execution position across controller restarts, or store them in a database.
- Capture report values at Complete, Hold, and Abort so batch records are complete.
- Apply the electronic record and signature rules that govern your industry, and involve compliance specialists.

**Conclusion**

ISA-88 organizes recipes into four types: general, site, master, and control. Each adds information as it moves from enterprise process knowledge toward the execution of a single batch. All types share five content categories (header, formula, equipment requirements, procedure, and other information), with the formula separating process inputs, parameters, outputs, and equipment-reported actuals. The master recipe is the executable template, with equipment classes, scalable parameters with limits, and a procedure that calls equipment phases. The control recipe is a scaled, bound copy for one batch and becomes the foundation of the batch record. Storing recipes as validated, versioned, and approved data, and keeping them free of equipment logic, gives batch plants flexibility across products and equipment while preserving traceability and consistent quality.

**Related Topics**

- Process Model, Physical Model, and Procedural Control Model mapping
- Equipment classes, equipment requirements, and binding strategies
- Recipe scaling rules, parameter categories, and report parameters
- Control recipe execution, batch manager design, and phase interfaces
- Recipe management systems, versioning, and approval workflows
- Electronic records and signatures (21 CFR Part 11, EU GMP Annex 11)
- ISA-88 Part 2 data structures and ISA-88 Part 3 general and site recipe models
- BatchML and B2MML recipe and record exchange
- Batch production records and traceability
- Recipe download handshakes and data integrity in PLC systems