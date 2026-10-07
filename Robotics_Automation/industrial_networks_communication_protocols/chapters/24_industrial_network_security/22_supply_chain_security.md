## Supply Chain Security


### Overview

**Supply chain security** in industrial environments is the set of practices that establish and maintain trust in the hardware, firmware, software, services, and people that contribute to an industrial automation and control system (IACS) across its entire lifecycle: design, manufacture, distribution, integration, commissioning, operation, maintenance, and decommissioning. It is often described as **cyber supply chain risk management (C-SCRM)**.

OT supply chains are unusually deep and long-lived. A single PLC may contain silicon from one vendor, a real-time operating system from another, an open-source TCP/IP stack, a third-party web server, a vendor-signed firmware image, and engineering software that runs on a Windows host built from yet another chain of components. Systems integrators, distributors, managed service providers, and remote-support vendors then add further trust relationships. Devices commonly stay in service for 15 to 30 years, so a weakness introduced at design time, or a counterfeit part introduced at procurement, can persist for decades with limited ability to patch.

Representative public incidents that shaped the field:

| Incident | Supply Chain Vector | Relevance to OT |
| --- | --- | --- |
| **Havex / Dragonfly (2013–2014)** | Trojanized installers on legitimate ICS vendor download sites | Compromise of vendor distribution channels delivering malware to asset owners |
| **NotPetya (2017)** | Malicious update of a widely used accounting software product | Collateral damage to industrial and logistics operations through IT-connected systems |
| **SolarWinds Orion (2020)** | Compromised software build and update pipeline | Management software with privileged network access; relevant to OT-adjacent IT |
| **Kaseya VSA (2021)** | Compromise of a remote management platform used by service providers | Managed-service and remote-support channels as a path to many customers |
| **3CX (2023)** | Cascading supply chain compromise (a trojanized dependency leading to a trojanized product) | Shows nested upstream dependencies |
| **XZ Utils backdoor (2024)** | Long-term social engineering of an open-source maintainer to insert a backdoor | Open-source components embedded in Linux-based gateways and edge devices |
| **Log4Shell (2021)** | Ubiquitous vulnerable open-source library embedded in many products | Illustrated how hard it is to know which products contain a component |
| **Ripple20 (2020), AMNESIA:33 (2020), NUCLEUS:13 (2021)** | Vulnerabilities in widely licensed embedded TCP/IP stacks | A single library flaw propagated across hundreds of vendors' devices |
| **Counterfeit and gray-market components** | Cloned or relabeled network and control equipment | Unknown firmware, missing security features, unreliable support |

Relevant standards and guidance:

- **IEC 62443-2-4**: security program requirements for IACS service providers (integrators and maintenance providers).
- **IEC 62443-4-1**: secure product development lifecycle (supplier side), including security update management, defect handling, and third-party component management.
- **IEC 62443-4-2**: technical component requirements, and **IEC 62443-3-3**: system requirements.
- **IEC 62443-2-1** and **2-3**: asset-owner security management and patch management.
- **NIST SP 800-161 Rev. 1**: Cybersecurity Supply Chain Risk Management Practices for Systems and Organizations.
- **NIST SP 800-218 (SSDF)**: Secure Software Development Framework, and **NIST SP 800-82 Rev. 3**: Guide to OT Security.
- **NIST SP 800-53 Rev. 5**: SR (Supply Chain Risk Management) control family.
- **ISO/IEC 27036**: information security for supplier relationships. **ISO/IEC 20243 (O-TTPS)**: mitigating tainted and counterfeit products.
- **NTIA minimum elements for an SBOM**, **SPDX (ISO/IEC 5962)**, **CycloneDX (ECMA-424)**, and **VEX/CSAF** for machine-readable component and vulnerability exchange.
- **SLSA (Supply-chain Levels for Software Artifacts)**, **in-toto**, and **Sigstore** for build provenance and artifact signing.
- **CISA** guidance, including Secure by Design principles, SBOM resources, and ICT supply chain materials. **U.S. Executive Order 14028** and related software attestation requirements for government suppliers.
- **EU Cyber Resilience Act**, **NIS2 Directive** (supply chain security obligations), and sector rules such as **NERC CIP-013** (supply chain risk management for the bulk electric system).
- **TAA/NDAA and similar national procurement restrictions**, which may limit equipment from specified suppliers or origins.

**Key Points**

