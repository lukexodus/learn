## Low Code and No Code Automation Tools


### Introduction and Scope

Low-code and no-code (LCNC) automation tools let engineers, technicians, and operations staff build, configure, and extend automation solutions with visual models, templates, configuration forms, and small amounts of scripting instead of hand-written source code. In a PLC (Programmable Logic Controller) environment, these tools appear at several layers:

- **Control layer:** graphical IEC 61131-3 languages, reusable function blocks, and code generators.
- **Supervisory layer:** SCADA/HMI builders with drag-and-drop screens and tag binding.
- **Edge and data layer:** flow-based integration tools that move PLC data to databases, brokers, and cloud services.
- **Business layer:** workflow platforms that turn machine events into tickets, notifications, and approvals.

This reference covers definitions, the tool landscape, architecture, working examples, governance and safety, testing, selection criteria, and pitfalls.

> Behavioral note: product names, feature sets, licensing, and API details change between vendor releases. Statements about specific products describe typical behavior and may vary by version, license, and configuration. Verify against the vendor documentation for the release you deploy.

### Defining the Spectrum

| Term | Definition | Typical user | PLC-world example |
| --- | --- | --- | --- |
| **No-code** | Configuration only. No programming constructs are exposed. | Operator, process engineer | Drag-and-drop HMI screen with tag binding, dashboard builder |
| **Low-code** | Visual development plus optional scripting for custom logic. | Controls engineer, integrator | Flow-based wiring in Node-RED, Ignition Perspective with Python scripts, ladder logic with custom blocks |
| **Pro-code** | Full text-based programming with IDEs, compilers, and version control. | Software and automation developer | Structured Text libraries, C# TIA Portal Openness applications, C/C++ runtime modules |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img">

<title>Automation Development Spectrum (svg_diagram)</title>

<rect width="800" height="270" fill="`#ffffff`" />

<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Automation Development Spectrum (svg_diagram)</text>

<line x1="50" y1="62" x2="750" y2="62" stroke="`#444444`" stroke-width="2" />

<polygon points="750,62 738,56 738,68" fill="`#444444`" />

<text x="50" y="52" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">More configuration, less flexibility</text>

<text x="750" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">More flexibility, more engineering skill</text>

<rect x="40" y="85" width="220" height="155" rx="8" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="150" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#1b5e20`">No-Code</text>

<text x="150" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">HMI widget binding</text>

<text x="150" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Dashboard builders</text>

<text x="150" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Alarm and report forms</text>

<text x="150" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Workflow triggers</text>

<rect x="290" y="85" width="220" height="155" rx="8" fill="`#fff8e1`" stroke="`#f9a825`" stroke-width="2" />

<text x="400" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#8d6e00`">Low-Code</text>

<text x="400" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Ladder / FBD / SFC</text>

<text x="400" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Node-RED flows</text>

<text x="400" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Template-based code generation</text>

<text x="400" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">SCADA with scripting</text>

<rect x="540" y="85" width="220" height="155" rx="8" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="650" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#0d47a1`">Pro-Code</text>

<text x="650" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Structured Text libraries</text>

<text x="650" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Engineering API automation</text>

<text x="650" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Custom runtime modules</text>

<text x="650" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">CI/CD pipelines</text>

</svg>

### Historical Context

Ladder Diagram (LD) was designed so that electricians could program controllers using a notation resembling relay schematics. In that sense, PLC programming was one of the earliest low-code approaches in industry. The IEC 61131-3 standard later formalized five languages:

| Language | Style | Notes |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical | Relay-style rungs |
| Function Block Diagram (FBD) | Graphical | Signal-flow blocks |
| Sequential Function Chart (SFC) | Graphical | State and transition sequencing |
| Structured Text (ST) | Textual | Pascal-like high-level language |
| Instruction List (IL) | Textual | Assembly-like; deprecated in the third edition of the standard |

Modern LCNC tools extend this idea upward into data integration, visualization, and enterprise workflows, and sideways into automated code generation.

### Drivers and Business Case

