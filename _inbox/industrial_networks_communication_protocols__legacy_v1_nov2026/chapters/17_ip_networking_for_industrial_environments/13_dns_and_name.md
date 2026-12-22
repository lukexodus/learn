## DNS and Name


### Overview

The Domain Name System (DNS) is a hierarchical, distributed database that maps human-readable names (for example, `historian.ot.example.com`) to data such as IP addresses, service locations, and mail routing. Name resolution is the broader process by which a host converts a name into an address using a local file, a DNS query, or a link-local multicast protocol, depending on the platform and configuration.

Most industrial control protocols address peers by IP address or Layer 2 identity, so name resolution is often assumed to be unimportant on the plant floor. In practice, DNS sits on the critical path of many OT (operational technology) functions:

- **Supervisory and enterprise integration:** SCADA clients, historians, MES (manufacturing execution system) connectors, and reporting tools usually reference servers by name.
- **Secure communication:** TLS and OPC UA certificates validate a hostname or DNS entry, so a name mismatch can break an otherwise working connection.
- **Directory and domain services:** Active Directory and Kerberos locate domain controllers through DNS SRV records.
- **Remote access and cloud connectivity:** IIoT (industrial Internet of Things) gateways, MQTT clients, firmware update agents, and remote support tools connect to named endpoints.
- **Operations and maintenance:** engineers prefer `plc-a1-l2-01` to `10.10.10.11`, and monitoring tools correlate logs by name.

**Key Points**

- DNS is defined by RFC 1034 and RFC 1035. Queries use UDP and TCP port 53, with an optional encrypted transport (DNS over TLS on port 853).
- A stub resolver on each host asks a recursive resolver, which walks the hierarchy (root, top-level domain, authoritative server) and caches answers for the record's time to live (TTL).
- Authoritative servers hold zone data. Recursive resolvers answer on behalf of clients. Keeping these roles on separate servers is standard practice.
- The TTL controls caching, and the SOA record's final field controls negative caching of NXDOMAIN answers (RFC 2308).
- Multicast name resolution (mDNS, LLMNR) and NetBIOS name service are link-local fallbacks. They are convenient but are commonly exploited by name-poisoning tools, so many OT security baselines disable them.
- DNS carries no authentication by default. Protections include source port randomization, access control, TSIG for transfers and updates, DNSSEC validation, and network segmentation.
- OT best practice is to keep cyclic control traffic independent of DNS. Controllers exchanging I/O data should use fixed IP addresses or Layer 2 names, and DNS should serve supervisory, security, and integration functions.
- Client resolver behavior, caching, and failover timing differ between operating systems and embedded stacks. Verify with packet captures on the actual equipment.

### Role in Industrial Networks

#### Where names are used and where they are not

| Function | Typically addressed by | DNS dependency |
| --- | --- | --- |
| Cyclic I/O (PROFINET IO, EtherNet/IP implicit messaging) | MAC address or IP address | Low. Not needed for the control exchange itself |
| PROFINET device identity | NameOfStation assigned through DCP (Discovery and Configuration Protocol) at Layer 2 | None. DCP is not DNS |
| EtherNet/IP and CIP explicit messaging | IP address | Low. The TCP/IP Interface Object can store name servers and a domain name |
| Modbus TCP, BACnet/IP | IP address | Low |
| OPC UA client to server | Endpoint URL such as `opc.tcp://host:4840` | High if the URL contains a hostname, and certificate checks may require the name |
| MQTT, AMQP, HTTPS (IIoT and cloud) | Hostname | High. TLS server name indication and certificate validation depend on the name |
| NTP, syslog, SNMP traps, SMTP alarms | IP or hostname (configurable) | Medium. Many devices accept both |
| Active Directory domain join, Kerberos | DNS SRV and A records | High |
| Firmware and configuration retrieval | IP, hostname, or URL | Medium |
| Engineering tools and remote access | Hostname or IP | Medium |

#### Protocol-specific notes

- **EtherNet/IP and CIP:** The TCP/IP Interface Object (class 0xF5) holds the device's Interface Configuration attribute, which includes IP address, subnet mask, gateway, primary and secondary name server, and domain name. The Host Name is a separate attribute. Whether a device actually resolves names with these values depends on the device firmware and which features it uses.
- **PROFINET NameOfStation:** A PROFINET device receives its name through DCP (EtherType 0x8892). Naming rules are based on DNS label conventions: labels are lowercase letters, digits, and hyphens, separated by dots, with a per-label limit of 63 characters and an overall limit of 240 characters. The name must not be shaped like an IPv4 address. The PROFINET name is resolved by the IO controller through DCP, not through DNS. [Inference] Using the same label pattern for NameOfStation and the DNS hostname of a device simplifies inventory and troubleshooting, but the two namespaces are managed independently.
- **OPC UA:** A server's endpoint URL and application certificate are linked. The certificate's Subject Alternative Name normally contains the ApplicationUri and one or more DNS names or IP addresses. If a client connects with a hostname that is not present in the certificate, a standards-compliant client rejects the connection (for example with the status code `BadCertificateHostNameInvalid`). This makes consistent DNS naming and certificate issuance a joint design task.
- **Modbus TCP and similar fieldbus-over-IP protocols:** These have no naming mechanism. A name works only because the client application resolves it before opening the TCP connection.

#### Design principle: DNS must not become a hidden single point of failure

An industrial controller that loses its supervisory server because of a DNS outage is a design problem, not a DNS problem. The mitigations covered later in this document are redundant local resolvers, long TTLs with serve-stale behavior, static fallback entries for critical systems, and keeping control paths free of name lookups.

### Standards and Protocol Lineage

