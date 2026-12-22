## Modbus over UDP and Other Transports


### Transport Independence of Modbus

Modbus separates the **application layer** from the **transport framing**. The application layer defines the function codes, the data model (coils, discrete inputs, input registers, holding registers), and the exception model. These are carried in a **Protocol Data Unit (PDU)** of at most 253 bytes. A transport adds addressing, delimiting, and error detection around the PDU to form an **Application Data Unit (ADU)**.

Because the PDU is transport-neutral, the same request such as "read 3 holding registers from address 107" can travel over a serial line, a TCP stream, a TLS-protected stream, or a UDP datagram. Only the ADU wrapper changes. This is what makes protocol gateways and tunnels possible, and it is also why several informal variants exist beyond the formally specified ones.

**Key Points**

- Formally specified transports: Modbus over Serial Line (RTU and ASCII), Modbus Messaging on TCP/IP (MBAP over TCP, port 502), and Modbus/TCP Security (TLS, port 802).
- Informal, vendor-specific variants: MBAP over UDP, RTU over UDP, and RTU over TCP.
- Proprietary legacy transport: Modbus Plus.
- Transparent bit-pipe media (radio, cellular modems, Bluetooth or Wi-Fi serial bridges, fiber converters) carry serial Modbus unchanged but alter its timing behavior.

### Transport Variants at a Glance

| Variant | Transport | Port or Medium | Integrity | Standardization |
| --- | --- | --- | --- | --- |
| Modbus RTU | Serial (RS-232, RS-485) | Asynchronous serial, 8-bit characters | CRC-16 | Modbus over Serial Line specification |
| Modbus ASCII | Serial | Asynchronous serial, 7-bit characters | LRC | Modbus over Serial Line specification |
| Modbus TCP | TCP | 502 | TCP checksum, Ethernet FCS | Modbus Messaging on TCP/IP Implementation Guide |
| Modbus/TCP Security | TLS over TCP | 802 | TLS | Modbus/TCP Security protocol specification |
| MBAP over UDP | UDP | Commonly 502 (informal) | UDP checksum | Not part of the Modbus specification |
| RTU over UDP | UDP | Vendor-chosen | CRC-16 inside the datagram | Not part of the Modbus specification |
| RTU over TCP | TCP | Vendor-chosen | CRC-16 inside the stream | De facto, vendor-specific |
| Modbus Plus | Token-passing LAN | Proprietary twisted-pair network | Link-layer checks | Proprietary (Schneider Electric / Modicon) |

