## Private Wireless and 5G in industrial environments


### Overview

**Private wireless** is a cellular network (LTE or 5G NR) deployed for the exclusive use of a single enterprise, campus, or site, such as a factory, port, mine, refinery, or utility service territory. A **private 5G network** is formally a **Non-Public Network (NPN)** in 3GPP terminology. It uses the same radio access network (RAN) and core network architecture as public 5G, but the operator of the network is the industrial organization itself, a systems integrator, or a mobile network operator (MNO) providing it as a managed service.

Industrial operators adopt private cellular for reasons that map directly to operational technology (OT) requirements:

- **Deterministic performance:** low latency, bounded jitter, and high reliability (the URLLC service class) for motion control, robotics, and closed-loop process control.
- **Coverage and mobility:** seamless handover for automated guided vehicles (AGVs), autonomous mobile robots (AMRs), cranes, and mobile workers across large or outdoor areas where Wi-Fi roaming is unreliable.
- **Density:** support for many sensors and devices per cell (massive machine-type communications, mMTC, and NB-IoT/LTE-M variants).
- **Controlled spectrum:** licensed or locally licensed spectrum reduces interference compared with unlicensed bands.
- **Built-in security model:** SIM-based mutual authentication, per-device identity, and standardized encryption rather than shared Wi-Fi passphrases.

Because the network is a new connectivity layer between the field, the plant network, and enterprise or cloud services, it changes the industrial attack surface and must be integrated into the security architecture (segmentation, monitoring, asset management) rather than treated as a plug-in replacement for Ethernet or Wi-Fi.

**Key Points**

- Private 5G is a *platform* with its own identity system, control plane, user plane, and management plane, each requiring hardening.
- The strong baseline 5G security (mutual authentication, subscriber identifier concealment, integrity-protected signalling) depends on correct configuration; many optional features are off by default in some products.
- The 5G core is a software system (often cloud-native), so it inherits container, orchestration, and software supply chain risks.
- Cellular security ends at the UPF/N6 boundary: everything beyond it is ordinary IP and must be secured with IEC 62443 zones and conduits.

### Deployment Models

| Model | Description | Security ownership | Typical use |
| --- | --- | --- | --- |
| Standalone NPN (SNPN) | Fully isolated network with its own PLMN ID + NID, no dependency on a public network | Enterprise (or its integrator) owns the entire stack | High-assurance plants, critical infrastructure |
| Public-network-integrated NPN (PNI-NPN) | Uses an MNO's network, typically with dedicated slices/DNNs and closed access groups (CAG) | Shared: MNO controls core and much of RAN | Campuses needing wide-area coverage plus private services |
| Hybrid (private RAN, MNO core) | On-prem RAN and UPF, control plane hosted by the MNO | Split; data locality preserved | Sites wanting local breakout with managed operations |
| Private LTE | 4G-based private network (EPC) | Enterprise/integrator | Legacy deployments, IoT (LTE-M/NB-IoT) |
| Neutral host / multi-tenant | One infrastructure serving multiple organizations | Provider plus tenant isolation controls | Ports, industrial parks, airports |

Design choices change the trust boundary. In an SNPN, the enterprise must run 5G core security functions (AUSF, UDM, SEPP if federated) and secure key management itself. In a PNI-NPN, the MNO's subscriber database and core become part of the enterprise's supply chain and third-party risk scope.

### Spectrum Options

Regulatory regimes differ by country, so the bands below are examples rather than a complete list [verify current allocations with the national regulator before design].

| Region | Example private-network spectrum | Notes |
| --- | --- | --- |
| United States | CBRS (3.5 GHz, shared, via Spectrum Access System) | Three-tier sharing; SAS handles incumbent protection |
| Germany | 3.7–3.8 GHz local licenses | Locally licensed for industrial campuses |
| Japan | Local 5G (Sub-6 and mmWave bands) | Local licensing by area |
| United Kingdom | Shared access licences (multiple bands) | Ofcom shared and local access |
| Global | MNO-provided slices in licensed national spectrum | No enterprise spectrum license needed |

Security relevance: shared-spectrum systems depend on external coordination (for example a SAS in CBRS), so the availability of that dependency and the integrity of channel-grant messages are part of the threat model. Locally licensed spectrum offers stronger interference control but does not remove jamming risk.

### Architecture

#### 5G System Components

