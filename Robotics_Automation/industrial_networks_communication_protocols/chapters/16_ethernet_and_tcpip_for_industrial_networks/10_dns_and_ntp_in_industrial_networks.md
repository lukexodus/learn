## DNS and NTP


### Overview and Motivation

Two background services quietly hold an industrial network together.

- **DNS (Domain Name System, RFC 1034 and RFC 1035)** translates human-readable names such as `historian.plant.example` into IP addresses (and back), and publishes service locations and other metadata. Applications, certificates, and configuration files can then refer to names instead of raw addresses.
- **NTP (Network Time Protocol, version 4 specified in RFC 5905)** synchronizes clocks across networked devices over UDP port 123, so that timestamps on different machines can be compared.

Why they matter in industrial networks:

- **Name-based integration**: OPC UA endpoint URLs, MQTT broker addresses, historian and database connections, cloud IIoT endpoints, firmware update servers, and Active Directory all depend on DNS.
- **Certificates and authentication**: TLS and OPC UA certificate checks depend on both correct names (DNS) and correct clocks (NTP). Kerberos in Windows domains tolerates only small clock skew (5 minutes by default).
- **Event correlation and forensics**: A sequence of events across PLCs, HMIs, historians, firewalls, and a SIEM is only meaningful if timestamps agree. Alarm and event records, audit logs, and batch records rely on trustworthy time.
- **Resilience**: A DNS outage or a wrong clock rarely stops a running control loop, but it can break restarts, reconnections, engineering access, remote support, and security monitoring in ways that are slow to diagnose.
- **Security**: Both protocols are unauthenticated by default and are common targets for spoofing, amplification, and manipulation.

**Key Points**

- Deterministic control traffic (cyclic I/O between controllers and field devices, whether on Layer 2 real-time Ethernet or on fixed-address IP connections) normally does not use DNS at runtime. DNS and NTP serve the supervisory, engineering, IT/OT integration, and security layers, and a subset of field devices.
- For high-precision synchronization (microsecond to nanosecond), plants use IEEE 1588 PTP, IRIG-B, or PPS instead of NTP. NTP typically serves millisecond-class needs such as logs, alarms, and historian timestamps.
- Behavior and defaults vary between vendors and firmware. Verify each device's DNS client and time synchronization capabilities against its documentation.

### DNS Fundamentals

#### Namespace and Terminology

DNS is a hierarchical, distributed database. A **fully qualified domain name (FQDN)** is read right to left from the root.

| Term | Meaning |
| --- | --- |
| Label | One component of a name, at most 63 bytes (`plc-a-01`) |
| FQDN | Complete name ending at the root, at most 253 characters in text form (`plc-a-01.plant.example.`) |
| Zone | An administratively delegated portion of the namespace, described by a zone file |
| Authoritative server | Holds the zone data and answers with the AA (authoritative answer) flag |
| Recursive resolver | Performs the lookups on behalf of clients and caches the answers |
| Stub resolver | The minimal client in an operating system or device that asks a recursive resolver |
| Forwarder | A resolver configured to hand queries to another resolver instead of resolving them itself |
| TTL (time to live) | How long, in seconds, a cached record may be reused |

Hostnames conventionally use letters, digits, and hyphens only (RFC 952 and RFC 1123). Underscores are used in service labels such as `_opcua-tcp._tcp`, but many stacks reject underscores in hostnames, so avoid them in device names.

#### Resolution Process

```mermaid
sequenceDiagram
    participant C as Stub resolver on HMI
    participant R as Recursive resolver
    participant Root as Root server
    participant TLD as Server for the example top level
    participant A as Authoritative server for plant.example
    C->>R: Query A record for historian.plant.example, recursion desired
    Note over R: Cache miss
    R->>Root: Query historian.plant.example
    Root->>R: Referral to the example name servers
    R->>TLD: Query historian.plant.example
    TLD->>R: Referral to the plant.example name servers
    R->>A: Query historian.plant.example
    A->>R: Answer 10.10.90.20, TTL 3600, authoritative
    R->>C: Answer 10.10.90.20, recursion available
    Note over R: Answer cached for TTL seconds
```

In a plant, most names live in an internal zone served by the site's own authoritative or recursive servers, so a typical lookup is a single query to the local resolver. Names outside the plant are resolved only through a controlled forwarder.

The stub resolver on the client typically follows this order: the local hosts file, the local cache, then the configured DNS servers in order, trying the next server on timeout. On Linux systems using glibc, the default is a 5-second timeout and 2 attempts per server, so a dead first resolver can delay every name lookup by seconds [Inference: exact defaults depend on the resolver library and distribution].

#### Message Format

DNS messages share one format for queries and responses: a 12-byte header followed by the question, answer, authority, and additional sections.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 255" width="680" height="255" font-family="monospace" font-size="12">
<rect width="680" height="255" fill="#ffffff" />
<text x="340" y="20" text-anchor="middle" font-weight="bold" fill="#111111">DNS Message Header, 12 bytes (svg_diagram)</text>
<text x="20" y="36" fill="#555555" font-size="11">bit 0</text>
<text x="660" y="36" text-anchor="end" fill="#555555" font-size="11">bit 31</text>
<rect x="20" y="42" width="320" height="32" fill="#dbeafe" stroke="#1e3a8a" />
<text x="180" y="63" text-anchor="middle" fill="#111111">ID (16)</text>
<rect x="340" y="42" width="320" height="32" fill="#dcfce7" stroke="#14532d" />
<text x="500" y="63" text-anchor="middle" fill="#111111">Flags (16)</text>
<rect x="20" y="74" width="320" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="180" y="95" text-anchor="middle" fill="#111111">QDCOUNT (16)</text>
<rect x="340" y="74" width="320" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="500" y="95" text-anchor="middle" fill="#111111">ANCOUNT (16)</text>
<rect x="20" y="106" width="320" height="32" fill="#fae8ff" stroke="#581c87" />
<text x="180" y="127" text-anchor="middle" fill="#111111">NSCOUNT (16)</text>
<rect x="340" y="106" width="320" height="32" fill="#fae8ff" stroke="#581c87" />
<text x="500" y="127" text-anchor="middle" fill="#111111">ARCOUNT (16)</text>
<text x="20" y="165" fill="#111111">Flags field detail (16 bits):</text>
<rect x="20" y="172" width="40" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="40" y="192" text-anchor="middle" fill="#111111" font-size="11">QR</text>
<rect x="60" y="172" width="160" height="30" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="140" y="192" text-anchor="middle" fill="#111111" font-size="11">Opcode (4)</text>
<rect x="220" y="172" width="40" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="240" y="192" text-anchor="middle" fill="#111111" font-size="11">AA</text>
<rect x="260" y="172" width="40" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="280" y="192" text-anchor="middle" fill="#111111" font-size="11">TC</text>
<rect x="300" y="172" width="40" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="320" y="192" text-anchor="middle" fill="#111111" font-size="11">RD</text>
<rect x="340" y="172" width="40" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="360" y="192" text-anchor="middle" fill="#111111" font-size="11">RA</text>
<rect x="380" y="172" width="120" height="30" fill="#f1f5f9" stroke="#334155" />
<text x="440" y="192" text-anchor="middle" fill="#111111" font-size="11">Z (3)</text>
<rect x="500" y="172" width="160" height="30" fill="#fee2e2" stroke="#7f1d1d" />
<text x="580" y="192" text-anchor="middle" fill="#111111" font-size="11">RCODE (4)</text>
<text x="340" y="232" text-anchor="middle" fill="#333333">6 fields x 2 bytes = 12 bytes, then question, answer, authority, additional sections</text>
</svg>

