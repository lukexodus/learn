## Credential Hygiene on Embedded Devices


### Purpose and Scope

Credential hygiene on embedded devices is the discipline of ensuring that every secret, key, password, token, and certificate on an industrial embedded device (PLCs, RTUs, IEDs, protection relays, DCS controllers, HMIs/panels, drives, smart sensors, industrial gateways, managed switches, and cellular routers) is **unique, minimal, protected at rest, protected in transit, rotated or revocable, and inventoried**. In Industrial Cybersecurity this matters because embedded devices frequently:

- Ship with **default or hardcoded credentials** that are publicly documented in vendor manuals and scanner databases.
- Lack a directory client, so centralized identity (Active Directory, LDAP, RADIUS) is unavailable or partial.
- Have **long service lives** (15 to 30 years), meaning credential weaknesses persist across many hardware and organizational generations.
- Operate under **availability and safety constraints** that make credential changes risky (a failed login or lockout on a controller during a process upset is a safety concern, not merely an inconvenience).
- Expose multiple authentication surfaces at once: web UI, SSH/Telnet, FTP, SNMP, vendor engineering protocols, OPC UA, MQTT, Modbus (no native authentication), and physical serial or USB consoles.

Well-known incidents illustrate the risk class: Mirai-family botnets exploiting default Telnet credentials on IoT and embedded devices, and ICS-focused research and advisories (for example, CISA ICS advisories) repeatedly documenting hardcoded credentials in controllers, gateways, and HMIs.

**Key Points**

- Credential hygiene on embedded devices is **lifecycle management**: provisioning, storage, use, rotation, revocation, and decommissioning.
- The dominant failure modes are default credentials, shared credentials, hardcoded credentials, weak storage, and undocumented ownership.
- Compensating controls (segmentation, jump hosts, PAM, monitoring) are mandatory where the device itself cannot meet modern authentication standards.
- Operational safety takes priority: every credential change needs a tested rollback and a documented break-glass path.

### Credential Types on Embedded Devices

| Credential Type | Typical Location | Common Weakness |
| --- | --- | --- |
| Local user passwords | Web UI, console, SSH, Telnet, vendor tools | Defaults (e.g., `admin/admin`), shared accounts, no lockout |
| Service/maintenance accounts | Firmware backdoor or vendor support login | Hardcoded, undocumented, unremovable |
| Engineering/programming passwords | PLC project and CPU protection levels | Stored weakly, transmitted in weakly protected challenge-response |
| Protocol-level secrets | SNMPv1/v2c community strings, SNMPv3 keys, Modbus/DNP3 (none by default), DNP3 Secure Authentication keys, IEC 62351 keys | `public`/`private` community strings, plaintext transmission |
| Cryptographic keys | SSH host keys, TLS private keys, VPN pre-shared keys, firmware signing keys | Shared across fleet, generated at manufacturing with low entropy, embedded in firmware images |
| X.509 certificates | OPC UA application instance certificates, HTTPS, 802.1X supplicant certs, IEEE 802.1AR DevIDs | Self-signed and never rotated, expired, no revocation mechanism |
| API tokens / cloud credentials | Gateways, IIoT edge devices, MQTT brokers | Long-lived, static, stored in cleartext configuration |
| Wireless secrets | Wi-Fi PSK, cellular APN credentials, LoRaWAN/Zigbee keys | Shared PSK across devices, default APN passwords |
| Bootloader/debug secrets | UART/JTAG/SWD access, U-Boot passwords | Debug ports left enabled and unauthenticated |
| Configuration and backup file secrets | Exported configs, project files | Cleartext or reversibly obfuscated passwords inside backups |

### Threat Model

**Attacker capabilities considered**

- Network attacker with reachability to the device (from a compromised IT host, vendor VPN, or flat network segment).
- Insider or contractor with legitimate physical or logical access.
- Attacker with **firmware image** access (downloaded from a vendor portal) who extracts hardcoded secrets through static analysis.
- Attacker with **physical access** to a field device (UART, JTAG, SD card, flash chip desoldering).
- Supply-chain adversary compromising provisioning tools or key-injection processes.

