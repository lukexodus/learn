## IEEE 802.1X Port Based Access Control

### Overview

**IEEE 802.1X** is the IEEE standard for **Port-Based Network Access Control (PNAC)**. It keeps a LAN port (a physical switch port, a wireless association, or a logical port) in a restricted state until the device attached to it has authenticated. Before authentication succeeds, the port passes only the authentication exchange and a small set of permitted control frames. After success, the port opens to normal traffic, optionally with authorization attributes such as a VLAN assignment or an access control list (ACL).

The standard relies on three building blocks:

- **Extensible Authentication Protocol (EAP, RFC 3748):** a framework that carries authentication method messages.
- **EAP over LAN (EAPOL):** the Layer 2 encapsulation that carries EAP between the device and the switch.
- **RADIUS (RFC 2865 and RFC 3579):** the protocol that carries EAP between the switch and the authentication server.

The current edition is IEEE 802.1X-2020. Earlier editions (2001, 2004, 2010) added the MACsec Key Agreement (MKA) protocol, which works together with IEEE 802.1AE (MACsec) for Layer 2 encryption.

In industrial networks, 802.1X controls who and what connects to plant switches. It is applied to engineering workstations, laptops, servers, wireless access points, and, increasingly, to controllers and I/O devices that include a supplicant. Many legacy industrial devices cannot run a supplicant, so deployments typically combine 802.1X with MAC Authentication Bypass (MAB), static port security, and physical protections.

**Key Points**

- 802.1X authenticates the **device or user attached to a port** before network access is granted. It is stronger than MAC-based port security because it relies on credentials or certificates, not just a spoofable MAC address.
- Authentication happens at Layer 2, before the device obtains an IP address.
- The standard defines roles and EAPOL framing. Authentication methods (EAP-TLS, PEAP, and others) and RADIUS authorization attributes are defined in separate RFCs and vendor extensions.
- Host modes, default timers, fallback features, and command syntax differ by vendor and software release.
- 802.1X authenticates at connection time. By itself it does not encrypt traffic or continuously verify the session.

### Architecture and Roles

| Role | IEEE Term | Description | Industrial Example |
| --- | --- | --- | --- |
| **Supplicant** | Supplicant PAE | The device requesting access, running EAP client software | Engineering laptop, PLC or drive with a supplicant, IP camera, wireless client |
| **Authenticator** | Authenticator PAE | The device that controls the port, relays EAP messages, and enforces the decision | Managed industrial Ethernet switch, wireless access point |
| **Authentication Server** | Authentication Server | Validates credentials and returns the decision and attributes, normally a RADIUS server | RADIUS server integrated with Active Directory, PKI, or a Network Access Control (NAC) platform |

**PAE** stands for **Port Access Entity**, the protocol entity that runs on each port. Each port exposes two logical access points:

| Access Point | Purpose | State |
| --- | --- | --- |
| **Uncontrolled port** | Passes EAPOL frames at all times | Always open for EAPOL |
| **Controlled port** | Passes normal data traffic | Open only when the port is authorized |

```mermaid
flowchart LR
    S["Supplicant (laptop, device)"] -- "EAPOL (Layer 2)" --> A["Authenticator (switch port)"]
    A -- "RADIUS (UDP 1812, over IP)" --> R["Authentication Server (RADIUS)"]
    R -- "Directory / PKI lookup" --> D["Identity Store (AD, LDAP, CA)"]
    A -- "Controlled port opens on Accept" --> N["Protected LAN"]
```

### EAPOL Frame Format

EAPOL frames use EtherType **`0x888E`**. They are sent to the reserved PAE group address **`01:80:C2:00:00:03`**, which standard bridges do not forward. After the authenticator's MAC address is known, a supplicant may also send to that unicast address.

| Field | Size | Description |
| --- | --- | --- |
| Destination MAC | 6 B | `01:80:C2:00:00:03` or the authenticator MAC |
| Source MAC | 6 B | Supplicant or authenticator MAC |
| EtherType | 2 B | `0x888E` |
| Protocol Version | 1 B | EAPOL version (depends on the edition) |
| Packet Type | 1 B | Type of EAPOL message |
| Packet Body Length | 2 B | Length of the body |
| Packet Body | Variable | EAP packet, key material, or other content |

