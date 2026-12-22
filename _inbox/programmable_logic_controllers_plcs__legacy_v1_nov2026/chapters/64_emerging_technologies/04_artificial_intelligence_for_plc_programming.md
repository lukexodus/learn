## Artificial Intelligence for PLC Programming


### Overview

**Artificial intelligence for PLC programming** means using machine-learning models, mainly large language models (LLMs) and agents built on them, to help create, review, test, document, migrate, and troubleshoot programmable logic controller software. The AI works on the engineering side: it drafts and analyzes code that a human then verifies and deploys. This is different from running machine-learning models inside the control loop, such as anomaly detection or predictive maintenance, which is a separate topic.

Typical uses are drafting Structured Text (ST) or function blocks from a written specification, explaining inherited code, generating test cases and documentation, converting between platforms, and building project structures from electrical or process data. Tools range from general chat assistants to AI agents that work directly inside a vendor's engineering environment.

**Key Points**

- Text-based languages such as ST and SCL suit LLMs best. Graphical languages (LAD, FBD) require a text representation such as an XML export.
- Vendors now ship AI assistants inside TIA Portal, FactoryTalk Design Studio, TwinCAT, and CODESYS.
- The Model Context Protocol (MCP) lets an LLM use an IDE's commands as tools, which is the basis of agentic workflows.
- LLM output can compile and still be functionally wrong, unsafe, or specific to the wrong vendor dialect.
- AI speeds up drafting. It does not remove the need for compile checks, static analysis, simulation, human review, and management of change.
- Safety functions need a qualified safety lifecycle. AI should not be treated as an author of safety logic.

### Why AI Is Entering PLC Engineering

