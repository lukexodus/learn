## Recipe Management


### Overview

Recipe management is the set of functions, data structures, and procedures used to create, store, modify, approve, distribute, execute, and retire the recipes that tell a control system how to make a product. In a PLC-based system, a *recipe* is a named set of parameters (setpoints, quantities, times, sequence selections, and equipment requirements) that configures the same machine or process equipment to produce different products or product variants without changing the control program.

The central principle is the separation of **what is made** (recipe data) from **how equipment works** (control logic). When product knowledge lives in recipe data and the PLC code only interprets it, a new product usually requires a new recipe rather than a program change. This lowers engineering effort, shortens changeover, and reduces the validation burden, because the validated code stays unchanged while recipe data is managed under its own controls.

Recipe management appears at several scales:

| Scale | Typical recipe content | Typical platform |
| --- | --- | --- |
| **Simple machine recipe** | A handful of setpoints (speed, temperature, count) selected from a table | PLC data blocks or arrays plus an HMI recipe screen |
| **Multi-parameter process recipe** | Dozens to hundreds of parameters, some grouped by equipment section | PLC structures with HMI/SCADA recipe manager and a database |
| **Batch recipe (ISA-88)** | Header, formula, equipment requirements, and a recipe procedure | Batch server or MES with equipment phases in the PLC/DCS |

Terminology, data-access methods, and product names differ between vendors, so treat the implementation details below as patterns and confirm them against the platform documentation.

**Safety and quality note:** Recipe data can directly change setpoints, speeds, pressures, and quantities. An incorrect or corrupted recipe can damage equipment, spoil product, or create hazards. Recipe values must be validated against limits enforced *in the PLC*, independent of the HMI, and safety functions must not depend on recipe content. In regulated industries (pharmaceutical, food, medical device), recipe changes are typically subject to change control, audit trails, and electronic-record requirements such as FDA 21 CFR Part 11 or EU GMP Annex 11, which vary by jurisdiction.

### Core Concepts

| Term | Meaning |
| --- | --- |
| **Recipe** | A named collection of values and requirements that defines how one product is produced |
| **Recipe parameter** | A single value in a recipe, such as a setpoint, target quantity, time, or mode selection |
| **Formula** | The portion of a recipe that lists inputs (materials and amounts), process parameters, and outputs (expected products and yields) |
| **Recipe procedure** | The ordered set of steps, operations, or phases the recipe executes (present in sequenced/batch recipes) |
| **Recipe header** | Administrative data: recipe ID, name, version, product, author, approval status, dates |
| **Active recipe** | The recipe values currently in use by the running control logic |
| **Recipe store / library** | Persistent storage of all recipes, on the PLC, HMI/SCADA, or a database |
| **Download / upload** | Moving a recipe from the store to the PLC (download) or reading current PLC values back to the store (upload) |
| **Recipe scaling** | Multiplying quantities by a factor to produce a different batch size |
| **Recipe versioning** | Tracking revisions of a recipe over time, so exactly which values were used is always known |
| **Recipe approval** | A controlled step where authorized personnel review and release a recipe for production use |

**Master recipe versus control recipe (ISA-88 concept).** The ISA-88 batch standard defines a *master recipe* as a recipe written at the process-cell level, usable to create a control recipe. A *control recipe* is the copy created for one specific batch, carrying batch-specific data such as batch ID, scaled quantities, and allocated equipment. The same pattern applies to simpler systems: a stored recipe is copied into an *active* working area, and the PLC executes the active copy, so the stored original is not changed by running a batch.

### Recipe Data Model

A recipe is typically implemented as a structured data type, so every recipe has identical layout and a single piece of PLC logic can use any of them.

