## Supply Chain and Vendor Risk


Supply chain and vendor risk is the discipline of identifying, assessing, and controlling the cybersecurity exposure that comes from everyone and everything a Programmable Logic Controller (PLC) environment depends on but the asset owner does not directly control: silicon and component suppliers, embedded software libraries, PLC product vendors, distributors, system integrators, OEM skid builders, managed service providers, remote support personnel, and cloud services. Trust in a vendor-signed firmware image, an integrator-delivered logic program, or a vendor's remote support session is trust in that party's security practices, so these relationships are attack paths that can bypass perimeter defenses.

### Definition and Scope

| Term | Meaning |
| --- | --- |
| Supply chain risk | The possibility that a product, component, service, or process supplied by a third party is compromised, defective, counterfeit, or vulnerable before or after it reaches the asset owner |
| Vendor (third-party) risk | Risk from an ongoing relationship with a supplier or service provider, including privileged access, data exchange, and operational dependency |
| C-SCRM | Cybersecurity Supply Chain Risk Management, the structured program for managing both of the above |
| PSIRT | Product Security Incident Response Team, the vendor function that receives vulnerability reports and publishes advisories |
| SBOM | Software Bill of Materials, a machine-readable inventory of the components inside a software or firmware product |
| VEX | Vulnerability Exploitability eXchange, a statement of whether a specific vulnerability actually affects a product |
| CSAF | Common Security Advisory Framework, an OASIS standard for machine-readable security advisories |
| Purdue Model | A reference architecture for industrial networks: Level 0 (process), Level 1 (basic control such as PLCs), Level 2 (supervisory), Level 3 (site operations), Level 3.5 (industrial DMZ), Levels 4 and 5 (enterprise) |

The scope covers hardware, firmware, engineering software, project and logic files, services (integration, maintenance, remote support), and the people and processes behind them, across the full lifecycle from procurement to decommissioning.

### Why PLC Environments Are Exposed

**Key Points**

- **Long lifecycles.** PLCs commonly stay in service for 15 to 30 years, which outlasts vendor support windows, cryptographic algorithms, and sometimes the vendors themselves.
- **Opaque, embedded components.** A PLC firmware image typically bundles a real-time operating system, a TCP/IP stack, web server, cryptographic library, and protocol stacks, many from third parties the asset owner never sees.
- **Slow patching.** Updates may require process shutdowns, re-validation, or vendor certification, so a vulnerable component can persist for years.
- **Implicit trust in vendor artifacts.** Engineering workstations routinely install vendor tools and push vendor firmware to controllers with administrative authority.
- **Privileged third-party access.** Integrators and vendors often need direct access to engineering workstations and controllers for commissioning and support.
- **Safety and physical consequences.** A compromised controller can affect process safety, equipment, and the environment, not just data.
- **Shared design flaws.** One licensed runtime or one shared key can place hundreds of products from different brands at risk at the same time.

### Supply Chain Structure and Attack Surfaces

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" role="img" aria-label="PLC supply chain tiers and attack surfaces">
<title>PLC Supply Chain Tiers and Attack Surfaces (svg_diagram)</title>
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">PLC Supply Chain Tiers and Attack Surfaces (svg_diagram)</text>
<rect x="25" y="60" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="100" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Component and</text>
<text x="100" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Silicon Suppliers</text>
<rect x="215" y="60" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="290" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">PLC Product</text>
<text x="290" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Vendor</text>
<rect x="405" y="60" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="480" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Distributors and</text>
<text x="480" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Resellers</text>
<rect x="595" y="60" width="150" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="670" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Integrators and</text>
<text x="670" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">OEM Skid Builders</text>
<rect x="785" y="60" width="150" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="860" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Asset Owner</text>
<text x="860" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">(Plant)</text>
<line x1="175" y1="95" x2="213" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="365" y1="95" x2="403" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="555" y1="95" x2="593" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="745" y1="95" x2="783" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="25" y="160" width="150" height="130" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="100" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Counterfeit parts</text>
<text x="100" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Vulnerable TCP/IP stacks</text>
<text x="100" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Vulnerable RTOS, libraries</text>
<text x="100" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Hardware implants</text>
<rect x="215" y="160" width="150" height="130" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="290" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Build system compromise</text>
<text x="290" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Tampered firmware</text>
<text x="290" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Trojanized installers</text>
<text x="290" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Weak signing key hygiene</text>
<rect x="405" y="160" width="150" height="130" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="480" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Gray-market units</text>
<text x="480" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Tampering in transit</text>
<text x="480" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Spoofed downloads</text>
<text x="480" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Refurbished devices</text>
<rect x="595" y="160" width="150" height="130" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="670" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Backdoored logic</text>
<text x="670" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Default credentials</text>
<text x="670" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Infected contractor media</text>
<text x="670" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Subcontractor sprawl</text>
<rect x="785" y="160" width="150" height="130" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="860" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Vendor remote access</text>
<text x="860" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Unverified patches</text>
<text x="860" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Weak acceptance tests</text>
<text x="860" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Unmanaged EOL assets</text>
<line x1="100" y1="130" x2="100" y2="158" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="290" y1="130" x2="290" y2="158" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="480" y1="130" x2="480" y2="158" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="670" y1="130" x2="670" y2="158" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="3,3" />
<line x1="860" y1="130" x2="860" y2="158" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="3,3" />
<rect x="25" y="320" width="910" height="50" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="480" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Cross-cutting exposure</text>
<text x="480" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Remote support tools, cloud and managed services, subcontractors, vendor insolvency and end-of-life</text>
</svg>

