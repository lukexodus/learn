## Electronic Device Description Language

Electronic Device Description Language (EDDL) is a text-based, standardized language for describing the digital interface of an intelligent field device. A device vendor writes an Electronic Device Description (EDD) file that tells a host system which parameters the device has, how they are labeled and validated, which communication commands read and write them, how they are grouped into menus, and which guided procedures (methods) are available. The host interprets the EDD, so the host does not need device-specific code.

EDDL is standardized as IEC 61804-3, which defines its syntax and semantics. IEC 61804-4 covers EDD interpretation. EDDL is used with HART, FOUNDATION Fieldbus, PROFIBUS, and PROFINET devices, and it forms the descriptive core of Field Device Integration (FDI) packages. Part numbers and edition years beyond these two should be checked against the current IEC catalog before citing them. [Unverified]

### Purpose and Problem Statement

Before EDDL, each fieldbus consortium and device vendor used its own configuration data format and tooling. A host that wanted to support 500 device types needed 500 sets of configuration logic or a proprietary adapter. EDDL reverses this: the host implements one interpreter once, and device vendors supply a description per device type.

| Need | How EDDL addresses it |
| --- | --- |
| Uniform parameter access across vendors | The same language constructs describe variables, units, ranges, and display formats |
| Protocol-independent engineering | The language separates device logic (variables, menus, methods) from the protocol commands used to reach it |
| Long device life cycle | A text-based description can be re-interpreted by new hosts without recompiling device code |
| Safe host operation | The host runs only interpreter-controlled constructs, not arbitrary vendor binaries |
| Multi-language support | Labels and help text are drawn from dictionaries |

**Key Points**

- EDDL is declarative with a limited procedural part (methods), and the host interprets it.
- One EDD describes one device type and revision. It is matched using manufacturer ID, device type, and device revision.
- EDDL does not define device behavior itself. It describes how a host should present and access the device's data.

### Historical Context

EDDL grew out of separate description languages used by different fieldbus organizations (the HART DDL, the FOUNDATION Fieldbus DDL, and the PROFIBUS EDD). Harmonization work led to a common language specification that became IEC 61804-3. Cooperation among the HART, FOUNDATION Fieldbus, and PROFIBUS/PROFINET organizations, and later OPC Foundation involvement, carried the language into FDI, where an EDD is combined with optional user-interface plug-ins and delivered as a package. HART Communication Foundation and Fieldbus Foundation later merged into FieldComm Group.

Related integration technologies:

- **FDT/DTM:** Field Device Tool and Device Type Manager, in which vendors ship executable DTM components that a Frame application hosts.
- **FDI:** Field Device Integration (IEC 62769), a package-based approach that combines an EDD with optional user-interface plug-ins and an OPC UA based information model.

### Architecture and Workflow

The EDD life cycle has four stages:

1. **Authoring:** The vendor writes the EDD source (often a `.ddl` file) plus references to dictionaries and standard definitions.
2. **Tokenizing / compiling:** A tokenizer or compiler checks syntax and produces a binary or tokenized file that hosts load efficiently.
3. **Distribution:** The binary EDD is published, typically through the registering organization's device description library or the vendor's site.
4. **Interpretation:** The host's EDD engine loads the file that matches the device identity and builds menus, parameter lists, and command sequences at run time.

Binary file extensions differ by protocol and tokenizer generation (for example `.fm6`, `.fm8`, and `.fma` for HART, and `.ffo` and `.sym` for FOUNDATION Fieldbus). Exact mappings vary by tooling version. [Unverified]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" role="img" aria-label="EDD life cycle from source to host interpretation to field device">
<rect x="0" y="0" width="780" height="430" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">EDD Life Cycle: Authoring, Tokenizing, Host Interpretation (svg_diagram)</text>
<rect x="20" y="46" width="190" height="60" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="2" />
<text x="115" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">EDD Source</text>
<text x="115" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Vendor-authored text (.ddl)</text>
<line x1="210" y1="76" x2="260" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="262" y="46" width="170" height="60" rx="8" fill="#ffe0cc" stroke="#c0581c" stroke-width="2" />
<text x="347" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tokenizer</text>
<text x="347" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Syntax check and compile</text>
<line x1="432" y1="76" x2="482" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="484" y="46" width="276" height="60" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="622" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Binary EDD + Dictionary</text>
<text x="622" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Published in a device description library</text>
<line x1="622" y1="106" x2="622" y2="152" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="20" y="154" width="740" height="176" rx="10" fill="#eef3ff" stroke="#2f5da8" stroke-width="2" />
<text x="390" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Host System (EDD Engine)</text>
<rect x="40" y="192" width="210" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="145" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">EDD Interpreter</text>
<text x="145" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Loads item definitions</text>
<rect x="285" y="192" width="210" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="390" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Menu and UI Renderer</text>
<text x="390" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Windows, pages, tables, charts</text>
<rect x="530" y="192" width="210" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="635" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Method Engine</text>
<text x="635" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Runs guided procedures</text>
<rect x="40" y="262" width="210" height="52" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="145" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Parameter Cache</text>
<text x="145" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Validation, units, relations</text>
<rect x="285" y="262" width="455" height="52" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="1.5" />
<text x="512" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Protocol Stack Driver</text>
<text x="512" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HART / FOUNDATION Fieldbus / PROFIBUS / PROFINET</text>
<line x1="390" y1="330" x2="390" y2="364" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="390" y1="364" x2="390" y2="332" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="20" y="368" width="740" height="44" rx="8" fill="#eeeeee" stroke="#777777" stroke-width="2" />
<text x="390" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Field Device (firmware parameters, commands, diagnostics)</text>
</svg>