- Supply chain risk is **inherited risk**. The asset owner cannot fix a supplier's build system, but can select, contract with, verify, and monitor suppliers, and can limit the damage a compromised component can cause.
- Trust should be **verified, not assumed**: signed artifacts, hash checks, SBOMs, provenance, and receiving inspection convert vendor claims into evidence.
- Segmentation, least privilege, and monitoring remain the most dependable mitigations for the portion of supply chain risk that cannot be eliminated.
- Remote access by vendors and integrators is one of the highest-risk supply chain pathways in OT and deserves dedicated controls.
- Programs, tooling, supplier maturity, and regulation vary by region, sector, and over time. Validate current requirements against the applicable standard and contract.

---

### Supply Chain Threat Model

| Threat Category | Description | Example Attack Paths |
| --- | --- | --- |
| **Hardware tampering and counterfeits** | Modified, cloned, or substandard components inserted before delivery | Interdiction during shipping, gray-market purchases, cloned networking gear, recycled parts relabeled as new |
| **Malicious or vulnerable firmware** | Backdoors, hardcoded credentials, unsigned update paths, vulnerable embedded libraries | Compromised vendor build environment, unauthorized firmware on a distributor's pre-staged units |
| **Compromised software distribution** | Trojanized installers, patches, or update servers | Watering-hole replacement of downloads on a vendor site, compromised update channel, typosquatted domains |
| **Third-party and open-source components** | Vulnerabilities or malicious code in dependencies | Dependency confusion, abandoned packages, maintainer takeover, vulnerable embedded stacks |
| **Build and signing compromise** | Attacker modifies source, build scripts, or steals signing keys | Poisoned CI/CD pipeline, stolen code-signing certificate |
| **Integrator and service provider compromise** | Provider's laptops, tools, or remote access used to reach the customer | Infected engineering laptop with project files, shared vendor credentials, persistent remote desktop tools |
| **Project file and logic tampering** | Malicious logic embedded in engineering projects, libraries, or function blocks | Trojanized function block library, infected project archive |
| **Managed services and cloud dependencies** | Compromise of remote monitoring, historian-as-a-service, or cloud analytics | Cloud tenant takeover, API token theft |
| **Logistics and storage** | Unauthorized access to devices in transit or in warehouses | Pre-installed implants, swapped units, tampered spares |
| **Insider and personnel risk** | Malicious or coerced personnel at supplier or integrator | Rogue developer, subcontractor with excessive access |
| **Geopolitical and legal exposure** | Foreign jurisdiction access, sanctions, forced updates, end-of-support decisions | Mandated backdoors, supplier withdrawal, restricted export |
| **Business continuity of suppliers** | Supplier bankruptcy, acquisition, or end of life | Loss of firmware access, license servers, or spare parts |

#### Pathway Overview

```mermaid
flowchart LR
    subgraph UP[Upstream suppliers]
        CHIP[Silicon and component vendors]
        OSS[Open-source and third-party software]
        RTOS[RTOS / SDK / protocol stacks]
    end
    subgraph VEND[Product vendor]
        SRC[Source code and repos]
        BUILD[Build and CI/CD]
        SIGN[Code-signing keys / HSM]
        REL[Release and download portal]
    end
    subgraph CHAN[Distribution and integration]
        DIST[Distributors and logistics]
        SI[Systems integrator]
        MSP[Remote support and managed services]
    end
    subgraph OWNER[Asset owner]
        RECV[Receiving and verification]
        STAGE[Staging and acceptance]
        PROD[Production OT network]
    end
    CHIP --> SRC
    OSS --> SRC
    RTOS --> SRC
    SRC --> BUILD --> SIGN --> REL
    REL --> RECV
    REL --> DIST --> SI --> STAGE
    BUILD --> DIST
    MSP -. remote access .-> PROD
    RECV --> STAGE --> PROD
```

---

### Supply Chain Risk Management Program

#### Lifecycle Governance

| Lifecycle Phase | Supply Chain Security Activities |
| --- | --- |
| **Planning and requirements** | Define security requirements by zone and criticality; set supplier tiers; decide acceptable origins and certifications |
| **Supplier selection** | Due diligence, security questionnaires, evidence review, certification checks (IEC 62443-4-1, 4-2, ISO 27001), financial and geopolitical review |
| **Contracting** | Security clauses (see below), service levels, audit rights, incident notification, SBOM delivery, end-of-life commitments |
| **Procurement and receiving** | Authorized channels only, chain-of-custody, tamper inspection, firmware and software verification |
| **Integration and commissioning** | Staging network, hardening, baseline configuration, acceptance testing, controlled integrator access |
| **Operation** | Vendor monitoring, advisories, SBOM and VEX matching, patch management, supervised remote access |
| **Maintenance and spares** | Spare-part provenance, firmware parity for spares, repair and RMA controls |
| **End of life** | Support-end planning, replacement roadmap, secure disposal, return and sanitization |