**Primary attack patterns**

1. Default-credential login using vendor documentation or internet-exposure scanners.
2. Credential reuse across a fleet: one extracted password or key unlocks every device of that model or site.
3. Firmware reverse engineering: extracting hardcoded passwords, private keys, and API tokens.
4. Traffic interception: capturing cleartext or weakly hashed credentials from Telnet, FTP, HTTP, SNMPv1/v2c, or legacy engineering protocols.
5. Backup-file theft: recovering credentials from exported project or configuration files.
6. Replay and relay attacks against challenge-response schemes with weak or absent nonces.
7. Physical console or debug-port access to bypass network authentication entirely.

### Credential Lifecycle for Embedded Devices

===

```mermaid
flowchart LR
    A[Manufacture / Procurement<br/>Require unique credentials, no backdoors] --> B[Commissioning<br/>Change defaults, disable unused services]
    B --> C[Provisioning<br/>Unique per-device secrets, secure injection]
    C --> D[Operation<br/>Least privilege, logging, access via PAM]
    D --> E[Rotation and Renewal<br/>Scheduled, event-driven, safe change window]
    E --> D
    D --> F[Revocation<br/>Personnel change, compromise, cert expiry]
    F --> D
    D --> G[Decommissioning<br/>Factory reset, key destruction, media sanitization]
```

===

#### 1. Procurement and Supply Chain

Security requirements should be contractual, not aspirational. Recommended requirements for embedded device procurement (aligned with IEC 62443-4-1 secure development lifecycle and IEC 62443-4-2 component requirements):

- **No hardcoded, undocumented, or non-removable credentials.**
- **No default password shared across all units**; either unique per-device initial credentials (for example, printed on a label, derived from a device-unique identifier) or forced credential change on first login.
- Support for **strong authentication**: IEC 62443-4-2 CR 1.1 (human user identification and authentication), CR 1.2 (software process and device identification), CR 1.5 (authenticator management), CR 1.7 (strength of password-based authentication), CR 1.8 (public key infrastructure certificates), CR 1.9 (strength of public key authentication), and CR 1.14 (strength of symmetric key-based authentication).
- **Role-based access control** with at least separate operator, engineer, and administrator roles.
- **Secure storage** of secrets (hardware secure element, TPM, or protected flash) and a documented approach to zeroization.
- Ability to **disable debug interfaces** (UART, JTAG) or protect them with authentication.
- A **vulnerability disclosure and patch policy** including credential-related CVEs.
- Machine-readable **Software Bill of Materials (SBOM)** to identify embedded credential-bearing components (for example, a vulnerable SSH or TLS library).

#### 2. Commissioning and Hardening

Commissioning is the highest-leverage moment for hygiene because the device is not yet in production.

Commissioning checklist:

1. Record device identity (serial number, MAC, firmware version) in the asset inventory before any configuration.
2. Change or disable **all default accounts**, including undocumented service accounts where the vendor provides a mechanism.
3. Set a **unique, high-entropy credential per device** (see generation guidance below).
4. **Disable insecure services**: Telnet, FTP, TFTP, HTTP (in favor of HTTPS), SNMPv1/v2c (in favor of SNMPv3 with authPriv), and unused vendor protocols.
5. Enable **account lockout or rate limiting** where supported, with a documented unlock procedure that avoids denial-of-service against operators.
6. Configure **login banners** and audit logging to a central syslog collector.
7. Replace default or self-signed **certificates** with certificates issued by the organization's industrial PKI where the device supports certificate import.
8. Set CPU/project **protection levels** on PLCs (read/write protection, mode-switch behavior) using the strongest option compatible with operational needs.
9. Disable or protect **physical debug and maintenance ports**, and configure tamper evidence where available.
10. Store credentials immediately in the organization's **secrets vault**, not in spreadsheets or engineering notebooks.

#### 3. Credential Generation Standards

For human-facing passwords on devices where they are unavoidable:

