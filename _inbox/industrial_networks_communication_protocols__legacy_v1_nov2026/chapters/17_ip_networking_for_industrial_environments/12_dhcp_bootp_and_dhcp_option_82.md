## DHCP, BOOTP, and DHCP Option 82


### Overview

The Bootstrap Protocol (BOOTP) and the Dynamic Host Configuration Protocol (DHCP) automate the IPv4 configuration of network hosts. A host that boots without an IP address broadcasts a request, and a server replies with an address and, optionally, other parameters such as a subnet mask, default gateway, DNS servers, time servers, and a boot file. DHCP Option 82, the Relay Agent Information Option, lets network infrastructure (typically a switch or router) tag a request with the physical location where it entered the network (which switch, which port). A server can then assign addresses by location instead of by device identity.

In industrial networks these protocols address three recurring problems:

- **Commissioning at scale:** hundreds of PLCs, drives, I/O blocks, HMIs, cameras, and gateways need unique addresses without a technician visiting each device with a laptop.
- **Device replacement:** a failed drive or I/O module must be swapped by maintenance staff with minimal or no engineering intervention.
- **Deterministic addressing:** control traffic, such as cyclic I/O connections, depends on devices keeping known addresses, so "dynamic" assignment must behave almost like static assignment.

**Key Points**

- BOOTP (RFC 951) is the predecessor. It maps a hardware (MAC) address to a fixed IP address with no lease. Some industrial devices and commissioning tools still use it.
- DHCP (RFC 2131, RFC 2132) reuses the BOOTP message format and adds leases, a message-type option, a rich option space, and a client state machine.
- Option 82 (RFC 3046) is inserted by a relay agent or a DHCP-snooping switch. Its two core sub-options are Agent Circuit ID (sub-option 1, identifies the ingress port, VLAN, or logical interface) and Agent Remote ID (sub-option 2, identifies the relay agent itself).
- Port-based (location-based) assignment through Option 82 enables plug-and-play device replacement, because the new device inherits the old device's address by occupying the same port.
- DHCP and BOOTP have no built-in authentication in practice. Production deployments need DHCP snooping, segmentation, and controlled server placement.
- Behavior of embedded stacks, vendor tools, and switch firmware varies. Verify with packet captures on the actual equipment.

### Role in Industrial Networks

#### Addressing methods compared

| Method | Determinism | Replacement effort | Infrastructure needed | Typical concerns |
| --- | --- | --- | --- | --- |
| Static (manual) | Highest | Manual re-entry on the new device | None | Human error, duplicate addresses, no central record |
| BOOTP | High (MAC-bound, no lease) | Update the MAC in the BOOTP table | BOOTP/DHCP server or vendor utility | Table edit needed for each replacement; BOOTP must be enabled on the device |
| DHCP with MAC reservation | High | Update the MAC in the reservation | DHCP server | Replacement still needs a server-side edit |
| DHCP with Option 82 (port-based) | High | None if the new device uses the same port | Option-82-capable switch plus server, or a switch acting as the server | Port cabling discipline; switch replacement changes the Remote ID unless configured |
| Vendor discovery protocols (for example, PROFINET DCP) | High | Name-based, often automatic | Controller or engineering tool | Vendor-specific, usually not IP-routable |
| Link-local fallback (169.254.0.0/16) | Low | Not applicable | None | Not suitable as the primary method for controlled systems |

#### Protocol family context

- **EtherNet/IP and CIP:** The Configuration Control attribute of the TCP/IP Interface Object (class 0xF5, attribute 3) selects the start-up configuration source. Bits 0 to 3 select static or stored values (0), BOOTP (1), or DHCP (2). Many EtherNet/IP devices ship with BOOTP or DHCP enabled, and vendors typically provide a BOOTP/DHCP server utility for commissioning.
- **PROFINET:** IP address and device name assignment is normally performed through the Discovery and Configuration Protocol (DCP, EtherType 0x8892), a Layer 2 mechanism. DHCP support is optional and device-dependent.
- **Modbus TCP and generic Ethernet devices:** The protocol has no addressing mechanism, so devices rely on static addresses or DHCP/BOOTP, depending on the vendor.
- **Faulty-device-replacement services:** Some controller platforms combine a DHCP server with a file service such as TFTP or FTP to restore both the IP address and the device parameters to a replacement unit. Industrial switch vendors commonly provide port-based DHCP server features under names such as "DHCP persistence," "port-based DHCP," or "IP-port binding." Exact names and capabilities vary by vendor and firmware.

#### Where the DHCP server lives

| Placement | Advantages | Disadvantages |
| --- | --- | --- |
| Dedicated server in the plant or cell (Purdue Level 3) | Central management, logging, redundancy options | A dependency for device start-up; remote hosting exposes it to WAN or IT outages |
| Controller or PLC with a DHCP server function | Local, tightly coupled to replacement workflows | Limited features and scale; controller load |
| Industrial switch as DHCP server | No external dependency, well suited to port-based assignment | Per-switch configuration; limited policy features |
| IT-managed enterprise DHCP across a firewall | Reuses enterprise tooling | Cross-zone dependency; start-up delay if the conduit is unavailable |

[Inference] For control-critical cells, keeping DHCP service inside the same zone as the devices (in the sense of IEC 62443 zones and conduits) generally reduces start-up dependency on enterprise infrastructure. Validate against your own security architecture.

### Standards and Protocol Lineage