#### Supplier Tiering

Not every supplier merits the same scrutiny. A common approach classifies suppliers by the access they have and the impact of their compromise:

| Tier | Characteristics | Example | Depth of Assurance |
| --- | --- | --- | --- |
| **Tier 1 (critical)** | Provides safety or core control components, or has privileged and persistent access | DCS/PLC vendor, SIS supplier, remote-support provider, integrator with standing access | Certification evidence, on-site or virtual audit, SBOM, contract audit rights, continuous monitoring |
| **Tier 2 (important)** | Provides components that affect production but with limited access | Network switches, HMIs, protocol gateways | Questionnaire plus evidence, SBOM, advisory subscription |
| **Tier 3 (standard)** | Commodity items with low impact | Cabling, enclosures, general IT peripherals | Baseline contractual terms, authorized-channel purchase |

#### Supplier Risk Scoring

A simple, illustrative composite to rank supplier risk:

$$R_{supplier} = I \times A \times (1 - M)$$

where $I$ is the potential impact of supplier compromise (safety, production, regulatory), $A$ is access or exposure (privilege, persistence, connectivity), and $M$ is mitigation strength from verified controls and contractual protections, each on a 0 to 1 scale. Suppliers with the highest $R_{supplier}$ receive the deepest assessment and monitoring. The scales and weights are organization-defined, so treat this as a heuristic rather than a standard formula. [Inference]

---

### Procurement and Contractual Controls

#### Security Requirements to Include in Contracts

| Requirement Area | Example Clause Content |
| --- | --- |
| **Secure development** | Conformance to IEC 62443-4-1 or NIST SSDF, with evidence (certificate or attestation) |
| **Component security** | Conformance to IEC 62443-4-2 security levels for relevant components |
| **SBOM** | Delivery of machine-readable SBOM (SPDX or CycloneDX) for each product and release, updated with each version |
| **Vulnerability management** | Coordinated disclosure process, advisory publication, defined response timelines, VEX statements |
| **Secure updates** | Signed firmware and software, documented verification procedure, anti-rollback where supported |
| **Credentials** | No hardcoded or shared default credentials; unique per-device credentials; documented account list |
| **Remote access** | Use of the asset owner's approved remote access method, individual accountability, session logging, no unauthorized persistent tunnels |
| **Incident notification** | Notification of security incidents affecting products or services within a defined window, with cooperation on investigation |
| **Audit and assessment** | Right to audit or review evidence, penetration test summaries, and subcontractor controls |
| **Subcontractors** | Flow-down of security requirements, disclosure of critical subcontractors |
| **Support lifecycle** | Minimum support period, advance notice of end of support, extended support options, escrow of firmware or tools where appropriate |
| **Provenance and authenticity** | Delivery from authorized channels, anti-counterfeit measures, country-of-origin disclosure where required |
| **Data protection** | Handling of project files, network diagrams, and configuration data, plus return or destruction at contract end |
| **Personnel** | Background checks and training appropriate to access level |
| **Liability and remedies** | Remediation obligations and costs for supplier-introduced vulnerabilities, within negotiated limits |

#### Supplier Assessment Evidence

Prefer verifiable evidence over self-attestation alone:

- Third-party **certifications** (for example, IEC 62443-4-1 process certification, IEC 62443-4-2 component certification, ISO/IEC 27001 for the organization).
- **Penetration test and robustness test summaries** (for example, protocol robustness certifications), noting scope and date.
- **SBOM and VEX** artifacts for the specific product versions in use.
- **Secure development attestations** aligned with NIST SSDF.
- **Vulnerability disclosure policy** and history of advisories, including time to fix.
- **Signed build provenance** or reproducible build evidence where offered.

Certification scope matters: a process certification does not certify every product, and a component certification applies to a specific version and configuration. [Inference] Always confirm that the certified scope matches what is being purchased.

---

### Hardware Supply Chain Controls

#### Receiving Inspection