| Flag / field | Meaning |
| --- | --- |
| QR | 0 = query, 1 = response |
| Opcode | 0 = standard query |
| AA | Authoritative answer |
| TC | Truncated (response did not fit, retry over TCP) |
| RD / RA | Recursion desired (set by client) / recursion available (set by server) |
| RCODE | 0 NOERROR, 1 FORMERR, 2 SERVFAIL, 3 NXDOMAIN (name does not exist), 4 NOTIMP, 5 REFUSED |

Transport: UDP port 53 for most queries, TCP port 53 for large responses, zone transfers, and when UDP is truncated (RFC 7766 requires servers to support TCP). EDNS(0) (RFC 6891) lets clients advertise larger UDP payloads, commonly around 1232 to 4096 bytes. DNS over TLS (port 853, RFC 7858) and DNS over HTTPS (port 443, RFC 8484) encrypt queries and are mainly used between clients and resolvers on IT networks.

**Example**: building a DNS query and decoding flags in Python

```python
import struct

def build_query(name, qtype=1, ident=0x1A2B):
    header = struct.pack(">HHHHHH", ident, 0x0100, 1, 0, 0, 0)   # RD set, one question
    qname = b"".join(bytes([len(label)]) + label.encode() for label in name.split(".")) + b"\x00"
    return header + qname + struct.pack(">HH", qtype, 1)          # QTYPE, QCLASS=IN

def decode_flags(flags):
    return {"qr": flags >> 15, "opcode": (flags >> 11) & 0xF, "aa": (flags >> 10) & 1,
            "tc": (flags >> 9) & 1, "rd": (flags >> 8) & 1, "ra": (flags >> 7) & 1,
            "rcode": flags & 0xF}

q = build_query("plc-a-01.plant.example")
print(len(q), "bytes")
print(q.hex(" "))
print(decode_flags(0x8180))
```

**Output**

```text
40 bytes
1a 2b 01 00 00 01 00 00 00 00 00 00 08 70 6c 63 2d 61 2d 30 31 05 70 6c 61 6e 74 07 65 78 61 6d 70 6c 65 00 00 01 00 01
{'qr': 1, 'opcode': 0, 'aa': 0, 'tc': 0, 'rd': 1, 'ra': 1, 'rcode': 0}
```

The name is encoded as length-prefixed labels (`08 plc-a-01`, `05 plant`, `07 example`) terminated by a zero byte. Flags `0x8180` represent a normal recursive response with RD and RA set and no error.

#### Resource Record Types

| Type | Purpose | Industrial example |
| --- | --- | --- |
| A | Name to IPv4 address | `plc-a-01.plant.example. A 10.10.1.20` |
| AAAA | Name to IPv6 address | `scada.plant.example. AAAA 2001:db8:acad:3::10` |
| CNAME | Alias to another name | `opcua.plant.example. CNAME scada.plant.example.` |
| NS | Delegates a zone to name servers | `plant.example. NS ns1.plant.example.` |
| SOA | Zone parameters: serial, refresh, retry, expire, negative TTL | One per zone |
| PTR | Address to name (reverse lookup) | `20.90.10.10.in-addr.arpa. PTR historian.plant.example.` |
| SRV | Service location with port, priority, weight | `_opcua-tcp._tcp SRV 0 0 4840 scada.plant.example.` |
| TXT | Free-form text, used for metadata and verification | Ownership or policy notes |
| MX | Mail exchanger | Alarm mail relays |

Reverse zones use `in-addr.arpa` with the octets reversed (for `10.10.90.20`, the name `20.90.10.10.in-addr.arpa`), and IPv6 uses `ip6.arpa` with the address written as reversed nibbles.

#### Caching, TTL, and Negative Caching

Every answer carries a TTL, and resolvers reuse it without asking again until the TTL expires.

- **Long TTL** (for example 3600 s or more): lower query load and resilience to short server outages, but slow propagation of changes.
- **Short TTL** (for example 30 to 300 s): faster failover between redundant servers, but more load and more dependence on the DNS servers being available.
- A changed record can remain visible in caches for up to roughly the old TTL, and longer if an intermediate cache restarts the TTL countdown [Inference: depends on the resolver chain].
- **Negative caching** (RFC 2308): an NXDOMAIN answer is also cached, for the SOA record's negative TTL field.

**Example**: commissioning trap. An engineer queries `plc-b-07.plant.example` before its record exists, receives NXDOMAIN, and the resolver caches it for the SOA negative TTL of 300 s. Adding the record afterwards does not help that resolver for up to 5 minutes. Flushing the resolver cache, or querying the authoritative server directly, confirms whether the record itself is correct.

#### Zone File Example

```text
$TTL 3600
$ORIGIN plant.example.
@         IN SOA  ns1.plant.example. hostmaster.plant.example. (
                  2026093001 ; serial (YYYYMMDDnn)
                  7200       ; refresh
                  900        ; retry
                  1209600    ; expire
                  300 )      ; negative caching TTL
          IN NS   ns1.plant.example.
          IN NS   ns2.plant.example.
ns1       IN A    10.10.90.53
ns2       IN A    10.10.91.53
ntp1      IN A    10.10.90.123
ntp2      IN A    10.10.91.123
historian IN A    10.10.90.20
scada     IN A    10.10.3.10
scada     IN AAAA 2001:db8:acad:3::10
plc-a-01  IN A    10.10.1.20
opcua     IN CNAME scada.plant.example.
_opcua-tcp._tcp IN SRV 0 0 4840 scada.plant.example.
```

Matching reverse zone:

```text
$TTL 3600
$ORIGIN 90.10.10.in-addr.arpa.
@   IN SOA  ns1.plant.example. hostmaster.plant.example. ( 2026093001 7200 900 1209600 300 )
    IN NS   ns1.plant.example.
20  IN PTR  historian.plant.example.
53  IN PTR  ns1.plant.example.
123 IN PTR  ntp1.plant.example.
```

Remember to increment the serial number on every change, since secondary servers only transfer a zone when the serial is higher.

### Name Resolution Beyond Unicast DNS