- Prefer **length over complexity**; NIST SP 800-63B recommends at least 8 characters for user-chosen memorized secrets and at least 6 for randomly generated ones, with length above these minimums strongly favored for privileged and shared accounts. For embedded administrator accounts that are machine-managed, use **randomly generated secrets of 20 or more characters** where the device's input limits allow.
- Generate from a **cryptographically secure random number generator (CSPRNG)**; do not derive passwords from device serial numbers, MAC addresses, site names, or dates.
- Respect device constraints: some embedded devices limit length or character sets, or mishandle special characters. Test the chosen format on a non-production unit first.

Illustrative generator (Python):

```python
import secrets
import string

def generate_device_password(length: int = 24, safe_specials: str = "-_.") -> str:
    """Generate a random password using a restricted character set that
    is broadly compatible with embedded web UIs and CLIs. Adjust to the
    specific device's documented constraints."""
    alphabet = string.ascii_letters + string.digits + safe_specials
    while True:
        pw = "".join(secrets.choice(alphabet) for _ in range(length))
        # Require at least one of each class to satisfy typical policy checks
        if (any(c.islower() for c in pw) and any(c.isupper() for c in pw)
                and any(c.isdigit() for c in pw) and any(c in safe_specials for c in pw)):
            return pw

print(generate_device_password())
```

For cryptographic keys:

- Generate keys on a **trusted system with adequate entropy**, or preferably on the device or its secure element so the private key never leaves the device.
- Use current algorithms and sizes: for example, RSA 3072-bit or ECDSA P-256/P-384 or Ed25519 for SSH and TLS where the device supports them; AES-128/256 for symmetric keys. Legacy devices may only support weaker options, which should be recorded as an accepted and compensated risk.
- Avoid **fleet-wide shared keys**. Each device should hold a unique key pair.

Example: generating a unique SSH host key and an SNMPv3 credential set for a device during commissioning.

```bash
# Unique Ed25519 SSH client key for a jump-host-to-device relationship (passphrase protected)
ssh-keygen -t ed25519 -a 100 -f ./keys/plc-rtu-0142_ed25519 -C "svc-jump-to-rtu-0142"

# SNMPv3 (authPriv) user: use long random secrets, distinct auth and priv passphrases
# Example net-snmp style configuration on the manager/collector (values from the vault, not hardcoded):
# createUser monitor SHA-256 "<auth_secret_from_vault>" AES "<priv_secret_from_vault>"
```

#### 4. Storage and Protection

**On the device**

- Passwords should be stored as **salted, slow hashes** (for example, PBKDF2, bcrypt, scrypt, or Argon2) rather than reversible encryption or plain hashes. Many legacy embedded devices do not do this; [Unverified] the actual storage scheme depends on the specific vendor and firmware version and should be validated through vendor documentation or lab testing.
- Private keys should reside in a **secure element, TPM, TrustZone/secure enclave, or protected flash region**, with read-out protection enabled.
- Enable **secure boot and signed firmware** where available so an attacker cannot replace the credential-handling code.
- Encrypt configuration backups and exports; treat them as credential-bearing artifacts.

**Off the device (management plane)**

- Store all embedded device credentials in an enterprise **secrets vault or PAM system** (for example, a privileged access management platform with check-out, session recording, and automatic rotation).
- Restrict vault administration with MFA and separate duties.
- Do not store credentials in **engineering project files, wikis, shared drives, ticketing systems, chat tools, or printed sheets** on the plant floor without controlled custody.
- Protect **backup and golden-image repositories**; scrub or encrypt embedded credentials before archival.

#### 5. Access Path Architecture (Compensating Controls)

Because many embedded devices cannot integrate with enterprise identity directly, place a controlled broker in front of them.

```mermaid
flowchart LR
    U[Engineer / Vendor<br/>MFA-authenticated] --> P[PAM / Jump Host<br/>Industrial DMZ]
    P -->|Session recording<br/>Credential injection| S[OT Zone Firewall<br/>Allowlist rules]
    S --> D1[PLC]
    S --> D2[RTU]
    S --> D3[Protection Relay]
    V[Secrets Vault] -.Rotate and inject.-> P
    P -.Logs.-> M[SIEM / OT Monitoring]
```

===

Principles:

- Users authenticate to the **PAM or jump host** with enterprise identity plus MFA; the PAM retrieves and **injects the device credential** so the human never sees or types it.
- Firewalls allow only the PAM/jump host (and approved engineering workstations) to reach device management ports.
- All sessions are **logged and, for critical assets, recorded**.
- Where the device supports **RADIUS, TACACS+, LDAP, or 802.1X** (common on managed switches, firewalls, and some gateways), use centralized authentication with a local **break-glass account** that is vaulted, unique, and monitored.

#### 6. Rotation and Renewal

Rotation on OT devices must balance security against operational risk.

| Credential | Rotation Trigger | Notes |
| --- | --- | --- |
| Local admin/engineer passwords | Personnel departure, suspected exposure, scheduled interval defined by risk | Coordinate change window; verify the new credential before closing the maintenance session |
| Shared or vendor accounts | After each vendor engagement | Prefer per-session or one-time credentials issued through PAM |
| SNMPv3 / protocol secrets | Scheduled and on exposure | Update collector and device together |
| TLS/SSH/OPC UA certificates | Before expiry; on key compromise | Track expiry dates; automate renewal via protocols such as EST (RFC 7030) or SCEP where supported |
| VPN/PSK secrets | Scheduled and on exposure | Prefer certificate-based authentication over PSK |
| API tokens | Short lifetimes where supported | Scope tokens narrowly |

NIST SP 800-63B guidance discourages arbitrary periodic password expiry for user-chosen secrets but supports change on evidence of compromise; for **shared, machine-managed device credentials** that many people have had access to, event-driven rotation (personnel change, vendor departure, suspected exposure) is the practical standard, complemented by scheduled rotation where the device and process allow it. [Inference] Sites with strict change-control regimes often adopt annual or per-outage rotation cycles aligned with planned maintenance.

**Safe rotation procedure**

1. Confirm a **valid backup** of device configuration and a tested rollback path.
2. Schedule within an approved **maintenance window**; notify operations.
3. Open a **second, independent session** or console path before changing the credential.
4. Apply the change; **test authentication** from the new path before closing the original session.
5. Update the vault and dependent systems (monitoring, historians, scripts, other devices that authenticate to this device).
6. Record the change in the change-management system and CMDB.
7. Verify no service outage (for example, an OPC UA client or SCADA driver using the old credential).

#### 7. Revocation and Decommissioning

- Maintain a **revocation mechanism** for certificates (CRL or OCSP where supported); for devices that cannot check revocation, use short certificate lifetimes or network-level enforcement.
- When personnel or vendors leave, rotate any shared credentials they could access and remove their individual accounts.
- At end of life: **factory reset**, zeroize keys, remove or physically destroy storage media where secrets are recoverable, remove the device from the inventory, revoke its certificates, and delete its vault entries.
- Treat **spares and returned RMA units** as credential-bearing; sanitize before shipping to repair depots.

### Discovery and Auditing

Hygiene requires knowing where credentials exist and how they are configured.

**Discovery methods (use safe, non-disruptive techniques in production OT)**

- **Passive network monitoring** (OT-aware IDS/asset discovery) to detect cleartext protocols (Telnet, FTP, HTTP Basic, SNMPv1/v2c) and identify devices still using them.
- **Configuration audits** via vendor tools or read-only management interfaces, comparing running configuration to the hardening baseline.
- **Authenticated, coordinated scanning** in test or maintenance windows; active scanning of fragile controllers can cause faults, so [Unverified] scan tolerance depends on the specific device and firmware and should be validated in a lab first.
- **Firmware analysis** in a lab (extract and inspect images for hardcoded credentials and keys) using tools such as binwalk, firmwalker, or static analysis platforms, and record findings for vendor escalation.
- **Certificate inventory**: enumerate certificates and expiry across HTTPS, OPC UA, and VPN endpoints.

Example: passive detection concept for default-credential usage indicators using a Zeek-style log review (illustrative):

```bash
# Look for Telnet or FTP sessions to OT device subnets (cleartext credential exposure indicators)
zcat conn.*.log.gz | zeek-cut id.orig_h id.resp_h id.resp_p service \
| awk '$3==23 || $3==21 {print}' | sort | uniq -c | sort -nr | head
```

