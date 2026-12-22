## Recipe Screens and Data Entry


### Overview

A **recipe** is a named, structured set of parameter values (setpoints, times, quantities, limits, and option flags) that defines how a machine or process unit produces a particular product or operates in a particular configuration. A **recipe screen** is the HMI display used to create, view, edit, validate, download to the controller, and archive recipes. **Data entry** is the set of HMI mechanisms (numeric fields, selectors, keypads, text input, barcode input) that let an operator or engineer type or select values.

Recipe management involves three layers working together:

- **Recipe storage**: where recipes are kept (HMI file, database, historian, MES, or controller memory).
- **Recipe transfer**: how values move between storage and the controller (download, upload, verify).
- **Recipe presentation**: the screens, validation, and security controls the user interacts with.

**Key Points**

- A recipe screen changes how a process runs. Entering or downloading a wrong value can damage product, equipment, or people, so validation, security, and confirmation are core design requirements and not optional extras.
- Limit checking and safety-relevant interlocks must exist in the controller. HMI-side validation improves usability but must never be the only protection, because values can arrive from other sources (other HMIs, scripts, OPC clients, MES).
- Batch-oriented systems commonly follow ANSI/ISA-88 (batch control) terminology, which distinguishes general, site, master, and control recipes. Regulated industries may also need electronic-record controls such as 21 CFR Part 11.
- Feature names, objects, and configuration steps vary by vendor and software version. Verify against the documentation of the platform in use.

### Recipe Terminology

| Term | Definition |
| --- | --- |
| Recipe | A named collection of parameter values for one product or operating mode |
| Recipe item/ingredient/parameter | A single value within a recipe (for example, `MixTime` or `Temp_SP`) |
| Recipe structure/template | The fixed list of parameters (names, types, units, limits) shared by all recipes of one family |
| Recipe set/family | A group of recipes that use the same structure |
| Working/active recipe | The set of values currently loaded and in use by the controller |
| Recipe database/store | Persistent storage of all recipes |
| Download | Transfer of recipe values from storage to the controller |
| Upload | Transfer of current controller values back into storage |
| Verify/compare | Check that controller values match the stored recipe |
| Recipe version | An identified revision of a recipe, tracked over time |
| Master recipe (ISA-88) | A recipe for a class of equipment, independent of a specific batch |
| Control recipe (ISA-88) | A master recipe instance prepared for one batch execution |
| Formula | A term used by some platforms and industries as a synonym for recipe |

### Recipe Architecture

Recipe data can flow through several paths. The choice affects reliability, auditability, and scalability.

```mermaid
flowchart TD
    A["Recipe Source: HMI file, database, MES, or ERP"] --> B["Recipe Screen: Select, view, edit"]
    B --> C["HMI Validation: Range, type, consistency"]
    C --> D["Transfer: Download to PLC recipe tags"]
    D --> E["PLC Validation: Limits, interlocks, state checks"]
    E --> F["Active Recipe in PLC"]
    F --> G["Process Control Logic"]
    F --> H["Upload / Verify back to HMI"]
    H --> B
    B --> I["Audit Log: User, time, old and new values"]
```

| Storage Location | Strengths | Limitations |
| --- | --- | --- |
| HMI-local files (for example, CSV or platform recipe files) | Simple, no extra infrastructure | Tied to one HMI, harder to share and back up |
| SQL database | Central, queryable, supports versioning and many clients | Needs database administration and connection handling |
| Historian/MES/ERP | Integrated with production planning and genealogy | More integration effort, dependency on external systems |
| PLC memory (stored recipe arrays) | Works independently of the HMI, survives HMI replacement | Limited memory, fewer editing and versioning features |
| Hybrid (master in database, active copy in PLC) | Combines central management with controller autonomy | Requires synchronization and verification logic |

**Key Points**

- Keep a **single source of truth**. If recipes can be edited in both the HMI and the PLC, define which copy is authoritative and how conflicts are detected.
- Controllers should hold a complete **active recipe** so the process continues if the HMI or network fails.

### Recipe Data Structure on the PLC

A structured data type (a User-Defined Type or UDT, a custom grouping of related tags) keeps recipe values together. This mirrors the type-based design used for device objects and makes HMI binding simple.

**Example: Recipe Structure and Handshake (IEC 61131-3 Structured Text)**

