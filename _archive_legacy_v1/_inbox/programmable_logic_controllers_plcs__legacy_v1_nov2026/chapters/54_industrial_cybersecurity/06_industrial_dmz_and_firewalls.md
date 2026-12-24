## Industrial DMZ and Firewalls


### Overview

An **Industrial Demilitarized Zone (IDMZ)** is a dedicated network zone, positioned between the enterprise IT network and the operational technology (OT) control network, that hosts the broker services through which the two sides exchange data. It is commonly called "Level 3.5" because it sits between Level 3 (site operations) and Level 4 (site business planning) of the Purdue reference model. That model arranges industrial assets in functional levels from the physical process (Level 0) up to the enterprise (Levels 4 and 5).

A **firewall** is a network security device or function that permits or denies traffic between zones according to a policy. In an OT environment, firewalls are the primary enforcement points for the **conduits** (permitted communication paths) between security **zones** as defined in ISA/IEC 62443. A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that executes control logic in a deterministic scan cycle. PLCs generally cannot defend themselves against network-borne attacks, so the network architecture around them carries much of the protection.

The central design rule of an IDMZ is simple: **no session passes directly between IT and OT**. Each side talks to a service in the DMZ, and the DMZ services relay data or open new, separately authorized sessions on the other side.

**Key Points**

- The IDMZ concentrates IT/OT interaction into a small, hardened, monitored zone instead of many ad hoc connections.
- Firewalls enforce default-deny conduit policies. The IDMZ is only effective if rules are minimal, owned, logged, and regularly reviewed.
- Where possible, OT hosts should **initiate** connections outward to the DMZ so that no inbound firewall openings into the control network are needed.
- Firewall features, protocol inspection coverage, and failure behavior vary by vendor and firmware. Validate them in a lab or maintenance window before relying on them.
- An IDMZ does not replace PLC hardening, endpoint protection, monitoring, or engineering safeguards. It is one layer in a defense-in-depth design.

### Why an IDMZ Is Needed

Without a DMZ, connectivity between IT and OT tends to grow through convenience: a historian reachable from the corporate network, a vendor VPN landing on an engineering workstation, a shared file server, a trust relationship between directory domains. Each is a path an attacker can follow from a compromised enterprise host into control systems.

| Risk without an IDMZ | IDMZ mitigation |
| --- | --- |
| Ransomware or malware pivoting from IT into control networks | No direct sessions; only brokered, allow-listed flows |
| Credential theft reused across IT and OT | Separate OT identity services; no domain trust; broker authentication |
| Unmanaged vendor remote access | Single, monitored remote access gateway with multi-factor authentication |
| Data export requiring inbound firewall holes | OT-initiated replication to a DMZ replica |
| Unvetted patches and files entering OT | Staged patch relay and scanned file transfer |
| Unclear audit trail | Central choke point for logging and session recording |

Relevant standards and guidance:

- **ISA/IEC 62443-3-3** system requirements on network segmentation and zone boundary protection (the SR 5 family under Restricted Data Flow). Requirement enhancements address deny-by-default behavior and fail-close behavior at zone boundaries.
- **NIST SP 800-53 Rev. 5** controls SC-7 (boundary protection) and AC-4 (information flow enforcement), as tailored for OT by the overlay in NIST SP 800-82 Rev. 3.
- **NIST SP 800-41** (guidelines on firewalls and firewall policy) for general firewall policy practice.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 410" width="830" height="410" role="img" aria-label="Industrial DMZ with dual firewalls">
<title>Industrial DMZ with Dual Firewalls (svg_diagram)</title>
<text x="10" y="18" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Industrial DMZ with Dual Firewalls (svg_diagram)</text>
<text x="270" y="40" font-family="Arial, sans-serif" font-size="11" fill="#991b1b">Direct enterprise-to-OT path: DENIED</text>
<line x1="160" y1="46" x2="620" y2="46" stroke="#991b1b" stroke-width="2" stroke-dasharray="6,4" />
<line x1="378" y1="40" x2="402" y2="52" stroke="#991b1b" stroke-width="2" />
<line x1="402" y1="40" x2="378" y2="52" stroke="#991b1b" stroke-width="2" />
<rect x="10" y="70" width="150" height="250" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="20" y="94" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise Zone</text>
<text x="20" y="116" font-family="Arial, sans-serif" font-size="11" fill="#111111">Corporate users</text>
<text x="20" y="134" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP and analytics</text>
<text x="20" y="152" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor VPN entry</text>
<text x="20" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cloud consumers</text>
<rect x="245" y="60" width="290" height="280" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="255" y="352" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3.5 Industrial DMZ</text>
<rect x="255" y="80" width="270" height="48" rx="4" fill="#ffffff" stroke="#92400e" stroke-width="1" />
<text x="263" y="100" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote access gateway</text>
<text x="263" y="118" font-family="Arial, sans-serif" font-size="11" fill="#111111">MFA, jump host, session recording</text>
<rect x="255" y="140" width="270" height="48" rx="4" fill="#ffffff" stroke="#92400e" stroke-width="1" />
<text x="263" y="160" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Historian replica</text>
<text x="263" y="178" font-family="Arial, sans-serif" font-size="11" fill="#111111">Receives OT data, serves IT users</text>
<rect x="255" y="200" width="270" height="48" rx="4" fill="#ffffff" stroke="#92400e" stroke-width="1" />
<text x="263" y="220" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Patch and antivirus relay</text>
<text x="263" y="238" font-family="Arial, sans-serif" font-size="11" fill="#111111">Staged, vetted updates for OT</text>
<rect x="255" y="260" width="270" height="48" rx="4" fill="#ffffff" stroke="#92400e" stroke-width="1" />
<text x="263" y="280" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Broker and file transfer</text>
<text x="263" y="298" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA / MQTT broker, scanned files</text>
<rect x="620" y="70" width="200" height="250" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="630" y="94" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OT Network</text>
<text x="630" y="116" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 3: site historian</text>
<text x="630" y="134" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 3: OT patch server</text>
<text x="630" y="152" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 2: HMI, engineering WS</text>
<text x="630" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 1: PLC cell zones</text>
<text x="630" y="188" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety zone (isolated)</text>
<line x1="160" y1="104" x2="253" y2="104" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="527" y1="104" x2="618" y2="104" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="164" x2="253" y2="164" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="618" y1="164" x2="527" y2="164" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="224" x2="253" y2="224" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="618" y1="224" x2="527" y2="224" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="284" x2="253" y2="284" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="618" y1="284" x2="527" y2="284" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="190" y="84" width="24" height="220" fill="#dc2626" />
<text transform="translate(207,194) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">FW-A (IT side)</text>
<rect x="566" y="84" width="24" height="220" fill="#dc2626" />
<text transform="translate(583,194) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">FW-B (OT side)</text>
<text x="10" y="378" font-family="Arial, sans-serif" font-size="11" fill="#111111">Arrows show session initiation. OT-originated arrows (right to left) avoid inbound openings into the OT network.</text>
<text x="10" y="396" font-family="Arial, sans-serif" font-size="11" fill="#111111">FW-A and FW-B can be two devices (optionally different vendors) or one firewall with three zone interfaces.</text>
</svg>

### Deployment Patterns

| Pattern | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Single tri-homed firewall** | One firewall with interfaces for enterprise, DMZ, and OT | Lower cost and simpler management | Single point of policy failure; a misconfiguration or exploit can expose both sides |
| **Dual (back-to-back) firewalls** | One firewall between enterprise and DMZ, another between DMZ and OT | Two independent enforcement points; policy can be separated by team (IT and OT) | More devices to manage and patch |
| **Dual firewalls from different vendors** | Same layout with differing products | Reduces common-mode vulnerability exposure | Higher operational and skills cost |
| **Firewall plus unidirectional gateway** | A data diode between OT and DMZ for outbound-only transfer | Hardware-enforced one-way flow for high-consequence systems | Application-level replication complexity; no return channel for control or acknowledgments |
| **Zone-internal micro-segmentation** | Additional firewalls or ACLs at cell and area boundaries inside OT | Limits lateral movement among PLC cells | Requires testing against deterministic protocols and multicast |