```plaintext
Recipe
├── Header
│   ├── RecipeID        (unique key)
│   ├── Name
│   ├── Version         (major.minor or integer revision)
│   ├── Status          (Draft / Approved / Obsolete)
│   ├── ProductCode
│   ├── Author, Approver, timestamps
│   └── Checksum / CRC
├── Formula
│   ├── Ingredients[]   (material ID, target quantity, tolerance, unit)
│   ├── Parameters[]    (name, value, minimum, maximum, unit, scalable flag)
│   └── Outputs[]       (expected product, expected yield)
├── EquipmentRequirements
│   └── Equipment class, capability, size limits
└── Procedure (optional)
    └── Ordered steps/phases with their parameters
```

**Design guidance for the data model:**

- **One structure, many instances.** Define a user-defined data type (UDT/structure) once, and use it for the active recipe, the recipe store, and the HMI. Changing the layout in one place then updates all uses.
- **Per-parameter limits.** Store minimum and maximum limits beside each value, so validation is data driven rather than hard coded.
- **Units.** Store values in fixed engineering units, and state the unit in the data definition. Unit mismatches (for example kilograms versus grams) are a classic source of real dosing errors.
- **Reserved space.** Leave spare fields (or design an extensible structure) so future parameters do not force a layout change that invalidates stored recipes.
- **Version and layout identifier.** Include a *structure version* in the header. When the layout changes, migration logic can detect and convert older recipes.
- **Naming.** Use consistent identifiers that map to tags and to the process description, and avoid encoding meaning in array position alone.

### Where Recipes Are Stored

| Location | Advantages | Limitations |
| --- | --- | --- |
| **PLC memory (data blocks, arrays, retentive tags)** | Fast access; works if HMI or network is down; self-contained machine | Limited memory; awkward for large libraries; editing and backup depend on engineering tools; retention depends on battery or non-volatile storage behavior, which varies by platform |
| **PLC removable storage (memory card, file system)** | Larger capacity; some PLCs read and write files (CSV, XML) directly | Card wear and corruption risk; platform-specific file handling; access during scan may be limited |
| **HMI/SCADA recipe system** | Convenient editing and forms; built-in recipe screens; import/export | Recipe availability may depend on the HMI; consistency between HMI and PLC must be managed |
| **Database (SQL or historian, on a server)** | Large libraries, search, versioning, audit trail, centralized backup, integration with MES | Needs network and server; PLC must handle communication loss; more infrastructure to secure and validate |
| **Batch or MES server** | Full lifecycle management, approvals, scheduling, and batch records | Highest cost and complexity; interface must be well defined |

Many systems combine these: a database or MES holds the master library, the HMI or batch server downloads the chosen recipe to a *working area* in the PLC, and the PLC executes from that local copy. This pattern lets the machine keep running through a network interruption and keeps the PLC in control of what actually executes.

### Recipe Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft: Create or copy
    Draft --> InReview: Submit
    InReview --> Draft: Rejected with comments
    InReview --> Approved: Reviewer approves
    Approved --> Released: Released for production
    Released --> Superseded: New version released
    Released --> Obsolete: Withdrawn
    Superseded --> Obsolete: Retired
    Obsolete --> [*]
    Draft --> [*]: Deleted before review
```

| State | Description | Typical rule |
| --- | --- | --- |
| **Draft** | Being created or edited | May be edited; cannot be run in production |
| **In review** | Submitted for approval | Read-only to the author; reviewers can approve or reject |
| **Approved / Released** | Authorized for production | Immutable; any change creates a new version |
| **Superseded** | Replaced by a newer version | Kept for history and traceability; not selectable for new batches |
| **Obsolete** | Withdrawn | Retained for records; not runnable |

The exact states, and whether draft/approval workflow exists at all, depend on the industry and the software. A simple packaging machine may have only "saved" and "active".

**Immutability and versioning.** In a controlled system, a released recipe is never edited in place. Changing a value creates a new version, and each batch record references the exact version used. This is what makes it possible to answer, years later, which setpoints made a particular batch.

### Recipe Operations

#### Download, Upload, and Activation

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as HMI / SCADA
    participant DB as Recipe Store
    participant PLC as PLC
    Op->>HMI: Select recipe and press Download
    HMI->>DB: Read recipe (ID, version)
    DB-->>HMI: Recipe data + checksum
    HMI->>PLC: Write to staging area
    HMI->>PLC: Set RequestValidate
    PLC->>PLC: Validate limits, checksum, interlocks
    alt Valid
        PLC-->>HMI: ValidateOK
        HMI->>PLC: Set Activate (with confirmation)
        PLC->>PLC: Copy staging to active at safe point
        PLC-->>HMI: Active recipe ID and version
    else Invalid
        PLC-->>HMI: ValidateFail + reason code
    end
```

