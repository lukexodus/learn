## OPC Classic Overview


### Overview

**OPC Classic** is the family of industrial interoperability specifications published by the OPC Foundation (originally "OLE for Process Control") between the mid-1990s and the 2000s. It defines standard software interfaces that let HMI, SCADA, historian, and MES applications read and write data from PLCs, drives, and other devices without each application needing a custom driver for each vendor's protocol.

OPC Classic is built on Microsoft's **COM** (Component Object Model) and **DCOM** (Distributed COM) technologies, so it runs only on Windows. This tie to Windows is the defining characteristic of the Classic generation, and it is the main reason the OPC Foundation later created OPC UA as a platform-independent successor.

Before OPC, every SCADA package shipped its own library of device drivers. A plant with 10 SCADA products and 20 PLC families needed up to 200 driver combinations. OPC replaced this with a two-sided model: each device vendor writes one **OPC server**, and each application writes one **OPC client**. Any client then works with any server.

$$N_{drivers,\ without\ OPC} = N_{apps} \times N_{devices} \qquad N_{interfaces,\ with\ OPC} = N_{apps} + N_{devices}$$

For 10 applications and 20 device families, that reduces 200 custom drivers to 30 standard interfaces.

**Key Points**

- OPC Classic is a set of **separate specifications**: Data Access (DA), Alarms and Events (A&E), Historical Data Access (HDA), plus related ones such as Batch, XML-DA, and Data eXchange (DX).
- It is based on **COM/DCOM**, so servers and clients run on Windows. Remote access depends on DCOM configuration.
- Each specification covers one function. A server that provides live values (DA) does not automatically provide alarms (A&E) or history (HDA).
- OPC Classic has **no built-in security model** beyond Windows and DCOM security, and it has no standard information model for describing complex data.
- OPC Classic is widely installed in existing plants. New designs generally use OPC UA, and OPC Classic remains relevant for maintenance, migration, and integration with legacy equipment.
- Product details, supported specification versions, and DCOM behavior vary by vendor and Windows version, so verify them against the product documentation.

### Architecture

```mermaid
flowchart LR
    subgraph Apps[OPC Clients]
        A1[HMI / SCADA]
        A2[Historian]
        A3[MES / Reporting]
    end
    subgraph Servers[OPC Servers]
        S1[OPC DA Server]
        S2[OPC A&E Server]
        S3[OPC HDA Server]
    end
    subgraph Devices[Field Devices]
        D1[PLC A - vendor protocol]
        D2[PLC B - vendor protocol]
        D3[Drive / instrument]
    end
    A1 -->|COM / DCOM| S1
    A1 -->|COM / DCOM| S2
    A2 -->|COM / DCOM| S1
    A2 -->|COM / DCOM| S3
    A3 -->|COM / DCOM| S3
    S1 --> D1
    S1 --> D2
    S2 --> D1
    S3 --> D3
```

An OPC server sits between the application and the device. On its device side, it uses the **vendor's own protocol** (for example Modbus, a proprietary PLC protocol, or an Ethernet fieldbus). On its application side, it exposes **standard COM interfaces**. OPC therefore standardizes the software interface to the data, and it does not replace the underlying field protocol.

### The OPC Classic Specification Family

| Specification | Purpose | Data model | Typical use |
| --- | --- | --- | --- |
| **OPC DA** (Data Access) | Read, write, and subscribe to current process values | Items with value, quality, and timestamp | Live HMI and SCADA data |
| **OPC A&E** (Alarms and Events) | Report alarm conditions and event notifications | Event records with category, severity, and source | Alarm lists, event logging |
| **OPC HDA** (Historical Data Access) | Retrieve stored time-series data and aggregates | Time-stamped value histories | Trending, reports, analysis |
| **OPC Batch** | Exchange batch-process data | Batch and recipe-related structures | Batch plants |
| **OPC DX** (Data eXchange) | Server-to-server data transfer | Item exchange between servers | Linking servers from different vendors |
| **OPC XML-DA** | Data access over SOAP/XML web services | XML representation of DA | Cross-platform access (limited adoption) |
| **OPC Security** | Describes security for OPC servers | Access control concepts | Securing server access |
| **OPC Common** | Shared interfaces such as server browsing and shutdown | Common definitions | Used by the other specifications |

Most plants use **DA** heavily, **A&E** and **HDA** less often. [Inference] Many deployments rely on DA alone, with alarms and history handled inside the SCADA or historian software.

### Foundation Technology: COM and DCOM

