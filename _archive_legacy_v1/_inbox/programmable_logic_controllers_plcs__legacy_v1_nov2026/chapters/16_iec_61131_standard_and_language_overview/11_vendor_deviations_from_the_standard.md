## Vendor Deviations from the Standard


### Purpose and Scope

IEC 61131-3 defines a common set of PLC programming languages, data types, program organization units (POUs), and standard function blocks. In practice, no two vendors implement it identically. Some implement only part of it, some rename or restructure parts of it, and most add their own extensions. Even where a feature is implemented, behavior in areas the standard leaves open can differ between platforms.

These differences are called **vendor deviations**. They determine how portable code is, how reusable libraries are, how hard migrations are, and how much a "compliant with IEC 61131-3" label actually promises.

This reference covers:

- How the standard's compliance model permits partial implementation and extension
- A taxonomy of deviation types
- Deviation areas in detail: language set, POU model, addressing, data types, standard blocks, execution model, numeric behavior, syntax, ladder, SFC, extensions, and tooling
- Vendor profiles with verification cautions
- How to read an implementer's compliance statement
- Worked examples, including a portability probe program and a portability risk score
- Mitigation strategies, a deviation register, pitfalls, and a checklist

### Why Deviations Exist

#### The Compliance Model

The standard does not require full implementation. Its compliance section lets a system claim compliance wholly or partially, and tables or characteristics that are not implemented can be omitted from the supplier's statement. A compliance statement must accompany the system documentation or be produced by the system itself, and it takes the form of a declaration followed by compliance tables for the supported language features. The current edition keeps this structure, with a compliance clause containing feature tables and an implementer's compliance statement. [## SIEMENS +2](https://cache.industry.siemens.com/dl/files/748/109476748/att_845621/v1/IEC_61131_compliance_en_US.pdf)

Three more rules shape what a conforming system may do:

- A standardized system may not include a substitute or additional language element to attain a standardized characteristic. In other words, extensions are allowed, but they must not replace a standard feature that the system claims to support. [siemens](https://cache.industry.siemens.com/dl/files/932/8790932/att_82258/v1/norm_tbl.pdf)
- The implementer must specify all implementation-dependent parameters and report the user errors listed in the standard's annexes. Older editions placed these in annexes D and E. The annex numbering and content may differ in newer editions. [siemens](https://support.industry.siemens.com/cs/attachments/43208859/IEC_61131_compliance.pdf)
- A program that depends only on standard features should give the same results on every conforming system, except where it depends on timing behavior, implementation-dependent properties, or error-handling procedures. [siemens](https://www.automation.siemens.com/sce-static/learning-training-documents/classic/appendix/ii-iec61131-en.doc)

The third clause is the key to understanding deviations. The standard intentionally leaves some behavior open, so two fully compliant systems can still behave differently.

#### Practical Drivers

| Driver | Effect |
| --- | --- |
| Legacy architecture | Vendors built controllers and tools before the standard existed and preserved their programming models for existing customers |
| Hardware specifics | Memory layout, I/O models, and real-time kernels shape what is practical to implement |
| Market differentiation | Proprietary instructions, libraries, and workflows create product identity |
| Customer demand | Users ask for features the standard lacks, such as pointers, C integration, or richer string handling |
| Edition drift | Vendors implement different editions or subsets, and the standard itself evolves |
| Cost and effort | Full conformance across every language and table is expensive, so vendors prioritize |
| Safety certification | Certified platforms often restrict languages and constructs |

#### Edition Drift

Standard editions change over time, and vendors adopt changes at different speeds. One industry specification, for example, refers to the second edition together with a subset of the third. The 2025 edition adds UTF-8 string support and has an Annex B that lists features added, removed, or deprecated compared with the 2013 edition. Instruction List, deprecated in the third edition, no longer appears in the current suite, so a vendor can offer it or a similar mnemonic language as a legacy feature without it being part of the current standard. A claim of conformance is only meaningful when tied to a specific edition and product version. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30000/full)[iteh](https://standards.iteh.ai/catalog/standards/iec/6f671165-562c-4943-bdc7-92b9acf0c495/iec-61131-3-2025)

### Taxonomy of Deviations

| Type | Description | Example pattern |
| --- | --- | --- |
| **Omission** | A standard feature is not implemented | A language, a data type, or a standard function is absent |
| **Substitution** | A similar capability exists under a different name or syntax | Timers invoked through a vendor instruction and structure, not the standard block call |
| **Extension** | A feature beyond the standard is added | Pointers, attributes, vendor instructions, inline C |
| **Restriction** | A feature is implemented with narrower rules | Limits on nesting, array dimensions, or data type use |
| **Semantic variation** | The same syntax can behave differently where the standard leaves behavior open | Rounding on conversion, overflow handling, scan and task scheduling |
| **Structural difference** | The project or program organization differs | Tag-based namespace, block and data-block model, vendor-specific task hierarchy |
| **Tooling difference** | The engineering software changes what is possible | Import and export formats, editor limits, license editions |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 380" width="660" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="660" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">Standard Versus Vendor Implementation (svg_diagram)</text>
<ellipse cx="250" cy="195" rx="190" ry="115" fill="#e8f0fe" fill-opacity="0.8" stroke="#222" stroke-width="2" />
<ellipse cx="410" cy="195" rx="190" ry="115" fill="#fff4d6" fill-opacity="0.8" stroke="#222" stroke-width="2" />
<text x="150" y="70" text-anchor="middle" font-weight="bold" fill="#222">IEC 61131-3</text>
<text x="150" y="88" text-anchor="middle" fill="#222">feature set</text>
<text x="510" y="70" text-anchor="middle" font-weight="bold" fill="#222">Vendor</text>
<text x="510" y="88" text-anchor="middle" fill="#222">implementation</text>
<text x="150" y="190" text-anchor="middle" fill="#222">Not implemented</text>
<text x="150" y="210" text-anchor="middle" fill="#222">(omissions)</text>
<text x="330" y="180" text-anchor="middle" font-weight="bold" fill="#222">Compliant subset</text>
<text x="330" y="200" text-anchor="middle" fill="#222">(portable core)</text>
<text x="330" y="225" text-anchor="middle" font-size="12" fill="#444">plus open-behavior areas</text>
<text x="330" y="241" text-anchor="middle" font-size="12" fill="#444">that still differ</text>
<text x="515" y="190" text-anchor="middle" fill="#222">Extensions</text>
<text x="515" y="210" text-anchor="middle" fill="#222">(vendor-specific)</text>
<text x="20" y="362" font-size="12" fill="#444">Portability is limited to the overlap, and only where behavior is fully specified.</text>
</svg>

### Deviation Areas in Detail

#### Language Set and Naming

| Aspect | Common deviation |
| --- | --- |
| Available languages | Not every platform offers LD, FBD, ST, SFC, and a text mnemonic language. Many omit some. |
| Naming | A vendor may name a language differently from the standard. For example, a compliance statement can map a vendor's structured text dialect to the standard's ST and a vendor's sequential language to the standard's SFC. One published statement maps SCL to ST and S7-GRAPH to SFC. |
| Mnemonic languages | A vendor's statement-list language may claim to correspond to the standard's instruction list while noting essential differences in its operations. |
| Vendor-only languages | Continuous function chart editors and other graphical languages exist on some platforms without being part of the standard. |
| Instruction List | Deprecated in the third edition and absent from the current suite. Treat any remaining IL or mnemonic language as a legacy and vendor-specific feature. [siemens](https://cache.industry.siemens.com/dl/files/748/109476748/att_845621/v1/IEC_61131_compliance_en_US.pdf)[siemens](https://www.automation.siemens.com/sce-static/learning-training-documents/classic/appendix/ii-iec61131-en.doc) |

A language with a matching name is not necessarily equivalent. The only reliable evidence is the compliance statement and the manual.

#### Program Organization Model

The standard defines three POU types: **Programs**, **Function Blocks**, and **Functions**. A Function Block is a POU with internal state, instantiated by declaring a variable of the block's type. A Function is stateless and returns a value. Programs are assigned to tasks in a resource.

Platforms often use a different structure:

| Platform pattern | Structure |
| --- | --- |
| Standard IEC model | Configuration, resource, tasks, programs, function blocks, functions |
| Tag-based task hierarchy | Controller contains tasks, tasks contain programs, programs contain routines and local tags. One vendor's compliance document notes that the number of such components is implementation dependent, and that its controllers provide multiple tasks, each containing multiple programs and an unlimited number of functions or routines. |
| Block and data-block model | Organization blocks, functions, function blocks, and data blocks. A function block instance can be stored as an instance data block, either its own or one nested inside a calling block. |
| Add-on instruction model | A user-defined instruction, often called an add-on instruction (AOI), plays the role of a user function block, with its own parameter and local-tag conventions. Behavior can differ from a standard function block in details such as how parameters are passed and how local state is stored. [Unverified] [scribd](https://www.scribd.com/document/544621607/1756-Controllers-IEC-en-p) |

Consequences for portability:

- A function block library written to the standard may need restructuring, not just translation, to fit a different organization model.
- Concepts such as "program" and "routine" are not interchangeable between platforms.
- Task configuration (priority, period, event triggers) is defined per platform and rarely maps one to one.

#### Variables, Addressing, and Scope

The standard supports symbolic variables and optional direct representation (`%I`, `%Q`, `%M` addresses, with location prefixes), and allows `AT` locating of variables.

| Pattern | Examples |
| --- | --- |
| Fully symbolic | Variables are named and the tool allocates memory |
| Standard direct addressing | `%IX0.0`, `%QW2`, `%MD10` |
| Vendor device addressing | Letter-and-number device names such as `X0`, `Y0`, `M0`, `D0` on some platforms |
| Tag-based namespace | Variables are named tags scoped to the controller or a program, with I/O exposed as module tags |
| Optimized access | Memory layout is managed by the tool, and absolute offsets are intentionally hidden |

Typical deviations:

- Scope keywords and rules for global, external, and retained variables vary.
- Initialization may be done in the declaration, through a tag definition, or through an import, as one compliance document notes for its initialization features.
- Retentive behavior depends on both the declaration qualifier and platform configuration.
- Name lengths, allowed characters, and reserved words vary.

#### Data Types

| Area | Typical variation |
| --- | --- |
| Integer widths | Some platforms offer all signed and unsigned widths. Others offer a subset. [Unverified] for specific products |
| Unsigned types | Not always available for general variables |
| Bit-string types | `BYTE`, `WORD`, `DWORD`, `LWORD` support varies |
| Floating point | `REAL` is common, `LREAL` availability varies |
| Time types | `TIME`, `LTIME`, `DATE`, `TOD`, `DT` may be replaced by millisecond integers or by vendor structures |
| Strings | Maximum length, default length, storage layout, and `WSTRING` and `CHAR` support differ. Edition 4 adds UTF-8 string support, so older tools will not have it. |
| Derived types | Limits on nesting of structures and arrays, array dimensions, subrange types, and enumeration scoping |
| Generic types | Support for `ANY` and its derived types in functions varies |
| References and pointers | Defined in the third edition as references. Pointers are a common vendor extension with different syntax [iteh](https://standards.iteh.ai/catalog/standards/iec/6f671165-562c-4943-bdc7-92b9acf0c495/iec-61131-3-2025) |

Reading data type tables in each platform's manual is essential before porting. Silent size differences cause problems when data is exchanged with other devices or stored in files.

#### Standard Function Block and Function Differences

The standard defines interfaces for timers, counters, bistables, and edge detectors, as well as function libraries for conversion, math, strings, and time. Differences appear in:

| Item | Variation |
| --- | --- |
| Call syntax | In one platform's structured text, the instruction name is the outer token and the instance is passed as its first argument, unlike the bare instance call or the named-parameter call used elsewhere. |
| Parameter names | `PT`, `ET`, `Q`, and `IN` may be replaced by vendor member names (for example `PRE`, `ACC`, `DN`, `EN`) |
| Time representation | A `TIME` value in the standard may be a millisecond count in a vendor structure |
| Typed variants | Third-edition typed variants (for example, versions for different integer or time types) are not available everywhere |
| Counter semantics | Edge handling, reset priority, and limit behavior may differ in detail |
| String function indexing | Position conventions and out-of-range handling vary |
| Date and time functions | Names and supported conversions vary |
| Library completeness | The standard function set may be implemented in part [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/structured-text-programming-iec-61131-3-platform-guide) |

**Example**

The same on-delay logic across three styles. The first is the standard form. The other two are illustrative of vendor styles, and exact member names and syntax must be checked against the target platform's documentation. [Unverified]

Standard form:

```iecst
StartDelay(IN := Latched, PT := T#3s);
Motor_Run := StartDelay.Q;
```

Instruction-and-structure style with millisecond presets (illustrative):

```iecst
StartDelay.PRE         := 3000;        // preset in milliseconds
StartDelay.TimerEnable := Latched;
TONR(StartDelay);                      // instruction name outside, instance as argument
Motor_Run := StartDelay.DN;
```

Instance-data-block style (illustrative):

```iecst
"StartDelay_DB"(IN := #Latched, PT := T#3s);
#Motor_Run := "StartDelay_DB".Q;
```

**Output**

| Aspect | Standard form | Structure style | Data-block style |
| --- | --- | --- | --- |
| Instance storage | Local variable of the block type | Tag of a timer structure type | Instance data block |
| Preset type | `TIME` | Integer milliseconds | `TIME` |
| Done signal | `Q` | `DN` | `Q` |
| Call form | Instance call | Instruction call with instance argument | Instance call with data block name |
| Portability impact | Reference | Needs adapter or wrapper | Needs adapter or naming changes |

#### Execution Model and Scheduling

The standard describes tasks, programs, and a cyclic or event-driven execution concept, but leaves much to the implementer, such as scan details and scheduling.

| Item | Deviation |
| --- | --- |
| Task types and priorities | Names, counts, ranges, and preemption rules differ |
| Execution order | Order of programs within a task and of networks within a POU may be fixed by rule, user-configurable, or data-flow-based |
| I/O update | Input and output images may be updated before and after each task, or be accessible directly with immediate instructions |
| Watchdog and fault handling | Reaction to scan overrun, runtime errors, and out-of-range values differs |
| Power-up behavior | Cold and warm start rules, initial values, and retained data handling vary |
| SFC evaluation | How many transitions fire per evaluation and when actions run can differ |
| Function block call-time behavior | Whether outputs are visible in the same scan after a call depends on the platform's rules |

Timing-dependent code is exactly the area that the standard says may not be portable.

#### Numeric and Error Semantics

The standard leaves some run-time behavior implementation dependent, and requires that implementers document it. Common examples:

| Operation | Where behavior can differ |
| --- | --- |
| Integer overflow | Wrap-around, saturation, or a runtime error |
| Integer division by zero | CPU fault or an error flag |
| Real division by zero | Infinity, `NaN`, or a fault |
| Real-to-integer conversion | Rounding mode (ties to even, away from zero, or truncation) and out-of-range results |
| Array index out of range | Fault, wrap, or memory access with no check |
| String overflow | Truncation, error, or corruption |
| Comparison of `REAL` values | Exact equality depends on representation and optimizer behavior |
| Evaluation order and short-circuiting | Whether both operands of `AND` and `OR` are always evaluated |

[Inference] Because evaluation of operands in Boolean expressions can differ (full or short-circuit), code that relies on a side effect in the second operand is not portable.

#### Syntax and Lexical Details

| Item | Variation |
| --- | --- |
| Comments | Some platforms support single-line and block comment forms beyond the standard parenthesis-asterisk form, and document them as extensions. |
| Special characters | A platform can assign its own meaning to characters such as the number sign, for example to designate immediate values. |
| Case and naming rules | Case sensitivity of identifiers, reserved words, and allowed characters |
| Quoting | Quotes around global names, prefixes on local names, or both. Some structured text dialects use a prefix for local variables and quotes for global tags [Unverified] |
| Enumeration qualification | Bare value names versus type-qualified names |
| Statement terminators | Semicolon rules after `END_IF` and similar keywords |
| Output assignment in calls | Whether the `=>` operator is supported in call syntax |
| Pragmas and attributes | Syntax and meaning are almost entirely vendor-specific |
| Literals | Typed literals, based numbers, and time literal forms may be partly supported [scribd](https://www.scribd.com/document/544621607/1756-Controllers-IEC-en-p)[scribd](https://www.scribd.com/document/544621607/1756-Controllers-IEC-en-p) |

#### Ladder Diagram

The standard defines a relay-ladder representation with contacts, coils, and function and function block elements. Platforms vary in:

- **Instruction names and symbols.** One vendor family uses descriptive three-letter mnemonics for contacts and coils, which differ from the standard's symbols. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/iec-61131-3-ladder-logic-variations-across-major-plc-manufacturers)
- **Rung semantics.** How branches, parallel outputs, and multiple outputs per rung are allowed and evaluated.
- **Coil types.** Latch, unlatch, and one-shot instructions can replace the standard's set and reset coil forms and edge contacts.
- **Function and block placement.** Whether functions with `EN` and `ENO` can be placed in a rung, or whether proprietary instructions take their place.
- **Evaluation order.** Rung order, scan order within a rung, and when outputs take effect.

Ladder logic that uses only basic contacts and coils generally ports well. Logic that uses timers, counters, one-shots, and platform instructions needs conversion.

#### Sequential Function Chart

| Item | Variation |
| --- | --- |
| Availability | Some platforms provide no SFC editor. |
| Equivalent language | A vendor's sequence language may map to SFC only in part |
| Qualifiers | The standard's action qualifiers (such as `N`, `S`, `R`, `L`, `D`, `P`) may be only partly supported |
| Step flags | Names and syntax for step active flags and elapsed times differ |
| Branch rules | Priority of selection branches and handling of simultaneous branches vary |
| Action and transition bodies | Allowed languages for bodies differ |
| Macro steps | Rarely supported |

#### Extensions

| Extension | Notes |
| --- | --- |
| Object-oriented features | The third edition added classes and extended function blocks, and platforms differ in methods, interfaces, properties, and inheritance support |
| Pointers and references | Common extension with platform-specific syntax and memory safety rules |
| Attributes and pragmas | Control compiler and tool behavior |
| Inline code or foreign language calls | Calls to C or other languages in some environments |
| Vendor instruction libraries | Motion, communication, diagnostics, and file handling |
| Language mixing | Embedding one language inside another, such as text in a graphical network |
| Online change features | Download-while-running behavior |

Extensions are legitimate, but they are the main source of vendor lock-in.

#### Libraries and Specifications

Specifications from independent bodies, such as those published for motion control or OPC UA client function blocks, have their own compliance statements and can be only partly implemented. For example, a published compliance statement for an OPC UA client library consists of supported data types and supported function blocks with their applicable inputs and outputs. A library's claim to follow a specification still needs checking against the vendor's compliance list. [opcfoundation](https://reference.opcfoundation.org/PLCopen-CFB/v102/docs/Annex%C2%A0A)

#### Tooling and Licensing

- **Project format and import and export.** XML-based exchange is supported in part, and layout, comments, and vendor-specific elements may not round-trip. [Unverified] Support varies by product and version.
- **Edition-dependent features.** Some language editors or features can depend on the engineering software edition or license. [Unverified] for specific products and versions.
- **Debugging.** Online monitoring, forcing, breakpoints, and simulation vary.
- **Static analysis.** Compiler warnings, checks, and rule sets differ.
- **Version control friendliness.** Text-based sources diff well, while binary or complex project files do not.

#### Safety Platforms

Safety controllers commonly restrict the language set and permitted constructs to a certified subset, and require certified blocks. [Unverified] Specific restrictions depend on the product and its safety manual. A language or block that works on a standard controller from the same vendor may not be allowed in a safety program.

### Vendor Profiles

These notes are condensed and indicative. Products, versions, and editions change, so verify each point against the current manual and the vendor's compliance statement.

| Platform family | Notable characteristics |
| --- | --- |
| Rockwell Studio 5000 (Logix) | Tag-based namespace with a task, program, and routine hierarchy. Ladder uses its own instruction mnemonics. Structured text, function block diagram, and sequential function chart are available, with ST using instruction-style calls for timers and counters. Add-on instructions serve as user-defined blocks. The vendor publishes an IEC compliance document listing features with implementation notes. No instruction list. |
| Siemens TIA Portal | Block model with organization blocks, functions, function blocks, and data blocks. Structured text is provided as SCL. A published compliance statement maps SCL to ST and S7-GRAPH to SFC. Instruction timers and counters are typically instantiated in data blocks. A legacy statement-list language exists on some platforms. |
| CODESYS and derivatives | Broad coverage of the IEC languages plus object orientation, pointers, and a continuous function chart editor. Many controller brands share the runtime, but device descriptions, libraries, and licensed features differ between brands. |
| Beckhoff TwinCAT 3 | Extensive IEC coverage with object orientation and further extensions, integrated with a real-time runtime and its own libraries. [Unverified] for specific features |
| B&R Automation Studio | IEC languages together with other languages and extensive vendor libraries. [Unverified] for dialect specifics |
| Mitsubishi MELSEC tools | Device-based addressing alongside labels, vendor instruction sets, and IEC-style languages in newer tools. [Unverified] |
| Omron Sysmac Studio and legacy tools | An IEC-style variable model on newer controllers, and a mnemonic-oriented legacy environment on older ones. [Unverified] |
| Schneider Electric tools | Some environments use percent-style direct addresses with IEC languages, and others are based on a shared runtime. [Unverified] |
| Independent IEC tools | Some publish detailed feature tables. For example, one vendor's compliance page marks each feature as supported or not and notes where and how far it deviates from the standard. [Professional Documents +2](https://www.scribd.com/document/544621607/1756-Controllers-IEC-en-p) |

[Inference] Because the standard permits partial compliance and extensions, essentially every commercial implementation is a subset plus extensions, and the size of each part varies by product.

### Reading an Implementer's Compliance Statement

A statement is the primary document for evaluating a platform. A typical statement has:

1. **A declaration** that the product complies with the standard for the listed language features. The standard prescribes the wording of this declaration. [siemens](https://support.industry.siemens.com/cs/attachments/43208859/IEC_61131_compliance.pdf)
2. **Feature tables** that follow the standard's table and feature numbering, for example for the character set, identifiers, comments, literals, data types, variable declarations, initialization, calls, and each language's elements.
3. **A column** that shows whether the feature is implemented compliantly in each language the product offers.
4. **Implementer's notes** that describe extensions, restrictions, and implementation-dependent parameter values.
5. **Identification** of the implementer, product, version, and date. A published example identifies the product, the implementer, and a date. [siemens](https://cache.industry.siemens.com/dl/files/748/109476748/att_845621/v1/IEC_61131_compliance_en_US.pdf)

How to use it:

| Step | Action |
| --- | --- |
| 1 | Confirm the **edition** of the standard the statement refers to |
| 2 | Confirm the **product version** and date, and check whether your installed version matches |
| 3 | For each feature your code uses, locate the table entry and note any restriction |
| 4 | Read the **implementation-dependent parameters** (sizes, ranges, limits) and error handling notes |
| 5 | Treat absent entries as **not implemented**, not as unknown |
| 6 | Record all findings in a deviation register |

Limits of statements:

- They describe language features, not every library, instruction, or hardware behavior.
- They may be out of date relative to the current software version.
- They do not guarantee identical run-time behavior, since the standard allows implementation-dependent behavior.

### Worked Example: Portability Probe Program

A **probe** is a small test program that reveals implementation-dependent behavior on a target platform. Run it on a simulator or a non-production controller. Some probes can fault a CPU on certain platforms, so risky ones are listed separately and should never be run on production equipment.

**Example**

Safe probes (no runtime fault is expected on conforming systems):

```iecst
PROGRAM Probe
VAR
    r1, r2, r3 : REAL;
    i1, i2, i3 : INT;
    s          : SINT := 127;
    inc        : SINT := 1;
    sOut       : SINT;
    d          : DINT := 7;
    two        : DINT := 2;
    q          : DINT;
    t          : TIME := T#1500ms;
    tMs        : DINT;
    done       : BOOL;
END_VAR

// Probe 1: real-to-integer rounding mode
r1 := 2.5;  r2 := 3.5;  r3 := -2.5;
i1 := REAL_TO_INT(r1);
i2 := REAL_TO_INT(r2);
i3 := REAL_TO_INT(r3);

// Probe 2: integer division truncation
q := d / two;                 // 7 / 2

// Probe 3: time to integer conversion (units of the result)
tMs := TIME_TO_DINT(t);

// Probe 4: small-integer overflow (may be flagged by a compiler or the runtime)
sOut := s + inc;

done := TRUE;
END_PROGRAM
```

Risky probes (never run on a production controller, because they can fault the CPU or corrupt memory on some platforms):

- Division of an integer by zero
- Access to an array element beyond its declared bounds
- Writing a string longer than its declared length

**Output**

The table shows the pattern of possible outcomes, not any specific vendor's result.

| Probe | Possible outcome A | Possible outcome B | Possible outcome C |
| --- | --- | --- | --- |
| `REAL_TO_INT(2.5)`, `(3.5)`, `(-2.5)` | 2, 4, -2 (ties to even) | 3, 4, -3 (ties away from zero) | 2, 3, -2 (truncation) |
| `7 / 2` as integers | 3 | 3 | 3 |
| `TIME_TO_DINT(T#1500ms)` | 1500 (milliseconds) | 1500 | Platform-specific unit |
| `SINT 127 + 1` | -128 (wrap) | 127 (saturate) | Runtime error or compile warning |

Record every outcome in the deviation register. If two target platforms disagree on any probe, code that depends on that behavior needs an explicit portable replacement, such as an explicit rounding function written in standard arithmetic.

### Worked Example: Portability Risk Score

A simple weighted score helps prioritize effort before a port. For each feature area $i$, assign a weight $w_i$ for how heavily the code uses it, and a deviation severity $d_i$ from 0 (identical) to 3 (absent or fundamentally different).

$$R = \frac{\sum_{i=1}^{n} w_i\, d_i}{d_{max}\sum_{i=1}^{n} w_i}, \qquad 0 \leq R \leq 1$$

Here $d_{max} = 3$. Scores are subjective judgments and not measurements.

**Example**

| Feature area | Weight $w_i$ | Severity $d_i$ | $w_i d_i$ |
| --- | --- | --- | --- |
| Timer and counter calls | 3 | 2 | 6 |
| String handling | 2 | 3 | 6 |
| Data types and sizes | 3 | 1 | 3 |
| Addressing and tags | 4 | 2 | 8 |
| Object-oriented features | 1 | 3 | 3 |
| **Total** | 13 |  | 26 |

**Output**

$$R = \frac{26}{3 \cdot 13} = \frac{26}{39} \approx 0.67$$

A score of about 0.67 indicates substantial rework, concentrated in addressing, strings, and timers. Reducing those areas through wrappers and portable constructs lowers the score before any translation work begins.

### Mitigation Strategies

#### Decision Flow for Assessing Portability

```mermaid
flowchart TD
    A["Inventory language features, data types, library calls, and addressing in the code"] --> B["Collect compliance statements and manuals for each target platform"]
    B --> C{"Feature present on all targets with identical documented behavior?"}
    C -- "Yes" --> D["Mark as portable core"]
    C -- "No" --> E{"Feature exists with different syntax or naming?"}
    E -- "Yes" --> F["Wrap behind an abstraction: own function or function block"]
    E -- "No" --> G{"Feature missing on a target?"}
    G -- "Yes" --> H["Re-implement with portable constructs or restrict to one platform"]
    G -- "No" --> I["Behavior differs: add probe test and document the difference"]
    D --> J["Record in deviation register"]
    F --> J
    H --> J
    I --> J
    J --> K["Run equivalence tests on each target or simulator"]
```

#### Practical Techniques

1. **Define a portable subset.** Choose a profile of the language that all target platforms support with identical documented behavior. Treat anything outside it as an exception.
2. **Use abstraction layers.** Wrap platform-specific timers, counters, communication, and I/O behind your own function blocks with a fixed interface, and implement each wrapper once per platform.
3. **Isolate hardware access.** Keep direct addresses and device-specific calls in a single adapter layer.
4. **Prefer structured text for portable logic,** since textual code in a standard-style language generally ports with fewer edits than graphical code. [Inference] This depends on the dialects involved.
5. **Avoid undefined behavior.** Do not rely on overflow, rounding, short-circuit evaluation, string overflow, or out-of-range access.
6. **Use explicit conversions and tolerances** instead of relying on implicit behavior.
7. **Restrict extensions.** Allow pointers, attributes, and vendor instructions only inside designated modules.
8. **Use independent specifications carefully.** Libraries that follow published specifications reduce risk, but still verify the vendor's compliance list.
9. **Test on every target.** Use simulators where possible, and automated test benches with recorded inputs.
10. **Control editions and versions.** Pin the engineering software version and record which standard edition each product claims.
11. **Use exchange formats cautiously.** XML-based exchange helps with libraries, but verify round trips.
12. **Document everything** in a deviation register.

#### Portable Wrapper Pattern

An interface that every platform's implementation must honor:

```iecst
FUNCTION_BLOCK FB_OnDelay
VAR_INPUT
    In     : BOOL;
    Preset : DINT;      // preset in milliseconds, same unit on every platform
END_VAR
VAR_OUTPUT
    Q      : BOOL;
    Elapsed: DINT;      // elapsed time in milliseconds
END_VAR
VAR
    T      : TON;       // platform-specific body lives only in this block
END_VAR

T(IN := In, PT := DINT_TO_TIME(Preset));
Q       := T.Q;
Elapsed := TIME_TO_DINT(T.ET);
END_FUNCTION_BLOCK
```

On a platform where timers use a different call style, the body of this one block changes, for example by driving a timer structure and its done bit. Everything that calls `FB_OnDelay` stays identical. Verify the conversion function names on each platform, since they vary.

**Interface contract for wrapper blocks**

| Rule | Reason |
| --- | --- |
| Fixed units (milliseconds, engineering units) | Avoids hidden type and unit differences |
| Fixed parameter names and types | Callers do not change |
| Same handshake semantics on every platform | Behavior is predictable |
| Documented error behavior | Replaces implementation-dependent defaults |
| Unit tests that run on every platform | Detect drift between implementations |

### Deviation Register Template

| ID | Area | Standard feature | Platform A behavior | Platform B behavior | Impact | Mitigation | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D-001 | Timers | `TON` call with `PT` as `TIME` | Standard call | Instruction call with millisecond preset | Syntax and units | `FB_OnDelay` wrapper | Test case T-014 |
| D-002 | Conversion | `REAL_TO_INT` rounding | Ties to even | Ties away from zero | Off-by-one results | Explicit rounding function | Probe P-001 |
| D-003 | Strings | Maximum length | 80 characters default | 254 characters maximum | Truncation risk | Bound lengths explicitly in interface | Test case T-021 |
| D-004 | Addressing | Direct `%` addresses | Supported | Tag-based only | Port of I/O mapping | Adapter layer | Review R-007 |

The values in this template are examples of the style of entry, and each project must fill it from its own platforms' documentation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating "IEC 61131-3 compliant" as a guarantee of portability | Surprises during porting | Read the compliance statement and manuals |
| Assuming identical timer and counter interfaces | Compile errors or subtle logic differences | Wrap them behind your own blocks |
| Relying on overflow or rounding behavior | Different results on another platform | Use explicit range checks and rounding functions |
| Assuming the same string length and layout | Truncation and data exchange errors | Bound and document string sizes |
| Mixing vendor extensions throughout the code | Lock-in | Confine extensions to adapter modules |
| Ignoring edition and version differences | Missing or changed features | Pin versions and record editions |
| Assuming language names are equivalent across vendors | Mistranslated logic | Compare operation sets and semantics |
| Assuming execution order and scan details are the same | Timing and sequencing bugs | Test timing-sensitive logic on each target |
| Trusting XML export and import for exact round trips | Lost comments, layout, or vendor elements | Re-test after every import |
| Using risky probes on production controllers | CPU faults and downtime | Probe on simulators or isolated test hardware |
| Not recording deviations | Repeated rediscovery of the same problems | Maintain a deviation register |
| Relying on safety-platform behavior being the same as the standard platform | Compliance and safety errors | Follow the safety manual's language subset |

### Evaluation Checklist

1. Which edition of the standard does each target platform claim, and for which software version?
2. Is there a published compliance statement, and does it match the installed version?
3. Which languages and language features does the code use, and are they all implemented?
4. Do data types and sizes match, especially for strings, time, and integers?
5. How are timers, counters, and edge detectors called on each target?
6. Which implementation-dependent behaviors (overflow, rounding, bounds, scan order) does the code touch?
7. Where does the code use extensions, and are they confined to adapters?
8. Are libraries based on independent specifications, and are the vendor compliance lists reviewed?
9. Has the code been tested on every target or simulator, including a probe program?
10. Are all deviations recorded in a register with owners and mitigations?

**Key Points**

- The standard allows **partial compliance and extensions**, so every commercial implementation is a subset plus additions.
- A conforming program is portable only where behavior is fully specified. The standard leaves **timing, implementation-dependent properties, and error handling** open.
- Deviations fall into omissions, substitutions, extensions, restrictions, semantic variations, structural differences, and tooling differences.
- The most common trouble spots are **program organization, addressing, data types, timer and counter interfaces, numeric behavior, and execution model**.
- A vendor's **implementer's compliance statement** is the primary evidence of what is supported. Always check the edition, product version, and implementer notes.
- **Edition drift** matters. Instruction List was deprecated in the third edition and is absent from the current suite, and newer editions add features such as UTF-8 strings.
- **Probe programs** reveal implementation-dependent behavior. Never run risky probes on production controllers.
- Mitigate with a **portable subset, abstraction wrappers, isolated adapters, explicit conversions, and multi-target tests**.
- Keep a **deviation register** to make differences visible and managed.
- Vendor profiles and library coverage change over time, so verify against current documentation.

**Conclusion**

IEC 61131-3 provides a shared vocabulary for PLC programming, but it is a framework that vendors implement selectively and extend freely. Portability therefore comes from engineering practice and not from the label alone: knowing exactly which features each platform implements, understanding where behavior is left open, isolating platform-specific code behind stable interfaces, and verifying behavior by test. Teams that maintain a portable subset, wrapper libraries, and a deviation register can move logic between platforms with predictable effort, and can use vendor extensions deliberately where they add real value.

**Related Topics**

- IEC 61131-3 compliance tables and the implementer's compliance statement
- Edition differences and the contents of the standard's change annex
- Implementation-dependent parameters and run-time error handling
- Data types, sizes, and conversion behavior across platforms
- Timer and counter interfaces across vendors
- Task, scan, and scheduling models across platforms
- Object-oriented extensions and pointers: vendor syntax and limits
- PLCopen specifications, conformity levels, and compliant libraries
- PLCopen XML exchange: capabilities and limits
- Migration between PLC platforms: planning, tooling, and verification
- Coding standards for portable PLC code
- Simulation and automated testing for multi-platform PLC projects

**Next Steps**

- Obtain the compliance statements and manuals for every platform you target, and note their edition and version.
- Build a deviation register for your current project and populate it from the documents.
- Run the probe program on each target simulator and record the results.
- Wrap timer, counter, and communication calls in your own function blocks with fixed units and handshakes.
- Compute a portability risk score for an existing program and use it to prioritize refactoring.