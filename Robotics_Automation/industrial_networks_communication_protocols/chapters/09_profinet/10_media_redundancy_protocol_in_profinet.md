## Media Redundancy Protocol


### Overview

The **Media Redundancy Protocol (MRP)** is a Layer 2 ring redundancy mechanism standardised in IEC 62439-2 and adopted by PROFINET. It lets a network built as a physical ring tolerate a single cable or port failure by logically opening the ring during normal operation and closing it when a fault is detected. PROFINET use of MRP is described in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI). MRP is a recovery-based redundancy: traffic is interrupted briefly while the ring reconfigures, unlike seamless mechanisms such as MRPD or PRP.

**Key Points**

- A ring contains exactly one **Media Redundancy Manager (MRM)** and any number of **Media Redundancy Clients (MRC)**.
- In normal operation the MRM **blocks** one of its two ring ports for data traffic, so the ring behaves as a line and no loop exists.
- The MRM sends **test frames** out of both ring ports. If they stop arriving, the MRM unblocks its port and the ring becomes an active line again.
- Guaranteed recovery times are configurable profiles: commonly **500 ms, 200 ms, 30 ms, and 10 ms** [Unverified] achievable profiles depend on device and ring size.
- MRP tolerates a **single fault** in the ring. A second fault splits the network into segments.
- MRP support is mandatory for devices with two ring ports in **Conformance Class B** and above [Unverified] confirm against the current PI conformance class documents.
- MRP is not bumpless. The default 200 ms recovery can exceed the data hold time of cyclic connections and abort ARs unless the watchdog is dimensioned accordingly.

### Ring Roles

| Role | Function |
| --- | --- |
| **Media Redundancy Manager (MRM)** | Monitors the ring with test frames, blocks and unblocks one ring port, and announces topology changes |
| **Media Redundancy Client (MRC)** | Forwards frames on both ring ports, detects link changes, and reports them to the manager |
| **Media Redundancy Automanager (MRA)** | Optional: several devices may be MRM-capable and negotiate which one acts as manager [Unverified] support is device dependent |

Each ring device has two **ring ports** and, if it is a switch, additional **non-ring (interlink or access) ports**.

```mermaid
flowchart LR
    MRM[MRM: port 2 blocked for data] --- C1[MRC 1]
    C1 --- C2[MRC 2]
    C2 --- C3[MRC 3]
    C3 --- MRM
    Note1[Normal operation: ring port 2 of the MRM blocks data frames but still passes MRP test frames]
```

### Normal Operation

1. The MRM sets one ring port to **forwarding** and the other to **blocked**. A blocked port discards ordinary traffic but still sends and receives MRP and LLDP-type control frames.
2. The MRM transmits **MRP_Test** frames out of both ring ports at a fixed interval.
3. Because the ring is logically a line, a test frame sent from port 1 travels around the ring and arrives at port 2, and the reverse. The MRM sees both test frames return.
4. MRCs forward all frames between their two ring ports and watch their own link state.

### Fault Handling

```mermaid
sequenceDiagram
    participant MRM
    participant C1 as MRC 1
    participant C2 as MRC 2
    Note over C1,C2: Cable between MRC 1 and MRC 2 fails
    C1->>MRM: MRP_LinkChange (Down) [fast detection path]
    MRM->>MRM: Test frames no longer return
    MRM->>MRM: Unblock second ring port, ring is a line again
    MRM->>C1: MRP_TopologyChange
    MRM->>C2: MRP_TopologyChange
    C1->>C1: Clear forwarding table (FDB)
    C2->>C2: Clear forwarding table (FDB)
```

**Detection paths**

| Path | Description |
| --- | --- |
| **Link-change frames** | An MRC that sees a ring port go down sends an `MRP_LinkChange` frame toward the manager. This is the fast path, typically used for the shorter recovery profiles |
| **Test-frame loss** | The manager detects missing test frames after a configured number of consecutive misses. This is the fallback that also covers failures without a link-down event |

After recovery the manager sends **MRP_TopologyChange** frames so that all switches flush their forwarding databases (FDB). Without this, frames would keep following stale MAC entries pointing to the broken path until they aged out.

### Repair and Ring Closure

When the fault is repaired, the test frames reach the manager on the blocked port again. The manager then **re-blocks** its port and sends a topology change, restoring the normal state. During this transition a short interruption can occur, so repairs should be scheduled with the same care as failures [Inference].

### Timing Parameters

MRP defines manager parameters that determine recovery time.

| Parameter | Meaning |
| --- | --- |
| **MRP_TSTshortT** | Test frame interval after a topology change or fault (short interval) |
| **MRP_TSTdefaultT** | Test frame interval in stable operation (default interval) |
| **MRP_TSTNRmax** | Number of missed test frames before the ring is declared open |
| **MRP_TOPchgT** | Interval between topology change frames |
| **MRP_TOPNRmax** | Number of topology change frames sent |
| **MRP_LNKdownT / LNKupT** | Link-change frame intervals of clients |
| **MRP_LNKNRmax** | Number of link-change frames |