OPC Classic servers are COM components. A COM client creates an object from a server through a registered identifier and then calls the object's methods through interfaces.

| Term | Meaning |
| --- | --- |
| **COM** | Microsoft's binary interface standard for software components on one Windows machine |
| **DCOM** | Extension of COM that allows calls across machines over the network, using RPC |
| **CLSID** | A globally unique identifier registered for each COM class, used by clients to locate the server |
| **ProgID** | A readable name for the server, such as `Vendor.OPCServer.1`, mapped to the CLSID |
| **Interface** | A defined set of methods, such as `IOPCServer` or `IOPCItemMgt` |
| **Registry** | The Windows registry holds the registration of each COM server |

Because the server is a registered COM component, installation requires **registering** the server on the host machine. Clients on other machines use DCOM to reach it.

#### DCOM Dependencies

DCOM remote access involves several configuration layers, and a mistake in any layer breaks the connection:

- **Authentication level and impersonation** settings for the machine and for the specific server.
- **Launch and activation permissions** and **access permissions** for the users or groups.
- **Matching user accounts** or domain membership between client and server machines.
- **Firewall rules**: DCOM uses the RPC endpoint mapper on TCP port 135 plus a range of dynamically assigned ports, unless the port range is restricted. [Unverified] The exact port range behavior depends on the Windows version and configuration.
- **Name resolution** between machines.
- **Server identity** settings (which account the server process runs under).

These requirements make DCOM setup a leading source of OPC Classic problems, especially between machines in different domains or workgroups, and after Windows security updates have tightened DCOM defaults. Many integrators use **OPC tunneling or bridging products** (which carry OPC data over a plain TCP connection between two local COM endpoints) to avoid DCOM across machines.

### OPC Data Access (DA)

OPC DA is the most widely deployed Classic specification. It gives clients access to current data from a server's address space.

#### Core Object Model

```mermaid
flowchart TD
    S[OPC Server object] --> G1[OPC Group 1 - 500 ms update]
    S --> G2[OPC Group 2 - 5000 ms update]
    S --> B[Browse interface - address space]
    G1 --> I1[Item: PLC1.Tank1.Level]
    G1 --> I2[Item: PLC1.Tank1.Temp]
    G2 --> I3[Item: PLC1.Totals.Volume]
```

| Object | Role |
| --- | --- |
| **Server** | The top-level object. Provides status, browsing, and group creation. |
| **Group** | A collection of items with shared settings: update rate, deadband, active state, and callback behavior. A client typically creates one group per update rate. |
| **Item** | A single data point, referenced by an **item ID** (a string identifying the tag in the server). Each item has a value, a quality, and a timestamp. |
| **Browser** | Lets the client explore the server's hierarchical or flat address space. |

#### Item Properties: Value, Quality, Timestamp

Every item read returns a triplet:

$$\text{Item} = (\text{Value},\ \text{Quality},\ \text{Timestamp})$$

- **Value** is a COM `VARIANT`, which can hold integers, floats, booleans, strings, or arrays. The item's **canonical data type** is determined by the server, and the client can request a different **requested data type**, which the server converts if it supports the conversion.
- **Quality** is a 16-bit field describing trustworthiness. Its main parts are:

| Quality bits | Meaning |
| --- | --- |
| Quality (top 2 bits) | **Good**, **Bad**, or **Uncertain** |
| Substatus | The reason, for example not connected, device failure, sensor failure, last known value, or sensor out of calibration |
| Limit status | Whether the value is constrained (low limited, high limited, or constant) |

Always evaluate quality along with the value. A value with **Bad** quality must not be used for control decisions or displayed as if it were valid. A common application error is showing the last numeric value without checking the quality flag.

- **Timestamp** is normally the time the server or device obtained the value, expressed in UTC. [Inference] Whether the timestamp reflects the device's sample time or the server's read time depends on the server implementation, so confirm this in the product documentation when timing accuracy matters.

#### Access Methods

OPC DA clients obtain data in three ways.

| Method | Description | Characteristics |
| --- | --- | --- |
| **Synchronous read** | The client calls and waits for the values | Simple, but blocks the client and is not efficient for many items |
| **Asynchronous read** | The client requests values and receives a callback when they are ready | Does not block, suited to larger reads |
| **Subscription (advise)** | The client registers a callback and the server sends data **on change** or at the group update rate | Most efficient and most common for live displays |

