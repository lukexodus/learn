## Safety Documentation and CE Marking


### Overview

Safety documentation is the body of evidence that a machine, including its PLC-based safety control system, meets the applicable legal safety requirements. **CE marking** is the visible declaration by the manufacturer that the product conforms to all applicable EU harmonisation legislation. For machinery with a PLC or safety PLC, the CE mark depends on a traceable chain of evidence that covers:

- the risk assessment
- the specification of each safety function
- the design and calculation of the control architecture
- the verification and validation of the hardware and software
- the instructions for use
- the formal EU Declaration of Conformity

The CE mark is a self-declaration by the manufacturer, not a quality seal issued by an authority. Market surveillance authorities can request the technical documentation at any time.

### Regulatory Framework

| Instrument | Relevance to PLC-controlled machinery |
| --- | --- |
| Machinery Directive 2006/42/EC | Core legislation for machinery placed on the EU market until it is repealed |
| Machinery Regulation (EU) 2023/1230 | Successor to the Directive, directly applicable in all member states |
| EMC Directive 2014/30/EU | Electromagnetic immunity and emissions of the control system and its components |
| Low Voltage Directive 2014/35/EU | Electrical safety (typically up to 1000 V AC / 1500 V DC), usually covered through EN 60204-1 |
| Radio Equipment Directive 2014/53/EU | Applies where wireless modules are built in |
| Regulation (EC) 765/2008 and Decision 768/2008/EC | General rules for CE marking and conformity assessment modules |
| Pressure Equipment Directive 2014/68/EU, ATEX Directive 2014/34/EU | Applicable only when the machine includes such equipment or operates in explosive atmospheres |

**Transition timeline**

