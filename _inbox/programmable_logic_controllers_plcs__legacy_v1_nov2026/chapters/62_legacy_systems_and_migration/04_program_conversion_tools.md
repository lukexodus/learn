## Program Conversion Tools


### Overview

A **program conversion tool** translates control logic written for one PLC platform, firmware generation, or programming environment into a form usable on another. Conversion is the mechanical part of a PLC migration. It reduces retyping and transcription errors, but it does not by itself produce a correct, maintainable, or safe program.

Conversion tools range from vendor-supplied import wizards to scripts written in-house:

- **Vendor converters:** built into engineering software to open projects from older families (for example, a legacy file-based PLC family to a newer tag-based family).
- **Exchange-format import and export:** round trips through XML or text formats such as PLCopen XML or vendor-specific XML/ASCII.
- **Third-party and custom translators:** commercial migration utilities, consultancies' internal tools, and project-specific scripts.
- **Emulation and wrapper approaches:** running legacy logic semantics on a new runtime instead of translating it (less common, and platform-specific).

**Key Points**

- Conversion is *translation plus review plus verification*. A converter that compiles cleanly has proven syntax only, not behavior.
- Converters handle simple Boolean logic, timers, counters, and arithmetic reliably, and handle indirect addressing, sequencer instructions, communications, special I/O, and proprietary functions poorly or not at all.
- Two programs that are instruction-for-instruction equivalent can still behave differently because of differences in scan cycle, I/O update model, data width, timer resolution, and retentive memory.
- Every converter produces a report of untranslated or approximated items. That report defines the manual workload.
- Protected or encrypted blocks cannot be converted without an unprotected source, which should be requested through the owner or vendor.
- Safety-related logic needs independent re-validation after conversion regardless of tool output.
- Tool names, features, and supported source/target combinations change with software releases. Verify against current vendor documentation.

### Conversion Strategy Spectrum

| Strategy | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Automatic vendor conversion | Open or import the legacy project in the new engineering software | Fast, repeatable, vendor-supported | Limited to supported source/target pairs; leaves unconverted items | Same-vendor generational upgrades |
| Exchange-format conversion | Export to PLCopen XML or similar, import into target | Vendor-neutral path, scriptable | Vendor extensions lost; partial language coverage | Cross-vendor moves with IEC 61131-3 code |
| Scripted or custom translation | Parse text/XML export, apply mapping rules, emit target code | Full control, auditable rules | Development effort; you own correctness | Large, regular code bases; unsupported pairs |
| Assisted manual rewrite | Use the legacy program as a requirements source and write new code | Cleanest result, fixes legacy defects | Highest effort and verification burden | Poor-quality legacy code, platform change |
| Emulation or runtime wrapper | Execute legacy semantics on new hardware | Preserves behavior closely | Perpetuates legacy; limited availability | Short-term life extension |

```mermaid
flowchart TD
    A["Legacy program available as editable project or export?"] -->|No| B["Reverse engineer from controller upload, then rewrite"]
    A -->|Yes| C["Vendor converter supports source and target?"]
    C -->|Yes| D["Run vendor converter, review conversion report"]
    C -->|No| E["Common exchange format available?"]
    E -->|Yes| F["Export to PLCopen XML or text, import, fix gaps"]
    E -->|No| G["Write custom translator or rewrite manually"]
    D --> H{"Code quality acceptable?"}
    F --> H
    G --> H
    H -->|Yes| I["Convert, then verify by replay and simulation"]
    H -->|No| J["Refactor or rewrite using legacy as specification"]
    J --> I
    B --> I
```

### Anatomy of a Conversion Tool

Most converters, whether vendor-supplied or scripted, follow the same staged pipeline.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" aria-label="Converter Pipeline (svg_diagram)">
<title>Converter Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Converter Pipeline (svg_diagram)</text>
<rect x="20" y="80" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="80" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Source</text>
<text x="80" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Legacy project</text>
<rect x="160" y="80" width="120" height="70" rx="8" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="220" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Parser</text>
<text x="220" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Read rungs, data</text>
<rect x="300" y="80" width="120" height="70" rx="8" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="360" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Intermediate</text>
<text x="360" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Representation</text>
<rect x="440" y="80" width="120" height="70" rx="8" fill="#fdf1e3" stroke="#a8641a" />
<text x="500" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Mapper</text>
<text x="500" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Apply rules</text>
<rect x="580" y="80" width="120" height="70" rx="8" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="640" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Emitter</text>
<text x="640" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Target project</text>
<line x1="140" y1="115" x2="158" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<line x1="280" y1="115" x2="298" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<line x1="420" y1="115" x2="438" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<line x1="560" y1="115" x2="578" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<rect x="420" y="215" width="160" height="70" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="500" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Mapping Tables</text>
<text x="500" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">I/O, address, instruction</text>
<line x1="500" y1="215" x2="500" y2="152" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<rect x="600" y="215" width="100" height="70" rx="8" fill="#fbe9e9" stroke="#a83a3a" />
<text x="650" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Report</text>
<text x="650" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Warnings, gaps</text>
<line x1="650" y1="152" x2="650" y2="213" stroke="#333333" stroke-width="2" marker-end="url(#cvArrow)" />
<text x="20" y="215" font-family="Arial, sans-serif" font-size="12" fill="#000000">Stages: parse, normalize, map, emit, report</text>
<text x="20" y="240" font-family="Arial, sans-serif" font-size="12" fill="#000000">Unmapped items must be resolved manually</text>
</svg>

