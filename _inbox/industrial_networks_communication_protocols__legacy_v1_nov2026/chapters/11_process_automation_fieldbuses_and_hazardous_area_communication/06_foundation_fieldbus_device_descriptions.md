## FOUNDATION Fieldbus Device Descriptions

### Overview

A **Device Description (DD)** is the machine-readable "driver" that tells a FOUNDATION Fieldbus (FF) H1 host how to interpret and present a field device. The device exposes only raw parameters, which are indexed values in an Object Dictionary. The DD supplies everything else: names, labels, engineering units, data types, enumerations, valid ranges, help text, menu layout, and procedural methods such as calibration wizards.

DDs are written in the **Device Description Language (DDL)**, defined in the FOUNDATION specification FF-900. DDL is the basis for the Electronic Device Description Language (EDDL) standardized as IEC 61804-3. FF H1 itself is defined in IEC 61158 (Type 1). Host systems from any vendor can therefore configure, calibrate, and diagnose any registered device without device-specific code.

**Key Points**

- The DD is **not** stored in the device. The host loads it from a DD library, and the device only reports its identity.
- A DD is compiled by a **tokenizer** from DDL source into a compact binary file (`.ffo`) plus a symbol file (`.sym`).
- The DD is selected by four identity values read from the device's Resource Block: `MANUFAC_ID`, `DEV_TYPE`, `DEV_REV`, and `DD_REV`.
- DDs build on a **standard DD** that defines the standard blocks (Resource, Analog Input, PID, and so on). Manufacturers import it and add their own transducer-block content.
- The DD describes data and user interaction. It does not carry hazardous-area approvals or intrinsic-safety entity parameters, which are documented separately.

### Where the DD Fits in the FF Stack

| Layer / Artifact | Role | Lives in |
| --- | --- | --- |
| Object Dictionary (OD) | Indexed list of block and parameter objects with data types | Device |
| Resource Block | Holds device identity (`MANUFAC_ID`, `DEV_TYPE`, `DEV_REV`, `DD_REV`) | Device |
| Device Description (DD) | Semantics, labels, menus, methods, conditional rules | Host (DD library) |
| Capabilities File (CFF) | Block types, counts, and execution times for offline configuration | Host (engineering) |