| RFC | Topic | Relevance |
| --- | --- | --- |
| RFC 1034 | Domain names: concepts and facilities | Namespace, zones, resolution model |
| RFC 1035 | Domain names: implementation and specification | Message format, record types, zone file syntax |
| RFC 1123 | Requirements for Internet hosts | Hostname syntax (digits allowed at the start), resolver requirements |
| RFC 1918 | Address allocation for private internets | Private ranges and their reverse zones |
| RFC 1995 / RFC 1996 | IXFR / DNS NOTIFY | Incremental zone transfer and change notification |
| RFC 2136 | Dynamic updates in DNS | `nsupdate` and DHCP integration |
| RFC 2181 | Clarifications to the DNS specification | TTL rules, RRset behavior |
| RFC 2308 | Negative caching of DNS queries | NXDOMAIN and NODATA caching |
| RFC 3007 | Secure dynamic update | Authenticated updates |
| RFC 4033 / 4034 / 4035 | DNS Security Extensions (DNSSEC) | Signing and validation |
| RFC 4343 | DNS case insensitivity clarification | Name comparison rules |
| RFC 4702 | DHCP Client FQDN option (Option 81) | Name registration through DHCP |
| RFC 4795 | Link-Local Multicast Name Resolution (LLMNR) | Local fallback resolution |
| RFC 5452 | Measures for making DNS more resilient against forged answers | Source port and transaction ID randomization |
| RFC 5936 | AXFR clarifications and mechanism | Full zone transfer |
| RFC 6761 / RFC 6303 | Special-use domain names / locally served zones | Handling of private and reserved names |
| RFC 6762 | Multicast DNS (mDNS) | `.local` resolution on the link |
| RFC 6763 | DNS-Based Service Discovery (DNS-SD) | Service browsing using PTR, SRV, and TXT |
| RFC 6891 | Extension Mechanisms for DNS (EDNS0) | Larger UDP payloads, DNSSEC signaling |
| RFC 7766 / RFC 9210 | DNS transport over TCP | TCP is a required transport |
| RFC 7858 | DNS over TLS (DoT) | Encrypted transport on port 853 |
| RFC 8020 | NXDOMAIN really means nothing underneath | Cache optimization |
| RFC 8305 | Happy Eyeballs version 2 | Client behavior with A and AAAA records |
| RFC 8484 | DNS over HTTPS (DoH) | Encrypted transport on HTTPS |
| RFC 8767 | Serving stale data | Resilience during upstream outages |
| RFC 8945 | Secret key transaction authentication for DNS (TSIG) | Authenticated transfers and updates |
| RFC 9156 | DNS query name minimisation | Privacy improvement for recursive resolvers |
| RFC 9460 | Service binding (SVCB and HTTPS records) | Modern service endpoint records |
| RFC 1001 / RFC 1002 | NetBIOS over TCP/UDP | Legacy Windows name service |

### Namespace and Zones

#### Hierarchy and terminology

DNS names are read right to left, from the root toward the leaf. The trailing dot denotes the root.

```text
historian.site1.ot.example.com.
|        |    |    |     |
 host     site  OT  second  top-level
 label   label zone  level   domain  (root = trailing dot)
```

| Term | Meaning |
| --- | --- |
| Label | One component of a name, up to 63 octets |
| Domain name | A sequence of labels, up to 255 octets in wire format (253 characters in text form without the trailing dot) |
| FQDN | Fully qualified domain name, ending at the root |
| Zone | A contiguous part of the namespace managed as one unit and described by one zone file |
| Delegation | An NS record set in a parent zone pointing to the servers of a child zone |
| Authoritative server | Holds the zone data and answers with the AA (authoritative answer) flag |
| Recursive resolver | Performs the full lookup on behalf of clients and caches results |
| Stub resolver | The minimal resolver in the host operating system or device firmware that forwards queries to a recursive resolver |
| Forwarder | A resolver configured to pass queries to another resolver instead of walking the hierarchy itself |
| RRset | All records sharing the same name, class, and type |

Hostnames follow letters, digits, and hyphens (LDH), are case-insensitive for comparison, and must not start or end a label with a hyphen. Underscore-prefixed labels (such as `_ldap._tcp`) are used for service records and are not hostnames.

#### Choosing an internal domain

| Option | Assessment |
| --- | --- |
| Subdomain of a registered domain you own (for example `ot.example.com`) | Recommended. Unambiguous ownership, valid for public certificate issuance for external names, avoids collisions |
| `.internal` | Reserved by ICANN for private use, suitable where no public registration is wanted |
| `.local` | Avoid for unicast DNS. It is reserved for multicast DNS (RFC 6762), and mixing the two causes lookup delays and failures |
| Invented top-level domains (`.plant`, `.corp`) | Avoid. They can later collide with real delegations |
| Reusing the enterprise domain with an OT subdomain | Common. Delegate or forward the OT subdomain so zones remain separately administered |

#### Naming convention

A consistent pattern pays off in logs, alarms, and certificates. A common structure encodes role, area, line, and sequence:

```text
<role>-<area>-<line>-<nn>.<site>.ot.example.com

plc-a1-l1-01.site1.ot.example.com      PLC, area A1, line 1, unit 01
vfd-a1-l1-03.site1.ot.example.com      Variable frequency drive
hmi-a1-01.site1.ot.example.com         Operator panel
sw-a1-core-01.site1.ot.example.com     Switch
hist-01.site1.ot.example.com           Historian
```

Guidelines:

- Use lowercase LDH characters only, and keep labels short.
- Do not embed information that changes often (IP addresses, firmware revisions, temporary roles).
- Use CNAME records for stable service aliases (`historian.site1.ot.example.com` pointing at `hist-01`), so a server swap changes one record.
- Keep the DNS name aligned with the asset inventory identifier so records can be audited automatically.

### DNS Message Format

#### Transport