**Audit metrics**

- Percentage of devices with **default credentials removed**.
- Percentage of devices with **unique per-device credentials**.
- Number of devices exposing **cleartext management protocols**.
- Certificates **expiring within 30/60/90 days**.
- Mean time to **rotate credentials after personnel or vendor departure**.
- Number of **shared accounts** in use and their assigned owners.
- Percentage of device credentials **vaulted**.
- Number of **exceptions** (devices that cannot meet the baseline) with documented compensating controls.

### Special Cases and Constraints

**Devices with no authentication capability (e.g., Modbus/TCP, some legacy serial devices)**

Credential hygiene here means **compensating architecture**: network segmentation, unidirectional gateways where appropriate, protocol-aware firewalls with allowlisting of function codes, physical access control to serial and Ethernet ports, and monitoring for unauthorized writes.

**Devices with hardcoded credentials that cannot be changed**

Record as a **known vulnerability**, escalate to the vendor, isolate the device in a tightly restricted zone, restrict management access to the PAM host, monitor authentication attempts, and plan replacement or vendor firmware remediation. Do not rely on obscurity of the credential.

**Devices with very small credential space (short PINs, 4-character limits)**

Use the maximum allowed length, combine with **network-level allowlisting** and lockout or rate limiting where available, and place behind a gateway that enforces stronger authentication.

**Safety instrumented systems (SIS)**

SIS engineering access should be tightly controlled: separate credentials and workstations from the basic process control system, key-switch or physical mode controls held in the run/protected position, formal authorization for any program-mode change, and independent logging. Never apply credential changes to SIS components without functional safety review and change management under IEC 61511 procedures.

**Fleet-scale deployments (thousands of field devices)**

Use **automated onboarding** and device identity standards such as **IEEE 802.1AR DevID** with certificate enrollment via **EST** or **SCEP**, or vendor-supported zero-touch provisioning. [Inference] Automation at scale is the only realistic way to maintain unique, rotatable credentials across large embedded fleets.

**Intermittently connected or remote devices**

Use certificate lifetimes that tolerate connectivity gaps, store-and-forward configuration updates, and local break-glass procedures with time-limited credentials issued out of band.

**Wireless and cellular devices**

Avoid shared Wi-Fi PSKs across the fleet; prefer WPA2/WPA3-Enterprise (802.1X with certificates) or per-device PSKs where the platform supports it. Change default cellular router and APN credentials before deployment.

### Reference Configuration Baseline (Illustrative)

```yaml
# Illustrative embedded-device credential hygiene baseline (adapt per vendor and model)
device_class: industrial_gateway
authentication:
  default_accounts: removed_or_disabled
  local_admin:
    unique_per_device: true
    length_min: 20
    stored_in: enterprise_vault
    break_glass: sealed_and_monitored
  central_auth:
    protocol: TACACS+   # or RADIUS/LDAPS where supported
    fallback: local_break_glass_only
  lockout:
    threshold: 5
    duration_minutes: 15   # tune to avoid operator denial of service
services:
  telnet: disabled
  ftp: disabled
  http: redirect_to_https
  snmp:
    version: v3
    security_level: authPriv
    v1_v2c: disabled
crypto:
  tls_min_version: "1.2"
  ssh:
    protocol: 2
    password_auth: disabled_where_possible
    key_type: ed25519_or_rsa3072
  certificates:
    issuer: internal_industrial_pki
    rotation_days: 365
    expiry_alert_days: [90, 60, 30]
logging:
  syslog_target: siem_collector
  log_auth_events: true
  ntp: authenticated_source
physical:
  console_port: disabled_or_password_protected
  debug_interfaces: disabled_or_locked
  usb: disabled_unless_required
```

### Standards and Framework Mapping