There is no single mandated topology. Selection depends on consequence of compromise, available skills, and cost.

### IDMZ Services and Design Notes

| Service | Purpose | Design notes |
| --- | --- | --- |
| **Remote access gateway / jump host** | Brokered access for employees and vendors | Multi-factor authentication, role-based access, time-bound vendor accounts, session recording, approval workflow, no direct VPN landing in control zones |
| **Historian replica** | Gives IT users read access to process data | OT historian pushes data to the replica; no inbound connection to Level 3 |
| **Patch and antivirus relay** | Stages and distributes vetted updates | Updates tested first; OT servers pull from the relay; maintain approval records |
| **File transfer station** | Moves files across the boundary | Malware scanning, hash logging, content disarm where used, no direct USB to PLC workstations |
| **Protocol broker (OPC UA, MQTT)** | Decouples producers and consumers | OT-side clients connect outward; use authentication and TLS where supported |
| **Application proxy / web proxy** | Mediates web-based tools | Allow-list destinations; no direct internet from OT |
| **Time, DNS, logging relay** | Supports infrastructure services | Separate OT DNS and time sources; forward logs to a central collection point |
| **Email relay (if required)** | Alerts from OT to IT | One-way where possible; no inbound mail into OT |

**DMZ host hardening checklist**

- Remove unused software and services; apply minimal OS builds.
- Use application allowlisting and endpoint protection.
- Use separate administrative accounts and no shared accounts with IT or OT domains.
- Do not place DMZ hosts in either the IT or OT directory domain unless a documented, risk-accepted design requires it; prefer separate DMZ identity services.
- Disable direct internet access from DMZ hosts except to required update sources via proxy.
- Forward logs off-host and synchronize time.
- Back up configurations and keep rebuild procedures.
- Patch on a defined cadence, because DMZ hosts are exposed to the enterprise side and are high-value targets.

### Firewall Technologies

| Type | Inspection depth | Typical use in OT | Notes |
| --- | --- | --- | --- |
| Packet filter / ACL | Layer 3-4, stateless | Switch or router ACLs for coarse control | Simple and fast; weak against crafted traffic |
| Stateful firewall | Layer 3-4 with connection tracking | IDMZ boundaries, zone edges | Foundation of most OT segmentation |
| Application-layer proxy | Layer 7 per protocol | Terminating web, file, or database traffic in the DMZ | Breaks the session, which adds protection |
| Next-generation firewall (NGFW) | Application identification, intrusion prevention, user identity | Enterprise side of the IDMZ | Threat signatures tend to focus on IT; verify OT coverage |
| Industrial firewall with deep packet inspection (DPI) | Parses OT protocols (Modbus, EtherNet/IP/CIP, S7comm, DNP3, OPC UA) | Cell and area boundaries, protecting PLCs | Parser coverage and fidelity vary by vendor and protocol |
| Transparent (bridge-mode) firewall | Layer 2 insertion | Brownfield cells without re-addressing | Validate multicast and Layer 2 protocol behavior |
| Host-based firewall | Per-endpoint | HMI, engineering workstations, DMZ servers | Complements network firewalls; does not replace them |

**Examples of protocol-aware filtering at the controller boundary**

| Protocol | Function-level controls (examples) |
| --- | --- |
| Modbus/TCP (port 502) | Permit read function codes (for example 1-4) from HMIs; restrict write function codes (for example 5, 6, 15, 16) to approved sources; restrict diagnostic and device-identification functions |
| EtherNet/IP (explicit TCP 44818; implicit I/O UDP 2222) | Restrict by CIP service, such as Set_Attribute and Reset services, to engineering sources; keep implicit I/O inside the cell |
| S7comm (TCP 102) | Restrict program upload and download, and CPU start/stop functions, to the engineering workstation during change windows |
| DNP3 (TCP/UDP 20000) | Restrict control operations and file transfer to authorized masters |
| OPC UA (TCP 4840) | Require signing and encryption; restrict endpoints and user roles |

