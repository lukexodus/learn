## Port Security, 802.1X, and MAC Filtering


### Overview

Layer 2 access control decides which devices may attach to a switch port and what they may do once attached. In industrial networks (Purdue levels 0–3, cell/area zones, DMZ boundaries) these controls address threats such as an unauthorized laptop plugged into a spare port in a control cabinet, a rogue switch or wireless access point, MAC flooding, MAC or ARP spoofing, and an unauthorized replacement of a field device.

Three complementary mechanisms exist:

| Mechanism | What it verifies | Strength | Typical OT role |
| --- | --- | --- | --- |
| **MAC filtering** | Source MAC address matches an allow-list (static) | Weak (MAC is trivially spoofable) | Simple, static endpoints; wireless APs; legacy gear |
| **Port security** | Count and/or identity of MAC addresses seen on a port | Weak to moderate | Baseline hardening on all access ports; limits flooding and rogue devices |
| **IEEE 802.1X** | Cryptographic identity (credentials or certificates) via EAP and a RADIUS server | Strong (with EAP-TLS) | IT-like OT segments, HMIs, engineering workstations, servers, modern controllers |

Standards relevant to this area:

- **IEEE 802.1X-2020/2010/2004**: Port-Based Network Access Control (PNAC).
- **IEEE 802.1AE (MACsec)**: hop-by-hop Ethernet encryption, keyed via 802.1X-2010 MKA.
- **IEEE 802.1AR**: Secure Device Identity (IDevID/LDevID), which provides device certificates.
- **RFC 3748** (EAP), **RFC 5216** (EAP-TLS), **RFC 2865/2866** (RADIUS), **RFC 3576/5176** (Dynamic Authorization/CoA), **RFC 3580** (802.1X with RADIUS guidelines).
- **IEC 62443-3-3**: identification and authentication control (SR 1.1/1.2) and use control requirements; **NIST SP 800-82** provides ICS network guidance.

**Key Points**

- None of these controls replaces segmentation, firewalls, or protocol-level security. They harden the access edge.
- MAC addresses are identifiers, not credentials. Use them for inventory and policy, not as sole proof of identity.
- OT availability requirements change the design: fail-open or fail-safe behavior, no unexpected port shutdowns, and tolerance for devices that cannot run supplicants.
- Behavior and defaults vary by vendor, platform, and software version. Always validate in a lab before production deployment.

---

### Threat Model at the Industrial Access Edge

| Threat | Description | Primary Mitigations |
| --- | --- | --- |
| Rogue device attachment | Technician or intruder connects a laptop to an open port | 802.1X, port security, disabling unused ports |
| MAC flooding (CAM overflow) | Attacker sends frames with many forged source MACs, filling the switch MAC table so unknown-unicast traffic floods to all ports | Port security maximum, storm control |
| MAC spoofing / cloning | Attacker clones a legitimate PLC/HMI MAC to bypass a MAC allow-list | 802.1X (EAP-TLS), sticky MAC + violation shutdown, DHCP snooping/DAI/IP Source Guard |
| Rogue switch/hub | Unmanaged switch extends the network behind a port | `max 1` MAC, BPDU guard, 802.1X single-host mode |
| ARP spoofing / MITM | Poisoning ARP caches between HMI and PLC | Dynamic ARP Inspection, 802.1X, MACsec |
| Device impersonation after theft | Stolen field device credentials | Certificate revocation, per-device certificates, CoA |
| Supplicant downgrade | Attacker forces weaker EAP method | Restrict allowed EAP types on the server; use EAP-TLS only |

**Quantifying the MAC flooding risk**

If the switch MAC (CAM) table holds $M$ entries and an attacker generates $r$ new forged source addresses per second, the approximate time to exhaust the table is:

$$t_{fill} = \frac{M}{r}$$

For example, with $M = 8192$ and $r = 1000$ addresses per second, $t_{fill} \approx 8.2$ s. Actual table capacity, hashing behavior, and aging vary by hardware, so treat this as an estimate. Port security with `maximum 1` (or a small number) per port caps the number of addresses any single port can inject, so one compromised port cannot exhaust the table.

---

### MAC Filtering

#### Concept

MAC filtering permits or denies traffic based on the Ethernet source (and sometimes destination) MAC address. It is implemented in several ways:

- **Static MAC address table entries** (static CAM entries) that bind a MAC to a port and VLAN.
- **MAC-based access control lists** (MAC ACLs) applied to ports or VLANs.
- **Wireless AP allow-lists** (client MAC filtering on WLAN SSIDs).
- **Port security allowed-address lists** (see next section).
- **Firewall or bridge rules** (e.g., Linux `ebtables`/`nftables` bridge family).