| EAPOL Packet Type | Value | Purpose |
| --- | --- | --- |
| EAP-Packet | 0 | Carries an EAP message (Request, Response, Success, Failure) |
| EAPOL-Start | 1 | Supplicant asks authentication to begin |
| EAPOL-Logoff | 2 | Supplicant ends the session and returns the port to unauthorized |
| EAPOL-Key | 3 | Carries key material |
| EAPOL-Encapsulated-ASF-Alert | 4 | Alert forwarding for ASF (rarely used) |
| EAPOL-MKA | 5 | MACsec Key Agreement protocol data |

### The EAP Exchange

EAP carries authentication method messages in four packet types.

| EAP Code | Name | Direction |
| --- | --- | --- |
| 1 | Request | Authenticator to supplicant |
| 2 | Response | Supplicant to authenticator |
| 3 | Success | Authenticator to supplicant (final) |
| 4 | Failure | Authenticator to supplicant (final) |

The authenticator acts as a **pass-through**. It does not interpret the method. It relays EAP between EAPOL toward the supplicant and RADIUS (inside **EAP-Message** attributes) toward the server.

```mermaid
sequenceDiagram
    participant S as Supplicant
    participant A as Authenticator (Switch)
    participant R as RADIUS Server
    S->>A: EAPOL-Start (optional)
    A->>S: EAP-Request / Identity
    S->>A: EAP-Response / Identity
    A->>R: RADIUS Access-Request (EAP-Message: Identity)
    R->>A: RADIUS Access-Challenge (EAP method start, e.g. TLS)
    A->>S: EAP-Request (method)
    S->>A: EAP-Response (method)
    A->>R: RADIUS Access-Request (EAP-Message)
    Note over S,R: Method-specific exchange repeats (for example TLS handshake and certificate validation)
    R->>A: RADIUS Access-Accept (EAP-Success, VLAN and ACL attributes, keying material)
    A->>S: EAP-Success
    Note over A: Controlled port moves to Authorized
```

If the server rejects the supplicant, it returns **Access-Reject**, the authenticator sends **EAP-Failure**, and the port stays unauthorized or moves to a fallback VLAN if one is configured.

### Authentication Methods (EAP Types)

| EAP Method | Credential | Mutual Authentication | Typical Use | Notes |
| --- | --- | --- | --- | --- |
| **EAP-TLS** (RFC 5216) | Client and server certificates | Yes | Highest assurance for managed devices and workstations | Requires a PKI and certificate lifecycle management |
| **PEAP (MSCHAPv2)** | Username and password inside a TLS tunnel | Server by certificate, client by password | Domain-joined PCs | Widely deployed, depends on password strength |
| **EAP-TTLS** | Inner method inside a TLS tunnel | Server certificate | Mixed environments | Inner method varies |
| **EAP-FAST** (RFC 4851) | Protected Access Credential (PAC) or certificates | Yes | Cisco-centric environments | Vendor-originated |
| **EAP-MD5** | Password challenge | **No** | Legacy only | No tunnel and no mutual authentication. Avoid in new designs |
| **EAP-TEAP** (RFC 7170) | Tunnel with inner methods and chaining | Yes | Machine plus user chaining | Supplicant support varies |

**Key Points**

- **EAP-TLS** is preferred for fixed industrial devices and workstations that can hold a certificate, because it removes shared passwords and provides mutual authentication. The cost is operating a PKI (issuance, renewal, revocation).
- Devices with constrained firmware, such as many PLCs and drives, may support only EAP-MD5 or no 802.1X at all. Check supported methods before designing around 802.1X for them.
- Always enable **server certificate validation** on supplicants. Without it, a rogue authentication server can harvest credentials.

### Port Authorization States

| State | Behavior |
| --- | --- |
| **Force-Authorized** | The port is always authorized, with no authentication. This is the effective behavior when 802.1X is not enabled |
| **Force-Unauthorized** | The port never authorizes and ignores authentication requests |
| **Auto** | The port starts unauthorized and authorizes after successful authentication. This is the normal operating mode |