### Layered View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 390" width="820" height="390" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Modbus Transport Variants over a Common Application Layer (svg_diagram)</title>
<rect x="0" y="0" width="820" height="390" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Modbus Transport Variants (svg_diagram)</text>
<rect x="120" y="45" width="580" height="65" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="410" y="70" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Modbus Application Layer</text>
<text x="410" y="90" text-anchor="middle" font-size="12" fill="#111111">Function codes, data model, exceptions: the PDU (max 253 bytes)</text>
<rect x="15" y="155" width="125" height="95" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="77" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Serial RTU</text>
<text x="77" y="198" text-anchor="middle" font-size="11" fill="#111111">Addr + PDU</text>
<text x="77" y="214" text-anchor="middle" font-size="11" fill="#111111">+ CRC-16</text>
<text x="77" y="236" text-anchor="middle" font-size="10" fill="#111111">specified</text>
<rect x="147" y="155" width="125" height="95" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="209" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Serial ASCII</text>
<text x="209" y="198" text-anchor="middle" font-size="11" fill="#111111">":" Addr PDU</text>
<text x="209" y="214" text-anchor="middle" font-size="11" fill="#111111">LRC CR LF</text>
<text x="209" y="236" text-anchor="middle" font-size="10" fill="#111111">specified</text>
<rect x="279" y="155" width="125" height="95" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="341" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">MBAP / TCP</text>
<text x="341" y="198" text-anchor="middle" font-size="11" fill="#111111">MBAP + PDU</text>
<text x="341" y="214" text-anchor="middle" font-size="11" fill="#111111">port 502</text>
<text x="341" y="236" text-anchor="middle" font-size="10" fill="#111111">specified</text>
<rect x="411" y="155" width="125" height="95" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="473" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">MBAP / TLS</text>
<text x="473" y="198" text-anchor="middle" font-size="11" fill="#111111">TLS records</text>
<text x="473" y="214" text-anchor="middle" font-size="11" fill="#111111">port 802</text>
<text x="473" y="236" text-anchor="middle" font-size="10" fill="#111111">specified</text>
<rect x="543" y="155" width="125" height="95" rx="6" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="605" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">MBAP / UDP</text>
<text x="605" y="198" text-anchor="middle" font-size="11" fill="#111111">1 datagram =</text>
<text x="605" y="214" text-anchor="middle" font-size="11" fill="#111111">MBAP + PDU</text>
<text x="605" y="236" text-anchor="middle" font-size="10" fill="#111111">informal</text>
<rect x="675" y="155" width="130" height="95" rx="6" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="740" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">RTU over TCP/UDP</text>
<text x="740" y="198" text-anchor="middle" font-size="11" fill="#111111">Addr + PDU</text>
<text x="740" y="214" text-anchor="middle" font-size="11" fill="#111111">+ CRC-16, no MBAP</text>
<text x="740" y="236" text-anchor="middle" font-size="10" fill="#111111">de facto tunnel</text>
<line x1="300" y1="110" x2="77" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="340" y1="110" x2="209" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="380" y1="110" x2="341" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="440" y1="110" x2="473" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="480" y1="110" x2="605" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="520" y1="110" x2="740" y2="153" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<rect x="15" y="285" width="257" height="45" rx="6" fill="#f0f0f0" stroke="#666666" stroke-width="1.5" />
<text x="143" y="312" text-anchor="middle" font-size="12" fill="#111111">RS-232 / RS-485 / radio / modem</text>
<rect x="279" y="285" width="526" height="45" rx="6" fill="#f0f0f0" stroke="#666666" stroke-width="1.5" />
<text x="542" y="312" text-anchor="middle" font-size="12" fill="#111111">TCP or UDP over IP over Ethernet / Wi-Fi / cellular</text>
<text x="410" y="360" text-anchor="middle" font-size="12" fill="#111111">Green = formally specified. Orange = informal or vendor-specific. Same PDU in every case.</text>
</svg>

### ADU Layouts by Transport

| Transport | ADU layout | Delimiting method |
| --- | --- | --- |
| RTU | `Address (1)` · `PDU` · `CRC (2, low byte first)` | Silent interval of at least 3.5 character times |
| ASCII | `":"` · `Address (2 hex chars)` · `PDU (hex chars)` · `LRC (2 hex chars)` · `CR LF` | Start character `:` and end characters CR LF |
| TCP | `MBAP (7)` · `PDU` | MBAP Length field in the TCP byte stream |
| TLS | MBAP + PDU carried inside TLS records | MBAP Length field inside the decrypted stream |
| MBAP over UDP | `MBAP (7)` · `PDU` in one datagram | Datagram boundary (MBAP Length still present) |
| RTU over UDP | `Address (1)` · `PDU` · `CRC (2)` in one datagram | Datagram boundary |
| RTU over TCP | `Address (1)` · `PDU` · `CRC (2)` in the stream | No standard; function-code length prediction or timing |

The MBAP header contains a 2-byte Transaction Identifier, a 2-byte Protocol Identifier (0 for Modbus), a 2-byte Length (Unit ID plus PDU), and a 1-byte Unit Identifier.

---

### Modbus over UDP

#### Status and Framing Variants

