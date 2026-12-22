## Disabling Unused Services and Ports


### Overview

A **service** is a function that a device runs and offers to other systems, such as an embedded web server, a file-transfer daemon, or a remote-management agent. A **port** is an endpoint through which that service is reached. The word covers three related things in an industrial setting:

- **Network ports**: TCP and UDP port numbers (for example TCP 80 for HTTP) on a controller's IP stack.
- **Physical ports**: Ethernet jacks, switch ports, USB connectors, serial and programming ports, memory-card slots, and fieldbus connectors.
- **Interfaces**: wireless radios (Wi-Fi, Bluetooth), debug interfaces, and optional communication modules.

A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that executes control logic in a deterministic scan cycle. A modern PLC often ships with many services enabled by default for convenience during commissioning: a web server, FTP, discovery protocols, multiple industrial protocols, and wireless or USB features. Every enabled service is **attack surface**: a place where a vulnerability, a weak credential, or a protocol with no authentication can be used against the device.

**Disabling unused services and ports** applies the security principle of **least functionality**: configure a system to provide only the capabilities required for its mission and prohibit or restrict the rest. It is among the cheapest, highest-value hardening actions, because a service that is off cannot be exploited and does not need patching, monitoring, or credential management.

**Key Points**

- Disable at several layers: on the device, on the network switch port, at the firewall, and physically. A single layer can fail or be misconfigured.
- Base decisions on a documented **service baseline** per device role, not on guesswork. Removing a service that a process depends on can cause an outage.
- Verify results with configuration review and **passive** observation. Active scanning can crash fragile embedded network stacks, so test on a spare or lab unit and during maintenance windows.
- Configuration changes on some controllers require a CPU stop, restart, or logic download. Behavior varies by vendor, model, and firmware, so plan changes with operations and test first.
- Firmware updates, factory resets, and replacements can re-enable services or add new ones. Re-verify after any such event.

### Standards and Guidance Mapping

| Source | Relevant provision (examples) |
| --- | --- |
| NIST SP 800-53 Rev. 5 | CM-7 (least functionality), CM-6 (configuration settings), CM-2 (baseline configuration), SC-7 (boundary protection, including deny-by-default), SI-4 (system monitoring), PE-3 (physical access control), MP-7 (media use) |
| NIST SP 800-82 Rev. 3 | OT guidance and overlay tailoring for these controls, including disabling unnecessary ports, protocols, and services |
| ISA/IEC 62443-4-2 | Component requirement on least functionality (CR 7.7) |
| ISA/IEC 62443-3-3 | System requirement on least functionality (SR 7.7) |
| CIS Critical Security Controls v8 | Safeguard on disabling or uninstalling unnecessary services (4.8) |

Control identifiers are examples. Applicability depends on what each product supports, and compensating controls are used where a service cannot be turned off.

### Why Unused Services Are a Risk

| Risk | Explanation | Example |
| --- | --- | --- |
| **Software vulnerabilities** | Embedded web servers, FTP daemons, and discovery services are code with potential flaws that rarely get patched | A vulnerable web server on a controller allows remote crash or code execution |
| **Weak or missing authentication** | Many legacy services use clear-text or no authentication | Telnet and FTP expose credentials; some industrial protocols accept writes from any source |
| **Information disclosure** | Services reveal model, firmware version, and network layout | SNMP or web banners help an attacker pick a matching exploit |
| **Denial of service** | A service the process never uses can still be flooded, exhausting CPU or connection tables | A scan or malformed packet against a web server causes controller faults |
| **Lateral movement and persistence** | Remote management features give an attacker a foothold | File-transfer or remote shell services allow logic or firmware changes |
| **Physical abuse** | Open USB, serial, or memory-card slots permit direct access | Malicious media loaded at the panel |
| **Operational noise** | Extra services generate traffic and alarms that mask real events | Broadcast discovery traffic complicates monitoring |

**Modeling exposure.** Suppose each enabled service $s$ in a set $E$ has an independent probability $q_s$ of containing an exploitable, reachable flaw during an assessment period. The probability that at least one is exploitable is:

$$P_{\text{exposed}} = 1 - \prod_{s \in E} (1 - q_s)$$