### Threat Taxonomy

| Threat Vector | Description | PLC-Relevant Example |
| --- | --- | --- |
| Counterfeit or gray-market hardware | Cloned, relabeled, or refurbished modules sold as genuine | A communications module bought from an unauthorized reseller carries modified firmware |
| Tampered firmware or build pipeline | Malicious code inserted during vendor build, signing, or distribution | A compromised release server serves altered firmware |
| Vulnerable embedded components | Flaws in third-party TCP/IP stacks, RTOS kernels, crypto libraries, or runtimes | A single network-stack flaw affects PLCs from many brands |
| Trojanized engineering software | Legitimate installers or tools modified to carry malware | A modified programming-software installer on a download site |
| Compromised update channel | Patches or definitions delivered over an insecure or hijacked path | Unsigned firmware pulled over HTTP |
| Integrator-introduced weaknesses | Backdoor accounts, logic bombs, default or shared credentials, undocumented services | A handover project file with a hidden maintenance routine |
| Vendor and integrator remote access | Persistent VPNs, shared accounts, or unmonitored remote desktop tools | A always-on vendor VPN terminating on the control network |
| Contractor endpoints and media | Infected laptops or USB drives connected to engineering networks | A service laptop used across multiple customer sites |
| Managed and cloud services | Compromise of a provider with access to many customers | A managed service provider's tooling used to reach plant networks |
| Business continuity and obsolescence | Vendor exit, end-of-life without patches, spare-part scarcity | Unsupported controller with no available security updates |

### Case Studies

The cases below are widely documented. Affected versions and details vary by source, so consult vendor advisories and government alerts for specifics.

| Case | Approximate Date | Mechanism | Lesson |
| --- | --- | --- | --- |
| Stuxnet | Discovered 2010 | Malware targeting Siemens engineering software and specific controller configurations; third-party and removable-media paths are widely reported as likely vectors [Inference] | Isolated networks are still reachable through people, media, and contractors |
| Havex (Dragonfly campaign) | 2014 | Installers for industrial products on legitimate vendor websites were trojanized to include a remote access tool with an OPC scanning module | The download channel of a trusted vendor is an attack path |
| URGENT/11 | 2019 | Eleven vulnerabilities in the VxWorks TCP/IP stack | RTOS flaws propagate to every product that embeds the RTOS |
| Ripple20 | 2020 | Nineteen vulnerabilities in the Treck TCP/IP stack used by many vendors | A single library can affect devices from many manufacturers |
| SolarWinds Orion | 2020 | Compromise of a software build process distributed trojanized updates | Privileged management software is a high-value supply chain target, including in OT-connected networks |
| Rockwell Logix (CVE-2021-22681) | 2021 | Authentication bypass tied to a secret key embedded in the product ecosystem | Shared secrets across a product family weaken every deployed unit |
| Log4Shell (CVE-2021-44228) | 2021 | Remote code execution in an open-source Java logging library embedded in many products | Without an SBOM, owners cannot tell which products contain a given library |
| Siemens S7-1200/1500 (CVE-2022-38465) | 2022 | Extraction of a global private key from certain controller families | Cryptographic design flaws at the product-family level undermine trust model assumptions |
| CODESYS V3 | 2022 to 2023 | Multiple vulnerabilities disclosed in a runtime licensed by many controller manufacturers | One licensed runtime can span dozens of vendor brands |

