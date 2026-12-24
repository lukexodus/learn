## OPC UA Transport Mappings (Binary TCP, HTTPS, WebSockets)


### Overview

OPC UA (IEC 62541) separates *what* is communicated (abstract services in **Part 4**) from *how* it is put on the wire. **Part 6 (Mappings)** defines the concrete mappings in three layers:

| Layer | Options | Role |
| --- | --- | --- |
| **Data encoding** | UA Binary, UA JSON, UA XML | Serializes service messages and data types |
| **Security protocol** | UA Secure Conversation (UASC), TLS | Authenticates, signs and encrypts messages |
| **Transport protocol** | UA-TCP, HTTPS, WebSockets | Frames messages and moves them between endpoints |

A valid combination of these layers is a **transport profile**, and the profiles are catalogued in **Part 7 (Profiles)**. A server advertises one `EndpointDescription` per supported combination, and clients choose one after calling `GetEndpoints`.

**Refresher, SecureChannel:** A *SecureChannel* is a long-lived logical connection, negotiated by `OpenSecureChannel`, that carries a security mode (`None`, `Sign`, `SignAndEncrypt`), a security policy URI, and a renewable security token with derived symmetric keys. It provides message-level integrity and confidentiality independent of the socket.

**Refresher, Session:** A *Session* is an application-level context (created with `CreateSession`, authenticated with `ActivateSession`) that holds the user identity, subscriptions and other state. Every request after session creation carries the session's `authenticationToken` in its `RequestHeader`.

**Refresher, Endpoint URL:** An endpoint URL has the form `scheme://host:port/path`. The scheme selects the transport: `opc.tcp`, `opc.https`, `opc.wss` or `opc.ws`.