```iecst
TYPE UDT_RecipeData :
STRUCT
    Name        : STRING[32];
    Id          : DINT;
    Version     : INT;
    MixTime_s   : REAL;    // seconds
    MixSpeed_rpm: REAL;    // rpm
    Temp_SP_C   : REAL;    // degrees C
    Qty_kg      : REAL;    // kilograms
    UseCooling  : BOOL;
END_STRUCT
END_TYPE

TYPE UDT_RecipeCtl :
STRUCT
    // HMI to PLC (momentary requests)
    ReqLoad     : BOOL;    // load staged recipe into active recipe
    ReqUpload   : BOOL;    // copy active recipe to staging area
    // PLC to HMI (status)
    Busy        : BOOL;
    LoadOk      : BOOL;
    LoadFail    : BOOL;
    FailCode    : INT;     // 0 = none, 1 = range, 2 = state, 3 = consistency
    ActiveId    : DINT;
END_STRUCT
END_TYPE
```

The HMI writes values into a **staging** copy. The PLC validates the staging copy and only then copies it into the **active** copy. This prevents a half-written recipe from reaching the process.

```iecst
FUNCTION_BLOCK FB_RecipeLoader
VAR_INPUT
    iBatchIdle : BOOL;     // TRUE when process is in a state that allows a recipe change
END_VAR
VAR_IN_OUT
    Ctl      : UDT_RecipeCtl;
    Staging  : UDT_RecipeData;
    Active   : UDT_RecipeData;
END_VAR
VAR
    xValid   : BOOL;
    iCode    : INT;
END_VAR

IF Ctl.ReqLoad THEN
    Ctl.Busy     := TRUE;
    Ctl.LoadOk   := FALSE;
    Ctl.LoadFail := FALSE;
    xValid       := TRUE;
    iCode        := 0;

    // State check: do not change recipe while a batch is running
    IF NOT iBatchIdle THEN
        xValid := FALSE; iCode := 2;
    END_IF;

    // Range checks (authoritative limits live in the PLC)
    IF xValid AND ((Staging.Temp_SP_C < 20.0) OR (Staging.Temp_SP_C > 90.0)) THEN
        xValid := FALSE; iCode := 1;
    END_IF;
    IF xValid AND ((Staging.MixSpeed_rpm < 0.0) OR (Staging.MixSpeed_rpm > 1500.0)) THEN
        xValid := FALSE; iCode := 1;
    END_IF;
    IF xValid AND ((Staging.MixTime_s <= 0.0) OR (Staging.Qty_kg <= 0.0)) THEN
        xValid := FALSE; iCode := 1;
    END_IF;

    // Consistency check example: cooling required above 70 C
    IF xValid AND (Staging.Temp_SP_C > 70.0) AND NOT Staging.UseCooling THEN
        xValid := FALSE; iCode := 3;
    END_IF;

    IF xValid THEN
        Active       := Staging;   // atomic-style copy after all checks pass
        Ctl.ActiveId := Staging.Id;
        Ctl.LoadOk   := TRUE;
    ELSE
        Ctl.LoadFail := TRUE;
        Ctl.FailCode := iCode;
    END_IF;

    Ctl.ReqLoad := FALSE;          // consume the request
    Ctl.Busy    := FALSE;
END_IF;
```

**Output**

When the operator presses **Download** on the recipe screen, the HMI sets `Ctl.ReqLoad`. If the process is idle and all values pass checks, `Ctl.LoadOk` becomes TRUE and `Ctl.ActiveId` shows the loaded recipe. Otherwise `Ctl.LoadFail` is TRUE and `Ctl.FailCode` explains why, which the HMI maps to readable text such as "Rejected: temperature out of range".

Notes:

- The copy `Active := Staging` is performed within one scan of the task, so the process logic does not see a partially updated recipe in that scan. Whether a structure copy is atomic with respect to other tasks or interrupts depends on the controller and its task configuration, so confirm behavior on the target platform.
- Limits in the code above are illustrative values. Real limits come from process and equipment design.

### Recipe Screen Components

A well-organized recipe screen separates the tasks of selecting, editing, and executing.