- **Skills gap:** Controls engineers are scarce, and LCNC lets more people contribute safely within defined boundaries.
- **Speed:** Standardized blocks and generators reduce repetitive engineering such as the same motor, valve, or drive logic across hundreds of instances.
- **IT/OT convergence:** Plant data must reach MES, ERP, historians, and cloud analytics without custom drivers for every integration.
- **Consistency:** Generated code from one template is uniform and easier to review than hand-copied variants.
- **Maintainability:** Visual flows and configuration are often easier for maintenance staff to read than custom integration code.

A simple way to quantify productivity gain is:

$$G = \frac{T_{manual} - T_{LCNC}}{T_{manual}}$$

where $T_{manual}$ is the engineering time for the hand-built approach and $T_{LCNC}$ is the time using the LCNC approach, including setup, template maintenance, and review. Include tool learning and template-maintenance time in $T_{LCNC}$, or the gain will be overstated.

### Tool Landscape

| Category | Representative tools | Typical layer | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Graphical PLC IDEs | TIA Portal, Studio 5000 Logix Designer, CODESYS, TwinCAT, GX Works, Sysmac Studio | Control | Vendor-supported, deterministic runtime, online debugging | Vendor-specific, limited abstraction without libraries |
| Code generators and library managers | Siemens SiVArc (HMI generation from PLC program), Rockwell Application Code Manager, CODESYS scripting (Python-based), PLCopen XML import/export | Control and HMI | Mass-produce consistent logic and screens | Template design takes expertise, and dialects differ per vendor |
| Engineering APIs | Siemens TIA Portal Openness, Beckhoff TwinCAT Automation Interface | Control engineering | Automate project creation and imports | Requires pro-code skills, and version coupling is common |
| Flow-based tools | Node-RED, n8n | Edge and integration | Fast prototyping, large node ecosystem | Not for hard real-time control, and needs security hardening |
| Low-code SCADA/HMI | Ignition (Vision, Perspective), Opto 22 groov, FactoryTalk Optix, WinCC Unified | Supervisory | Tag binding, templates, and scripting | Licensing and scaling models vary |
| Edge and IIoT platforms | Siemens Industrial Edge, HighByte Intelligence Hub, Litmus Edge, cloud IoT services | Edge and data | Data modeling, protocol normalization | Platform lock-in and lifecycle management |
| Business-process LCNC | Mendix, Microsoft Power Apps and Power Automate, Zapier | Enterprise | Forms, approvals, and notifications | Must not issue unsupervised control commands |
| AI-assisted engineering | Vendor copilots (for example Siemens Industrial Copilot, announced with Microsoft) and general LLM assistants | Authoring | Draft code, explain logic, generate documentation | Output must be verified, and vendor availability varies [Unverified] |
| Open-source PLC tooling | OpenPLC Runtime and Editor | Control (education, prototyping) | Free and transparent | Not a certified industrial safety platform |

### Reference Architecture

The central design principle is to keep deterministic, safety-relevant control inside the PLC runtime and apply LCNC tools in the layers above it. Cyclic scan execution, interlocks, and safety functions should not depend on a flow tool or a cloud service being available.

```mermaid
flowchart TB
    subgraph L0["Field Layer"]
        S["Sensors and Actuators"]
    end
    subgraph L1["Control Layer - Deterministic"]
        P["PLC Runtime - IEC 61131-3 program"]
        G["Generated blocks from templates"]
    end
    subgraph L2["Edge and Integration Layer"]
        O["OPC UA / MQTT / Modbus gateway"]
        N["Flow-based tool - Node-RED"]
        E["Edge data model"]
    end
    subgraph L3["Supervisory Layer"]
        H["Low-code SCADA / HMI"]
        D["Historian and Database"]
    end
    subgraph L4["Business Layer"]
        W["Workflow platform - tickets, approvals"]
        A["Analytics and dashboards"]
    end
    S --> P
    G --> P
    P --> O
    O --> N
    N --> E
    E --> H
    E --> D
    D --> A
    H --> W
    N --> W
```