With five enabled services each at $q_s = 0.05$, $P_{\text{exposed}} = 1 - 0.95^5 \approx 0.226$. After disabling three of them, $P_{\text{exposed}} = 1 - 0.95^2 \approx 0.098$. [Inference] These probabilities are illustrative modeling assumptions. Real flaws are not independent or uniformly likely, but the direction of the effect holds: fewer services means fewer chances.

**Fleet effect.** For $N$ controllers with an average of $\bar{s}$ reachable services each, the number of exposed endpoints is $N \cdot \bar{s}$. For 200 PLCs averaging 7 services, that is 1,400 endpoints. Reducing to 3 services per device leaves 600, a reduction of about 57%. This also reduces the volume of traffic and alerts that monitoring must analyze.

### Where Services and Ports Live

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="Service baseline and enforcement layers">
<title>Service Baseline and Enforcement Layers for a PLC (svg_diagram)</title>
<text x="20" y="22" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Service Baseline and Enforcement Layers for a PLC (svg_diagram)</text>
<text x="20" y="42" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Example baseline for one controller</text>
<rect x="20" y="50" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="67" font-family="Arial, sans-serif" font-size="11" fill="#111111">EtherNet/IP explicit, TCP 44818</text>
<rect x="300" y="54" width="72" height="18" rx="4" fill="#86efac" />
<text x="336" y="67" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">KEEP</text>
<rect x="20" y="80" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="97" font-family="Arial, sans-serif" font-size="11" fill="#111111">EtherNet/IP implicit I/O, UDP 2222</text>
<rect x="300" y="84" width="72" height="18" rx="4" fill="#86efac" />
<text x="336" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">KEEP</text>
<rect x="20" y="110" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="127" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA, TCP 4840 (SignAndEncrypt)</text>
<rect x="300" y="114" width="72" height="18" rx="4" fill="#86efac" />
<text x="336" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">KEEP</text>
<rect x="20" y="140" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="157" font-family="Arial, sans-serif" font-size="11" fill="#111111">Embedded web server, TCP 80</text>
<rect x="300" y="144" width="72" height="18" rx="4" fill="#fca5a5" />
<text x="336" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">DISABLE</text>
<rect x="20" y="170" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="187" font-family="Arial, sans-serif" font-size="11" fill="#111111">FTP, TCP 21</text>
<rect x="300" y="174" width="72" height="18" rx="4" fill="#fca5a5" />
<text x="336" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">DISABLE</text>
<rect x="20" y="200" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="217" font-family="Arial, sans-serif" font-size="11" fill="#111111">Telnet, TCP 23</text>
<rect x="300" y="204" width="72" height="18" rx="4" fill="#fca5a5" />
<text x="336" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">DISABLE</text>
<rect x="20" y="230" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="247" font-family="Arial, sans-serif" font-size="11" fill="#111111">SNMP v1/v2c, UDP 161</text>
<rect x="300" y="234" width="72" height="18" rx="4" fill="#fca5a5" />
<text x="336" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">DISABLE</text>
<rect x="20" y="260" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="277" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus/TCP, TCP 502 (not used here)</text>
<rect x="300" y="264" width="72" height="18" rx="4" fill="#fca5a5" />
<text x="336" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">DISABLE</text>
<rect x="20" y="290" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="307" font-family="Arial, sans-serif" font-size="11" fill="#111111">USB and memory-card slot</text>
<rect x="300" y="294" width="72" height="18" rx="4" fill="#fdba74" />
<text x="336" y="307" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">LOCK</text>
<rect x="20" y="320" width="360" height="26" rx="4" fill="#f9fafb" stroke="#9ca3af" />
<text x="28" y="337" font-family="Arial, sans-serif" font-size="11" fill="#111111">Unused Ethernet port 2</text>
<rect x="300" y="324" width="72" height="18" rx="4" fill="#fdba74" />
<text x="336" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#111111">SHUT</text>
<rect x="440" y="60" width="340" height="80" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="452" y="82" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Switch layer</text>
<text x="452" y="100" font-family="Arial, sans-serif" font-size="11" fill="#111111">Unused ports shut down, quarantine VLAN,</text>
<text x="452" y="116" font-family="Arial, sans-serif" font-size="11" fill="#111111">port security, 802.1X where supported</text>
<rect x="440" y="160" width="340" height="80" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="452" y="182" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Firewall layer</text>
<text x="452" y="200" font-family="Arial, sans-serif" font-size="11" fill="#111111">Default deny, per-device allow-list,</text>
<text x="452" y="216" font-family="Arial, sans-serif" font-size="11" fill="#111111">log attempts to disabled service ports</text>
<rect x="440" y="260" width="340" height="80" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="452" y="282" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Monitoring layer</text>
<text x="452" y="300" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alert on new listening service, new talker,</text>
<text x="452" y="316" font-family="Arial, sans-serif" font-size="11" fill="#111111">or re-enabled service after updates</text>
<line x1="382" y1="100" x2="438" y2="100" stroke="#111111" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="382" y1="200" x2="438" y2="200" stroke="#111111" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="382" y1="300" x2="438" y2="300" stroke="#111111" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="20" y="372" font-family="Arial, sans-serif" font-size="11" fill="#111111">The baseline is an example. Ports and services differ by vendor, model, and firmware, so build each baseline from product documentation.</text>
<text x="20" y="390" font-family="Arial, sans-serif" font-size="11" fill="#111111">Disabling at the device is primary. Switch, firewall, and monitoring layers catch misconfiguration and re-enabled services.</text>
</svg>