(svg_diagram) of the three transport stacks:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-labelledby="tm_title">
<title id="tm_title">OPC UA Transport Stacks (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Transport Stacks (svg_diagram)</text>
<rect x="20" y="44" width="780" height="40" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="410" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">OPC UA Services (Part 4): Read, Write, Browse, Call, Publish, ...</text>
<text x="140" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Binary TCP</text>
<text x="410" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">HTTPS</text>
<text x="680" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">WebSockets</text>
<rect x="20" y="122" width="240" height="44" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="140" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Encoding: UA Binary</text>
<rect x="290" y="122" width="240" height="44" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="410" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Encoding: UA Binary or UA JSON</text>
<rect x="560" y="122" width="240" height="44" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="680" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Encoding: UA Binary (opcua+uacp)</text>
<text x="680" y="157" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">or UA JSON (opcua+uajson)</text>
<rect x="20" y="176" width="240" height="56" rx="5" fill="#fce8e6" stroke="#d93025" />
<text x="140" y="199" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Security: UASC</text>
<text x="140" y="217" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">OPN / MSG / CLO, sign + encrypt</text>
<rect x="290" y="176" width="240" height="56" rx="5" fill="#fce8e6" stroke="#d93025" />
<text x="410" y="199" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Security: TLS</text>
<text x="410" y="217" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">no OpenSecureChannel handshake</text>
<rect x="560" y="176" width="240" height="56" rx="5" fill="#fce8e6" stroke="#d93025" />
<text x="680" y="199" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Security: TLS (wss) and,</text>
<text x="680" y="217" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">for uacp, optionally UASC</text>
<rect x="20" y="242" width="240" height="50" rx="5" fill="#e6f4ea" stroke="#188038" />
<text x="140" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Framing: UA-TCP</text>
<text x="140" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HEL / ACK / ERR / RHE</text>
<rect x="290" y="242" width="240" height="50" rx="5" fill="#e6f4ea" stroke="#188038" />
<text x="410" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Framing: HTTP POST</text>
<text x="410" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">one request, one response</text>
<rect x="560" y="242" width="240" height="50" rx="5" fill="#e6f4ea" stroke="#188038" />
<text x="680" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Framing: WebSocket messages</text>
<text x="680" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">after HTTP Upgrade</text>
<rect x="20" y="302" width="240" height="40" rx="5" fill="#f1f3f4" stroke="#5f6368" />
<text x="140" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Scheme: opc.tcp://</text>
<rect x="290" y="302" width="240" height="40" rx="5" fill="#f1f3f4" stroke="#5f6368" />
<text x="410" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Scheme: opc.https://</text>
<rect x="560" y="302" width="240" height="40" rx="5" fill="#f1f3f4" stroke="#5f6368" />
<text x="680" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Scheme: opc.wss:// (or opc.ws://)</text>
<rect x="20" y="356" width="780" height="34" rx="5" fill="#e8eaed" stroke="#5f6368" />
<text x="410" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">TCP / IP</text>
</svg>

---

### Transport Comparison at a Glance

| Property | Binary TCP (UA-TCP + UASC) | HTTPS | WebSockets |
| --- | --- | --- | --- |
| URL scheme | `opc.tcp://` | `opc.https://` | `opc.wss://` (TLS), `opc.ws://` (no TLS) |
| Typical port | 4840 (IANA-registered for OPC UA) | 443 or 4843 (conventional) | 443 or 4843 (conventional) |
| Encodings | UA Binary | UA Binary, UA JSON | UA Binary (`opcua+uacp`), UA JSON (`opcua+uajson`) |
| Message security | UASC (app layer) | TLS | TLS, plus UASC for `opcua+uacp` if configured |
| Connection model | Persistent, full duplex | Request/response per POST | Persistent, full duplex |
| Server-to-client push | Publish responses on the same connection | Long-poll (`Publish` held open) | Publish responses on the same connection |
| Message overhead | Lowest (compact binary header) | Highest (HTTP headers per request) | Low (small frame header after upgrade) |
| Browser-native client | No (browsers cannot open raw TCP) | Yes (`fetch`/XHR) | Yes (`WebSocket` API) |
| Proxy/firewall friendliness | Needs a dedicated port | Excellent | Good (HTTP Upgrade through proxies or reverse proxies) |
| Typical use | Field devices, PLCs, SCADA, high-volume data | IT integration, web and cloud services, simple stateless clients | Browser dashboards, cloud gateways, low-latency web clients |

**Key scope note:** This item covers the **client/server** mappings. **PubSub** (Part 14) has its own transports (UDP multicast, Ethernet, MQTT, AMQP) and uses the UADP or JSON message mappings, so it is a separate subject.

---

### Transport Profiles and Endpoint Discovery

A server lists its endpoints in the response to `GetEndpoints`. Each `EndpointDescription` contains:

| Field | Meaning |
| --- | --- |
| `endpointUrl` | URL including scheme, for example `opc.tcp://plc01:4840/factory` |
| `securityMode` | `None`, `Sign` or `SignAndEncrypt` |
| `securityPolicyUri` | For example `http://opcfoundation.org/UA/SecurityPolicy#Basic256Sha256` |
| `userIdentityTokens[]` | Allowed user authentication methods (Anonymous, UserName, Certificate, IssuedToken) |
| `transportProfileUri` | Identifies the transport and encoding combination |
| `securityLevel` | Server-assigned preference (higher is better) |
| `serverCertificate` | Application instance certificate (DER) |

Commonly seen transport profile URIs (exact strings should be verified against Part 7 of the target specification edition [Unverified]):

| Profile | Typical URI suffix under `http://opcfoundation.org/UA-Profile/Transport/` |
| --- | --- |
| UA-TCP, UASC, UA Binary | `uatcp-uasc-uabinary` |
| HTTPS, UA Binary | `https-uabinary` |
| HTTPS, UA JSON | `https-uajson` |
| WebSockets, UASC, UA Binary | `wss-uasc-uabinary` |
| WebSockets, UA JSON | `wss-uajson` |

A client should compare its supported profiles with the list and choose the endpoint with the highest acceptable `securityLevel`.

---

### Binary TCP Mapping (UA-TCP and UASC)

The Binary TCP mapping is the original and most widely deployed transport. It has two sub-layers:

1. **UA-TCP**: a small framing and handshake protocol on top of a TCP stream.
2. **UA Secure Conversation (UASC)**: message security and chunking carried inside UA-TCP messages.

#### Common Message Header

All UA-TCP and UASC messages start with an 8-byte header. All integers use **little-endian** byte order.

| Offset | Size | Field | Description |
| --- | --- | --- | --- |
| 0 | 3 bytes | `MessageType` | ASCII: `HEL`, `ACK`, `ERR`, `RHE`, `OPN`, `MSG`, `CLO` |
| 3 | 1 byte | `ChunkType` | ASCII: `F` (final), `C` (intermediate chunk), `A` (abort). Connection-level messages (`HEL`, `ACK`, `ERR`, `RHE`) always use `F`. |
| 4 | 4 bytes | `MessageSize` | Total size in bytes including the header |

#### UA-TCP Connection Messages

| Message | Direction | Body Fields |
| --- | --- | --- |
| `HEL` (Hello) | Client to server | `ProtocolVersion`, `ReceiveBufferSize`, `SendBufferSize`, `MaxMessageSize`, `MaxChunkCount`, `EndpointUrl` (String) |
| `ACK` (Acknowledge) | Server to client | `ProtocolVersion`, `ReceiveBufferSize`, `SendBufferSize`, `MaxMessageSize`, `MaxChunkCount` |
| `ERR` (Error) | Either (usually server) | `Error` (UInt32 StatusCode), `Reason` (String). The sender closes the connection after sending it. |
| `RHE` (ReverseHello) | Server to client | `ServerUri` (String), `EndpointUrl` (String). Used for reverse connect. |

Negotiation rules:

- The minimum buffer size any peer must support is 8192 bytes.
- `MaxMessageSize = 0` and `MaxChunkCount = 0` mean "no limit declared by this peer".
- The receiver may reduce the values in `ACK`. The effective chunk size in each direction is the smaller of the sender's send buffer and the receiver's receive buffer.
- The `EndpointUrl` in `HEL` lets one listening socket serve several logical endpoints (multi-homed or virtual-hosted servers). A server that does not recognize it answers with `ERR` (`BadTcpEndpointUrlInvalid`).

**Example**

A byte-level `HEL` message for `opc.tcp://localhost:4840` (24 characters), with 64 KiB buffers and no size or chunk limits:

```text
48 45 4C 46          "HELF"  MessageType=HEL, ChunkType=F
38 00 00 00          MessageSize = 56
00 00 00 00          ProtocolVersion = 0
00 00 01 00          ReceiveBufferSize = 65536
00 00 01 00          SendBufferSize = 65536
00 00 00 00          MaxMessageSize = 0 (no limit)
00 00 00 00          MaxChunkCount = 0 (no limit)
18 00 00 00          EndpointUrl length = 24
6F 70 63 2E 74 63 70 3A 2F 2F 6C 6F 63 61 6C 68 6F 73 74 3A 34 38 34 30
                     "opc.tcp://localhost:4840"
```

**Output** (illustrative server reply, `ACK` with 28 bytes):

```text
41 43 4B 46          "ACKF"
1C 00 00 00          MessageSize = 28
00 00 00 00          ProtocolVersion = 0
00 00 01 00          ReceiveBufferSize = 65536
00 00 01 00          SendBufferSize = 65536
00 00 00 01          MaxMessageSize = 16777216
88 13 00 00          MaxChunkCount = 5000
```

#### UA-TCP Error Codes

`ERR` messages and connection-level failures use dedicated StatusCodes:

| StatusCode | Value | Meaning |
| --- | --- | --- |
| `BadTcpServerTooBusy` | `0x807D0000` | Server cannot accept more connections now |
| `BadTcpMessageTypeInvalid` | `0x807E0000` | Unknown `MessageType` |
| `BadTcpSecureChannelUnknown` | `0x807F0000` | `SecureChannelId` not known |
| `BadTcpMessageTooLarge` | `0x80800000` | Message exceeds negotiated limit |
| `BadTcpNotEnoughResources` | `0x80810000` | Server lacks resources |
| `BadTcpInternalError` | `0x80820000` | Internal error |
| `BadTcpEndpointUrlInvalid` | `0x80830000` | `EndpointUrl` in `HEL` not accepted |
| `BadSecureChannelClosed` | `0x80860000` | Channel was closed |
| `BadSecureChannelTokenUnknown` | `0x80870000` | Token id not recognized (for example expired) |
| `BadSequenceNumberInvalid` | `0x80880000` | Sequence number out of order |
| `BadRequestTooLarge` / `BadResponseTooLarge` | `0x80B80000` / `0x80B90000` | Message exceeds size limits |
| `BadProtocolVersionUnsupported` | `0x80BE0000` | Protocol version not supported |

#### UASC Message Structure

After `HEL`/`ACK`, the client sends service requests wrapped in UASC messages:

| Message | Purpose | Security Header |
| --- | --- | --- |
| `OPN` | `OpenSecureChannel` request/response (issue or renew a channel) | **Asymmetric** algorithm security header |
| `MSG` | All other service requests and responses | **Symmetric** algorithm security header |
| `CLO` | `CloseSecureChannel` request (no response) | Symmetric |

A UASC chunk is composed of:

| Part | Content |
| --- | --- |
| Message header | `MessageType`, `ChunkType`, `MessageSize`, `SecureChannelId` (UInt32, 12 bytes total) |
| Security header | Asymmetric: `SecurityPolicyUri`, `SenderCertificate`, `ReceiverCertificateThumbprint`. Symmetric: `TokenId` (UInt32). |
| Sequence header | `SequenceNumber` (UInt32), `RequestId` (UInt32), 8 bytes total |
| Body | A fragment of the encoded service message (prefixed in the first chunk by the `NodeId` of its binary encoding) |
| Padding (if encrypted) | Padding bytes plus padding-size byte(s) |
| Signature (if signed) | Digital signature (asymmetric) or HMAC (symmetric) over the chunk |

`OPN` messages are protected with the peers' **application instance certificates** (RSA or ECC depending on the policy). `MSG` and `CLO` use **symmetric keys** derived during the open handshake, which is much faster for bulk data.

#### OpenSecureChannel and Key Derivation

`OpenSecureChannelRequest` carries `RequestType` (`Issue` or `Renew`), `SecurityMode`, `ClientNonce` and `RequestedLifetime` (ms). The response carries a `SecurityToken` (`ChannelId`, `TokenId`, `CreatedAt`, `RevisedLifetime`) and `ServerNonce`.

Symmetric keys come from a pseudo-random function based on HMAC (P_SHA256 for SHA-256 based policies). The client-side and server-side key sets use the nonces in opposite roles:

$$A(0)=\text{seed},\qquad A(i)=HMAC(\text{secret},A(i-1))$$



$$P_{H}(\text{secret},\text{seed})=HMAC(\text{secret},A(1)\,\|\,\text{seed})\;\|\;HMAC(\text{secret},A(2)\,\|\,\text{seed})\;\|\cdots$$



$$\text{ClientKeys}=P_{H}(\text{ServerNonce},\text{ClientNonce}),\qquad \text{ServerKeys}=P_{H}(\text{ClientNonce},\text{ServerNonce})$$

The output bytes are split into a signing key, an encrypting key and an initialization vector, with lengths set by the security policy. With `SecurityMode = None`, no nonces are used and chunks are neither signed nor encrypted.

**Token renewal:** A client should renew before the token expires, conventionally at 75 percent of the revised lifetime:

$$t_{renew}=0.75\times T_{lifetime}$$

During a renewal, the server accepts the old token until the client starts using the new one, bounded by a grace period of roughly 25 percent of the lifetime. A token that has been expired for longer yields `BadSecureChannelTokenUnknown`.

#### Security Policies

| Policy (URI fragment) | Status | Notes |
| --- | --- | --- |
| `None` | Insecure | No signing or encryption; use only on isolated test networks |
| `Basic128Rsa15`, `Basic256` | **Deprecated** | SHA-1 based, should not be used in new deployments |
| `Basic256Sha256` | Widely supported | RSA with SHA-256 |
| `Aes128_Sha256_RsaOaep` | Recommended (RSA) | AES-128, SHA-256, RSA-OAEP |
| `Aes256_Sha256_RsaPss` | Recommended (RSA) | AES-256, SHA-256, RSA-PSS |
| ECC policies (for example `ECC_nistP256`, `ECC_brainpoolP256r1`, `ECC_curve25519`) | Newer editions | Available in recent specification editions, and server support varies |

#### Chunking

Service messages larger than one chunk are split into chunks with `ChunkType = C` (continuation) and a final chunk marked `F`. A sender may abort an in-progress message with a chunk marked `A` (carrying an error). All chunks of one message share the same `RequestId` and have consecutive sequence numbers.

Effective chunk size and count:

$$S_{chunk}=\min\!\left(S_{send}^{sender},\;S_{recv}^{receiver}\right)$$



$$N_{chunks}=\left\lceil \frac{L_{msg}}{S_{chunk}-O_{hdr}-O_{sec}} \right\rceil \le N_{max}$$

where $L_{msg}$ is the encoded message length, $O_{hdr}$ is the 12-byte message header plus symmetric security header (4 bytes) plus sequence header (8 bytes), $O_{sec}$ is the signature plus worst-case padding, and $N_{max}$ is `MaxChunkCount`. Messages exceeding `MaxMessageSize` or `MaxChunkCount` fail with `BadRequestTooLarge` or `BadResponseTooLarge`.

**Example:** With $S_{chunk}=65536$, $O_{hdr}=24$, a 32-byte HMAC-SHA256 signature and up to 17 bytes of padding ($O_{sec}\approx 49$), about 65463 payload bytes fit per chunk. A 1 MiB (1048576-byte) `Read` response therefore needs $\lceil 1048576/65463\rceil = 17$ chunks.

#### Connection Setup Sequence

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP connect (port 4840)
    C->>S: HEL (buffer sizes, limits, EndpointUrl)
    S-->>C: ACK (revised buffer sizes and limits)
    C->>S: OPN OpenSecureChannel(Issue, mode, ClientNonce) asymmetric security
    S-->>C: OPN response (ChannelId, TokenId, lifetime, ServerNonce)
    Note over C,S: Both sides derive symmetric keys
    C->>S: MSG GetEndpoints (optional discovery)
    C->>S: MSG CreateSession
    S-->>C: MSG CreateSession response (SessionId, authenticationToken)
    C->>S: MSG ActivateSession (user identity)
    S-->>C: MSG ActivateSession response
    C->>S: MSG Read / Browse / CreateSubscription / Publish
    Note over C,S: At 75 percent lifetime
    C->>S: OPN OpenSecureChannel(Renew)
    S-->>C: OPN response (new TokenId)
    C->>S: MSG CloseSession
    C->>S: CLO CloseSecureChannel
```

#### Sequence Numbers and Request Correlation

- `SequenceNumber` increases by one for each chunk sent in a given direction and is used to detect lost, duplicated or reordered chunks. It wraps near the top of the UInt32 range according to the rules of the implemented specification edition, and the two directions are independent.
- `RequestId` ties the chunks of a response to the request that caused it. The application-level `requestHandle` in the `RequestHeader` is an additional client-chosen correlation value.
- Multiple requests can be outstanding on one SecureChannel (pipelining), and responses may arrive in a different order than the requests.

#### Reverse Connect

In **reverse connect**, the *server* opens the TCP connection to a listening client and sends `RHE` carrying its `ServerUri` and `EndpointUrl`. The client identifies the server and replies with `HEL`, after which the normal handshake continues with the roles of the application layer unchanged.

```mermaid
sequenceDiagram
    participant S as Server (inside OT network)
    participant F as Firewall (outbound allowed, inbound blocked)
    participant C as Client (listening, outside)
    S->>F: TCP connect to client
    F->>C: TCP connect (outbound from the server side)
    S->>C: RHE (ServerUri, EndpointUrl)
    C->>S: HEL
    S-->>C: ACK
    C->>S: OPN, CreateSession, ActivateSession, ...
    Note over S,C: Application roles are unchanged: the client still issues requests
```

Reverse connect is used when policy forbids inbound connections into a plant network. The firewall only needs an outbound rule from the server. Connection management (how many reverse connections, retry timing) is an application concern, and support varies between stacks.

#### Keep-Alive, Timeouts and Failure Detection

| Mechanism | Layer | Notes |
| --- | --- | --- |
| TCP keep-alive | OS socket | Detects dead peers; defaults are often hours, so tune for OT use |
| Subscription keep-alive | OPC UA | `PublishResponse` with empty data when nothing changed |
| `timeoutHint` | Request header | Maximum time the client waits for a response |
| SecureChannel token lifetime | UASC | Expires the channel if not renewed |
| Session timeout | Session | `RevisedSessionTimeout` from `CreateSession`; the session is deleted when no activity occurs within it |

---

### HTTPS Mapping

The HTTPS mapping carries OPC UA messages in **HTTP POST** requests over **TLS**. It is designed for environments where web infrastructure (load balancers, proxies, API gateways) is standard and raw binary TCP is awkward.

#### Characteristics

- **URL:** `opc.https://host:port/path`. The path can be used by gateways to route to different servers.
- **Request:** An HTTP `POST` whose body is one encoded OPC UA service request. Each HTTP request/response pair carries exactly one service request and response.
- **Content types:** `application/opcua+uabinary` for UA Binary and `application/opcua+uajson` for UA JSON (older material also uses `application/octet-stream` for binary).
- **Security policy header:** The client sends an `OPCUA-SecurityPolicy` header naming the security policy URI that applies to application-level cryptography (for example when a password is encrypted in a `UserNameIdentityToken`, or when nonces are signed). Transport confidentiality and integrity come from TLS.
- **No UASC handshake:** Because TLS already protects the connection, there is no `OpenSecureChannel` exchange. Requests are independent HTTP exchanges, and continuity is provided by the session's `authenticationToken` in each `RequestHeader`.
- **Stateless transport:** The server cannot push data. `Publish` requests are **long-polled**: the server keeps the HTTP response pending until notifications or a keep-alive are due, or until the request's `timeoutHint` expires.
- **TLS:** TLS 1.2 is the broadly required baseline, and newer editions allow TLS 1.3 [Unverified edition boundary]. Server certificate validation follows the application's trust list and certificate rules, and client certificate authentication at the TLS layer depends on the configured profile.

#### Request Flow

```mermaid
sequenceDiagram
    participant C as Client
    participant P as Proxy or Gateway
    participant S as Server
    C->>P: TLS handshake (opc.https endpoint)
    P->>S: TLS or HTTP to backend
    C->>P: POST /ua  CreateSessionRequest
    P->>S: forward
    S-->>P: 200 OK  CreateSessionResponse (authenticationToken)
    P-->>C: 200 OK
    C->>P: POST /ua  ActivateSessionRequest
    C->>P: POST /ua  CreateSubscription
    C->>P: POST /ua  PublishRequest (long poll)
    Note over S: Response held until data is ready or timeout
    S-->>P: 200 OK  PublishResponse
    P-->>C: 200 OK
    C->>P: POST /ua  PublishRequest (next long poll)
```

**Example**

An illustrative request with `curl` (the body file contains a UA Binary encoded `ReadRequest` preceded by its encoding `NodeId`, and the header values should be checked against the target server):

```bash
curl --cacert server-ca.pem \
     -X POST "https://plc01.example.com:4843/ua" \
     -H "Content-Type: application/opcua+uabinary" \
     -H "OPCUA-SecurityPolicy: http://opcfoundation.org/UA/SecurityPolicy#None" \
     --data-binary @read_request.bin \
     -o read_response.bin -D -
```

**Output** (illustrative):

```text
HTTP/1.1 200 OK
Content-Type: application/opcua+uabinary
Content-Length: 71
```

#### Considerations

- **HTTP/1.1 connection usage:** Each outstanding `Publish` long poll occupies an HTTP connection, so a client with several subscriptions may need multiple concurrent connections. [Inference] HTTP/2 multiplexing would help, but support depends on the stack.
- **Overhead:** HTTP headers add tens to hundreds of bytes to every message, and there is no chunking at the UASC level (message size is governed by HTTP and server limits).
- **Latency:** Polling-style `Publish` has a slightly higher and more variable latency than a persistent duplex channel, and intermediaries may enforce idle or total response timeouts shorter than the subscription's publishing interval. The `timeoutHint` must fit inside these limits.
- **Good fit:** Stateless request/response access (configuration reads, occasional method calls), cloud-hosted servers behind standard ingress, and browser or scripting clients using HTTP libraries.

---

### WebSockets Mapping

The WebSockets mapping (introduced in the 1.04 generation of Part 6) offers a **persistent, full-duplex** transport over standard web ports and, crucially, is usable from **web browsers**, which cannot open raw TCP sockets.

#### Characteristics

- **URL:** `opc.wss://host:port/path` (WebSocket over TLS, recommended) or `opc.ws://host:port/path` (no TLS, for testing or trusted networks).
- **Handshake:** The client sends an HTTP `GET` with `Upgrade: websocket` and a `Sec-WebSocket-Protocol` header listing the OPC UA subprotocol(s) it supports. The server answers `101 Switching Protocols` and selects one.
- **Subprotocols:**

| Subprotocol | Encoding | Security |
| --- | --- | --- |
| `opcua+uacp` | UA Binary with the same UA-TCP/UASC framing (`HEL`/`ACK`, `OPN`/`MSG`/`CLO`) | UASC as in the Binary TCP mapping; TLS (`wss`) adds transport protection |
| `opcua+uajson` | UA JSON | TLS (`wss`) provides confidentiality and integrity; no UASC |

- **Message mapping:** For `opcua+uacp`, each UA-TCP or UASC message is carried in one WebSocket message (binary). For `opcua+uajson`, each service message is one JSON document (text). [Unverified] The exact frame type and single-message-per-frame rules should be confirmed in Part 6 for the edition implemented.
- **Push model:** Because the connection is duplex, `Publish` responses flow back as soon as notifications are ready, without HTTP long polling.
- **Control frames:** WebSocket `ping`/`pong` frames can be used by infrastructure or applications as an extra liveness signal in addition to OPC UA subscription keep-alives.

#### WebSocket Session Flow

```mermaid
sequenceDiagram
    participant C as Client (browser or service)
    participant S as Server
    C->>S: TLS handshake
    C->>S: GET /ua  Upgrade: websocket  Sec-WebSocket-Protocol: opcua+uacp
    S-->>C: 101 Switching Protocols  Sec-WebSocket-Protocol: opcua+uacp
    C->>S: HEL
    S-->>C: ACK
    C->>S: OPN (SecurityMode None or Sign/SignAndEncrypt)
    S-->>C: OPN response
    C->>S: CreateSession, ActivateSession
    C->>S: CreateSubscription, CreateMonitoredItems, Publish
    S-->>C: PublishResponse (pushed when data is ready)
    C->>S: CloseSession, then close WebSocket
```

**Example**

A minimal browser client that opens a `opcua+uacp` connection and sends the UA-TCP `Hello` (API shown is standard browser JavaScript; the server must be configured for WebSocket endpoints):

```javascript
function buildHello(endpointUrl) {
  const url = new TextEncoder().encode(endpointUrl);
  const size = 8 + 20 + 4 + url.length;
  const buf = new ArrayBuffer(size);
  const dv = new DataView(buf);
  [0x48, 0x45, 0x4C, 0x46].forEach((b, i) => dv.setUint8(i, b)); // "HELF"
  dv.setUint32(4, size, true);        // MessageSize
  dv.setUint32(8, 0, true);           // ProtocolVersion
  dv.setUint32(12, 65536, true);      // ReceiveBufferSize
  dv.setUint32(16, 65536, true);      // SendBufferSize
  dv.setUint32(20, 0, true);          // MaxMessageSize
  dv.setUint32(24, 0, true);          // MaxChunkCount
  dv.setInt32(28, url.length, true);  // EndpointUrl length
  new Uint8Array(buf, 32).set(url);
  return buf;
}

const endpoint = "opc.wss://plc01.example.com:4843/ua";
const ws = new WebSocket("wss://plc01.example.com:4843/ua", ["opcua+uacp"]);
ws.binaryType = "arraybuffer";

ws.onopen = () => ws.send(buildHello(endpoint));
ws.onmessage = (ev) => {
  const dv = new DataView(ev.data);
  const type = String.fromCharCode(dv.getUint8(0), dv.getUint8(1), dv.getUint8(2));
  if (type === "ACK") {
    console.log("ACK recv buf", dv.getUint32(12, true), "send buf", dv.getUint32(16, true));
  } else if (type === "ERR") {
    console.log("ERR status 0x" + dv.getUint32(8, true).toString(16));
  }
};
```

**Output** (illustrative browser console):

```text
ACK recv buf 65536 send buf 65536
```

Real applications normally use a full client library (an OPC UA SDK that supports `opc.wss`) for the `OpenSecureChannel`, session and service layers rather than hand-built messages.

#### Considerations

- **Browsers:** Browser JavaScript cannot control TLS certificate trust or read the client's X.509 application instance key, so browser-based clients typically use `opcua+uajson` over `wss` with user authentication (for example issued tokens) or connect through a gateway.
- **Reverse proxies:** Terminating TLS and forwarding WebSocket traffic (for example with an ingress controller) is common. The proxy must allow the `Upgrade` and `Connection` headers and long idle timeouts.
- **Message size:** WebSocket libraries and proxies may impose maximum message sizes, which must accommodate the negotiated `MaxMessageSize`.

---

### Legacy and Related Mappings

| Mapping | Status | Notes |
| --- | --- | --- |
| SOAP over HTTP with XML encoding (`opc.http`, WS-SecureConversation) | Deprecated and removed from current profiles in favor of the mappings above [Unverified exact edition] | Found only on very old servers; avoid in new designs |
| UA XML encoding | Still defined for NodeSet files and some tooling | Not a transport |
| PubSub transports (UDP/UADP, Ethernet, MQTT, AMQP) | Separate Part 14 subject | Publisher/subscriber without sessions |

---

### Encodings Used by the Mappings

| Encoding | Properties | Used With |
| --- | --- | --- |
| **UA Binary** | Compact, little-endian, length-prefixed strings and arrays, `NodeId` encoding-type prefixes (two-byte, four-byte, numeric, string, GUID, byte string) and `ExtensionObject` wrappers for structures | UA-TCP, HTTPS, WebSockets (`uacp`) |
| **UA JSON** | Human-readable, web-friendly, larger than binary; Compact and Verbose forms for different consumers | HTTPS, WebSockets (`uajson`), PubSub JSON |

Every binary service message starts with the `NodeId` of its *DefaultBinary* encoding (for example `i=631` for `ReadRequest` and `i=634` for `ReadResponse`). The exact rules are in Part 6.

---

### Connection Setup Cost

The time until the first useful service call depends on the number of round trips. With round-trip time $T_{RTT}$ and cryptographic processing time $T_{crypto}$ (certificate validation, key exchange, signatures):

$$T_{setup}\approx n_{RTT}\times T_{RTT}+T_{crypto}$$

| Transport | Round trips before the first service call (approximate) |
| --- | --- |
| Binary TCP | TCP (1) + HEL/ACK (1) + OPN (1) + CreateSession (1) + ActivateSession (1) = 5 |
| HTTPS, TLS 1.2 | TCP (1) + TLS (2) + CreateSession (1) + ActivateSession (1) = 5 |
| HTTPS, TLS 1.3 | TCP (1) + TLS (1) + CreateSession (1) + ActivateSession (1) = 4 |
| WebSockets `uacp`, TLS 1.3 | TCP (1) + TLS (1) + HTTP Upgrade (1) + HEL/ACK (1) + OPN (1) + CreateSession (1) + ActivateSession (1) = 7 |
| WebSockets `uajson`, TLS 1.3 | TCP (1) + TLS (1) + HTTP Upgrade (1) + CreateSession (1) + ActivateSession (1) = 5 |

[Inference] These counts ignore an optional `GetEndpoints` call, TCP Fast Open, TLS session resumption and request pipelining, and real stacks may differ. For a WAN link with $T_{RTT}=80$ ms, five round trips cost about 0.4 s before crypto processing, which matters for clients that reconnect frequently and is a reason to keep connections and sessions long-lived.

---

### Security Model per Transport

| Aspect | Binary TCP | HTTPS | WebSockets |
| --- | --- | --- | --- |
| Channel protection | UASC (sign/encrypt each chunk with derived keys) | TLS | TLS (`wss`), plus UASC for `uacp` |
| Application authentication | Application instance certificates exchanged in `OPN` | Server certificate via TLS, plus application certificate semantics per profile | TLS certificate, and application certificates for `uacp` |
| User authentication | `ActivateSession` with `UserIdentityToken` | `ActivateSession` with `UserIdentityToken` | `ActivateSession` with `UserIdentityToken` |
| Replay protection | Sequence numbers and nonces | TLS record layer and session nonces | TLS, plus sequence numbers for `uacp` |
| Weak mode to avoid | `SecurityPolicy=None` and `MessageSecurityMode=None` | Plain HTTP (not a valid `opc.https` endpoint) | `opc.ws://` without TLS |

Practical guidance:

- Prefer `SignAndEncrypt` with a modern policy (`Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss` or a supported ECC policy) for Binary TCP. Avoid deprecated SHA-1 based policies.
- Manage **certificate trust lists** (trusted and rejected stores), certificate validity, key lengths and revocation checking, because a transport profile does not remove the need for application-instance trust.
- For HTTPS and WebSockets through a **TLS-terminating proxy**, the security between proxy and server becomes part of the trust boundary and must be protected as well.
- Restrict listening interfaces and apply firewall rules per port, and limit concurrent connections to reduce denial-of-service exposure (`BadTcpServerTooBusy`, `BadTooManySessions`).

---

### Implementation Examples

#### Raw UA-TCP Handshake in Python (standard library only)

This script performs only the `HEL`/`ACK` exchange and does not open a SecureChannel.

```python
import socket
import struct

HOST, PORT = "localhost", 4840
ENDPOINT = f"opc.tcp://{HOST}:{PORT}"


def recv_exact(sock, n):
    data = b""
    while len(data) < n:
        chunk = sock.recv(n - len(data))
        if not chunk:
            raise ConnectionError("socket closed")
        data += chunk
    return data


def build_hello(url, rx=65536, tx=65536, max_msg=0, max_chunks=0):
    u = url.encode("utf-8")
    body = struct.pack("<IIIII", 0, rx, tx, max_msg, max_chunks)
    body += struct.pack("<i", len(u)) + u
    return b"HELF" + struct.pack("<I", 8 + len(body)) + body


with socket.create_connection((HOST, PORT), timeout=5) as s:
    s.sendall(build_hello(ENDPOINT))
    hdr = recv_exact(s, 8)
    mtype, ctype = hdr[:3], hdr[3:4]
    size = struct.unpack("<I", hdr[4:8])[0]
    body = recv_exact(s, size - 8)

    if mtype == b"ACK":
        ver, rx, tx, max_msg, max_chunks = struct.unpack("<IIIII", body[:20])
        print(f"ACK ver={ver} server_rx={rx} server_tx={tx} "
              f"max_msg={max_msg} max_chunks={max_chunks}")
    elif mtype == b"ERR":
        code = struct.unpack("<I", body[:4])[0]
        rlen = struct.unpack("<i", body[4:8])[0]
        reason = body[8:8 + max(rlen, 0)].decode("utf-8", "replace")
        print(f"ERR status=0x{code:08X} reason={reason}")
    else:
        print("Unexpected message type:", mtype)
```

**Output** (illustrative):

```text
ACK ver=0 server_rx=65536 server_tx=65536 max_msg=16777216 max_chunks=5000
```

#### Secure Connection with asyncua

API names and options may vary between asyncua versions.

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://plc01.example.com:4840/factory"


async def main():
    client = Client(URL, timeout=10)
    client.secure_channel_timeout = 3600000   # requested token lifetime (ms)
    client.session_timeout = 30000            # requested session timeout (ms)
    client.application_uri = "urn:example:client"
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem,server_cert.der"
    )
    client.set_user("operator1")
    client.set_password("secret")

    async with client:
        endpoints = await client.connect_and_get_server_endpoints() if False else None
        node = client.get_node("ns=2;s=Boiler.Temperature")
        print("Value:", await node.read_value())