### Core Concepts

#### Graphical IEC 61131-3 Programming

LD, FBD, and SFC are the foundation. Effective use depends on **reusable function blocks (FBs)**: encapsulated units with inputs, outputs, and internal state. A well-designed FB library such as a motor, valve, PID loop, or sequence step makes the graphical level approachable because users wire blocks together instead of rewriting logic.

Key practices:

- Define standard interfaces (command, feedback, fault, reset, mode).
- Version libraries explicitly.
- Keep safety logic in certified safety blocks and separate it from standard logic.

#### Model-Driven Generation and Templates

Instead of editing hundreds of similar blocks by hand, engineers describe the plant in structured data (a spreadsheet, CSV, database, or P&ID-derived model) and a generator produces the PLC code, tag tables, and HMI screens. Common mechanisms:

- **PLCopen XML:** a vendor-neutral XML exchange format for IEC 61131-3 projects. Support and dialect differences vary by vendor.
- **Vendor engineering APIs:** for example TIA Portal Openness or the TwinCAT Automation Interface.
- **Scripting engines:** for example the CODESYS Scripting engine, which is Python-based.
- **Vendor generators:** for example SiVArc for HMI generation, or Rockwell's Application Code Manager for library-driven code.

#### Flow-Based Programming

Node-RED is an open-source, browser-based flow editor, originally from IBM and now hosted by the OpenJS Foundation. A flow is a graph of nodes. Each node receives a message object (`msg`), processes it, and passes it on. Typical PLC use cases are protocol bridging (S7, Modbus, OPC UA to MQTT), unit conversion, alarm de-duplication, and database logging. Flow tools run on general-purpose operating systems and are not hard real-time, so they belong above the control layer.

#### Low-Code SCADA and HMI

Platforms such as Ignition, Opto 22 groov, FactoryTalk Optix, and WinCC Unified provide:

- Drag-and-drop components bound to tags.
- Templates and parameterized screens, where one template is instantiated per equipment item.
- Embedded scripting (for example Python/Jython in Ignition) for logic that configuration cannot express.
- Built-in alarming, history, and reporting.

#### Edge and IIoT Platforms

Edge platforms normalize protocols, apply a **unified data model** (for example, asset, attribute, and unit hierarchies), and publish contextualized data to consumers. Their value is decoupling: consumers subscribe to a model instead of polling PLC addresses.

#### Business-Process LCNC

Workflow tools connect machine events to people and systems. For example, a downtime event can open a maintenance ticket, request an approval, or notify a supervisor. Treat these tools as consumers of plant data. Writing setpoints or commands back to a PLC from a business workflow requires explicit authorization, validation, and interlocks in the PLC itself.

#### AI-Assisted Authoring

Large language models can draft Structured Text, explain existing logic, generate comments, and propose test cases. Academic work on LLM-based PLC programming exists (for example, research projects that couple LLMs with compilers and formal verification), and vendors have announced assistants for their engineering tools. Treat all AI output as an unreviewed draft.

Recommended guardrails:

1. Constrain the prompt with the interface, naming conventions, and prohibited constructs.
2. Compile the result in the target IDE.
3. Run static analysis and library rule checks.
4. Simulate and unit test.
5. Perform human code review before any download to a live controller.

### Worked Example 1: Data-Driven Code Generation

**Scenario:** A plant has many identical direct-on-line (DOL) motors. Each needs the same start/stop latch with feedback supervision. Instead of copying logic, a generator reads a CSV and produces a PLCopen XML file containing one reusable function block and one program that instantiates and calls it per motor.

**Input CSV (`motors.csv`):**

```text
name,description,feedback_timeout_ms
M101,Feed conveyor,3000
M102,Mixer drive,5000
M103,Discharge screw,4000
```

**Generator (`generate_motors.py`):**

