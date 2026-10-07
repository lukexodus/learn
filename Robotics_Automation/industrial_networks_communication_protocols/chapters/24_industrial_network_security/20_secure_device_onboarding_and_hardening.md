## Secure Device Onboarding and Hardening


### Overview

**Secure device onboarding** is the controlled process of introducing a new or replacement device into an industrial network: establishing its identity, provisioning credentials, applying a verified configuration, and granting it the minimum network access it needs. **Hardening** is the systematic reduction of a device's attack surface by disabling unneeded services, removing default accounts and credentials, enforcing strong authentication and cryptography, restricting management access, and locking down configuration and firmware. Together they establish a trustworthy baseline at the start of a device's lifecycle and preserve it through operation, maintenance, and decommissioning.

In operational technology (OT), these activities are constrained by long device lifetimes, limited compute and memory, proprietary firmware, vendor-controlled configuration tools, safety certification, and the need for availability. Many field devices lack modern security features (no TLS, no role-based access, shared default passwords), so hardening often combines **device-level settings** with **compensating network controls** such as segmentation, port security, and allow-listed conduits.

Relevant standards and guidance:

- **IEC 62443-4-2**: technical security requirements for IACS components (embedded devices, host devices, network devices, software applications), including identification and authentication (CR 1.x), use control (CR 2.x), system integrity (CR 3.x), data confidentiality (CR 4.x), restricted data flow (CR 5.x), and resource availability (CR 7.x).
- **IEC 62443-4-1**: secure product development lifecycle (supplier side), including secure update and defect management.
- **IEC 62443-3-3**: system-level requirements (SR 1.x identification and authentication, SR 2.x use control, SR 3.x integrity, SR 7.x availability) and **IEC 62443-2-1 / 2-3 / 2-4**: asset-owner program, patching, and service-provider requirements.
- **IEC 62443-3-2**: zone and conduit risk assessment, which determines where a newly onboarded device belongs.
- **NIST SP 800-82 Rev. 3**: Guide to OT Security.
- **NIST SP 800-53** and **NIST SP 800-123** (general server hardening), and **NIST SP 800-70** (security configuration checklists).
- **CIS Benchmarks** (operating systems, network devices) and vendor hardening guides.
- **IEEE 802.1AR**: secure device identity (IDevID and LDevID).
- **IEEE 802.1X**: port-based network access control.
- **FIDO Device Onboard (FDO)** specification and **IETF BRSKI** (RFC 8995, Bootstrapping Remote Secure Key Infrastructure) for zero-touch onboarding.
- **IETF EST** (RFC 7030) and **SCEP** (RFC 8894) for certificate enrollment.
- **IEC 62351** (power systems communications security), **ISA/IEC 62443-4-2** conformance, and **CISA** guidance on secure-by-design and default-credential elimination.

**Key Points**

- Onboarding establishes **who the device is** and **what it may do**. Hardening establishes **what the device exposes**. Both are required.
- A device should never join a production zone before identity, configuration, and firmware have been verified in a staging environment.
- Default credentials, open management services, and unauthenticated engineering protocols remain among the most common weaknesses in OT devices.
- Where a device cannot be hardened internally, enforce the missing controls at the network edge (port security, MAC authentication bypass in a restricted VLAN, firewall allow-lists, protocol filtering).
- Hardening must be validated against operations: some hardening settings (disabling a service, enabling strict authentication, changing timeouts) can break interoperability or availability. Test before deployment.
- Device features, defaults, and supported mechanisms vary by vendor, model, and firmware version. Always consult supplier documentation.

---

### Device Lifecycle and Security Touchpoints

```mermaid
flowchart LR
    A[Procurement and supply chain checks] --> B[Receiving and integrity verification]
    B --> C[Staging: factory reset, firmware verification]
    C --> D[Identity and credential provisioning]
    D --> E[Hardening and baseline configuration]
    E --> F[Configuration backup and inventory registration]
    F --> G[Network onboarding: zone, VLAN, access policy]
    G --> H[Commissioning and acceptance testing]
    H --> I[Operation: monitoring, patching, drift detection]
    I --> J[Maintenance and replacement]
    J --> C
    I --> K[Decommissioning: credential revocation, data sanitization]
```