#### Limitations

- MAC addresses are sent in the clear and are trivially spoofed with standard tools (`ip link set dev eth0 address ...`, `macchanger`).
- An attacker who observes traffic can learn valid MACs of authorized devices.
- Operational overhead: every device replacement (new NIC, new PLC) needs a list update.
- Provides no confidentiality, integrity, or user/device authentication.

[Inference] In OT environments MAC filtering is best treated as a speed bump and an inventory-enforcement aid, not a security boundary.

#### Cisco IOS Examples

Static MAC entry (traffic for this MAC is only forwarded to the bound interface):

```text
mac address-table static 0011.2233.4455 vlan 110 interface GigabitEthernet1/0/5
```

MAC ACL applied to a port (blocks non-listed sources on a Layer 2 port):

```text
mac access-list extended PLC-ALLOW
 permit host 0011.2233.4455 any
 permit host 0011.2233.4466 any
 deny any any
!
interface GigabitEthernet1/0/5
 switchport mode access
 switchport access vlan 110
 mac access-group PLC-ALLOW in
```

Note: MAC ACLs on many platforms only match non-IP traffic, or require specific TCAM/SDM templates, to filter IP traffic by MAC. Check platform documentation.

#### Linux Bridge Example (nftables)

```text
table bridge filter {
  set allowed_macs {
    type ether_addr
    elements = { 00:11:22:33:44:55, 00:11:22:33:44:66 }
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
    ether saddr @allowed_macs accept
    ether type arp accept
  }
}
```

#### Wireless Client MAC Filtering

Many industrial APs (for AGVs, handhelds, wireless I/O) support MAC allow-lists. Because the client MAC is visible in over-the-air frame headers even on encrypted networks, this offers only light protection. Use WPA2/WPA3-Enterprise (802.1X) with certificates where supported.

---

### Port Security

#### Concept

Port security is a Layer 2 switch feature that restricts an access port by limiting the number of MAC addresses it learns and/or allowing only specific addresses. On a violation, the switch takes a configured action. The terminology below follows Cisco IOS; other vendors (Hirschmann/Belden, Siemens SCALANCE, Moxa, Rockwell Stratix, Juniper, HPE Aruba) offer equivalent "MAC lock," "port security," or "MAC limiting" features with different names and defaults.

#### Secure Address Types

| Type | Description | Persistence |
| --- | --- | --- |
| **Static secure** | Manually configured with `switchport port-security mac-address <MAC>` | Stored in running/startup config |
| **Dynamic secure** | Learned automatically, up to the maximum | Lost on switch reload or link-down |
| **Sticky secure** | Learned dynamically then saved to running config | Persist if config is saved (`copy run start`) |

#### Violation Modes

| Mode | Frames from violating MAC | Syslog/SNMP | Violation counter | Port state |
| --- | --- | --- | --- | --- |
| **protect** | Dropped | No | No | Remains up |
| **restrict** | Dropped | Yes | Increments | Remains up |
| **shutdown** (default) | Dropped | Yes | Increments | Port enters err-disabled |

A violation occurs when (a) the number of secure MACs exceeds the maximum, or (b) an address already secured on one port is seen on another port in the same VLAN (a "MAC move"/duplicate violation).

#### Baseline Configuration

```text
interface GigabitEthernet1/0/5
 description PLC-Line3-Controller
 switchport mode access
 switchport access vlan 110
 switchport nonegotiate
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
 switchport port-security aging time 0
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 storm-control multicast level 5.00
```

Static binding variant (strongest for fixed devices):

```text
interface GigabitEthernet1/0/6
 switchport mode access
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address 0011.2233.4466
 switchport port-security violation shutdown
```

#### Aging

- `aging time <minutes>` with `aging type absolute` (entry removed after fixed time) or `inactivity` (removed after idle time).
- `aging static` applies aging to statically configured addresses too.
- Aging of `0` disables aging. Use this for permanent bindings.

#### Auto-Recovery from err-disable

```text
errdisable recovery cause psecure-violation
errdisable recovery interval 300
```

**Trade-off:** `shutdown` provides the strongest response but means a benign event (such as swapping a failed device) takes the port down. In process-critical cells, `restrict` (log and drop, keep the port up) combined with monitoring alerts is often preferred. Choose per zone criticality. [Inference]

#### Verification Commands