```mermaid
flowchart LR
    A["EDD source (.ddl)"] --> B["Tokenizer / compiler"]
    B --> C["Binary EDD + dictionary"]
    C --> D["Device description library"]
    D --> E["Host loads EDD by manufacturer / type / revision"]
    E --> F["Menus, parameters, commands, methods available"]
    F --> G["Field device"]
```

### Device Identification and Matching

The host chooses the correct EDD by comparing the identity the device reports with the identity declared in the EDD.

| Identity element | Meaning |
| --- | --- |
| Manufacturer ID | Registered ID of the vendor |
| Device type | Vendor-assigned code for the product type |
| Device revision | Revision of the device's command and parameter set |
| DD (EDD) revision | Revision of the description for that device revision |

A device with a newer device revision than any installed EDD supports may still work through a generic or older description, but with reduced functionality. Behavior depends on the host.

### Language Model: Items and Attributes

An EDD is a collection of **items**. Each item has a type (such as VARIABLE or MENU) and attributes that describe it.

| Item type | Role |
| --- | --- |
| VARIABLE | A device parameter or value with type, label, range, units, and display rules |
| COMMAND | A communication transaction that reads or writes variables (request and reply layout) |
| MENU | A navigation or layout structure for presenting items |
| METHOD | A procedural routine (guided procedure) executed by the host |
| RECORD / ARRAY / COLLECTION / ITEM_ARRAY | Grouping and indexing of related items |
| BLOCK | A function block description (used mainly for fieldbus block models) |
| RESPONSE_CODES | Named lists of response codes and their meanings |
| REFRESH / UNIT / WRITE_AS_ONE | Relations expressing dependencies between items |
| GRID / CHART / GRAPH / IMAGE | Presentation items for tabular, trend, and graphical content |

#### Variable Types

| EDDL type | Typical use |
| --- | --- |
| INTEGER / UNSIGNED_INTEGER | Counters, indices, simple numeric settings (size in bytes given in the declaration) |
| FLOAT / DOUBLE | Process values, ranges, calibration constants |
| ENUMERATED | One value from a list, each with a label |
| BIT_ENUMERATED | Status or alarm bit fields with a label for each bit |
| ASCII / PACKED_ASCII / PASSWORD | Tags, descriptors, and secret strings |
| DATE_AND_TIME / TIME_VALUE / DURATION | Time-related values |
| BITSTRING / OCTET / INDEX | Raw data and item references |

Variable classes (such as CONTAINED, DIAGNOSTIC, ALARM, DYNAMIC, and DEVICE) tell the host how to treat the value, for example whether to poll it and where to list it. Handling attributes such as READ and WRITE control access.

### Example EDD Fragment

The listing below is **illustrative and simplified**. Exact attribute names, built-in functions, and required file headers vary by protocol profile and by language edition, and a real EDD must pass the tokenizer for the target profile.