| Phase | Security Objectives |
| --- | --- |
| **Procurement** | Require supplier conformance (IEC 62443-4-1/4-2), SBOM, secure update, no hardcoded credentials, documented hardening guidance |
| **Receiving** | Check tamper evidence, verify serial and model against order, verify firmware hash or signature |
| **Staging** | Work in an isolated build network; reset to factory state; load verified firmware; apply baseline |
| **Identity provisioning** | Establish unique device identity and credentials; enroll certificates |
| **Hardening** | Disable unused services, set secure defaults, restrict management |
| **Registration** | Record in asset inventory with owner, zone, criticality, firmware, configuration hash |
| **Network onboarding** | Place in the correct zone, enforce access control, apply firewall conduits |
| **Commissioning** | Functional and security acceptance testing, backup of final configuration |
| **Operation** | Monitor, patch, rotate credentials, detect configuration drift |
| **Decommission** | Revoke identity, wipe or destroy storage, remove from inventory and rules |

---

### Supply Chain and Receiving Controls

Before any device touches the network:

1. **Procure from authorized channels** and verify the order against the delivered model, hardware revision, and serial number.
2. **Inspect packaging and tamper seals.** Unexplained damage, missing seals, or modified labels warrant quarantine.
3. **Verify firmware authenticity.** Compare the vendor-published hash or validate the digital signature of firmware before installation.
4. **Obtain an SBOM** where the supplier provides one, and record third-party components for vulnerability tracking.
5. **Check for counterfeit or gray-market indicators** (unusual firmware versions, mismatched MAC OUIs, altered branding).
6. **Quarantine and stage** devices in an isolated bench network before field deployment.

Example hash and signature verification before loading firmware:

```text
sha256sum device_firmware_v3.4.2.bin
# Compare with the hash published on the supplier's security portal
gpg --verify device_firmware_v3.4.2.bin.sig device_firmware_v3.4.2.bin
```

Hash comparison only helps if the reference value is obtained through a channel independent of the download. Prefer signed firmware with a verified vendor public key. [Inference]

---

### Device Identity and Trust Anchors

#### Types of Device Identity

| Identity Type | Description | Strength |
| --- | --- | --- |
| **MAC address** | Layer 2 identifier | Weak; easily spoofed |
| **IP address / hostname** | Network identifier | Weak; mutable |
| **Shared password / pre-shared key** | Common secret across devices | Weak; one leak compromises many |
| **Unique per-device password** | Individual secret | Moderate; depends on storage and rotation |
| **Device certificate (X.509)** | Cryptographic identity bound to a private key | Strong, especially with hardware-protected keys |
| **IEEE 802.1AR IDevID** | Manufacturer-installed initial device identity, typically a certificate bound to a key in a secure element or TPM | Strong; enables zero-touch onboarding |
| **IEEE 802.1AR LDevID** | Locally significant identity issued by the asset owner's CA after onboarding | Strong; asset-owner controlled |

#### Hardware Roots of Trust

- **TPM / secure element / HSM** stores private keys so they cannot be extracted by copying firmware or storage.
- **Secure boot** verifies that bootloader and firmware are signed by a trusted key before execution.
- **Measured boot / remote attestation** reports firmware state to a verifier, where supported.
- **Signed firmware and configuration** prevent installation of unauthorized images.

Many legacy OT devices lack these features. For such devices, rely on physical security, network allow-listing, and configuration integrity monitoring.

#### Certificate Roles in an OT PKI

```mermaid
flowchart TD
    ROOT[Offline Root CA] --> ICA[Issuing CA for OT devices - online, restricted]
    ROOT --> VCA[Vendor trust anchor - IDevID root, imported as trusted for bootstrapping only]
    ICA --> LD1[LDevID: PLC / controller]
    ICA --> LD2[LDevID: switch / firewall]
    ICA --> LD3[LDevID: HMI / server]
    ICA --> RAD[RADIUS server certificate]
    VCA --> ID1[IDevID: factory device identity]
    ID1 -. proves origin during onboarding .-> ICA
```

Principles:

- Keep the **root CA offline**, and use a dedicated issuing CA for OT with narrowly scoped certificate templates.
- Limit certificate **lifetimes** to what the device can renew, and plan renewal for devices that may be offline for long periods. Expired certificates remove devices from the network.
- Provide **revocation** (CRL or OCSP) that is reachable from OT zones, or design short-lived certificates where revocation is impractical.
- Require accurate **time** (NTP or PTP) on devices, because certificate validation depends on it.
- Store private keys in hardware where available, and never share one key across devices.

---

### Onboarding Models

