## OPC UA Client and Server Configuration


### Overview and Scope

OPC Unified Architecture (OPC UA, IEC 62541) is a platform-independent, service-oriented communication standard for industrial automation. A PLC takes part in an OPC UA system in one or both of two roles:

- **OPC UA Server:** The PLC publishes its variables, structures, methods, and optionally standardized information models in an *Address Space* that other applications can browse, read, write, subscribe to, and call.
- **OPC UA Client:** The PLC (or a SCADA, MES, historian, or edge gateway) connects to a server, typically another PLC, to read, write, and subscribe to remote data.

Configuration covers four areas: the **endpoint** (network address, transport, port), the **security** settings (policies, modes, certificates, user authentication), the **address space exposure** (which variables are visible and how), and the **runtime tuning** (sessions, subscriptions, sampling, limits).

Vendor menus, licensing, and capability limits differ between PLC families and firmware versions. Treat vendor-specific paths in this document as illustrative and verify them against the documentation for your exact firmware and engineering software.

### Architecture and Core Concepts

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="100%" role="img" aria-labelledby="topo-title">
<title id="topo-title">OPC UA Client/Server Topology (svg_diagram)</title>
<rect width="780" height="380" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Client/Server Topology (svg_diagram)</text>
<rect x="30" y="60" width="190" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="125" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">SCADA / HMI</text>
<text x="125" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC UA Client</text>
<rect x="30" y="150" width="190" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="125" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">MES / Historian</text>
<text x="125" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC UA Client</text>
<rect x="30" y="240" width="190" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="125" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Edge Gateway</text>
<text x="125" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC UA Client</text>
<rect x="290" y="130" width="110" height="100" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="345" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Switch /</text>
<text x="345" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Firewall</text>
<text x="345" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">TCP 4840</text>
<line x1="220" y1="90" x2="290" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="180" x2="290" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="270" x2="290" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="400" y1="180" x2="470" y2="150" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="470" y="50" width="290" height="190" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="485" y="68" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">PLC A</text>
<rect x="490" y="78" width="250" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="615" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC UA Server: Endpoints, Sessions</text>
<rect x="490" y="124" width="250" height="36" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="615" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Address Space: Nodes, Types, Methods</text>
<rect x="490" y="170" width="250" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="615" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC UA Client Function Blocks</text>
<line x1="615" y1="210" x2="615" y2="318" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="625" y="268" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">PLC A acts as client</text>
<rect x="470" y="290" width="290" height="70" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="485" y="308" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">PLC B</text>
<rect x="490" y="318" width="250" height="32" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="615" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC UA Server</text>

<text x="30" y="372" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Arrows point from client to server. A PLC can be a server, a client, or both.</text>

</svg>

**Key terms used throughout this reference:**

| Term | Meaning |
| --- | --- |
| **Application Instance Certificate** | An X.509 v3 certificate that identifies one OPC UA application (client or server) and carries its ApplicationUri. |
| **ApplicationUri** | A globally unique identifier of the application instance. It must match the URI entry in the certificate's Subject Alternative Name. |
| **Endpoint** | A combination of an endpoint URL, a security mode, a security policy, a transport profile, and the accepted user token types. |
| **SecureChannel** | The secured, token-based communication layer between client and server. |
| **Session** | An authenticated, application-level context created on top of a SecureChannel. |
| **Subscription** | A server-side container that periodically publishes notifications to the client. |
| **MonitoredItem** | A server-side watch on one node attribute (usually Value) inside a Subscription. |
| **NodeId** | The identifier of a node: namespace index plus identifier, for example `ns=3;s="DB1"."Speed"`. |
| **Namespace** | A URI-identified scope for NodeIds. The numeric namespace index is session-specific and must be resolved from the NamespaceArray. |
| **Address Space** | The server's graph of nodes (Objects, Variables, Methods, Types, Views) and their references. |

**Core service sets** used in everyday configuration and operation:

- **Discovery:** `FindServers`, `GetEndpoints`
- **SecureChannel:** `OpenSecureChannel`, `CloseSecureChannel`
- **Session:** `CreateSession`, `ActivateSession`, `CloseSession`
- **View and Attribute:** `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `Read`, `Write`, `HistoryRead`
- **Method:** `Call`
- **Subscription and MonitoredItem:** `CreateSubscription`, `CreateMonitoredItems`, `Publish`

### Transport, Endpoints, and Ports

| Transport Profile | URL Scheme | Encoding | Typical Use |
| --- | --- | --- | --- |
| UA-TCP UA-SC UA Binary | `opc.tcp://` | Binary | Default for PLCs; efficient and widely supported |
| HTTPS | `https://` | Binary or JSON | Traversing HTTP-oriented infrastructure |
| WebSockets | `opc.wss://` | Binary or JSON | Browser or cloud-oriented clients (support varies) |