A simplified worst-case detection time based on test-frame loss is:

$$T_{detect} \approx \text{TSTNRmax} \cdot \text{TSTdefaultT}$$

**Example:** with $\text{TSTdefaultT} = 20\ ms$ and $\text{TSTNRmax} = 3$:

$$T_{detect} \approx 3 \cdot 20\ ms = 60\ ms$$

The total recovery time adds the reconfiguration and FDB flush time, which grows with the number of devices in the ring:

$$T_{recovery} \approx T_{detect} + T_{reconfig} + N \cdot T_{node}$$

where $N$ is the number of ring devices and $T_{node}$ the per-node processing and forwarding delay. [Inference] Real values depend strongly on implementation, so use the recovery profile and maximum ring size stated by the device vendor.

| Profile (typical) | Intended use | Note |
| --- | --- | --- |
| 500 ms | General purpose, large rings | Exceeds many cyclic watchdog settings |
| 200 ms | Common default | Requires watchdog above about 200 ms |
| 30 ms / 10 ms | Fast recovery | Limited ring size, requires hardware support [Unverified] |

### Impact on Cyclic PROFINET Communication

The recovery interruption affects cyclic RT data. If the interruption exceeds the data hold time, the consumer declares a fault and the AR aborts.

$$T_{watchdog} = \text{DataHoldFactor} \cdot T_{update}$$

The following condition should hold:

$$T_{watchdog} > T_{recovery,max} + T_{margin}$$

**Example:** an MRP profile of $200\ ms$ needs a watchdog above $200\ ms$. With $T_{update} = 8\ ms$, a DataHoldFactor of $30$ gives $240\ ms$. Faster update times require a proportionally higher DataHoldFactor, and the maximum permitted factor (commonly up to 1920, [Unverified]) limits what can be configured.

Applications with strict timing (motion control) should use a faster MRP profile, or bumpless redundancy instead.

### Configuration

**Domain and role assignment**

| Item | Description |
| --- | --- |
| **MRP domain** | A named group (with UUID) identifying a ring. Devices belonging to the same ring use the same domain |
| **Role** | MRM or MRC, assigned per device |
| **Ring ports** | The two ports of each device that form the ring, defined in the engineering project |
| **Recovery profile** | Selected on the manager |

Engineering steps:

1. Draw the ring topology in the engineering tool.
2. Select the ring ports on every device, and assign the same MRP domain.
3. Choose one device as manager, typically a switch or the controller if it has two ring ports, and set the others as clients.
4. Choose the recovery profile and check the resulting maximum ring size.
5. Adjust data hold factors of all IO connections to exceed the recovery time.
6. Download the configuration. Devices receive MRP parameters through the controller during AR establishment or through their own management interface [Unverified] method depends on the product.

**Important:** the ring must be **open** (one link disconnected or the manager port blocked) while configuring, otherwise a loop can exist before the manager is active and can cause a broadcast storm [Inference] depends on the devices' default port state.

### Interaction with Other PROFINET Functions

| Function | Interaction |
| --- | --- |
| **LLDP** | LLDP_PNIO_MRPPORTSTATUS reports the MRP domain and port state. Topology tools display the ring |
| **DCP / topology-based replacement** | Works within a ring, since neighbours remain identifiable, but the blocked port complicates some neighbour views |
| **IRT (RT_CLASS_3)** | MRP is generally too slow for IRT. IRT rings use MRPD or a line topology [Unverified] |
| **Spanning Tree (RSTP)** | Should not run on ring ports at the same time as MRP. Interconnected rings may use RSTP at the boundaries |
| **Alarm CR** | Retransmission timers should be reviewed so a recovery does not abort alarm relationships |
| **Diagnosis** | Ring open, manager role, and port state generate diagnosis or SNMP information |

### Ring Interconnection (MIM and MIC)

Extended in later editions, MRP supports connecting two rings through **interconnection** ports.

| Role | Function |
| --- | --- |
| **Media Redundancy Interconnection Manager (MIM)** | Monitors the interconnection link and blocks or unblocks its port |
| **Media Redundancy Interconnection Client (MIC)** | Participates in the interconnection |

Interconnection uses `MRP_InTest`, `MRP_InLinkChange`, and `MRP_InTopologyChange` frames, allowing redundant coupling of rings without a spanning tree protocol [Unverified] support and details depend on specification edition and device.

### Comparison with Other Redundancy Mechanisms

| Mechanism | Type | Recovery | Notes |
| --- | --- | --- | --- |
| **MRP** | Ring, recovery-based | 10 ms to 500 ms | Standard in PROFINET, low cost |
| **MRPD** | Ring, bumpless via frame duplication | None (seamless) | Requires IRT hardware, uses twice the red interval bandwidth [Unverified] |
| **RSTP (IEEE 802.1D-2004)** | Mesh, spanning tree | Typically much slower, seconds | General IT networks |
| **PRP (IEC 62439-3)** | Two parallel networks | None (seamless) | Requires dual-attached nodes |
| **HSR (IEC 62439-3)** | Ring, seamless | None | Frame duplication in both ring directions |