- **UE (user equipment):** devices with a USIM/eUSIM (or 5G-capable industrial module) holding the long-term key K.
- **gNB (RAN):** radio base station, possibly split into CU (centralized unit), DU (distributed unit), and RU (radio unit) per 3GPP and O-RAN architectures.
- **5G Core (5GC):** service-based architecture (SBA) of network functions (NFs), including:
  - **AMF** (access and mobility management), **SMF** (session management), **UPF** (user plane function),
  - **AUSF** (authentication server), **UDM/UDR** (subscriber data and credentials), **PCF** (policy), **NRF** (NF repository), **NSSF** (slice selection), **SEPP** (roaming security proxy).
- **Management and orchestration:** OAM systems, Kubernetes/NFV infrastructure, CI/CD, and configuration management.

#### Reference Integration with the Industrial Network

```mermaid
flowchart LR
    subgraph FIELD["Cell / Area Zone"]
        UE1[PLC / Robot with 5G module]
        UE2[AGV / AMR]
        UE3[IIoT Sensor]
    end
    subgraph RAN["RAN Zone"]
        GNB[gNB: RU + DU + CU]
    end
    subgraph CORE["5G Core Zone - on-premises"]
        AMF[AMF]
        SMF[SMF]
        UPF[UPF]
        AUSF[AUSF / UDM / UDR]
        NRF[NRF / PCF / NSSF]
    end
    subgraph OT["OT Network Zone"]
        FW[Industrial Firewall]
        SCADA[SCADA / MES / Historian]
    end
    subgraph MGMT["Management Zone"]
        OAM[OAM / Orchestrator / SIEM]
    end
    UE1 -- NR radio --> GNB
    UE2 -- NR radio --> GNB
    UE3 -- NR radio --> GNB
    GNB -- N2 control --> AMF
    GNB -- N3 user --> UPF
    AMF --- SMF
    AMF --- AUSF
    SMF -- N4 --> UPF
    UPF -- N6 --> FW
    FW --> SCADA
    OAM -. authenticated mgmt .-> GNB
    OAM -. authenticated mgmt .-> CORE
```

**Design intent:** the N6 interface between the UPF and the plant network is treated as a **conduit** in IEC 62443 terms: traffic crossing it passes through an industrial firewall with explicit allow-lists, and the 5G core and RAN each form their own zones with a defined security level target (SL-T).

### Native 5G Security Architecture (3GPP TS 33.501)

5G improves on 4G in several ways that matter for industrial deployments. The mechanisms below are standardized; whether each is *enabled* depends on the product and configuration.

#### Identity and Authentication

- **Subscriber concealment:** the permanent identifier **SUPI** is not sent in cleartext; the UE sends a **SUCI**, produced with the home network's public key using ECIES (Profile A or B). This defeats passive IMSI-catching of permanent identifiers. The *null scheme* exists in the standard and must be avoided in production.
- **Primary authentication:** **5G-AKA** or **EAP-AKA'** provides mutual authentication between UE and network. The USIM holds the long-term key K, and the home network verifies via AUSF/UDM (ARPF/SIDF functionality).
- **Secondary authentication:** EAP-based authentication between a UE and an external Data Network (for example an enterprise AAA server) when a PDU session is established, allowing the enterprise to apply an additional identity check independent of the cellular operator.
- **Key hierarchy:** derived keys (KAUSF, KSEAF, KAMF, then NAS and access-stratum keys) separate key usage across functions and layers.

#### Confidentiality and Integrity

| Layer | Protection | Algorithms |
| --- | --- | --- |
| NAS signalling (UE–AMF) | Ciphering and integrity | 128-NEA1/2/3, 128-NIA1/2/3 |
| AS signalling (RRC) | Ciphering and integrity | 128-NEA/NIA |
| User plane (UE–gNB) | Ciphering (integrity protection optional/configurable) | 128-NEA1/2/3, 128-NIA1/2/3 |
| Network interfaces (N2, N3) | Not natively mandated on all transports; use IPsec (or equivalent) | IPsec/IKEv2 with strong suites |
| SBA (core service interfaces) | TLS, with OAuth 2.0 authorization tokens | TLS 1.2+/1.3 |

Points that industrial designers should note:

- **Null algorithms (NEA0/NIA0):** the standard allows them for limited cases (such as certain emergency situations); production private networks should configure algorithm priority lists that never prefer them and should reject them where policy allows.
- **User-plane integrity protection** was introduced in Release 15 with data rate limitations for some UE classes, and later releases extended support. Confirm the actual UE and gNB capabilities in the chosen product before relying on it. [Version-dependent; verify with vendor documentation.]
- **Service-based interface security:** NFs authenticate each other and authorize requests using OAuth 2.0 access tokens issued by the NRF. Misconfigured or disabled TLS/OAuth in lab-derived deployments is a common weakness in open-source cores.

#### Network Slicing

Slices provide logical separation of traffic with distinct QoS, routing, and policy. For industrial use, a typical layout may include separate slices (or DNNs) for URLLC motion control, video/AR, and general IIoT telemetry. Slicing is a *logical* isolation mechanism, not a substitute for firewalls: shared components such as the gNB, AMF, or a common UPF can create cross-slice risk if resource limits, access control, and management-plane permissions are not configured per slice.

### Threat Landscape

#### Attack Surface Map

| Domain | Example weaknesses | Example attack |
| --- | --- | --- |
| Radio interface | Jamming, unauthenticated pre-security messages, rogue base stations | Denial of service; forcing UE to connect to a false cell to disrupt or observe |
| UE / SIM | Stolen SIMs, cloned or shared credentials, unlocked devices, weak module firmware | Unauthorized network access; use of a stolen device as a foothold |
| gNB / small cell | Physical access on the plant floor, debug ports, weak boot chain | Firmware tampering, credential extraction |
| Transport (N2/N3/F1/Xn) | Unencrypted backhaul, GTP-U exposure | Traffic interception, GTP spoofing or injection |
| 5G core | Vulnerable NFs, open SBI endpoints, default configs, unpatched open-source components | Unauthorized SBI calls, subscriber data theft, service disruption |
| Subscriber database | Weak protection of K/OPc, poor key ceremonies | Mass credential compromise |
| Management plane (OAM) | Flat network, shared admin accounts, exposed dashboards | Full-network control from a single compromised account |
| Cloud-native platform | Kubernetes misconfiguration, insecure images, weak secrets management | Container escape, lateral movement across NFs |
| N6 / data network | Direct routing to OT VLANs, no filtering | Compromised UE reaching PLCs and engineering workstations |
| Supply chain | Vendor remote access, unsigned updates, third-party RAN/core components | Compromised update or vendor account |
| Roaming/federation (if used) | Weak SEPP configuration, signaling abuse | Cross-network signalling manipulation |

#### Key Threat Scenarios

**1. Rogue base station and signalling attacks.** An attacker with a false gNB attempts to attract UEs, exploit pre-authentication messages, or cause denial of service. 5G reduces exposure through SUCI and stronger authentication, but broadcast information and some early messages remain unprotected by design. Mitigations include UE-side network selection restrictions (closed access groups, restricted PLMN/NID lists), RF monitoring, and physical access control.

**2. Radio jamming and interference.** Wideband or targeted jamming can disrupt URLLC processes. This is an availability threat that cryptography does not address; mitigation depends on RF survey and monitoring, spectrum planning, redundant coverage, and safe-state behavior of the industrial process when connectivity is lost.

**3. Stolen or cloned SIM/device.** A physical SIM removed from a device may grant network access unless bound to an IMEI/device identity or protected by secondary authentication. Use eSIM/iSIM where feasible, IMEI-to-IMSI binding policies, and secondary authentication to the enterprise AAA.

**4. Lateral movement from a compromised UE.** Once on the network, a compromised device tries to reach other UEs, the core, or OT assets. Mitigate with per-device policies, UE-to-UE traffic blocking at the UPF, small DNN/slice scopes, and a default-deny firewall at N6.

**5. Backhaul and interface abuse.** If N3 (GTP-U) is exposed, an attacker with network access can spoof or inject tunnel traffic. Use IPsec on untrusted paths, keep interfaces on isolated VLANs/VRFs, and filter GTP-U endpoints.

**6. Core and management compromise.** A vulnerable NF, exposed management interface, or compromised orchestrator can yield control over the entire network, including the ability to provision rogue subscribers or alter policies. Treat the management plane as the highest-value zone.

**7. Credential database compromise.** Theft of K/OPc values from UDM/UDR or provisioning systems undermines authentication for every affected SIM. Use HSM-backed key storage, strict provisioning workflows, and unique keys per SIM.

**8. Supply chain and vendor access.** Integrators frequently retain remote access for support; standing access to RAN or core management is a direct path into the network.

### Security Architecture Principles

**Key Points**