### Standards, Frameworks, and Regulations

| Source | Relevance |
| --- | --- |
| IEC 62443-2-4 | Security program requirements for IACS service providers (integrators and maintenance providers), with maturity levels |
| IEC 62443-4-1 | Secure product development lifecycle requirements for product suppliers |
| IEC 62443-4-2 | Technical security requirements for IACS components such as PLCs |
| IEC 62443-3-3 | System security requirements and Security Levels (SL 1 to SL 4) |
| IEC 62443-2-1 | Security program requirements for asset owners |
| IEC 62443-2-3 | Patch management in IACS environments |
| ISASecure (SDLA, CSA, SSA) | Certification schemes for development lifecycle, component, and system security |
| NIST SP 800-161 Rev. 1 | Cybersecurity supply chain risk management practices |
| NIST SP 800-218 (SSDF) | Secure software development framework, used to request supplier attestations |
| NIST SP 800-82 Rev. 3 | Guide to operational technology security, including third-party considerations |
| NIST CSF 2.0 | Govern function includes a Cybersecurity Supply Chain Risk Management category (GV.SC) |
| NERC CIP-013 | Supply chain risk management for the Bulk Electric System |
| NIS2 Directive (EU 2022/2555) | Article 21 requires supply chain security measures, including supplier relationships |
| EU Cyber Resilience Act (Regulation 2024/2847) | Cybersecurity requirements for products with digital elements; manufacturer reporting obligations and main obligations apply in phases (reporting from September 2026, main obligations from December 2027). Verify current dates and guidance |
| ISO/IEC 27036 | Information security for supplier relationships |
| US Executive Order 14028 and related guidance | Software supply chain attestation and SBOM expectations for federal suppliers |

NERC CIP-013 requires covered entities to address, in procurement planning, items including vendor notification of vendor-identified incidents (R1.2.1), coordinated incident response (R1.2.2), notification when vendor personnel no longer need access (R1.2.3), disclosure of known vulnerabilities (R1.2.4), verification of software integrity and authenticity (R1.2.5), and coordination of vendor-initiated remote access controls (R1.2.6).

**IEC 62443 role model.** The standard separates responsibilities among three roles:

- **Product Supplier:** develops and maintains the PLC, firmware, and tools (62443-4-1, 62443-4-2).
- **Service Provider:** integrates, commissions, and maintains the solution (62443-2-4).
- **Asset Owner:** operates the plant and owns overall risk (62443-2-1, 62443-3-2, 62443-3-3).

Supply chain risk management is largely the work of ensuring that each role's obligations are evidenced, contractually enforced, and verified.

### Vendor Risk Management Lifecycle

```mermaid
flowchart LR
    A[Identify and Tier Vendors] --> B[Due Diligence]
    B --> C[Contract and Flow-Down]
    C --> D[Secure Acquisition and Acceptance]
    D --> E[Operate and Monitor]
    E --> F[Reassess and Renew]
    F -->|Risk accepted| E
    F -->|Risk unacceptable| G[Remediate or Offboard]
    E -->|Vendor incident or advisory| H[Vendor Incident Response]
    H --> F
    G --> I[End-of-Life and Decommission]
```

### Vendor Tiering and Risk Scoring

Tiering focuses effort where compromise would cause the greatest harm.

| Tier | Criteria | Examples |
| --- | --- | --- |
| Tier 1 | Supplies or accesses safety or process-critical controllers; privileged or persistent access | PLC product vendor for safety systems, lead integrator, remote support provider |
| Tier 2 | Supplies important but non-safety systems, or has limited and supervised access | HMI vendor, historian vendor, secondary integrator |
| Tier 3 | Low impact, no access to control networks | Office suppliers, spare-parts distributors with no technical access |

A weighted score supports consistent comparison. The weights and criteria are organization-defined; the values below are illustrative [Inference].

$$S_v = \sum_{i=1}^{n} w_i \, s_i, \qquad \sum_{i=1}^{n} w_i = 1$$

where $s_i$ is the risk score (0 lowest, 5 highest) for criterion $i$ and $w_i$ is its weight. Residual risk accounts for the effectiveness of compensating controls:

$$R_{\text{res}} = R_{\text{inh}} \times (1 - E_c), \qquad 0 \le E_c \le 1$$

**Example**