Port numbers and function semantics vary by vendor, product, and configuration. Confirm them from product documentation and observed traffic.

### Firewall Policy Design

**Principles**

1. **Default deny.** The last rule on each boundary denies and logs everything not explicitly permitted.
2. **Least privilege.** Rules specify exact source host or group, destination host or group, protocol, and port. Avoid "any" in any field.
3. **Direction matters.** Prefer OT-initiated flows toward the DMZ. For DMZ-to-OT flows (such as jump host access), limit to specific targets and require authentication and recording.
4. **No pass-through.** A rule from enterprise to OT is a bypass. If the design needs one, route it through a DMZ service instead.
5. **Ownership and expiry.** Every rule has an owner, a business justification, a change ticket reference, and, if temporary, an expiry date.
6. **Order and clarity.** Place specific rules above general ones, group by conduit, and use named objects.
7. **Log denies and security-relevant allows.** Rate-limit noisy logging.
8. **Separate management plane.** Manage firewalls from a dedicated, authenticated, out-of-band or segregated network.

**Example IDMZ flow policy**

| # | Source | Destination | Service | Action | Notes |
| --- | --- | --- | --- | --- | --- |
| 1 | Enterprise users | DMZ historian replica | HTTPS 443 | Allow | Read-only dashboards |
| 2 | Enterprise users | DMZ remote access gateway | HTTPS 443 | Allow | MFA enforced at the gateway |
| 3 | OT site historian | DMZ historian replica | TLS 443 | Allow | OT-initiated push |
| 4 | OT patch server | DMZ patch relay | HTTPS 443 | Allow | OT-initiated pull of approved updates |
| 5 | DMZ jump host | Specific OT HMI and engineering hosts | RDP 3389 or SSH 22 | Allow | Approved targets only; recorded |
| 6 | OT clients | DMZ OPC UA or MQTT broker | TLS (broker port) | Allow | OT-initiated; certificates managed |
| 7 | Enterprise | OT (any) | Any | Deny and log | Bypass attempt alert |
| 8 | OT | Enterprise (any) | Any | Deny and log | Bypass attempt alert |
| 9 | Any | Any | Any | Deny and log | Final rule |

**Example: tri-homed IDMZ firewall policy in nftables**

This `nftables` listing illustrates the logic on a Linux-based firewall. Commercial devices use different syntax, but the policy structure is the same.

```text
#!/usr/sbin/nft -f
flush ruleset

table inet idmz {
    set ent_users   { type ipv4_addr; flags interval; elements = { 10.1.5.0/24 } }
    set jump_host   { type ipv4_addr; elements = { 10.2.0.10 } }
    set hist_replica{ type ipv4_addr; elements = { 10.2.0.20 } }
    set patch_relay { type ipv4_addr; elements = { 10.2.0.30 } }
    set site_hist   { type ipv4_addr; elements = { 10.3.0.30 } }
    set ot_patch    { type ipv4_addr; elements = { 10.3.0.40 } }
    set ot_targets  { type ipv4_addr; elements = { 10.4.1.21, 10.4.1.50 } }
    set mgmt_hosts  { type ipv4_addr; elements = { 10.9.0.5 } }

    chain input {
        type filter hook input priority 0; policy drop;
        iif "lo" accept
        ct state established,related accept
        # Firewall management only from the management network
        iifname "eth_mgmt" ip saddr @mgmt_hosts tcp dport 22 accept
        limit rate 5/minute log prefix "IDMZ-MGMT-DROP "
    }

    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state invalid drop
        ct state established,related accept

        # Enterprise to DMZ services
        iifname "eth_ent" oifname "eth_dmz" ip saddr @ent_users ip daddr @hist_replica tcp dport 443 accept
        iifname "eth_ent" oifname "eth_dmz" ip saddr @ent_users ip daddr @jump_host    tcp dport 443 accept

        # OT-initiated flows into the DMZ
        iifname "eth_ot" oifname "eth_dmz" ip saddr @site_hist ip daddr @hist_replica tcp dport 443 accept
        iifname "eth_ot" oifname "eth_dmz" ip saddr @ot_patch  ip daddr @patch_relay  tcp dport 443 accept

        # Brokered, recorded access from the jump host to approved OT targets
        iifname "eth_dmz" oifname "eth_ot" ip saddr @jump_host ip daddr @ot_targets tcp dport { 22, 3389 } accept

        # Explicit bypass detection: direct enterprise/OT traffic
        iifname "eth_ent" oifname "eth_ot" counter log prefix "IDMZ-BYPASS-ATTEMPT " drop
        iifname "eth_ot" oifname "eth_ent" counter log prefix "IDMZ-BYPASS-ATTEMPT " drop

        # Everything else: rate-limited log, then default drop
        limit rate 10/minute log prefix "IDMZ-DROP "
    }
}
```

