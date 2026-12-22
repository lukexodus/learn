## Open Process Automation Standard


### Overview

The **Open Process Automation Standard (O-PAS)** is a standard of The Open Group. It was developed by the Open Process Automation Forum (OPAF) to define an open, interoperable, and secure architecture for industrial process automation systems. O-PAS is described as a "standard of standards", meaning it reuses existing and emerging standards wherever possible instead of inventing new ones. [opengroup](https://www.opengroup.org/opaf)

The target is the distributed control system (DCS) market in the process industries (oil and gas, refining, chemicals, power, pharmaceuticals, mining). A **DCS** is a plant-wide control system, traditionally supplied by one vendor, that combines controllers, I/O, networks, operator stations, and engineering tools. O-PAS aims to let a plant assemble a control system from best-in-class components of different suppliers, and to move control applications between platforms without rewriting them.

Part 1 of the standard describes common interfaces that support interoperable, interchangeable, portable, and modular implementations of DCSs at scale. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

**Key Points**

- O-PAS is an architecture and interface standard. It is not a product, and it is not a PLC or DCS programming language.
- It builds on OPC UA (connectivity and information modeling), DMTF Redfish (platform management), IEC 61131-3 and IEC 61499 (control logic), and IEC 62443 (security).
- Its central technical building block is the **Distributed Control Node (DCN)**.
- Its main goals are interoperability, configuration portability, application portability, scalability, and security.
- The OPAF has more than 110 member organizations and more than 10 publications. [opengroup](https://www.opengroup.org/forum/open-process-automation-forum)
- Application portability and orchestration are the newest and least mature areas of the standard.

### Background and Motivation

#### The End-User Challenge

Much of the original thinking came from ExxonMobil presentations at the ARC Industry Forum in 2015 and 2016. ExxonMobil expected to replace or upgrade many process control systems across its refineries and chemical plants, found this too slow and expensive, and argued that real-time control functions locked in dedicated hardware were the core problem. It proposed virtualizing them in software on generic, interoperable platforms so that control software would not need to be rewritten when the platform changes. [digitalrefining](https://ptqmagazines.digitalrefining.com/PTQ-Q2-2026/15)

Typical pain points in proprietary DCS ownership include:

- Control system replacement ("migration") projects that cost millions and take years.
- Long-term dependence on one vendor for hardware, software, spares, and pricing.
- Difficulty adding new capabilities (analytics, optimization, cloud and edge computing) to a closed architecture.
- Obsolescence of hardware and operating systems that must still run for decades.

Control systems have steadily become more open through PC-based systems, Windows and Linux, and Ethernet, but real-time control functions have remained among the last holdouts of proprietary design. [digitalrefining](https://ptqmagazines.digitalrefining.com/PTQ-Q2-2026/15)

#### Evolution of the Standard

| Date | Milestone | Main Theme |
| --- | --- | --- |
| 2016 | OPAF formed under The Open Group | Vision and business case |
| Early 2019 | Version 1.0 (preliminary) | Interoperability |
| Dec 2019 | Version 1.0 (final) | Interoperability |
| Feb 2020 | Version 2.0 (preliminary) | Configuration portability |
| May 2021 | Version 2.1 (preliminary) | Configuration portability |
| Feb 2023 | Version 2.1 (final) | Configuration portability, control functionality |
| 2025 to 2026 | 2nd Edition and 2nd Edition Version 2.2 | Physical platform, application portability, system orchestration |

Version 2.1 as a final standard supersedes the preliminary Version 2.1 of May 2021, the preliminary Version 2.0 of February 2020, and Version 1.0 published in December 2019. A timeline published in 2026 shows the standard progressing from interoperability to configuration portability, and then, with the 2nd Edition, toward physical platform, application portability, and system orchestration. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/index.html)[digitalrefining](https://ptqmagazines.digitalrefining.com/PTQ-Q2-2026/15)

Edition naming has changed over time. Earlier plans described a "Version 3.0" targeting physical platform, application portability, and system orchestration. The later "2nd Edition" naming appears to carry those themes [Inference]. Consult the current Open Group publication index for authoritative edition and part numbers. [fortinet](https://www.fortinet.com/content/dam/fortinet/assets/white-papers/wp-securing-open-process-automation.pdf)

OPAF held interoperability workshops from 2019 in which members brought hardware and software to test against the preliminary standard and give feedback. [isa](https://www.isa.org/intech-home/2019/may-june/features/the-open-process-automation-standard-takes-flight)

### Goals and Quality Attributes

| Attribute | Meaning in O-PAS |
| --- | --- |
| Interoperability | Components from different suppliers exchange data and cooperate through standard interfaces. |
| Configuration portability | Control strategies, alarms, and tag data can be exported from one system and imported into another. |
| Application portability | Control applications can run on different hardware or runtime platforms without being rewritten. |
| Modularity | Hardware and software components can be replaced independently. |
| Scalability | The same architecture scales from small units to large facilities. |
| Security | Security requirements are designed in, based on IEC 62443. |
| Reliability | The architecture must not compromise operational safety or availability. |

Interface standardization makes IEC control workload configurations portable, and function block programs are exported and imported in IEC standard formats. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

**Key Points**

- Interoperability, configuration portability, and application portability are separate maturity levels. They are not the same capability.
- Safety instrumented systems (SIS) remain governed by functional safety standards (IEC 61511, IEC 61508). O-PAS is not a safety standard.

### Reference Architecture

#### Core Concepts

| Concept | Description |
| --- | --- |
| Distributed Control System (DCS) | The overall federated control system built from O-PAS conformant components. |
| Distributed Control Node (DCN) | The fundamental computing building block. A DCN is a microprocessor-based device that handles inputs, outputs, and computing functions. |
| Distributed Control Platform (DCP) | The hardware and the standard software interface required in all DCNs. |
| Distributed Control Framework (DCF) | The standard set of software interfaces that provide an environment for executing applications such as control software. |
| Advanced Computing Platform (ACP) | A platform for applications that cannot easily or efficiently be distributed to DCNs, such as advanced analytics. |
| O-PAS Connectivity Framework (OCF) | The interoperable communication layer, built on OPC UA. |
| Gateway DCN | A DCN that gives non-conformant devices access to the OCF by making their information available through it. |
| Virtual DCN | A DCN running on a virtualized physical platform. [Securing Open Process Automation Infrastructure with Fortinet +4](https://www.fortinet.com/content/dam/fortinet/assets/white-papers/wp-securing-open-process-automation.pdf) |

A DCN consists of OCF connectivity and an information model and O-PAS system management interfaces, and optionally a physical platform, applications, field I/O, and other capabilities. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

#### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img" font-family="Arial, Helvetica, sans-serif">
<title>O-PAS Reference Architecture Overview (svg_diagram)</title>
<rect x="0" y="0" width="760" height="500" fill="#ffffff" stroke="#bdbdbd" />
<text x="360" y="28" font-size="16" font-weight="bold" text-anchor="middle" fill="#212121">O-PAS Reference Architecture Overview (svg_diagram)</text>
<rect x="20" y="48" width="200" height="60" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="120" y="72" font-size="12" font-weight="bold" text-anchor="middle" fill="#0d47a1">Enterprise and MES</text>
<text x="120" y="92" font-size="11" text-anchor="middle" fill="#212121">ISA-95 Levels 3 and 4</text>
<rect x="240" y="48" width="220" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="350" y="72" font-size="12" font-weight="bold" text-anchor="middle" fill="#1b5e20">Advanced Computing Platform</text>
<text x="350" y="92" font-size="11" text-anchor="middle" fill="#212121">Analytics and optimization (ACP)</text>
<rect x="480" y="48" width="220" height="60" rx="6" fill="#e8eaf6" stroke="#3949ab" />
<text x="590" y="72" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a237e">System Management</text>
<text x="590" y="92" font-size="11" text-anchor="middle" fill="#212121">Redfish and orchestration</text>
<line x1="120" y1="108" x2="120" y2="150" stroke="#455a64" stroke-width="2" />
<line x1="350" y1="108" x2="350" y2="150" stroke="#455a64" stroke-width="2" />
<line x1="590" y1="108" x2="590" y2="150" stroke="#455a64" stroke-width="2" />
<rect x="20" y="150" width="680" height="48" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="360" y="171" font-size="13" font-weight="bold" text-anchor="middle" fill="#e65100">O-PAS Connectivity Framework (OCF)</text>
<text x="360" y="189" font-size="11" text-anchor="middle" fill="#212121">OPC UA information model: client/server and related communication modes</text>
<line x1="100" y1="198" x2="100" y2="238" stroke="#455a64" stroke-width="2" />
<line x1="280" y1="198" x2="280" y2="238" stroke="#455a64" stroke-width="2" />
<line x1="460" y1="198" x2="460" y2="238" stroke="#455a64" stroke-width="2" />
<line x1="630" y1="198" x2="630" y2="238" stroke="#455a64" stroke-width="2" />
<rect x="20" y="238" width="160" height="70" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="100" y="264" font-size="12" font-weight="bold" text-anchor="middle" fill="#880e4f">DCN: I/O plus Compute</text>
<text x="100" y="284" font-size="11" text-anchor="middle" fill="#212121">Control and field I/O</text>
<rect x="200" y="238" width="160" height="70" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="280" y="264" font-size="12" font-weight="bold" text-anchor="middle" fill="#880e4f">Virtual DCN</text>
<text x="280" y="284" font-size="11" text-anchor="middle" fill="#212121">Virtualized platform</text>
<rect x="380" y="238" width="160" height="70" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="460" y="264" font-size="12" font-weight="bold" text-anchor="middle" fill="#880e4f">DCN: Control Host</text>
<text x="460" y="284" font-size="11" text-anchor="middle" fill="#212121">IEC 61131 and IEC 61499</text>
<rect x="560" y="238" width="140" height="70" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="630" y="264" font-size="12" font-weight="bold" text-anchor="middle" fill="#4a148c">Gateway DCN</text>
<text x="630" y="284" font-size="11" text-anchor="middle" fill="#212121">Protocol conversion</text>
<line x1="100" y1="308" x2="100" y2="348" stroke="#455a64" stroke-width="2" />
<line x1="460" y1="308" x2="460" y2="348" stroke="#455a64" stroke-width="2" />
<line x1="630" y1="308" x2="630" y2="348" stroke="#455a64" stroke-width="2" stroke-dasharray="6,4" />
<rect x="20" y="348" width="520" height="50" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="280" y="371" font-size="12" font-weight="bold" text-anchor="middle" fill="#263238">Field Devices and I/O</text>
<text x="280" y="389" font-size="11" text-anchor="middle" fill="#212121">HART, 4-20 mA, discrete, fieldbus</text>
<rect x="560" y="348" width="140" height="50" rx="6" fill="#eceff1" stroke="#455a64" stroke-dasharray="6,4" />
<text x="630" y="371" font-size="12" font-weight="bold" text-anchor="middle" fill="#263238">Legacy Systems</text>
<text x="630" y="389" font-size="11" text-anchor="middle" fill="#212121">DCS, PLC, fieldbus</text>
<rect x="20" y="420" width="680" height="56" rx="6" fill="#fffde7" stroke="#f9a825" />
<text x="360" y="443" font-size="12" font-weight="bold" text-anchor="middle" fill="#795548">Physical Platform (Part 7)</text>
<text x="360" y="462" font-size="11" text-anchor="middle" fill="#212121">DCP hardware, DCF software interfaces, server or backplane form factors</text>
<rect x="708" y="48" width="36" height="428" rx="6" fill="#ffebee" stroke="#c62828" />
<text transform="translate(731,262) rotate(-90)" font-size="12" font-weight="bold" text-anchor="middle" fill="#b71c1c">Security: IEC 62443-based requirements (Part 2)</text>
</svg>

#### Mapping Traditional DCS Elements to O-PAS

| Traditional DCS Element | O-PAS Counterpart |
| --- | --- |
| Proprietary controller | DCN running a control application |
| Proprietary I/O subsystem | DCN with field I/O, possibly on a standard backplane |
| Proprietary system bus | OCF (OPC UA based) |
| Vendor engineering tool database | Standard configuration exchange models (Part 6) |
| Vendor-specific server management | Redfish-based system management (Part 5) |
| Advanced process control server | ACP |
| Third-party integration via custom drivers | Gateway DCN |
| PLC inside a package unit | Gateway DCN, or DCN implementing the needed profiles |

**Key Points**

- DCNs combined with IEC 61499 enable real-time control and decouple I/O from compute, which lets O-PAS scale to smaller applications with fewer than 50 I/O. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)
- Tightly timed control loops are generally executed within a DCN or between tightly coupled components. The OCF mainly carries supervisory, configuration, alarm, and peer data [Inference]. The exact timing expectations depend on the profile and the product.

### Structure of the Standard

Version 2.1 of the standard consists of 12 parts: [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/index.html)

| Part | Title | Nature |
| --- | --- | --- |
| 1 | Technical Architecture Overview | Informative |
| 2 | Security | Normative |
| 3 | Profiles | Informative |
| 4 | O-PAS Connectivity Framework (OCF) | Normative |
| 5 | System Management | Normative |
| 6.1 | Information and Exchange Models: Overview and Interfaces | Normative |
| 6.2 | Information and Exchange Models: Basic Configuration | Normative |
| 6.3 | Information and Exchange Models: Alarm and Events Configuration | Normative |
| 6.4 | Information and Exchange Models: Function Blocks | Normative |
| 6.5 | Information and Exchange Models: IEC 61499 | Normative |
| 6.6 | Information and Exchange Models: IEC 61131 | Normative |
| 7 | Physical Platform | Normative |

The parts are separate documents that can be updated and re-versioned independently. That independence is visible today. Part 6.3, Alarm and Events Configuration, appeared in an Open Group company review period from April to May 2026. Newer editions also reference further parts for application portability and system orchestration. A 2026 third-party procurement guide describes Part 8 as covering application portability and Part 9 as covering system orchestration, and calls both the strategic frontier of the standard. Treat the exact scope, numbering, and maturity of these newer parts as [Unverified] until checked against the current Open Group publications. [pubs.opengroup.org/…/index.html +2](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/index.html)

### Detailed Part Coverage

#### Part 1: Technical Architecture Overview

Part 1 introduces the reference architecture, terminology (DCS, DCN, DCP, DCF, ACP, OCF), the interface overview, and the portability model for applications. Its application-layer model notes that middle-layer applications can be portable if they use only the services of the lower layers, but may need recompiling for the physical platform profile. Portability is therefore a layered property, and not a single yes or no. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

#### Part 2: Security

Security requirements are based on the IEC 62443 series. The standard acknowledges the use of the ANSI/ISA-62443 series and the ANSI/ISA-18.2 alarm management standard, and lists IEC 62443-4-2 (technical security requirements for components) as an informative reference. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

Typical security topics include:

- Role-based access control and authentication for users and applications.
- Secure communications using OPC UA security (signing and encryption, X.509 certificates).
- Component hardening, secure update, and audit logging.
- Zones and conduits for network segmentation.

The exact requirements and security levels are defined in the Part 2 document. This section summarizes the topics only.

#### Part 3: Profiles

A **profile** is a defined set of interfaces and behaviors a component must implement to claim conformance. Profiles give buyers a precise vocabulary. For example, a certified product is described as conforming to the O-PAS OPC UA client/server communication profile, identified as OCF-001. Components are built to one or more profiles, such as DCN profile types: one profile type combines I/O and compute, and another combines protocol conversion and DCN gateway. [yokogawa](https://www.yokogawa.com/at/news/press-releases/2026/2026-04-16/)[utthunga](https://utthunga.com/blogs/role-of-opc-ua-in-opaf-open-process-automationtm-forum-standard/)

#### Part 4: O-PAS Connectivity Framework (OCF)

The OCF is the standardized communication backbone. It uses OPC UA for transport, security, and information modeling. Process control operational data is defined in the OPC UA information model. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)

Characteristics:

- A common address space and information model so that clients can browse and interpret data from different suppliers.
- OPC UA client/server as the baseline connectivity profile (OCF-001).
- Support for alarms and events, and for historical access, through OPC UA services.
- Other OPC UA communication modes such as publish-subscribe are relevant to this architecture. Which modes are normative profiles in the current Part 4 should be verified [Unverified].

Connectivity to non-conformant devices is provided by DCNs that perform gateway functions. [opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

#### Part 5: System Management

System management covers discovery, inventory, monitoring, and configuration of the platforms hosting DCNs. It is built on the DMTF Redfish standard. System management is based on Redfish, a RESTful interface for managing servers. O-PAS requirements for out-of-band telemetry on utilization metrics led to collaboration between The Open Group and DMTF on new Redfish profiles and extensions. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)[dmtf](https://www.dmtf.org/node/3203)

In Version 1.0, this scope addressed hardware management only, with other system management functions left to future versions. [automationworld](https://www.automationworld.com/article/industry-type/continuous-process/open-process-automation-forum-releases-standard)

#### Part 6: Information and Exchange Models

Part 6 defines what is exchanged and how it is structured.

| Part | Content |
| --- | --- |
| 6.1 | Overview and interfaces of the information and exchange models |
| 6.2 | Basic configuration data (for example hierarchy, tags, parameters) |
| 6.3 | Alarm and event configuration (aligned with ANSI/ISA-18.2 alarm management) |
| 6.4 | Reference function blocks and standardized algorithms |
| 6.5 | IEC 61499 applications and exchange |
| 6.6 | IEC 61131-3 programs and exchange |

Execution engines and reference function blocks are defined for both IEC 61131 and IEC 61499. Function block programs are exported and imported using IEC standard formats, and the standardized function block interfaces support migration and orchestration across vendor devices. Typically these formats are PLCopen XML for IEC 61131-3 and the IEC 61499 XML format, but verify the mapping in the current Parts 6.5 and 6.6 [Unverified]. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)[opengroup](https://pubs.opengroup.org/open-process-automation/standard/opas2.1/part1.html)

#### Part 7: Physical Platform

Part 7 addresses hardware profiles for DCNs. It includes a standardized DCN with I/O on a PICMG backplane. The informative references also include IEC 60715 rail mounting for mechanical support, so form factors such as DIN rail mounting are in scope of the discussion. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)

#### Application Portability and Orchestration Parts

As of mid-2026 a third-party guide describes application portability profiles derived from Part 8 as the next horizon, needed to make control applications truly portable between vendors, and notes that an application built for one vendor's execution environment may not yet run on another's. This is a vendor-neutral way of saying the following. Today's practical value is mostly in interoperability and configuration portability. Full runtime portability of compiled applications is still emerging. [csi-automation](https://csi-automation.com/opas-decoder/downloads/opas-procurement-decoder.pdf)

An early orchestration pilot combined O-PAS, OPC UA, DMTF Redfish, IEC 61499, and OASIS TOSCA (Topology and Orchestration Specification for Cloud Applications). TOSCA Version 2.0 was published as a full OASIS standard on 9 September 2025. [automation](https://www.automation.com/en-us/articles/december-2020/the-state-open-process-automation-standard-o-pas)[Wikipedia](https://en.wikipedia.org/wiki/OASIS_TOSCA)

### Conformance and Certification

O-PAS certification is part of The Open Group Product Certification Portfolio and is based on the O-PAS standard. Certification is profile-specific, so a certificate states which profile and which product version were tested. [opengroup](https://www.opengroup.org/certifications/o-pas)

A recent milestone: in April 2026 Yokogawa announced that its OpreX Open Automation SI Kit was certified against the OPC UA profile of the O-PAS standard. Yokogawa described itself as the first process-industry company with this certification, and said the OPC Foundation issued it for the Open Automation SI Kit version 1.02.10 against profile OCF-001. [yokogawa](https://www.yokogawa.com/ch/news/press-releases/2026/2026-04-16/)[yokogawa](https://www.yokogawa.com/at/news/press-releases/2026/2026-04-16/)

**Key Points**

- Certification to one profile does not imply conformance to the whole standard.
- Buyers can reference profile identifiers in specifications. One 2026 procurement template requires the DCN hardware and embedded software to be certified against O-PAS profile OCF-001 of the 2nd Edition or later, and asks suppliers to state their position on Part 8 application portability in writing. [csi-automation](https://csi-automation.com/opas-decoder/downloads/opas-procurement-decoder.pdf)

### Practical Examples

#### Reading Process Data from a DCN over OPC UA

The OCF is OPC UA based, so an ordinary OPC UA client can browse and subscribe to an O-PAS conformant DCN. The namespace URI and node identifiers below are placeholders. The real names come from the O-PAS information model and the product's address space. Security policy support varies by product.

**Example**

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://dcn-01.plant.example:4840"

class Handler:
    def datachange_notification(self, node, val, data):
        print(f"{node.nodeid}: {val}")

async def main():
    client = Client(url=URL)
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem,dcn_cert.der"
    )
    client.set_user("opas_reader")
    client.set_password("change-me")

    async with client:
        idx = await client.get_namespace_index("urn:example:opas:dcn")  # placeholder URI
        pv = client.get_node(f"ns={idx};s=Unit1.TIC101.PV")
        sp = client.get_node(f"ns={idx};s=Unit1.TIC101.SP")

        print("PV:", await pv.read_value(), "SP:", await sp.read_value())

        sub = await client.create_subscription(500, Handler())
        await sub.subscribe_data_change(pv)
        await asyncio.sleep(10)

asyncio.run(main())
```

**Output**

The following is illustrative, not measured:

```text
PV: 74.8 SP: 75.0
ns=2;s=Unit1.TIC101.PV: 74.9
ns=2;s=Unit1.TIC101.PV: 75.1
```

#### Querying Platform Health over Redfish

Redfish is a REST and JSON interface, so standard HTTP tools work. The resource paths are standard Redfish resources. The resources and profile requirements that O-PAS mandates are defined in Part 5, and schema versions vary by implementation.

**Example**

```bash
curl -s --cacert plant-ca.pem \
  -H "X-Auth-Token: $REDFISH_TOKEN" \
  https://dcn-01.plant.example/redfish/v1/Systems/1 | jq '{Name, PowerState, Status, ProcessorSummary, MemorySummary}'
```

**Output**

The following is illustrative:

```json
{
  "Name": "DCN-01",
  "PowerState": "On",
  "Status": { "State": "Enabled", "Health": "OK" },
  "ProcessorSummary": { "Count": 1, "CoreCount": 8 },
  "MemorySummary": { "TotalSystemMemoryGiB": 32 }
}
```

#### Portable Control Logic (IEC 61131-3 Structured Text)

Portability is easiest when logic uses only standard language elements and avoids vendor libraries. This simplified PI temperature controller illustrates the style.

**Example**

```iecst
FUNCTION_BLOCK FB_PI_Loop
VAR_INPUT
  PV      : REAL;     // process variable
  SP      : REAL;     // set point
  Kp      : REAL;     // proportional gain
  Ti      : REAL;     // integral time in seconds (> 0)
  OutLo   : REAL;     // output low limit
  OutHi   : REAL;     // output high limit
  Ts      : REAL;     // execution period in seconds
  Auto    : BOOL;     // TRUE = automatic mode
  ManOut  : REAL;     // manual output value
END_VAR
VAR_OUTPUT
  Out     : REAL;
END_VAR
VAR
  Err      : REAL;
  Integral : REAL;
  Unsat    : REAL;
END_VAR

Err := SP - PV;
IF Auto THEN
  Unsat := Kp * (Err + Integral / Ti);
  IF (Unsat > OutLo) AND (Unsat < OutHi) THEN
    Integral := Integral + Err * Ts;   // integrate only when not saturated
  END_IF;
  Out := LIMIT(OutLo, Kp * (Err + Integral / Ti), OutHi);
ELSE
  Out := ManOut;
  Integral := Ti * ManOut / Kp - Err;  // simple bumpless transfer
END_IF;
END_FUNCTION_BLOCK
```

The loop uses only base IEC 61131-3 types and the standard `LIMIT` function. A production implementation would use qualified library blocks and add mode logic, output tracking, and alarm handling.

#### Conceptual Orchestration Descriptor

Orchestration of virtual DCNs can be expressed as a declarative descriptor. The following TOSCA-style YAML is purely illustrative. The O-PAS orchestration parts define their own models, and field names here are not normative [Unverified].

**Example**

```yaml
tosca_definitions_version: tosca_2_0
description: Illustrative deployment of a control application to a virtual DCN

service_template:
  node_templates:
    vdcn_unit1:
      type: example.nodes.VirtualDCN
      properties:
        cpu_cores: 4
        memory_gib: 16
        realtime: true
      attributes:
        redfish_endpoint: https://host-07.plant.example/redfish/v1

    app_tic101:
      type: example.nodes.ControlApplication
      properties:
        language: IEC61131-3
        package: registry.plant.example/apps/unit1-temp:2.3.1
        cycle_ms: 100
      requirements:
        - host: vdcn_unit1
```

#### Conceptual Deployment Flow

```mermaid
sequenceDiagram
    participant Eng as Engineer
    participant Orch as Orchestrator
    participant SM as Platform Management (Redfish)
    participant DCN as Virtual DCN
    participant OCF as OCF Clients
    Eng->>Orch: Submit workload descriptor
    Orch->>SM: Query platform capacity and health
    SM-->>Orch: Resource inventory and status
    Orch->>DCN: Deploy control application and configuration
    DCN->>DCN: Start runtime and load configuration
    DCN-->>OCF: Publish information model over OPC UA
    OCF-->>Orch: Confirm discovery and health
    Orch-->>Eng: Report deployment status
```

### Security Architecture

Open, software-based control widens connectivity and may enlarge the attack surface. It also allows consistent security controls across suppliers.

| Control Area | Practice |
| --- | --- |
| Network | Zones and conduits per IEC 62443, firewalls at conduits, separate control, management, and enterprise networks |
| Communication | OPC UA Sign and Encrypt, certificate-based mutual authentication, certificate lifecycle management |
| Identity | Role-based access control, individual accounts, multi-factor authentication for engineering access |
| Platform | Hardened OS images, secure boot and TPM where supported, signed software updates |
| Management plane | Restrict Redfish access to management networks, use tokens or certificates, log all changes |
| Supply chain | Software bill of materials (SBOM), vendor vulnerability disclosure processes |
| Monitoring | Central logging, alarm on certificate expiry, intrusion detection on conduits |
| Resilience | Immutable backups, tested restore, redundant DCNs for critical loops |

Component-level requirements follow IEC 62443-4-2, and system-level security levels follow IEC 62443-3-3. Behavior depends on how each supplier implements these requirements.

### Engineering and Project Workflow

```mermaid
flowchart TD
    A["Define requirements: availability, security level, scale, safety boundary"] --> B["Select O-PAS profiles needed per component"]
    B --> C["Write procurement specification citing profiles and certificates"]
    C --> D["Evaluate suppliers: certification evidence and interoperability tests"]
    D --> E["Design architecture: DCNs, ACP, gateways, network zones"]
    E --> F["Export and import configuration: tags, alarms, control logic"]
    F --> G["Factory acceptance test: interoperability and security checks"]
    G --> H["Commissioning and site acceptance"]
    H --> I["Operations: patching, monitoring, certificate renewal"]
    I --> J{"Component replacement or expansion?"}
    J -- "Yes" --> D
    J -- "No" --> I
```

### Sizing and Reliability Calculations

#### OCF Data Load

The steady-state bandwidth to publish $N$ values of size $s$ bytes every $T$ seconds, with protocol overhead factor $k$, is:

$$R = \frac{N \cdot s}{T} \cdot k$$

**Example**

For $N = 50{,}000$ tags, $s = 24$ bytes (value, status, timestamp), $T = 1\ s$, and $k = 1.5$:

$$R = \frac{50000 \cdot 24}{1} \cdot 1.5 = 1.8\ \text{MB/s} \approx 14.4\ \text{Mbit/s}$$

Real encodings, report-by-exception behavior, and subscription settings change this result significantly.

#### System Availability

When a function depends on several components in series, availability multiplies:

$$A_{sys} = \prod_{i=1}^{n} A_i$$

**Example**

Three series elements (a DCN, a network path, and a gateway), each at $A = 0.9995$, give:

$$A_{sys} = 0.9995^3 \approx 0.9985$$

Redundant pairs of independent elements improve this to $1 - (1 - A)^2$ per element, assuming independent failures and instantaneous failover.

### Migration Strategies

| Strategy | Description | Typical Risk |
| --- | --- | --- |
| Greenfield | Build a new unit or plant on O-PAS components from the start | Smaller supplier choice, new skills |
| Brownfield with gateways | Keep the legacy DCS or PLCs and expose them to the OCF through gateway DCNs | Gateway becomes a bottleneck and a single point of failure |
| Phased replacement | Replace controllers unit by unit, reusing exported configuration | Mixed-vendor operations, interface testing effort |
| Overlay | Add ACP applications above the existing system for analytics and optimization | Does not remove legacy lock-in |
| Pilot or testbed | Prove interoperability and operations on a non-critical unit first | Slower start, but lower risk |

### Relationship to Related Approaches

| Approach | Scope | Relationship to O-PAS |
| --- | --- | --- |
| NAMUR Open Architecture (NOA) | Adds a secondary monitoring and optimization channel to existing plants without touching core control | Complementary. NOA is non-intrusive, whereas O-PAS can replace the core control layer. |
| Module Type Package (MTP) | Standardized description of modular process units | Complementary, mainly at the module integration level. |
| OPC UA FX | Field-level and controller-to-controller exchange | May complement the OCF at the control and field level. |
| Virtual PLCs and software-defined automation | Control as software workloads on managed compute | Closely related. A virtual DCN is an O-PAS expression of the same idea. |
| IEC 61499 and Eclipse 4diac | Event-driven, distributed function block model | Used by O-PAS as one of two control logic models. |

### Benefits, Challenges, and Maturity

**Benefits**

- Reduced vendor lock-in and a larger market for conformant components.
- Easier technology refresh because hardware and software can be replaced separately.
- A standardized data model that simplifies integration of analytics and enterprise applications.
- Consistent security requirements across suppliers.
- Configuration exchange between systems reduces re-engineering effort.

**Challenges**

- Application portability is still emerging, so compiled applications often remain tied to a supplier's runtime today.
- Certification so far covers specific profiles and a limited set of products.
- Integration responsibility shifts toward the owner or integrator, which needs skills in networking, virtualization, and security.
- Multi-vendor accountability for faults and for lifecycle support must be agreed contractually.
- Real-time behavior and functional safety remain the responsibility of each product, and the standard does not replace safety certification.

**Maturity Snapshot**

- Process manufacturers increasingly see benefits in fully open, software-based control systems, and the standard has gone through a series of versions in a short time. [digitalrefining](https://ptqmagazines.digitalrefining.com/PTQ-Q2-2026/15)
- Certification programs are active, with the first OCF-001 certificate announced in 2026.
- Parts for alarm configuration are still being revised, and the application portability and orchestration parts are the newest.

### Best Practices

- Specify requirements by profile identifier and edition, not by the word "O-PAS compliant".
- Ask for certificate evidence and the exact tested product version.
- Treat gateways as critical components. Plan redundancy and monitoring for them.
- Keep safety functions in certified safety systems, and integrate them through approved interfaces.
- Use IEC 61131-3 and IEC 61499 standard constructs and avoid vendor-specific libraries when portability matters.
- Manage OPC UA certificates centrally and automate renewal.
- Separate management networks (Redfish) from control networks (OCF).
- Test interoperability during the factory acceptance test with the real mix of suppliers.
- Write contractual terms for support, patching, and long-term software availability.

### Common Pitfalls

- Assuming certification of one profile means the entire product line is open and portable.
- Expecting plug-and-play application portability where only configuration portability is currently available.
- Routing fast control loops across the OCF instead of keeping them inside a DCN.
- Leaving default credentials or self-signed certificates in place on DCNs and management controllers.
- Neglecting lifecycle ownership. With multiple suppliers, nobody owns the whole system unless the contract says so.
- Treating gateway DCNs as temporary and under-engineering them.

**Conclusion**

O-PAS is the process industry's attempt to separate control applications from proprietary hardware and vendor-specific interfaces by combining existing standards (OPC UA, Redfish, IEC 61131-3, IEC 61499, IEC 62443) into an interoperable reference architecture built around the Distributed Control Node. Interoperability and configuration portability are established and are starting to be certified. Application portability and orchestration are the active frontier. Projects benefit most when they specify exact profiles, plan gateways and security carefully, and treat portability claims as testable requirements.

**Related Topics**

- OPC UA information modeling, security, and certificate management
- DMTF Redfish and out-of-band platform management
- IEC 61131-3 and IEC 61499 programming and exchange formats
- IEC 62443 zones, conduits, and security levels
- Virtual PLCs and software-defined automation
- Container and VM orchestration (Kubernetes, TOSCA) for control workloads
- ISA-18.2 alarm management
- NAMUR Open Architecture and Module Type Package
- DCS migration planning and lifecycle management

**Next Steps**

- Obtain the current O-PAS parts from The Open Group and compare the profile lists against a supplier's certificates.
- Build a lab that browses an OPC UA server with a Python client and models a small gateway scenario.
- Draft a sample procurement clause that references specific profiles, editions, and certification evidence.
- Practice exporting and importing an IEC 61131-3 or IEC 61499 control strategy between two runtimes, and record what is lost.