1. **Zone and conduit design:** treat the RAN, 5G core, management plane, and N6 data network as separate zones with defined security level targets under IEC 62443-3-2.
2. **Secure the N6 boundary:** every UPF-to-OT path passes through an industrial firewall with explicit allow rules per device group or slice.
3. **Per-device identity:** unique USIM credentials per device, bound to device identity, with revocation procedures.
4. **Least privilege for traffic:** minimal DNN/slice scopes, UE-to-UE isolation, and application-aware filtering.
5. **Hardened, isolated management plane:** dedicated VRF/VLAN, MFA, privileged access management, and full logging.
6. **Protect transport:** IPsec (or MACsec on trusted links) for N2/N3 and other interfaces that cross untrusted infrastructure.
7. **Fail-safe by design:** the industrial process must reach a safe state when radio connectivity is degraded; safety functions should not depend on the private network unless engineered and certified for it (for example using a black-channel protocol such as PROFIsafe or CIP Safety over the network with appropriate safety analysis).
8. **Operate as a security-monitored system:** integrate RAN, core, and UE telemetry into OT-aware monitoring.

### Standards and Framework Mapping

| Standard / framework | Relevance |
| --- | --- |
| 3GPP TS 33.501 | 5G system security architecture and procedures |
| 3GPP TS 33.5xx SCAS series | Security assurance specifications for individual network functions |
| GSMA NESAS | Network equipment security assurance scheme (vendor process and product evaluation) |
| 3GPP TS 23.501 / 23.503 | System architecture and policy (including NPN and slicing) |
| IEC 62443-3-2 / 3-3 | Zone and conduit risk assessment; system security requirements |
| IEC 62443-4-1 / 4-2 | Secure development lifecycle; component requirements |
| NIST SP 800-82 Rev. 3 | OT security guidance |
| NIST SP 1800-33 | 5G cybersecurity practice guide |
| NIST SP 800-53 | Control catalog for infrastructure and cloud components |
| ENISA 5G threat landscape and toolbox | EU-focused risk and mitigation measures |
| O-RAN Alliance security specifications | Open RAN interfaces and component security |
| MITRE FiGHT | Adversary tactics and techniques for 5G systems |

[Verify document numbers and current editions before citing them in formal compliance work.]

### Radio Access Network Security

- **Physical protection:** gNBs, DUs, and RUs on the plant floor or on towers should be in locked enclosures, with tamper switches, disabled or authenticated debug/console ports, and monitored access.
- **Secure boot and signed firmware:** the RAN software chain should be verified at boot and at update time.
- **Management interfaces:** disable unused services (Telnet, HTTP, SNMPv1/v2c); use SSH with keys or certificate-based access, NETCONF/RESTCONF over TLS, and SNMPv3 where SNMP is unavoidable.
- **Fronthaul and midhaul (eCPRI, F1, E1):** isolate on dedicated links or VLANs; apply MACsec or IPsec where the medium is shared or physically exposed.
- **Open RAN considerations:** O-RAN adds interfaces such as O1, A1, E2, and O2 plus RAN Intelligent Controllers (RICs) with third-party applications (xApps/rApps). These broaden the trust surface; enforce authentication, signed application packages, and isolation between applications.
- **RF monitoring:** periodic or continuous spectrum surveys to detect interference, jamming, and unauthorized transmitters.

### Core Network Security

#### Cloud-Native Hardening

Many private 5G cores run on Kubernetes or a virtualization platform. Apply standard hardening:

- Minimal, signed container images from a controlled registry; SBOMs and vulnerability scanning in CI/CD.
- Namespaces, network policies, and pod security standards restricting NF-to-NF communication to the required service flows.
- Secrets in an external secrets manager or HSM-backed store, not in environment variables or config maps.
- Dedicated nodes or clusters for user-plane functions with strict egress control.
- Runtime detection for container escape and unusual process behavior.

#### SBA Security

- Enforce **mutual TLS** between NFs with certificates issued by an internal PKI, and short certificate lifetimes with automated rotation.
- Enable **OAuth 2.0** authorization with NRF-issued tokens scoped to specific services.
- Restrict NRF registration so unauthorized NFs cannot register and impersonate a core function.
- Use a **SEPP** (or omit roaming entirely) at the network edge if the network federates with any external 5G network.

#### Subscriber Credential Management