| Model | How It Works | Typical Use | Considerations |
| --- | --- | --- | --- |
| **Manual staging and provisioning** | Technician configures each device on a bench using engineering tools | Legacy PLCs, drives, instruments | Reliable but labor-intensive; error-prone without checklists and templates |
| **Template / golden image deployment** | Clone a validated configuration or image to many devices | Servers, HMIs, switches | Must personalize identity and secrets per device |
| **Certificate enrollment (EST / SCEP)** | Device requests an LDevID from the CA after bootstrap credential check | Managed switches, firewalls, gateways, modern controllers | Needs a bootstrap secret or IDevID to authenticate the request |
| **Zero-touch onboarding (BRSKI, FDO)** | Device proves its manufacturer identity, and the asset owner's domain takes ownership automatically | Large rollouts of capable devices | Requires vendor support and supply-chain integration |
| **802.1X / NAC-gated onboarding** | Device connects to a quarantine network, authenticates, and is moved to its target zone | IT-like OT segments | Needs a supplicant; fallback required for legacy gear |
| **MAC Authentication Bypass in restricted VLAN** | Switch authorizes known MACs against a database, applying a restrictive access policy | Devices without supplicants | MAC is spoofable, so limit what the device can reach |
| **Static binding with port security** | Switch port bound to one MAC, unused ports disabled | Fixed field devices | Needs an administrative step at device replacement |

#### Zero-Touch Onboarding Concepts

**BRSKI (RFC 8995)** lets a new device discover a local registrar, present its IDevID certificate, and obtain a voucher from the manufacturer's authorized signing service (MASA) that tells the device which domain owns it. The device then trusts that domain and can enroll for an LDevID (usually via EST). The sequence builds trust in both directions: the registrar verifies the device's origin, and the device verifies the legitimacy of its new owner.

**FIDO Device Onboard (FDO)** follows a different model: a manufacturer-generated ownership voucher is transferred along the supply chain to the asset owner. At first boot the device contacts a rendezvous service, authenticates, and is provisioned with credentials and configuration by the owner's onboarding service.

Industrial adoption of these specifications is uneven. Support depends on vendor and product line, so verify availability per device. [Unverified]

#### EST Enrollment Example (Illustrative)

```text
# Generate a key pair and CSR on the device or a secure provisioning host
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes \
  -keyout plc-a12.key -out plc-a12.csr -subj "/CN=plc-a12.plant.example/O=Plant"

# Enroll against an EST server (illustrative curl form; real clients use TLS client auth or HTTP auth)
curl --cacert est-ca.pem --cert bootstrap.crt --key bootstrap.key \
  -H "Content-Type: application/pkcs10" --data-binary @plc-a12.csr.b64 \
  https://est.ot.plant.example/.well-known/est/simpleenroll
```

Many embedded devices implement enrollment internally through their own management interface or vendor tooling, and the exact request format differs by product.

---

### Network Onboarding Workflow

A staged workflow limits the risk of introducing an unvetted device into production.

```mermaid
sequenceDiagram
    participant T as Technician / Provisioning System
    participant B as Staging (Bench) Network
    participant INV as Asset Inventory / CMDB
    participant CA as PKI / Enrollment Service
    participant SW as Access Switch (Port Security / 802.1X)
    participant NAC as RADIUS / NAC
    participant P as Production Zone
    T->>B: Connect new device to isolated bench network
    T->>B: Verify firmware, factory reset, load baseline config
    T->>CA: Enroll certificate or provision unique credentials
    T->>INV: Register asset (serial, MAC, firmware, config hash, owner, zone)
    T->>SW: Install in field, port configured per inventory
    SW->>NAC: Authenticate (802.1X or MAB)
    NAC->>SW: Authorize with zone VLAN and restricted ACL
    SW->>P: Device reaches only permitted peers
    T->>P: Acceptance testing (functional and security)
    T->>INV: Update with commissioned configuration and backup reference
```

Key controls during network onboarding:

- **Pre-register** the device in the inventory so that an unexpected device is detectable as unknown.
- Use **port security** (static or sticky MAC with an appropriate maximum), **802.1X**, or MAB so only authorized devices obtain access.
- Place the device in the correct **zone and VLAN** with firewall conduit rules that allow only required flows and protocols.
- Keep a **quarantine or staging VLAN** with no route to production for devices awaiting validation.
- Verify DHCP, static IP, and DNS settings follow the addressing plan. Prefer static or reserved addresses for controllers.
- **Document** the final state (configuration backup, firmware version, certificate serial) at commissioning.

---

### Hardening Principles

