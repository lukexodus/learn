## Recipe Management in PLCs


### Overview

**Recipe management** is the set of data structures, logic, and procedures that store, select, validate, download, activate, execute, and record product-specific parameters in a PLC-based system. A recipe is a named set of values (setpoints, quantities, times, speeds, tool settings, and sometimes step sequences) that defines how a specific product or product variant is made. The PLC program stays the same. Only the recipe data changes.

Recipe management applies to batch processes, but also to discrete machines (format and product changeovers on packaging lines), continuous processes (grade changes), and hybrid plants.

The central design principle is the **separation of product data from control logic**:

- **Control logic** (function blocks, phases, state machines) implements *how* the machine or process operates. It is written, tested, and validated once.
- **Recipe data** supplies *what values* the logic uses for a given product. It is edited, approved, versioned, and downloaded without changing the program.

**Key Points**

- A PLC recipe system has four layers of concern: **storage** (where recipes live), **editing** (who changes them and how), **transfer** (how they reach the PLC), and **execution** (how the PLC uses them and records what happened).
- Recipe data should flow through a **staging area, validation, and an explicit activation step**. It should never be written directly into the values a running process is using.
- Every recipe value needs **units, limits, and a data type** so that validation is possible.
- A running batch or production run should use a **snapshot (active recipe)** so later edits do not change it mid-run.
- Traceability requires storing the **recipe ID, version, and checksum** with each batch or production record.
- Recipe storage in PLC memory is limited and often volatile. Plan retention, backup, and a master copy outside the PLC.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img">
<title>PLC Recipe Management Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">PLC Recipe Management Architecture (svg_diagram)</text>
<rect x="30" y="60" width="240" height="80" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="150" y="90" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Recipe Master Store</text>
<text x="150" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Database, MES, or batch server</text>
<text x="150" y="126" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Versions, approval, audit trail</text>
<rect x="310" y="60" width="240" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="430" y="90" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">HMI / SCADA Editor</text>
<text x="430" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Selection, edit, role-based access</text>
<text x="430" y="126" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Download and upload requests</text>
<rect x="590" y="60" width="240" height="80" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="710" y="90" font-family="Arial" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Batch Records / Historian</text>
<text x="710" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Recipe ID, version, actuals</text>
<text x="710" y="126" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Alarms and operator actions</text>
<line x1="270" y1="100" x2="310" y2="100" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<line x1="430" y1="140" x2="430" y2="200" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<rect x="30" y="200" width="800" height="230" rx="10" fill="#f9fafb" stroke="#374151" stroke-width="2" />
<text x="430" y="224" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">PLC</text>
<rect x="50" y="245" width="170" height="80" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="135" y="272" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Recipe Library</text>
<text x="135" y="292" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Stored recipes (retentive)</text>
<rect x="250" y="245" width="170" height="80" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="335" y="272" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Staging Area</text>
<text x="335" y="292" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Incoming data, checksum</text>
<rect x="450" y="245" width="170" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="535" y="272" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Validation</text>
<text x="535" y="292" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Range, units, consistency</text>
<rect x="650" y="245" width="160" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="730" y="272" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Active Recipe</text>
<text x="730" y="292" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Snapshot used by logic</text>
<line x1="220" y1="285" x2="250" y2="285" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<line x1="420" y1="285" x2="450" y2="285" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<line x1="620" y1="285" x2="650" y2="285" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<rect x="250" y="350" width="360" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="430" y="376" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Control Logic (phases, machine state machine)</text>
<text x="430" y="396" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Reads only the Active Recipe, reports actuals</text>
<line x1="730" y1="325" x2="610" y2="370" stroke="#111111" stroke-width="2" marker-end="url(#arr6)" />
<line x1="610" y1="390" x2="710" y2="140" stroke="#a16207" stroke-width="1" stroke-dasharray="4 4" marker-end="url(#arr6)" />
</svg>

### Recipe Types in a PLC Context

| Type | Content | Typical Use |
| --- | --- | --- |
| Parameter set (flat recipe) | A list of named values (setpoints, speeds, times) | Machines, simple process units, product changeover |
| Formula recipe | Ingredient quantities, plus process parameters | Batching, dosing, blending |
| Procedural recipe | Parameters plus an ordered list of steps that call phases | ISA-88 style batch control |
| Format or changeover recipe | Mechanical and tool settings for a product format | Packaging, filling, palletizing |
| Grade recipe | Setpoint and ramp profiles for continuous product changes | Continuous processes |