- Generate and provision unique K and OPc values per SIM through a controlled workflow.
- Store K in an HSM-protected database where the product supports it, and restrict database access to the UDM/ARPF function.
- Maintain an inventory mapping SIM ICCID/IMSI to device, owner, and location, and automate deprovisioning on device retirement or loss.
- Consider eSIM with remote provisioning under enterprise-controlled profile management.

### Integrating with the Industrial Network

#### N6 Boundary and Firewalling

The UPF is effectively a router between the radio-connected devices and the plant network. Recommended controls:

- Place a stateful firewall (ideally industrial-protocol aware with deep packet inspection for OPC UA, Modbus/TCP, EtherNet/IP, PROFINET where applicable) between the UPF and OT networks.
- Assign **different IP pools per DNN/slice or device class** so the firewall can apply group-based rules.
- Block UE-to-UE communication at the UPF by default, permitting only defined peer flows.
- Prevent routes that would let 5G-attached devices reach engineering workstations, controllers' management ports, or the enterprise network unless explicitly required.

#### Example nftables Policy at the N6 Boundary

```bash
# Illustrative policy for a Linux-based N6 firewall
# 10.60.10.0/24 : URLLC device pool (robot controllers)
# 10.60.20.0/24 : IIoT telemetry pool
# 10.10.5.10    : OPC UA server in OT zone (TCP 4840)
# 10.10.5.20    : MQTT broker in DMZ (TCP 8883)

table inet n6_filter {
  chain forward {
    type filter hook forward priority 0; policy drop;

    ct state established,related accept
    ct state invalid drop

    # URLLC pool may reach only the OPC UA server
    ip saddr 10.60.10.0/24 ip daddr 10.10.5.10 tcp dport 4840 accept

    # Telemetry pool may publish only to the MQTT broker over TLS
    ip saddr 10.60.20.0/24 ip daddr 10.10.5.20 tcp dport 8883 accept

    # Block device-to-device traffic between 5G pools
    ip saddr 10.60.0.0/16 ip daddr 10.60.0.0/16 drop

    # Log and drop everything else from the 5G side
    ip saddr 10.60.0.0/16 log prefix "N6-DROP " limit rate 10/second drop
  }
}
```

#### Time-Sensitive Networking and 5G

3GPP Release 16 and later define integration of 5G with IEEE 802.1 TSN through TSN translators and a 5G system acting as a logical TSN bridge, along with support for 5G LAN-type services (Layer-2 style connectivity between devices). Security considerations:

- Time synchronization (gPTP or PTP profiles) becomes a target: spoofed or delayed time messages can disrupt coordinated motion control. Use authenticated time sources where supported and monitor for time offset anomalies.
- Layer-2 style 5G LAN services extend broadcast domains; restrict them to small groups and treat them like a VLAN with its own firewalling.
- Feature availability differs across vendors and releases. [Version-dependent; confirm in product documentation.]

### Configuration Audit Example

The following Python sketch checks a deployment description against a baseline of security settings. It is a simplified illustration of how a configuration baseline can be codified and run in CI or during commissioning, not a substitute for a real assessment.

