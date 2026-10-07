## OPC Classic Overview (DA, HDA, A&E) and COM/DCOM Limitations


### Background and Scope

**OPC Classic** is the collective name for the first generation of OPC Foundation specifications. "OPC" originally stood for *OLE for Process Control*. These specifications standardize how industrial software such as HMI/SCADA systems, historians, alarm managers, and MES/analytics tools exchanges data with data sources such as PLC gateways, DCS servers, and device drivers. They are built entirely on Microsoft's **Component Object Model (COM)** and its distributed extension **DCOM (Distributed COM)**, so they run only on Windows.

The name "Classic" was adopted after the platform-independent **OPC Unified Architecture (OPC UA)** appeared, to distinguish the COM-based specifications from it.

| Specification | Purpose | Typical data | Latest widely deployed version |
| --- | --- | --- | --- |
| **OPC DA** (Data Access) | Real-time read/write/subscribe of current process values | Value, Quality, Timestamp (VQT) | 2.05a and 3.0 (2.05a is far more common) |
| **OPC HDA** (Historical Data Access) | Retrieve and update archived time-series data | Raw and aggregated history, annotations | 1.20 |
| **OPC A&E** (Alarms & Events) | Event notification and alarm condition management | Events, conditions, severities, acknowledgements | 1.10 |

Other Classic specifications exist (Batch, Data eXchange, Security, Complex Data, XML-DA, Commands). The three above are the core of practical OPC Classic deployments. Specification version numbers are as generally published; verify exact revisions against the OPC Foundation's specification archive.

**Key Points**

- OPC Classic = COM interfaces + a defined object/behavior model + vendor-supplied servers.
- Each specification is independent. A server may implement DA only, or DA + HDA + A&E, and each is a separate COM server interface set.
- The DA, HDA, and A&E address spaces are not unified. The same physical tag can have different identifiers in each.
- Remote access relies on DCOM, which is the dominant source of operational pain.

---

### COM Fundamentals Required by OPC Classic

COM is a binary interface standard. A COM object exposes one or more **interfaces**, each a table of function pointers (a *vtable*). Every interface derives from **IUnknown**, which provides `QueryInterface` (ask the object whether it supports another interface), `AddRef`, and `Release` (reference counting).

Key COM concepts used by OPC:

- **CLSID**: a 128-bit GUID identifying a server class.
- **ProgID**: a human-readable registry alias, conventionally `Vendor.Product.Version` (for example `Vendor.OPCServer.1`), mapped to a CLSID.
- **IID**: a GUID identifying an interface (for example `IOPCServer`).
- **Registry-based activation**: `CoCreateInstance`/`CoCreateInstanceEx` looks up the CLSID in the registry and starts the server (in-process DLL, local EXE, or remote EXE via DCOM).
- **Apartments (threading models)**: STA (single-threaded apartment) and MTA (multi-threaded apartment). Callback delivery and marshaling behavior depend on them.
- **Marshaling**: when client and server are in different processes or machines, calls pass through a **proxy** (client side) and **stub** (server side). OPC ships proxy/stub DLLs as part of the **OPC Core Components** redistributable.
- **Connection points** (`IConnectionPointContainer`/`IConnectionPoint`): COM's standard publish/subscribe mechanism, used by OPC for callbacks.
- **OPCEnum**: a helper service in the Core Components that implements `IOPCServerList`/`IOPCServerList2` so a client can enumerate OPC servers installed on a (possibly remote) machine.

OPC defines two styles of interface:

- **Custom (vtable) interfaces**: used by C/C++ and .NET-interop clients, and more efficient.
- **Automation interfaces**: IDispatch-based wrappers (for example the OPC Automation Wrapper DLL) for scripting environments such as VB6 and VBA. They are less capable and slower.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC Classic Client-Server Architecture over DCOM (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OPC Classic Client-Server Architecture over DCOM (svg_diagram)</text>
<rect x="20" y="45" width="250" height="250" rx="8" fill="#eef4ff" stroke="#3b5ea8" stroke-width="2" />
<text x="145" y="68" text-anchor="middle" font-weight="bold" fill="#1d3a78">Client Machine (Windows)</text>
<rect x="40" y="85" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b5ea8" />
<text x="145" y="108" text-anchor="middle" fill="#111111">OPC DA / HDA / A&amp;E Client</text>
<rect x="40" y="135" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b5ea8" />
<text x="145" y="158" text-anchor="middle" fill="#111111">COM Runtime + OPC Proxy</text>
<rect x="40" y="185" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b5ea8" />
<text x="145" y="208" text-anchor="middle" fill="#111111">DCOM / DCE-RPC Layer</text>
<rect x="40" y="235" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b5ea8" />
<text x="145" y="258" text-anchor="middle" fill="#111111">Callback Sink (inbound calls)</text>
<rect x="490" y="45" width="250" height="250" rx="8" fill="#effaf0" stroke="#3b8a4a" stroke-width="2" />
<text x="615" y="68" text-anchor="middle" font-weight="bold" fill="#1f5a2b">Server Machine (Windows)</text>
<rect x="510" y="85" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b8a4a" />
<text x="615" y="108" text-anchor="middle" fill="#111111">DCOM / DCE-RPC Layer</text>
<rect x="510" y="135" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b8a4a" />
<text x="615" y="158" text-anchor="middle" fill="#111111">COM Runtime + OPC Stub</text>
<rect x="510" y="185" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b8a4a" />
<text x="615" y="208" text-anchor="middle" fill="#111111">OPC Server (DA / HDA / A&amp;E)</text>
<rect x="510" y="235" width="210" height="36" rx="5" fill="#ffffff" stroke="#3b8a4a" />
<text x="615" y="258" text-anchor="middle" fill="#111111">Device Drivers / Historian Store</text>
<line x1="250" y1="203" x2="510" y2="103" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<line x1="250" y1="203" x2="510" y2="203" stroke="#c0392b" stroke-width="2" />
<text x="380" y="135" text-anchor="middle" fill="#c0392b">TCP 135 (endpoint mapper)</text>
<text x="380" y="195" text-anchor="middle" fill="#c0392b">Dynamic RPC port</text>
<line x1="510" y1="253" x2="250" y2="253" stroke="#7d3c98" stroke-width="2" />
<text x="380" y="247" text-anchor="middle" fill="#7d3c98">Callbacks (server to client)</text>

<text x="380" y="325" text-anchor="middle" fill="`#111111`">Requests flow client to server; data-change and event callbacks flow back server to client.</text>

<text x="380" y="345" text-anchor="middle" fill="`#111111`">Both directions require DCOM permissions, authentication, and open firewall paths.</text>

</svg>

**Key Points**

- The client holds interface pointers to objects living in the server process. Every method call is a remote procedure call across DCOM.
- Subscription-style data delivery inverts the connection. The server becomes the caller and the client becomes the callee, so the client machine must also accept inbound DCOM calls.

---

### OPC DA (Data Access)

#### Purpose

OPC DA provides access to **current** process data: read, write, and subscribe to value changes, including the data's quality and timestamp.

#### Version Summary

| Version | Notable characteristics |
| --- | --- |
| 1.0a | First widely implemented version. Custom and Automation interfaces. Asynchronous I/O via `IAdviseSink`-style mechanisms. |
| 2.0 / 2.05a | Connection-point-based callbacks (`IOPCDataCallback`), `IOPCAsyncIO2`, item properties, server address space browsing. 2.05a is the de facto baseline in most installed bases. |
| 3.0 | Adds `IOPCBrowse`, `IOPCItemIO`, `IOPCSyncIO2`, `IOPCAsyncIO3`, `IOPCGroupStateMgt2` (keep-alive), and deprecates item access paths. Adoption was comparatively limited. |

#### Object Model

The DA model has three hierarchical object types:

1. **OPCServer**: the root object, reached by a CLSID/ProgID. It manages groups and exposes server status and the address space.
2. **OPCGroup**: a client-defined collection of items with shared properties: update rate, active flag, percent deadband, time bias, and locale.
3. **OPCItem**: a reference to a data point, identified by an **Item ID** (a vendor-defined string such as `Line1.Mixer.Temp`). Each item has a requested data type (`VARIANT`), an active flag, and a client handle.

#### Core Interfaces (Custom Interface Set)

| Interface | Role |
| --- | --- |
| `IOPCServer` | Add, remove, and enumerate groups; get server status |
| `IOPCCommon` | Locale and client name management |
| `IOPCBrowseServerAddressSpace` | Browse the hierarchical or flat namespace (2.0/2.05a) |
| `IOPCItemProperties` | Query item properties (engineering units, range, description) |
| `IOPCItemMgt` | Add, validate, remove items in a group; set active, datatype, client handles |
| `IOPCGroupStateMgt` | Get and set group state (update rate, active, deadband) |
| `IOPCSyncIO` | Synchronous read and write (from cache or device) |
| `IOPCAsyncIO2` | Asynchronous read, write, and refresh with callback completion |
| `IOPCDataCallback` | Client-implemented sink: `OnDataChange`, `OnReadComplete`, `OnWriteComplete`, `OnCancelComplete` |

#### Data Values: VQT

Every DA value is delivered as a triple:

- **Value**: a `VARIANT` (for example `VT_R4`, `VT_I4`, `VT_BOOL`, `VT_BSTR`, or an array).
- **Quality**: a 16-bit `WORD`, where the lower 8 bits encode the OPC quality.
- **Timestamp**: a `FILETIME` in UTC (100 ns ticks since 1601-01-01), set by the server or device.

**Quality byte layout** (`QQSSSSLL`):

| Bits | Meaning | Values |
| --- | --- | --- |
| 7-6 (QQ) | Major quality | `00` Bad, `01` Uncertain, `11` Good |
| 5-2 (SSSS) | Substatus | Depends on the major quality |
| 1-0 (LL) | Limit status | `00` Not limited, `01` Low limited, `10` High limited, `11` Constant |

**Commonly seen quality codes**

| Hex | Decimal | Meaning |
| --- | --- | --- |
| `0xC0` | 192 | Good, non-specific |
| `0xD8` | 216 | Good, local override |
| `0x40` | 64 | Uncertain, non-specific |
| `0x44` | 68 | Uncertain, last usable value |
| `0x50` | 80 | Uncertain, sensor not accurate |
| `0x54` | 84 | Uncertain, engineering units exceeded |
| `0x58` | 88 | Uncertain, sub-normal |
| `0x00` | 0 | Bad, non-specific |
| `0x04` | 4 | Bad, configuration error |
| `0x08` | 8 | Bad, not connected |
| `0x0C` | 12 | Bad, device failure |
| `0x10` | 16 | Bad, sensor failure |
| `0x14` | 20 | Bad, last known value |
| `0x18` | 24 | Bad, communication failure |
| `0x1C` | 28 | Bad, out of service |

Clients should always inspect the quality before using a value. A value with Bad quality is not a trustworthy measurement.

#### Cache Versus Device Reads

- **Cache read** (`OPC_DS_CACHE`): returns the server's last known value for an *active* item. It is fast and does not touch the device.
- **Device read** (`OPC_DS_DEVICE`): forces the server to read from the field device. It is slower and heavier on the device network.
- Inactive items are not refreshed, so cache reads of inactive items return stale or Bad-quality data.

#### Subscriptions, Update Rate, and Deadband

Subscription is implemented through group properties:

- **Requested update rate** (ms): the desired maximum frequency of `OnDataChange`. The server returns a *revised* rate it can support.
- **Percent deadband** (analog items): a value change is reported only if it exceeds a fraction of the item's engineering-unit range.

$$\left|\frac{v_{new} - v_{last}}{EU_{hi} - EU_{lo}}\right| \times 100 \ge d_{\%}$$

Here $v_{new}$ is the candidate value, $v_{last}$ is the last reported value, and $d_{\%}$ is the group's percent deadband. Deadband requires engineering-unit range information, so servers may ignore it for items without a defined range. Behavior is server-dependent.

#### Example: C++ Client Connection and Subscription (Abridged)

**Example**

```cpp
#include <windows.h>
#include "opcda.h"   // OPC Foundation DA 2.05a header

// 1. Initialize COM and (optionally) process-wide security
CoInitializeEx(NULL, COINIT_MULTITHREADED);
CoInitializeSecurity(NULL, -1, NULL, NULL,
                     RPC_C_AUTHN_LEVEL_PKT_INTEGRITY,  // auth level
                     RPC_C_IMP_LEVEL_IMPERSONATE,
                     NULL, EOAC_NONE, NULL);

// 2. Create the (possibly remote) server
CLSID clsid;
CLSIDFromProgID(L"Vendor.OPCServer.1", &clsid);

COSERVERINFO csi = {};
csi.pwszName = const_cast<LPWSTR>(L"GATEWAY01");   // NULL for local
MULTI_QI mqi = { &IID_IOPCServer, nullptr, S_OK };
HRESULT hr = CoCreateInstanceEx(clsid, nullptr, CLSCTX_REMOTE_SERVER,
                                &csi, 1, &mqi);
IOPCServer* pServer = static_cast<IOPCServer*>(mqi.pItf);

// 3. Add a group (active, 500 ms requested rate, 0% deadband)
OPCHANDLE hServerGroup;
DWORD revisedRate = 0;
LONG  timeBias = 0;
FLOAT deadband = 0.0f;
IUnknown* pGroupUnk = nullptr;
hr = pServer->AddGroup(L"Group1", TRUE, 500, /*hClientGroup*/ 1,
                       &timeBias, &deadband, /*LCID*/ 0,
                       &hServerGroup, &revisedRate,
                       IID_IOPCItemMgt, &pGroupUnk);
IOPCItemMgt* pItemMgt = static_cast<IOPCItemMgt*>(pGroupUnk);

// 4. Add items
OPCITEMDEF item = {};
item.szAccessPath = const_cast<LPWSTR>(L"");
item.szItemID     = const_cast<LPWSTR>(L"Line1.Mixer.Temp");
item.bActive      = TRUE;
item.hClient      = 100;              // client handle returned in callbacks
item.vtRequestedDataType = VT_EMPTY;  // use canonical type
OPCITEMRESULT* pResults = nullptr;
HRESULT* pErrors = nullptr;
hr = pItemMgt->AddItems(1, &item, &pResults, &pErrors);

// 5. Register the callback sink through the connection point
IConnectionPointContainer* pCPC = nullptr;
pGroupUnk->QueryInterface(IID_IConnectionPointContainer, (void**)&pCPC);
IConnectionPoint* pCP = nullptr;
pCPC->FindConnectionPoint(IID_IOPCDataCallback, &pCP);
DWORD cookie = 0;
pCP->Advise(myCallbackSink /* implements IOPCDataCallback */, &cookie);

// Server now calls myCallbackSink->OnDataChange(...) on change.
// Results/errors arrays returned by the server must be freed with CoTaskMemFree.
```

Notes:

- Every returned array (`pResults`, `pErrors`) is allocated by the server with `CoTaskMemAlloc`, and the client must free it with `CoTaskMemFree`.
- Always test each per-item `HRESULT` in `pErrors`, not just the overall return. A call can return `S_FALSE` while some items fail.

#### Example: Python (OpenOPC-Style) Client

```python
import OpenOPC   # COM-based library; Windows only, API varies between forks

opc = OpenOPC.client()
opc.connect('Vendor.OPCServer.1', 'GATEWAY01')

value, quality, timestamp = opc.read('Line1.Mixer.Temp', sync=True)
print(value, quality, timestamp)

opc.close()
```

**Output**



```
72.4 Good 2024-05-14 09:32:11
```

Output formatting is library-specific.

#### Common OPC Error Codes

| Code | Name | Meaning |
| --- | --- | --- |
| `0xC0040001` | `OPC_E_INVALIDHANDLE` | Server or client handle not valid |
| `0xC0040004` | `OPC_E_BADTYPE` | Requested type cannot be converted |
| `0xC0040006` | `OPC_E_BADRIGHTS` | Item not readable or writable as requested |
| `0xC0040007` | `OPC_E_UNKNOWNITEMID` | Item ID not in server address space |
| `0xC0040008` | `OPC_E_INVALIDITEMID` | Item ID syntax invalid |

---

### OPC HDA (Historical Data Access)

#### Purpose

OPC HDA standardizes access to **archived** time-series data held in historians or data loggers. It covers reading raw samples, requesting server-computed aggregates, inserting or replacing values, and managing annotations. It is not a real-time subscription interface.

#### Object Model and Interfaces

| Interface | Role |
| --- | --- |
| `IOPCHDA_Server` | Server status, supported aggregates, attributes, item handle management |
| `IOPCHDA_Browser` | Browse the historical item hierarchy |
| `IOPCHDA_SyncRead` | Synchronous `ReadRaw`, `ReadProcessed`, `ReadAtTime`, `ReadModified`, `ReadAttribute` |
| `IOPCHDA_AsyncRead` | Asynchronous equivalents, with completion callbacks |
| `IOPCHDA_SyncUpdate` / `IOPCHDA_AsyncUpdate` | Insert, replace, insert/replace, delete values |
| `IOPCHDA_SyncAnnotations` / `IOPCHDA_AsyncAnnotations` | Read and write annotations on history data |
| `IOPCHDA_Playback` | Replay history as if it were a live subscription |

#### Read Modes

- **ReadRaw**: stored samples between a start and end time, optionally with *bounding values* (samples just outside the window so a trend line can be drawn to the window edge).
- **ReadProcessed**: aggregated values per resampling interval, computed by the server.
- **ReadAtTime**: values at specific timestamps, interpolated if needed.
- **ReadModified**: values that were edited after original collection (audit-style retrieval).
- **ReadAttribute**: item attributes such as description, engineering units, and archiving settings.

#### Time Specification

HDA accepts either absolute timestamps or **relative time strings** resolved by the server.

| Expression | Meaning |
| --- | --- |
| `NOW` | Current server time |
| `NOW-1H` | One hour ago |
| `NOW-30M` | 30 minutes ago |
| `DAY` | Start of the current day |
| `DAY-1D` | Start of yesterday |
| `MONTH` | Start of the current month |
| `YEAR-1Y` | Start of last year |

The general form is `<keyword>` optionally followed by `+/-<n><unit>`, where units include seconds, minutes, hours, days, weeks, months, and years. Server-local time-zone and calendar handling varies by implementation, so check the vendor documentation.

#### Aggregates

Standard aggregate names defined by HDA include:

| Category | Aggregates |
| --- | --- |
| Sampling | `Interpolative`, `Start`, `End`, `Delta` |
| Totals and averages | `Total`, `TotalizationNormalized`, `Average`, `TimeAverage`, `Count` |
| Extremes | `Minimum`, `Maximum`, `MinimumActualTime`, `MaximumActualTime`, `Range` |
| Statistics | `StdDev`, `Variance`, `RegSlope`, `RegConst`, `RegDev` |
| Quality statistics | `DurationGood`, `DurationBad`, `PercentGood`, `PercentBad`, `WorstQuality`, `AnnotationCount` |

Servers are not required to support every aggregate. A client must query `IOPCHDA_Server::GetAggregates` to learn what is available.

**Linear interpolation** between two bracketing samples $(t_0, v_0)$ and $(t_1, v_1)$ at time $t$ is:

$$v(t) = v_0 + (v_1 - v_0)\,\frac{t - t_0}{t_1 - t_0}$$

**Time-weighted average** over an interval of length $T$, using stepped (hold-last-value) interpretation with sample values $v_i$ held for durations $\Delta t_i$:

$$\bar{v} = \frac{1}{T}\sum_{i} v_i\,\Delta t_i$$

Whether a server uses stepped or sloped interpretation depends on item configuration and implementation, so the same aggregate name may yield different numbers on different historians. [Inference: this is a frequent source of discrepancies when comparing historians.]

#### Quality in HDA

HDA reuses the DA quality encoding and adds an upper-word set of flags that describe how the value was produced. Commonly documented flags include:

- `OPCHDA_EXTRADATA`: more than one value exists at this timestamp.
- `OPCHDA_INTERPOLATED`: value was interpolated.
- `OPCHDA_RAW`: value is raw, not aggregated.
- `OPCHDA_CALCULATED`: value was computed by an aggregate.
- `OPCHDA_NOBOUND`: no bounding value exists.
- `OPCHDA_NODATA`: no data exists for the interval.
- `OPCHDA_DATALOST`: data was lost (for example during a collection outage).
- `OPCHDA_CONVERSION`: a conversion problem occurred.
- `OPCHDA_PARTIAL`: aggregate computed from incomplete data.

#### Example: Hourly Averages for the Previous Day

**Example** (conceptual call sequence)



```
1. CoCreateInstanceEx(<HDA server CLSID>) -> IOPCHDA_Server
2. GetItemHandles(["Line1.Mixer.Temp"])    -> server item handle h1
3. IOPCHDA_SyncRead::ReadProcessed(
       htStartTime = "DAY-1D",
       htEndTime   = "DAY",
       ftResampleInterval = 1 hour,
       dwNumItems  = 1,
       phServer    = [h1],
       haAggregate = [<ID of Average>])
```

**Output**



```
Timestamp (UTC)        Value   Quality
2024-05-13 00:00:00    71.8    Good | CALCULATED
2024-05-13 01:00:00    72.1    Good | CALCULATED
...
2024-05-13 23:00:00    70.9    Good | CALCULATED
```

---

### OPC A&E (Alarms and Events)

#### Purpose

OPC A&E standardizes **event-driven notifications** and **alarm condition state**. It is separate from DA. Changes in a process value do not automatically produce A&E events. The server decides what constitutes an event or condition.

#### Core Concepts

| Concept | Description |
| --- | --- |
| **Event** | A detectable occurrence that is significant to the operator or system (for example an operator action or device failure). |
| **Event types** | *Simple* (one-shot, no state), *Tracking* (an action or change, for example an operator setpoint change), *Condition-related* (a state transition of an alarm condition). |
| **Event source** | The originator (for example `Reactor1.Level`). Sources are organized in the **process area** hierarchy. |
| **Event category** | A server-defined grouping, for example "Device Failure," "Level," or "System Message." |
| **Condition** | A named state machine attached to a source (for example `HiHi`, `Hi`, `Lo`), with enabled, active, and acknowledged state. |
| **Sub-condition** | A specific level or mode of a condition. |
| **Severity** | Integer 1 to 1000, where 1000 is the most severe. The mapping to operator priority is site-defined. |
| **Attributes** | Extra named data attached to events of a category (for example the triggering value). |

#### Condition State Flags

| Flag | Value | Meaning |
| --- | --- | --- |
| `OPC_CONDITION_ENABLED` | `0x0001` | Condition monitoring is enabled |
| `OPC_CONDITION_ACTIVE` | `0x0002` | Alarm condition currently true |
| `OPC_CONDITION_ACKED` | `0x0004` | Most recent active state has been acknowledged |

An alarm lifecycle commonly follows: *inactive/acked* → *active/unacked* → *active/acked* (or *inactive/unacked* if the condition clears first) → *inactive/acked*.

#### Interfaces

| Interface | Role |
| --- | --- |
| `IOPCEventServer` | Root interface: status, event subscriptions, condition queries, enable/disable, acknowledge |
| `IOPCEventSubscriptionMgt` (and `...2`) | Filter, buffer time, max size, refresh, and keep-alive (in `...2`) for a subscription |
| `IOPCEventAreaBrowser` | Browse the process-area and source hierarchy |
| `IOPCEventSink` | Client-implemented callback. `OnEvent` delivers an array of `ONEVENTSTRUCT` records. |

Key fields of `ONEVENTSTRUCT`: change mask, new state, source, time, message, event type, event category, severity, condition name, sub-condition name, quality, acknowledge-required flag, active time, cookie, event attributes, and actor ID.

#### Filtering and Buffering

A subscription can filter by:

- Event types (simple, tracking, condition-related)
- Event categories
- Severity range (low to high)
- Process areas
- Event sources

**Buffer time** and **max size** let the server batch events into fewer callbacks. A **refresh** operation requests re-delivery of all currently active or unacknowledged conditions, which is how a client resynchronizes after reconnecting.

#### Acknowledgement

Acknowledgement is performed through `IOPCEventServer::AckCondition`, which takes the acknowledger's identity, a comment, and arrays of *source*, *condition name*, *active time*, and *cookie*. The active time and cookie identify the specific occurrence being acknowledged, which prevents an operator from acknowledging a newer occurrence than the one they saw.

---

### Subscription Sequence (DA Example)

```mermaid
sequenceDiagram
    participant C as OPC Client
    participant D as DCOM and RPC
    participant S as OPC DA Server
    participant P as Field Device
    C->>D: CoCreateInstanceEx with CLSID and target host
    D->>S: Activation request
    S-->>C: IOPCServer interface pointer
    C->>S: AddGroup with update rate and deadband
    C->>S: AddItems with item IDs and client handles
    C->>S: Advise IOPCDataCallback through connection point
    loop Every update cycle
        S->>P: Poll or receive device data
        P-->>S: Values
        S-->>D: OnDataChange with values, qualities, timestamps
        D-->>C: Callback delivered to client sink
    end
    C->>S: RemoveGroup and Release
```

---

### COM/DCOM Limitations

#### How DCOM Works in Practice

DCOM extends COM across machines by carrying **Object RPC (ORPC)**, a DCE/RPC-derived protocol, over the network. A typical remote activation proceeds as follows:

1. The client contacts the server's **RPC endpoint mapper** on TCP port 135.
2. The endpoint mapper returns the dynamically assigned port on which the DCOM object exporter is listening.
3. Activation is performed (subject to launch and activation permissions), the server process starts if needed, and an **object reference (OBJREF)** containing network bindings is returned.
4. Subsequent calls use the dynamic port. The reference stays valid while the client "pings" the server.

#### Limitation Summary

| # | Limitation | Root cause | Typical symptom | Common mitigation |
| --- | --- | --- | --- | --- |
| 1 | **Windows-only** | COM is a Microsoft technology | Cannot run on Linux, embedded RTOS, or most gateways | OPC UA; UA wrapper/proxy products |
| 2 | **Complex security configuration** | Per-machine and per-application DCOM permissions, identities, and authentication settings configured through `dcomcnfg` | `E_ACCESSDENIED` (`0x80070005`), silent callback failure | Standardize configuration checklists; use domain accounts; OPC tunneling |
| 3 | **Firewall and port management** | Port 135 plus a wide dynamic RPC port range | `RPC_S_SERVER_UNAVAILABLE` (`0x800706BA`) | Restrict the RPC dynamic port range; prefer tunneling |
| 4 | **NAT and name-resolution fragility** | OBJREFs embed host addresses or names that may not be reachable from the client | Activation succeeds but later calls hang or fail | Avoid NAT between peers; ensure bidirectional DNS/hosts entries |
| 5 | **Callbacks reverse the connection** | The server calls the client, so the client needs inbound access and permissions | Reads work but `OnDataChange` never fires | Open client-side inbound rules; set client-side DCOM security |
| 6 | **Slow failure detection** | DCOM garbage collection uses periodic pings (nominally every 2 minutes, with release after several missed pings) and TCP timeouts can be long | Clients hang for minutes after a cable pull or crash | Application keep-alive (`IOPCGroupStateMgt2`, `GetStatus` polling); watchdog timers |
| 7 | **Bitness and registration issues** | 32-bit and 64-bit servers register in different registry views; proxy/stub DLL bitness must match | `REGDB_E_CLASSNOTREG` (`0x80040154`) | Match bitness; install the correct Core Components |
| 8 | **Weak default security posture** | Many deployments lower authentication to "None" or grant `Everyone`/`Anonymous` access to make things work | Unauthenticated remote access to process data and write capability | Enforce packet-integrity or higher authentication; network segmentation |
| 9 | **Microsoft DCOM hardening changes** | Patch-driven increases in required authentication level (see below) | Previously working remote OPC Classic links break after Windows updates | Raise client authentication level; update software; migrate |
| 10 | **Chatty, blocking call model** | Each interface call is a synchronous network round trip | High latency with per-item calls over WAN | Use array-based operations; use subscriptions, not polling; avoid WAN DCOM |
| 11 | **Limited platform and language reach** | Custom interfaces need C/C++ or .NET interop; Automation wrapper is limited | Hard to integrate with non-Windows systems and modern cloud stacks | OPC UA; gateways |
| 12 | **No built-in encryption or information model** | The specifications target data access only, with flat or simple hierarchical address spaces | No semantic metadata; encryption depends on DCOM "Packet Privacy" | Move to OPC UA for security and information modeling |

#### Authentication and Impersonation Levels

DCOM authentication levels determine how much of each call is protected:

| Level | Protection |
| --- | --- |
| None | No authentication |
| Connect | Authenticate only when the connection is established |
| Call | Authenticate at the start of each call |
| Packet | Authenticate all data received |
| Packet Integrity | Authenticate and verify no modification |
| Packet Privacy | Authenticate, verify integrity, and encrypt |

Both client and server must agree. The effective level is typically the higher of the two requested levels. Client-side `CoInitializeSecurity` settings are frequently overlooked, and the resulting mismatch is a classic cause of callbacks silently failing.

**Identity options** for an out-of-process OPC server in `dcomcnfg` include *The interactive user*, *The launching user*, *This user* (a fixed account), and *The system account (services only)*. Each has tradeoffs:

- *Interactive user* requires someone to be logged on at the server.
- *Launching user* can spawn multiple server instances, one per client identity.
- *This user* provides a stable identity and is usually preferred for unattended servers.

#### Windows DCOM Hardening

Microsoft introduced DCOM hardening to address a security-feature-bypass vulnerability (CVE-2021-26414, described in KB5004442). As generally documented, the changes were rolled out in phases:

1. An opt-in enforcement phase was available from mid-2021.
2. Enforcement was enabled by default in mid-2022, with a registry setting to disable it.
3. From March 2023 onward, enforcement can no longer be disabled.

When enforced, activation requests from clients using an authentication level below *Packet Integrity* are rejected. This breaks OPC Classic clients and servers that rely on lower levels, and is commonly logged as System Event ID 10036. Exact behavior depends on the Windows version and patch level on both endpoints, so verify against current Microsoft documentation. [Inference: legacy OPC clients that cannot set a higher authentication level are the ones most likely to need replacement or wrapping.]

#### Frequent DCOM Error Codes

| HRESULT | Name | Typical interpretation |
| --- | --- | --- |
| `0x80040154` | `REGDB_E_CLASSNOTREG` | CLSID not registered on the target machine, or wrong bitness |
| `0x80070005` | `E_ACCESSDENIED` | Launch, activation, or access permission failure, or authentication level mismatch |
| `0x800706BA` | `RPC_S_SERVER_UNAVAILABLE` | RPC server unreachable (firewall, service down, name resolution) |
| `0x800706BE` | `RPC_S_CALL_FAILED` | RPC call failed mid-flight (server crash, network drop) |
| `0x80010108` | `RPC_E_DISCONNECTED` | The object's connection to the server was lost |

#### Troubleshooting Flow

```mermaid
flowchart TD
    A["Client cannot connect or receive data"] --> B{"Result of CoCreateInstanceEx"}
    B -- "0x80040154" --> C["Register server or install OPC Core Components with matching bitness"]
    B -- "0x800706BA" --> D["Check firewall on port 135 and dynamic RPC ports, DNS, and RPC service state"]
    B -- "0x80070005" --> E["Check Launch and Access permissions, identity, authentication level, and Event ID 10036"]
    B -- "Success" --> F{"Do callbacks arrive?"}
    F -- "No" --> G["Check client-side inbound rules, CoInitializeSecurity, and client DCOM permissions"]
    F -- "Yes" --> H{"Are qualities Good?"}
    H -- "No" --> I["Investigate device or driver connectivity on the server side"]
    H -- "Yes" --> J["Link is healthy"]
```

#### Example: Constraining the RPC Dynamic Port Range

Restricting the dynamic ports the RPC runtime uses makes firewall rules manageable. The following registry settings are commonly used (back up the registry first, and expect a restart):



```
HKLM\Software\Microsoft\Rpc\Internet
    Ports               (REG_MULTI_SZ)  5000-5100
    PortsInternetAvailable (REG_SZ)     Y
    UseInternetPorts       (REG_SZ)     Y
```

The firewall then needs to allow TCP 135 and the chosen range between the two machines, and the client also needs inbound rules for callbacks. The chosen range must be large enough for the number of server objects and clients. Port-range behavior is version-dependent.

---

### Mitigation and Migration Strategies

| Strategy | How it works | Tradeoffs |
| --- | --- | --- |
| **Co-locate client and server** | Run the OPC client on the same machine as the OPC server, so no DCOM crosses the network | Requires a local component that then re-publishes data over another protocol |
| **OPC tunneling / bridging products** | A local component talks COM on each side and carries data over a single TCP connection between machines | Third-party product, licensing, additional point of failure |
| **UA Wrapper** | An OPC UA server that acts as a COM client of a Classic server, exposing its data to UA clients | Preserves the legacy server. Inherits its address space and capabilities. |
| **UA Proxy** | A COM server that acts as a UA client, exposing a UA server's data to Classic clients | Lets legacy clients consume UA data, but remains Windows-only on the client side |
| **Native OPC UA upgrade** | Replace or upgrade clients and servers with UA implementations | Best long-term security and platform reach. Needs vendor support. |

The OPC Foundation provides reference wrapper and proxy components, and several vendors ship commercial equivalents. Deployment specifics vary by product.

---

### Comparing the Three Classic Specifications

| Aspect | DA | HDA | A&E |
| --- | --- | --- | --- |
| Data nature | Current values | Archived time series | Discrete events and alarm states |
| Access pattern | Read, write, subscribe | Query by time range, update history | Subscribe with filters, acknowledge |
| Primary key | Item ID | Item ID plus timestamp | Source, condition, occurrence time and cookie |
| Timestamp semantics | Last update time from device or server | Sample time in archive | Event occurrence time |
| Quality model | OPC quality byte | DA quality plus HDA flags | Quality on event plus condition flags |
| Typical client | HMI, SCADA, data collector | Trending tool, report engine, analytics | Alarm summary, event logger |
| Delivery model | Cache, device, or callback | Request/response (sync or async) | Callback with refresh |

---

**Conclusion**

OPC Classic (DA, HDA, A&E) defined a durable, vendor-neutral data-exchange model. DA supplies live VQT values through group and item subscriptions, HDA supplies historical retrieval and aggregation, and A&E supplies events and alarm-condition state handling. Its dependence on COM/DCOM provides the standardized interface mechanics but also creates its main weaknesses: Windows lock-in, intricate per-machine security configuration, firewall and NAT hostility, callback reversal, slow failure detection, and exposure to ongoing Windows security hardening. In practice, the most robust approaches keep DCOM local to a single machine or use tunneling, wrap Classic servers with OPC UA, or migrate to native OPC UA.

**Related Topics**

- OPC UA architecture, address space, and information models
- OPC UA security model (certificates, security policies, user authentication)
- OPC UA COM Wrapper and Proxy deployment
- OPC Classic tunneling and gateway products
- RPC endpoint mapper and dynamic port management
- Windows DCOM configuration (`dcomcnfg`, `CoInitializeSecurity`, launch and access permissions)
- Historian architectures and aggregate calculation semantics
- ISA-18.2 and IEC 62682 alarm management practices
- OPC Classic to OPC UA migration planning
- OPC XML-DA and OPC Xi (legacy alternatives to DCOM)