```python
#!/usr/bin/env python3
"""Generate a PLCopen XML (TC6 v2.01) project from a CSV of motors.
Dialect note: vendors may require additional attributes or elements."""
import csv
import sys
from datetime import datetime
from xml.sax.saxutils import escape

NS = "http://www.plcopen.org/xml/tc6_0201"
XHTML = "http://www.w3.org/1999/xhtml"

FB_ST = """RunLatch := (StartCmd OR RunLatch) AND StopCmd_NC AND NOT FaultLatch;
RunCmd := RunLatch;
FeedbackTimer(IN := RunCmd AND NOT Feedback, PT := FeedbackTimeout);
IF FeedbackTimer.Q THEN
    FaultLatch := TRUE;
END_IF;
IF FaultReset AND NOT RunCmd THEN
    FaultLatch := FALSE;
END_IF;
Fault := FaultLatch;"""


def bool_var(name):
    return f'<variable name="{name}"><type><BOOL/></type></variable>'


def st_body(code):
    return (f'<body><ST><xhtml xmlns="{XHTML}"><![CDATA[{code}]]></xhtml>'
            f'</ST></body>')


def fb_motor():
    inputs = "".join(bool_var(n) for n in
                     ["StartCmd", "StopCmd_NC", "Feedback", "FaultReset"])
    inputs += ('<variable name="FeedbackTimeout"><type><TIME/></type>'
               '</variable>')
    outputs = bool_var("RunCmd") + bool_var("Fault")
    local = (bool_var("RunLatch") + bool_var("FaultLatch") +
             '<variable name="FeedbackTimer"><type><derived name="TON"/>'
             '</type></variable>')
    return (f'<pou name="FB_Motor" pouType="functionBlock"><interface>'
            f'<inputVars>{inputs}</inputVars>'
            f'<outputVars>{outputs}</outputVars>'
            f'<localVars>{local}</localVars></interface>'
            f'{st_body(FB_ST)}</pou>')


def prg_motors(rows):
    decls, calls = [], []
    for r in rows:
        n = r["name"]
        decls.append(f'<variable name="{n}"><type><derived name="FB_Motor"/>'
                     f'</type></variable>')
        for sig in ("Start", "StopOK", "Fb", "Reset", "Run", "Fault"):
            decls.append(bool_var(f"{n}_{sig}"))
        calls.append(
            f"(* {escape(r['description'])} *)\n"
            f"{n}(StartCmd := {n}_Start, StopCmd_NC := {n}_StopOK,\n"
            f"    Feedback := {n}_Fb, FaultReset := {n}_Reset,\n"
            f"    FeedbackTimeout := T#{int(r['feedback_timeout_ms'])}ms);\n"
            f"{n}_Run := {n}.RunCmd;\n"
            f"{n}_Fault := {n}.Fault;")
    return (f'<pou name="PRG_Motors" pouType="program"><interface>'
            f'<localVars>{"".join(decls)}</localVars></interface>'
            f'{st_body(chr(10).join(calls))}</pou>')


def build(rows):
    ts = datetime.now().strftime("%Y-%m-%dT%H:%M:%S")
    return (f'<?xml version="1.0" encoding="utf-8"?>\n'
            f'<project xmlns="{NS}">'
            f'<fileHeader companyName="Example" productName="MotorGen" '
            f'productVersion="1.0" creationDateTime="{ts}"/>'
            f'<contentHeader name="MotorLib"><coordinateInfo>'
            f'<fbd><scaling x="1" y="1"/></fbd>'
            f'<ld><scaling x="1" y="1"/></ld>'
            f'<sfc><scaling x="1" y="1"/></sfc></coordinateInfo>'
            f'</contentHeader><types><dataTypes/><pous>'
            f'{fb_motor()}{prg_motors(rows)}</pous></types>'
            f'<instances><configurations/></instances></project>')


if __name__ == "__main__":
    with open(sys.argv[1], newline="") as f:
        data = list(csv.DictReader(f))
    with open(sys.argv[2], "w", encoding="utf-8") as out:
        out.write(build(data))
    print(f"Generated {len(data)} motor instances -> {sys.argv[2]}")
```

**Usage:**