1. Purchase through **authorized distributors or direct from the manufacturer**, and avoid spot-market or gray-market sources for critical items.
2. Verify **packaging integrity** and tamper-evident seals, and photograph discrepancies.
3. Verify **model, hardware revision, serial number, and MAC address range** against the purchase order and manufacturer records, where the vendor offers a serial verification service.
4. Check **labels, logos, connectors, and build quality** against known-genuine references. Compare physical characteristics to a reference unit.
5. Confirm **firmware version and hash** before installation (see firmware integrity controls), and compare behavior to the documented defaults.
6. Quarantine suspect items, and notify the manufacturer and procurement security.
7. Record the **chain of custody** from shipment to installation.

#### Counterfeit and Gray-Market Indicators

| Indicator | Why It Matters |
| --- | --- |
| Unexpected firmware version, or firmware not available from the vendor | May be modified, outdated, or cloned |
| MAC OUI inconsistent with the stated manufacturer | Possible cloned hardware |
| Missing or invalid manufacturer authentication features (secure element, signed boot) | Features omitted in clones |
| Packaging and label inconsistencies | Relabeled or repackaged goods |
| Prices well below authorized channel | Possible counterfeit or stolen goods |
| Vendor refuses support or warranty | Unauthorized source |

#### Storage and Spares

- Store spares in **controlled-access areas** with inventory control and seals.
- Maintain spare firmware and configuration parity, and **re-verify** spares that have been in storage for long periods before installing.
- Control **repair and RMA** processes: use authorized repair centers, wipe configuration data before return, and verify devices on return.

#### Hardware Trojan and Interdiction Risks

Deep hardware inspection (X-ray, decapsulation, side-channel analysis) is rarely practical for asset owners. Mitigation relies on **trusted suppliers, secure logistics, tamper-evident packaging, behavioral monitoring**, and, for the highest-assurance environments, **sampling and independent lab analysis**. Network segmentation and monitoring limit the damage from a device that behaves maliciously regardless of origin. [Inference]

---

### Software and Firmware Supply Chain Controls

#### Verification of Received Artifacts

- Download only from the supplier's **official, authenticated portal**, and never from search engine ads, mirrors, or third-party file sites.
- Verify **digital signatures** using a key whose fingerprint has been confirmed through an independent channel, and verify **hashes** published separately from the download.
- Scan files with updated malware detection in an isolated environment, noting that scanning does not prove absence of malicious code.
- Store verified artifacts in an **internal, access-controlled repository** with recorded hashes, and treat it as critical infrastructure.
- Install in a **staging environment first**, and compare observed behavior with release notes.

Example of verifying a signed installer and recording a hash:

```text
# Verify a detached signature
gpg --verify installer_v8.2.0.exe.asc installer_v8.2.0.exe

# Record the hash for the artifact repository
sha256sum installer_v8.2.0.exe | tee -a artifact-hashes.txt

# Verify a Windows Authenticode signature (PowerShell)
Get-AuthenticodeSignature .\installer_v8.2.0.exe | Format-List
```

On Windows, a valid Authenticode signature confirms the signer and integrity, but a stolen or fraudulently obtained certificate would also validate, so signature checks should be paired with source verification and provenance. [Inference]

#### Engineering Projects, Libraries, and Function Blocks

Engineering software often imports third-party **function block libraries, templates, and project archives**. Controls include:

- Obtain libraries from the vendor or **verified** sources, and keep an internal library repository with hashes.
- Review third-party logic before use, and compare **logic hashes** between the delivered project and what is running in the controller.
- Treat project files from integrators and vendors as untrusted input: open them on staging or isolated workstations, and scan them.
- Protect project files with **access control and know-how protection** features where the platform supports them, and manage credentials stored in projects.

#### Open-Source and Third-Party Components

- Require suppliers to disclose **third-party and open-source components** and versions through SBOMs.
- For software the asset owner builds or customizes (for example, historian connectors, integration scripts, edge applications), maintain a **dependency inventory**, pin versions, use private package mirrors, and verify package integrity to resist dependency confusion and typosquatting.
- Monitor for **abandoned or single-maintainer components** in critical positions.

---

### Software Bill of Materials (SBOM), VEX, and Provenance

#### SBOM

An SBOM is a nested inventory of the components in a product. NTIA minimum elements include supplier name, component name, version, other unique identifiers, dependency relationships, SBOM author, and timestamp. Common formats are **SPDX** and **CycloneDX**.

Illustrative CycloneDX fragment (abbreviated):