```text
show port-security
show port-security interface GigabitEthernet1/0/5
show port-security address
show interfaces status err-disabled
show errdisable recovery
```

**Output** (representative; format varies by platform and version):

```text
Port Security              : Enabled
Port Status                : Secure-up
Violation Mode             : Restrict
Aging Time                 : 0 mins
Aging Type                 : Absolute
SecureStatic Address Aging : Disabled
Maximum MAC Addresses      : 1
Total MAC Addresses        : 1
Configured MAC Addresses   : 0
Sticky MAC Addresses       : 1
Last Source Address:Vlan   : 0011.2233.4455:110
Security Violation Count   : 0
```

#### Industrial-Specific Pitfalls

- **Redundancy protocols and MAC moves.** Media redundancy (MRP, DLR, RSTP rings), PRP/HSR, and failover topologies can cause the same MAC to appear on a different port after reconfiguration, triggering duplicate-address violations. Test ring-break scenarios with port security enabled.
- **Devices with multiple MACs.** Some devices send traffic from several source MACs (per-port addresses for discovery/LLDP, virtual or redundant-pair addresses, embedded switch ports). A `maximum 1` setting can cause false violations. Capture traffic and count distinct source MACs before choosing the maximum.
- **Daisy-chained field devices.** Devices with built-in two-port switches (common for I/O blocks and drives) place multiple downstream MACs behind one switch port. Set the maximum to match the chain, or consider 802.1X multi-auth.
- **Dual-homed or virtualized hosts.** Hypervisors and virtual PLCs/HMIs present multiple VM MACs. Raise the maximum accordingly or use trunk-aware controls.
- **Device replacement.** Sticky MAC or static bindings require an administrative step when hardware is swapped. Build this into the maintenance procedure.
- **Dynamic trunking.** Port security is generally not supported on ports negotiating dynamic trunking. Set `switchport mode access` and `switchport nonegotiate` explicitly.
- **Behavior varies.** Counters, defaults, and interactions with features such as voice VLAN differ across platforms and software versions.

---

### IEEE 802.1X Port-Based Network Access Control

#### Roles

| Role | Description | Industrial Example |
| --- | --- | --- |
| **Supplicant** (client) | Device requesting access; runs an EAP peer | Engineering workstation, HMI, controller with 802.1X support |
| **Authenticator** (PAE) | Switch/AP that enforces access; relays EAP between supplicant and server | Managed industrial switch |
| **Authentication Server** | Decides authentication outcome (usually RADIUS) | FreeRADIUS, Cisco ISE, Aruba ClearPass, Microsoft NPS |

#### Protocols

- **EAPoL** (EAP over LAN): EtherType `0x888E`; frames between supplicant and authenticator. The usual destination is the PAE group address `01:80:C2:00:00:03`, a link-local multicast that compliant bridges do not forward.
- **EAP**: the authentication framework carrying methods (EAP-TLS, PEAP, EAP-TTLS, EAP-FAST, EAP-MD5).
- **RADIUS**: authenticator to server transport (UDP 1812 authentication, 1813 accounting; UDP 3799 for Change of Authorization). RadSec (RADIUS over TLS, TCP 2083) is an option for protecting RADIUS across untrusted paths.

(svg_diagram) in the diagram title below marks the raw SVG source.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>802.1X Architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">802.1X Architecture (svg_diagram)</text>
<rect x="20" y="90" width="170" height="90" rx="8" fill="#e8f1ff" stroke="#2b5db3" stroke-width="2" />
<text x="105" y="120" text-anchor="middle" font-weight="bold">Supplicant</text>
<text x="105" y="142" text-anchor="middle">PLC / HMI / Laptop</text>
<text x="105" y="162" text-anchor="middle">EAP peer</text>
<rect x="295" y="90" width="170" height="90" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="380" y="120" text-anchor="middle" font-weight="bold">Authenticator</text>
<text x="380" y="142" text-anchor="middle">Managed switch (PAE)</text>
<text x="380" y="162" text-anchor="middle">Enforces port state</text>
<rect x="570" y="90" width="170" height="90" rx="8" fill="#e6f7e9" stroke="#2e8b3d" stroke-width="2" />
<text x="655" y="120" text-anchor="middle" font-weight="bold">Authentication Server</text>
<text x="655" y="142" text-anchor="middle">RADIUS (AAA)</text>
<text x="655" y="162" text-anchor="middle">Policy and identity store</text>
<line x1="190" y1="135" x2="295" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="295" y1="150" x2="190" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="242" y="125" text-anchor="middle" font-size="12">EAPoL</text>
<line x1="465" y1="135" x2="570" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="150" x2="465" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="517" y="125" text-anchor="middle" font-size="12">RADIUS</text>
<rect x="295" y="215" width="170" height="40" rx="6" fill="#fdecea" stroke="#b3261e" stroke-width="1.5" />
<text x="380" y="240" text-anchor="middle">Uncontrolled port: EAPoL only</text>
<rect x="295" y="265" width="170" height="40" rx="6" fill="#e6f7e9" stroke="#2e8b3d" stroke-width="1.5" />
<text x="380" y="290" text-anchor="middle">Controlled port: opens on Accept</text>
<line x1="380" y1="180" x2="380" y2="215" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="105" y="230" text-anchor="middle" font-size="12">Access-Accept may carry:</text>
<text x="105" y="248" text-anchor="middle" font-size="12">VLAN, dACL/SGT, session timeout</text>
</svg>