The **Capabilities File (CFF)** describes what a device *can do* (block types, instance counts, execution times), so a system can be configured offline. The DD describes *how to interpret and operate* each parameter. Both are normally shipped together in a device's registered release package.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="Arial, sans-serif" font-size="12">
<title>DD Toolchain and Runtime Resolution (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111">DD Toolchain and Runtime Resolution (svg_diagram)</text>
<rect x="20" y="50" width="160" height="62" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="100" y="75" text-anchor="middle" fill="#111">DDL source</text>
<text x="100" y="93" text-anchor="middle" fill="#111">.ddl / .h + dictionary</text>
<rect x="220" y="50" width="170" height="62" rx="6" fill="#fff4e0" stroke="#333" />
<text x="305" y="75" text-anchor="middle" fill="#111">Preprocessor +</text>
<text x="305" y="93" text-anchor="middle" fill="#111">Tokenizer</text>
<rect x="430" y="50" width="170" height="62" rx="6" fill="#e6f7e6" stroke="#333" />
<text x="515" y="75" text-anchor="middle" fill="#111">Binary DD</text>
<text x="515" y="93" text-anchor="middle" fill="#111">.ffo + .sym (+ .cff)</text>
<rect x="640" y="50" width="140" height="62" rx="6" fill="#f3e8ff" stroke="#333" />
<text x="710" y="75" text-anchor="middle" fill="#111">DD library</text>
<text x="710" y="93" text-anchor="middle" fill="#111">(host file system)</text>
<line x1="180" y1="81" x2="218" y2="81" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="81" x2="428" y2="81" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="600" y1="81" x2="638" y2="81" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="430" y="185" width="350" height="76" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="605" y="212" text-anchor="middle" fill="#111">Host application</text>
<text x="605" y="232" text-anchor="middle" fill="#111">DD Services (DDS) + configuration / asset tool</text>
<line x1="710" y1="112" x2="710" y2="183" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="718" y="150" fill="#111">load by identity</text>
<rect x="20" y="310" width="350" height="76" rx="6" fill="#fde8e8" stroke="#333" />
<text x="195" y="334" text-anchor="middle" fill="#111">H1 field device</text>
<text x="195" y="354" text-anchor="middle" fill="#111">Resource Block: MANUFAC_ID, DEV_TYPE,</text>
<text x="195" y="372" text-anchor="middle" fill="#111">DEV_REV, DD_REV</text>
<line x1="370" y1="335" x2="430" y2="250" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="275" y="292" fill="#111">identity read over H1</text>
</svg>

### DD Identification and File Organization

#### Identity Tuple

A DD is uniquely selected by four values stored in the device's Resource Block.

| Parameter | Relative Index | Size | Meaning |
| --- | --- | --- | --- |
| `MANUFAC_ID` | 10 | 3 bytes (6 hex digits) | Manufacturer ID assigned by FieldComm Group |
| `DEV_TYPE` | 11 | 2 bytes (4 hex digits) | Manufacturer-defined device type |
| `DEV_REV` | 12 | 1 byte (2 hex digits) | Device hardware/firmware interface revision |
| `DD_REV` | 13 | 1 byte (2 hex digits) | Minimum DD revision required by the device |

#### Directory and File Convention

Host DD libraries conventionally follow this layout:

```text
<DD_ROOT>/
  <MANUFAC_ID : 6 hex>/
    <DEV_TYPE : 4 hex>/
      <DEV_REV : 2 hex><DD_REV : 2 hex>.ffo   <- binary DD
      <DEV_REV : 2 hex><DD_REV : 2 hex>.sym   <- symbol table
      <DEV_REV : 2 hex><DD_REV : 2 hex>.cff   <- capabilities file (if shipped)
```

For example, with illustrative values `MANUFAC_ID = 0x000ABC`, `DEV_TYPE = 0x0027`, `DEV_REV = 0x03`, `DD_REV = 0x01`:

```text
DD_ROOT/000ABC/0027/0301.ffo
DD_ROOT/000ABC/0027/0301.sym
```

**Note:** Exact file-naming and placement rules can vary by host product and DD-library version. Verify against the host vendor's documentation.

#### Revision Compatibility

- `DEV_REV` changes when a device's parameter interface changes in a way that affects configuration. Each `DEV_REV` has its own DD set.
- `DD_REV` increments when the DD is corrected or extended for the same device revision. A host typically uses the highest available DD revision for the matching `DEV_REV` that is at least as new as the device-reported `DD_REV`. Treat this as the general intent, and confirm the precise matching rule in the host's documentation.
- Device revisions are not guaranteed to be interchangeable. A mismatched DD can mislabel parameters or break methods.

### DD Language Structure

#### Source File Header

A DDL source file begins by declaring its identity and importing the standard definitions it builds on.

```text
/* Illustrative DDL fragment: structure shown for teaching purposes */
MANUFACTURER      0x000ABC,
DEVICE_TYPE       0x0027,
DEVICE_REVISION   3,
DD_REVISION       1

#include "builtins.h"
#include "methods.h"

IMPORT STANDARD_DICTIONARY "standard.dct"

/* Import the standard FF DD (items for Resource, AI, PID, etc.) */
IMPORT MANUFACTURER <standard-DD-manufacturer-id>,
       DEVICE_TYPE <standard-DD-device-type>,
       DEVICE_REVISION <rev>, DD_REVISION <rev>
{
    EVERYTHING;
}
```

The actual standard-DD identifiers and header file names are published with the DD toolkit and standard DD library. Syntax varies between tokenizer releases.

#### DDL Item Types

| Item | Purpose |
| --- | --- |
| `VARIABLE` | A single data element: type, label, class, handling, limits, units |
| `RECORD` | Named, heterogeneous group of variables (maps to an FF structured parameter) |
| `ARRAY` / `ITEM_ARRAY` | Homogeneous indexed set of variables or items |
| `COLLECTION` | Logical grouping of items for presentation |
| `BLOCK` | Block definition: characteristics, parameter list (defines relative index order), menus, methods |
| `MENU` | Hierarchical presentation of items, including windows, dialogs, and pages |
| `EDIT_DISPLAY` | Editable group of variables shown together |
| `METHOD` | Procedural, C-like routine for guided tasks (calibration, trim, tests) |
| `REFRESH` | Declares that changing one variable invalidates cached values of others |
| `UNIT` | Declares that one variable's engineering unit is selected by another variable |
| `WRITE_AS_ONE` | Forces a group of variables to be written together as one transaction |
| `RESPONSE_CODES` | Maps device error codes to human-readable text |

#### Variable Attributes

| Attribute | Typical Values / Use |
| --- | --- |
| `LABEL`, `HELP` | Display text, either inline or referenced from a dictionary for multi-language support |
| `CLASS` | `CONTAINED`, `DYNAMIC`, `OPERATE`, `TUNE`, `ALARM`, `DIAGNOSTIC`, `SERVICE`, `LOCAL`, and others |
| `HANDLING` | `READ`, `WRITE`, or `READ & WRITE` |
| `TYPE` | `INTEGER`, `UNSIGNED_INTEGER`, `FLOAT`, `DOUBLE`, `ENUMERATED`, `BIT_ENUMERATED`, `ASCII`, `PACKED_ASCII`, `INDEX`, `DATE_AND_TIME`, `TIME_VALUE`, `DURATION`, and others |
| `DISPLAY_FORMAT`, `EDIT_FORMAT` | printf-style presentation of values |
| `MIN_VALUE`, `MAX_VALUE`, `DEFAULT_VALUE` | Range and defaults, which may be expressions or conditionals |
| `CONSTANT_UNIT` | Fixed engineering unit string |
| `VALIDITY` | Whether the item is currently shown or usable (often conditional) |
| `PRE_EDIT_ACTIONS`, `POST_EDIT_ACTIONS`, `PRE_READ_ACTIONS`, `POST_WRITE_ACTIONS` | Methods invoked around user interaction |

### Mapping DD Items to Device Parameters

#### Parameter Order Defines Relative Index

Inside a `BLOCK`, the `PARAMETERS` list gives a name-to-item pairing. The order in that list defines each parameter's **relative index**. Relative index 0 is reserved for the block characteristics, so parameters start at 1.

The host computes the absolute Object Dictionary index as:

$$I_{abs} = I_{start} + I_{rel}$$

where $I_{start}$ is the block's starting index from the device's block directory and $I_{rel}$ is the relative index defined by the DD.

**Example:** If a Resource Block starts at $I_{start} = 400$ (an illustrative value), then `DD_REV` with $I_{rel} = 13$ is read at $I_{abs} = 413$.

#### Common Relative Indices for All Standard Blocks

| Relative Index | Parameter |
| --- | --- |
| 1 | `ST_REV` |
| 2 | `TAG_DESC` |
| 3 | `STRATEGY` |
| 4 | `ALERT_KEY` |
| 5 | `MODE_BLK` |
| 6 | `BLOCK_ERR` |

#### Resource Block Identity Parameters

| Relative Index | Parameter |
| --- | --- |
| 7 | `RS_STATE` |
| 8 | `TEST_RW` |
| 9 | `DD_RESOURCE` |
| 10 | `MANUFAC_ID` |
| 11 | `DEV_TYPE` |
| 12 | `DEV_REV` |
| 13 | `DD_REV` |

`DD_RESOURCE` can reference where a DD resides on the device. In practice, hosts overwhelmingly use externally supplied DD files.

### Worked Example: A Pressure Transducer Block

#### Variables, Records, and Enumerations

**Example**

```text
/* Illustrative DDL: syntax details vary with tokenizer version */

VARIABLE sensor_range_hi
{
    LABEL     "Sensor Range High";
    HELP      "Upper range limit of the sensor in the selected unit.";
    CLASS     CONTAINED & OPERATE;
    HANDLING  READ;
    TYPE      FLOAT
    {
        DISPLAY_FORMAT "8.3f";
    }
}

VARIABLE pressure_unit
{
    LABEL     "Pressure Unit";
    CLASS     CONTAINED & OPERATE;
    HANDLING  READ & WRITE;
    TYPE      ENUMERATED (2)
    {
        { 1133, "kPa"  },
        { 1137, "bar"  },
        { 1141, "psi"  }
    }
}

VARIABLE damping_s
{
    LABEL     "Damping";
    CLASS     CONTAINED & TUNE;
    HANDLING  READ & WRITE;
    TYPE      FLOAT
    {
        DISPLAY_FORMAT "5.2f";
        MIN_VALUE      0.0;
        MAX_VALUE      60.0;
        DEFAULT_VALUE  0.0;
    }
    CONSTANT_UNIT "s";
    POST_WRITE_ACTIONS { apply_damping_check }
}

VARIABLE trim_command
{
    LABEL     "Trim Command";
    CLASS     CONTAINED & SERVICE;
    HANDLING  READ & WRITE;
    TYPE      ENUMERATED (1)
    {
        { 0, "Idle" },
        { 1, "Zero Trim" }
    }
}
```

The `{ 1133, "kPa" }` codes mirror the standard FF units-code encoding used by the standard DD's unit enumerations. Verify values against the current standard units table before reuse.

#### Block Definition

```text
BLOCK pressure_tb
{
    LABEL           "Pressure Transducer Block";
    CHARACTERISTICS pressure_tb_characteristics;

    PARAMETERS
    {
        ST_REV,         st_rev;
        TAG_DESC,       tag_desc;
        STRATEGY,       strategy;
        ALERT_KEY,      alert_key;
        MODE_BLK,       mode_blk;
        BLOCK_ERR,      block_err;
        SENSOR_RANGE_HI, sensor_range_hi;   /* relative index 7 */
        PRESSURE_UNIT,  pressure_unit;      /* relative index 8 */
        DAMPING,        damping_s;          /* relative index 9 */
        TRIM_COMMAND,   trim_command;       /* relative index 10 */
    }

    METHOD_ITEMS      { zero_trim_method }
    MENU_ITEMS        { pressure_setup_menu }
}
```

The order above fixes each parameter's relative index. Reordering parameters in the DD without a matching firmware change produces a wrong mapping.

#### Conditional Attributes

DD attributes can depend on other variables, which keeps the host UI consistent with device state.

```text
VARIABLE manual_override_value
{
    LABEL     "Manual Override Value";
    CLASS     CONTAINED & OPERATE;
    HANDLING  READ & WRITE;
    TYPE      FLOAT;
    VALIDITY
    {
        IF (override_enable == 1)
        {
            TRUE;
        }
        ELSE
        {
            FALSE;
        }
    }
}
```

When `override_enable` is 0, a compliant host hides or disables `manual_override_value`.

#### A Menu

```text
MENU pressure_setup_menu
{
    LABEL "Pressure Setup";
    ITEMS
    {
        sensor_range_hi,
        pressure_unit,
        damping_s,
        zero_trim_method
    }
    STYLE WINDOW;
}
```

Standard DDs reserve a few root-menu names that hosts look for (for example menus for process variables, diagnostics, and device setup). Exact reserved names are defined by the DDL specification edition in use.

#### A Method

```text
METHOD zero_trim_method
{
    LABEL "Zero Trim";
    HELP  "Applies a zero-point trim. The sensor must be vented to atmosphere.";
    DEFINITION
    {
        ACKNOWLEDGE("Vent the sensor to atmosphere, then press OK.");

        put_unsigned_value("trim_command", 1);   /* Zero Trim */
        send_all_values();

        delayfor(5, "Allowing sensor to settle...");

        ACKNOWLEDGE("Zero trim complete.");
    }
}
```

**Note:** The builtin names and signatures (`ACKNOWLEDGE`, value getters/putters, delay and send routines) are provided by the host's built-in library. Argument forms differ between DD Services implementations and tokenizer versions, so verify them against the toolkit in use.

**Output**

A host with a compliant DD renders the transducer block roughly like this:

```text
Pressure Transducer Block
 └─ Pressure Setup
     ├─ Sensor Range High : 1000.000   (read-only)
     ├─ Pressure Unit     : kPa        (drop-down: kPa | bar | psi)
     ├─ Damping           : 0.00 s     (0 to 60)
     └─ [Zero Trim]       (method: guided wizard)
```

Without a matching DD, the same device typically appears only as a list of raw parameter names and values, with no labels, units, or guided procedures.

### DD Lifecycle

#### Authoring and Build Workflow

1. **Design the parameter set** so that DD items map one-to-one to firmware parameters.
2. **Write DDL source** and the dictionary files for supported languages.
3. **Preprocess** (resolve `#include` and macros) and **tokenize** to produce `.ffo` and `.sym`.
4. **Fix tokenizer diagnostics.** Missing dictionary strings, unresolved references, and duplicate identifiers are the usual errors.
5. **Validate** against a physical or simulated device using a host DD Services implementation.
6. **Register and release** through the FieldComm Group device registration process, which includes interoperability testing and DD submission.
7. **Distribute** the DD and CFF package alongside the product and through the public DD library.

#### Runtime Resolution Sequence

```mermaid
sequenceDiagram
    participant Dev as H1 Field Device
    participant Host as Host Application
    participant DDS as DD Services
    participant Lib as DD Library
    Host->>Dev: Read Resource Block MANUFAC_ID, DEV_TYPE, DEV_REV, DD_REV
    Dev-->>Host: Identity values
    Host->>DDS: Request DD for identity tuple
    DDS->>Lib: Locate .ffo and .sym
    alt Matching DD found
        Lib-->>DDS: Binary DD
        DDS-->>Host: Items, menus, methods, dictionary strings
        Host->>Dev: Read/write parameters by absolute index
    else No matching DD
        DDS-->>Host: DD not found
        Host->>Host: Fall back to generic parameter view
    end
```

### DD Services Responsibilities

A host's DD Services (DDS) layer typically provides the following:

- **Loading and caching** of binary DDs keyed by the identity tuple.
- **Item lookup** by symbol name or item ID, returning attributes such as label, type, and class.
- **Conditional evaluation** of `IF/SELECT` attributes using live or cached parameter values.
- **Dictionary resolution** for localized strings.
- **Method execution** through an embedded interpreter backed by the builtin library.
- **Dependency tracking** through `REFRESH`, `UNIT`, and `WRITE_AS_ONE` relationships, so that dependent values are re-read or written together.

### Comparison with Related Description Technologies

| Technology | Protocol Context | Purpose |
| --- | --- | --- |
| FF DD (DDL/EDDL) | FF H1 and HSE | Declarative device description plus methods, interpreted by host |
| HART DD | HART | Same EDDL family, with HART commands and parameters |
| PROFIBUS GSD + EDD | PROFIBUS DP/PA | GSD gives communication data and EDD gives device semantics |
| FDT/DTM | Multiple | Executable vendor-supplied device driver component |
| FDI Device Package (IEC 62769) | Multiple | Packages an EDD with optional user interface plug-ins; can wrap FF devices |

EDDL-based descriptions are declarative and host-interpreted, which makes them portable and safe to load. FDT/DTM is executable code, which allows richer UIs but ties the system to a specific platform.

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Resolution |
| --- | --- | --- |
| Device shows as "Unknown" or only raw indexes | No DD in library for the identity tuple | Install the correct DD package for the exact `DEV_REV` |
| Labels correct but values wrong or shifted | DD parameter order does not match firmware | Use the DD revision intended for the device's firmware, and fix the DD parameter list |
| Method fails or hangs | Builtin signature mismatch or device not in the required block mode | Check the DDS version and put the block in the required mode (for example Out of Service) first |
| Parameters missing in the menu | `VALIDITY` condition evaluates false, or menu omits the item | Check the conditional expression and menu definitions |
| Garbled or missing text | Dictionary entry or language file missing | Rebuild with complete dictionary files |
| Old behavior after DD update | Stale host DD cache | Clear or refresh the host DD cache and reload |
| Offline configuration fails | Missing or mismatched CFF | Provide the CFF that matches the same device revision |

**Note:** Behavior varies by host system and DD Services implementation.

### Hazardous Area Considerations

- The DD carries no safety certification or entity parameters. Intrinsic-safety data (for example $U_i$, $I_i$, $P_i$, $C_i$, $L_i$ or FISCO/FNICO compliance) is defined in the device's certificates and control drawings.
- Methods that write configuration (trims, range changes) can change process behavior. Design methods with acknowledgment prompts, mode checks, and clear help text.
- Keep the installed DD library under change control. A DD change can alter operator-visible limits, units, or procedures.

### Best Practices

- Reuse standard parameters and standard blocks wherever possible, and import the standard DD rather than redefining items.
- Keep DD revisions in lockstep with firmware changes, and increment `DEV_REV` whenever the parameter interface changes.
- Use `RESPONSE_CODES` so errors appear as readable text.
- Use `WRITE_AS_ONE` for interdependent parameters (for example scale ranges) to avoid inconsistent intermediate states.
- Declare `REFRESH` and `UNIT` relationships, so displayed values and units stay consistent.
- Test with more than one host product, since interpretation of optional constructs can differ.

**Conclusion**

FOUNDATION Fieldbus Device Descriptions separate device firmware from user-facing semantics. The device reports a four-value identity, the host selects a binary DD compiled by a tokenizer, and the DD defines every label, unit, menu, conditional rule, and method needed to configure and maintain the device. Correct DD selection, accurate parameter ordering, and disciplined revision management are what keep multi-vendor FF installations interoperable.

**Related Topics**

- FOUNDATION Fieldbus Capabilities Files (CFF)
- Resource Block, Transducer Block, and Function Block parameter structures
- EDDL (IEC 61804-3) and its relationship to HART and PROFIBUS EDD
- FDI (IEC 62769) device packages and user interface plug-ins
- FF device registration and interoperability testing
- DD Services (DDS) architecture and builtin libraries
- Device parameter access over H1 and HSE linking devices