The Machinery Regulation entered into force on 19 July 2023, and it applies generally from 20 January 2027, when Directive 2006/42/EC is repealed. The date that matters is the date of placing on the market: machines placed on the market before 20 January 2027 receive a declaration under the Directive, and those placed on the market afterwards receive one under the Regulation. Manufacturers may additionally state on a declaration for pre-2027 machinery that it also conforms to the Regulation, where applicable. [Machinery Regulation (EU) 2023/1230 +2](https://cecheck-com.pages.dev/machinery-regulation/)

It was unclear for a time whether the relevant harmonised standards would be listed in time for the application date. The stated aim was an implementing decision with a complete list of harmonised standards under the Regulation by the end of 2026. The practical consequence is that the **presumption of conformity** depends on which standards are currently cited in the Official Journal of the EU, so the list should be checked at the time of assessment. [Inference] Standards cited under the Directive will largely be carried over, possibly with restrictions noted in the implementing decision. [pilz](https://www.pilz.com/en-CZ/support/law-standards-norms/manufacturer-machine-operators/machinery-regulation)[ibf-solutions](https://assets.ibf-solutions.com/en/seminars-and-news/news/new-machinery-regulation)

### CE Marking Fundamentals

**Key Points**

- The **manufacturer** (or its authorised representative in the EU) is legally responsible for conformity. A system integrator who builds or substantially modifies a machine and places it on the market under its own name becomes the manufacturer.
- A certified safety PLC, safety relay, or light curtain does not make the machine compliant. Component certificates are evidence **inputs** to the machine-level assessment.
- The CE mark must be visible, legible, and indelible. Its minimum height is 5 mm and the proportions of the standard graphic must be kept.
- If a Notified Body is involved in the production control phase, its identification number follows the CE mark.
- The CE mark must not be affixed before the technical file is complete and the Declaration of Conformity is signed.
- Machines placed on the market must also bear the marking required by the essential requirements: business name and full address, machine designation, series or type, serial number, and year of construction. The year of construction must not be pre-dated.

### Conformity Assessment Workflow

```mermaid
flowchart TD
    A["Define machine limits and intended use"] --> B["Risk assessment per ISO 12100"]
    B --> C["Identify safety functions and required PL or SIL"]
    C --> D["Design safety control system"]
    D --> E["Verify PL or SIL: ISO 13849-1 or IEC 62061"]
    E --> F["Validate per ISO 13849-2 and test plan"]
    F --> G{"Machine in high-risk category of the Annex listing third-party assessment?"}
    G -- "No" --> H["Internal production control, Module A"]
    G -- "Yes" --> I["Notified Body: EU-type examination or full QA"]
    H --> J["Compile technical file"]
    I --> J
    J --> K["Write instructions and marking"]
    K --> L["Sign EU Declaration of Conformity"]
    L --> M["Affix CE marking"]
    M --> N["Place on market and keep documents"]
```

### Essential Requirements and Standards Hierarchy

The legal text sets **Essential Health and Safety Requirements (EHSRs)**. Harmonised standards translate them into technical solutions, and applying a cited standard gives a **presumption of conformity** for the requirements it covers.

| Type | Scope | Examples |
| --- | --- | --- |
| Type A (basic) | Concepts and principles for all machinery | EN ISO 12100 (risk assessment and risk reduction) |
| Type B1 | Particular safety aspects | EN ISO 13849-1/-2, EN IEC 62061, EN 60204-1 |
| Type B2 | Safeguards and devices | EN ISO 13850 (emergency stop), EN ISO 14119 (interlocks), EN ISO 13855 (positioning of safeguards), EN IEC 61496 (ESPE) |
| Type C | Specific machine families | Machine-specific standards such as those for presses, robots, and packaging machines. They take precedence over A and B where they deviate. |

EHSRs most relevant to PLC safety control systems:

- **1.2.1** Safety and reliability of control systems (fault tolerance, logic errors, foreseeable operating conditions)
- **1.2.2 to 1.2.3** Control devices and starting
- **1.2.4** Stopping, including emergency stop
- **1.2.5** Selection of control or operating modes
- **1.2.6** Failure of the power supply
- **1.4** Guards and protective devices
- **1.6.3** Isolation from energy sources
- **1.7.1 to 1.7.4** Information, warnings, marking, instructions

**Verification evidence from the standards**

Performance Level (PL) in EN ISO 13849-1 is a discrete level (a to e) of a safety function's ability to perform under foreseeable conditions. Safety Integrity Level (SIL) in IEC 62061 and IEC 61508 is the equivalent discrete level (1 to 3 for machinery). Both are tied to the average probability of a dangerous failure per hour, $PFH_D$:

| PL | $PFH_D$ range (1/h) | Approx. SIL |
| --- | --- | --- |
| a | $10^{-5} \le PFH_D < 10^{-4}$ | none |
| b | $3\times10^{-6} \le PFH_D < 10^{-5}$ | 1 |
| c | $10^{-6} \le PFH_D < 3\times10^{-6}$ | 1 |
| d | $10^{-7} \le PFH_D < 10^{-6}$ | 2 |
| e | $10^{-8} \le PFH_D < 10^{-7}$ | 3 |

For subsystems in series forming one safety function:

$$PFH_{D,total} = \sum_{i=1}^{n} PFH_{D,i}$$

For electromechanical components with a $B_{10d}$ value (cycles until 10 % of the sample fail dangerously):

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}, \qquad n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the cycle time in seconds. The calculation record (typically exported from a tool such as SISTEMA) is part of the technical file.

### Technical File Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>Technical File Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Technical File Structure (svg_diagram)</text>
<rect x="290" y="150" width="180" height="90" rx="8" fill="#1f4e79" stroke="#0b2742" />
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Technical File</text>
<text x="380" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">kept by manufacturer</text>
<rect x="30" y="60" width="200" height="60" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="130" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">General description,</text>
<text x="130" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">drawings, circuit diagrams</text>
<rect x="530" y="60" width="200" height="60" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="630" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Risk assessment,</text>
<text x="630" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">EHSR checklist</text>
<rect x="30" y="270" width="200" height="60" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="130" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Safety function specs,</text>
<text x="130" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">PL/SIL calculations, PLC program</text>
<rect x="530" y="270" width="200" height="60" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="630" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Validation and test reports,</text>
<text x="630" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">component certificates</text>
<rect x="280" y="50" width="200" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Standards applied,</text>
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">protective measures</text>
<rect x="280" y="300" width="200" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="380" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Instructions for use,</text>
<text x="380" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">EU Declaration of Conformity</text>
<line x1="230" y1="100" x2="290" y2="165" stroke="#1f4e79" stroke-width="2" />
<line x1="530" y1="100" x2="470" y2="165" stroke="#1f4e79" stroke-width="2" />
<line x1="230" y1="290" x2="290" y2="225" stroke="#1f4e79" stroke-width="2" />
<line x1="530" y1="290" x2="470" y2="225" stroke="#1f4e79" stroke-width="2" />
<line x1="380" y1="100" x2="380" y2="150" stroke="#1f4e79" stroke-width="2" />
<line x1="380" y1="240" x2="380" y2="300" stroke="#1f4e79" stroke-width="2" />
</svg>

**Technical file contents (modelled on the Directive's Annex VII Part A)**

1. **General description** of the machinery and its intended use, with reasonably foreseeable misuse
2. **Overall drawings and control circuit diagrams**, plus detailed drawings, calculations, and test results needed to check conformity
3. **List of EHSRs** that apply and how each is met
4. **Risk assessment documentation**, covering hazards identified, risk estimation, and protective measures
5. **Standards and other technical specifications** used, with the requirements they cover
6. **Technical reports or certificates** from a body chosen by the manufacturer or Notified Body
7. **A copy of the instructions** for the machinery
8. **Declaration of Incorporation and assembly instructions** for partly completed machinery that is built in
9. **Copies of the EU Declarations of Conformity** for incorporated machinery or other products
10. **Internal measures** (for series production) that keep manufactured units conforming

The file must be producible in response to a reasoned request from a national authority. It need not exist as one permanent physical document, but it must be assembled promptly and be accessible to the person authorised to compile it.

### Safety Documentation for the PLC Control System

#### Safety Requirements Specification (SRS)

Every safety function should be specified before design begins and traced through verification.

**Example**

| ID | Safety function | Trigger | Safe state / reaction | Max response time | Required PL (PLr) | Achieved PL | Reference |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SF-01 | Emergency stop | E-stop pushbutton actuated | Stop category 1: controlled stop, then remove drive torque | 200 ms to start of stop | d | d (Cat. 3) | EN ISO 13850 |
| SF-02 | Guard door interlock | Door opened during automatic mode | Stop hazardous motion, prevent restart until reset | 150 ms | d | d (Cat. 3) | EN ISO 14119 |
| SF-03 | Speed limit in setup mode | Safely limited speed exceeded | Safe torque off | 100 ms | c | c (Cat. 2) | EN 61800-5-2 |

The values above are illustrative. Real values come from the risk assessment and the calculation of the actual architecture.

An SRS entry should capture:

- the hazard it addresses and the source of the required PL or SIL
- operating modes in which it is active
- the sensing, logic, and actuation chain
- reset and restart behaviour
- fault reactions and diagnostics
- environmental and EMC conditions

#### Architecture and Reliability Evidence

For each safety function, record the following in the file:

- the designated architecture (Category B, 1, 2, 3, or 4 in ISO 13849-1, or the SIL subsystem structure in IEC 62061)
- $MTTF_d$ per channel, diagnostic coverage ($DC$), and common cause failure ($CCF$) scoring
- the resulting $PFH_D$ and PL or SIL
- the manufacturer data sources and the safety manual version for each component
- the application conditions of each component, such as mounting, mission time, and proof-test interval

#### Safety Program Documentation

Software evidence for the safety logic usually includes:

- the safety program source or export (with function block library versions)
- a software specification that traces each function to the SRS
- the software development lifecycle used (the V-model is common)
- a program signature or checksum recorded at validation and again at commissioning
- results of code review or simulation and the coverage achieved
- a record of the safety PLC firmware version, safety parameters, and addresses

**Example**

A vendor-neutral traceability header in IEC 61131-3 Structured Text, using PLCopen Safety function blocks (names and availability vary by vendor):

```iecst
(*
  PROGRAM      : SafetyMain
  SRS REF      : SRS-0042 rev C
  FUNCTIONS    : SF-01 Emergency stop, SF-02 Guard door
  AUTHOR/DATE  : <name>, <yyyy-mm-dd>
  REVIEWED BY  : <name>, <yyyy-mm-dd>
  SIGNATURE    : <program checksum recorded at validation>
*)
PROGRAM SafetyMain
VAR
    EStop      : SF_EmergencyStop;   (* SF-01 *)
    GuardDoor  : SF_GuardMonitoring; (* SF-02 *)
    ResetBtn   : BOOL;
    EStopOK    : BOOL;
    DoorOK     : BOOL;
END_VAR

EStop(Activate := TRUE,
      S_EStopIn := EStopChannel,
      S_StartReset := FALSE,
      S_AutoReset := FALSE,
      Reset := ResetBtn,
      S_EStopOut => EStopOK);

GuardDoor(Activate := TRUE,
          S_GuardSwitch1 := DoorSwitchA,
          S_GuardSwitch2 := DoorSwitchB,
          Reset := ResetBtn,
          S_GuardMonitoring => DoorOK);

SafeOutputEnable := EStopOK AND DoorOK;
END_PROGRAM
```

#### Verification and Validation (V&V)

Validation under EN ISO 13849-2 confirms that the implemented safety functions meet the specification. Verification checks the design; validation checks the real machine.

**Example**

| Test ID | Function | Method | Expected result | Result | Date / Signature |
| --- | --- | --- | --- | --- | --- |
| V-01 | SF-01 | Press E-stop in each mode | Hazardous motion stops within 200 ms, restart blocked until reset | Pass | ____ |
| V-02 | SF-02 | Open door with machine running | Stop and no restart on door close without reset | Pass | ____ |
| V-03 | SF-02 | Inject cross-circuit fault on door channel | Safety function detects fault and enters safe state | Pass | ____ |
| V-04 | SF-01 | Simulate loss of 24 V supply | Safe state, no dangerous start on restoration | Pass | ____ |

A validation record should include:

- a validation plan
- analysis (for example, fault lists and FMEA)
- test evidence for both normal operation and fault injection
- a reference to the exact software and parameter versions tested

#### Change Management

After validation, any change to safety hardware, firmware, or the safety program needs these steps:

1. Impact analysis against the SRS and risk assessment
2. Re-verification and re-validation of affected functions
3. A new revision of the checksum and documents
4. An updated technical file and, where needed, an updated Declaration of Conformity

Version control for both the standard and safety programs, with a locked, signed release baseline, simplifies this process. [Inference] Substantial modifications to a machine in service may make the modifier a manufacturer under the law, so check the official guidance for the applicable legislation.

### Instructions for Use and Marking

The instructions (EHSR 1.7.4) must be available in the official language(s) of the country where the machine is used. The original instructions are labelled as such. For control systems, the instructions should cover:

- the intended use and foreseeable misuse
- the operating modes and how to select them
- the safety functions, their reset procedures, and what each stop type does
- the maintenance and test intervals (for example, periodic checks of interlocks and E-stops)
- the fault indications and diagnostic codes
- safe procedures for adjustment, clearing jams, and cleaning
- residual risks and the training or PPE required

EN ISO 20607 gives drafting principles for the instruction handbook. Under the Regulation, instructions and the declaration of conformity may be supplied in digital format under defined conditions. [Inference] Machines meant for non-professional users will probably still need paper instructions, so check the exact conditions in the official text. [europa](https://single-market-economy.ec.europa.eu/sectors/mechanical-engineering/machinery_da)

### EU Declaration of Conformity

The declaration is a formal legal document signed by a person empowered to draw it up on behalf of the manufacturer. Contents based on the Directive's Annex II, with equivalent content expected under the Regulation:

```text
EU DECLARATION OF CONFORMITY (template)

1. Manufacturer: <business name and full address>
2. Person authorised to compile the technical file: <name, address, established in the EU>
3. Machinery: <generic denomination, function, model, type,
   serial number, commercial name>
4. Declaration: "The machinery described above fulfils all relevant
   provisions of <Directive 2006/42/EC or Regulation (EU) 2023/1230>."
5. Other legislation: <EMC Directive 2014/30/EU, Low Voltage Directive 2014/35/EU, ...>
6. Notified Body (if applicable): <name, address, number>,
   certificate reference: <number>
7. Harmonised standards applied: <EN ISO 12100:2010, EN ISO 13849-1:2023,
   EN 60204-1:2018, ...>
8. Other technical standards or specifications: <...>
9. Place and date of declaration: <...>
10. Name, function, and signature of authorised person: <...>
```

Standard edition years change. Cite the editions actually applied and confirm that they are listed in the Official Journal at the time of the declaration.

### Declaration of Incorporation for Partly Completed Machinery

A **partly completed machinery** (for example, a standalone robot cell, drive unit, or a skid without its final guards) cannot function on its own. It does not get a CE mark. It is supplied with:

- a **Declaration of Incorporation**, stating which essential requirements are applied and fulfilled
- **assembly instructions** that explain how to incorporate it into the final machine
- relevant technical documentation, which is provided to authorities on request

The final integrator must complete the risk assessment for the whole system, including the interfaces between the parts.

### Changes Introduced by the Machinery Regulation

| Topic | Change relevant to PLC and safety documentation |
| --- | --- |
| Legal form | A Regulation applies directly across the EU rather than through national transposition |
| Cybersecurity | New essential requirements on protection against corruption (EHSR 1.1.9) and on control system safety and reliability (1.2.1) mean that connected PLCs and remote access must be assessed for security threats that could compromise safety functions |
| AI and self-evolving behaviour | Specific requirements apply to safety functions that rely on machine learning, along with third-party assessment for the high-risk categories |
| Digital documentation | Instructions and the declaration may be supplied digitally under conditions |
| High-risk machinery list | An annex lists categories that need third-party assessment unless harmonised standards are fully applied. [Unverified] The exact allocation of "logic units" and "software ensuring safety functions" between its parts; check the official annex text. |
| Substantial modification | The Regulation introduces a clearer concept that a substantial modification can make the modifier the manufacturer |
| Software updates | Changes after placing on the market that affect safety may require reassessment; document the update policy |

**Security documentation checklist (practical measures)**

- An asset inventory and network diagram (zones and conduits)
- Access control for programming, safety parameter changes, and remote service
- Protection of the safety program against unauthorised modification, such as password and signature management
- A record of how update integrity is verified

IEC 62443 is commonly used as a framework for industrial security. [Inference] It may be used as supporting evidence, but its status as a harmonised standard under the Regulation should be confirmed in the Official Journal.

### Retention and Post-Market Obligations

- **Retention**: Keep the technical documentation and the Declaration of Conformity available for authorities for at least 10 years after the machine is placed on the market (series production: after the last unit). Check the exact period in the applicable text.
- **Traceability**: Marking with a type, batch, or serial number allows each unit to be linked to its documentation.
- **Corrective action**: If a safety defect appears, the manufacturer must act and, where the risk is serious, inform the authorities.
- **User information**: Safety-relevant updates should reach customers.

### Common Pitfalls

- Treating the safety PLC's certificate as machine-level proof
- Calculating PL for components but leaving out the sensors or actuators in the chain
- Stating a PL without validation of the actual software and parameters
- Failing to re-validate after program or firmware changes
- Declaring conformity to standards that are withdrawn or not yet cited
- Omitting EMC or electrical-safety evidence from the file
- Leaving instructions untranslated for the destination market
- Describing the intended use too vaguely, so that foreseeable misuse is not covered
- Applying the CE mark before the Declaration of Conformity is signed

### Key Points

- CE marking is the manufacturer's declaration, supported by a technical file, not a certificate from an authority.
- The documentation chain runs from risk assessment to SRS, PL/SIL verification, validation, instructions, and then the signed declaration.
- Harmonised standards give a presumption of conformity, so keep the cited standards list current.
- Safety program checksums, versions, and change control are central evidence for PLC-based safety.
- The Machinery Regulation adds cybersecurity, AI, digital documentation, and substantial modification rules. Requirements and standards lists may vary, so verify against current official sources.

### Conclusion

Compliance for PLC-controlled machinery is built from a consistent, traceable set of documents: a risk assessment that drives the safety functions, an architecture that is calculated and validated, a controlled safety program, clear instructions, and a signed declaration. With the transition to the Machinery Regulation, the same discipline now has to extend to cybersecurity and software update control.

### Next Steps

**Related Topics**

- Risk assessment and risk reduction per EN ISO 12100
- Determining required Performance Level using the ISO 13849-1 risk graph
- SIL allocation and subsystem design per IEC 62061
- Using SISTEMA for PL calculations
- Validation planning and fault injection per EN ISO 13849-2
- Electrical equipment of machines per EN 60204-1
- Safety PLC programming with PLCopen Safety function blocks
- Notified Body procedures: EU-type examination and full quality assurance
- Cybersecurity for industrial control systems under IEC 62443
- UKCA marking and North American requirements (NFPA 79, OSHA, ANSI B11)
- Machinery retrofits and substantial modification