With subscriptions, the server evaluates the items at the group's **update rate** and notifies the client only when a value changed by more than the group's **percent deadband** (for analog items) or whenever it changed (for discrete items). This reduces network and processing load.

**Cache versus device reads.** A synchronous or asynchronous read can come from the server's **cache** (the last values it holds, which is fast) or directly from the **device** (which forces a new request, and is slower). Subscription data comes from the cache. A server's cache is only as current as the server's own polling of the device.

#### Item IDs and the Address Space

The server's **address space** can be **flat** (a list of items) or **hierarchical** (a tree of branches and leaves). Item IDs are strings in a vendor-defined syntax, for example:

```plaintext
Channel1.Device1.Tank1.Level          Hierarchical tag in a server's namespace
PLC1.DB10.DBD4                        Direct address style used by some servers
```

The syntax is **vendor-specific**, because OPC DA only defines how items are named and browsed, not what the names look like. Moving a project between servers from different vendors usually means renaming or remapping every item.

#### Groups and Update Rate

A group's settings determine its behavior:

| Setting | Effect |
| --- | --- |
| **Update rate** | How often the server evaluates the group's items. A shorter interval increases load. |
| **Active state** | An inactive group stops updating. Used to pause data for screens not in view. |
| **Percent deadband** | Minimum change in an analog value, as a percentage of its engineering range, required to trigger a notification |
| **Time bias and locale** | Settings for time and language handling |

**Example**

A client reads 1,000 items for a trend display and uses an update rate of 1 second. If the server polls the PLC at the same rate and each value changes only occasionally, a percent deadband of 0.5 percent suppresses most notifications, so the network carries only meaningful changes.

#### Version Differences

OPC DA exists in several versions:

| Version | Notable points |
| --- | --- |
| **DA 1.0** | Original specification, with a basic group and item model |
| **DA 2.05a** | Widely deployed, provides the group and callback model and an interface set including `IOPCServer`, `IOPCItemMgt`, `IOPCSyncIO`, and `IOPCDataCallback` |
| **DA 3.0** | Adds features such as browsing improvements, item properties, and the ability to read item quality and timestamp without a group; still based on COM |

[Unverified] Version support differs by product. Many clients and servers support DA 2.05a, with DA 3.0 support less consistent, so confirm the versions that both sides support before commissioning.

### OPC Alarms and Events (A&E)

OPC A&E defines how a server publishes **notifications of conditions and events**, separate from continuous process values.

| Concept | Description |
| --- | --- |
| **Simple event** | A one-time occurrence, such as an operator action or a system message |
| **Tracking event** | An event that records a change or action on a condition |
| **Condition event** | A notification about a state change of a condition, such as an alarm becoming active, acknowledged, or inactive |
| **Event category** | A classification of events, for example process, system, or operator events |
| **Event area (source)** | The place in the plant or system model where the event originates |
| **Severity** | A number from 1 to 1000 expressing urgency |
| **Acknowledgment** | A client can acknowledge condition events, which updates the alarm state |

Clients subscribe to events with **filters** (by event type, category, severity range, or area) and receive notifications through callbacks. A&E gives an alarm client the alarm state and the acknowledgment function, but it does not define the alarm logic itself, so the device or server determines when a condition becomes active.

[Inference] A&E adoption has been lower than DA, and many systems evaluate alarms inside the SCADA application rather than through an A&E interface.

### OPC Historical Data Access (HDA)

OPC HDA lets clients **retrieve stored time-series data** from a data archive, such as a historian, instead of the current value.

| Capability | Description |
| --- | --- |
| **Raw data reads** | Retrieve stored values for an item over a time range |
| **Processed (aggregate) reads** | Retrieve computed results over intervals, such as average, minimum, maximum, count, and total |
| **Read at specific times** | Retrieve values interpolated at given timestamps |
| **Modified data and annotations** | Access to edited values and comments, where supported |
| **Insert, replace, and delete** | Write operations to the archive, where supported |

HDA clients can specify the time range with absolute times or with **relative time strings** (for example, "NOW-1H" for one hour ago, as defined by the specification). Each stored value carries quality and timestamp like a DA value.

HDA is typically implemented by the historian product, and PLCs themselves rarely provide it. A trending client can combine DA (live values) with HDA (history of the same tags).

### Typical Deployment Topologies