```python
#!/usr/bin/env python3
"""Defensive audit of a private 5G deployment description against a baseline."""

BASELINE_RULES = [
    ("nas_ciphering_null_disabled",
     lambda c: "NEA0" not in c["core"]["nas_ciphering_order"][:1],
     "High", "NEA0 (null cipher) must not be the preferred NAS ciphering algorithm"),
    ("nas_integrity_null_disabled",
     lambda c: "NIA0" not in c["core"]["nas_integrity_order"],
     "High", "NIA0 must not be allowed for NAS integrity (except emergency-only policy)"),
    ("up_integrity_enabled",
     lambda c: c["ran"]["up_integrity"] in ("required", "preferred"),
     "Medium", "User-plane integrity protection should be at least preferred"),
    ("n2_n3_ipsec",
     lambda c: c["transport"]["n2_protection"] == "ipsec"
               and c["transport"]["n3_protection"] == "ipsec",
     "High", "N2/N3 backhaul must be protected (IPsec/MACsec) when not on a fully trusted wire"),
    ("sbi_tls",
     lambda c: c["core"]["sbi_tls"] and c["core"]["sbi_mtls"],
     "High", "Service-based interfaces need TLS with mutual authentication"),
    ("non_test_plmn",
     lambda c: (c["core"]["mcc"], c["core"]["mnc"]) != ("001", "01"),
     "Medium", "Test PLMN 001/01 in production risks collisions and misrouting"),
    ("unique_sim_keys",
     lambda c: c["sim"]["unique_k_per_sim"] and not c["sim"]["default_opc"],
     "High", "Every SIM needs unique K/OPc; default or reused keys are unacceptable"),
    ("suci_enabled",
     lambda c: c["core"]["suci_scheme"] in ("profile-a", "profile-b"),
     "Medium", "SUPI concealment (SUCI) should use ECIES profile A or B, not the null scheme"),
    ("mgmt_plane_isolated",
     lambda c: c["mgmt"]["dedicated_vrf"] and c["mgmt"]["mfa"],
     "High", "OAM/management plane must be isolated with MFA"),
    ("slice_isolation",
     lambda c: c["slicing"]["per_slice_upf"] and c["slicing"]["inter_slice_default_deny"],
     "Medium", "Critical slices should have separate UPF paths and default-deny between slices"),
    ("gnb_physical_hardening",
     lambda c: c["ran"]["secure_boot"] and c["ran"]["tamper_detect"],
     "Medium", "gNB/small cells on the plant floor need secure boot and tamper detection"),
]

def audit(cfg):
    findings = []
    for name, check, sev, msg in BASELINE_RULES:
        try:
            ok = check(cfg)
        except (KeyError, TypeError):
            ok = False
            msg += " (setting missing)"
        findings.append((name, sev, ok, msg))
    return findings

if __name__ == "__main__":
    lab_cfg = {
        "core": {"mcc": "001", "mnc": "01",
                 "nas_ciphering_order": ["NEA0", "NEA2", "NEA1"],
                 "nas_integrity_order": ["NIA2", "NIA1"],
                 "sbi_tls": True, "sbi_mtls": False, "suci_scheme": "null"},
        "ran": {"up_integrity": "not-needed", "secure_boot": False, "tamper_detect": False},
        "transport": {"n2_protection": "none", "n3_protection": "ipsec"},
        "sim": {"unique_k_per_sim": True, "default_opc": True},
        "mgmt": {"dedicated_vrf": True, "mfa": False},
        "slicing": {"per_slice_upf": False, "inter_slice_default_deny": True},
    }
    results = audit(lab_cfg)
    failed = [r for r in results if not r[2]]
    for name, sev, ok, msg in results:
        print(f"[{'PASS' if ok else 'FAIL'}] {sev:<6} {name}: {msg if not ok else 'ok'}")
    print(f"\n{len(failed)} of {len(results)} checks failed; "
          f"{sum(1 for r in failed if r[1]=='High')} High severity")
```

**Output**

```plaintext
[FAIL] High   nas_ciphering_null_disabled: NEA0 (null cipher) must not be the preferred NAS ciphering algorithm
[PASS] High   nas_integrity_null_disabled: ok
[FAIL] Medium up_integrity_enabled: User-plane integrity protection should be at least preferred
[FAIL] High   n2_n3_ipsec: N2/N3 backhaul must be protected (IPsec/MACsec) when not on a fully trusted wire
[FAIL] High   sbi_tls: Service-based interfaces need TLS with mutual authentication
[FAIL] Medium non_test_plmn: Test PLMN 001/01 in production risks collisions and misrouting
[FAIL] High   unique_sim_keys: Every SIM needs unique K/OPc; default or reused keys are unacceptable
[FAIL] Medium suci_enabled: SUPI concealment (SUCI) should use ECIES profile A or B, not the null scheme
[FAIL] High   mgmt_plane_isolated: OAM/management plane must be isolated with MFA
[FAIL] Medium slice_isolation: Critical slices should have separate UPF paths and default-deny between slices
[FAIL] Medium gnb_physical_hardening: gNB/small cells on the plant floor need secure boot and tamper detection

10 of 11 checks failed; 5 High severity
```

**Key Points from the example**

- The sample `lab_cfg` intentionally mirrors a typical lab or proof-of-concept deployment (test PLMN, null SUCI scheme, no backhaul protection). It shows how many defaults are unsuitable for production.
- Codifying the baseline as rules lets the same checks run at commissioning, after every change, and during periodic audits.
- The rule set is illustrative; the real baseline must be derived from the chosen vendor's configuration options, the site risk assessment, and applicable standards.

### Device and Module Security

Industrial UEs (PLC gateways, 5G modules, CPE routers, AGV computers, sensors) are often the weakest element:

- **Firmware integrity:** require signed firmware, secure boot, and a supported update mechanism from the module or CPE vendor.
- **Management exposure:** disable web UIs, Telnet, and unused services on CPEs; change default credentials; restrict administrative access to the management zone.
- **SIM handling:** lock SIMs to devices where the operator supports it, use PIN protection, and prefer eSIM for hard-to-access installations.
- **Device inventory:** maintain a passive and active asset inventory that records the 5G attachment (IMSI/IMEI, cell, DNN) alongside the OT asset record.
- **Lifecycle:** define onboarding, decommissioning, and lost-device procedures including immediate SIM/profile deactivation.
- **Local network behind the CPE:** if a 5G router serves a local Ethernet segment, treat that segment as part of the same zone as the CPE and apply consistent policies.

### Monitoring and Detection

#### What to Collect

| Source | Examples | Purpose |
| --- | --- | --- |
| RAN | Attach/registration failures, handover anomalies, RF quality, unexpected neighboring cells | Detect rogue cells, interference, coverage issues |
| Core (AMF/SMF/UPF/AUSF/UDM) | Registration rejects, authentication failures, PDU session creation, unusual DNN requests | Detect credential abuse and misconfiguration |
| SBA/NRF | NF registration events, token issuance, rejected service calls | Detect rogue or impersonated NFs |
| UPF/N6 | Flow logs, blocked connections, per-UE traffic profiles | Detect lateral movement and exfiltration |
| Management plane | Admin logins, configuration changes, software updates | Detect insider or account compromise |
| Platform | Container/host logs, Kubernetes audit logs, runtime alerts | Detect platform-level compromise |
| RF environment | Spectrum analyzer or sensor data | Detect jamming and unauthorized emitters |

#### Correlation Examples

- Repeated authentication failures from one IMSI across multiple cells: probable stolen or cloned SIM attempts or a misconfigured device.
- A known device (by IMEI) appearing under a different IMSI: SIM swap or device impersonation.
- A device in the URLLC pool suddenly contacting many internal hosts: lateral movement.
- Sudden growth in RRC connection failures with elevated RF noise: possible jamming or interference.
- New NF registrations at the NRF outside a maintenance window: potential rogue NF.

Integrate these into an OT-aware SIEM or security operations platform, and apply the same incident response playbooks used for other OT zones, extended with cellular-specific steps (SIM revocation, cell isolation, RF investigation).

### Resilience and Safety Considerations

- **Redundancy:** duplicate RAN coverage, redundant UPF/AMF instances, and dual N6 connections for critical processes.
- **Local survivability:** user-plane and essential control-plane functions run on-site so that loss of WAN or cloud connectivity does not stop the plant network.
- **Latency budgeting:** security controls (firewalls with deep inspection, IPsec, TLS inspection) add latency; validate against the process requirement. For a one-way latency budget, the end-to-end delay can be written as:

$$T_{e2e} = T_{radio} + T_{RAN} + T_{transport} + T_{UPF} + T_{security} + T_{app}$$

where $T_{security}$ includes firewall inspection and any tunnel encryption overhead. Measure each term in a representative test environment rather than relying on datasheet values.

- **Safe states:** define what each machine or process does on loss of link (stop, hold, degrade) and test it, including scenarios with deliberate jamming in a controlled RF test.
- **Safety functions:** if safety-rated communication is carried over 5G, use certified safety protocols with their own integrity mechanisms (black-channel principle) and do not rely on the network for safety integrity.

### Operating Model and Governance

- **Roles and responsibility matrix:** document who owns RAN, core, SIM/eSIM provisioning, N6 firewall, OT integration, and incident response (especially in managed-service or PNI-NPN models).
- **Contracts and SLAs:** require security patch timelines, vulnerability disclosure, log access, and exit provisions (data and credential export) from vendors and MNOs.
- **Change management:** treat RAN and core configuration as controlled OT changes, with review, testing in a staging environment, and rollback plans.
- **Patch management:** vulnerabilities in RAN software, core NFs, container platforms, and UE firmware require a coordinated process; test in a lab or digital twin before production.
- **Testing:** include private 5G in penetration tests and red-team exercises within legal and safety boundaries, and conduct RF testing only under the applicable regulatory authorization.
- **Regulatory compliance:** confirm spectrum license conditions, data localization needs, and sector rules (for example critical infrastructure directives).

### Risk Assessment Method

**Steps**