| Criterion | Weight $w_i$ | Score $s_i$ | Weighted |
| --- | --- | --- | --- |
| Secure development evidence | 0.25 | 2 | 0.50 |
| Vulnerability handling and PSIRT maturity | 0.20 | 3 | 0.60 |
| Remote access practices | 0.20 | 4 | 0.80 |
| Component provenance and SBOM | 0.15 | 2 | 0.30 |
| Financial and geopolitical stability | 0.10 | 1 | 0.10 |
| Incident history | 0.10 | 3 | 0.30 |
| **Total** | **1.00** |  | **$S_v = 2.60$** |

With illustrative thresholds (below 2.5 acceptable, 2.5 to 3.5 elevated, above 3.5 high), this vendor is **elevated**. If remote access is the weakest area and a brokered, recorded access gateway removes about 40% of that exposure, then for an inherent risk of 4.0 the residual risk is $4.0 \times (1 - 0.4) = 2.4$.

For financial framing, annualized loss expectancy is $ALE = SLE \times ARO$. A single loss expectancy of $2,000,000 and an annual rate of occurrence of 0.05 give an ALE of $100,000. These numbers are illustrative and rarely benchmarked [Inference].

### Product Supplier Assessment

Assess the supplier's development process, product capabilities, and vulnerability response.

**IEC 62443-4-1 practice areas** (useful as an assessment structure):

1. Security Management (SM), including requirements for externally provided components (SM-9) and custom components from third parties (SM-10)
2. Specification of Security Requirements (SR)
3. Secure by Design (SD)
4. Secure Implementation (SI)
5. Security Verification and Validation Testing (SVV)
6. Management of Security-Related Issues (DM)
7. Security Update Management (SUM)
8. Security Guidelines (SG)

**Evidence to request**

| Area | Evidence | What Good Looks Like |
| --- | --- | --- |
| Development lifecycle | 62443-4-1 certification (for example ISASecure SDLA) or independent assessment report | Current certificate with defined scope and maturity level |
| Product security | 62443-4-2 or ISASecure CSA certification for the specific PLC family | Certificate matches the exact product and firmware branch |
| Firmware integrity | Description of signing, secure boot, and update verification | Per-release signatures; boot process integrity; key management documented |
| Authentication | Default credential policy, role model, account lockout, certificate support | No shared default passwords; forced change at commissioning |
| Hardening | Product hardening guide, list of services and ports | Unused services can be disabled; documented secure configuration |
| SBOM | SBOM delivery per release in CycloneDX or SPDX | Covers third-party and open-source components, updated each release |
| Vulnerability handling | Public PSIRT, coordinated disclosure policy, advisory history | Machine-readable advisories (CSAF); defined remediation timelines |
| Support lifecycle | End-of-life policy, security support duration | Published support period; advance notice before end of support |
| Hardware provenance | Manufacturing locations, authorized channels, anti-counterfeit controls | Serial verification; tamper-evident packaging; authorized distributor list |
| Corporate | Ownership, jurisdiction, financial health, incident history | Transparent, stable, no unresolved incidents affecting customers |

Certification names, scope, and available evidence vary by vendor and product family. Confirm that the certificate scope covers the specific model and firmware version being purchased.

### Service Provider and Integrator Assessment

Integrators and maintenance providers often hold the most direct, privileged access to PLCs. IEC 62443-2-4 provides a structure covering their security program, personnel, solution deployment, patch management, remote access, incident management, and change management.

**Questions and controls to verify**

- Are staff background-screened, and are security responsibilities defined for each role?
- Are service laptops hardened, encrypted, patched, and dedicated to customer work rather than shared across customers?
- Are removable media controlled, scanned, and logged?
- Are individual, named accounts used instead of shared accounts, with credentials unique per customer and per site?
- Does the provider connect only through customer-controlled access paths, and not through always-on tunnels?
- How are project files and logic backups stored, versioned, integrity-protected, and handed over?
- Does the provider perform and document code review of delivered logic?
- Are subcontractors disclosed, assessed, and bound by flow-down requirements?
- Is there a defined process for notifying the customer of incidents affecting the provider?
- At project end, are credentials revoked, access removed, and customer data returned or destroyed?

### Contractual Controls

Contracts convert assessment findings into enforceable obligations. Draft language should be reviewed by legal counsel; the example below is illustrative only.