- The IANA-registered port for OPC UA over TCP is **4840** (also the usual Local Discovery Server port). Many PLCs use 4840 for their embedded server; others let you change it.
- An endpoint URL has the form `opc.tcp://<host>:<port>[/<path>]`, for example `opc.tcp://192.168.0.10:4840`.
- The server returns its configured endpoint URLs in `GetEndpoints`. If the client connects through NAT, a port forward, or a DNS alias, the returned URL may differ from the one the client used. Clients commonly handle this by replacing the host in the returned URL, but behavior varies by client stack.

### Server Configuration on a PLC

#### Enabling the Server and Defining the Endpoint

Typical steps, which differ per engineering tool:

1. Confirm the PLC firmware supports an embedded OPC UA server and that any required runtime license is installed.
2. Enable the OPC UA server in the CPU or runtime properties.
3. Verify or set the network interface, IP address, and port (default 4840).
4. Set the **ApplicationName** and **ApplicationUri**. Make the URI unique per device, for example `urn:example:plant:line1:plc01`.
5. Configure security policies, modes, and the certificate (see Security Configuration).
6. Configure user authentication (anonymous, username/password, certificate).
7. Select which variables, structures, and methods to expose.
8. Download the configuration to the PLC and restart the server or runtime if required.

#### Exposing Variables to the Address Space

PLC vendors use one of two patterns:

- **Opt-in per variable or data block:** Each tag or DB must be flagged as accessible by OPC UA (and separately as writable). This is the more secure default.
- **Symbol configuration or whitelist:** An engineering object lists which symbols are published, with per-symbol access rights.

**Guidance for what to expose:**

- Publish only the data external consumers need. Do not publish the whole controller symbol table.
- Prefer structured data (UDTs, structures) for related values so clients receive a coherent type.
- Use stable, documented naming. Renaming a published tag changes its NodeId (for string identifiers) and breaks clients.
- Keep read-only as the default. Grant write access only to specific tags that a documented client needs to change.
- Expose engineering units and ranges (`EURange`, `EngineeringUnits` properties) where the platform supports them. Percent deadband filtering depends on `EURange`.

#### IEC 61131-3 to OPC UA Data Type Mapping

| IEC 61131-3 | OPC UA Built-in Type | Notes |
| --- | --- | --- |
| BOOL | Boolean |  |
| SINT / USINT | SByte / Byte |  |
| INT / UINT | Int16 / UInt16 |  |
| DINT / UDINT | Int32 / UInt32 |  |
| LINT / ULINT | Int64 / UInt64 |  |
| REAL | Float | 32-bit |
| LREAL | Double | 64-bit |
| BYTE / WORD / DWORD / LWORD | Byte / UInt16 / UInt32 / UInt64 | Bit strings are exposed as unsigned integers by most vendors |
| STRING / WSTRING | String | Encoding and max length handled by the vendor |
| DATE_AND_TIME | DateTime | Epoch and timezone semantics vary by vendor |
| TIME | Vendor-dependent (often Int32/UInt32 ms, or Double) | [Unverified] mapping differs between platforms; check the target PLC documentation |
| ARRAY | Same type with `ValueRank = 1` and `ArrayDimensions` | Large arrays can exceed message size limits |
| STRUCT / UDT | Structure DataType (with DataTypeDefinition) or flattened child variables | Clients need to support custom data types or read the dictionary |

A `Write` with the wrong data type fails with `BadTypeMismatch`. A client must send a Variant whose type matches the target node (for example, a Float for a REAL, not a Double).

#### Access Control and Permissions

Each Variable node carries several access-related attributes:

- **AccessLevel:** What the server supports for the variable (CurrentRead, CurrentWrite, HistoryRead, HistoryWrite).
- **UserAccessLevel:** What the currently authenticated user may do. It is the intersection of the server capability and the user's rights.
- **RolePermissions / UserRolePermissions:** Role-based permissions (introduced in specification version 1.04). Roles such as Observer, Operator, Engineer, and SecurityAdmin map to users or applications.

Use roles where the PLC supports them, and assign minimum necessary rights per client identity.

#### Server Resource Limits