### Typical Services and Ports Found on PLCs and Related Devices

Port numbers below are common defaults. Vendors differ and ports are often configurable, so confirm them from product documentation and observed traffic.

| Service / protocol | Typical port(s) | Purpose | Main concern | Recommendation |
| --- | --- | --- | --- | --- |
| HTTP embedded web server | TCP 80 | Diagnostics, status pages | Cleartext, web flaws | Disable; if needed, use HTTPS and a restricted source list |
| HTTPS web server | TCP 443 | Secure diagnostics | Certificate management, web flaws | Disable if unused; otherwise restrict and keep certificates managed |
| FTP / TFTP | TCP 21 / UDP 69 | File transfer, recipe and firmware upload | Cleartext, no or weak authentication | Disable; use controlled engineering tools instead |
| Telnet | TCP 23 | Remote shell | Cleartext credentials | Disable |
| SSH | TCP 22 | Remote administration | Credential attacks, key management | Disable unless required; restrict to an administrative host |
| SNMP v1/v2c | UDP 161/162 | Monitoring | Community strings sent in clear | Disable, or use SNMPv3 with authentication and encryption |
| Modbus/TCP | TCP 502 | Control and data access | No authentication or encryption | Disable if unused; if needed, restrict by network controls |
| EtherNet/IP (CIP) | TCP 44818 (explicit); UDP 44818 (discovery); UDP 2222 (implicit I/O) | Control, I/O, and messaging | Unauthenticated services on many products | Keep only where used; restrict by source; use CIP Security where supported (typically TLS/DTLS on 2221) |
| S7comm and vendor programming protocols | TCP 102 (example) | Engineering access | Program download and CPU control | Restrict to engineering hosts and approved windows; enable vendor secure options |
| OPC UA | TCP 4840 | Secure data exchange | Insecure modes (None, anonymous) | Keep only if needed; require signing and encryption, no anonymous access |
| DNP3 | TCP/UDP 20000 | Utility telemetry | Control operations without authentication | Restrict; use secure authentication where supported |
| BACnet | UDP 47808 | Building automation | Broadcast discovery, no authentication | Disable unless used; segment |
| PROFINET | Layer 2 (DCP, real-time) and UDP (for example 34962 to 34964) | Device discovery and I/O | Unauthenticated discovery and configuration | Keep within the cell zone; restrict discovery write functions where supported |
| MQTT | TCP 1883 / 8883 | IIoT telemetry | Clear 1883, weak broker auth | Use TLS and authentication; outbound-only to a broker |
| NTP | UDP 123 | Time sync | Spoofed time, amplification | Use a trusted internal source only; disable server mode if not needed |
| DHCP / DNS client | UDP 67/68, 53 | Addressing | Rogue servers | Prefer static addressing for controllers; restrict servers |
| LLDP / CDP and similar discovery | Layer 2 | Topology discovery | Information disclosure | Disable on ports where not needed (keep where used for approved asset discovery) |
| mDNS, SSDP/UPnP, WS-Discovery, LLMNR, NetBIOS | UDP 5353, 1900, 3702, 5355, 137-139 | Name and service discovery | Spoofing, information leakage | Disable on workstations and devices that do not need them |
| SMB / RDP | TCP 445 / 3389 | File sharing / remote desktop (HMI, EWS) | Credential and exploit risk | Restrict to required hosts; disable SMBv1; use brokered, recorded remote access |
| Wireless (Wi-Fi, Bluetooth, NFC) | Radio | Convenience and commissioning | Unauthorized access | Disable radios where fitted and unused |
| USB / SD / serial / debug interfaces | Physical | Maintenance, firmware, debug | Malicious media, direct control | Block or cover; disable if the device supports it; keep key control |