The staging-then-activate pattern is the key safety mechanism. The PLC never runs directly from data the HMI is still writing, and a half-written recipe cannot become active.

#### Other Operations

| Operation | Notes |
| --- | --- |
| **Create / copy** | Copying an existing recipe as a starting point is common, so the copy gets a new ID and a Draft status |
| **Edit** | Restrict by user role; validate against limits at entry and again in the PLC |
| **Compare** | Show differences between two recipes or versions; useful for change review and troubleshooting |
| **Import / export** | CSV, XML, or database exchange; validate on import, because external files can be malformed |
| **Delete** | Prefer marking obsolete over deleting anything that has been used in production |
| **Backup / restore** | Include the recipe library in regular backups and test restores |
| **Upload (read-back)** | Reads current PLC values into a new recipe; use with care, because the active values may include operator tuning that was never approved |

### Implementing Recipes in a PLC

The following IEC 61131-3 Structured Text is illustrative. Data types, string handling, retentive declarations, and communication mechanisms vary by platform, so adapt the syntax and constructs to the target controller.

#### Recipe Data Type and Storage

```iecst
TYPE T_RecipeParam :
STRUCT
    value : REAL;    (* engineering value *)
    minV  : REAL;    (* lower limit *)
    maxV  : REAL;    (* upper limit *)
END_STRUCT
END_TYPE

TYPE T_Recipe :
STRUCT
    id          : UDINT;       (* unique recipe number *)
    version     : UINT;
    name        : STRING[32];
    layoutVer   : UINT;        (* structure version for migration *)
    massTarget  : T_RecipeParam;    (* kg *)
    massTol     : T_RecipeParam;    (* kg, allowed deviation *)
    tempSet     : T_RecipeParam;    (* deg C *)
    holdTime    : T_RecipeParam;    (* s *)
    agitSpeed   : T_RecipeParam;    (* percent *)
    checksum    : UDINT;
END_STRUCT
END_TYPE

VAR_GLOBAL
    recipeStage  : T_Recipe;                  (* written by HMI, never used by control *)
    recipeActive : T_Recipe;                  (* used by control logic *)
    recipeStore  : ARRAY[1..50] OF T_Recipe;  (* library kept in retentive memory or a file *)
END_VAR
```

The `recipeStage` area receives data from the HMI, and the control logic only reads `recipeActive`.

#### Validation Function