Embedded PLC servers have fixed or configurable limits. Typical parameters (names and values are vendor-specific):

| Parameter | Purpose | Considerations |
| --- | --- | --- |
| Maximum sessions | Concurrent client sessions | Sized to the number of real clients plus reserve for reconnects |
| Maximum subscriptions (per session or total) | Subscription count | Reconnecting clients may temporarily hold stale sessions |
| Maximum monitored items | Total watched nodes | Largest driver of CPU and memory load |
| Minimum publishing interval | Fastest publish rate | Clients requesting faster rates are revised upward |
| Minimum sampling interval | Fastest sampling | Often tied to the PLC cycle time or a server timer |
| Maximum message size / chunk size | Large reads or arrays | Splitting reads avoids failures |
| Maximum nodes per Read/Write/Browse | Service call batching | Exceeding it returns `BadTooManyOperations` |
| Session timeout bounds | Min and max session lifetime | The client request is revised into this range |

[Inference] Heavy OPC UA load can affect PLC communication task time and overall CPU utilization. Treat the server as a shared resource and benchmark on target hardware.

#### Vendor Examples

The following is illustrative, not exhaustive, and is version-dependent. Verify against current vendor documentation.

| Platform | Server Configuration Approach | Notes |
| --- | --- | --- |
| Siemens S7-1500 / S7-1200 (TIA Portal) | Enable the server under the CPU properties (OPC UA > Server), then set security and authentication. Tags and DBs are flagged as accessible and writable from OPC UA. | Runtime license requirements and minimum firmware vary by model. PLC variables are commonly found under a vendor namespace index (often `ns=3` with string identifiers), but the index must always be resolved at runtime. |
| Beckhoff TwinCAT 3 | The TwinCAT OPC UA Server (TF6100) exposes symbols from the PLC runtime. | Configured through its own configuration tooling and certificate store. |
| CODESYS-based runtimes | Add a Symbol Configuration object to the application, enable OPC UA support, and set per-symbol access rights. | The server is part of the CODESYS runtime on many devices. |
| B&R Automation Studio | OPC UA server is configured in the system configuration, with variables flagged for OPC UA access. |  |
| Rockwell Logix | Historically exposed OPC UA through a separate software gateway rather than natively on the controller. | [Unverified] Native controller support may exist on newer firmware and hardware; check current documentation. |

### Security Configuration

#### Message Security Modes

| Mode | Integrity | Confidentiality | Use |
| --- | --- | --- | --- |
| None | No | No | Lab or isolated testing only |
| Sign | Yes | No | Rarely sufficient in production |
| SignAndEncrypt | Yes | Yes | Recommended for production |

#### Security Policies

| Security Policy | Status | Notes |
| --- | --- | --- |
| None | Insecure | No signing or encryption |
| Basic128Rsa15 | Deprecated | Weak; disable |
| Basic256 | Deprecated | SHA-1 based; disable |
| Basic256Sha256 | Widely supported | Good baseline for broad interoperability |
| Aes128_Sha256_RsaOaep | Current | Preferred where supported |
| Aes256_Sha256_RsaPss | Current | Stronger; supported on newer stacks |
| ECC-based policies (for example ECC_nistP256) | Introduced in newer specification versions | [Unverified] Support in PLC firmware is limited and version-dependent |

**Guidance:** Enable only the policies you need, prefer SignAndEncrypt with a current policy, and disable `None` and the deprecated policies in production. Each enabled endpoint is a possible attack surface and a possible configuration mismatch for clients.

#### Application Instance Certificates

Both client and server use X.509 v3 certificates. Important properties:

- **Subject Alternative Name (SAN):** Must contain a URI entry equal to the application's ApplicationUri, plus DNS name and/or IP address entries that match how clients address the server.
- **Key length:** Commonly 2048 to 4096 bits for RSA-based policies.
- **Signature algorithm:** SHA-256 or stronger for current policies.
- **Key usage:** `digitalSignature`, `nonRepudiation`, `keyEncipherment`, `dataEncipherment`, and for self-signed certificates `keyCertSign`. Extended key usage includes `serverAuth` and `clientAuth`.
- **Validity period:** Choose a lifetime you can operationally manage, and track expiry dates. An expired or not-yet-valid certificate fails with a time-validity error, so device clocks must be correct (use time synchronization such as NTP or PTP).

**Self-signed vs CA-signed:**