```bash
python3 generate_motors.py motors.csv MotorLib.xml
```

**Output:**

```text
Generated 3 motor instances -> MotorLib.xml
```

The body of `PRG_Motors` generated for the first row looks like this:

```iecst
(* Feed conveyor *)
M101(StartCmd := M101_Start, StopCmd_NC := M101_StopOK,
    Feedback := M101_Fb, FaultReset := M101_Reset,
    FeedbackTimeout := T#3000ms);
M101_Run := M101.RunCmd;
M101_Fault := M101.Fault;
```

**Behavior of the generated function block:**

- The motor latches on when `StartCmd` is pulsed and the normally closed stop input `StopCmd_NC` is healthy (TRUE).
- If `RunCmd` is active but `Feedback` stays FALSE for longer than `FeedbackTimeout`, `FaultLatch` is set.
- The fault drops the run command on the next scan and is cleared by `FaultReset` only while the motor is not commanded to run.

> [Inference] A CODESYS-based IDE should accept this PLCopen XML with small adjustments, but each vendor's import filter has its own dialect and restrictions. Test the import in your specific tool version. In production, extend the generator to emit I/O mapping, tag tables, and HMI faceplate bindings from additional CSV columns. Real motor control also needs hardware stop circuits and safety functions, which this example intentionally omits.

### Worked Example 2: Engineering API Automation

Some tools expose their engineering environment through an API so that a pro-code script can drive what a user would click through. Siemens TIA Portal Openness is an example. The following C# sketch shows the typical pattern of opening a project, locating the PLC software, and importing an exported block file.

```csharp
using System.IO;
using System.Linq;
using Siemens.Engineering;
using Siemens.Engineering.HW;
using Siemens.Engineering.HW.Features;
using Siemens.Engineering.SW;

class ImportBlocks
{
    static void Main(string[] args)
    {
        // WithoutUserInterface runs headless; version and license dependent
        using (var tia = new TiaPortal(TiaPortalMode.WithoutUserInterface))
        {
            var project = tia.Projects.Open(new FileInfo(args[0]));

            // Find the first PLC in the project
            PlcSoftware plc = project.Devices
                .SelectMany(d => d.DeviceItems)
                .Select(di => di.GetService<SoftwareContainer>())
                .Where(sc => sc != null)
                .Select(sc => sc.Software as PlcSoftware)
                .FirstOrDefault(sw => sw != null);

            // Import generated block definition (SimaticML export format)
            plc.BlockGroup.Blocks.Import(
                new FileInfo(args[1]), ImportOptions.Override);

            project.Save();
            project.Close();
        }
    }
}
```

> Behavioral notes: namespaces, assembly versions, access-control prompts, and supported XML formats vary between TIA Portal releases. The imported file format is Siemens-specific (not generic PLCopen XML), so the generator in Example 1 would need a Siemens-format writer for this route. Always back up the project before scripted bulk changes.

### Worked Example 3: Node-RED OEE Pipeline

**Scenario:** A packaging line PLC exposes counters and states. Node-RED reads them, computes OEE, and publishes to an MQTT broker.

**Flow design (node-by-node):**

| Order | Node type | Configuration |
| --- | --- | --- |
| 1 | OPC UA client, S7, or Modbus read node (from a community package) | Poll every 1 s: `RunTimeSec`, `PlannedTimeSec`, `TotalCount`, `GoodCount` |
| 2 | `function` | OEE calculation (code below) |
| 3 | `switch` | Route when `msg.payload.oee < 0.65` to alert branch |
| 4 | `mqtt out` | Topic `plant/line1/oee`, QoS 1 |
| 5 | `http request` or workflow trigger | Create maintenance notification on alert branch |

**OEE definition:**

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}}, \quad P = \frac{N_{total} \cdot t_{ideal}}{T_{run}}, \quad Q = \frac{N_{good}}{N_{total}}$$

where $A$ is availability, $P$ is performance, $Q$ is quality, $T_{run}$ is actual run time, $T_{planned}$ is planned production time, $N_{total}$ is total pieces produced, $t_{ideal}$ is the ideal cycle time per piece, and $N_{good}$ is the count of good pieces.