| Region | Typical Content |
| --- | --- |
| Header | Screen title, active recipe name and version, user and security level |
| Recipe list/selector | Searchable, sortable list of recipes with status (approved, draft, obsolete) |
| Parameter grid | Parameter name, units, current (active) value, edit (staged) value, minimum, maximum |
| Action bar | New, Copy, Save, Delete, Download, Upload, Compare, Print |
| Status area | Transfer state, validation messages, last download time and user |
| Audit/history panel | Changes with user, timestamp, old value, new value, and reason |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 460" width="680" height="460" role="img" aria-labelledby="rcpTitle">
<title id="rcpTitle">Recipe Screen Layout Wireframe (svg_diagram)</title>
<rect x="10" y="10" width="660" height="440" fill="#ffffff" stroke="#37474f" stroke-width="2" />
<rect x="10" y="10" width="660" height="36" fill="#37474f" />
<text x="24" y="34" font-family="Arial, sans-serif" font-size="15" fill="#ffffff">Recipe Management (svg_diagram)</text>
<text x="420" y="34" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Active: Product A v3 | User: Supervisor</text>
<rect x="20" y="58" width="190" height="300" fill="#f5f5f5" stroke="#9e9e9e" />
<text x="30" y="78" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Recipe List</text>
<rect x="30" y="86" width="170" height="24" fill="#ffffff" stroke="#9e9e9e" />
<text x="38" y="103" font-family="Arial, sans-serif" font-size="12" fill="#616161">Search...</text>
<rect x="30" y="120" width="170" height="26" fill="#bbdefb" stroke="#1565c0" />
<text x="38" y="138" font-family="Arial, sans-serif" font-size="12" fill="#000000">Product A (v3, approved)</text>
<rect x="30" y="150" width="170" height="26" fill="#ffffff" stroke="#9e9e9e" />
<text x="38" y="168" font-family="Arial, sans-serif" font-size="12" fill="#000000">Product B (v1, approved)</text>
<rect x="30" y="180" width="170" height="26" fill="#ffffff" stroke="#9e9e9e" />
<text x="38" y="198" font-family="Arial, sans-serif" font-size="12" fill="#000000">Product C (v2, draft)</text>
<rect x="220" y="58" width="440" height="300" fill="#ffffff" stroke="#9e9e9e" />
<rect x="220" y="58" width="440" height="26" fill="#cfd8dc" stroke="#9e9e9e" />
<text x="230" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Parameter</text>
<text x="350" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Active</text>
<text x="425" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Edit</text>
<text x="505" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Min</text>
<text x="565" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Max</text>
<text x="230" y="106" font-family="Arial, sans-serif" font-size="12" fill="#000000">Mix Time (s)</text>
<text x="350" y="106" font-family="Arial, sans-serif" font-size="12" fill="#000000">120</text>
<rect x="415" y="90" width="70" height="22" fill="#fff9c4" stroke="#f9a825" />
<text x="425" y="106" font-family="Arial, sans-serif" font-size="12" fill="#000000">150</text>
<text x="505" y="106" font-family="Arial, sans-serif" font-size="12" fill="#000000">10</text>
<text x="565" y="106" font-family="Arial, sans-serif" font-size="12" fill="#000000">600</text>
<text x="230" y="140" font-family="Arial, sans-serif" font-size="12" fill="#000000">Temp SP (C)</text>
<text x="350" y="140" font-family="Arial, sans-serif" font-size="12" fill="#000000">65.0</text>
<rect x="415" y="124" width="70" height="22" fill="#ffffff" stroke="#9e9e9e" />
<text x="425" y="140" font-family="Arial, sans-serif" font-size="12" fill="#000000">65.0</text>
<text x="505" y="140" font-family="Arial, sans-serif" font-size="12" fill="#000000">20</text>
<text x="565" y="140" font-family="Arial, sans-serif" font-size="12" fill="#000000">90</text>
<text x="230" y="174" font-family="Arial, sans-serif" font-size="12" fill="#000000">Quantity (kg)</text>
<text x="350" y="174" font-family="Arial, sans-serif" font-size="12" fill="#000000">500</text>
<rect x="415" y="158" width="70" height="22" fill="#ffcdd2" stroke="#b71c1c" />
<text x="425" y="174" font-family="Arial, sans-serif" font-size="12" fill="#000000">5000</text>
<text x="505" y="174" font-family="Arial, sans-serif" font-size="12" fill="#000000">50</text>
<text x="565" y="174" font-family="Arial, sans-serif" font-size="12" fill="#000000">1000</text>
<text x="590" y="174" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">!</text>
<rect x="20" y="368" width="640" height="34" fill="#eceff1" stroke="#9e9e9e" />
<rect x="30" y="373" width="70" height="24" fill="#ffffff" stroke="#37474f" />
<text x="46" y="390" font-family="Arial, sans-serif" font-size="12" fill="#000000">Save</text>
<rect x="110" y="373" width="90" height="24" fill="#ffffff" stroke="#37474f" />
<text x="128" y="390" font-family="Arial, sans-serif" font-size="12" fill="#000000">Download</text>
<rect x="210" y="373" width="70" height="24" fill="#ffffff" stroke="#37474f" />
<text x="224" y="390" font-family="Arial, sans-serif" font-size="12" fill="#000000">Upload</text>
<rect x="290" y="373" width="80" height="24" fill="#ffffff" stroke="#37474f" />
<text x="304" y="390" font-family="Arial, sans-serif" font-size="12" fill="#000000">Compare</text>
<rect x="20" y="410" width="640" height="30" fill="#ffffff" stroke="#9e9e9e" />
<text x="30" y="430" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">Quantity 5000 exceeds maximum 1000. Value not saved.</text>
</svg>