```text
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "version": 1,
  "metadata": {
    "component": { "type": "firmware", "name": "gateway-fw", "version": "4.2.1" }
  },
  "components": [
    {
      "type": "library",
      "name": "openssl",
      "version": "3.0.13",
      "purl": "pkg:generic/openssl@3.0.13"
    },
    {
      "type": "library",
      "name": "busybox",
      "version": "1.36.1",
      "purl": "pkg:generic/busybox@1.36.1"
    }
  ]
}
```

#### Using SBOMs in OT

- **Ingest** supplier SBOMs into the vulnerability management platform and link them to inventory records.
- **Match** components against vulnerability sources (NVD, OSV, CISA KEV, vendor advisories, CSAF) to identify affected assets rapidly when a new library flaw is disclosed.
- Use **VEX** statements to learn whether a vulnerable component is actually exploitable in a given product (statuses such as not affected, affected, fixed, under investigation), reducing false positives.
- Include SBOMs in **procurement evaluation** and **receiving checks**, and compare the delivered firmware's SBOM with what was promised.
- Where suppliers provide no SBOM, **binary composition analysis** tools can approximate one by analyzing firmware images. Results are probabilistic and can miss or misidentify components. [Unverified]

Limits: SBOM coverage and quality for OT products remain uneven. Many SBOMs omit dependency depth, firmware blobs, or hardware components, and some are generated automatically without validation. [Unverified] Treat SBOMs as a starting point and measure completeness.

#### Hardware and Cryptographic BOMs

- **HBOM** (hardware bill of materials) lists hardware components and can support counterfeit detection and lifecycle (obsolescence) planning.
- **CBOM** (cryptographic bill of materials) lists cryptographic assets and algorithms, useful for post-quantum transition planning.

#### Provenance and Build Integrity

Signed provenance allows consumers to verify how and where an artifact was built.

| Framework | Purpose |
| --- | --- |
| **SLSA** | Maturity levels for build integrity, from basic provenance generation to hardened, isolated builds |
| **in-toto** | Attestations about each step of the supply chain, verified against a defined layout |
| **Sigstore (cosign, Fulcio, Rekor)** | Keyless or key-based signing of artifacts with a transparency log |
| **Reproducible builds** | Independent rebuilds produce bit-identical outputs, revealing build tampering |
| **TUF / Uptane** | Secure update metadata that survives key and server compromise |

Illustrative verification of a signed container image or artifact:

```text
cosign verify --key vendor-public.pub registry.example.com/ot/edge-app:2.1.0
cosign verify-attestation --type slsaprovenance --key vendor-public.pub \
  registry.example.com/ot/edge-app:2.1.0
```

Industrial vendors vary widely in provenance adoption, so request it contractually where the supplier ships software or containers for edge deployments.

---

### Vendor and Integrator Access Security

Remote and onsite access by suppliers, integrators, and maintenance providers is a recurring supply chain pathway. Controls:

| Control | Practice |
| --- | --- |
| **Single approved access path** | Route all vendor access through a managed, monitored remote access solution in the industrial DMZ, and prohibit unmanaged modems, cellular routers, and always-on remote desktop tools |
| **Individual accountability** | Named accounts per person, no shared vendor credentials, multifactor authentication |
| **Just-in-time access** | Access granted per work order, time-limited, and approved by the asset owner |
| **Least privilege and scoping** | Access restricted to specific assets, protocols, and functions needed for the task |
| **Session supervision and recording** | Brokered sessions via jump hosts with logging, recording, and optional live supervision for critical systems |
| **Endpoint posture** | Vendor laptops either managed by the asset owner, scanned and verified before connection, or replaced with owner-provided maintenance workstations |
| **Removable media control** | Controlled scanning stations and prohibition of unscanned media |
| **File transfer control** | Staging area for files, with scanning and hash recording |
| **Monitoring and alerting** | SIEM and OT detection correlate vendor sessions with network activity, flagging out-of-window or unexpected actions |
| **Offboarding** | Prompt removal of accounts, certificates, and firewall rules when work ends or personnel change |
| **Contractual obligations** | Security requirements flowed down to the provider and its subcontractors, with right to review |