| RFC | Title or topic | Relevance |
| --- | --- | --- |
| RFC 951 | Bootstrap Protocol (BOOTP) | Original message format, UDP ports 67 and 68 |
| RFC 1497 / RFC 1533 | BOOTP vendor information extensions and DHCP options | Superseded by RFC 2132 |
| RFC 1534 | Interoperation between DHCP and BOOTP | How a DHCP server serves BOOTP clients |
| RFC 1542 | Clarifications and extensions for BOOTP | Relay agent behavior and the broadcast flag |
| RFC 2131 | Dynamic Host Configuration Protocol | Core DHCP protocol and client state machine |
| RFC 2132 | DHCP options and BOOTP vendor extensions | Standard option definitions |
| RFC 3046 | DHCP Relay Agent Information Option | Option 82, sub-options 1 and 2 |
| RFC 3118 | Authentication for DHCP messages | Delayed authentication, rarely deployed |
| RFC 3203 | DHCP reconfigure extension | FORCERENEW message |
| RFC 3256 | DOCSIS device class sub-option | Option 82 sub-option 4 |
| RFC 3396 | Encoding long options | Splitting options beyond 255 bytes |
| RFC 3442 | Classless static route option | Option 121 |
| RFC 3527 | Link selection sub-option | Option 82 sub-option 5 |
| RFC 3927 | Dynamic configuration of IPv4 link-local addresses | Fallback addressing |
| RFC 3993 | Subscriber-ID sub-option | Option 82 sub-option 6 |
| RFC 4014 | RADIUS attributes sub-option | Option 82 sub-option 7 |
| RFC 4030 | Authentication sub-option | Option 82 sub-option 8 |
| RFC 4039 | Rapid commit option | Two-message exchange (Option 80) |
| RFC 4243 | Vendor-specific information sub-option | Option 82 sub-option 9 |
| RFC 4361 | Node-specific client identifiers | Client identifier handling |
| RFC 4388 | DHCP leasequery | Query lease state from a server |
| RFC 5010 | Relay agent flags sub-option | Option 82 sub-option 10 |
| RFC 5107 | Server identifier override sub-option | Option 82 sub-option 11 |
| RFC 5227 | IPv4 address conflict detection | ARP probe and announce behavior |
| RFC 6842 | Client identifier option in server replies | Servers echo Option 61 |
| RFC 8415 | DHCPv6 | IPv6 counterpart (a different protocol) |

### BOOTP

#### Purpose and history

BOOTP was designed so that diskless workstations could discover their own IP address and the location of a boot image. A client broadcasts a BOOTREQUEST containing its MAC address, and a server looks it up in a static table and answers with a BOOTREPLY containing the assigned IP address, the server address, and a boot file name. The client then typically downloads its image over TFTP.

BOOTP uses UDP with server port 67 and client port 68. DHCP uses the same ports, which is why a DHCP server can answer BOOTP clients.

#### Message format

BOOTP and DHCP share a fixed 236-byte header. BOOTP appends a 64-byte vendor-specific area (`vend`), for a total of 300 bytes. DHCP replaces that area with a variable-length options field that begins with a 4-byte magic cookie.