**Worked numbers:** with $T_{planned} = 480$ min, $T_{run} = 420$ min, $N_{total} = 700$, $t_{ideal} = 0.5$ min, and $N_{good} = 665$:

$$A = \frac{420}{480} = 0.875, \quad P = \frac{700 \times 0.5}{420} \approx 0.8333, \quad Q = \frac{665}{700} = 0.95$$



$$OEE \approx 0.875 \times 0.8333 \times 0.95 \approx 0.6927$$

**Function node code:**

```javascript
// Inputs expected on msg.payload (times in seconds, counts as integers)
const IDEAL_CYCLE_SEC = 30;          // 0.5 min per piece
const p = msg.payload;

if (!p || p.PlannedTimeSec <= 0 || p.RunTimeSec <= 0 || p.TotalCount <= 0) {
    node.warn("Insufficient data for OEE calculation");
    return null;                     // drop message safely
}

const A = p.RunTimeSec / p.PlannedTimeSec;
const P = Math.min(1, (p.TotalCount * IDEAL_CYCLE_SEC) / p.RunTimeSec);
const Q = p.GoodCount / p.TotalCount;

msg.payload = {
    timestamp: new Date().toISOString(),
    availability: Number(A.toFixed(4)),
    performance:  Number(P.toFixed(4)),
    quality:      Number(Q.toFixed(4)),
    oee:          Number((A * P * Q).toFixed(4))
};
return msg;
```

**Output:** published MQTT payload for the worked numbers:

```json
{
  "timestamp": "2026-11-24T07:30:00.000Z",
  "availability": 0.875,
  "performance": 0.8333,
  "quality": 0.95,
  "oee": 0.6927
}
```

**Analog scaling helper:** many PLC analog inputs arrive as normalized raw integers. Siemens S7-1200 and S7-1500 analog modules commonly use a nominal range of 0 to 27648, but this varies by module and vendor. The linear scaling is:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}} \cdot (EU_{max} - EU_{min})$$

For a 4 to 20 mA pressure transmitter spanning 0 to 10 bar with a raw reading of 13824 (half of 27648), $EU = 0 + \frac{13824 - 0}{27648 - 0} \cdot 10 = 5$ bar. Confirm the raw range in the module documentation.

### Worked Example 4: Low-Code SCADA With Scripting

In Ignition (8.x), a tag change script runs when a tag value changes. This example logs a motor fault event to a SQL database. Behavior and function signatures may differ between versions.

```python
# Tag Change Script on tag: [default]Line1/M101/Fault
def valueChanged(tag, tagPath, previousValue, currentValue,
                 initialChange, missedEvents):
    if initialChange:
        return                      # ignore the first value on subscription

    # Rising edge: fault became active
    if currentValue.value and not previousValue.value:
        logger = system.util.getLogger("MotorFaults")
        logger.warn("Fault raised on %s" % tagPath)
        system.db.runPrepUpdate(
            "INSERT INTO motor_fault_log (tag_path, fault_time) "
            "VALUES (?, ?)",
            [str(tagPath), system.date.now()],
            "PlantDB")
```

The same pattern, "configure visually, script the exception", applies in most low-code SCADA platforms. Prefer parameterized queries as shown, which prevent SQL injection.

### Worked Example 5: AI-Assisted Authoring With Guardrails

**Example prompt:**

```text
Write an IEC 61131-3 Structured Text function block FB_Valve.
Inputs: OpenCmd (BOOL), CloseCmd (BOOL), OpenLS (BOOL), CloseLS (BOOL),
        FaultReset (BOOL), TravelTimeout (TIME).
Outputs: OpenSol (BOOL), CloseSol (BOOL), Fault (BOOL).
Rules: no pointers, no dynamic memory, no global variables,
       solenoids must never be energized together, fault if the limit
       switch is not reached within TravelTimeout, fault latches until reset.
Use TON timers only. Add a comment header for each section.
```