1. **Least functionality**: enable only the services, protocols, and features required for the device's role.
2. **Least privilege**: assign users and services the minimum rights, and separate operator, engineer, and administrator roles.
3. **Secure by default configuration**: change every default setting that affects security.
4. **Defense in depth**: combine device-level controls with network, host, and physical controls.
5. **Fail-secure and fail-safe awareness**: consider the safety and availability impact of each hardening step.
6. **Verifiability**: every hardened setting should be checkable and recorded in a baseline.
7. **Maintainability**: hardening that operators cannot sustain will be bypassed, so keep procedures documented and practical.

---

### Hardening Domains

#### 1. Accounts and Authentication

| Control | Practice |
| --- | --- |
| Default credentials | Change or disable all vendor defaults before connecting to production; check for hidden or service accounts documented in advisories |
| Unique credentials | Never share one password or key across devices |
| Strong authentication | Prefer certificates or multifactor authentication for administrative access where supported |
| Centralized authentication | Integrate with RADIUS or TACACS+ (and LDAP/AD for servers) for individual accountability and central revocation |
| Role-based access control | Separate read-only operator, engineer, and administrator roles |
| Local fallback account | Keep a protected local break-glass account in case central authentication is unavailable, stored in a vault and monitored |
| Lockout and rate limiting | Enable where supported, taking care that lockout cannot be abused to deny operator access during an incident |
| Password policy | Enforce length and rotation rules suited to the device, and store credentials in a privileged access management or vault system |
| Session timeouts | Terminate idle management sessions |

#### 2. Services, Ports, and Protocols

- Disable unused services such as HTTP/HTTPS web servers, FTP, TFTP, Telnet, SNMPv1/v2c, SSH if not used, UPnP, Bluetooth, USB, discovery protocols on untrusted ports, and engineering protocols not needed in operation.
- Replace cleartext management protocols with secure equivalents (SSH instead of Telnet, HTTPS instead of HTTP, SFTP or SCP instead of FTP/TFTP, SNMPv3 instead of SNMPv1/v2c).
- Restrict **remaining management services** to a defined management network or specific source addresses using device ACLs.
- Document each enabled service with its business justification.
- For industrial protocols: where the device supports secure variants (OPC UA with signing and encryption, Modbus/TCP Security, DNP3 Secure Authentication v5, CIP Security, IEC 62351, PROFINET Security Class features, S7comm-plus integrity), enable them and test interoperability. Where it does not, restrict reachability at the network layer.

#### 3. Cryptography and Communications

- Use current protocol versions (TLS 1.2 or later, with strong cipher suites), disable SSL and obsolete TLS versions, and disable weak ciphers and key exchanges.
- Replace factory self-signed certificates with certificates issued by the organization's CA where supported.
- Use sufficient key sizes and modern algorithms (for example, ECDSA P-256 or RSA 2048+). Plan for algorithm transitions, including post-quantum considerations for long-lived devices. [Speculation]
- Protect stored secrets (passwords, keys) using device secure storage, and avoid plaintext credentials in project files.
- Enforce integrity and authenticity on firmware and configuration updates.

#### 4. Management Plane Isolation

- Separate **management traffic** from **process traffic** using dedicated management VLANs, out-of-band networks, or management interfaces.
- Require access through **jump hosts** with multifactor authentication and session logging rather than direct engineer-laptop connections.
- Restrict engineering software connections so that only designated engineering workstations may program or configure controllers.
- Disable or restrict remote programming and online-edit features when not needed.

#### 5. Physical and Local Interface Hardening

- Disable or physically protect unused **USB, serial, console, and debug ports** (including JTAG/UART access on circuit boards where feasible).
- Use **key switches or mode selectors** on controllers (RUN/PROGRAM/REMOTE) and keep them in RUN mode during production, with monitored mode changes.
- Lock cabinets and enclosures, use tamper detection where available, and control keys.
- Protect memory cards and removable storage with access control and inventory.
- Use port locks or blockers for unused Ethernet ports, and disable unused switch ports.

#### 6. Logging, Time, and Monitoring

- Enable security-relevant logging: logons and failures, configuration changes, mode changes, program downloads, firmware updates, and service restarts.
- Forward logs to a central collector or SIEM using syslog (TCP/TLS when supported) or the vendor's mechanism.
- Configure **NTP or PTP** from an authenticated, internal time source so timestamps and certificate validation are accurate.
- Enable SNMPv3 traps or equivalent for health and security events.
- Ensure devices that cannot log are covered by network monitoring and firewall logs.