Interface names (`eth_ent`, `eth_dmz`, `eth_ot`, `eth_mgmt`) are placeholders. Time synchronization, logging, and high availability are handled outside this listing.

### Remote Access Through the IDMZ

Remote access is the most abused path in industrial incidents, so its design deserves particular care.

```mermaid
sequenceDiagram
    participant V as Vendor engineer
    participant FA as FW-A
    participant G as DMZ remote access gateway
    participant A as Approver in OT operations
    participant FB as FW-B
    participant T as OT engineering workstation
    V->>FA: HTTPS to gateway
    FA->>G: Permit port 443
    G->>V: Prompt for MFA
    V->>G: Credentials and second factor
    G->>A: Access request with ticket and time window
    A-->>G: Approve for 2 hours
    G->>FB: Open recorded session to approved target
    FB->>T: Permit RDP or SSH from jump host only
    T-->>V: Session proxied and recorded
    Note over G,T: Session closes at window end and account is disabled
```

**Remote access controls**

- Multi-factor authentication, unique named accounts, and no shared vendor credentials.
- Approval workflow with time-boxed access and automatic revocation.
- Session recording and keystroke or command logging where supported.
- Target restrictions: access to specific hosts, not to the entire OT network.
- Prohibit direct VPN termination on Level 2 or Level 1 networks.
- Disable or tightly manage cellular modems and unmanaged routers at control panels, because they form hidden conduits that bypass the IDMZ.
- For PLC programming, require the engineering workstation to be in a controlled zone and permit programming protocol traffic to the controller only during an approved change window.

### Patch, Update, and File Flows

```mermaid
flowchart LR
    A["Vendor or update source"] --> B["Enterprise download and validation"]
    B --> C["DMZ patch relay - staged"]
    C --> D["Scan, verify hash and signature"]
    D --> E{"Lab or test cell approval"}
    E -- Rejected --> F["Return to vendor or hold"]
    E -- Approved --> G["Publish to OT patch server - OT pulls"]
    G --> H["Deploy in maintenance window"]
    H --> I["Verify controller and process state"]
```

In this flow, OT systems pull approved content from the DMZ, so there is no inbound connection into OT. Controller firmware is a special case: install it only through the vendor's validated procedure in a planned outage, and check authenticity (signatures or hashes) where the vendor supports it.

### IIoT and Cloud Connectivity

Industrial IoT and cloud analytics create pressure to connect Level 1 and Level 2 devices to external services. Recommended approach:

- Collect data at an **edge gateway** or **broker** in the DMZ (or in an OT-side zone with outbound-only flow to the DMZ).
- Use outbound-only TLS connections, with certificate-based authentication where supported.
- Avoid exposing PLCs directly to cloud services or to the internet.
- For high-consequence processes, use a unidirectional gateway so that data can leave but commands cannot return.
- Define the cloud service as a conduit with its own rules, owner, and review cycle.