- Queries and responses use UDP port 53, with TCP port 53 as the fallback for truncated responses, zone transfers, and large answers.
- The original UDP limit is 512 octets. With EDNS0 (RFC 6891) a client advertises a larger buffer. A UDP payload size of 1232 octets is widely recommended to avoid IP fragmentation.
- When a response does not fit, the server sets the TC (truncation) flag and the client retries over TCP. Firewalls must therefore permit both UDP and TCP on port 53 between resolvers and servers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="monospace" font-size="12">
<title>DNS Message Header and Sections (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">DNS Message Header and Sections (svg_diagram)</text>
<text x="40" y="44" fill="currentColor">bit 0</text>
<text x="600" y="44" text-anchor="end" fill="currentColor">bit 31</text>
<g fill="none" stroke="currentColor" stroke-width="1.2">
<rect x="40" y="50" width="280" height="30" />
<rect x="320" y="50" width="280" height="30" />
<rect x="40" y="80" width="280" height="30" />
<rect x="320" y="80" width="280" height="30" />
<rect x="40" y="110" width="280" height="30" />
<rect x="320" y="110" width="280" height="30" />
<rect x="40" y="185" width="35" height="30" />
<rect x="75" y="185" width="140" height="30" />
<rect x="215" y="185" width="35" height="30" />
<rect x="250" y="185" width="35" height="30" />
<rect x="285" y="185" width="35" height="30" />
<rect x="320" y="185" width="35" height="30" />
<rect x="355" y="185" width="35" height="30" />
<rect x="390" y="185" width="35" height="30" />
<rect x="425" y="185" width="35" height="30" />
<rect x="460" y="185" width="140" height="30" />
<rect x="40" y="245" width="560" height="28" />
<rect x="40" y="273" width="560" height="28" />
<rect x="40" y="301" width="560" height="28" />
<rect x="40" y="329" width="560" height="28" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="180" y="70">ID (16) transaction ID</text>
<text x="460" y="70">Flags (16)</text>
<text x="180" y="100">QDCOUNT (16)</text>
<text x="460" y="100">ANCOUNT (16)</text>
<text x="180" y="130">NSCOUNT (16)</text>
<text x="460" y="130">ARCOUNT (16)</text>
<text x="320" y="170" font-weight="bold">Flags field detail (16 bits)</text>
<text x="57" y="204" font-size="10">QR</text>
<text x="145" y="204">Opcode (4)</text>
<text x="232" y="204" font-size="10">AA</text>
<text x="267" y="204" font-size="10">TC</text>
<text x="302" y="204" font-size="10">RD</text>
<text x="337" y="204" font-size="10">RA</text>
<text x="372" y="204" font-size="10">Z</text>
<text x="407" y="204" font-size="10">AD</text>
<text x="442" y="204" font-size="10">CD</text>
<text x="530" y="204">RCODE (4)</text>
<text x="320" y="238" font-weight="bold">Variable-length sections</text>
<text x="320" y="264">Question: QNAME, QTYPE, QCLASS</text>
<text x="320" y="292">Answer: resource records</text>
<text x="320" y="320">Authority: NS and SOA records</text>
<text x="320" y="348">Additional: glue, EDNS0 OPT pseudo-record</text>
</g>
</svg>

#### Header fields

| Field | Meaning |
| --- | --- |
| ID | 16-bit transaction identifier, copied from query to response |
| QR | 0 = query, 1 = response |
| Opcode | 0 = standard query, 4 = NOTIFY, 5 = UPDATE |
| AA | Authoritative answer |
| TC | Message truncated, retry over TCP |
| RD | Recursion desired (set by the client) |
| RA | Recursion available (set by a recursive server) |
| AD | Authenticated data, set by a validating resolver (DNSSEC) |
| CD | Checking disabled, client asks the resolver not to validate |
| RCODE | Response code (table below) |

| RCODE | Name | Typical meaning |
| --- | --- | --- |
| 0 | NOERROR | Success (the answer may still be empty, which is called NODATA) |
| 1 | FORMERR | Malformed query |
| 2 | SERVFAIL | Server failure, upstream unreachable, or DNSSEC validation failure |
| 3 | NXDOMAIN | The name does not exist |
| 4 | NOTIMP | Query type not implemented |
| 5 | REFUSED | Policy refusal (access control, recursion not allowed) |

Names in the message use length-prefixed labels, and a two-octet compression pointer (high bits `11`) can refer to an earlier occurrence of a name to reduce size.

#### Resource record types

| Type | Purpose | Example use in OT |
| --- | --- | --- |
| A | IPv4 address | Hostname to controller, server, or HMI |
| AAAA | IPv6 address | Dual-stack servers |
| CNAME | Alias to a canonical name | `historian` pointing to `hist-01` |
| NS | Name server for a zone | Delegation to the OT zone servers |
| SOA | Zone authority and timers | Required at each zone apex |
| PTR | Address to name (reverse) | Logs and alarm sources showing names |
| SRV | Service host and port | Active Directory, MQTT, SIP |
| TXT | Free text | SPF, verification tokens, DNS-SD metadata |
| MX | Mail exchanger | Alarm email routing |
| CAA | Authorized certificate authorities | Certificate issuance policy |
| DS, DNSKEY, RRSIG, NSEC, NSEC3 | DNSSEC records | Signed zones |
| SVCB, HTTPS | Service binding parameters | Modern HTTPS endpoints |

A CNAME must not coexist with other record types at the same name, and a zone apex cannot hold a CNAME because the apex holds SOA and NS records.

### Resolution Process

#### Recursive resolution walk-through

```mermaid
sequenceDiagram
    participant C as Client stub resolver
    participant R as Recursive resolver
    participant Root as Root server
    participant TLD as com server
    participant A as example.com authoritative
    C->>R: Query hist-01.site1.ot.example.com A (RD=1)
    Note over R: Cache miss
    R->>Root: Query hist-01.site1.ot.example.com A
    Root-->>R: Referral to com name servers
    R->>TLD: Query hist-01.site1.ot.example.com A
    TLD-->>R: Referral to example.com name servers
    R->>A: Query hist-01.site1.ot.example.com A
    A-->>R: Answer 10.10.0.20 TTL 3600 (AA=1)
    Note over R: Cache for 3600 s
    R-->>C: Answer 10.10.0.20 (RA=1)
```

For internal-only zones such as an OT subdomain, the recursive resolver typically does not walk from the root. It uses a **conditional forwarder**, **stub zone**, or **local authoritative data** that points directly at the internal authoritative servers.

#### Client-side order of operations

A typical host performs the following before and during a DNS query. The exact order and behavior vary by operating system and version.

1. Check whether the name is an IP address literal.
2. Check the local hosts file and the local resolver cache.
3. Expand a short name using the DNS search list (suffixes) or the connection's primary domain.
4. Send a DNS query to the configured servers, in order.
5. If DNS fails, some systems fall back to multicast and legacy name services (LLMNR, mDNS, NetBIOS name service).

On Linux systems, `nsswitch.conf` controls the ordering of sources (files, dns, mdns), and `systemd-resolved` may add a local stub at `127.0.0.53`. On Windows, the DNS Client service caches results, and the hosts file is consulted first.

#### Search suffixes and short names

A search list lets a user type `hist-01` instead of the FQDN. In `resolv.conf` on Linux, `search` and `ndots` control expansion. A name with fewer dots than `ndots` is tried with each suffix first, which can generate several failing queries before the absolute name is tried.

**Example**

```text
# /etc/resolv.conf on an engineering workstation
search site1.ot.example.com ot.example.com
nameserver 10.10.0.53
nameserver 10.10.0.54
options timeout:1 attempts:2 ndots:1
```

With `ndots:1`, the lookup `hist-01` (zero dots) is expanded with each search suffix. The lookup `hist-01.site1` (one dot) is tried as an absolute name first.

#### Caching and TTL

A resolver stores each RRset until its TTL expires. TTL values count down in the cache. A client that queries the resolver ten seconds after the first query sees a TTL that is about ten seconds lower.

For $M$ distinct names actively requested through a caching resolver, the steady-state upstream query rate is bounded approximately by:

$$\lambda_{up} \lesssim \frac{M}{TTL}$$

independent of the number of clients. For $M = 200$ names and $TTL = 3600$ s, the upstream rate is at most about $0.056$ queries per second. With $TTL = 30$ s it grows to about $6.7$ queries per second.

**Negative caching:** An NXDOMAIN or NODATA answer is cached for the smaller of the SOA record's own TTL and the SOA MINIMUM field (RFC 2308). A newly created record may therefore remain invisible to a client that has just queried for it, until the negative TTL elapses.

**TTL selection for OT zones**

| Record category | Suggested TTL | Rationale |
| --- | --- | --- |
| Name servers, domain controllers, infrastructure | 3600 to 86400 s | Rarely change, and long TTLs tolerate resolver outages |
| Static device records (PLC, drive, HMI) | 3600 to 86400 s | Addresses are stable |
| Service aliases that may be repointed | 300 to 3600 s | Allows controlled failover |
| Records scheduled for change | Lower the TTL ahead of the change | Limits stale cache exposure |

A standard cutover procedure is: lower the TTL to a short value, wait at least one old-TTL period, change the record, verify, then restore the long TTL.

#### Resolver timing and failover

Clients do not fail over instantly. For glibc-based Linux hosts, `resolv.conf(5)` documents a default per-query timeout of 5 seconds and 2 attempts. Name servers are tried in the listed order, and a maximum of three are used. Other stacks use different timers, and embedded firmware often has its own fixed behavior.

As a simplified worst case, with $n$ servers, $k$ attempts, and per-attempt timeout $t$, a lookup that finds all servers unreachable can take up to:

$$T_{worst} \approx n \times k \times t$$

For $n = 2$, $k = 2$, $t = 5$ s, a single failed lookup can take on the order of 20 seconds. Tuning (`timeout:1`, `attempts:2`) and a healthy first resolver reduce the impact. [Inference] Embedded devices often have longer or non-configurable timeouts, so measure the actual behavior of each device model during a resolver outage test.

The availability of $n$ independent resolvers, each with availability $a$, is:

$$A = 1 - (1 - a)^{n}$$

For $a = 0.99$ and $n = 2$, $A = 0.9999$. This holds only if failures are independent. Two resolvers on one virtual host, one switch, or one power feed are not independent.

#### Reverse DNS

Reverse lookups map an address to a name using PTR records under `in-addr.arpa` (IPv4) and `ip6.arpa` (IPv6). The address octets are reversed:

```text
10.10.10.11  ->  11.10.10.10.in-addr.arpa.   PTR   plc-a1-l1-01.site1.ot.example.com.
```

Reverse zones for the private ranges in RFC 1918 should be served locally, so that internal addresses are not queried to the public internet. Reverse names make logs, SNMP traps, and firewall events readable, and some security tools and mail systems require consistent forward and reverse records.

### Zone Files and Server Configuration

#### Authoritative zone file

**Example**

```text
; /var/named/site1.ot.example.com.zone
$ORIGIN site1.ot.example.com.
$TTL 3600
@       IN SOA ns1.site1.ot.example.com. hostmaster.ot.example.com. (
                2026110901 ; serial (YYYYMMDDnn)
                7200       ; refresh
                900        ; retry
                1209600    ; expire
                300 )      ; minimum (negative caching TTL)
        IN NS  ns1.site1.ot.example.com.
        IN NS  ns2.site1.ot.example.com.

ns1             IN A     10.10.0.53
ns2             IN A     10.10.0.54
hist-01         IN A     10.10.0.20
historian       IN CNAME hist-01
scada-01        IN A     10.10.0.21
plc-a1-l1-01    IN A     10.10.10.11
vfd-a1-l1-03    IN A     10.10.10.13
hmi-a1-01       IN A     10.10.10.40
_mqtt._tcp      IN SRV   0 5 1883 broker-01
broker-01       IN A     10.10.0.30
```

| SOA field | Meaning |
| --- | --- |
| MNAME | Primary master name server |
| RNAME | Responsible person's mailbox, written with a dot in place of `@` |
| SERIAL | Version number. Secondaries transfer when it increases |
| REFRESH | How often a secondary checks the primary |
| RETRY | Retry interval after a failed refresh |
| EXPIRE | Time after which a secondary stops answering if it cannot reach the primary |
| MINIMUM | Negative caching TTL (RFC 2308) |

**Example**

Reverse zone for `10.10.10.0/24`:

```text
; /var/named/10.10.10.rev  (zone 10.10.10.in-addr.arpa)
$TTL 3600
@   IN SOA ns1.site1.ot.example.com. hostmaster.ot.example.com. (
            2026110901 7200 900 1209600 300 )
    IN NS  ns1.site1.ot.example.com.
11  IN PTR plc-a1-l1-01.site1.ot.example.com.
13  IN PTR vfd-a1-l1-03.site1.ot.example.com.
40  IN PTR hmi-a1-01.site1.ot.example.com.
```

#### Authoritative server with transfer security (BIND style)

**Example**

```text
// /etc/named.conf on the primary (authoritative only, no recursion)
key "xfr-key" {
    algorithm hmac-sha256;
    secret "REPLACE_WITH_BASE64_SECRET==";
};

options {
    directory "/var/named";
    listen-on { 10.10.0.53; };
    recursion no;
    allow-query { 10.10.0.0/16; };
    allow-transfer { key xfr-key; };
    version "none";
};

zone "site1.ot.example.com" {
    type primary;
    file "site1.ot.example.com.zone";
    also-notify { 10.10.0.54; };
    allow-update { none; };
};

zone "10.10.10.in-addr.arpa" {
    type primary;
    file "10.10.10.rev";
    allow-update { none; };
};
```

```text
// On the secondary (10.10.0.54)
zone "site1.ot.example.com" {
    type secondary;
    primaries { 10.10.0.53 key xfr-key; };
    file "slaves/site1.ot.example.com.zone";
};
```

Directive names differ by BIND version (older releases use `master` and `slave`). Consult the documentation for the installed release.

#### Caching resolver for an OT zone (Unbound style)

**Example**

```text
# /etc/unbound/unbound.conf
server:
    interface: 10.10.0.53
    access-control: 10.10.0.0/16 allow
    access-control: 0.0.0.0/0 refuse
    hide-identity: yes
    hide-version: yes
    qname-minimisation: yes
    prefetch: yes
    cache-min-ttl: 60
    serve-expired: yes
    serve-expired-ttl: 86400

    # Local authoritative data for the OT zone
    local-zone: "site1.ot.example.com." static
    local-data: "hist-01.site1.ot.example.com. 3600 IN A 10.10.0.20"
    local-data: "scada-01.site1.ot.example.com. 3600 IN A 10.10.0.21"
    local-data-ptr: "10.10.0.20 hist-01.site1.ot.example.com"

forward-zone:
    name: "corp.example.com."
    forward-addr: 10.50.0.53

forward-zone:
    name: "."
    forward-addr: 10.50.0.53
```

`serve-expired` implements the stale-answer behavior of RFC 8767, so cached answers can be returned during an upstream outage. With a `static` local zone, a name not listed returns NXDOMAIN, which is the desired behavior for a closed namespace.

#### Combined DHCP and DNS on a small cell (dnsmasq style)

For small isolated cells, a single lightweight service can provide DHCP, DNS caching, and local names. DHCP (Dynamic Host Configuration Protocol) automatically supplies hosts with IPv4 addresses and parameters such as DNS servers and a domain name.

**Example**

```text
# /etc/dnsmasq.d/cell1.conf
interface=eth1
bind-interfaces
no-resolv
server=10.50.0.53
domain=cell1.ot.example.com
local=/cell1.ot.example.com/
expand-hosts
cache-size=1000

dhcp-range=10.10.10.200,10.10.10.250,12h
dhcp-host=00:1a:2b:3c:4d:5e,plc-a1-l1-01,10.10.10.11,infinite
dhcp-option=option:dns-server,10.10.10.2
dhcp-option=option:domain-search,cell1.ot.example.com
address=/hist-01.cell1.ot.example.com/10.10.0.20
```

`local=/cell1.ot.example.com/` keeps queries for the local domain from leaking to the upstream server. The reservation registers the host name `plc-a1-l1-01` in the local DNS automatically.

#### Client and host configuration

**Example**

```powershell
# Windows: set resolvers, add a record, test, flush the client cache
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses ("10.10.0.53","10.10.0.54")
Add-DnsServerResourceRecordA -ZoneName "site1.ot.example.com" -Name "hist-01" `
    -IPv4Address "10.10.0.20" -TimeToLive 01:00:00
Resolve-DnsName hist-01.site1.ot.example.com -Type A -Server 10.10.0.53
Clear-DnsClientCache
```

```text
# Hosts file fallback for a critical server (Linux: /etc/hosts,
# Windows: C:\Windows\System32\drivers\etc\hosts)
10.10.0.20   hist-01.site1.ot.example.com hist-01
```

A hosts file entry overrides DNS on that host and does not follow later address changes. Reserve it for a small number of critical dependencies and record every entry in change control.

### DHCP and DNS Integration

DHCP distributes resolver settings and can register client names in DNS.

| DHCP option | Name | Purpose |
| --- | --- | --- |
| 6 | Domain Name Server | List of DNS resolvers for the client |
| 12 | Host Name | Name the client announces |
| 15 | Domain Name | Default DNS suffix |
| 81 | Client FQDN | Client or server updates the DNS records (RFC 4702) |
| 119 | Domain Search List | Search suffixes |

Common update models:

1. **Server registers records:** The DHCP server creates the A and PTR records when it grants a lease, using a TSIG-authenticated dynamic update (RFC 2136, RFC 8945).
2. **Client registers its own records:** Common among Windows hosts in an Active Directory domain, with secure dynamic update.
3. **Static records only:** Preferred for controllers and drives with reserved addresses. Records are generated from the asset inventory, and dynamic registration is disabled for those devices.

**Example**

Dynamic update with `nsupdate` using a TSIG key:

```bash
nsupdate -k /etc/bind/ddns.key <<'EOF'
server 10.10.0.53
zone site1.ot.example.com
update delete plc-a1-l1-02.site1.ot.example.com A
update add plc-a1-l1-02.site1.ot.example.com 3600 A 10.10.10.12
send
EOF
```

The zone must permit this key to update that name (in BIND, via `update-policy` or `allow-update`). Open dynamic updates from unauthenticated clients let an attacker overwrite records and should never be enabled on OT zones.

In OT segments, a typical DHCP assignment uses reservations or DHCP Option 82 port-based allocation, so that device addresses, and therefore their static DNS records, remain stable.

### Link-Local and Legacy Name Resolution

When DNS is unavailable or the name is a single label, hosts may resolve names using link-local protocols.

| Protocol | Transport | Scope | Notes |
| --- | --- | --- | --- |
| mDNS (RFC 6762) | UDP 5353, 224.0.0.251 and ff02::fb | Local link, `.local` names | Used by service discovery in cameras, printers, and some device web interfaces |
| DNS-SD (RFC 6763) | Runs over unicast DNS or mDNS | Service browsing (PTR, SRV, TXT) | `_service._proto.domain` naming |
| LLMNR (RFC 4795) | UDP and TCP 5355, 224.0.0.252 and ff02::1:3 | Local link | Windows fallback. Microsoft has been moving away from it in newer Windows releases |
| NetBIOS Name Service (RFC 1001/1002) | UDP 137 (name), UDP 138 (datagram), TCP 139 (session) | Local link, optional WINS | Legacy. Present in older SCADA and HMI hosts |
| PROFINET DCP | Layer 2, EtherType 0x8892 | Local link | Device identification and naming, not DNS |

**Security note:** LLMNR and NetBIOS name service accept responses from any host on the link. A tool such as Responder replies to failed lookups with its own address, which can capture authentication hashes or redirect connections. Recommended baseline: disable LLMNR and NetBIOS over TCP/IP on hosts that do not need them, and disable mDNS where no discovery feature requires it. Block these protocols at Layer 3 boundaries. mDNS and LLMNR use link-local multicast and are normally not routed. Confirm that routers and firewalls do not enable multicast forwarding for them.

**OPC UA discovery:** OPC UA defines an optional multicast extension of the Local Discovery Server (LDS-ME) that uses mDNS. Where it is used, restrict it to the intended segment and consider whether static discovery URLs are more appropriate.

### Industrial Architecture Patterns

#### Layered resolvers in a segmented architecture

The Purdue Model arranges industrial systems into levels, from field devices (Level 0) through control (Levels 1 and 2) and site operations (Level 3) up to enterprise IT (Levels 4 and 5), with an industrial demilitarized zone (DMZ) between IT and OT. IEC 62443 describes security zones and conduits, where a zone groups assets with common security requirements and a conduit is the controlled communication path between zones. The following layout keeps name service inside the OT zone and passes only restricted queries across the conduit.

```mermaid
flowchart TB
    subgraph IT["Enterprise zone, IT"]
        ITDNS["Enterprise DNS and AD DNS"]
    end
    subgraph DMZ["Industrial DMZ"]
        DMZDNS["DMZ resolver and forwarder"]
    end
    subgraph L3["Site operations, Level 3"]
        OT1["OT DNS primary"]
        OT2["OT DNS secondary"]
        SRV["Historian and SCADA servers"]
    end
    subgraph L2["Supervisory and control, Levels 1 and 2"]
        HMI["HMI and engineering stations"]
        PLC["Controllers and drives, static IP"]
    end
    HMI -->|"UDP and TCP 53"| OT1
    HMI -->|"UDP and TCP 53"| OT2
    SRV -->|"UDP and TCP 53"| OT1
    OT1 -->|"zone transfer, TSIG"| OT2
    OT1 -->|"forward corporate names"| DMZDNS
    OT2 -->|"forward corporate names"| DMZDNS
    DMZDNS -->|"restricted forwarding"| ITDNS
    PLC -.->|"no DNS dependency for control"| HMI
```

Design points:

- **Local authority:** The OT zone's authoritative data lives inside the OT zone, so plant start-up does not depend on IT infrastructure.
- **Two or more resolvers per site:** Place them on separate hosts and power feeds where possible. Distribute both through DHCP or static configuration.
- **Conditional forwarding:** Corporate or Active Directory zones are forwarded to the DMZ resolver. All other external names are either forwarded through the DMZ or blocked.
- **No direct internet DNS from Levels 0 to 3:** Devices that need cloud names are served through a DMZ resolver or proxy under policy control.
- **Split-horizon (split-brain) DNS:** The same domain can return different answers inside and outside. Use it deliberately, document it, and avoid leaking internal names or addresses in external zones.
- **Active Directory in OT:** Domain-joined servers and HMIs need the domain's SRV records. Either run a local AD-integrated DNS or a domain controller replica, or conditionally forward the AD zone to the DMZ and confirm it works during a WAN outage.

#### Firewall rules for name services

| Source | Destination | Protocol and port | Purpose |
| --- | --- | --- | --- |
| OT clients | OT resolvers | UDP and TCP 53 | Name lookups |
| OT primary | OT secondary | TCP 53 | Zone transfer (TSIG-protected) |
| OT primary | OT secondary | UDP 53 | NOTIFY |
| OT resolvers | DMZ resolver | UDP and TCP 53 | Forwarding |
| OT resolvers | DMZ resolver | TCP 853 | Optional DNS over TLS |
| Any | Any, across zones | UDP 5353, 5355, 137 | Block unless a documented need exists |

DNS over HTTPS (DoH) inside a browser or agent can bypass internal resolvers and their policy. On OT hosts, disable it in applications where possible and block known public DoH endpoints at the boundary.

#### Resilience checklist

- Test the plant start-up sequence after a total power loss with no WAN. Confirm that supervisory systems, certificates, and alarms still resolve names.
- Test a single resolver failure and measure the lookup delay seen by representative clients and devices.
- Enable serve-stale behavior on caching resolvers, and use long TTLs on stable records.
- Keep a short list of critical static entries (hosts file or device configuration) for components whose loss of DNS would stop production, and review it with each change.
- Avoid placing both resolvers behind the same single link, switch, or virtualization host.

### Security Considerations

DNS is trust-based. Security relies on layered controls.

| Threat | Description | Mitigation |
| --- | --- | --- |
| Cache poisoning | An attacker injects forged answers into a resolver cache (the Kaminsky attack is the classic example) | Source port and transaction ID randomization (RFC 5452), DNSSEC validation, patched software |
| Spoofed or rogue DNS server | A device on the segment answers queries or is configured through rogue DHCP | DHCP snooping, trusted server ports, static resolver configuration on critical hosts |
| LLMNR, mDNS, NetBIOS poisoning | Fallback protocols answer failed lookups with attacker addresses | Disable on hosts, block at boundaries |
| Open resolver abuse and amplification | A resolver answering the whole internet is used for reflection attacks | Restrict recursion with access control lists, apply response rate limiting, never expose OT resolvers to the internet |
| Zone transfer leakage | AXFR exposes the whole asset list | Restrict `allow-transfer`, use TSIG |
| Unauthorized dynamic updates | An attacker overwrites A records for servers | Authenticated updates only, restrict by key and name |
| DNS tunneling and exfiltration | Data hidden in long or high-entropy query names or TXT responses | Query logging, anomaly detection, egress restrictions, RPZ |
| Malware command and control | Compromised hosts resolve attacker domains | DNS policy zones (RPZ), allow-listing, blocking external resolution for OT hosts |
| DNS rebinding | A name changes to an internal address to reach local services | Filter private addresses from external answers, resolver rebinding protection |
| Time and certificate dependency | Wrong time causes DNSSEC and TLS validation failures | Reliable internal time (NTP), monitoring of validation failures |
| Single point of failure | Resolver outage stops name-dependent functions | Redundant resolvers, serve-stale, static fallbacks |

**DNSSEC in OT:** DNSSEC (RFC 4033 to RFC 4035) provides origin authentication and integrity of DNS data through signed records. A validating resolver sets the AD flag on verified answers. Signing internal zones is optional and adds key management and signature-expiry operational risk. [Inference] For many OT sites the highest-value step is validation on the resolver that forwards external names, combined with strict segmentation, while internal zones remain unsigned and protected by access control and TSIG.

**Encrypted transport:** DNS over TLS (port 853) can protect queries between the OT resolver and the DMZ or IT resolver. It does not replace authentication of zone data and does not stop an on-link attacker from interfering with unencrypted client-to-resolver traffic.

**Monitoring:** OT networks are usually predictable. A well-defined baseline makes the following events easy to alert on: queries for names outside the allowed domains, a sudden rise in NXDOMAIN responses, very long labels, many unique subdomains for one parent, queries from devices that should never use DNS, and responses from unauthorized servers.

### Programmatic Validation

A recurring audit of forward and reverse consistency catches typos, stale records, and renamed assets before they cause failures.

**Example**

```python
import dns.resolver
import dns.reversename

inventory = {
    "plc-a1-l1-01.site1.ot.example.com": "10.10.10.11",
    "vfd-a1-l1-03.site1.ot.example.com": "10.10.10.13",
    "hmi-a1-01.site1.ot.example.com":    "10.10.10.40",
    "hist-01.site1.ot.example.com":      "10.10.0.20",
}

resolver = dns.resolver.Resolver(configure=False)
resolver.nameservers = ["10.10.0.53"]
resolver.lifetime = 2.0

def norm(name: str) -> str:
    return name.rstrip(".").lower()

for fqdn, expected_ip in inventory.items():
    try:
        answer = resolver.resolve(fqdn, "A")
        ips = sorted(r.address for r in answer)
        ttl = answer.rrset.ttl
    except dns.resolver.NXDOMAIN:
        print(f"{fqdn}: NXDOMAIN")
        continue
    except (dns.resolver.NoAnswer, dns.resolver.LifetimeTimeout) as exc:
        print(f"{fqdn}: {type(exc).__name__}")
        continue

    fwd_ok = expected_ip in ips
    try:
        rev = dns.reversename.from_address(expected_ip)
        ptr = [norm(str(r)) for r in resolver.resolve(rev, "PTR")]
    except Exception:
        ptr = []
    rev_ok = norm(fqdn) in ptr
    print(f"{fqdn}: forward={'OK' if fwd_ok else 'MISMATCH ' + str(ips)} "
          f"reverse={'OK' if rev_ok else 'MISSING'} ttl={ttl}")
```

**Output**

```text
plc-a1-l1-01.site1.ot.example.com: forward=OK reverse=OK ttl=3600
vfd-a1-l1-03.site1.ot.example.com: forward=OK reverse=OK ttl=3600
hmi-a1-01.site1.ot.example.com: forward=OK reverse=OK ttl=3600
hist-01.site1.ot.example.com: forward=OK reverse=MISSING ttl=3600
```

The script requires the `dnspython` package (version 2.x). Exception class names can differ in older versions (older releases use `dns.exception.Timeout`).

### Troubleshooting

#### Command-line tools

**Example**

```bash
# Query a specific server and show only the answer section
dig @10.10.0.53 hist-01.site1.ot.example.com A +noall +answer

# Show full response including flags and status
dig @10.10.0.53 hist-01.site1.ot.example.com A

# Reverse lookup
dig @10.10.0.53 -x 10.10.10.11 +short

# Check the SOA serial on both servers (transfer consistency)
dig @10.10.0.53 site1.ot.example.com SOA +short
dig @10.10.0.54 site1.ot.example.com SOA +short

# Follow delegation from the root (diagnoses broken delegations)
dig +trace hist-01.site1.ot.example.com

# Force TCP
dig @10.10.0.53 hist-01.site1.ot.example.com A +tcp
```

```powershell
Resolve-DnsName hist-01.site1.ot.example.com -Type A -Server 10.10.0.53
nslookup -type=SOA site1.ot.example.com 10.10.0.53
ipconfig /displaydns
ipconfig /flushdns
```

**Output**

Two successive queries to a caching resolver show the TTL counting down:

```text
hist-01.site1.ot.example.com. 3600 IN A 10.10.0.20
hist-01.site1.ot.example.com. 3590 IN A 10.10.0.20   ; ten seconds later, served from cache
```

A failed lookup shows the status in the header:

```text
;; ->>HEADER<<- opcode: QUERY, status: NXDOMAIN, id: 52011
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 1, ADDITIONAL: 1
;; AUTHORITY SECTION:
site1.ot.example.com. 300 IN SOA ns1.site1.ot.example.com. hostmaster.ot.example.com. 2026110901 7200 900 1209600 300
```

The authority section's SOA TTL (300) is the negative caching time.

#### Packet capture

```bash
sudo tcpdump -i eth0 -n -vv 'port 53'
sudo tcpdump -i eth0 -n 'udp port 5353 or udp port 5355 or udp port 137'
```

Wireshark display filters (field names can vary by Wireshark version):

```text
dns                               All DNS traffic
dns.flags.response == 0           Queries only
dns.flags.rcode != 0              Error responses
dns.flags.truncated == 1          Truncated responses (expect a TCP retry)
dns.qry.name contains "hist"      Queries for a name pattern
mdns || llmnr || nbns             Link-local and legacy name services
```

#### Symptom table

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Name works from one host and fails from another | Different resolver or search list, stale cache, hosts file entry | Compare `resolv.conf` or adapter DNS settings, flush caches, check the hosts file |
| Application slow at start-up or on first connect | First resolver unreachable, long timeouts, suffix expansion, AAAA lookup delays | Capture traffic, shorten timeout, reorder resolvers, remove unreachable servers, check IPv6 handling |
| `NXDOMAIN` for a newly created record | Negative caching, record added in the wrong zone, secondary not updated | Check SOA serial on all servers, wait for the negative TTL, flush caches |
| Old address still returned after a change | Cached TTL not expired, hosts file, application-level caching | Check the remaining TTL with `dig`, restart or refresh the application |
| `SERVFAIL` | Upstream unreachable, broken delegation, DNSSEC validation failure, lame server | Query authoritative servers directly, use `dig +trace`, check validation settings |
| `REFUSED` | Access control, recursion disabled, wrong server queried | Check `allow-query` and recursion settings, confirm the client uses the intended resolver |
| Large responses fail | UDP fragmentation or TCP port 53 blocked | Allow TCP 53, lower EDNS0 buffer size |
| Secondary does not update | NOTIFY blocked, TSIG key mismatch, serial not incremented | Check logs, compare keys, increment the serial |
| OPC UA or TLS error naming the host | Connection URL name not in the certificate's SAN | Use a name that matches the certificate, or reissue the certificate with the correct DNS names |
| Domain join or login fails | Missing SRV records or wrong DNS server on the client | Point the client at the DNS that hosts the domain's SRV records, verify with `nslookup -type=SRV` |
| Duplicate or conflicting records | Dynamic registration colliding with static entries | Disable dynamic updates for static devices, scavenge stale records |
| Short names do not resolve | Missing search suffix, `ndots` behavior | Add the DNS suffix to the connection or use FQDNs |
| Unexpected responses from an unknown host | Rogue DNS or poisoning through LLMNR or NetBIOS | Inspect the responder address, enable DHCP snooping, disable fallback protocols |

### Best Practices Summary

1. Keep control-critical traffic independent of DNS, and use DNS for supervisory, directory, security, and integration functions.
2. Use a registered subdomain or `.internal` for the OT namespace, and never `.local` for unicast zones.
3. Run authoritative and recursive roles on separate servers, restrict recursion to internal clients, and deploy at least two resolvers per site.
4. Serve OT zones locally inside the OT zone, and forward only what is needed across the conduit.
5. Maintain forward and reverse records for every asset from the inventory, and audit consistency on a schedule.
6. Use consistent, lowercase LDH naming, aligned with the asset inventory and, where used, the PROFINET NameOfStation.
7. Use long TTLs for stable records and a controlled TTL-lowering procedure for planned changes.
8. Enable serve-stale behavior and test start-up with the WAN disconnected.
9. Authenticate zone transfers and updates with TSIG, and restrict `allow-transfer` and `allow-update`.
10. Disable LLMNR and NetBIOS name service where not needed, and constrain mDNS to segments that need it.
11. Match certificate Subject Alternative Names to the names clients use (OPC UA, HTTPS, MQTT).
12. Log queries, baseline them, and alert on deviations.
13. Document the resolver behavior and timeouts of each device model through lab testing.

**Conclusion**

DNS and its fallback mechanisms provide the naming layer that supervisory systems, directory services, secure protocols, and cloud integrations depend on, even though fixed-address control traffic does not. A reliable industrial design keeps authoritative data local to the OT zone, runs redundant resolvers with long TTLs and serve-stale behavior, separates authoritative and recursive roles, and restricts what crosses the conduit toward IT. Security depends on access control, authenticated transfers and updates, disabling poisoning-prone fallback protocols, and monitoring a predictable query baseline. Because client resolver timing, device firmware behavior, and certificate validation rules differ across vendors, verify each design with packet captures and failure tests on the actual equipment.

**Related Topics**

- DHCP, BOOTP, and DHCP Option 82 (address assignment and DNS registration)
- DNSSEC key management and validation in segmented networks
- OPC UA security: certificates, application URIs, and discovery servers
- PROFINET DCP and NameOfStation management
- EtherNet/IP TCP/IP Interface Object configuration
- Active Directory design for OT environments (DNS SRV records, read-only domain controllers)
- NTP and PTP time distribution for certificate and DNSSEC validity
- IEC 62443 zones, conduits, and the industrial DMZ
- Response Policy Zones (RPZ) and DNS-based allow-listing
- mDNS, DNS-SD, and multicast filtering on industrial switches
- Network monitoring and passive DNS for OT anomaly detection
- IPv6 addressing and dual-stack name resolution behavior