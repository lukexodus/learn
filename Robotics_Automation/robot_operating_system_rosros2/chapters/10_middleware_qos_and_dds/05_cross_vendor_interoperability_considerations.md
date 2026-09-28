## Cross Vendor Interoperability Considerations

### Overview

Although DDS is standardized at the RTPS wire-protocol level in principle, cross-vendor interoperability between different RMW implementations in ROS2 is a nuanced, partially-supported reality rather than a uniform guarantee. Two nodes running different RMW implementations (e.g., one on `rmw_fastrtps_cpp`, another on `rmw_cyclonedds_cpp`) can, in favorable configurations, discover each other and exchange basic topic data — but service/client and action communication across vendors has historically had specific, documented gaps. Treating "DDS is standardized" as equivalent to "any vendor combination works transparently" is the primary misconception this topic addresses.

### The Standard Recommendation: Match Vendors Across a System

The default, most reliable configuration remains using the **same RMW implementation** across every node in a given ROS2 system:

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
```

applied identically in every terminal, container, and launch environment that must communicate. This sidesteps cross-vendor interoperability concerns entirely and is the appropriate default unless a specific, deliberate reason exists to mix vendors (e.g., integrating a pre-built third-party component that mandates a particular vendor).

### Supported RMW Implementations

ROS2 supports multiple middleware implementations providing discovery, serialization, and transportation communications, motivated by the recognition that no single vendor is a universal fit for every use case. Current supported implementations include eProsima's Fast DDS (`rmw_fastrtps_cpp`), Eclipse's Cyclone DDS (`rmw_cyclonedds_cpp`), RTI's Connext DDS (`rmw_connextdds`), GurumNetworks' GurumDDS (`rmw_gurumdds_cpp`), and, more recently, the non-DDS Eclipse Zenoh (`rmw_zenoh_cpp`). [ros](https://docs.ros.org/en/kilted/Concepts/Intermediate/About-Different-Middleware-Vendors.html)[ros](https://docs.ros.org/en/kilted/Concepts/Intermediate/About-Different-Middleware-Vendors.html)

| Product | RMW Package | Support Level |
| --- | --- | --- |
| eProsima Fast DDS | `rmw_fastrtps_cpp` | Full support; default RMW; packaged with binary releases |
| Eclipse Cyclone DDS | `rmw_cyclonedds_cpp` | Full support; packaged with binary releases |
| RTI Connext DDS | `rmw_connextdds` | Full support; included in binaries, Connext installed separately |
| GurumNetworks GurumDDS | `rmw_gurumdds_cpp` | Community support; installed separately |
| Eclipse Zenoh | `rmw_zenoh_cpp` | Full support, packaged with binary releases starting with a specific ROS2 distribution release |

### Documented Cross-Vendor Gap: Connext ↔ CycloneDDS Services

A concrete, documented example of a cross-vendor limitation: by default, ROS2 applications using rmw_connextdds can communicate with those using rmw_cyclonedds_cpp only via ROS2 publishers and subscribers, while ROS2 clients and services do not interoperate across those two vendors. This incompatibility stems from rmw_cyclonedds_cpp's use of a custom mapping for propagating request metadata between clients and services — a vendor-specific implementation detail of how service request/response correlation is encoded, not a limitation of the DDS/RTPS standard itself. [github](https://github.com/ros2/rmw_connextdds)[github](https://github.com/ros2/rmw_connextdds)

`rmw_connextdds` exposes a compatibility toggle specifically to address this:

```bash
export RMW_CONNEXT_CYCLONE_COMPATIBILITY_MODE=1
```

This illustrates the general pattern of cross-vendor interoperability in ROS2: pub/sub (topic) communication tends to be the most broadly compatible primitive across vendors, while services, actions, and any higher-level primitive that layers additional metadata conventions on top of raw DDS pub/sub are more likely to require vendor-specific compatibility flags or may not interoperate at all without them.

```mermaid
flowchart TD
    A["Node A: rmw_connextdds"] -->|Topics: pub/sub| B["Node B: rmw_cyclonedds_cpp"]
    A -.->|Services: NOT compatible by default| B
    A -->|"Services: compatible with RMW_CONNEXT_CYCLONE_COMPATIBILITY_MODE=1"| B