### Data Entry Mechanisms

| Mechanism | Description | Best For |
| --- | --- | --- |
| Numeric entry field with keypad | Touch or click opens a numeric pad, value is confirmed with Enter | Setpoints, quantities, times |
| Spinner/stepper (increment, decrement) | Small incremental changes | Fine adjustments of bounded values |
| Slider | Drag to set a value | Coarse, approximate adjustments only, because precision is poor |
| Drop-down/list selector | Pick from a defined set | Enumerated modes, material codes |
| Radio buttons | One choice of a few visible options | Mutually exclusive modes |
| Checkbox/toggle | Boolean option | Enable flags |
| Text entry with on-screen keyboard | Alphanumeric input | Recipe names, batch IDs, comments |
| Barcode/RFID scan | Input from a reader | Lot numbers, material IDs, operator badges |
| Date/time picker | Constrained date or time selection | Scheduling |
| Import from file/MES | Bulk transfer of values | Large recipes, scheduled production |

**Selection guidance**

- Prefer **selection** (list, option buttons) over free typing whenever the valid set is finite, because it eliminates misspellings and invalid entries.
- Use numeric keypads that display the allowed **minimum and maximum** and the **engineering units** while the operator types.
- For critical values, avoid sliders as the sole input method because imprecise drag input can set unintended values.
- Provide large touch targets on touchscreens, sized for gloved hands where applicable and according to site ergonomic standards.

### Input Validation

Validation takes place in layers, from fast feedback at the screen to authoritative enforcement in the controller.

| Layer | Check | Example |
| --- | --- | --- |
| Type/format | Value is numeric, integer, or text of allowed length | Reject letters in a number field |
| Range | Value is between minimum and maximum | Temperature 20–90 °C |
| Rate-of-change/step | Change from current value is within an allowed step | No more than 10 °C change per edit |
| Consistency (cross-field) | Combinations of values are permitted | Cooling must be enabled above 70 °C |
| State/permissive | Operation is allowed in the current process state | No recipe load during a running batch |
| Uniqueness/format | Recipe name and ID are unique and follow naming rules | `PRD-0001` pattern |
| Completeness | All mandatory fields are filled | Save blocked until complete |
| Authorization | User has permission to change this field | Only supervisors edit limits |

```mermaid
flowchart TD
    A["Operator enters value"] --> B{"Type and format valid?"}
    B -- No --> X["Reject and show message"]
    B -- Yes --> C{"Within min/max?"}
    C -- No --> X
    C -- Yes --> D{"Cross-field rules OK?"}
    D -- No --> X
    D -- Yes --> E{"User authorized?"}
    E -- No --> X
    E -- Yes --> F["Stage value"]
    F --> G["Download request to PLC"]
    G --> H{"PLC validation passes?"}
    H -- No --> Y["PLC rejects with fail code"]
    H -- Yes --> Z["Active recipe updated and logged"]
```

**Key Points**