### The Disabling Process

```mermaid
flowchart TD
    A["Inventory the device: model, firmware, interfaces, enabled services"] --> B["Document required functions with operations and engineering"]
    B --> C["Build the service baseline for the device role"]
    C --> D["Identify services outside the baseline"]
    D --> E["Test disabling on spare or lab unit"]
    E --> F{"Side effects on process or communications?"}
    F -- Yes --> G["Adjust baseline or choose restrict instead of disable"]
    G --> E
    F -- No --> H["Schedule change window with rollback plan"]
    H --> I["Disable services and ports on device, switch, and firewall"]
    I --> J["Verify by configuration review and passive observation"]
    J --> K["Update baseline record and monitoring rules"]
    K --> L["Re-verify after updates, resets, and replacements"]
```

**Step details**

1. **Inventory.** Record the model, firmware, installed communication modules, physical interfaces, and every enabled service. Sources include the product manual, the engineering software configuration, a configuration export, switch MAC and port tables, firewall logs, and passive network monitoring.
2. **Define required functions.** Ask what each device actually does: which HMIs, historians, peer controllers, and engineering tools connect to it, and over which protocols. Include dependencies that are easy to miss, such as time synchronization, recipe transfer by FTP, a diagnostic web page used by maintenance, or a gateway that reads Modbus registers.
3. **Create a baseline per device role.** A role such as "cell controller with HMI and historian access" has one approved service list. Everything else is outside the baseline.
4. **Decide keep, restrict, or disable** for each service (decision flow below).
5. **Test first.** Use a spare controller, simulator, or test cell. Confirm that the process, HMI, historian, and diagnostics still work and that scan time and communications are stable.
6. **Plan the change.** Some settings require stopping the CPU, restarting, or downloading logic. Use a maintenance window, notify operations and safety staff, take a backup, and prepare rollback.
7. **Apply at every layer**: device configuration, switch port, firewall rule, and (for physical interfaces) locks or blockers.
8. **Verify** (see the verification section), then update the baseline and monitoring rules.
9. **Sustain.** Re-verify after firmware updates, factory resets, hardware replacements, and project downloads, because defaults can return.

```mermaid
flowchart TD
    S["Service or port found enabled"] --> Q1{"Needed for a documented function?"}
    Q1 -- No --> D["Disable on device, shut or block at switch, deny at firewall"]
    Q1 -- Yes --> Q2{"Secure variant available and supported?"}
    Q2 -- Yes --> E["Enable secure variant, disable insecure one"]
    Q2 -- No --> Q3{"Can access be restricted by source, schedule, or authentication?"}
    Q3 -- Yes --> R["Restrict, document exception with owner and review date"]
    Q3 -- No --> C["Compensate: isolate in its own zone, add monitoring, plan replacement"]
    E --> V["Verify and monitor"]
    R --> V
    C --> V
    D --> V
```

### Disabling at Each Layer

#### Device Configuration

- Use the engineering software or device management interface to switch off the web server, FTP, Telnet, SNMP v1/v2c, and any protocol servers that are not used.
- Disable unused communication modules and interfaces, and unused protocol stacks within a module.
- Set discovery and diagnostic protocols to the minimum required, and keep their write functions restricted.
- Turn off wireless radios and remote-support or cloud features unless approved.
- Where the platform supports it, restrict the remaining services with a peer allow-list or access control list and require authentication or secure modes.
- Record each setting in the device baseline. Some changes take effect only after a download or restart. The behavior varies by product, so check the vendor documentation.