```

### Other Vendor-Specific Compatibility Environment Variables

`rmw_connextdds` documents several additional runtime environment variables addressing interoperability and behavior tuning beyond the Cyclone-specific mode, including options related to large-data optimizations, endpoint discovery behavior, initial peer lists, and QoS override policy — reflecting that rmw_connextdds resolves several performance issues and improves out-of-the-box interoperability with generic DDS applications relative to earlier Connext RMW implementations. The existence of this dedicated compatibility-mode surface area is itself evidence that cross-vendor interoperability required deliberate engineering work rather than being automatic under the RTPS standard alone. [github](https://github.com/ros2/rmw_connextdds/blob/asorbini/xml-qos-profiles/README.md)

### Practical Guidance for Mixed-Vendor Scenarios

When cross-vendor communication is genuinely required (e.g., integrating with a third-party system that mandates a specific commercial DDS vendor):

1. **Restrict cross-vendor communication to topics (pub/sub) wherever possible** — this is the most broadly interoperable primitive
2. **Check for and enable documented compatibility modes** specific to the vendor pairing in use (as with `RMW_CONNEXT_CYCLONE_COMPATIBILITY_MODE`)
3. **Test services/actions explicitly** rather than assuming they will work identically to same-vendor configurations — a service call across vendors may silently hang or fail even when topics on the same nodes work correctly
4. **Consult the specific RMW implementation's own documentation** for the exact compatibility flags and known limitations relevant to the specific vendor pairing, since these are vendor-maintained compatibility layers rather than standardized behavior guaranteed by the RTPS specification

### Non-DDS RMW: Zenoh as a Different Interoperability Case

`rmw_zenoh_cpp`, built on the Zenoh protocol rather than DDS/RTPS, represents a fundamentally different interoperability situation — it is not attempting DDS-vendor compatibility at all, but rather providing an alternative middleware entirely. Nodes on `rmw_zenoh_cpp` do not interoperate with DDS-based RMW implementations at the wire level, since Zenoh is architecturally distinct from DDS rather than another DDS vendor implementation.

### Cross-Vendor Compatibility Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Vendor Interoperability Surface (svg_diagram)</text>
<rect x="20" y="45" width="280" height="35" class="box" />
<text x="30" y="67" class="txt">Same RMW vendor everywhere (recommended)</text>
<rect x="340" y="45" width="280" height="35" class="box" />
<text x="350" y="67" class="txt">Mixed DDS vendors (Connext/Cyclone/FastDDS)</text>
<rect x="20" y="100" width="600" height="35" class="box" />
<text x="30" y="123" class="txt">Topics (pub/sub): broadly compatible across DDS vendors</text>
<rect x="20" y="145" width="600" height="35" class="box" />
<text x="30" y="168" class="txt">Services/Actions: vendor-specific gaps, may need compatibility mode env vars</text>
<rect x="20" y="190" width="600" height="35" class="box" />
<text x="30" y="213" class="txt">Example: RMW_CONNEXT_CYCLONE_COMPATIBILITY_MODE=1 for Connext-Cyclone services</text>
<rect x="20" y="235" width="600" height="35" class="box" />
<text x="30" y="258" class="txt">Zenoh RMW: not a DDS vendor at all, no wire-level DDS interoperability</text>
</svg>

### Common Pitfalls

- Assuming all DDS-based RMW vendors interoperate transparently simply because RTPS is a standardized wire protocol — services and actions across vendors have documented, non-default-enabled gaps
- Mixing RMW implementations across a system without first checking for a documented compatibility mode specific to that exact vendor pairing, rather than assuming general DDS compliance suffices
- Assuming a compatibility mode (like `RMW_CONNEXT_CYCLONE_COMPATIBILITY_MODE`) needs to be set on only one side of the communicating pair, when such flags typically need to be applied consistently on the relevant vendor's nodes to take effect
- Treating `rmw_zenoh_cpp` as "just another DDS vendor" to mix with Fast DDS/Cyclone/Connext nodes — it operates on an entirely different protocol and does not interoperate at the wire level with DDS-based RMWs
- Deploying a mixed-vendor system into production without explicitly testing the specific communication primitives (topics vs. services vs. actions) actually used, given that partial interoperability (topics working, services silently failing) is a realistic outcome rather than an all-or-nothing failure

[Inference] The specific set of known interoperability gaps, available compatibility-mode flags, and their default-enabled status are actively maintained and can change across RMW package releases and ROS2 distributions — the Connext/Cyclone services example is one specific, currently-documented instance, and any given vendor pairing's current compatibility status should be verified against that vendor's current RMW package documentation rather than assumed stable over time.

**Related Topics**

- DDS Concepts and RMW Implementations
- `RMW_CONNEXT_*` Environment Variable Reference
- Eclipse Zenoh as a Non-DDS ROS2 Middleware
- Selecting an RMW Implementation for a New Project
- Vendor-Specific QoS XML Profile Configuration