In ISA-88 terminology (ANSI/ISA-88, IEC 61512), a **master recipe** is the approved template for a process cell, and a **control recipe** is a scaled, bound copy for one batch. A PLC's **active recipe** plays the role of the control recipe, and its **stored recipe library** plays the role of master recipes.

### Recipe Data Model

#### Structure

A well-designed recipe record has a **header**, a **parameter block**, and optional **step data**.

| Part | Content |
| --- | --- |
| Header | Recipe ID, name, version, status (draft, approved, obsolete), author, approval date, checksum |
| Parameter block | Named values with units, limits, and scaling flags |
| Step data | Ordered list of phase calls with parameter references (for procedural recipes) |
| Metadata | Equipment class, batch size range, notes |

#### Parameter Attributes

| Attribute | Purpose |
| --- | --- |
| Name and ID | Unique reference used by logic and the HMI |
| Data type | REAL, INT, DINT, BOOL, TIME, STRING (use consistent types) |
| Engineering units | Prevents unit mix-ups (kg versus lb, °C versus °F) |
| Low and high limits | Allowed range, enforced at validation and at download |
| Default value | Used for new recipes and for reset |
| Scalable flag | Whether the value scales with batch size |
| Tolerance | Acceptable deviation of the actual from the target |

#### Structured Text Data Types

```iecst
TYPE ST_RecipeHeader :
STRUCT
    sId        : STRING[16];     // recipe identifier
    sName      : STRING[32];
    uiVersion  : UINT;           // incremented on every released change
    iStatus    : INT;            // 0 draft, 1 approved, 2 obsolete
    udiChecksum: UDINT;          // computed over the parameter block
    iSlot      : INT;            // slot number in the library, 0 = empty
END_STRUCT
END_TYPE

TYPE ST_RecipeParam :
STRUCT
    rValue     : REAL;
    rLow       : REAL;
    rHigh      : REAL;
    xScalable  : BOOL;
END_STRUCT
END_TYPE

TYPE ST_Recipe :
STRUCT
    stHeader   : ST_RecipeHeader;
    rBatchSize : REAL;           // kg, nominal
    rMinSize   : REAL;
    rMaxSize   : REAL;
    aParam     : ARRAY[1..16] OF ST_RecipeParam;
END_STRUCT
END_TYPE
```

#### Parameter Index Constants

Use named constants for parameter positions so logic never contains magic numbers.

```iecst
VAR_GLOBAL CONSTANT
    P_WATER_KG      : INT := 1;
    P_SURFACTANT_KG : INT := 2;
    P_ADDITIVE_KG   : INT := 3;
    P_TEMP_SP_C     : INT := 4;
    P_AGIT_RPM      : INT := 5;
    P_HOLD_MIN      : INT := 6;
    RECIPE_SLOTS    : INT := 20;
END_VAR

VAR_GLOBAL RETAIN
    aLibrary    : ARRAY[1..20] OF ST_Recipe;   // stored recipes
END_VAR

VAR_GLOBAL
    stStaging   : ST_Recipe;      // incoming data, never used by logic
    stActive    : ST_Recipe;      // snapshot used by the control logic
END_VAR
```

Retention behavior (what survives power loss, a program download, or a firmware change) differs by platform and by memory type, so verify it against the controller documentation before relying on it.

### Storage Options

| Option | Where Recipes Live | Strengths | Limits |
| --- | --- | --- | --- |
| PLC retentive memory (UDT arrays) | Controller | Fast, always available to the logic, independent of the HMI | Limited size, weak audit trail, retention depends on platform |
| PLC file system or memory card (CSV, XML, binary) | Controller storage | Larger capacity, simple backup of files | Platform-specific functions, file corruption risk on power loss |
| HMI or SCADA recipe tool | HMI database | Built-in editor, role-based access | Tied to the HMI product, version control varies |
| Batch server or recipe management system | Server database | Versioning, approval workflow, audit trail, electronic signatures | Added software and engineering effort |
| MES or ERP | Plant or enterprise system | Central product data, integration with scheduling | Needs an interface layer (for example ISA-95-style exchange) |
| External database via OPC UA, SQL, or REST | Server | Large capacity, history of changes | Network dependency, security design needed |

**Recommended pattern for regulated or multi-line plants:** keep the **master copy outside the PLC** (a server database with versioning and approval). The PLC holds only the recipes it needs (the active recipe and a small library), and every download is validated.