| Clause | Purpose |
| --- | --- |
| Security requirements flow-down | Obligations extend to subcontractors and component suppliers |
| Incident notification | Supplier notifies the owner within a defined period of incidents that may affect the owner |
| Vulnerability disclosure and patch timelines | Supplier discloses known vulnerabilities affecting delivered products and commits to remediation targets |
| SBOM delivery | SBOM for each product release, updated when components change |
| Integrity and authenticity | Signed firmware and software, with verification instructions and key rotation notices |
| Remote access terms | Only through owner-approved, time-bound, recorded, multi-factor-authenticated sessions |
| Credential and logic handover | Unique credentials, documented accounts, source and project files with hashes |
| Right to audit and evidence | Owner may request evidence of controls, or accept independent assessments |
| End-of-life notice and extended support | Advance notice before security support ends; options for extended support or escrow |
| Personnel changes | Prompt notification when personnel with access leave or change roles |
| Return and destruction | Removal of owner data and credentials at termination |
| Liability and insurance | Allocation of responsibility for supplier-caused incidents; cyber insurance requirements |

> Illustrative clause: "Supplier shall notify Purchaser without undue delay, and in any event within the period stated in the Security Schedule, after becoming aware of a security incident or vulnerability that may affect Products or Services delivered to Purchaser, and shall provide available remediation or mitigation guidance."

### Secure Acquisition and Acceptance Testing

**Procurement and receiving**

1. Buy only from vendor-authorized channels and retain proof of authorization.
2. Inspect packaging for tamper evidence; verify serial numbers with the vendor where a verification service exists.
3. Receive and stage hardware and software in an isolated staging network, never directly on the production control network.
4. Download firmware and tools only from the vendor's official source over authenticated channels, and verify signatures or hashes obtained through an independent path.
5. Record the as-delivered firmware version, configuration, and logic hash as the baseline.

**Commissioning (Factory and Site Acceptance Testing)**

- Disable unused services such as web servers, FTP, and anonymous protocol access.
- Remove default credentials and enable available project or controller protection.
- Confirm hardware mode switches are set to the intended operational position.
- Compare delivered logic to the approved version using hashes and, where supported, vendor comparison tools.
- Document all accounts, ports, protocols, and remote access paths delivered with the system.

**Example: verifying artifacts against a signed manifest**

```bash
sha256sum plc_fw_v3.2.1.bin
openssl dgst -sha256 -verify vendor_pub.pem -signature manifest.json.sig manifest.json
```

```python
#!/usr/bin/env python3
"""Verify staged PLC artifacts against a vendor-signed manifest."""
import hashlib
import json
import subprocess
import sys
from pathlib import Path


def sha256_file(path: Path, chunk: int = 1 << 20) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        while block := handle.read(chunk):
            digest.update(block)
    return digest.hexdigest()


def verify_manifest_signature(manifest: Path, sig: Path, pubkey: Path) -> bool:
    result = subprocess.run(
        ["openssl", "dgst", "-sha256", "-verify", str(pubkey),
         "-signature", str(sig), str(manifest)],
        capture_output=True, text=True,
    )
    return result.returncode == 0 and "Verified OK" in result.stdout


def main(staging_dir: str, manifest: str, sig: str, pubkey: str) -> int:
    staging = Path(staging_dir)
    manifest_path = Path(manifest)

    if not verify_manifest_signature(manifest_path, Path(sig), Path(pubkey)):
        print("FAIL manifest signature invalid")
        return 2
    print("OK   manifest signature verified")

    entries = json.loads(manifest_path.read_text())["files"]
    failures = 0
    for entry in entries:
        target = staging / entry["name"]
        if not target.is_file():
            print(f"MISS {entry['name']}")
            failures += 1
            continue
        actual = sha256_file(target)
        if actual.lower() != entry["sha256"].lower():
            print(f"FAIL {entry['name']} expected={entry['sha256'][:12]}... actual={actual[:12]}...")
            failures += 1
        else:
            print(f"OK   {entry['name']}")
    return 1 if failures else 0


if __name__ == "__main__":
    if len(sys.argv) != 5:
        print("usage: verify.py STAGING_DIR MANIFEST SIGNATURE PUBKEY")
        sys.exit(64)
    sys.exit(main(*sys.argv[1:]))
```

**Output** (illustrative)

```text
OK   manifest signature verified
OK   plc_fw_v3.2.1.bin
FAIL plc_cfg_tool_setup.exe expected=9f2c1ab4d7e0... actual=41be88c0aa13...
MISS release_notes.pdf
```

A hash published on the same web server as the file proves nothing if that server is compromised. Prefer a digital signature verified against a trusted public key obtained separately, or a hash confirmed through an independent channel. Signature formats, key distribution, and verification tools differ by vendor and product, so follow the vendor's documented procedure.