**Stages in detail**

1. **Parsing.** Reads the legacy format (binary project, ASCII export, XML) into structured data: rungs or networks, instructions, operands, data tables, I/O configuration, comments.
2. **Normalization (intermediate representation).** Converts source-specific constructs into a neutral form so that mapping rules operate on meaning, not syntax. Hand-written scripts often skip this stage and map text directly, which works only for small instruction sets.
3. **Mapping.** Applies rules for:
   - **Instruction mapping:** one source instruction to one target instruction, to a sequence, or to a function block.
   - **Address mapping:** file-based or absolute addresses to tags or symbolic variables.
   - **I/O mapping:** physical channel addresses to the new hardware configuration.
   - **Data-type mapping:** integer widths, floating point, timer and counter structures.
4. **Emission.** Generates the target program, configuration, and (where supported) comments and symbols.
5. **Reporting.** Lists untranslated instructions, approximated behavior, and warnings. Treat the report as a primary deliverable.

### Source and Exchange Formats

| Format | Content | Typical use |
| --- | --- | --- |
| Native binary project | Complete project including symbols and comments | Vendor converters |
| Controller upload | Logic and data but often without comments and symbols | Fallback when no project exists |
| ASCII/text export | Human-readable instruction listing | Scripted translation, diffing |
| Vendor XML export (for example Rockwell L5X) | Structured logic and tags | Scripting, bulk edits, cross-version moves |
| Siemens exchange/Openness-style XML | Blocks and configuration, access via vendor APIs | Scripted generation and import |
| PLCopen XML (IEC 61131-10) | Vendor-neutral POUs, variables, and graphical or textual languages | Cross-vendor exchange |
| Tag/symbol CSV | Names, addresses, descriptions | Mapping tables, HMI alignment |
| Instruction-list/STL source | Textual low-level code | Block-level translation |

PLCopen XML is vendor-neutral by design, but implementations typically cover a subset of languages, omit hardware configuration and vendor-specific function blocks, and add proprietary extensions. Behavior varies by vendor and tool version, so test a small sample round trip before relying on it.

### Vendor and Ecosystem Tools

The table lists commonly encountered conversion paths. Names, entry points, and supported combinations vary by software version and are listed only as starting points for verification against current vendor documentation.

| Ecosystem | Typical legacy-to-modern path | Notes |
| --- | --- | --- |
| Rockwell Automation | PLC-5, SLC 500, and MicroLogix projects into Logix controllers using the engineering software's conversion function and ASCII/project import | Data files typically become tag arrays, and I/O addressing and communications generally require manual mapping. L5X export/import supports scripting. |
| Siemens | S5 programs toward S7 using an S5-to-S7 converter. STEP 7 V5.x (S7-300/400) projects into TIA Portal through project migration or device replacement | Converted code often needs revisiting for symbolic access, data-block layout, and hardware differences. Know-how-protected blocks cannot be migrated without the source. |
| Mitsubishi Electric | GX Works2 or earlier projects into GX Works3 for newer CPU families, and older A-series programs into later series | Device-memory (D, M, X, Y) conventions and special-relay differences need review. |
| Omron | CX-Programmer ladder into Sysmac Studio for NJ/NX controllers, where an import function is provided | Memory model changes from word-based areas to variables. |
| Schneider Electric | Older platforms (for example Concept, PL7, ProWORX) into Unity Pro / Control Expert using bundled converters | Converter coverage differs by source platform. |
| GE / Emerson | Logicmaster-class programs into Proficy Machine Edition and newer controllers | Verify supported family combinations. |
| CODESYS-based systems | CODESYS V2.3 projects into V3 through project conversion | Library mapping and visualization conversion frequently need manual work. |
| Vendor-neutral | PLCopen XML | Limited by the weakest import or export implementation in the chain. |