| Field | Size (bytes) | Description |
| --- | --- | --- |
| op | 1 | 1 = BOOTREQUEST, 2 = BOOTREPLY |
| htype | 1 | Hardware type (1 = Ethernet) |
| hlen | 1 | Hardware address length (6 for Ethernet) |
| hops | 1 | Incremented by each relay agent |
| xid | 4 | Transaction ID chosen by the client |
| secs | 2 | Seconds since the client began acquisition or renewal |
| flags | 2 | Leftmost bit is the Broadcast flag; remaining bits must be zero |
| ciaddr | 4 | Client IP address, filled only if the client already has a usable address |
| yiaddr | 4 | "Your" IP address, assigned by the server |
| siaddr | 4 | Next-server address (for example, a TFTP server) |
| giaddr | 4 | Relay agent (gateway) IP address |
| chaddr | 16 | Client hardware address, padded |
| sname | 64 | Optional server host name |
| file | 128 | Boot file name |
| options / vend | variable / 64 | DHCP options (after the magic cookie) or BOOTP vendor area |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="640" height="470" font-family="monospace" font-size="12">
<title>BOOTP and DHCP Message Format (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">BOOTP / DHCP Message Format (svg_diagram)</text>
<text x="40" y="44" fill="currentColor">bit 0</text>
<text x="600" y="44" text-anchor="end" fill="currentColor">bit 31</text>
<g fill="none" stroke="currentColor" stroke-width="1.2">
<rect x="40" y="50" width="140" height="30" />
<rect x="180" y="50" width="140" height="30" />
<rect x="320" y="50" width="140" height="30" />
<rect x="460" y="50" width="140" height="30" />
<rect x="40" y="80" width="560" height="30" />
<rect x="40" y="110" width="280" height="30" />
<rect x="320" y="110" width="280" height="30" />
<rect x="40" y="140" width="560" height="30" />
<rect x="40" y="170" width="560" height="30" />
<rect x="40" y="200" width="560" height="30" />
<rect x="40" y="230" width="560" height="30" />
<rect x="40" y="260" width="560" height="60" />
<rect x="40" y="320" width="560" height="40" />
<rect x="40" y="360" width="560" height="50" />
<rect x="40" y="410" width="560" height="50" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="110" y="70">op (1)</text>
<text x="250" y="70">htype (1)</text>
<text x="390" y="70">hlen (1)</text>
<text x="530" y="70">hops (1)</text>
<text x="320" y="100">xid (4) transaction ID</text>
<text x="180" y="130">secs (2)</text>
<text x="460" y="130">flags (2) [B bit | reserved]</text>
<text x="320" y="160">ciaddr (4) client IP</text>
<text x="320" y="190">yiaddr (4) your IP</text>
<text x="320" y="220">siaddr (4) next server IP</text>
<text x="320" y="250">giaddr (4) relay agent IP</text>
<text x="320" y="294">chaddr (16) client hardware address</text>
<text x="320" y="345">sname (64) server host name</text>
<text x="320" y="390">file (128) boot file name</text>
<text x="320" y="432">options (variable): magic cookie 63 82 53 63,</text>
<text x="320" y="450">then TLV options, ending with 0xFF (BOOTP: vend, 64 bytes)</text>
</g>
</svg>

#### Operation

1. **Request:** The client broadcasts a BOOTREQUEST (source 0.0.0.0, destination 255.255.255.255, UDP port 68 to 67) with `op=1`, its `chaddr`, and a random `xid`. If it needs a specific boot file, it places that name in `file`.
2. **Lookup:** The server searches its table for the `chaddr`. There is no pool and no lease, so a match is a permanent mapping.
3. **Reply:** The server sends a BOOTREPLY (`op=2`) with `yiaddr`, `siaddr`, the `file` path, and vendor options. The reply is broadcast or unicast at Layer 2, depending on the Broadcast flag and client capability.
4. **Configuration:** The client configures its interface. A boot-capable client may then fetch its image from `siaddr` using TFTP.
5. **Retransmission:** If no reply arrives, the client retransmits with a randomized backoff, and `secs` increases.

**Relay:** A BOOTP relay agent (RFC 1542) receiving a broadcast request sets `giaddr` to the address of the receiving interface (if `giaddr` is currently zero), increments `hops`, and unicasts the request to the configured server. The server uses `giaddr` to choose the subnet configuration and sends the reply to `giaddr` on port 67. The relay then delivers it to the client.

#### Limitations

- The mapping is static and administratively managed, with no automatic reuse of addresses.
- There is no lease concept, so there is no renewal, expiry, or reclamation.
- The vendor area is only 64 bytes, and there is no message-type field.
- Hosts are identified only by MAC address, with no client identifier option.
- There is no mechanism to release an address.

#### BOOTP in industrial practice

Many industrial devices ship with BOOTP or DHCP enabled by default so that an engineer can assign the first address. A typical workflow with a vendor BOOTP/DHCP utility is:

1. Read the MAC address from the device label.
2. Connect the engineering PC to the same Layer 2 segment and start the BOOTP/DHCP server utility. The tool listens for requests and displays each MAC address it sees.
3. Select the device's request, enter the desired IP address, subnet mask, and gateway, and send the reply.
4. After the device accepts the address, use the tool's option to **disable BOOTP/DHCP** on the device so the address is stored as a static configuration.

If the final step is skipped, the device repeats BOOTP/DHCP on every power-up. This can be intentional (managed addressing) or a source of "my device lost its IP" incidents after a server or tool is removed. Behavior varies by vendor and firmware.

### DHCP

#### Relationship to BOOTP

DHCP (RFC 2131) extends BOOTP while retaining wire compatibility with the same header and ports. The key additions are:

| Feature | BOOTP | DHCP |
| --- | --- | --- |
| Address assignment | Static table only | Manual (reservation), automatic, and dynamic (leased) |
| Lease and renewal | No | Yes (timers T1 and T2) |
| Message types | Request and reply only | DISCOVER, OFFER, REQUEST, DECLINE, ACK, NAK, RELEASE, INFORM |
| Options area | 64-byte vendor area | Variable, at least 312 bytes including the magic cookie |
| Client identification | `chaddr` | `chaddr` or Option 61 client identifier |
| Address reclamation | None | Lease expiry or RELEASE |
| Conflict handling | None | DECLINE, ARP probing, server ping check |
| Standard option set | Limited | RFC 2132 and many extensions |

A DHCP message is recognized by the magic cookie `63 82 53 63` at the start of the options field and by Option 53 (DHCP Message Type). A request without Option 53 is treated as BOOTP (RFC 1534). Because the options field is at least 312 bytes, a DHCP message is at least 548 bytes (236 + 312), and with IP and UDP headers a DHCP datagram is at least 576 bytes.

#### Message types (Option 53)

| Value | Message | Sender | Purpose |
| --- | --- | --- | --- |
| 1 | DHCPDISCOVER | Client | Locate servers |
| 2 | DHCPOFFER | Server | Offer an address and parameters |
| 3 | DHCPREQUEST | Client | Request an offered address, verify a previous address, or renew |
| 4 | DHCPDECLINE | Client | Reject an address (conflict detected) |
| 5 | DHCPACK | Server | Confirm and deliver configuration |
| 6 | DHCPNAK | Server | Reject a request (wrong subnet, expired, or invalid) |
| 7 | DHCPRELEASE | Client | Relinquish an address |
| 8 | DHCPINFORM | Client | Request parameters only (client already has an address) |
| 9 | DHCPFORCERENEW | Server | Force a client to renew (RFC 3203, rarely used) |
| 10 | DHCPLEASEQUERY | Requestor | Query lease state (RFC 4388) |

#### The four-message exchange

The initial acquisition is often abbreviated DORA (Discover, Offer, Request, Acknowledge):

1. **DHCPDISCOVER:** The client broadcasts from 0.0.0.0:68 to 255.255.255.255:67. It may include Option 50 (requested IP), Option 55 (parameter request list), Option 60 (vendor class), and Option 61 (client identifier).
2. **DHCPOFFER:** Each responding server proposes `yiaddr`, a lease time (Option 51), a server identifier (Option 54), and the requested parameters. The server should reserve the offered address temporarily and may probe it with ICMP to check for conflicts.
3. **DHCPREQUEST:** The client selects one offer and broadcasts a REQUEST containing the chosen server's identifier (Option 54) and the requested address (Option 50). The broadcast lets the other servers withdraw their offers.
4. **DHCPACK:** The selected server commits the binding and returns the final configuration. The client should then perform an ARP probe (RFC 5227) before using the address. If a conflict is found, it sends DHCPDECLINE and restarts.

**Addressing details:**

- The client sets the Broadcast flag if it cannot receive unicast IP frames before its IP address is configured. Otherwise the server may unicast the reply to the client's MAC address and `yiaddr`.
- Replies via a relay go from the server to the relay (to `giaddr` on UDP port 67), and then the relay forwards them to the client on UDP port 68.
- A client that already holds a lease and is renewing sends a unicast REQUEST with `ciaddr` filled in. When rebinding, it broadcasts the REQUEST with `ciaddr` filled in.

```mermaid
sequenceDiagram
    participant C as Client (PLC or drive)
    participant R as Relay agent (switch or router)
    participant S as DHCP server
    C->>R: DHCPDISCOVER (broadcast, giaddr 0)
    R->>S: DHCPDISCOVER (unicast, giaddr set, Option 82 added)
    S->>R: DHCPOFFER (to giaddr, Option 82 echoed)
    R->>C: DHCPOFFER (Option 82 removed)
    C->>R: DHCPREQUEST (broadcast, Option 54 and Option 50)
    R->>S: DHCPREQUEST (unicast, Option 82 added)
    S->>R: DHCPACK (Option 82 echoed)
    R->>C: DHCPACK (Option 82 removed)
    Note over C: ARP probe, then bind and start T1 and T2
```

**Retransmission:** RFC 2131 recommends exponential backoff for client retransmissions. The delay starts at about 4 seconds and doubles (4, 8, 16, 32, 64 seconds), capped at 64 seconds, with a random variation of about plus or minus 1 second. A device that misses the first DISCOVER, for example because its switch port was still in a spanning-tree blocking state, can wait several seconds for the next attempt.

#### Client state machine and timers

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> SELECTING: send DISCOVER
    SELECTING --> REQUESTING: receive OFFER, send REQUEST
    REQUESTING --> BOUND: receive ACK
    REQUESTING --> INIT: receive NAK
    BOUND --> RENEWING: T1 expires
    RENEWING --> BOUND: receive ACK
    RENEWING --> REBINDING: T2 expires
    RENEWING --> INIT: receive NAK
    REBINDING --> BOUND: receive ACK
    REBINDING --> INIT: lease expires or NAK
    [*] --> INIT_REBOOT
    INIT_REBOOT --> REBOOTING: send REQUEST with Option 50
    REBOOTING --> BOUND: receive ACK
    REBOOTING --> INIT: NAK or timeout
```

For a lease duration $L$ (Option 51), the default renewal and rebinding timers are:

$$T_1 = 0.5 \times L, \qquad T_2 = 0.875 \times L$$

Servers may override these using Option 58 (renewal time) and Option 59 (rebinding time).

- **BOUND:** The client uses the address.
- **RENEWING (at $T_1$):** The client unicasts a REQUEST to the original server.
- **REBINDING (at $T_2$):** If renewal failed, the client broadcasts a REQUEST to any server.
- **Lease expiry:** The client must stop using the address and return to INIT.
- **INIT-REBOOT:** After a reboot, a client holding a remembered lease may verify it with a broadcast REQUEST (Option 50, no server identifier) instead of performing full discovery.

[Inference] Embedded industrial stacks often do not persist lease state across a power cycle and therefore start from INIT. In that case, the server's reservation or its "same address as last time" behavior determines whether the device gets the same address.

#### Lease design and load

The steady-state renewal load on a server for $N$ clients with lease $L$ is approximately:

$$\lambda_{renew} \approx \frac{N}{T_1} = \frac{2N}{L}$$

For $N = 400$ devices, a lease of 86400 seconds (24 hours) gives about $0.009$ renewals per second, while a lease of 600 seconds gives about $1.3$ renewals per second.

A power-restoration "boot storm" is the case where many devices request addresses at nearly the same time. With $N$ devices and a server sustaining $R$ complete exchanges per second:

$$t_{storm} \approx \frac{N}{R}$$

For $N = 500$ and $R = 100$, that is about 5 seconds of server work. Lost or delayed first messages, caused for example by switch ports that are not yet forwarding, add backoff delays on top of this figure.

Practical lease guidance for industrial networks:

- Use **long leases** (days to infinite) for fixed assets, so a short server outage does not interrupt control devices at renewal.
- Use **short leases** only for transient devices (laptops, contractors, guests), preferably in separate VLANs or pools.
- Use **reservations** for any device that needs a stable address.
- Keep dynamic pools sized with margin above the peak number of transient devices.

#### Allocation mechanisms

| Mechanism | Description | Industrial use |
| --- | --- | --- |
| Manual | The administrator pre-assigns an address to a client identifier (MAC, Option 61, or Option 82 data) | Preferred for controllers, drives, and I/O |
| Automatic | The server assigns a permanent address from a pool | Seldom used deliberately |
| Dynamic | The server assigns a leased address from a pool that can be reclaimed | Engineering laptops, guests, non-critical devices |

#### Common options

| Option | Name | Notes |
| --- | --- | --- |
| 0 | Pad | One byte, no length field |
| 1 | Subnet Mask |  |
| 3 | Router | Default gateway list |
| 6 | Domain Name Server |  |
| 12 | Host Name | Often used by clients to announce their name |
| 15 | Domain Name |  |
| 28 | Broadcast Address |  |
| 42 | NTP Servers | Useful for time-synchronized plants |
| 43 | Vendor-Specific Information | Encapsulated sub-options, vendor-defined |
| 50 | Requested IP Address | Client request or reboot verification |
| 51 | IP Address Lease Time | Seconds |
| 53 | DHCP Message Type | Mandatory in DHCP |
| 54 | Server Identifier | Selects a specific server |
| 55 | Parameter Request List | Options the client wants |
| 57 | Maximum DHCP Message Size |  |
| 58 | Renewal (T1) Time |  |
| 59 | Rebinding (T2) Time |  |
| 60 | Vendor Class Identifier | Client type string, used for server-side classification |
| 61 | Client Identifier | MAC (type 1) or arbitrary string (type 0) |
| 66 | TFTP Server Name | Used for configuration or firmware retrieval |
| 67 | Bootfile Name |  |
| 82 | Relay Agent Information | Inserted by relay agents |
| 119 | Domain Search List |  |
| 121 | Classless Static Route |  |
| 150 | TFTP Server Address | Used widely by IP phones |
| 255 | End | Terminates the options list |

Options are encoded as type, length, value (TLV), with a one-byte code and a one-byte length, except for Pad (0) and End (255). A value longer than 255 bytes is split across multiple instances of the same option (RFC 3396).

**Example**

Raw option encodings from a typical DISCOVER and ACK:

```text
63 82 53 63              magic cookie
35 01 01                 Option 53, length 1, DHCPDISCOVER
3d 07 01 00 1a 2b 3c 4d 5e   Option 61, length 7, type 1 (Ethernet), MAC 00:1a:2b:3c:4d:5e
37 04 01 03 06 2a        Option 55, length 4: request subnet mask, router, DNS, NTP
ff                       End

33 04 00 01 51 80        Option 51, length 4, lease 0x00015180 = 86400 s
```

#### Client identification: chaddr, Option 61, and Option 82

A DHCP server can identify a client by several keys. The choice determines how robust a reservation is when hardware changes:

| Identifier | Source | Survives device replacement? | Notes |
| --- | --- | --- | --- |
| `chaddr` (MAC) | Client | No, new hardware has a new MAC | Default and simplest |
| Option 61 (client identifier) | Client | Yes, if the replacement is configured with the same string (for example, a device name) | Requires per-device configuration; used by some replacement services |
| Option 82 (circuit ID and remote ID) | Network | Yes, if the new device uses the same port | No device configuration needed |
| Option 60 (vendor class) | Client | Not unique | Used for classification, not individual identity |

#### Vendor-specific options and classification

Servers can classify clients by Option 60 and return Option 43, or Options 66 and 67, specific to that device type. This is used to point devices at a configuration server or firmware image.

**Example**

ISC dhcpd classification by vendor class with a vendor sub-option space:

```text
option space VENDORX;
option VENDORX.config-server code 1 = ip-address;

class "vendorx-devices" {
    match if substring (option vendor-class-identifier, 0, 7) = "VendorX";
    vendor-option-space VENDORX;
    option VENDORX.config-server 10.10.0.20;
    next-server 10.10.0.20;
    filename "vendorx-default.cfg";
}
```

The Option 60 string and the Option 43 sub-option layout are defined by each vendor. Consult the device documentation for exact values.

#### DHCP and BOOTP interoperation

When a DHCP server receives a message without Option 53, it treats it as BOOTP (RFC 1534). The server answers with a BOOTREPLY in BOOTP format, assigns an address that is effectively permanent, and sends options within the vendor area. ISC dhcpd, for example, honors BOOTP clients with explicit `host` entries and can also serve dynamic BOOTP from a range when `dynamic-bootp` is configured. This is how a single server can support both older BOOTP-only devices and modern DHCP devices on the same segment.

#### Fallback behavior

If no DHCP server answers, behavior depends on the device:

- Continue retrying indefinitely (common in controllers and drives).
- Fall back to a stored static address or a vendor default address.
- Self-assign a link-local 169.254.0.0/16 address (RFC 3927).
- Wait for an engineering tool or controller to assign an address through a vendor protocol.

Because behavior varies, document the fallback of every device model in the commissioning procedure, and verify what happens during a DHCP server outage.

#### DHCP for IPv6 (summary)

DHCPv6 (RFC 8415) is a separate protocol on UDP ports 546 (client) and 547 (server), using multicast addresses and DUIDs instead of the BOOTP header. It does not provide a default gateway, which comes from Router Advertisements. The relay-agent equivalents of Option 82 are the Interface-ID option (RFC 8415) and the Remote-ID option (RFC 4649). Most current industrial endpoints still rely on IPv4, so IPv4 DHCP and BOOTP remain the primary concern.

### DHCP Option 82

#### Purpose

DHCP identifies a client only by information the client supplies, and that information can be spoofed, changed, or unavailable. Option 82 lets the network add trusted location information: which relay agent and which port the request came from. This enables:

- **Port-based address assignment:** the device on port X always receives address Y.
- **Plug-and-play replacement:** swapping a device in place requires no server edits.
- **Policy and accounting:** servers can apply options, classes, or limits per port or per switch.
- **Security:** servers and switches can distinguish client-supplied data from infrastructure-supplied data.

#### Encoding

Option 82 is a standard DHCP option (code 82) containing a series of sub-options, each with its own one-byte code and one-byte length. The total Option 82 length is limited to 255 bytes.

| Sub-option | Name | RFC | Description |
| --- | --- | --- | --- |
| 1 | Agent Circuit ID | 3046 | Identifies the circuit (port, VLAN, or logical interface) on which the request arrived |
| 2 | Agent Remote ID | 3046 | Identifies the relay agent or remote end (for example, switch MAC address or name) |
| 4 | DOCSIS Device Class | 3256 | Cable-modem related |
| 5 | Link Selection | 3527 | Specifies the subnet when the relay's `giaddr` is not the client-facing address |
| 6 | Subscriber-ID | 3993 | Stable subscriber identifier |
| 7 | RADIUS Attributes | 4014 | Authentication-related attributes from the access network |
| 8 | Authentication | 4030 | Authenticates the relay agent information (rarely implemented) |
| 9 | Vendor-Specific Information | 4243 | Vendor-defined data |
| 10 | Relay Agent Flags | 5010 | Flags such as unicast or broadcast indication |
| 11 | Server Identifier Override | 5107 | Lets the relay intercept renewals |

RFC 3046 does not mandate the internal format of the Circuit ID and Remote ID values. Each vendor chooses an encoding, and most platforms allow it to be customized.

**Example**

Raw bytes of an Option 82 with typical Cisco-style default values (VLAN 10, module 0, port 0, and a switch MAC address of 00:1a:2b:3c:4d:5e):

```text
52 12                          Option 82, length 18
   01 06                       Sub-option 1 (Circuit ID), length 6
      00 04 00 0a 00 00        type 0, length 4, VLAN 0x000a, module 0, port 0
   02 08                       Sub-option 2 (Remote ID), length 8
      00 06 00 1a 2b 3c 4d 5e  type 0, length 6, switch MAC
```

[Inference] The module and port numbering in the default Circuit ID is commonly zero-based, but it varies by platform and software release. Always confirm by capturing a real request from a known port.

#### Insertion, echo, and removal

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="monospace" font-size="12">
<title>Option 82 Insertion and Removal (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Option 82 Insertion and Removal (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="1.2">
<rect x="20" y="40" width="140" height="50" />
<rect x="270" y="40" width="160" height="50" />
<rect x="540" y="40" width="140" height="50" />
<line x1="90" y1="90" x2="90" y2="310" stroke-dasharray="4 4" />
<line x1="350" y1="90" x2="350" y2="310" stroke-dasharray="4 4" />
<line x1="610" y1="90" x2="610" y2="310" stroke-dasharray="4 4" />
<line x1="90" y1="140" x2="348" y2="140" marker-end="url(#arr)" />
<line x1="352" y1="190" x2="608" y2="190" marker-end="url(#arr)" />
<line x1="608" y1="240" x2="352" y2="240" marker-end="url(#arr)" />
<line x1="348" y1="290" x2="92" y2="290" marker-end="url(#arr)" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="90" y="62">Client</text>
<text x="90" y="78">(PLC, drive)</text>
<text x="350" y="62">Relay agent / snooping</text>
<text x="350" y="78">switch, port Gi1/0/1</text>
<text x="610" y="62">DHCP</text>
<text x="610" y="78">server</text>
<text x="219" y="132">1 DISCOVER (no Option 82)</text>
<text x="480" y="182">2 DISCOVER + Option 82</text>
<text x="480" y="204" font-size="11">circuit-id, remote-id</text>
<text x="480" y="232">3 OFFER + Option 82 (echoed)</text>
<text x="219" y="282">4 OFFER (Option 82 removed)</text>
</g>
</svg>

Key rules from RFC 3046:

- The relay agent adds Option 82 to client-to-server messages and strips it from server-to-client messages before delivery.
- A server that understands Option 82 must echo it unchanged in its reply, so the relay can use it to choose the correct egress port.
- If a relay receives a client message that already contains Option 82, its policy can be to replace, keep, or drop it. (In Cisco IOS this is `ip dhcp relay information policy`.)
- The relay agent must not grow a message beyond the maximum size or MTU. If it cannot fit Option 82, it forwards without it or drops the message, depending on the implementation.

#### Layer 3 relay versus Layer 2 insertion

| Mode | Where | `giaddr` | Notes |
| --- | --- | --- | --- |
| Layer 3 relay | Router or Layer 3 switch (SVI with a helper address) | Set to the client-facing interface address | Forwards to a server on another subnet; Option 82 added by the relay |
| Layer 2 insertion (DHCP snooping) | Access switch with snooping | Left at 0.0.0.0 | Frame remains a broadcast; Option 82 added by the access switch; commonly seen in industrial cells |

A frequent integration problem: a Layer 3 device or server that receives a request with Option 82 present and `giaddr` equal to 0.0.0.0 may treat it as an invalid, untrusted packet and drop it. For example, Cisco routers and Layer 3 switches by default drop such packets unless configured to trust them (`ip dhcp relay information trust-all` or the per-interface trust form). Servers that act on Option 82 must be reachable by the relay or configured to accept it.

#### Server processing

```mermaid
flowchart TD
    A[DHCP request arrives] --> B{giaddr set?}
    B -- Yes --> C[Select subnet by giaddr]
    B -- No --> D[Select subnet by receiving interface]
    C --> E{Option 82 present?}
    D --> E
    E -- Yes --> F{Circuit-ID and Remote-ID match a reservation or class?}
    E -- No --> G{MAC or Client-ID match a reservation?}
    F -- Yes --> H[Assign mapped address]
    F -- No --> G
    G -- Yes --> H
    G -- No --> I{Dynamic pool free?}
    I -- Yes --> J[Assign from pool]
    I -- No --> K[No offer, log pool exhaustion]
    H --> L[Reply and echo Option 82 unchanged]
    J --> L
```

#### Port-based assignment on a DHCP server

Because the Circuit ID is only unique within one relay agent, a robust mapping uses both the Remote ID (which switch) and the Circuit ID (which port). Single-switch deployments may use the Circuit ID alone, particularly when each switch has its own VLAN and subnet.

**Example**

ISC dhcpd: pin a single address to one port of one switch using a class and a one-address pool:

```text
class "cell1-sw1-port1" {
    match if option agent.remote-id  = 00:06:00:1a:2b:3c:4d:5e and
             option agent.circuit-id = 00:04:00:0a:00:00;
}

subnet 10.10.10.0 netmask 255.255.255.0 {
    option routers 10.10.10.1;
    option subnet-mask 255.255.255.0;
    default-lease-time 604800;
    max-lease-time 604800;

    pool {
        allow members of "cell1-sw1-port1";
        range 10.10.10.11;
    }
}
```

A simpler form for a single switch uses the Circuit ID as the host identifier (ISC DHCP 4.1 or later):

```text
host cell1-drive-port1 {
    host-identifier option agent.circuit-id 00:04:00:0a:00:00;
    fixed-address 10.10.10.11;
}
```

**Example**

Kea DHCPv4 with the flex-id hook, combining Remote ID and Circuit ID into a single identifier:

```json
{
  "Dhcp4": {
    "interfaces-config": { "interfaces": [ "eth1" ] },
    "lease-database": { "type": "memfile", "lfc-interval": 3600 },
    "valid-lifetime": 604800,
    "hooks-libraries": [
      {
        "library": "/usr/lib/kea/hooks/libdhcp_flex_id.so",
        "parameters": {
          "identifier-expression": "concat(relay4[2].hex, relay4[1].hex)",
          "replace-client-id": false
        }
      }
    ],
    "host-reservation-identifiers": [ "flex-id", "hw-address" ],
    "subnet4": [
      {
        "id": 10,
        "subnet": "10.10.10.0/24",
        "option-data": [ { "name": "routers", "data": "10.10.10.1" } ],
        "pools": [ { "pool": "10.10.10.200 - 10.10.10.250" } ],
        "reservations": [
          {
            "flex-id": "00:06:00:1a:2b:3c:4d:5e:00:04:00:0a:00:00",
            "ip-address": "10.10.10.11"
          }
        ]
      }
    ]
  }
}
```

Paths, hook availability, and accepted reservation identifier encodings depend on the Kea version and packaging. Consult the Kea flex-id hook documentation for your release.

Windows Server DHCP supports policies whose conditions can match Relay Agent Information (Circuit ID, Remote ID, Subscriber ID), allowing port-based option assignment, while per-address pinning is typically done with MAC reservations. Verify the capabilities for your Windows Server version.

#### Switch acting as DHCP server (port-based allocation)

Many industrial switches can serve DHCP themselves and bind an address to a physical port, eliminating the external server. On Cisco platforms this feature is called DHCP server port-based address allocation.

**Example**

```text
! Cisco IOS style (syntax varies by platform and release)
ip dhcp use subscriber-id client-id
ip dhcp subscriber-id interface-name
!
interface GigabitEthernet1/0/1
 description Drive_A1
 ip dhcp server use subscriber-id client-id
!
ip dhcp pool CELL1-PORTS
 network 10.10.10.0 255.255.255.0
 default-router 10.10.10.1
 address 10.10.10.11 client-id Gi1/0/1 ascii
 reserved-only
```

The `client-id` string must match the interface name format the switch generates. Other vendors implement the same idea with different configuration models, such as per-port tables or per-port pools.

#### Making Option 82 survive switch replacement

By default the Remote ID is often the switch's own MAC address. If the switch fails and is replaced, the Remote ID changes and every port-based reservation stops matching. To avoid this:

- Configure a **custom Remote ID string**, such as a logical switch name (for example, `CELL1-SW01`).
- Configure a **custom Circuit ID string** per port where the platform supports it, so the identifier is a human-meaningful port label.
- Store the intended Remote ID and Circuit ID values in the device inventory so the server mapping can be rebuilt.

**Example**

```text
! Cisco IOS style (syntax varies by platform and release)
ip dhcp snooping information option format remote-id string CELL1-SW01
!
interface GigabitEthernet1/0/1
 ip dhcp snooping vlan 10 information option format-type circuit-id string DRIVE-A1
```

[Inference] When custom strings are configured, some platforms encode them without the type and length prefix bytes seen in the default format. Capture a request to confirm the exact bytes the server will receive and match them accordingly.

#### Decoding Option 82 in a script

**Example**

```python
SUBOPTS = {
    1: "Agent Circuit ID", 2: "Agent Remote ID", 4: "DOCSIS Device Class",
    5: "Link Selection", 6: "Subscriber-ID", 7: "RADIUS Attributes",
    8: "Authentication", 9: "Vendor-Specific Information",
    10: "Relay Agent Flags", 11: "Server Identifier Override",
}

def parse_option82(option_bytes: bytes) -> dict:
    assert option_bytes[0] == 82, "not Option 82"
    body = option_bytes[2:2 + option_bytes[1]]
    subs, i = {}, 0
    while i + 2 <= len(body):
        code, length = body[i], body[i + 1]
        subs[code] = body[i + 2:i + 2 + length]
        i += 2 + length
    return subs

raw = bytes.fromhex("5212" "01060004000a0000" "02080006001a2b3c4d5e")
subs = parse_option82(raw)
print(f"Option 82 (len={raw[1]})")
for code, val in subs.items():
    print(f"  Sub-option {code} ({SUBOPTS.get(code, 'Unknown')}): {val.hex()}")
    if code == 1 and len(val) == 6 and val[0] == 0 and val[1] == 4:
        print(f"    -> Cisco-style: VLAN={int.from_bytes(val[2:4], 'big')} "
              f"module={val[4]} port={val[5]}")
    if code == 2 and len(val) == 8 and val[0] == 0 and val[1] == 6:
        print("    -> Cisco-style: switch MAC=" + ":".join(f"{b:02x}" for b in val[2:]))
```

**Output**

```text
Option 82 (len=18)
  Sub-option 1 (Agent Circuit ID): 0004000a0000
    -> Cisco-style: VLAN=10 module=0 port=0
  Sub-option 2 (Agent Remote ID): 0006001a2b3c4d5e
    -> Cisco-style: switch MAC=00:1a:2b:3c:4d:5e
```

The Cisco-style interpretation applies only to that vendor's default format. Other platforms use different layouts.

### Design Patterns and Best Practices

#### Addressing plan

- Reserve address blocks by function (controllers, drives, I/O, HMI, network gear, dynamic) and keep dynamic pools small and separate from reserved ranges.
- Exclude infrastructure and statically configured addresses from pools to prevent conflicts.
- Use one VLAN and subnet per cell or functional zone, which also bounds DHCP broadcast domains.
- Keep a documented mapping of device to switch, port, Circuit ID, Remote ID, and address.

#### Choosing the identifier

| Situation | Recommended identifier |
| --- | --- |
| Fixed device that is rarely replaced | MAC reservation |
| Frequently swapped devices (drives, I/O, remote racks) | Option 82 port-based |
| Devices with a configurable name and a replacement service | Option 61 or the vendor's service |
| Laptops and transient devices | Dynamic pool with short leases |

#### Start-up and availability

- **Edge ports:** Enable fast port transition on access ports (for example, PortFast or an RSTP edge port setting) so the first DISCOVER is not lost while the port is blocking. Do not enable it on inter-switch links.
- **Boot storms:** After a plant-wide power restoration, many devices request addresses at once. Provision server capacity and consider staggered start-up of device groups.
- **Server redundancy:** Use a supported failover or high-availability mechanism. ISC DHCP failover, Kea high availability, and Windows Server DHCP failover are examples. Alternatively, run a redundant pair with split scopes (reservations must be duplicated on both).
- **Ring and redundant topologies:** During ring reconvergence (for example, RSTP, MRP, or DLR), DHCP frames can be lost. Retransmissions cover short gaps, but long reconvergence may delay devices at start-up. [Inference] Test DHCP behavior during ring recovery for your protocol and topology.
- **Persistence:** Store server leases and reservations in persistent storage. On snooping switches, keep the binding database in non-volatile memory so bindings survive a reboot.
- **Fallback plan:** Document what each device does when no server answers, and confirm that cyclic communications are not allowed to start with an unintended default address.

#### Lease policy

- Long leases for fixed assets reduce the effect of short server outages.
- If a device never renews correctly, a reservation plus a long lease limits risk.
- Avoid very short leases on large device populations, since the renewal rate $2N/L$ grows as $L$ shrinks.

#### Operational procedures

1. Pre-stage reservations before field installation.
2. Verify that BOOTP/DHCP is enabled on each new device and disabled where static configuration is intended.
3. After installation, confirm that the lease table shows the expected device on the expected port.
4. Test a replacement: swap a device on a non-critical port and confirm that the new device receives the same address without server changes.
5. Record a capture of a known-good DISCOVER and ACK for each device model as a reference.

### Security Considerations

BOOTP and DHCP rely on broadcast and trust the first valid answer. RFC 3118 defines authentication, but it is rarely deployed, and the Option 82 authentication sub-option (sub-option 8) is likewise rarely implemented. Industrial environments are therefore protected primarily by switch features and architecture.

| Threat | Description | Mitigation |
| --- | --- | --- |
| Rogue DHCP server | A device answers requests with a wrong address, gateway, or DNS server | DHCP snooping with trusted ports only toward legitimate servers |
| DHCP starvation | An attacker floods requests with spoofed MAC addresses to exhaust the pool | Port security, snooping rate limits, MAC verification |
| Spoofed Option 82 | A client inserts a forged Option 82 to obtain a privileged address | Drop client-originated Option 82 on untrusted ports; do not allow untrusted Option 82 |
| ARP spoofing after assignment | An attacker poisons ARP for assigned addresses | Dynamic ARP Inspection using the snooping binding table |
| IP spoofing | An attacker sources traffic from another device's address | IP Source Guard using bindings |
| Unauthorized device on a port | A rogue endpoint is plugged into a port-based mapping | 802.1X or MAC authentication, physical port security, disabling unused ports |
| Server compromise | An attacker changes reservations or options | Hardened server, restricted management, change control, logging |

**Example**

DHCP snooping with Option 82 on an access switch (Cisco IOS style, syntax varies by platform and release):

```text
ip dhcp snooping
ip dhcp snooping vlan 10,20
ip dhcp snooping information option
no ip dhcp snooping information option allow-untrusted
ip dhcp snooping database flash:dhcp-snooping.db
!
interface GigabitEthernet1/0/48
 description Uplink to distribution and DHCP server
 ip dhcp snooping trust
!
interface range GigabitEthernet1/0/1 - 24
 description Device access ports
 ip dhcp snooping limit rate 15
 spanning-tree portfast
```

Notes:

- Snooping drops server-type messages (OFFER, ACK, NAK) arriving on untrusted ports.
- By default, snooping verifies that the source MAC address matches the client hardware address in DHCP requests.
- By default, packets that arrive on an untrusted port already carrying Option 82 are dropped, and the `allow-untrusted` command reverses this.
- Whether Option 82 insertion is on by default depends on the platform and release.

Sticky-MAC port security conflicts with fast device replacement, since a replacement device has a different MAC address. Weigh this trade-off against Option 82 port-based replacement workflows.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device never gets an address | DHCP/BOOTP disabled on the device, port blocking, VLAN mismatch, server unreachable | Check link and VLAN, capture on the access port, confirm the device setting |
| DISCOVER seen, no OFFER | No scope for the subnet, relay not configured, pool exhausted, no matching reservation with `reserved-only` | Check the server log and scope, confirm the helper address and `giaddr` |
| OFFER seen, REQUEST not sent | Client rejected the offer (conflict, wrong subnet, option problems) | Check for DECLINE, ARP conflicts, and required options |
| Relay path fails only when snooping is enabled | Upstream device drops packets with Option 82 and `giaddr` 0 | Configure the upstream device to trust Option 82 or insert via a true relay |
| Wrong address for a port | Circuit ID or Remote ID mismatch, zero-based versus one-based port numbers, custom format differs | Decode actual Option 82 bytes from a capture and match exactly |
| Replacement device gets a dynamic address | Mapping tied to MAC, port changed, Option 82 not inserted | Check the port, check the reservation type, enable Option 82 insertion |
| Port-based mapping broken after switch swap | Remote ID was the old switch's MAC | Use a custom Remote ID string and update the mapping |
| Duplicate address | Static device inside the pool range, stale reservation | Exclude static ranges, audit with ARP scans |
| Devices lose address after server outage | Short leases or devices that do not retain state | Lengthen leases, add redundancy, verify device fallback |
| Intermittent failures after power restoration | Boot storm, port transition delay | Enable edge port fast transition, size the server, stagger start-up |
| Server ignores Option 82 | Feature not enabled or option not recognized | Confirm the server version and configuration syntax |

#### Packet capture

Wireshark display filters (field names can vary by Wireshark version):

```text
dhcp                         DHCP and BOOTP traffic (older versions use "bootp")
dhcp.option.type == 82       Packets containing Option 82
dhcp.option.dhcp == 1        DISCOVER messages (Option 53 value 1)
dhcp.hw.mac_addr == 00:1a:2b:3c:4d:5e   Specific client
```

Command-line capture:

```bash
sudo tcpdump -i eth0 -n -vvv -e 'udp and (port 67 or port 68)'
```

**Output**

An annotated, simplified trace of a request crossing a relay:

```text
1  10.10.10.1  -> 10.10.0.10  DHCP Discover  xid=0x3903f326 chaddr=00:1d:9c:aa:bb:cc
                               giaddr=10.10.10.1 hops=1
                               Option 82: circuit-id=0004000a0000 remote-id=0006001a2b3c4d5e
2  10.10.0.10  -> 10.10.10.1  DHCP Offer     xid=0x3903f326 yiaddr=10.10.10.11
                               Option 51: 604800  Option 54: 10.10.0.10
                               Option 82 echoed unchanged
3  10.10.10.1  -> 10.10.0.10  DHCP Request   xid=0x3903f326 Option 50: 10.10.10.11
                               Option 54: 10.10.0.10  Option 82 present
4  10.10.0.10  -> 10.10.10.1  DHCP ACK       xid=0x3903f326 yiaddr=10.10.10.11
```

Capture at three points when diagnosing: on the client side of the relay (no Option 82 expected), between the relay and the server (Option 82 expected), and at the server's interface.

#### Validation tools

- **Linux client test:** `sudo dhclient -v eth0` (or the distribution's equivalent) shows the exchange from the client's perspective.
- **Server configuration check:** `dhcpd -t -cf /etc/dhcp/dhcpd.conf` for ISC DHCP, and `kea-dhcp4 -t /etc/kea/kea-dhcp4.conf` for Kea.
- **Lease inspection:** the server's lease file or lease database, and, for snooping switches, the binding table (on Cisco IOS, `show ip dhcp snooping binding`).
- **Lab replication:** reproduce the topology with the same switch model and firmware, because Option 82 formats and relay behavior are implementation-specific.

#### Windows DHCP reservation example

**Example**

```powershell
Add-DhcpServerv4Reservation -ScopeId 10.10.10.0 -IPAddress 10.10.10.11 `
    -ClientId "00-1A-2B-3C-4D-5E" -Name "Drive-A1" -Description "Cell 1 drive"
```

This reserves an address by MAC. For Option 82-based logic on Windows, use DHCP policies with Relay Agent Information conditions and verify the supported syntax in your server version.

**Conclusion**

BOOTP provides static MAC-to-address mapping and remains relevant because many industrial devices still support it for first-time configuration. DHCP generalizes it with leases, options, and a state machine, and it is the common basis for managed addressing at scale. Option 82 adds the physical location (switch and port) to a request, which turns a DHCP service into a location-aware addressing system that supports plug-and-play device replacement. A reliable industrial deployment combines these protocols with long leases or reservations, edge-port tuning, server redundancy, DHCP snooping, and documented, tested replacement procedures. Because identifier formats, relay behavior, and device fallback differ across vendors and firmware, verify each design with packet captures on the actual equipment.

**Related Topics**

- DHCP snooping, Dynamic ARP Inspection, and IP Source Guard
- Vendor-specific address assignment and replacement services (PROFINET DCP, EtherNet/IP device replacement)
- TFTP and FTP for configuration and firmware distribution
- IPv4 address conflict detection and link-local addressing
- DHCP failover and high-availability designs (ISC, Kea, Windows)
- DHCPv6 relay options (Interface-ID and Remote-ID)
- IEC 62443 zones and conduits for network services
- Layer 2 redundancy (RSTP, MRP, DLR) and its effect on start-up traffic
- Network access control for industrial endpoints (802.1X, MAC authentication bypass)
- Network inventory and IP address management (IPAM) for OT