### SBOM, VEX, and CSAF

**SBOM formats:** SPDX (standardized as ISO/IEC 5962) and CycloneDX (standardized as ECMA-424). The NTIA minimum data fields are supplier name, component name, component version, other unique identifiers, dependency relationship, author of the SBOM data, and timestamp, and the baseline also expects automation support and defined practices for generation and updates.

**Example: CycloneDX SBOM for a fictional PLC firmware**

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "serialNumber": "urn:uuid:3e671687-395b-41f5-a30f-a58921a69b79",
  "version": 1,
  "metadata": {
    "timestamp": "2026-10-01T09:00:00Z",
    "component": {
      "type": "firmware",
      "bom-ref": "examplelogic-x500-fw",
      "supplier": { "name": "ExampleCorp" },
      "name": "ExampleLogic X500 Firmware",
      "version": "3.2.1"
    }
  },
  "components": [
    {
      "type": "library",
      "bom-ref": "openssl-1.1.1w",
      "name": "openssl",
      "version": "1.1.1w",
      "purl": "pkg:generic/openssl@1.1.1w"
    },
    {
      "type": "library",
      "bom-ref": "busybox-1.31.1",
      "name": "busybox",
      "version": "1.31.1",
      "purl": "pkg:generic/busybox@1.31.1"
    },
    {
      "type": "library",
      "bom-ref": "zlib-1.2.13",
      "name": "zlib",
      "version": "1.2.13",
      "purl": "pkg:generic/zlib@1.2.13"
    }
  ],
  "dependencies": [
    {
      "ref": "examplelogic-x500-fw",
      "dependsOn": ["openssl-1.1.1w", "busybox-1.31.1", "zlib-1.2.13"]
    }
  ]
}
```

**Example: VEX statement** declaring that a vulnerability in a listed component does not affect the product (identifier is a placeholder):

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "version": 1,
  "vulnerabilities": [
    {
      "id": "CVE-YYYY-NNNNN",
      "source": { "name": "NVD", "url": "https://nvd.nist.gov/" },
      "analysis": {
        "state": "not_affected",
        "justification": "code_not_reachable",
        "detail": "The vulnerable function is not compiled into this firmware build."
      },
      "affects": [{ "ref": "busybox-1.31.1" }]
    }
  ]
}
```

**Scanning an SBOM against vulnerability databases** with open-source tools:

```bash
syft scan dir:./firmware_extracted -o cyclonedx-json > generated_sbom.json
grype sbom:./vendor_sbom.json
```

**Practical limits**

- Scanning an extracted firmware image can miss or misidentify components, so a vendor-authored SBOM is generally more reliable than a reconstructed one.
- An SBOM lists components, not exploitability; a VEX statement or vendor advisory is needed to tell whether a flagged component is actually reachable.
- PLCs cannot usually be scanned directly. SBOM-based analysis is the safe way to assess embedded software exposure without touching running controllers.

**CSAF** advisories let vendors publish affected products, fixed versions, and mitigations in a structured form that asset-management tools can ingest. Not all vendors publish CSAF, and many ICS advisories are also redistributed by government agencies such as CISA.

### Vulnerability and Advisory Intake

Sources to monitor include vendor PSIRT feeds, CISA ICS advisories, national CERTs, CSAF providers, and the CISA Known Exploited Vulnerabilities catalog. A manual or automated process should map advisories to the asset inventory.

**Example: matching advisories to inventory and assigning an action**

```python
from packaging.version import Version

inventory = [
    {"asset": "PLC-WTP-01", "product": "ExampleLogic X500", "firmware": "3.1.4",
     "zone": "Level1-Process", "criticality": "high"},
    {"asset": "PLC-PS-07", "product": "ExampleLogic X500", "firmware": "3.2.1",
     "zone": "Level1-Process", "criticality": "medium"},
]

advisories = [
    {"id": "EXV-2026-001", "product": "ExampleLogic X500", "fixed_in": "3.2.0",
     "exploited": True, "remote_no_auth": True},
]

def is_affected(asset, adv):
    return (asset["product"] == adv["product"]
            and Version(asset["firmware"]) < Version(adv["fixed_in"]))

def action(asset, adv):
    if adv["exploited"] and adv["remote_no_auth"]:
        return "Immediate compensating controls; patch at next safe window"
    if asset["criticality"] == "high":
        return "Plan patch and validation; apply mitigations"
    return "Schedule in normal maintenance cycle"

for adv in advisories:
    for asset in inventory:
        if is_affected(asset, adv):
            print(f"{adv['id']} -> {asset['asset']}: {action(asset, adv)}")
```