asyncio.run(main())
```

**Output** (illustrative):

```text
Value: 72.41
```

Connecting over `opc.https` or `opc.wss` requires an SDK that implements those mappings, for example the OPC Foundation .NET Standard Stack or other commercial and open-source stacks. Support differs by product and version [Unverified for individual libraries], so check each library's documentation for the transport profiles it offers.

---

### Deployment Patterns

| Scenario | Recommended Transport | Reasoning |
| --- | --- | --- |
| PLC or device to SCADA on an OT LAN | Binary TCP with `SignAndEncrypt` | Lowest overhead and latency, mature support |
| Server in a protected zone, no inbound firewall rules allowed | Binary TCP with reverse connect | Server initiates outbound connection |
| Browser dashboard or web app | WebSockets (`opcua+uajson` over `wss`) or a gateway to it | Browsers lack raw TCP |
| Cloud service or API gateway in front of OPC UA | HTTPS or WebSockets behind an ingress controller | Fits web infrastructure, TLS termination, routing by path |
| Integration scripts on IT systems with HTTP-only tooling | HTTPS with UA JSON | Easy to test and debug with generic HTTP tools |
| One-to-many distribution to many consumers | PubSub (Part 14) instead of client/server | Not a client/server mapping |

```mermaid
flowchart TD
    A[Need an OPC UA client/server link] --> B{Client is a browser?}
    B -- Yes --> C[WebSockets wss with UA JSON, or HTTPS]
    B -- No --> D{Inbound connections to server allowed?}
    D -- No --> E[Binary TCP with reverse connect]
    D -- Yes --> F{Path crosses web proxies or API gateways?}
    F -- Yes --> G[HTTPS or WebSockets through TLS-terminating proxy]
    F -- No --> H[Binary TCP with SignAndEncrypt]