```mermaid
sequenceDiagram
    participant V as Vendor engineer
    participant GW as Remote access gateway (DMZ, MFA)
    participant AO as Asset owner approver
    participant JH as Jump host (session recording)
    participant OT as Target OT asset
    participant SIEM as SIEM / OT detection
    V->>GW: Request access with work order ID
    GW->>AO: Approval request (scope, time window, assets)
    AO->>GW: Approve time-limited access
    V->>GW: Authenticate with MFA
    GW->>JH: Broker session to permitted target only
    JH->>OT: Connect via allowed protocol
    JH->>SIEM: Session logs and recording metadata
    OT->>SIEM: Network sensor sees commands
    SIEM->>AO: Alert if activity outside scope or window
    GW->>V: Session expires automatically
```

---

### Detection and Monitoring for Supply Chain Compromise

Supply chain compromises are hard to prevent completely, so detection and containment matter.

| Signal | Detection Approach |
| --- | --- |
| Unexpected firmware or software versions | Inventory comparison against approved versions and hashes |
| New or changed outbound connections from vendor software or devices | Network baseline and allow-list policy detection; flag first-seen external destinations |
| Software update traffic outside maintenance windows | Alert on update protocols and vendor update services |
| Unauthorized logic or configuration changes after vendor work | Logic hash comparison and change monitoring |
| Vendor accounts used at unusual times or from unusual places | Identity analytics in the SIEM |
| Previously unseen executables on HMIs or servers after an update | Application allow-listing events and file integrity monitoring |
| Components matching newly disclosed vulnerabilities | SBOM-to-advisory matching |
| Beaconing or DNS anomalies from trusted management software | Periodicity and domain reputation analysis |
| Certificate or signature anomalies | Alert on signatures from unexpected signers or on revoked certificates |

Compromised-supplier response generally requires fast answers to two questions: **which of our assets and software contain or are touched by the affected component or supplier**, and **what could the compromised component reach**. An accurate asset inventory, SBOM data, and network flow records answer both. Without them, scoping an incident can take weeks.

---

### Incident Response for Supply Chain Events

1. **Intake and triage**: receive the advisory or detection, and determine whether the affected product, version, or supplier is in the environment (inventory plus SBOM matching).
2. **Scope**: identify affected assets, their zones, privileges, and network reach. Review logs for indicators of compromise tied to the incident.
3. **Contain**: restrict or suspend the affected supplier's remote access, block known malicious destinations at conduits, isolate affected hosts with operations approval, and pause updates from the affected channel.
4. **Coordinate**: contact the supplier, request guidance and indicators, notify sector ISACs and regulators where required, and align with contractual notification terms.
5. **Eradicate and recover**: reinstall from verified known-good media, rotate credentials and keys that the compromised component could access, and rebuild hosts where persistence cannot be excluded.
6. **Validate**: confirm integrity through hash comparison, logic comparison, and heightened monitoring before returning to normal operation.
7. **Lessons learned**: update supplier assessments, contract terms, detections, and the inventory.

Assume that a compromised vendor tool had the privileges of the account it ran under, and rotate every credential it could have touched, including service accounts and keys stored in project files.

---

### Metrics and Assurance

| Metric | Definition |
| --- | --- |
| Supplier coverage | Tier 1 and 2 suppliers with completed assessments divided by total tier 1 and 2 suppliers |
| SBOM coverage | Products with a current SBOM on file divided by total products in scope |
| SBOM-to-asset linkage | Assets mapped to SBOM components divided by total assets |
| Verified-artifact rate | Firmware and software installs with recorded signature and hash verification divided by total installs |
| Authorized-channel rate | Purchases through authorized channels divided by total purchases |
| Time to scope | Time from advisory to a confirmed list of affected assets |
| Vendor access hygiene | Vendor sessions using approved path, MFA, and work order divided by total vendor sessions |
| Contract coverage | Contracts containing required security clauses divided by total in-scope contracts |
| End-of-life exposure | Assets running unsupported products divided by total assets |
| Open supplier findings | Count and age of unresolved supplier assessment findings |

Coverage can be computed as:

$$SC = \frac{N_{covered}}{N_{in\text{-}scope}} \times 100\%$$

For example, if 38 of 45 critical and important suppliers have current assessments, $SC \approx 84\%$. Report overdue assessments alongside coverage, since an outdated assessment gives limited assurance.

---

### Regional and Sector Requirements (Examples)