#### 7. Firmware and Software Integrity

- Install only supplier-signed, supplier-approved firmware.
- Disable unsigned or unverified update paths where the device allows it.
- Record firmware version, hash, and configuration hash in the inventory.
- Keep a **known-good backup** of logic and configuration, with a hash, stored securely and offline.
- Detect configuration drift by periodically comparing the running configuration against the baseline.

#### 8. Host Hardening (Windows and Linux in OT)

For HMIs, SCADA servers, historians, and engineering workstations:

- Apply a **CIS Benchmark** or vendor-approved hardening profile, checked against the DCS/SCADA vendor's compatibility statements.
- Remove unneeded roles, software, and services. Disable SMBv1, LLMNR, NetBIOS over TCP/IP, and legacy protocols where not required.
- Enable host firewall with explicit allow rules for required ports only.
- Use **application allow-listing** (for example, AppLocker, Windows Defender Application Control, or third-party tools) to limit executables to the approved set.
- Restrict **removable media** by policy and device control.
- Enforce least-privilege accounts, remove local admin rights from operators, and use local administrator password management (such as LAPS) to avoid shared admin passwords.
- Enable **Secure Boot**, TPM-backed disk encryption where appropriate, and BIOS/UEFI passwords.
- Use kiosk or restricted shell modes for operator stations.
- Keep an approved patch process (see patch management) and vendor-qualified updates.
- Place an endpoint protection or detection tool only if the vendor supports it, and tune exclusions as the vendor documents.

#### 9. Network Device Hardening (Switches, Routers, Firewalls)

Representative Cisco IOS style baseline (syntax differs across vendors and versions):

```text
! Management access
no ip http server
ip http secure-server
no service tcp-small-servers
no service udp-small-servers
service password-encryption
enable secret 9 <hash>
!
aaa new-model
aaa authentication login default group tacacs+ local
aaa authorization exec default group tacacs+ local
aaa accounting commands 15 default start-stop group tacacs+
!
ip ssh version 2
crypto key generate rsa modulus 3072
line vty 0 4
 transport input ssh
 access-class MGMT-ONLY in
 exec-timeout 10 0
 login authentication default
!
ip access-list standard MGMT-ONLY
 permit 10.10.50.0 0.0.0.255
!
snmp-server group OT-RO v3 priv read OT-VIEW
snmp-server user otmon OT-RO v3 auth sha <auth-pass> priv aes 128 <priv-pass>
!
logging host 10.10.60.20 transport tcp port 6514
logging trap informational
ntp server 10.10.60.5
ntp authenticate
!
no cdp run               ! or restrict CDP/LLDP to trusted ports
no ip source-route
no ip proxy-arp
!
! Unused ports
interface range GigabitEthernet1/0/20 - 24
 shutdown
 switchport mode access
 switchport access vlan 999
!
! Access ports
interface GigabitEthernet1/0/5
 switchport mode access
 switchport nonegotiate
 spanning-tree portfast
 spanning-tree bpduguard enable
 switchport port-security
 switchport port-security maximum 1
 storm-control broadcast level 1.00
```

Additional switch and firewall practices:

- Disable dynamic trunking (DTP), set explicit trunk allowed VLAN lists, and use a non-default native VLAN.
- Enable DHCP snooping, Dynamic ARP Inspection, and IP Source Guard where appropriate.
- Back up configurations automatically, and alert on unauthorized configuration changes.
- Use firewall **deny-by-default** conduit rules with documented allow rules per flow.
- Keep management interfaces out of data VLANs.

#### 10. Controller and Embedded Device Hardening (Generic Checklist)

Specific features vary by vendor. Common items:

- Set a **project or CPU protection password** and access level (for example, require authentication for read, write, or full access).
- Disable the **web server**, **FTP**, **OPC** or other servers not in use.
- Restrict **PUT/GET or remote access** permissions where such options exist.
- Limit **IP access lists** for engineering connections where the controller supports allow-listing.
- Enable **communication encryption/integrity** features if present (for example, secured communications between engineering tool and controller).
- Set the **mode switch** to RUN and use monitored mode changes.
- Disable unused **fieldbus or communication modules**.
- Set controllers to **fail to a safe state** on communication loss in line with the safety design.
- Document configured **timeouts and watchdogs** and verify that hardening does not interfere with them.

#### 11. Wireless and Remote Access Devices