```mermaid
flowchart LR
    subgraph Local[Same machine - COM]
        C1[OPC Client] --> S1[OPC Server]
        S1 --> P1[PLC]
    end
    subgraph Remote[Separate machines - DCOM]
        C2[OPC Client on PC A] -->|DCOM over network| S2[OPC Server on PC B]
        S2 --> P2[PLC]
    end
    subgraph Tunnel[Tunnelled - TCP bridge]
        C3[OPC Client] --> T1[Tunnel endpoint A]
        T1 -->|plain TCP or secured TCP| T2[Tunnel endpoint B]
        T2 --> S3[OPC Server]
        S3 --> P3[PLC]
    end
```

| Topology | Advantage | Concern |
| --- | --- | --- |
| **Client and server on the same PC** | No DCOM remote setup, simplest and most reliable | Requires the client application to run on the server PC |
| **Client on one PC, server on another (DCOM)** | Native OPC, no extra products | Complex DCOM configuration, firewall holes, security risk |
| **Tunneling or bridging software** | Avoids DCOM, uses a configurable TCP port | Extra product to install, license, and maintain |
| **OPC server on the PLC-connected PC with a gateway to OPC UA** | Allows modern clients to access Classic servers | Extra translation layer, with its own configuration and latency |

A widely used pattern is to **keep the OPC server on the same machine as the client application** whenever possible, and to carry data between machines through a more network-friendly mechanism (a tunnel, a database, or OPC UA).

### Configuring an OPC DA Connection (Typical Steps)

1. **Install and register the OPC server** on the PC that connects to the PLC, and configure its **communication channel** (protocol, IP address or serial settings, and device parameters).
2. **Define tags (items)** in the server, either by importing from the PLC project, browsing the device, or entering addresses manually. Set data types, scaling, and access rights.
3. **Test the server** with a generic OPC client (a test or diagnostic client) before connecting the real application, and confirm that values are good quality and match the PLC.
4. **Configure the client**: select the server by its ProgID (on the local or remote machine), create groups with suitable update rates, and add items.
5. **For remote clients, configure DCOM**, user accounts, permissions, and firewall rules, or install a tunneling product.
6. **Verify quality and timestamps**, test behavior when the PLC is disconnected (quality should become bad), and test recovery after the connection returns.
7. **Document** the item list, update rates, DCOM or tunnel settings, and server and client versions.

### Reading Data: Conceptual Example

The following pseudocode shows the sequence of an OPC DA client application. It is conceptual, since real client code uses a COM-capable language or an OPC client library, and call names differ by library.

```plaintext
server = CreateOpcServer(progId = "Vendor.OPCServer.1", host = "localhost")

group = server.AddGroup(
    name        = "FastGroup",
    updateRate  = 500 ms,
    deadband    = 0.5 percent,
    active      = TRUE)

item1 = group.AddItem("Channel1.Device1.Tank1.Level")
item2 = group.AddItem("Channel1.Device1.Tank1.Temp")

group.OnDataChange = Handler(values, qualities, timestamps)
    FOR EACH item IN values
        IF quality(item) is GOOD THEN
            UpdateDisplay(item, value(item), timestamp(item))
        ELSE
            ShowInvalid(item, quality(item))      // Do not show a stale number as valid
        END IF
    END FOR
END Handler
```

The handler checks the **quality** before using the value. This is the key habit for reliable OPC clients.

### Exposing a PLC to OPC Classic

A PLC does not usually speak OPC Classic itself. The usual arrangements are:

| Arrangement | Description |
| --- | --- |
| **Vendor OPC server application on a PC** | The PLC vendor provides a Windows OPC DA server that communicates with the PLC through its native protocol and exposes tags to clients |
| **Third-party multi-protocol OPC server** | A single server product with drivers for many PLC brands and protocols, so one server serves several device families |
| **Embedded OPC server** | Some PLCs and industrial PCs run an OPC server on a Windows-based runtime, such as a soft PLC on a Windows industrial PC |
| **Gateway or protocol converter** | A device or software that translates between a fieldbus or Ethernet protocol and OPC |

A PLC engineer's work is mainly to make the **data available in a stable, documented form** in the PLC: a dedicated data block or tag group, consistent data types, documented scaling, and a heartbeat. The OPC server then references those addresses. The same register-mapping and word-order concerns that apply to other protocols apply to the server's device driver, since it still reads PLC memory through a native protocol.

### Strengths of OPC Classic

- **Vendor neutrality**: Many PLC, drive, and instrument vendors provide OPC servers, and many applications include OPC clients.
- **Wide installed base**: Large numbers of plants use OPC DA, with extensive product and support knowledge available.
- **Efficient subscriptions**: On-change reporting with deadbands reduces the traffic from the server to the client.
- **Standardized quality and timestamp**: Each value carries its trustworthiness and time.
- **Simple basic model**: Server, group, and item are easy to understand and implement.