**Output** (illustrative)

```text
EXV-2026-001 -> PLC-WTP-01: Immediate compensating controls; patch at next safe window
```

Severity scores alone do not reflect OT context. Prioritization should weigh known exploitation, network exposure and reachability, the criticality and safety role of the affected asset, and the availability of vendor-validated patches. Decision models such as CISA's Stakeholder-Specific Vulnerability Categorization (SSVC) can structure this. Patching a PLC may require vendor validation and process downtime, so compensating controls (segmentation, access restriction, monitoring) are often the first response.

### Vendor Remote Access Governance

Vendor remote access is one of the most frequently exploited third-party paths, so it deserves explicit design.

```mermaid
sequenceDiagram
    participant V as Vendor Engineer
    participant G as Remote Access Gateway in DMZ
    participant O as Plant Approver
    participant J as Jump Host at Level 3
    participant E as Engineering Workstation
    participant P as PLC at Level 1
    V->>G: Request session with ticket ID and MFA
    G->>O: Approval request with scope and time window
    O-->>G: Approve time-boxed session
    G->>J: Brokered and recorded session
    J->>E: Launch engineering tool
    E->>P: Authorized program access
    G-->>V: Session ends at window expiry
    G->>O: Recording and audit log retained
```

**Key Points**

- Terminate vendor connections in the industrial DMZ (Purdue Level 3.5) on a brokered gateway, never directly on controllers or the control network.
- Require multi-factor authentication and individual accounts; prohibit shared vendor credentials.
- Enable access only for approved, time-limited windows tied to a work ticket; disable it by default.
- Record sessions and retain logs; alert on out-of-window or out-of-scope activity.
- Restrict targets to named hosts and protocols; use a managed engineering workstation rather than letting vendors bring tools onto the control network.
- Scan and approve files transferred in and out, and require vendors to disable consumer-grade remote desktop tools.
- Align with IEC 62443-3-3 requirements such as identification and authentication (SR 1.1), authorization enforcement (SR 2.1), and software and information integrity (SR 3.4).

### Continuous Monitoring and Metrics

| Indicator | Definition | Illustrative Target |
| --- | --- | --- |
| Tier 1 vendors with current evidence | Share of Tier 1 vendors with up-to-date assessments and certificates | 100% |
| SBOM coverage | Share of in-scope PLC products with a current vendor SBOM | Rising quarter over quarter |
| Firmware verification coverage | $C_{fw} = \frac{N_{\text{verified}}}{N_{\text{total}}} \times 100\%$ | Above 95% |
| Advisory triage time | Time from advisory publication to documented applicability decision | Within days for critical items |
| Unticketed vendor sessions | Vendor remote sessions with no approved work ticket | Zero |
| Unsupported assets | PLCs past end of security support, with compensating controls documented | Tracked and trending down |
| Overdue vendor reassessments | Vendors beyond their reassessment date | Zero for Tier 1 |

Monitor the network for unexpected vendor-originated traffic, new remote access tools, and changes to controller logic or firmware that do not match approved change records. Targets are organization-specific and illustrative [Inference].

### Vendor Incident Response

Supply chain incidents need vendor coordination built into response plans in advance.

1. Maintain a current contact matrix for each Tier 1 vendor, including the PSIRT and 24-hour escalation paths.
2. On notice of a vendor compromise, immediately suspend that vendor's remote access and rotate any shared or vendor-known credentials.
3. Identify all affected products and versions using the SBOM and asset inventory.
4. Preserve evidence, including remote session recordings, firmware images, and logic backups.
5. Verify controller firmware and logic against known-good baselines before returning to normal operation.
6. Confirm the process is in a safe state, and involve operations and safety engineers before any restoration.
7. Require the vendor to provide a root-cause summary, scope of impact, and remediation evidence before restoring access.
8. Feed lessons back into tiering, contracts, and acceptance criteria.

### Policy-as-Code Example

Expressing requirements by tier makes procurement checks repeatable. The structure below is an illustrative format, not a standard.