Modbus over UDP is **not part of the Modbus specification**. Implementations are vendor-specific, and two framings are in use. Some devices expect MBAP framing inside UDP packets while others expect RTU frames, so client libraries often support both and recommend trying each when unsure. Reference summaries describe UDP on port 502 as rare, informal, and used where occasional packet loss is acceptable. [github](https://github.com/failhunterby/modbus)[industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/modbus-protocol-reference-rtu-tcp-function-codes-registers)

| Framing | Datagram contents | Notes |
| --- | --- | --- |
| MBAP over UDP | MBAP header + PDU | Same ADU as Modbus TCP, which makes migration between the two simple |
| RTU over UDP | Address + PDU + CRC | Keeps the serial ADU, often used by serial-to-Ethernet bridges |

A device's documentation must state which framing, and on which UDP port, it expects. The two are not interoperable, and a mismatch usually produces silence rather than an error.

#### What Changes Relative to TCP

| Property | TCP | UDP |
| --- | --- | --- |
| Connection setup | Three-way handshake before the first request | None |
| Message boundaries | None (byte stream, needs MBAP Length parsing) | Preserved (one datagram is one ADU) |
| Delivery | Reliable, ordered, retransmitted by the stack | Best effort: loss, duplication, and reordering possible |
| Flow and congestion control | Provided | None |
| Per-client state in the device | Socket per connection, often limited to a handful | Single socket serves all clients |
| Pipelining | Multiple outstanding transactions per connection | Multiple outstanding datagrams, but ordering is not guaranteed |
| Broadcast and multicast | Not possible | Possible at the IP layer |
| Secure variant | TLS (Modbus/TCP Security) | No standardized secure variant |
| Typical use | Default for Ethernet Modbus | Niche: constrained devices, fast polling where stale data is worthless, link-local discovery |

#### Datagram Sizing

A Modbus ADU is at most 260 bytes (7-byte MBAP plus a 253-byte PDU). The largest IPv4 UDP payload that fits a standard 1500-byte Ethernet MTU without fragmentation is:

$$1500 - 20 - 8 = 1472\ \text{bytes}$$

so every Modbus datagram fits in a single unfragmented packet. Fragmentation is not a concern, and there is no reassembly problem as there can be with large UDP application payloads.

#### Reliability Engineering

UDP leaves reliability to the client. A robust UDP client needs:

1. **Transaction matching**: send a Transaction ID, accept only a response whose Transaction ID, Protocol ID, Length, and source address match.
2. **Timeouts**: choose $T_{to} \approx RTT_{max} + T_{server}$ (worst-case network round trip plus device processing time).
3. **Retries**: resend after a timeout, up to a configured maximum.
4. **Stale and duplicate suppression**: discard responses that do not match the awaited transaction.
5. **Idempotency discipline**: understand which requests are safe to repeat.

If each direction loses a datagram independently with probability $\ell$, one attempt succeeds with probability $(1-\ell)^2$, and with $R$ retries the transaction succeeds with probability:

$$P_{success} = 1 - \left(1 - (1-\ell)^2\right)^{R+1}$$

**Example**

For $\ell = 2\%$ per direction, one attempt succeeds with probability 0.9604. The overall success probability is 96.04% with no retries, 99.84% with one retry, and 99.994% with two retries. Retries buy a large reliability gain on mildly lossy links, but each retry adds up to one timeout of latency.

#### Idempotency and Retries

A retry may cause the device to execute a request twice when the request arrived but its response was lost.

| Operation | Safe to repeat? | Reason |
| --- | --- | --- |
| Read coils, discrete inputs, registers (`0x01`–`0x04`) | Yes | No state change |
| Write single coil or register (`0x05`, `0x06`) | Yes | Sets an absolute value |
| Write multiple coils or registers (`0x0F`, `0x10`) | Yes | Sets absolute values |
| Mask write register (`0x16`) | Yes | The same masks give the same result when reapplied |
| Read/write multiple registers (`0x17`) | Yes for the write part | Writes absolute values, but the read part may reflect the first write |
| Vendor command or trigger registers (for example, "pulse output" or "increment") | **No** | Each write may cause a new action |
| Diagnostics that clear counters or logs (`0x08`, `0x0C` subfunctions) | Caution | A retry may clear data before it is read |

For devices with non-idempotent registers, either avoid UDP, use a TCP connection, or design the register map around absolute commands (for example, a sequence number the device compares before acting). [Inference: whether a given device deduplicates by Transaction ID varies and is rarely documented.]

#### Security Considerations

UDP has no handshake, so a source address can be forged by an attacker on a network that does not filter spoofed traffic. Two consequences follow.

- **Unauthenticated writes**: a single spoofed datagram can change a register, with no connection to hijack. Modbus has no authentication at the application layer.
- **Reflection and amplification**: a short request can trigger a much larger response sent to a forged victim address. For a maximum-size read of 125 registers, the request ADU is 12 bytes and the response ADU is up to 259 bytes. The amplification factor is:

$$A = \frac{L_{resp}}{L_{req}} = \frac{259}{12} \approx 21.6$$

(computed on Modbus ADU bytes, excluding IP and UDP headers).

Mitigations include keeping UDP Modbus on isolated segments, filtering by source address, blocking spoofed sources at the network edge, not exposing UDP Modbus to the internet, and rate-limiting the server. A standardized equivalent of Modbus/TCP Security for UDP does not exist. [Unverified: individual vendors may offer proprietary protections.]

#### Network Considerations

- **NAT and firewalls**: UDP flows have no connection state, so stateful devices track them with timers and drop mappings after a short idle time. A device that responds only occasionally may lose its mapping.
- **Source-address handling**: a device on several interfaces may reply from a different address than the one that was queried. Strict clients that check the source will drop such replies.
- **Broadcast and multicast**: UDP allows IP broadcast and multicast, but Modbus does not define semantics for them over UDP. The serial convention that address 0 means "broadcast, no response" is not guaranteed to carry over, so treat any such behavior as vendor-specific.
- **Quality of service**: UDP gives no congestion control, so unconstrained high-rate polling can crowd out other traffic. Apply rate limits.

#### Sequence with Datagram Loss

```mermaid
sequenceDiagram
    participant C as UDP Client
    participant S as Modbus UDP Server
    C->>S: Datagram 1 (TID=7, FC 03)
    Note over C,S: Request lost in network
    C->>C: Timeout expires, attempt 2
    C->>S: Datagram 2 (TID=7, FC 03)
    S-->>C: Response (TID=7)
    Note over C: TID and source match, accept
    S-->>C: Late duplicate response (TID=7) if datagram 1 was only delayed
    Note over C: No transaction awaiting TID 7, discard
```

#### Reference Client Implementation

The following Python client builds MBAP requests, matches responses by Transaction ID and source address, discards stale datagrams, and retries on timeout.

**Example**

```python
import socket
import struct
import time


def build_request(tid: int, unit: int, fc: int, start: int, qty: int) -> bytes:
    pdu = struct.pack(">BHH", fc, start, qty)
    return struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu


def parse_response(datagram: bytes, expected_tid: int):
    """Return PDU bytes, or None if the datagram is not the awaited response."""
    if len(datagram) < 8:
        return None
    tid, pid, length, unit = struct.unpack(">HHHB", datagram[:7])
    if pid != 0 or length != len(datagram) - 6 or tid != expected_tid:
        return None
    return datagram[7:]


class ModbusUdpClient:
    def __init__(self, host, port=502, timeout=0.2, retries=2):
        self.addr = (host, port)
        self.timeout, self.retries = timeout, retries
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock.settimeout(timeout)
        self.tid = 0
        self.stats = {"sent": 0, "stale_or_foreign": 0, "timeouts": 0}

    def read_holding(self, unit, start, qty):
        self.tid = (self.tid + 1) & 0xFFFF            # new TID per transaction
        req = build_request(self.tid, unit, 0x03, start, qty)
        for attempt in range(self.retries + 1):
            self.sock.sendto(req, self.addr)           # a retry reuses the same TID
            self.stats["sent"] += 1
            deadline = time.monotonic() + self.timeout
            while True:
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    self.stats["timeouts"] += 1
                    break
                self.sock.settimeout(remaining)
                try:
                    data, src = self.sock.recvfrom(512)
                except socket.timeout:
                    self.stats["timeouts"] += 1
                    break
                if src != self.addr:                   # ignore foreign sources
                    self.stats["stale_or_foreign"] += 1
                    continue
                pdu = parse_response(data, self.tid)
                if pdu is None:                        # stale or malformed
                    self.stats["stale_or_foreign"] += 1
                    continue
                if pdu[0] & 0x80:
                    raise RuntimeError(f"exception 0x{pdu[1]:02X}")
                n = pdu[1] // 2
                return list(struct.unpack(f">{n}H", pdu[2:2 + pdu[1]]))
        raise TimeoutError("no valid response")
```

**Output**

Tested against a local simulated server on the loopback interface (the server returns register value 1000 plus the address, and can be told to drop the first N datagrams to simulate loss):



```
normal   : [1100, 1101, 1102] {'sent': 1, 'stale_or_foreign': 0, 'timeouts': 0}
2 lost   : [1100, 1101, 1102] {'sent': 3, 'stale_or_foreign': 0, 'timeouts': 2}
all lost : no valid response {'sent': 2, 'stale_or_foreign': 0, 'timeouts': 2}
```

**Key Points**

- Reusing the same Transaction ID across retries lets a late original response satisfy the retried request. The alternative, a fresh ID per attempt, makes late responses to earlier attempts unmatchable, which avoids ambiguity but wastes the late reply.
- The client validates the MBAP Length against the actual datagram size, which catches truncated or mismatched framing.

#### When UDP Is and Is Not Appropriate

| Appropriate | Not appropriate |
| --- | --- |
| Closed, isolated networks with low loss | Routed or wide-area links with significant loss |
| Constrained devices that cannot afford many TCP sockets | Control commands with side effects per write |
| Fast periodic reads where a stale value is discarded anyway | Sensitive or safety-related writes |
| Peer discovery or link-local polling | Environments needing authentication or confidentiality |
| Environments where the device vendor mandates UDP | Interoperability with generic SCADA drivers that only support TCP and serial |

#### Interoperability Checklist

1. Confirm the framing (MBAP or RTU) and UDP port in the device manual.
2. Confirm the client driver supports that exact variant (many support TCP and serial only).
3. Verify firewall rules allow UDP in both directions.
4. Test with a packet capture: one datagram per request, one per response.
5. Test behavior under loss and duplication, especially for write operations.

---

### Modbus/TCP Security (TLS)

**Modbus/TCP Security** wraps the Modbus TCP ADU in a TLS session. The MBAP framing and PDU are unchanged inside the encrypted stream, so existing applications gain confidentiality, integrity, and authentication without changing the data model. Secure Modbus TCP uses the IANA-registered port 802, which provides a distinct upgrade path alongside the unsecured port. [sjtu](https://ftp.sjtu.edu.cn/pub/internet-drafts/draft-liu-iotops-modbus-seriallink-sec-spec-06.html)

| Feature | Detail |
| --- | --- |
| Port | 802 (TLS), with 502 for the unsecured variant |
| TLS version | TLS 1.2 or higher is mandated, which protects against eavesdropping and man-in-the-middle attacks. |
| Authentication | X.509v3 certificates provide mutual client and server authentication. |
| Authorization | The client's authorization role is carried in an X.509 certificate extension, which servers use for role-based access control. |
| Framing | MBAP + PDU inside TLS records [draft liu iotops modbus seriallink sec spec 05 +2](https://ftp.sjtu.edu.cn/pub/internet-drafts/draft-liu-iotops-modbus-seriallink-sec-spec-05.txt) |

#### Operational Aspects

- **Certificate lifecycle**: devices need a private key, a certificate, and trusted CA certificates. Enrollment, renewal, and revocation must be planned for devices that run for many years.
- **Time dependence**: certificate validity checks need a reasonably accurate clock on the device.
- **Resource cost**: a TLS handshake costs CPU, memory, and round trips, so use long-lived connections and session resumption where the device supports it.
- **Roles**: roles map to permitted function codes or operations. Verify how a given product maps roles to permissions, since implementations differ.
- **Coexistence**: many field devices only offer port 502. A TLS-terminating proxy in front of such a device adds transport security, but the device itself still trusts anything the proxy forwards.

#### Example: TLS Terminating Proxy

A `stunnel` configuration that accepts mutually authenticated TLS on port 802 and forwards plain Modbus TCP to a local device or gateway (option names may vary slightly by stunnel version):



```
[modbus-tls]
accept        = 802
connect       = 127.0.0.1:502
cert          = /etc/stunnel/server.pem
key           = /etc/stunnel/server.key
CAfile        = /etc/stunnel/clients-ca.pem
verifyChain   = yes
requireCert   = yes
sslVersionMin = TLSv1.2
```

**Key Points**

- This proxy authenticates *connections*, but it does not interpret the Modbus role extension or filter function codes. Role-based authorization needs a Modbus-aware component.
- Keep the plaintext hop (proxy to device) on a loopback interface or a tightly controlled segment.

---

### RTU over TCP and RTU over UDP

In these tunnels, the serial RTU frame (address, PDU, CRC) is carried inside TCP or UDP payload without an MBAP header. They are typically what a serial device server or a "transparent" mode of a bridge produces.

| Aspect | RTU over TCP | RTU over UDP |
| --- | --- | --- |
| Frame boundary | Not provided by TCP. The receiver must infer it by timing gaps or by predicting length from the function code | Provided by the datagram |
| CRC | Retained | Retained |
| Transaction ID | None | None |
| Multiple outstanding requests | Unsafe (no way to match responses) | Unsafe (no way to match responses except by address and function) |
| Typical origin | Serial device servers, virtual COM port tunnels | Serial-to-UDP bridges |

**Key Points**

- A client set to "Modbus TCP" and a server expecting "RTU over TCP" (or the reverse) will fail silently. The frames are not interchangeable.
- With RTU over TCP, TCP may split or coalesce frames, so a receiver that treats each `recv()` as one frame will fail intermittently. Use length-based parsing.
- Keep strictly one outstanding request per tunnel, as with a serial bus.

---

### Serial Transports: RTU and ASCII

The Modbus over Serial Line specification defines two encodings, RTU and ASCII, over RS-232 (point to point) or RS-485 (multidrop, single master).

| Property | RTU | ASCII |
| --- | --- | --- |
| Character content | 8-bit binary | 7-bit ASCII hex characters (`0`–`9`, `A`–`F`) |
| Characters per data byte | 1 | 2 |
| Typical character format | 8E1 (default) or 8N2 | 7E1 (default) |
| Frame start | Silent interval of at least 3.5 character times | `:` (0x3A) |
| Frame end | Silent interval of at least 3.5 character times | CR LF |
| Error check | CRC-16 | LRC (two's complement of the byte sum) |
| Maximum frame | 256 bytes | 513 characters |
| Inter-character gap tolerance | Strict (above 1.5 character times invalidates the frame) | Lenient (up to about a second, typically) |
| Throughput | Higher | Roughly half or less |

**Example**

For the request "read 3 holding registers from address 107, slave 17":

- RTU: `11 03 00 6B 00 03 76 87` (CRC `0x8776` sent low byte first)
- ASCII: `:1103006B00037E` followed by CR LF

The ASCII LRC is the two's complement of the sum of the binary bytes `11 03 00 6B 00 03`, here `0x7E`. The maximum ASCII frame length follows from $1 + 2 + 2 + 2 \times 252 + 2 + 2 = 513$ characters (start, address, function, up to 252 data bytes, LRC, and CR LF).

**Key Points**

- For baud rates above 19200, the specification fixes the RTU timers at 750 µs (inter-character) and 1.75 ms (inter-frame) instead of scaling them with baud rate.
- ASCII mode tolerates timing jitter, which suits links where bytes may be delayed (for example, some radios and modems), at the cost of throughput.

---

### Modbus Plus

**Modbus Plus** is a proprietary, token-passing, peer-to-peer local network from Schneider Electric (Modicon). It runs over its own shielded twisted-pair wiring at 1 Mbit/s and carries Modbus-style messages as its application payload, so devices on it can exchange data with each other without a single master. [Unverified: exact node and segment limits vary by documentation edition.]

| Aspect | Detail |
| --- | --- |
| Medium access | Token passing among nodes on the network |
| Data model | Modbus data model carried inside Modbus Plus messages |
| Routing | Messages may traverse bridges between networks using routing paths |
| Integration | Bridge multiplexers and gateways translate between Modbus Plus and Modbus serial or Modbus TCP |
| Status | Largely legacy, found in older Modicon installations |

New designs generally use Modbus TCP over standard Ethernet. Existing Modbus Plus networks are typically integrated through protocol gateways, which behave like the RTU-to-TCP gateways described for serial buses but with the network side being Modbus Plus.

---

### Serial-Replacement Media and Tunnels

Many systems carry serial Modbus over some other physical medium. Because the bytes are unchanged, the two ends believe they are on a direct serial line, but the medium's timing properties break assumptions in the RTU timing rules.

| Medium | Typical Use | Main Concerns |
| --- | --- | --- |
| Fiber RS-485 converters | Long distance, electrical isolation | Usually transparent, but converter turnaround delay adds to response time |
| Radio modems (licensed or unlicensed) | Remote sites, SCADA telemetry | Half-duplex key-up and turnaround delay, link errors, polling-time budgeting |
| Cellular modems | Remote assets | Variable latency, packet loss, carrier NAT blocking inbound connections |
| Satellite links | Very remote assets | Round-trip times of hundreds of milliseconds (approximate), needing long timeouts |
| Serial-to-Wi-Fi and Bluetooth serial bridges | Short-range wireless, portable tools | Packetization splits or merges RTU frames based on idle timers or buffer size |
| USB-to-serial adapters | Connecting a PC | Driver buffering and USB polling can disturb inter-character timing |
| Serial device servers (virtual COM ports) | Reaching serial devices over Ethernet | Frame splitting across packets, TCP timing effects |

#### Common Problems and Practices

- **Frame splitting and merging**: when a bridge packetizes serial bytes with an idle-time threshold, a single RTU frame may be split across packets, or two frames merged. Set the bridge's packing timeout and packing length thresholds to match the RTU timing, or use a protocol-aware gateway that converts RTU to Modbus TCP rather than tunneling raw bytes.
- **Serial settings negotiation**: the Telnet COM Port Control Option (RFC 2217) lets a client set baud rate, parity, and stop bits on a remote serial port. It does not add Modbus-specific semantics.
- **Inbound connectivity behind NAT**: devices on cellular networks are often unreachable from outside. Use device-initiated ("TCP client" or reverse) connections, a private APN or VPN, or a cloud broker.
- **Timeout budgeting**: replace "response timeout = serial turnaround" with "response timeout = medium round trip + serial turnaround + retry margin".
- **Polling load**: slow media need larger block reads and fewer requests to avoid saturating the link.

### Higher-Level Bridges (Data-Model Mapping)

Some deployments do not carry Modbus ADUs over a new transport. Instead, a gateway reads Modbus data and republishes it over a different protocol, such as MQTT, OPC UA, or a REST API. These are **data-model bridges**: the other side sees tags or topics, not Modbus frames.

| Pattern | Description | Considerations |
| --- | --- | --- |
| Polling gateway to MQTT | Gateway polls registers and publishes values to topics | Define polling interval, data types, scaling, byte/word order, and retained or last-value behavior |
| Modbus to OPC UA server | Registers exposed as OPC UA nodes with engineering units | Mapping tables must be maintained, and write access needs authorization |
| Modbus frames encapsulated in a message broker | Raw ADUs carried as message payloads | Vendor-specific, with no standard format. [Inference: interoperability is limited.] |

---

### Selecting a Transport

```mermaid
flowchart TD
    A[Need Modbus connectivity] --> B{Device has Ethernet?}
    B -- No --> C{Distance and noise?}
    C -- Short, clean --> D[RS-485 RTU]
    C -- Noisy or jittery link --> E[ASCII or tuned RTU timers]
    C -- Remote or wireless --> F[Serial-to-IP gateway with local timing]
    B -- Yes --> G{Security required?}
    G -- Yes --> H[Modbus/TCP Security port 802, or VPN plus TCP]
    G -- No --> I{Device or SCADA driver supports UDP?}
    I -- Yes and isolated network --> J[MBAP over UDP with retries]
    I -- No --> K[Modbus TCP port 502]
    D --> L[Optional RTU to TCP gateway]
    E --> L
```

| Requirement | Recommended Transport |
| --- | --- |
| Maximum interoperability on Ethernet | Modbus TCP (port 502) |
| Authentication and encryption | Modbus/TCP Security (port 802), or a VPN around Modbus TCP |
| Legacy field devices | Serial RTU behind an RTU-to-TCP gateway |
| Constrained device with many clients | MBAP over UDP (isolated network, retries, no non-idempotent writes) |
| Existing serial-over-IP infrastructure | RTU over TCP (one request at a time, length-based parsing) |
| Remote sites over cellular | Gateway with device-initiated connection or VPN |
| Legacy Modbus Plus installations | Gateway to Modbus TCP |

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| UDP client gets no response | Wrong framing (MBAP versus RTU), wrong port, firewall dropping UDP | Check the device manual, try the alternative framing, capture packets |
| Intermittent timeouts over UDP | Packet loss, timeout too short, overloaded device | Increase timeout, add retries, rate-limit polling |
| Occasional wrong or repeated action after a write | Retry of a non-idempotent register after a lost response | Avoid UDP for that register, or add a sequence or acknowledge mechanism |
| Response rejected by client | Reply source address or port differs from the destination | Disable strict source checking cautiously, or fix the device's interface binding |
| TLS connection fails | Untrusted CA, expired certificate, clock error, wrong port | Check certificates, device time, and use port 802 |
| TLS works but a write is denied | Client certificate role lacks permission | Review role assignment and the server's role-to-function mapping |
| RTU over TCP works for a while then desynchronizes | Frame split or coalesced across TCP segments, client treating each read as one frame | Parse by length, enforce one request at a time |
| Serial tunnel returns CRC errors | Bridge packetization splits frames, or timers misconfigured | Adjust packing timeout and length, or use a protocol-aware gateway |
| Remote cellular device unreachable | Carrier NAT blocks inbound traffic | Use device-initiated connections, a private APN, or a VPN |
| Works on bench, fails over radio | Turnaround or latency exceeds timeouts | Increase response timeout and retry settings |

### Best Practices

- State the **exact transport variant** (framing, port, and tunnel or native) in project documentation. "Modbus over Ethernet" is ambiguous.
- Prefer **TCP** for general Ethernet use. Use **UDP** only where its properties are needed and understood.
- Enforce **one outstanding request** on any transport that emulates a serial bus (RTU over TCP, serial tunnels).
- Design the register map for **idempotent writes** (absolute values, command acknowledge handshakes) so retries are safe.
- Validate every received frame: Protocol ID, Length, Transaction ID, source address (UDP), and CRC (RTU variants).
- Keep **unauthenticated Modbus** (serial, TCP 502, UDP) inside isolated, access-controlled segments, and use TLS or VPNs when traffic crosses untrusted networks.
- Limit **UDP exposure** to prevent spoofing and reflection abuse.
- Where a medium alters timing, use a **protocol-aware gateway** rather than a raw byte tunnel.
- Test transports under **fault conditions** (loss, duplication, delay), not only on a clean bench network.

**Conclusion**

Modbus separates its application layer from its transport, so the same PDU can ride on serial lines, TCP, TLS, UDP, or tunneled media. Only some of these are formally specified: serial RTU and ASCII, Modbus TCP, and Modbus/TCP Security. Modbus over UDP, RTU over TCP, and RTU over UDP are informal conventions whose framing must be confirmed device by device. UDP offers datagram boundaries, no connection state, and low overhead, but it shifts reliability, duplicate handling, and security entirely to the application and the surrounding network. Choosing a transport therefore means matching the medium's reliability, timing, and security properties to the functions being exchanged.

**Related Topics**

- Modbus TCP MBAP header and transaction handling
- Modbus RTU framing, CRC-16, and 3.5-character timing rules
- Modbus ASCII framing and LRC
- Modbus RTU to TCP gateways
- Modbus exception codes and diagnostic function codes
- Modbus/TCP Security: certificate roles, PKI, and device enrollment
- TLS-terminating proxies and VPNs for legacy industrial protocols
- Serial device servers and RFC 2217 COM port control
- Wireless and cellular telemetry design for SCADA polling
- Idempotent command design for industrial register maps
- IEC 62443 zones and conduits for industrial network segmentation
- Modbus to MQTT and OPC UA bridging