#### Port States and Control

On the authenticator, each port exposes two logical ports:

- **Uncontrolled port**: always accepts EAPoL (and, on some platforms, CDP/LLDP/STP) frames.
- **Controlled port**: passes normal traffic only when authorized.

`authentication port-control` options (Cisco naming):

| Setting | Behavior |
| --- | --- |
| `auto` | 802.1X enforced; port unauthorized until authentication succeeds |
| `force-authorized` | Port always authorized (default; no 802.1X) |
| `force-unauthorized` | Port always blocked |

#### Host Modes

| Mode | Behavior | OT Suitability |
| --- | --- | --- |
| **Single-host** | One MAC authenticated per port; others cause violation | Directly attached devices |
| **Multi-host** | First MAC authenticates; all other MACs behind the port are then allowed | Weak. Any device on a daisy-chain or hub inherits access |
| **Multi-domain (MDA)** | One data device plus one voice device | Rare in OT |
| **Multi-auth** | Every MAC authenticated individually (can assign different VLANs/ACLs) | Daisy-chained I/O and mixed device ports |

#### EAP Methods

| Method | Credential Type | Mutual Auth | Notes |
| --- | --- | --- | --- |
| **EAP-TLS** | Client and server X.509 certificates | Yes | Strongest; needs PKI; recommended where supported |
| **PEAP (MSCHAPv2)** | Server certificate, user password | Server side | Common in IT; password-based; depends on correct server-certificate validation by the client |
| **EAP-TTLS** | Server certificate, flexible inner method | Server side | Common on Linux/embedded supplicants |
| **EAP-FAST** | PAC provisioning | Yes | Cisco-originated; avoids certificates, with provisioning considerations |
| **EAP-MD5** | Password hash challenge | No | Weak; vulnerable to offline attacks and rogue-authenticator attacks; avoid |

#### Authentication Flow (EAP-TLS)

```mermaid
sequenceDiagram
    participant S as Supplicant
    participant A as Authenticator (Switch)
    participant R as RADIUS Server
    S->>A: EAPoL-Start
    A->>S: EAP-Request/Identity
    S->>A: EAP-Response/Identity
    A->>R: RADIUS Access-Request (EAP-Message)
    R->>A: Access-Challenge (EAP-TLS Start)
    A->>S: EAP-Request (TLS Start)
    S->>A: EAP-Response (ClientHello)
    A->>R: Access-Request
    R->>A: Access-Challenge (ServerHello, Certificate)
    A->>S: EAP-Request (TLS handshake)
    S->>A: EAP-Response (Client Certificate, Finished)
    A->>R: Access-Request
    R->>A: Access-Accept (EAP-Success, VLAN, MSK)
    A->>S: EAP-Success
    Note over A: Controlled port opens, VLAN/ACL applied
```

The Master Session Key (MSK) derived from the TLS exchange is delivered to the authenticator inside the RADIUS Access-Accept. It can seed MACsec key agreement when 802.1X-2010 MKA is deployed.

#### MAC Authentication Bypass (MAB)

Many field devices (older PLCs, drives, I/O blocks, cameras, printers) lack an 802.1X supplicant. MAB lets the switch use the device's source MAC as both identity and credential in a RADIUS request.

1. The switch sends EAPoL identity requests; the device does not answer (after `tx-period` and `max-reauth-req` attempts).
2. The switch learns the MAC from any received frame and sends a RADIUS Access-Request with the MAC as User-Name.
3. The RADIUS server checks the MAC against an endpoint database and returns Accept (possibly with a VLAN/ACL) or Reject.