**Mandatory verification workflow:**

```mermaid
flowchart LR
    A["Prompt with interface and rules"] --> B["LLM draft"]
    B --> C["Compile in target IDE"]
    C -->|errors| A
    C -->|ok| D["Static analysis and rule check"]
    D --> E["Simulation and unit tests"]
    E --> F["Human code review"]
    F -->|rejected| A
    F -->|approved| G["Controlled download with change record"]
```

**Review checklist for generated logic:**

- Mutual exclusion of opposing outputs is enforced in logic, not just assumed.
- Behavior on power-up, mode change, and fault reset is defined.
- Timers use sensible defaults and are not reset by unrelated conditions.
- No hidden dependence on scan order or on undefined initial values.
- Comments describe the actual behavior, not the intended behavior.

### Governance, Safety, and Security

#### Functional Safety

Standard LCNC tools are generally not a substitute for safety-rated development. Safety functions (emergency stop, light curtains, safe torque off) must follow the applicable standards (for example IEC 61508, IEC 61511 for process industries, and ISO 13849 or IEC 62061 for machinery) and use certified safety controllers and function blocks. Generated or visually assembled logic that touches safety functions needs the same verification and validation as hand-written logic, and may require a certified tool chain.

#### Cybersecurity

Align with IEC 62443 concepts: network segmentation, least privilege, and defense in depth.

| Risk | Mitigation |
| --- | --- |
| Flow editor exposed to the network | Enable authentication on the editor and admin API, bind to a management network, use TLS |
| Credentials in flow files or scripts | Use the tool's encrypted credential store or a secrets manager, never plain text in exported flows |
| Unauthenticated protocols (for example plain Modbus TCP) | Isolate on a dedicated segment and prefer OPC UA with security policies where supported |
| Write access from business tools to controllers | Gate through an authorized service with validation, range limits, and PLC-side interlocks |
| Untrusted community nodes or packages | Review, pin versions, and mirror to an internal repository |

#### Change Management and Citizen-Developer Governance

- Define who may build what: for example, operators build dashboards, controls engineers build PLC logic, and IT builds integrations.
- Maintain an approved library and template catalog and a review gate before production deployment.
- Record every change to controller logic, flows, and scripts with an owner and rationale.
- Establish a center of excellence that owns standards, training, and tool selection.

### Testing and Version Control

| Practice | Description | Examples |
| --- | --- | --- |
| Simulation | Run logic against a simulated controller or plant model before commissioning | PLCSIM Advanced, Logix Echo, CODESYS Control simulation, Factory I/O |
| Unit testing | Automate tests of function blocks | TIA Portal Test Suite, CODESYS Test Manager, TcUnit for TwinCAT (availability varies by version) |
| Text-based source control | Store exported text formats (PLCopen XML, vendor text exports, flow JSON, scripts) in Git | Git plus a diff-friendly export; vendor version control interfaces where available |
| Asset change detection | Detect unauthorized or unrecorded changes in controllers | Dedicated change-management and backup tools |
| Regression tests for generators | Compare generated output against approved golden files | Simple diff in CI |

A practical CI pipeline for the generator in Example 1 regenerates the XML on every commit to `motors.csv`, diffs it against the approved baseline, imports it into a simulated project, and runs unit tests before any human approves a download.

### Selection and Decision Framework

```mermaid
flowchart TD
    A["New automation requirement"] --> B{"Safety-related function?"}
    B -->|Yes| C["Certified safety tools and full lifecycle process"]
    B -->|No| D{"Hard real-time or deterministic?"}
    D -->|Yes| E["PLC runtime: graphical IEC 61131-3 plus reusable libraries"]
    D -->|No| F{"Repetitive across many assets?"}
    F -->|Yes| G["Model-driven generation with templates"]
    F -->|No| H{"Data movement or visualization?"}
    H -->|Data movement| I["Flow-based or edge platform"]
    H -->|Visualization| J["Low-code SCADA or HMI"]
    H -->|Human workflow| K["Business-process LCNC"]
    E --> L["Review, test, deploy under change control"]
    G --> L
    I --> L
    J --> L
    K --> L
    C --> L
```