### High Availability, Performance, and Failure Behavior

**Availability.** For an active/standby pair, if each device has availability $a$ and failures are independent, the pair's availability is:

$$A_{\text{pair}} = 1 - (1 - a)^2$$

For $a = 0.999$, $A_{\text{pair}} = 0.999999$. Real availability is lower because of shared dependencies such as power, management planes, and software defects. Failover must be tested, not assumed.

**Capacity.** Size inspection throughput for the **peak** load with the actual security features (DPI, intrusion prevention, logging) enabled, not the headline firewall rating:

$$\text{Utilization} = \frac{\text{peak inspected throughput}}{\text{rated throughput with inspection enabled}}$$

Keep utilization comfortably below 1 and leave headroom for growth and attack traffic.

**Failure mode.** Decide whether each enforcement point **fails closed** (blocks traffic on failure) or **fails open** (passes traffic). IDMZ boundaries typically fail closed, because the OT network can run locally without IT connectivity. Cell-level firewalls inside OT need an engineering decision: failing closed could interrupt control communications. In such cases, use redundant pairs and tested bypass procedures. Do not place a single non-redundant inline device between a controller and its I/O. Determinism, multicast behavior, and latency should be validated in a lab.

### Management and Monitoring

**Management plane**

- Dedicated management interfaces or out-of-band network.
- Role-based administration with named accounts and multi-factor authentication.
- Configuration backup, version control, and change tickets for every rule change.
- Timely firmware updates, evaluated against vendor advisories.
- Time synchronization from a trusted source.

**What to log and alert on**

| Event | Why it matters |
| --- | --- |
| Any allowed or denied attempt between enterprise and OT directly | Bypass or misconfiguration |
| New source or destination on an existing conduit | Possible lateral movement or new device |
| Rule change events and administrator logins | Policy tampering |
| Remote access session start, end, and target | Audit trail |
| Denied traffic spikes from OT hosts | Malware or misconfiguration |
| Protocol function violations at DPI firewalls | Attempted unauthorized control commands |
| Firewall health, failover, and resource alarms | Availability and tampering signals |

Forward logs to a central collection point inside a protected zone, and align retention with incident investigation and regulatory needs.

```mermaid
flowchart TD
    A["Rule request with business justification"] --> B["OT and IT security review"]
    B --> C{"Needed and least privilege?"}
    C -- No --> D["Reject or redesign via DMZ service"]
    C -- Yes --> E["Safety and operations impact review"]
    E --> F["Test in lab or approved window"]
    F --> G["Implement with owner, ticket, expiry"]
    G --> H["Verify logs and rule hit counts"]
    H --> I["Periodic recertification - remove unused rules"]
```

### Practical Example: Automated Firewall Rule Audit

This script reviews an exported rule base for common weaknesses: any-to-any rules, direct enterprise-to-OT allows, shadowed rules, expired temporary rules, missing owners, missing logging, and a missing final deny-and-log rule.