```yaml
vendor_requirements:
  tier_1:
    product_supplier:
      sdl_evidence: iec62443_4_1_certificate_or_assessment
      component_certification: iec62443_4_2_or_equivalent
      firmware_signing: required
      sbom:
        formats: [CycloneDX, SPDX]
        delivery: every_release
      psirt: public_with_coordinated_disclosure
      end_of_life_notice_months: 12
    service_provider:
      program_evidence: iec62443_2_4_mapping
      shared_accounts: prohibited
      remote_access: brokered_mfa_recorded
      subcontractor_flow_down: required
      laptop_standard: hardened_dedicated_encrypted
    acceptance:
      firmware_hash_verification: required
      logic_baseline_hash: required
      default_credentials_removed: required
      unused_services_disabled: required
    reassessment_interval_months: 12
  tier_2:
    product_supplier:
      sbom: on_request
      psirt: required
    service_provider:
      remote_access: brokered_mfa
    reassessment_interval_months: 24
  tier_3:
    attestation: annual_self_assessment
```

### Worked Scenario

A municipal water utility is procuring a pump-station control panel. An OEM skid builder will integrate a PLC from a product vendor and later provide remote support.

1. **Tiering.** The panel controls a critical process, so the PLC vendor and skid builder are Tier 1. The distributor, which has no technical access, is Tier 3.
2. **Product supplier diligence.** The utility requests the vendor's lifecycle certification, component certification for the exact PLC family, SBOM for the target firmware, PSIRT contact, and end-of-support dates. The vendor supplies an SBOM, but the certificate covers an older firmware branch, so the utility requires a statement of equivalence or a re-assessed scope.
3. **Integrator diligence.** The skid builder's evidence shows a shared remote-support VPN and shared laptop images across customers. These are scored as the weakest areas (score 4 on remote access), giving an elevated overall score of 2.6.
4. **Contract.** The contract requires brokered, multi-factor, recorded remote access; unique credentials; SBOM updates per release; incident notification; end-of-life notice; and flow-down to subcontractors.
5. **Acceptance.** In a staging network, the utility verifies the firmware signature and hash, records the logic baseline hash, disables the controller's web server and unused protocols, removes default credentials, and documents all accounts and ports.
6. **Operations.** The SBOM is imported into the vulnerability management process; vendor advisories are monitored; remote access runs through the DMZ gateway with ticketed, time-boxed sessions.
7. **Result.** With the compensating remote access controls, the residual risk for the integrator falls from an inherent 4.0 to about 2.4 using the illustrative control-effectiveness figure of 0.4. The utility schedules reassessment in 12 months.

### Common Pitfalls

- Treating a questionnaire as proof, without validating evidence, certificate scope, or actual behavior.
- Assuming a certificate for a product family covers every firmware version and hardware revision.
- Accepting always-on vendor VPNs or shared accounts because "support needs it".
- Trusting a hash or installer from the same location as the file.
- Collecting SBOMs but never mapping them to the asset inventory or advisories.
- Ignoring Tier 2 and Tier 3 vendors that have indirect paths to control networks.
- Skipping acceptance testing because a trusted integrator delivered the system.
- Delaying end-of-life planning until the vendor stops supplying security updates.
- Failing to flow requirements down to subcontractors, where much of the access actually occurs.
- Relying on contracts alone, without technical enforcement such as brokered access and integrity verification.

**Conclusion**

Supply chain and vendor risk in PLC environments comes from implicit trust in products, software, and people that sit outside the asset owner's control yet hold authority over controllers that run physical processes. Effective programs combine four elements. First, tier vendors by criticality and access. Second, assess product suppliers and integrators against recognized frameworks such as IEC 62443 and NIST SP 800-161. Third, convert findings into contracts that require SBOMs, signed artifacts, brokered remote access, vulnerability disclosure, and incident notification. Fourth, verify rather than assume, through staged acceptance testing, integrity baselines, advisory-to-asset mapping, and ongoing monitoring. Because behavior, certification scope, and regulatory timelines differ by vendor, product, firmware version, and jurisdiction, each control should be validated against current vendor documentation and applicable regulations.

**Related Topics**

- IEC 62443 Security Levels and Zone and Conduit Modeling
- Secure Remote Access Architecture and the Industrial DMZ
- PLC Firmware Integrity, Secure Boot, and Code Signing
- Software Bill of Materials Management and VEX Workflows
- Vulnerability Management and Patch Prioritization for OT (SSVC)
- Engineering Workstation Hardening
- PLC Logic and Project File Integrity Monitoring
- Asset Inventory and Configuration Baselining
- OT Incident Response and Recovery Planning
- NERC CIP-013 and Regulatory Compliance Mapping
- EU Cyber Resilience Act and NIS2 Obligations for Industrial Operators
- Hardware Provenance and Counterfeit Detection