**Evaluation criteria:**

| Criterion | Questions to ask |
| --- | --- |
| Determinism | Does it run inside the controller scan or on a best-effort host? |
| Protocol support | Does it support the plant's protocols (OPC UA, S7, EtherNet/IP, Modbus, MQTT)? |
| Scalability | How does licensing and performance behave at tens of thousands of tags? |
| Openness | Can logic and configuration be exported, diffed, and migrated? |
| Security | Authentication, role-based access, audit logging, patch cadence |
| Lifecycle | Vendor roadmap, long-term support, and community health |
| Skills fit | Can the team that will maintain it actually use it? |
| Total cost | License, hardware, training, template upkeep, and support |

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Generated XML fails to import | Vendor dialect differences or missing required elements | Export a reference project from the tool and mirror its structure |
| Flow tool misses fast events | Polling interval slower than event duration | Move edge detection into the PLC and publish latched or counted events |
| Duplicate alarms or tickets | No de-duplication on rising edges | Trigger on edge transitions with a hold-off timer and unique event IDs |
| Wrong engineering values | Mismatch between assumed and actual raw range | Verify module scaling and apply clamping and sanity limits |
| Dashboard shows stale values | Lost connection with no quality indication | Propagate tag quality and timestamps, and display a stale-data indicator |
| Template change breaks many instances | Unversioned shared library | Version libraries and migrate instances in controlled batches |
| Shadow automations nobody owns | Uncontrolled citizen development | Registry of automations with named owners and periodic review |
| Unexpected PLC behavior after AI-generated code | Unverified assumptions in the draft | Enforce the compile, analyze, simulate, review workflow |

### Best Practices

- Keep the PLC authoritative for control and interlocks, and use LCNC layers for visibility, integration, and workflow.
- Standardize function block interfaces before generating anything at scale.
- Treat templates, generators, flows, and scripts as software: version, review, test, and document them.
- Separate read paths (monitoring) from write paths (commands) and protect write paths with validation and role checks.
- Include data quality (timestamp and status) in every published value.
- Start with a pilot on a non-critical line, measure the gain $G$, and refine standards before scaling.
- Plan an exit path by keeping data models and logic in portable, exportable formats where possible.

**Key Points**

- LCNC in industrial automation spans graphical PLC languages, code generation, flow-based integration, low-code SCADA, edge platforms, business workflows, and AI-assisted authoring.
- Deterministic and safety-related logic stays in the certified PLC runtime. LCNC tools add speed and reach in the layers above it.
- Model-driven generation yields the largest gains when assets are repetitive and interfaces are standardized.
- Flow-based tools are excellent for protocol bridging and data pipelines but need security hardening and are not real-time.
- AI-generated logic is a draft that must pass compilation, analysis, simulation, and human review.
- Governance (ownership, change control, security, testing) determines whether LCNC delivers value or creates unmanaged risk.

**Conclusion**

Low-code and no-code tools extend the PLC programming tradition of making automation accessible to more people, but they shift effort from writing code to designing standards, templates, and guardrails. Teams that pair a disciplined control layer with carefully governed LCNC tools above it can deliver faster, with more consistent results, without compromising determinism, safety, or security.

**Related Topics**

- IEC 61131-3 function block library design and standardization
- PLCopen XML structure and vendor dialect handling
- Engineering automation APIs (TIA Portal Openness, TwinCAT Automation Interface, CODESYS scripting)
- Node-RED security hardening and deployment patterns
- OPC UA information modeling and companion specifications
- MQTT and Sparkplug B for industrial data publishing
- Unified Namespace architecture
- Industrial Edge platform application development
- IEC 62443 cybersecurity for automation systems
- Virtual commissioning and digital twins
- PLC unit testing and continuous integration
- LLM-assisted PLC code generation and verification
- Functional safety lifecycle (IEC 61508 and IEC 61511)