```python
#!/usr/bin/env python3
"""Audit an exported firewall rule base for common IDMZ policy weaknesses."""
import ipaddress
import json
import sys
from datetime import date

SEVERITY_ORDER = {"HIGH": 0, "MED": 1, "LOW": 2}


def net(value: str):
    return ipaddress.ip_network(value, strict=False)


def covers(a: dict, b: dict) -> bool:
    """True if rule a matches every packet that rule b matches."""
    return (
        a["proto"] in ("any", b["proto"])
        and net(b["src"]).subnet_of(net(a["src"]))
        and net(b["dst"]).subnet_of(net(a["dst"]))
        and a["ports"][0] <= b["ports"][0]
        and a["ports"][1] >= b["ports"][1]
    )


def is_any(rule: dict) -> bool:
    return (
        net(rule["src"]) == net("0.0.0.0/0")
        and net(rule["dst"]) == net("0.0.0.0/0")
    )


def audit(rules: list) -> list:
    findings = []
    today = date.today()
    for i, r in enumerate(rules):
        rid = r["id"]
        allow = r["action"] == "allow"
        if allow and is_any(r):
            findings.append(("HIGH", rid, "any-to-any allow rule"))
        elif allow and {r["src_zone"], r["dst_zone"]} == {"ENT", "OT"}:
            findings.append(("HIGH", rid, "direct enterprise-OT allow bypasses the IDMZ"))
        if r.get("expires") and date.fromisoformat(r["expires"]) < today:
            findings.append(("MED", rid, f"temporary rule expired {r['expires']}"))
        if not r.get("owner"):
            findings.append(("MED", rid, "no rule owner"))
        for earlier in rules[:i]:
            if covers(earlier, r):
                findings.append(("MED", rid, f"shadowed by rule {earlier['id']}"))
                break
        if allow and not r.get("log"):
            findings.append(("LOW", rid, "allow rule is not logged"))
    last = rules[-1]
    if not (last["action"] == "deny" and is_any(last) and last.get("log")):
        findings.append(("HIGH", last["id"], "missing final deny-and-log rule"))
    return findings


def main(path: str) -> int:
    with open(path) as f:
        rules = json.load(f)
    findings = audit(rules)
    by_rule = {}
    for sev, rid, msg in findings:
        by_rule.setdefault(rid, []).append((sev, msg))
    for r in rules:
        items = sorted(by_rule.get(r["id"], []), key=lambda x: SEVERITY_ORDER[x[0]])
        if not items:
            print(f"Rule {r['id']:<3} OK")
        for sev, msg in items:
            print(f"Rule {r['id']:<3} {sev:<5} {msg}")
    counts = {s: sum(1 for f in findings if f[0] == s) for s in SEVERITY_ORDER}
    clean = sum(1 for r in rules if r["id"] not in by_rule)
    print(f"SUMMARY: {clean} of {len(rules)} rules clean; HIGH={counts['HIGH']} MED={counts['MED']} LOW={counts['LOW']}")
    return 1 if counts["HIGH"] else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: fw_audit.py <rules.json>")
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
```

**Example**

Input `rules.json` (abbreviated, one rule per line for readability):

```text
[
 {"id":1,"src_zone":"ENT","dst_zone":"DMZ","src":"10.1.5.0/24","dst":"10.2.0.20/32","proto":"tcp","ports":[443,443],"action":"allow","log":true,"owner":"ops"},
 {"id":2,"src_zone":"OT","dst_zone":"DMZ","src":"10.3.0.30/32","dst":"10.2.0.20/32","proto":"tcp","ports":[443,443],"action":"allow","log":true,"owner":"ops"},
 {"id":3,"src_zone":"ENT","dst_zone":"OT","src":"10.1.0.0/16","dst":"10.4.1.0/24","proto":"tcp","ports":[3389,3389],"action":"allow","log":true,"owner":"vendorX","expires":"2026-06-30"},
 {"id":4,"src_zone":"DMZ","dst_zone":"OT","src":"10.2.0.10/32","dst":"10.4.1.0/24","proto":"tcp","ports":[3389,3389],"action":"allow","log":true,"owner":"ops"},
 {"id":5,"src_zone":"ENT","dst_zone":"DMZ","src":"10.1.5.64/26","dst":"10.2.0.20/32","proto":"tcp","ports":[443,443],"action":"allow","log":true,"owner":"ops"},
 {"id":6,"src_zone":"ANY","dst_zone":"ANY","src":"0.0.0.0/0","dst":"0.0.0.0/0","proto":"any","ports":[0,65535],"action":"allow","log":false,"owner":""},
 {"id":7,"src_zone":"ANY","dst_zone":"ANY","src":"0.0.0.0/0","dst":"0.0.0.0/0","proto":"any","ports":[0,65535],"action":"deny","log":true,"owner":"secops"}
]
```

**Output** (expiry result depends on the date the script runs; shown for a run after 2026-06-30)