```

---

### Tuning and Best Practices

- **Prefer Binary TCP inside the plant** for performance, and expose HTTPS or WebSockets only where web integration demands it.
- **Use TLS everywhere on web transports**; never use `opc.ws://` outside isolated test environments.
- **Negotiate sensible limits:** Set buffer sizes of 64 KiB or more for high-volume data, and set finite `MaxMessageSize` and `MaxChunkCount` on servers to bound memory per connection.
- **Reuse connections and sessions:** Avoid reconnecting per request, since setup costs several round trips and cryptographic work.
- **Renew SecureChannel tokens** at about 75 percent of their lifetime and handle `BadSecureChannelClosed` and `BadSecureChannelTokenUnknown` by reconnecting and restoring sessions or subscriptions (for example with `TransferSubscriptions`).
- **Align timeouts:** The `timeoutHint`, subscription publishing intervals, proxy idle timeouts and TCP keep-alive settings should be consistent so that intermediaries do not silently drop long-lived or long-polled requests.
- **Use stable endpoint URLs** (hostnames rather than IP addresses) and make sure the application certificate's `SubjectAlternativeName` matches the URL host, since clients typically validate the hostname.
- **Log and monitor** failed handshakes, `ERR` messages and certificate rejections, because they are the first indicators of misconfiguration or attack.
- **Keep the endpoint list small and intentional:** Disable `None` and deprecated policies on production servers.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Connection refused or timeout on port 4840 | Server not listening, firewall blocking, wrong interface | Check listener, firewall rules, and endpoint URL host and port |
| `ERR` `BadTcpEndpointUrlInvalid` after `HEL` | `EndpointUrl` host or path does not match the server's configured endpoints | Use the exact URL published in `GetEndpoints`, or fix DNS and host binding |
| `ERR` `BadProtocolVersionUnsupported` | Protocol version mismatch | Send `ProtocolVersion = 0` and upgrade outdated peers |
| `BadSecurityChecksFailed` or `BadCertificateUntrusted` in `OPN` | Certificate not in trust list, expired, or hostname or URI mismatch | Trust the peer certificate on both sides and verify validity and `ApplicationUri` |
| `BadSecurityPolicyRejected` | Policy not offered by the endpoint | Choose a policy from `GetEndpoints` |
| `BadSecureChannelClosed` mid-session | Network drop, server restart, token expiry without renewal | Reconnect and restore; renew tokens at 75 percent of lifetime |
| `BadSecureChannelTokenUnknown` | Expired or unknown token id | Open a new channel |
| `BadSequenceNumberInvalid` | Lost or duplicated chunks, middlebox interference | Inspect network path; reconnect |
| `BadRequestTooLarge` / `BadResponseTooLarge` / `BadTcpMessageTooLarge` | Message exceeds negotiated limits | Reduce batch sizes or raise limits on both sides |
| `BadTcpServerTooBusy` | Server connection limit reached | Retry with backoff, reduce client connections |
| HTTPS request returns 4xx or 5xx | Wrong path, wrong `Content-Type`, gateway misrouting | Check URL path, headers and gateway logs |
| HTTPS `Publish` fails after some seconds | Proxy or gateway timeout shorter than the long poll | Lower the publishing interval or `timeoutHint`, or raise proxy timeouts |
| WebSocket closes immediately after upgrade | Subprotocol not offered or accepted, or proxy drops `Upgrade` | Offer `opcua+uacp` or `opcua+uajson` and configure proxy for WebSockets |
| WebSocket drops after idle period | Idle timeout on proxy or load balancer | Use OPC UA subscription keep-alives and WebSocket ping frames below the idle limit |
| TLS handshake failure on `opc.https`/`opc.wss` | Certificate chain, hostname or protocol version mismatch | Check trust chain, SAN, and supported TLS versions |
| Works on LAN, fails across NAT or firewall | Inbound port blocked | Open the port, use reverse connect, or use HTTPS or WebSockets through a proxy |