| Mechanism | Description | Industrial notes |
| --- | --- | --- |
| **hosts file** | Static local mapping (`/etc/hosts`, `C:\Windows\System32\drivers\etc\hosts`) | Useful for isolated cells and as a fallback for critical names; hard to maintain at scale |
| **mDNS** (RFC 6762) | Multicast DNS on the local link (UDP 5353, `224.0.0.251` and `ff02::fb`), names under `.local` | Used by discovery tools and some IIoT devices; link-local only |
| **DNS-SD** (RFC 6763) | Service discovery using PTR, SRV, and TXT records, over unicast DNS or mDNS | OPC UA discovery uses `_opcua-tcp._tcp` in some configurations [Unverified: check the product's discovery support] |
| **LLMNR** (RFC 4795) and **NetBIOS name service** (UDP 137) | Legacy Windows link-local name resolution | Poisoning risk (a rogue host answers for any name); disable on OT hosts where not required |
| **Vendor discovery** (for example PROFINET DCP, a Layer 2 identify and configure protocol) | Finds devices by MAC and device name without IP | Not DNS, Layer 2 only, does not cross routers |

Avoid using `.local` for a unicast internal zone, because it collides with mDNS (RFC 6762). Use a subdomain of a domain you own (for example `ot.example.com`) or a name reserved for special use (RFC 6761 defines `.test`, `.example`, `.invalid`; ICANN has also reserved `.internal` for private use [Unverified: confirm current status]).

### DNS in Industrial Architecture

#### Where DNS Is Used

- **OPC UA**: endpoint URLs (`opc.tcp://scada.plant.example:4840`) contain a host name. Clients commonly validate that the host name matches a DNS entry (or IP entry) in the server certificate's Subject Alternative Name, so a certificate issued for one name fails when accessed by another name or a bare IP address.
- **MQTT and cloud IIoT**: gateways connect to broker or cloud endpoints by name. Many cloud endpoints resolve to changing addresses, so name resolution must work through the DMZ.
- **Windows domains**: Active Directory locates domain controllers through SRV records (`_ldap._tcp`, `_kerberos._tcp`), so a working DNS is a prerequisite for domain logins on SCADA and engineering servers.
- **Databases, historians, licensing, patch, and backup servers**: connection strings usually contain names.
- **Time, log, and monitoring services**: NTP server names, syslog collectors, and SNMP managers.
- **Field devices**: Many PLCs, drives, and I/O modules have no DNS client at all. Others use DNS only for specific functions (e-mail alerts, NTP, cloud connectors, MQTT). Some accept only IP addresses in some fields, and some cache resolved addresses without honoring TTL [Unverified: varies by vendor].

#### Recommended Architecture

```mermaid
flowchart TD
    ENT["Enterprise DNS: recursive resolvers, Internet access"] --> DMZ["Industrial DMZ: caching forwarder with logging and response policy zones"]
    DMZ --> L3["Level 3 site operations: OT primary and secondary DNS for plant.example"]
    L3 --> L2["Level 2 supervisory: HMI, SCADA, engineering stations query OT resolvers"]
    L3 --> GW["Edge and IIoT gateways: query OT resolver, external names via DMZ forwarder"]
    L2 --> L1["Level 1 and 0: mostly static IP, few DNS clients"]
```

Design guidance:

- **Local authoritative and recursive service** inside the plant (at Level 3), a primary and at least one secondary on separate hardware and, where possible, separate power and network paths, so the site keeps resolving internal names if the WAN or enterprise is down.
- **Restrict recursion**: only internal clients may use the resolvers (`allow-recursion` style ACLs). Open recursive resolvers can be abused for amplification.
- **Controlled egress**: lower levels must not send DNS directly to the Internet. OT resolvers forward external names only to the DMZ forwarder, and firewalls block all other outbound UDP/TCP 53 (and DNS over TLS/HTTPS to arbitrary hosts) from OT zones.
- **Split-horizon** where required: internal names are answered only internally, and public zones do not list OT hosts.
- **Deliver resolver addresses through DHCP** (option 6 for DNS servers, option 15 for the domain name, option 119 for search domains) or static configuration, and configure at least two resolvers per client.
- **Use names in application configuration** wherever the device supports it, so a server replacement or renumbering means editing one DNS record, but keep IP addresses for the most critical low-level links that must work with DNS down.
- **Search domains** (suffix lists) let users type short names, but every suffix multiplies failed lookups and can produce unexpected matches. Keep the list short.
- **Dual-stack behavior**: clients typically request both A and AAAA records. A slow or misbehaving server for AAAA queries can delay connections even to IPv4-only devices.

#### Failure Modes

| Failure | Effect | Mitigation |
| --- | --- | --- |
| Both resolvers unreachable | New name-based connections fail; existing connections and cached names continue until TTL expiry | Redundant resolvers, local caching, IP fallback for critical links |
| Resolver timeout on the first server | Each lookup stalls for seconds before trying the second | Order resolvers by health, reduce client timeouts, use anycast or a VRRP-style virtual resolver address |
| Stale record after server replacement | Clients keep connecting to the old address until TTL expires | Plan TTL reductions before planned changes |
| NXDOMAIN cached for a not-yet-created name | New device unreachable by name for the negative TTL | Create records before use, flush caches |
| Wrong or unreachable secondary zone data | Inconsistent answers between servers | Monitor SOA serial equality, restrict and log zone transfers |
| Time skew on the resolver | DNSSEC signatures appear expired or not yet valid, TLS to DoT/DoH forwarders fails | Synchronize resolver clocks with NTP |
| Cold boot ordering | Hosts start before DNS or DHCP is up and fail permanently | Retry logic, staged start-up ordering, IP-based fallback |

### DNS Security

| Threat | Description | Mitigation |
| --- | --- | --- |
| **Cache poisoning** | Forged responses inserted into a resolver cache (the Kaminsky-style attacks) | Source port and query ID randomization (default in modern software), DNSSEC validation on recursive resolvers, patched software |
| **Spoofed local resolution** | LLMNR, NetBIOS, and mDNS poisoning on the local link | Disable LLMNR and NetBIOS name service, restrict multicast name resolution |
| **DNS hijacking** | Client pointed at a rogue resolver, by rogue DHCP or malware | DHCP snooping, firewall rules that force use of approved resolvers |
| **Amplification and reflection** | Open resolvers or authoritative servers abused in DDoS | Restrict recursion, response rate limiting (RRL), drop spoofed sources (ingress filtering) |
| **Tunneling and exfiltration** | Data smuggled in query names or TXT records | Egress restriction, query logging, anomaly detection on query length and rate |
| **Zone transfer leakage** | Anyone can download the whole zone and map the plant | Restrict transfers to secondaries, authenticate with TSIG keys |
| **Dangling records** | Old CNAMEs pointing to decommissioned hosts can be taken over | Record hygiene, periodic zone audits |
| **DNS rebinding** | A name is switched to an internal address to reach internal web interfaces from a browser | Validate Host headers on device web interfaces, DNS response filtering for private addresses on external resolvers |

**DNSSEC** (RFC 4033 to RFC 4035) adds digital signatures to DNS data so validating resolvers can detect forged answers. It protects integrity, not confidentiality, and its signatures have validity periods, so correct time on validating resolvers is required. Internal-only OT zones often run without DNSSEC, relying on network segmentation, while the recursive resolvers that talk to the Internet do validate.

**Response Policy Zones (RPZ)** let a resolver rewrite or block answers for known-bad domains, which is a cheap detective and preventive control at the DMZ forwarder. DNS query logs are also a valuable detection source: unexpected external names requested from OT hosts are a strong indicator of compromise or misconfiguration.

### DNS Configuration Examples

Syntax and defaults vary by software and version.

**BIND 9 (authoritative primary and restricted recursion)**

```text
options {
    directory "/var/cache/bind";
    recursion yes;
    allow-recursion { 10.10.0.0/16; 127.0.0.1; };
    allow-query     { 10.10.0.0/16; 127.0.0.1; };
    allow-transfer  { 10.10.91.53; };          // secondary only, prefer a TSIG key
    forwarders      { 10.10.35.53; };          // DMZ forwarder
    forward only;
    dnssec-validation auto;
    rate-limit { responses-per-second 10; };
};

zone "plant.example" {
    type primary;                               // "master" in older BIND versions
    file "plant.example.zone";
    also-notify { 10.10.91.53; };
};

zone "90.10.10.in-addr.arpa" {
    type primary;
    file "90.10.10.in-addr.arpa.zone";
    also-notify { 10.10.91.53; };
};
```

**Unbound (small site resolver with local data and a single forwarder)**

```text
server:
    interface: 10.10.90.53
    access-control: 10.10.0.0/16 allow
    access-control: 0.0.0.0/0 refuse
    hide-identity: yes
    hide-version: yes
    local-zone: "plant.example." static
    local-data: "plc-a-01.plant.example. IN A 10.10.1.20"
    local-data: "historian.plant.example. IN A 10.10.90.20"
    local-data-ptr: "10.10.1.20 plc-a-01.plant.example."

forward-zone:
    name: "."
    forward-addr: 10.10.35.53
```

**Client-side commands**

```bash
# Linux and macOS
dig historian.plant.example @10.10.90.53          # full response with flags and TTL
dig +short historian.plant.example
dig -x 10.10.90.20                                 # reverse lookup
dig +trace historian.plant.example                 # follow delegations from the root
dig plant.example SOA @10.10.90.53                 # check serial on each server
resolvectl query historian.plant.example           # systemd-resolved
getent hosts plc-a-01.plant.example                # what applications actually see (uses hosts file and NSS)

# Windows
nslookup historian.plant.example 10.10.90.53
Resolve-DnsName historian.plant.example -Server 10.10.90.53
ipconfig /displaydns
ipconfig /flushdns
```

**Output** (illustrative)

```text
$ dig +noall +answer historian.plant.example @10.10.90.53
historian.plant.example. 3600 IN A 10.10.90.20
```

Wireshark display filters: `dns`, `dns.flags.rcode != 0` (errors), `dns.flags.response == 0` (queries), `dns.qry.name contains "plant"`, `dns.flags.truncated == 1` (truncated responses).

### DNS Troubleshooting

| Symptom | Likely cause | Checks |
| --- | --- | --- |
| Name fails, IP works | DNS server unreachable, wrong search domain, missing record | `dig` against each resolver, verify client resolver settings, firewall UDP/TCP 53 |
| Works on one host but not another | Different resolvers, stale cache, hosts file override | `getent hosts`, compare `resolvectl status`, check hosts file |
| Slow connections or long pauses | First resolver dead, AAAA queries timing out, long search list | Packet capture of queries and timeouts, reorder or fix resolvers |
| Intermittent wrong answers | Secondaries out of sync, split-brain, multiple resolvers with different data | Compare SOA serial on all servers |
| SERVFAIL | Upstream failure, DNSSEC validation failure (often wrong clock), lame delegation | Query with `+cd` to test validation, check time on the resolver |
| NXDOMAIN for a name that should exist | Record missing, typo, negative cache, wrong zone | Query the authoritative server directly, flush caches |
| OPC UA "host name mismatch" or certificate error | Client connects by a name or IP not listed in the certificate | Compare endpoint URL host with certificate SAN entries |
| Large responses fail | UDP truncation with TCP 53 blocked, EDNS size mismatch, fragmentation | Allow TCP 53, check `dns.flags.truncated` |

### NTP Fundamentals

#### Why Time Synchronization Matters

Every device has a clock driven by a quartz oscillator, and no oscillator is perfect. With a frequency error of $\epsilon$ (in parts per million, ppm), the accumulated drift after $t$ seconds is:

$$\text{drift} = \epsilon \times 10^{-6} \times t$$

**Example**: a device with a 50 ppm oscillator error drifts $50 \times 10^{-6} \times 86400 \approx 4.3$ seconds per day. A 10 ppm oscillator drifts about $0.86$ seconds per day. Left unsynchronized for a month, typical embedded clocks end up seconds to minutes apart. Real-time clock chips in PLCs and HMIs also lose accuracy with temperature.

Why it matters operationally:

- **Sequence of events (SOE) and alarm analysis**: reconstructing which event came first across controllers and servers.
- **Historian and batch records**: consistent timestamps, especially for regulated production where data integrity rules apply.
- **Security and audit**: log correlation in a SIEM, forensic timelines, and audit-record timestamps (IEC 62443-3-3 SR 2.11 addresses timestamps and, in its enhancements, internal time synchronization).
- **Authentication and certificates**: Kerberos rejects tickets when clock skew exceeds the tolerance (5 minutes by default in Active Directory). TLS and OPC UA certificates have validity periods, so a clock that is years off (for example a device whose battery-backed clock reset to 1970) can make every certificate look invalid or not yet valid.
- **Distributed applications**: scheduled jobs, data acquisition alignment, redundancy protocols with lease timers, DNSSEC signature validity.

#### Accuracy Classes

| Method | Typical accuracy | Typical use |
| --- | --- | --- |
| NTP over a LAN | Sub-millisecond to a few milliseconds, depending on network jitter and asymmetry [Inference: environment dependent] | Servers, HMIs, historians, logs, alarms |
| SNTP client (simplified NTP without filtering) | Milliseconds to tens of milliseconds | Simple embedded devices |
| NTP over WAN or Internet | Tens of milliseconds | Enterprise systems |
| IEEE 1588 PTP with hardware timestamping | Sub-microsecond, down to nanoseconds with suitable hardware | Motion control, protection and sampled values, TSN |
| IRIG-B | Microseconds | Substation and test equipment |
| GNSS with PPS | Tens to hundreds of nanoseconds at the receiver | Grandmaster and stratum 1 time sources |

**Key Points**

- Match the technology to the requirement. Alarm and event timestamps at 1 ms class are commonly served by NTP from a local time server, while coordinating axes or sampled values across devices requires PTP or a hardware time distribution system.
- Some industrial protocols also carry their own clock synchronization commands (for example the IEC 60870-5-104 clock synchronization command, DNP3 time synchronization, CIP Sync based on IEEE 1588) [Unverified: confirm support in each product]. Avoid running several uncoordinated synchronization mechanisms into the same device.

#### Stratum Hierarchy

NTP arranges time sources in **strata**, which measure distance from a reference clock.

| Stratum | Meaning |
| --- | --- |
| 0 | Reference clock (GNSS receiver, atomic clock, radio clock); not on the network itself |
| 1 | Server directly connected to a stratum 0 device (for example a GNSS-disciplined time server) |
| 2 | Synchronized from stratum 1 servers over the network |
| 3 to 15 | Each further hop |
| 16 | Unsynchronized (invalid) |

Stratum indicates distance, not quality. A well-run stratum 2 server can be better than a badly configured stratum 1 server. Every hop adds some error.

```mermaid
flowchart TD
    GNSS["GNSS constellation via antenna and PPS"] --> S1A["Stratum 1 time server A, Level 3"]
    GNSS --> S1B["Stratum 1 time server B, Level 3"]
    S1A <--> S1B
    S1A --> S2["Stratum 2 servers or managed switches, Level 2 and cells"]
    S1B --> S2
    S2 --> CL["HMI, historian, controllers, gateways as NTP clients"]
    S1A --> DMZ["DMZ relay for enterprise clients"]
    S1B --> DMZ
```

#### Packet Format

An NTP packet is 48 bytes (without optional extension fields or authentication).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 385" width="680" height="385" font-family="monospace" font-size="12">
<rect width="680" height="385" fill="#ffffff" />
<text x="340" y="20" text-anchor="middle" font-weight="bold" fill="#111111">NTP Packet, 48 bytes (svg_diagram)</text>
<text x="20" y="36" fill="#555555" font-size="11">bit 0</text>
<text x="660" y="36" text-anchor="end" fill="#555555" font-size="11">bit 31</text>
<rect x="20" y="42" width="40" height="30" fill="#dbeafe" stroke="#1e3a8a" />
<text x="40" y="61" text-anchor="middle" fill="#111111" font-size="11">LI</text>
<rect x="60" y="42" width="60" height="30" fill="#dcfce7" stroke="#14532d" />
<text x="90" y="61" text-anchor="middle" fill="#111111" font-size="11">VN</text>
<rect x="120" y="42" width="60" height="30" fill="#fef9c3" stroke="#713f12" />
<text x="150" y="61" text-anchor="middle" fill="#111111" font-size="11">Mode</text>
<rect x="180" y="42" width="160" height="30" fill="#fae8ff" stroke="#581c87" />
<text x="260" y="61" text-anchor="middle" fill="#111111">Stratum (8)</text>
<rect x="340" y="42" width="160" height="30" fill="#ffedd5" stroke="#7c2d12" />
<text x="420" y="61" text-anchor="middle" fill="#111111">Poll (8)</text>
<rect x="500" y="42" width="160" height="30" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="580" y="61" text-anchor="middle" fill="#111111">Precision (8)</text>
<rect x="20" y="72" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="91" text-anchor="middle" fill="#111111">Root Delay (32)</text>
<rect x="20" y="100" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="119" text-anchor="middle" fill="#111111">Root Dispersion (32)</text>
<rect x="20" y="128" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="147" text-anchor="middle" fill="#111111">Reference ID (32)</text>
<rect x="20" y="156" width="640" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="340" y="183" text-anchor="middle" fill="#111111">Reference Timestamp (64)</text>
<rect x="20" y="200" width="640" height="44" fill="#fee2e2" stroke="#7f1d1d" />
<text x="340" y="227" text-anchor="middle" fill="#111111">Origin Timestamp (64), client transmit time T1 echoed</text>
<rect x="20" y="244" width="640" height="44" fill="#fee2e2" stroke="#7f1d1d" />
<text x="340" y="271" text-anchor="middle" fill="#111111">Receive Timestamp (64), server receive time T2</text>
<rect x="20" y="288" width="640" height="44" fill="#fee2e2" stroke="#7f1d1d" />
<text x="340" y="315" text-anchor="middle" fill="#111111">Transmit Timestamp (64), server transmit time T3</text>
<text x="340" y="362" text-anchor="middle" fill="#333333">4 + 4 + 4 + 4 + 8 + 8 + 8 + 8 = 48 bytes</text>
</svg>

| Field | Meaning |
| --- | --- |
| LI | Leap indicator: warns of an upcoming leap second or an unsynchronized clock |
| VN | Version number (4) |
| Mode | 1 symmetric active, 2 symmetric passive, 3 client, 4 server, 5 broadcast, 6 control, 7 private |
| Stratum | Distance from the reference clock |
| Poll | Log2 of the poll interval in seconds |
| Precision | Log2 of the clock precision in seconds |
| Root Delay / Root Dispersion | Total round-trip delay and maximum error to the reference clock |
| Reference ID | Identifies the reference source (a code such as `GPS` or `PPS` for stratum 1, or an address or hash of the upstream server for higher strata) |
| Timestamps | 64-bit values: 32 bits of seconds since 1 January 1900 and 32 bits of fraction ($2^{-32}$ s, about 233 ps resolution) |

The 32-bit seconds field wraps around at 06:28:16 UTC on 7 February 2036 (the end of NTP era 0). Implementations handle this using additional context (era disambiguation), but very old or minimal embedded implementations may misbehave [Unverified: check device firmware, especially in long-lifecycle equipment]. To convert an NTP timestamp to Unix time, subtract 2,208,988,800 seconds (the number of seconds between 1900 and 1970).

#### Offset and Delay Calculation

A client exchange produces four timestamps:

- $T_1$: client transmit time (client clock)
- $T_2$: server receive time (server clock)
- $T_3$: server transmit time (server clock)
- $T_4$: client receive time (client clock)

```mermaid
sequenceDiagram
    participant C as Client
    participant S as NTP server
    Note over C: T1 is the client transmit time
    C->>S: NTP request, mode 3, transmit timestamp T1
    Note over S: T2 is the server receive time
    Note over S: T3 is the server transmit time
    S->>C: NTP response, mode 4, carries T1, T2, T3
    Note over C: T4 is the client receive time
```

The clock offset $\theta$ (how far the server's clock is ahead of the client's) and round-trip delay $\delta$ are:

$$\theta = \frac{(T_2 - T_1) + (T_3 - T_4)}{2}$$



$$\delta = (T_4 - T_1) - (T_3 - T_2)$$

These formulas assume the network path delay is the same in both directions. If forward delay $d_f$ and return delay $d_r$ differ, the offset estimate is wrong by:

$$\epsilon = \frac{d_f - d_r}{2}$$

Asymmetric paths (for example a queue in one direction, different routes for each direction, or a half-duplex or wireless hop) are the fundamental limit of NTP accuracy, and the reason PTP uses hardware timestamping and transparent clocks that account for residence time.

**Example**: T1 = 10.000 s, T2 = 10.105 s, T3 = 10.106 s, T4 = 10.011 s

- $\theta = \frac{(10.105 - 10.000) + (10.106 - 10.011)}{2} = \frac{0.105 + 0.095}{2} = 0.100$ s
- $\delta = (10.011 - 10.000) - (10.106 - 10.105) = 0.011 - 0.001 = 0.010$ s
- The client clock is 100 ms behind the server, the network round trip took 10 ms, and the offset uncertainty from path asymmetry is bounded by $\delta / 2 = 5$ ms.
- If the actual forward delay were 8 ms and the return delay 2 ms, the computed offset would be off by $\frac{8 - 2}{2} = 3$ ms.

```python
import socket
import struct
import time

NTP_UNIX_DELTA = 2208988800        # seconds between 1900-01-01 and 1970-01-01

def offset_delay(t1, t2, t3, t4):
    theta = ((t2 - t1) + (t3 - t4)) / 2
    delta = (t4 - t1) - (t3 - t2)
    return theta, delta

theta, delta = offset_delay(10.000, 10.105, 10.106, 10.011)
print(f"offset = {theta:+.3f} s, delay = {delta:.3f} s")

def ntp_to_unix(sec, frac):
    return sec - NTP_UNIX_DELTA + frac / 2**32

def sntp_query(server, timeout=2.0):
    """Diagnostic SNTP query. Unauthenticated: do not use the result to set a clock."""
    family, socktype, proto, _, addr = socket.getaddrinfo(server, 123, type=socket.SOCK_DGRAM)[0]
    request = bytearray(48)
    request[0] = (4 << 3) | 3                       # LI = 0, VN = 4, Mode = 3 (client)
    with socket.socket(family, socktype, proto) as s:
        s.settimeout(timeout)
        t1 = time.time()
        s.sendto(bytes(request), addr)
        data, _ = s.recvfrom(512)
        t4 = time.time()
    f = struct.unpack(">BBbb11I", data[:48])
    t2 = ntp_to_unix(f[11], f[12])                  # receive timestamp
    t3 = ntp_to_unix(f[13], f[14])                  # transmit timestamp
    theta, delta = offset_delay(t1, t2, t3, t4)
    return f[1], theta, delta                       # stratum, offset, delay
```

**Output** (the first two lines of code, which use fixed timestamps)

```text
offset = +0.100 s, delay = 0.010 s
```

#### Clock Discipline

An NTP client does not simply copy the received time. It runs a discipline algorithm.

1. **Filtering**: for each server, keeps recent samples and prefers those with the lowest delay.
2. **Selection**: compares several servers and discards **falsetickers** (sources whose offset intervals do not agree with the majority, based on an intersection algorithm related to Marzullo's).
3. **Clustering and combining**: weights the surviving servers by quality.
4. **Adjustment**: small offsets are corrected by **slewing** (temporarily running the clock slightly faster or slower, so time never jumps backward), and large offsets by **stepping** (an immediate jump). The `ntpd` default step threshold is 128 ms, with a panic threshold of 1000 s beyond which the daemon exits unless configured otherwise. chrony uses the `makestep` directive.
5. **Frequency correction**: learns the oscillator's frequency error and stores it (the drift file), so the clock stays close between updates and after restarts.

Polling: the interval is $2^{\text{poll}}$ seconds. Common defaults range from 64 s (`minpoll 6`) to 1024 s (`maxpoll 10`), and the client lengthens the interval when the clock is stable. The `iburst` option sends a quick burst of packets at start-up to synchronize faster.

**Key Points**

- **Use at least four upstream sources** for robust operation (RFC 8633, the NTP best current practices document). With only one source, a fault goes undetected. With two, the client cannot determine which is right. Three can outvote one falseticker, and four or more tolerate a failed server while still outvoting one bad one.
- **Stepping the time of a running control system** can disturb applications that assume monotonic time (timers, schedulers, historians, alarm timestamps). Prefer slewing during operation, allow steps only at start-up or in controlled maintenance windows, and set sane limits.
- **Orphan or local-reference mode** (ntpd `tos orphan`, chrony `local stratum`) lets a group of servers keep a common time among themselves when all upstream references are lost. This keeps the plant consistent, even if the absolute time drifts.

#### Operation Modes

| Mode | Description | Industrial notes |
| --- | --- | --- |
| Client/server (unicast) | Client polls one or more servers | Default and most predictable; recommended |
| Symmetric active/passive | Peers exchange time and synchronize each other | Used between redundant time servers |
| Broadcast/multicast | Server periodically sends time to `224.0.1.1` (IPv4) or `ff0x::101` (IPv6) | Lower packet count, but weaker accuracy and security without authentication; requires multicast handling in switches |
| Control (mode 6) / private (mode 7) | Management queries | Restrict strictly; legacy mode 7 has been abused for amplification |

NTP also runs over IPv6 with the same port (UDP 123).

#### NTP Traffic Load

NTP load is very small.

**Example**: 1000 clients polling every 64 s

- Request rate: $1000 / 64 \approx 15.6$ packets per second.
- Frame size: $14 + 20 + 8 + 48 + 4 = 94$ bytes, or 114 bytes with preamble and inter-frame gap.
- Bandwidth: $15.6 \times 114 \times 8 \approx 14.2$ kbit/s in each direction, negligible on any plant network.

The design concern is therefore accuracy, redundancy, and security, not bandwidth.

### NTP and PTP Compared

Precision Time Protocol (IEEE 1588) synchronizes clocks in the sub-microsecond range using hardware timestamping in network interfaces and switches.

| Aspect | NTP | PTP (IEEE 1588) |
| --- | --- | --- |
| Typical accuracy | Milliseconds | Sub-microsecond to nanoseconds with hardware support |
| Timestamping | Software, at the application or driver | Hardware, at the MAC/PHY |
| Network support | None required | Best with boundary clocks or transparent clocks in switches |
| Transport | UDP 123, IP | Layer 2 (EtherType `0x88F7`) or UDP/IP (ports 319 event and 320 general; IPv4 multicast `224.0.1.129`, peer delay `224.0.0.107`; IPv6 `ff0x::181` and `ff02::6b`) |
| Topology | Client-server hierarchy (strata) | Grandmaster selected by the Best Master Clock Algorithm |
| Profiles | None (single protocol) | Default, power utility (IEEE C37.238 and IEC/IEEE 61850-9-3), IEEE 802.1AS for TSN, telecom, and others |
| Scope | Wide area friendly | Managed LAN with supporting infrastructure |

Many plants use both: PTP within cells or substations that need precise coordination, and NTP for general server and HMI time, with the grandmaster or a gateway also acting as an NTP server so both domains share one reference.

### Time in Industrial Architecture

Design pattern:

- **Local GNSS-disciplined time servers** (a redundant pair) at Level 3 or in the DMZ, with an antenna, surge protection, and accurate cable delay compensation. Prefer local GNSS over reaching out to the public Internet from OT.
- **Redundancy and diversity**: at least four sources across the design, preferably not all from one technology (for example two GNSS time servers plus other independent servers, and optionally a different constellation or a holdover-capable oscillator).
- **Hierarchy**: Level 3 servers feed Level 2 servers or switches, which feed controllers, HMIs, and gateways. Keep hop count small.
- **Holdover**: a time server with a good oscillator (a temperature-controlled or oven-controlled crystal, or a rubidium source) maintains time during GNSS loss. A 1 ppm error accumulates about $86$ ms per day, while the standard crystal in a typical PLC accumulates far more [Inference: oscillator grades vary].
- **Use UTC everywhere in logs and historians**, and convert to local time only in the presentation layer. Local time with daylight saving transitions produces a repeated hour and a missing hour that break event ordering.
- **Leap seconds**: NTP announces them via the LI bits. Do not mix servers that step the leap second with servers that "smear" it (spread it over hours), because their times differ for hours.
- **Windows domains**: domain members synchronize hierarchically from domain controllers, with the PDC emulator of the forest root domain as the top source, so configure that server to use the plant's time servers. The default Windows time service configuration is looser than what a plant might need, so check the accuracy settings [Unverified: depends on Windows version and configuration].
- **Field devices**: configure NTP or SNTP client settings with the local time server addresses (preferably by IP address, or by name if the device supports DNS), a suitable poll interval, and the correct time zone (or UTC). Note that some devices support only a single server and no authentication.

### NTP Configuration Examples

**chrony on a plant time server with GNSS and PPS (gpsd feeding shared memory)**

```text
# /etc/chrony/chrony.conf on ntp1.plant.example (illustrative)
refclock SHM 0 refid NMEA offset 0.2 delay 0.2
refclock PPS /dev/pps0 lock NMEA refid GPS
peer ntp2.plant.example minpoll 6 maxpoll 8      # redundant partner
allow 10.10.0.0/16
allow 2001:db8:acad::/48
local stratum 10                                  # keep serving a common time if GNSS is lost
makestep 1.0 3
rtcsync
driftfile /var/lib/chrony/drift
logdir /var/log/chrony
```

**chrony on a server or HMI (client)**

```text
server ntp1.plant.example iburst
server ntp2.plant.example iburst
server ntp3.plant.example iburst
server ntp4.plant.example iburst
makestep 1.0 3
maxchange 1000 1 2          # reject huge corrections after start-up
rtcsync
driftfile /var/lib/chrony/drift
```

**ntpd equivalent with restrictive access control**

```text
server 10.10.90.123 iburst
server 10.10.91.123 iburst
restrict default kod limited nomodify notrap nopeer noquery
restrict 127.0.0.1
restrict ::1
driftfile /var/lib/ntp/drift
```

**Windows Time service (domain controller or standalone server)**

```text
w32tm /config /manualpeerlist:"ntp1.plant.example,0x8 ntp2.plant.example,0x8" /syncfromflags:manual /reliable:yes /update
w32tm /query /status
w32tm /query /peers
w32tm /stripchart /computer:ntp1.plant.example /samples:5 /dataonly
```

**Monitoring commands**

```bash
chronyc tracking            # offset, frequency error, stratum, reference
chronyc sources -v          # per-source reach, offset, jitter
chronyc sourcestats
ntpq -p                     # ntpd peer status (reach, delay, offset, jitter)
ntpq -c rv                  # system variables
timedatectl timesync-status # systemd-timesyncd (SNTP client)
```

**Output** (illustrative `chronyc tracking`)

```text
Reference ID    : 0A0A5A7B (ntp1.plant.example)
Stratum         : 2
System time     : 0.000012345 seconds fast of NTP time
Last offset     : +0.000008210 seconds
RMS offset      : 0.000015000 seconds
Frequency       : 12.345 ppm slow
Leap status     : Normal
```

Reference ID `0A0A5A7B` is the hexadecimal form of `10.10.90.123`.

Wireshark display filters: `ntp`, `ntp.stratum == 16` (unsynchronized), `ntp.flags.mode == 3` (client requests), `ntp.flags.mode == 4` (server responses), `ntp.flags.li == 3` (alarm condition).

### NTP Security

| Threat | Description | Mitigation |
| --- | --- | --- |
| **Time spoofing / man-in-the-middle** | Plain NTP is unauthenticated, so an attacker on the path can shift clocks to break certificates, Kerberos, log correlation, or scheduled processes | Network segmentation, authenticated NTP (symmetric keys, or NTS), local trusted sources, sanity limits on step size |
| **GNSS jamming and spoofing** | Loss or false GNSS signal misleads the primary time source | Antenna placement and protection, multi-constellation receivers, alarms for loss of lock and time jumps, holdover oscillators, independent cross-check sources |
| **Amplification (reflection)** | Legacy mode 7 `monlist` queries in old `ntpd` were abused for DDoS (CVE-2013-5211) | Current software, `noquery` restrictions, drop spoofed sources, block NTP from the Internet into OT |
| **Rogue time server** | A client is configured (or tricked) into using an unapproved server | Firewall rules allowing UDP 123 only to approved servers, DHCP snooping if servers are distributed by DHCP option 42 |
| **Denial of service on time** | Flooding or KoD abuse stops sync | Rate limiting (`limited`, `kod`), redundant servers, monitoring for offset alarms |
| **Information leakage** | Control queries reveal software version and topology | Restrict mode 6/7 queries to localhost or management hosts |

Authentication options:

- **Symmetric key authentication** (a shared key ID and digest in the packet): the original mechanism. MD5-based digests are weak, and some implementations support stronger ones (for example CMAC or SHA-1 variants). Requires distributing shared secrets to clients and rotating them.
- **Autokey** (RFC 5906): a public-key scheme now regarded as insecure and deprecated. Avoid it.
- **NTS, Network Time Security** (RFC 8915): a modern TLS-based mechanism. A key establishment step (NTS-KE, TCP port 4460) authenticates the server with certificates and delivers cookies, then ordinary NTP over UDP 123 is protected with authenticated extension fields. chrony and NTPsec support it, but many embedded OT devices do not, and NTS itself needs correct time for certificate validation, which creates a bootstrap dependency [Unverified: check support in each product].

**Key Points**

- Where authentication is not available on the device, protect the path instead: restrict NTP to a dedicated, controlled segment; allow only the designated servers; and monitor offsets.
- Configure clients to reject implausible corrections after start-up (for example chrony `maxchange`) so a manipulated server cannot silently move the whole plant's clock by hours.
- Alarm on stratum changes, source changes, offset thresholds, loss of GNSS lock, and servers that stop responding.

### Interaction Between DNS and NTP

The two services depend on each other, which creates start-up and failure-order issues.

| Dependency | Consequence | Mitigation |
| --- | --- | --- |
| NTP servers configured by **name** need DNS | If DNS is down at boot, the device cannot find its time server and its clock stays wrong | Configure critical devices with NTP server **IP addresses**, or deliver them through DHCP option 42; keep DNS records for `ntp1` and `ntp2` stable |
| **DNSSEC** validation needs correct time | A resolver with a wrong clock sees valid signatures as expired or not yet valid and returns SERVFAIL, which can then break name-based NTP lookups | Sync resolvers by IP-configured NTP sources, and monitor resolver clocks |
| **TLS** to DoT/DoH or OPC UA needs correct time | Certificates fail validation when a clock is far off | Ensure time is set before secure sessions are attempted; sync from IP-addressed sources |
| Devices with a **dead real-time clock** battery boot at a default date (for example 1970) | Certificate errors and log confusion until the first synchronization | Battery maintenance, sync at boot before enabling secure services, allow a controlled first step |
| **Kerberos** in Windows domains | Skew above the tolerance blocks logins, and name resolution issues block locating domain controllers | Sync domain controllers from plant time servers, keep DNS SRV records healthy |

### NTP Troubleshooting

| Symptom | Likely cause | Checks |
| --- | --- | --- |
| Client never synchronizes (`reach` stays 0) | Firewall blocks UDP 123, wrong server address, server does not allow the client | Packet capture on both ends, `chronyc sources`, server `allow` or `restrict` rules |
| Stratum 16 or "unsynchronized" | No usable source, or server itself unsynchronized | Check the server's own status and reference |
| Large offset that never converges | Step disabled or panic threshold exceeded, wrong time zone, dead RTC | Compare with a trusted reference, check step/panic settings, time zone configuration |
| Offset jumps or high jitter | Asymmetric or congested path, VM scheduling, wireless hop | Measure delay statistics, prefer wired direct paths, use closer servers |
| Selected source flips between servers | Servers disagree, or too few sources to identify a falseticker | Use at least four sources, check each server against GNSS |
| Time correct on servers but wrong on a device | Device uses an unsupported mode, wrong server, or only syncs at boot | Check device NTP client settings and poll behavior |
| Log times differ by hours | Local time versus UTC mismatch, daylight saving handling | Standardize on UTC in OT logs |
| GNSS time server loses lock | Antenna, cabling, jamming, sky view, or receiver fault | Receiver satellite status, antenna and lightning protection, alarms |
| Certificate "not yet valid" or "expired" errors | Device clock badly off | Check device clock first, then fix synchronization |

### Worked Example: Designing DNS and Time Services for a Plant

Scenario: a plant with `10.10.0.0/16`, a Level 3 operations network, three cells at Level 2, an industrial DMZ, and cloud-connected IIoT gateways.

1. **Naming**: use the internal zone `plant.example` (a subdomain of an owned name in a real deployment, not `.local`). Define record naming rules (lowercase, hyphens only, for example `plc-a-01`), and stable service aliases (`historian`, `opcua`, `ntp1`, `ntp2`).
2. **DNS servers**: primary `ns1` at `10.10.90.53` and secondary `ns2` at `10.10.91.53`, on separate hosts and power feeds. Recursion is allowed only for `10.10.0.0/16`. Zone transfers go only to `ns2` with TSIG. A caching forwarder in the DMZ (`10.10.35.53`) is the only path to external names, with logging and RPZ.
3. **Client settings**: DHCP delivers two resolvers and the domain name; statically addressed hosts are configured with the same two resolvers. PLCs that use only IP addresses have no DNS dependence.
4. **TTLs**: infrastructure records at 3600 s. Records that may change during redundancy failover at 60 to 300 s. Reduce the TTL a day before any planned renumbering, and restore it afterwards.
5. **Certificates**: OPC UA servers use certificates with SAN entries for the DNS name (`scada.plant.example`) and optionally the IP address, so clients can connect by name without a warning.
6. **Time servers**: two GNSS-disciplined stratum 1 servers, `ntp1` (`10.10.90.123`) and `ntp2` (`10.10.91.123`), peered with each other, with `local stratum 10` as fallback. Two further independent sources (for example a second pair in another building) give four sources overall.
7. **Distribution**: servers and HMIs use all four sources by IP. Cell switches and gateways sync from the Level 3 servers. Field devices that support NTP point to `ntp1` and `ntp2` by IP. Devices with only one NTP field use a virtual address or the nearer server.
8. **Load and access control**: the firewall permits UDP 123 only from OT clients to `ntp1` and `ntp2`, and from those servers to the GNSS receiver path. Nothing in OT reaches public NTP servers directly.
9. **Monitoring**: alarms on resolver failure, SOA serial mismatch between `ns1` and `ns2`, NTP offset above 10 ms on servers, GNSS lock loss, and unexpected external DNS names from OT hosts.
10. **Verification**: `dig` each name against both resolvers, `dig plant.example SOA` on both servers to compare serials, `chronyc sources -v` on a client to confirm four reachable sources, capture UDP 123 to verify only approved servers are contacted, and simulate a DNS outage and a GNSS outage in a maintenance window to test the fallback behavior.

### Design Checklist

1. Inventory which devices use DNS, NTP or SNTP, IP-only fields, multiple servers, or no time synchronization at all, and record the answer per product and firmware version.
2. Run an internal, redundant DNS service inside the plant, with recursion restricted to internal clients and external names reachable only through a DMZ forwarder.
3. Choose a proper internal domain (not `.local`), enforce a naming convention, and keep forward and reverse records consistent.
4. Set TTLs deliberately, and plan for negative caching when creating new records.
5. Restrict zone transfers, log queries, block direct outbound DNS from OT zones, and consider RPZ at the DMZ forwarder.
6. Disable LLMNR and NetBIOS name service where not needed.
7. Deploy local GNSS-disciplined time servers in redundant pairs, with at least four sources for clients, holdover capability, and alarms for loss of lock.
8. Use UTC in logs and historians, and control how and when device clocks may step.
9. Use IP addresses for NTP in devices and services that must synchronize before DNS is available, and keep DNS names for everything else.
10. Add authentication or path protection for NTP (NTS where supported, otherwise segmentation and firewall rules), restrict management queries, and monitor offsets.
11. Use PTP or hardware time distribution where microsecond accuracy or better is required, and bridge it to NTP for general clients.
12. Test failure scenarios: DNS outage, single resolver failure, GNSS loss, time server failure, and cold-start ordering after a plant-wide power loss.

### Standards and References

| Reference | Subject |
| --- | --- |
| RFC 1034, RFC 1035 | DNS concepts, facilities, and implementation |
| RFC 1123 | Host requirements, hostname syntax |
| RFC 2181 | DNS clarifications |
| RFC 2308 | Negative caching of DNS queries |
| RFC 6891 | EDNS(0) |
| RFC 7766 | DNS transport over TCP |
| RFC 7858, RFC 8484 | DNS over TLS, DNS over HTTPS |
| RFC 4033, RFC 4034, RFC 4035 | DNSSEC |
| RFC 1995, RFC 1996, RFC 5936 | IXFR, NOTIFY, AXFR |
| RFC 6762, RFC 6763 | Multicast DNS, DNS-based service discovery |
| RFC 4795 | LLMNR |
| RFC 6761 | Special-use domain names |
| RFC 8499 | DNS terminology |
| RFC 5905 | NTP version 4 |
| RFC 4330 | SNTP version 4 |
| RFC 8633 | NTP best current practices |
| RFC 8915 | Network Time Security for NTP |
| RFC 5906 | NTP Autokey (informational, deprecated in practice) |
| IEEE 1588-2019 | Precision Time Protocol |
| IEEE 802.1AS | Timing and synchronization for time-sensitive applications |
| IEC/IEEE 61850-9-3, IEEE C37.238 | PTP profiles for power utility automation |
| IEC 62443-3-3 | System security requirements, including timestamps (SR 2.11) |
| NIST SP 800-82 | Guide to industrial control systems security |

Behavior described here reflects the protocol specifications and common software defaults. Actual defaults, timers, feature support, and command syntax vary by vendor, model, software version, and firmware, so validate against product documentation and in a test environment.

**Conclusion**

DNS and NTP are low-bandwidth services with high operational impact. DNS provides name-based integration for OPC UA, MQTT, historians, and domain services, and needs redundant, restricted, and monitored resolvers inside the plant with controlled egress. NTP supplies the shared time base for alarms, logs, certificates, and authentication, and needs redundant local sources (ideally GNSS-disciplined stratum 1 servers), at least four sources per client, controlled clock stepping, and protection against spoofing. The two depend on each other at boot and during failures, so critical devices should be able to reach time sources by IP address, and both services should be tested under outage conditions.

**Related Topics**

- IEEE 1588 PTP profiles, boundary clocks, and transparent clocks for industrial Ethernet
- Time-Sensitive Networking (IEEE 802.1AS) and time distribution for motion control
- GNSS time server design: antenna placement, holdover, and spoofing detection
- NTS deployment and authenticated time in OT networks
- DNSSEC validation and response policy zones at the industrial DMZ
- DHCP options for DNS, domain search, and NTP delivery
- OPC UA certificate management, SAN entries, and hostname validation
- Active Directory DNS and Windows Time service in plant domains
- Log correlation and SIEM timestamp normalization in OT security monitoring
- IEC 62443 requirements for timestamps and audit records