### Recipe Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview: Submit
    InReview --> Draft: Rejected
    InReview --> Approved: Approved
    Approved --> Released: Released to production
    Released --> InReview: Change request
    Released --> Obsolete: Superseded
    Obsolete --> [*]
```

| Stage | Activities |
| --- | --- |
| Draft | Authoring, simulation, limit checks |
| In review | Process, quality, and automation review; test evidence attached |
| Approved | Sign-off by the required roles |
| Released | Available for download to production controllers |
| Obsolete | Superseded, retained for the records of past batches |

**Rules**

- Released versions are never edited in place. A change creates a **new version**.
- A run or batch record stores the **recipe ID, version, and checksum**.
- Regulated industries (for example pharmaceutical manufacturing) apply requirements for electronic records and signatures, such as 21 CFR Part 11 and EU GMP Annex 11. These affect audit trails, access control, and approval workflows. Requirements vary by jurisdiction and product, so consult a qualified compliance specialist.

### Recipe Download and Activation Handshake

A recipe must pass through staging, validation, and activation. This prevents a partial, corrupted, or invalid transfer from reaching a running process.

```mermaid
sequenceDiagram
    participant HMI as HMI or Batch Server
    participant PLC as PLC
    HMI->>PLC: Write recipe data to staging area
    HMI->>PLC: Write checksum, set DownloadReady
    PLC->>PLC: Recompute checksum, validate ranges and units
    PLC-->>HMI: Validation OK or error code
    HMI->>PLC: Request Activate (recipe slot, batch size)
    PLC->>PLC: Check machine state allows activation
    PLC->>PLC: Copy staging to active, scale, latch version
    PLC-->>HMI: Active recipe ID, version, checksum confirmed
```

#### Handshake Rules

1. Writes go to the **staging area only**.
2. The PLC **validates everything** (checksum, ranges, units, consistency) and reports a specific error code.
3. **Activation is a separate, explicit command** and is only accepted in permitted machine states (for example Idle, not Running).
4. The PLC **confirms the activated ID, version, and checksum** back to the requester.
5. During a run, the logic reads the **active** recipe, so edits to the library or staging area cannot change the running process.
6. Commands are acknowledged by status changes, and requesters clear their commands after seeing the response, which avoids stale commands.

### Checksum and Validation

A checksum detects accidental corruption in transfer or storage. It does not provide security against deliberate tampering.

A simple additive checksum over $n$ parameter values, treating each value as a scaled integer $v_i$:

$$C = \left( \sum_{i=1}^{n} v_i \cdot w_i \right) \bmod 2^{32}$$

where $w_i$ is a position weight (for example $w_i = i$), which makes the checksum sensitive to swapped values. Stronger codes (CRC-32, hash functions) are preferred where the platform provides them. For regulated records, use the integrity mechanism the compliance design requires.

#### Validation Function Block

```iecst
FUNCTION_BLOCK FB_RecipeValidate
VAR_INPUT
    xExecute   : BOOL;                   // rising edge starts a check
END_VAR

VAR_IN_OUT
    stRec      : ST_Recipe;              // normally the staging area
END_VAR

VAR_OUTPUT
    xDone      : BOOL;
    xValid     : BOOL;
    iError     : INT;   // 0 OK, 1 bad status, 2 size range, 3 param out of range,
                        // 4 checksum mismatch, 5 bad limits definition
    iBadParam  : INT;   // index of the offending parameter
END_VAR

VAR
    rtExec     : R_TRIG;
    i          : INT;
    udiSum     : UDINT;
END_VAR

rtExec(CLK := xExecute);

IF rtExec.Q THEN
    xDone     := FALSE;
    xValid    := FALSE;
    iError    := 0;
    iBadParam := 0;
    udiSum    := 0;

    IF stRec.stHeader.iStatus <> 1 THEN
        iError := 1;                     // only approved recipes may be activated
    ELSIF (stRec.rMinSize > stRec.rMaxSize) OR (stRec.rBatchSize < stRec.rMinSize)
          OR (stRec.rBatchSize > stRec.rMaxSize) THEN
        iError := 2;
    ELSE
        FOR i := 1 TO 16 DO
            IF stRec.aParam[i].rLow > stRec.aParam[i].rHigh THEN
                iError := 5;
                iBadParam := i;
                EXIT;
            END_IF
            IF (stRec.aParam[i].rValue < stRec.aParam[i].rLow)
               OR (stRec.aParam[i].rValue > stRec.aParam[i].rHigh) THEN
                iError := 3;
                iBadParam := i;
                EXIT;
            END_IF
            // weighted sum of values scaled to integers (3 decimals)
            udiSum := udiSum + REAL_TO_UDINT(ABS(stRec.aParam[i].rValue) * 1000.0)
                              * INT_TO_UDINT(i);
        END_FOR

        IF (iError = 0) AND (udiSum <> stRec.stHeader.udiChecksum) THEN
            iError := 4;
        END_IF
    END_IF

    xValid := (iError = 0);
    xDone  := TRUE;