MAB provides centralized management and dynamic policy but has the same spoofing weakness as MAC filtering. Compensate with:

- Restrictive authorization (a dACL or restricted VLAN limiting the device to its known peers).
- Device profiling (DHCP fingerprint, LLDP, CDP, protocol behavior) on platforms that support it.
- Port security or monitoring for MAC moves.
- Isolating MAB devices in dedicated VLANs and zones with firewall policy.

#### Authorization Outcomes

RADIUS Access-Accept can carry attributes that shape the session:

| Attribute | Purpose |
| --- | --- |
| `Tunnel-Type = VLAN (13)`, `Tunnel-Medium-Type = IEEE-802 (6)`, `Tunnel-Private-Group-Id` | Dynamic VLAN assignment |
| Vendor-specific `cisco-av-pair` (e.g., `ip:inacl#...`, `url-redirect`, `subscriber:...`) | Downloadable ACLs, redirection, service templates |
| `Session-Timeout`, `Termination-Action` | Reauthentication timer |
| `Filter-Id` | Named ACL on the switch |
| Security Group Tag (SGT) | Policy in segmentation fabrics (Cisco TrustSec) |

**Failure and fallback VLANs** (Cisco terminology, similar concepts elsewhere):

- **Auth-fail VLAN**: placement after failed authentication (restricted access).
- **Guest VLAN**: for devices with no EAPoL response (when MAB is not in use).
- **Critical (inaccessible authentication bypass)**: behavior when all RADIUS servers are unreachable. In OT this is a key design decision, because failing closed can halt a production line and failing open removes enforcement.
- **Restricted/Quarantine**: for non-compliant posture.

#### Change of Authorization (CoA)

RFC 5176 lets the RADIUS server push changes to an existing session (reauthenticate, disconnect, port bounce, apply a new policy). Use it to quarantine a compromised host, or to revoke access when a certificate is revoked. The switch must be configured as a CoA client and the shared secret protected.

#### Reauthentication Load

With $N_{dev}$ authenticated devices and a reauthentication interval $T_{reauth}$ (seconds), the average authentication rate is:

$$R_{auth} = \frac{N_{dev}}{T_{reauth}}$$

For 2000 devices and a 3600 s interval, $R_{auth} \approx 0.56$ authentications per second on average. A full EAP-TLS exchange takes many RADIUS round trips, and a plant-wide power restoration produces a burst far above the average. Size RADIUS capacity and timeouts for the burst, not the mean.

---

### Cisco IOS Reference Configuration

#### Global AAA and RADIUS

```text
aaa new-model
aaa authentication dot1x default group radius
aaa authorization network default group radius
aaa accounting dot1x default start-stop group radius
!
radius server ISE-1
 address ipv4 10.10.10.21 auth-port 1812 acct-port 1813
 key <shared-secret>
 automate-tester username probe-user probe-on
radius server ISE-2
 address ipv4 10.10.10.22 auth-port 1812 acct-port 1813
 key <shared-secret>
 automate-tester username probe-user probe-on
!
aaa group server radius OT-RADIUS
 server name ISE-1
 server name ISE-2
!
radius-server dead-criteria time 10 tries 3
radius-server deadtime 15
!
aaa server radius dynamic-author
 client 10.10.10.21 server-key <coa-secret>
 client 10.10.10.22 server-key <coa-secret>
!
dot1x system-auth-control
```

#### Access Port (Supplicant-Capable Device, 802.1X then MAB)

```text
interface GigabitEthernet1/0/10
 description HMI-Cell4
 switchport mode access
 switchport access vlan 999
 switchport nonegotiate
 authentication host-mode multi-auth
 authentication order dot1x mab
 authentication priority dot1x mab
 authentication port-control auto
 authentication periodic
 authentication timer reauthenticate server
 authentication event server dead action authorize vlan 120
 authentication event server alive action reinitialize
 mab
 dot1x pae authenticator
 dot1x timeout tx-period 10
 spanning-tree portfast
 spanning-tree bpduguard enable
```

The access VLAN 999 is a placeholder (a black-hole or restricted VLAN); real VLANs come from RADIUS. The critical VLAN 120 in this example is the fail-operational choice, and its reachability should be restricted by ACL or firewall.

#### Deployment Modes (Phased Rollout)