Some vendors also provide **hardware migration aids** (such as pre-wired terminal adapters that let existing field wiring connect to new I/O modules). These shorten the physical changeover but do not convert software.

[Unverified] Third-party conversion utilities and migration service providers exist for many legacy families. Their availability, supported instruction sets, and accuracy change over time, so evaluate any candidate against a representative sample of your own code.

### What Converts Well and What Does Not

| Category | Typical outcome | Notes |
| --- | --- | --- |
| Contacts, coils, latches, branches | Converts reliably | Verify scan-order dependencies |
| Timers and counters | Mostly reliable | Check time base, units, reset behavior, and structure members |
| Compare and basic math | Mostly reliable | Check data width, overflow, and rounding |
| Subroutine calls | Generally reliable | Parameter passing and scope differ |
| Indirect/indexed addressing | Often flagged or approximated | Index ranges and bounds behavior differ |
| Sequencer, shift register, drum, and FIFO/LIFO instructions | Often unconverted or replaced with different semantics | Frequently rewritten as state machines |
| PID and process-control blocks | Parameters may map but behavior can differ | Algorithm form, units, and tuning conventions vary |
| Message/communication instructions | Generally unconverted | Protocol and network changes force redesign |
| Special I/O (high-speed counters, analog, motion, intelligent modules) | Manual | Configuration model changes |
| Interrupts and fixed-interval tasks | Partial | Task and priority model differs |
| Status-file and system-flag usage | Partial or unconverted | Target equivalents may not exist |
| Comments, descriptions, and symbols | Variable | Often lost if only a controller upload was available |
| Safety logic | Not suitable for blind conversion | Separate validated process required |
| Protected blocks | Cannot be converted | Need unprotected source |

### Address and Data Mapping

Legacy platforms frequently use **fixed, file-based, or absolute addressing**, while modern platforms use **named tags and structured data types**. The converter therefore performs naming and structural transformation, not only translation.

| Legacy form (illustrative) | Meaning | Typical modern form |
| --- | --- | --- |
| `N7:0` | Integer file 7, element 0 | `N7[0]` (array element) or a named tag |
| `B3:0/5` | Bit file 3, word 0, bit 5 | `B3[0].5` |
| `T4:1.ACC` | Timer element accumulator | `T4[1].ACC` (timer structure, milliseconds) |
| `T4:1/DN` | Timer done bit | `T4[1].DN` |
| `C5:0.ACC` | Counter accumulator | `C5[0].ACC` |
| `I:1/0` | Input slot 1, bit 0 | Module-defined tag such as `Local:1:I.Data.0` |
| `O:2/1` | Output slot 2, bit 1 | Module-defined tag such as `Local:2:O.Data.1` |
| `%MW100` / `M10.3` style addresses | Absolute memory | Symbolic variables in data blocks or global tags |
| `D100` (device memory) | Data register | Named variable, possibly an array |

**Recommended mapping practices**

- **Preserve original addresses as comments or aliases.** Alias tags that retain the legacy name let HMI screens, historians, and maintenance staff continue to cross-reference old documentation during transition.
- **Create I/O mapping tables before conversion**, listing legacy channel, new module and channel, signal type, and polarity. The mapping is the single most error-prone input to a converter.
- **Plan renaming as a separate, controlled step.** Convert first with mechanical names, verify behavior, then rename to meaningful symbols using a reviewed dictionary.
- **Update dependent systems.** HMI/SCADA tag databases, alarm lists, historians, and external communication partners reference addresses and must be remapped in step with the controller program.

### Semantic Differences That Conversion Cannot Hide

Syntactic translation can be perfect while behavior changes. Review each of these categories explicitly.

#### Scan cycle and I/O update model

The **scan cycle** is the repeated sequence of reading inputs, executing logic, and writing outputs. Some platforms copy inputs to an image once per scan; others update I/O asynchronously or by task. Logic that depends on an input remaining constant throughout a scan can change behavior on a platform where inputs update at other times. Behavior varies by platform and configuration.

#### Timer units and structure

Legacy timers may count in configurable time bases, while many modern timers store the preset and accumulator in milliseconds. A converter should scale the preset:

$$PRE_{ms} = PRE_{units} \times TB_{s} \times 1000$$

where $TB_{s}$ is the legacy time base in seconds. For example, a preset of $60$ with a time base of $1.0$ s becomes $60000$ ms. Any logic or HMI that reads or writes the accumulator directly must be rescaled too. Also check what happens to the accumulator when the timer's enable condition goes false, since reset semantics differ between timer types and platforms.