```iecst
FUNCTION_BLOCK FB_RecipeValidate
VAR_INPUT
    rec       : T_Recipe;
    reqCheck  : BOOL;
END_VAR
VAR_OUTPUT
    ok        : BOOL;
    reason    : INT;     (* 0 = OK; other values identify the failing check *)
END_VAR
VAR
    rt : R_TRIG;
END_VAR

rt(CLK := reqCheck);
IF rt.Q THEN
    ok := TRUE;
    reason := 0;

    (* structural checks *)
    IF rec.id = 0 THEN
        ok := FALSE; reason := 1;
    ELSIF rec.layoutVer <> 3 THEN         (* expected structure version *)
        ok := FALSE; reason := 2;
    (* range checks: each value inside its own limits, and limits inside absolute limits *)
    ELSIF rec.massTarget.value < rec.massTarget.minV
       OR rec.massTarget.value > rec.massTarget.maxV THEN
        ok := FALSE; reason := 10;
    ELSIF rec.tempSet.value < rec.tempSet.minV
       OR rec.tempSet.value > rec.tempSet.maxV THEN
        ok := FALSE; reason := 11;
    ELSIF rec.holdTime.value < rec.holdTime.minV
       OR rec.holdTime.value > rec.holdTime.maxV THEN
        ok := FALSE; reason := 12;
    ELSIF rec.agitSpeed.value < rec.agitSpeed.minV
       OR rec.agitSpeed.value > rec.agitSpeed.maxV THEN
        ok := FALSE; reason := 13;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Important:** limits stored *inside* the recipe can be edited along with the recipe, so they cannot be the only protection. Enforce **absolute machine limits** in the PLC code, as constants or protected configuration, that recipe limits cannot exceed. For example, a recipe may declare a maximum temperature of 95 °C, but the PLC still rejects anything above the equipment's rated 90 °C regardless.

```iecst
(* Absolute limits, changeable only through controlled engineering change *)
VAR CONSTANT
    ABS_TEMP_MAX : REAL := 90.0;   (* deg C, illustrative *)
    ABS_TEMP_MIN : REAL := 10.0;
END_VAR

IF (rec.tempSet.value > ABS_TEMP_MAX) OR (rec.tempSet.value < ABS_TEMP_MIN) THEN
    ok := FALSE; reason := 20;
END_IF;
```

#### Checksum for Integrity

A checksum detects accidental corruption in transfer or storage. It does not defend against a deliberate change, because an attacker can recompute a checksum. A simple additive check:

$$C = \left( \sum_{i=1}^{n} b_i \right) \bmod 2^{32}$$

CRC-32 or a cryptographic hash (SHA-256) is stronger, where the platform supports it. For regulated or security-sensitive systems, use digital signatures or hash values managed by a secured server. [Inference] A checksum alone is generally insufficient for tamper resistance, and authenticity requires a signed or otherwise access-controlled path.

#### Activation with Handshake

```iecst
FUNCTION_BLOCK FB_RecipeActivate
VAR_INPUT
    reqActivate : BOOL;        (* from HMI, after operator confirmation *)
    validOK     : BOOL;        (* from FB_RecipeValidate *)
    safeToLoad  : BOOL;        (* process idle, no batch running *)
END_VAR
VAR_OUTPUT
    activated   : BOOL;
    rejectCode  : INT;
END_VAR
VAR
    rt : R_TRIG;
END_VAR

rt(CLK := reqActivate);
activated := FALSE;

IF rt.Q THEN
    IF NOT validOK THEN
        rejectCode := 1;       (* not validated *)
    ELSIF NOT safeToLoad THEN
        rejectCode := 2;       (* process running *)
    ELSE
        recipeActive := recipeStage;   (* copy in one scan step *)
        rejectCode := 0;
        activated := TRUE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output (expected behavior):** the recipe becomes active only when validation passed and the process is in a state that allows a change. A rejection code tells the HMI why activation was refused. The copy of a large structure inside one scan is typically atomic from the control logic's point of view, but block-copy behavior and scan-time impact vary by platform, and very large recipes may need a chunked transfer with a "data valid" flag.

#### Using Active Recipe Data in Control Logic

```iecst
(* Control logic reads only recipeActive; no recipe constants live here *)
targetMass_kg := recipeActive.massTarget.value;
tempSetpoint  := recipeActive.tempSet.value;
holdPreset    := REAL_TO_TIME(recipeActive.holdTime.value * 1000.0);  (* seconds to ms *)
```

Any time value, unit conversion, or type conversion belongs in one documented location, to avoid unit errors spread across the program.

### Handling Race Conditions and Consistency

Because an HMI writes recipe values over a network one tag (or one block) at a time, the PLC can see a partly updated recipe. The techniques below prevent that.