```c
/* Illustrative EDD fragment: simplified for teaching purposes */

MANUFACTURER 0x0000, DEVICE_TYPE 0x01, DEVICE_REVISION 3, DD_REVISION 1

VARIABLE range_unit
{
    LABEL "Range Unit";
    CLASS CONTAINED;
    HANDLING READ & WRITE;
    TYPE ENUMERATED (1)
    {
        { 12, "kPa" },
        { 13, "bar" }
    }
}

VARIABLE lower_range_value
{
    LABEL "Lower Range Value";
    HELP "Process value assigned to 4 mA";
    CLASS CONTAINED;
    HANDLING READ & WRITE;
    TYPE FLOAT
    {
        DISPLAY_FORMAT "8.3f";
        EDIT_FORMAT "8.3f";
        MIN_VALUE 0.0;
        MAX_VALUE 1000.0;
    }
    DEFAULT_VALUE 0.0;
}

VARIABLE upper_range_value
{
    LABEL "Upper Range Value";
    HELP "Process value assigned to 20 mA";
    CLASS CONTAINED;
    HANDLING READ & WRITE;
    TYPE FLOAT
    {
        DISPLAY_FORMAT "8.3f";
        EDIT_FORMAT "8.3f";
        MIN_VALUE 0.0;
        MAX_VALUE 1000.0;
    }
    DEFAULT_VALUE 100.0;
}

UNIT range_unit_relation
{
    range_unit : lower_range_value, upper_range_value
}

WRITE_AS_ONE range_group
{
    range_unit, lower_range_value, upper_range_value
}

COMMAND read_range_values
{
    NUMBER 15;
    OPERATION READ;
    TRANSACTION
    {
        REQUEST { }
        REPLY { response_code, device_status, range_unit, upper_range_value, lower_range_value }
    }
}

COMMAND write_range_values
{
    NUMBER 35;
    OPERATION WRITE;
    TRANSACTION
    {
        REQUEST { range_unit, upper_range_value, lower_range_value }
        REPLY { response_code, device_status, range_unit, upper_range_value, lower_range_value }
    }
}

MENU configure_menu
{
    LABEL "Configure";
    ITEMS { range_unit, lower_range_value, upper_range_value }
}

MENU device_root_menu
{
    LABEL "Device";
    ITEMS { configure_menu }
}
```

**Output**

When a host loads this EDD, it can display a "Configure" page that lists the range unit and the two range values with their labels, units, and limits. It reads them with the read command and writes them in a single transaction using the write command, because the three variables are grouped in a WRITE_AS_ONE relation. If the user enters a value outside the declared limits, the host can reject it before any communication takes place.

### Conditionals, Relations, and Dependencies

Many attributes can be conditional, so one EDD can adapt to the device's current configuration:

```c
VARIABLE low_flow_cutoff
{
    LABEL "Low Flow Cutoff";
    CLASS CONTAINED;
    HANDLING READ & WRITE;
    TYPE FLOAT;
    VALIDITY IF (transfer_function == 1) { TRUE; } ELSE { FALSE; }
}
```

In this illustrative fragment, the variable is only shown or editable when a related variable (`transfer_function`) selects square-root characterization.

| Relation | Purpose |
| --- | --- |
| UNIT | Ties a unit variable to the values it describes, so changing the unit updates how values are displayed |
| REFRESH | Declares which variables must be re-read when another variable changes |
| WRITE_AS_ONE | Forces related variables to be written together in one operation |

These relations let the host keep its parameter cache consistent without vendor-specific code.

### Menus and User Interface Structure

EDDL menus describe structure, not pixels. The host decides the final look. Style attributes such as window, dialog, page, group, and table hint at the intended presentation. A menu can contain variables, methods, other menus, and layout elements such as separators.

Protocol profiles define reserved root menus that the host uses as entry points, for example a device root menu for online access, an offline root menu for configuration without a connection, and a diagnostic root menu. Exact names depend on the profile. [Unverified]

### Methods: Procedural Logic

Methods are C-like routines run by the host's method engine. They implement multistep procedures such as sensor trim, loop test, or device reset. A method can show messages, request user input, read and write variables, and send commands, using a limited set of built-in functions. Because the engine controls the available functions, a method cannot make arbitrary operating-system calls.

```c
/* Illustrative method: built-in names and signatures vary by EDDL edition and profile */
METHOD zero_trim
{
    LABEL "Zero Trim";
    CLASS INPUT;
    DEFINITION
    {
        int status;

        ACKNOWLEDGE("Set the control loop to manual and vent the sensor to atmosphere.");
        status = send_command(42);   /* Perform the zero trim command */
        if (status != 0)
        {
            ACKNOWLEDGE("Zero trim failed. Check the sensor and repeat the procedure.");
            abort();
        }
        ACKNOWLEDGE("Zero trim complete. Return the loop to automatic.");
    }
}
```

**Key Points**

- Methods are the right place for guided, safety-conscious procedures (warnings, confirmations, order of steps).
- Keep methods short, and make every path end in a clear success or failure message.
- Methods should read device state before acting and restore it where possible after an error.

### Scaling Example: 4–20 mA to Engineering Units

Many EDD methods and displays convert between the loop current and the process value. With lower range value $LRV$ and upper range value $URV$, a loop current $I$ in mA maps to the process value $PV$ by:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

For $LRV = 0$ kPa, $URV = 1000$ kPa, and $I = 12$ mA:

$$PV = 0 + \frac{12 - 4}{16}\,(1000 - 0) = 500\ \text{kPa}$$

The percent of range is $\frac{I - 4}{16} \times 100\% = 50\%$. The EDD does not need to perform this calculation for normal reads, because the device reports its own process value. It is useful in methods that verify loop calibration.