| Mode | Behavior | Purpose |
| --- | --- | --- |
| **Monitor mode (open)** | `authentication open`; authenticate and log but allow traffic regardless of result | Discovery and baselining without production impact |
| **Low-impact** | Pre-authentication ACL allows limited traffic (DHCP, DNS, RADIUS reachability) plus dACL after success | Incremental enforcement |
| **High-security (closed)** | No traffic until authenticated (default behavior of `port-control auto`) | Final enforcement state |

```text
interface GigabitEthernet1/0/10
 authentication open
 ip access-group PRE-AUTH in
```

Newer Cisco software (IBNS 2.0) expresses these settings with class-map/policy-map constructs (`policy-map type control subscriber`) rather than per-interface `authentication` commands. Syntax differs by release.

#### Verification and Troubleshooting

```text
show authentication sessions
show authentication sessions interface Gi1/0/10 details
show dot1x all
show dot1x interface Gi1/0/10 details
show radius statistics
show aaa servers
test aaa group OT-RADIUS probe-user <password> new-code
debug dot1x events
debug radius authentication
```

**Output** (representative; fields vary by platform):

```text
Interface:  GigabitEthernet1/0/10
MAC Address:  0011.2233.4455
IPv4 Address: 10.20.30.15
User-Name:  hmi-cell4.plant.example
Status:  Authorized
Domain:  DATA
Oper host mode:  multi-auth
Oper control dir:  both
Authorized By:  Authc Success
Vlan Policy:  120
Session timeout:  3600s (server), Remaining: 3412s
Method status list:
  Method   State
  dot1x    Authc Success
```

---

### FreeRADIUS Reference (Open-Source Server)

#### Defining the Authenticator (`clients.conf`)

```text
client switch-cell4 {
    ipaddr   = 10.20.0.11
    secret   = <shared-secret>
    nas_type = cisco
}
```

#### Enabling EAP-TLS (`mods-enabled/eap`, abbreviated)

```text
eap {
    default_eap_type = tls
    tls-config tls-common {
        private_key_file = ${certdir}/server.key
        certificate_file = ${certdir}/server.pem
        ca_file          = ${certdir}/ca.pem
        tls_min_version  = "1.2"
        check_crl        = yes
    }
    tls {
        tls = tls-common
    }
}
```

#### MAB Entries and VLAN Assignment (`users` file)

```text
# Endpoint without a supplicant (MAB); format of the username depends on switch/NAS settings
001122334455  Cleartext-Password := "001122334455"
        Tunnel-Type = VLAN,
        Tunnel-Medium-Type = IEEE-802,
        Tunnel-Private-Group-Id = "110"
```

The MAC format sent by the NAS (`001122334455`, `00-11-22-33-44-55`, `0011.2233.4455`) depends on the switch and can usually be normalized with `rewrite_called_station_id` or `filter_username` policies. Check the format your NAS actually sends.

For production, store endpoints and policies in a database (SQL/LDAP) rather than flat files, and bind certificate attributes (CN/SAN, certificate serial) to authorization rules.

---

### Supplicant Configuration Examples

#### Linux Wired Supplicant (`wpa_supplicant`, EAP-TLS)

```text
ctrl_interface=/var/run/wpa_supplicant
ap_scan=0
network={
    key_mgmt=IEEE8021X
    eap=TLS
    identity="eng-ws-01.plant.example"
    ca_cert="/etc/pki/ot/ca.pem"
    client_cert="/etc/pki/ot/eng-ws-01.pem"
    private_key="/etc/pki/ot/eng-ws-01.key"
    private_key_passwd="<passphrase>"
    eapol_flags=0
}
```

```text
wpa_supplicant -D wired -i eth0 -c /etc/wpa_supplicant/wired.conf -B
```

#### Linux Authenticator (`hostapd` wired driver)

```text
interface=eth1
driver=wired
ieee8021x=1
eap_reauth_period=3600
use_pae_group_addr=1
auth_server_addr=10.10.10.21
auth_server_port=1812
auth_server_shared_secret=<shared-secret>
```

#### Windows

Enable the Wired AutoConfig service (`dot1x`), configure the Network Authentication method (EAP-TLS with a machine or user certificate), and distribute settings by Group Policy (Wired Network (IEEE 802.3) policies).

---

### Designing for Industrial Operations

#### Zone-by-Zone Approach