### Limitations of OPC Classic

| Limitation | Consequence |
| --- | --- |
| **Windows-only (COM/DCOM)** | Cannot run natively on Linux, embedded real-time systems, or mobile devices, and it ties the architecture to the Windows platform |
| **DCOM complexity** | Remote configuration is difficult, fragile, and a frequent source of faults |
| **Weak security** | Relies on Windows and DCOM security, which is hard to configure correctly, and DCOM requires broad firewall openings |
| **Firewall unfriendliness** | Dynamic RPC ports are hard to pass through firewalls and network segmentation |
| **No standard information model** | Item names, structures, and meaning are vendor-specific, so complex data (for example a motor with several related values) has no standard representation |
| **Separate specifications** | DA, A&E, and HDA have different interfaces and address models, so combining them is awkward |
| **Limited data types** | Structured and custom data types are poorly supported |
| **Platform and lifecycle risk** | Depends on Windows versions and Microsoft's DCOM hardening changes over time, and a large part of the vendor ecosystem has moved focus to OPC UA |
| **Scalability and reliability** | A COM server and its callbacks can fail in ways that are hard to detect, such as a hung callback or a stalled server |

[Inference] The DCOM-related limitations are the main practical reasons organizations migrate away from OPC Classic, since they dominate the support effort in multi-machine installations.

### Comparison with OPC UA

| Aspect | OPC Classic | OPC UA |
| --- | --- | --- |
| Technology base | COM / DCOM | Platform-independent protocol stack with its own binary and web-service transports |
| Platform support | Windows only | Windows, Linux, embedded devices, cloud, and others |
| Specifications | Separate DA, A&E, HDA interfaces | Unified address space covering data, alarms, and history |
| Data modeling | Flat or simple hierarchy, vendor-defined names | Rich, extensible information model with object types and companion specifications |
| Security | Windows and DCOM security | Built-in authentication, signing, and encryption |
| Network and firewall | Dynamic RPC ports, DCOM | A single configurable port, designed for firewall passage |
| Discovery | Registry and COM-based | Discovery services and endpoint descriptions |
| Embedded implementation | Not practical | Designed to run on controllers and devices |
| Status | Mature, installed base, limited new development | Current standard, actively developed |

For existing plants, a gradual path is common: keep Classic servers where devices require them, and add a bridge that makes the data available over OPC UA.

### Migration and Coexistence

Ways to connect OPC Classic and OPC UA systems:

| Approach | Description | Notes |
| --- | --- | --- |
| **UA wrapper (Classic server to UA)** | A product exposes a Classic DA, A&E, or HDA server as a UA server | Lets UA clients reach legacy servers. The wrapper must run on the same machine as the Classic server or use DCOM. |
| **UA proxy (UA server to Classic)** | A product makes a UA server look like a Classic server | Lets legacy Classic clients use data from modern UA servers |
| **Replace the server** | Install a UA-capable server or use a PLC's built-in UA server | Cleanest result, depending on vendor support |
| **Gateway or edge device** | A device collects data from legacy sources and republishes it over UA | Useful as an additional isolation boundary |

```mermaid
flowchart LR
    P[PLC] --> CS[OPC Classic DA Server]
    CS --> W[UA Wrapper on the same PC]
    W -->|OPC UA, secured| UC[OPC UA Clients, MES, Cloud]
    CS --> LC[Legacy Classic Client on the same PC]
```

Migration considerations:

- **Inventory** every Classic server and client: versions, machines, item counts, update rates, and DCOM dependencies.
- **Map names** from Classic item IDs to UA node IDs, since the formats differ, and decide how to represent structures and units.
- **Check quality mapping**: Classic quality codes map to UA status codes through defined rules, though some detail may be lost.
- **Plan security**: UA offers certificates and encryption, and the plan should include certificate management.
- **Test performance and timestamps** through the wrapper, since an extra layer adds latency.
- **Keep the Windows version and patches** under control, because DCOM behavior has changed with Microsoft security updates. [Unverified] The details depend on the specific Windows releases involved.

### Security Considerations

OPC Classic has limited protection of its own, so its security depends on the environment.