#### Network Switch Layer

Unused or unauthorized switch ports are a way to attach a rogue device behind the firewall.

- **Shut down** all unused ports and place them in an unused or quarantine VLAN with no routing.
- Apply **port security** or **802.1X** (or MAC authentication) to active ports where devices support it, limiting the allowed addresses per port.
- Disable negotiation features such as trunk auto-negotiation on access ports.
- Enable protections such as BPDU guard and broadcast storm control, but test them against industrial protocols and ring redundancy, because some control traffic relies on multicast or special frames.
- Choose port-security violation actions carefully: an action that shuts the port on a violation can stop production if a device is swapped, while a restrict or alert-only action keeps traffic flowing and notifies staff.
- Disable unused SFP and uplink interfaces.

The following illustrates the structure in Cisco IOS-style syntax. Commands and options differ by platform, so adapt to the switch in use and test first.

```text
! Unused access ports: shut down and park in a quarantine VLAN
interface range GigabitEthernet1/0/13 - 24
 description UNUSED - ENABLE ONLY WITH CHANGE TICKET
 switchport mode access
 switchport access vlan 999
 switchport nonegotiate
 spanning-tree bpduguard enable
 shutdown
!
! Active controller port: single known device, alert instead of err-disable
interface GigabitEthernet1/0/5
 description PLC-A1 cell A
 switchport mode access
 switchport access vlan 110
 switchport nonegotiate
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
 storm-control broadcast level 1.00
 spanning-tree portfast
 spanning-tree bpduguard enable
```

#### Firewall Layer

- Maintain a **default-deny** policy so traffic to any port not explicitly allowed is dropped.
- Write allow rules per device, protocol, and port. Do not allow ranges or "any" for convenience.
- Create explicit log rules for attempts to reach ports that should be disabled. A hit is a useful signal: either something is misconfigured or something is probing.
- Remember that firewalls complement, but do not replace, disabling the service on the device. East-west traffic inside a zone may not cross any firewall.

#### Host Layer (HMI, Engineering Workstation, Servers)

Supervisory hosts have many services that PLCs lack. Disable those not required by the control software:

- On Windows, disable SMBv1, unneeded file and print sharing, Remote Registry, unused remote-access features, print spooler (where not required), and wireless and Bluetooth adapters. Control and OPC software can depend on specific system services such as RPC or DCOM, so test before disabling.
- On Linux, list listening services and disable those not needed.
- Apply application allowlisting and a host firewall as additional layers.

Example commands (run in a maintenance window after testing):

```text
# Windows PowerShell examples
Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol
Stop-Service -Name Spooler
Set-Service  -Name Spooler -StartupType Disabled

# Linux example: list listening sockets, then disable an unneeded service
ss -tulpn
systemctl disable --now cups.service
```

#### Physical Layer

- Fit **port blockers** or locks on USB and Ethernet ports not in use, and use tamper-evident seals.
- Lock cabinets and control key custody.
- Remove or disable memory-card slots and serial ports where the device supports it, or physically restrict access.
- Treat debug interfaces as high-privilege: keep them inaccessible in the field and managed under controlled procedures. Support for disabling them depends on the product.
- Log cabinet access so a physical visit can be correlated with configuration changes.

### Verification

Verification should show that disabled services are really off and that required services still work.

| Method | What it shows | Cautions |
| --- | --- | --- |
| **Configuration export review** | Recorded service settings on the device | Confirms settings, not actual behavior |
| **Passive network monitoring** | Which ports and protocols actually communicate | Safe for live networks; sees only traffic that occurs |
| **Switch and firewall tables and logs** | Active ports, MAC addresses, denied attempts | Good for physical and boundary checks |
| **Authorized active scan on a spare or lab unit** | Open ports on an identical device | Safe place to test scan behavior |
| **Authorized, rate-limited scan of live devices** | Open ports on production controllers | Risk of disrupting fragile network stacks: use only with approval, in a maintenance window, with TCP connect scans at a low rate, and a recovery plan. Avoid UDP and operating-system fingerprinting scans on live controllers |
| **Physical inspection** | Port blockers, seals, interface status | Requires site access |

A lab scan example (for a spare controller only, not a live device):