```text
Rule 1   OK
Rule 2   OK
Rule 3   HIGH  direct enterprise-OT allow bypasses the IDMZ
Rule 3   MED   temporary rule expired 2026-06-30
Rule 4   OK
Rule 5   MED   shadowed by rule 1
Rule 6   HIGH  any-to-any allow rule
Rule 6   MED   no rule owner
Rule 6   LOW   allow rule is not logged
Rule 7   MED   shadowed by rule 6
SUMMARY: 3 of 7 rules clean; HIGH=2 MED=4 LOW=1
```

A non-zero exit code when HIGH findings exist can gate a change pipeline. The audit complements, and does not replace, review by an engineer who understands the process.

### Testing and Validation

- **Rule-base review**: audit exported configurations against the documented conduit policy.
- **Traffic validation**: compare observed flows from passive monitoring with permitted flows to find shadow connections.
- **Bypass testing**: with authorization and in a controlled window, confirm that enterprise hosts cannot reach OT hosts directly and that OT hosts cannot reach the internet.
- **Failover testing**: pull power or links on one firewall in a pair during a maintenance window and observe process and communication behavior.
- **Protocol testing**: before enabling DPI blocking, run in monitor-only mode, build a baseline, and test against each controller family in a lab.
- **Avoid unsafe testing**: aggressive active scanning of live PLCs can disrupt fragile network stacks. Prefer passive methods or a replica environment.

### Implementation Roadmap

| Phase | Activities |
| --- | --- |
| 1. Discover | Map IT/OT flows, identify direct paths, modems, and vendor tunnels |
| 2. Design | Select deployment pattern, define DMZ services, draft conduit policy |
| 3. Build | Deploy firewalls, DMZ hosts, logging, and the management network |
| 4. Migrate | Move each flow through a DMZ service one at a time; retire direct paths |
| 5. Harden | Apply host hardening, MFA, rule ownership, and expiry |
| 6. Monitor | Establish baselines, alerts, and periodic rule recertification |
| 7. Extend | Add cell-level segmentation and protocol-aware filtering where justified |

### Common Pitfalls

- A "DMZ" that merely forwards sessions through, with no termination or re-origination.
- Joining DMZ or OT servers to the corporate directory domain or creating trusts between domains.
- Temporary "any-any" or direct vendor rules left in place after commissioning.
- A single firewall, single management credential, or single log destination without redundancy or separation.
- Inline devices placed between a PLC and its I/O without latency, multicast, and failure-mode testing.
- Assuming a firewall's OT protocol inspection covers every function code of every vendor's protocol variant.
- Leaving cellular routers or dual-homed laptops that bypass the IDMZ.
- No process for rule review, so rule bases grow without anyone owning them.
- Treating firewall deployment as complete without monitoring or incident response procedures for IDMZ compromise.
- Ignoring the safety zone: safety controllers should not be reachable through general IDMZ remote access paths.

**Conclusion**

An Industrial DMZ and well-managed firewalls convert uncontrolled IT/OT connectivity into a small number of brokered, authenticated, logged conduits. The strongest designs terminate sessions in the DMZ, prefer OT-initiated flows, apply default-deny rules with named ownership, harden DMZ hosts, protect the management plane, and verify behavior through monitoring and testing. Because firewall behavior, protocol inspection, and failover characteristics differ across products, each design should be validated against the specific devices and processes it protects.

**Related Topics**

- Purdue Model levels and zone segmentation
- ISA/IEC 62443 zones, conduits, and security levels
- Unidirectional gateways and data diodes
- Industrial firewalls and deep packet inspection of OT protocols
- Secure remote access architectures and privileged access management
- Securing OPC UA, MQTT, and EtherNet/IP traffic
- OT patch management and vendor update validation
- Passive OT network monitoring and anomaly detection
- Firewall rule lifecycle, change management, and recertification
- Cell and area micro-segmentation in PLC networks
- IIoT edge gateways and cloud connectivity patterns
- OT incident response for IDMZ compromise