| Zone / Device Class | Recommended Control | Rationale |
| --- | --- | --- |
| Servers, historians, engineering workstations, HMIs (Level 2–3) | 802.1X with EAP-TLS (machine certificates) | Full supplicant support; high-value targets |
| Modern controllers/switches with 802.1X support | 802.1X with device certificates (IDevID/LDevID where available) | Strong identity without MAC dependence |
| Legacy PLCs, I/O, drives, sensors (Level 0–1) | Port security (static/sticky, `max` tuned) plus MAB where policy engine exists, in a restricted VLAN | No supplicant available |
| Unused ports | `shutdown`, access VLAN to unrouted black-hole VLAN | Remove attack surface |
| Trunks between switches | Static trunk config, no DTP, optionally MACsec | Prevent VLAN hopping and sniffing |
| Wireless APs / mobile clients | WPA2/WPA3-Enterprise (EAP-TLS) | Avoid MAC-only filtering |

#### Availability Considerations

- **RADIUS redundancy.** Deploy at least two servers, place one inside the plant or cell so a WAN or IT outage does not strand OT authentication, and tune dead-server detection and retransmit timers.
- **Critical-auth policy.** Decide per zone whether to fail open (authorize onto a restricted/critical VLAN) or closed. Safety and process continuity often favor fail-operational with compensating network controls. [Inference]
- **Cached sessions.** Some platforms keep existing authorized sessions during server outages while blocking new ones. Verify behavior in the lab.
- **Boot-time ordering.** Controllers and drives may boot faster than the 802.1X handshake completes. Authentication delay can exceed device startup timeouts or protocol connection-establishment windows (such as cyclic I/O connections). Tune `tx-period`, retries, and MAB timing, and test cold-start sequences.
- **Reauthentication.** Frequent reauthentication can disturb real-time traffic on some platforms. Use longer intervals or server-controlled timers, and test the effect on deterministic traffic.
- **Time sync.** Certificate validation requires accurate time. Provide NTP/PTP to supplicants, or devices will reject valid certificates.
- **Certificate lifecycle.** Plan issuance, renewal, and revocation (CRL/OCSP) for devices that may be offline or unreachable for long periods. Expired certificates will take devices off the network.
- **Unmanaged switches.** Compliant bridges do not forward EAPoL group-address frames, but some unmanaged or low-cost switches do forward them, or drop them, which can break or bypass authentication. [Unverified] Behavior depends on product; test each model.
- **Redundancy protocols.** Verify 802.1X with ring and redundancy topologies (RSTP, MRP, DLR, PRP/HSR) including link-failure and recovery. Reauthentication on topology change can lengthen recovery time.
- **Maintenance access.** Define a controlled method for vendors and technicians: a dedicated maintenance port or VLAN with 802.1X plus time-limited certificates, rather than open ports.

#### Defense-in-Depth Companions

- **DHCP Snooping**, **Dynamic ARP Inspection**, and **IP Source Guard**: bind IP/MAC/port and block ARP/IP spoofing.
- **BPDU Guard**, **Root Guard**, **Loop Guard**: protect spanning tree from rogue switches.
- **Storm control**: limit broadcast/multicast/unknown-unicast floods.
- **Private VLANs / port isolation / microsegmentation**: restrict lateral movement at Layer 2.
- **MACsec (IEEE 802.1AE)**: encrypt and authenticate frames hop by hop, keyed via MKA from the 802.1X MSK or a pre-shared CAK. Adds encryption at line rate on supporting hardware, but may be unsupported on field-level devices.
- **Logging and monitoring**: forward port-security violations, 802.1X failures, and err-disable events to a SIEM or OT monitoring platform and correlate with asset inventory.

#### Deployment Methodology

1. **Inventory.** Build an authoritative list of devices, MACs, ports, VLANs, and supplicant capability.
2. **Classify.** Group by capability (802.1X-capable, MAB-only, static-only) and by criticality.
3. **Baseline in monitor mode.** Enable open mode, collect authentication results, and fix failures without blocking traffic.
4. **Apply port security broadly.** Sticky or static with realistic maxima and a violation mode chosen per zone.
5. **Pilot enforcement.** Move a low-risk cell to low-impact or closed mode, test failure and recovery scenarios (RADIUS loss, power cycle, ring break, device swap).
6. **Roll out by zone.** Expand with change-control windows and rollback plans.
7. **Operate.** Monitor, rotate certificates and secrets, review the MAB database, and audit against IEC 62443 requirements.

#### Comparison Summary