#### Data width and overflow

Legacy integer math is often 16-bit signed, with range:

$$-32768 \le x \le 32767$$

If a legacy `ADD` of $30000$ and $5000$ operates on 16-bit values, the true sum $35000$ cannot be represented. Depending on the platform, the result may wrap to $35000 - 65536 = -30536$, clamp to the limit, or set an overflow flag. A 32-bit target type returns $35000$ instead. Neither is automatically "right", but any logic that relied on the old behavior (for example a rollover counter) will change. Confirm the legacy platform's overflow semantics from its instruction reference before deciding what to preserve.

#### Analog scaling

Analog modules report raw counts in module-specific ranges. When moving to a module with a different range, the scaling must be recomputed:

$$EU = EU_{min} + (raw - raw_{min}) \cdot \frac{EU_{max} - EU_{min}}{raw_{max} - raw_{min}}$$

**Example** (hypothetical ranges for illustration): a pressure transmitter spans $0$ to $100$ psi on a $4$ to $20$ mA signal.

- Legacy module reports $4$ to $20$ mA as $4000$ to $20000$ counts. A reading of $12000$ gives $EU = 0 + (12000-4000) \cdot \frac{100}{16000} = 50$ psi.
- Replacement module reports $0$ to $27648$ counts for the same span. A reading of $13824$ gives $EU = 13824 \cdot \frac{100}{27648} = 50$ psi.

Both give the same engineering value only if the scaling constants are updated. Copying the legacy constants onto the new module would produce a wrong value.

#### Other frequent differences

| Area | Why it matters |
| --- | --- |
| One-shot instructions | Edge-detection storage bits and per-scan behavior differ |
| First-scan and startup | Initialization flags and startup blocks differ |
| Retentive memory | What persists through power loss, mode change, or download differs |
| Math rounding and truncation | Integer division, float-to-integer conversion, and rounding rules differ |
| Execution order | Rung, network, routine, and task ordering rules differ |
| Bit/word aliasing | Overlaid bit and word views of the same memory do not always map cleanly |
| Communications timing | Message update rates and byte order can change data interpretation |
| Online-edit behavior | Not a logic issue but affects commissioning procedures |

### Conversion Workflow

```mermaid
flowchart LR
    A["Prepare: freeze, back up, hash, clean source"] --> B["Define mapping tables: I/O, addresses, data types"]
    B --> C["Pilot conversion of a representative sample"]
    C --> D["Review report and tune rules"]
    D --> E["Full conversion"]
    E --> F["Manual resolution of unconverted items"]
    F --> G["Static checks: compile, cross-reference compare, review"]
    G --> H["Dynamic checks: simulation, replay, bench I/O test"]
    H -->|Differences| F
    H -->|Equivalent| I["Shadow run, commissioning, cutover"]
```

**Step-by-step**

1. **Prepare the source.**
   - Obtain the most current project (compare against the controller to confirm it matches).
   - Archive the original with a cryptographic hash and work on copies.
   - Remove clearly dead code only if verified unused. Otherwise preserve it and flag it.
2. **Build mapping tables** for I/O, addresses, naming, and data types before running any tool.
3. **Run a pilot** on one or two representative routines. Inspect output line by line.
4. **Tune rules or scripts**, then convert the full project. Keep every converter run, input, and output under version control.
5. **Resolve the report.** Work through every unconverted, approximated, or warned item.
6. **Static verification.** Compile, compare cross-references before and after, and review high-risk logic by hand.
7. **Dynamic verification.** Simulate, replay recorded plant data, and bench-test I/O against the physical panel where possible.
8. **Shadow and commission.** Run the new controller in parallel with outputs disabled where practical, then cut over with a rollback plan.

### Hands-On: A Scripted Ladder Translator

The following Python script is a **teaching aid** that translates a small subset of SLC-style ASCII ladder into Logix-style rung text. It demonstrates parsing, address mapping, timer scaling, and reporting. It is not a production converter: it covers few instructions and does not handle indirect addressing, file-bit addresses, or nested expressions.

**Example**

Input file `legacy.txt`:

```text
0000 SOR BST XIC I:1/0 NXB XIC B3:0/0 BND XIC I:1/1 XIO B3:0/5 OTE B3:0/0 EOR
0001 SOR XIC B3:0/0 EQU N7:0 0 XIO I:1/4 MOV 1 N7:0 EOR
0002 SOR EQU N7:0 1 TON T4:2 1.0 60 0 EOR
0003 SOR XIC T4:2/DN OTL B3:0/5 EOR
0004 SOR EQU N7:0 3 XIC I:1/5 CTU C5:0 9999 0 EOR
0005 SOR XIC I:1/6 SQO #N10:0 N11:0 0 EOR
0006 SOR XIC I:3/2 OTE O:2/1 EOR
```

Translator `translate.py`:

```python
#!/usr/bin/env python3
"""Illustrative SLC-style ASCII ladder -> Logix-style rung text translator.

Teaching aid only. Instruction and operand coverage is deliberately small;
everything else is flagged for manual review.
"""
import re
import sys

# (type, slot) -> Logix I/O tag base. Assumes 32-bit Data words; edit per project.
IO_MAP = {("I", 1): "Local:1:I.Data", ("O", 2): "Local:2:O.Data"}

IO_RE = re.compile(r"^(?P<t>[IO]):(?P<slot>\d+)(?:\.(?P<word>\d+))?/(?P<bit>\d+)$")
FILE_RE = re.compile(
    r"^(?P<ft>[BNFTC])(?P<fn>\d+):(?P<el>\d+)(?:[./](?P<sub>[A-Za-z]+|\d+))?$"
)
NUM_RE = re.compile(r"^-?\d+(\.\d+)?$")
MNEMONIC_RE = re.compile(r"^[A-Z]{2,4}$")

# mnemonic -> operand count (Logix text keeps the same mnemonic)
SIMPLE = {
    "XIC": 1, "XIO": 1, "OTE": 1, "OTL": 1, "OTU": 1,
    "EQU": 2, "NEQ": 2, "GRT": 2, "GEQ": 2, "LES": 2, "LEQ": 2, "MOV": 2,
    "ADD": 3, "SUB": 3, "MUL": 3, "DIV": 3,
}
BRANCH = {"BST": "[", "NXB": ",", "BND": "]"}


def conv_addr(op, rung, warns):
    if NUM_RE.match(op):
        return op
    m = IO_RE.match(op)
    if m:
        base = IO_MAP.get((m["t"], int(m["slot"])))
        if base is None:
            warns.append(f"rung {rung}: no I/O mapping for {op}")
            return f"UNMAPPED_{m['t']}_{m['slot']}_{m['bit']}"
        return f"{base}.{int(m['word'] or 0) * 16 + int(m['bit'])}"
    m = FILE_RE.match(op)
    if m:
        tag = f"{m['ft']}{m['fn']}[{m['el']}]"
        return tag + (f".{m['sub']}" if m["sub"] else "")
    warns.append(f"rung {rung}: unrecognized operand {op}")
    return op


def convert_rung(rung, text, warns, stats):
    toks, out, i = text.split(), [], 0
    while i < len(toks):
        t = toks[i]
        i += 1
        if t == "SOR":
            continue
        if t == "EOR":
            break
        if t in BRANCH:
            out.append(BRANCH[t])
            continue
        if t in SIMPLE:
            n = SIMPLE[t]
            args = [conv_addr(a, rung, warns) for a in toks[i:i + n]]
            i += n
            out.append(f"{t}({','.join(args)})")
        elif t == "TON":
            timer, base, pre, acc = toks[i:i + 4]
            i += 4
            ms = round(float(pre) * float(base) * 1000)
            out.append(f"TON({conv_addr(timer, rung, warns)},{ms},{acc})")
        elif t == "CTU":
            ctr, pre, acc = toks[i:i + 3]
            i += 3
            out.append(f"CTU({conv_addr(ctr, rung, warns)},{pre},{acc})")
        else:
            args = []
            while i < len(toks) and not MNEMONIC_RE.match(toks[i]):
                args.append(toks[i])
                i += 1
            warns.append(f"rung {rung}: unsupported instruction {t}")
            out.append(f"/*UNCONVERTED {t} {' '.join(args)}*/")
            stats["unconverted"] += 1
            continue
        stats["converted"] += 1
    return "".join(out) + ";"


def main(path):
    stats = {"converted": 0, "unconverted": 0}
    warns = []
    src = sys.stdin if path == "-" else open(path)
    with src:
        for line in src:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            rung, text = line.split(None, 1)
            print(f"Rung {rung}: {convert_rung(rung, text, warns, stats)}")
    total = stats["converted"] + stats["unconverted"]
    print("\n== Conversion report ==")
    if total:
        pct = 100 * stats["converted"] / total
        print(f"Instructions translated: {stats['converted']} / {total} ({pct:.1f}%)")
    for w in warns:
        print("WARNING", w)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "-")
```