```text
nmap -sT -Pn -T2 -p 1-1024,2222,4840,44818 <lab-plc-ip>
```

**Practical example: comparing observed services with the baseline**

The script below compares observed listening endpoints (collected from passive monitoring or from a configuration or asset export) against the approved service baseline and reports differences. It does not scan anything itself.

```python
#!/usr/bin/env python3
"""Compare observed device services against an approved service baseline."""
import csv
import json
import sys
from collections import defaultdict

KNOWN_INSECURE = {
    ("tcp", 21): "FTP",
    ("tcp", 23): "Telnet",
    ("tcp", 80): "HTTP",
    ("udp", 69): "TFTP",
    ("udp", 161): "SNMP v1/v2c",
}
SEV_ORDER = {"HIGH": 0, "MED": 1, "LOW": 2, "INFO": 3}


def load_observed(path: str) -> dict:
    observed = defaultdict(set)
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            observed[row["host"]].add((row["proto"].lower(), int(row["port"])))
    return observed


def review(baseline: dict, observed: dict) -> dict:
    results = {}
    for host in sorted(set(baseline) | set(observed)):
        seen = observed.get(host, set())
        findings = []
        if host not in baseline:
            for proto, port in sorted(seen):
                findings.append(("HIGH", f"not in baseline: {proto}/{port} observed"))
        else:
            allowed = {(p.lower(), int(n)) for p, n in baseline[host]["allowed"]}
            for proto, port in sorted(seen - allowed):
                name = KNOWN_INSECURE.get((proto, port))
                if name:
                    findings.append(("HIGH", f"unexpected {proto}/{port} ({name})"))
                else:
                    findings.append(("MED", f"unexpected {proto}/{port} (unidentified service)"))
            for proto, port in sorted(allowed & seen):
                if (proto, port) in KNOWN_INSECURE:
                    findings.append(("LOW", f"allowed but insecure {proto}/{port}: confirm compensating controls"))
            for proto, port in sorted(allowed - seen):
                findings.append(("INFO", f"expected {proto}/{port} not observed"))
        results[host] = sorted(findings, key=lambda f: SEV_ORDER[f[0]])
    return results


def main(baseline_path: str, observed_path: str) -> int:
    with open(baseline_path) as f:
        baseline = json.load(f)
    results = review(baseline, load_observed(observed_path))

    totals = {s: 0 for s in SEV_ORDER}
    for host, findings in results.items():
        if not findings:
            print(f"{host}: OK")
            continue
        print(f"{host}:")
        for sev, msg in findings:
            print(f"  {sev:<4} {msg}")
            totals[sev] += 1
    print("SUMMARY: " + " ".join(f"{s}={totals[s]}" for s in SEV_ORDER))
    return 1 if totals["HIGH"] else 0


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("usage: service_baseline_check.py <baseline.json> <observed.csv>")
        sys.exit(2)
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

**Example**

Input `baseline.json`:

```text
{
 "PLC-A1": {"allowed": [["tcp",44818],["udp",2222],["tcp",4840]]},
 "PLC-B1": {"allowed": [["tcp",44818],["udp",2222]]},
 "PLC-C1": {"allowed": [["tcp",44818],["udp",2222]]},
 "PLC-D1": {"allowed": [["tcp",44818]]}
}
```

Input `observed.csv`:

```text
host,proto,port
PLC-A1,tcp,44818
PLC-A1,udp,2222
PLC-A1,tcp,4840
PLC-A1,tcp,80
PLC-B1,tcp,44818
PLC-B1,udp,2222
PLC-B1,tcp,23
PLC-B1,udp,161
PLC-B1,tcp,8080
PLC-C1,tcp,44818
PLC-D1,tcp,44818
PLC-X9,tcp,502
```

**Output**

```text
PLC-A1:
  HIGH unexpected tcp/80 (HTTP)
PLC-B1:
  HIGH unexpected tcp/23 (Telnet)
  HIGH unexpected udp/161 (SNMP v1/v2c)
  MED  unexpected tcp/8080 (unidentified service)
PLC-C1:
  INFO expected udp/2222 not observed
PLC-D1: OK
PLC-X9:
  HIGH not in baseline: tcp/502 observed