- Use WPA2/WPA3-Enterprise with certificates rather than shared keys, disable WPS, and disable unneeded SSIDs.
- Change default administrative credentials, disable remote management from the WAN, and restrict management to a trusted VLAN.
- For cellular gateways and remote terminal units, use VPN or private APN, change default SIM and device credentials, and restrict inbound access.
- Place wireless access in a dedicated zone with firewalling to OT zones.

---

### Baselines, Templates, and Configuration Management

A **security baseline** is the documented, approved configuration for a device class. Build one per model and role.

| Baseline Element | Content |
| --- | --- |
| Identity | Naming convention, certificate template, credential policy |
| Firmware | Approved version and hash |
| Services | Enabled and disabled lists with justification |
| Authentication | Roles, central auth integration, local fallback |
| Network | VLAN, IP scheme, ACLs, allowed peers and protocols |
| Logging | Destinations, events, time sources |
| Crypto | Protocol versions, cipher suites, certificates |
| Physical | Port states, mode switch position, seals |
| Verification | Test commands or scans that confirm each setting |

#### Configuration-as-Code and Drift Detection

- Store baselines and device configurations in a **version-controlled repository** with change review.
- Automate **compliance checks** against the baseline, and report deviations.
- Compare running configuration to approved baselines on a schedule, and trigger an alert or ticket on drift.
- Link changes to **Management of Change (MOC)** records so authorized and unauthorized changes are distinguishable.

Example automated check of a switch configuration against a baseline using Ansible (illustrative):

```text
- name: Verify hardening baseline on access switches
  hosts: ot_access_switches
  gather_facts: no
  tasks:
    - name: Collect running config
      cisco.ios.ios_command:
        commands: show running-config
      register: cfg

    - name: Assert HTTP server disabled
      assert:
        that:
          - "'no ip http server' in cfg.stdout[0]"
        fail_msg: "Cleartext HTTP server not disabled"

    - name: Assert SSH v2 only
      assert:
        that:
          - "'ip ssh version 2' in cfg.stdout[0]"
        fail_msg: "SSH version 2 not enforced"
```

Modules, collections, and syntax vary by Ansible version and network operating system. Test automation against lab devices first, and take care with write operations on production OT networks.

Example compliance scan of a Linux host with OpenSCAP (illustrative):

```text
oscap xccdf eval --profile xccdf_org.ssgproject.content_profile_cis \
  --results results.xml --report report.html /usr/share/xml/scap/ssg/content/ssg-rhel9-ds.xml
```

Profile names and content files depend on the operating system and package versions.

---

### Hardening Verification and Testing

| Technique | Purpose | OT Considerations |
| --- | --- | --- |
| **Configuration review** | Compare settings against baseline | Safe; read-only access |
| **Passive monitoring** | Confirm no unexpected services or protocols appear | Safe; no device impact |
| **Credentialed host scanning** | Check patches, settings, and software on Windows and Linux hosts | Test scan policies first; validate with vendor |
| **Targeted port checks on lab or bench copies** | Confirm closed ports and disabled services | Prefer bench units; avoid broad scans on live controllers |
| **Vulnerability assessment on staged devices** | Identify known weaknesses before deployment | Perform in staging, not production |
| **Protocol fuzzing and robustness testing (for example, Achilles-style certification)** | Test the device network stack resilience | Lab only; may crash devices |
| **Penetration testing** | Validate defenses end to end | Prefer test environments, FAT/SAT phases, or outage windows |

Example of a verification on a bench device (not for live controllers):

```text
nmap -sT -Pn -T2 -p 21,22,23,80,102,443,502,4840,44818 192.168.100.20
```

Even modest scans can destabilize some legacy devices, so run them only against bench units or during approved windows. [Unverified]

Acceptance criteria example:

1. Only documented ports respond.
2. Default credentials no longer work.
3. Management access works only from the jump host and management VLAN.
4. Logs arrive at the collector with correct timestamps.
5. Firmware hash matches the approved version.
6. Device operates correctly in functional tests, including loss-of-communication and restart behavior.
7. Configuration backup is stored and recorded in the inventory.

---

### Replacement, Maintenance, and Decommissioning

#### Device Replacement