---

**Key Points**

- Part 6 defines three client/server transport families that combine a **transport protocol**, a **security protocol** and a **data encoding**, and servers advertise them as endpoints with transport profile URIs.
- **Binary TCP** (`opc.tcp`) uses UA-TCP framing (`HEL`/`ACK`/`ERR`/`RHE`) and UASC (`OPN`/`MSG`/`CLO`) with chunking, sequence numbers, token-based symmetric keys and renewal. It is the most efficient and widely deployed option, and it supports **reverse connect** for firewall-restricted sites.
- **HTTPS** (`opc.https`) maps each request/response to an HTTP POST over TLS, uses `application/opcua+uabinary` or `application/opcua+uajson`, has no `OpenSecureChannel` step, and delivers `Publish` data by long polling.
- **WebSockets** (`opc.wss`) gives a persistent full-duplex connection through HTTP Upgrade, with subprotocols `opcua+uacp` (binary with UASC framing) and `opcua+uajson` (JSON), and is the route for browser clients.
- Choose the transport by environment: Binary TCP inside plants, WebSockets or HTTPS for web and cloud integration, and always use TLS or `SignAndEncrypt` with current security policies.
- Effective limits (buffer sizes, `MaxMessageSize`, `MaxChunkCount`, timeouts, proxy idle limits) and the number of setup round trips have a large impact on reliability and latency.