- Display the **reason** for any rejection in plain language. A message such as "Rejected" is not enough for an operator to fix the problem.
- Do not silently clamp (change) an out-of-range entry to the nearest limit. The operator may believe the original value was accepted. If clamping is used, show a visible notice.
- Limits shown on the HMI should be read from the same source as the PLC limits (for example, tags) so the two never disagree.

### Example: Scripted Entry Validation

The following Ignition-style Python script validates a numeric entry before writing it to a staging tag. It illustrates the pattern and function behavior varies by version and platform.

```python
def writeStagedValue(tagPath, newValue, minVal, maxVal, units):
    # Type check
    try:
        value = float(newValue)
    except (ValueError, TypeError):
        system.perspective.openPopup("err", "Popups/Message",
            params={"text": "Entry must be a number."})
        return False

    # Range check
    if value < minVal or value > maxVal:
        system.perspective.openPopup("err", "Popups/Message",
            params={"text": "Value %s %s is outside %s to %s %s." %
                    (value, units, minVal, maxVal, units)})
        return False

    # Write to the staging tag only, never directly to the active recipe
    result = system.tag.writeBlocking([tagPath], [value])
    return result[0].isGood()
```

An equivalent pattern applies on other platforms (for example, VBA or scripting events in FactoryTalk View, or user scripts in WinCC). The HMI script is a convenience layer, and the PLC range check remains authoritative.

### Recipe Transfer Workflow

A reliable transfer follows a **stage, validate, load, verify** sequence.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as Recipe Screen
    participant DB as Recipe Store
    participant PLC as PLC
    Op->>HMI: Select recipe Product A
    HMI->>DB: Read recipe values
    DB-->>HMI: Return values and version
    HMI->>PLC: Write values to staging area
    Op->>HMI: Press Download and confirm
    HMI->>PLC: Set ReqLoad
    PLC->>PLC: Validate limits, state, consistency
    PLC-->>HMI: LoadOk and ActiveId
    HMI->>PLC: Read active values for verification
    HMI->>HMI: Compare staged versus active
    HMI-->>Op: Display result and log action
```

| Step | Purpose |
| --- | --- |
| Stage | Write values to a holding area, not the running recipe |
| Validate | Controller checks limits, state, and consistency |
| Load | Controller copies staged values to the active recipe on success |
| Verify | HMI reads back active values and compares them with the stored recipe |
| Log | Record who, when, which recipe and version, and result |

If a download fails partway (for example, network loss), the active recipe must remain unchanged. Staging with a single load command provides this property.

### Handling Large and Complex Recipes

| Approach | Description | Consideration |
| --- | --- | --- |
| Arrays of structures | Recipe items stored as an array indexed by item number | Efficient for repeated ingredient or step lists |
| Step-based recipes | Ordered phases, each with parameters (for example, fill, heat, hold, discharge) | Requires phase sequencing logic in the PLC |
| Header/body separation | Header holds name, version, product code, body holds parameters | Easier searching and filtering |
| Recipe linking | A recipe references sub-recipes or shared parameter sets | Version dependency must be tracked |
| Indirect addressing | A recipe index selects a row of a recipe table in the PLC | Common for simple machines with a few stored recipes |

**Example: PLC-Resident Recipe Table with Index Selection**

```iecst
VAR
    RecipeTable : ARRAY[1..20] OF UDT_RecipeData;  // stored recipes
    SelIndex    : INT;                              // set by HMI selector
    Active      : UDT_RecipeData;
END_VAR

// On download request, load selected row after bounds check
IF Ctl.ReqLoad AND (SelIndex >= 1) AND (SelIndex <= 20) AND iBatchIdle THEN
    Active       := RecipeTable[SelIndex];
    Ctl.ActiveId := Active.Id;
    Ctl.LoadOk   := TRUE;
    Ctl.ReqLoad  := FALSE;