| Regime | Supply Chain Relevance |
| --- | --- |
| **NERC CIP-013** | Requires registered entities to plan and implement supply chain cyber security risk management for BES Cyber Systems, covering vendor risk in procurement and vendor notification and verification practices |
| **NIS2 (EU)** | Requires essential and important entities to address supply chain security, including supplier relationships and risk |
| **EU Cyber Resilience Act** | Places obligations on manufacturers for secure design, vulnerability handling, and SBOM provision for products with digital elements |
| **U.S. Executive Order 14028 and follow-on guidance** | Drives secure software development attestations and SBOM practices for federal suppliers |
| **TSA pipeline and rail security directives (U.S.)** | Include requirements affecting vendor and third-party risk for covered operators [Unverified] Details change frequently, so check current directives |
| **Sector procurement restrictions** | Some jurisdictions restrict equipment from named suppliers or origins in critical infrastructure |

Check current texts and effective dates, since these frameworks evolve and interpretations differ by jurisdiction and sector.

---

### Implementation Methodology

1. **Establish governance**: assign ownership across procurement, OT engineering, IT security, legal, and operations, and define a supply chain risk policy.
2. **Inventory suppliers and dependencies**: list vendors, integrators, service providers, and their access paths and data holdings, and map products to suppliers.
3. **Tier suppliers** by criticality and access, and set assurance depth per tier.
4. **Standardize security requirements** and contract clauses, and incorporate them into RFPs and purchase orders.
5. **Assess suppliers** using evidence-based reviews, certifications, and, for critical suppliers, audits or deeper technical validation.
6. **Harden receiving and staging**: authorized channels, tamper checks, artifact verification, isolated staging, and a verified artifact repository.
7. **Ingest SBOM and VEX data** and link it to the asset inventory and vulnerability management workflow.
8. **Lock down vendor access** through a single monitored, just-in-time remote access path with MFA and session recording.
9. **Monitor** for supply chain indicators through inventory comparison, network detection, logic integrity checks, and SIEM correlation.
10. **Prepare response playbooks** for supplier compromise and component vulnerabilities, and exercise them with suppliers where possible.
11. **Plan for end of life and supplier failure**: track support dates, negotiate escrow or extended support, and maintain replacement roadmaps.
12. **Measure and improve**: review metrics, update requirements, and re-tier suppliers on a defined schedule and after incidents.

---

### Practical Examples

#### Example 1: Responding to an Embedded Library Vulnerability

A disclosure reveals a critical flaw in a widely licensed TCP/IP stack.

1. The security team queries the SBOM repository for the affected library and version, and matches results to the asset inventory. SBOMs are missing for several older devices, so the team uses vendor advisories and passive network fingerprints to fill gaps.
2. VEX statements from two suppliers show their products are not affected because the vulnerable feature is not compiled in. A third supplier confirms the exposure and promises a firmware update.
3. For affected devices without a patch, the team restricts reachability with firewall rules, enables protocol filtering at the conduit, and adds detection rules for the exploit pattern.
4. Remediation is scheduled in the next outage window under MOC, and an exception with a compensating-control description and expiry date is recorded.

#### Example 2: Suspected Trojanized Installer

A technician notices that a downloaded driver installer has a hash that differs from the vendor's published value.

1. The download is quarantined, and the technician reports it. The team confirms the download source was a search-engine-promoted mirror rather than the vendor portal.
2. The installer is analyzed in an isolated environment. The team checks whether it was executed on any engineering workstation, and finds it was run on one machine.
3. The workstation is isolated, credentials used on it are rotated, and the host is rebuilt from a verified image. Network logs are reviewed for outbound connections from the host.
4. The incident leads to a policy that downloads must come through the verified artifact repository, and to awareness training about sponsored search results.

#### Example 3: Integrator Remote Access Review

An audit finds an integrator's always-on remote desktop tool installed on an HMI during commissioning, using a shared password.

1. The tool is removed, and the credentials are rotated. Logs are reviewed for past sessions.
2. The contract is amended to require access only through the approved remote access gateway with named accounts, MFA, and work-order approval.
3. Detection rules alert on remote access software executables and on connections to known remote-access relay services.
4. The integrator signs off on updated procedures, and a periodic access review is scheduled.

#### Example 4: Receiving a Batch of Industrial Switches

A site receives 40 switches for a plant expansion.

1. Procurement confirms purchase through an authorized distributor and records the shipment's chain of custody.
2. Receiving staff verify seals and serial numbers against the vendor's verification portal, and check that MAC OUIs match the manufacturer.
3. In a staging network, the team loads the vendor-signed firmware, confirms the hash, checks that secure boot status reads enabled, and applies the hardened baseline.
4. The inventory is updated with firmware version and hash for each switch, and the SBOM for the release is linked in the vulnerability management system.
5. Units that show unexpected firmware versions are quarantined and returned to the distributor for investigation.