### Worked Example: Ring of Six Devices

**System:** a controller and five IO-Devices, each with two ports, cabled as a ring. Update time $T_{update} = 4\ ms$. The controller's second port is the manager.

**Configuration**

```plaintext
MRP domain: "ring-1"
MRM: PLC (ring ports 1 and 2)
MRC: io-01 to io-05
Recovery profile: 200 ms
Required watchdog: > 200 ms
DataHoldFactor: 64  -> T_watchdog = 64 * 4 ms = 256 ms
```

**Check**

$$T_{watchdog} = 64 \cdot 4\ ms = 256\ ms > 200\ ms$$

The margin is $56\ ms$, which covers small deviations in the actual recovery time.

**Behaviour on a cable break between io-02 and io-03**

```plaintext
t0        Cable break, io-02 and io-03 detect link down
t0+       MRC sends LinkChange frames toward MRM
t0+ few ms MRM unblocks its second ring port
t0+ up to 200 ms  Topology change frames flush FDBs, traffic flows on both segments
Result: cyclic data interrupted for less than the recovery time, no AR abort
```

[Inference] The interruption a given device sees depends on where the fault lies relative to the manager, with some devices affected only briefly or not at all.

### Diagnostics and Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| Broadcast storm, network unusable | Ring closed with no active manager, or two managers | Ensure exactly one MRM, and open the ring during commissioning |
| ARs abort on ring failover | Watchdog shorter than recovery time | Increase DataHoldFactor or use a faster profile |
| Ring reported open although all cables are connected | Ring port mismatch, wrong domain, or blocked port on a client | Verify domain UUID, ring port assignment, and roles |
| No recovery on failure | Non-MRP device in the ring, or a client with MRP disabled | Check every ring member for MRP support and configuration |
| Frames misdirected after failover | Forwarding databases not flushed | Confirm topology change frames are processed and check switch firmware |
| Recovery slower than profile | Too many devices, or devices unable to meet the profile | Reduce ring size, or select a slower profile |
| RSTP and MRP conflict | Both enabled on the same ports | Disable RSTP on ring ports |
| Two MRM devices report conflicting roles | Duplicate manager configuration | Correct roles in the project, or use automanager consistently |

**Tools**

- **Wireshark** with the filter `mrp` shows `MRP_Test`, `MRP_LinkChange`, and `MRP_TopologyChange` frames (Ethertype `0x88E3`).
- **Engineering tool diagnostics** display ring state, manager role, and port status.
- **Managed switch interfaces and SNMP** expose MRP status through the MRP MIB [Unverified] support varies.

**Behaviour may vary** by device firmware, ring size, and specification edition. Consult the device manuals and PI documents.

### Design Guidelines

- Use a **single manager** per ring and document its location.
- Limit **ring size** to the maximum stated for the chosen recovery profile.
- Mix only devices that **support MRP**. A single standard switch in the ring prevents reliable recovery.
- Dimension **watchdogs and alarm timeouts** above the worst-case recovery time.
- Keep **cabling and ports** documented, since a wrongly patched ring port can close or split the ring.
- Consider **bumpless redundancy** (MRPD, PRP, HSR) where any interruption is unacceptable.
- Test failover during commissioning by disconnecting each cable segment in turn and observing recovery.

### Common Pitfalls

- **Closing the ring before the manager is configured**, causing a broadcast storm.
- **Watchdog shorter than recovery time**, causing AR aborts on each fault.
- **Multiple managers** or none in the same domain.
- **Ignoring non-MRP devices** placed inside the ring.
- **Running RSTP and MRP together** on the same ports.
- **Assuming MRP survives two faults**: a second failure isolates devices between the breaks.
- **Overlooking topology-based naming effects** when ring cabling changes.
- **Selecting a fast profile without checking ring size limits**, so the guaranteed time is not met.

### Conclusion

MRP gives PROFINET a simple, standardised way to build fault-tolerant ring topologies from ordinary two-port devices. A single manager keeps the ring loop-free by blocking one port, monitors it with test frames, and reopens the path when a failure occurs, while topology change frames restore correct forwarding. Because recovery takes from about 10 ms to 500 ms, the design must ensure that cyclic watchdogs exceed the recovery time, or a seamless mechanism must be chosen instead. Careful role assignment, ring size limits, and failover testing are the keys to a dependable MRP deployment.

**Related Topics**

- IEC 62439-2 MRP frame formats and state machines
- MRPD and bumpless redundancy in IRT networks
- PRP and HSR (IEC 62439-3) seamless redundancy
- MRP interconnection (MIM and MIC)
- Data hold factor and watchdog dimensioning
- Rapid Spanning Tree Protocol and coexistence with MRP
- System redundancy (S2, R1, R2) in PROFINET
- Wireshark analysis of MRP traffic