- *Self-signed* certificates are simple but must be manually exchanged and trusted in every peer.
- *CA-signed* certificates let peers trust a single issuing CA. This scales better and supports revocation lists, but requires CA infrastructure and a process.
- A **Global Discovery Server (GDS)** with certificate management can automate issuing and renewal where supported (OPC UA Part 12).

**Example: Generating a self-signed certificate with OpenSSL** (for a test client or software server; many PLCs generate their own keys internally):

```bash
cat > client_cert.cnf <<'EOF'
[req]
default_bits = 2048
prompt = no
default_md = sha256
distinguished_name = dn
x509_extensions = v3_ext

[dn]
CN = Plant Gateway
O = Example Plant

[v3_ext]
basicConstraints = CA:FALSE
keyUsage = digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment, keyCertSign
extendedKeyUsage = serverAuth, clientAuth
subjectAltName = URI:urn:example:plant:gateway01, DNS:gateway01.plant.local, IP:192.168.0.50
EOF

openssl req -x509 -new -nodes -newkey rsa:2048 \
  -keyout client_key.pem -out client_cert.pem \
  -days 730 -config client_cert.cnf

openssl x509 -in client_cert.pem -outform der -out client_cert.der
openssl x509 -in client_cert.pem -noout -text | grep -A1 "Subject Alternative Name"
```

**Output** (illustrative):

```text
            X509v3 Subject Alternative Name:
                URI:urn:example:plant:gateway01, DNS:gateway01.plant.local, IP Address:192.168.0.50
```

Protect private keys with strict file permissions, never share them, and never reuse one key pair across unrelated devices.

#### Certificate Trust Decision

```mermaid
flowchart TD
    A["Peer presents application certificate"] --> B{"Certificate in trusted store?"}
    B -- "Yes" --> C{"Validity dates and signature OK?"}
    B -- "No" --> D{"Issuer CA in trusted store?"}
    D -- "Yes" --> E{"Revocation check passes?"}
    D -- "No" --> F["Reject: BadCertificateUntrusted. Copy to rejected store for admin review"]
    E -- "Yes" --> C
    E -- "No" --> G["Reject: BadCertificateRevoked"]
    C -- "No" --> H["Reject: BadCertificateTimeInvalid or BadCertificateInvalid"]
    C -- "Yes" --> I{"ApplicationUri and hostname match certificate SAN?"}
    I -- "No" --> J["Reject: BadCertificateUriInvalid or BadCertificateHostNameInvalid"]
    I -- "Yes" --> K["Accept: SecureChannel can be opened"]
```

**Typical manual trust workflow (self-signed certificates):**

1. The client attempts to connect. The server rejects the unknown client certificate and stores it in a *rejected* list (many implementations do this).
2. An administrator reviews the rejected certificate, verifies its thumbprint out of band, and moves it to the server's *trusted* list.
3. The client also needs the server's certificate in its trusted store. Most client tools prompt the user, or the server certificate is imported manually.
4. Reconnect and verify the SecureChannel opens.

#### User Authentication

Identity is established at `ActivateSession` using a *UserIdentityToken*. The accepted token types are advertised per endpoint as *UserTokenPolicies*.

| Token Type | Description | Guidance |
| --- | --- | --- |
| Anonymous | No credentials | Avoid in production, or limit to read-only on non-sensitive data |
| UserName | Username and password, encrypted using the channel's security policy | Use only over SignAndEncrypt endpoints |
| X509 | Certificate-based user identity | Stronger; needs user certificate management |
| IssuedToken | External token (for example Kerberos or JWT) | Support in PLCs is limited |

- Do not send passwords on an endpoint with security policy `None`, since the password could be exposed.
- Use individual or per-application accounts, not one shared account, and map them to roles or permissions.
- Rotate credentials and review accounts on a schedule.

### Client Configuration

#### Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as PLC OPC UA Server
    C->>S: TCP connect to port 4840
    C->>S: Hello with buffer sizes and endpoint URL
    S-->>C: Acknowledge
    C->>S: GetEndpoints
    S-->>C: Endpoint list with policies and certificates
    C->>S: OpenSecureChannel with client certificate and nonce
    S-->>C: SecureChannel token and server nonce
    C->>S: CreateSession
    S-->>C: SessionId and server certificate
    C->>S: ActivateSession with user identity token
    S-->>C: Session activated
    C->>S: CreateSubscription
    S-->>C: SubscriptionId and revised parameters
    C->>S: CreateMonitoredItems
    S-->>C: Monitored item results
    loop Every publishing interval
        C->>S: Publish request
        S-->>C: Notification or KeepAlive
    end
    C->>S: CloseSession then CloseSecureChannel