```mermaid
stateDiagram-v2
    [*] --> Unauthorized: Link up
    Unauthorized --> Authenticating: EAPOL-Start or identity request
    Authenticating --> Authorized: EAP-Success / RADIUS Accept
    Authenticating --> Unauthorized: EAP-Failure or timeout
    Authorized --> Unauthorized: EAPOL-Logoff
    Authorized --> Unauthorized: Link down
    Authorized --> Authenticating: Re-authentication timer expires
    Unauthorized --> Fallback: Guest or auth-fail VLAN policy (vendor-specific)
```

### Host Modes

802.1X natively authenticates the **port**, but real ports often carry several devices. Vendors implement **host modes** to handle this.

| Mode | Behavior | Typical Use | Risk |
| --- | --- | --- | --- |
| **Single-host** | Only one authenticated MAC is allowed | Single-device ports | A second device is a violation |
| **Multi-host** | After the first device authenticates, the port opens for all devices | A port with an unmanaged switch behind it | Any device behind the port gains access once one authenticates |
| **Multi-domain** | One data device plus one voice device, each authenticated separately | IP phone plus PC | Limited to two domains |
| **Multi-auth** | Each MAC authenticates independently, with per-device policy | Small hubs, daisy-chained devices, virtualization hosts | Higher load on the switch and RADIUS |

**Key Points**

- **Multi-host** is the weakest mode, because one authenticated device opens the port for an attacker on the same segment.
- Prefer **single-host** or **multi-auth** where device identity matters.
- Daisy-chained industrial devices with built-in two-port switches sit behind the upstream device's port, which is a design challenge. Review vendor guidance for line topologies.

### Authorization Attributes

The RADIUS server can return attributes in the Access-Accept message to configure the session.

| Attribute | Purpose |
| --- | --- |
| **Tunnel-Type (64) = VLAN (13)**, **Tunnel-Medium-Type (65) = 802 (6)**, **Tunnel-Private-Group-ID (81)** | Dynamic VLAN assignment (RFC 3580) |
| **Filter-Id (11)** | Names a locally configured ACL |
| **Session-Timeout (27)** | Re-authentication interval |
| **Termination-Action (29)** | Whether to re-authenticate or terminate at timeout |
| **Vendor-specific attributes (VSA)** | Downloadable ACLs, security group tags, QoS policy |

Dynamic VLAN assignment lets one physical port serve different roles. An authenticated engineering laptop lands in an engineering VLAN, and an authenticated camera lands in a monitoring VLAN, without changing the switch configuration.

### Fallback Mechanisms

Not every device authenticates successfully, so switches offer fallback behaviors. Names vary by vendor.

| Fallback | Trigger | Result | Industrial Consideration |
| --- | --- | --- | --- |
| **MAC Authentication Bypass (MAB)** | Device does not respond to EAPOL | The switch uses the source MAC address as the identity in a RADIUS request | Common for PLCs, drives, and sensors. Weaker, because MAC addresses can be spoofed |
| **Guest VLAN** | No EAPOL response | Port placed in a limited VLAN | Can create exposure. Often avoided in control zones |
| **Auth-Fail (restricted) VLAN** | Authentication attempted and failed | Port placed in a restricted VLAN | Used for remediation |
| **Critical (inaccessible authentication bypass)** | RADIUS server unreachable | Port authorized in a designated VLAN, or existing sessions persist | Essential for availability |
| **Web authentication** | Browser-based login | Redirect to a portal | Rarely used in control networks |

#### MAB Details

MAB sends the device MAC address (formatted per the platform, for example `001122334455`) as the username and password in a RADIUS Access-Request. The server checks it against a database of approved devices or profiling data.

| Aspect | Detail |
| --- | --- |
| Assurance | Low to moderate. A cloned MAC passes |
| Strengthening | Device profiling (DHCP fingerprints, LLDP, protocol observation), restricted VLANs, ACLs, anomaly detection |
| Timing | MAB commonly starts only after the 802.1X attempt times out, which delays device startup. Some platforms support MAB-first or flexible ordering |