END_IF
```

**Key Points**

- Check the **status first**, so a draft or obsolete recipe is never activated.
- Check that limits are internally consistent (`rLow <= rHigh`) before using them.
- The checksum here is a teaching example. The sender must compute it with exactly the same algorithm, scaling, and word size. A mismatch in rounding or overflow behavior between platforms produces false errors, so test the algorithm end to end.
- Return a **specific error code and the index of the bad parameter**, so the operator sees "Agitator speed out of range" and not "download failed".

### Activation and Scaling

Activation copies the validated staging recipe into the active recipe and scales quantities to the requested batch size:

$$Q_i^{active} = Q_i^{recipe} \cdot \frac{S_{batch}}{S_{nominal}}$$

Only parameters flagged `xScalable` are scaled. Temperatures, speeds, and many time values stay fixed.

**Example**

Recipe nominal size 1000 kg, requested batch size 1500 kg, scale factor 1.5:

| Parameter | Recipe Value | Scalable | Active Value |
| --- | --- | --- | --- |
| Water | 650 kg | Yes | 975 kg |
| Surfactant | 250 kg | Yes | 375 kg |
| Additive | 80 kg | Yes | 120 kg |
| Temperature setpoint | 60 °C | No | 60 °C |
| Agitator speed | 120 rpm | No | 120 rpm |
| Hold time | 30 min | No | 30 min |

After scaling, every active value must still lie within its own limits, because a batch size inside the allowed range can still push one item (for example a small additive quantity) outside its range.

```iecst
FUNCTION_BLOCK FB_RecipeActivate
VAR_INPUT
    xActivate   : BOOL;                  // rising edge
    xAllowed    : BOOL;                  // machine state permits activation (for example Idle)
    rBatchSize  : REAL;
END_VAR

VAR_IN_OUT
    stStage     : ST_Recipe;             // validated staging recipe
    stAct       : ST_Recipe;             // active recipe
END_VAR

VAR_OUTPUT
    xDone       : BOOL;
    iResult     : INT;   // 1 OK, 2 not allowed now, 3 size out of range, 4 scaled value out of range
    iBadParam   : INT;
END_VAR

VAR
    rtAct       : R_TRIG;
    stTemp      : ST_Recipe;
    i           : INT;
    rFactor     : REAL;
END_VAR

rtAct(CLK := xActivate);

IF rtAct.Q THEN
    xDone     := FALSE;
    iBadParam := 0;

    IF NOT xAllowed THEN
        iResult := 2;
    ELSIF (rBatchSize < stStage.rMinSize) OR (rBatchSize > stStage.rMaxSize) THEN
        iResult := 3;
    ELSE
        // work on a temporary copy so the active recipe is never half-written
        stTemp  := stStage;
        rFactor := rBatchSize / stStage.rBatchSize;
        iResult := 1;

        FOR i := 1 TO 16 DO
            IF stTemp.aParam[i].xScalable THEN
                stTemp.aParam[i].rValue := stStage.aParam[i].rValue * rFactor;
            END_IF
            IF (stTemp.aParam[i].rValue < stTemp.aParam[i].rLow)
               OR (stTemp.aParam[i].rValue > stTemp.aParam[i].rHigh) THEN
                iResult   := 4;
                iBadParam := i;
                EXIT;
            END_IF
        END_FOR

        IF iResult = 1 THEN
            stTemp.rBatchSize := rBatchSize;
            stAct := stTemp;             // single copy into the active recipe
        END_IF
    END_IF

    xDone := TRUE;