Run:

```text
python3 translate.py legacy.txt
```

**Output**

```text
Rung 0000: [XIC(Local:1:I.Data.0),XIC(B3[0].0)]XIC(Local:1:I.Data.1)XIO(B3[0].5)OTE(B3[0].0);
Rung 0001: XIC(B3[0].0)EQU(N7[0],0)XIO(Local:1:I.Data.4)MOV(1,N7[0]);
Rung 0002: EQU(N7[0],1)TON(T4[2],60000,0);
Rung 0003: XIC(T4[2].DN)OTL(B3[0].5);
Rung 0004: EQU(N7[0],3)XIC(Local:1:I.Data.5)CTU(C5[0],9999,0);
Rung 0005: XIC(Local:1:I.Data.6)/*UNCONVERTED SQO #N10:0 N11:0 0*/;
Rung 0006: XIC(UNMAPPED_I_3_2)OTE(Local:2:O.Data.1);

== Conversion report ==
Instructions translated: 19 / 20 (95.0%)
WARNING rung 0005: unsupported instruction SQO
WARNING rung 0006: no I/O mapping for I:3/2
```

**Reading the result**

- The 60 s timer preset became `60000` ms through the scaling formula.
- The sequencer instruction was left as a visible comment rather than silently dropped. This is the safe behavior for any converter: flag, never discard.
- The unmapped input was given an obviously invalid name so the project will not compile cleanly until it is resolved.
- A 95% translation rate describes *syntax coverage*, not *behavioral correctness*. The remaining 5% usually carries disproportionate risk.

### Interpreting Conversion Reports and Estimating Effort

Convert the report into planning data.

**Automatic coverage:**

$$C_{auto} = \frac{N_{auto}}{N_{total}} \times 100\%$$

where $N_{auto}$ is the number of instructions or rungs translated without warnings and $N_{total}$ is the total.

**Manual effort estimate:**

$$E_{total} = N_{u}\,t_{u} + N_{r}\,t_{r} + N_{v}\,t_{v}$$

where $N_{u}$ is the count of unconverted items with average resolution time $t_{u}$, $N_{r}$ is the count of translated rungs needing review with average time $t_{r}$, and $N_{v}$ is the count of verification test cases with average time $t_{v}$.

**Example** (hypothetical planning numbers): $N_{u}=120$ items at $t_{u}=0.5$ h gives $60$ h. $N_{r}=900$ rungs at $t_{r}=0.05$ h gives $45$ h. $N_{v}=60$ tests at $t_{v}=1.0$ h gives $60$ h. The total is $E_{total}=165$ h. Calibrate the per-item times from your own pilot conversion rather than from generic benchmarks.

**Report triage categories**

| Category | Action |
| --- | --- |
| Untranslated instruction | Redesign or rewrite; record the intended behavior |
| Approximated instruction | Compare semantics; document accepted differences |
| Unmapped address or I/O | Update mapping tables and re-run |
| Type or width change | Check overflow, scaling, and HMI interactions |
| Dropped comments or symbols | Restore from other sources, or rebuild documentation |
| Informational notice | Review quickly and log |

### Post-Conversion Refactoring Example

A converter preserves structure, including awkward legacy idioms. Refactoring after verification can improve readability, but should happen only *after* equivalence is demonstrated, and as a separate controlled change.

**Example**

As-converted ladder text (absolute names):

```text
[XIC(Local:1:I.Data.0),XIC(B3[0].0)]XIC(Local:1:I.Data.1)XIO(B3[0].5)OTE(B3[0].0);
EQU(N7[0],1)TON(T4[2],60000,0);
XIC(T4[2].DN)OTL(B3[0].5);
```

Equivalent IEC 61131-3 Structured Text with symbols derived from a reviewed dictionary:

```iecst
(* Run latch: start OR seal-in, AND stop circuit healthy (NC wiring),
   AND no fill-timeout fault *)
Run_Latch := (Start_PB OR Run_Latch) AND Stop_Circuit_Healthy AND NOT Fill_Timeout_Fault;

(* Fill timeout: 60 s while the sequencer is in step 1.
   The timer instance must be called every scan. *)
Fill_Timer(IN := (Cycle_Step = 1), PT := T#60s);

(* Latch the fault; the reset must be implemented explicitly *)
IF Fill_Timer.Q THEN
    Fill_Timeout_Fault := TRUE;
END_IF;
```

**Points to verify when refactoring**