- **Avoid DCOM across untrusted networks.** DCOM requires broad port ranges and weak default exposure. Where remote access is needed, limit the allowed ports, authorize only specific accounts, and confine traffic to a segmented network zone.
- **Use least privilege** for the account that runs the server and for the user accounts allowed to connect.
- **Do not open DCOM through external firewalls.** Use a tunnel, a DMZ architecture, or UA with encryption instead.
- **Segment control networks** from office and external networks, and place OPC servers in a controlled zone.
- **Restrict write access**: make tags read-only unless writing is required, because an OPC client with write access can change PLC values.
- **Patch and harden the Windows hosts**, and keep the server software at supported versions.
- **Monitor** connections and logs for unexpected clients.
- **Plan an exit**: legacy components that cannot be secured should be isolated and scheduled for replacement or wrapping.

### Troubleshooting OPC Classic

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Client cannot find or connect to the server | Server not registered, wrong ProgID or hostname, DCOM permissions, firewall | Verify registration, test locally first, check DCOM and firewall settings |
| "Access denied" errors on remote connection | DCOM launch or access permissions, mismatched accounts, domain/workgroup differences | Review DCOM configuration for the server and the machine, and user accounts |
| Works locally, fails remotely | DCOM, firewall, or name resolution | Test with a generic OPC client from the remote machine, check RPC port 135 and the dynamic range |
| Items return bad quality | Device not connected, wrong address, wrong data type, or the server lost the connection | Check the server's diagnostics, the PLC connection, and item addresses |
| Values stop updating but quality stays good | Hung server or callback, stale cache | Check the server status, restart the group or the server, add a heartbeat tag that changes |
| Slow updates | Update rate too short, too many items, polling load on the PLC, network latency | Review group update rates, deadbands, and the server's poll scheduling |
| Wrong values | Scaling, data type, byte or word order, address offset | Compare with the PLC online, and check the device driver's settings |
| Writes fail | Item set read-only, access rights, PLC in a state that rejects writes | Check access rights in the server and PLC |
| Intermittent disconnects | Network quality, DCOM timeouts, server restarts | Check network counters, event logs, and server logs |
| Problems after a Windows update | DCOM hardening changes | Review the update notes and DCOM settings, and test in a non-production system first |

Use a **generic OPC client** (a test client supplied by the server vendor or the OPC Foundation's community, or a third-party tool) to browse the server and read items independently of the production application. This separates server and device problems from client application problems.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Architecture | Run the OPC server on the same machine as its client where possible, and avoid DCOM across machines |
| Remote access | Use a tunneling product, a gateway, or OPC UA instead of raw DCOM across networks |
| Quality | Always evaluate the quality flag before using or displaying a value |
| Subscriptions | Use subscriptions with suitable update rates and deadbands instead of fast synchronous polling |
| Groups | Group items by update rate, and deactivate groups not in use |
| Tag naming | Use a consistent, documented naming scheme, and keep an item list with data types and units |
| PLC data | Provide a clean, documented data block for OPC access, with a heartbeat to detect stalled data |
| Security | Restrict write access, segment the network, minimize DCOM exposure, and harden the Windows hosts |
| Testing | Test the server with a generic client first, then the application, including disconnect and recovery |
| Documentation | Record versions, ProgIDs, DCOM settings, tunnel configuration, and item lists |
| Lifecycle | Inventory Classic components and plan wrapping or migration to OPC UA |
| Safety | Do not use OPC Classic data paths for safety functions |

**Conclusion**

OPC Classic gave industrial automation its first widely adopted way to separate applications from device drivers, through standard COM interfaces for current data (DA), alarms and events (A&E), and history (HDA). Its server-group-item model with quality and timestamp on every value remains easy to understand, and a large installed base still depends on it. Its dependence on Windows COM and DCOM, difficult remote configuration, limited security, and lack of a standard information model are the reasons OPC UA was developed. A practical approach for existing plants is to keep Classic servers close to their clients, check quality on every value, restrict and segment access, and bridge the data to OPC UA while planning gradual replacement. Specification versions, product features, and DCOM behavior vary by vendor and Windows release, so confirm them against the product documentation and verify behavior on the actual system.

**Related Topics**

- OPC UA architecture and address space
- OPC UA information models and companion specifications
- OPC UA security: certificates, signing, and encryption
- OPC Classic to OPC UA migration and wrappers
- DCOM configuration and hardening
- OPC tunneling and gateway products
- OPC UA subscriptions and monitored items
- Quality codes and status codes mapping
- OPC UA servers embedded in PLCs
- Industrial network segmentation and DMZ design
- Historian integration and HDA data access
- Alarm and event management systems