```

#### Client Configuration Parameters

| Parameter | Purpose | Guidance |
| --- | --- | --- |
| Endpoint URL | Server address | Prefer a stable DNS name or fixed IP; it must match the server certificate SAN when security is enabled |
| Security policy and mode | Channel security | Select the highest policy supported by both sides |
| Client certificate and private key | Client identity | Must be trusted by the server |
| Server certificate trust | Validates the server | Do not blindly auto-accept server certificates in production |
| User identity | Anonymous, username, or certificate | Match the server's token policy |
| SecureChannel lifetime | Lifetime of the security token | Renew before expiry; a common practice is renewing at about 75% of the lifetime |
| Session timeout | Idle session expiry | The server may revise the requested value; the client must stay active within it |
| Request timeout | Per-service-call wait | Set above worst-case network and PLC response time |
| Reconnect policy | Behavior after failure | Use backoff to avoid reconnect storms against a PLC |
| Subscription parameters | Publish rate, keep-alive, lifetime | See Subscriptions and Monitored Items |
| Browse path or NodeId list | Targets | Resolve namespace indices via the NamespaceArray rather than hard-coding them |

**Namespace index handling:** Namespace indices are assigned per server and can change after a download or restart. Resolve a namespace URI to an index at connect time. Where the platform supports it, use browse paths or stable, string-based NodeIds.

#### Example: Python Client (asyncua)

**Example**

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://192.168.0.10:4840"
TEMP_NODE = 'ns=3;s="Line1_DB"."Temperature"'
SETPOINT_NODE = 'ns=3;s="Line1_DB"."Setpoint"'


class SubHandler:
    def datachange_notification(self, node, val, data):
        print(f"DataChange {node}: {val}")

    def status_change_notification(self, status):
        print(f"Subscription status change: {status}")


async def main():
    client = Client(url=URL, timeout=10)
    client.application_uri = "urn:example:plant:gateway01"
    client.name = "Plant Gateway"

    # Format: Policy,Mode,client_cert,client_key[,server_cert]
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem,server_cert.der"
    )
    client.set_user("opcua_reader")
    client.set_password("change-me")

    async with client:
        # Resolve the namespace index from its URI instead of hard-coding it
        ns_array = await client.get_namespace_array()
        print("Namespaces:", ns_array)

        temp = client.get_node(TEMP_NODE)
        print("Temperature:", await temp.read_value())

        # Write: the Variant type must match the node's data type (REAL -> Float)
        sp = client.get_node(SETPOINT_NODE)
        await sp.write_value(ua.DataValue(ua.Variant(25.0, ua.VariantType.Float)))

        # Subscribe with a 500 ms publishing interval
        sub = await client.create_subscription(500, SubHandler())
        await sub.subscribe_data_change(temp)
        await asyncio.sleep(10)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative):

```text
Namespaces: ['http://opcfoundation.org/UA/', 'urn:siemens:plc01', 'http://opcfoundation.org/UA/DI/', 'http://example.com/Line1']
Temperature: 23.7
DataChange ns=3;s="Line1_DB"."Temperature": 23.7
DataChange ns=3;s="Line1_DB"."Temperature": 23.9
```

API names, method signatures, and defaults can differ between library versions. Check the documentation for the version you install.

#### PLC as an OPC UA Client

Several PLC platforms provide client capability, usually through function blocks or a client configuration object:

- A connection or session object holds the endpoint URL, security settings, certificates, and credentials.
- Function blocks or instructions perform `Connect`, `Read`, `Write`, `Subscribe` (or cyclic reading), `Call` (methods), and `Disconnect`.
- Cyclic reads use a *polling* pattern driven by the PLC program. Subscriptions reduce bus load where supported.

**Design guidance for PLC clients:**

- Group reads into multi-node requests to reduce per-call overhead.
- Handle connection loss explicitly. Implement a state machine (idle, connecting, connected, error, retry with backoff).
- Check the status code of every service call and the per-node StatusCode. A `Good` service result can still carry a `Bad` value.
- Treat client function block availability, supported data types, and subscription support as version-dependent features of the target PLC platform.

#### External Clients and Tools

| Tool | Use |
| --- | --- |
| UaExpert (Unified Automation) | Graphical client for browsing, reading, writing, and subscribing; useful for commissioning |
| Prosys OPC UA Browser | Alternative graphical client |
| open62541 | C library for custom clients and servers |
| node-opcua | Node.js client and server stack |
| asyncua / opcua-asyncio | Python client and server |
| Eclipse Milo | Java client and server stack |

### Example: Simulated Server for Test Environments

Use a software server to test clients before connecting to real controllers.

**Example**

```python
import asyncio
from asyncua import Server, ua


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plc/")
    server.set_server_name("Simulated PLC")
    server.set_application_uri("urn:example:plant:line1:sim")

    await server.load_certificate("server_cert.der")
    await server.load_private_key("server_key.pem")
    server.set_security_policy([
        ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt,
    ])

    idx = await server.register_namespace("urn:example:plant:line1")
    line = await server.nodes.objects.add_object(idx, "Line1")
    temperature = await line.add_variable(idx, "Temperature", 20.0, ua.VariantType.Float)
    setpoint = await line.add_variable(idx, "Setpoint", 25.0, ua.VariantType.Float)
    await setpoint.set_writable()

    async with server:
        value = 20.0
        while True:
            await asyncio.sleep(1)
            value += 0.1
            await temperature.write_value(ua.Variant(value, ua.VariantType.Float))