- Use a **documented procedure** that restores the golden configuration and re-establishes identity (new certificate or credential for the replacement unit, not a copy of the old device's private key where avoidable).
- Update port security bindings, MAB/NAC database entries, and firewall rules that depend on MAC or address.
- Revoke the old device's certificate and credentials.
- Keep spare devices **pre-staged** (firmware verified, baseline applied) to shorten recovery without bypassing controls.

#### Vendor and Maintenance Access

- Provide a controlled path: temporary accounts or time-limited certificates, access through the jump host, session recording, and approval per work order.
- Scan or verify vendor laptops and media before connecting, or use vendor-supplied devices placed in a restricted maintenance zone.
- Disable or remove temporary access after work.

#### Decommissioning

1. Remove the device from production flows and firewall rules.
2. **Revoke certificates** and delete accounts and API tokens associated with it.
3. **Sanitize storage**: factory reset at minimum, secure erase or physical destruction for devices holding credentials, project logic, or network maps. Follow NIST SP 800-88 media sanitization guidance.
4. Update the inventory (retire record, keep history).
5. Recover or destroy removable media and keys.
6. Dispose of or return equipment through a controlled process. Retained devices can leak configuration data and credentials.

---

### Risk-Based Prioritization of Hardening Effort

A simple approach to rank hardening work across a large fleet:

$$R_{device} = C \times E \times (1 - H)$$

where $C$ is criticality (safety or production impact, 0 to 1), $E$ is exposure (network reachability from untrusted zones, 0 to 1), and $H$ is the existing hardening level (0 to 1, from baseline compliance checks). Prioritize devices with the highest $R_{device}$. This is an illustrative heuristic, since the weights and scales are organization-defined. [Inference]

Hardening coverage can be tracked as:

$$HC = \frac{N_{compliant}}{N_{in\text{-}scope}} \times 100\%$$

where $N_{compliant}$ is the number of devices meeting their baseline.

Example: 420 of 500 in-scope devices meet baseline, so $HC = 84\%$. Report this together with the number of approved exceptions, which carry compensating controls.

---

### Compensating Controls for Devices That Cannot Be Hardened

| Limitation | Compensating Control |
| --- | --- |
| No authentication or shared default password | Strict firewall allow-list; restrict to engineering workstation; jump host with MFA; monitoring of all engineering protocol use |
| Cleartext protocol only | Segmentation, VPN or MACsec on the link where supported, protocol-aware firewall filtering |
| No logging | Network sensors, firewall logs, switch-port monitoring |
| No secure update path | Physical protection, change windows, supplier-supported replacement plan |
| No supplicant for 802.1X | MAB in a restricted VLAN, static port security, dACL limiting reachable peers |
| End-of-life firmware with known vulnerabilities | Isolation in a dedicated zone, virtual patching, enhanced monitoring, replacement roadmap |
| Cannot disable unnecessary service | Block the service port at the nearest conduit or device ACL |

Each exception should be **documented, owned, time-limited, and reviewed**.

---

### Common Pitfalls

- **Leaving default credentials in place**, especially on drives, gateways, cameras, and network devices installed during commissioning.
- **Shared accounts and shared keys** across many devices, which defeat accountability and make revocation impossible.
- **Onboarding directly into production** without a staging step, leaving unverified firmware and settings in service.
- **Hardening that breaks operations**, such as disabling a service used by a vendor tool, or enabling encryption that a legacy peer cannot negotiate. Test with the full system.
- **Relying on MAC address as identity** without limiting what a MAC-authorized device can reach.
- **Ignoring expired certificates and clock drift**, causing sudden loss of connectivity.
- **No baseline or drift detection**, so hardened settings are quietly reversed during maintenance.
- **Unmanaged engineering laptops and vendor tools**, which carry project files with credentials and bypass controls.
- **Hardening the device but not the management path** (for example, unrestricted access to the engineering workstation or jump host).
- **Leaving unused ports and services enabled** because "the process may need them later."
- **Forgetting decommissioning**, leaving stale certificates, accounts, firewall rules, and readable storage.
- **Assuming vendor defaults are secure** or that a supplier's hardening guide is complete without verification.
- **Treating hardening as a one-time event**, rather than a lifecycle activity tied to patching and MOC.
- **Overlooking safety implications**, such as changing controller mode, timeouts, or network behavior on safety-related devices without functional safety review.

---

### Implementation Methodology

1. **Inventory and classify** devices by type, role, criticality, and hardening capability.
2. **Define baselines** per device class using vendor guides, IEC 62443-4-2 capabilities, and CIS Benchmarks, and approve them with operations and safety.
3. **Establish a staging environment** and an onboarding procedure with checklists and approvals.
4. **Build the identity infrastructure** (PKI, RADIUS, vault for secrets) sized for the fleet and the OT availability requirements.
5. **Pilot** on a low-risk area, measure effects, and adjust the baselines.
6. **Automate** configuration deployment, verification, and drift detection where tools allow, with human approval for changes to controllers.
7. **Roll out by zone and criticality**, using MOC and maintenance windows.
8. **Monitor and verify** continuously, including log source health and compliance dashboards.
9. **Manage exceptions** with compensating controls and expiry dates.
10. **Review periodically**, updating baselines for new firmware, advisories, and lessons learned.

---

### Practical Examples

#### Example 1: Onboarding a Replacement PLC

1. A failed PLC is replaced with a pre-staged spare whose firmware hash was verified on the bench.
2. The technician loads the approved project from the version-controlled backup and applies the baseline (web server off, access protection enabled, IP allow-list for engineering).
3. Port security is updated for the new MAC and the 802.1X/MAB database entry is replaced.
4. The inventory is updated, the old device's credentials are revoked, and acceptance tests confirm I/O, redundancy behavior, and logging.
5. Passive monitoring confirms only expected flows from the new controller.

#### Example 2: Zero-Touch Onboarding of Managed Switches

A new industrial switch with an IDevID boots in a staging VLAN, discovers the site registrar (BRSKI), receives a voucher, enrolls for an LDevID via EST, and downloads its baseline configuration from the configuration server. The device is then moved by the NAC system to the management VLAN. The inventory, RADIUS, and monitoring entries are generated automatically from the provisioning record. Support for these workflows depends on switch vendor and model.

#### Example 3: Hardening a Legacy RTU with No Authentication

The RTU speaks a cleartext serial-over-IP protocol and has no accounts.

- Place the RTU in a dedicated zone, and permit only the SCADA master to reach the protocol port.
- Use a protocol-aware firewall or gateway to limit function codes to the required set.
- Disable the RTU's maintenance web page, or block its port at the conduit.
- Monitor for any other source communicating with the RTU, and alert on first occurrence.
- Record a time-limited risk exception and add the RTU to the replacement roadmap.

#### Example 4: Detecting Configuration Drift After Maintenance

A scheduled comparison shows that an access switch has the HTTP server re-enabled and a port security setting removed after a contractor's work. The drift alert opens a ticket linked to the work order. The settings are restored, and the contractor's checklist is updated to require a post-maintenance baseline check.

---

### Emerging Trends

- **Secure-by-design and secure-by-default** expectations from regulators and agencies, including unique default credentials and elimination of hardcoded passwords (for example, through initiatives like CISA's Secure by Design pledge and the EU Cyber Resilience Act).
- **IEC 62443-4-2 certified components** and supplier conformance evidence as procurement requirements.
- **Wider IDevID and zero-touch support** in industrial switches, gateways, and controllers.
- **Hardware-rooted trust and remote attestation** for embedded and edge devices.
- **Secure protocol adoption**: OPC UA security, CIP Security, DNP3-SA, and TSN with security features, shifting enforcement into the devices.
- **Configuration-as-code and automated compliance** extending from IT into OT network devices and some controller platforms.
- **SBOM and VEX integration** into onboarding checks, so that components with known vulnerabilities are flagged at receiving.
- **Post-quantum cryptography planning** for devices with decades-long service lives. [Speculation]

**Conclusion**

Secure device onboarding and hardening create the trusted starting point for every OT asset and keep it trustworthy through its lifecycle. Effective programs verify devices at receiving, stage and baseline them in isolation, provision unique identities and credentials (ideally certificate-based and hardware-protected), apply role-specific hardening that removes default accounts and unneeded services, and enforce network-level access control and segmentation at connection time. Because many industrial devices cannot meet modern security expectations, compensating controls, documented exceptions, and continuous drift detection are integral to the approach. Testing for operational and safety impact, integrating changes with Management of Change, and treating hardening as an ongoing lifecycle activity keep the environment both secure and available.

**Related Topics**

- IEEE 802.1AR device identity (IDevID and LDevID) and PKI for OT
- BRSKI, EST, SCEP, and FIDO Device Onboard
- Port security, 802.1X, and MAC filtering
- IEC 62443-4-1 and 4-2 component security requirements
- Patch and vulnerability management in OT
- Asset inventory and passive discovery
- Secure remote access and vendor maintenance workflows
- Configuration management, backup, and drift detection for ICS
- Secure industrial protocols (OPC UA security, CIP Security, DNP3-SA, IEC 62351)
- Application allow-listing and host hardening for HMIs and servers
- Media sanitization and decommissioning (NIST SP 800-88)
- Supply chain security, SBOM, and VEX