- **Complexity versus schedule**: PLC projects are growing in complexity while the time allocated for engineering them is compressed by shorter machine development cycles and competitive pressure. [codesys](https://api-de.codesys.com/fileadmin/user_upload/CODESYS_Group/Download/Whitepaper/Whitepaper-CODESYS-Development-System-MCP-Server-en.pdf)
- **Repetitive work**: tag lists, device configuration, standard blocks, documentation, and HMI screens follow patterns that AI handles well.
- **Language fit**: Structured Text is text-based and most similar to popular high-level languages, which makes it suitable for code generation. [arxiv](https://ar5iv.labs.arxiv.org/html/2410.14209)
- **Skills and knowledge access**: assistants can search product documentation and explain unfamiliar code or error messages.
- **Tooling readiness**: open interfaces such as MCP and XML project exports give models a controlled way to read and change projects.

### AI Across the Engineering Lifecycle

| Phase | Typical AI Tasks | Main Risk |
| --- | --- | --- |
| Requirements | Turn narrative specs into structured requirements and I/O lists | Misread or invented requirements |
| Design | Propose state machines, interfaces, and module structure | Wrong assumptions about the physical process |
| Coding | Draft ST/SCL, function blocks, add-on instructions, and ladder routines | Incorrect logic, hallucinated instructions, dialect errors |
| Review | Explain code, find smells, check against coding standards | False confidence, missed defects |
| Testing | Generate test cases and simulation scenarios | Tests that mirror the same misunderstanding as the code |
| Documentation | Produce descriptions, cause-and-effect tables, I/O documentation | Stale or inaccurate text |
| Commissioning | Interpret diagnostics, correlate alarms with logic | Wrong root cause, unsafe online changes |
| Migration | Convert between languages or platforms | Semantic differences in timers, data types, and scan order |
| HMI and configuration | Generate screens, device configuration, and tags | Inconsistency with the control code |

### Tool Categories and Current Offerings

#### Vendor Assistants Integrated into Engineering Software

- **Siemens Eigen Engineering Agent for TIA Portal**: Siemens describes it as production-ready and available to the more than 600,000 users of TIA Portal. It was piloted with more than 100 companies in 19 countries. It can write PLC code, create HMI visualizations, and configure devices while taking the full project context into account. It can read electrical schematic files in XML and AML formats, resolve inconsistencies, and generate PLC data from the electrical topology. Generated projects follow the Siemens Automation Framework, a best-practice reference for structuring TIA Portal projects. Siemens advertises up to 50% higher efficiency. That figure is a vendor claim [Unverified], so validate it against your own projects. Independent sources also describe an Engineering Copilot TIA preview that generates SCL and test cases [Unverified, third-party description]. [Please use another Browser +5](https://press.siemens.com/global/en/pressrelease/siemens-brings-ai-physical-world-eigen-engineering-agent)
- **Rockwell FactoryTalk Design Studio Copilot**: It uses generative AI to process natural language and help create PLC code. Prompt examples cover creating ladder diagram or structured text routines and add-on instructions, and the user should send an update command after manually changing the project so the assistant has a current representation. Project search and code generation are limited to Core entitlement users and must be enabled. The Copilot can explain, but cannot modify, safety-related PLC code and device configuration. Rockwell warns that it may display inaccurate information and that responses should be verified against the online help. [design studio +4](https://www.rockwellautomation.com/en-us/products/software/factorytalk/design-studio.html)
- **Beckhoff TwinCAT 3 CoAgent for Engineering (TE1700)**: It is integrated into the TwinCAT 3 XAE Shell and supports PLC programming, I/O configuration, and HMI design. It supports various large language models, from cloud-based to local, and can search the Beckhoff Information System documentation. A separate CoAgent for Operations targets service and maintenance staff during machine operation. [TwinCAT CoAgent: AI-based digital assistant for engineering and operation +2](https://www.beckhoff.com/et-ee/products/automation/twincat-projects-with-ai-supported-engineering/)
- **CODESYS Development System MCP Server**: described in detail in the next section.
- **Schneider Electric**: a PLC Code Generation Copilot is reported [Unverified, from a third-party overview].

#### General-Purpose AI Code Editors

Editors such as GitHub Copilot and Cursor work on text files. They suit ST in CODESYS or TwinCAT projects under version control, SCL exported from TIA Portal, or Siemens SIMATIC AX, and they help little with graphical ladder inside binary project files. One vendor notes that such extensions cannot talk to CODESYS, TwinCAT, or TIA Portal directly because those IDEs lack an extension API of the VS Code kind. [plccode](https://plccode.ai/best-ai-tools-for-plc-programming-compared)[plc-assist](https://www.plc-assist.com/copilot-for-plc)

#### Independent Project-Reading Tools

Several third-party products import project files and index routines, tags, and comments so the model can answer questions across the whole program. One example advertises ingesting complete Studio 5000, TIA Portal, and CODESYS V3 projects and confirming root causes against live tag values from the running controller. Feature claims in this category are marketing statements [Unverified], and live-controller access needs strict access control. [plcs](https://www.plcs.ai/)

#### Research Systems

- **LLM4PLC**: A user-guided iterative pipeline that uses grammar checkers, compilers, and SMV verifiers to guide the LLM's generation. The authors report a survey-of-experts code quality score rising from 2.25 to 7.75 out of 10. [arxiv](https://arxiv.org/html/2401.05443v1)[arxiv](https://arxiv.org/pdf/2401.05443v1.pdf)
- **Agents4PLC**: A multi-agent framework for closed-loop PLC code generation and verification. It verifies the generated code itself, whereas LLM4PLC verified the specification at the design level. [arxiv](https://arxiv.org/abs/2410.14209v2)[arxiv](https://arxiv.org/html/2410.14209v1)
- **AutoPLC**: Aims at vendor-aware ST and reports that a general model reached only 27% on TIA Portal and 58% on CODESYS in its benchmark, while AutoPLC reached a 78% formal verification pass rate on the Agents4PLC benchmark of 23 tasks. These figures come from specific benchmarks and vary with model, version, and task set. [arxiv](https://arxiv.org/html/2412.02410v2)

### Text Representations: What the AI Can Read and Write

An LLM needs text. The practical question for every platform is which text representation the tool exposes.

| Platform | Textual Forms | Notes |
| --- | --- | --- |
| Siemens TIA Portal | SCL source, SimaticML XML, S7DCL (from V20) | For LAD and FBD, the AI needs a text representation, which is SimaticML XML or, from V20, the textual S7DCL source. |
| CODESYS | ST text, PLCopen XML | PLCopen XML is the text form for graphical languages in CODESYS. |
| Rockwell Studio 5000 | L5X export, ST routines | L5X is an XML export used by project-reading tools. |
| Beckhoff TwinCAT | ST text in project files | Text-based project files suit version control. |
| IEC 61499 (4diac) | XML type and system files | Text exchange format by design. [anyautomation](https://anyautomation.ch/en/ai-plc-programming)[anyautomation](https://anyautomation.ch/en/ai-plc-programming) |

### Agentic Engineering with the Model Context Protocol

The **Model Context Protocol (MCP)** is an open protocol for communication between AI applications and external tools. An MCP server exposes functions of an application as *tools* with defined inputs and outputs. An MCP client, usually an AI application hosting an LLM, calls those tools and receives results.

The CODESYS Development System MCP Server implements this protocol as an add-on integrated into the IDE and exposes the IDE's command infrastructure as tools, giving a connected LLM structured access to project contents, programming objects, libraries, and compiler diagnostics. Changes the model makes are immediately visible in the open editor for the engineer to check. The AI can read project structures, generate POUs, modify code, analyze compiler messages, and suggest corrections, and the vendor stresses that engineering remains the engineer's responsibility. [codesys](https://api-de.codesys.com/fileadmin/user_upload/CODESYS_Group/Download/Whitepaper/Whitepaper-CODESYS-Development-System-MCP-Server-en.pdf)[codesys](https://www.codesys.com/landing-page-ai-sps-2026/)

Practical facts about that product:

- It requires CODESYS V3.5 SP22 or later and is licensed through the CODESYS Professional Developer Edition bundle. [codesys](https://us.codesys.com/products/engineering/ai-supported-engineering)
- It currently supports Structured Text only. Graphical-language objects can be read but not created or changed. [helpme-codesys](https://content.helpme-codesys.com/ja/CODESYS%20Development%20System%20MCP%20Server/_idemcp_start_page.html)
- The vendor recommends file-based project storage with a version control system such as Git, because CODESYS V3 has limited options for undoing changes. [helpme-codesys](https://content.helpme-codesys.com/ja/CODESYS%20Development%20System%20MCP%20Server/_idemcp_start_page.html)
- Disabling the MCP tools with write access turns it into a read-only assistant, which gives value with no risk of project changes. [codesys](https://api-de.codesys.com/fileadmin/user_upload/CODESYS_Group/Download/Whitepaper/Whitepaper-CODESYS-Development-System-MCP-Server-en.pdf)
- The vendor reports data exchange with Claude Desktop and OpenAI models, and a research project that uses local LLMs on Intel OpenVINO so that source code and prompts stay inside the organization. [codesys](https://us.codesys.com/products/engineering/ai-supported-engineering)

```mermaid
flowchart LR
    ENG["Engineer"] <--> CLIENT["AI client with LLM"]
    CLIENT <-->|"MCP: tool calls and results"| SRV["MCP server inside the engineering IDE"]
    SRV <--> IDE["IDE: project tree, POUs, libraries, compiler"]
    IDE <--> PRJ["Project files under version control"]
    IDE -.->|"no direct path in this design"| PLC["Production controller"]
```

The dashed line reflects a recommended design choice. Keep the AI's tools away from download or online-change functions on production controllers.

### The AI-Assisted Engineering Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" font-family="Arial, Helvetica, sans-serif">
<title>AI-Assisted PLC Engineering Loop (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" stroke="#bdbdbd" />
<text x="380" y="30" font-size="16" font-weight="bold" text-anchor="middle" fill="#212121">AI-Assisted PLC Engineering Loop (svg_diagram)</text>
<rect x="30" y="60" width="180" height="70" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="120" y="90" font-size="13" font-weight="bold" text-anchor="middle" fill="#e65100">1. Context Pack</text>
<text x="120" y="110" font-size="11" text-anchor="middle" fill="#212121">I/O list, rules, libraries</text>
<rect x="290" y="60" width="180" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="380" y="90" font-size="13" font-weight="bold" text-anchor="middle" fill="#0d47a1">2. AI Generation</text>
<text x="380" y="110" font-size="11" text-anchor="middle" fill="#212121">ST or SCL, FBs, tests</text>
<rect x="550" y="60" width="180" height="70" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="640" y="90" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e20">3. Build and Analyze</text>
<text x="640" y="110" font-size="11" text-anchor="middle" fill="#212121">compiler, static analysis</text>
<rect x="550" y="230" width="180" height="70" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="640" y="260" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e20">4. Simulate and Test</text>
<text x="640" y="280" font-size="11" text-anchor="middle" fill="#212121">digital twin, test suite</text>
<rect x="290" y="230" width="180" height="70" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="380" y="260" font-size="13" font-weight="bold" text-anchor="middle" fill="#e65100">5. Human Review</text>
<text x="380" y="280" font-size="11" text-anchor="middle" fill="#212121">author and peer checklist</text>
<rect x="30" y="230" width="180" height="70" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="120" y="260" font-size="13" font-weight="bold" text-anchor="middle" fill="#e65100">6. Controlled Release</text>
<text x="120" y="280" font-size="11" text-anchor="middle" fill="#212121">MOC, FAT, SAT, Git tag</text>
<line x1="210" y1="95" x2="288" y2="95" stroke="#455a64" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="95" x2="548" y2="95" stroke="#455a64" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="130" x2="640" y2="228" stroke="#455a64" stroke-width="2" marker-end="url(#arr)" />
<line x1="550" y1="265" x2="472" y2="265" stroke="#455a64" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="265" x2="212" y2="265" stroke="#455a64" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="228" x2="380" y2="132" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="392" y="184" font-size="11" fill="#c62828">defects: refine context</text>
<rect x="30" y="334" width="700" height="44" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="380" y="361" font-size="12" text-anchor="middle" fill="#263238">Audit trail: model and version, prompts, diffs, test evidence, approvals</text>
<text x="380" y="404" font-size="11" text-anchor="middle" fill="#455a64">Blue: AI-assisted. Green: automated checks. Orange: human-controlled.</text>
</svg>

A closed loop between generation and automated checking is the pattern behind both research frameworks and vendor agents:

```mermaid
sequenceDiagram
    participant E as Engineer
    participant A as AI agent
    participant T as Toolchain and static analysis
    participant S as Simulation and tests
    E->>A: Requirement, context pack, constraints
    A->>A: Plan units and interfaces
    A->>T: Generate code and request build
    T-->>A: Compiler messages and findings
    A->>A: Fix and rebuild within a bounded number of iterations
    A->>S: Run test suite
    S-->>A: Failures with traces
    A->>E: Proposed diff, tests, assumptions, open questions
    E->>E: Review against checklist
    E-->>A: Accept, change, or reject
```

Syntax checking ensures generated ST is executable, while functional verification ensures that the code realizes the expected behavior and avoids logic flaws. A compiler pass proves only the first of the two. [arxiv](https://arxiv.org/pdf/2410.14209)

### Context Engineering and Prompting

LLMs do not know your machine. They know only what is in the prompt and the project context. A strong context pack states:

- **Target platform and version**: vendor, IDE version, language dialect, and standard library.
- **Language and style rules**: ST or SCL, naming convention, comment rules, forbidden constructs.
- **Interfaces**: signal list with names, types, units, and polarity (normally open or closed, active-high or low).
- **Behavior**: states, transitions, timing values, interlocks, and start-up and fault behavior.
- **Existing library blocks to reuse**, so the AI does not rewrite them.
- **Non-goals**: for example, that safety functions are out of scope.
- **Acceptance tests**: scenarios and expected outputs.

**Example**

```text
Role: You are helping me write portable IEC 61131-3 Structured Text for CODESYS V3.5.

Task: Write function block FB_FillControl that fills a tank.

Rules:
- No WHILE or REPEAT loops. No vendor-specific instructions beyond TON and R_TRIG.
- Call timers and edge detectors every scan, outside any CASE branch.
- Use an INT state variable with named comments (0 idle, 1 filling, 2 done, 3 fault).
- All outputs are assigned every scan from the state.

Signals:
- Enable (BOOL), StartCmd (BOOL, rising edge starts), AbortCmd (BOOL, also acknowledges faults)
- LevelLow, LevelHigh (BOOL, TRUE when liquid covers the sensor)
- SensorFault (BOOL), FillTimeout (TIME, default 120 s)
- InletValve, Filling, Done, Alarm (BOOL), AlarmCode (INT)

Behavior:
- Start only when Enable, not LevelHigh, no sensor fault, and sensors plausible.
- LevelHigh TRUE with LevelLow FALSE is a sensor inconsistency fault.
- Fill timeout, sensor fault, or inconsistency latch a fault until AbortCmd with healthy sensors.

Out of scope: overfill protection (hardwired separately). Do not implement any safety function.
Return: the function block, then a list of assumptions and open questions.
```

### Worked Example: Reviewing an AI-Drafted Function Block

The following function block is the kind of result a good prompt should produce. It is written in portable ST. The signal polarity and timing are assumptions to confirm for your plant.

**Example**

```iecst
FUNCTION_BLOCK FB_FillControl
VAR_INPUT
  Enable      : BOOL;              // permissive from the sequence logic
  StartCmd    : BOOL;              // rising edge requests a fill
  AbortCmd    : BOOL;              // stops a fill and acknowledges a fault
  LevelLow    : BOOL;              // TRUE when liquid covers the low sensor
  LevelHigh   : BOOL;              // TRUE when liquid covers the high sensor
  SensorFault : BOOL;              // diagnostic fault from the I/O module
  FillTimeout : TIME := T#120S;
END_VAR
VAR_OUTPUT
  InletValve  : BOOL;
  Filling     : BOOL;
  Done        : BOOL;
  Alarm       : BOOL;
  AlarmCode   : INT;               // 0 none, 1 timeout, 2 sensors inconsistent, 3 sensor fault, 4 invalid state
END_VAR
VAR
  State        : INT := 0;         // 0 idle, 1 filling, 2 done, 3 fault
  rtStart      : R_TRIG;
  tonTimeout   : TON;
  Inconsistent : BOOL;
END_VAR

// Edge detector and timer are evaluated every scan, outside the CASE statement
rtStart(CLK := StartCmd);
Inconsistent := LevelHigh AND NOT LevelLow;
tonTimeout(IN := (State = 1), PT := FillTimeout);

CASE State OF
  0: // idle
    IF rtStart.Q AND Enable AND NOT LevelHigh AND NOT SensorFault AND NOT Inconsistent THEN
      AlarmCode := 0;
      State := 1;
    END_IF;

  1: // filling
    IF AbortCmd OR NOT Enable THEN
      State := 0;
    ELSIF SensorFault THEN
      AlarmCode := 3;
      State := 3;
    ELSIF Inconsistent THEN
      AlarmCode := 2;
      State := 3;
    ELSIF LevelHigh THEN
      State := 2;
    ELSIF tonTimeout.Q THEN
      AlarmCode := 1;
      State := 3;
    END_IF;

  2: // done
    IF AbortCmd OR NOT LevelHigh THEN
      State := 0;
    END_IF;

  3: // fault, latched until acknowledged with healthy sensors
    IF AbortCmd AND NOT SensorFault AND NOT Inconsistent THEN
      State := 0;
    END_IF;

ELSE
  AlarmCode := 4;
  State := 3;
END_CASE;

// Outputs are derived from the state every scan
InletValve := (State = 1);
Filling    := (State = 1);
Done       := (State = 2);
Alarm      := (State = 3);
END_FUNCTION_BLOCK
```

This block is not a safety function. An independent high-high level device wired to the valve circuit or to a safety system must protect against overfill.

#### Defects a Reviewer Should Look For

| Defect Pattern | Why It Occurs in AI Output | Where This Block Handles It |
| --- | --- | --- |
| Timer or edge detector called only inside one CASE branch | Models write code like software with function calls on demand, not like scan-based code | Both are called every scan before the CASE |
| Missing ELSE for invalid states | Models skip defensive branches | ELSE sets a fault with code 4 |
| Assumed sensor polarity | The prompt did not state it | Signals are documented as TRUE when covered, to be confirmed |
| Outputs left set when state changes | Outputs assigned inside branches only | Outputs are derived from State every scan |
| Implausible sensor combinations ignored | No domain knowledge | Inconsistency check and fault state |
| Fault cannot be cleared or clears itself | Latching logic is omitted | Fault latches until AbortCmd with healthy sensors |
| Magic numbers | Convenience | Timeout is a parameter with a default |

#### Property-Based Test Against a Reference Model

Generated code and generated tests can share the same misunderstanding. A reference model and invariant checks written by a human, or reviewed by one, give an independent check. The following Python outline defines a model of the same behavior and checks invariants over random input sequences. In CI, replace the model with an adapter that applies inputs to the PLC simulator and reads outputs once per scan.

**Example**

```python
from dataclasses import dataclass
from hypothesis import given, settings, strategies as st


@dataclass
class Out:
    valve: bool
    done: bool
    alarm: bool
    code: int


class FillModel:
    """Reference model of FB_FillControl. One call to scan() equals one PLC scan."""

    def __init__(self, scan_ms=100, timeout_ms=5_000):
        self.state = 0
        self.code = 0
        self.timer_ms = 0
        self.prev_start = False
        self.scan_ms = scan_ms
        self.timeout_ms = timeout_ms

    def scan(self, enable, start, abort, low, high, fault) -> Out:
        rising = start and not self.prev_start
        self.prev_start = start
        inconsistent = high and not low
        self.timer_ms = self.timer_ms + self.scan_ms if self.state == 1 else 0
        timed_out = self.timer_ms >= self.timeout_ms

        if self.state == 0:
            if rising and enable and not high and not fault and not inconsistent:
                self.code, self.state = 0, 1
        elif self.state == 1:
            if abort or not enable:
                self.state = 0
            elif fault:
                self.code, self.state = 3, 3
            elif inconsistent:
                self.code, self.state = 2, 3
            elif high:
                self.state = 2
            elif timed_out:
                self.code, self.state = 1, 3
        elif self.state == 2:
            if abort or not high:
                self.state = 0
        elif self.state == 3:
            if abort and not fault and not inconsistent:
                self.state = 0
        else:
            self.code, self.state = 4, 3
        return Out(self.state == 1, self.state == 2, self.state == 3, self.code)


inputs = st.tuples(*[st.booleans()] * 6)


@settings(max_examples=300)
@given(st.lists(inputs, min_size=1, max_size=400))
def test_invariants(sequence):
    dut = FillModel()        # in CI, wrap the PLC simulator behind the same scan() interface
    open_scans = 0
    for enable, start, abort, low, high, fault in sequence:
        out = dut.scan(enable, start, abort, low, high, fault)
        inconsistent = high and not low
        if out.valve:
            assert enable and not fault and not inconsistent and not high
            assert not out.alarm and not out.done
            open_scans += 1
        else:
            open_scans = 0
        assert open_scans <= dut.timeout_ms // dut.scan_ms + 1
        assert not (out.alarm and out.done)
```

**Output**

The following is illustrative:

```text
$ pytest -q test_fill_invariants.py
.                                                              [100%]
1 passed in 2.4s
```

Passing these tests shows the invariants hold for the sampled inputs. It does not prove the process behaves correctly. Formal verification and simulation with a process model provide stronger evidence.

### Verification and Governance

#### Layers of Verification

1. **Compile and static analysis**: enforce coding guidelines and detect code smells and duplication. CODESYS offers static analysis that includes quality checks on AI-generated code. [codesys](https://us.codesys.com/products/engineering/professional-developer-edition/)
2. **Unit tests and property tests**: automated checks of each function block.
3. **Simulation or digital twin**: CODESYS provides a simulation interface to validate control logic against a digital twin before the real machine is available. [codesys](https://us.codesys.com/products/engineering/professional-developer-edition/)
4. **Formal verification**: model checking for safety and liveness properties. LLM4PLC uses SMV verifiers in its pipeline. [arxiv](https://arxiv.org/html/2401.05443v1)
5. **Human review**: against a written checklist, by someone other than the person who wrote the prompt.
6. **Factory and site acceptance tests**: the same tests used for human-written code.
7. **Management of change**: documented approval before any change reaches a live controller.

AI-generated code needs this review because the model lacks plant knowledge that is not in the project. A model may be well integrated into the engineering tool and still not know physical facts, such as a mechanical dwell on a press that is not recorded anywhere in the project file. [mesengineer](https://www.mesengineer.com/2026/07/17/copilot-wrote-that-rung-a-review-framework-for-ai-generated-plc-logic/)

#### Risk Tiering

Use risk tiers to decide how much verification a given AI use requires. The tiers in the following diagram are an illustrative policy template [Inference] and should be adapted to the plant's own risk assessment.

```mermaid
flowchart TD
    Q["Proposed AI task"] --> A{"Touches a safety function or SIS logic?"}
    A -- "Yes" --> T3["Tier 3: AI for explanation and review only. Authoring follows the safety lifecycle"]
    A -- "No" --> B{"Could the output cause injury, plant damage, or product loss?"}
    B -- "Yes" --> T2["Tier 2: AI draft with simulation, independent review, and FAT"]
    B -- "No" --> C{"Does it change controller behavior at all?"}
    C -- "Yes" --> T1["Tier 1: AI draft with compile, static analysis, and peer review"]
    C -- "No" --> T0["Tier 0: documentation, explanation, and search. Spot-check output"]
```

Tool design supports this approach. Rockwell's Copilot, for example, can explain safety-related code and configuration but cannot modify it. [rockwellautomation](https://www.rockwellautomation.com/en-pr/docs/factorytalk-design-studio/current/contents-ditamap/getting-started/factorytalk-design-studio-copilot.html)

#### Quantifying Net Benefit and Residual Risk

The time saved by an AI draft is:

$$\Delta T = T_{manual} - \left( T_{prompt} + T_{review} + T_{rework} \right)$$

AI assistance helps only when $\Delta T > 0$ after review and rework are counted. The probability that a defect from AI generation reaches the plant is approximately:

$$P_{escape} = P_{gen} \cdot (1 - D_{review}) \cdot (1 - D_{test})$$

where $P_{gen}$ is the probability that a generated unit contains a defect, $D_{review}$ the detection rate of review, and $D_{test}$ the detection rate of testing. The formula assumes the two detection steps are independent, which is optimistic.

**Example**

With $P_{gen} = 0.30$, $D_{review} = 0.60$, and $D_{test} = 0.70$:

$$P_{escape} = 0.30 \cdot 0.40 \cdot 0.30 = 0.036$$

About 3.6% of generated units would still carry a defect. Raising the test detection rate to 0.90 lowers it to $0.30 \cdot 0.40 \cdot 0.10 = 0.012$. These values are illustrative, and real rates must be measured on your own projects.

### Common Failure Modes of LLM-Generated PLC Code

| Failure Mode | Description |
| --- | --- |
| Hallucinated instructions or libraries | The model invents functions or parameters that do not exist on the target platform. |
| Dialect mismatch | Vendors implement ST with proprietary extensions, custom syntax, and platform-specific execution semantics. |
| Misunderstanding of the scan cycle | Timers, counters, and edge detection are called conditionally or in the wrong place. |
| Wrong polarity and fail-safe assumptions | Normally closed versus normally open wiring is assumed. |
| Missing interlocks and fault paths | Only the happy path is generated. |
| Blocking constructs | Long loops or waits in a cyclic task. |
| Initialization and restart errors | Retained data, power-up state, and mode changes are ignored. |
| Data type issues | Overflow, implicit conversions, unit mixing, and time arithmetic mistakes. |
| Multiple writers | The same output assigned from several places. |
| Inconsistent naming and structure | Output does not follow the project's standards. |
| Plausible but unsafe behavior | Code compiles, passes naive tests, and still violates process constraints. |
| Non-reproducibility | Repeating a prompt can give different code. Keep records of the model and prompt used. [arxiv](https://arxiv.org/html/2412.02410v2) |

### Data Protection, Intellectual Property, and Security

- **Where the model runs**: cloud services send code and project data outside the plant. Beckhoff's CoAgent supports cloud-based and local models. CODESYS describes local-model operation so that source code and prompts never leave the organization. [beckhoff](https://www.beckhoff.com/da-dk/products/automation/twincat-projects-with-ai-supported-engineering/)[codesys](https://us.codesys.com/products/engineering/ai-supported-engineering)
- **Provider data handling**: check retention and training terms. Rockwell states that Copilot prompts are not visible to other members of the organization and are not used to train Azure OpenAI or Rockwell models. Terms differ between products and plans. [rockwellautomation](https://www.rockwellautomation.com/en-id/docs/factorytalk-design-studio/current/contents-ditamap/getting-started/factorytalk-design-studio-copilot.html)
- **Prompt injection**: text in project comments, HMI labels, imported documents, or tool results can contain instructions that a model may follow. Treat all content from outside the engineer's own prompt as untrusted.
- **Least privilege for tools**: give agents read-only tools by default. The CODESYS guidance of disabling write-access tools is a simple way to apply this. [codesys](https://api-de.codesys.com/fileadmin/user_upload/CODESYS_Group/Download/Whitepaper/Whitepaper-CODESYS-Development-System-MCP-Server-en.pdf)
- **Separation of environments**: AI tools should work on offline copies or engineering workstations, not directly on production controllers. Online changes require a human and an approved change.
- **Secrets and licenses**: never put passwords, certificates, or customer-confidential data into prompts. Check license terms of generated code and the model provider.
- **Secure development lifecycle**: AI-assisted software is still subject to IEC 62443-4-1 practices, supply-chain control, and audit logging.

### Standards and Regulatory Context

| Topic | Relevance |
| --- | --- |
| IEC 61131-3 | The language standard that all assistants target. Its fourth edition was published in May 2025. Vendor dialects still differ. |
| IEC 61508 and IEC 61511 | Functional safety lifecycles for programmable systems and for process-industry safety instrumented systems. |
| ISO 13849-1 | Safety-related parts of control systems for machinery. |
| IEC 62443 | Industrial cybersecurity, including secure development and zones and conduits. |
| ISA-88, PackML | Structural models that give the AI a pattern for state machines and modes. |
| GAMP 5, 21 CFR Part 11 | Validation and electronic-record rules in regulated industries. [Wikipedia](https://en.wikipedia.org/wiki/IEC_61131-3) |

IEC 61508-3 classifies software tools by their potential to introduce errors into the safety-related software. An AI code generator whose output is not independently verified would raise the same concern as any unverified code-generating tool [Inference]. Safety-related use needs an explicit tool-confidence argument and independent verification.

### Beyond Code Generation: Other Practical Uses

- **Explaining legacy code**: summarizing structure, finding where a tag is used, and generating readable descriptions. Siemens notes that its agent explains what it finds and not only what it builds. [siemens](https://www.siemens.com/en-us/company/insights/industrial-ai-changes-automation-engineers-work/)
- **ECAD to project generation**: The Siemens agent detects inconsistencies in electrical data, adds devices to the project, configures connections, and generates PLC tags grounded in the actual hardware topology. [siemens](https://press.siemens.com/global/en/pressrelease/siemens-takes-ai-physical-world-next-level-two-new-eigen-engineering-agent)
- **Test and documentation generation**: test cases, cause-and-effect matrices, I/O lists, and operating descriptions.
- **HMI work**: screen generation and legacy HMI migration. Beckhoff highlights HMI control design in CoAgent, with the user verifying results. [beckhoff](https://www.beckhoff.com/da-dk/products/automation/twincat-projects-with-ai-supported-engineering/)
- **Troubleshooting**: relating alarms and tag values to logic. Use read-only data access and require engineer confirmation before any change.
- **Migration and translation**: language conversion (ladder to ST) and platform conversion. Check timer resolution, data type sizes, scan order, and retentive behavior, because equivalent-looking code can behave differently.
- **Documentation search**: CoAgent gives direct access to the Beckhoff Information System documentation. [beckhoff](https://www.beckhoff.com/et-ee/products/automation/twincat-projects-with-ai-supported-engineering/)

### Practical Workflow

1. **Prepare the context pack**: I/O list, naming rules, library inventory, process description, and the test scenarios.
2. **Choose the mode**: start read-only (explain, review). Allow writes only on a copy under version control.
3. **Generate small units**: one function block or add-on instruction at a time, with a defined interface.
4. **Build and analyze**: compile, run static analysis, and fix findings.
5. **Test**: unit tests, property tests, and simulation scenarios, written or reviewed by a human.
6. **Review**: apply a checklist covering interlocks, fault handling, initialization, timing, and naming.
7. **Commit with provenance**: record the tool and model used and the evidence.
8. **Release through change control**: FAT, SAT, backups, and rollback plan.
9. **Learn**: record defects found in AI output and update the context pack and rules.

**Example**

```text
feat(fill): add FB_FillControl with timeout and sensor plausibility checks

AI-Assisted: yes
AI-Tool: <tool and version>
Model: <model identifier>
Reviewed-by: <engineer>
Tests: tests/test_fill_invariants.py (300 examples), FAT checklist FAT-014
```

#### Connecting an AI Client to an IDE through MCP

The configuration format depends on the client application, and the launch command and arguments come from the vendor's documentation. The following skeleton uses placeholders only.

**Example**

```json
{
  "mcpServers": {
    "plc-ide": {
      "command": "<path to the vendor's MCP server launcher>",
      "args": ["<arguments from the vendor documentation>"],
      "env": {}
    }
  }
}
```

Start with the server's read-only tools enabled and write tools disabled. Enable writes only for a working copy that is under version control.

### Skills and Team Practices

- **Fundamentals still matter**: reviewers need solid IEC 61131-3, process, and safety knowledge to find mistakes. A copilot shortens drafting time and increases the need for review skill.
- **Reuse before generate**: prefer approved library blocks. Siemens points to its Automation Framework as a best-practice structure that generated projects follow. Company standards give the AI guardrails. [siemens](https://press.siemens.com/global/en/pressrelease/siemens-takes-ai-physical-world-next-level-two-new-eigen-engineering-agent)
- **Small, testable units**: short function blocks with clear interfaces are easier to prompt and verify.
- **Reproducibility**: record the model, settings, and prompts, and keep the human-reviewed result, not the chat log, as the source of truth.
- **Training**: teach staff the failure modes, prompt structure, and data-handling rules.
- **Measure**: first-compile success rate, review findings per unit, rework time, test pass rate, escaped defects, and commissioning time.

### Limitations and Outlook

**Limitations**

- Models do not understand the physical plant unless it is described, and tests mirror what the prompt contains.
- Graphical languages and proprietary project formats are harder to access than text.
- Vendor dialect knowledge and library accuracy vary by model and tool.
- Context limits constrain how much of a large project an assistant can reason about at once.
- Safety-related and certified code needs processes that general AI tools do not provide.
- Outputs can vary between runs, which complicates reproducibility and audit.

**Outlook**

- Siemens frames its agent as a step toward goal-driven, agentic engineering workflows. Expect more agents that plan, code, configure, and validate in a loop, with human approval gates. [siemens](https://press.siemens.com/global/en/pressrelease/siemens-launches-eigen-engineering-agent-bringing-purpose-built-ai-industrial)
- MCP and similar open interfaces make it easier to use different models with the same engineering tool.
- Local and on-premises models address confidentiality concerns.
- Tighter coupling with simulation, digital twins, and formal verification can make AI-generated code more checkable.
- AI support is also extending from engineering into operation and maintenance, for example through CoAgent for Operations. [beckhoff](https://www.beckhoff.com/et-ee/products/automation/twincat-projects-with-ai-supported-engineering/)

### Best Practices

- Treat AI output as an untrusted draft from a fast but inexperienced colleague.
- Keep projects in text form under version control, and review diffs, not screenshots.
- Begin with read-only use cases such as explanation and documentation.
- Give the model signal definitions, polarity, units, timing, and existing library blocks.
- Require timers, edge detectors, and state outputs to be handled correctly every scan.
- Build independent tests and invariants, and do not let the same model write both code and tests unreviewed.
- Keep AI tools away from production controllers and from safety logic.
- Record provenance and keep approvals in the change record.
- Choose local or cloud models according to data classification.
- Measure results and adjust tier policies as evidence accumulates.

### Common Pitfalls

- Accepting code because it compiles.
- Letting the AI both write and judge its own tests.
- Giving an agent write access to online controllers or download functions.
- Mixing vendor dialects in prompts and receiving code for the wrong platform.
- Losing project history by letting a tool change binary project files without version control.
- Skipping documentation of assumptions the model made.
- Using AI for safety logic outside a qualified safety process.
- Expecting vendor productivity claims to apply unchanged to your own projects [Unverified].

**Conclusion**

AI for PLC programming has moved from experiments to products embedded in every major engineering environment. Its value is greatest where work is repetitive, text-based, and easy to check: drafting standard blocks, explaining code, generating documentation and tests, and building project scaffolding from structured data. Its limits come from missing plant knowledge, vendor dialects, nondeterministic output, and the safety and security consequences of controller software. The responsible pattern is a closed loop of generation, automated checking, simulation, human review, and controlled release, with risk tiers that keep safety functions under a qualified process.

**Related Topics**

- Model Context Protocol and agentic tool use
- IEC 61131-3 Structured Text and coding standards
- Static analysis and unit testing for PLC code
- Formal verification and model checking of control software
- Digital twins and virtual commissioning
- Functional safety lifecycle (IEC 61508, IEC 61511, ISO 13849)
- Industrial cybersecurity (IEC 62443) and secure development
- Version control and CI/CD for control software
- Machine learning at the edge for anomaly detection and predictive maintenance
- IEC 61499 and software-defined automation

**Next Steps**

- Set up a read-only AI assistant on a copy of an existing project and use it to explain and document one subsystem.
- Write a context pack template and a code review checklist for your platform.
- Reproduce the fill-control example on your platform, add property tests, and record every defect the AI introduces.
- Draft a risk-tier policy with your safety and cybersecurity teams before enabling write access.
- Measure draft time, review time, and defects on three small tasks to estimate your own net benefit.