The worst-case delay before a non-supplicant device reaches MAB fallback can be approximated as:

$$T_{fallback} \approx T_{tx} \times (N_{retry} + 1)$$

With $T_{tx} = 30$ s and $N_{retry} = 2$, $T_{fallback} \approx 30 \times 3 = 90$ s. Lowering the transmit period or retry count shortens this delay at the cost of more EAP traffic and a higher risk of timing out slow supplicants.

**Key Points**

- A PLC or drive that boots in seconds but waits one to two minutes for MAB may miss its connection window. Tune timers and test cold-start behavior.
- Use flexible ordering or MAB-first where supported for devices known not to run a supplicant.

### Availability and Failure Handling

802.1X makes network access depend on the RADIUS infrastructure. A RADIUS outage must not stop production.

| Risk | Mitigation |
| --- | --- |
| RADIUS server unreachable | Deploy at least two RADIUS servers and configure dead-server detection and failover |
| Switch cannot reach any server | Configure **critical authentication** so production ports stay open |
| Whole-plant restart after a power loss, with the authentication servers also restarting | Put RADIUS servers on a UPS, sequence startup, and test cold-start procedures |
| Re-authentication fails during an outage | Preserve existing authorized sessions and avoid aggressive re-authentication timers on control ports |
| Certificate expiry on supplicants or the server | Monitor expiry dates, automate renewal, and alert in advance |
| Remote PKI or directory dependency | Keep the authentication path local to the plant, or use a locally reachable server with replicated data |

[Inference: critical-authentication behavior, retention of existing sessions, and recovery after the server returns vary by platform and software release. Validate with fault-injection tests.]

### Timers and Parameters

| Parameter | Typical Default (vendor-dependent) | Purpose |
| --- | --- | --- |
| **tx-period** | 30 s | Interval between EAP-Request/Identity retransmissions |
| **max-reauth-req** | 2 | Identity retransmissions before giving up |
| **quiet-period** | 60 s | Wait after a failed authentication before retrying |
| **supp-timeout** | 30 s | Wait for a supplicant response |
| **server-timeout** | 30 s | Wait for a RADIUS response |
| **reauth-period** | 3600 s | Periodic re-authentication |

### Interaction with Other Layer 2 Features

| Feature | Interaction |
| --- | --- |
| **Port security (MAC limiting)** | Can conflict with 802.1X in some multi-host modes. Check platform guidance before combining |
| **Spanning tree and edge ports** | Authenticated ports are typically edge ports with BPDU Guard |
| **VLANs** | Dynamic VLAN assignment overrides the configured access VLAN for the session |
| **DHCP snooping and Dynamic ARP Inspection** | Authenticated sessions can serve as a trust anchor for IP-to-MAC bindings |
| **Link aggregation** | 802.1X is generally applied to access ports, not to LAGs |
| **LLDP, LACP, BPDUs, PTP** | Some Layer 2 control protocols are blocked on unauthorized ports. Devices that need them before authentication require attention |
| **TSN and deterministic traffic** | Authentication is a setup-time function. Verify that re-authentication does not disturb scheduled streams |
| **Storm control** | EAPOL is low-rate, but many simultaneous authentications after a restart are bursty |

### MACsec and Key Agreement

**MACsec (IEEE 802.1AE)** provides hop-by-hop Layer 2 encryption, integrity protection, and replay protection. IEEE 802.1X defines the **MACsec Key Agreement (MKA)** protocol, carried in EAPOL-MKA frames, to establish and rotate keys.

| Concept | Description |
| --- | --- |
| **Connectivity Association (CA)** | A secure association between peers |
| **CAK (Connectivity Association Key)** | Root key, derived from EAP authentication or configured as a pre-shared key |
| **SAK (Secure Association Key)** | Session key for data protection, generated and distributed by the key server |
| **Key server** | The peer elected (lowest key server priority, then lowest SCI) to generate SAKs |
| **Cipher suites** | GCM-AES-128 and GCM-AES-256, with optional extended packet numbering (XPN) |

MACsec adds a SecTAG and an integrity check value (ICV) to each frame, so MTU and maximum frame size must account for the overhead. [Inference: MACsec support is less common in industrial switches than in enterprise switches, so check product capabilities and licensing.]