- **Staging area plus "data ready" handshake.** The HMI writes the whole recipe, then sets a *ready* bit. The PLC processes only after the ready bit is set and clears it afterward.
- **Sequence counter or "write-in-progress" flag.** The HMI increments a counter before and after the write. The PLC accepts the data only if the counters match and are stable.
- **Block transfer.** Where the platform supports it, write the recipe as a single structure or array in one transaction.
- **Echo-back verification.** After activation, the PLC returns the active recipe ID, version, and checksum, and the HMI confirms that they match what it sent.
- **Interlock during batch.** Do not allow a new recipe to activate while it would change parameters mid-batch, unless the design intentionally allows on-the-fly parameter changes with defined rules.

### Recipe Parameters in Sequenced Processes

When a recipe drives a multi-step sequence, its data usually falls into two groups: **parameters** used by individual steps, and **selection of the steps themselves**.

**Parameterized sequence.** A single sequence, such as an SFC (sequential function chart, a language of steps and transitions), reads parameters from the active recipe at each step: charge quantity, heat setpoint, hold time. This works when all products follow the same order of operations.

```mermaid
flowchart TD
    A["Idle"] --> B["Charge: target = recipe.massTarget"]
    B --> C["Heat: setpoint = recipe.tempSet"]
    C --> D["Hold: time = recipe.holdTime"]
    D --> E["Cool and Discharge"]
    E --> F["Complete and report actuals"]
    F --> A
```

**Recipe-selected sequence.** When products differ in order or number of steps, the recipe carries a *step list*, where each entry names an operation and its parameters. A generic sequencer reads the list and calls the matching operation routine.

```iecst
TYPE T_Step :
STRUCT
    opCode : INT;          (* 1 = ADD, 2 = HEAT, 3 = HOLD, 4 = COOL, 5 = DISCHARGE *)
    p1     : REAL;         (* meaning depends on opCode *)
    p2     : REAL;
END_STRUCT
END_TYPE

VAR_GLOBAL
    stepList : ARRAY[1..20] OF T_Step;
    stepCount : INT;
END_VAR
```

This is flexible, but the meaning of `p1` and `p2` depends on the operation, so define and document each operation's parameter map, validate them per operation, and prefer named fields in a structure per operation where the platform allows. The ISA-88 approach takes this idea further by using a library of reusable equipment phases with defined parameter lists, driven by a batch engine.

### Batch Size Scaling

Quantities in a recipe are commonly defined for a base batch and scaled to the actual batch. The scale factor is:

$$S = \frac{B_{actual}}{B_{base}}$$

and each scalable quantity becomes $Q_i = S \cdot Q_{i,base}$.

**Example:** base batch 800 kg (480 kg base material, 240 kg solvent, 80 kg additive). Actual batch 600 kg.

$$S = \frac{600}{800} = 0.75$$

Scaled quantities: 360 kg, 180 kg, 60 kg.

**Checks after scaling:**

- **Equipment limits.** For a vessel of volume $V_{vessel}$ and mixture density $\rho$, the fill fraction is $f = \dfrac{B_{actual}/\rho}{V_{vessel}}$. With $\rho = 1.05\ kg/L$ and a 1000 L vessel, $600/1.05 = 571\ L$, so $f \approx 0.57$. Compare this with the unit's minimum and maximum fill (for instance, agitator blade coverage may require a minimum level; the numbers are equipment-specific).
- **Minimum dosing quantity.** A scaled quantity below the smallest reliably measurable amount for that scale or meter should be rejected or handled in a different way.
- **Non-scalable parameters.** Temperature setpoints usually do not scale. Times, ramp rates, and agitation speeds may scale non-linearly or not at all. Mark each parameter with a *scalable* flag, or with a scaling rule, instead of assuming linearity.
- **Rounding and totals.** Rounded quantities may not sum exactly to the batch size, so define whether the balance material absorbs the difference.