---

### Common Pitfalls

- **Trusting the vendor implicitly**: a trusted brand does not guarantee a secure build pipeline, nor does it protect against compromised distribution channels.
- **Buying from gray-market or unauthorized sources** to save cost or time, accepting unknown firmware and no support.
- **Verifying only hashes obtained from the same compromised source** as the download.
- **No SBOM or VEX process**, which turns each new library vulnerability into a manual, weeks-long scoping exercise.
- **Treating SBOMs as compliance paperwork** rather than ingesting them into vulnerability workflows.
- **Standing, shared, or unmonitored vendor access**, including forgotten modems and remote desktop tools.
- **Unmanaged vendor laptops and media** connected directly to control networks.
- **Overlooking engineering project files and libraries** as supply chain inputs.
- **Questionnaires without evidence**: relying on self-attestation without certifications, test summaries, or technical validation.
- **Mismatched certification scope**, such as assuming a product is covered by a process certification that applies only to the vendor's development practices.
- **Ignoring subcontractors and nth-party suppliers**, where many compromises originate.
- **No exit plan** for supplier failure, acquisition, or end of support, leaving the plant dependent on unsupported equipment.
- **Spares that bypass verification**, installed after long storage or repair with unknown firmware.
- **Contracts without incident notification or audit rights**, leaving the asset owner uninformed during a supplier breach.
- **Assuming air gaps protect against supply chain attacks**: compromised components arrive already inside the perimeter.
- **No inventory** to link suppliers, products, versions, and locations, making impact assessment slow.

---

### Emerging Trends

- **Regulation-driven transparency**: the EU Cyber Resilience Act, NIS2, and national requirements are pushing suppliers toward SBOMs, vulnerability handling, and secure-by-design commitments.
- **Machine-readable security advisories**: CSAF and VEX adoption allows automated matching of advisories to inventory, though OT vendor coverage remains uneven. [Unverified]
- **Build integrity and provenance**: SLSA, in-toto, Sigstore, and reproducible builds are spreading from IT into embedded and industrial software.
- **IEC 62443 certification as a procurement criterion**, with certified products and certified development processes increasingly requested in RFPs.
- **Hardware-rooted device identity and attestation** (IDevID, DICE, TPM) to verify device authenticity at onboarding. See firmware integrity and secure device onboarding practices.
- **AI-assisted analysis** of firmware binaries and package ecosystems to detect malicious code, with false positive and false negative risks. [Speculation]
- **Cryptographic agility and post-quantum planning** supported by CBOMs for long-lived devices. [Speculation]
- **Open-source security initiatives** (maintainer funding, package registry protections, OpenSSF Scorecards) addressing risks such as maintainer takeover.
- **Geopolitical supply chain policy**, including component origin restrictions and trusted-supplier lists, which can affect availability and lifecycle planning.
- **Continuous supplier risk monitoring** services that track supplier exposure, breaches, and vulnerabilities, with variable accuracy and relevance for OT suppliers. [Unverified]

**Conclusion**

Supply chain security for industrial networks reduces the risk inherited from the hardware, software, firmware, services, and people that an organization depends on but does not control. Effective programs combine governance and tiered supplier risk management, contractual security requirements tied to IEC 62443 and NIST guidance, verified receiving and staging of hardware and software, SBOM and VEX integration into vulnerability management, strict control of vendor and integrator access, and monitoring that can detect compromised components and rapidly scope impact. Because no asset owner can eliminate supplier risk, segmentation, least privilege, integrity verification, recovery readiness, and exit planning remain essential companions to supplier due diligence, and the program should be measured and refreshed as suppliers, regulations, and threats change.

**Related Topics**

- Firmware integrity and secure boot
- Secure device onboarding and hardening
- Software Bill of Materials (SBOM), VEX, and CSAF
- Patch and vulnerability management in OT
- Secure remote access architecture for vendors and engineers
- IEC 62443-2-4 service provider requirements and 4-1 secure development
- NIST SP 800-161 and SP 800-218 (SSDF)
- NERC CIP-013 and NIS2 supply chain obligations
- SLSA, in-toto, Sigstore, and reproducible builds
- Asset inventory and passive discovery
- Incident response and forensics in OT
- Counterfeit detection and hardware assurance