### Industrial Deployment Considerations

| Consideration | Guidance |
| --- | --- |
| **Which devices support 802.1X** | Workstations, servers, laptops, HMIs on commercial operating systems, and wireless clients usually do. Many controllers, drives, and I/O devices do not |
| **Mixed environment** | Use 802.1X for capable devices and MAB or static port security for the rest, with profiling and restricted VLANs |
| **Zone and conduit alignment** | Use dynamic VLAN or ACL assignment to place devices in the correct security zone, consistent with IEC 62443 |
| **Service and contractor access** | Use time-limited certificates or credentials and assign an isolated VLAN with restrictive ACLs |
| **Operational continuity** | Prefer fail-open critical authentication on production ports |
| **Device replacement** | Document how to enroll a replacement device (new certificate or new MAC) |
| **Commissioning** | Allow a controlled commissioning mode, then close it |
| **Protocol timing** | Measure the delay authentication adds before cyclic communication starts |
| **Unmanaged switches** | Avoid them behind 802.1X ports, since multi-host mode extends access to everything behind the port |
| **Time synchronization** | Certificate validation requires correct time on supplicants and the server |

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Cisco-Style CLI Illustration

```text
! AAA and RADIUS configuration
aaa new-model
aaa authentication dot1x default group RAD-GROUP
aaa authorization network default group RAD-GROUP
aaa accounting dot1x default start-stop group RAD-GROUP

radius server RAD1
 address ipv4 10.10.20.11 auth-port 1812 acct-port 1813
 key <shared-secret>
radius server RAD2
 address ipv4 10.10.20.12 auth-port 1812 acct-port 1813
 key <shared-secret>
aaa group server radius RAD-GROUP
 server name RAD1
 server name RAD2

! Enable 802.1X globally
dot1x system-auth-control

! Access port: 802.1X with MAB fallback
interface GigabitEthernet1/0/10
 description Engineering-Port
 switchport mode access
 switchport access vlan 10
 authentication port-control auto
 authentication host-mode multi-auth
 authentication order dot1x mab
 authentication priority dot1x mab
 authentication periodic
 authentication timer reauthenticate server
 mab
 dot1x pae authenticator
 dot1x timeout tx-period 10
 dot1x max-reauth-req 2
 spanning-tree portfast
 spanning-tree bpduguard enable
```

```text
show authentication sessions
show authentication sessions interface GigabitEthernet1/0/10 details
show dot1x all
show radius statistics
```

**Output** (illustrative, abbreviated):

```text
Interface:  GigabitEthernet1/0/10
MAC Address: 0011.2233.4455
IPv4 Address: 10.10.10.45
User-Name: eng-laptop01.plant.example
Status: Authorized
Domain: DATA
Oper host mode: multi-auth
Authorized By: Authentication Server
Vlan Policy: 10
Method status list:
  Method  State
  dot1x   Authc Success
```

Critical authentication, guest, and auth-fail VLAN behavior use platform-specific commands (for example `authentication event server dead action authorize vlan <id>`). Use them with care, because they define what an unauthenticated device can reach.

#### Generic Industrial Managed Switch Parameters

```text
802.1X:               enabled globally
Port 1/5:             port-control = auto
Port 1/5:             host mode = single-host
Port 1/5:             MAB fallback = enabled (after 15 s)
Port 1/5:             re-authentication = disabled (production device port)
Port 1/1..1/2:        port-control = force-authorized (uplinks)
RADIUS servers:       10.10.20.11 (primary), 10.10.20.12 (secondary)
RADIUS timeout:       5 s, retries 2
Critical VLAN:        10 (RADIUS unreachable)
```

#### Linux Supplicant with `wpa_supplicant` (EAP-TLS, Wired)

```text
# /etc/wpa_supplicant/wpa_supplicant-wired.conf
ctrl_interface=/var/run/wpa_supplicant
ap_scan=0
network={
    key_mgmt=IEEE8021X
    eap=TLS
    identity="eng-laptop01.plant.example"
    ca_cert="/etc/ssl/plant/ca.pem"
    client_cert="/etc/ssl/plant/eng-laptop01.pem"
    private_key="/etc/ssl/plant/eng-laptop01.key"
    private_key_passwd="<passphrase>"
    eapol_flags=0
}
```

