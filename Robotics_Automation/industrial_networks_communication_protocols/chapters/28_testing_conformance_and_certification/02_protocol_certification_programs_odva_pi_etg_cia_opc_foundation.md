## Protocol Certification Programs (ODVA, PI, ETG, CiA, OPC Foundation)


### 1. Overview

Industrial communication technologies are specified and maintained by **user organizations** (consortia). Each organization runs a **certification program** that turns its specification into verifiable evidence that a product behaves as required. This item compares five major programs:

| Organization | Technologies (main scope) | Certification artifact |
| --- | --- | --- |
| ODVA | EtherNet/IP and other CIP networks (CIP Safety, CIP Security, Ethernet-APL) | Declaration of Conformity (DOC) |
| PI (PROFIBUS & PROFINET International) | PROFINET, PROFIBUS, related profiles | Certificate issued after an accredited lab test |
| ETG (EtherCAT Technology Group) | EtherCAT | EtherCAT conformance certificate and logo |
| CiA (CAN in Automation) | CANopen CC, CANopen FD | CiA conformance approval and test documentation |
| OPC Foundation | OPC UA (client, server, publisher, subscriber, FX controllers) and OPC Classic | OPC Certified listing |

**Common anatomy of a program**

| Element | Purpose |
| --- | --- |
| Specification and licensing | Defines the requirements and the right to implement and use the technology |
| Identifier assignment | Vendor ID or equivalent so that devices are uniquely attributable |
| Device description file | Machine-readable declaration of capabilities (comparable to a PICS): GSDML (PROFINET), EDS (EtherNet/IP and CANopen), ESI (EtherCAT), OPC UA profile and facet declaration |
| In-house test tool | The same or a closely related tool as used by the lab, for pre-testing |
| Accredited or authorized lab | Independent execution of the official test |
| Outcome artifact | Test report, certificate or DOC, logo usage right, public listing |
| Change management | Rules for retesting after product, specification, or test-suite changes |

Program rules, tool versions, and fees change over time. The statements below reflect publicly available organization material at the time of writing (October 2026); confirm current rules with the governing organization before planning a campaign.

**Key Points**

- Certification is a **process** around the conformance test (see ISO/IEC 9646 concepts: IUT, PICS, PIXIT, test suite, verdict), plus legal and commercial conditions such as membership, licensing, and logo usage.
- Programs differ in whether certification is **mandatory**, whether an **in-house tool test** is required, and what the **official lab** adds (interoperability and physical-layer testing, for example).
- A certificate applies to a **specific product revision** and a **specific test-suite revision**; changes require a planned retest strategy.

### 2. Certification Lifecycle

The following figure shows the generic path shared by the five programs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img">
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Generic Protocol Certification Lifecycle (svg_diagram)</text>
<rect x="30" y="70" width="180" height="110" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="120" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">1. Prerequisites</text>
<text x="120" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Specification access,</text>
<text x="120" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">membership, Vendor ID,</text>
<text x="120" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">license, description file</text>
<rect x="250" y="70" width="180" height="110" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
<text x="340" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">2. In-house testing</text>
<text x="340" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ODVA CT, ETG CTT,</text>
<text x="340" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CiA CTT, OPC UA CTT,</text>
<text x="340" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PI pre-test</text>
<rect x="470" y="70" width="180" height="110" rx="8" fill="#ebfbee" stroke="#2f9e44" stroke-width="2" />
<text x="560" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">3. Independent test</text>
<text x="560" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PI test lab, ODVA TSP,</text>
<text x="560" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">EtherCAT Test Center,</text>
<text x="560" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CiA lab, OPC lab</text>
<rect x="690" y="70" width="180" height="110" rx="8" fill="#f3f0ff" stroke="#7048e8" stroke-width="2" />
<text x="780" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">4. Evidence of result</text>
<text x="780" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Report, DOC or certificate,</text>
<text x="780" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">logo right, public</text>
<text x="780" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">listing</text>
<line x1="210" y1="125" x2="248" y2="125" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="125" x2="468" y2="125" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="125" x2="688" y2="125" stroke="#343a40" stroke-width="2" marker-end="url(#arr)" />
<path d="M780,180 L780,235 L120,235 L120,182" fill="none" stroke="#343a40" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="450" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Product, firmware, specification, or test-suite change triggers regression testing or retest</text>
</svg>