### Dictionaries and Localization

EDDL separates text from logic. Labels and help strings can be referenced by dictionary key so the same EDD supports several languages. Standard dictionaries hold commonly used terms (for example "Damping" or "Lower Range Value") so that labels are consistent across vendors. A vendor dictionary adds product-specific text.

### Imports and Reuse

An EDD can import definitions from other descriptions, such as a standard profile, and then redefine only what differs. This reduces duplication and keeps vendor files consistent with the protocol's standard parameters. The import statement identifies the source description by manufacturer, device type, and revision, and it can list the items to take over or redefine. Syntax details depend on the profile. [Unverified]

### Protocol Profiles

| Protocol | Typical EDD role |
| --- | --- |
| HART | Describes universal, common-practice, and device-specific commands and variables, with a command-oriented model |
| FOUNDATION Fieldbus | Describes blocks (resource, transducer, function) and their parameters, with block-structured access |
| PROFIBUS (including PA) | Describes parameters of slots and blocks accessed through acyclic services |
| PROFINET | Describes device parameters reached through acyclic record data services |

EDD content for each protocol follows that protocol's profile and registration rules.

### Relationship to FDT/DTM and FDI

| Aspect | EDD-based approach | FDT/DTM approach | FDI |
| --- | --- | --- | --- |
| Device knowledge | Text description interpreted by the host | Executable component supplied by the vendor | EDD, plus optional user-interface plug-ins and attachments, in a package |
| UI flexibility | Constrained to what the language expresses | Very high | EDD-based UI, extendable by plug-ins |
| Host burden | Host implements an interpreter | Host implements a Frame application | Host implements an FDI host and an information model |
| Typical benefit | Uniformity, simple deployment, lower risk from vendor code | Rich vendor-specific tools | Combines both styles |

### Test and Certification Workflow

1. Write the EDD against the target protocol profile.
2. Run the tokenizer and fix all errors and warnings.
3. Use a checking tool (for example a vendor-neutral EDD checker offered by the relevant organization, where available) to validate conformance. [Unverified: availability and names of tools vary by protocol]
4. Test against a real device or a simulator, in at least one host that supports the protocol.
5. Register the EDD with the protocol organization and publish it in its library as that organization requires.
6. Version control the source, and track the matching device firmware revisions.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Host shows a generic menu instead of the full device menu | No EDD for this device revision installed | Install the matching EDD, or update the library |
| Tokenizer reports unresolved identifier | Misspelled item name or missing import | Check names, includes, and imports |
| Value shows wrong units | UNIT relation missing or points to the wrong variable | Review the UNIT relation |
| Edited values revert after write | Variables not written as a group, or the device rejects the transaction | Add WRITE_AS_ONE, and check the response codes |
| Stale values after a change | Missing REFRESH relation | Add a REFRESH relation for the dependent variables |
| Method hangs or loops | Missing exit conditions | Add timeouts and error branches |
| Text appears in the wrong language | Dictionary entry missing | Add the string to the dictionary for that language |

Behavior can vary between host implementations and EDDL editions.

### Best Practices for Authoring

- Follow the standard profile for the protocol, and reuse its standard variables and menus wherever possible.
- Use clear, consistent labels and write helpful help text that includes units and limits.
- Declare realistic minimum and maximum values so hosts can validate before writing.
- Group related parameters with WRITE_AS_ONE to avoid inconsistent intermediate states.
- Use REFRESH and UNIT relations to keep displayed values current.
- Provide warnings and confirmations in methods that change process behavior.
- Keep one EDD per device revision, and document what changed between revisions.
- Test with more than one host before release.

**Conclusion**

Electronic Device Description Language lets device vendors describe their devices once, in a standardized, host-independent form that engineering and asset-management systems interpret at run time. Its core ideas are items (variables, commands, menus, methods), relations that keep data consistent, dictionaries for localization, and protocol profiles that tie the description to HART, FOUNDATION Fieldbus, PROFIBUS, and PROFINET. EDDL's declarative and controlled nature makes it a dependable basis for device integration, and its use as the descriptive core of FDI keeps it relevant for modern, package-based and OPC UA based integration.

**Related Topics**

- IEC 61804-3 syntax and semantics, and EDD interpretation rules
- HART command structure and device description libraries
- FOUNDATION Fieldbus block model and DD files
- PROFIBUS GSD files compared with EDD files
- PROFINET GSDML and acyclic parameter access
- Field Device Integration (FDI) packages, UI plug-ins, and OPC UA information models
- FDT/DTM technology compared with EDD-based integration
- EDD authoring tools, tokenizers, and conformance testing
- Handheld communicators and asset-management hosts that interpret EDDs
- Device lifecycle management and firmware-to-EDD version control