| Aspect | MAC Filtering | Port Security | 802.1X (EAP-TLS) | 802.1X + MAB |
| --- | --- | --- | --- | --- |
| Identity basis | MAC | MAC count/identity | Cryptographic certificate | Certificate or MAC fallback |
| Spoofing resistance | Very low | Low | High | Mixed (MAB part is low) |
| Central management | No/limited | No | Yes | Yes |
| Dynamic policy (VLAN/ACL) | No | No | Yes | Yes |
| Device requirement | None | None | Supplicant needed | None for MAB devices |
| Operational overhead | Medium (lists) | Low–medium | Higher (PKI, RADIUS) | Higher |
| Defends against MAC flooding | No | Yes | Partly (single-host/multi-auth limits) | Partly |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Port goes err-disabled after device swap | Sticky/static MAC mismatch or duplicate-address violation | `show port-security interface`, `show interfaces status err-disabled`; clear sticky entry or update binding |
| Intermittent violations in ring topology | MAC moves between ports during reconvergence | Reproduce a ring break; consider higher max, `restrict` mode, or disabling per-port limits on ring ports |
| Supplicant never authenticates | EAPoL blocked by intermediate unmanaged device, wrong EAP type, or no supplicant | Packet capture filtering `eapol`; check `dot1x pae authenticator` and `tx-period` |
| Access-Reject for valid certificate | CA not trusted by server, expired/revoked certificate, clock skew | RADIUS server logs; verify CA chain, CRL, and time |
| Devices fail at boot but work later | 802.1X/MAB delay exceeds device startup timeout | Tune timers; consider pre-authentication ACL (low-impact mode) |
| All devices lose access during outage | No critical-auth policy, or RADIUS single point of failure | `show aaa servers`; add critical VLAN and redundant servers |
| Wrong VLAN after authentication | RADIUS attribute missing or malformed; `aaa authorization network` absent | Capture RADIUS Access-Accept; check tunnel attributes and AAA config |
| MAB fails for a known device | MAC string format mismatch between NAS and RADIUS database | Check User-Name/Calling-Station-Id format sent by the switch |
| Multi-host ports allow unknown devices | Host mode set to multi-host, so subsequent MACs inherit access | Use multi-auth or single-host as appropriate |

Packet-capture filters:

```text
eapol
radius
eth.addr == 00:11:22:33:44:55
```

Behavior may vary by platform, firmware release, and device vendor, so validate each troubleshooting step against the product documentation.

---

### Security Considerations and Limitations

- 802.1X authenticates a device at connection time. Without MACsec, traffic after authentication is not protected from an on-path attacker, and a device connected through a hub or an inline attacker may piggyback on an authenticated session (especially in multi-host mode).
- Weak EAP methods (EAP-MD5, PEAP without server certificate validation) expose credentials or enable rogue-authenticator attacks. Enforce server certificate validation on supplicants.
- RADIUS shared secrets and Message-Authenticator protection matter. Use long, unique secrets per NAS, and RadSec or IPsec where the path is not trusted.
- Compromised endpoint credentials (stolen private keys) defeat authentication. Use TPM/secure-element key storage and revocation procedures.
- MAB and MAC filtering inherit all MAC-spoofing risk. Limit what a MAB-authorized device can reach.
- Layer 2 controls do not inspect industrial protocol content. Combine with firewalls, allow-listing, and OT-aware monitoring for protocols such as Modbus/TCP, EtherNet/IP (CIP), PROFINET, and OPC UA.

**Conclusion**

Port security, MAC filtering, and 802.1X form a graduated set of access controls. MAC filtering and basic port security give inexpensive, device-agnostic baselines that suit legacy field equipment but are weak against deliberate spoofing. 802.1X with EAP-TLS provides cryptographic identity, centralized policy, and dynamic authorization for capable devices, with MAB as a managed fallback for the rest. Successful industrial deployments phase in enforcement, test failure and redundancy scenarios, decide explicitly how authentication failures affect availability, and combine these controls with segmentation, Layer 2 hardening, and monitoring.

**Related Topics**

- IEEE 802.1AE MACsec and MKA key agreement
- IEEE 802.1AR Secure Device Identity (IDevID/LDevID)
- PKI design and certificate lifecycle for OT (SCEP, EST, OCSP/CRL)
- RADIUS and TACACS+ architecture, RadSec, and Change of Authorization
- DHCP Snooping, Dynamic ARP Inspection, and IP Source Guard
- VLAN segmentation, private VLANs, and microsegmentation in OT
- Network Access Control (NAC) and device profiling for OT
- IEC 62443 zones and conduits and security level targets
- Purdue model segmentation and industrial DMZ design
- Spanning-tree and ring redundancy security (BPDU Guard, MRP, DLR, PRP/HSR)
- OT network monitoring, anomaly detection, and SIEM integration
- WPA3-Enterprise and secure industrial wireless