**Conclusion**

Transport mappings are what let the same OPC UA services run in a PLC-adjacent control network, through a corporate proxy, in a cloud ingress, or inside a web browser. Binary TCP with UASC remains the efficient default for control-level communication, with its own application-layer security model, while HTTPS and WebSockets trade some efficiency for compatibility with web infrastructure by delegating channel security to TLS. A robust design selects the transport that fits the network topology, enforces strong security policies and certificate management, tunes message limits and timeouts across every hop, and keeps connections and sessions long-lived.

**Related Topics**

- OPC UA SecureChannel, Sessions and Security Policies (Part 2, Part 4, Part 7)
- OPC UA Application Instance Certificates, Trust Lists and GDS (Part 12)
- OPC UA Binary and JSON Data Encodings (Part 6)
- OPC UA Discovery (`FindServers`, `GetEndpoints`, LDS, LDS-ME)
- OPC UA Reverse Connect Deployment Patterns
- OPC UA PubSub (Part 14) with UDP, Ethernet, MQTT and AMQP
- OPC UA Profiles and Facets (Part 7) and Conformance Testing
- Reverse Proxies, API Gateways and TLS Termination for Industrial Protocols
- OPC UA over TSN and Real-Time Industrial Ethernet
- OPC UA SDKs and Stacks (open62541, asyncua, Eclipse Milo, .NET Standard Stack, node-opcua)