```bash
# Start the wired supplicant on eth0
sudo wpa_supplicant -D wired -i eth0 -c /etc/wpa_supplicant/wpa_supplicant-wired.conf -B

# Observe authentication status
wpa_cli -i eth0 status
```

#### Linux Authenticator with `hostapd` (Wired) and FreeRADIUS

```text
# /etc/hostapd/hostapd-wired.conf
interface=eth1
driver=wired
ieee8021x=1
eap_reauth_period=3600
use_pae_group_addr=1
auth_server_addr=10.10.20.11
auth_server_port=1812
auth_server_shared_secret=<shared-secret>
```

```text
# FreeRADIUS users file (illustrative entries)
# MAB entry: MAC as username and password, returns a VLAN
001122334455  Cleartext-Password := "001122334455"
              Tunnel-Type = VLAN,
              Tunnel-Medium-Type = IEEE-802,
              Tunnel-Private-Group-Id = "20"
```

These snippets show intent only. Real deployments also configure the EAP module, certificates, client definitions in `clients.conf`, and unique, long shared secrets.

### Verification and Packet Analysis

```bash
# tcpdump: capture EAPOL frames
sudo tcpdump -nn -e -i eth0 ether proto 0x888e

# tcpdump: capture RADIUS between switch and server
sudo tcpdump -nn -i eth0 'udp port 1812 or udp port 1813'
```

In Wireshark, use the display filters `eapol`, `eap`, and `radius`. The `eap.type` field identifies the method, and the TLS handshake inside EAP-TLS can be inspected with the `tls` filter.

#### Verification Checklist

1. Confirm that an unauthenticated device receives no access beyond EAPOL and any configured pre-authentication ACL.
2. Confirm that a valid device authenticates and lands in the expected VLAN with the expected ACL.
3. Confirm that an invalid credential or certificate is rejected and ends in the intended fallback state.
4. Test MAB devices, including startup delay after a cold boot.
5. Disconnect the RADIUS servers, confirm critical-authentication behavior, then reconnect and confirm recovery.
6. Test certificate expiry and revocation.
7. Test re-authentication timers on the real device types to confirm that communication is not interrupted.
8. Test a power outage with simultaneous restart of switches, servers, and devices.
9. Review RADIUS accounting records for session start and stop events.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Port stays unauthorized, no EAP traffic seen | Supplicant not enabled, or EAPOL blocked by an intermediate device | Enable the supplicant and capture EAPOL on the port. Some unmanaged switches and media converters do not forward `01:80:C2:00:00:03` |
| Authentication fails with a certificate error | Untrusted CA, expired certificate, wrong system time, or name mismatch | Verify the CA chain, validity dates, and time synchronization |
| RADIUS Access-Reject | Wrong identity, disabled account, policy mismatch, or unapproved MAC (MAB) | Check RADIUS server logs and policy evaluation |
| No RADIUS response | Wrong shared secret, firewall blocking UDP 1812, wrong source interface, or server down | Verify the secret, routing, and ACLs, and test with a RADIUS test tool |
| Device takes a long time to come online | Fallback to MAB after the 802.1X timeout | Reduce tx-period and retries, or use MAB-first ordering |
| Device loses connectivity at re-authentication | Re-authentication failure or server unreachable | Check server reachability, session timeout values, and critical-authentication settings |
| Wrong VLAN assigned | Missing or incorrect RADIUS VLAN attributes, or VLAN not defined on the switch | Verify the tunnel attributes and that the VLAN exists |
| Second device behind a port has no access | Single-host mode | Use multi-auth if appropriate, or remove the intermediate device |
| Devices in a daisy chain lose access | Upstream device does not forward EAPOL, or host mode too restrictive | Review device behavior, host mode, and topology |
| All ports fail at once | RADIUS outage with no critical authentication configured | Restore RADIUS and configure fail-open policy and redundancy |
| Works in lab but not in plant | Timing, certificate trust distribution, firewall rules, or latency to a remote server | Compare configuration and check network paths and timeouts |
| PTP or LLDP does not pass on an unauthorized port | Controlled port blocks them before authentication | Add pre-authentication permissions or authenticate first |