END_IF
```

**Key Points**

- The block builds the scaled recipe in a **temporary copy** and copies it to the active recipe only if every check passes, so a failed activation leaves the previous active recipe untouched.
- `xAllowed` comes from the machine or unit state. Activation during a run would change values under the logic's feet.
- On a platform where copying a large structure takes more than one scan, or where tasks are interrupted, use a **swap with a valid flag** (write to an inactive buffer, then flip an index) so the logic never reads a half-copied recipe. Whether a structure copy is atomic with respect to other tasks depends on the platform and task configuration [Inference: verify in the platform documentation].

### Recipe Library Operations

A library of stored recipes supports select, save, copy, and delete operations.

```iecst
FUNCTION_BLOCK FB_RecipeLibrary
VAR_INPUT
    iCmd       : INT;            // 0 none, 1 load slot to staging, 2 save staging to slot, 3 delete slot
    iSlot      : INT;            // 1..RECIPE_SLOTS
    xAllowed   : BOOL;           // permission from the access control logic
END_VAR

VAR_IN_OUT
    aLib       : ARRAY[1..20] OF ST_Recipe;
    stStage    : ST_Recipe;
END_VAR

VAR_OUTPUT
    xDone      : BOOL;
    iResult    : INT;            // 1 OK, 2 bad slot, 3 slot empty, 4 not allowed, 5 slot protected
END_VAR

VAR
    iLastCmd   : INT;
END_VAR

// act once on a new command (the requester sets iCmd back to 0 after seeing xDone)
IF (iCmd <> 0) AND (iCmd <> iLastCmd) THEN
    xDone := FALSE;

    IF (iSlot < 1) OR (iSlot > 20) THEN
        iResult := 2;
    ELSIF NOT xAllowed THEN
        iResult := 4;
    ELSE
        CASE iCmd OF
            1:  // load
                IF aLib[iSlot].stHeader.iSlot = 0 THEN
                    iResult := 3;                 // empty slot
                ELSE
                    stStage := aLib[iSlot];
                    iResult := 1;
                END_IF

            2:  // save (released recipes are not overwritten in place)
                IF (aLib[iSlot].stHeader.iSlot <> 0) AND (aLib[iSlot].stHeader.iStatus = 1) THEN
                    iResult := 5;
                ELSE
                    aLib[iSlot] := stStage;
                    aLib[iSlot].stHeader.iSlot := iSlot;
                    iResult := 1;
                END_IF

            3:  // delete
                IF aLib[iSlot].stHeader.iStatus = 1 THEN
                    iResult := 5;                 // approved recipes need a controlled retirement
                ELSE
                    aLib[iSlot].stHeader.iSlot := 0;
                    iResult := 1;
                END_IF
        END_CASE
    END_IF

    xDone := TRUE;
END_IF

IF iCmd = 0 THEN
    xDone := FALSE;
END_IF
iLastCmd := iCmd;
```

Write and delete rights should come from a **role-based access** design on the HMI or server. Do not rely on PLC logic alone for security.

### Using the Active Recipe in Control Logic

Logic reads from `stActive` and uses the named index constants.

```iecst
// inside a phase or equipment module call
fbAddWater(rTarget := stActive.aParam[P_WATER_KG].rValue,
           rPreAct := 2.0,
           rMass   := rScale_kg);

fbHeat(rSetpoint := stActive.aParam[P_TEMP_SP_C].rValue,
       rTemp     := rReactorTemp);

fbAgitate(rSpeed_rpm := stActive.aParam[P_AGIT_RPM].rValue,
          tHold      := REAL_TO_TIME(stActive.aParam[P_HOLD_MIN].rValue * 60000.0));
```

For ISA-88 style systems, parameters reach each **equipment phase** through the phase interface. They are written **before Start** and **latched** when the phase leaves Idle, so a later change does not alter a phase already running.

```mermaid
flowchart TD
    A[Active recipe stActive] --> B[Step table: phase ID plus parameter references]
    B --> C[Executor writes phase parameters before Start]
    C --> D[Equipment phase latches parameters at Start]
    D --> E[Phase runs and reports actuals]
    E --> F[Actuals stored with recipe ID and version]