| Framework | Relevance |
| --- | --- |
| IEC 62443-4-2 | Technical security requirements for IACS components (authenticator management, password and key strength, PKI, secure storage) |
| IEC 62443-3-3 | System-level requirements for identification and authentication control |
| IEC 62443-2-4 | Requirements for IACS service providers, including vendor credential handling |
| IEC 62443-4-1 | Secure development lifecycle requirements that address hardcoded credentials and secure defaults |
| NIST SP 800-82 Rev. 3 | Guidance on securing OT, including authentication and credential management |
| NIST SP 800-63B | Digital identity guidelines for authenticator strength and lifecycle |
| NIST SP 800-53 (IA family) | Identification and authentication controls (for example, IA-5 authenticator management) |
| NERC CIP-007 | System security management, including password requirements for BES Cyber Systems where technically feasible |
| NERC CIP-005 | Electronic security perimeters and remote access controls |
| MITRE ATT&CK for ICS | Techniques such as valid accounts, default credentials, and brute force against ICS devices |
| CISA/vendor ICS advisories | Source of credential-related vulnerability disclosures for specific products |

**Note:** Consult the current versions of each standard and applicable regional regulation, as requirements and control numbering are revised over time.

### Common Pitfalls

- Changing the admin password but leaving **undocumented vendor or service accounts** active.
- Using the **same password across all devices** at a site (or across sites), turning one compromise into fleet-wide access.
- Storing credentials in **project files or backups** that are widely shared with contractors.
- Enabling account lockout without a plan, allowing an attacker (or a mistyped script) to **lock operators out during an upset**.
- Rotating a credential without updating **dependent systems** (historians, SCADA drivers, monitoring, scripts), causing silent data loss or alarms.
- Treating certificate expiry as an IT problem and suffering **outages when unmanaged certificates expire**.
- Ignoring **physical and debug interfaces**, letting an attacker bypass network authentication entirely.
- Relying on **security by obscurity** (nonstandard ports, undocumented protocols) instead of authentication.
- Failing to sanitize devices at **decommissioning or RMA**, leaving recoverable secrets in flash storage.
- Applying enterprise password-expiry policies blindly to embedded devices without assessing operational impact.

**Example**

A site commissions 40 remote terminal units (RTUs) with a documented default administrator password. The hardening workflow:

1. Inventory each RTU (serial, MAC, firmware) in the CMDB.
2. Generate 40 unique 24-character passwords using a CSPRNG and store each in the PAM vault under the device's asset ID.
3. During the commissioning window, change the password on each RTU through the console, verify login from the jump host, then close the console session.
4. Disable Telnet and HTTP; enable SSH and HTTPS; migrate SNMP to v3 authPriv with per-device secrets.
5. Import certificates issued by the internal industrial PKI; record expiry dates in the monitoring system with 90/60/30-day alerts.
6. Restrict management access at the zone firewall to the jump host only.
7. Schedule vendor access through PAM with per-session credential checkout and session recording.
8. Add SIEM detections for failed logins, new account creation, and configuration changes on the RTUs.

**Output**

After remediation, a hygiene report shows 100% of RTUs with unique vaulted credentials, zero cleartext management protocols, all certificates tracked with expiry alerts, and management reachable only through the PAM path, with a short exceptions register for any device that could not meet a control.

**Conclusion**

Credential hygiene on embedded devices is a lifecycle discipline rather than a one-time password change. Effective programs combine procurement requirements that eliminate hardcoded and default credentials, disciplined commissioning that produces unique per-device secrets, vaulted storage and brokered access through PAM, tested rotation and revocation procedures, continuous discovery and auditing, and compensating network and physical controls for devices that cannot meet modern authentication standards. Because behavior, storage schemes, and management interfaces vary by vendor, model, and firmware version, every control should be validated in a representative lab environment and coordinated with operations and functional safety before rollout to production.

**Related Topics**

- Privileged access management and vaulting for OT
- Industrial PKI design and certificate lifecycle (EST, SCEP, OCSP/CRL)
- IEEE 802.1AR DevID and zero-touch provisioning
- Secure boot, firmware signing, and hardware roots of trust for controllers
- OPC UA security policies and application certificate management
- Firmware analysis for hardcoded credential discovery
- DNP3 Secure Authentication and IEC 62351 key management
- TACACS+/RADIUS/LDAP integration for industrial network devices
- Vendor and third-party remote access governance
- Break-glass and emergency access procedures for safety-critical systems