### Security Considerations

| Risk | Description | Mitigation |
| --- | --- | --- |
| **MAC spoofing under MAB** | An attacker clones an approved MAC address | Profiling, restricted VLAN and ACL, physical port protection, anomaly detection |
| **Shared-medium attack** | An attacker connects through a hub or unmanaged switch behind an authenticated device (multi-host mode) | Use single-host or multi-auth and avoid unmanaged devices |
| **Man-in-the-middle after authentication** | 802.1X does not by itself encrypt or continuously verify the session | Use MACsec where available, and re-authentication |
| **Rogue RADIUS or EAP server** | Supplicants without server certificate validation | Enforce server certificate validation and pin the CA |
| **Weak EAP methods** | EAP-MD5 or password-only methods | Use EAP-TLS where possible |
| **Shared secret exposure** | Weak or reused RADIUS secrets | Use long unique secrets, restrict RADIUS traffic to management paths, and consider RadSec (RFC 6614) |
| **Denial of service by repeated failures** | Authentication floods or lockouts | Rate-limit, use quiet periods, and monitor failed attempts |
| **Pre-authentication exposure** | Guest or open VLAN offers reachability | Keep pre-authentication access minimal and filtered |

### Design Guidelines

1. **Inventory first.** Classify devices as supplicant-capable, MAB-only, or neither before choosing a design.
2. **Choose methods by capability.** Use EAP-TLS for managed endpoints, MAB with profiling for others, and static port security for devices that support neither.
3. **Design the RADIUS path for availability.** Use redundant servers, UPS-backed infrastructure, local reachability inside the plant, and critical authentication on production ports.
4. **Select host modes deliberately.** Prefer single-host or multi-auth, and avoid multi-host on ports reachable by untrusted equipment.
5. **Tune timers for device startup.** Measure boot-to-communication time and adjust tx-period, retries, and fallback ordering.
6. **Align with zones and conduits.** Return VLAN or ACL policy that maps devices to security zones.
7. **Plan lifecycle processes.** Cover enrollment, replacement, certificate renewal, revocation, and decommissioning.
8. **Roll out in stages.** Start in a monitor or open mode where the platform supports it, review results, then enforce.
9. **Monitor.** Collect RADIUS accounting, switch syslog, and failed-authentication metrics, and alert on anomalies.
10. **Combine layers.** Use 802.1X with BPDU Guard, DHCP snooping, ARP inspection, storm control, VLAN segmentation, and physical port protections.
11. **Test failure and restart scenarios** in a lab or maintenance window, because behavior varies by vendor, model, and firmware.

**Conclusion**

IEEE 802.1X provides standards-based, credential-backed access control at the edge of a switched network. A supplicant, an authenticator, and an authentication server exchange EAP messages over EAPOL and RADIUS, and the switch port opens only after success, optionally applying a VLAN or ACL policy. In industrial networks the benefits are strongest for workstations, servers, wireless clients, and capable devices, while MAB, profiling, and port security cover devices without supplicants at lower assurance. Successful deployments depend on RADIUS availability and fail-open design, timers tuned to device startup times, certificate lifecycle management, careful host mode selection, and staged rollout with realistic failure testing. Because defaults, host modes, fallback features, and MACsec support differ across vendors and firmware versions, validate behavior on the actual hardware during commissioning.

**Related Topics**

- Extensible Authentication Protocol (EAP) methods and EAP-TLS PKI design
- RADIUS, RadSec, and AAA architecture
- MAC Authentication Bypass (MAB) and device profiling
- MACsec (IEEE 802.1AE) and MACsec Key Agreement
- Port security and MAC filtering
- Dynamic VLAN assignment and downloadable ACLs
- Network Access Control (NAC) for OT environments
- IEC 62443 zones, conduits, and network segmentation
- DHCP snooping and Dynamic ARP Inspection
- Certificate lifecycle management and industrial PKI