1. **Define use cases and criticality:** for each application (robot control, AGV, video, telemetry), record latency, reliability, and consequence of failure.
2. **Inventory assets and data flows:** UEs, RAN, core, management, N6 routes, and cloud connections.
3. **Assign zones and SL-T:** group assets by function and consequence; target security levels per IEC 62443-3-2.
4. **Perform threat modeling:** STRIDE against the data-flow diagram, supplemented by MITRE FiGHT techniques and vendor-specific threat information.
5. **Select controls** from the sections above and map them to IEC 62443-3-3 system requirements.
6. **Validate** through configuration audit, penetration testing, and RF/failure testing.
7. **Monitor and review** on a defined cadence and after any architectural change, new use case, or new vendor.

### Implementation Checklist

**Architecture and design**

- [ ] Deployment model chosen (SNPN, PNI-NPN, hybrid) with trust boundaries documented
- [ ] Zones and conduits defined for RAN, core, management, and N6
- [ ] Safe-state behavior defined for each use case on link loss

**Identity and cryptography**

- [ ] Unique K/OPc per SIM; provisioning workflow controlled and audited
- [ ] SUCI enabled with ECIES Profile A or B
- [ ] NAS/AS algorithm priority lists exclude null algorithms from preferred positions
- [ ] IPsec (or equivalent) on N2/N3 and other exposed interfaces
- [ ] mTLS and OAuth 2.0 on the service-based interfaces

**Network and OT integration**

- [ ] Industrial firewall at N6 with default-deny and per-pool rules
- [ ] UE-to-UE traffic blocked by default
- [ ] Slices/DNNs scoped to minimal reachability
- [ ] Secondary authentication to enterprise AAA where required

**Platform and management**

- [ ] Management plane isolated, MFA and privileged access management enforced
- [ ] Hardened, signed images; secrets in a dedicated store; network policies applied
- [ ] Vendor access just-in-time and monitored

**Operations**

- [ ] RAN, core, N6, and UE telemetry integrated in security monitoring
- [ ] RF monitoring and jamming response procedure defined
- [ ] Patch and change processes cover RAN, core, and devices
- [ ] Lost-device and SIM revocation runbook tested

### Common Pitfalls

- **Treating private 5G as "secure by default."** Security features such as SUCI, user-plane integrity, and interface protection depend on configuration and product support.
- **Shipping with lab defaults.** Test PLMN values, default SIM keys, permissive firewall rules, and open management interfaces frequently persist into production.
- **Flat connectivity to OT.** Routing the UPF straight into control networks makes every UE a potential OT foothold.
- **Ignoring the management plane.** A weakly protected orchestrator or OAM system bypasses every radio-layer protection.
- **Assuming slices are firewalls.** Logical slicing does not replace segmentation, per-slice policy, and monitoring.
- **Underestimating availability threats.** Cryptography does not stop jamming; resilience and safe-state design are required.
- **Unmanaged vendor access.** Integrator and MNO remote access can silently become the primary attack path.
- **No device lifecycle process.** Retired or stolen devices with active SIMs remain valid network credentials.
- **Overlooking UE firmware.** Modules and CPEs with unpatched software provide a foothold inside an otherwise well-designed network.

**Conclusion**

Private wireless and 5G give industrial organizations a high-performance, mobile, and standardized connectivity platform with a stronger native security model than older wireless technologies, including mutual authentication, concealed subscriber identities, and integrity-protected signalling. That advantage is realized only when the deployment is engineered as part of the OT security architecture: unique credentials per device, protected interfaces, a hardened management plane, a firewalled and minimal N6 boundary, continuous monitoring, and process designs that remain safe when the radio link does not. Treat the 5G network as a new set of zones and conduits with its own owners, lifecycle, and assurance evidence rather than as an invisible cable.

**Related Topics**

- IEC 62443 zone and conduit design for wireless and cellular assets
- 3GPP TS 33.501 key hierarchy, 5G-AKA, and EAP-AKA' in detail
- Network slicing security and multi-tenant isolation
- Open RAN (O-RAN) security architecture and xApp/rApp trust models
- 5G and TSN integration, time synchronization security
- MITRE FiGHT and threat modeling for 5G systems
- Secure eSIM/SIM provisioning and remote SIM management
- Industrial firewalls and deep packet inspection for OT protocols
- Wi-Fi 6/6E/7 and private LTE compared with private 5G in industrial settings
- RF security: spectrum monitoring, jamming detection, and countermeasures
- Cloud-native security for containerized network functions
- Safety-rated communication (black channel) over wireless networks