- The statement order in Structured Text must match the rung order wherever results depend on scan order.
- The IEC on-delay timer resets its elapsed time when its input goes false, which matches typical legacy on-delay behavior, but confirm against the source platform's timer type.
- The legacy `OTL` had no unlatch in the logic. The conversion preserves that exactly, so the reset path (HMI, forcing, or a separate routine) must be identified and implemented in the new design.

### Verification of Converted Programs

#### Static verification

- **Compile cleanly** with no suppressed warnings.
- **Cross-reference comparison:** counts of reads and writes per tag should match before and after conversion after accounting for renaming. Unexpected differences point to dropped logic.
- **Peer review** of high-risk logic (interlocks, sequences, math, analog scaling, retentive data).
- **Traceability:** each legacy rung or block maps to a new implementation and at least one test.

#### Dynamic verification

- **Simulation** of the converted logic, where the vendor provides a simulator or emulator.
- **Bench I/O test** against the physical panel or a test rig, covering every channel and its polarity.
- **Record-and-replay:** log legacy inputs and outputs across normal operation, start-up, changeover, and fault events. Feed the logged inputs into the converted logic on a simulator and compare outputs.
- **Shadow mode:** run the new controller on the same live inputs with outputs disabled, then compare its computed outputs to the legacy controller's actual outputs over an extended period.

**Replay equivalence metric:**

$$E = \frac{N_{match}}{N_{samples}} \times 100\%$$

Events are considered equivalent when $|t_{new} - t_{legacy}| \le \Delta t$. Choose $\Delta t$ no smaller than the larger of the two controllers' scan times, and larger still if logging goes through a polled communications link.

**Example**

A compact edge-comparison script for two CSV logs with columns `t,<signal1>,<signal2>,...`, where signal values are integers:

```python
#!/usr/bin/env python3
"""Compare output edges between a legacy log and a new-controller log.

Usage: python3 replay_compare.py legacy.csv new.csv 0.05
Limitation: edges are paired by order per signal, so one missing edge early on
will cause later pairs to be reported as mismatches.
"""
import csv
import sys


def edges(path):
    events, prev = {}, {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            t = float(row.pop("t"))
            for sig, val in row.items():
                v = int(val)
                if sig in prev and prev[sig] != v:
                    events.setdefault(sig, []).append((t, v))
                prev[sig] = v
    return events


def compare(legacy, new, dt):
    matched = total = 0
    problems = []
    for sig in sorted(set(legacy) | set(new)):
        a, b = legacy.get(sig, []), new.get(sig, [])
        if len(a) != len(b):
            problems.append(f"{sig}: edge count {len(a)} vs {len(b)}")
            total += abs(len(a) - len(b))
        for (ta, va), (tb, vb) in zip(a, b):
            total += 1
            if va == vb and abs(ta - tb) <= dt:
                matched += 1
            else:
                problems.append(
                    f"{sig}: legacy ({ta:.3f}s,{va}) vs new ({tb:.3f}s,{vb})"
                )
    return matched, total, problems


if __name__ == "__main__":
    m, n, probs = compare(edges(sys.argv[1]), edges(sys.argv[2]), float(sys.argv[3]))
    pct = 100 * m / n if n else 100.0
    print(f"Edges compared: {n}, matched: {m}, equivalence: {pct:.1f}%")
    for p in probs:
        print(p)
```

**Output** (illustrative)

```text
Edges compared: 412, matched: 409, equivalence: 99.3%
Fill_Valve: legacy (118.420s,1) vs new (118.980s,1)
Discharge_Pump: legacy (240.100s,0) vs new (240.900s,0)
Alarm_Horn: edge count 6 vs 5
```

Every mismatch needs an explanation: acceptable timing jitter, a defect in the conversion, or a defect (or undocumented behavior) in the legacy logic.

### Protected Code, Licensing, and Security

- **Protected blocks.** Vendor protection mechanisms (know-how protection, source protection, encrypted libraries) intentionally prevent viewing and conversion. Bypassing them without authorization may breach license terms or law. Request unprotected source from the author or vendor, with proof of ownership.
- **Third-party libraries and add-on instructions.** Vendor-specific libraries often have no equivalent on the target platform. Map them to target libraries or rewrite them.
- **Tool provenance.** Verify the origin and integrity of converter executables and scripts before running them against production project files, especially third-party utilities.
- **Sensitive content.** Project files may contain passwords, network addresses, and proprietary process logic. Keep them in controlled storage and share them with external services (including AI assistants and online converters) only where policy permits.
- **Change control.** Store inputs, outputs, tool versions, and mapping tables so a conversion can be reproduced and audited.

### Safety Programs