**Output (interpretation):** scaling belongs to recipe preparation, with the PLC validating the scaled result against absolute equipment limits, not trusting the tool that scaled it.

### Recipe Change Control and Versioning

**Version numbering.** A simple approach uses an integer revision that increases with each release, or a major.minor scheme where a major change alters product behavior and a minor change is administrative. Whichever scheme is used, the recipe ID plus version must identify exactly one set of values.

**Audit trail.** In regulated environments, record for every recipe change: who, when, what changed (old and new values), and why. The record should be created by the system and not editable by the user.

**Change control workflow:**

1. Request the change with a reason.
2. Create a new draft version from the current release.
3. Edit within permitted roles; the system validates against limits.
4. Review and approve (second person, if required).
5. Release; the previous version becomes superseded.
6. Verify that the PLC receives and reports the new version.
7. Retain all versions and the batch records that reference them.

**Traceability to the batch.** Store the recipe ID, version, and checksum with each batch or production run record. Also record the *actual* values used, since a recipe may allow operator adjustment within limits, and the batch record should show what really happened.

**Access control.** Separate roles for viewing, operating (selecting and running an approved recipe), editing, and approving. Operators should generally select from approved recipes and not edit values freely. Follow the site's cybersecurity policy, and where relevant IEC 62443 practices, for authentication and network segmentation.

### Recipe Management on HMI and SCADA Systems

Most HMI/SCADA products include a recipe feature that provides forms for editing, a library, import/export, and download/upload buttons. Typical design guidance:

- **Bind to a structure, not to loose tags.** Recipe screens should map to the structured data type so adding a parameter is a single change.
- **Show active versus selected.** Display both the currently active recipe (as reported by the PLC) and the recipe selected in the HMI, so operators do not assume a download happened.
- **Confirm critical actions.** Require confirmation for activation, and for overwrite or delete.
- **Show limits.** Display minimum and maximum beside each field, with entry validation.
- **Report result codes.** Translate PLC reason codes into readable messages.
- **Handle communication loss.** If the HMI loses connection during a download, the PLC must retain the last valid active recipe, and the HMI must show the transfer as incomplete.
- **Do not depend on the HMI for protection.** HMI checks improve usability, but limits the PLC enforces are what protect the process, since PLC values can also be changed from other clients, engineering tools, or automation.

### Data Exchange Formats and Integration

| Mechanism | Use |
| --- | --- |
| **CSV / delimited text** | Simple import and export, common for machine-level recipes; watch encoding, decimal separators, and locale differences |
| **XML** | Structured exchange, including vendor recipe formats and BatchML |
| **BatchML / B2MML** | XML schemas aligned with ISA-88 and ISA-95 data models for exchanging recipes and production data between systems |
| **OPC UA** | Reading and writing structured recipe data between a server (PLC, batch engine) and client applications |
| **SQL database interface** | HMI/SCADA or middleware reads recipes from tables and writes back actuals |
| **PLC file operations** | Some controllers read and write recipe files on removable storage directly |

Parsers should never assume trusted input. Check field counts, data types, numeric ranges, and string lengths, and reject the whole file if any check fails instead of partially loading it.

### Testing and Validation

A recipe system deserves testing of both the *logic* and the *data*.

| Test | What to verify |
| --- | --- |
| **Structure/layout test** | Recipe UDT matches across PLC, HMI, and database; layout version checks work |
| **Limit tests** | Values just inside, at, and just outside each limit; absolute limits reject out-of-range values even when the recipe's own limits are widened |
| **Handshake tests** | Partial transfers, interrupted communication, and repeated activation requests never result in a half-loaded active recipe |
| **State tests** | Activation is blocked while a batch is running, and behaves as designed during hold, stop, and abort |
| **Power-cycle test** | Active recipe and library persist as intended across power loss, and the system comes up in a defined, safe condition |
| **Scaling tests** | Boundary batch sizes, rounding, non-scalable parameters |
| **Migration tests** | Old layout versions convert correctly or are rejected cleanly |
| **Security and role tests** | Roles limit editing and approval; audit trail entries are complete |
| **Traceability test** | A finished batch record identifies the exact recipe version and actual values |
| **Restore test** | A recipe library restored from backup is complete and matches checksums |