### 3. Program Comparison

| Aspect | ODVA | PI | ETG | CiA | OPC Foundation |
| --- | --- | --- | --- | --- | --- |
| Certification required? | Conformance testing is required before products implementing ODVA technologies can be sold. | Certification by an accredited PI Test Laboratory is mandatory for PROFINET devices and controllers. | An in-house test with the Conformance Test Tool is mandatory for device vendors, but it is not an official certification. | CiA testing of CANopen CC devices is not mandatory; for CANopen FD it is obligatory. | Recommended rather than described as mandatory; the OPC Foundation recommends products certified by accredited Certification Test Labs. |
| Official test body | ODVA-authorized Test Service Providers (TSPs) | PI-accredited test labs | EtherCAT Test Centers (ETC) | CiA test center | OPC Foundation accredited Certification Test Labs |
| Self-test tool | ODVA Conformance Test Software (subscription) | Pre-test options through labs and tool vendors | EtherCAT Conformance Test Tool (CTT) | CANopen CC conformance test tool | OPC UA Compliance Test Tool (CTT) and Pre-Test Tool |
| Output | Declaration of Conformity | Certificate based on a lab test report | Certificate and logo after ETC test | Test log and test report | Certified product listing |
| Interoperability element | PlugFest (advisory) | Part of lab test scope (class dependent) | Included in the official test | Offered as a separate service | Interoperability tests against several lab products [ODVA +4](https://www.odva.org/) |

### 4. ODVA (EtherNet/IP and CIP Networks)

#### 4.1 Scope

ODVA manages the EtherNet/IP and CIP specifications. Licensed Vendors agree to obtain and maintain a Declaration of Conformity (DOC) for products they make and sell with ODVA technologies, covering EtherNet/IP as well as DeviceNet, ControlNet, and CompoNet. Related extensions include CIP Safety and CIP Security, and conformance testing is also offered for the Ethernet-APL physical layer. [odva](https://www.odva.org/subscriptions-services/test-services/)

#### 4.2 Process

1. **Become a Licensed Vendor** and obtain the vendor identifier.
2. **Subscribe to the Conformance Test Software** for the relevant network. A subscription is required before a product can be submitted for conformance testing, and the software is the same one ODVA uses to verify compliance. [odva](https://www.odva.org/subscriptions-services/software/)
3. **Self-test** during development to find problems early.
4. **Submit a representative sample and documentation** to a TSP. Vendors send a representative product sample plus additional documentation to one of ODVA's authorized TSPs. [odva](https://www.odva.org/subscriptions-services/test-services/)
5. **Receive the DOC.** After successful conformance testing, ODVA issues a Declaration of Conformity for the product. The DOC identifies the composite test revision that was passed and authorizes use of the certification marks for the listed products while the vendor's usage agreement remains valid. [odva](https://www.odva.org/)[rockwellautomation](https://literature.rockwellautomation.com/idc/groups/literature/documents/ct/857-ct001_-en-e.pdf)

#### 4.3 What is tested

ODVA's device conformance testing covers protocol, physical layer, and interoperability tests. A sample vendor test report shows the style of steps: identity object reset requests, attribute reads on the DLR object, Connection Manager tests for I/O connections, and automated address conflict detection (ACD) tests with traffic checks. [controleng](https://www.controleng.com/cip-networks-testing-interoperability-performance-conformance-recommended-practice/)[hilscher](https://ticket.hilscher.com/secure/attachment/209928/EtherNetIP%20Sample%20Test%20Report.pdf)

#### 4.4 Test-suite revisions (date-sensitive)

As of the ODVA software page, the current EtherNet/IP suite is CT22-EN (released 18 November 2025) and the CIP Safety on EtherNet/IP suite is CT22-ES (released 20 November 2025); the next revisions, CT23-EN and CT23-ES, are expected on 30 October 2026, with 30 November 2026 as the last day to order the CT22 tests. A vendor with a product ready for submission in autumn 2026 therefore faces a **suite-revision decision**: test against the revision that is closing, or wait for the next. Check the ODVA site before booking. [odva](https://www.odva.org/subscriptions-services/software/)

#### 4.5 Optional programs

- **PlugFest:** The interoperability test covers jitter and system interoperability in a multi-vendor configuration; passing the advisory test lets the DOC be revised, provided the product has a valid DOC and the conformance test and the PlugFest test were done at the same product revision. [odva](https://www.odva.org/subscriptions-services/learning-tools/plugfest/)
- **Ethernet-APL testing:** Complete conformance testing including the physical layer is available for EtherNet/IP devices on Ethernet-APL, as is physical-layer-only testing. [odva](https://www.odva.org/subscriptions-services/test-services/request-ethernet-apl-conformance-test/)
- **Performance measurements:** ODVA announced a service that measures connection capacity and frame production timing and can augment the DOC (announced in 2008; verify current availability). [automation](https://www.automation.com/en-us/articles/2008-2/odva-offers-testing-services-for-ethernetip-produc)

### 5. PI (PROFINET and PROFIBUS)

#### 5.1 Scope and conformance classes

PI maintains PROFINET and PROFIBUS. PROFINET devices are classified by **conformance classes**, defined in the IEC 61784-2 context:

| Class | Summary |
| --- | --- |
| CC-A | Basic PROFINET real-time functionality on standard Ethernet |
| CC-B | Adds network management and diagnostics features, including SNMP and topology information |
| CC-C | Adds Isochronous Real-Time (IRT) synchronization |
| CC-D | Equivalent services over Time-Sensitive Networking, with communication on Ethernet layer 2 |

Supporting facts: The classes build on each other, CC-B devices add SNMP support, and CC-C devices add IRT. CC-D uses Time-Sensitive Networking, and in contrast to CC-A and CC-B the complete communication between controller and device runs at Ethernet layer 2. CC-A and CC-B can be implemented on standard Ethernet hardware, while CC-C and CC-D require specific hardware support. [PROFINET Conformance Classes +2](https://us.profinet.com/profinet-conformance-classes/)

#### 5.2 Certification rules

- Each product must be certified according to its conformance class, and application profiles such as PROFIsafe and PROFIenergy require their own certification. [profinet](https://us.profinet.com/resources/development/)
- PI's test specification covers devices, controllers, and active network components, and defines the tests per class from CC-A to CC-D. The manufacturer uses the resulting test report to apply for the certificate, which is issued after the test at an accredited lab. [profibus](https://www.profibus.com/download/profinet-test-specification)
- Beyond the mandatory class features, PI defines optional features such as device redundancy, controller redundancy, shared device, dynamic reconfiguration, and fast startup. Optional features claimed in the device description (GSDML) must be consistent with what the device does. [profinet](https://us.profinet.com/profinet-conformance-classes/)

#### 5.3 Practical notes

- PI membership provides access to technical documentation, including the test specification materials. [profibus](https://www.profibus.com/download/profinet-test-specification)
- Lab durations vary by product. As one lab's example: a standard two-port modular I/O device takes about three days to certify, controller tests take several extra days, and a one-day pre-test focuses on application-level issues. Treat this as an illustration, not a program guarantee. [profiinterfacecenter](https://profiinterfacecenter.com/testlab/profinet/)
- Network infrastructure (switches) is also certified for the relevant class; CC-B stipulates certified network components and a network structured according to PROFINET guidelines. [Wikipedia](https://en.wikipedia.org/wiki/Profinet)

### 6. ETG (EtherCAT)

#### 6.1 Two levels of conformance

EtherCAT distinguishes an **in-house conformance test** (mandatory) from an **official conformance test** (needed for the certificate).

- A successful in-house test with the Conformance Test Tool (CTT) is mandatory under the Conformance Test Policy and the ETG Vendor ID Agreement, but it does not include official certification; the certificate and conformance-tested logo require an official test at an EtherCAT Test Center. [ethercat](https://www.ethercat.org/en/conformance_for_users.htm)
- The official EtherCAT Conformance Test comprises a conformance test, an interoperability test, and a physical layer test performed by an EtherCAT Test Center, so it is a superset of the CTT-based conformance test. [ethercat](https://www.ethercat.org/download/documents/ETG7010_V1i2i1_EtherCATConformanceGuide.pdf)

#### 6.2 Prerequisites

- Manufacturers must join ETG and hold a valid EtherCAT Vendor ID, which is a unique identifier assigned by ETG. A company should use its own Vendor ID; an affiliated company's ID cannot be borrowed. [ethercat](https://www.ethercat.org/en/faq.html)[ethercat](https://www.ethercat.org/en/faq.html)
- The CTT requires the device's **EtherCAT Slave Information (ESI) file**. The Slave Implementation Guide lists the CTT, the ESI file, and the slave implementation as the inputs to testing, and the test cases are specified by the ETG working group "Conformance". The CTT test file set includes ESI syntax and plausibility checks. [ethercat](https://www.ethercat.org/download/documents/ETG2200_V3i1i0_G_R_SlaveImplementationGuide.pdf)[ethercat](https://www.ethercat.org/download/documents/ETG.7010_V1i2i0_EtherCATConformanceGuide.pdf)
- The CTT is provided by Beckhoff Automation, and ETG states that it is mandatory for slave device vendors. [ethercat](https://www.ethercat.org/download/documents/ETG2200_V3i1i1_G_R_SlaveImplementationGuide.pdf)

#### 6.3 Change management

Under the Vendor ID agreement, future releases of a product must be tested again with the CTT in the vendor's lab; the vendor may also resubmit the device to a Test Center to obtain a new certificate. A certificate cannot be derived from in-house results alone. [ethercat](https://www.ethercat.org/download/documents/ETG.7010_V1i2i0_EtherCATConformanceGuide.pdf)[ethercat](https://www.ethercat.org/download/documents/ETG.7010_V1i2i0_EtherCATConformanceGuide.pdf)

### 7. CiA (CANopen)

#### 7.1 Scope and tools

CiA maintains CANopen. The conformance basis is the application layer and communication profile **CiA 301**.

- The CANopen CC conformance test tool checks conformance to CiA 301 and implements the conformance test plan CiA 310-1; developers may test their own devices, but only CiA maintains the official certification laboratory. [can-cia](https://www.can-cia.org/services/canopen-conformance-test-tool)
- CiA members can obtain the tool free of charge on request; non-members receive it only through a binding order by a CiA member for CiA conformance testing. [can-cia](https://www.can-cia.org/services/canopen-conformance-test-tool)

#### 7.2 Official testing

- The CiA test center provides conformance and interoperability testing for CANopen CC and CANopen FD devices. [can-cia](https://www.can-cia.org/services/cia-test-center)
- For CANopen CC, CiA conformance testing is not mandatory but gives independent approval, particularly when customers require it; for CANopen FD it is obligatory and is performed by CiA engineers. CANopen FD uses its own test plan (CiA 1310-1), and the dedicated tool was described as under development, so verify the current state. [can-cia](https://www.can-cia.org/services/cia-test-center)[can-cia](https://www.can-cia.org/services/cia-test-center)
- Tests cover the correct implementation of the object dictionary and the behavior of the NMT finite state automaton. CiA also tests a family of very similar devices together, and delivers a tool-generated log plus a detailed report from the test engineer. [can-cia](https://www.can-cia.org/services/canopen-device-conformance-testing)
- Errors in lower layers, such as CAN error frame generation, can prevent certification even though they are not the focus of the conformance test. [can-cia](https://www.can-cia.org/services/canopen-device-conformance-testing)

#### 7.3 Scope limits

Historic CiA material states that the tool verifies conformity of the CANopen application layer only (older statement; check the current test plan). Device profiles (for example, I/O modules and drives) are separate specifications, and profile-level test coverage should be confirmed with CiA. [mil-embedded](http://smallformfactors.mil-embedded.com/news/canopen-conformance-test-tool/)

### 8. OPC Foundation (OPC UA)

#### 8.1 Scope

OPC UA clients, servers, publishers, subscribers, and OPC Classic products can be certified by an accredited Certification Test Lab, with profile testing available for OPC UA 1.05, 1.04, and 1.03. OPC UA decomposes the specification into **conformance units**, grouped into **profiles** and **facets**. Test cases attach to each conformance unit that makes up a profile, so the tests vary with the profiles the product claims. [opcfoundation](https://opcfoundation.org/certification/overview-benefits/)[opcfoundation](https://opcfoundation.org/certification/how-to-certify/)

#### 8.2 Tools

- The OPC UA Compliance Test Tool (CTT) tests both clients and servers and is limited to active OPC Foundation corporate members; releases for the 1.03, 1.04, and 1.05 streams were published in April 2026. [opcfoundation](https://opcfoundation.org/developer-tools/certification-test-tools/opc-ua-compliance-test-tool-uactt/)
- The Pre-Test Tool guides vendors through tests that replicate what the Certification Test Lab does, and servers are expected to be checked against several reference clients. [opcfoundation](https://apps.opcfoundation.org/lab/cptt/index.html)

#### 8.3 What the lab adds

The certification program requires extensive testing for compliance, interoperability, robustness, and resource efficiency. A published vendor account describes the pattern: interoperability with five lab products, repeated disconnect and reconnect cycles, and a continuous run of 36 hours with periodic data exchange. Exact criteria depend on the current certification specification. [opcfoundation](https://opcfoundation.org/certification/how-to-certify/)[opcfoundation](https://opcconnect.opcfoundation.org/2022/06/opc-ua-compliance-for-industrial-interoperability/)

#### 8.4 Other rules

- The OPC Foundation certifies final products only, not SDKs; an application is not automatically certified because it uses a certified SDK. Sample clients and servers shipped with an SDK can themselves be certified. [unified-automation](https://documentation.unified-automation.com/uasdkhp/1.5.0/html/certification.html)[opcfoundation](https://opcfoundation.org/certification/overview-benefits/)
- An older program whitepaper states that certification lasts three years and gives each product a unique serial number (version-dependent; verify current terms). [opcfoundation](https://opcfoundation.org/wp-content/uploads/2014/10/5-Steps-to-Success-with-OPC-Certification-v4.pdf)
- **OPC UA FX (Field eXchange):** The certification program for FX controllers (controller-to-controller communication) covers the OPC 10000-80 to 10000-84 specification series, and the CTT was extended with more than 350 test scripts for it. [opcfoundation](https://opcfoundation.org/news/press-releases/opc-foundation-launches-certification-program-for-opc-ua-fx-controllers/)

### 9. Mapping Program Artifacts to Conformance Concepts

| Conformance concept | ODVA | PI | ETG | CiA | OPC Foundation |
| --- | --- | --- | --- | --- | --- |
| Capability declaration (PICS-like) | EDS and product documentation | GSDML | ESI file | EDS | Profile and facet declaration |
| Additional test information (PIXIT-like) | Documentation sent to the TSP | Lab questionnaire and configuration notes | Test center request and device documentation | Order form and device documentation | Lab configuration notes and server/client setup |
| Test suite | Conformance Test Software (CT revision) | PI test specification (per class) | CTT test cases | CiA 310-1 based tool | CTT scripts per conformance unit |
| Verdict artifact | DOC | Test report and certificate | Test center record and certificate | Test log and report | Certification record and listing |

### 10. Planning Model for Multi-Protocol Products

#### 10.1 Campaign count

Let $P$ be the set of protocols a product line supports, $V$ the number of product variants (for example, different channel counts), and $g_p$ the number of similar variants that program $p$ accepts in a single (family) test. A first-order estimate of test campaigns is:

$$N = \sum_{p \in P} \left\lceil \frac{V}{g_p} \right\rceil$$

**Example (hypothetical grouping sizes):** With $V = 6$ variants and $g_{PROFINET} = 2$, $g_{EtherNet/IP} = 3$, $g_{OPC\,UA} = 6$, the estimate is $N = 3 + 2 + 1 = 6$ campaigns, compared with $3 \times 6 = 18$ without any grouping. Actual grouping rules differ per program (CiA, for example, documents family testing); confirm each program's rules.

#### 10.2 Expected attempts

If the probability of passing an official test on the first attempt is $q$, and attempts are independent, the expected number of attempts follows a geometric distribution:

$$E[A] = \frac{1}{q}$$

For an illustrative $q = 0.5$, the expectation is 2 attempts, so schedule and budget at least one retest cycle. Raising $q$ through in-house tool runs and pre-tests is the main lever for reducing cost and time.

### 11. Example: Certification Plan and Evidence Package

#### 11.1 Certification matrix (hypothetical product)

```yaml
product: RIO-200 remote I/O family      # hypothetical
hardware_revision: B
firmware: 2.4.1
variants: [RIO-200-8, RIO-200-16, RIO-200-32]

certifications:
  - protocol: PROFINET
    program: PI
    target: "device, conformance class B"
    description_file: GSDML-V2.4-Vendor-RIO200.xml
    pre_test: completed
    official_test: planned
  - protocol: EtherNet/IP
    program: ODVA
    target: "adapter device, DOC"
    description_file: RIO200.eds
    test_suite_revision: "to be confirmed against current ODVA revision schedule"
    official_test: planned
  - protocol: EtherCAT
    program: ETG
    target: "slave, official certificate"
    description_file: Vendor-RIO200-ESI.xml
    in_house_ctt: completed
    official_test: planned
  - protocol: OPC UA
    program: OPC Foundation
    target: "server, selected profiles and facets"
    profiles: [declared-per-datasheet]
    pre_test_tool: in_progress

change_triggers:
  - "firmware change touching a communication stack"
  - "hardware change of PHY, ASIC, or MCU"
  - "new test-suite revision from the governing organization"
```

#### 11.2 Evidence manifest generator

A certification campaign produces logs, captures, reports, and configuration files. Recording them with checksums and version identifiers makes results reproducible and auditable.

```python
#!/usr/bin/env python3
"""Build a certification evidence manifest (illustrative)."""
import datetime
import hashlib
import json
import pathlib


def sha256(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(product: dict, evidence_dir: str) -> dict:
    root = pathlib.Path(evidence_dir)
    files = sorted(p for p in root.rglob("*") if p.is_file())
    return {
        "generated_utc": datetime.datetime.now(datetime.timezone.utc)
                         .isoformat(timespec="seconds"),
        "product": product,
        "artifacts": [
            {
                "path": str(p.relative_to(root)),
                "sha256": sha256(p),
                "bytes": p.stat().st_size,
            }
            for p in files
        ],
    }


if __name__ == "__main__":
    product = {
        "name": "RIO-200-16",
        "firmware": "2.4.1",
        "hardware_revision": "B",
        "program": "ETG",
        "test_tool": "CTT (record exact version shown by the tool)",
    }
    manifest = build_manifest(product, "evidence/etg")
    pathlib.Path("evidence/etg/MANIFEST.json").write_text(
        json.dumps(manifest, indent=2), encoding="utf-8"
    )
    print(f"{len(manifest['artifacts'])} artifacts recorded")
```

**Output** (illustrative)

```text
37 artifacts recorded
```

#### 11.3 Workflow

```mermaid
flowchart TD
    A["Define product variants and protocols"] --> B["Obtain memberships, Vendor IDs, licenses"]
    B --> C["Create description files: GSDML, EDS, ESI, OPC UA profile declaration"]
    C --> D["Run in-house tools: ODVA CT, ETG CTT, CiA CTT, OPC UA CTT, PI pre-test"]
    D --> E{"In-house results clean?"}
    E -->|"No"| F["Fix firmware or configuration"]
    F --> D
    E -->|"Yes"| G["Freeze firmware and hardware revision"]
    G --> H["Book labs: PI lab, ODVA TSP, EtherCAT Test Center, CiA test center, OPC lab"]
    H --> I["Official tests"]
    I --> J{"Pass?"}
    J -->|"No"| K["Corrective action and retest of affected cases"]
    K --> I
    J -->|"Yes"| L["Certificates, DOC, listings, logo rights"]
    L --> M["Archive evidence and monitor change triggers"]
```

### 12. Maintaining Certification

| Trigger | Typical consideration |
| --- | --- |
| Firmware change in the communication stack | Rerun the in-house tool suite; consult the program's rules on retest or amended documents (ODVA offers an amended DOC order; ETG expects CTT tests for future releases) |
| Hardware change (PHY, ASIC, controller) | Expect physical-layer and timing re-verification |
| New test-suite revision | Decide on the revision to test against; note closing and opening dates (for example, ODVA's CT22 to CT23 transition) |
| New protocol feature or option | Update the description file and extend the declared profile or class |
| Specification version change | Check whether the program requires or recommends recertification |
| Certificate validity period (if any) | Track expiry rules, which are program- and version-dependent |

### 13. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the in-house tool pass as certification (notably EtherCAT) | No official certificate or logo right | Plan the official test as a separate milestone |
| Description file inconsistent with behavior | Failed tests or rejection | Generate and validate description files in the build pipeline |
| Testing against a closing suite revision | Wasted effort, forced retest | Check revision schedules before booking |
| Changing firmware between pre-test and official test | Results do not apply to the tested revision | Freeze the release candidate before booking |
| Overlooking lower layers (physical layer, error frames) | Certification blocked by non-protocol issues | Include electrical and bus-level checks in pre-tests |
| Assuming an SDK or a licensed stack is certified | Product is not certified | Certify the final product; stack certification does not transfer automatically |
| Ignoring logo usage terms | Contractual or legal exposure | Use marks only as allowed by the DOC or agreement |
| No evidence archive | Cannot reproduce or defend results | Keep manifests, logs, captures, and versions |

### 14. Selection Checklist

1. List the protocols and roles the product implements (device, controller, switch, gateway).
2. Determine which programs are mandatory by customer or market requirement and which are optional.
3. Check membership, licensing, Vendor ID, and tool access requirements for each program.
4. Maintain the description files with automated validation.
5. Run in-house tools in CI against every release candidate.
6. Pick the test-suite revision deliberately and record it.
7. Freeze the product revision, then book the labs.
8. Archive all reports, logs, captures, and checksums with the product release.
9. Define retest triggers and an owner for tracking organization announcements.

**Conclusion**

ODVA, PI, ETG, CiA, and the OPC Foundation all follow the same underlying conformance model but apply different rules: mandatory versus optional certification, mandatory in-house tool tests, different official test scopes (interoperability and physical-layer testing in some programs), and different artifacts (DOC, certificate, listing). A multi-protocol product needs a certification plan that treats each program as a separate campaign with its own prerequisites, tool, revision schedule, and change triggers. Rules and tool versions evolve, so confirm current requirements with each organization before committing a schedule.

**Related Topics**

- Conformance test concepts (ISO/IEC 9646: PICS, PIXIT, verdicts, test architectures)
- Device description files: GSDML, EDS, ESI, and OPC UA nodesets and profiles
- Interoperability testing and plugfests
- PROFINET conformance classes and TSN profile testing (IEC/IEEE 60802)
- CIP Safety, PROFIsafe, and Fail Safe over EtherCAT safety certification
- CIP Security and OPC UA security conformance
- Ethernet-APL physical-layer testing
- OPC UA FX controller-to-controller certification
- IEC 62443-4-1 and 62443-4-2 product security certification
- Regression testing and certification maintenance strategies in CI/CD