Converting logic that implements safety functions (emergency stops, guard interlocks, safety-rated controllers) requires special handling:

- Do not treat an automatically converted safety program as validated.
- Safety logic generally runs on certified controllers with their own engineering tools and certified function blocks. Converters between ordinary and safety platforms are typically not appropriate.
- Re-derive and re-verify safety requirements, then perform the validation required by the applicable functional-safety standards and organizational procedures. The required rigor depends on the application's risk assessment.
- Hardwired safety circuits remain in place unless a documented, approved design change replaces them.

### Selecting a Tool

| Criterion | Questions to ask |
| --- | --- |
| Source and target support | Does it support the exact legacy family, firmware, and target family? |
| Instruction coverage | Which instructions are translated, approximated, or dropped? |
| Report quality | Does it list every gap with location and reason? |
| Repeatability | Can conversions be scripted and re-run after rule changes? |
| Mapping flexibility | Can I/O, naming, and data-type rules be customized? |
| Symbol and comment handling | Are descriptions preserved or restored? |
| Auditability | Are inputs, outputs, and rules reviewable and versioned? |
| Integration | Does it convert or align HMI tags, communications, and hardware configuration? |
| Support and maintenance | Is the tool maintained for current software versions? |
| Security and licensing | Does it run offline and fit organizational policy? |

Evaluate any candidate by running a **pilot on representative code** that includes the hardest constructs in your project (indirect addressing, sequencers, communications, analog scaling), not only simple rungs.

### Common Mistakes

- **Treating a clean compile as proof of correctness.** Compilation verifies syntax, not behavior.
- **Skipping the pilot.** Rule errors found after full conversion multiply the rework.
- **Converting a stale project.** Always confirm the source matches the running controller.
- **Ignoring HMI and external consumers.** Address and data-type changes break screens, alarms, and historians even when the PLC logic is right.
- **Copying analog scaling constants.** New modules often use different count ranges.
- **Assuming timer, counter, and math semantics are identical.** Check units, reset behavior, width, and overflow.
- **Letting unconverted items disappear.** Every untranslated item must be visible, tracked, and closed.
- **Refactoring during conversion.** Combining translation and redesign makes defects impossible to attribute. Convert, verify, then improve.
- **Preserving defects unknowingly or fixing them silently.** Record legacy hazards and decide explicitly whether to keep or correct each one.
- **Relying on converters for safety logic.** Safety functions need their own validated process.
- **Cutting over without rollback.** Keep the legacy controller, program backups, and wiring intact until the new system proves stable.

### Pre-Conversion and Post-Conversion Checklist

**Before conversion**

1. Source project confirmed current and archived with hashes.
2. Documentation gaps identified, and undocumented logic investigated.
3. I/O, address, naming, and data-type mapping tables approved.
4. Target hardware configuration defined.
5. Pilot routines selected, including the hardest constructs.
6. Test strategy, including replay logs and bench resources, planned.

**After conversion**

1. Conversion report triaged and every item assigned an owner.
2. Compile clean, cross-references compared.
3. High-risk logic peer reviewed.
4. Dependent systems (HMI, historian, communications partners) remapped.
5. Simulation, replay, and bench tests passed, with documented acceptance criteria.
6. Differences between legacy and new behavior documented and approved.
7. Shadow run, cutover, and rollback procedures rehearsed.

**Conclusion**

Program conversion tools shorten the path from a legacy PLC program to a working one on a new platform, but they only handle the *translation* portion of migration. Their dependable strengths are mechanical rewriting of Boolean logic, timers, counters, compares, and arithmetic. Their weaknesses are the places where platforms genuinely differ: addressing models, I/O handling, scan behavior, data width, communications, and special-function hardware. A disciplined conversion approach pairs the tool with prepared mapping tables, a pilot run, a triaged conversion report, rigorous static and dynamic verification, and an explicit decision for every behavioral difference. The output is a verified program, not merely a translated one.

**Related Topics**

- Reverse Engineering Undocumented Code
- Instruction Set Equivalence Mapping Between PLC Platforms
- I/O Migration and Field Wiring Conversion Strategies
- Scan-Cycle and Task Model Differences Across Platforms
- PLCopen XML and Vendor Exchange Formats
- HMI and SCADA Tag Migration
- Migrating Communications: Legacy Networks to Industrial Ethernet
- Simulation, Replay, and Shadow-Mode Testing
- Refactoring Converted Ladder to Structured Text and State Machines
- Functional Safety Revalidation After Migration
- Cutover Planning, Rollback, and Commissioning
- Version Control and Audit Trails for Migration Artifacts