SUMMARY: HIGH=4 MED=1 LOW=0 INFO=1
```

Interpretation: PLC-A1 and PLC-B1 have services that should have been disabled. PLC-C1 may have an I/O connection that is down, which can indicate a process or network fault. PLC-X9 is an unregistered device, which may be a rogue or undocumented asset. Observed data reflects only traffic or listeners that were seen, so absence of a port is not proof that it is closed.

### Risks of Disabling Too Much

Disabling a service can interrupt operations if dependencies were not understood.

| Service removed | Possible side effect | Mitigation |
| --- | --- | --- |
| Web server | Maintenance staff lose a diagnostic page | Provide an approved alternative diagnostic path |
| FTP or file transfer | Recipe or batch transfers fail | Replace with a controlled, authenticated transfer through the DMZ |
| Modbus or other protocol server | A gateway or third-party system stops reading data | Identify consumers before disabling; migrate to a secure protocol |
| Discovery protocols | Asset discovery or device replacement workflows break | Keep on engineering segments only, or document alternate procedures |
| NTP or time source | Logs and sequence-of-events data lose time accuracy | Provide a trusted internal time source |
| Switch port shutdown | A device unexpectedly offline | Verify the port map first; keep a record of intended connections |
| Port security violation shutdown | Production loss when a device is replaced | Use restrict or alert modes; document replacement procedure |
| Multicast filtering | Implicit I/O connections drop | Validate multicast behavior before applying storm-control or filters |

### Exceptions and Compensating Controls

Some services cannot be disabled, for instance a legacy protocol that a third-party system needs. Handle them as **documented exceptions**:

- Record the service, the business reason, an owner, an expiry or review date, and the compensating controls.
- Restrict by source address, firewall rule, and (if available) authentication or secure mode.
- Place the device in a dedicated zone, monitor traffic to it, and alert on new peers or unexpected function codes.
- Plan replacement or migration to a secure alternative.

### Sustaining the Baseline

- Keep service baselines under change control and in the asset inventory.
- Re-run the comparison after every firmware update, project download, hardware replacement, or factory reset.
- Alert on a **new listening service** or **new talker** from passive monitoring.
- Review exceptions and unused firewall rules periodically.
- Include service-baseline requirements in procurement so new devices arrive with a clear hardening profile.
- Train commissioning staff to apply the baseline before a device goes live and to remove temporary services used during setup.

### Common Pitfalls

- Disabling a service in the engineering software but never verifying actual behavior.
- Leaving temporary commissioning services (FTP, Telnet, a web server) enabled after startup.
- Assuming a firewall makes device-level hardening unnecessary, while east-west traffic inside a zone is unfiltered.
- Scanning live controllers aggressively and causing faults or restarts.
- Forgetting physical ports: open USB, serial, and unused switch ports.
- Not re-checking after firmware updates, which may reset or add services.
- Disabling services without discovering dependencies, causing outages that lead staff to re-enable everything.
- Treating a closed port as proof of security without addressing credentials, firmware, and network controls.
- Using one generic baseline for all device types instead of per-role baselines.
- No ownership: exceptions remain forever because nobody reviews them.

**Conclusion**

Disabling unused services and ports shrinks the attack surface of PLCs and the systems around them at very low cost. The reliable approach is to define a service baseline for each device role, test the removal of everything outside it, apply the change at the device, switch, firewall, and physical layers, and verify through configuration review and passive observation. Because firmware updates, resets, and replacements can restore defaults, the baseline needs ongoing monitoring and re-verification. Exceptions must be documented and compensated. Product capabilities and side effects vary, so changes should be tested and scheduled with operations and safety staff.

**Related Topics**

- PLC hardening and access control
- Defense in depth for industrial control systems
- Purdue Model and zone segmentation
- Industrial DMZ and firewall policy
- Secure industrial protocols: OPC UA security, CIP Security, DNP3 Secure Authentication
- Network switch hardening for OT: port security, 802.1X, and VLAN design
- Passive OT asset discovery and network monitoring
- Configuration baselines and change management for controllers
- Physical security for control cabinets and field devices
- Windows and Linux hardening for HMIs and engineering workstations
- OT vulnerability management and firmware update validation
- ISA/IEC 62443-4-2 component requirements and least functionality