```

### Parameter Sets for Machines (Non-Batch Example)

For a discrete machine, a recipe is often a flat parameter set selected by product number. The same handshake applies.

| Parameter | Product A | Product B | Units |
| --- | --- | --- | --- |
| Conveyor speed | 0.50 | 0.35 | m/s |
| Fill volume | 500 | 330 | ml |
| Cap torque | 1.8 | 1.2 | N·m |
| Label offset | 12.0 | 8.5 | mm |
| Reject weight limit (low) | 495 | 325 | g |

**Changeover sequence**

1. Operator selects product B on the HMI.
2. PLC checks that the machine is in a state that permits a changeover (stopped, empty or purged).
3. The recipe is loaded to staging, validated, and activated.
4. The logic applies new setpoints to drives and tooling, and waits for confirmation (positions reached, temperatures stable).
5. The PLC releases the machine for production and records the recipe ID and version against the production run.

### Recipe Data and Actuals (Traceability)

The PLC or batch layer should record what was used and what was achieved.

| Record Item | Purpose |
| --- | --- |
| Recipe ID, version, checksum | Proves which recipe was used |
| Batch or run ID, start and end time | Identifies the production event |
| Scaled targets | The values the logic received |
| Actuals (reports) | The values the process achieved |
| Deviations and alarms | Events that affect quality |
| Operator and role for each change or confirmation | Accountability |
| Material lots | Genealogy |

Compute the deviation of each actual relative to its target:

$$\varepsilon = \frac{A - T}{T} \times 100\%$$

A deviation outside the recipe tolerance should trigger an alarm, a Hold, or a deviation record, according to the recipe rules.

### Security and Integrity

| Concern | Measure |
| --- | --- |
| Unauthorized edits | Role-based access on HMI or server, with separate rights for view, edit, approve, and download |
| Accidental overwrite | Released recipes are immutable; edits create new versions |
| Corrupted transfer | Staging area, checksum, validation, explicit activation |
| Tampering | Controller access control, network segmentation, and digital signatures where the compliance design requires them (a simple checksum does not protect against deliberate changes) |
| Loss of data | Master copy in a server database, scheduled backups, tested restore procedure |
| Unauthorized changes during a run | Activation refused when the machine is not in a permitted state |

Follow the plant's cybersecurity standard (for example IEC 62443) when recipes are exchanged over networks.

### Platform Implementation Notes

Implementation features vary widely, so the table lists typical approaches. Check the vendor documentation for the exact function names, limits, and behavior.

| Platform Family | Typical Recipe Mechanisms |
| --- | --- |
| Rockwell Studio 5000 / FactoryTalk | UDT arrays in retentive tags, FactoryTalk View recipe tools, FactoryTalk Batch for ISA-88 recipes |
| Siemens TIA Portal | Data blocks (DBs) with retain attributes, WinCC recipe views, SIMATIC BATCH for ISA-88 recipes |
| CODESYS-based controllers | Persistent variables, recipe manager libraries, file functions for CSV or XML |
| Beckhoff TwinCAT | Persistent data, XML-based recipe handling, TwinCAT HMI recipe features |
| Mitsubishi, Omron, and others | Device memory blocks, file registers, memory-card file operations, recipe functions on the HMI |

### Design Procedure

1. **List the product-dependent values** (setpoints, quantities, times, speeds, tool positions) and move them out of the logic into a structured recipe.
2. **Define the parameter attributes**: type, units, limits, defaults, scalable flag, and tolerance.
3. **Choose the storage architecture** (PLC only, HMI, server) based on size, regulation, and audit needs.
4. **Design the data model**: header, parameter block, and step data, with named index constants.
5. **Design the handshake**: staging, validation, activation, and confirmation, with error codes.
6. **Define permitted states** for activation and changeover.
7. **Define access control** and the lifecycle (draft, review, approved, released, obsolete).
8. **Define traceability records**: recipe ID, version, checksum, actuals, deviations.
9. **Plan retention and backup**, and test restore.
10. **Test** with boundary values, bad data, interrupted transfers, and power cycles.

### Testing Strategy

| Test | Stimulus | Expected Result |
| --- | --- | --- |
| Normal activation | Valid approved recipe, Idle state | Active recipe updated, version confirmed |
| Out-of-range value | Parameter above its high limit | Validation error with the parameter index, active recipe unchanged |
| Checksum mismatch | Alter one value after the checksum is set | Error code 4, no activation |
| Draft recipe | Status set to draft | Rejected |
| Activation during a run | Activate while the machine is Running | Refused (not allowed now) |
| Scaling edge | Batch size at minimum and maximum | Scaled values stay in limits, or a specific error |
| Interrupted transfer | Remove communication mid-write | Staging flagged invalid, active recipe unchanged |
| Power cycle | Cycle power with a recipe active | Active recipe and library restored, run requires operator verification |
| Overwrite protection | Save over an approved slot | Rejected |
| Role check | Operator attempts to edit | Denied by the HMI or server |

**Output** (example result log for validation and activation tests):

| Test | Result | Error Code |
| --- | --- | --- |
| Normal activation | Pass | 1 (OK) |
| Out-of-range agitator speed | Pass (rejected) | 3, parameter 5 |
| Checksum mismatch | Pass (rejected) | 4 |
| Activate while Running | Pass (refused) | 2 |
| Batch size above maximum | Pass (rejected) | 3 |

### Common Mistakes

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Hard-coded product values in logic | Every product change needs programming | Move values into recipe data |
| Logic reading the staging area or the library | Mid-run changes affect the process | Logic reads only the active recipe |
| Direct writes to the active recipe | A partial or invalid transfer can run | Use staging, validation, and activation |
| No units or limits on parameters | Wrong units and out-of-range values reach the equipment | Require units and limits on every item |
| Scaling every value linearly | Wrong temperatures, speeds, or times | Use scalable flags and explicit rules |
| Editing released recipes in place | No traceability | New version for each change |
| Activation allowed in any state | Changes while running | Gate activation by machine state |
| Relying on PLC memory as the only copy | Data lost with a failed controller or a program reload | Keep a master copy and backups outside the PLC |
| Magic index numbers | Mistakes after parameters are added or reordered | Use named constants |
| No recipe ID or version in records | Batches cannot be reproduced | Store ID, version, and checksum with each run |
| Silent failures on download | Operator thinks the recipe is active | Return specific status and error codes to the HMI |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Recipe will not activate | Machine not in a permitted state, validation error, recipe not approved | Check the state input, error code, and status |
| Checksum errors on valid data | Different algorithm, scaling, or word size on sender and receiver | Compare algorithms and test with known values |
| Values different from the HMI display | Unit mismatch, scaling applied, wrong index | Check units, scalable flag, and index constants |
| Recipe lost after power cycle | Variables not retentive, battery or memory problem, program download cleared data | Check retention settings and the download procedure |
| Old values used after a change | Logic reads the library or a stale copy, activation not performed | Confirm logic reads the active recipe and check the active version |
| Scaled value rejected | Item limit exceeded at the requested batch size | Review that item's limits and scaling flag |
| Handshake stuck | Request not cleared, status bit never set | Trace the request and response bits |
| Two clients overwrite each other | No locking on staging | Add an owner or lock field and refuse concurrent writes |
| Operator cannot save | Role or permission missing, slot protected | Check access rights and slot status |

### Best Practices

- Keep product data in recipes and keep control logic recipe-independent.
- Give every parameter a name, units, limits, a default, a scalable flag, and a tolerance.
- Use a **staging, validation, activation** sequence, and never write directly into the active recipe.
- Let the logic read only the **active recipe**, and snapshot it at the start of a run or phase.
- Gate activation and changeover by machine state.
- Version every released change, treat released recipes as immutable, and store ID, version, and checksum in every record.
- Keep the master copy under change control outside the PLC, and test backup and restore.
- Use named constants for parameter indices and for slot counts.
- Return specific error codes and the offending parameter to the operator.
- Apply role-based access and network security, and follow the compliance rules of your industry.
- Test with boundary values, bad data, interrupted transfers, and power cycles before commissioning.

**Conclusion**

Recipe management in PLCs turns a fixed control program into a flexible production system by keeping product-specific values in structured, validated, versioned data. A robust design uses a clear data model with units and limits, a library for storage, a staging and validation step for every transfer, and a separate activation step that is permitted only in safe machine states. The logic reads a snapshot of the active recipe, and every production run records the recipe ID, version, checksum, and actuals for traceability. With the master copy held under change control, access limited by role, and the whole chain tested against bad data and power loss, plants can change products quickly without changing the program and without losing control of quality.

**Related Topics**

- ISA-88 recipe types: general, site, master, and control recipes
- Recipe scaling, parameter categories, and report parameters
- Phase interfaces and parameter latching in equipment phases
- Batch server software and PLC-to-batch communication
- HMI and SCADA recipe editors and role-based access
- Electronic records and signatures (21 CFR Part 11, EU GMP Annex 11)
- OPC UA, SQL, and REST interfaces for recipe exchange
- BatchML and B2MML recipe exchange formats
- Industrial cybersecurity for recipe data (IEC 62443)
- Backup, restore, and version control of PLC projects and recipe data