END_IF;
```

Controller memory is finite, and retention of recipe data after power loss depends on whether the variables are declared retentive or stored in non-volatile memory. Confirm retention behavior and memory limits for the target controller.

### Recipe Lifecycle and Version Control

| Status | Meaning | Allowed Actions |
| --- | --- | --- |
| Draft | Under development | Edit, test, delete |
| Pending approval | Submitted for review | View, approve, reject |
| Approved/released | Authorized for production use | Download, copy (edits create a new version) |
| Obsolete/retired | No longer in use | View only, retained for history |

Practices:

- Edits to an approved recipe create a **new version** and leave the previous version intact.
- Each version records author, date, change reason, and (where required) approver.
- Production downloads should be restricted to approved versions.
- Keep the recipe version and ID visible on the main process screens and recorded with the batch or production record.

### Security, Audit Trail, and Regulated Environments

| Control | Description |
| --- | --- |
| Role-based access | Operators may select and download, supervisors may edit values, engineers may edit limits and structure |
| Field-level security | Critical fields require higher privilege |
| Authentication | Individual user accounts (not shared logins) for traceability |
| Confirmation dialogs | "Download Product A v3 to Line 2?" with explicit confirmation before action |
| Reason for change | Free text or selectable reason captured on edits |
| Electronic signature | Second-person approval for critical changes where required |
| Audit trail | Immutable record of user, timestamp, old value, new value, and reason |
| Timeout/auto-logoff | Elevated sessions expire after inactivity |

For FDA-regulated and similar environments, 21 CFR Part 11 sets requirements for electronic records and electronic signatures, including audit trails and access controls. Meeting these requirements involves the whole system, procedures, and validation, and not only the HMI. Applicability and interpretation depend on the specific product and regulatory context.

**Example: Audit Record Fields**

| Field | Example |
| --- | --- |
| Timestamp (UTC) | `2026-11-15T08:42:10Z` |
| User | `jdoe` |
| Workstation | `HMI-LINE2` |
| Recipe/version | `Product A v3` |
| Parameter | `Temp_SP_C` |
| Old value | `65.0` |
| New value | `70.0` |
| Reason | `Customer specification change` |
| Result | `Accepted` |

### Compare, Verify, and Reconciliation Displays

A **compare** view shows differences between two sources, which reduces the chance that a stale or modified value runs unnoticed.

| Comparison | Purpose |
| --- | --- |
| Stored recipe vs. active recipe | Confirms the running values match the approved recipe |
| Version N vs. version N-1 | Shows what changed between revisions |
| Recipe A vs. Recipe B | Highlights differences between products |
| Active recipe vs. live process values | Detects deviations such as a manually changed setpoint |

Highlight differing values and show both values side by side. Where a value has been modified locally after download, show a clear "Modified since download" indicator on the recipe status area.

### Specialized Entry Scenarios

#### Batch and Lot Data Entry

- Prefer scanning over typing for lot numbers and material IDs, and validate the scanned value against the expected material for the step.
- Require confirmation before consuming material records.
- Check expiry dates and quarantine status where the system has access to that data.

#### Manual Setpoint Entry on Control Faceplates

Individual setpoints entered on device faceplates (for example, a PID setpoint) follow the same validation rules but typically are written directly rather than through a recipe. The faceplate should enforce limits, show units, and respect mode (a setpoint cannot be changed in a mode that does not accept it). For parameterized device displays and the request-bit command pattern, see the topic *Faceplates and Reusable Objects*.

#### Configuration Screens for Engineers

Screens that change scaling, limits, and tuning are higher risk than operator recipe entry. Place them behind elevated security, display a warning, require confirmation, and log every change.

### Usability and Human Factors

| Guideline | Rationale |
| --- | --- |
| Show units on every numeric field | Prevents unit confusion |
| Show min and max near the field | Gives immediate feedback on valid values |
| Display the current value beside the edit value | Operators see what will change |
| Mark edited-but-not-downloaded values (for example, yellow background) | Prevents the false belief that edits are active |
| Use consistent decimal places and formatting | Faster reading, fewer errors |
| Group related parameters under clear headings | Reduces search time |
| Put destructive actions (Delete) apart from common actions and require confirmation | Prevents accidents |
| Use a consistent layout for all recipe families | Transfers learning between screens |
| Provide Undo or Revert to Active | Allows recovery from mistakes |
| Avoid alarm colors for ordinary edit states | Keeps red and yellow meaningful for alarms under the site standard |

Display-design guidance in ANSI/ISA-101.01 emphasizes consistency and clear distinction of abnormal conditions, which applies directly to how entry errors and rejected values are presented.

### Performance and Reliability

| Concern | Mitigation |
| --- | --- |
| Large parameter grids load slowly | Page or group parameters, and load only the visible group |
| Many simultaneous writes | Write structured blocks or arrays where the driver supports it, and avoid writing hundreds of single tags in sequence |
| Network interruption during transfer | Staging plus single-command load, with timeout and retry handling |
| Database unavailable | Allow the PLC-resident active recipe to continue, and show a clear database-offline status |
| Multiple editors on one recipe | Lock the recipe while it is being edited, or detect version conflicts on save |
| Clock differences between systems | Synchronize clocks (for example, NTP) so audit timestamps are consistent |

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Valid entry | Value accepted, staged, and shown as pending |
| Out-of-range entry | Rejected with a clear message, no change to staging or active recipe |
| Wrong type entry | Rejected before write |
| Cross-field violation | Download rejected with the specific reason |
| Download during running batch | Rejected by the PLC state check |
| Network failure mid-download | Active recipe unchanged, error shown |
| Download and verify | Active values equal stored values, verification passes |
| Power cycle | Active recipe retained or restored as designed |
| Unauthorized user | Edit or download controls disabled or rejected |
| Audit trail | Each change has a complete record |
| Version handling | Editing an approved recipe creates a new version, and the old version remains intact |
| Concurrent edit | Second editor is blocked or warned |
| Large recipe | Screen remains responsive, and transfer completes in the expected time |
| Direct PLC write bypass | A value written by another client outside limits is rejected or flagged by the PLC |
| Display on target hardware | Layout, fonts, and keypads are usable at the real resolution |

Test on the deployed architecture, because database, security, and network behavior can differ from a single-station development setup.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Validation only in the HMI | Bad values arrive from other clients or scripts | Enforce authoritative limits in the PLC |
| Writing edits straight into the active recipe | Partial or unintended changes affect production | Use a staging area and a single load command |
| Silent clamping of entries | Operator believes the value entered is in use | Reject with a message, or show a clear notice |
| No distinction between edited and active values | Operator assumes edits are running | Show active and edit columns, and mark pending changes |
| Shared logins | No traceability | Individual accounts with role-based access |
| Free-text entry for finite choices | Misspelled or invalid entries | Use lists and option selectors |
| No recipe version on production screens | Cannot tell which recipe produced a product | Display and record recipe ID and version |
| Hard-coded limits on screen | Displayed limits differ from PLC limits | Read limits from tags or a shared configuration |
| Editing approved recipes in place | Loss of history and traceability | Create new versions |
| Recipe load allowed in any process state | Mid-batch parameter changes | State and permissive checks in the PLC |
| Unit mismatch between systems | Wrong magnitude (for example, kg vs. lb) | Standardize units and display them |
| No recovery path after failed download | Unknown controller state | Verify and show the active recipe status after every transfer |
| Unprotected delete or overwrite | Accidental data loss | Confirmation, backups, and versioning |

### Documentation Checklist for Recipe Design

- Recipe structure definition: parameter name, data type, units, minimum, maximum, default, description
- Cross-field and state rules
- Storage design and the designated source of truth
- Transfer procedure (stage, validate, load, verify) and fail-code table
- Security matrix: who can view, create, edit, approve, download, delete
- Version and approval workflow
- Audit trail specification
- Screen inventory and navigation
- Backup and restore procedure for the recipe store
- Test records and acceptance results
- Change history of the recipe structure and screens

**Conclusion**

Reliable recipe screens combine clear presentation, layered input validation, and a controlled transfer process. The operator edits values in a staging area with immediate feedback on units and limits, the controller enforces authoritative limits and process-state rules before loading the active recipe, and the HMI verifies and logs the result. Versioning, role-based security, and an audit trail provide traceability, while consistent layouts and visible active-versus-edited distinctions reduce operator error. Validate the complete design on the deployed architecture, including failure and bypass scenarios.

**Related Topics**

- ANSI/ISA-88 batch control models and recipe types
- ANSI/ISA-101.01 display design and consistency
- Role-based security, user management, and electronic signatures
- 21 CFR Part 11 and data integrity for electronic records
- SQL database integration for HMI recipe storage
- MES and ERP integration for production orders
- Batch reporting and genealogy
- Barcode and RFID integration for material verification
- Touchscreen keypad and input device design
- PLC retentive memory and data backup strategies
- Audit trail design and log management
- Phase and sequence logic for step-based recipes