asyncio.run(main())
```

Adding `ua.SecurityPolicyType.NoSecurity` to the policy list is useful for quick local testing but should not be used outside an isolated lab.

### Subscriptions and Monitored Items

A Subscription publishes batched notifications at a fixed *publishing interval*. Each MonitoredItem samples a node at its *sampling interval* and queues changes. The server revises requested values to what it supports, so always read back the revised parameters.

**Subscription parameters:**

| Parameter | Meaning |
| --- | --- |
| PublishingInterval ($T_{publish}$) | Time between publish cycles |
| MaxKeepAliveCount ($N_{keepalive}$) | Publish cycles with no data before a keep-alive is sent |
| LifetimeCount ($N_{lifetime}$) | Publish cycles without a client `Publish` request before the subscription is deleted |
| MaxNotificationsPerPublish | Cap on notifications per message |
| Priority | Relative priority among subscriptions |
| PublishingEnabled | Enables or disables publishing |

**MonitoredItem parameters:**

| Parameter | Meaning |
| --- | --- |
| SamplingInterval | How often the server samples the node |
| QueueSize | Number of buffered notifications between publishes |
| DiscardOldest | Whether the oldest or newest value is dropped on overflow |
| DataChangeFilter trigger | Status, StatusValue, or StatusValueTimestamp |
| Deadband | Absolute or percent threshold for value changes |

The key timing relationships:

$$T_{keepalive} = N_{keepalive} \times T_{publish}$$



$$T_{lifetime} = N_{lifetime} \times T_{publish}$$

The specification requires the lifetime count to be at least three times the keep-alive count:

$$N_{lifetime} \ge 3 \times N_{keepalive}$$

The percent deadband filter reports a change only when the value moves by more than a percentage of the engineering range:

$$|v_{new} - v_{last}| > \frac{p}{100}\,(EU_{high} - EU_{low})$$

For a worst-case queue size, where every sample produces a change during a client outage of duration $T_{outage}$:

$$Q \ge \left\lceil \frac{T_{outage}}{T_{sample}} \right\rceil$$

**Worked example:**

- $T_{publish} = 1000\ ms$, $N_{keepalive} = 10$ gives a keep-alive interval of $10\ s$.
- $N_{lifetime} = 30$ gives a subscription lifetime of $30\ s$ without client `Publish` requests.
- A temperature with $EU_{low} = 0$ and $EU_{high} = 200$ and a percent deadband $p = 0.5$ reports only changes larger than $\frac{0.5}{100} \times 200 = 1.0$ degrees.
- With $T_{sample} = 500\ ms$ and a tolerated $T_{outage} = 10\ s$, $Q \ge 20$.

**Tuning guidance:**

- Match the sampling interval to the process dynamics, not to the PLC scan time.
- Use deadbands on analog values to cut traffic, and use `StatusValue` triggers for discrete values.
- Use queues (size greater than 1) for event-like data where every change matters, and size 1 for "latest value" data.
- Spread subscriptions across clients logically rather than creating many tiny subscriptions.
- [Inference] A worst-case notification rate of $R = N_{items}/T_{sample}$ gives a useful upper bound for load planning. For example, 200 items at 500 ms gives 400 notifications per second if every item changed on every sample. Real load is usually much lower with deadbands.

### Discovery, Reverse Connect, and Redundancy

- **Discovery:** `GetEndpoints` is the primary mechanism for a client to learn a server's security options. A **Local Discovery Server (LDS)** can register servers on a host, and multicast-based discovery (mDNS) can announce servers on a subnet. Many PLC deployments disable multicast discovery and use fixed endpoint URLs.
- **Reverse Connect (specification 1.04 and later):** The server initiates the TCP connection to the client, and the client then runs the normal OPC UA handshake over it. This allows the firewall to permit only outbound connections from the PLC zone. [Unverified] PLC firmware support for reverse connect is limited.
- **Redundancy:** The specification defines server and client redundancy modes (cold, warm, hot). On a PLC system this usually means a redundant controller pair with a shared or failover endpoint. Check how the vendor exposes `ServerRedundancy` and what the client must do on failover.

### Network and Firewall Considerations

| Item | Guidance |
| --- | --- |
| TCP port | Allow the server port (default 4840) from specific client IPs only |
| Discovery | mDNS uses UDP 5353 if enabled; usually not needed in production |
| Hostname/IP | The address clients use must appear in the server certificate SAN |
| NAT and port forwarding | Can break endpoint URL matching; consider a DNS name valid on both sides |
| Time | Synchronize all devices (NTP or PTP); certificates and token validation depend on correct time |
| Segmentation | Place PLCs in a controlled zone, with a DMZ or gateway between OT and IT networks, in line with IEC 62443 zone and conduit practice |
| MTU/fragmentation | Large messages are chunked by OPC UA; keep buffer sizes within what both sides support |
| QoS | OPC UA Client/Server is not real-time deterministic; do not use it for hard real-time control loops |

### End-to-End Commissioning Workflow

1. **Plan the data:** Define the list of variables, types, units, ranges, access (read or write), and the consuming clients.
2. **Plan security:** Choose policies and modes, certificate strategy (self-signed or CA), user model, and the network path.
3. **Prepare the server:**
   1. Enable the OPC UA server and set endpoint, ApplicationUri, and name.
   2. Generate or install the server certificate with correct SANs.
   3. Enable only the required security policies and tokens.
   4. Flag the required variables, and set write access only where needed.
   5. Download to the PLC and restart the server if required.
4. **Verify the endpoint:** Use a client tool to call `GetEndpoints` and confirm the URL, policies, modes, and token types.
5. **Prepare the client:** Create or import the client certificate, configure the endpoint, policy, mode, and credentials.
6. **Establish trust:** Exchange and trust certificates in both directions (or install the shared CA).
7. **Connect and browse:** Confirm the session opens, resolve the namespace indices, and browse to the target nodes.
8. **Test reads, writes, and subscriptions:** Check data types, status codes, update rates, and deadbands.
9. **Test failure behavior:** Disconnect the network, restart the PLC, and expire a certificate in a test setup; verify reconnection and alarming.
10. **Document and back up:** Record endpoints, certificate thumbprints, expiry dates, account names, node lists, and configuration exports.

### Troubleshooting Guide

| Symptom or Status Code | Likely Cause | Typical Fix |
| --- | --- | --- |
| `BadCertificateUntrusted` | Peer certificate not in trusted store | Move the certificate from the rejected list to the trusted list after verifying its thumbprint, or install the issuing CA |
| `BadCertificateHostNameInvalid` | Endpoint host does not match certificate DNS/IP SAN | Regenerate the certificate with the correct SAN, or connect using a matching name |
| `BadCertificateUriInvalid` | ApplicationUri differs from the certificate URI SAN | Make the ApplicationUri and the SAN URI identical |
| `BadCertificateTimeInvalid` | Expired or not-yet-valid certificate, or wrong device clock | Renew the certificate and synchronize time |
| `BadSecurityChecksFailed` | General security validation failure | Check the logs on both sides for the specific certificate or signature issue |
| `BadSecurityPolicyRejected` | Policy not enabled on the server | Enable a common policy or change the client selection |
| `BadIdentityTokenRejected` / `BadIdentityTokenInvalid` | Token type not allowed for the endpoint, or malformed token | Match the token to the endpoint's UserTokenPolicy |
| `BadUserAccessDenied` | Wrong credentials, or insufficient rights | Verify the account and role mapping |
| `BadTooManySessions` | Session limit reached, often stale sessions after unclean disconnects | Close old sessions, raise the limit if supported, shorten the session timeout |
| `BadNodeIdUnknown` | Namespace index changed or the tag is not published | Re-resolve the namespace, check the tag's OPC UA flag, and verify the NodeId string |
| `BadNotWritable` / `BadUserAccessDenied` on write | Variable is read-only or the user lacks write permission | Enable write access on the variable and grant the role |
| `BadTypeMismatch` | Variant type differs from the node data type | Send the exact type (Float vs Double, Int16 vs Int32) |
| `BadTooManyOperations` or `BadTooManyMonitoredItems` | Request exceeds server limits | Split requests into smaller batches, reduce the number of monitored items |
| Connection succeeds but values are stale | Subscription lifetime expired, or the sampling interval is too long | Check keep-alive and lifetime counts, and read back the revised parameters |
| Client connects to `None` only | Secure endpoints disabled or certificate not accepted | Enable secure policies and complete the trust exchange |

For exact numeric StatusCode values, consult the OPC UA specification's StatusCode table (Part 6) or your stack's documentation.

### Hardening Checklist

- Disable the security policy `None` and the deprecated policies (Basic128Rsa15, Basic256) in production.
- Require `SignAndEncrypt`.
- Disable anonymous access, or restrict it to harmless read-only nodes.
- Use unique credentials per client, and apply role-based permissions where available.
- Expose only needed variables, and keep write access minimal.
- Use CA-signed certificates and revocation checking where the infrastructure allows.
- Track certificate expiry dates and rehearse renewal.
- Restrict network access to the server port by source IP, and segment the network.
- Keep PLC firmware and OPC UA stack versions current, subject to your change control process.
- Log connection attempts, rejected certificates, and write operations, and send logs to a central system where possible.
- Back up the server configuration and certificate stores.

### Common Design Patterns

| Pattern | Description | When to Use |
| --- | --- | --- |
| **Direct SCADA to PLC** | SCADA client subscribes directly to each PLC's server | Small to medium systems with few PLCs |
| **Aggregating server** | A gateway server aggregates many PLC servers and exposes one address space | Large sites, to limit session counts on PLCs and centralize security |
| **PLC to PLC client** | One PLC reads or writes data on another through client function blocks | Peer data exchange across vendors |
| **Edge gateway to cloud** | An edge client subscribes locally and forwards data via MQTT or cloud connectors | IT/OT integration |
| **Companion specification** | The server exposes a standardized model (for example machinery or PackML-type models) | Interoperability between machines from different vendors |

**Key Points**

- A PLC can act as an OPC UA server, client, or both, and each role has its own security, session, and address space settings.
- An endpoint is defined by URL, security mode, security policy, and user token types. Clients discover these through `GetEndpoints`.
- Certificates must have a matching ApplicationUri and SAN host entries, valid dates, and be trusted by the peer. Most connection failures during commissioning are certificate or trust issues.
- Prefer `SignAndEncrypt` with a current policy, disable `None` and deprecated policies, and avoid anonymous access in production.
- Expose only needed variables, with read-only as the default, and resolve namespace indices at runtime.
- Match write data types exactly, since a type mismatch is rejected.
- Subscription timing follows $T_{keepalive} = N_{keepalive} \times T_{publish}$ with $N_{lifetime} \ge 3 \times N_{keepalive}$, and the server may revise any requested parameter.
- Vendor menus, licensing, and limits are version-dependent, so confirm them against the documentation for your hardware and firmware.
- OPC UA Client/Server is not a deterministic real-time protocol, so keep hard real-time control outside it.

**Conclusion**

Reliable OPC UA configuration comes from treating it as a combination of an engineered address space, a managed trust relationship, and tuned runtime resources. Define the data and security model first, commission the endpoint and certificates carefully, validate with an independent client, and test failure and recovery behavior before going live.

**Next Steps**

- Practice a full trust exchange between a software client and a software server using self-signed certificates.
- Build a PLC-side client state machine with reconnect and backoff logic.
- Benchmark monitored item counts and sampling rates against the target PLC.

**Related Topics**

- OPC UA Information Modeling and Companion Specifications
- OPC UA Certificate Management and Global Discovery Server (GDS)
- OPC UA PubSub (UDP, MQTT, and TSN transport)
- OPC UA Aggregating and Gateway Servers
- OPC UA Methods and Events (Alarms and Conditions)
- OPC UA Historical Access
- IEC 62443 Zones, Conduits, and PLC Network Segmentation
- OPC UA to MQTT Bridging and IT/OT Integration
- Time Synchronization (NTP, PTP) for Industrial Networks
- Diagnostics and Logging for Industrial Protocols