In regulated environments these tests are documented under the site's validation approach (for example GAMP 5 practices), with the recipe *system* validated once and individual recipes released under change control.

### Common Pitfalls

- **Running directly from HMI-written tags.** A partial write can put mixed old and new values into the process.
- **Relying on HMI limits alone.** Limits must also be enforced in the PLC, against absolute equipment limits.
- **Editing released recipes in place.** This destroys traceability. Create a new version instead.
- **Unit inconsistencies.** Mixing kg and g, seconds and minutes, or percent and fraction across recipe, HMI, and PLC.
- **Hard-coded product values in logic.** This defeats the purpose of recipe management and forces program changes.
- **Ignoring layout changes.** Adding a parameter without a layout version can cause old recipes to load into shifted fields silently.
- **Unclear active-recipe identity.** Operators cannot tell which recipe or version is really running.
- **Treating upload as truth.** Values read back from the PLC may include unapproved operator changes.
- **No handling of communication loss.** Downloads that fail halfway with no error indication.
- **Insufficient retention design.** Assuming recipe data survives power loss or program download without confirming how the platform treats retentive memory. A program download can reset or overwrite recipe memory on some platforms.
- **Lax file import.** Trusting external files without validation.
- **No backups of the recipe library.** Recipes are as valuable as the program, and are often lost when a PLC or HMI is replaced.

**Key Points**

- Recipe management separates product data from control logic, so new products are added by creating recipes rather than changing validated code.
- A recipe is a structured data set (header, formula, equipment requirements, and optionally a procedure) with per-parameter limits and units.
- Use a staging area, validation, and a controlled activation step, so the PLC never executes a partial or invalid recipe.
- Enforce absolute limits in the PLC, independent of the HMI and of limits stored in the recipe.
- Released recipes are immutable, and every change creates a new version with an audit trail. Each batch records the exact recipe version and actual values.
- Scaling requires a scalable flag per parameter and equipment-limit checks after scaling.
- Checksums detect accidental corruption but do not prevent deliberate tampering. Use access control and signatures where security or regulation demands.
- Recipe storage can be in the PLC, HMI/SCADA, a database, or an MES or batch server, and many systems combine them with the PLC executing from a local copy.
- The ISA-88 model (general, site, master, and control recipes, with equipment phases) is the reference for full batch recipe management.
- Platform behavior for retention, block transfer, and file access varies, so verify against vendor documentation.

**Conclusion**

Recipe management turns a fixed control program into a flexible production tool. Its value comes from disciplined data design: consistent structures, explicit limits and units, a safe staging-and-activation handshake, versioned and approved releases, and complete traceability from every batch back to the exact values used. The PLC remains the final authority over what is allowed to run, enforcing absolute limits and process-state conditions regardless of how recipes arrive. Combined with tested backups, role-based access, and validated exchange formats, a well-designed recipe system reduces changeover time, prevents product and equipment errors, and satisfies audit and regulatory needs.

**Related Topics**

- The ISA-88 batch control standard and its recipe types
- Equipment phase libraries and phase parameter interfaces
- Sequential Function Charts (SFC) for recipe-driven sequencing
- User-defined data types and structured data design in IEC 61131-3
- Retentive memory, non-volatile storage, and program download effects
- HMI and SCADA recipe screens and role-based access
- Electronic records, audit trails, and data integrity (21 CFR Part 11, GAMP 5)
- BatchML, B2MML, and OPC UA for recipe exchange
- Batch scheduling and MES integration (ISA-95)
- Industrial cybersecurity for recipe and configuration data (IEC 62443)
- Backup, version control, and disaster recovery for control system data
- Batch records and traceability